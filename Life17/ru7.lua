return function()
local d=L17
do
local a=d.V
local x,B,y,O,F=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,R,C,ae,E,ab,ac=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know,a.Odds
local p=C.dice
local function w(s)return c(s[1],s[2])end
local function k()return a.elapsed or 0 end
local j={last=-99};a.Tale=j
function j.page(az,H,t,eO,eI)local aq={}for m,o in ipairs(eO)do aq[m]={o[1],function(f,l)local b=o[2];if type(b)=='function'then b=b(f,l)end
if b==false then return false end
b=type(b)=='table'and C.say(b,l)or b
return b..(o[3]and C.fx(f,o[3],l)or'')end}end
C.add({[az]={must=eI,t=H,x=t,o=aq}})end
local Z=j.page
local bJ={}function j.menu(ak)bJ[#bJ+1]=ak end
function j.free(et)return not a.noEvents and not C.q[1]and a.person.alive and k()-j.last>=(et or 24)and q.S(a.hero)and(R.prisonDays or 0)==0
and not(a.Trip and a.Trip.away())and not(a.Army and a.Army.f)end
function j.push(e,l)l=l or{};l.c=l.c or q.S(a.hero);if C.push(e,l)then j.last=k();return true end end
function j.part(bd,eF,a1)return y(eF,B(O(a.person.cash*bd),a1 or 20000))end
function j.need(f,h)if f.cash<h then a.err=c('øCQN@UÎ:RÜ')..a.dollars(h)..'.';return true end end
function j.try(m,a6)return p(100)<=F(a6+ac.s(m)*6,8,93)end
function j.fame(h)local v=q.S(a.hero);if v then ae.addFame(v,h)end end
function j.case(s,ep,dK)R.openCase(q.S(a.hero)or a.person.home or 1,w(s),ep,dK,10)end
function j.gain(h)a.person.cash=a.person.cash+h;return a.dollars(h)end
local ar={thrift={{'Ğ‘LÙØD'},{'+ QN@æFÜÿ+åPdRC=VÔfVj -3'},{talk=-3}},
brave={{'Ğ‘'},{' +8,  +5,  -5:    '},{fight=8,scare=5,run=-5}},kind={{'ıyHCLù'},{' +8,  -8, ö ÿ'},{talk=8,scare=-8,prey=15},nil,'hard'},
hard={{'Ğ§Á'},{' +8,  -6,  '},{scare=8,talk=-6},{stress=-2},'kind'},jail={{'Ğ¢öt= sJT'},{' +6,  +6,  ,  -5'},{fight=6,scare=6,caught=-4,talk=-5}},
road={{'ıe=*'},{' +6,  +3,     '},{run=6,talk=3}},wary={{'ø'},{'=èöqOÔ FVj -5'},{prey=-25,caught=-3,talk=-5}},
merry={{'õÁ '},{' +6,  Á ,  -5:   '},{talk=6,scare=-5},{mood=2},'grump'},grump={{'õjÙØD'},{' +5,  -4,   '},{scare=5,talk=-4},{stress=-2},'merry'},
hands={{'Ğ—XYCÅğ'},{'Ó+AÌÔôoM:Rt]EUÎ TöR+SöFÜAYBU'},{},{energy=-2}},work={{'Ğ¢'},{'yí JV×ö BLF~HDIA=DHUC~Ç'},{},{energy=-2,mood=-1}},
lone={{'ÀzÄí ~]Ã'},{' +6,  ,  -4'},{sneak=6,talk=-4},{stress=-2}},light={{'Ğ›Á '},{' +6,  ,  ÿ  ö  '},{sneak=6,caught=-5}},
ill={{'ĞœMS]D'},{'eCLÁFLÄRN'},{},{health=1,stress=1}},star={{'ÀzÄíWà'},{' +7,  -6:   ö'},{talk=7,sneak=-6,caught=4}},
risk={{'Ğ'},{' +3,  +3,   '},{fight=3,run=3,prey=8}},}local aU={'thrift','brave','kind','hard','jail','road','wary','merry','grump','hands','work','lone','light','ill','star','risk'}
local g={s={c={},have={},no={}}};a.Temper=g
g.KIND,g.ORDER,g.TOP=ar,aU,5
function g.has(e)return g.s.have[e]end
function g.count()local h=0;for M in pairs(g.s.have)do h=h+1 end;return h end
function g.give(e)local V=g.s.have;V[e]=a.year;local a_=ar[e][5];if a_ then V[a_]=nil end
a.log(c('Ğ¥'),c('Ğ¢LIÑwEdf')..a.lower(w(ar[e][1]))..'.')a.Past.add(c('Ğ–IáZBLf')..a.lower(w(ar[e][1]))..'.')end
g.more={}local dw={' '}
local function b0(aK)local h=0
for e in pairs(g.s.have)do h=h+(ar[e]and ar[e][3][aK]or 0)end
for M,ak in ipairs(g.more)do h=h+(ak(aK)or 0)end
return O(h)end
g.points=b0
for M,bc in ipairs({'talk','scare','caught','fight','run','sneak'})do
local ag=ac[bc]
ac[bc]=function(...)local h,aH=ag(...);local u=b0(bc)if u==0 then return h,aH end
aH=aH or{};aH[#aH+1]={u,dw,#aH+1}return F(h+u,2,95),aH
end
end
local eT=ac.prey
function ac.prey()return F(eT()+b0('prey'),15,220)end
local function aJ(f,l)g.give(l.q or'merry');return{'Ğ¢Ò^qG÷WyRCKKzFçÜæEKjVQ[.'}end
local function eo(f,l)local e=l.q or'merry'if j.try(4,12)then g.s.no[e]=1;return{'Ğœ[ùPW+ZAByFTWÿGÀzÄíySdIAà.'}end
g.give(e);return{'ÛÍepIÃ]GÀy+ZÒYFÚEÄ =NCæó'}
end
local dg={{{'ı, Ñ '},aJ,{mood=3}},{{'Ğ‘e[WWy'},eo,{stress=5}}}C.later('te_thrift:? te_brave:? te_kind:? te_hard:? te_jail:? te_road:? te_wary:? te_merry:? te_grump:? te_hands:? te_work:? te_lone:? te_light:? te_ill:? te_star:? te_risk:? te_urge:? te_idle:?',210,function()return j,c,dg,p,Z end)local aC={thrift={'poor',60},brave={'hurt',4},kind={'good',8},hard={'bad',8},jail={'cell',40},wary={'robbed',3},merry={'glad',110},grump={'sad',60},
work={'toil',130},lone={'alone',170},ill={'sick',14},star={'fame',50},risk={'swing',7},road={'towns',10},hands={'craft',75},light={'jobs',10}}g.NEED=aC
local function T(e,fo,h)if fo then local v=g.s.c;v[e]=(v[e]or 0)+(h or 1)end end
local function a1(f)local K=0;for m,s in pairs(f.crafts or{})do if m~=24 and s>K then K=s end end;return K end
local function dJ(f)local b=g.s;local v,G=b.c,b.was
local a8=(R.prisonDays or 0)>0
T('poor',f.cash<15);T('cell',a8);T('glad',(f.mood or 60)>=78 and not a8);T('sad',(f.mood or 60)<35);T('sick',(f.illness or 0)>0)T('toil',a.Jobs.current and f.energy<60)
T('alone',not a8 and not(a.Family and a.Family.p)and not(a.Pal and a.Pal.alive()))T('fame',q.S(a.hero)and ae.getFame(q.S(a.hero))>=50)if G then T('hurt',f.health<=G.h-14 and f.health<70);T('robbed',G.c>=25 and f.cash<G.c*0.45 and(b.bought or 0)<k()-7);T('swing',G.c>=100 and(f.cash>G.c*1.6 or f.cash<G.c*0.5))end
v.towns=#ab.visitedCityIds();v.craft=a1(f);v.jobs=a.Street and a.Street.get().jobs or 0
b.was={h=f.health,c=f.cash}end
local bP=C.choose
function C.choose(m)local f,v=a.person,q.S(a.hero);local n=C.q[1]local l,K,b=f.cash,v and ae.getFame(v)or 0,f.stress or 0
local J=bP(m)if J and n and f==a.person then
local u,P=f.cash-l,(v and ae.getFame(v)or 0)-K
if P>=3 and u<=0 then T('good',true)elseif P<=-3 and u>=0 then T('bad',true)end
if u<0 then g.s.bought=k()end
end
return J
end
function g.ripe()local b=g.s;if g.count()>=g.TOP then return end
local z={}for M,e in ipairs(aU)do local o=aC[e];if not b.have[e]and not b.no[e]and(b.c[o[1]]or 0)>=o[2]then local a_=ar[e][5]if not(a_ and b.have[a_]and(b.c[o[1]]or 0)<(b.c[aC[a_][1]]or 0)*1.3)then z[#z+1]=e end end end
return z[1]and z[p(#z)]end
local function aa(f)
if not f.alive then return end
dJ(f)local b=g.s
for e in pairs(b.have)do local G=ar[e]and ar[e][4];if G then for A,h in pairs(G)do f[A]=F((f[A]or 50)+h,A=='health'and 1 or 0,A=='health'and E.healthCap(f)or 100)end end end
if b.have.thrift and p(4)==1 then f.rations=B(20,(f.rations or 0)+1)end
if b.have.hands and q.S(a.hero)and(R.prisonDays or 0)==0 then f.cash=f.cash+2+p(5)end
if b.have.work and a.Jobs.current then f.cash=f.cash+y(1,O((a.Jobs.current.weeklyPay or 20)*0.06))end
if b.have.road and b.at==q.S(a.hero)then b.stay=(b.stay or 0)+1;if b.stay>45 then f.mood=y(0,(f.mood or 60)-2)end else b.at,b.stay=q.S(a.hero),0 end
if not j.free(28)or p(3)>1 then return end
local e=k()-(b.d or-999)>=120 and g.ripe()if e then b.d=k();j.push('te_'..e,{q=e})elseif b.have.light and not b.u1 and p(30)==1 then b.u1=1;j.push('te_urge')elseif b.have.risk and p(40)==1 and f.cash>=10 and k()-(b.u2 or-999)>900 then b.u2=k();local h=j.part(0.1,5,2000);j.push('te_idle',{v=h,m=a.dollars(h)})end
end
function g.lines()local W={};for M,e in ipairs(aU)do if g.s.have[e]then W[#W+1]={w(ar[e][1]),w(ar[e][2]),g.s.have[e]}end end;return W end
function g.heir()g.s={c={},have={},no={}}end
local function an()a.header(c('Ğ¥'),c('wSJBPd '))
local z=g.lines()local r=a.wrap(z[1]and c('Ğ§L*z~ÇWiFÒÚFwÄ*HZGĞ‘æCÇA ~^ôSVCÉKÿN[.')or c('ÀêBÄôDhÙDGĞ“~Í+]DFeFöFyHBACSAáÇW+.'),84,444,24)+12
for M,o in ipairs(z)do
a.card(8,r,464,92);a.bold(20,r+8,o[1],350,21);a.text(400,r+10,tostring(o[3]),60,17);a.wrapAt(o[2],20,r+38,436,21,2);r=r+98
end
a.bottom(a.go('self'))end
j.menu(function()return c('Ğ¥OLfL ')..g.count()..c('  5'),a.go('temper')end)
local function ed()a.header(c('ú '),a.person.name)local r=84
for M,ak in ipairs(bJ)do local b,eu=ak();if b then a.btn(8,r,464,66,'',eu);a.text(20,r+21,b,440,21);r=r+74 end end
a.bottom(a.go('deals'))end
d.reg('temper',{reset=function()g.s={c={},have={},no={}};j.last=-99 end,week_end=aa,
extra=function()return{s=g.s,l=j.last}end,setExtra=function(t)local b=t.s or{};b.c,b.have,b.no=b.c or{},b.have or{},b.no or{};g.s=b;j.last=t.l or-99 end,deal_cards=function(am)am[#am+1]={c('úWfOLF=FSE&'),a.go('self')}end,
screens={temper=an,self=ed},})
end
do
local a=d.V
local x,B,y,O,F=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,R,C,ae,E,j,Y=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Store
local p,Z=C.dice,j.page
local function w(s)return c(s[1],s[2])end
local function k()return a.elapsed or 0 end
local Q={s={m={},heads={},hon=0,used={}}};a.Clan=Q
local ar={mayor={'Ñ'},opus={''},rich={''},crook={'HBêÅ'},star={'öù '},poor={'SVÍÕİH'},plain={' '}}
Q.KIND=ar
function Q.hall()if not Q.l then Q.l=Y.kept('hall');local z={};for m=1,40 do if Q.l[m]then z[#z+1]=Q.l[m]end end;Q.l=z end;return Q.l end
function Q.kind()local _,f=Q.s.m,a.person
local as=a.Street and a.Street.get().rep or 0
return _.mayor and'mayor'or _.opus and'opus'or(_.top or 0)>=50000 and'rich'or((_.cell or 0)>=52 or as>=50)and'crook'or(_.fame or 0)>=60 and'star'or f.cash<40 and#a.Items.allProps()==0 and'poor'or'plain'
end
function Q.bury()local f,z=a.person,Q.hall();local bb=Q.kind();Q.s.k0=bb
for m=#z,1,-1 do if z[m].n==f.name and z[m].d==a.year and z[m].b==(f.birthY or 1900)then table.remove(z,m)end end
z[#z+1]={n=f.name,f=f.sex==2,b=f.birthY or 1900,d=a.year,k=bb,c=q.shortPlace(a.hero),w=Q.s.m.opus,g=a.gid or 0}
while#z>14 do table.remove(z,1)end
Q.l=z;Y.keep('hall',z)end
local bp=R.checkDeathBio
function R.checkDeathBio(...)local fj=R.bioSaved;local J=bp(...)if not fj and R.bioSaved then Q.bury()end
return J
end
C.later('wo_street:? wo_bust:? wo_book:? wo_chest:? wo_ghost:? wo_debt:? wo_old:? wo_thief:? wo_work:? wo_seer:? dy_will:? dy_relic:? dy_done:? dy_fail:? dy_cousin:? dy_tree:? dy_photo:? dy_sausage:? dy_rumble:?',211,function()return Q,E,j,c,a,q,p,y,B,Z end)
local function e6(dG)local h=dG*3;local b=h>=1e5 and 10000 or h>=1e4 and 1000 or 100;return B(1e6,O(h/b)*b)end
local function dz(h)return h<0 and-h or h end
function Q.honour(h)Q.s.hon=F((Q.s.hon or 0)+h,-100,100)end
local cg={watch={{'dFYjCQ'},{talk=5}},ring={{'Á*LDU'},{scare=7}},boots={{'D×ÏCYoğ'},{run=5,sneak=4}}}
a.Temper.more[#a.Temper.more+1]=function(aK)local b=Q.s;local J=b.relic and cg[b.relic];local h=J and J[2][aK]or 0
if#b.heads>0 then if aK=='talk'then h=h+b.hon/12 elseif aK=='scare'and b.hon<0 then h=h-b.hon/12 end end
return h
end
local dv={mayor=14,opus=16,rich=8,star=8,plain=3,poor=0,crook=-18}
function Q.heir(ag)local b=Q.s;local bb=b.k0 or'plain'b.heads[#b.heads+1]={n=ag.name,f=ag.sex==2,b=ag.birthY or 1900,d=a.year,k=bb,w=b.m.opus}if#b.heads>8 then table.remove(b.heads,1)end
Q.honour(dv[bb]);b.m,b.will,b.k0={},nil,nil
local v=a.person.startCid;if v then ae.addFame(v,O(b.hon/4))end
b.due=k()+5;b.r2=k()+60;b.seen=nil
end
local function en()local z=Q.s.heads;return z[#z]end
local function cZ(G,f)if G.k=='rich'then return f.cash>=G.n elseif G.k=='fame'then return q.S(a.hero)and ae.getFame(q.S(a.hero))>=G.n end
if R.legalCase or(R.prisonDays or 0)>0 or(a.Street and a.Street.get().jobs or 0)>G.n then return nil end
return a.year>=G.by
end
Q.willDone=cZ
local c4={'øO ÁğF]AoÏ'}function Q.pick()local z,W=Q.hall(),{}local f,aS=a.person,Q.s.used
for m=1,#z do local n=z[m]if n.n~=f.name and not(aS[n.n]and aS[n.n]>=2)then
local aD={}local function T(e)if not aS[e]then aD[#aD+1]=e end end
if a.year<(n.b or 0)then T('wo_seer')elseif a.year>=(n.d or 0)then
if n.k=='mayor'or n.k=='star'or n.k=='opus'then T('wo_street')end
if n.k=='mayor'or n.k=='rich'then T('wo_bust')end
if n.k=='rich'then T('wo_chest')end
if n.k=='crook'then T('wo_thief')end
if n.k=='opus'and n.w then T('wo_work')end
if n.k=='poor'then T('wo_debt')end
if n.k~='plain'and n.k~='poor'then T('wo_book')end
if a.year-n.d<55 and a.year-n.d>=3 then T('wo_old')end
T('wo_ghost');if n.k=='plain'then T('wo_debt')end
end
for M,e in ipairs(aD)do W[#W+1]={e,n}end
end
end
return W[1]and W[p(#W)]end
local function aa(f)local b=Q.s;local _=b.m
if not f.alive then return end
_.top=y(_.top or 0,x(f.cash));if(R.prisonDays or 0)>0 then _.cell=(_.cell or 0)+1 end
if ae.mayorCid>0 then _.mayor=1 end
local v=q.S(a.hero);if v then _.fame=y(_.fame or 0,ae.getFame(v))end
local A=en()if A and b.due and k()>=b.due and j.free(0)then
local h=y(2000,e6(f.cash));if j.push('dy_will',{n=A.n,f=A.f,v=h,m=a.dollars(h)})then b.due=nil end;return
end
if A and b.r2 and k()>=b.r2 and not b.due and j.free(7)then if j.push('dy_relic',{n=A.n,f=A.f})then b.r2=nil end;return end
local G=b.will
if G and A then
local ad=cZ(G,f)if ad and j.free(7)then if j.push('dy_done',{n=A.n,f=A.f})then b.will=nil;a.Past.add(c('øîWtApKU.'),true)end;return
elseif(ad==nil or a.year>G.by)and j.free(7)then if j.push('dy_fail',{n=A.n,f=A.f})then b.will=nil end;return end
end
if not j.free(35)or k()<150 or p(6)>1 then return end
if A and k()-(b.fd or-999)>500 then
local z={};for M,e in ipairs({'dy_cousin','dy_tree','dy_photo','dy_sausage','dy_rumble'})do if not b.used[e]then z[#z+1]=e end end
if z[1]then
local e=z[p(#z)];local h,cu=A.n,A.f;if e=='dy_cousin'or e=='dy_rumble'then h,cu=a.Foe.somebody(nil,p(2)==1)end
local s=j.part(0.03,12,2500);if j.push(e,{n=h,f=cu and true or false,v=s,m=a.dollars(s)})then b.fd,b.used[e]=k(),1 end;return
end
end
if k()-(b.wd or-999)>420 then
local o=Q.pick()if o then
local n=o[2];local s=o[1]=='wo_chest'and 90+p(200)or j.part(0.02,6,300)
if j.push(o[1],{n=n.n,f=n.f and true or false,v=s,m=o[1]=='wo_work'and tostring(n.w)or o[1]=='wo_seer'and w(c4)or a.dollars(s)})then b.wd=k();b.used[o[1]]=1;b.used[n.n]=(b.used[n.n]or 0)+1;a.Past.add(c('÷+*Hh&f')..n.n..'.')end
end
end
end
local dx={rich={'øî:RÖ'},fame={'øîfÃ]DI50PWØÁİe'},pure={'øî:@[INÍÕWBA]Ï@S'}}
local function dX(...)return(d.F[8023]or d.cold(8023,function()return Q,ar,c,cg,w,a,dx,dz,x,y,B end))(...)end
j.menu(function()if#Q.s.heads>0 then return c('Ğ : ')..a.Family.surname(a.person.name,false)..c('ãôÃI')..Q.s.hon,a.go('house_tree')end end)
d.reg('clan',{reset=function()Q.s={m={},heads={},hon=0,used={}};Q.l=nil end,week_end=aa,extra=function()return{s=Q.s}end,setExtra=function(t)local b=t.s or{};b.m,b.heads,b.used,b.hon=b.m or{},b.heads or{},b.used or{},b.hon or 0;Q.s=b end,screens={house_tree=dX},
})
end
do
local a=d.V
local x,B,y,O,F=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,R,C,ae,E,j=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale
local p,Z=C.dice,j.page
local function w(s)return c(s[1],s[2])end
local function k()return a.elapsed or 0 end
local g={s={}};a.Secret=g
local function eB(h)g.s.q=F((g.s.q or 0)+h,0,100);return h>0 and c(' ÷ .')or''end
local function e8()return(g.s.q or 0)>=55 end
local function eA(e0,el,H)a.Know.addContact(g.s.p or'?',c(e0,el),q.S(a.hero)or 1,H or 60)end
local U={med={{'ÀXVoB+J='},{'øBC@NDBKVoB+J=GĞœÈVjMFwËZBÆFAThO HNôË.'},{'÷OÈ öSH'}},
doc={{'Ğ§ '},{'õPhNzCKÿUB~ÆÊGĞ§LZBÅFÈÑŠJGÀpFVjÇFÒY@UIUIeZ[.'},{'Ğ   '}},
twin={{'ş-wP Ùù^'},{'õWÓ+tİeCPiAKeJpFñïAi@Xq=ò UtGÛÒiRÚBÉÙ.'},{'Ğ dOÈzÕ'}},
pay={{'øÃÏhà~NS'},{'şö ÓUIi*z~M*L~ÍÕ UGøB×CÎB~ÜVfûĞ–MüGÀL@HMWZC Tİ~^.'},{'÷+ÖBK'}},
}local aU={'med','doc','twin','pay'}g.LIST,g.ORDER=U,aU
C.later('sq_med1:? sq_med2:? sq_med3:? sq_med:? sq_doc1:? sq_doc2:? sq_doc3:? sq_doc:? sq_twin1:? sq_twin2:? sq_twin3:? sq_twin:? sq_pay1:? sq_pay2:? sq_pay3:? sq_pay:?',212,function()return j,c,g,a,p,eA,eB,y,B,Z,e8 end)
local function bB(e)local b=g.s;local s=b.k=='pay'and(e=='sq_pay'and 900+p(12)*100 or 10+p(20))or nil;return j.push(e,{n=b.p,f=b.f and true or false,v=s,m=s and a.dollars(s)or nil})end
local function dC(f)local h,A=a.Foe.somebody(nil,p(2)==1);local e=aU[p(4)]
if e=='pay'then h,A=a.Foe.somebody(nil,false)elseif e=='med'then h,A=a.Foe.somebody(nil,true)elseif e=='doc'then h,A=a.Foe.somebody(nil,false)elseif e=='twin'then h,A=a.Foe.somebody(nil,f.sex==2)end
g.s={k=e,n=0,q=0,p=h,f=A,next=k()+250+p(300)}a.log(c('Ğ¢'),w(U[e][1])..'. '..w(U[e][2]))
end
function g.advance()local b=g.s
if not bB('sq_'..b.k..(b.n<3 and b.n+1 or''))then return false end
b.n=b.n+1;b.next=k()+420+p(500);return true
end
local function aa(f)local b=g.s
if not f.alive or b.none or b.fin then return end
if b.n==4 and not b.fin and not C.q[1]then b.n=3 end
if not b.k then if k()>=(b.wait or 60)and j.free(20)then dC(f)end;return end
if k()>=b.next and j.free(24)and b.n<4 then g.advance()end
end
function g.search(...)return(d.F[8024]or d.cold(8024,function()return d,j,c,R,g,w,a,q,p,B,k end))(...)end
function g.heir()g.s={none=p(2)==1 or nil,wait=k()+500}end
local c7={{'Ğ¢ÆàFÉKäÿp.'},{'ÛŞòOqáJpIy.'},{'ÀOB=dFAÄ hO.'}}
local function an(...)return(d.F[8025]or d.cold(8025,function()return c7,c,U,g,C,w,a,x,B,k end))(...)end
local eD=a.Story.epitaphLine
function a.Story.epitaphLine()local l,b=eD(),g.s;if not b.k then return l end
local K=c('Ğ¢ û')..w(U[b.k][1])..(b.fin and b.fin>=2 and c('ü .')or c('ü áJdI].'))return l and l..' '..K or K
end
a.Tale.menu(function()local b=g.s;if b.k then return c('Ğ¢: ')..a.lower(w(U[b.k][1]))..(b.fin and''or' Â· '..B(3,b.n)..'/3'),function()g.say=nil;a.screen='secret'end end end)
d.reg('secret',{reset=function()g.s,g.say={wait=40+p(120)},nil end,week_end=aa,extra=function()return{s=g.s}end,setExtra=function(t)g.s,g.say=t.s or{wait=k()+60},nil end,screens={secret=an},})
end
do
local a=d.V
local x,B,y,O,F=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,R,C,ae,E,j=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale
local p,Z=C.dice,j.page
local function w(s)return c(s[1],s[2])end
local function k()return a.elapsed or 0 end
local g={s={did={},due={}}};a.Fork=g
local function ek(e,r,l)local u=g.s.due;u[#u+1]={k=e,d=k()+r*365+p(700),n=l.n,f=l.f and true or false}end
local function e4(m,h)local f=a.person;f.stats[m]=F((f.stats[m]or 5)+h,1,10)end
local function eG(b)a.Past.add(b,true)end
C.later('fk_fire:? fk_fire1:? fk_fire2:? fk_sign:? fk_sign1:? fk_sign2:? fk_med:? fk_med1:? fk_med2:? fk_card:? fk_card1:? fk_card2:? fk_door:? fk_door1:? fk_door2:?',213,function()return E,j,c,ae,a,q,p,ek,eG,y,B,Z,e4 end)
local function fm(e)return function()g.s.w={k=e,y=a.year+20,b=a.year,c=a.person.cash};return{'şuñ sUFÌ*HD:Pi FLÕ@ÊùÈNGÀJuWäZFÉäÿCAKçQ.'}end end
C.later('le_write:? le_yes:? le_no:?',214,function()return c,g,a,Z,fm end)
local c_={rich={'ûøCA+Ïü'},love={'ûøCá×[P ~]Ãü'},road={'ûĞ£ ü'},pure={'ûúD×[ôSV^ü'}}function g.kept(...)return(d.F[8026]or d.cold(8026,function()return a end))(...)end
local cb={'fk_fire','fk_sign','fk_med','fk_card','fk_door'}g.FORKS=cb
local function aa(f)local b=g.s
if not f.alive then return end
local bn=E.age(f)if not j.free(24)then return end
if not b.w and not b.wrote and bn>=16 and bn<=34 and k()>=60 and p(8)==1 then if j.push('le_write',{})then b.wrote=1 end;return end
if b.w and a.year>=b.w.y then local G=b.w;b.w,b.w0=nil,G;j.push(g.kept(G)and'le_yes'or'le_no',{m=w(c_[G.k])});return end
for m,n in ipairs(b.due)do if k()>=n.d then
local s=j.part(0.05,60,4000);if j.push(n.k,{n=n.n,f=n.f,v=s,m=a.dollars(s)})then table.remove(b.due,m)end;return
end end
local h=0;for M in pairs(b.did)do h=h+1 end
if h<3 and bn>=19 and bn<=62 and k()-(b.fd or-2000)>=2200 and k()>=400 and p(20)==1 then
local z={}for M,e in ipairs(cb)do if not b.did[e]and not((e=='fk_fire'or e=='fk_card')and f.cash<60)then z[#z+1]=e end end
local e=z[1]and z[p(#z)];if not e then return end
local s=e=='fk_fire'and y(40,x(f.cash*0.7))or e=='fk_card'and y(30,x(f.cash*0.6))or e=='fk_sign'and j.part(0.6,200,15000)or j.part(0.15,80,3000)local l,A=a.Foe.somebody(nil,p(2)==1)if j.push(e,{n=l,f=A and true or false,v=s,m=a.dollars(s)})then b.did[e],b.fd=a.year,k()end
end
end
function g.heir()g.s={did={},due={}}end
d.reg('fork',{reset=function()g.s={did={},due={}}end,week_end=aa,extra=function()return{s=g.s}end,setExtra=function(t)local b=t.s or{};b.did,b.due=b.did or{},b.due or{};g.s=b end,})
end
do
local a=d.V
local x,B,y,O,F=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,R,C,ae,E,j=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale
local p,Z=C.dice,j.page
local function w(s)return c(s[1],s[2])end
local function k()return a.elapsed or 0 end
local g={s={}};a.Opus=g
local U={{id='book',c={15,13},t={'Ğ ^× Eç'},x={'ş&FYjöÍÔôMÈrÕèqàDIKİXV.'},
s={{'ÀLÊ Ñ„Os'},{'Ğ“HFYjRCN['},{'÷L+=FCCÔ'},{'ÛLÔI'},{'ÀÓ+ÒT'}}},
{id='clock',c={7,3},t={'Ğ§dWÒ×ùöÿé++t'},x={'Ğ‘UÏCdGõrUIÄ~Mé++IA×ùNFr]IæE×N[.'},
s={{'Ğ§LÁëQL'},{'÷tY ÃLÁ]'},{'Ğœ'},{'Ğ‘FYßYeEÉOÊö'},{'À~ÇIÆö'}}},{id='cure',c={12,13},t={'Ğ›TDEY TPÒ×'},x={'úRÎETNrDOÏGĞ“VjÇFGĞ“VjÇÒFwÉäVJ.'},
s={{'÷eÍ]*ÌU'},{'Ğœ '},{'ĞœIËZBäÑ„ÌO'},{'÷wyHæù'},{'ì~qLÊ*'}}},
{id='bridge',c={21,4},t={'ĞœáFYjhKÁ'},x={'Ğ§LÕ ËFCAáBCÔuÙGøBNÅ ÑYÍN*NFÌAÉM[PÒH.'},
s={{'÷äÖ ğ'},{'ú'},{'Ğ¢'},{'ÀHÈLÕéáW='},{'ÀLÊRY'}}},{id='song',c={25,23},t={'úLB ~]hTDöÙ'},x={'õÁPLÁföVFLFjGĞ“àïö*öP+Á TDö.'},
s={{'ĞœS~W Ë&'},{'øAWiö TDöö'},{'Ğ¥jRCÁ['},{'Ğ NùÍÕWN'},{'À'}}},{id='tree',c={8,20},t={'Ğ¯uFYO ùNÁ '},x={'÷jFYeEÉÊNGÛPSAÎEEÉAKMCË.'},
s={{'ıÃAzØ'},{'À '},{'ş'},{'ú ù'},{'Ğ¯'}}},}g.LIST=U
local function aW()return U[g.s.k or 0]end
local function aF(u)local f=a.person;return y(E.craftLevel(f,u.c[1]),x(E.craftLevel(f,u.c[2])*0.8))end
g.skill=aF
local aC=35
local function b3(h)g.s.q=F((g.s.q or 40)+h,0,100);return h>0 and c(' Ğ YBDJBó')or h<0 and c(' Ğ YBKDOJ.')or''end
C.later('op_doubt:? op_fire:? op_rival:? op_money:?',215,function()return j,c,g,a,q,p,y,Z,b3 end)
local ch={book={{'ş& ËZA~o=ùÈSVGıÇIRFyrLNITÑ„GıØCäAAz~ÇßPi*ENñi.'},{'şMRpJfûÀHTüGĞ­wBKJ.'},{'õ@UIÄ~BKÁ@çFA&wÉOå uGõrÕè*HÕöWØAD×ù.'}},
clock={{'Ğœ++IÄSPrUIAsDGĞ¢×ùöÒLIXFØÅRÎ.'},{'Ğœ++I×ùNFYRt]EHNGĞ“eröZ ÎEUÜBÑ.'},{'õÌIe DW Yå ^GĞœ++ID×ùJFKuZ[ FÔ[@NFKï.'}},
cure={{'şSIáJ[FQEäJBYGõi*ÔÍà~ÏCTó'},{'À^ÚNWtA@[GúDJÏCHCVjÇFwË].'},{'õLÄCBDENPÒÉGĞ›öAÄ~ÇRörQ.'}},
bridge={{'Ğœá DMqXMGõWZÏPNLRt]EjM.'},{'ĞœárÁ ~ïRYGøDHÿİVjMFwÑwûüFA~M ÁWQ.'},{'õNLrFAá sSGĞ˜Ø á×VZ F Ëq=S Áë.'}},
song={{'ÀÙídIÒNt FCLGşDö@LJdIC.'},{'Ğ¥òDGÀOèFNIEÎó'},{'ÀÓCK+ÎEèBXòoÔGÀY^PÌIJrÁ@^hAyWØATDöÙ.'}},
tree={{'Ğ¯u ùNÁFTPFéGøEÄWRhOVzÊNFAuBN.'},{'õ ÊCODZ[ ~o ùNêGĞ•EOA Ñ„=.'},{'÷ÎFÆASCLØFYßYeEN N^GĞ›öAARtPöR.'}},
}C.later('op_last:?',216,function()return g,Z end)function g.finish(...)return(d.F[8027]or d.cold(8027,function()return c,g,ae,ch,w,a,q,F,aW,p,x,aF end))(...)end
local function cL()local b=g.s;return b.k and not b.fin and not b.turn and k()-(b.did or-99)>=7 end
function g.start(m)local u=U[m];if g.s.k and not g.s.fin then return false end
if aF(u)<aC then a.err=c('÷=JB=MÌItÌGøÜ')..aC..c('  100,   ')..aF(u)..'.';return false end
return d.tx(function()local ag=g.s;g.s={k=m,st=1,pr=0,q=38+x(aF(u)/8),since=k(),inc=ag.inc,left=ag.left};a.log(c('ı '),w(u.t)..'. '..w(u.s[1])..'.');a.Past.add(c('øQESE&f')..w(u.t)..'.');return true end)
end
local function a1(u)return 42+x(aF(u)*0.45)end
local function cT(h,o)local b,u=g.s,aW();b.did=k();b.pr=b.pr+h;if o<0 or b.q<a1(u)then b3(B(o,o<0 and o or a1(u)-b.q))end
E.gainCraft(a.person,u.c[1],1)if b.pr>=100 then b.pr=100;b.turn=k()+1 end
end
function g.work(...)return(d.F[8028]or d.cold(8028,function()return d,j,c,R,g,a,aW,p,x,B,k,b3,cL,aF,cT end))(...)end
function g.fee()return j.part(0.02,6,400)end
local dt={'op_doubt','op_fire','op_rival','op_money'}local function aa(f,aE)local b=g.s;if not f.alive then return end
if(b.left or 0)>0 then b.left=b.left-1;f.cash=f.cash+(b.inc or 0)end
local u=aW();if not u or b.fin then return end
if b.auto and cL()and(R.prisonDays or 0)==0 and q.S(a.hero)and f.energy>=45 then f.energy=f.energy-10;cT(4+x(aF(u)/40),p(3)==1 and 1 or 0)end
if b.turn and k()>=b.turn and(b.st==5 and not C.q[1]and q.S(a.hero)and(R.prisonDays or 0)==0 or j.free(14))then
local s=b.st==4 and j.part(0.5,250,20000)or j.part(0.05,15,1500);local h,A=a.Foe.somebody(nil,p(2)==1)local e=b.st==5 and'op_last'or dt[b.st]if j.push(e,{n=h,f=A and true or false,m=w(u.t),v=s,s2=a.dollars(s)})then if b.st<5 then b.st=b.st+1;b.pr=0;b.turn=nil;a.log(c('ı '),w(u.s[b.st])..'.')end end
end
end
function g.heir()local b=g.s;g.s={inc=b.inc,left=b.left}end
local function b_(...)return(d.F[8029]or d.cold(8029,function()return E,c,U,g,aC,w,a,aF end))(...)end
local function an(...)return(d.F[8030]or d.cold(8030,function()return d,c,g,ch,w,a,F,aW,x,y,k,b_ end))(...)end
j.menu(function()local b,u=g.s,aW()return u and c('ıSE&f')..a.lower(w(u.t))..(b.fin and''or' Â· '..b.st..'/5')or c('ıSE&:PO'),function()g.say=nil;a.screen='opus'end end)
d.reg('opus',{reset=function()g.s,g.say={},nil end,week_end=aa,extra=function()return{s=g.s}end,setExtra=function(t)g.s,g.say=t.s or{},nil end,screens={opus=an},})
end
do
local a=d.V
local x,B,y,O,F=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,R,C,ae,E,j,Y=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Store
local p=C.dice
local function w(s)return c(s[1],s[2])end
local function k()return a.elapsed or 0 end
local U={{id='zero',t={'÷ '},x={'úÈÁ@EAABÇIN NI$3000.'},go=function(f)f.cash=0 end,f=function(f,l)if f.cash>=3000 then return true end;if k()-l.d>1826 then return false end end},
{id='pure',t={'Ğ§DCÅğ'},x={'ıÊùÈNÍÕWèFöq]Ï@S.'},f=function(M,l)if R.legalCase or(R.prisonDays or 0)>0 or(a.Street and a.Street.get().jobs or 0)>l.j then return false end;if k()-l.d>=7305 then return true end end},
{id='home',t={'ı'},x={'ÀÇ=ùÈNRCKğÈeFCÄWd.'},f=function(M,l)if q.S(a.hero)~=l.c then return false end;if k()-l.d>=5479 then return true end end},
{id='road',t={'À-'},x={'Ğ—B[INrÈ@UùQAKSU.'},f=function(M,l)if#a.Know.visitedCityIds()>=B(12,l.n)then return true end;if k()-l.d>3652 then return false end end},
{id='kids',t={'Ğ‘æhDX'},x={'ÛODÖNñ@N.'},f=function(f)if#a.Family.kids>=4 then return true end;if E.age(f)>60 then return false end end},{id='mayor',t={'Ğœ Ñ'},x={'÷ÈÑH@EzùQAÃAN.'},f=function(f)if ae.mayorCid>0 then return true end;if E.age(f)>=36 then return false end end},
{id='free',t={'õæ=*ù'},x={'ıUùÈNÍÕRJ&íAJV×.'},f=function(M,l)if a.Jobs.current then return false end;if k()-l.d>=4383 then return true end end},{id='ace',t={'ĞœDLëCD'},x={'ıVÃA~ÜtÌEED.'},f=function(f)for e,s in pairs(f.crafts or{})do if e~=24 and s>=100 then return true end end;if E.age(f)>70 then return false end end},
{id='rich',t={'Ğ§NñIZÙ='},x={'ıLÈßSC$250 000.'},f=function(f)if f.cash>=250000 then return true end end},{id='old',t={'õ '},x={'ıçÖEÓ[AÇ.'},f=function(f)if E.age(f)>=85 then return true end end},
}local g={s={}};a.Dare=g
g.LIST=U
function g.stars()if not g.st then g.st=Y.kept('dares')end;return g.st end
function g.open()return not g.s.k and k()<=90 and#(a.Clan and a.Clan.s.heads or{})==0 end
function g.take(m)local u=U[m];if not g.open()then return false end
return d.tx(function()local h=0;for M,H in ipairs(q.Cities())do if not H.ghost then h=h+1 end end
g.s={k=m,d=k(),c=q.S(a.hero),j=a.Street and a.Street.get().jobs or 0,n=y(3,h-1)}if u.go then u.go(a.person)end
a.log(c('Ğ˜'),w(u.t)..'. '..w(u.x));return true
end)end
local function eP(be)local b=g.s;local u=U[b.k];b.st=be and 2 or 1
if be then
local as=g.stars();local eL=not as[u.id];as[u.id]=(as[u.id]or 0)+1;Y.keep('dares',as);if eL and a.Odds then a.Odds.xp(60)end
a.Past.add(c('Ğ˜&CäUf')..w(u.t)..'.',true);a.log(c('Ğ˜'),w(u.t)..c('fÕBÊF=Îè.'));ae.addFame(q.S(a.hero)or 1,8)
else a.log(c('Ğ˜'),w(u.t)..c(':RCÄGĞ–IäXN[ÍÕ MS.'))end
end
local function bp(aE)local b,f=g.s,a.person;if not b.k or b.st or not f.alive then return end
local J=U[b.k].f(f,b);if J==nil then return end
eP(J);if aE then aE.stopReason=J and c('Ğ˜&CäUf')..w(U[b.k].t)or c('Ğ˜&CjÊ]')end
end
g.check=bp
function g.heir()g.s={}end
local function cS(t,r,J,es)
local ah={}for m=0,10 do local l=-math.pi/2+m*math.pi/5;local o=m%2==0 and J or J*0.42;ah[#ah+1]=t+o*math.cos(l);ah[#ah+1]=r+o*math.sin(l)end
if es then for e=1,#ah-2,2 do for i=0,3 do local A=i/4;a.line(t+(ah[e]-t)*(1-A),r+(ah[e+1]-r)*(1-A),t+(ah[e+2]-t)*(1-A),r+(ah[e+3]-r)*(1-A))end end
else for e=1,#ah-2,2 do a.line(ah[e],ah[e+1],ah[e+2],ah[e+3])end end
end
local function dR(...)return(d.F[8031]or d.cold(8031,function()return c,U,g,w,a,cS end))(...)end
local dd={mayor={{'Ğ“  '},{'şoN*DFd Ô'}},opus={{'úDJdIÿ'},{'ĞœDLPSëoÔ'}},
rich={{'Ğ‘ÚQDEáJÓI^'},{'ş×VÒiRN'}},crook={{'õÌIeWMWK]'},{'ÀXù*pJBUê'}},star={{'Ğ—'},{'Ğ—JRCO~M['}},
poor={{'øÎEÉáJÓFHCeWV'},{'Ğ£ÁôSVW@Ä T×^'}},plain={{'÷Ó+AiNZAo'},{'Ğ§ '}},
}local dk={mayor={'ûĞ¯*AÁÍACFÜu YÍ J TöüFVjM@j&.'},opus={'ûĞ¯WäZFæEáJÓGĞœÉYNZfÿÁôÔ-ÔGıÊùÈNüFVjMWÓ+.'},
rich={'ûĞ§ÄCèò]FEùUGĞœ ÑwÊJüFVjM Ñ„ù×.'},crook={'ûĞœAdPLïpIEKG÷ spFwuAQüFVjMW.'},
star={'ûĞ¯ÍëPDUGıCÆFCäDEKËòüFVjMru&.'},poor={'ûĞœÉYòK+&*HêGĞ¯ÒæEK^rFwK+&üFVjMéJ.'},
plain={'ûşCÔEßòÅ@ÅG÷Î~ ßï@ñüFVjMrJu.'},}local ac={};a.Obit=ac
function ac.score(...)return(d.F[8032]or d.cold(8032,function()return E,g,a,F,x,y,B end))(...)end
function ac.came()
local h=1;for M,v in ipairs(a.Know.contacts)do if(v.trust or 0)>=30 then h=h+1 end end
local A=q.S(a.hero)and ae.getFame(q.S(a.hero))or 0
return h+#a.Family.kids+(a.Family.p and 1 or 0)+(a.Pal and a.Pal.alive()and 1 or 0)+y(0,A)*4+(a.Foe and a.Foe.e and 1 or 0)end
local du={{85,{'Ğ–FEYe*Ôß&'}},{65,{'Ğ‘ '}},{45,{'Ğ¥ '}},{25,{'ú= FB ÿÁrpQ'}},{0,{'şeğhLV'}}}
function ac.verdict(h)for M,s in ipairs(du)do if h>=s[1]then return w(s[2])end end end
local function fg(...)return(d.F[8033]or d.cold(8033,function()return c,w,a end))(...)end
local function an(...)return(d.F[8034]or d.cold(8034,function()return dd,E,c,U,R,g,ac,dk,w,a,q,x,y,cS,fg end))(...)end
j.menu(function()local b=g.s;return b.k and c('Ğ˜: ')..a.lower(w(U[b.k].t))..(b.st==2 and c('ã*HU')or b.st==1 and c('ãWjÊ]')or'')or c('Ğ˜'),a.go('dares')end)
d.reg('obit',{reset=function()g.s,g.st={},nil end,week_end=function(M,aE)bp(aE)end,extra=function()return{s=g.s}end,setExtra=function(t)g.s=t.s or{}end,deal_cards=function(am)if g.open()then table.insert(am,B(#am+1,3),{c('Ğ˜&:PÇI~ÜÆ'),a.go('dares')})end end,
screens={obit=an,dares=dR},})
end
do
local a=d.V
local x,B,y,O,F=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,R,C,ae,E,j,ac=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Odds
local p,Z=C.dice,j.page
local function w(s)return c(s[1],s[2])end
local function k()return a.elapsed or 0 end
local g={s={crew={},plan={}}};a.Heist=g
local a4={{'õÿ'},{'Ğ‘'},{'÷'},{'õ'}}local bl={{{'=DÊNFÚBDO]'}},{{'M[ÒtY'}},{{'ÎBÍÔLH^'}},{{'ñMW='}},
{{'TN YPXU'}},{{'N DAÆT'}},{{'jMPWy'}},{{'ÉÁ*EÇ&ùi'}},}local bm={{{''},1,3},{{'ö'},2,5},{{''},3,1}}
local U={{id='train',t={'ÀVhKÕ'},x={'Ğ Pé[ù uPÕÁ JV×CùShêÅGúOÆONP@^].'},loot=7000,base=46,gear=400,
a={{'÷ù'},{'õuWWÑ„^'},{'Ğœ'}}},{id='casino',t={'şoEûĞ¤j=ü'},x={'ıUAMöPrJFKWùUFCKöGĞ§tİHCÌFtÍæCÄÅT.'},loot=11000,base=40,gear=900,
a={{'Ğ—'},{'À'},{'Ğ§Á '}}},{id='museum',t={'Ğ û÷ÕB^U×ü'},x={'şiUIİX]CùEK D^FÃIDehA~o UI&QSÏhY.'},loot=17000,base=33,gear=1500,
a={{'ş'},{'Ğ— '},{'ş'}}},{id='mint',t={'ĞœuNÏ@j'},x={'Ğ¢i@Sö@UGĞ‘J]GĞ•ÿÁRwÉ~Z YBé^FACKÇrt.'},loot=32000,base=22,gear=3500,
a={{'À'},{'À ù'},{'÷'}}},}g.LIST,g.ROLE,g.WAY,g.QUIRK=U,a4,bm,bl
local function cz(f,h)f.health=y(6,f.health-h)end
local function al()return U[g.s.k or 0]end
local function cR(H)return B(q.Cities()[H]and q.Cities()[H].class or 1,5)end
function g.able()return E.age(a.person)>=18 and k()-(g.s.last or-9999)>=1800 end
function g.close(ev)local b=g.s;g.s={open=b.open,n=b.n,last=ev and k()or b.last,due=b.due,crew={},plan={}}end
function g.chance(aw,G)local b,u=g.s,al();if not u then return 50 end
local o=bm[G];local aQ=b.crew[o[2]];local e_={{k=o[3],w=2},{aQ and(aQ.s-5)*3 or-18,aQ and{'SVëØÁéÃ'}or{''}},{(b.sc or 0)/7,{''}},{b.plan[aw]==G and 6 or-6,b.plan[aw]==G and{' '}or{' '}},
{-(b.al or 0)*9,{''}},{(aw*7+G*5+(b.seed or 0))%3*8-8,{'iEÃ'}}}return ac.calc(u.base,e_,8,90)end
local db={{{'Ğ—iêPïqYå[G÷ePEÉîJ ûdü.'},{'Û*HAÒFwK^WiA^ZpFAAi.'},{'øATGĞ¢æEßÚ-wJE YFÒôdi.'}},
{{'õd*oABäñËqKJVJpIÆ=JDØGÛ yÿòOyO[.'},{'Ğ§LÕ*ÇIoÔ O&Wi@LJPi@ñIAKîJ Ñ„YÚOÑ„AN.'},{'ûÛ Y ÷tÁ=?ü ûúRÎüGøwÉ=NFwh÷tÁFÜu UIKÚ.'}},
{{'ıñIÄBÃCß[^GúOÆKYSBÆÁqZBÉQ[.'},{'õÁ sEÇIËGõÓtIR pòÄöQS.'},{'Ğ¢HWò CÑ„iGúoräZrfÒó'}},
}local c0={{{'Ğ¢EÉÄfJE+HGúÜJEXFEt DUT.'},{'úí^JdGÛ YåAñIÅFuBBÉsLGøEÑwJ.'}},
{{'û÷tÁŞLP*H^İ~üFîJ O&qKï[ß uË.'},{'Ğ£áVLUCîJÓIutU^PÍ×öGõd*HDZFÜsKZ.'}},
{{'÷UBîJdIGĞ“ DFT YßXêXFoÔÒz.'},{'Ûr+ZFÜUIHGõWÓ+t@^CsANqs~HJ.'}},
}local function aw(m,G)return function()local b=g.s;if not al()then return{'øICuZd.'}end
local ad=p(100)<=g.chance(m,G);local aQ=b.crew[bm[G][2]]local aA=w(ad and db[G][p(3)]or c0[G][p(2)])if ad then b.won=(b.won or 0)+1 else b.al=(b.al or 0)+(G==3 and 2 or 1);if aQ and p(2)==1 then aA=aA..' '..aQ.n..': '..w(bl[aQ.q][1])..'.'end end
b.act=m+1
if m<3 then g.next('he_'..al().id..(m+1))elseif(b.al or 0)>=1 then g.next('he_run')else g.next('he_split')end
return aA
end end
local function fk(m,l,K,v,bU)return{{l,aw(m,1),bU},{K,aw(m,2),bU},{v,aw(m,3),bU}}end
local da={stress=4,energy=-5}
C.later('he_train1:? he_train2:? he_train3:? he_casino1:? he_casino2:? he_casino3:? he_museum1:? he_museum2:? he_museum3:? he_mint1:? he_mint2:? he_mint3:?',217,function()return da,Z,fk end)
local function cp(f)local b=g.s;local u=al()or U[1]j.case({'úOUCT'},500,({1300,1700,2000,2900})[b.k or 1]);if R.legalCase then R.legalCase.dueDay=k()+4 end
f.stress=B(100,(f.stress or 0)+25);a.Past.add(c('Ğ‘æCÚOUCäJZÓf')..w(u.t)..'.',true);g.close(true)
end
local function eq(a6,aJ,cl)return function(f)local b=g.s;if not al()then return{'ÀÚuŞJBÕPd.'}end
local bt=b.crew[4];local h=F(a6+ac.s(3)*2+ac.s(2)*2+(bt and bt.s*4 or 0)-(b.al or 1)*8-(b.k or 1)*4,8,85)
if p(100)<=h then b.keep=aJ;g.next('he_split');return bt and c('÷U YDò ğGĞ—BÅÁ ')..bt.n..c('FÑwEKçCÆKÁ.')or{'ÛÍòFwyÚòyDUïöÒU.'}end
if cl then cz(f,cl)end
cp(f);return{'Ğ¤=AE DeG÷+VQSIîJfûşOØüFAKäZ ÅğGĞ‘NW.'}end end
C.later('he_run:?',218,function()return c,U,g,ac,a,q,cp,p,x,eq,k,Z end)
function g.take()local b,u=g.s,al();return u and O(u.loot*(0.4+0.2*(b.won or 0))*(b.keep or 1)/100)*100 or 0 end
local function ba(...)return(d.F[8035]or d.cold(8035,function()return c,U,g,ac,w,a,q,p,x,B,k,al end))(...)end
C.later('he_split:? he_loud:? he_cop:? he_back:? he_rage:? he_call:?',219,function()return j,c,g,ac,a,p,ba,x,cz,B,k,Z end)
function g.next(e)local b=g.s;b.at=e;b.atd=k();return g.show()end
function g.show()local b=g.s;local l={c=q.S(a.hero)or b.cid or 1}if b.at=='he_split'then l.v=g.take();l.m,l.s2=a.dollars(l.v),tostring(b.cut or 40)end
if C.push(b.at,l)then b.at=nil;a.screen='scene';return true end
end
local function ao()local b=g.s;if(R.prisonDays or 0)>0 or q.S(a.hero)~=b.cid then a.err=c('ı ÑÚE=EIİef')..q.title(q.Cities()[b.cid or 1])..'.';return false end;return true end
function g.start(e)local u,v=U[e],q.S(a.hero);if not v or(R.prisonDays or 0)>0 or not g.able()or g.s.k then return false end
if e>=3 and cR(v)<3 or e==2 and cR(v)<2 then a.err=c('õÒ^éJU^İeCÑÚENGøUİeræó');return false end
return d.tx(function()local b=g.s;b.k,b.cid,b.crew,b.plan,b.sc,b.cut,b.al,b.won,b.seed,b.since=e,v,{},{},0,40,0,0,p(97),k();g.cand=nil;a.log(c('Ğ‘æ OY'),w(u.t));return true end)
end
function g.cut(h)local b=g.s;b.cut=F((b.cut or 40)+h,b.low or 10,80);if h<0 and b.low and b.cut<=b.low then a.err=c('ĞœUCSfDæECyÿò^×ó')end end
function g.hire(...)return(d.F[8036]or d.cold(8036,function()return d,c,g,ac,bl,w,a,F,p,x,ao,y,k end))(...)end
function g.fire(J)local b=g.s;if b.crew[J]then d.tx(function()g.say=b.crew[J].n..c('Ş~MqyÿNéXQ.');b.crew[J]=nil;return true end)end end
function g.scout(...)return(d.F[8037]or d.cold(8037,function()return d,c,g,ac,w,a,q,p,x,ao,y,B,k end))(...)end
function g.way(m)local b=g.s;b.plan[m]=(b.plan[m]or 0)%3+1 end
function g.ready()local b=g.s;local h=0;for M in pairs(b.crew)do h=h+1 end;return b.k and h>=3 and b.plan[1]and b.plan[2]and b.plan[3]and true or false,h end
function g.go()local b,u,f=g.s,al(),a.person;if not u or not ao()then return false end
if not g.ready()then a.err=c('øÏ YÍÒHCA×ëTh.');return false end
if f.energy<35 then a.err=c('÷=JBÄMÌ:RÜ35Í~HD.');return false end
if j.need(f,u.gear)or not a.Week.spend(240)then return false end
return d.tx(function()f.cash=f.cash-u.gear;b.act,b.al,b.won,b.keep,b.hero=1,0,0,nil,nil;return g.next('he_'..u.id.. 1)end)end
local function aa(f)local b=g.s;if not f.alive then return end
if b.at and not C.q[1]and q.S(a.hero)and(R.prisonDays or 0)==0 then g.show();return end
if b.k and(b.act or 0)>0 and not b.at and not C.q[1]then g.close(true);return end
local n=b.due;if n and k()>=n.d and(j.free(10))then if j.push(n.k,{n=n.n,f=n.f,v=n.v,m=a.dollars(n.v)})then b.due=nil;b.who=n.n end;return end
if b.k and k()-b.since>540 then a.log(c('Ğ‘æ OY'),c('Ğ–òÙ^@XF^×BOd.'));g.close();return end
local as=a.Street and a.Street.get()if not b.open and not b.asked and E.age(f)>=20 and f.cash>=300 and j.free(40)and p(((as and as.jobs or 0)>=3)and 12 or 160)==1 then b.asked=1;local h,A=a.Foe.somebody(nil,p(2)==1);j.push('he_call',{n=h,f=A and true or false})end
end
function g.heir()g.s={crew={},plan={}}end
local function bP(...)return(d.F[8038]or d.cold(8038,function()return c,U,g,w,a end))(...)end
local function an(...)return(d.F[8039]or d.cold(8039,function()return c,g,bl,a4,w,a,q,bm,bP,x,al end))(...)end
d.reg('heist',{reset=function()g.s,g.say={crew={},plan={}},nil end,week_end=aa,extra=function()return{s=g.s}end,setExtra=function(t)local b=t.s or{};b.crew,b.plan=b.crew or{},b.plan or{};g.s,g.say=b,nil end,
deal_cards=function(am)local b=g.s;local as=a.Street and a.Street.get()if b.k or b.open or as and(as.jobs or 0)>=5 then am[#am+1]={b.k and c('Ğ‘æ OYf')..a.lower(w(al().t))or c('Ğ‘æ OY'),function()g.say=nil;a.screen='heist'end}end end,
screens={heist=an},})
end
do
local a=d.V
local x,B,y,O,F=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,R,C,ae,E,j,ac=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Odds
local p,Z=C.dice,j.page
local function w(s)return c(s[1],s[2])end
local function k()return a.elapsed or 0 end
local g={s={done={}}};a.Riddle=g
local aB={{id='bell',t={'Ğ£òXêX'},x={'øöWÍAäJßXêXPÌ^PruÏGøw&ÎEÉJFAÑwÓyUÜy].'},
p={{'şXêæ'},{'õÁ'},{'÷+PEj'},{'Ğ—'},{'ø '}},e={'{n}fûúÍZéUWe NGĞ¯ YS{|} ~o OPQ[üGşXêXRAßÉUFuÒçCJ.'}},
{id='statue',t={'ÀHJ*iÇ&'},x={'øBÿADhKDiUqspíûÛSGĞ‘ß y+üGú+ÍPL.'},p={{'ÀáiU'},{'Ğ—'},{'Ğ¢Sí ËD'},{'Ğ¦ù'},{'Ğ“'}},
e={'{n}fûĞ¯ ÎEæEKG÷wN DMİÏFBöACYÇüGÀiÇ&WSPÍ×FDhAHV.'}},
{id='pies',t={'ø]h+ê*HV'},x={'şöRIrêu&V psö*HGúDÁ[ôDÒSíAuNFÎBÆùUéUCùU.'},
p={{'À~êu&'},{'Ğ§DÒST'},{'şHAEsO'},{'õVBÀHV'},{'ĞœJëL'}},e={'{n}fûı^BUrZAÆTDüGõCsàòAKDZAÆKêu&*HG÷ TD.'}},
{id='mill',t={'ÀzUCÆS&ù'},x={'ÀE]iëDHhS&ùCjMWNq-wKÁÍd^GĞœS&@ÊùÈN TŞLqSÒUe.'},
p={{'Ğ–'},{'÷]hÚH'},{'ĞœíÆK'},{'÷eW*Yo'},{'Ğ '}},e={'{n}fûı^BNIÉèöüGøB+öÿR+SCÌIe*zÁëS&ùWÒNTGĞ‘ZNVRCQZ.'}},
{id='post',t={'ÀpBÕéH'},x={'õÌIerN*pBÕrpfûÛ ehSVüGĞ›öA*&GĞ¢HCCJpI et.'},
p={{'À'},{'ş'},{'À ÿ'},{'À'},{'Ğ'}},e={'{n}fûĞœÉ&wÉpJFY q=J{|}Wi{|}üGøsBKBoÌB{v}éê*ptGĞ‘ÕéH.'}},
{id='goat',t={'şPòWVN'},x={'øBÄOr+ZBBEUAĞœMG÷wUùÈXÓVPpÏ ~]hÅGşBCäM ToN.'},
p={{'Ğ‘ö'},{'Ğ£'},{'Ğ§ù'},{'÷NI^p'},{'÷ Ğœ'}},e={'{n}fûúÆYÍRCyÿNüG÷VNrVÿJ[qáZßCXÓFVÿQSÏGıeAKoZALÕR+Sö.'}},
}local bF={{{''},{''},{'Ğ£SqùOoWSÏ ØhÅ.'},{'Ğ£S QÔ*OØhÅFTŞP.'},{'ûıLJ ØhÅFPS!ü'},{'ûÀOØhïÙF]ü.'}},
{{'ÄêÚEHD'},{'JUÚEHD'},{'÷+ëÄYFËBÕ HDBÉáQ.'},{'õÁÒHò&FWihtÙ.'},{'ûÛU=ÒUFEÑ„=!ü'},{'ûĞœJUTÒT Ñ„OF@JFÁ]ü.'}},
{{'ËMÒÅË'},{'ÉËM'},{'ÀSFÁhAÁÄ.'},{'øAàFAsBFQEÑ„× YéÇ]huÑ„N.'},{'ûı^ÒïFËÏü.'},{'ûøTÚEGĞ£éURÓF=NCÙü.'}},
{{''},{'~M H]'},{'úoW+İCÅÚ.'},{'÷+ HÏFwEoó'},{'ûĞ¨AğfFGĞ¢Fü.'},{'ûĞ¨AÎFH]FèC*zåü.'}},
{{' Á Ñ„'},{'WH*J'},{'øBØCÁRMT.'},{'øBØCLRMTFY*J.'},{'ûĞ¨Ñ„İjSFT Ñ„=ü.'},{'û÷L Ñ„OFÙJdIRöü.'}},
{{'ÉÄ]MWy'},{'ö '},{'÷yË sLAWOCAKçZAháIJT.'},{'÷yíÉààFRÁrÁ× Y.'},{'ûú~ZAöWyË BAØOü.'},{'ûĞœWyíZBØD^GÀ+QS&ùü.'}},
}g.CASES,g.ATTR=aB,bF
local a4={{''},{''},{''},{'Ke=ßuO'},{''},{''},{'ùëU'},{''},{''},{''}}
local bG={{'û÷äMCCÓ+GúAÚEEU OTÔ!ü'},{'ûõÒRIWJ{|}GÀ~íKñMü.'},{'ûĞ¯? øÚèGĞWæEBÑwèö?ü'},{'ûÛ eEOÊNGĞ§ö?ü'},{'ûĞ•A=ÁFwÑFKMCt ÅËGĞ¢EÃIÃü.'}}
C.later('rd_call:?',220,function()return g,k,Z end)function g.fits(m,aY)local b=g.s;local o=b.who[m];local by=0
for e,v in ipairs(b.cl)do if not aY or v[3]then if o.a[v[1]]~=v[2]then if e<=3 then return false end;by=by+1 end end end
return by<=1 and(aY or by==1)end
function g.open(...)return(d.F[8040]or d.cold(8040,function()return aB,bG,c,g,a4,w,a,q,p,k end))(...)end
local function ao()if(R.prisonDays or 0)>0 or q.S(a.hero)~=g.s.c then a.err=c('Ğ­w@Å^İef')..q.title(q.Cities()[g.s.c or 1])..'.';return false end;return true end
function g.talk(m)local b=g.s;local o=b.k and b.who[m];if not o or not ao()or(o.met or 0)>=2 or not a.Week.spend(30)then return false end
return d.tx(function()o.met=(o.met or 0)+(ac.s(5)>=7 and 2 or 1);o.met=B(2,o.met);b.say=o.n..': '..C.say(bG[(o.h+o.met)%#bG+1],o);return true end)
end
function g.look(m)local b=g.s;local v=b.k and b.cl[m];if not v or v[3]or not ao()or not a.Week.spend(45)then return false end
return d.tx(function()v[3]=1;b.say=nil;return true end)end
function g.clue(m)local v=g.s.cl[m];return w(bF[g.s.at[v[1]]][(m<=3 and 3 or 5)+1-v[2]])end
function g.trait(o,i)return w(bF[g.s.at[i]][2-o.a[i]])end
function g.accuse(...)return(d.F[8041]or d.cold(8041,function()return d,aB,c,g,ac,ae,C,w,a,q,p,ao,B,k end))(...)end
local function aa(f)local b=g.s;if not f.alive then return end
if b.k and k()>b.by then b.done[aB[b.k].id]=1;b.last=k();a.log(c('Ğ—'),c('õtPF+ áf')..a.lower(w(aB[b.k].t))..'.');b.k,b.fin=nil,nil;return end
if b.k or k()<90 or k()-(b.last or-999)<300 or not j.free(24)or p(14)>1 then return end
local z={};for m,v in ipairs(aB)do if not b.done[v.id]then z[#z+1]=m end end
if z[1]then local e=z[p(#z)];b.last=k();j.push('rd_call',{k=e,m=w(aB[e].t)})end
end
function g.heir()local b=g.s;if not b.k then b.done,b.fin={},nil end end
local function an(...)return(d.F[8042]or d.cold(8042,function()return aB,c,g,a4,w,a,q,y,k end))(...)end
d.reg('riddle',{reset=function()g.s={done={}}end,week_end=aa,
extra=function()return{s=g.s}end,setExtra=function(t)local b=t.s or{};b.done=b.done or{};g.s=b end,deal_cards=function(am)local b=g.s;if b.k then am[#am+1]={c('Ğ—: ')..a.lower(w(aB[b.k].t)),function()a.filter=1;a.screen='riddle'end}end end,
screens={riddle=an},})
end
do
local a=d.V
local x,B,y,O,F=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,R,C,ae,E,j,ac,bg=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Odds,a.Events
local p,Z=C.dice,j.page
local function w(s)return c(s[1],s[2])end
local function k()return a.elapsed or 0 end
local g={s={done={}}};a.Era=g
local U={{id='steam',y=1900,t={'õ '},r={{'Ğ•BCÆ10%'},{'ÀXù ~M*^fVÇ CÆ4'},{'şöP:RLÄßFeCCÉD×N'}},food=0.9,pts={caught=-4}},
{id='jazz',y=1920,t={'ıqhsu'},r={{'Ğ¢ÏCSBz][PrjBOBæ'},{'ú  +8%'},{'ÀXù fVÇôÿCÆ4'}},econ=4,biz=1.08,dark=1.5,pts={caught=4,talk=2},wk={mood=1}},
{id='bust',y=1930,t={'õSğhyJ'},r={{'Ğ¢jV -12%FeB+ö'},{'õÿACÆ15%'},{'øBÙùİOÇôÿ'}},econ=-8,goods=0.85,biz=0.88,pts={prey=15,scare=2}},
{id='ration',y=1939,t={'şAAQtU'},r={{'Ğ•BeCÆ30%FÿAÆ15%'},{'Ğ¢:  +6'},{'Ğ§@VLöéUfVj -3'}},econ=-4,food=1.3,goods=1.15,dark=1.3,pts={sneak=6,talk=-3},wk={stress=1}},
{id='build',y=1946,t={'Ğ‘æ DHT'},r={{'Ğ“ ,  +10%'},{'Ğ›ö :  +4'},{'øö '}},econ=7,biz=1.1,pts={talk=4,prey=-10}},
{id='space',y=1958,t={'õCYÇPñ'},r={{'øDHUCODÁWi'},{'Ğ¢ +6%'},{'Ğ£rÙùAOùfVÇôÿCÆ3'}},econ=5,biz=1.06,pts={caught=3},wk={mood=1}},
{id='queue',y=1973,t={'õ '},r={{'õÿAeCÆ20%'},{'Ğ¢ -6%,  +25%'},{'õÁ  :  +5'}},econ=-4,goods=1.2,biz=0.94,dark=1.25,pts={talk=5},wk={stress=1}},
{id='boom',y=1983,t={'À~&AAU'},r={{'Ğ¢ +15%'},{'õÿAeCÆ10%'},{'Ğ£ +4:   ö'}},econ=6,goods=1.1,biz=1.15,pts={scare=4},wk={stress=1}},
{id='net',y=1996,t={'ĞœP*H~'},r={{'şiLëDXfVÇôÿCÆ7Få]DI-5'},{'õÿACÆ10%'},{'øèö FËöôÿ'}},econ=3,goods=0.9,pts={caught=7,sneak=-5,prey=-15}},
}g.LIST=U
function g.no(r)local h=1;for m,n in ipairs(U)do if(r or a.year)>=n.y then h=m end end;return h end
function g.now()return U[g.no()]end
local eU,dD=bg.priceMult,bg.bizMult
function bg.priceMult(H,ai)local n=g.now();return eU(H,ai)*(ai==1 and(n.food or 1)or ai~=2 and(n.goods or 1)or 1)end
function bg.bizMult(A)local n=g.now();return dD(A)*(A.illegal and(n.dark or 1)or not A.illegal and(n.biz or 1)or 1)end
a.Temper.more[#a.Temper.more+1]=function(aK)local n=g.now().pts;return n and n[aK]or 0 end
local cf={steam={{'ĞœİMqNŞÁGõÁ yNUFVjÇİNFáJÓIäLNIDÁàGøBØJCiBOÊNFÉNM AYWeDA.'}},
jazz={{'õoEsNZFACDòÎEMGĞ—BñöWRpö ûĞ“Hü ONÒÅGÀQßeF]Aoó'}},
bust={{'õEj&PCAÚQGõW+ÍØhLräZŞPd êGĞ£RÎEEÆÁWNfê ù.'}},
ration={{'úÆsUßÃiFÑ„=AÉjÇGĞ¥*ETTFÔAçCKt]G÷Ó+FÉVjC[INFSÇ TË.'}},
build={{'õö ÌFODjqDGşiUÿßàÁßqT^@Á GûĞ­wĞ—GúÆN@LÈê]ü.'}},
space={{'ÀEOEÿMéJUT ÕèFA[ŞÙùBDMëåWÍ]Gıj&İVjMFwOILIzÁ[qi.'}},
queue={{'úL+IN[ BXG÷L+AÉ=öFwèöFsAÉ=öFwCuZÓGõWL+oCKUZpIØó'}},
boom={{'õCVjÇ*ESÑ„u OHW ÔöG÷Ó+ ËZ*LqÁFÚBu*pNGúRCÿMG÷Ó+WDÙ.'}},
net={{'ĞœçÜ=pÈSVËëÅ^ßuùCNGÛRpJfûÀzNüGúN*zÁôLÕWËfûşwÑ?ü Û sJp.'}},
}local function ex(l,K,v)return{{{'øNICAÄAÆÙù'},l,{mood=8,fame=1}},{{'ÀLÈ^Fôt'},K,{stress=-10}},v}end
C.later('er_steam:? er_jazz:? er_bust:? er_ration:? er_build:? er_space:? er_queue:? er_boom:? er_net:?',221,function()return U,cf,ex,Z end)
local ca={steam={45,2.5},jazz={55,2},bust={35,4},ration={60,1.8},build={70,1.6},space={45,2.5},queue={60,1.8},boom={40,3},net={30,5}}local function eV(ai)return function(f,l)local h=l.v or 50;if g.s.lend then return{'ÛŞCçZpI ~ÜGõeCKçÁ.'}end;if j.need(f,h)then return false end;f.cash=f.cash-h;g.s.lend={v=h,d=k()+200+p(300),e=ai};return{'õiPòOpËWPoNGõoNíDZBeCGĞ–MCÃhLÕr~BZA~.'}end end
C.later('ea_steam:? ea_jazz:? ea_bust:? ea_ration:? ea_build:? ea_space:? ea_queue:? ea_boom:? ea_net:? er_pay:? er_lost:?',222,function()return E,j,c,ac,a,p,x,Z,eV end)
local function aa(f)local b=g.s;if not f.alive then return end
local e=g.no();local n=U[e]if n.wk and(R.prisonDays or 0)==0 and p(2)==1 then for A,h in pairs(n.wk)do f[A]=F((f[A]or 50)+h,0,100)end end
local z=b.lend
if z and k()>=z.d and j.free(0)then
local v=ca[z.e]or ca.jazz;local be=p(100)<=v[1];local s=be and O(z.v*v[2])or z.v
if j.push(be and'er_pay'or'er_lost',{v=s,m=a.dollars(s),s2=w(C.defs['ea_'..z.e].t)})then b.lend=nil end;return
end
if b.e~=e then if not b.e and a.year>n.y+2 and k()<400 and p(6)>1 then return end;if j.free(7)then if j.push('er_'..n.id,{})then b.e,b.ed=e,k();a.Past.add(c('øVCtf')..w(n.t)..'.')end end;return end
if not b.done[n.id]and not b.lend and k()-(b.ed or 0)>240 and j.free(30)and p(30)==1 then
local h=j.part(0.12,15,8000);if j.push('ea_'..n.id,{v=h,m=a.dollars(h)})then b.done[n.id]=1 end
end
end
function g.heir()g.s.lend=nil end
local function an(...)return(d.F[8043]or d.cold(8043,function()return c,U,g,cf,w,a end))(...)end
j.menu(function()return c('õ: ')..a.lower(w(g.now().t)),a.go('era')end)d.reg('era',{reset=function()g.s={done={}}end,week_end=aa,city_mod=function(H)local n=g.now();if n.econ then H.econMod=(H.econMod or 0)+n.econ end end,
extra=function()return{s=g.s}end,setExtra=function(t)local b=t.s or{};b.done=b.done or{};g.s=b end,screens={era=an},})
end
do
local a=d.V
local x,B,y,O,F=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,ap,C,E,ab,cd,j,S=a.World,a.Civic,a.Scene,a.Hero,a.Know,a.Items,a.Tale,a.Family
local p,Z=C.dice,j.page
local function w(s)return c(s[1],s[2])end
local function k()return a.elapsed or 0 end
local I={s={}};a.Kin=I
local function bW(b)local V=7;for m=1,#b do V=(V*31+b:byte(m))%100003 end;return V end
local c2={'brave','kind','merry','lone','risk','work'}local c3={brave={'&ÎEÉM['},kind={'JNPFèC'},merry={'M@CMS'},lone={'C ONPÒo'},risk={'KMëÁFö y+'},work={'ÉD×NFKíÉ~SN'}}
function I.mate(o)local V,W=bW(o.n),{}for i=1,6 do W[i]=3+x(V/(i*13+5))%6 end
return W
end
function I.fit(e)if not e.st then
local l,K=a.person.stats or{},S.p and I.mate(S.p)local V=bW(e.n)+x(e.b or 0)%997
e.st={}for i=1,6 do e.st[i]=F(O(((l[i]or 5)+(K and K[i]or 3+x(V/(i*7+2))%5))/4+2)+x(V/(i*5+3))%4-1,2,8)end
e.ch=c2[V%6+1]end
e.up=e.up or{0,0,0,0,0,0}return e
end
function I.lift(e,i)I.fit(e);if e.st[i]<9 and(e.up[i]or 0)<3 then e.st[i],e.up[i]=e.st[i]+1,(e.up[i]or 0)+1;return true end end
function I.trait(e)I.fit(e);return w(c3[e.ch])end
local dj={{''},{''},{''},{'æhSV'}}
function I.job(e)I.fit(e);return E.craftName(e.craft or({4,2,5,11,9,14})[I.best(e)])..', '..w(dj[e.r or 1])end
function I.best(e)local K=1;for i=2,6 do if e.st[i]>e.st[K]then K=i end end;return K end
local function au(h)return y(1,O(h*ap.here()))end
I.cost1=au
I.PRICE={nan=9,priv=14,board=24,tut=8,uni=180,dear=1900,gift=6000}local function cD()for M,e in ipairs(S.kids)do if not e.away and S.kidAge(e)<12 then return true end end end
function I.cost()local v,bk=0,I.PRICE
if I.s.nan then v=v+au(bk.nan)end
for M,e in ipairs(S.kids)do v=v+(e.sch==2 and au(bk.priv)or e.sch==3 and au(bk.board)or 0)+(e.tut and au(bk.tut)or 0)end
return v
end
local a6=S.weekCost
function S.weekCost()local v=a6();return(v>0 and y(1,O(v*ap.here()))or 0)+I.cost()end
local function aA(e,b)a.err=e.n..': '..b end
function I.hire()if I.s.nan then d.tx(function()I.s.nan=nil end);a.err=c('øŞàFsO uGıNAMÙFÜUX.');return true end
if not cD()then a.err=c('øö VÔß@N@EUùQAN.');return false end
if j.need(a.person,au(I.PRICE.nan)*2)then return false end
local h=a.Foe.somebody(nil,true)d.tx(function()I.s.nan={n=h,d=k()}end)a.err=h..c('*zB u^qOPrDHZGıCd.');return true
end
function I.school(...)return(d.F[8044]or d.cold(8044,function()return d,S,j,c,I,a,au,y,aA end))(...)end
function I.tutor(e)local l=S.kidAge(e)if not e.tut and(l<6 or l>18 or e.away)then aA(e,c('NMjRUW ÃAEÓt=ùQ.'));return false end
if not e.tut and j.need(a.person,au(I.PRICE.tut)*2)then return false end
d.tx(function()e.tut=not e.tut and 1 or nil end)aA(e,e.tut and c('NMj DHqÃ*Uó')or c('NMjŞXUFUCùS.'));return true
end
function I.canUni(e)local l=S.kidAge(e);return l>=17 and l<=27 and(e.edu or 1)>=2 and(e.edu or 1)<4 and not e.uni end
function I.study(...)return(d.F[8045]or d.cold(8045,function()return d,j,c,I,a,au,B,aA end))(...)end
function I.give(e)local f=a.person;local h=j.part(0.1,10,50000)if(e.gift or-99)>k()-60 then aA(e,c('UACA+]GĞ˜JNó'));return false end
if j.need(f,h)then return false end
d.tx(function()f.cash=f.cash-h;e.cash=(e.cash or 0)+h;e.gift=k();e.bond=B(100,e.bond+7)end)aA(e,c('L~rUF')..a.dollars(h)..c('GĞ­AUAá×Ô[PWtó'));return true
end
local function bw(l)return S.kids[l.k or 0]or{n=l.n or'?',bond=50,st={5,5,5,5,5,5}}end
local function eK(l,h)local e=bw(l);e.bond=F((e.bond or 50)+h,0,100)end
local function eQ(f,h)if j.need(f,h)then return false end;f.cash=f.cash-h;return true end
C.later('kn_nan:? kn_spoon:? kn_snob:? kn_night:? kn_gift:? kn_fight:? kn_talk:? kn_wed:? kn_grand:? kn_loan:? kn_firm:? kn_proud:? kn_share:? kn_widow:? kn_far:?',223,function()return j,ab,c,I,a,q,p,x,bw,y,B,eK,Z,eQ end)
local function bB(e,m,aq)local o=S.kids[m];local l={n=o.n,f=o.f and true or false,k=m}for t,s in pairs(aq or{})do l[t]=s end
if l.v then l.m=a.dollars(l.v)end
if j.push(e,l)then I.s.last=e;return true end
end
local dl={70,200,620,2200}local function fn(...)return(d.F[8046]or d.cold(8046,function()return S,c,I,dl,a,p,y,B,k,O end))(...)end
local function aa(f)if not f.alive then return end
local b=I.s
if b.nan and not cD()then b.nan=nil;a.log(c('÷'),c('ørYSBÆNFîJBûYVüqà.'))end
for M,e in ipairs(S.kids)do
if e.sch and(S.kidAge(e)>17 or e.away)then e.sch=nil end
if e.tut and(S.kidAge(e)>18 or e.away)then e.tut=nil end
if b.nan and not e.away and e.bond<45 then e.bond=e.bond+1 end
end
if I.cost()>0 and f.cash<1 then b.bad=(b.bad or 0)+1 else b.bad=nil end
if(b.bad or 0)>=3 then b.bad,b.nan=nil,nil;for M,e in ipairs(S.kids)do e.sch,e.tut=nil,nil end;a.log(c('÷'),c('ıUÎëöqXRNGıNPLïA^PÃCENi.'))end
if b.share then local o=b.share;if j.push('kn_share',{n=o.n,f=o.f and true or false,v=y(5,x(f.cash/o.d)),m=a.dollars(y(5,x(f.cash/o.d)))})then b.share=nil end;return end
if b.hello then local o=b.hello;if j.push(o[1],{s2=o[2]})then b.hello=nil end;return end
if#S.kids==0 or not j.free(18)then return end
if b.due then local o=b.due;b.due=nil;if S.kids[o[2]]then local s=o[1]=='kn_wed'and j.part(0.08,25,20000)or j.part(0.04,15,10000);bB(o[1],o[2],{s2=o[3],v=s})end;return end
if k()<(b.next or 0)or p(3)>1 then return end
local aD={}local function T(e,m,aq)if e~=b.last then aD[#aD+1]={e,m,aq}end end
for m,e in ipairs(S.kids)do
I.fit(e);local l=S.kidAge(e)if b.nan and l>=3 and l<12 and not e.away then T('kn_nan',m);if l<9 then T('kn_spoon',m)end end
if e.sch==2 then T('kn_snob',m,{v=au(26)})elseif e.sch==3 then T('kn_night',m)end
if l>=8 and l<=16 and not e.away then T('kn_gift',m,{v=au(20)});T('kn_fight',m);T('kn_talk',m)end
if l>=20 and e.away and not e.uni then
if f.cash>=60 then T('kn_loan',m,{v=j.part(0.12,20,30000)})end
if l>=23 and f.cash>=200 and a.Stake.room()and not e.firm then T('kn_firm',m,{v=j.part(0.3,100,60000)})end
if(e.r or 1)>=3 then T('kn_proud',m)end
end
end
local n=aD[1]and aD[p(#aD)]if n and bB(n[1],n[2],n[3])then b.next=k()+70+p(90);if n[1]=='kn_firm'then S.kids[n[2]].firm=1 end end
end
function S.next()local W=S.heirs()local o=S.p;if o and o.st>=2 and a.year-o.by<82 then W[#W+1]='sp'end
if#W==0 then W[1]='far'end
return W
end
local function bQ(ag)local V=bW(ag.name)+a.year;local A=V%2==0
return{n=S.freeName(A,V%8+1),f=A,age=18+V%12,st=I.mate({n=ag.name..V}),craft=V%20+1}end
I.distant=bQ
function S.continueAs(...)return(d.F[8047]or d.cold(8047,function()return d,S,cd,ab,c,I,C,a,q,F,p,bQ,x,y,B,k end))(...)end
local c6={{'M[@^'},{'~MP X'},{'ÿ'},{'&ñMN'}}local dc={{' '},{''},{'ÿ'},{'&ñMN'}}
function I.learning(e)if e.uni then return e.uni.k==2 and c('eh&ñMNFE')..e.uni.y or c('&ñMNFE')..e.uni.y end
if e.sch then return e.sch==2 and c(' ')or c('')end
return w((e.away or S.kidAge(e)>=18)and dc[e.edu or 1]or c6[e.edu or 1])end
local function e5(e,r)local eJ=E.statNames()for i=1,6 do
local t,bD=16+(i-1)%2*232,r+x((i-1)/2)*26
a.text(t,bD,eJ[i],136,16);a.box(t+138,bD+5,62,10);a.ink(t+140,bD+7,x(58*e.st[i]/10),6);a.bold(t+206,bD,tostring(e.st[i]),20,16)
end
return r+84
end
local function bv()local f=a.person;return f.housing~='none'and f.homeCid==q.S(a.hero)end
local function d2(...)return(d.F[8048]or d.cold(8048,function()return d,S,E,j,c,I,a,F,p,x,bv,y,B,k,e5 end))(...)end
local function b_(t,r,G,eM,l,K,ak)a.btn(t,r,G,66,'',ak);a.text(t+6,r+10,l,G-12,18,true);a.text(t+6,r+36,K,G-12,16,true);if eM then a.box(t+4,r+4,G-8,58);a.box(t+5,r+5,G-10,56)end end
local function ea(...)return(d.F[8049]or d.cold(8049,function()return S,c,I,a,au,b_ end))(...)end
local function dU(...)return(d.F[8050]or d.cold(8050,function()return S,E,c,I,a,bQ end))(...)end
local function a8(t,r,G,V,l,K,ak)if ak then a.card(t,r,G,V,ak)else a.box(t,r,G,V)end
a.bold(t+5,r+3,l,G-10,17);if K then a.text(t+5,r+24,K,G-10,15)end
end
function I.tree(...)return(d.F[8051]or d.cold(8051,function()return S,E,c,I,a,a8,x,y,B end))(...)end
function I.lawyer()for M,e in ipairs(S.kids)do
if S.kidAge(e)>=22 and(e.craft==14 or(e.uni or(e.edu or 1)>=4)and I.fit(e).st[4]>=7)then return e end
end
end
function I.defend(bY,e)if(e.bond or 50)<30 then a.err=e.n..c('fûĞ¢qiWO[GĞ¢PÎBO[ü.');e.bond=B(100,(e.bond or 50)+3);return end
d.tx(function()bY.hasLawyer,bY.kin=true,e.n;bY.star=(e.r or 1)>=3 and 1 or nil;e.bond=B(100,(e.bond or 50)+8)end)end
d.reg('kin',{reset=function()I.s={}end,week_end=aa,year_end=function()for m,e in ipairs(S.kids)do fn(e,m)end end,extra=function()return{s=I.s}end,setExtra=function(t)I.s=t.s or{}end,
screens={kid=d2,upbring=ea,heir=dU},})
end
do
local a=d.V
local x,B,y,O,F=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,ap,C,ab,j=a.World,a.Civic,a.Scene,a.Know,a.Tale
local p,Z=C.dice,j.page
local function w(s)return c(s[1],s[2])end
local function k()return a.elapsed or 0 end
local af={s={run=0}};a.Feast=af
local bK={[1]={{'Ğ¥  '},{'ıÁØGĞ§LÕé[ùRÁCLÇIeó'}},[2]={{'÷'},{'şFTDFTGĞ¥QNFÌAÉdÈğ.'}},
[4]={{'÷'},{'÷FWéd^FEÓÌU*H.'}},[7]={{'ú'},{'ĞœET@UIAyTGøDHUCó'}},
[15]={{'Ğ˜'},{'÷QLIAAZğGøLÄWKFEdİVjÇ.'}},[40]={{'÷ØhKÊ'},{'ÀVßzMr-Ñ„OùğGĞ“áFàÊFAßuùCuùVrèO.'}},
}local c5={[1]={{'Ğ§hßqjTGĞ“jËrèZ.'},{'Ğ§ÁDÊÍíAFYjhKMPL&.'},{'Ğ§h ^QBAëhoP êó'}},
[2]={{'şíEØhğGĞ“íÓ+T.'},{'şFÆe ÑCNßYNi.'},{'÷@GşÚEFÉÔö.'}},
[4]={{'Ğ¯ùFXêFHW TDGşe VÔ Ğ›ö[.'},{'Ğ‘jÿFYNF^KGõÁİjó'},{'Ğ“jhy+ ÒÁÍöqJÑ„NT.'}},
[7]={{'Ğ“FN=FÁGıL =NFwPdİ.'},{'Ğ–FåBENñiFÊUCÕWÁ.'},{'ĞœFqÑ„ÅRCEÕu.'}},
[15]={{'Ğ› åB ğGĞ ÒLIeÊN[*LÄ.'},{'ÀNFIA]FßYeEÃIÑ„iZ.'},{'Ğ£DzùGÛ@SNCFw=NFT  +Ç.'}},
[40]={{'ÀV*àN:P@LÉNÒöÑ„SGÀoÁ pğFCDÙÄ.'},{'ı[IöGúo=ùQCKÊ yS[qÁ.'},{'úFÁ -BjFjÃëËó'}},
}function af.name(f)return w((bK[f]or bK[4])[1])end
function af.joy(av)local h=av>=40 and 8 or av>=15 and 6 or 4;return af.s.run>=9 and x(h/2)or h end
C.later('fd_bread:? fd_queue:? fd_egg:? fd_cook:? fd_gout:?',224,function()return af,j,ab,c,a,q,y,Z end)local function ay(f,er,eH,as)f.satiety=F(f.satiety+er,0,100);f.mood=F((f.mood or 60)+eH,0,100);f.stress=F((f.stress or 0)-as,0,100)end
local bL={{''},{'àSù s~'},{'ù'},{'VBQS'},{'&DP YD'},{'oÒQO'}}local function aZ(dI,fd)
if p(100)>dI then return''end
local A=p(2)==1;local h=a.Foe.somebody(nil,A);local J=p(#bL)if J==4 then h=a.Foe.somebody(nil,true)end
ab.addContact(h,w(bL[J]),q.S(a.hero),fd)return' '..c('øVC=^DØf')..h..', '..w(bL[J])..'.'
end
local bh={{{'Ğ¢OWÍSWQLö'},{' +65,  '},1,0,9999,9,90,function(f)ay(f,65,14,14);if f.dineDay~=k()then j.fame(2);f.dineDay=k()end;return c('÷QLISFHCÇÆ Ñ„jCĞ˜JGõd sKZ.')end},
{{'ıehÃO'},{'+FLÄFïÏC=^DÊ'},3,0,9999,60,150,function(f)ay(f,80,22,24);j.fame(4)return({c('ĞœNYSI=JPd*EUGÛ tRC+Dp.'),c('÷Á*oÌAÍQ]*Fy*ÈEó'),c('ÀjùrÿJdIÆ]GøÚYI UIËÏ.')})[p(3)]..aZ(45,38)end},
{{'Ğ›  '},{'FLÄFÄêCyÿÃØ'},3,1600,9999,45,200,function(f)ay(f,0,16,20);a.Odds.read(2);j.fame(3)return({c('Ğ“HhJWeéoÔGõÒNt ŞSAtÔIAäÔ[.'),c('Ğ¢UjPRYqÉYèJGÀÙíJFy YDZ.')})[p(2)]..aZ(40,36)end},
{{'ıUIÆTT'},{'DTfçÜÄOIÃH'},2,1700,9999,40,240,function(f,h)ay(f,10,8,8)if p(100)<=13+a.Odds.s(6)then f.cash=f.cash+h*6;return c('õBIpJdIqzJBLØGÛå ')..a.dollars(h*6)..'.'end
return c('õBIJBOEAJBEØÁGÀzàFÜK^.')..aZ(25,34)end},{{'õ:  '},{'  ,  +6'},2,1750,9999,110,0,function(f)
for M=1,3 do if f.alive then a.Week.restDay()end end
if not f.alive then return''end
ay(f,20,20,80);f.health=B(100,f.health+6);f.energy=100
return c('õ~BBù^FÓ+AULJ^GĞ¢ARw&ÎEYPdRCYS.')..aZ(35,40)end},
{{'ÀjNéd^'},{'OP*ÇINFÃIHè'},2,1500,9999,300,180,function(f)if(f.oilY or-9)>a.year-5 then return nil,c('şOíÆä^ ÿÁRCÄà.')end
f.oilY=a.year;ay(f,0,14,4);a.Clan.honour(6);j.fame(5)return c('Ğ¥ç&ŞJPehKeêqyZßuGşuŞPdRNFÜØäVRwÉsèÁ.')end},
{{'ÀXÁëØ^ '},{'ëÁFw=MFAp'},2,1784,9999,150,180,function(f)ay(f,0,26,26);j.fame(8)if p(100)<=8 then f.health=y(1,f.health-12);return c('÷SA*ÅéÑOGĞœÑWSÒi FŞGĞ—eC-12FQEK=^Zp.')end
return c('÷ñİeéJUğFBXAAVCÉ].')end},{{'Ğ‘JŞW@^'},{'   Â·  +15'},1,0,9999,500,300,function(f)
if f.housing~='own'then return nil,c('Ğ‘J@öPWyDU^@^FBÉWÑŠÁ]h^Qó')end
if(f.ballD or-99)>k()-60 then return nil,c('ÀN ÿÁRCäDZ*HhJ.')end
f.ballD=k();ay(f,40,24,10);j.fame(15);a.Clan.honour(4)for M,v in ipairs(ab.contacts)do if v.cid==q.S(a.hero)then v.trust=B(100,(v.trust or 14)+6)end end
return c('Ğ¢×ùòEÔOGÀHòCçAA~oİOÑ„FOÑ„RÁ[GõC=^CİeCDòÙó')..aZ(90,48)end},
{{'Ğ¤u×WP Ut'},{'   Â·   +25'},2,1600,9999,12000,120,function(f)af.s.font=af.s.font or{};local v=tostring(q.S(a.hero))if af.s.font[v]then return nil,c('õ Ñ„u× ÌICÃGĞ“XAVæÏ.')end
af.s.font[v]=a.year;ay(f,0,30,10);j.fame(40);a.Clan.honour(25)a.log(c('Ğ“'),c('úå Ñ„u× UA')..f.name..'.')return c('úÃFUTFGõ~BKBÆNhOqEéÑO.')end},
{{'şÅëC+S'},{'Å= HFÅ= TFÅÏhY'},3,1850,9999,900,0,function(f)for M=1,14 do if f.alive then a.Week.restDay()end end
if not f.alive then return''end
ay(f,60,40,100);f.health=B(100,f.health+10);f.energy=100
if a.Family.p and p(2)==1 then local o=a.Family.p;o.love=B(100,(o.love or 50)+20)end
return c('ĞLPSFÜJTGşM× OZrLÈJqKJS.')..aZ(80,50)end},
}af.LUX=bh
function af.open()local H,W=q.city(a.hero),{};if H then for m,o in ipairs(bh)do if H.class>=o[3]and a.year>=o[4]and a.year<=o[5]then W[#W+1]=m end end end;return W end
function af.go(...)return(d.F[8052]or d.cold(8052,function()return d,ap,af,j,bh,C,a,q,p,y,k end))(...)end
C.later('lx_soup:? lx_glove:? lx_twin:? lx_tip:?',225,function()return ap,j,ab,c,a,q,p,B,Z end)
local function aa(f,aE)if not f.alive then return end
local b,av=af.s,aE and aE.plan or a.Week.foodPlan
b.run=av>=7 and(b.run or 0)+1 or 0
b.thin=av==1 and(b.thin or 0)+1 or 0
if b.thin>4 and b.thin%2==0 then f.health=y(1,f.health-1)end
if av>=15 and q.S(a.hero)then
if p(3)==1 then j.fame(av==40 and 2 or 1)end
if a.Family.p and a.Family.p.cid==q.S(a.hero)and p(3)==1 then a.Family.p.love=B(100,(a.Family.p.love or 50)+1)end
end
if not j.free(20)or k()<(b.next or 0)then return end
local e=b.thin>=6 and'fd_bread'or av==40 and b.run>8 and p(8)==1 and'fd_cook'or av>=15 and b.run>50 and p(8)==1 and'fd_gout'or av<=2 and p(30)==1 and'fd_queue'or av>=2 and av<=7 and p(50)==1 and'fd_egg'
if e and j.push(e,{v=j.part(0.03,20,3000),m=a.dollars(j.part(0.03,20,3000))})then b.next=k()+150 end
end
local function eg(...)return(d.F[8053]or d.cold(8053,function()return ap,c5,c,bK,w,a,q,O end))(...)end
local function d4(...)return(d.F[8054]or d.cold(8054,function()return ap,af,c,bh,w,a,q,x,y end))(...)end
d.reg('feast',{reset=function()af.s={run=0}end,week_end=aa,extra=function()return{s=af.s}end,setExtra=function(t)af.s=t.s or{run=0};af.s.run=af.s.run or 0;af.msg=nil end,screens={table=eg,luxe=d4},})
end
do
local a=d.V
local x,B,y,O,F=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,ap,C,E,ab,aL,j,bj,R=a.World,a.Civic,a.Scene,a.Hero,a.Know,a.Jobs,a.Tale,a.Odds,a.EduLaw
local p,Z=C.dice,j.page
local function k()return a.elapsed or 0 end
local X={s={st=0,shut={}}};a.Axe=X
local aC={10,32,52,68}local function aX()return aL.current end
local function az(i)return i.cid..':'..i.employer end
local function b5()X.s.stu=k()end
local eX=bj.read
function bj.read(h)b5();return eX(h)end
function X.fit(...)return(d.F[8055]or d.cold(8055,function()return X,E,aC,bj,a,F,x,aX,y,B,k end))(...)end
function X.line()local i=aX();if not i then return''end
local h,ag=X.fit(i)if X.s.rum then return c('õ ËZCÔFw= sHö.')end
if h<0 then return(ag or 0)>8 and c('õiA+VæÏf=&ŞDSFKBM[.')or c('õiA+VæÏ:RCQNŞUGĞ—i&f')..(X.s.st or 0)..'.'end
if(ag or 0)>=8 then return c('÷ONÌFÜX~CC=öÍæó')end
return h>=25 and c('øBd@LM[P[WU.')or c('øJDEVæ]F=æEN.')
end
local cC=aL.listVacancies
function aL.listVacancies(aj,dH,eW)local W,z=nil,cC(aj,dH,eW)for m,s in ipairs(z)do
if(X.s.shut[aj..':'..s.employer]or 0)>k()then if not W then W={};for e=1,m-1 do W[e]=z[e]end end
elseif W then W[#W+1]=s end
end
return W or z
end
local function cQ(i,G)return y(1,O(i.weeklyPay*(G or B(8,1+x((i.weeksWorked or 0)/26)))))end
local function bZ(aH)local i=aX();if not i then return end;a.log(c('Ğ '),aH..' '..i.employer..'.');aL.quit();X.s.st,X.s.rum=0,nil end
X.lose=bZ
local function cM(i,_)i.basePay=y(3,O((i.basePay or i.weeklyPay)*_));i.weeklyPay=aL.effectivePay(a.person,i.basePay,i.craftId or 3)end
local function dL(i)i.tier=y(1,(i.tier or 1)-1);cM(i,0.72)local cK=c('ÿ: ');if not(i.posTitle or''):find(cK,1,true)then i.posTitle=cK..(i.posTitle or'')end
a.person.jobTitle=i.posTitle..' Â· '..i.employer
end
local function bq()local i=aX();return i and E.craftLevel(a.person,i.craftId or 3)or 20 end
C.later('ax_rum:? ax_saved:? ax_shut:? ax_son:? ax_mach:? ax_weak:? ax_out:? ax_poach:? ax_old:? ax_pens:?',226,function()return X,ap,E,aL,j,ab,c,bj,a,q,F,bq,dL,p,x,aX,az,bZ,y,B,k,Z,cM,cQ,b5 end)
local dm={boom=1,stable=2,stagnant=4,decline=8}local function cI(i)for M,s in ipairs(cC(i.cid,3,true))do if s.employer==i.employer then return true end end end
local function a0(i)return a.noEvents or(i.roleId or 1)>=116 or(R.prisonDays or 0)>0 or a.Army and a.Army.f end
function X.rumour(i)X.s.rum={e=i.employer,cid=i.cid,w=k()+21+p(35),save=35};return j.push('ax_rum',{s2=i.employer})end
local function fh(i)local J=X.s.rum;X.s.rum=nil
if i.employer~=J.e or i.cid~=J.cid then return end
if p(100)<=J.save then j.push('ax_saved',{s2=i.employer});return end
local h=cQ(i)*(J.sev and 2 or 1)X.s.shut[az(i)]=k()+365+p(200);X.s.old=i
a.person.cash=a.person.cash+h
bZ(c('À+zÇCså:'))if a.Week.acc then a.Week.acc.stopReason=c('õCÃEOY såÓ.')end
j.push('ax_shut',{s2=i.employer,v=h,m=a.dollars(h)})end
local function aa(f)local b=X.s;if not f.alive then return end
if not b.stu then b.stu=k()end
if R.course then b5()end
if(R.lastSelfStudyDay or-1)>b.stu then b.stu=R.lastSelfStudyDay end
for e,u in pairs(b.shut)do if u<=k()then b.shut[e]=nil end end
local i=aX()if not i then
b.rum=nil
if f.age>=65 and not f.pension and a.year>=1890 and(f.weeksExp or 0)>=400 and j.free(10)then local h=ap.at(7+x(B(f.weeksExp,2000)/250));j.push('ax_pens',{v=h,m=a.dollars(h)})end
return
end
if a0(i)then return end
if a.Hands and a.Hands.three>(b.h3 or 0)then b.st=y(0,(b.st or 0)-1)end
b.h3=a.Hands and a.Hands.three or 0
if b.rum then if k()>=b.rum.w and not C.q[1]then fh(i)end;return end
if not j.free(14)or(i.weeksWorked or 0)<10 then return end
if f.age>=63 and k()>=(b.old3 or 0)and(f.weeksExp or 0)>=200 then local h=y(2,O(i.weeklyPay*0.45));b.old3=k()+1095;j.push('ax_old',{v=h,m=a.dollars(h)});return end
local bu=X.fit(i)if bu<0 and k()>=(b.nx or 0)then
if p(100)<=B(45,8-bu)then
b.st=(b.st or 0)+1;b.nx=k()+40
if b.st>=3 then j.push('ax_out')else j.push('ax_weak',{s2=tostring(b.st)})end
end
return
elseif bu>=15 and(b.st or 0)>0 and p(12)==1 then b.st=b.st-1 end
if k()<(b.next or 0)then return end
local H=q.Cities()[i.cid];local ej=H and ap.econState(H).id or'stable'if p(1000)<=(dm[ej]or 2)*(cI(i)and 0.3 or 1)then b.next=k()+300;X.rumour(i);return end
local J=p(1000)if J<=3 and(i.tier or 1)>=2 and not cI(i)then
if j.push('ax_son',{n=(a.Foe.somebody(nil,false)),f=false})then b.next=k()+400 end
elseif J<=6 and a.year>=1880 and(i.load or 1)>=2 and(i.tier or 1)<=2 then if j.push('ax_mach')then b.next=k()+400 end
elseif J<=14 and bu>=25 and(i.weeksWorked or 0)>=30 then
local n;for M,s in ipairs(aL.listVacancies(i.cid,nil,true))do if s.employer~=i.employer and s.craftId==i.craftId then n=s.employer end end
if j.push('ax_poach',{s2=n or c('ıÅ*HÌ')})then b.next=k()+300 end
end
end
X.week=aa
function X.heir()X.s={st=0,shut=X.s.shut,stu=k()}end
d.reg('axe',{reset=function()X.s={st=0,shut={}}end,week_end=aa,extra=function()return{s=X.s}end,setExtra=function(t)local b=t.s or{};b.st,b.shut=b.st or 0,b.shut or{};X.s=b end,
})
end
do
local a=d.V
local x,B,y,O,F=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,C,ab,j=a.World,a.Scene,a.Know,a.Tale
local p,Z=C.dice,j.page
local function w(s)return c(s[1],s[2])end
local function k()return a.elapsed or 0 end
local L={s={l={}}};a.Stake=L
local aM={{{'À+zÇCO'},0,9999},{{'şÑ„  '},1700,9999},{{'Ğ¤zíVù'},1800,9999},{{'Ğ +UCDOV'},1850,1960},
{{'ĞœS&ùBÆÅ'},0,1930},{{'şOÊW*Lùt'},0,1800},{{'şoYQPßuö'},1900,1990},{{'ĞœDLTPSÓ+V'},1880,9999},{{'Ğ›öÿ '},1912,1960},{{'ì~ OzÁ&V'},1922,1985},{{'õUC ~ÊV'},0,9999},{{'Ğ›Ñ„@@^V'},1870,9999},
{{'Ğ­HÏCo'},1955,9999},{{'ĞœoPWN'},1996,9999},{{'Ğ“á&ùBÆ'},1780,9999},{{'ĞœE s^@ç'},1750,9999},}L.WHAT=aM
local function cA()for M=1,40 do local m=p(#aM);if m>1 and a.year>=aM[m][2]and a.year<=aM[m][3]then local aS;for M,o in ipairs(L.s.l)do aS=aS or o.w==m end;if not aS then return m end end end;return 11 end
function L.room()return#L.s.l<4 end
function L.found(h,A,s,eR,o,bw,G)local z=L.s.l;if#z>=4 then return false end
z[#z+1]={n=h,f=A and true or false,w=G or cA(),p=s,v=s,pct=eR or 50,q=F(O(o or 50),5,95),t=k()+182,dv=0,kid=bw,d=k()}a.log(c('ı'),c('ı: ')..w(aM[z[#z].w][1])..', '..a.dollars(s)..'.');return z[#z]
end
function L.worth()local h=0;for M,o in ipairs(L.s.l)do h=h+o.v end;return h end
function L.title(o)return w(aM[o.w][1])end
local function dB(l)return L.s.l[l.i or 0]end
local function bR(m)return table.remove(L.s.l,m)end
local function dE(f,l,cJ,o)if not L.room()then a.err=c('ıXhCNfæCÉ+M.');return false end
local h=y(5,x((l.v or 50)*cJ));if j.need(f,h)then return false end
f.cash=f.cash-h;L.found(l.n,l.f,h,cJ==1 and 50 or 25,o or 50,nil,l.w);L.s.ask=nil
for M,v in ipairs(ab.contacts)do if v.name==l.n then v.trust=B(100,(v.trust or 20)+10)end end
return true
end
local dy={{'ÀçòÅğFK^ ÿÁ OFK^ ypGıÚVjRpòÆJÑ„NFJÑ„NË sDOVJ.'},{'ÀXVo@UÎ {n} {HZ|HZ} YPXU*EÆDXG÷yòÃGıXP ûıSü.'}}
local dA={{'{n} {Á|}  . Ğ­     . û{s}! ø {m}. À  ü.'}}C.later('ve_ask:? ve_ask2:? ve_bust:? ve_big:? ve_more:? ve_off:? ve_buy:?',227,function()return j,ab,c,L,a,dy,dA,dB,dE,p,bR,x,y,B,k,Z end)function L.step(...)return(d.F[8056]or d.cold(8056,function()return F,p,x,y,O end))(...)end
local cc={{{'ÛPÁ*HñZfùÑ„åW~Ç[FAÑwNGıSEÄM YÙ].'},{'ıSET@SfKVoBFKVoBzÑ„Nğ.'},{'õWNCÊrM× DeqAORJÚGÀNÍ+.'}},{'ÛŞïAÆNhDO&ùGĞ¦NêßOÄ.'}}
local function fl()local z={}for M,v in ipairs(ab.contacts)do if(v.trust or 0)>=36 and v.name~=L.s.lastn then z[#z+1]=v end end
local v=z[1]and z[p(#z)];if not v then return end
return v.name,v.fem,v.trust
end
local function aa(f)local b=L.s;if not f.alive then return end
for m=#b.l,1,-1 do
local o=b.l[m]if k()>=o.t then
local e,u=L.step(o)if(u or 0)>0 then f.cash=f.cash+u;a.log(c('ı'),L.title(o)..c(':PBX*zA')..a.dollars(u)..'.')end
if e=='bust'then
bR(m);a.log(c('ı'),L.title(o)..c('fsåFçUE')..a.dollars(o.p)..'.')
j.push('ve_bust',{n=o.n,f=o.f,v=o.p,s2=L.title(o)})elseif e=='big'then j.push('ve_big',{n=o.n,f=o.f,i=m,s2=L.title(o),v=o.v,m=a.dollars(o.v)})end
break
end
end
if b.ask and k()>=b.ask.d and not C.q[1]then
local l=b.ask;b.ask=nil
j.push('ve_ask2',{n=l.n,f=l.f,v=(l.v or 50),m=a.dollars((l.v or 50)),w=l.w,q=l.q,s2=w(l.seen==1 and cc[1][l.q>=62 and 1 or l.q>=38 and 2 or 3]or cc[2])});return
end
if not j.free(18)or k()<(b.next or 90)or p(3)>1 then return end
if#b.l>0 and p(2)==1 then
local m=p(#b.l);local o=b.l[m];local J=p(10)if k()-o.d<100 then return end
local l={n=o.n,f=o.f,i=m,s2=L.title(o)}local e
if J<=5 and f.cash>=o.v*0.4 then e,l.v='ve_more',y(5,x(o.v*0.3))elseif J<=7 and not o.kid then e='ve_off'else e,l.v='ve_buy',O(o.v*(1.05+p(35)/100))end
if(l.v or 50)then l.m=a.dollars((l.v or 50))end
if j.push(e,l)then b.next=k()+120+p(90)end
return
end
if L.room()and f.cash>=60 then
local h,A,fc=fl();if not h then return end
local s,G=j.part(0.2,30,40000),cA()if j.push('ve_ask',{n=h,f=A and true or false,v=s,m=a.dollars(s),w=G,s2=w(aM[G][1]),q=22+p(52)+x((fc or 40)/10)})then b.lastn=h;b.next=k()+90+p(90)end
end
end
function L.heir()L.s={l=L.s.l,next=k()+120}end
function L.help(...)return(d.F[8057]or d.cold(8057,function()return d,j,c,L,a,B,k end))(...)end
function L.sell(m)local o=L.s.l[m];if not o then return{'Ğ­@XAPdŞCN.'}end
return d.tx(function()local h=x(o.v*0.85);bR(m);a.person.cash=a.person.cash+h;a.log(c('ı'),L.title(o)..c(':@X*HèÆB')..a.dollars(h)..'.');a.err=c('ıX*Hè=f')..a.dollars(h)..'.';return true end)
end
local function an(...)return(d.F[8058]or d.cold(8058,function()return c,L,a,x,y,k end))(...)end
d.reg('stake',{reset=function()L.s={l={}}end,week_end=aa,extra=function()return{s=L.s}end,setExtra=function(t)L.s=t.s or{};L.s.l=L.s.l or{}end,deal_cards=function(am)if a.person.cash>=60 or#L.s.l>0 then am[#am+1]={c('ıXAô@S')..(#L.s.l>0 and': '..a.money(L.worth())or''),a.go('stakes')}end end,
screens={stakes=an},})
end
do
local a=d.V
local x,B,y,O,F=d.math.fl,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,E,cd=a.World,a.Hero,a.Items
local function w(s)return c(s[1],s[2])end
local function k()return a.elapsed or 0 end
local D={s={l={},d={}}};a.Goal=D
local function b6()return y(800,O(3000*a.Civic.here()/100)*100)end
local function cx()local h=0;for M,e in ipairs(a.Family.kids)do if a.Family.kidAge(e)>=18 then h=h+1 end end;return h end
local function bq(f)local K=0;for v=1,E.craftCount()do K=y(K,E.craftLevel(f,v))end;return K end
local function ct()local K=0;for M,A in pairs(a.Politics.fame or{})do K=y(K,A)end;return K end
local function cV()local h=0;for M in pairs(a.Know.visited or{})do h=h+1 end;return h end
local function bd()local K=0;for M,o in ipairs(a.Stake and a.Stake.s.l or{})do K=y(K,(o.dv+o.v)/y(1,o.p))end;return y(K,D.s.sb or 0)end
D.LIST={{id='cap',t={'ş'},x={'ıLÈßSC'},st=6,f=function(f)local h=D.s.cap or b6();return f.cash/h,a.money(f.cash)..' / '..a.money(h)end,sum=true},{id='home',t={'÷ '},x={'şÖ^qÖRÁ.'},st=2,f=function(f)return f.housing=='own'and 1 or 0 end},
{id='firm',t={'÷Á '},x={'Ğ“~@LÈØÁ@S.'},st=5,f=function()return(D.s.fw or 0)/52,(D.s.fw or 0)..c('  52 .')end},{id='uni',t={'ı'},x={'úuÖ&ñMN.'},st=4,f=function(f)return(f.edu or 1)>=4 and 1 or((f.edu or 1)-1)/3 end},
{id='kids',t={'ıØCÆ]'},x={'ÛODÖØ@N@EÓt=ùQ.'},st=5,f=function()return cx()/2,cx()..' / 2'end},{id='ace',t={'Ğœ'},x={'ıVÃAtÌEEÃ[.'},st=3,f=function(f)return bq(f)/60,bq(f)..' / 60'end},
{id='boss',t={'ø'},x={'÷ÈÅV~MSt ZAÑH.'},st=5,f=function()local i=a.Jobs.current;return(a.Politics.mayorCid or 0)>0 and 1 or i and(i.tier or 1)/4 or 0 end},{id='road',t={'ı'},x={'ÀyÈ@[AKSU.'},st=2,f=function()return cV()/10,cV()..' / 10'end},
{id='fame',t={'Ğ˜'},x={'Ğ˜Ã]DI50 YÍP ~^İeó'},st=6,f=function()return ct()/50,ct()..' / 50'end},{id='old',t={'ı '},x={'ıçÖEt[.'},st=1,f=function(f)return E.age(f)/70,a.years(E.age(f))end},
{id='bet',t={'õL= DT'},x={'Ğ§y@XPô^@SCñïBØó'},st=6,f=function()return bd()/2,string.format('Ã—%.1f',bd())end},{id='clean',t={'Ğ§ '},x={'ıçÖEÇ[AÕÒö.'},st=4,f=function(f)if D.s.dirty then return 0,c('')end;return E.age(f)/50,a.years(E.age(f))end},
}local bf={};for m,P in ipairs(D.LIST)do bf[P.id]=m end
function D.text(P)return w(P.x)..(P.sum and a.money(D.s.cap or b6())..'.'or'')end
function D.chosen()return#D.s.l end
function D.done(ai)return D.s.d[ai]end
function D.take(m)local P=D.LIST[m]if not P or#D.s.l>=3 then return false end
for M,ai in ipairs(D.s.l)do if ai==P.id then return false end end
return d.tx(function()D.s.l[#D.s.l+1]=P.id
if P.sum then D.s.cap=b6()end
if(P.f(a.person))>=1 then D.s.l[#D.s.l]=nil;a.err=c('Ğ­wCS]:PMCùSIKÅó');return false end
a.log(c('Ğ¦ '),w(P.t)..': '..D.text(P))return true
end)end
local function aa(f)if not f or not f.alive then return end
if a.Biz and#a.Biz.firms>0 then D.s.fw=(D.s.fw or 0)+1 end
if(a.EduLaw and a.EduLaw.prisonDays or 0)>0 then D.s.dirty=true end
D.s.sb=bd()
for M,ai in ipairs(D.s.l)do
local P=D.LIST[bf[ai]]if P and not D.s.d[ai]and P.f(f)>=1 then
D.s.d[ai]=a.year
local cH=E.statNames()[P.st]a.log(c('Ğ¦SIáÔ'),w(P.t)..'. '..c('ød+&Ëf')..cH..' +1.')a.err=c('Ğ¦SIAáÔf')..w(P.t)..'. '..c('Ğ¢YFwäXMFHM[WZf')..a.lower(cH)..' +1.'
end
end
end
function D.gifts()local aq={}for M,ai in ipairs(D.s.l)do local P=D.LIST[bf[ai]];if P and D.s.d[ai]then aq[#aq+1]=P end end
return aq
end
function D.heir()local f,aq=a.person,{}for M,P in ipairs(D.gifts())do
f.stats[P.st]=B(10,f.stats[P.st]+1)aq[#aq+1]=a.lower(E.statNames()[P.st])..' +1 ('..a.lower(w(P.t))..')'
end
D.s={l={},d={}}if aq[1]then a.log(c('ø'),c('Ğ¦SAäh&f')..table.concat(aq,', ')..'.')end
end
local function an(...)return(d.F[8059]or d.cold(8059,function()return bf,D,E,c,w,a,F,x,y end))(...)end
d.reg('goal',{reset=function()D.s={l={},d={}}end,week_end=aa,
extra=function()return{s=D.s}end,setExtra=function(t)D.s=t.s or{l={},d={}};D.s.l,D.s.d=D.s.l or{},D.s.d or{}end,deal_cards=function(am)local h,u=#D.s.l,0;for M in pairs(D.s.d)do u=u+1 end
table.insert(am,B(#am+1,1),{h<3 and c('Ğ¦SA&:POI')..(3-h)or c('Ğ¦SA&:@áïw')..u..c('  3'),a.go('aims')})
end,screens={aims=an},})
end
do
local a=d.V
local x,at,B,y,O,F=d.math.fl,d.math.abs,d.math.min,d.math.max,d.math.round,d.math.clamp
local c=a.L
local q,ap,ab,E,Y=a.World,a.Civic,a.Know,a.Hero,a.Store
local N={edit='',lat=false,cap=true,walkMsg=nil,scaleCid=nil,scaleIdx=1,arch={}}
a.UI=N
local function ao()return q.S(a.hero)end
local function bv()a.screen=ao()and'place'or'map'end
function N.topBar(eN)a.cut(0,0,480,78)a.statusLine()a.line(0,77,479,77);a.line(60,36,60,77)for m=0,2 do a.ink(15,46+m*9,30,4)end
a.hit(0,35,60,43,a.go('menu'),c('Ğœö'))
local cY=a.weekday()a.bold(68,39,a.weekdays()[cY],130,18);a.text(68,58,a.stamp(0),130,16)a.hit(62,36,137,41,a.go('season'),c('ş'))if eN and a.sel~=a.hero and q.routeSteps(a.sel)then
a.card(204,39,142,35,a.go('trip'))a.bold(206,46,c('õ '),138,19,true)
elseif a.Week then
local ce=a.Jobs and a.Jobs.current
local l,K=c('÷'),c('')if a.Trip and a.Trip.away()then l,K=c('õß^×H'),c('×R+S')elseif a.Runs and a.Runs.away()then l,K=c('õ '),c('eB^')
elseif not ce then l,K=c('Ğ‘ '),c('×R+S')elseif cY>5 then l,K=c('õ'),c('×R+S')elseif ce.lastShiftDay==a.elapsed then K=c('')end
a.line(200,36,200,77)a.bold(208,39,l,122,18);a.text(208,58,K,122,16);a.bold(333,43,'â€º',16,24)
a.hit(201,36,150,41,a.go(a.Runs and a.Runs.away()and'run'or'week_plan'),c('À×R+S'))end
N.skips(77)end
function N.live(h)if a.Runs and a.Runs.locked()then return end
if a.screen~='week_report'then N.from={a.screen,a.filter,a.page}end
a.Week.advanceTurn(h)
end
function N.resume()local A=N.from
N.from=nil
if A and d.screens[A[1]]and a.person.alive then a.screen,a.filter,a.page,a.navFilter=A[1],A[2],A[3],true
else a.screen=ao()and'place'or'map'end
end
local di={map={26,24,'A+B+B,G,<,<->-9-9.:.7.7/8/6/60404151313242222333232414150506160607/7/808/8/9.9.:/:.:.<-<-=.=.>->-?.?.@,@W@<@<A-A-B.B.C-C -C-D.D.F/F/G.G/G/H0H0I/I0I0J1J1K0K1K1L2L2M3M1M2M2N4N4O5O3O4O4P6P6Q8Q8R7R:R:S9S>S>T;THTCTCU@UBUBVBSCSASBSBRCRCQBQBPCPCOBO BOBNDNDMBMBLDLDKEKBKBJEJEIBIBHEHEGFGBGBFFFFGEGEKDKDNCNCTETESJSJRIRLRLQMQKQKPKQMQMPOPOOPONOOOONQNQMRMPMQMQLRLRKSKSJTJRJSJ SJSITITHUHSHTHTGUGUFTFUFUDVDVCUCUBVBVAUAUHTHTJSJSKRKRMQMQNPNPOOOOPMPMQLQLRJRJSHSHT>T>S:S:R8R8P8Q6Q6P5P5O4O4N3N3M2M2L1L1J 1J0J0H/H/F.F.A1A1B<B<C5C8C8D<D<E?E>E>F<F<G=G;G;H:H;H;G<G<E>E>DADAC?C@C@BABAAAD?D?E<E<@C@CAEAEBFBDBEBECFCFDHDHEIEGEHEHFIF IFIGJGJHJGIGIEHEHDFDFBEBE@@@@?>?>>?>=>==>====<;<;;<;:;::;::::9999899:9:;;;;<=<=>>>>@B@B>C>C=D=B=B<E<E;D;G;G<J<J=G=N=N>Q> Q>G>G?V?V>U>U=V=V<U<U:T:T9U9T9T8S8S7T7T6R6R5S5R5R4Q4Q3R3P3P2Q2O2O1P1N1N0O0M0M/K/K0K.L.I.I-J-E-I-I.K.K/M/M0N0N1O1O2P2P3Q3 Q3Q4R4R6S6S8T8T:U:U?Q?Q>N>N=J=J<G<G:E:F:F9H9H8I8H8H9G9G;E;E<D<D=C=C>B>B@.@.9/9/707051514242232314140606/8/808.9.9-<-<,@, @,@-B-A-A.@.@/A/A0@0@1A1A2?2?3A3A4?4?5>5A5A6>6>7A7A8>8>9=9A9A:=:'},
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
}function a.pic(bc,t,r,aJ)local u=di[bc]if not u then return end
t,r=O(t)-u[1],O(r+a.oy)-u[2]if aJ and u.x==t and u.y==r then for e=1,#u.p do a.g:polyline(u.p[e])end;return end
if aJ then u.x,u.y,u.p=t,r,{}end
for G in u[3]:gmatch('%S+')do
local H={G:byte(1,-1)}
for e=1,#H do H[e]=H[e]-(H[e]>92 and 41 or 40)+(e%2==1 and t or r)end
if aJ then u.p[#u.p+1]=H end
if#H==4 and not aJ then a.g:line(H[1],H[2],H[3],H[4])else a.g:polyline(H)end
end
end
function N.dock()local b7=a.ru and{'ĞšĞ°Ñ€Ñ‚Ğ°','ĞœĞµÑÑ‚Ğ¾','Ğ“ĞµÑ€Ğ¾Ğ¹','Ğ”ĞµĞ»Ğ°','Ğ”Ğ½ĞµĞ²Ğ½Ğ¸Ğº'}or{'Map','Place','Hero','Affairs','Journal'}
local b8={'map','place','hero','deals','journal'}a.cut(0,704,480,96);a.line(0,705,479,705)for m=1,5 do
local t=(m-1)*96
local cj=(a.screen==b8[m])or(m==1 and a.screen=='world')a.hit(t,706,96,94,function()a.open(b8[m],1);a.layerKey=nil end,b7[m])
if cj then a.ink(t+8,706,80,6)end
a.pic(m==3 and a.person and a.person.sex==2 and'lady'or b8[m],t+48,743,a.g.polyline~=nil)if cj then a.bold(t,774,b7[m],96,16,true)else a.text(t,774,b7[m],96,16,true)end
end
end
function N.skips(V)if not(a.Week and a.person and a.person.alive and a.playing())then return false end
a.cut(351,35,129,V-35)for m,h in ipairs({1,7})do
local t=352+(m-1)*64
a.ink(t,35,2,V-35)a.hit(t,35,64,V-35,function()N.live(h)end,m==1 and c('ı')or c('ø'))local _=x((35+V)/2)-9
for e=1,m do
local o,H=t+33-m*7+(e-1)*13,{}for J=0,10 do local G=1+B(J,10-J)*2;local z,n=o,o+G;if J%2==1 then z,n=n,z end;H[#H+1]=z;H[#H+1]=_-6+J;H[#H+1]=n;H[#H+1]=_-6+J end
a.g:polyline(H)end
a.bold(t+2,_+8,m==1 and c('ı')or c('ø'),61,15,true)end
return true
end
local function cr()local aI=Y and Y.loadIndex()a.header('LIFE 17   /   '..d.ver)a.icon(240,160,2)a.bold(8,258,c('÷ '),464,29,true)
local bx=aI and aI.slots[aI.lastSlot or 0]local r=308
if bx then
a.btn(8,r,464,76,c('ÀHXMf')..bx.heroName..' Â· '..bx.dateStr,function()Y.loadSlot(bx.sid)end)r=r+86
end
a.btn(8,r,464,70,c('ø '),function()a.Guide.newGame()end)
a.btn(8,r+78,464,62,c('÷ '),function()a.pending,a.nn,a.nd,a.start,a.draft=1,2,5,d.cfg.defaultStartYear or 1932,''a.candidate=nil;E.reroll()local L=a.Story
a.originPick=L and(1+x(a.now()/7)%#L.ORIGINS)or 1
a.screen=L and'origin'or'creator'
end)a.btn(8,r+148,228,62,c('÷'),a.go('slots'))a.btn(244,r+148,228,62,c('Ğœ  '),function()a.open('roster',2)end)if aI and aI.hasLegacy11 then
a.btn(8,r+218,464,56,c('ÀLUÃA 1.1 (#')..tostring(aI.legacySeed)..')',a.go('import11'))
end
a.btn(8,722,150,64,a.ru and'English'or'Ğ ÑƒÑÑĞºĞ¸Ğ¹',a.otherLang)a.btn(322,722,150,64,c('õ'),a.quit)a.btn(165,722,150,64,c('ş '),function()a.Guide.topic=nil;a.screen='help'end)end
local function dY()a.header(c('Ğœ   1.1'))
a.wrap(c('øUEOUC1.1GĞ˜~ÏhÑ„RCUM[Gş*HXM?'),84)a.btn(8,240,464,72,c('Ğ–Ö Ñ^é'),function()Y.importLegacy11(true,1)end)
a.btn(8,328,464,72,c('úåIT Qd'),function()Y.importLegacy11(false,2)end)a.bottom(a.go('start'))end
local function ef(...)return(d.F[8060]or d.cold(8060,function()return c,Y,a end))(...)end
local function eb(...)return(d.F[8061]or d.cold(8061,function()return c,Y,N,a end))(...)end
local function dN()local fe=N.bio and Y.readCompletedBio(N.bio)a.header(c('À '))a.wrap(fe or c('À~H]DAÉOZp.'),80,444,26)
a.bottom(function()a.open('roster',3)end)end
local ds={2,3,5,7,9}local c8={{1925,{'Ğ›FHØFHoGÀpEÁR+Sö.'}},{1945,{'Ğ^yZFOFLÄCiXÁ.'}},
{1970,{'Ğ¨ÓFX~Z&ğFSjŞWÓ+.'}},{1995,{'Ğ¢SjŞPF^öLP oDMÔó'}},{9999,{'Ğ˜LNFK^qSÑ„uP T×ó'}},
}local function e3(...)return(d.F[8062]or d.cold(8062,function()return a,x,O end))(...)end
local function e7(t,r)for e=0,15 do
local l,J=e*math.pi/8,e%2==0 and 21 or 17
a.line(t+12*math.cos(l),r+12*math.sin(l),t+J*math.cos(l),r+J*math.sin(l))end
local ah={}for e=0,16 do local l=e*math.pi/8;ah[#ah+1],ah[#ah+2]=O(t+9*math.cos(l)),O(r+a.oy+9*math.sin(l))end
a.g:polyline(ah)for e=-2,6,2 do local o=math.sqrt(81-e*e);a.line(t+e*0.4,r+e,t+o,r+e)end
end
local function d6(...)return(d.F[8063]or d.cold(8063,function()return d,c8,E,c,ds,N,a,q,F,x,y,B,e3,e7 end))(...)end
local function dP(...)return(d.F[8064]or d.cold(8064,function()return c,a,x end))(...)end
local function dQ(...)return(d.F[8065]or d.cold(8065,function()return E,c,Y,N,a,F,y end))(...)end
function N.createLife()local f=a.candidate or E.reroll()local k=x(a.now())d.resetState()a.seed=tonumber(a.draft)or(1+(k*7+74219)%999983)if a.seed==0 then a.seed=1 end
a.hr=1+(a.seed*31+k)%99991
a.profile=a.mode or 1;a.chance=a.pendingChance or 6
a.nations=a.nn or 2;a.density=a.nd or 5
a.base=a.start or 1932;a.year=a.base;a.date(7);a.day=1;a.hour,a.minute=8,0;a.elapsed=0
a.atlasMode,a.debug,a.boat,a.car=false,false,false,false
a.logbook,a.logPages,a.pressPages={},0,0
a.gv=2
N.arch,N.walkMsg={},nil
Y.newGame()a.inGame=true
q.resize(a.pending or 1)q.gen()E.spawn(f)a.candidate=nil
q.updateRoutes()a.nav,a.savedDay,a.saveTaps={},0,0
a.dirty=true
a.open('place',1)Y.saveSlot(0,true)if a.Story and a.Story.pending then a.screen='story'end
end
local function cm()N.createLife()if a.Past and#a.Past.before>1 then a.open('life',2)end
end
function N.startLife()local aI=Y.loadIndex()local b=aI.slots[0]if b then
a.confirm(c('øÈVö ?'),b.heroName..', '..b.dateStr..c('fÑBIMP ÓOUAAN iUUGĞ§y áÖÁFsMC ËP û÷OUü.'),cm,c('øÈVö'))
else cm()end
end
local function d0(...)return(d.F[8066]or d.cold(8066,function()return c,N,a,x end))(...)end
local function cq()local bO=(a.screen=='world')q.prepare()q.showmap(bO)N.topBar(true)local bI=a.ink
local e2={
{function(t,r)a.pic('flag',t,r)end,a.go('spots'),c('Ğœ ')},{function(t,r)a.pic('layers',t,r)end,a.go('layers'),c('÷ ')},{function(t,r)bI(t-10,r-1,21,3);bI(t-1,r-10,3,21)end,function()if bO then a.screen='map';return end
local aj=q.S(a.sel)if aj and not q.Cities()[aj].ghost and a.Town then a.Town.show(aj);a.Town.back='map'else a.err=c('Ğ‘ÙCÜæEeBAL&:W=JB=MCÆ~o R.')end
end,c('Ğ‘')},
{function(t,r)bI(t-10,r-1,21,3)end,a.go('world'),c('ı')},{function(t,r)a.pic('aim',t,r)end,function()a.sel=a.hero;a.center=a.hero;a.layerKey=nil;a.screen='map'end,c('ş ')}}for e,K in ipairs(e2)do
local r=327+49*(e-1)a.cut(422,r,52,45);a.card(422,r,51,44);a.hit(422,r,51,44,K[2],K[3])
K[1](448,r+22)end
a.cut(0,576,480,128);a.card(7,580,466,118)if q.drawMiniIcon then q.drawMiniIcon(a.sel,38,636)end
a.line(68,590,68,688)local H=q.city(a.sel)local aj=q.S(a.sel)a.bold(78,588,H and q.title(H)or q.name(a.sel),222,22)local ax=H and aj and ab.publicSummary(aj)or nil
a.text(78,620,ax and(ax.popStr..' Â· '..ax.econTag)or q.temp(a.sel),222,17)local cU=q.routeSteps(a.sel)local bN=(ax and ax.badge and ax.badge~='')and(' Â· '..(ax.badge:match('^[^Â·]+ Â·[^Â·]+')or ax.badge):gsub(' $',''))or''a.text(78,652,a.sel==a.hero and(c('õ ')..bN)
or(cU and cU>0)and(c(' ')..math.ceil((q.routeCost(a.sel)or 5)/5)..c(' ')..bN)or(c('  ')..bN),222,16)if a.sel==a.hero then
a.btn(306,586,160,104,ao()and c('õ ')or c('À'),function()a.open('place',1)end)
else
a.btn(306,586,160,50,H and c('ú ')or c('ú'),a.go('inspect'))a.btn(306,640,160,50,c('Ğœ'),a.go('trip'))end
N.dock()if not bO then q.askMore()end
end
local function cP(...)return(d.F[8067]or d.cold(8067,function()return ab,N,a,q end))(...)end
local function dO(...)return(d.F[8068]or d.cold(8068,function()return d,ab,c,N,a,q,F,ao,bv,y end))(...)end
local function dZ(...)return(d.F[8069]or d.cold(8069,function()return ab,c,a,q,cP end))(...)end
local function ei(...)return(d.F[8070]or d.cold(8070,function()return d,ap,E,ab,c,N,a,q,F,x,ao,bv,y,O end))(...)end
local function dF(...)return(d.F[8071]or d.cold(8071,function()return d,E,c,N,a,q,F,x end))(...)end
function N.eatRation()local f=a.person
if(f.rations or 0)<1 then a.err=c('À .');return end
if f.satiety>=95 then a.err=c('õ .');return end
d.tx(function()f.rations=f.rations-1;f.satiety=F(f.satiety+40,0,100)end)end
function N.takeMeds()local f=a.person
if(f.meds or 0)<1 then a.err=c('Ğ›TDRN.');return end
if(f.illness or 0)==0 then a.err=c('Û eÄGĞ›TDEz~M[ró');return end
d.tx(function()f.meds=f.meds-1;f.illness=f.illness-1;E.heal(f,8)end)a.err=f.illness==0 and c('Û eÄ.')or c('÷JEÎó')
end
local function d9()N.topBar(false)local f=a.person
local aj=ao()local H=q.city(a.hero)if not H or H.ghost then dF(f);N.dock();return end
if a.Doom and a.Doom.door()then a.screen='scene';return end
ab.onArrive(aj)local ax=ab.publicSummary(aj)
local cs=a.Events and a.Events.here(aj)[1]a.bold(16,84,q.title(H),448,24)a.text(16,118,ax.popStr..' Â· '..ax.econTag..' Â· '..q.temp(a.hero)..(cs and(' Â· '..a.Events.title(cs))or''),448,18)a.tabs({c('ş'),c('ú '),c('Ğ›ö'),c('À')},{[4]=function()a.Town.show(aj)end})
if a.filter==1 then
local i,a3,a2=a.Jobs and a.Jobs.current,a.Items,a.Biz
local eY=a3 and a3.weeklyRoomRent(H)or 8
local ey=f.housing=='hotel'and c('ù')or f.housing=='relatives'and c('Ä ÁC HÏ')or f.housing=='own'and c(' ')
or a3 and a3.lease and('$'..a3.lease.weekly..c('PR+Sö'))or(c('åAN! Y $')..y(3,O(eY*0.65)))local aT=a.EduLaw
local ew={{c('ş '),{c('À'),c('+FYFö'),'go_walk'},
{c('Ğœ'),c('+F~èFKèğ'),'shop'},{c('Ğ–Á'),ey,'housing'},{c('Ğ‘ù'),(f.illness or 0)>0 and c('ÄÍæÏfsM')or c('Á  $6'),'clinic'}},
{c('ıSEAU'),a.Trip and a.Trip.cur and{c('ş^×HT'),c(' ')..a.Trip.cur.p..c('  ')..a.Trip.cur.n,'mission'}or{c('Ğ '),i and('$'..i.weeklyPay..c('PR+Sö'))or c('ÊTAeè'),'jobs'},
{c('À~OYğ'),c('ÆÌæEdV'),'gigs'},{c('÷Á '),a2 and#a2.firms>0 and(c(' ')..a.dollars(a2.firms[1].cash))or c('Y YíEs~'),'business',a2 and#a2.firms>0 and 1 or 2},
{c('Ğ‘'),aT and#aT.loans>0 and c('Pdß+M')or c('ÇIZAñÔIX'),'bank'}},{c('Ğ“'),{c('Ğ£Á'),aT and aT.course and c(' Á')or c('Ëq^'),'edu_law'},
{c('÷qsu'),aT and aT.legalCase and c('Æd@S!')or c('wÌIç]'),'law'},{c('Ğ '),a.Politics and a.Politics.mayorCid==aj and c('Ê ToN')or c('ÑqÄj'),'politics'},
{c('õ'),c('ZNFKÔğF'),'transit',1},{c('Ğ“'),a.Press.fresh()and c('R^LF$1')or c('^L ËU'),function()a.Press.view=nil;a.open('press',1)end},
{c('ş'),c('DğFsFp'),'underworld',1}},}local r=204
for M,P in ipairs(ew)do
a.bold(12,r,P[1],300,16);a.line(12+(P[1]and#P[1]>0 and 150 or 0),r+11,470,r+11);r=r+22
local e=0
for o=2,#P do
local bC=P[o];local al=bC[3]
if type(al)=='function'or d.screens[al]then
local t=8+e%2*234;local s=r+x(e/2)*60
e=e+1
a.card(t,s,230,56,type(al)=='function'and al or function()a.open(al,bC[4]or 1)end)a.bold(t+12,s+5,bC[1],208,20)a.text(t+12,s+31,bC[2],210,16)
end
end
r=r+x((e+1)/2)*60+4
end
elseif a.filter==2 then
cP(aj,207,61)else
local eS=a.Social and a.Social.townPeople(aj)or{}for m,aR in ipairs(eS)do
local r=208+(m-1)*82
a.card(8,r,464,76,function()a.Social.openTalk(aR)end)a.Face.who(13,r+4,0.62,aR)
a.bold(84,r+8,aR.name,238,20)a.text(84,r+34,aR.role..' Â· '..a.lower(aR.place),356,17)a.box(330,r+14,90,12);a.ink(332,r+16,x(86*F(aR.trust,0,100)/100),8)a.text(84,r+54,a.Social.friendTier(aR.trust),290,16)a.bold(446,r+22,'â€º',22,28)end
a.btn(8,624,464,62,c('ĞœÑ: ')..ap.mayor(H),function()ab.record(aj,'mayor',ap.mayor(H),c('Á'),true)if d.screens.politics then a.screen='politics'end
end)end
N.dock()end
local function dW(...)return(d.F[8072]or d.cold(8072,function()return E,c,N,a,q,F,x,ao,y end))(...)end
local function dS(...)return(d.F[8073]or d.cold(8073,function()return d,c,N,a end))(...)end
local bH={rent={'ş'},jobs={'Ğ '},clinic={'Ğ‘ù'},edu={'Ğ£Á'},mayor={'ĞœÑ'},price={'Ğ¦'}}local function em(e)if bH[e]then return c(bH[e][1],bH[e][2])end
local ai=tonumber(tostring(e):match('^item_(%d+)$'))local u=ai and a.Items and a.Items.def(ai)return u and c(u[2],u[3])or tostring(e)end
local function eE(h)local cn,b1=a.logbook or{},Y.pageSize
local ag=(a.logPages or 0)*b1
local P=ag+#cn-h+1
if P>ag then return cn[P-ag]end
local bz=x((P-1)/b1)+1
if N.arch.n~=bz or N.arch.g~=a.gid then N.arch={n=bz,g=a.gid,e=Y.readArchivePage('lg',bz)}end
return N.arch.e[P-(bz-1)*b1]or'â€”'end
local function d_(...)return(d.F[8074]or d.cold(8074,function()return ab,c,Y,N,a,q,F,em,x,ao,eE end))(...)end
function N.walkTo(al)local ad,_=a.Way.start('foot',al);if not ad and _ then a.err=_ end;return ad end
local function eh(...)return(d.F[8075]or d.cold(8075,function()return d,E,c,N,a,q,x,ao,y end))(...)end
local function d3(...)return(d.F[8076]or d.cold(8076,function()return c,Y,a end))(...)end
local function ec(...)return(d.F[8077]or d.cold(8077,function()return c,N,a,q,x end))(...)end
local function d5(...)return(d.F[8078]or d.cold(8078,function()return d,c,Y,a end))(...)end
local function ee(...)return(d.F[8079]or d.cold(8079,function()return c,Y,a end))(...)end
local function dT(...)return(d.F[8080]or d.cold(8080,function()return d,c,Y,a,x end))(...)end
d.reg('ui_shell',{drawFallback=cr,dock=N.dock,startLife=N.startLife,createLife=N.createLife,screens={start=cr,import11=dY,slots=ef,roster=eb,bio=dN,
new=d6,code=dP,creator=dQ,letter=d0,map=cq,world=cq,place=d9,go_walk=ei,city_item=dO,hero=dW,deals=dS,journal=d_,
trip=eh,inspect=dZ,layers=d3,season=ec,menu=d5,settings=ee,diagnostics=dT,}})
end
do
local a=d.V
local x,B,y,F=d.math.fl,d.math.min,d.math.max,d.math.clamp
local c=a.L
local q,E,Y=a.World,a.Hero,a.Store
local function w(s)return c(s[1],s[2])end
local D={topic=nil}a.Guide=D
local ci={{{'ø,  '},{'Ğ‘ÕßåA]IèÁ 24Í~HDFBUBY&N 40Gş^QBZAyÿMfûĞœÃüFûĞ–ZÁü.'},function(f)return f.housing~='none'end,'housing'},
{{'ø '},{'ûĞœÃüFûĞ YüGĞ‘LMCöör~ÿöfq=Ä YHöW+öÿö.'},function()return a.Jobs.current~=nil or a.Biz and#a.Biz.firms>0 or a.Politics.mayorCid>0 end,'jobs'},
{{'ıçÖEKğ'},{'øMCûø+SüPñGÀQÇ*EK+S&TF+BAZÁWÔ[Wi.'},function(f)return(f.weeksExp or 0)>=1 end,nil},
{{'úçÖ$50'},{'Ğ­wsdëXÕGõO DM Y $6FäÿU=R+S@eó'},function(f)return f.cash>=50 end,nil},{{'ÛM[ ZAÄODA tÌ'},{'õL XfûĞœÃüFûĞ£ÁüGøÄ ODÁqiFÆTWUó'},function(f)return(f.edu or 1)>=2 or a.EduLaw.course~=nil end,'edu_law'},
{{'À=^M[W ö'},{'ûĞœÃüFûĞ›öüGıÅrTÔ OYFKÚÔ@UiFäXÓö Bd.'},function()return#a.Know.contacts>=2 end,'place'},
{{'ÛOFOAÎEM'},{'ûıSüFûĞ¦SA&ü:PLMCzGĞ—BTö@áÔöRd+& HM[WZó'},function(f)return a.Goal and a.Goal.chosen()>=3 or f.housing=='own'or a.Biz and#a.Biz.firms>0 or a.Family and a.Family.p~=nil or a.Politics.mayorCid>0 end,'goals'},
}function D.nextStep()for e,b in ipairs(ci)do if not b[3](a.person)then return e,b end end end
local dr={{{'÷ôÎE=Q'},{'AAwCS]'}},{{'Ğ§wÆÑO'},{'DHíñF×S'},{
{'õL DHT:PtFUFeC(Ğ—)F~HDI(Ğ‘~)FáI(÷)FLÄ (øL)GÀLÄCAtÍæFt GøLÄRye.'},
{'õ&*ÇIàêGûşüfËBGûĞœÃü:PÁFwçÜSÈİeGûĞ“HüfeFUFTGûıSü:PÁRQGûı&üfwC.'},
{'Ğ ^@C]AtUfûıUüqûø+SüGúAÃIKAÆT^ ÑOó'},{'÷HíŞVWyWOBYåÊN[G÷SíBñPOÿNRs.'}}},
{{'ş Á '},{'UF+SFUFu'},{{'şCSEs&Nôd:*HTFOFÁGşÚBdßuZpF=MCûıUüfHhYOYNWUFKÃFKMqäÁ[ sBPÓt.'},
{'ûø+Sü*HÊNWtIWOGĞ•AM[ô-wÊ]FtWiEá×VM[qäMPd.'},{'Ğ¢t OYq+ë+SöPOöP ûÀàÉ+Sü:RMCÆDHËWOBY@Q.'},
{'Ğœ[ù ùS^éçÜäÖLÕßJUè:RMCÆQ.'}}},{{'÷ZFXÕ&FL'},{'wÊNqwdN'},{
{'Ğ‘~HDIØOÿNÒæEufKßåh75F yÿMA60FÆÙùC24G÷UBY&N Y 32@E56.'},{'øMCÆöhKîQSIPLhDHfYHN[FwR@SQGøLÄW&öÍF×FFYGĞ£WiÚEO B+çMWi.'},
{'Ğ£LNIç]fY DHDFXÕ&FOëOYFÊzFX~BAKDGĞ¢Ïhpë~rTsP ûĞ“HüFûĞ—eü.'},
{'Ğ Pİ~*H~MCÓYfÁCXÕA=JBXQGÀÓCLAçÜäXÖIBØÎEÁT.'}}},{{'Ğ   Á'},{'T ODÁ JV×'},{
{'Ğ•DIäD OYFCïÏ ÅğFAÃB@^^GÀ~ TPTRp]FÎEiRCQN.'},{'õ@LÉQÇéUCAÖF DXùC=yeGì~ såÊö[FBwÉM[FYDÁfDHíK@X]DöWTNFTPëN.'},
{'Ğ–JV×CODÁWRÄ^FLÕ*Åé[ùrM[ ûÀVUüGĞ“CSBFÿCêOÿö.'},{'Ğ PR+SöëOYCLÔÒÅ]CSEASö ÎEÅTfLùF]FKHêFNJFä~TFTFYÁGĞ¢AÕ@ö@UF=ÄqàGú OYCK^PK=öFAÉÎByH.'},
{'õ~MSF&DqÁA~ÇP *ET:POCeDF+MCBDJáöqÙ^GõOFDLFKÁåq+VQSAÄÕöPWÁà.'},
{'Ğ¢Áà OYBdGøJ&V öPß^×HğGõ OCçÜIÃÏ ZAOfûıSüFû÷ü.'}}},
{{'ı^qt'},{'^QFDğF]'},{{'ı^rËöİYV ZADHÇëØÁŞDGõÔAÄWiANFCËFBC×FAèÁCÙ&C^Q.'},
{'À×İeèfûĞœÃüFûÀ×üGøMCÆöCè&CZADêFA&rM[PÁFwRéçÜSQ.'},{'Ğ§ho ZAs~éçÜÄËÖAOYQFBçÜËÖKW]qKDHÖØÁ.'},
{'÷HÇrğ:@ÁÄCÔqäèöFeCz~ÇPVt.'}}},{{'÷Á '},{'àÁFoFs~'},{
{'øMC àíB$350fuRCN OGĞ PR+Sö sÊfVFTFùU.'},{'ĞœDLhAÑ„zCïÜOUCeèGõÍÚQ^ ùUCRCöÇFÍ+^İeCO OéÃiGÀ^Úö êOoBAÑ„Zå.'},
{'Ğ—è&CSM[ëùBZAYSGş^POöR=UCAyjV&F^*zDOÊöRVó'},{'şÚBùVÍæCFïUŞOöÿGú COYNFKíÄP YÑŠÕGøCQN@UÎëæCS? ıCÇWØFáJ]CèDÍ×FÜBäHAu@SEäèD.'}}},
{{'ı'},{'TFZNFJQT'},{{'øBTC=MCÆeqûĞœÅüGÀ^ Ô*Ediq~HDF]öP*JQGĞ‘ZNqKÔíDó'},
{'ÀL+@J@ePMCÊ-AíATDØ.'},{'Ğ£ò=Xf^QWèÔ@ÅFOYrLNGúÍLÔPEàCûĞ Yü.'}}},
{{'Ğ MCAå'},{'HUFUF'},{{'ûĞ“HüFûĞ MüGú@ö OYFåFSAAGşhHUIYåÊN ~ÜUCPÓt=ùQ.'},
{'Ğ¥OLDËr&öÒUHhOP@UFÜÉæCtëAYRJ]G÷ZBAÄ]ÙØDI~ÇWİ~iAAXÕ.'},
{'Ğ¨×WMö[@PdfqVáIdö YrÙùFy&CY YîVq=UFàBİeCÊNq].'},
{'ûıSü:@ÓíKOYêFêFjBAArJGĞ§t CONFtÍæCsQÇ.'}}},{{'÷ùUBADHÙ'},{'Ì&FÅFàÊ'},{
{'ûıSüFûĞœTüG÷oFNÅCAÄDG÷=JBOöPEjCBSFKÑ^*Lö OYRCHó'},{'õehuùLPÒ^ CeCB[ùrAÉèÁRAUÎFAàÄGÀÇIeV B70@WMö[İDHFAB&*t.'}}},
{{'ì+Uq'},{'TÑ„FNFùFJö'},{{'ĞùAKËöPÍæİeèFKCESÑ„uGÀL+rËWÑŠÕMC s~fÊNFwÃIæEÄÌTG÷Øhs~ÒçCçÜÄÃAÆ.'},
{'şÑ„FzLTFá&ùFğ]FNFØqÑ„LGĞ PR+SöPOöFw+çMGĞ£òËİeèFAöAÔ.'},
{'õËéUN[ Th[ùGĞ•EKTN@UFä+ÁÏhBD.'}}},{{'Ğ¥BAè&'},{'yÑŠUFÑFN'},{
{'úÑŠUq×İeBKîÊö ~ÜAwGĞ§wÉäèÁ[FäèÁ ZAÉäèÁ o:RMCÆè&Fûş oü.'},{'Ğ¥oPWiA=ÊNCGĞ£ÏhA=M×ÏhHPM*zLïö ùUFáJÏCjö[PöGĞ£VjqDO@SöôSVíVjó'},
{'ÀDqeT t*z=MİeFEhVjÇWéÑHGõêJqOBÉäèö[GøBÃEMÚELÕR+Sö*z~MRVhSV.'},
{'øBØÁŞDCDHCw~]GĞ›öCÊCè&CSM[ëÑAA^QfÃOP&FÑ„pPFZÁrßå.'},
{'Ğ–JD*N Ed eCZAGĞ§Ã]EÉËMfEÇC=NPÌIe.'}}},{{'Ğ£ÙùBAsu'},{'OMSF×èFö'},{
{'õ d^İeCÚÔ ÚOMGúÈSÁ@Ft ÖÁOGĞ‘Õd]DIeBÆW+U EÁ.'},
{'ĞœçÜAi^fTÏFC^FJÁFOuGĞ¢AeBKPiASöPdßeÁŞÙùGĞ P ThDOÉØ.'},
{'Ğ¢ö DÇRCÕGúÁ]EÕÔPÍÙöFAÄ~M uÒi ó'}}},{{'Ğ‘+qDHğ'},{'ÅoFeFYo'},{
{'úÍ+*NİNGÀz+NCOFMCÅofiRÏ ÅğFBùUqOYBÅGĞ“e YDOÊöé[ùi.'},
{'õSğCDHAUö TfSFÓFY=FFFÑHHFuUFsK+&FyLQjGĞ˜*+àNôSVW UtFBDHÇ@UiAAUi.'}}},
{{'Ğ›ö  '},{'ÅFöVFN'},{{'ıVLCODÁ YPDqKÿAANFÌAESVCs.'},{'÷ÍÙğéçÜÑŠQ[qUM[GĞ£@NWØAL:RFD= XF×uFNMjq&ñMN r&ö.'},
{'ÀÓCLAäXN öhÁ]FÅ ZAJ HGıÅW@VLt Y 36 VÔPçM[PWØAQ.'}}},
{{'Ğ“eqÑ'},{'ÄjFî=FÇğ'},{{'Ğ§y DÈÑHFïÏ QÃQFÃ]DIAK~BDGÀY^ŞPdÍöNFDHíA~yU:RC22%W&ö.'},
{'ĞœÑéçNWÃFLUÃAAKDHÖKAÁGĞ›öAsK=öFÎEÙZp.'},{'ĞœÑq=J&rÙùALÔRCÎèFBRÊNCÄf~^ QM y]EuñFÅ^éJEAğGĞ§ÃÏhKVÁWNSG÷=JBO=ó'}}},
{{'÷  '},{'HğFKZV&Fî'},{{'Ğ£ ThDOÏWØh~fûıSüFû÷qsuüFûş~ DOÏüG÷H spM Y*ÃUFYWqYÒÚFßYjhOPrJp.'},
{'÷HßeFÌA=ÇIØQFi^rYVÖFzÈo ZAñÔIUGÀÓCz=&RCOèö.'},
{'Ğ—BDEÚÔ@ÈKU]FBCÃIL= îFwAÁGıEîA[ùBzfJyFäUCZAKÎ.'},
{'õÒöCçÜäÖOé[ù ZA~GıÓHÜÄTörCKVoWHTFKCXÚEKó'}}},{{'ıUAeè'},{'öNFKÎFùUQ'},{
{'Ğ“e ÁëXöW sQFPÅA+zÇhA tÙGõ ûĞ‘öNüRMCÆDHËfMFæEi öhAwæEKN.'},
{'Ğ˜ îÏéçÜÇIööWGĞ§tÍæCXFtWjCG÷@UiAçÜÈBO&ù:@^hÚBSFAdÍÔ pQ.'},
{'ÀçLVÈeéçN TF OGĞ“erMPÁFwÄ@J:W=JBÙTFK^rÁÏhOè&FK^ŞÙù.'}}},
{{'Ğ uİeè'},{'ÚQF+ÏFyàÄ'},{{'Ğ£ OuVWØAUFáQêqKêGĞ¦URCÎBfÊNFwzeÍÚGûÀ×üFû÷p^ürTÔPCè&*EO=.'},
{'õÍÚQ^ OuCt@eFBoqKKÏCSBäèöÍæó'},{'À~KÏhùqzÁ DØPÍ+^ OuCVÇ GĞ pPU*AÄjCÃGıSEçÜLÕ.'},
{'øJ&rÙùABU+SÏhuñ@SN yàÄ FÑr~BzåÊNGĞ§LÕôNC~BzÁRVRJ&.'}}},
{{'ş]AAOU'},{'êVC]ğFğ'},{{'Ğ‘êVß]TéçÜ==ÖØÁ:@UF+SöF[ùFy+FàËGûĞœUöüFûĞ‘êVC]ğü.'},
{'Ğ˜BON[WiBKCTÚEGĞ¨ÃIRÏFy@LÈÌæE.'},{'Ğ“HWèö ~o OqOÇP ûøVh&üGú&İHtéçÜäÖOÏC&.'}}},
}local function dV(...)return(d.F[8081]or d.cold(8081,function()return d,D,c,ci,w,dr,a,x,B end))(...)end
function D.newGame()a.draft='';a.candidate=nil;a.originPick=1;D.hid=nil;a.screen='pick'end
local function d8(...)return(d.F[8082]or d.cold(8082,function()return D,E,c,Y,a,x end))(...)end
local function a0(h)return function()a.UI.live(h)end end
local bE={{'page',{'Ğ›DÈDO&ù'}},{'day',{'ÀHÖU'},a0(1)},{'week',{'ÀHÖ+Sö'},a0(7)},{'month',{'ÀHÖ[ù'},a0(30)},{'rest',{'ıUIYBÕWU'},function()if a.Week.pendingAny()then return a0(1)()end;local aE;d.tx(function()a.Week.restDay()end);a.err=c('Û~]:PPJp.')end},
{'eat',{'À'},function()local f=a.person
if q.S(a.hero)and f.cash>=a.Civic.at(2)then if f.satiety>=92 then a.err=c('õ .')elseif a.Week.spend(45)then d.tx(function()f.cash=f.cash-a.Civic.at(2);f.satiety=B(100,f.satiety+42)end);a.err=c('Ày+JG÷áI')..f.satiety..'.'end
elseif(f.rations or 0)>0 then a.UI.eatRation()else a.err=c('øNRADXVFAT.')end
end},{'back',{'ø'},function()a.back()end},{'save',{'÷OÖÅ'},function()if Y.saveSlot(0,true)then a.err=c('÷.')end end},
{'map',{'ş'},function()a.open('map',1)end},{'place',{'Ğœ'},function()a.open('place',1)end},{'hero',{'Ğ“'},function()a.open('hero',1)end},{'deals',{'ı'},function()a.open('deals',1)end},{'body',{'Ğ—eCAp'},function()a.screen='body'end},
{'plan',{'À×İeè'},function()local v=q.S(a.hero);if v then a.Town.show(v)else a.err=c('ÛRCİeó')end end},{'none',{'ø'},function()end},}a.keys={up=1,down=1,page=true}D.ACT=bE
function D.press(e)
local l=bE[a.keys[e]or 1]if not l or l[1]=='page'or not a.playing()then return false end
if a.keys.page and(a.pageMax or 1)>1 then return false end
l[3]()return true
end
local function d1(...)return(d.F[8083]or d.cold(8083,function()return bE,D,c,Y,w,a end))(...)end
d.reg('guide',{screens={help=dV,pick=d8,keys=d1}})
end
local a=d.V
local x,at,y,O,F=d.math.fl,d.math.abs,d.math.max,d.math.round,d.math.clamp
local c=a.L
function a.stop()local i=a.task
a.task=nil
if i and i.building then
a.report={peak=i.peak,slow=i.slow,auto=i.auto,taps=i.taps,code=a.seed}
end
if i and i.ticking and ctx and ctx.set_tick then pcall(ctx.set_tick,ctx,0)end
end
function a.repaint(bo)if not ctx or not ctx.invalidate then return end
a.paints=(a.paints or 0)+(bo and 3 or 1)if a.paints>=12 or(bo and(a.screen=='map'or a.screen=='start'))then
a.paints=0
if pcall(ctx.invalidate,ctx,'full')then return end
end
ctx:invalidate()end
function a.autosave(bo)if not a.dirty or not a.Store or a.inGame==false then return end
a.saveTaps=(a.saveTaps or 0)+1
if bo or a.elapsed~=a.savedDay or a.saveTaps>=6 then
a.savedDay,a.saveTaps=a.elapsed,0
a.tidy(true)local ad,dM=pcall(a.Store.saveSlot,0,false)if not ad or not dM then a.clean();pcall(a.Store.saveSlot,0,false)end
end
end
function a.schedule(i)if i.pending or i.ticking then return end
if ctx and ctx.after and not i.tryTick then
i.pending=true
local ad,b4,n=pcall(function()
return ctx:after(i.hush and 1 or 25,function()if a.task==i and i.pending then i.pending=false;i.auto=i.auto+1;a.step()end
end)end)if ad and b4~=false and not n then return end
i.pending=false
end
if ctx and ctx.set_tick then
local ad,b4,n=pcall(ctx.set_tick,ctx,50)i.ticking=ad and b4~=false and not n
end
end
function a.tidy(k)local _=a.mem()if not _ or _<(a.gcBase or 0)*(k and 1.04 or 1.15)then return end
if pcall(function()ctx.gc:collect()end)then a.gcBase=a.mem()or _ else a.gcBase=1e9 end
end
function a.clean()if d.mods.townart then d.mods.townart.reset()end
if a.House then a.House.forget()end
if a.Plant then a.Plant.forget()end
if a.Pen then a.Pen.forget()end
if a.Scene then a.Scene.shut()end
d.coldShut();d.coldDrop()a.bigNow,a.gcBase=nil,0
a.tidy()end
function a.full(n)return tostring(n):find('memory',1,true)~=nil end
function a.quit()if a.playing()and a.inGame and a.Store then a.Store.saveSlot(0,true)end
a.err=c('õÁ sp]GĞ•ABÉsådF=MCàr ÑO^.')a.leaving=true
end
local function co()if not a.leaving or a.task then return end
a.leaving=nil
local function cW(H)return H and(pcall(function()H:quit()end)or pcall(function()H.quit()end))end
local M=cW(ctx)or cW(ctx and ctx.system)end
function a.step(cF)local i=a.task
if not i then return end
i.started=a.now();i.left=cF and 220 or 110
local ad,cN=coroutine.resume(i.co)local k=a.now()i.slow=y(i.slow,k-i.started)local cG=a.mem()if cG then i.peak=y(cG,i.peak or 0);a.tidy()end
if not ad or coroutine.status(i.co)=='dead'then
a.stop();d.coldShut()
if not ad then
a.failure=tostring(cN);a.resetHits()elseif not i.loading then
a.autosave(i.from~=a.screen)end
a.repaint(i.from~=a.screen)co()return cN
end
a.schedule(i)if cF and not i.hush or(not i.pending and not i.ticking)or(k-i.paint>=(i.hush and 1500 or 350))then
i.paint=k
a.repaint()end
return true
end
function a.run(ak,cE)if not ctx or(not ctx.set_tick and not ctx.after and not ctx.clock)then
local cw=a.screen
local J=ak()if not cE then a.autosave(cw~=a.screen)end
a.repaint(cw~=a.screen)co()return J
end
a.quiet=nil
a.task={from=a.screen,paint=a.now(),co=coroutine.create(ak),phase=1,loading=cE,auto=0,taps=0,slow=0}return a.step()end
function a.busy(aP)a.g=aP;aP:clear(0)a.oy,a.frameOn,a.err=0,nil,nil
local i=a.task
if a.failure then
a.header(c('úíÄKU'))
a.wrap(tostring(a.failure),110)a.text(16,620,c('şÓMÌIÑOÆP~BéUö'),448,20,true)return
end
local dp={'ĞŸĞ¾Ğ´Ğ³Ğ¾Ñ‚Ğ¾Ğ²ĞºĞ°','Ğ›Ğ°Ğ½Ğ´ÑˆĞ°Ñ„Ñ‚','Ğ“Ñ€Ğ°Ğ½Ğ¸Ñ†Ñ‹','ĞŸĞ¾ÑĞµĞ»ĞµĞ½Ğ¸Ñ','Ğ”Ğ¾Ñ€Ğ¾Ğ³Ğ¸','ĞŸÑ€Ğ¾Ğ¸Ğ·Ğ²Ğ¾Ğ´ÑÑ‚Ğ²Ğ¾','Ğ‘ÑĞ´Ğ¶ĞµÑ‚Ñ‹','ĞĞ°ÑĞµĞ»ĞµĞ½Ğ¸Ğµ','ĞœĞ°Ñ€ÑˆÑ€ÑƒÑ‚Ñ‹','ĞšĞ°Ñ€Ñ‚Ğ°'}
local dn={}if not i.building and not i.hush and a.person then
local f=a.person
a.bold(16,150,a.cancel and c('úD=ÙÊöâ€¦')or c('Ğ˜Á '),448,30,true)
a.text(16,205,a.stamp(0)..(a.busySub and('  Â·  '..a.busySub)or''),448,21,true)a.line(40,246,440,246)a.text(40,262,c('ı'),150,21);a.bold(198,262,a.dollars(f.cash or 0),240,22)a.bar(304,c('Ğ—'),f.health or 0,100)a.bar(346,c('Ğ‘'),f.energy or 0,100)
a.bar(388,c('÷'),f.satiety or 0,100)a.bar(430,c('À'),100-(f.stress or 0),100)a.btn(40,560,400,76,c('úD×VM'))a.text(16,650,c('ZAöÍêVß]T'),448,17,true)return
end
a.header('Life17  '..d.ver)
if i.hush then a.text(10,340,c('Ğ öâ€¦'),460,30,true);return end
a.text(10,200,i.building and c('÷è&CO')or c('Ğ Á '),460,30,true)a.text(12,285,(a.ru and dp or dn)[i.phase]or'...',456,23,true)
for e=1,10 do
local t=35+41*(e-1)if e<=(i.phase or 1)then a.ink(t,350,36,18)else a.box(t,350,36,18)end
end
a.box(8,706,464,75)a.text(12,729,c('ú'),456,23,true)end
function a.home()a.stop();a.failure=nil;a.layerKey=nil;a.resetHits();d.coldHold(0)
a.inGame,a.cancel,a.dlg,a.nav,a.err=false,nil,nil,{},nil
if a.Store then a.Store.index=nil;a.Store.loadIndex()end
a.screen='start'if ctx and ctx.invalidate then ctx:invalidate()end
end
local dh={start=1,import11=1,new=1,code=1,creator=1,pick=1,letter=1,origin=1,bio_end=1,obit=1,heir=1,
map=1,world=1,place=1,hero=1,deals=1,journal=1}local bi={shift_event=1,week_report=1,friend_req=1,job_leave=1,biz_event=1,confirm=1,bio_end=1,obit=1,prison=1,escape=1,mug=1,burgle=1,way=1,front=1,story=1,world_event=1,scene=1,heir=1}local a5={map=1,world=1,place=1,hero=1,deals=1,journal=1,start=1}
local dq={press=1,jobs=1,transit=1,care=1,business=1,underworld=1,roster=1,spots=1,town_sum=1,wards=1,housing=1,life=1,mayor_office=1}function a.playing()if a.inGame==nil then return a.person~=nil and a.World~=nil and#(a.World.Cities()or{})>0 end
return a.inGame and a.person~=nil
end
d.screens.confirm=function()local u=a.dlg
if not u then a.screen=a.playing()and'place'or'start';return end
a.header(u.title)local r=a.wrap(u.text,120,444,28)r=y(r+30,320)a.btn(8,r,464,76,u.yes or c('ı'),function()a.dialogAnswer(true)end)a.btn(8,r+92,464,76,c('ú'),function()a.dialogAnswer(false)end)
a.text(16,r+186,c('Ğ‘êVC]ğfâ–¼@Fâ–² YU'),448,17,true)end
local c9={obit=1,prison=1,plea=1,escape=1,bio_end=1,menu=1,slots=1,roster=1,bio=1,start=1,new=1,code=1,creator=1,pick=1,face=1,keys=1,letter=1,origin=1,import11=1,
diagnostics=1,confirm=1,week_report=1,friend_req=1,biz_event=1,story=1,world_event=1,scene=1,heir=1,help=1}local function cv(b)if a.inGame and a.person and a.person.alive and a.Way and a.Way.film then local A=a.Way.force(b);if A then return A end end
if c9[b]or not a.inGame or not a.person then return nil end
if not a.person.alive then return d.screens.bio_end and'bio_end'end
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return'prison'end
if a.Army and a.Army.locked()then return b~='hands'and'front'or nil end
if a.Runs and a.Runs.locked()then return not(b=='hands'and a.Runs.cur.broken)and'run'or nil end
if a.Way then return a.Way.force(b)end
end
local function d7()a.resetHits()a.g:clear(0)a.oy,a.toastShown,a.backFn=0,false,nil
a.pageMax,a.tabCount,a.tabActions=1,0,nil
a.screen=cv(a.screen)or a.screen
local b=a.screen
a.frameOn=(not dh[b]and a.playing())or nil
a.frameModal=bi[b]~=nil or b=='run'and a.Runs.locked()a.frameTabs=dq[b]~=nil
local ak=d.screens[b]if ak then
ak()elseif d.mods.ui_shell and d.mods.ui_shell.drawFallback then
d.mods.ui_shell.drawFallback()else
a.header('Life17  '..d.ver)a.info(2,c('Ğ­ORCsÅUf')..tostring(b))
a.bottom(a.go('start'))end
if a.screen~=b then return false end
a.oy=0
if a.frameOn and not a.frameModal and d.mods.ui_shell then d.mods.ui_shell.dock()end
if a.err and not a.toastShown then
local r=a5[b]and b~='start'and 79 or 4
a.cut(6,r,468,46);a.toast(r,46)end
a.frameOn=nil
return true
end
local function eC(b)if b==a.lastScreen then return end
local ag=a.lastScreen;a.lastScreen=b
if not ag then return end
if b~='town'and d.mods.townart then d.mods.townart.reset()end
if a.Iso then a.Iso.out={}end
if a.Pen then a.Pen.forget()end
if b~='home_up'and a.House then a.House.forget()end
if b~='plant'and a.Plant then a.Plant.forget()end
a.tidy(true)end
local function a9()eC(a.screen)for M=1,4 do if d7()then return end end
end
a.redraw=a9
function a.back()local n=a.nav[#a.nav]
if n then a.screen=n[1]elseif a.playing()then a.screen=a.World and a.World.S(a.hero)and'place'or'map'else a.screen='start'end
end
local function e9(aN,aV,a7)local b=a.screen
local cX=a.navFilter
a.navFilter=nil
if b==aN or b=='confirm'then return end
for e=#a.nav,1,-1 do
local n=a.nav[e]if n[1]==b then
for i=#a.nav,e,-1 do a.nav[i]=nil end
if not cX and a.filter==aV then a.filter,a.page=n[2],n[3]end
if a5[b]then a.nav={}end
return
end
end
if a5[b]then a.nav={}elseif not bi[aN]then a.nav[#a.nav+1]={aN,aV,a7}end
if not cX and a.filter==aV then a.filter=1 end
if a.page==a7 then a.page=1 end
end
local function aw(ak)local aN,aV,a7=a.screen,a.filter,a.page
if aN=='confirm'and a.dlg then aN,aV,a7=a.dlg.from,a.dlg.filter,a.dlg.page end
a.navFilter=nil
local J=ak()e9(aN,aV,a7)
return J
end
a.act=aw
local function cy(e)local aO=(e=='up'or e=='left')and-1 or(e=='down'or e=='right')and 1 or 0
a.err=nil
if e=='back'then
if a.screen=='confirm'then a.dialogAnswer(false);return true end
if bi[a.screen]then return true end
if a.screen=='world'then a.screen='map';a.layerKey=nil;return true end
if a5[a.screen]then return false end
a.back()return true
end
if aO==0 then
if e=='ok'and a.screen=='confirm'then a.dialogAnswer(true);return true end
return false
end
if a.sideOff then return false end
if a.screen=='confirm'then a.dialogAnswer(aO==1);return true end
if not bi[a.screen]and not(a.Runs and a.Runs.locked())and a.Guide and a.Guide.press(aO==1 and'down'or'up')then return true end
if(a.pageMax or 1)>1 then
a.page=F((a.page or 1)+aO,1,a.pageMax)return true
end
if(a.tabCount or 0)>1 then
local h=(a.filter-1+aO)%a.tabCount+1
if a.tabActions and a.tabActions[h]then a.tabActions[h]()else a.filter=h;a.page=1 end
return true
end
if(a.screen=='map'or a.screen=='world')and a.World then
local br=a.World.Cities()local bs=a.World.S(a.sel)or(aO==1 and 0 or#br+1)for M=1,#br do
bs=(bs-1+aO)%#br+1
local m=br[bs]and a.World.cityHex and a.World.cityHex(bs)if m then a.sel,a.center,a.layerKey=m,m,nil;return true end
end
return true
end
return false
end
local bS,bT
local function bV(n)local t,r=n.x or 0,n.y or 0
if n.phase=='down'then bS,bT=t,r;return true end
if n.phase~='up'then return true end
a.err=nil
local aG,s=t-(bS or n.down_x or t),r-(bT or n.down_y or r)bS,bT=nil,nil
if at(aG)+at(s)>30 and a.screen=='map'and a.World then
local l,K=a.World.xy(a.center)if at(aG)>=at(s)and at(aG)<40 then aG=aG<0 and-80 or 80 end
a.center=1+F(F(l,2,a.cols-3)-O(aG/80),2,a.cols-3)+a.cols*F(F(K,3,a.rows-4)-O(s/69),3,a.rows-4)a.layerKey=nil
return true
end
if at(aG)+at(s)>90 and(a.pageMax or 1)>1 then
local u=(at(aG)>at(s)and aG or s)<0 and 1 or-1
a.page=F((a.page or 1)+u,1,a.pageMax)return true
end
for m=1,a.hitCount do
local V=a.hits[m]if t>=V[1]and r>=V[2]and t<V[1]+V[3]and r<V[2]+V[4]then
V[5](t,r)return true
end
end
if(a.screen=='map'or a.screen=='world')and a.tileCount>0 then
for e=1,a.tileCount do
local b2=a.tiles[e]local b9,ff,fa=b2&0x1FF,(b2>>9)&0x3FF,(b2>>19)&0xFFF
local bM,ck=at(t-b9),at(r-ff)if(a.screen=='world'and bM<=230/a.cols and ck<=226/a.rows)or(a.screen=='map'and bM<=40 and ck<=46-bM*23/40)then
a.sel=fa
if a.screen=='world'or b9<36 or b9>444 then a.center=a.sel;a.screen='map'end
a.layerKey=nil
break
end
end
end
return true
end
local cO,cB,bX={},nil,-1000
local function ez(n)local bA=n.phase or n.state
if bA==nil or bA=='down'or bA=='press'then cO[n.key or'']=true
elseif bA~='up'or cO[n.key or'']then return false end
local k=a.now()if k>0 and n.key==cB and k-bX<250 and k>=bX then return false end
cB,bX=n.key,k
return true
end
function on_load(v)ctx=v or ctx;a.canFilm=ctx and ctx.after~=nil;a.home()end
function on_tick(v)ctx=v or ctx;local i=a.task;if i and i.ticking then i.auto=i.auto+1;a.step()end end
function on_resume(v)ctx=v or ctx;if a.task then a.step()end end
function on_draw(v,aP)ctx=v or ctx
if a.task or a.failure then a.busy(aP);return end
if a.mapGo then a.mapGo=nil;if a.World.drawMore(aP)then return end end
a.g=aP
local ad,n=pcall(a9)if not ad and a.full(n)then a.clean();ad,n=pcall(a9)end
a.oy,a.frameOn=0,nil
d.coldShut()a.mem()if not ad then
a.resetHits();aP:clear(0)a.text(14,12,c('úíÑO=f')..tostring(a.screen),450,22)a.wrap(tostring(n),80,440,24)a.btn(8,500,464,70,c('ø '),function()a.nav={};a.screen=a.playing()and'map'or'start'end)
end
end
local df=setmetatable({},{__index=function()return function()end end})local de={houses=1,front=1,town=1,home_up=1,plant=1,run=1,fight=1,hands=1,burgle=1,mug=1,gig=1,escape=1,way=1}local function fi()local i=a.task
if not i then return end
local A=cv(a.screen);if A then a.screen=A end
local aY=d.seenScreens or{};d.seenScreens=aY
if not de[a.screen]and(not d.shelf or aY[a.screen])then return end
aY[a.screen]=true
local b,P=a.screen,a.g
i.hush,a.dry,a.g=true,true,df
local ad,n=pcall(a9)if not ad and a.full(n)then a.clean();a.screen=b;pcall(a9)end
a.g,a.dry,i.hush=P,nil,nil
a.oy,a.frameOn=0,nil
a.screen=b
end
local c1={map=1,world=1,town=1,home_up=1,plant=1,burgle=1,hands=1,fight=1,front=1,run=1,way=1,escape=1}
local function e1()local b=a.screen
if not c1[b]or a.bigNow==b then return end
a.bigNow=b
if b~='town'and d.mods.townart then d.mods.townart.reset()end
if b~='home_up'and a.House then a.House.forget()end
if b~='plant'and a.Plant then a.Plant.forget()end
if a.Pen then a.Pen.forget()end
d.coldDrop(40)a.gcBase=0
end
local function ba(J)if a.swapTo then local fb=a.swapTo;a.swapTo=nil;a.task=nil;_G.L17swap(fb);return J end
if J and a.World and a.playing()then
e1()local i=a.task;if i then i.hush=true end
a.rest()a.World.prepare()if i then i.hush=nil end
if a.inGame then fi()end
end
return J
end
a.ready=ba
function on_input(v,n)ctx=v or ctx
a.mapGo,a.mapMore=nil,nil
local az=n.type=='key'if az and not ez(n)then return true end
if a.failure then
if az or n.phase=='up'then a.home()end
return true
end
if a.task then
if az or(n.type=='pointer'and n.phase=='up')then
local i=a.task
local r=n.y or 0
if i.hush then a.step(true);return true end
if az or(i.building and r>=706)or(not i.building and r>=545 and r<700)then
if i.building then a.home()else a.cancel=true;a.step(true)end
else
i.taps=i.taps+1;a.step(true)
end
end
return true
end
if az then
local eZ=a5[a.screen]and a.screen~='world'if n.key=='back'and eZ then a.err=nil;return false end
return a.run(function()return ba(aw(function()return cy(n.key)end))end,false)end
if n.type~='pointer'then return false end
if n.phase~='up'then return bV(n)end
return a.run(function()return ba(aw(function()return bV(n)end))end,false)end
function on_leave()if not a.task and not a.failure and a.Store and a.playing()and a.inGame and a.dirty then
a.Store.saveSlot(0,true)
end
end
if _G.__TEST then _G.App=d;d.handlePointer=bV;d.handleKey=cy end

end