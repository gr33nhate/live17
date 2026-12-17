return function()
local e=L17
do
local a=e.V
local H,I,v,J,B=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local n,L,r,O,M,ab=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know
local p=r.dice
local function z(x)return c(x[1],x[2])end
local function k()return a.elapsed or 0 end
local A={past={}};a.Dream=A
local function T()return A.s end
function A.on()local b=A.s;return b and not b.st and b or nil end
local function dQ(h)local y=0;for K,x in pairs(h.crafts or{})do y=v(y,x)end;return y end
local function eX()local g=0;for K,F in ipairs(ab.contacts)do if(F.trust or 0)>=35 then g=g+1 end end;return g end
function A.towns()local g=0;for K,D in ipairs(n.Cities())do if not D.ghost then g=g+1 end end;return g end
local dk={fund=function(b,g)return c('ú@Eo'),b.fund,g,true end,fame=function(b,g)return c('Ğ˜ÆdDIåG')..n.title(n.Cities()[b.home]),v(0,O.getFame(b.home)),g end,
pals=function(K,g)return c('Ğ—+Z^zULs M35'),eX(),g end,craft=function(K,g)return c('Ğ› '),dQ(a.person),g end,fight=function(K,g)return c('ø '),M.craftLevel(a.person,24),g end,
wins=function(K,g)return c('Àw=WBh'),a.Ring.get().w,g end,seen=function(K,g)return c('ÀÙRO*KJ'),#ab.visitedCityIds(),I(g,v(2,H(A.towns()*g/18)))end,here=function(b)return c('Ğ‘IåeC')..n.title(n.Cities()[b.c]),n.S(a.hero)==b.c and 1 or 0,1 end,
home=function(b)return c('Ğ‘IåeC')..n.title(n.Cities()[b.home]),n.S(a.hero)==b.home and 1 or 0,1 end,fit=function(K,g)return c('Ğ—'),J(a.person.health),g end,days=function(b,g)return c('À '),I(g,k()-b.since),g end,
}local by={{id='th',t={'÷ '},x={'ıÆAÆFNÍ*q+yÜeF&p*LÆJ^ËQGøìi@FöAA.'},cost=2500,
w={'Ğ VHÈ ÇK'},b={{'÷NIEoÿ'},5},ch={{{'÷N^ q+yZ'},{'Ğ¢ÇBVÇÊ^NG{n} NÊeFÃÜKX.'},{{'pals',3},{'fund',80}}},
{{'Ğ '},{'Ğ£NBNÉVFqs e QFyòÆIñGøìdFwPf J.'},{{'fame',25},{'fund',220}}},{{'÷'},{'Ğ¤j@MJTGĞ¢LISŞW=R[Æ çÜ@.'},{{'fund',1600}}},
{{'À'},{'Ğ—J &UF~VWQÍG{n} V*@IÅÊqKOI^wD@dEH.'},{{'fund',600},{'home',1}}}}},
{id='br',t={'ø '},x={'õf N~AoÏJFÃBj îEsGĞ£PfÔUoÑ„&NÑ„AAGøìieAALOô'},cost=190,
w={'ÀrÈåiAhö'},b={{'Ğ fNÈoÏJ'},5},ch={{{'ÀYUoÑ„&NÑ„'},{'øBweCj Ñ„&NÑ„GĞ“euHTÈdFXWRGĞ‘NBUM{n}.'},{{'here',1}}},
{{'ÀhöS[O'},{'õuhöÃ*OCÖÉoDNOùG÷eÔOFËBÕòJU.'},{{'fund',40},{'here',1}}},{{'Ğ§ì[Ñ„j~'},{'Ğ‘NBU~AAL@UJGĞ˜ÿVCLIÅFBNW Hö.'},{{'pals',4},{'fund',60}}},
{{'ÀÙ=O*y'},{'Ğ•DIÒùBAZïiVöW=RöWCVyIËß~V.'},{{'fund',90},{'here',1}}}}},{id='ch',t={'÷ÈséZ'},x={'ÀF&pPPRAPThÅzVDGĞ¢REÈÅV]KCeèÔd.'},cost=330,last=42,
w={'Ğ‘ÎÈENÜß'},b={{'÷h^ sFt~'},2},ch={{{'ÀXJ^ Ç'},{'Ğ¢@LBUM{n}G{ú|ú+} {K&R|K&R}WBÉAÇAA{Ä|Ä×}.'},{{'fight',25},{'fund',20}}},
{{'ÀLÖCK='},{'Ğ˜[MoÑ„^OFRÃGøFwiróê.'},{{'wins',5},{'fight',40}}},{{'Ğ‘ã*J'},{'Ğ—BjAhJ RUPzeZuJÛG÷LOALI+Dÿô'},{{'wins',14},{'fund',110}}},
{{'À'},{'Ğ‘W+@Gı@ùÈNUFKÍ*JÜKP DZ ÿô'},{{'fight',60},{'fit',70},{'fund',200}}}}},{id='ho',t={'õLÄIZz='},x={'ıZ^ @Ã*&òBYF&eEÅîGøìiF@AADÏ.'},cost=1350,
w={'Ğ ÌP Dæ '},b={{'ÀhAíÄÜÓß'},5},ch={{{'şö Õzê'},{'Ğ£Pfz=U öGĞ—j^OÒFoUM{n}.'},{{'fund',50},{'home',1}}},
{{'Ğ '},{'ıY î ×@GĞ­tKMÏFAwBÅöMU.'},{{'pals',4},{'fund',150}}},{{'õ'},{'{n} {f@|f+}uHQGĞ¦@ {+J|+J} áËöFt@èY&.'},{{'fund',900}}},
{{'ş  '},{'ıZPÜÓSVGĞ“YAXß&ëJr.'},{{'fund',250},{'home',1}}}}},{id='ex',t={'Ğ˜  '},x={'øBSCÆIRCÚdGĞ¢j NFE&e*OtÅÁGøìÍWFeCA+Oô'},cost=1250,
w={'Ğ˜ÈSiAXßåp'},b={{'Ğ—O*LXWJÎ'},2},ch={{{'Ğ‘RCÚd'},{'ÀHXOèUM{n}G{ú|ú+} j î{|}ÜUhMw ÑZW&d.'},{{'seen',5},{'fund',60}}},
{{'÷'},{'ÀJQçFêÁçFAAChçïpö^hË OtÅh+Á.'},{{'fund',390},{'fit',60}}},{{'ÀLÉ[KS'},{'õf àñUMKXFÑt+öMGøEVFC@d.'},{{'seen',12},{'craft',35}}},
{{'õ'},{'úDJÙIÆMVHF&pWÊAoXd*Sô'},{{'fund',800},{'fit',75}}}}},{id='fo',t={'ÀÙßy'},x={'Ğ—BeZuDFCeíÊOÎEÅNDÁGı@ÎÔAÅÄdFÄiX.'},cost=90,
w={'÷ÈAKÒQ'},b={{'Ğ—ÈoKËPyIe'},5},ch={{{'÷ ù'},{'Ğ›yOí{n}zJ{|}^@ùiAUV]ûøCNUhÉC OAAÃqü.'},{{'fund',10},{'home',1}}},
{{'À '},{'ÀYUojÁ×ïÛN[KUoRÊFtjÁ×.'},{{'days',300},{'fund',30}}},{{'õCRUS'},{'À~VRuLÖ*ÚRGú&R N&FKDJFàJÌ.'},{{'days',900},{'pals',3}}},
{{'Ğ¢'},{'ÀEy XMöAAUpMû+üGøBCMY^WZH DS.'},{{'fame',15},{'days',900},{'fund',50}}}}},}A.LIST=by
local function ad(b)b=b or T();return b and by[b.k]end
function A.title(b)local s=ad(b);return s and z(s.t)end
function A.conds()local b,al,bD=A.on(),{},true
if not b then return al,false end
for K,F in ipairs(ad(b).ch[b.ch][3])do local E,o,y,V=dk[F[1]](b,F[2]);al[#al+1]={E,o,y,V};if o<y then bD=false end end
return al,bD
end
local function bs(h,f,o)local b=T();local al=''if f.fund then b.fund=v(0,b.fund+f.fund);al=al..(f.fund>0 and'+'or'-')..a.dollars(math.abs(f.fund))..c('P Ã~CG')end
if f.cut then b.cut=f.cut end
local i={};for j,x in pairs(f)do if j~='fund'and j~='cut'then i[j]=x end end
return al..r.fx(h,i,o)end
local c4
local function dc(ao,D,t,aL)local aj={}for q,m in ipairs(aL)do
local i=m[2]aj[q]={m[1],function(h,o)local b=T();if not b then return''end
local Y=i[1]==0 or p(100)<=B(i[2]+(h.stats[i[1]]or 5)*6,8,92)b.q=B(b.q+(Y and i[3]or i[4]),0,100)
local fb=r.say((Y or not m[4])and m[3]or m[4],o)local f=Y and i[5]or i[6]return fb..(f and' '..bs(h,f,o)or'')..' '..c4()end}end
r.add({[ao]={must=true,t=D,x=t,o=aj}})end
r.later('dr_th1:? dr_th2:? dr_th3:? dr_th4:? dr_br1:? dr_br2:? dr_br3:? dr_br4:? dr_ch1:? dr_ch2:? dr_ch3:? dr_ch4:? dr_ho1:? dr_ho2:? dr_ho3:? dr_ho4:? dr_ex1:? dr_ex2:? dr_ex3:? dr_ex4:? dr_fo1:? dr_fo2:? dr_fo3:?',202,function()return dc end)r.later('dr_fo4:?',203,function()return dc end)local cA={
th={{'Ğ¢QuHpR BÕéï ŞOALI×^YGøEDeuELj TÊéYFAËDèe.'},{'Ğ¢Q NÊE&jGĞ—JÔéWKUÄFQEÎBXOAAsACöFAéA+öMCHÒ.'},{'ä+yÔOósINGøBÏ*TRAKrIoù@^jGĞ¢QWóÉ @sFAÖWCRA&ëQÌ.'}},
br={{'Ğ‘NMÖJF&J Ñ„&NÑ„öÜqæ JTËGĞ§LÕ XuhB&æèÕ^UFzLd*ö.'},{'õiVCÇzÇ NP yùGĞ£TyIîIHÁ*=@dFSíìZ Ë.'},{'ú^ëJ]ûúKJ<|>WBKÕüFAiwBfrFBKZWVGĞ¢LIoNOABDYZWCQÊD.'}},
ch={{'À àJÌP ÿïiyò hBZñÍWÙÜhÖËPDÈåÆ.'},{'÷AK~AfÜóOöGÀPiLóåÇSFé RFs SVÌ.'},{'ÀPï Û^jPThÅLIÉBÑ„&NÑ„FAL=W*DMJ.'}},
ho={{'Ğ‘@èÇÄBuLö CÙ@ïiÁCåZFtàJÙFAöWAísWCKXT.'},{'ıZ DTGĞ—*ÁCz ZQFVZPEFAYAQMÃ.'},{'õ Å@AhMjFADhAoÒùCeÉöÌ^zZZGşö^UBKXMzê]jP^RóKWÎ.'}},
ex={{'Ğ“pWJGøCjAAÅP Æ:PWCÒFB=öÿ*ÁuEÉ^=j.'},{'øBSCK~[Ç^P @sGú J@çFQEŞÊWDÿö Ë.'},{'øBU Sá pBdMÉCï YCÎEM ÃFAÑtAÆI×É.'}},
fo={{'÷×ÔDH~GúØLEàJÙIPeFAÇUAwÑŠÕöMÎFjAÅ+[Ks.'},{'Ğ›y J@çFÎEÓXMByÚIÄïCÓXMBf.'},{'Ğ›yPyòåSGøBCSSFo*OÎEÅ+rd:PCAáí+öF*é.'}},
}local cz={{'øCáFSíJÙ'},{'ÀASíJÙ'},{'Ğœ '}}for ag,f in pairs(cA)do for ae=1,3 do
r.add({['dr_'..ag..'_'..ae]={must=true,quiet=true,t=cz[ae],x=f[ae],o=ae==1 and{
{{'õÁ NØD~EKÓUQ'},{stress=-10,mood=4},{'õiKp~AÑtFADJEKCoN.'}},{{'Ğ‘ãCAEÁWCQ'},{mood=-15,stress=-15},{'øöPjuhOÙFtÑtÅá.'}}}or{
{{'úNUÈEs'},{mood=20,stress=-20,trust=8,satiety=20},{'Ğ fX~rIK HïiàJrIAYE&R.'}},{{'ÀwI Ñ <XZ|Xd>'},{mood=14,stress=-30},{'Ğ¢ï&FëÉVÌFSíÑtT.'}}}}})
end end
function A.another()if A.s and A.s.st and k()-(A.s.end_ or 0)>=365 then A.past[#A.past+1]={A.s.k,A.s.st};A.s=nil;return true end end
local function cV(...)return(e.F[8018]or e.cold(8018,function()return A,ab,c,O,T,r,a,ad,k end))(...)end
function c4()local b=T()local eW=b.need or 0
b.fund=v(0,b.fund-eW);b.need=nil
if b.ch>=4 then cV();return c('ÀÙ=[×Bqæá.')end
b.ch,b.pr,b.rest,b.since=b.ch+1,0,k()+(ad(b).last and 200+p(250)or 450+p(600)),k()
if ad(b).id=='br'then b.c=A.far(b.c)end
return c('Ğ“×BqæáG÷=öÿ]û')..z(ad(b).ch[b.ch][1])..c('Â».')end
function A.far(bc)local bv,fk={},n.Cities()[bc]for U,D in ipairs(n.Cities())do if U~=bc and not D.ghost and D.country==fk.country then bv[#bv+1]=U end end
return bv[1]and bv[p(#bv)]or bc
end
function A.start(j)local be=n.S(a.hero)or a.person.home
local g,l=a.Foe.somebody(nil,(j~=2)and p(2)==1);if j==2 then g=g:match('^%S+')end
A.s={k=j,ch=1,pr=0,fund=0,q=50,n=g,f=l and true or false,home=be,c=be,since=k(),rest=0,did=-99}
if j==2 then A.s.c=A.far(be)end
A.say=nil
a.Past.add(c('À~fIá]')..A.title()..'.',true)a.log(c('Ğœ'),A.title()..'.')end
function A.work(...)return(e.F[8019]or e.cold(8019,function()return e,A,c,a,ad,p,v,I,k end))(...)end
function A.odds()local s=ad();return B(28+(a.person.stats[s.b[2]]or 5)*6,10,90)end
function A.save(g)local b,h=A.on(),a.person
g=I(g,h.cash);if not b or g<=0 then return false end
return e.tx(function()h.cash=h.cash-g;b.fund=b.fund+g;return true end)
end
function A.drop()local b,h=A.on(),a.person;if not b then return end
e.tx(function()h.cash=h.cash+b.fund;b.fund=0;h.mood=v(0,(h.mood or 60)-10);a.Past.add(c('ĞœBà@]')..A.title()..'.',true);A.s=nil;A.free=k()+365;return true end)
a.screen='deals'end
r.later('dr_ask dr_dust:must',204,function()return A,c,r,a,v,I,k end)local function aa(h)local b=A.on()
if not h.alive then return end
if A.s and(A.s.st or 0)>1 then h.stress=v(0,(h.stress or 0)-(A.s.st==3 and 3 or 1))end
if(L.prisonDays or 0)>0 then return end
if not b then
if not A.s and not A.asked and not a.noEvents and M.age(h)>=17 and k()>=60 and not r.q[1]and n.S(a.hero)then A.asked=1;r.push('dr_ask',{})end
return
end
if b.auto and h.energy>=40 then A.work(1,true)end
if r.q[1]or not n.S(a.hero)or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local c_=ad(b).last
if c_ and M.age(h)>c_ then b.q=v(0,b.q-40);b.ch=4;a.log(c('Ğœ'),c('õ .'));cV();return end
if k()-b.since>1825+(b.ch==1 and 365 or 0)then r.push('dr_dust',{m=A.title()});return end
if b.pr>=100 and k()>=b.rest then A.ripe()end
end
function A.ripe()local b=A.on();if not b or b.pr<100 then return false end
local K,bD=A.conds();if not bD then return false end
local g=0;for K,F in ipairs(ad(b).ch[b.ch][3])do if F[1]=='fund'then g=F[2]end end
b.need=g
return r.push('dr_'..ad(b).id..b.ch,{n=b.n,f=b.f,c=ad(b).id=='br'and b.c or b.home})end
function A.heir()if A.s and(A.s.st or A.s.k==2)then A.s=nil;A.asked=nil end;A.past,A.free={},nil;if A.s then A.s.did=-99;A.s.since=k()end end
local function ck(...)return(e.F[8020]or e.cold(8020,function()return e,A,by,M,c,z,a,k end))(...)end
local function ai(...)return(e.F[8021]or e.cold(8021,function()return e,A,cz,cA,c,r,z,a,n,ad,H,v,k,ck end))(...)end
e.reg('dream',{reset=function()A.s,A.asked,A.free,A.say,A.past=nil,nil,nil,nil,{}end,week_end=aa,extra=function()return{s=A.s,a=A.asked,f=A.free,p=A.past}end,setExtra=function(t)A.s,A.asked,A.free,A.past,A.say=t.s,t.a,t.f,t.p or{},nil end,
deal_cards=function(ac)local b=A.s
table.insert(ac,I(#ac+1,3),{b and c('Ğœ: ')..A.title()..(b.st and''or c(' Â·  ')..b.ch)or c('Ğ‘ã[á:PN'),function()A.say=nil;a.screen='dream'end})end,
screens={dream=ai},})local a0=a.Story.epitaphLine
function a.Story.epitaphLine()local o,b=a0(),A.s
for K,m in ipairs(A.past)do o=(o and o..' 'or'')..c('Ğœ û')..z(by[m[1]].t)..(m[2]==3 and c('ü .')or m[2]==2 and c('ü^îfI+KUÄ.')or c('üWCîf.'))end
if not b then return o end
local y=c('Ğœ û')..A.title()..(b.st==3 and c('ü .')or b.st==2 and c('ü^îfI+KUÄ.')or b.st and c('üWCîf.')or c('ü àJfIo×C')..b.ch..'.')
return o and o..' '..y or y
end
end
do
local a=e.V
local H,I,v,J,B=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local n,L,r,O,ab,aF=a.World,a.EduLaw,a.Scene,a.Politics,a.Know,a.Biz
local p=r.dice
local function z(x)return c(x[1],x[2])end
local function k()return a.elapsed or 0 end
local d={r={}};a.Rival=d
local cI={{' '},{' '},{'ö '},{'ÕÊzNË'}}d.TEMPER=cI
function d.firm(ag)for K,l in ipairs(aF.firms)do if l.id==ag then return l end end end
function d.of(l)return l and d.r[l.id]end
function d.turn(l)return v(120,aF.weekNeed(l)*(l.sellPrice or 8))end
local function ak(g)local b=g>=10000 and 500 or g>=1000 and 50 or g>=100 and 10 or 5;return v(5,J(g/b)*b)end
local function e3(l)return v(0,l.cash)+v(0,a.person.cash)end
local function aU(l,g)if e3(l)<g then a.err=c('øCQÊ@Î:WìØ')..a.dollars(g);return true end end
local function eB(l)return l and not l.illegal and(l.cond or 0)>0 and not l.conserved end
local function ar(q)return a.person.stats[q]or 5 end
local function aE(q,aI)return p(100)<=B(aI+ar(q)*6,8,92)end
local function aA(i,g)i.sh=B(i.sh+g,5,95);return c(' õ  ')..(g>0 and'+'or'')..g..'%.'end
local function cq(i,g)i.s=B(i.s+g,5,95)end
local function dg(i)return i.s>=75 and c('MAKÃ@')or i.s>=50 and c(' ')or i.s>=28 and c('TÊSö éV')or c('=BLTÌ')end
d.word=dg
function d.make(l,ap)local f=a.Foe.e
local i
if f and f.p=='trade'and not f.st and not f.riv then
f.riv=l.id;i={n=f.n,f=f.f,t=4,s=60+p(15),foe=true}else local g,bM=a.Foe.somebody(nil,p(2)==1);i={n=g,f=bM and true or false,t=p(4),s=B(26+p(30)+(ap or 0)*8,20,85)}end
i.sh,i.l,i.d,i.old=50,k(),-99,ap or 0
d.r[l.id]=i
return i
end
function d.mult(l)local i=d.r[l.id]if not i then return 1,1 end
if i.m=='gone'then return 1,1.06 end
local t=i.sh
local dZ=I(1.1,0.36+0.0106*t)local bw=0.71+0.0033*t
if i.m=='war'then bw=bw*0.88 elseif i.m=='pact'then bw=bw*1.1 end
local j=l.fmt==1 and 0.5 or l.fmt==5 and 0.85 or 1
return 1-(1-dZ)*j,1-(1-bw)*j
end
function d.pull(l,i)local o=44+(54-i.s)*0.6+((l.cond or 5)-8)*3+(l.hasManager and({0,5,10})[l.mgrTier or 1]or 4)+(l.priceMode==1 and 14 or l.priceMode==3 and-14 or 0)if i.m=='war'then o=o+(i.mine and 20 or-14)end
if i.bw and i.bw>0 then o=o+(i.b or 0)end
return B(o,5,95)end
local function bh(l)return{n=d.r[l.id].n,f=d.r[l.id].f,c=l.cid,id=l.id,m=l.name}end
local function dS(o)local l=d.firm(o.id);return l,l and d.r[l.id]end
local function bO(l,i,ft)i.m,i.u='gone',k()+ft*7;i.sh=80;local f=a.Foe.e;if i.foe and f and not f.st then f.h=I(100,f.h+15);f.riv=nil end end
local function X(ao,D,t,aL,a2)local aj={}for q,m in ipairs(aL)do aj[q]={m[1],function(h,o)local l,i=dS(o);if not l or not i then return c('ıRBÑÛEãCV.')end;local b=m[2](l,i,h,o);if b==false then return false end;return r.say(b,o)end}end
r.add({[ao]={quiet=true,must=a2,t=D,x=t,o=aj}})end
local function T(bx,bq)return{bx,bq}end
local function c5(x,bj)return{x[1]..bj,x[2]..bj}end
r.later('rv_new:? rv_price:? rv_poach:? rv_pact:? rv_order:? rv_dirt:? rv_buy:? rv_fire:?',205,function()return aF,ab,c,L,d,O,T,a,B,p,v,aU,k,X,c5,aA,ar,cq,ak,aE end)
r.later('rv_fall:? rv_back:?',206,function()return aF,d,O,T,a,p,bO,v,aU,k,X,c5,J,aA,ak end)
local function bV(...)return(e.F[8022]or e.cold(8022,function()return p,k end))(...)end
local function aV(l,bx,bq)a.log(c('÷'),l.name..': '..r.say({bx,bq},bh(l)))end
local function aa(h,ax)if not h.alive then return end
local bi=d.last and k()-d.last<28
for ag in pairs(d.r)do local l=d.firm(ag);if not l or(l.cond or 0)<=0 then if d.r[ag].foe and a.Foe.e then a.Foe.e.riv=nil end;d.r[ag]=nil end end
for K,l in ipairs(aF.firms)do if eB(l)then
local i=d.r[l.id]l.age=(l.age or 0)+1
if not i then
if l.age>=8 then d.make(l);if not bi and not r.q[1]and r.push('rv_new',bh(l))then d.last=k();bi=true end end
elseif i.m=='gone'then
if k()>=i.u then local g=(i.old or 0)+1;i=d.make(l,g);if not bi and not r.q[1]and r.push('rv_new',bh(l))then d.last=k();bi=true end end
else
if i.bw then i.bw=i.bw-1;if i.bw<=0 then i.b,i.bw=nil,nil end end
local cu=d.pull(l,i)i.sh=B(i.sh+B((cu-i.sh)*0.12,-4,4)+p(5)-3,5,95)i.s=B(i.s+(50-i.sh)*0.012+(i.m=='war'and-0.9 or 0)+(i.s<45 and 0.3 or i.s<64 and 0.16 or i.s>78 and-0.12 or 0),5,95)
if i.m=='war'and k()>=i.u then i.m,i.mine=nil,nil;aV(l,'Ğ²Ğ¾Ğ¹Ğ½Ğ° Ñ†ĞµĞ½ ĞºĞ¾Ğ½Ñ‡Ğ¸Ğ»Ğ°ÑÑŒ. ĞĞ±Ğ° Ğ²Ñ‹Ğ´Ğ¾Ñ…Ğ½ÑƒĞ»Ğ¸ Ğ¸ Ğ¿Ğ¾ÑÑ‡Ğ¸Ñ‚Ğ°Ğ»Ğ¸ ÑƒĞ±Ñ‹Ñ‚ĞºĞ¸.','the price war is over. Both sides breathed out and counted their losses.')end
if i.m=='pact'then
if p(1000)<=11 then i.m=nil;i.sh=B(i.sh-4,5,95);L.openCase(l.cid,c('÷Up Eù@'),ak(d.turn(l)*0.9),10,3);aV(l,'Ğ¾ ÑĞ³Ğ¾Ğ²Ğ¾Ñ€Ğµ ÑƒĞ·Ğ½Ğ°Ğ»Ğ¸. ĞšĞ¾Ñ‚ Ğ¼Ğ¾Ğ»Ñ‡Ğ°Ğ», Ğ·Ğ°Ğ³Ğ¾Ğ²Ğ¾Ñ€Ğ¸Ğ» Ğ±ÑƒÑ…Ğ³Ğ°Ğ»Ñ‚ĞµÑ€.','the pact came out. The cat kept quiet; the bookkeeper did not.')
elseif i.t==2 and p(100)<=2 then i.m=nil;i.sh=B(i.sh-12,5,95);aV(l,'{n} Ñ‚Ğ°Ğ¹ĞºĞ¾Ğ¼ {ÑĞ±Ñ€Ğ¾ÑĞ¸Ğ»|ÑĞ±Ñ€Ğ¾ÑĞ¸Ğ»Ğ°} Ñ†ĞµĞ½Ñƒ. Ğ’Ğ¾Ñ‚ Ğ¸ Ğ²ĞµÑÑŒ ÑĞ³Ğ¾Ğ²Ğ¾Ñ€.','{n} quietly cut the price. So much for the pact.')elseif k()>=i.u then i.m=nil;aV(l,'ÑÑ€Ğ¾Ğº ÑƒĞ³Ğ¾Ğ²Ğ¾Ñ€Ğ° Ğ²Ñ‹ÑˆĞµĞ», Ñ†ĞµĞ½Ñ‹ ÑĞ½Ğ¾Ğ²Ğ° Ñƒ ĞºĞ°Ğ¶Ğ´Ğ¾Ğ³Ğ¾ ÑĞ²Ğ¾Ğ¸.','the agreement has run out; each sets his own prices again.')end
end
if not bi and not r.q[1]and k()-(i.l or 0)>(i.s<=12 and 14 or 84)and p(5)==1 then
local j=bV(l,i)if j then local o=bh(l);if j=='rv_buy'then o.sum=ak(d.value(l)*(0.8+i.s/200));o.m=a.dollars(o.sum)end
if r.push(j,o)then i.l,i.last,d.last=k(),j,k();bi=true end end
end
end
end end
end
function d.value(l)local s=aF.FORMATS[l.fmt];return s[4]*(l.cond or 5)/10*(0.6+0.2*(l.level or 1))+(l.stock or 0)*(l.unitCost or 0)end
d.DO={{{'Ğ jBEs e'},function(l)return ak(d.turn(l)*0.2)end,function()return 100 end,
function(l,i)i.b,i.bw=10,10;return T('ĞĞ° ĞºĞ°Ğ¶Ğ´Ğ¾Ğ¼ ÑÑ‚Ğ¾Ğ»Ğ±Ğµ Ğ²Ğ°ÑˆĞµ Ğ¸Ğ¼Ñ. Ğ¡Ñ‚Ğ¾Ğ»Ğ±Ñ‹ Ğ´Ğ¾Ğ²Ğ¾Ğ»ÑŒĞ½Ñ‹.','Your name is on every post. The posts are pleased.'),aA(i,7)end},{{'õoù@WB8W=R'},function()return 0 end,function()return 100 end,
function(l,i)i.m,i.u,i.mine='war',k()+56,true;return T('Ğ’Ñ‹ ÑƒÑ€Ğ¾Ğ½Ğ¸Ğ»Ğ¸ Ñ†ĞµĞ½Ñ‹. ĞŸÑ€Ğ¸Ğ±Ñ‹Ğ»Ğ¸ Ğ¿Ğ¾Ñ‡Ñ‚Ğ¸ Ğ½Ğµ Ğ±ÑƒĞ´ĞµÑ‚, Ğ½Ğ¾ Ğ¸ {n} Ñ‚ĞµÑ€ÑĞµÑ‚ ĞºĞ°Ğ¶Ğ´Ñ‹Ğ¹ Ğ´ĞµĞ½ÑŒ.','You dropped your prices. There will be hardly any profit, but {n} bleeds every day too.'),''end,function(i)return i.m~='war'end},
{{'ÀLsOIDL'},function(l)return ak(d.turn(l)*0.3)end,function()return B(20+ar(5)*6,8,90)end,function(l,i)cq(i,-13);i.b,i.bw=8,16;return T('ĞœĞ°ÑÑ‚ĞµÑ€ Ğ¿ĞµÑ€ĞµÑˆÑ‘Ğ» ÑƒĞ»Ğ¸Ñ†Ñƒ ÑĞ¾ ÑĞ²Ğ¾Ğ¸Ğ¼ Ğ¼Ğ¾Ğ»Ğ¾Ñ‚ĞºĞ¾Ğ¼. {n} {ÑĞ¼Ğ¾Ñ‚Ñ€ĞµĞ»|ÑĞ¼Ğ¾Ñ‚Ñ€ĞµĞ»Ğ°} Ğ¸Ğ· Ğ¾ĞºĞ½Ğ°.','The foreman crossed the street with his hammer. {n} watched from the window.'),aA(i,6)end,
function(l,i)return T('ĞœĞ°ÑÑ‚ĞµÑ€ Ğ²Ğ·ÑĞ» Ğ·Ğ°Ğ´Ğ°Ñ‚Ğ¾Ğº Ğ¸ ĞºÑƒĞ¿Ğ¸Ğ» Ğ½Ğ° Ğ½ĞµĞ³Ğ¾ Ğ²ĞµĞ»Ğ¾ÑĞ¸Ğ¿ĞµĞ´. Ğ•Ğ·Ğ´Ğ¸Ñ‚ Ğ¼Ğ¸Ğ¼Ğ¾ Ğ²Ğ°Ñ Ğ½Ğ° Ñ€Ğ°Ğ±Ğ¾Ñ‚Ñƒ, Ñ‚ÑƒĞ´Ğ°.','The foreman took the advance and bought a bicycle. He rides past you to work, over there.'),''end},{{'ÀDß'},function()return 0 end,function()return B(16+ar(4)*6,8,88)end,
function(l,i)cq(i,-8);i.k=(i.k or 0)-1;return T('Ğš Ğ²ĞµÑ‡ĞµÑ€Ñƒ Ğ³Ğ¾Ñ€Ğ¾Ğ´ Ğ·Ğ½Ğ°Ğ», Ñ‡Ñ‚Ğ¾ Ñƒ {g} Ğ² Ğ¼ÑƒĞºĞµ Ğ¼Ñ‹ÑˆĞ¸. Ğš ÑƒÑ‚Ñ€Ñƒ Ğ¼Ñ‹ÑˆĞ¸ Ğ½Ğ¾ÑĞ¸Ğ»Ğ¸ Ñ„Ğ°Ğ¼Ğ¸Ğ»Ğ¸Ñ {g}.','By evening the town knew there were mice in the flour opposite. By morning the mice had {n}\'s surname.'),aA(i,8)end,
function(l,i)O.addFame(l.cid,-5);i.k=(i.k or 0)-1;return T('Ğ¡Ğ»ÑƒÑ… Ğ¾Ğ±Ğ¾ÑˆÑ‘Ğ» Ğ³Ğ¾Ñ€Ğ¾Ğ´ Ğ¸ Ğ²ĞµÑ€Ğ½ÑƒĞ»ÑÑ Ñ Ğ²Ğ°ÑˆĞ¸Ğ¼ Ğ¸Ğ¼ĞµĞ½ĞµĞ¼. ĞœÑ‹ÑˆĞ¸ Ñ‚ĞµĞ¿ĞµÑ€ÑŒ Ñƒ Ğ²Ğ°Ñ.','The rumour went round the town and came back with your name on it. The mice are yours now.'),aA(i,-7)end},{{'À=ßXÄ ù@WBÏ'},function()return 0 end,function(l,i)return B(18+ar(5)*5+(i.k or 0)*8+(i.t==3 and 18 or i.t==4 and-20 or 0),4,92)end,
function(l,i)i.m,i.u,i.mine='pact',k()+364,nil;return T('{n} {Ğ·Ğ°ĞºÑ€Ñ‹Ğ»|Ğ·Ğ°ĞºÑ€Ñ‹Ğ»Ğ°} ÑÑ‚Ğ°Ğ²Ğ½Ğ¸ Ğ¸ {Ğ¿Ğ¾Ğ¶Ğ°Ğ»|Ğ¿Ğ¾Ğ¶Ğ°Ğ»Ğ°} Ğ²Ğ°Ğ¼ Ñ€ÑƒĞºÑƒ. Ğ“Ğ¾Ğ´ Ğ²Ñ‹ Ğ±ĞµÑ€Ñ‘Ñ‚Ğµ Ğ´Ğ¾Ñ€Ğ¾Ğ¶Ğµ. Ğ•ÑĞ»Ğ¸ ÑƒĞ·Ğ½Ğ°ÑÑ‚, Ğ±ÑƒĞ´ĞµÑ‚ ÑÑƒĞ´.','{n} closed the shutters and shook your hand. For a year you charge more. If it comes out, there will be a trial.'),''end,
function(l,i)return T('Â«Ğ¯ Ğ¿Ğ¾Ğ´ÑƒĞ¼Ğ°ÑÂ», {ÑĞºĞ°Ğ·Ğ°Ğ»|ÑĞºĞ°Ğ·Ğ°Ğ»Ğ°} {n} Ğ¸ {Ğ¿Ğ¾Ğ´ÑƒĞ¼Ğ°Ğ»|Ğ¿Ğ¾Ğ´ÑƒĞ¼Ğ°Ğ»Ğ°} Ğ²ÑĞ»ÑƒÑ…, Ğ¿Ñ€Ğ¸ Ğ¿Ğ¾ĞºÑƒĞ¿Ğ°Ñ‚ĞµĞ»ÑÑ….','"I will think about it," said {n}, and thought aloud, in front of the customers.'),aA(i,-2)end,function(i)return not i.m end},}function d.act(...)return(e.F[8023]or e.cold(8023,function()return e,aF,c,d,r,z,a,p,aU,k,bh end))(...)end
function d.ask(l)local i=d.of(l);return d.turn(l)*(2.5+i.s/10)*({1,1.25,0.95,1.2})[i.t]*v(0.7,1-0.06*(i.k or 0))end
function d.bid(...)return(e.F[8024]or e.cold(8024,function()return e,aF,c,d,O,T,r,a,p,bO,aU,k,bh end))(...)end
local function ai(...)return(e.F[8025]or e.cold(8025,function()return aF,c,d,z,cI,a,B,H,v,k,J,ak,dg end))(...)end
function d.show()d.say,d.sum=nil,nil;a.screen='rival'end
function d.button(l)local i=d.of(l);if l.illegal then return c('÷LOUWV')end
return i and i.m~='gone'and c('÷LOWÓ:PBY[')..J(i.sh)..'%'or c('÷LOUÔèV')end
e.reg('rival',{reset=function()d.r,d.last,d.say,d.sum={},nil,nil,nil end,week_end=aa,
extra=function()local aj={};for ag,i in pairs(d.r)do i.id=ag;aj[#aj+1]=i end;table.sort(aj,function(o,y)return o.id<y.id end);return{r=aj,l=d.last}end,setExtra=function(t)d.r={};for K,i in ipairs(t.r or{})do d.r[i.id]=i end;d.last,d.say,d.sum=t.l,nil,nil end,screens={rival=ai}})
end
do
local a=e.V
local H,I,v,J,B=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local n,L,r,O,ab,a7=a.World,a.EduLaw,a.Scene,a.Politics,a.Know,a.Civic
local p=r.dice
local function z(x)return c(x[1],x[2])end
local function k()return a.elapsed or 0 end
local function aO(U)return n.title(n.Cities()[U])end
local d={s={r={},n=1}};a.Mogul=d
d.BANK,d.PAPER,d.CHARTER=80000,25000,12000
local function ak(g)local b=g>=1e6 and 50000 or g>=1e5 and 5000 or g>=1e4 and 500 or g>=1000 and 50 or 5;return v(5,J(g/b)*b)end
d.sum=ak
local function a4(g)local h=a.person;if h.cash<g then a.err=c('ø ')..a.dollars(g)..'.';return true end end
local function aM(g)a.person.cash=v(0,a.person.cash-g)end
local function ar(q)return a.person.stats[q]or 5 end
local function aE(q,aI)return p(100)<=B(aI+ar(q)*6,6,93)end
local function bL(U)return a7.econState(n.Cities()[U]).id end
local function aS(_,b)a.log(_,b)end
local function ct(g)return g>1000 and J(1000+(g-1000)*0.67)or g end
function d.worth()local b,g=d.s,0;if b.b then g=g+d.bankValue(b.b)end;if b.p then g=g+d.paperValue(b.p)end;for K,i in ipairs(b.r)do g=g+d.railValue(i)end;return g end
local bA={{{'àed'},0.5,0.135,0.4,2},{{' '},0.74,0.138,1,6},{{''},0.88,0.152,1.25,7}}d.LEND=bA
function d.loans(y)return v(0,J((y.cap+y.dep)*bA[y.lv][2])-(y.own or 0))end
function d.vault(y)return v(0,y.cap+y.dep-d.loans(y)-(y.own or 0))end
function d.bankValue(y)return v(0,J(y.cap*(0.75+y.tr/250)-(y.own or 0)))end
function d.openBank(...)return(e.F[8026]or e.cold(8026,function()return e,c,d,O,a,n,B,H,aS,aM,a4,aO end))(...)end
function d.depTarget(y)return I(y.cap*(0.6+0.085*y.tr),O.flow(y.c).pay*2)end
function d.ruin(...)return(e.F[8027]or e.cold(8027,function()return c,L,d,O,a,aS,v,I,aM,J,ak,aO end))(...)end
local function dO(...)return(e.F[8028]or e.cold(8028,function()return c,bA,d,r,a,B,p,bL,aS,v,J,ct end))(...)end
function d.run(y)local g=ak(y.dep*(30+p(30))/100);return r.push('mg_run',{c=y.c,sum=g,m=a.dollars(g)})end
local function e_(y,g)local x=d.vault(y);local bu=v(0,g-x)if bu>a.person.cash then local eG=d.ruin(c('SBDRBåVêFíw=.'));return c('ı@Î Q~EEeíVÎEåL=G÷eíVÁ*KJuHËHNGĞ‘ñèãCVFi&ó')..a.dollars(eG)..'.'end
aM(bu);y.cap=y.cap+bu;y.dep=v(0,y.dep-g);y.tr=B(y.tr+14,0,95)return c('õósFEÃçGşPLÔUoêÄfI sAC@jAAğUQAÒùj.')..(bu>0 and c(' ÷ÏPiY~A')..a.dollars(bu)..'.'or'')
end
function d.move(g)local y,h=d.s.b,a.person;if not y then return false end
if g>0 then if a4(g)then return false end elseif y.cap+g<v(20000,y.dep*0.08)or d.vault(y)<-g then a.err=c('äÃPRMLÈÏz@ÎWC@C8% M×UFAéAYiÈ^Ñ„FBÅå=T.');return false end
return e.tx(function()h.cash=h.cash-g;y.cap=y.cap+g;return true end)end
function d.borrow(g)local y,h=d.s.b,a.person;if not y then return false end
if g>0 then
if g>d.vault(y)*0.7 then a.err=c('÷ãE^Ñ„CV]àJdCHŞØzY.');return false end
if(y.own or 0)+g>y.cap then a.err=c('şfÔ=RÜÚJ öGĞ‘ãCÏÎESTJBéWCŞD.');return false end
else g=-I(-g,y.own or 0);if g==0 or a4(-g)then return false end end
return e.tx(function()h.cash=h.cash+g;y.own=(y.own or 0)+g;return true end)end
local function a5(U)return O.flow(U).pay/1000 end
function d.railFull(o,y,eO)return 28*math.sqrt(a5(o)+a5(y))*(0.75+I(eO,14)/16)end
local function e5(o,y,cj)
local g=0
for j=2,#cj do local q=cj[j];g=g+(({1,1.45,2.3})[n.T(q)or 1]or 1)+(n.stream(q,cj[j-1])and 0.8 or 0)end
return ak((g*21000+60000)*(0.55+math.sqrt(a5(o)+a5(y))/150))end
function d.find(ag)for j,i in ipairs(d.s.r)do if i.id==ag then return i,j end end end
function d.routes(...)return(e.F[8029]or e.cold(8029,function()return d,a,n,k,e5,J end))(...)end
local b2={[-1]={{'Á'},0.82,1.14},[0]={{''},1,1},[1]={{''},1.22,0.79}}
d.FARE=b2
function d.take(i)local l=b2[i.fare or 0]local j=({boom=1.18,stable=1,stagnant=0.9,decline=0.66})local bN=i.full*((j[bL(i.a)]or 1)+(j[bL(i.b)]or 1))/2
return bN*l[2]*I(1.05,l[3])*(0.7+0.03*i.q),bN*0.34+i.cost*0.034/52
end
function d.railValue(i)return J(i.p<100 and(i.paid or 0)*0.45 or i.cost*(0.45+0.04*i.q))end
function d.railFix(i)return ak(i.cost*0.009*(10-i.q))end
function d.lay(...)return(e.F[8030]or e.cold(8030,function()return e,c,d,a,n,aS,aM,J,a4,ak end))(...)end
function d.line(i)return aO(i.a)..' â€“ '..aO(i.b)end
local function e6(...)return(e.F[8031]or e.cold(8031,function()return a7,c,d,O,r,n,p,aS,v,I,k,aM,J,ct end))(...)end
local cJ={{{''},1},{{''},1},{{'SPRÚ'},1}}d.TONE=cJ
function d.readers(U)local g,dV=0,n.Cities()[U].country;for q,D in ipairs(n.Cities())do if not D.ghost and D.d then g=g+(D.d.work or 0)^0.7*(q==U and 2.2 or D.country==dV and 1 or 0.25)end end;return 58*math.sqrt(g)end
function d.paperTarget(m)local g=m.reach or 3000;return g*(m.tone==1 and 0.25+m.cr/110 or m.tone==2 and 0.45+m.cr/130 or 0.4+m.cr/220)*(1+I(0.3,(m.star or 0)/100))end
function d.paperValue(m)return J(6000+m.circ*2.6*(0.5+m.cr/100))end
local function eZ(...)return(e.F[8032]or e.cold(8032,function()return d,O,r,B,p,bL,H,v,k,aM,J,ct end))(...)end
function d.suit(m,fu)local g=a.Foe.somebody(nil,p(2)==1);local V=ak(1500+m.circ*0.35);return r.push('mg_suit',{n=fu or g,c=m.c,sum=V,m=a.dollars(V)})end
function d.openPaper(...)return(e.F[8033]or e.cold(8033,function()return e,c,d,a,n,aS,aM,J,a4,aO end))(...)end
local function ce()if not a.Rival then return end;for K,l in ipairs(a.Biz.firms)do local i=a.Rival.of(l);if i and i.m~='gone'then return l,i end end end
d.DO={{{'Ğ f=UO'},function()return B(28+ar(4)*6,10,92)end,function(m)m.cr=I(97,m.cr+9);m.circ=J(m.circ*1.08);O.addFame(m.c,6);return c('ø ,   ,     . ø  . ı +9.')end,function(m)
d.suit(m);return c('Ğœà ëJÌWBÆGÀXuhÁ^ ÒÃ*AÏQZ.')end},{{'÷@ù[ OÎ'},function()return B(45+ar(5)*5,10,94)end,function(m)
m.circ=J(m.circ*1.16);m.cr=v(3,m.cr-8);return c('ûĞ B=ëJBKXüGĞ fË~AzÚANGĞ uHÌMÈğLöGıULC-8.')end,function(m)
m.cr=v(3,m.cr-13);return c('Ğ BfFAyIePR Õ éUGıULC-13.')end},{{'ÀpÊooLÏ*KÙ'},function(m)return B(20+J(m.cr*0.6)+ar(5)*2,10,94)end,function(m)
for F,D in ipairs(n.Cities())do if not D.ghost and(F==m.c or D.country==n.Cities()[m.c].country)then O.addFame(F,F==m.c and 12 or 6)end end;m.cr=v(3,m.cr-4);return c('õf +öMoÒùGÀpÊŞÍ]OíÎEÅPf hUJGĞ˜ÆdDIÖHBE*DNô')end,function(m)
m.cr=v(3,m.cr-7);O.addFame(m.c,-4);return c('şPLPsÔVjuhhUóFŞCsFCiîÒ.')end},{{'Ğ£ÛßLOS'},function(m)return B(25+J(m.cr*0.4)+ar(4)*3,8,92)end,function(m)
local l,i=ce();i.s=v(5,i.s-18);i.sh=I(95,i.sh+9);m.cr=v(3,m.cr-5);return c('÷QWJfIûştÊK  ')..i.n..c('üGøÛGÀËQRALòÒù.')end,function(m)
local K,i=ce();m.cr=v(3,m.cr-9);d.suit(m,i.n);return c('ÀY ëJ[Dïfuhf~AÓêßAKó^.')end,function()return ce()~=nil end,{'ÊLOUP y'}},
{{'Ğ£KÃß×U ñS'},function(m)return B(15+J(m.cr*0.8),8,95)end,function(m)local y=d.s.b;y.tr=I(95,y.tr+12);m.cr=v(3,m.cr-3);return c('û÷Ñ„ : , ,  ü. ı  . ı   +12.')end,function(m)
local y=d.s.b;y.tr=v(2,y.tr-8);return c('Ğ“e qJÌFKs VBÇuÊEGıULCíñË -8.')end,function()return d.s.b~=nil end,{'ÊÏÎEñS'}},
}function d.act(q)local m,s=d.s.p,d.DO[q]if not m or not s or k()-(m.d or-99)<14 then return false end
if s[5]and not s[5]()then a.err=c('øCÖV]')..z(s[6])..'.';return false end
if not a.Week.spend(120)then return false end
return e.tx(function()m.d=k();local a6=p(100)<=s[2](m);d.say=(a6 and s[3]or s[4])(m);aS(c('Ğ“'),z(s[1])..'. '..d.say);return true end)
end
local function X(ao,D,t,aL,a2)local aj={}for q,m in ipairs(aL)do aj[q]={m[1],function(h,o)local b=m[2](h,o);if b==false then return false end;return type(b)=='table'and r.say(b,o)or b end}end
r.add({[ao]={quiet=true,must=a2,t=D,x=t,o=aj}})
end
local function dN()return d.s.b end
local function eY()return d.s.p end
local function cC()return c('ıREìCÅÉïiKóAKòw=Q.')end
local function fn(g)local y=d.s.b;y.tr=B(y.tr+g,2,95);return c(' ıULCíñË ')..(g>0 and'+'or'')..g..'.'end
local function dX(g)local m=d.s.p;m.cr=B(m.cr+g,3,97);return c(' ıULCíVC')..(g>0 and'+'or'')..g..'.'end
r.later('mg_run:? mg_clerk:? mg_min:? mg_widow:?',207,function()return cC,c,L,d,O,a,dN,p,v,X,e_,J,ak,fn,aE end)
local function a0(o)return d.find(o.id)end
r.later('mg_open:? mg_hill:? mg_gran:? mg_strike:? mg_snow:? mg_crash:? mg_suit:? mg_dirt:? mg_cens:? mg_star:?',208,function()return cC,ab,c,L,d,O,a,B,dX,p,a0,v,I,k,X,eY,aM,J,a4,ar,ak,aE end)
local function e8()local b,E=d.s,{}if b.b then for K,j in ipairs({'mg_clerk','mg_min','mg_widow'})do E[#E+1]={j,b.b.c}end end
if b.p then for K,j in ipairs({'mg_dirt','mg_cens','mg_star'})do E[#E+1]={j,b.p.c}end end
for K,i in ipairs(b.r)do
if i.p<100 then for K,j in ipairs({'mg_hill','mg_gran'})do E[#E+1]={j,i.a,i.id}end
else E[#E+1]={'mg_strike',i.a,i.id};if a.season==4 or a.season==1 and a.current and a.current()<=2 then E[#E+1]={'mg_snow',i.a,i.id}end end
end
for q=#E,1,-1 do if E[q][1]==b.last then table.remove(E,q)end end
return E[1]and E[p(#E)]end
local function aa(h,ax)if not h.alive then return end
local b=d.s
if b.b then dO(b.b,ax)end
for K,i in ipairs(b.r)do e6(i,h,ax)end
if b.p then eZ(b.p,h,ax)end
if k()-(b.day or-99)>=70 and not r.q[1]and p(5)==1 then
local j=e8()if j then
local g,l=a.Foe.somebody(nil,p(2)==1);local V=b.b and ak(b.b.cap*0.12)or 0
if r.push(j[1],{n=g,f=l and true or false,c=j[2],id=j[3],sum=V,m=a.dollars(V)})then b.day,b.last=k(),j[1]end
end
end
end
function d.heir()local b=d.s;if b.b then b.b.tr=v(15,b.b.tr-15);b.b.own=0 end;if b.p then b.p.cr=v(10,b.p.cr-10)end end
function d.sell(...)return(e.F[8034]or e.cold(8034,function()return e,c,d,a,aS end))(...)end
local function bE(D,t,an,cx)return function()a.confirm(D,t,an,cx)end end
local function b8(u,aJ,g,fm,bj)a.text(16,u,aJ,200,18);a.box(216,u+4,180,14);a.ink(218,u+6,H(176*B(g/fm,0,1)),10);a.text(404,u,bj or tostring(J(g)),66,18)end
local function ei(...)return(e.F[8035]or e.cold(8035,function()return c,d,a,H,k,aO end))(...)end
local function d0(...)return(e.F[8036]or e.cold(8036,function()return e,c,bA,d,z,a,bE,b8,aO end))(...)end
local function ep(...)return(e.F[8037]or e.cold(8037,function()return c,d,a,n,bE,v,ak,aO end))(...)end
local function eh(...)return(e.F[8038]or e.cold(8038,function()return e,b2,c,d,z,a,bE,b8,H,k,aM,J,a4 end))(...)end
local function em(...)return(e.F[8039]or e.cold(8039,function()return e,c,d,z,cJ,a,bE,b8,v,k,aO end))(...)end
e.reg('mogul',{reset=function()d.s,d.cache,d.say,d.id={r={},n=1},nil,nil,nil end,week_end=aa,extra=function()return{s=d.s}end,setExtra=function(t)d.s,d.cache,d.say=t.s or{},nil,nil;d.s.r,d.s.n=d.s.r or{},d.s.n or 1
if#n.Cities()>0 then for K,i in ipairs(d.s.r)do if i.p>=100 and i.path then n.layRail(i.path)end end;for K,m in ipairs(d.s.old or{})do n.layRail(m)end end end,city_mod=function(D)for K,i in ipairs(d.s.r)do if i.p>=100 and(i.a==D.id or i.b==D.id)then D.econMod=(D.econMod or 0)+6 end end end,
deal_cards=function(ac)local b,h=d.s,a.person
local cZ=b.b or b.p or b.r[1]if cZ or h and h.cash>=12000 then table.insert(ac,I(#ac+1,4),{c('Ğ‘ãCDç]')..(cZ and a.money(d.worth())or c('ñFVFRÕ+[e')),function()a.screen='mogul'end})end end,
screens={mogul=ei,mg_bank=d0,mg_rails=ep,mg_line=eh,mg_paper=em},})
end
do
local a=e.V
local H,I,v,J,B=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local n,L,r,O,M,ab=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know
local p=r.dice
local function z(x)return c(x[1],x[2])end
local function k()return a.elapsed or 0 end
local G={next=60};a.Pal=G
local dv={n='?',f=false,by=1900,k='sea',r=1,cl=0,b=0,c=1,hist={},used={}}local function T()return G.e or dv end
local ba={doc={{''},{'Ñ„'},{''},{'×ÍPN'}},
law={{' '},{'KÿOíÏQ'},{''},{'+O*ÏQ'}},sea={{'ö'},{''},{''},{''}},
stage={{'Ñ„Á'},{'ÁPeE×+'},{'Á  Ñ„'},{'ÕBÑN+'}},}local du={'doc','law','sea','stage'}function G.title(f)f=f or T();return z(ba[f.k][f.r])end
function G.age(f)return a.year-(f or T()).by end
function G.alive()return G.e and not G.e.st end
local function af()return n.S(a.hero)==T().c end
local function aK(b)local _=T().hist;_[#_+1]={a.year,b};if#_>6 then table.remove(_,1)end end
local function aT(g)local f=T();f.cl=B(f.cl+(g>0 and f.cl>60 and v(1,J(g*(105-f.cl)/45))or g),0,100);return g>=8 and c(' ı .')or g<=-8 and c(' ĞœPjAYX.')or''end
local function aU(h,g)if h.cash<g then a.err=c('øCQÊ@Î:WìØ')..a.dollars(g)..'.';return true end end
local function bS(aA,ci,aD)return v(ci,I(J(a.person.cash*aA),aD or 20000))end
local function aE(q,aI)return p(100)<=B(aI+((a.person.stats or{})[q]or 5)*6,8,93)end
local function bF(h,bR,ff)h.mood=B((h.mood or 60)+bR,0,100);h.stress=B((h.stress or 0)+(ff or 0),0,100)end
local function ch()local f=T();return({40,120,350,900})[f.r]end
G.lend=ch
function G.make(g,l,cb)local F=n.S(a.hero)or a.person.home
G.e={n=g,f=l and true or false,by=a.year-B(M.age(a.person)-3+p(5),16,70),k=du[p(4)],r=1,cl=cb,b=k(),c=F,hist={},used={}}G.next=k()+170+p(150);aK(c('À+Z~r'))a.Past.add(c('À~[Ç]')..g..'.',true)
end
local function X(ao,D,t,aL,a2)local aj={}for q,m in ipairs(aL)do aj[q]={m[1],function(h,o)o.v=o.v or 20;local b=m[2];if type(b)=='function'then b=b(h,o)end
if b==false then return false end
if m[4]then bF(h,m[4],m[5])end
local bj=m[3]and aT(m[3])or''
return(type(b)=='table'and r.say(b,o)or b)..bj end}end
r.add({[ao]={must=a2,t=D,x=t,o=aj}})end
local function eS(cb,b)return function(K,o)G.make(o.n,o.f,cb);return r.say(b,o)..' '..c('Ğ¢LIPf ÆIÇ]ûıRüFûıÇü.')end end
local function eN(b)return function(K,o)G.next=k()+200+p(200);return r.say(b,o)end end
r.later('pl_rain:? pl_dog:? pl_tick:? pl_money:? pl_home:? pl_alibi:? pl_wed:? pl_show:? pl_drink:? pl_love:? pl_blood:? pl_bet:? pl_god:? pl_fish:? pl_word:? pl_jail:?',209,function()return c,L,G,T,r,a,n,bF,B,p,eN,v,eS,I,aT,aU,k,X,bS,J,aE end)
r.later('pl_poor:? pl_ill:? pl_foe:? pl_repay:? pl_late:? pl_mine:? pl_far:? pl_bench:? pl_last:? pl_dead:? pl_son:?',210,function()return ab,c,G,T,r,a,n,p,v,I,aU,k,X,J,aE end)
local function az(j,x)local f=T();return r.push(j,{n=f.n,f=f.f,c=f.c,v=x,m=x and a.dollars(x)or nil})end
function G.gone()local f=G.e;if not f or f.st=='dead'then return end
f.st,f.end_='dead',a.year;G.next=k()+1100+p(700);aK(c('Àÿ'))
a.Past.add(c('Ğ£L *Ç]')..f.n..'.',true)end
function G.options()local f,h,av=T(),a.person,{}local aC=M.age(h)local function Q(j,g,aD)if j~=f.last and(f.used[j]or 0)<(aD or 2)then for K=1,g do av[#av+1]=j end end end
Q('pl_fish',2,3);Q('pl_home',1,1);Q('pl_drink',f.r>=2 and 2 or 1);Q('pl_blood',1,1);Q('pl_alibi',aC<50 and 2 or 1,1)if not f.owe then Q('pl_money',3)end
if f.r<4 then Q('pl_show',3)end
if not f.wed and aC>=22 and aC<50 then Q('pl_wed',3,1)end
if h.cash>=60 then Q('pl_bet',2,1)end
if h.cash>=2000 or aC>=35 then Q('pl_word',1,3)end
local a_=a.Family
if a_ and a_.p and a_.p.st>=2 and k()-f.b>1400 then Q('pl_love',1,1)end
if a_ and a_.kids[1]and a_.kidAge(a_.kids[1])<12 then Q('pl_god',4,1)end
if a.Foe.alive()and a.Foe.e.h>=30 then Q('pl_foe',3,1)end
if aC>=58 then Q('pl_bench',4)end
return av
end
local dD={pl_money={0.12,15},pl_bet={0.15,40},pl_blood={0.06,25}}local function aa(h)if not h.alive or a.noEvents or r.q[1]or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local f=G.e
if(L.prisonDays or 0)>0 then
if G.alive()and f.cl>=25 and(f.jail or-999)<k()-300 and p(3)==1 then f.jail=k();az('pl_jail');aK(c('÷ŞOCåö'))end
return
end
local U=n.S(a.hero);if not U then return end
if G.left then local _=G.left;G.left=nil;r.push('pl_son',_);return end
if not f or f.st=='dead'then
if k()>=G.next and M.age(h)>=17 and M.age(h)<(f and 45 or 62)then
local g,l=a.Foe.somebody(nil,p(2)==1)if r.push(({'pl_rain','pl_dog','pl_tick'})[p(3)],{n=g,f=l,c=U})then G.next=k()+200 end
end
return
end
if f.st=='lost'then if k()>=G.next and(f.far or 0)<3 then f.far=(f.far or 0)+1;G.next=k()+1500;az('pl_far',20)end;return end
if f.cl>=35 and k()-(f.aid or-999)>420 then
if h.cash<8 and not f.me then f.aid=k();az('pl_poor',10+10*f.r);aK(c('ÀZÿI@j'));return end
if h.health<35 and f.c==U then f.aid=k();az('pl_ill');aK(c('Ğ‘éPEs[YÕO'));return end
end
if f.owe and k()>=(f.od or 0)then local g=f.owe;f.owe,f.od=nil,nil;az(p(100)<=45+f.r*8+H(f.cl/5)and'pl_repay'or'pl_late',g);return end
if f.me and k()>=(f.md or 0)then f.md=k()+200;az('pl_mine',f.me);return end
if k()<G.next or f.c~=U then return end
f.told=(f.told or 0)+1;G.next=k()+200+p(240)+I(f.told,18)*24
local av=G.options();if not av[1]then return end
local j=av[p(#av)]f.used[j]=(f.used[j]or 0)+1;f.last=j;if j=='pl_wed'then f.wed=a.year end
local b=dD[j]if az(j,b and bS(b[1],b[2])or nil)then aK(z(r.defs[j].t))end
end
local function fw()local f,h=G.e,a.person
if not f or f.st=='dead'then return end
local o=G.age(f)if o>57 and p(1000)<=(o-56)*11 then
local bY=f.st
if not bY and h.alive and n.S(a.hero)==f.c and f.cl>=45 and not a.noEvents and(L.prisonDays or 0)==0 and az('pl_last')then return end
G.gone();if not bY and h.alive then az('pl_dead')end
return
end
if f.st then return end
if f.r<4 and p(100)<=16 then f.r=f.r+1;aK(c('Ğ¢ ')..G.title(f));a.log(c('ı'),f.n..c(':  ')..G.title(f)..'.')elseif f.r>1 and p(100)<=7 then f.r=f.r-1;aK(c('Ğ§Á+[KÙ'))end
f.cl=v(0,f.cl-(k()-(f.did or f.b)>300 and 9 or 4)-H(f.cl/12))if f.cl>12 and f.cl<28 then a.log(c('ı'),f.n..c('uÊÁ G÷jCs[wÑŠTÌ.'))end
if f.cl<=12 then f.st='lost';G.next=k()+1000+p(1200);aK(c('Ğ '));a.log(c('ı'),f.n..c(' ãCÅVGøtÅp~ÌFÓDEáP.'));a.Past.add(c('Ğ rIAzÇZ]')..f.n..'.')end
end
function G.heir(aJ)local f=G.e
G.left=G.alive()and f.cl>=35 and{n=f.n,f=f.f,m=aJ,v=bS(0.05,60,3000)}or nil
G.e=nil;G.next=k()+120+p(200)end
local eR=L.mercy
function L.mercy(aw)local g,aB=eR(aw);local f=G.e
if G.alive()and f.k=='law'and f.r>=2 and f.cl>=35 and(n.Cities()[f.c]or{}).country==aw.country then g=g+4+f.r*3 end
return g,aB
end
local a0=a.Story.epitaphLine
function a.Story.epitaphLine()local b,f=a0(),G.e
if not G.alive()or f.cl<55 or a.person.alive then return b end
return(b and b..' 'or'')..c('ıãC  ~iDzÇ]')..f.n..'.'
end
local b3={doc={{'ÀÓßKT'},function(h,f)if h.health>=90 then return nil,c('õieÖFAfPó SğV.')end;h.health=I(100,h.health+8+f.r*5);if f.r>=3 then a.Body.heal()end;return c('÷óLùFDóEY@FÇóBÁ^NGĞ—e[h~Ù.')end},
law={{'ÀÓßKI^Z'},function(h,f)local aw=L.legalCase;if not aw or aw.helped then return nil,aw and c('ÀEÑZzR ìCRØÁFtd.')or c('÷BPfWVFA×B.')end;aw.helped=1;local j=0.9-f.r*0.1;aw.fine=J(aw.fine*j);aw.prisonDays=J(aw.prisonDays*j);return c('õzRC+òAAAXÄ öUÄö qrËuHËHNG÷HÜNÑ„ Dó@ô')end},
sea={{'ÀÓßhÕAUÄWBÓŞ'},function(h,f)local g=J(12*f.r*f.r*(0.5+p(100)/70));h.cash=h.cash+g;return c('ÀhÕòKF&p*ÇVÌWBÁ SGş~^ÿ@OFÖÇè')..a.dollars(g)..'.'end},
stage={{'ÀÓßKÄIf^Eù@'},function(h,f)local F=n.S(a.hero)or f.c;if O.getFame(F)>=75 then return nil,c('õfÜáí+öFBTRAÓÌMÍ.')end;O.addFame(F,2+f.r*2);return c('Ğ“jÊK×X~PfuL=^LöGĞ—J wLÄÌGĞ˜ÆdDIÖH×.')end},
}G.FAVOUR=b3
G.DO={{{'ÀHÆALPÆ'},true,nil,function(h,f)aT(9);bF(h,10,-12);local b={{'Ğ˜óåAoÿRçGĞ£Pf NÍ*w.'},{'Ğ§OòáVGĞ¢LIÑtBáVFwBÁdô'},{'÷K~Ft~FçM~AHÏG÷Ó~AÓÎFé àJ[EKd.'},{'Ğ“&U~AEOGşOBÛCKDNJ.'}};return z(b[p(#b)])end},
{{'ørÈr'},false,nil,function(h,f)aT(6);bF(h,4,-6);return c('õiróEKXFBK~ÙIEGúÊhÁ LÕW=RöFuÚZ MÉ@.')end},
{{'÷RÈKŞH'},true,function()return bS(0.02,5,2000)end,function(h,f,g)aT(h.cash+g<100 and 14 or 10);return c('ÀXHíëJ[@ØsFEÁ YóÚIVGĞ•EKD~AodCÆEAOZWCŞöMHQ.')end},
{{'ÀÓßzY'},false,nil,function(h,f)if f.me then return nil,c('ÀH*Y ÿÁP VN.')elseif f.owe then return nil,c('ıÇ^jPjzY@.')elseif f.cl<30 then return nil,c('ı[áÃ*ÓîP^ÒZzØÅRr.')end
local g=ch();h.cash=h.cash+g;f.me,f.md=g,k()+365;aT(-3);return c('ıóNÜ&êÄrFwPWC×X~GøBXF')..a.dollars(g)..'.'end},
{nil,false,nil,function(h,f)if f.cl<40 then return nil,c('ú áZuHÌMÒÃEÇ.')elseif k()-(f.fav or-999)<180 then return nil,c('ø=ØìCÓ~GıÇBÅ×S.')end
local b,aB=b3[f.k][2](h,f);if not b then return nil,aB end;f.fav=k();aT(-2);return b end},{{'õLÄIY'},false,function()return T().me or 0 end,function(h,f)f.me,f.md=nil,nil;aT(8);return c('õPLÄòEHSïf Ù&R:WCqYRAÒ.')end},
}function G.name(q)return z(G.DO[q][1]or b3[T().k][1])end
function G.ready()return G.alive()and k()-(T().did or-99)>=14 end
function G.doit(...)return(e.F[8040]or e.cold(8040,function()return e,c,L,G,a,n,af,aU,k end))(...)end
local function bR(f)return f.st=='dead'and c('V×[jÚ')or f.st and c('')or f.cl>=80 and c(' ')or f.cl>=55 and c('Òç*Ç')or f.cl>=30 and c('e*Ç')or c('&JVÌ')end
local function ai(...)return(e.F[8041]or e.cold(8041,function()return c,G,a,n,H,af,ch,v,bR,k end))(...)end
e.reg('friend',{reset=function()G.e,G.next,G.left,G.say=nil,20+p(70),nil,nil end,week_end=aa,year_end=fw,extra=function()return{e=G.e,n=G.next,l=G.left}end,
setExtra=function(t)G.e,G.next,G.left,G.say=t.e,t.n or k()+40,t.l,nil;if G.e then G.e.hist,G.e.used=G.e.hist or{},G.e.used or{}end end,deal_cards=function(ac)local f=G.e;if f then table.insert(ac,I(#ac+1,3),{c('ı: ')..f.n..' Â· '..bR(f),function()G.say=nil;a.screen='friend'end})end end,
screens={friend=ai},})
end
do
local a=e.V
local H,I,v,J,B=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local n,L,r,O,M,ab,Z=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know,a.Odds
local p=r.dice
local function z(x)return c(x[1],x[2])end
local function k()return a.elapsed or 0 end
local w={last=-99};a.Tale=w
function w.page(ao,D,t,aL,a2)local aj={}for q,m in ipairs(aL)do aj[q]={m[1],function(h,o)local b=m[2];if type(b)=='function'then b=b(h,o)end
if b==false then return false end
b=type(b)=='table'and r.say(b,o)or b
return b..(m[3]and r.fx(h,m[3],o)or'')end}end
r.add({[ao]={must=a2,t=D,x=t,o=aj}})end
local X=w.page
local b5={}function w.menu(an)b5[#b5+1]=an end
function w.free(eE)return not a.noEvents and not r.q[1]and a.person.alive and k()-w.last>=(eE or 24)and n.S(a.hero)and(L.prisonDays or 0)==0
and not(a.Trip and a.Trip.away())and not(a.Army and a.Army.f)end
function w.push(j,o)o=o or{};o.c=o.c or n.S(a.hero);if r.push(j,o)then w.last=k();return true end end
function w.part(aA,ci,aD)return v(ci,I(J(a.person.cash*aA),aD or 20000))end
function w.need(h,g)if h.cash<g then a.err=c('øCQÊ@Î:WìØ')..a.dollars(g)..'.';return true end end
function w.try(q,aI)return p(100)<=B(aI+Z.s(q)*6,8,93)end
function w.fame(g)local F=n.S(a.hero);if F then O.addFame(F,g)end end
function w.case(x,eC,dY)L.openCase(n.S(a.hero)or a.person.home or 1,z(x),eC,dY,10)end
function w.gain(g)a.person.cash=a.person.cash+g;return a.dollars(g)end
local aq={thrift={{'Ğ‘LÒÏD'},{'=iQÊãFØÿ=æPfWC+U]Upi-3'},{talk=-3}},
brave={{'Ğ‘'},{' +8,  +5,  -5:    '},{fight=8,scare=5,run=-5}},kind={{'ıwHCLù'},{' +8,  -8, ö ÿ'},{talk=8,scare=-8,prey=15},nil,'hard'},
hard={{'Ğ§Á'},{' +8,  -6,  '},{scare=8,talk=-6},{stress=-2},'kind'},jail={{'Ğ¢ös+[qJS'},{' +6,  +6,  ,  -5'},{fight=6,scare=6,caught=-4,talk=-5}},
road={{'ıe+['},{' +6,  +3,     '},{run=6,talk=3}},wary={{'ø'},{'+ŞöMANMFUpi-5'},{prey=-25,caught=-3,talk=-5}},
merry={{'õÁ '},{' +6,  Á ,  -5:   '},{talk=6,scare=-5},{mood=2},'grump'},grump={{'õpÒÏD'},{' +5,  -4,   '},{scare=5,talk=-4},{stress=-2},'merry'},
hands={{'Ğ—Y&CÇç'},{'Ù=AyMO:WsdE@Î SöW=RöFØA&B@'},{},{energy=-2}},work={{'Ğ¢'},{'wèíJUñö BLFXHDIA+DHOCXÚ'},{},{energy=-2,mood=-1}},
lone={{'ÀhÖèíXdÆ'},{' +6,  ,  -4'},{sneak=6,talk=-4},{stress=-2}},light={{'Ğ›ÁS[ÇS'},{' +6,  ,  ÿ  ö  '},{sneak=6,caught=-5}},
ill={{'ĞœORdD'},{'eCLÁFLÖWV'},{},{health=1,stress=1}},star={{'ÀhÖè^×'},{' +7,  -6:   ö'},{talk=7,sneak=-6,caught=4}},
risk={{'Ğ'},{' +3,  +3,   '},{fight=3,run=3,prey=8}},}local a9={'thrift','brave','kind','hard','jail','road','wary','merry','grump','hands','work','lone','light','ill','star','risk'}
local d={s={c={},have={},no={}}};a.Temper=d
d.KIND,d.ORDER,d.TOP=aq,a9,5
function d.has(j)return d.s.have[j]end
function d.count()local g=0;for K in pairs(d.s.have)do g=g+1 end;return g end
function d.give(j)local _=d.s.have;_[j]=a.year;local bg=aq[j][5];if bg then _[bg]=nil end
a.log(c('Ğ¥'),c('Ğ¢LIÑtEf]')..a.lower(z(aq[j][1]))..'.')a.Past.add(c('Ğ–Ià~BL]')..a.lower(z(aq[j][1]))..'.')end
d.more={}local dK={' '}
local function cl(aW)local g=0
for j in pairs(d.s.have)do g=g+(aq[j]and aq[j][3][aW]or 0)end
for K,an in ipairs(d.more)do g=g+(an(aW)or 0)end
return J(g)end
d.points=cl
for K,aJ in ipairs({'talk','scare','caught','fight','run','sneak'})do
local ap=Z[aJ]
Z[aJ]=function(...)local g,aB=ap(...);local s=cl(aJ)if s==0 then return g,aB end
aB=aB or{};aB[#aB+1]={s,dK,#aB+1}return B(g+s,2,95),aB
end
end
local e1=Z.prey
function Z.prey()return B(e1()+cl('prey'),15,220)end
local function aR(h,o)d.give(o.q or'merry');return{'Ğ¢íZÜîG÷^wWCKKhFØãEKpUQÌ.'}end
local function eA(h,o)local j=o.q or'merry'if w.try(4,12)then d.s.no[j]=1;return{'ĞœyùP^=~ABwFS^ÿGÀhÖèwRfIA×.'}end
d.give(j);return{'õierIÆdGÀw=~ &FÃEi+VCãô'}
end
local dx={{{'ı, Ñ '},aR,{mood=3}},{{'Ğ‘eÌ^^w'},eA,{stress=5}}}r.later('te_thrift:? te_brave:? te_kind:? te_hard:? te_jail:? te_road:? te_wary:? te_merry:? te_grump:? te_hands:? te_work:? te_lone:? te_light:? te_ill:? te_star:? te_risk:? te_urge:? te_idle:?',211,function()return w,c,dx,p,X end)local aX={thrift={'poor',60},brave={'hurt',4},kind={'good',8},hard={'bad',8},jail={'cell',40},wary={'robbed',3},merry={'glad',110},grump={'sad',60},
work={'toil',130},lone={'alone',170},ill={'sick',14},star={'fame',50},risk={'swing',7},road={'towns',10},hands={'craft',75},light={'jobs',10}}d.NEED=aX
local function Q(j,cx,g)if cx then local F=d.s.c;F[j]=(F[j]or 0)+(g or 1)end end
local function aD(h)local y=0;for q,x in pairs(h.crafts or{})do if q~=24 and x>y then y=x end end;return y end
local function dW(h)local b=d.s;local F,R=b.c,b.was
local b9=(L.prisonDays or 0)>0
Q('poor',h.cash<15);Q('cell',b9);Q('glad',(h.mood or 60)>=78 and not b9);Q('sad',(h.mood or 60)<35);Q('sick',(h.illness or 0)>0)Q('toil',a.Jobs.current and h.energy<60)
Q('alone',not b9 and not(a.Family and a.Family.p)and not(a.Pal and a.Pal.alive()))Q('fame',n.S(a.hero)and O.getFame(n.S(a.hero))>=50)if R then Q('hurt',h.health<=R.h-14 and h.health<70);Q('robbed',R.c>=25 and h.cash<R.c*0.45 and(b.bought or 0)<k()-7);Q('swing',R.c>=100 and(h.cash>R.c*1.6 or h.cash<R.c*0.5))end
F.towns=#ab.visitedCityIds();F.craft=aD(h);F.jobs=a.Street and a.Street.get().jobs or 0
b.was={h=h.health,c=h.cash}end
local ca=r.choose
function r.choose(q)local h,F=a.person,n.S(a.hero);local f=r.q[1]local o,y,b=h.cash,F and O.getFame(F)or 0,h.stress or 0
local i=ca(q)if i and f and h==a.person then
local s,ae=h.cash-o,(F and O.getFame(F)or 0)-y
if ae>=3 and s<=0 then Q('good',true)elseif ae<=-3 and s>=0 then Q('bad',true)end
if s<0 then d.s.bought=k()end
end
return i
end
function d.ripe()local b=d.s;if d.count()>=d.TOP then return end
local E={}for K,j in ipairs(a9)do local m=aX[j];if not b.have[j]and not b.no[j]and(b.c[m[1]]or 0)>=m[2]then local bg=aq[j][5]if not(bg and b.have[bg]and(b.c[m[1]]or 0)<(b.c[aX[bg][1]]or 0)*1.3)then E[#E+1]=j end end end
return E[1]and E[p(#E)]end
local function aa(h)
if not h.alive then return end
dW(h)local b=d.s
for j in pairs(b.have)do local R=aq[j]and aq[j][4];if R then for l,g in pairs(R)do h[l]=B((h[l]or 50)+g,l=='health'and 1 or 0,l=='health'and M.healthCap(h)or 100)end end end
if b.have.thrift and p(4)==1 then h.rations=I(20,(h.rations or 0)+1)end
if b.have.hands and n.S(a.hero)and(L.prisonDays or 0)==0 then h.cash=h.cash+2+p(5)end
if b.have.work and a.Jobs.current then h.cash=h.cash+v(1,J((a.Jobs.current.weeklyPay or 20)*0.06))end
if b.have.road and b.at==n.S(a.hero)then b.stay=(b.stay or 0)+1;if b.stay>45 then h.mood=v(0,(h.mood or 60)-2)end else b.at,b.stay=n.S(a.hero),0 end
if not w.free(28)or p(3)>1 then return end
local j=k()-(b.d or-999)>=120 and d.ripe()if j then b.d=k();w.push('te_'..j,{q=j})elseif b.have.light and not b.u1 and p(30)==1 then b.u1=1;w.push('te_urge')elseif b.have.risk and p(40)==1 and h.cash>=10 and k()-(b.u2 or-999)>900 then b.u2=k();local g=w.part(0.1,5,2000);w.push('te_idle',{v=g,m=a.dollars(g)})end
end
function d.lines()local al={};for K,j in ipairs(a9)do if d.s.have[j]then al[#al+1]={z(aq[j][1]),z(aq[j][2]),d.s.have[j]}end end;return al end
function d.heir()d.s={c={},have={},no={}}end
local function ai()a.header(c('Ğ¥'),c('tRJBPf '))
local E=d.lines()local u=a.wrap(E[1]and c('Ğ§LihXMjF ÛFtiÓ~GĞ‘ãCÚAåXZ RUCÅKÿVÌ.')or c('ÀèiD*ÒDGĞ“Xi=dDFeFöFwHBAìCÃRAàM=.'),84,444,24)+12
for K,m in ipairs(E)do
a.card(8,u,464,92);a.bold(20,u+8,m[1],350,21);a.text(400,u+10,tostring(m[3]),60,17);a.wrapAt(m[2],20,u+38,436,21,2);u=u+98
end
a.bottom(a.go('self'))end
w.menu(function()return c('Ğ¥NL]LM')..d.count()..c('  5'),a.go('temper')end)
local function es()a.header(c('ú '),a.person.name)local u=84
for K,an in ipairs(b5)do local b,eF=an();if b then a.btn(8,u,464,66,'',eF);a.text(20,u+21,b,440,21);u=u+74 end end
a.bottom(a.go('deals'))end
e.reg('temper',{reset=function()d.s={c={},have={},no={}};w.last=-99 end,week_end=aa,
extra=function()return{s=d.s,l=w.last}end,setExtra=function(t)local b=t.s or{};b.c,b.have,b.no=b.c or{},b.have or{},b.no or{};d.s=b;w.last=t.l or-99 end,deal_cards=function(ac)ac[#ac+1]={c('ú^]NLFá+FREO'),a.go('self')}end,
screens={temper=ai,self=es},})
end
do
local a=e.V
local H,I,v,J,B=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local n,L,r,O,M,w,W=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Store
local p,X=r.dice,w.page
local function z(x)return c(x[1],x[2])end
local function k()return a.elapsed or 0 end
local P={s={m={},heads={},hon=0,used={}}};a.Clan=P
local aq={mayor={'Ñ'},opus={''},rich={''},crook={' '},star={'öù '},poor={'RUíÕ H'},plain={' '}}
P.KIND=aq
function P.hall()if not P.l then P.l=W.kept('hall');local E={};for q=1,40 do if P.l[q]then E[#E+1]=P.l[q]end end;P.l=E end;return P.l end
function P.kind()local V,h=P.s.m,a.person
local at=a.Street and a.Street.get().rep or 0
return V.mayor and'mayor'or V.opus and'opus'or(V.top or 0)>=50000 and'rich'or((V.cell or 0)>=52 or at>=50)and'crook'or(V.fame or 0)>=60 and'star'or h.cash<40 and#a.Items.allProps()==0 and'poor'or'plain'
end
function P.bury()local h,E=a.person,P.hall();local bt=P.kind();P.s.k0=bt
for q=#E,1,-1 do if E[q].n==h.name and E[q].d==a.year and E[q].b==(h.birthY or 1900)then table.remove(E,q)end end
E[#E+1]={n=h.name,f=h.sex==2,b=h.birthY or 1900,d=a.year,k=bt,c=n.shortPlace(a.hero),w=P.s.m.opus,g=a.gid or 0}
while#E>14 do table.remove(E,1)end
P.l=E;W.keep('hall',E)end
local bH=L.checkDeathBio
function L.checkDeathBio(...)local bY=L.bioSaved;local i=bH(...)if not bY and L.bioSaved then P.bury()end
return i
end
r.later('wo_street:? wo_bust:? wo_book:? wo_chest:? wo_ghost:? wo_debt:? wo_old:? wo_thief:? wo_work:? wo_seer:? dy_will:? dy_relic:? dy_done:? dy_fail:? dy_cousin:? dy_tree:? dy_photo:? dy_sausage:? dy_rumble:?',212,function()return P,M,w,c,a,n,p,v,I,X end)
local function fg(dU)local g=dU*3;local b=g>=1e5 and 10000 or g>=1e4 and 1000 or 100;return I(1e6,J(g/b)*b)end
local function dM(g)return g<0 and-g or g end
function P.honour(g)P.s.hon=B((P.s.hon or 0)+g,-100,100)end
local cF={watch={{'fF&pCQ'},{talk=5}},ring={{'Á*LD@'},{scare=7}},boots={{'DáÍC&ğç'},{run=5,sneak=4}}}
a.Temper.more[#a.Temper.more+1]=function(aW)local b=P.s;local i=b.relic and cF[b.relic];local g=i and i[2][aW]or 0
if#b.heads>0 then if aW=='talk'then g=g+b.hon/12 elseif aW=='scare'and b.hon<0 then g=g-b.hon/12 end end
return g
end
local dJ={mayor=14,opus=16,rich=8,star=8,plain=3,poor=0,crook=-18}
function P.heir(ap)local b=P.s;local bt=b.k0 or'plain'b.heads[#b.heads+1]={n=ap.name,f=ap.sex==2,b=ap.birthY or 1900,d=a.year,k=bt,w=b.m.opus}if#b.heads>8 then table.remove(b.heads,1)end
P.honour(dJ[bt]);b.m,b.will,b.k0={},nil,nil
local F=a.person.startCid;if F then O.addFame(F,J(b.hon/4))end
b.due=k()+5;b.r2=k()+60;b.seen=nil
end
local function ez()local E=P.s.heads;return E[#E]end
local function df(R,h)if R.k=='rich'then return h.cash>=R.n elseif R.k=='fame'then return n.S(a.hero)and O.getFame(n.S(a.hero))>=R.n end
if L.legalCase or(L.prisonDays or 0)>0 or(a.Street and a.Street.get().jobs or 0)>R.n then return nil end
return a.year>=R.by
end
P.willDone=df
local dl={'øNåÁçFdAÒÍ'}function P.pick()local E,al=P.hall(),{}local h,cw=a.person,P.s.used
for q=1,#E do local f=E[q]if f.n~=h.name and not(cw[f.n]and cw[f.n]>=2)then
local av={}local function Q(j)if not cw[j]then av[#av+1]=j end end
if a.year<(f.b or 0)then Q('wo_seer')elseif a.year>=(f.d or 0)then
if f.k=='mayor'or f.k=='star'or f.k=='opus'then Q('wo_street')end
if f.k=='mayor'or f.k=='rich'then Q('wo_bust')end
if f.k=='rich'then Q('wo_chest')end
if f.k=='crook'then Q('wo_thief')end
if f.k=='opus'and f.w then Q('wo_work')end
if f.k=='poor'then Q('wo_debt')end
if f.k~='plain'and f.k~='poor'then Q('wo_book')end
if a.year-f.d<55 and a.year-f.d>=3 then Q('wo_old')end
Q('wo_ghost');if f.k=='plain'then Q('wo_debt')end
end
for K,j in ipairs(av)do al[#al+1]={j,f}end
end
end
return al[1]and al[p(#al)]end
local function aa(h)local b=P.s;local V=b.m
if not h.alive then return end
V.top=v(V.top or 0,H(h.cash));if(L.prisonDays or 0)>0 then V.cell=(V.cell or 0)+1 end
if O.mayorCid>0 then V.mayor=1 end
local F=n.S(a.hero);if F then V.fame=v(V.fame or 0,O.getFame(F))end
local l=ez()if l and b.due and k()>=b.due and w.free(0)then
local g=v(2000,fg(h.cash));if w.push('dy_will',{n=l.n,f=l.f,v=g,m=a.dollars(g)})then b.due=nil end;return
end
if l and b.r2 and k()>=b.r2 and not b.due and w.free(7)then if w.push('dy_relic',{n=l.n,f=l.f})then b.r2=nil end;return end
local R=b.will
if R and l then
local Y=df(R,h)if Y and w.free(7)then if w.push('dy_done',{n=l.n,f=l.f})then b.will=nil;a.Past.add(c('øë^sArK@.'),true)end;return
elseif(Y==nil or a.year>R.by)and w.free(7)then if w.push('dy_fail',{n=l.n,f=l.f})then b.will=nil end;return end
end
if not w.free(35)or k()<150 or p(6)>1 then return end
if l and k()-(b.fd or-999)>500 then
local E={};for K,j in ipairs({'dy_cousin','dy_tree','dy_photo','dy_sausage','dy_rumble'})do if not b.used[j]then E[#E+1]=j end end
if E[1]then
local j=E[p(#E)];local g,bM=l.n,l.f;if j=='dy_cousin'or j=='dy_rumble'then g,bM=a.Foe.somebody(nil,p(2)==1)end
local x=w.part(0.03,12,2500);if w.push(j,{n=g,f=bM and true or false,v=x,m=a.dollars(x)})then b.fd,b.used[j]=k(),1 end;return
end
end
if k()-(b.wd or-999)>420 then
local m=P.pick()if m then
local f=m[2];local x=m[1]=='wo_chest'and 90+p(200)or w.part(0.02,6,300)
if w.push(m[1],{n=f.n,f=f.f and true or false,v=x,m=m[1]=='wo_work'and tostring(f.w)or m[1]=='wo_seer'and z(dl)or a.dollars(x)})then b.wd=k();b.used[m[1]]=1;b.used[f.n]=(b.used[f.n]or 0)+1;a.Past.add(c('÷=uH*O]')..f.n..'.')end
end
end
end
local dL={rich={'øë:WÃß'},fame={'øë]ÆdDI50P^ÏÁ e'},pure={'øë]yÚIÊÕ^BAdÍzR'}}
local function ea(...)return(e.F[8042]or e.cold(8042,function()return P,aq,c,cF,z,a,dL,dM,H,v,I end))(...)end
w.menu(function()if#P.s.heads>0 then return c('Ğ : ')..a.Family.surname(a.person.name,false)..c(' İÆI')..P.s.hon,a.go('house_tree')end end)
e.reg('clan',{reset=function()P.s={m={},heads={},hon=0,used={}};P.l=nil end,week_end=aa,extra=function()return{s=P.s}end,setExtra=function(t)local b=t.s or{};b.m,b.heads,b.used,b.hon=b.m or{},b.heads or{},b.used or{},b.hon or 0;P.s=b end,screens={house_tree=ea},
})
end
do
local a=e.V
local H,I,v,J,B=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local n,L,r,O,M,w=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale
local p,X=r.dice,w.page
local function z(x)return c(x[1],x[2])end
local function k()return a.elapsed or 0 end
local d={s={}};a.Secret=d
local function eM(g)d.s.q=B((d.s.q or 0)+g,0,100);return g>0 and c(' ÷ .')or''end
local function fi()return(d.s.q or 0)>=55 end
local function eL(bx,bq,D)a.Know.addContact(d.s.p or'?',c(bx,bq),n.S(a.hero)or 1,D or 60)end
local S={med={{'ÀYUo=J+'},{'øBCzVDBKUo=J+GĞœÈUpTFtË~BoFAS*N HÊË.'},{'÷NÈ öRH'}},
doc={{'Ğ§ '},{'õP*VhCKÿ@BXoÉGĞ§LOBÇFÈÑŠJGÀrFUpÚFåÛM@I@Ie~Ì.'},{'Ğ   '}},
twin={{'şÛ-tP ÒùZ'},{'õ^Ù=s eCPjAKeJrFêÄòjzYÜ+óì @sïij OÃBÅîÒ.'},{'Ğ fNÈhÕ'}},
pay={{'øÆÍ*×XVR'},{'şö Ù@IjuhXMLX Õ OGøB×CÎBXØU]ûĞ–TüGÀLzHM~C S XZ.'},{'÷=ßBKÛ'}},
}local a9={'med','doc','twin','pay'}d.LIST,d.ORDER=S,a9
r.later('sq_med1:? sq_med2:? sq_med3:? sq_med:? sq_doc1:? sq_doc2:? sq_doc3:? sq_doc:? sq_twin1:? sq_twin2:? sq_twin3:? sq_twin:? sq_pay1:? sq_pay2:? sq_pay3:? sq_pay:?',213,function()return w,c,d,a,p,eL,eM,v,I,X,fi end)
local function az(j)local b=d.s;local x=b.k=='pay'and(j=='sq_pay'and 900+p(12)*100 or 10+p(20))or nil;return w.push(j,{n=b.p,f=b.f and true or false,v=x,m=x and a.dollars(x)or nil})end
local function dP(h)local g,l=a.Foe.somebody(nil,p(2)==1);local j=a9[p(4)]
if j=='pay'then g,l=a.Foe.somebody(nil,false)elseif j=='med'then g,l=a.Foe.somebody(nil,true)elseif j=='doc'then g,l=a.Foe.somebody(nil,false)elseif j=='twin'then g,l=a.Foe.somebody(nil,h.sex==2)end
d.s={k=j,n=0,q=0,p=g,f=l,next=k()+250+p(300)}a.log(c('Ğ¢'),z(S[j][1])..'. '..z(S[j][2]))
end
function d.advance()local b=d.s
if not az('sq_'..b.k..(b.n<3 and b.n+1 or''))then return false end
b.n=b.n+1;b.next=k()+420+p(500);return true
end
local function aa(h)local b=d.s
if not h.alive or b.none or b.fin then return end
if b.n==4 and not b.fin and not r.q[1]then b.n=3 end
if not b.k then if k()>=(b.wait or 60)and w.free(20)then dP(h)end;return end
if k()>=b.next and w.free(24)and b.n<4 then d.advance()end
end
function d.search(...)return(e.F[8043]or e.cold(8043,function()return e,w,c,L,d,z,a,n,p,I,k end))(...)end
function d.heir()d.s={none=p(2)==1 or nil,wait=k()+500}end
local dm={{'Ğ¢o×FÅKÓÿr.'},{'õióNÜàJrIw.'},{'ÀNB+fFAi*N.'}}
local function ai(...)return(e.F[8044]or e.cold(8044,function()return dm,c,S,d,r,z,a,H,I,k end))(...)end
local a0=a.Story.epitaphLine
function a.Story.epitaphLine()local o,b=a0(),d.s;if not b.k then return o end
local y=c('Ğ¢ û')..z(S[b.k][1])..(b.fin and b.fin>=2 and c('ü .')or c('ü àJfIád.'))return o and o..' '..y or y
end
a.Tale.menu(function()local b=d.s;if b.k then return c('Ğ¢: ')..a.lower(z(S[b.k][1]))..(b.fin and''or' Â· '..I(3,b.n)..'/3'),function()d.say=nil;a.screen='secret'end end end)
e.reg('secret',{reset=function()d.s,d.say={wait=40+p(120)},nil end,week_end=aa,extra=function()return{s=d.s}end,setExtra=function(t)d.s,d.say=t.s or{wait=k()+60},nil end,screens={secret=ai},})
end
do
local a=e.V
local H,I,v,J,B=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local n,L,r,O,M,w=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale
local p,X=r.dice,w.page
local function z(x)return c(x[1],x[2])end
local function k()return a.elapsed or 0 end
local d={s={did={},due={}}};a.Fork=d
local function ex(j,u,o)local s=d.s.due;s[#s+1]={k=j,d=k()+u*365+p(700),n=o.n,f=o.f and true or false}end
local function ar(q,g)local h=a.person;h.stats[q]=B((h.stats[q]or 5)+g,1,10)end
local function eQ(b)a.Past.add(b,true)end
r.later('fk_fire:? fk_fire1:? fk_fire2:? fk_sign:? fk_sign1:? fk_sign2:? fk_med:? fk_med1:? fk_med2:? fk_card:? fk_card1:? fk_card2:? fk_door:? fk_door1:? fk_door2:?',214,function()return M,w,c,O,a,n,p,ex,eQ,v,I,X,ar end)
local function fv(j)return function()d.s.w={k=j,y=a.year+20,b=a.year,c=a.person.cash};return{'şéêMq@FyuHD:Pj FLÕzÉùÈVGÀJé^Ó~FÅÓÿCòKQ.'}end end
r.later('le_write:? le_yes:? le_no:?',215,function()return c,d,a,X,fv end)
local dh={rich={'ûøCA=Íü'},love={'ûøCàñÌP XdÆü'},road={'ûĞ£ ü'},pure={'ûúDñ[RUZü'}}function d.kept(...)return(e.F[8045]or e.cold(8045,function()return a end))(...)end
local cB={'fk_fire','fk_sign','fk_med','fk_card','fk_door'}d.FORKS=cB
local function aa(h)local b=d.s
if not h.alive then return end
local aC=M.age(h)if not w.free(24)then return end
if not b.w and not b.wrote and aC>=16 and aC<=34 and k()>=60 and p(8)==1 then if w.push('le_write',{})then b.wrote=1 end;return end
if b.w and a.year>=b.w.y then local R=b.w;b.w,b.w0=nil,R;w.push(d.kept(R)and'le_yes'or'le_no',{m=z(dh[R.k])});return end
for q,f in ipairs(b.due)do if k()>=f.d then
local x=w.part(0.05,60,4000);if w.push(f.k,{n=f.n,f=f.f,v=x,m=a.dollars(x)})then table.remove(b.due,q)end;return
end end
local g=0;for K in pairs(b.did)do g=g+1 end
if g<3 and aC>=19 and aC<=62 and k()-(b.fd or-2000)>=2200 and k()>=400 and p(20)==1 then
local E={}for K,j in ipairs(cB)do if not b.did[j]and not((j=='fk_fire'or j=='fk_card')and h.cash<60)then E[#E+1]=j end end
local j=E[1]and E[p(#E)];if not j then return end
local x=j=='fk_fire'and v(40,H(h.cash*0.7))or j=='fk_card'and v(30,H(h.cash*0.6))or j=='fk_sign'and w.part(0.6,200,15000)or w.part(0.15,80,3000)local o,l=a.Foe.somebody(nil,p(2)==1)if w.push(j,{n=o,f=l and true or false,v=x,m=a.dollars(x)})then b.did[j],b.fd=a.year,k()end
end
end
function d.heir()d.s={did={},due={}}end
e.reg('fork',{reset=function()d.s={did={},due={}}end,week_end=aa,extra=function()return{s=d.s}end,setExtra=function(t)local b=t.s or{};b.did,b.due=b.did or{},b.due or{};d.s=b end,})
end
do
local a=e.V
local H,I,v,J,B=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local n,L,r,O,M,w=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale
local p,X=r.dice,w.page
local function z(x)return c(x[1],x[2])end
local function k()return a.elapsed or 0 end
local d={s={}};a.Opus=d
local S={{id='book',c={15,13},t={'Ğ   '},x={'şOF&pö MTÈÔÕŞÜ×DIK YU.'},
s={{'ÀLÉ[Ñ„Nq'},{'Ğ“HF&pWCVÌ'},{'÷L=+FCCÄ'},{'õ '},{'ÀÙ=[ÛS'}}},
{id='clock',c={7,3},t={'Ğ§f^ áùöÿ ==s'},x={'Ğ‘@ÍCfïÔ@IÖXM==IAáùVFÔdIãE×VÌ.'},
s={{'Ğ§LÁWBQL'},{'÷sMÆLÁd'},{'Ğœ'},{'Ğ‘FM&eEÅNÉö'},{'ÀXÚIoö'}}},{id='cure',c={12,13},t={'Ğ›SDEMSP ñ'},x={'úMÎESÊKDNÍGĞ“UpÚFGĞ“UpMFtÅÓUJ.'},
s={{'÷eíduyO'},{'Ğœ '},{'ĞœIË~BÓÑ„yN'},{'÷twHãù'},{'äXÜLÉ['}}},
{id='bridge',c={21,4},t={'ĞœàF&p*KÁ'},x={'Ğ§LÕ ËFCAàBìCÛÄÒGøBVÇ ÑÛMÊVFyòÅTÌP H.'},
s={{'÷Óß ç'},{'ú'},{'Ğ¢'},{'ÀHÈLÕ à^+'},{'ÀLÉW&'}}},{id='song',c={25,23},t={'úLB[Xd*SDöÒ'},x={'õÁPLÁ]öUFLFpGĞ“×ÄöuöP=ÁMSDö.'},
s={{'ĞœRX^ ËO'},{'øA^jö SDöö'},{'Ğ¥pWCÁÌ'},{'Ğ Vù[Õ^V'},{'À'}}},{id='tree',c={8,20},t={'Ğ¯éF&N[ùVÁM'},x={'÷pF&eEÅîÉVïPRAÎEEÅAKOCË.'},
s={{'ıÆAhÏ'},{'À '},{'ş'},{'ú ù'},{'Ğ¯'}}},}d.LIST=S
local function ad()return S[d.s.k or 0]end
local function aN(s)local h=a.person;return v(M.craftLevel(h,s.c[1]),H(M.craftLevel(h,s.c[2])*0.8))end
d.skill=aN
local aX=35
local function co(g)d.s.q=B((d.s.q or 40)+g,0,100);return g>0 and c(' Ğ &BDJBô')or g<0 and c(' Ğ &BKDNJ.')or''end
r.later('op_doubt:? op_fire:? op_rival:? op_money:?',216,function()return w,c,d,a,n,p,v,X,co end)
local cG={book={{'şO Ë~AXğ+ùÈRUGıÚI OFwiKLVISÑ„GıÏCÓòAhXMPjuEVêj.'},{'şTWrJ]ûÀHSüGĞ­tîBKJ.'},{'õz@IÖXBKÁzFAOtÅNæ éáïÔÕŞuHÕöMÏADñù.'}},
clock={{'Ğœ==IÖRPÔ@IAqDGĞ¢ñùöMLIYFÏÇWÎ.'},{'Ğœ==IáùVF&WsdEHVGĞ“eÔö~ ÎE@ØBÑÛ.'},{'õyIe D^ &æ ZGĞœ==IDñùJFKO[FÄ[VFKÄ.'}},
cure={{'şRIàJÌFQEÓJB&ïjuM×XÍCSô'},{'ÀZÊsAzyÚGúDJÍCHCUpÚFtËd.'},{'õLÖCBDEÊåÅGĞ›öAÖXMdöÔQ.'}},
bridge={{'Ğœà DMAYTï^~ÍPVLWsdEpT.'},{'ĞœàÔÁMXÄW&GøDHÿíUpTFtÑtûüFAXMÁ^Q.'},{'õVLÔFAà qRGĞ˜ÏíàñU~ F ËÜ+R ÁWB.'}},
song={{'ÀÒèfIåVs FCLGşDö[LJfIC.'},{'Ğ¥óDGÀNŞFVIîEÎô'},{'ÀÙCK=ÎEŞBYóÄGÀ&ZPyIJÔÁzZ*Aw^ÏASDöÒ.'}},
tree={{'Ğ¯é[ùVÁFSPFåGøEÖ^W*NUhÉVFAoV.'},{'õ ÉCND~[Xğ ùVGĞ•ENò Ñ„+.'},{'÷ÎFoARCLÏFM&eEÊVZGĞ›öAòWsPöW.'}},
}r.later('op_last:?',217,function()return d,X end)function d.finish(...)return(e.F[8046]or e.cold(8046,function()return c,d,O,cG,z,a,n,B,ad,p,H,aN end))(...)end
local function bV()local b=d.s;return b.k and not b.fin and not b.turn and k()-(b.did or-99)>=7 end
function d.start(q)local s=S[q];if d.s.k and not d.s.fin then return false end
if aN(s)<aX then a.err=c('÷+JB+TyIsyGøìØ')..aX..c('  100,   ')..aN(s)..'.';return false end
return e.tx(function()local ap=d.s;d.s={k=q,st=1,pr=0,q=38+H(aN(s)/8),since=k(),inc=ap.inc,left=ap.left};a.log(c('ı '),z(s.t)..'. '..z(s.s[1])..'.');a.Past.add(c('øQEREO]')..z(s.t)..'.');return true end)
end
local function aD(s)return 42+H(aN(s)*0.45)end
local function da(g,m)local b,s=d.s,ad();b.did=k();b.pr=b.pr+g;if m<0 or b.q<aD(s)then co(I(m,m<0 and m or aD(s)-b.q))end
M.gainCraft(a.person,s.c[1],1)if b.pr>=100 then b.pr=100;b.turn=k()+1 end
end
function d.work(...)return(e.F[8047]or e.cold(8047,function()return e,w,c,L,d,a,ad,p,H,I,k,co,bV,aN,da end))(...)end
function d.fee()return w.part(0.02,6,400)end
local dH={'op_doubt','op_fire','op_rival','op_money'}local function aa(h,ax)local b=d.s;if not h.alive then return end
if(b.left or 0)>0 then b.left=b.left-1;h.cash=h.cash+(b.inc or 0)end
local s=ad();if not s or b.fin then return end
if b.auto and bV()and(L.prisonDays or 0)==0 and n.S(a.hero)and h.energy>=45 then h.energy=h.energy-10;da(4+H(aN(s)/40),p(3)==1 and 1 or 0)end
if b.turn and k()>=b.turn and(b.st==5 and not r.q[1]and n.S(a.hero)and(L.prisonDays or 0)==0 or w.free(14))then
local x=b.st==4 and w.part(0.5,250,20000)or w.part(0.05,15,1500);local g,l=a.Foe.somebody(nil,p(2)==1)local j=b.st==5 and'op_last'or dH[b.st]if w.push(j,{n=g,f=l and true or false,m=z(s.t),v=x,s2=a.dollars(x)})then if b.st<5 then b.st=b.st+1;b.pr=0;b.turn=nil;a.log(c('ı '),z(s.s[b.st])..'.')end end
end
end
function d.heir()local b=d.s;d.s={inc=b.inc,left=b.left}end
local function ck(...)return(e.F[8048]or e.cold(8048,function()return M,c,S,d,aX,z,a,aN end))(...)end
local function ai(...)return(e.F[8049]or e.cold(8049,function()return e,c,d,cG,z,a,B,ad,H,v,k,ck end))(...)end
w.menu(function()local b,s=d.s,ad()return s and c('ıREO]')..a.lower(z(s.t))..(b.fin and''or' Â· '..b.st..'/5')or c('ıREO:PN'),function()d.say=nil;a.screen='opus'end end)
e.reg('opus',{reset=function()d.s,d.say={},nil end,week_end=aa,extra=function()return{s=d.s}end,setExtra=function(t)d.s,d.say=t.s or{},nil end,screens={opus=ai},})
end
do
local a=e.V
local H,I,v,J,B=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local n,L,r,O,M,w,W=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Store
local p=r.dice
local function z(x)return c(x[1],x[2])end
local function k()return a.elapsed or 0 end
local S={{id='zero',t={'÷ '},x={'úÈÁzEÃAABÚIÊVI$3000.'},go=function(h)h.cash=0 end,f=function(h,o)if h.cash>=3000 then return true end;if k()-o.d>1826 then return false end end},
{id='pure',t={'Ğ§DCÇç'},x={'ıÉùÈÊÕ^ŞFöiAdÍzR.'},f=function(K,o)if L.legalCase or(L.prisonDays or 0)>0 or(a.Street and a.Street.get().jobs or 0)>o.j then return false end;if k()-o.d>=7305 then return true end end},
{id='home',t={'ı'},x={'ÀÚ+ùÈÊÅKçÈeFCÖ^f.'},f=function(K,o)if n.S(a.hero)~=o.c then return false end;if k()-o.d>=5479 then return true end end},
{id='road',t={'À-'},x={'Ğ—ByÚIÊKîÈz@ùQAKRO.'},f=function(K,o)if#a.Know.visitedCityIds()>=I(12,o.n)then return true end;if k()-o.d>3652 then return false end end},
{id='kids',t={'Ğ‘ã*DY'},x={'õNDßVêzV.'},f=function(h)if#a.Family.kids>=4 then return true end;if M.age(h)>60 then return false end end},{id='mayor',t={'Ğœ Ñ'},x={'÷ÈÑHzEhùQAÆAV.'},f=function(h)if O.mayorCid>0 then return true end;if M.age(h)>=36 then return false end end},
{id='free',t={'õã+[ù'},x={'ı@ùÈÊÕWJOèAJUñ.'},f=function(K,o)if a.Jobs.current then return false end;if k()-o.d>=4383 then return true end end},{id='ace',t={'ĞœDLWBCD'},x={'ıUÆAXØsyEED.'},f=function(h)for j,x in pairs(h.crafts or{})do if j~=24 and x>=100 then return true end end;if M.age(h)>70 then return false end end},
{id='rich',t={'Ğ§VêI~Ò+'},x={'ıLÈåÃRC$250 000.'},f=function(h)if h.cash>=250000 then return true end end},{id='old',t={'õ '},x={'ıßEÏyÚAÚ.'},f=function(h)if M.age(h)>=85 then return true end end},
}local d={s={}};a.Dare=d
d.LIST=S
function d.stars()if not d.st then d.st=W.kept('dares')end;return d.st end
function d.open()return not d.s.k and k()<=90 and#(a.Clan and a.Clan.s.heads or{})==0 end
function d.take(q)local s=S[q];if not d.open()then return false end
return e.tx(function()local g=0;for K,D in ipairs(n.Cities())do if not D.ghost then g=g+1 end end
d.s={k=q,d=k(),c=n.S(a.hero),j=a.Street and a.Street.get().jobs or 0,n=v(3,g-1)}if s.go then s.go(a.person)end
a.log(c('Ğ˜'),z(s.t)..'. '..z(s.x));return true
end)end
local function eV(a6)local b=d.s;local s=S[b.k];b.st=a6 and 2 or 1
if a6 then
local at=d.stars();local eT=not at[s.id];at[s.id]=(at[s.id]or 0)+1;W.keep('dares',at);if eT and a.Odds then a.Odds.xp(60)end
a.Past.add(c('Ğ˜áOCÓ@]')..z(s.t)..'.',true);a.log(c('Ğ˜'),z(s.t)..c(']ÕBÉF+ÎŞ.'));O.addFame(n.S(a.hero)or 1,8)
else a.log(c('Ğ˜'),z(s.t)..c(':WCÖGĞ–IÓYV[Õ TR.'))end
end
local function bH(ax)local b,h=d.s,a.person;if not b.k or b.st or not h.alive then return end
local i=S[b.k].f(h,b);if i==nil then return end
eV(i);if ax then ax.stopReason=i and c('Ğ˜áOCÓ@]')..z(S[b.k].t)or c('Ğ˜áOCpÉd')end
end
d.check=bH
function d.heir()d.s={}end
local function c9(t,u,i,bN)
local ah={}for q=0,10 do local o=-math.pi/2+q*math.pi/5;local m=q%2==0 and i or i*0.42;ah[#ah+1]=t+m*math.cos(o);ah[#ah+1]=u+m*math.sin(o)end
if bN then for j=1,#ah-2,2 do for C=0,3 do local l=C/4;a.line(t+(ah[j]-t)*(1-l),u+(ah[j+1]-u)*(1-l),t+(ah[j+2]-t)*(1-l),u+(ah[j+3]-u)*(1-l))end end
else for j=1,#ah-2,2 do a.line(ah[j],ah[j+1],ah[j+2],ah[j+3])end end
end
local function d5(...)return(e.F[8050]or e.cold(8050,function()return c,S,d,z,a,c9 end))(...)end
local ds={mayor={{'Ğ“  '},{'şğÊDFfi'}},opus={{'úDJfIÿ'},{'ĞœDLPRWBÄ'}},
rich={{'Ğ‘QDEàJÙIZ'},{'şñU jWV'}},crook={{'õyIe^MKÃd'},{'ÀYù[hJB@'}},star={{'Ğ—'},{'Ğ—JWCNXTÌ'}},
poor={{'øÎEÅàJÙFHCe^U'},{'Ğ£Á RU^zÖ SñZ'}},plain={{'÷Ù=AjV~AÄ'},{'Ğ§Oíà'}},
}local dA={mayor={'ûĞ¯iAÁ îòCFØé &[iJ SöüFUhMpO.'},opus={'ûĞ¯^Ó~FãEàJÙGĞœÅ&V~]ÿÁ -GıÉùÈVüFUhMÙ=.'},
rich={'ûĞ§ÖCŞóÛdFEù@áGĞœiÑtÉJüFUhMÑ„ùñ.'},crook={'ûĞœAfPLÄrIEKG÷ qrÃFtéAQüFUhM.'},
star={'ûĞ¯ îWBPDOGıCoFCÓDEKËóüFUhMKéO.'},poor={'ûĞœÅ&óK=O*HGĞ¯ ãEKZÔFtK=OüFUhMJ.'},
plain={'ûşCEiçóÇzÇG÷ÎX[[çÄzêüFUhMKJé.'},}local Z={};a.Obit=Z
function Z.score(...)return(e.F[8051]or e.cold(8051,function()return M,d,a,B,H,v,I end))(...)end
function Z.came()
local g=1;for K,F in ipairs(a.Know.contacts)do if(F.trust or 0)>=30 then g=g+1 end end
local l=n.S(a.hero)and O.getFame(n.S(a.hero))or 0
return g+#a.Family.kids+(a.Family.p and 1 or 0)+(a.Pal and a.Pal.alive()and 1 or 0)+v(0,l)*4+(a.Foe and a.Foe.e and 1 or 0)end
local dI={{85,{'Ğ–FE&e*MO'}},{65,{'Ğ‘ '}},{45,{'Ğ¥ '}},{25,{'úî+[FB ÿÁÔrQ'}},{0,{'şeç*LU'}}}
function Z.verdict(g)for K,x in ipairs(dI)do if g>=x[1]then return z(x[2])end end end
local function fq(...)return(e.F[8052]or e.cold(8052,function()return c,z,a end))(...)end
local function ai(...)return(e.F[8053]or e.cold(8053,function()return ds,M,c,S,L,d,Z,dA,z,a,n,H,v,c9,fq end))(...)end
w.menu(function()local b=d.s;return b.k and c('Ğ˜: ')..a.lower(z(S[b.k].t))..(b.st==2 and c(' Â· ')or b.st==1 and c(' Â·^pÉd')or'')or c('Ğ˜'),a.go('dares')end)
e.reg('obit',{reset=function()d.s,d.st={},nil end,week_end=function(K,ax)bH(ax)end,extra=function()return{s=d.s}end,setExtra=function(t)d.s=t.s or{}end,deal_cards=function(ac)if d.open()then table.insert(ac,I(#ac+1,3),{c('Ğ˜áO:PÚIXØo'),a.go('dares')})end end,
screens={obit=ai,dares=d5},})
end
do
local a=e.V
local H,I,v,J,B=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local n,L,r,O,M,w,Z=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Odds
local p,X=r.dice,w.page
local function z(x)return c(x[1],x[2])end
local function k()return a.elapsed or 0 end
local d={s={crew={},plan={}}};a.Heist=d
local bm={{'õÿ'},{'Ğ‘'},{'÷'},{'õ'}}local bC={{{'+DÉVFÃBDNd'}},{{'T[s&'}},{{'ÎB LHZ'}},{{'êM+'}},
{{'SÊMYO'}},{{'ÊDAoS'}},{{'pM^w'}},{{'ÅÁMEÚOùj'}},}local ba={{{''},1,3},{{'ö'},2,5},{{''},3,1}}
local S={{id='train',t={'ÀU*KÕ'},x={'Ğ P yù éPÕÁMJUñCùR*ÇGúNoNÊzZd.'},loot=22000,base=46,gear=400,
a={{'÷ù'},{'õé^^Ñ„Z'},{'Ğœ'}}},{id='casino',t={'şØûĞ¤p+ü'},x={'ı@ATöMÔJFK^ù@FCKöGĞ§s HCyFs ãCÖÇS.'},loot=38000,base=40,gear=900,
a={{'Ğ—'},{'À'},{'Ğ§Á '}}},{id='museum',t={'Ğ û÷ÕBZ@Şáü'},x={'şj@I YdCùEK DZFÆIDe*AXğ @IOQRÍ*&.'},loot=60000,base=33,gear=1500,
a={{'ş'},{'Ğ— '},{'ş'}}},{id='mint',t={'ĞœéVÍ*p'},x={'Ğ¢jzRöM@GĞ‘JdGĞ•ÿÁ OtÅX~ &B ZFACKMKs.'},loot=130000,base=22,gear=3500,
a={{'À'},{'À ù'},{'÷'}}},}d.LIST,d.ROLE,d.WAY,d.QUIRK=S,bm,ba,bC
local function cY(h,g)h.health=v(6,h.health-g)end
local function am()return S[d.s.k or 0]end
local function a5(D)return I(n.Cities()[D]and n.Cities()[D].class or 1,5)end
function d.able()return M.age(a.person)>=18 and k()-(d.s.last or-9999)>=1800 end
function d.close(bO)local b=d.s;d.s={open=b.open,n=b.n,last=bO and k()or b.last,due=b.due,crew={},plan={}}end
function d.chance(au,R)local b,s=d.s,am();if not s then return 50 end
local m=ba[R];local a1=b.crew[m[2]];local fa={{k=m[3],w=2},{a1 and(a1.s-5)*3 or-18,a1 and{'RUWBÏÁ Æ'}or{''}},{(b.sc or 0)/7,{''}},{b.plan[au]==R and 6 or-6,b.plan[au]==R and{' '}or{' '}},
{-(b.al or 0)*9,{''}},{(au*7+R*5+(b.seed or 0))%3*8-8,{'jEÆ'}}}return Z.calc(s.base,fa,8,90)end
local dr={{{'Ğ—jPÄÜ&æÌG÷ePEÅëJ ûfü.'},{'õiÓòáíFtKZ^jAZOrFîòòj.'},{'øASGĞ¢ãE Ã-tJEå&FåáMfj.'}},
{{'õfuhòBÓêËÜKJUJrIo+JDÏïiwÿóNwNÌ.'},{'Ğ§LÕuÚIÄMNO^jzLJPjzêIAKëJ Ñ„&NÑ„AV.'},{'ûõiM÷sÁ+?ü ûúMÎüGøtÅ+VFtáÃ*÷sÁFØé @IK.'}},
{{'ıêIÖBÆC ÃÌZGúNoK&RBoÁÜ~BÅQÌ.'},{'õÁ qEÚIËïÙsI O róÖöQR.'},{'Ğ¢H^ó CÑ„jGúğÔÓ~Ôì]áíô'}},
}local di={{{'Ğ¢EÅÖ]JE=HGúØJEYFEs D@S.'},{'úèZJfïi&æòêIÇÃFoîBÅqLáGøEÑtJ.'}},
{{'û÷sÁ LPuHZ XüFëJ NOÜKÄ[íÏË.'},{'Ğ£àULOCëJÙIés@ZP ñöïfuHD~FØqKOÒ.'}},
{{'÷@BëJfIGĞ“ DFSíMYYFÄih.'},{'õiK=~FØ@IHÃï^Ù=szZCqòÊAqXHJ.'}},
}local function au(q,R)return function()local b=d.s;if not am()then return{'øIìCÃ~f.'}end
local Y=p(100)<=d.chance(q,R);local a1=b.crew[ba[R][2]]local aV=z(Y and dr[R][p(3)]or di[R][p(2)])if Y then b.won=(b.won or 0)+1 else b.al=(b.al or 0)+(R==3 and 2 or 1);if a1 and p(2)==1 then aV=aV..' '..a1.n..': '..z(bC[a1.q][1])..'.'end end
b.act=q+1
if q<3 then d.next('he_'..am().id..(q+1))elseif(b.al or 0)>=1 then d.next('he_run')else d.next('he_split')end
return aV
end end
local function fs(q,o,y,F,bs)return{{o,au(q,1),bs},{y,au(q,2),bs},{F,au(q,3),bs}}end
local dq={stress=4,energy=-5}
r.later('he_train1:? he_train2:? he_train3:? he_casino1:? he_casino2:? he_casino3:? he_museum1:? he_museum2:? he_museum3:? he_mint1:? he_mint2:? he_mint3:?',218,function()return dq,X,fs end)
local function cR(h)local b=d.s;local s=am()or S[1]w.case({'úNOCS'},500,({1300,1700,2000,2900})[b.k or 1]);if L.legalCase then L.legalCase.dueDay=k()+4 end
h.stress=I(100,(h.stress or 0)+25);a.Past.add(c('Ğ‘ãCNOCÓJ~Ù]')..z(s.t)..'.',true);d.close(true)
end
local function eD(aI,aR,cM)return function(h)local b=d.s;if not am()then return{'Àé[JBÕPf.'}end
local bK=b.crew[4];local g=B(aI+Z.s(3)*2+Z.s(2)*2+(bK and bK.s*4 or 0)-(b.al or 1)*8-(b.k or 1)*4,8,85)
if p(100)<=g then b.keep=aR;d.next('he_split');return bK and c('÷@i&Dó çGĞ—BÇÁ ')..bK.n..c('FÑtîEKCoKÁ.')or{'õióáFtwówD@Äö @.'}end
if cM then cY(h,cM)end
cR(h);return{'Ğ¤+AE DeG÷=UQRIëJ]ûşNÏüFAKÓ~ ÇçGĞ‘Ê.'}end end
r.later('he_run:?',219,function()return c,S,d,Z,a,n,cR,p,H,eD,k,X end)
function d.take()local b,s=d.s,am();return s and J(s.loot*(0.4+0.2*(b.won or 0))*(b.keep or 1)/100)*100 or 0 end
local function br(...)return(e.F[8054]or e.cold(8054,function()return c,S,d,Z,z,a,n,p,H,I,k,am end))(...)end
r.later('he_split:? he_loud:? he_cop:? he_back:? he_rage:? he_call:?',220,function()return w,c,d,Z,a,p,br,H,cY,I,k,X end)
function d.next(j)local b=d.s;b.at=j;b.atd=k();return d.show()end
function d.show()local b=d.s;local o={c=n.S(a.hero)or b.cid or 1}if b.at=='he_split'then o.v=d.take();o.m,o.s2=a.dollars(o.v),tostring(b.cut or 40)end
if r.push(b.at,o)then b.at=nil;a.screen='scene';return true end
end
local function af()local b=d.s;if(L.prisonDays or 0)>0 or n.S(a.hero)~=b.cid then a.err=c('ı[ÑÛE+EîIåe]')..n.title(n.Cities()[b.cid or 1])..'.';return false end;return true end
function d.start(j)local s,F=S[j],n.S(a.hero);if not F or(L.prisonDays or 0)>0 or not d.able()or d.s.k then return false end
if j>=3 and a5(F)<3 or j==2 and a5(F)<2 then a.err=c('õ áZ J@Z eCÑÛEVGøì@ eÔãô');return false end
return e.tx(function()local b=d.s;b.k,b.cid,b.crew,b.plan,b.sc,b.cut,b.al,b.won,b.seed,b.since=j,F,{},{},0,40,0,0,p(97),k();d.cand=nil;a.log(c('Ğ‘ã[N&'),z(s.t));return true end)
end
function d.cut(g)d.s.cut=B((d.s.cut or 40)+g,10,80)end
function d.hire(...)return(e.F[8055]or e.cold(8055,function()return e,c,d,Z,bC,z,a,B,p,H,af,k end))(...)end
function d.fire(i)local b=d.s;if b.crew[i]then e.tx(function()d.say=b.crew[i].n..c(' XMAwÿÊYQ.');b.crew[i]=nil;return true end)end end
function d.scout(...)return(e.F[8056]or e.cold(8056,function()return e,c,d,Z,z,a,n,p,H,af,v,I,k end))(...)end
function d.way(q)local b=d.s;b.plan[q]=(b.plan[q]or 0)%3+1 end
function d.ready()local b=d.s;local g=0;for K in pairs(b.crew)do g=g+1 end;return b.k and g>=3 and b.plan[1]and b.plan[2]and b.plan[3]and true or false,g end
function d.go()local b,s,h=d.s,am(),a.person;if not s or not af()then return false end
if not d.ready()then a.err=c('øìi&[iHCA×WBS*.');return false end
if h.energy<35 then a.err=c('÷+JBÖTy:WìØ35 XHD.');return false end
if w.need(h,s.gear)or not a.Week.spend(240)then return false end
return e.tx(function()h.cash=h.cash-s.gear;b.act,b.al,b.won,b.keep,b.hero=1,0,0,nil,nil;return d.next('he_'..s.id.. 1)end)end
local function aa(h)local b=d.s;if not h.alive then return end
if b.at and not r.q[1]and n.S(a.hero)and(L.prisonDays or 0)==0 then d.show();return end
if b.k and(b.act or 0)>0 and not b.at and not r.q[1]then d.close(true);return end
local f=b.due;if f and k()>=f.d and(w.free(10))then if w.push(f.k,{n=f.n,f=f.f,v=f.v,m=a.dollars(f.v)})then b.due=nil;b.who=f.n end;return end
if b.k and k()-b.since>540 then a.log(c('Ğ‘ã[N&'),c('Ğ–óÒZzYFZñBNf.'));d.close();return end
local at=a.Street and a.Street.get()if not b.open and not b.asked and M.age(h)>=20 and h.cash>=300 and w.free(40)and p(((at and at.jobs or 0)>=3)and 12 or 160)==1 then b.asked=1;local g,l=a.Foe.somebody(nil,p(2)==1);w.push('he_call',{n=g,f=l and true or false})end
end
function d.heir()d.s={crew={},plan={}}end
local function ca(...)return(e.F[8057]or e.cold(8057,function()return c,S,d,z,a end))(...)end
local function ai(...)return(e.F[8058]or e.cold(8058,function()return c,d,bC,bm,z,a,n,ba,ca,H,am end))(...)end
e.reg('heist',{reset=function()d.s,d.say={crew={},plan={}},nil end,week_end=aa,extra=function()return{s=d.s}end,setExtra=function(t)local b=t.s or{};b.crew,b.plan=b.crew or{},b.plan or{};d.s,d.say=b,nil end,
deal_cards=function(ac)local b=d.s;local at=a.Street and a.Street.get()if b.k or b.open or at and(at.jobs or 0)>=5 then ac[#ac+1]={b.k and c('Ğ‘ã[N&]')..a.lower(z(am().t))or c('Ğ‘ã[N&'),function()d.say=nil;a.screen='heist'end}end end,
screens={heist=ai},})
end
do
local a=e.V
local H,I,v,J,B=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local n,L,r,O,M,w,Z=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Odds
local p,X=r.dice,w.page
local function z(x)return c(x[1],x[2])end
local function k()return a.elapsed or 0 end
local d={s={done={}}};a.Riddle=d
local aG={{id='bell',t={'Ğ£óYY'},x={'øö^ AÓJ YYPyZPÔÛÍGøtOÎEÅJFAÑtÙw@Øwd.'},
p={{'ş'},{'õÁ'},{'÷=PEp'},{'Ğ—'},{'ø '}},e={'{n}]ûú ~ @^eíVGĞ¯ &R{|} Xğ NPQÌüGşYYWòåÃÅ@Fé ÛCJ.'}},
{id='statue',t={'ÀHJujÚO'},x={'øBÿAD*KDj@MAqrèûõRGĞ‘ íw=üGú= îPL.'},p={{'Ààj@'},{'Ğ—'},{'Ğ¢RèåËD'},{'Ğ¦ù'},{'Ğ“'}},
e={'{n}]ûĞ¯ ÎEãEKG÷tÊDMÍFBöAC&ÚüGÀjÚO^RP ñFD*AHU.'}},
{id='pies',t={'ød*=uHU'},x={'şöWIÔÃOU rqöMHGúDÁ[D[áRèAéVFÎBoù@M@Cù@.'},
p={{'À'},{'Ğ§D[áRS'},{'şHAEqN'},{'õUBÀHU'},{'ĞœJWBL'}},e={'{n}]ûıZB@[K~AoSDüïCq×óAKD~AoKÃOuHG÷ SD.'}},
{id='mill',t={'ÀhOCoROù'},x={'ÀEdjWBDH*ROùChMÊAÛ-tKÁMfZGĞœROzÉùÈÊSíLÜR @e.'},
p={{'Ğ–'},{'÷ '},{'ĞœèoK'},{'÷e^u&Í'},{'Ğ '}},e={'{n}]ûıZBVIÅŞöüGøB=öÿW=RCyIeuhÁWBROù^ áVSGĞ‘~VUWCQ~.'}},
{id='post',t={'ÀrBÕ H'},x={'õyIeÔÊrBÕÔr]ûõie*RUüGĞ›öAuOGĞ¢HCìCJrIåes.'},
p={{'À'},{'ş'},{'À ÿ'},{'À'},{'Ğ'}},e={'{n}]ûĞœÅOtÅrJFÏM[A+J{|}^j{|}üGøqBKBhyB{v} ursGĞ‘Õ H.'}},
{id='goat',t={'şPó^UV'},x={'øBÖNÔ=~BÃBE@AĞœTG÷t@ùÈYÙUPrñiXd*ÇÃGşBìCÓMSğV.'},
p={{'Ğ‘ö'},{'Ğ£'},{'Ğ§ù'},{'÷VIZr'},{'÷ Ğœ'}},e={'{n}]ûúo&[îWCwÿVüG÷UÊKUÿJ[Aà~ ÃCYÙFUÿQRÍGıeAKOòLÕW=Rö.'}},
}local b_={{{''},{''},{'Ğ£RÜùNÍ^RñiÏ*ÇÃ.'},{'Ğ£R QÄMNÏ*ÇÃFSíP.'},{'ûıLJ Ï*ÇÃFPR!ü'},{'ûÀNÏ*ÄÒFÛdü.'}},
{{'ÖÃEHD'},{'J@ÃEHD'},{'÷=WBÖ&FËBÕ HDBÅàQ.'},{'õÁ HóOÃF^j*sÒ.'},{'ûõ@+[@FEÑ„+!ü'},{'ûĞœJ@S[áS[Ñ„NF[JFÁdü.'}},
{{'ËhMÇË'},{'ÅËT'},{'ÀRFÁ*AÁÖ.'},{'øA×FAqBFQEÑ„ñíMÚd*ÃÑ„V.'},{'ûıZ ÄFËÍü.'},{'ûøSÃEGĞ£ @WÙF+VCÒü.'}},
{{''},{'XMHd'},{'úğ^= CÇ.'},{'÷=iHÍFtEÒô'},{'ûĞ¨Aáç]FGĞ¢Fü.'},{'ûĞ¨òÎÃFHdFŞCuhæÃü.'}},
{{' Á Ñ„'},{'^HuJÛ'},{'øBÏCÁá[OS.'},{'øBÏCL[OSFMJÛ.'},{'ûĞ¨Ñ„ pRFSíÑ„+ü.'},{'û÷L[Ñ„NFÒJfIWöü.'}},
{{'ÅÖdMw'},{'ö '},{'÷wË qLò^NCAK~A*ÃDIJS.'},{'÷wèÅ××FWÁÔÁñ &.'},{'ûúX~Aö^wË BAÏNü.'},{'ûĞœ^wè~BÏDZGÀ=QROùü.'}},
}d.CASES,d.ATTR=aG,b_
local bm={{''},{''},{''},{'Ke+[ÃÛN'},{''},{''},{'ù  '},{''},{''},{''}}
local b0={{'û÷ÓTCCÙ=GúAáÃEE@[NS!ü'},{'ûõ WI^J{|}GÀXèKêTü.'},{'ûĞ¯? øÃŞGĞ^ãEBÑtŞö?ü'},{'ûõieENÉVGĞ§ö?ü'},{'ûĞ•ò+ÁFtÑÛFKTCs ÇËGĞ¢EÆIÆü.'}}
r.later('rd_call:?',221,function()return d,k,X end)function d.fits(q,bf)local b=d.s;local m=b.who[q];local bQ=0
for j,F in ipairs(b.cl)do if not bf or F[3]then if m.a[F[1]]~=F[2]then if j<=3 then return false end;bQ=bQ+1 end end end
return bQ<=1 and(bf or bQ==1)end
function d.open(...)return(e.F[8059]or e.cold(8059,function()return aG,b0,c,d,bm,z,a,n,p,k end))(...)end
local function af()if(L.prisonDays or 0)>0 or n.S(a.hero)~=d.s.c then a.err=c('Ğ­tzÇZ e]')..n.title(n.Cities()[d.s.c or 1])..'.';return false end;return true end
function d.talk(q)local b=d.s;local m=b.k and b.who[q];if not m or not af()or(m.met or 0)>=2 or not a.Week.spend(30)then return false end
return e.tx(function()m.met=(m.met or 0)+(Z.s(5)>=7 and 2 or 1);m.met=I(2,m.met);b.say=m.n..': '..r.say(b0[(m.h+m.met)%#b0+1],m);return true end)
end
function d.look(q)local b=d.s;local F=b.k and b.cl[q];if not F or F[3]or not af()or not a.Week.spend(45)then return false end
return e.tx(function()F[3]=1;b.say=nil;return true end)end
function d.clue(q)local F=d.s.cl[q];return z(b_[d.s.at[F[1]]][(q<=3 and 3 or 5)+1-F[2]])end
function d.trait(m,C)return z(b_[d.s.at[C]][2-m.a[C]])end
function d.accuse(...)return(e.F[8060]or e.cold(8060,function()return e,aG,c,d,Z,O,r,z,a,n,p,af,I,k end))(...)end
local function aa(h)local b=d.s;if not h.alive then return end
if b.k and k()>b.by then b.done[aG[b.k].id]=1;b.last=k();a.log(c('Ğ—'),c('õsPF= à]')..a.lower(z(aG[b.k].t))..'.');b.k,b.fin=nil,nil;return end
if b.k or k()<90 or k()-(b.last or-999)<300 or not w.free(24)or p(14)>1 then return end
local E={};for q,F in ipairs(aG)do if not b.done[F.id]then E[#E+1]=q end end
if E[1]then local j=E[p(#E)];b.last=k();w.push('rd_call',{k=j,m=z(aG[j].t)})end
end
function d.heir()local b=d.s;if not b.k then b.done,b.fin={},nil end end
local function ai(...)return(e.F[8061]or e.cold(8061,function()return aG,c,d,bm,z,a,n,v,k end))(...)end
e.reg('riddle',{reset=function()d.s={done={}}end,week_end=aa,
extra=function()return{s=d.s}end,setExtra=function(t)local b=t.s or{};b.done=b.done or{};d.s=b end,deal_cards=function(ac)local b=d.s;if b.k then ac[#ac+1]={c('Ğ—: ')..a.lower(z(aG[b.k].t)),function()a.filter=1;a.screen='riddle'end}end end,
screens={riddle=ai},})
end
do
local a=e.V
local H,I,v,J,B=e.math.fl,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local n,L,r,O,M,w,Z,bz=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Tale,a.Odds,a.Events
local p,X=r.dice,w.page
local function z(x)return c(x[1],x[2])end
local function k()return a.elapsed or 0 end
local d={s={done={}}};a.Era=d
local S={{id='steam',y=1900,t={'õ '},r={{'Ğ•BCo10%'},{'ÀYù[XMZ]UMCo4'},{'şöM:WLiFeCìCÅDñV'}},food=0.9,pts={caught=-4}},
{id='jazz',y=1920,t={'ıÜ*qÃ'},r={{'Ğ¢ÍCRBhdÌMÔpBNBã'},{'ú  +8%'},{'ÀYù[]UMÿCo4'}},econ=4,biz=1.08,dark=1.5,pts={caught=4,talk=2},wk={mood=1}},
{id='bust',y=1930,t={'õRç*wJ'},r={{'Ğ¢pU[-12%FeB=ö'},{'õÿACo15%'},{'øBÒù NMÿ'}},econ=-8,goods=0.85,biz=0.88,pts={prey=15,scare=2}},
{id='ration',y=1939,t={'şÛAAQsO'},r={{'Ğ•BeCo30%FÿAo15%'},{'Ğ¢:  +6'},{'Ğ§ìzULöM@]Upi-3'}},econ=-4,food=1.3,goods=1.15,dark=1.3,pts={sneak=6,talk=-3},wk={stress=1}},
{id='build',y=1946,t={'Ğ‘ã[DHS'},r={{'Ğ“ ,  +10%'},{'Ğ›ö :  +4'},{'øö '}},econ=7,biz=1.1,pts={talk=4,prey=-10}},
{id='space',y=1958,t={'õC&Mê'},r={{'øDHOCNDÁMj'},{'Ğ¢ +6%'},{'Ğ£ÔÒùANù]UMÿCo3'}},econ=5,biz=1.06,pts={caught=3},wk={mood=1}},
{id='queue',y=1973,t={'õs[L='},r={{'õÿAeCo20%'},{'Ğ¢ -6%,  +25%'},{'õÁ  :  +5'}},econ=-4,goods=1.2,biz=0.94,dark=1.25,pts={talk=5},wk={stress=1}},
{id='boom',y=1983,t={'ÀXOAA@'},r={{'Ğ¢ +15%'},{'õÿAeCo10%'},{'Ğ£ +4:   ö'}},econ=6,goods=1.1,biz=1.15,pts={scare=4},wk={stress=1}},
{id='net',y=1996,t={'ĞœPuHX'},r={{'şjLWBDY]UMÿCo7FædDI-5'},{'õÿACo10%'},{'øŞöMFËöMÿ'}},econ=3,goods=0.9,pts={caught=7,sneak=-5,prey=-15}},
}d.LIST=S
function d.no(u)local g=1;for q,f in ipairs(S)do if(u or a.year)>=f.y then g=q end end;return g end
function d.now()return S[d.no()]end
local e2,dR=bz.priceMult,bz.bizMult
function bz.priceMult(D,ag)local f=d.now();return e2(D,ag)*(ag==1 and(f.food or 1)or ag~=2 and(f.goods or 1)or 1)end
function bz.bizMult(l)local f=d.now();return dR(l)*(l.illegal and(f.dark or 1)or not l.illegal and(f.biz or 1)or 1)end
a.Temper.more[#a.Temper.more+1]=function(aW)local f=d.now().pts;return f and f[aW]or 0 end
local cE={steam={{'Ğœ MAÊÁïÁ wV@FUpMVFàJÙIÓLVIDÁ×GøBÏJCjBNÉVFÅVMòMeDA.'}},
jazz={{'õØqV~FACDóÎETGĞ—Bêö^Wrö ûĞ“Hîü NÊÇGÀQ[eFdAÒô'}},
bust={{'õEpOPCîòQï^= Ï*LÔÓ~ Pf ÃGĞ£WÎEîEoÁ^V]íù.'}},
ration={{'úoq@iÆjFÑ„+AÅpÚGĞ¥uESÛSFAÛCKsdG÷Ù=FÅUhCyÚIVFRMSÛË.'}},
build={{'õö yFNDpÜDGşj@ÿí×ÁMçÜSZzÁMGûĞ­tĞ—GúoÊLÈdü.'}},
space={{'ÀENEÿMJ@S[ÕŞFA[ÒùBDMoæ^ dGıpOíUpTFtNILIhÁ[Aj.'}},
queue={{'úL=IV[BYG÷L=AÅ+öFtŞöFqAÅ+öFtìCÃ~Ùï^L=ÅKOrIÏô'}},
boom={{'õCUpMERÑ„Ä NH^ öG÷Ù= Ë~uLÜÁFÃBéurVGúWCÿTG÷Ù=^DÒ.'}},
net={{'ĞœØ+rÈRUËWBÇZ ÃùCVïWrJ]ûÀhVüGúÊhÁ LÕ^Ë]ûştÑÛ?ü õiqJr.'}},
}local function eI(o,y,F)return{{{'øVICAÖAoÒù'},o,{mood=8,fame=1}},{{'ÀLÈZF s'},y,{stress=-10}},F}end
r.later('er_steam:? er_jazz:? er_bust:? er_ration:? er_build:? er_space:? er_queue:? er_boom:? er_net:?',222,function()return S,cE,eI,X end)
local cy={steam={45,2.5},jazz={55,2},bust={35,4},ration={60,1.8},build={70,1.6},space={45,2.5},queue={60,1.8},boom={40,3},net={30,5}}local function e4(ag)return function(h,o)local g=o.v or 50;if d.s.lend then return{'õiìC~rIåXØïeCKÁ.'}end;if w.need(h,g)then return false end;h.cash=h.cash-g;d.s.lend={v=g,d=k()+200+p(300),e=ag};return{'õjPóNrË^PğVÃïğVèD~BeCGĞ–TCÆ*LÕÔXB~AX.'}end end
r.later('ea_steam:? ea_jazz:? ea_bust:? ea_ration:? ea_build:? ea_space:? ea_queue:? ea_boom:? ea_net:? er_pay:? er_lost:?',223,function()return M,w,c,Z,a,p,H,X,e4 end)
local function aa(h)local b=d.s;if not h.alive then return end
local j=d.no();local f=S[j]if f.wk and(L.prisonDays or 0)==0 and p(2)==1 then for l,g in pairs(f.wk)do h[l]=B((h[l]or 50)+g,0,100)end end
local E=b.lend
if E and k()>=E.d and w.free(0)then
local F=cy[E.e]or cy.jazz;local a6=p(100)<=F[1];local x=a6 and J(E.v*F[2])or E.v
if w.push(a6 and'er_pay'or'er_lost',{v=x,m=a.dollars(x),s2=z(r.defs['ea_'..E.e].t)})then b.lend=nil end;return
end
if b.e~=j then if not b.e and a.year>f.y+2 and k()<400 and p(6)>1 then return end;if w.free(7)then if w.push('er_'..f.id,{})then b.e,b.ed=j,k();a.Past.add(c('øUCs]')..z(f.t)..'.')end end;return end
if not b.done[f.id]and not b.lend and k()-(b.ed or 0)>240 and w.free(30)and p(30)==1 then
local g=w.part(0.12,15,8000);if w.push('ea_'..f.id,{v=g,m=a.dollars(g)})then b.done[f.id]=1 end
end
end
function d.heir()d.s.lend=nil end
local function ai(...)return(e.F[8062]or e.cold(8062,function()return c,S,d,cE,z,a end))(...)end
w.menu(function()return c('õ: ')..a.lower(z(d.now().t)),a.go('era')end)e.reg('era',{reset=function()d.s={done={}}end,week_end=aa,city_mod=function(D)local f=d.now();if f.econ then D.econMod=(D.econMod or 0)+f.econ end end,
extra=function()return{s=d.s}end,setExtra=function(t)local b=t.s or{};b.done=b.done or{};d.s=b end,screens={era=ai},})
end
do
local a=e.V
local H,as,I,v,J,B=e.math.fl,e.math.abs,e.math.min,e.math.max,e.math.round,e.math.clamp
local c=a.L
local n,a7,ab,M,W=a.World,a.Civic,a.Know,a.Hero,a.Store
local N={edit='',lat=false,cap=true,walkMsg=nil,scaleCid=nil,scaleIdx=1,arch={}}
a.UI=N
local function af()return n.S(a.hero)end
local function be()a.screen=af()and'place'or'map'end
function N.topBar(eU)a.cut(0,0,480,78)a.statusLine()a.line(0,77,479,77);a.line(60,36,60,77)for q=0,2 do a.ink(15,46+q*9,30,4)end
a.hit(0,35,60,43,a.go('menu'),c('Ğœö'))
local de=a.weekday()a.bold(68,39,a.weekdays()[de],130,18);a.text(68,58,a.stamp(0),130,16)a.hit(62,36,137,41,a.go('season'),c('ş'))if eU and a.sel~=a.hero and n.routeSteps(a.sel)then
a.card(204,39,142,35,a.go('trip'))a.bold(206,46,c('õ '),138,19,true)
elseif a.Week then
local cD=a.Jobs and a.Jobs.current
local o,y=c('÷'),c('')if a.Trip and a.Trip.away()then o,y=c('õ '),c('×W=R')elseif a.Runs and a.Runs.away()then o,y=c('õ '),c('eBZ')
elseif not cD then o,y=c('Ğ‘ '),c('×W=R')elseif de>5 then o,y=c('õ'),c('×W=R')elseif cD.lastShiftDay==a.elapsed then y=c('')end
a.line(200,36,200,77)a.bold(208,39,o,122,18);a.text(208,58,y,122,16);a.bold(333,43,'â€º',16,24)
a.hit(201,36,150,41,a.go(a.Runs and a.Runs.away()and'run'or'week_plan'),c('À×W=R'))end
N.skips(77)end
function N.live(g)if a.Runs and a.Runs.locked()then return end
if a.screen~='week_report'then N.from={a.screen,a.filter,a.page}end
a.Week.advanceTurn(g)
end
function N.resume()local l=N.from
N.from=nil
if l and e.screens[l[1]]and a.person.alive then a.screen,a.filter,a.page,a.navFilter=l[1],l[2],l[3],true
else a.screen=af()and'place'or'map'end
end
local dz={map={26,24,'A+B+B,G,<,<->-9-9.:.7.7/8/6/60404151313242222333232414150506160607/7/808/8/9.9.:/:.:.<-<-=.=.>->-?.?.@,@W@<@<A-A-B.B.C-C -C-D.D.F/F/G.G/G/H0H0I/I0I0J1J1K0K1K1L2L2M3M1M2M2N4N4O5O3O4O4P6P6Q8Q8R7R:R:S9S>S>T;THTCTCU@UBUBVBSCSASBSBRCRCQBQBPCPCOBO BOBNDNDMBMBLDLDKEKBKBJEJEIBIBHEHEGFGBGBFFFFGEGEKDKDNCNCTETESJSJRIRLRLQMQKQKPKQMQMPOPOOPONOOOONQNQMRMPMQMQLRLRKSKSJTJRJSJ SJSITITHUHSHTHTGUGUFTFUFUDVDVCUCUBVBVAUAUHTHTJSJSKRKRMQMQNPNPOOOOPMPMQLQLRJRJSHSHT>T>S:S:R8R8P8Q6Q6P5P5O4O4N3N3M2M2L1L1J 1J0J0H/H/F.F.A1A1B<B<C5C8C8D<D<E?E>E>F<F<G=G;G;H:H;H;G<G<E>E>DADAC?C@C@BABAAAD?D?E<E<@C@CAEAEBFBDBEBECFCFDHDHEIEGEHEHFIF IFIGJGJHJGIGIEHEHDFDFBEBE@@@@?>?>>?>=>==>====<;<;;<;:;::;::::9999899:9:;;;;<=<=>>>>@B@B>C>C=D=B=B<E<E;D;G;G<J<J=G=N=N>Q> Q>G>G?V?V>U>U=V=V<U<U:T:T9U9T9T8S8S7T7T6R6R5S5R5R4Q4Q3R3P3P2Q2O2O1P1N1N0O0M0M/K/K0K.L.I.I-J-E-I-I.K.K/M/M0N0N1O1O2P2P3Q3 Q3Q4R4R6S6S8T8T:U:U?Q?Q>N>N=J=J<G<G:E:F:F9H9H8I8H8H9G9G;E;E<D<D=C=C>B>B@.@.9/9/707051514242232314140606/8/808.9.9-<-<,@, @,@-B-A-A.@.@/A/A0@0@1A1A2?2?3A3A4?4?5>5A5A6>6>7A7A8>8>9=9A9A:=:'},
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
}function a.pic(aJ,t,u,aR)local s=dz[aJ]if not s then return end
t,u=J(t)-s[1],J(u+a.oy)-s[2]if aR and s.x==t and s.y==u then for j=1,#s.p do a.g:polyline(s.p[j])end;return end
if aR then s.x,s.y,s.p=t,u,{}end
for R in s[3]:gmatch('%S+')do
local D={R:byte(1,-1)}
for j=1,#D do D[j]=D[j]-(D[j]>92 and 41 or 40)+(j%2==1 and t or u)end
if aR then s.p[#s.p+1]=D end
if#D==4 and not aR then a.g:line(D[1],D[2],D[3],D[4])else a.g:polyline(D)end
end
end
function N.dock()local cr=a.ru and{'ĞšĞ°Ñ€Ñ‚Ğ°','ĞœĞµÑÑ‚Ğ¾','Ğ“ĞµÑ€Ğ¾Ğ¹','Ğ”ĞµĞ»Ğ°','Ğ”Ğ½ĞµĞ²Ğ½Ğ¸Ğº'}or{'Map','Place','Hero','Affairs','Journal'}
local cs={'map','place','hero','deals','journal'}a.cut(0,704,480,96);a.line(0,705,479,705)for q=1,5 do
local t=(q-1)*96
local cK=(a.screen==cs[q])or(q==1 and a.screen=='world')a.hit(t,706,96,94,function()a.open(cs[q],1);a.layerKey=nil end,cr[q])
if cK then a.ink(t+8,706,80,6)end
a.pic(q==3 and a.person and a.person.sex==2 and'lady'or cs[q],t+48,743,a.g.polyline~=nil)if cK then a.bold(t,774,cr[q],96,16,true)else a.text(t,774,cr[q],96,16,true)end
end
end
function N.skips(_)if not(a.Week and a.person and a.person.alive and a.playing())then return false end
a.cut(351,35,129,_-35)for q,g in ipairs({1,7})do
local t=352+(q-1)*64
a.ink(t,35,2,_-35)a.hit(t,35,64,_-35,function()N.live(g)end,q==1 and c('ı')or c('ø'))local V=H((35+_)/2)-9
for j=1,q do
local m,D=t+33-q*7+(j-1)*13,{}for i=0,10 do local R=1+I(i,10-i)*2;local E,f=m,m+R;if i%2==1 then E,f=f,E end;D[#D+1]=E;D[#D+1]=V-6+i;D[#D+1]=f;D[#D+1]=V-6+i end
a.g:polyline(D)end
a.bold(t+2,V+8,q==1 and c('ı')or c('ø'),61,15,true)end
return true
end
local function cT()local aQ=W and W.loadIndex()a.header('LIFE 17   /   '..e.ver)a.icon(240,160,2)a.bold(8,258,c('÷ '),464,29,true)
local bP=aQ and aQ.slots[aQ.lastSlot or 0]local u=308
if bP then
a.btn(8,u,464,76,c('ÀHYT]')..bP.heroName..' Â· '..bP.dateStr,function()W.loadSlot(bP.sid)end)u=u+86
end
a.btn(8,u,464,70,c('ø '),function()a.Guide.newGame()end)
a.btn(8,u+78,464,62,c('÷ '),function()a.pending,a.nn,a.nd,a.start,a.draft=1,2,5,e.cfg.defaultStartYear or 1932,''a.candidate=nil;M.reroll()local T=a.Story
a.originPick=T and(1+H(a.now()/7)%#T.ORIGINS)or 1
a.screen=T and'origin'or'creator'
end)a.btn(8,u+148,228,62,c('÷'),a.go('slots'))a.btn(244,u+148,228,62,c('Ğœ  '),function()a.open('roster',2)end)if aQ and aQ.hasLegacy11 then
a.btn(8,u+218,464,56,c('ÀL@ÆA 1.1 (#')..tostring(aQ.legacySeed)..')',a.go('import11'))
end
a.btn(8,722,150,64,a.ru and'English'or'Ğ ÑƒÑÑĞºĞ¸Ğ¹',a.otherLang)a.btn(322,722,150,64,c('õ'),a.quit)a.btn(165,722,150,64,c('ş '),function()a.Guide.topic=nil;a.screen='help'end)end
local function eb()a.header(c('Ğœ   1.1'))
a.wrap(c('ø@ENOC1.1GĞ˜XÍ*Ñ„WCOÌGşuHYT?'),84)a.btn(8,240,464,72,c('Ğ–ßåÑZ '),function()W.importLegacy11(true,1)end)
a.btn(8,328,464,72,c('úæISíQf'),function()W.importLegacy11(false,2)end)a.bottom(a.go('start'))end
local function eu(...)return(e.F[8063]or e.cold(8063,function()return c,W,a end))(...)end
local function eq(...)return(e.F[8064]or e.cold(8064,function()return c,W,N,a end))(...)end
local function d1()local fo=N.bio and W.readCompletedBio(N.bio)a.header(c('À '))a.wrap(fo or c('ÀXHdDAÅNOr.'),80,444,26)
a.bottom(function()a.open('roster',3)end)end
local dG={2,3,5,7,9}local dn={{1925,{'Ğ›FHÏFHğGÀrEÁM=Rö.'}},{1945,{'ĞZw~FNFLÖCjYÁ.'}},
{1970,{'Ğ¨ÙFYX~OçFRp ^Ù=.'}},{1995,{'Ğ¢Rp PFZöLP ğDTô'}},{9999,{'Ğ˜LVFKZÜRÑ„éP Sñô'}},
}local function fe(...)return(e.F[8065]or e.cold(8065,function()return a,H,J end))(...)end
local function fh(t,u)for j=0,15 do
local o,i=j*math.pi/8,j%2==0 and 21 or 17
a.line(t+12*math.cos(o),u+12*math.sin(o),t+i*math.cos(o),u+i*math.sin(o))end
local ah={}for j=0,16 do local o=j*math.pi/8;ah[#ah+1],ah[#ah+2]=J(t+9*math.cos(o)),J(u+a.oy+9*math.sin(o))end
a.g:polyline(ah)for j=-2,6,2 do local m=math.sqrt(81-j*j);a.line(t+j*0.4,u+j,t+m,u+j)end
end
local function ek(...)return(e.F[8066]or e.cold(8066,function()return e,dn,M,c,dG,N,a,n,B,H,v,I,fe,fh end))(...)end
local function d3(...)return(e.F[8067]or e.cold(8067,function()return c,a,H end))(...)end
local function d4(...)return(e.F[8068]or e.cold(8068,function()return M,c,W,N,a,B,v end))(...)end
function N.createLife()local h=a.candidate or M.reroll()local k=H(a.now())e.resetState()a.seed=tonumber(a.draft)or(1+(k*7+74219)%999983)
if a.seed==0 then a.seed=1 end
a.hr=1+(a.seed*31+k)%99991
a.profile=a.mode or 1;a.chance=a.pendingChance or 6
a.nations=a.nn or 2;a.density=a.nd or 5
a.base=a.start or 1932;a.year=a.base;a.date(7);a.day=1;a.hour,a.minute=8,0;a.elapsed=0
a.atlasMode,a.debug,a.boat,a.car=false,false,false,false
a.logbook,a.logPages,a.pressPages={},0,0
a.gv=2
N.arch,N.walkMsg={},nil
W.newGame()a.inGame=true
n.resize(a.pending or 1)n.gen()M.spawn(h)a.candidate=nil
n.updateRoutes()a.nav,a.savedDay,a.saveTaps={},0,0
a.dirty=true
a.open('place',1)W.saveSlot(0,true)
if a.Story and a.Story.pending then a.screen='story'end
end
local function cN()N.createLife()if a.Past and#a.Past.before>1 then a.open('life',2)end
end
function N.startLife()local aQ=W.loadIndex()local b=aQ.slots[0]if b then
a.confirm(c('øÈUö ?'),b.heroName..', '..b.dateStr..c(']ÑBIMåÙNOAAÊj@@GĞ§wiàßÁFqTCåËP û÷NOü.'),cN,c('øÈUö'))
else cN()end
end
local function ee(...)return(e.F[8069]or e.cold(8069,function()return c,N,a,H end))(...)end
local function cS()local cO=(a.screen=='world')n.prepare()n.showmap(cO)N.topBar(true)local b4=a.ink
local fd={
{function(t,u)a.pic('flag',t,u)end,a.go('spots'),c('Ğœ ')},{function(t,u)a.pic('layers',t,u)end,a.go('layers'),c('÷ ')},{function(t,u)b4(t-10,u-1,21,3);b4(t-1,u-10,3,21)end,function()if cO then a.screen='map';return end
local U=n.S(a.sel)if U and not n.Cities()[U].ghost and a.Town then a.Town.show(U);a.Town.back='map'else a.err=c('Ğ‘ÒCØãEeBALO:^+JB+TCoXğ  O.')end
end,c('Ğ‘')},
{function(t,u)b4(t-10,u-1,21,3)end,a.go('world'),c('ı')},{function(t,u)a.pic('aim',t,u)end,function()a.sel=a.hero;a.center=a.hero;a.layerKey=nil;a.screen='map'end,c('ş ')}}for j,y in ipairs(fd)do
local u=327+49*(j-1)a.cut(422,u,52,45);a.card(422,u,51,44);a.hit(422,u,51,44,y[2],y[3])
y[1](448,u+22)end
a.cut(0,576,480,128);a.card(7,580,466,118)if n.drawMiniIcon then n.drawMiniIcon(a.sel,38,636)end
a.line(68,590,68,688)local D=n.city(a.sel)local U=n.S(a.sel)a.bold(78,588,D and n.title(D)or n.name(a.sel),222,22)local ay=D and U and ab.publicSummary(U)or nil
a.text(78,620,ay and(ay.popStr..' Â· '..ay.econTag)or n.temp(a.sel),222,17)local db=n.routeSteps(a.sel)local b7=(ay and ay.badge and ay.badge~='')and(' Â· '..(ay.badge:match('^[^Â·]+ Â·[^Â·]+')or ay.badge):gsub(' $',''))or''a.text(78,652,a.sel==a.hero and(c('õ ')..b7)
or(db and db>0)and(c(' ')..math.ceil((n.routeCost(a.sel)or 5)/5)..c(' ')..b7)or(c('  ')..b7),222,16)if a.sel==a.hero then
a.btn(306,586,160,104,af()and c('õ ')or c('À'),function()a.open('place',1)end)
else
a.btn(306,586,160,50,D and c('ú ')or c('ú'),a.go('inspect'))a.btn(306,640,160,50,c('Ğœ'),a.go('trip'))end
N.dock()end
local function c8(...)return(e.F[8070]or e.cold(8070,function()return ab,N,a,n end))(...)end
local function d2(...)return(e.F[8071]or e.cold(8071,function()return e,ab,c,N,a,n,B,af,be,v end))(...)end
local function ec(...)return(e.F[8072]or e.cold(8072,function()return ab,c,a,n,c8 end))(...)end
local function ew(...)return(e.F[8073]or e.cold(8073,function()return e,a7,M,ab,c,N,a,n,B,H,af,be,v,J end))(...)end
local function dT(...)return(e.F[8074]or e.cold(8074,function()return e,M,c,N,a,n,B,H end))(...)end
function N.eatRation()local h=a.person
if(h.rations or 0)<1 then a.err=c('À .');return end
if h.satiety>=95 then a.err=c('õ .');return end
e.tx(function()h.rations=h.rations-1;h.satiety=B(h.satiety+40,0,100)end)
end
function N.takeMeds()local h=a.person
if(h.meds or 0)<1 then a.err=c('Ğ›SDWV.');return end
if(h.illness or 0)==0 then a.err=c('õieÖGĞ›SDEhXT[Kô');return end
e.tx(function()h.meds=h.meds-1;h.illness=h.illness-1;M.heal(h,8)end)
a.err=h.illness==0 and c('õieÖ.')or c('÷JEÎô')end
local function eo()N.topBar(false)local h=a.person
local U=af()local D=n.city(a.hero)if not D or D.ghost then dT(h);N.dock();return end
if a.Doom and a.Doom.door()then a.screen='scene';return end
ab.onArrive(U)local ay=ab.publicSummary(U)local cU=a.Events and a.Events.here(U)[1]a.bold(16,84,n.title(D),448,24)a.text(16,118,ay.popStr..' Â· '..ay.econTag..' Â· '..n.temp(a.hero)..(cU and(' Â· '..a.Events.title(cU))or''),448,18)
a.tabs({c('ş'),c('ú '),c('Ğ›ö'),c('À')},{[4]=function()a.Town.show(U)end})if a.filter==1 then
local C,bl,bk=a.Jobs and a.Jobs.current,a.Items,a.Biz
local e7=bl and bl.weeklyRoomRent(D)or 8
local eJ=h.housing=='hotel'and c('ù')or h.housing=='relatives'and c('iÁC HÍ')or h.housing=='own'and c(' ')
or bl and bl.lease and('$'..bl.lease.weekly..c('PW=Rö'))or(c('æAV! M$')..v(3,J(e7*0.65)))local a8=a.EduLaw
local eH={{c('ş '),{c('À'),c('=F&Fö'),'go_walk'},
{c('Ğœ'),c('=FXŞFKŞç'),'shop'},{c('Ğ–Á'),eJ,'housing'},{c('Ğ‘ù'),(h.illness or 0)>0 and c('iãÍ]qT')or c('Á  $6'),'clinic'}},
{c('ıREA@'),a.Trip and a.Trip.cur and{c('şZñHS'),c(' ')..a.Trip.cur.p..c('  ')..a.Trip.cur.n,'mission'}or{c('Ğ '),C and('$'..C.weeklyPay..c('PW=Rö'))or c('ÉSAeŞ'),'jobs'},
{c('ÀXN&ç'),c('oyãEfU'),'gigs'},{c('÷Á '),bk and#bk.firms>0 and(c(' ')..a.dollars(bk.firms[1].cash))or c('M&èEqX'),'business',bk and#bk.firms>0 and 1 or 2},
{c('Ğ‘'),a8 and#a8.loans>0 and c('Pf =T')or c('ÚI~AêÄIY'),'bank'}},{c('Ğ“'),{c('Ğ£Á'),a8 and a8.course and c(' Á')or c('ËiAZ'),'edu_law'},
{c('÷ÜqÃ'),a8 and a8.legalCase and c('ofzR!')or c('tyId'),'law'},{c('Ğ '),a.Politics and a.Politics.mayorCid==U and c('É SğV')or c('ÑÜÖp'),'politics'},
{c('õ'),c('~VFKçFÛ'),'transit',1},{c('Ğ“'),a.Press.fresh()and c('WZLF$1')or c('ZL Ë@'),function()a.Press.view=nil;a.open('press',1)end},
{c('ş'),c('DçFqFh'),'underworld',1}},}local u=204
for K,ae in ipairs(eH)do
a.bold(12,u,ae[1],300,16);a.line(12+(ae[1]and#ae[1]>0 and 150 or 0),u+11,470,u+11);u=u+22
local j=0
for m=2,#ae do
local bX=ae[m];local am=bX[3]
if type(am)=='function'or e.screens[am]then
local t=8+j%2*234;local x=u+H(j/2)*60
j=j+1
a.card(t,x,230,56,type(am)=='function'and am or function()a.open(am,bX[4]or 1)end)a.bold(t+12,x+5,bX[1],208,20)a.text(t+12,x+31,bX[2],210,16)
end
end
u=u+H((j+1)/2)*60+4
end
elseif a.filter==2 then
c8(U,207,61)else
local e0=a.Social and a.Social.townPeople(U)or{}for q,a3 in ipairs(e0)do
local u=208+(q-1)*82
a.card(8,u,464,76,function()a.Social.openTalk(a3)end)a.Face.who(13,u+4,0.62,a3)
a.bold(84,u+8,a3.name,238,20)a.text(84,u+34,a3.role..' Â· '..a.lower(a3.place),356,17)a.box(330,u+14,90,12);a.ink(332,u+16,H(86*B(a3.trust,0,100)/100),8)a.text(84,u+54,a.Social.friendTier(a3.trust),290,16)a.bold(446,u+22,'â€º',22,28)end
a.btn(8,624,464,62,c('ĞœÑ: ')..a7.mayor(D),function()ab.record(U,'mayor',a7.mayor(D),c('Á'),true)if e.screens.politics then a.screen='politics'end
end)end
N.dock()end
local function d9(...)return(e.F[8075]or e.cold(8075,function()return M,c,N,a,n,B,H,af,v end))(...)end
local function d6(...)return(e.F[8076]or e.cold(8076,function()return e,c,N,a end))(...)end
local b1={rent={'ş'},jobs={'Ğ '},clinic={'Ğ‘ù'},edu={'Ğ£Á'},mayor={'ĞœÑ'},price={'Ğ¦'}}
local function ey(j)if b1[j]then return c(b1[j][1],b1[j][2])end
local ag=tonumber(tostring(j):match('^item_(%d+)$'))local s=ag and a.Items and a.Items.def(ag)return s and c(s[2],s[3])or tostring(j)end
local function eP(g)local cP,cm=a.logbook or{},W.pageSize
local ap=(a.logPages or 0)*cm
local ae=ap+#cP-g+1
if ae>ap then return cP[ae-ap]end
local bT=H((ae-1)/cm)+1
if N.arch.n~=bT or N.arch.g~=a.gid then N.arch={n=bT,g=a.gid,e=W.readArchivePage('lg',bT)}end
return N.arch.e[ae-(bT-1)*cm]or'â€”'end
local function ed(...)return(e.F[8077]or e.cold(8077,function()return ab,c,W,N,a,n,B,ey,H,af,eP end))(...)end
function N.walkTo(am)local Y,V=a.Way.start('foot',am);if not Y and V then a.err=V end;return Y end
local function ev(...)return(e.F[8078]or e.cold(8078,function()return e,M,c,N,a,n,H,af,v end))(...)end
local function eg(...)return(e.F[8079]or e.cold(8079,function()return c,W,a end))(...)end
local function er(...)return(e.F[8080]or e.cold(8080,function()return c,N,a,n,H end))(...)end
local function ej(...)return(e.F[8081]or e.cold(8081,function()return e,c,W,a end))(...)end
local function et(...)return(e.F[8082]or e.cold(8082,function()return c,W,a end))(...)end
local function d7(...)return(e.F[8083]or e.cold(8083,function()return e,c,W,a,H end))(...)end
e.reg('ui_shell',{drawFallback=cT,dock=N.dock,startLife=N.startLife,createLife=N.createLife,screens={start=cT,import11=eb,slots=eu,roster=eq,bio=d1,
new=ek,code=d3,creator=d4,letter=ee,map=cS,world=cS,place=eo,go_walk=ew,city_item=d2,hero=d9,deals=d6,journal=ed,
trip=ev,inspect=ec,layers=eg,season=er,menu=ej,settings=et,diagnostics=d7,}})
end
do
local a=e.V
local H,I,v,B=e.math.fl,e.math.min,e.math.max,e.math.clamp
local c=a.L
local n,M,W=a.World,a.Hero,a.Store
local function z(x)return c(x[1],x[2])end
local aH={topic=nil}a.Guide=aH
local cH={{{'ø,  '},{'Ğ‘Õ æAdIŞÁM24 XHDFB@B&OÊ40GşZQB~AwÿT]ûĞœÆüFûĞ–~Áü.'},function(h)return h.housing~='none'end,'housing'},
{{'ø '},{'ûĞœÆüFûĞ &üGĞ‘LTCööÔXÿö]MA+Öí&HöM=öÿö.'},function()return a.Jobs.current~=nil or a.Biz and#a.Biz.firms>0 or a.Politics.mayorCid>0 end,'jobs'},
{{'ıßEKç'},{'øTCûø=RüPêGÀQMEK=ROSF=BA~Á^Ì^j.'},function(h)return(h.weeksExp or 0)>=1 end,nil},
{{'ú $50'},{'Ğ­tqfWBYÕïN DMM$6FÓÿ@+W=R[eô'},function(h)return h.cash>=50 end,nil},{{'õT[~AÖNDAåsy'},{'õL[Y]ûĞœÆüFûĞ£ÁüGøÖíNDÁMAjFoS^@ô'},function(h)return(h.edu or 1)>=2 or a.EduLaw.course~=nil end,'edu_law'},
{{'À+ZTÌ^ ö'},{'ûĞœÆüFûĞ›öüGıÇ[KSMN&FKM@jFÓYÙöMBf.'},function()return#a.Know.contacts>=2 end,'place'},
{{'õNFNAÎET'},{'÷Ï*ZFqXFsFyEÑNFeGĞ¦RAMåûıRü.'},function(h)return h.housing=='own'or a.Biz and#a.Biz.firms>0 or a.Family and a.Family.p~=nil or a.Politics.mayorCid>0 end,'goals'},
}function aH.nextStep()for j,b in ipairs(cH)do if not b[3](a.person)then return j,b end end end
local dF={{{'÷ ÎE+Q'},{'AAtìCRd'}},{{'Ğ§toÑN'},{'DHèêFñR'},{
{'õL[DHS:PsF@FeC(Ğ—)FXHDI(Ğ‘X)FÛDI(÷)FLi(øL)GÀLÖCAs ãFs GøLÖWwe.'},
{'õOuÚI×Gûşáü]ËBGûĞœÆü:PÁFtØRÈåeGûĞ“Hü]eFOFSGûıRü:PÁWQGûıOü]tìCî.'},
{'Ğ ZzCdAsO]ûı@üÜûø=RüGúAÆIKAoSZ ÑNô'},{'÷Hè U^wÃ^NB&æÉVÌG÷RèBêPNÿÊ+q.'}}},
{{'ş Á '},{'@F=RF@Fé'},{{'şCREqOÊf]ÓSFNFÁGşBfiÃ~rF+TCûı@ü]H*&N&Ê@FKÆFKMAÓÁ[qBPÙs.'},
{'ûø=RüuHÉÊsI^NGĞ•òT[Û-tÉdFs^jEàñUT[AÓMf.'},{'Ğ¢s N&iA=WB=RöPNöMåûÀ×Å=Rü:WTCoDHË^NBMQ.'},
{'Ğœyù ùRZ ØÓßLÕ J@Ş:WTCoQ.'}}},{{'÷~FYÕOFL'},{'tÉÊAtfV'},{
{'Ğ‘XHDIÏNÿÊãEé]K æ*75FåwÿTA60FoÒùC24G÷@B&OÊM32zE56.'},{'øTCoö*KëQRIPL*DH]&HVÌFt OzRQGøLÖ^OöMFñFF&GĞ£^jEN[B=Mj.'},
{'Ğ£LVId]MDHDFYÕOFNWBN&FÉhFYXBAKDGĞ¢Í*hWBXÔSqP ûĞ“HüFûĞ—eü.'},
{'Ğ P XuHXTCÙ&]ÁCYÕA+JBYQGÀÙCLAØÓYßIBÏÎEÁS.'}}},{{'Ğ   Á'},{'SíNDÁMJUñ'},{
{'Ğ•DIÓD[N&FCÄiÇçFAÆBzZZGÀX SPSWrdFÎEjWCQVï eFCRBFÿCNÿö.'},
{'Ğ–JUñCNDÁMWÖZGĞ§LÕuÇ yùWBÑNÅûĞ &üÔT[dèûÀUOü.'},{'Ğ PW=RöWBN&CLMÇdCREARöMÎEÇS]LùFdFKHFVJFÓXSFSF&ÁGĞ¢AÕiŞöM@F+ÖÜ×Gú N&CKZPK+öFAÅÎBwH.'},
{'õXTRFODiAÁAXMåiES:PNCeDF=TCBDJàöÜÛÒZïNFDLFKÁiA=UQRAÖÕöM^Á×.'},
{'Ğ¢Á×[N&BfGĞ˜@LF+@ùBA+JOèK×öMåZñHç]jus[A+ZDÉ.'},{'øBìCåNCØîIÆÍ ~ANGĞ­tÖNöMåûıRüFû÷ìü.'}}},
{{'ıZÜs'},{'ZQFDçFd'},{{'ıZÔËöM&U ~ADHMoÏÁ DïÄAÖ^jAVFCËFBCñFAŞÁCÒOCZQ.'},
{'À× eŞ]ûĞœÆüFûÀ×üGøTCoöCŞOC~ADFAOÔTÌPÁFt O ØRQ.'},{'Ğ§ì*ğ ~AqX ØÖËßAN&QFBØËßK^dÜKDHßÏÁ.'},
{'÷HMKç]ÁÖCÄMAÓŞöFeChXMUs.'}}},{{'÷Á '},{'×ÁFğFqX'},{
{'øOC ×èB$350]éWCÊNGĞ PW=Rö qÉ]UFSFù@.'},{'ĞœDLÃ*AÑ„hCÄØNOCeŞï QZ ù@CWCöÚFå=Z eCNiN ÆjGÀZöMNoAÑ„~æ.'},
{'Ğ—ŞOCRTÌWBùB~A&RGşZPNöM++OCAwpUOFZuhDNÉöMUô'},{'şBùU ãCFÄ@ NöÿGú CN&VFKèÖP &ÑŠÕGøCQÊ@ÎWBãCR? ıCÚ^ÏFàJdCŞD ñFØBÓHAézREÓŞD.'}}},
{{'ı'},{'SáF~VFJQS'},{{'øBSC+TCoeÜûĞœÇüGÀZ MEfjÜXHDFdöMuJQGĞ‘~ViAKèîDô'},
{'ÀL=zJ*ePTCÉ-AèASDÏ.'},{'Ğ£ó+Y]ZQ^ŞMÇFN&ÔLVGúíLME×CûĞ &ü.'}}},
{{'Ğ TCAæ'},{'H@FOF'},{{'ûĞ“HüFûĞ TüGúMŞöMN&FæFRAAGş*H@I&æÉÊXØOCPÙs+ùQ.'},
{'Ğ¥NLDËÔOöMOHÃ*NPz@FØÅãCsWBAM+JdG÷~BAÖdÒÏDIXM XjAAYÕ.'},
{'Ğ¨ñ^Tö[Pf]ÜUÃDIföMMKÒùFwOCM&ëUÜ+OF×BåeCîÉÊAd.'},
{'ûıRü]ÙèKN&FFpBAAÔJGĞ§s CNVFs ãCqQÚ.'}}},{{'÷ù@BADHÒ'},{'yOFÇF×É'},{
{'ûıRüFûĞœSüG÷ğFVÇCAÖDG÷+JBNöMEpCBRFKÑZuLö N&WCHô'},{'õe*ÃùLMåZ CeCByùÔAÅŞÁMA@ÎFA×ÖGÀÚIeU B70z^Tö[DHFABOus.'}}},
{{'ä=O[A'},{'SÑ„FVFùFJöá'},{{'ĞùAKËöMåã eŞFKCERÑ„ÄGÀL=ÔËÃ^ÑŠÕTCíqX]îÉVFtÆIãEÖySG÷Ï*qX ÛCØÖÆAo.'},
{'şÑ„FhLSFàOùFçdFVFÏÜÑ„LGĞ PW=RöPNöFt=TGĞ£óË eŞFAöA.'},
{'õË @V[S*yùGĞ•EKSÊ@FÓ=ÁÍ*BDÃ.'}}},{{'Ğ¥BAŞO'},{'wÑŠOFÑáFV'},{
{'úÑŠO[A× eBKëÉöMXØAtGĞ§tÅÓŞÁÌFÓŞÁM~AÅÓŞÁMğ:WTCoŞOFûş Äü.'},{'Ğ¥ÄP^jA+ÉVCGĞ£Í*A+TñÍ*HPMhLÄö ù@FàJÍCpöÌPöGĞ£UpiADNzRöMRUèUpô'},
{'ÀD[AeS[s[h+MeFE*UpM ÑHïJiANBÅÓŞöÌGøBÆETELÕW=RöuhXMU*RU.'},
{'øBÏÁ DCDHCtXdGĞ›öCÉCŞOCRTÌWBÑáAAZQ]ÆNPOFÑ„rPF~ÁÔ æ.'},
{'Ğ–JDuÊEf eC~AGĞ§ÆdEÅËT]EÚC+ÊyIe.'}}},{{'Ğ£ÒùBAqÃ'},{'NTRFñŞFö'},{
{'õ fZ eCMNTGúÈÃRÁzFs ßÁNGĞ‘ÕfdDIeBo^=O EÁ.'},
{'ĞœØAjZ]SÍFìCZFJÁFNÍGĞ¢AeBKPjARöMf eÁ ÒùGĞ P S*DNÅÏ.'},
{'Ğ¢öiDMÅÕGúìÁdEÕMåÒöFAÖXMé j ô'}}},{{'Ğ‘=iADHç'},{'ÇÍFeF&Í'},{
{'ú =uÊVGÀh=VCNFTCÇÍ]jWìiÇçFBù@iAN&BÇGĞ“e &DNÉöMyùj.'},
{'õRçCDHA@öMS]RFÙF&+FFáFÑHHFÄ@FqK=OFwLQhGĞ˜u=×ÊRU^ @sFBDHM@jAA@j.'}}},
{{'Ğ›ö  '},{'ÇFöUFV'},{{'ıULCNDÁMMDÜKÿAAáVFyòERUCqî.'},{'÷ sFtj ÒFØÑŠQ[AOÌGıVWìÍPs[A@FQEXğ  OuHYMÉ Dhö.'}}},
{{'Ğ“eÜÑ'},{'ÖpFë+FÚç'},{{'Ğ§wiDÈÑHFÄiQÆQFÆdDIAKXBDGÀ&Z Pf öVFDHèAXwO]OC22%^Oö.'},
{'ĞœÑ ÊÆFL@ÆAAKDHßKAÁGĞ›öAqK+öFÎEÒ~r.'},{'ĞœÑÜ+JOÔÒùALMÅÎŞFBWÉVCÖ]XZ QMwdEÃêáFÇZ JEAçGĞ§ÆÍ*KUÁMVRG÷+JBN+ô'}}},
{{'÷  '},{'HçFK~UOFë'},{{'Ğ£ S*DNÍ^Ï*X]ûıRüFû÷ÜqÃüFûşX DNÍüG÷HíqrMMÆOFMiAMÛFå&p*NPiKJr.'},
{'÷HíeFyò+ÚIÏQFjZÔ&UßFhÈÄ ~AêÄI@GÀÙCh+OWCNŞö.'},
{'Ğ—BDEMÈK@dFBCÆIL+[ëFtAÁGıEëAyùBh]JwFÓOC~AKÎ.'},
{'õ öCØÓßN yù ~AXGıÙHØÖSöMKCKUÍ^HSFKCYEKô'}}},{{'ı@AeŞ'},{'öVFKÎFù@Q'},{
{'Ğ“e ÁMoYö^ qQFPÇA=hÚ*A sÒï ûĞ‘öVüWTCoDHË]TFãEj ö*AtãEKV.'},
{'Ğ˜ ëiØÚIöö^GĞ§s ãCYFs^pCG÷z@jAØÈBNOù]Z*ÛBRFAf MrQ.'},
{'ÀLUÈe ÊSFåNGĞ“eÔOMÁFtiJ:^+JBáÒSFKZÔÁÍ*NŞOFKZ Òù.'}}},
{{'Ğ éieŞ'},{'QF=ÍFw×Ö'},{{'Ğ£ NéU^ÏA@FàQÜKGĞ¦@WCÎB]îÉVFthe GûÀ×üFû÷rZüÔSMCŞO[EN+.'},
{'õ QZ NÅs[eFBğiAKKÍCRBÓŞöMãô'},{'ÀXKÍ*ùÜhÁ DÏP =Z NÅUMGĞ rP@uAÖpCÆGıREØLÕ.'},
{'øJOÔÒùAB@=RÍ*ÃêMRÊw×iFÑÔXBhæÉVGĞ§LÕ VCXBhÁMUWJO.'}}},
{{'şdAANO'},{'UCdçFç'},{{'Ğ‘U dS Ø++ßÏÁ]@F=RöFyùFw=F×ËGûĞœ@öüFûĞ‘UCdçü.'},
{'Ğ˜BNVÌ^jBKCSEGĞ¨ÆIWìÍFwiLÈyãE.'},{'Ğ“H^ŞöMXğ NÜNMåûøU*OüGúO Hs ØÓßNÍCO.'}}},
}local function d8(...)return(e.F[8084]or e.cold(8084,function()return e,aH,c,cH,z,dF,a,H,I end))(...)end
function aH.newGame()a.draft='';a.candidate=nil;a.originPick=1;aH.hid=nil;a.screen='pick'end
local function en(...)return(e.F[8085]or e.cold(8085,function()return aH,M,c,W,a,H end))(...)end
local function bW(g)return function()a.UI.live(g)end end
local bZ={{'page',{'Ğ›DÈDNOù'}},{'day',{'ÀHß@'},bW(1)},{'week',{'ÀHß=Rö'},bW(7)},{'month',{'ÀHßyù'},bW(30)},{'rest',{'ı@I&BÕ^@'},function()if a.Week.pendingAny()then return bW(1)()end;local ax;e.tx(function()a.Week.restDay()end);a.err=c('õXd:PPJr.')end},
{'eat',{'Àw=Èİ$2'},function()local h=a.person
if n.S(a.hero)and h.cash>=2 then if h.satiety>=92 then a.err=c('õ .')elseif a.Week.spend(45)then e.tx(function()h.cash=h.cash-2;h.satiety=I(100,h.satiety+42)end);a.err=c('Àw=JG÷ÛDI')..h.satiety..'.'end
elseif(h.rations or 0)>0 then a.UI.eatRation()else a.err=c('øÊADYUFAS.')end
end},{'back',{'ø'},function()a.back()end},{'save',{'÷NOIÇ'},function()if W.saveSlot(0,true)then a.err=c('÷.')end end},
{'map',{'ş'},function()a.open('map',1)end},{'place',{'Ğœ'},function()a.open('place',1)end},{'hero',{'Ğ“'},function()a.open('hero',1)end},{'deals',{'ı'},function()a.open('deals',1)end},{'body',{'Ğ—eCAh'},function()a.screen='body'end},
{'plan',{'À× eŞ'},function()local F=n.S(a.hero);if F then a.Town.show(F)else a.err=c('õWCåeô')end end},{'none',{'ø'},function()end},}a.keys={up=1,down=1,page=true}aH.ACT=bZ
function aH.press(j)
local o=bZ[a.keys[j]or 1]if not o or o[1]=='page'or not a.playing()then return false end
if a.keys.page and(a.pageMax or 1)>1 then return false end
o[3]()return true
end
local function ef(...)return(e.F[8086]or e.cold(8086,function()return bZ,aH,c,W,z,a end))(...)end
e.reg('guide',{screens={help=d8,pick=en,keys=ef}})
end
local a=e.V
local H,as,v,J,B=e.math.fl,e.math.abs,e.math.max,e.math.round,e.math.clamp
local c=a.L
function a.stop()local C=a.task
a.task=nil
if C and C.building then
a.report={peak=C.peak,slow=C.slow,auto=C.auto,taps=C.taps,code=a.seed}
end
if C and C.ticking and ctx and ctx.set_tick then pcall(ctx.set_tick,ctx,0)end
end
function a.repaint(bG)if not ctx or not ctx.invalidate then return end
a.paints=(a.paints or 0)+(bG and 3 or 1)if a.paints>=12 or(bG and(a.screen=='map'or a.screen=='start'))then
a.paints=0
if pcall(ctx.invalidate,ctx,'full')then return end
end
ctx:invalidate()end
function a.autosave(bG)if not a.dirty or not a.Store or a.inGame==false then return end
a.saveTaps=(a.saveTaps or 0)+1
if bG or a.elapsed~=a.savedDay or a.saveTaps>=6 then
a.savedDay,a.saveTaps=a.elapsed,0
a.tidy(true)local Y,d_=pcall(a.Store.saveSlot,0,false)if not Y or not d_ then a.clean();pcall(a.Store.saveSlot,0,false)end
end
end
function a.schedule(C)if C.pending or C.ticking then return end
if ctx and ctx.after and not C.tryTick then
C.pending=true
local Y,cp,f=pcall(function()
return ctx:after(C.hush and 1 or 25,function()if a.task==C and C.pending then C.pending=false;C.auto=C.auto+1;a.step()end
end)end)if Y and cp~=false and not f then return end
C.pending=false
end
if ctx and ctx.set_tick then
local Y,cp,f=pcall(ctx.set_tick,ctx,50)C.ticking=Y and cp~=false and not f
end
end
function a.tidy(k)local V=a.mem()if not V or V<(a.gcBase or 0)*(k and 1.04 or 1.15)then return end
if pcall(function()ctx.gc:collect()end)then a.gcBase=a.mem()or V else a.gcBase=1e9 end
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
a.err=c('õÁ qrdGĞ•òBÅqæfF+TC×Ô ÑNZ.')a.leaving=true
end
local function cQ()if not a.leaving or a.task then return end
a.leaving=nil
local function aE(D)return D and(pcall(function()D:quit()end)or pcall(function()D.quit()end))end
local K=aE(ctx)or aE(ctx and ctx.system)end
function a.step(c2)local C=a.task
if not C then return end
C.started=a.now();C.left=c2 and 220 or 110
local Y,c6=coroutine.resume(C.co)local k=a.now()C.slow=v(C.slow,k-C.started)local c3=a.mem()if c3 then C.peak=v(c3,C.peak or 0);a.tidy()end
if not Y or coroutine.status(C.co)=='dead'then
a.stop();e.coldShut()
if not Y then
a.failure=tostring(c6);a.resetHits()elseif not C.loading then
a.autosave(C.from~=a.screen)end
a.repaint(C.from~=a.screen)cQ()return c6
end
a.schedule(C)if c2 and not C.hush or(not C.pending and not C.ticking)or(k-C.paint>=(C.hush and 1500 or 350))then
C.paint=k
a.repaint()end
return true
end
function a.run(an,c1)if not ctx or(not ctx.set_tick and not ctx.after and not ctx.clock)then
local bc=a.screen
local i=an()if not c1 then a.autosave(bc~=a.screen)end
a.repaint(bc~=a.screen)cQ()return i
end
a.quiet=nil
a.task={from=a.screen,paint=a.now(),co=coroutine.create(an),phase=1,loading=c1,auto=0,taps=0,slow=0}return a.step()end
function a.busy(bd)a.g=bd;bd:clear(0)a.oy,a.frameOn,a.err=0,nil,nil
local C=a.task
if a.failure then
a.header(c('úèÖKO'))
a.wrap(tostring(a.failure),110)a.text(16,620,c('şÙOyIÑNoPXBå@ö'),448,20,true)return
end
local dC={'ĞŸĞ¾Ğ´Ğ³Ğ¾Ñ‚Ğ¾Ğ²ĞºĞ°','Ğ›Ğ°Ğ½Ğ´ÑˆĞ°Ñ„Ñ‚','Ğ“Ñ€Ğ°Ğ½Ğ¸Ñ†Ñ‹','ĞŸĞ¾ÑĞµĞ»ĞµĞ½Ğ¸Ñ','Ğ”Ğ¾Ñ€Ğ¾Ğ³Ğ¸','ĞŸÑ€Ğ¾Ğ¸Ğ·Ğ²Ğ¾Ğ´ÑÑ‚Ğ²Ğ¾','Ğ‘ÑĞ´Ğ¶ĞµÑ‚Ñ‹','ĞĞ°ÑĞµĞ»ĞµĞ½Ğ¸Ğµ','ĞœĞ°Ñ€ÑˆÑ€ÑƒÑ‚Ñ‹','ĞšĞ°Ñ€Ñ‚Ğ°'}
local dB={}if not C.building and not C.hush and a.person then
local h=a.person
a.bold(16,150,a.cancel and c('úD+ÒÉöâ€¦')or c('Ğ˜Á '),448,30,true)
a.text(16,205,a.stamp(0)..(a.busySub and('  Â·  '..a.busySub)or''),448,21,true)a.line(40,246,440,246)a.text(40,262,c('ı'),150,21);a.bold(198,262,a.dollars(h.cash or 0),240,22)a.bar(304,c('Ğ—'),h.health or 0,100)a.bar(346,c('Ğ‘'),h.energy or 0,100)
a.bar(388,c('÷'),h.satiety or 0,100)a.bar(430,c('À'),100-(h.stress or 0),100)a.btn(40,560,400,76,c('úDñUT'))a.text(16,650,c('~Aö[U[dS'),448,17,true)return
end
a.header('Life17  '..e.ver)
if C.hush then a.text(10,340,c('Ğ öâ€¦'),460,30,true);return end
a.text(10,200,C.building and c('÷ŞOCN')or c('Ğ Á '),460,30,true)a.text(12,285,(a.ru and dC or dB)[C.phase]or'...',456,23,true)
for j=1,10 do
local t=35+41*(j-1)if j<=(C.phase or 1)then a.ink(t,350,36,18)else a.box(t,350,36,18)end
end
a.box(8,706,464,75)a.text(12,729,c('ú'),456,23,true)end
function a.home()a.stop();a.failure=nil;a.layerKey=nil;a.resetHits();e.coldHold(0)
a.inGame,a.cancel,a.dlg,a.nav,a.err=false,nil,nil,{},nil
if a.Store then a.Store.index=nil;a.Store.loadIndex()end
a.screen='start'if ctx and ctx.invalidate then ctx:invalidate()end
end
local dy={start=1,import11=1,new=1,code=1,creator=1,pick=1,letter=1,origin=1,bio_end=1,obit=1,heir=1,
map=1,world=1,place=1,hero=1,deals=1,journal=1}local bB={shift_event=1,week_report=1,friend_req=1,job_leave=1,biz_event=1,confirm=1,bio_end=1,obit=1,prison=1,escape=1,mug=1,burgle=1,way=1,front=1,story=1,world_event=1,scene=1,heir=1}local bn={map=1,world=1,place=1,hero=1,deals=1,journal=1,start=1}
local dE={press=1,jobs=1,transit=1,care=1,business=1,underworld=1,roster=1,spots=1,town_sum=1,wards=1,housing=1,life=1,mayor_office=1}function a.playing()if a.inGame==nil then return a.person~=nil and a.World~=nil and#(a.World.Cities()or{})>0 end
return a.inGame and a.person~=nil
end
e.screens.confirm=function()local s=a.dlg
if not s then a.screen=a.playing()and'place'or'start';return end
a.header(s.title)local u=a.wrap(s.text,120,444,28)u=v(u+30,320)a.btn(8,u,464,76,s.yes or c('ı'),function()a.dialogAnswer(true)end)a.btn(8,u+92,464,76,c('ú'),function()a.dialogAnswer(false)end)
a.text(16,u+186,c('Ğ‘UCdç]â–¼zFâ–² &@'),448,17,true)end
local dp={obit=1,prison=1,plea=1,escape=1,bio_end=1,menu=1,slots=1,roster=1,bio=1,start=1,new=1,code=1,creator=1,pick=1,face=1,keys=1,letter=1,origin=1,import11=1,
diagnostics=1,confirm=1,week_report=1,friend_req=1,biz_event=1,story=1,world_event=1,scene=1,heir=1,help=1}local function cW(b)if a.inGame and a.person and a.person.alive and a.Way and a.Way.film then local l=a.Way.force(b);if l then return l end end
if dp[b]or not a.inGame or not a.person then return nil end
if not a.person.alive then return e.screens.bio_end and'bio_end'end
if a.EduLaw and(a.EduLaw.prisonDays or 0)>0 then return'prison'end
if a.Army and a.Army.locked()then return b~='hands'and'front'or nil end
if a.Runs and a.Runs.locked()then return not(b=='hands'and a.Runs.cur.broken)and'run'or nil end
if a.Way then return a.Way.force(b)end
end
local function el()a.resetHits()a.g:clear(0)a.oy,a.toastShown,a.backFn=0,false,nil
a.pageMax,a.tabCount,a.tabActions=1,0,nil
a.screen=cW(a.screen)or a.screen
local b=a.screen
a.frameOn=(not dy[b]and a.playing())or nil
a.frameModal=bB[b]~=nil or b=='run'and a.Runs.locked()a.frameTabs=dE[b]~=nil
local an=e.screens[b]if an then
an()elseif e.mods.ui_shell and e.mods.ui_shell.drawFallback then
e.mods.ui_shell.drawFallback()else
a.header('Life17  '..e.ver)a.info(2,c('Ğ­NWCqÇ@]')..tostring(b))
a.bottom(a.go('start'))end
if a.screen~=b then return false end
a.oy=0
if a.frameOn and not a.frameModal and e.mods.ui_shell then e.mods.ui_shell.dock()end
if a.err and not a.toastShown then
local u=bn[b]and b~='start'and 79 or 4
a.cut(6,u,468,46);a.toast(u,46)end
a.frameOn=nil
return true
end
local function bp()for K=1,4 do if el()then return end end
end
a.redraw=bp
function a.back()local f=a.nav[#a.nav]if f then a.screen=f[1]elseif a.playing()then a.screen=a.World and a.World.S(a.hero)and'place'or'map'
else a.screen='start'end
end
local function fj(aY,bb,bo)local b=a.screen
local dd=a.navFilter
a.navFilter=nil
if b==aY or b=='confirm'then return end
for j=#a.nav,1,-1 do
local f=a.nav[j]if f[1]==b then
for C=#a.nav,j,-1 do a.nav[C]=nil end
if not dd and a.filter==bb then a.filter,a.page=f[2],f[3]end
if bn[b]then a.nav={}end
return
end
end
if bn[b]then a.nav={}elseif not bB[aY]then a.nav[#a.nav+1]={aY,bb,bo}end
if not dd and a.filter==bb then a.filter=1 end
if a.page==bo then a.page=1 end
end
local function au(an)local aY,bb,bo=a.screen,a.filter,a.page
if aY=='confirm'and a.dlg then aY,bb,bo=a.dlg.from,a.dlg.filter,a.dlg.page end
a.navFilter=nil
local i=an()fj(aY,bb,bo)return i
end
a.act=au
local function cX(j)local aZ=(j=='up'or j=='left')and-1 or(j=='down'or j=='right')and 1 or 0
a.err=nil
if j=='back'then
if a.screen=='confirm'then a.dialogAnswer(false);return true end
if bB[a.screen]then return true end
if a.screen=='world'then a.screen='map';a.layerKey=nil;return true end
if bn[a.screen]then return false end
a.back()return true
end
if aZ==0 then
if j=='ok'and a.screen=='confirm'then a.dialogAnswer(true);return true end
return false
end
if a.sideOff then return false end
if a.screen=='confirm'then a.dialogAnswer(aZ==1);return true end
if not bB[a.screen]and not(a.Runs and a.Runs.locked())and a.Guide and a.Guide.press(aZ==1 and'down'or'up')then return true end
if(a.pageMax or 1)>1 then
a.page=B((a.page or 1)+aZ,1,a.pageMax)return true
end
if(a.tabCount or 0)>1 then
local g=(a.filter-1+aZ)%a.tabCount+1
if a.tabActions and a.tabActions[g]then a.tabActions[g]()else a.filter=g;a.page=1 end
return true
end
if(a.screen=='map'or a.screen=='world')and a.World then
local bI=a.World.Cities()local bJ=a.World.S(a.sel)or(aZ==1 and 0 or#bI+1)for K=1,#bI do
bJ=(bJ-1+aZ)%#bI+1
local q=bI[bJ]and a.World.cityHex and a.World.cityHex(bJ)if q then a.sel,a.center,a.layerKey=q,q,nil;return true end
end
return true
end
return false
end
local cc,cd
local function cf(f)local t,u=f.x or 0,f.y or 0
if f.phase=='down'then cc,cd=t,u;return true end
if f.phase~='up'then return true end
a.err=nil
local aP,x=t-(cc or f.down_x or t),u-(cd or f.down_y or u)cc,cd=nil,nil
if as(aP)+as(x)>30 and a.screen=='map'and a.World then
local o,y=a.World.xy(a.center)if as(aP)>=as(x)and as(aP)<40 then aP=aP<0 and-80 or 80 end
a.center=1+B(B(o,2,a.cols-3)-J(aP/80),2,a.cols-3)+a.cols*B(B(y,3,a.rows-4)-J(x/69),3,a.rows-4)a.layerKey=nil
return true
end
if as(aP)+as(x)>90 and(a.pageMax or 1)>1 then
local s=(as(aP)>as(x)and aP or x)<0 and 1 or-1
a.page=B((a.page or 1)+s,1,a.pageMax)return true
end
for q=1,a.hitCount do
local _=a.hits[q]if t>=_[1]and u>=_[2]and t<_[1]+_[3]and u<_[2]+_[4]then
_[5](t,u)return true
end
end
if(a.screen=='map'or a.screen=='world')and a.tileCount>0 then
for j=1,a.tileCount do
local cn=a.tiles[j]local cv,fp,fl=cn&0x1FF,(cn>>9)&0x3FF,(cn>>19)&0xFFF
local b6,cL=as(t-cv),as(u-fp)if(a.screen=='world'and b6<=230/a.cols and cL<=226/a.rows)or(a.screen=='map'and b6<=40 and cL<=46-b6*23/40)then
a.sel=fl
if a.screen=='world'or cv<36 or cv>444 then a.center=a.sel;a.screen='map'end
a.layerKey=nil
break
end
end
end
return true
end
local c7,c0,cg={},nil,-1000
local function eK(f)local bU=f.phase or f.state
if bU==nil or bU=='down'or bU=='press'then c7[f.key or'']=true
elseif bU~='up'or c7[f.key or'']then return false end
local k=a.now()if k>0 and f.key==c0 and k-cg<250 and k>=cg then return false end
c0,cg=f.key,k
return true
end
function on_load(F)ctx=F or ctx;a.canFilm=ctx and ctx.after~=nil;a.home()end
function on_tick(F)ctx=F or ctx;local C=a.task;if C and C.ticking then C.auto=C.auto+1;a.step()end end
function on_resume(F)ctx=F or ctx;if a.task then a.step()end end
function on_draw(F,bd)ctx=F or ctx
if a.task or a.failure then a.busy(bd);return end
a.g=bd
local Y,f=pcall(bp)if not Y and a.full(f)then a.clean();Y,f=pcall(bp)end
a.oy,a.frameOn=0,nil
e.coldShut()a.mem()if not Y then
a.resetHits();bd:clear(0)a.text(14,12,c('úèÑN+]')..tostring(a.screen),450,22)a.wrap(tostring(f),80,440,24)a.btn(8,500,464,70,c('ø '),function()a.nav={};a.screen=a.playing()and'map'or'start'end)
end
end
local dw=setmetatable({},{__index=function()return function()end end})local dt={houses=1,front=1,town=1,home_up=1,plant=1,run=1,fight=1,hands=1,burgle=1,mug=1,gig=1,escape=1,way=1}local function fr()local C=a.task
if not C then return end
local l=cW(a.screen);if l then a.screen=l end
local bf=e.seenScreens or{};e.seenScreens=bf
if not dt[a.screen]and(not e.shelf or bf[a.screen])then return end
bf[a.screen]=true
local b,ae=a.screen,a.g
C.hush,a.dry,a.g=true,true,dw
local Y,f=pcall(bp)if not Y and a.full(f)then a.clean();a.screen=b;pcall(bp)end
a.g,a.dry,C.hush=ae,nil,nil
a.oy,a.frameOn=0,nil
a.screen=b
end
local dj={map=1,world=1,town=1,home_up=1,plant=1,burgle=1,hands=1,fight=1,front=1,run=1,way=1,escape=1}
local function fc()local b=a.screen
if not dj[b]or a.bigNow==b then return end
a.bigNow=b
if b~='town'and e.mods.townart then e.mods.townart.reset()end
if b~='home_up'and a.House then a.House.forget()end
if b~='plant'and a.Plant then a.Plant.forget()end
if a.Pen then a.Pen.forget()end
e.coldDrop(40)a.gcBase=0
end
local function br(i)if a.swapTo then local cu=a.swapTo;a.swapTo=nil;a.task=nil;_G.L17swap(cu);return i end
if i and a.World and a.playing()then
fc()local C=a.task;if C then C.hush=true end
a.rest()a.World.prepare()if C then C.hush=nil end
if a.inGame then fr()end
end
return i
end
a.ready=br
function on_input(F,f)ctx=F or ctx
local ao=f.type=='key'if ao and not eK(f)then return true end
if a.failure then
if ao or f.phase=='up'then a.home()end
return true
end
if a.task then
if ao or(f.type=='pointer'and f.phase=='up')then
local C=a.task
local u=f.y or 0
if C.hush then a.step(true);return true end
if ao or(C.building and u>=706)or(not C.building and u>=545 and u<700)then
if C.building then a.home()else a.cancel=true;a.step(true)end
else
C.taps=C.taps+1;a.step(true)end
end
return true
end
if ao then
local e9=bn[a.screen]and a.screen~='world'if f.key=='back'and e9 then a.err=nil;return false end
return a.run(function()return br(au(function()return cX(f.key)end))end,false)end
if f.type~='pointer'then return false end
if f.phase~='up'then return cf(f)end
return a.run(function()return br(au(function()return cf(f)end))end,false)end
function on_leave()if not a.task and not a.failure and a.Store and a.playing()and a.inGame and a.dirty then
a.Store.saveSlot(0,true)end
end
if _G.__TEST then _G.App=e;e.handlePointer=cf;e.handleKey=cX end

end