local C=L17
do
local a=C.V
local W,L,A,G,T=C.math.fl,C.math.min,C.math.max,C.math.round,C.math.clamp
local c,av=a.L,a.roll
local r,ao,c9,Z,H,x=a.World,a.Civic,a.Know,a.Hero,a.Scene,a.Politics
local t=H.dice
local function I(y)return c(y[1],y[2])end
local function w()return a.elapsed or 0 end
local j={budget={},camp=nil,susp=0,took=0,terms=0,next=0,meet=-99,grant=-99,debt=0,away=0}a.Mayor=j
local aK={{'care',{'Ğ‘ù'},0.24,{3,22},3,'care'},{'edu',{'Ğ¨  '},0.20,{1,2},2,nil},
{'safe',{'sJù,OóË'},0.18,{4,11},2,'safe'},{'clean',{'õ[LiÌM'},0.16,{16,17,18},2,'clean'},{'road',{'ş'},0.10,nil,1,'road'},{'social',{'sLèö'},0.12,{23},3,nil},
}j.LINES=aK
function j.level(d,aw)local D=j.budget[d];return D and D[aw]or 100 end
local function bm(p,R)if not R[4]or R[1]=='social'then return true end
for N,g in ipairs(R[4])do local P=p.services[g];if P and P.count>0 then return true end end
return false
end
function j.cost(d,R,ag)local p=r.Cities()[d]if not bm(p,R)then return 0 end
local ah,k=0,0
for N,g in ipairs(R[4]or{})do if p.services[g]then k=k+1;ah=ah+a.Works.loss(d,g)end end
return G(x.base(d)*0.92*R[3]*(ag or j.level(d,R[1]))/100*(k>0 and 1-0.8*ah/k or 1))
end
function j.spending(d)local k=0;for N,R in ipairs(aK)do k=k+j.cost(d,R)end;return k+(j.debt>0 and x.mayorCid==d and j.debtWk or 0)end
function j.change(d,aw,z)if x.mayorCid~=d then return false end
local bc=j.level(d,aw)local ag=T(bc+z,0,150)
if ag==bc then return false end
return C.tx(function()j.budget[d]=j.budget[d]or{}j.budget[d][aw]=ag~=100 and ag or nil
if z<0 then x.changeApproval(d,-2)end
ao.refresh();a.Town.touch()if ag==0 then a.log(c('ĞœÑ'),c('Ğ¤+E@UPØTyTw')..aw..'.')end
return true
end)end
function j.mood(d)local k,p=0,r.Cities()[d]for N,R in ipairs(aK)do
if bm(p,R)then k=k+R[5]*(j.level(d,R[1])-100)/100
elseif R[1]=='care'or R[1]=='edu'then k=k-0.5 end
end
return k+a.Works.mood(d)end
local function cw(p,z)
local D=j.budget[p.id or 0]if not D or p.ghost then return end
for N,R in ipairs(aK)do
local ag=D[R[1]]if ag then
local B=R[6]if B then z[B]=T((z[B]or 5)+G((ag-100)/25*(B=='care'and 0.9 or 0.7)),0,10)end
if ag<50 and R[4]then for N,g in ipairs(R[4])do local P=p.services[g];if P then ao.setOpen(p,g,ag==0 and 0 or math.ceil(P.open/2))end end end
end
end
end
function j.deposit(d)return 50+(r.Cities()[d].class or 1)*35 end
function j.checks(d)local e=a.person
local br=a.Past and a.Past.hero(e)or 0
local ap=br>0 and 35 or 45
local cx=not(e.traits and e.traits.record)or w()-(a.Past and a.Past.freed or 0)>=1095
return{{c('ÊØ ~'),(e.edu or 1)>=2},{c('çRTH ')..x.getFame(d)..c('  ')..ap,x.getFame(d)>=ap},{c('S[C*ó')..(br>0 and c(' (EöAËÆDT)')or''),br>0 or(e.weeksExp or 0)>=26 or a.Biz and#a.Biz.firms>0},
{c('ÁÊAáGÔEÒ'),e.housing~='none'and e.homeCid==d},{c('QCÅRpOhUZ3Ô['),cx},{c('QKYACÒ'),not(a.EduLaw and a.EduLaw.legalCase)},
{c(' ')..a.dollars(j.deposit(d)),e.cash>=j.deposit(d)},}end
function j.nominate(d)for N,b in ipairs(j.checks(d))do if not b[2]then return false,c('øÉÜTiWôw')..b[1]..'.'end end
if x.mayorCid>0 then return false,c('õ  Ñ.')end
if w()-x.lastRunDay<182 then return false,c('÷höÿÉÌÖÄë ')..(182-w()+x.lastRunDay)..c(' .')end
return C.tx(function()local e=a.person
e.cash=e.cash-j.deposit(d)x.lastRunDay=w()j.camp={cid=d,day=w()+28,pts=0,deb=w()+12}
a.log(c('õ'),c('ìò[AjÑÖFĞ“W@UZë 4DhJ,ñNU ')..ao.mayor(r.Cities()[d])..'.')return true
end)end
H.ext.appr=function(N,y)local b=x.mayorCid;if b>0 then x.changeApproval(b,y);return c('úÚqUZ')..(y>0 and'+'or'')..y..'%.'end end
H.ext.treas=function(N,y)local b=x.mayorCid;if b>0 then x.ensureCityGov(b);y=x.big(b,y);x.treasury[b]=x.treasury[b]+y;return c('ı ')..(y>0 and'+'or'')..a.dollars(y)..'.'end end
H.ext.kick=function(e,y)local k=x.big(A(1,x.mayorCid),y);e.cash=e.cash+k;j.took=j.took+k;return c('õ ')..a.dollars(k)..'.'end
H.ext.susp=function(N,y)j.susp=T(j.susp+y,0,100);return y>0 and c('úáGji+H.')or nil end
H.ext.votes=function(N,y)if j.camp then j.camp.pts=j.camp.pts+y;return c('Ğ“ ')..(y>0 and'+'or'')..y..'.'end end
H.add({debate={t={'ş'},x={'ÃOW,ABN] AX=ÿùF÷NUiQeLÔ]&wûĞÄGÉ,ñRfT,CÒYJKÔE[?ü ÃO]Ià@QeæA.'},
o={{{'ß@H ùÑ„Ö'},function(e,m)local X=t(12)<=e.stats[4];return H.fx(e,{votes=X and 8 or-3,stress=5},m)..(X and c(' õX=ÿùŞWJCù.')or c(' ß qH ùÑ„ZG-G Î.'))end},
{{'À'},function(e,m)local X=t(12)<=e.stats[5];return H.fx(e,{votes=X and 9 or-4},m)..(X and c(' ÷ïeKäñNUFsGOóy.')or c(' Ğ¨ÕOJd@=T.'))end},
{{'À&UH C*E'},{votes=4,fame=-3,stress=8},{'úèUAAŞQFÃPØet]fPÌé.'}},{{'Ğ uMXHPAÜ'},function(e,m)local Q=a.Past and a.Past.hero(e)or 0;return H.fx(e,{votes=Q>0 and 11 or e.vet and-5 or-6},m)..(Q>0 and c(' ÃAØ.')or e.vet and c(' úİITAÜCHDZÓ.')or c(' ÷EJVÒÉCJFìWÆW~.'))end}}},
m_bribe={t={'ı'},x={'sà @JALP+Lp@Q^CGZ~NFõDÁ {$15}LCQ^jR,AêGEjRCGoòK@.'},
o={{{'õ'},{kick=15,susp=28,treas=-70},{'ĞœROREFúFßNT.'}},{{'õNÎHèCôQ'},{appr=7,stress=4},{'sàCMXVGáGdJ Ñ„GIÑ„F÷ôQJpJ.'}},{{'ú[HAòÎ'},{treas=15,appr=3,susp=4},{'Ğ‘íNtSLMVMáG^@HFß@ ûEãü.'}}}},
m_nurse={t={'Ğ‘ '},x={'ĞœhÁRÖèJOP+dæ&M,C NÅéFĞ­G äVãæ&FÀEeèÕLî GY.'},
o={{{'şH {$60}LòË'},{treas=-60,appr=8},{'õPØôJ NÅFĞ§dŞJË.'}},{{'sÿHæAÜ'},{appr=-3,stress=4},{'úUpJAÍPÿUF÷KG.'}},{{'Ğ£]JHpàÿù'},{appr=-12,treas=15},{'Ğ§ëDhöAd=UùÆ~dWKYHi~.'}}}},
m_smoke={t={'Ğ§Á '},x={'Ğ‘=Ái ÃqñQCNFÃ]KÁ qH^WSLOWôÎKÛFşqGiäCoAèÁTLCÅ&^Äu.'},
o={{{'ÃØÙC*Ù Ñ„=Ö'},{appr=9,treas=-30},{'÷ÜOyFşqG Gä.'}},{{'õHCp][ {$80}AòÎ'},{treas=80,appr=-5},{'Ğ¢NáG^@Qe ûÑ~WãÈCÌü.'}},{{'ıÙğjW'},{treas=-12,appr=-1,mood=4},{'ĞœWêàWrdRqVãK.'}}}},
m_dogs={t={'÷ '},x={'÷*pY ÖTFsWô+ÔE[ qQ ÁiIH,KÇíOWô+êoLKYğLï+.'},
o={{{'sREÙèöz {$40}òË'},{treas=-40,appr=6},{'şqGE^+àJ fÿÎV~GIOUğOLï+.'}},{{'Ğ [HOK]I'},{appr=4,energy=-8},{'úÎÉAJCFõqfTFú+ *ÆCà*Q.'}},{{'øãSÆKYH'},{appr=-4},{'õóC* ÊNARqåQAuijÑ&ò×TS.'}}}},
m_press={t={'Ğ–'},x={'ĞœWÚ qÁCI@Q,C~=~CGî Ñ„*LOãPOÓ^AÍS ÊRFıI[^SGç.'},
o={{{'sMXHğCQ'},function(e,m)return H.fx(e,j.susp>20 and{appr=-10,susp=12}or{appr=8},m)..(j.susp>20 and c(' ú^ÁAD JÜ.')or c(' ÷*HÉYCÕTLÄRTFõONJ.'))end},{{'õ'},{appr=-6,stress=4},{'ßXI Ñ„*d^BN]OW.'}},{{'ÀhWÙ tTH'},{susp=8,treas=-15},{'úñYeFĞ˜C*BHpQT ä.'}}}},
m_evict={t={'ş^CT'},x={'sîöiJù^ÚCÜRtVZÁC*ÇC IöFÀEOVIGiZqQe.'},
o={{{'ÀEçRiJùAPÓ'},{treas=-35,appr=8},{'Ğ£JùÉYæ&@LCÛæI@AÔEÒ.'}},{{'ÀëJH Á ÍVãdW'},{treas=-20,appr=4},{'Ğ“I Y^BNhÜCf.'}},{{'÷'},{appr=-10,treas=20},{'Ğ£JùBÛFsÆOã-G ÓdRE.'}}}},
m_party={t={'÷GJËÔH'},x={'ĞœURphQ^ÄuFĞ“],P qQV~KHKfFĞ•ÿÁÔ],P öo ÖÕLDZöo qà.'},
o={{{'sçÏ^ qÕ'},{treas=90,energy=-10,mood=8},{'úOÛdÏTLdCåRJFşfèJABUù.'}},{{'sMXHd=UùL '},{treas=50,appr=6},{'úÄRTiA FĞ­GOÅW.'}},{{'ÀIL qà'},{treas=-20,appr=2},{'úCCŞÖé YXéFõTVGP.'}}}},
})local aL={'m_bribe','m_nurse','m_smoke','m_dogs','m_press','m_evict','m_party'}function j.fall(ay)j.camp=nil
if x.mayorCid<=0 then return end
x.mayorCid=0;x.lastRunDay=w()a.person.jobTitle=nil
x.lastActionMsg=ay
j.susp,j.took,j.terms,j.debt,j.debtWk=0,0,0,0,nil
a.log(c('ú'),ay)end
function j.onCase(bL,cz)if j.camp then
j.camp=nil
a.log(c('õ'),c('õuCJCÉÌEL-XiSWTSKY.'))end
local d=x.mayorCid
if d<=0 then return end
x.changeApproval(d,-25)a.log(c('÷'),c('Ğ“Q:^jÑIpçJKWV')..a.lower(bL)..c('FúÚqUZ-25%.'))if cz>=21 or x.approval[d]<35 then j.fall(c('÷QCAuCtTRtC[w')..a.lower(bL)..'.')end
end
function j.reelect(e,d)local N,N,a_=x.ensureCityGov(d)local ah=T(G(a_*0.82+8-j.susp/4)+t(9)-5,5,92)j.terms=j.terms+1
if j.terms>=3 then j.fall(c('Ğ¢&CEMOX:Op~Îd=ÍÆ=FĞ“EdYS[&Au.'));return end
if ah>=51 then
x.termWeeksLeft=52
a.log(c('õ'),c('õuBëIJw')..ah..'%.')if a.Past then a.Past.add(c('ÀëIUZÑEw')..ah..'%.')end
else j.fall(c('÷EP~f,ÉÌÖİIËw')..ah..'%.')end
end
local function aN(e,O)local b=j.camp
if not b then return end
if w()>=b.deb and not b.done and r.S(a.hero)==b.cid then b.done=1;H.push('debate',{c=b.cid})end
if w()>=b.day then
j.camp=nil
x.campPts=b.pts
if r.S(a.hero)~=b.cid then x.lastActionMsg=c('õuDZWAÔEÒAKfÉÌE:AuÆLIJ.');a.log(c('õ'),x.lastActionMsg)
else x.runForMayor(b.cid,true)end
x.campPts=nil
if O then O.stopReason=x.lastActionMsg end
end
end
function j.week(e,d,O)local k=j.mood(d)if x.approval[d]>65 then k=k-1 end
if r.S(a.hero)~=d then j.away=j.away+1;if j.away>=2 then k=k-4 end else j.away=0 end
if j.debt>0 then j.debt=A(0,j.debt-(j.debtWk or 1));if j.debt==0 then j.debtWk=nil end end
j.susp=A(0,j.susp-1)if j.susp>8 and t(100)<=j.susp/3+L(10,j.took/x.base(d)*20)then
local aV=j.took
a.Purse.owe(d,aV)local aS=a.EduLaw.openCase(d,aV>0 and c('ıTIR]')or c('õ'),120+W(L(aV,4000000)/4),a.Purse.term(d,aV),7);if a.Code.grand(d,aV)then aS.grand=1 end
if O then O.stopReason=c('Ğ ô^YChAGFß+fC.')end
j.susp=0
return 0
end
if w()>=j.next and r.S(a.hero)==d and x.mayorCid==d then
local g=aL[t(#aL)]if g~=j.last and H.push(g,{c=d})then j.last=g;j.next=w()+12+t(12)end
end
return k
end
local function cD()local d=x.mayorCid
local e=a.person
if d<=0 or r.S(a.hero)~=d then a.screen='politics';return end
local p=r.Cities()[d]local c5,bB,a_=x.ensureCityGov(d)local c_,c2,bW=x.cityBudgetNumbers(d)
local function M(at)return function()local X,J=at();if not X then a.err=J or c('÷uÆ=.')end end end
a.header(c('ĞœÑ: ')..r.title(p),c(' ')..a.Purse.short(bB)..c('zPÚqUZ')..a_..'%')
a.tabs({c('Ğ‘ö'),c('÷'),c('ş'),c('Ğ“')})if a.filter==1 then
local h=206
for N,R in ipairs(aK)do
local ag,cG=j.level(d,R[1]),bm(p,R)a.bold(14,h+4,I(R[2]),226,19)if cG then
for g=1,6 do local q=14+(g-1)*26;if ag>=g*25 then a.ink(q,h+33,22,12)else a.box(q,h+33,22,12)end end
a.text(176,h+29,ag..'%',50,18)a.bold(222,h+28,a.Purse.short(j.cost(d,R)),92,18,true)a.hit(8,h,306,56,function()a.Purse.go('line',R[1])end,I(R[2]))a.btn(318,h+4,74,48,'-',M(function()return j.change(d,R[1],-25)end))a.btn(398,h+4,74,48,'+',M(function()return j.change(d,R[1],25)end))
else
a.text(14,h+30,c('ÔEÒDQVö æñh'),296,16)a.btn(318,h+4,154,48,c('sREÙ'),function()a.filter=2 end)end
a.line(14,h+57,466,h+57)h=h+61
end
a.bold(14,h+12,c('ø ')..c5..'%',226,20)
a.btn(244,h+4,110,48,'-2%',M(function()return x.adjustTax(d,-2)end))a.btn(362,h+4,110,48,'+2%',M(function()return x.adjustTax(d,2)end))h=h+60
a.text(14,h,c(' ')..a.Purse.short(c_)..c('z×Ó ')..a.Purse.short(c2)..c(' Â·  ')..(bW>=0 and'+'or'')..a.Purse.short(bW)..c('/'),452,18)
local bu=j.mood(d)a.wrap(c('ßREUŞdöQw')..(bu==0 and'0'or(bu>0 and'+'or'')..string.format('%.1f',bu))..c('%ADhöFøZ50%OWô+iqÒUpÖ@Qe,è 0%pÖ@öeğ.'),h+26,444,22,3)
elseif a.filter==2 then
local h=206
local ab,m,D=a.Town.menu(d,0,7,606)local b5=a.Town.site(d)for i=m,D do
local J=ab[i]local n=J[1]local P=type(n)=='number'and(p.services[n]or p.business[n])local a1,bd=0,nil
for N,v in pairs(a.Town.own[d]or{})do if v.k=='m'and v.s==tostring(n)then if v.w then bd=L(bd or 99,v.w)else a1=a1+1 end end end
local bS=n=='park'and a1+((p.class or 1)>=2 and not(a.Works.gone[d]or{})['park:1']and 1 or 0)or A(P and P.open or 0,a1)a.bold(14,h+3,I(J[2]),300,19)a.text(14,h+28,(bd and(c('REoe,Dh=w')..bd)or(bS>0 and c(': ')..bS or c('')))..' Â· '..a.Town.effect(d,J),316,16)
local a3=b5 and a.Works.plan(d,b5,'build',tostring(n),'city')a.btn(336,h+2,136,48,a3 and a.Purse.short(a.Works.usual(d,a3))or c(' '),function()if a3 then a.Works.tender(a3)else a.err=c('÷]ÌT JAÔEÒÆPØWrwG-G^ÚCÜR.')end
end)a.line(14,h+53,466,h+53)h=h+56
end
a.btn(8,664,228,56,c('ÀY:CTVqÅ'),function()a.Town.show(d)end)a.btn(244,664,228,56,c('õ '),function()a.Town.cid=d;a.open('town_sum',2)end)elseif a.filter==3 then
a.bar(212,c('ú'),a_,100)a.text(16,246,c('şÉÌEDh=w')..x.termWeeksLeft..c('z óW@Z$')..x.mayorSalary()..c('/hzCE ')..(j.terms+1)..c('  3'),448,17)
local h=276
local function D(bt,at)a.btn(8,h,464,54,bt,at);h=h+60 end
D(c('À  Â· 3  Â·  +4'),M(function()if w()-j.meet<7 then return false,c('À&ÁËKf×ADhö.')end
if not a.Week.spend(180)then return false,a.err end
return C.tx(function()j.meet=w();x.changeApproval(d,4);Z.gainCraft(e,16,2);e.stress=L(100,(e.stress or 0)+5);a.err=c('÷EÄWçV&ùHAİrLP+dYS[TH.');return true end)
end))D(c('ÀEÙKfiCGJùz 2Ä'),M(function()if w()-j.grant<90 then return false,c('ÀEÙjT×A &jeùFĞ•ÿÁ ')..(90-w()+j.grant)..c(' .')end
if not a.Week.spend(120)then return false,a.err end
return C.tx(function()j.grant=w()local X=t(100)<=35+W(Z.craftLevel(e,16)/2)+e.stats[5]*2
local k=x.big(d,120+(p.class or 1)*110)if X then x.treasury[d]=bB+k;a.err=c('÷GJùKY ')..a.dollars(k)..'.'else a.err=c('÷GJùŞQYwûşNorü.')end
return true
end)end))D(j.debt>0 and c('Ğ“E~pÁ:PØWr ')..a.dollars(j.debt)or c('õHÔE~pÁ ')..a.dollars(x.big(d,600)),M(function()if j.debt>0 then return false,c('Ğ“uoeO ')..a.dollars(j.debtWk or 1)..c('  ö.')end
return C.tx(function()j.debt,j.debtWk=x.big(d,690),x.big(d,24);x.treasury[d]=bB+x.big(d,600);a.err=c('ı+OÜ+FõIO ')..a.dollars(j.debtWk)..c('ADhö,Cİùf*é.');return true end)
end))a.btn(8,h,228,54,c('õHLòËC'),function()a.Purse.go('steal')end)a.btn(244,h,228,54,c('Ğ‘óHp IUù'),function()a.Purse.go('flee')end);h=h+60
a.btn(8,h,228,54,c('sN]@HÔE'),function()a.Purse.go('gift')end)
a.btn(244,h,228,54,c('Ğ£ÏAŞØÕ'),function()a.confirm(c('Ğ£ÏCOØjÑI?'),c('÷höÿÉÌÖDZIZãÄëOS[.'),function()C.tx(function()j.fall(c('ìiJAŞØÕ.'));a.screen='politics';return true end)end,c('Ğ£'))
end);h=h+60
if x.lastActionMsg then h=a.wrap(x.lastActionMsg,h+6,444,22,3)end
a.wrap(c('úÚqUDZ22%LJò+DäDh=TSCÌIAjÎ:ñQCUQAuFşçDhJAZSE[ GäCGÔW.'),A(h+6,660),444,21,3)
else
local z=p.d
local h=212
local function ba(k,y)a.bold(16,h,k,170,19);for g=1,10 do local q=190+(g-1)*22;if g<=y then a.ink(q,h+4,18,14)else a.box(q,h+4,18,14)end end;a.bold(416,h,tostring(y),50,20,true);h=h+36 end
ba(c('Ğœù'),z.care);ba(c('Ğ§'),z.clean);ba(c('À'),z.safe);ba(c('ş'),z.road)
h=h+6
local function aT(m,D)a.text(16,h,m,270,18);a.bold(280,h,tostring(D),186,19,true);h=h+30 end
aT(c('Ğ–'),a.num(z.pop));aT(c('Ğ˜ÿ '),a.num(z.seek));aT(c('Ğ‘'),a.num(z.poor));aT(c('À'),a.num(p.firms))
aT(c('Ğ WrLiNWpÔ'),a.num(z.births)..' / '..a.num(z.deaths))local E,V=a.Past.ruinText(d)if E then h=a.wrap(c('Ğ“EAØ+J@Qew')..E..'.',h+4,444,22,2)end
a.btn(8,648,228,60,c('ÀYÔE['),function()a.Town.show(d)end)
a.btn(244,648,228,60,c('s+C]M'),function()a.Town.cid=d;a.open('town_sum',1)end)end
a.bottom(a.go('place'))end
local function aF()j.budget,j.camp,j.susp,j.took,j.terms,j.next,j.meet,j.grant,j.debt,j.away,j.last,j.debtWk={},nil,0,0,0,0,-99,-99,0,0,nil,nil end
C.reg('mayor',{reset=aF,day_step=aN,city_mod=cw,extra=function()return{b=j.budget,c=j.camp,s=j.susp,t=j.took,n=j.terms,x=j.next,m=j.meet,g=j.grant,d=j.debt,a=j.away,l=j.last,p=j.debtWk}end,setExtra=function(q)aF()j.budget,j.camp,j.susp,j.took,j.terms,j.next,j.meet,j.grant,j.debt,j.away,j.last=q.b or{},q.c,q.s or 0,q.t or 0,q.n or 0,q.x or 0,q.m or-99,q.g or-99,q.d or 0,q.a or 0,q.l
j.debtWk=q.p
if next(j.budget)and#r.Cities()>0 then ao.refresh()end
end,deal_cards=function(ac)if j.camp then ac[#ac+1]={c('ìÌÖjÑIÄë ')..A(0,j.camp.day-w())..c('KFÂ·pAu ')..x.pollSupport(j.camp.cid)..'%',a.go('politics')}end
end,screens={mayor_office=cD},})
end
do
local a=C.V
local W,L,A,G,T=C.math.fl,C.math.min,C.math.max,C.math.round,C.math.clamp
local c,av=a.L,a.roll
local r,ao,c8,S,aE,x,j,Y,H=a.World,a.Civic,a.Items,a.Town,a.Works,a.Politics,a.Mayor,a.Biz,a.Scene
local function I(y)return c(y[1],y[2])end
local function w()return a.elapsed or 0 end
local t=H.dice
local f={}a.Power=f
local function aF()f.st,f.dirt,f.honor,f.next,f.know,f.fell,f.no,f.app,f.perm,f.deny,f.trail,f.deal,f.pick,f.ch,f.sack,f.roof='mid',0,0,20,{},{},{},nil,{},{},{},nil,nil,{},{},{}end
aF()function f.epoch(d)return d and f.fell[d]or 0 end
function f.law(d)return av(r.Cities()[d].country or 1,971,10)end
function f.takes(d)local p=r.Cities()[d]if not p or p.ghost or x.mayorCid==d then return false end
local aR,aU=f.law(d),p.d and p.d.safe or 5
if aR>=8 or aU>=9 then return false end
return av(d*61+f.epoch(d),972,60)+(8-aR)*5+(8-aU)*3>=44
end
local cg={{''},{' '},{''}}function f.lawWord(d)local k=f.law(d);return I(cg[k<=3 and 1 or k<=7 and 2 or 3])end
local function a9(d,ct)local k=5+f.law(d)*3+(r.Cities()[d].d.safe or 5);return T(ct and W(k/2)or k,3,45)end
f.risk=a9
local function cY(d,K)local cS=aE.razeMan(S.plan(d)[K])return G((r.Cities()[d].class or 1)*18+cS*2*aE.wage(d)*0.35+aE.anger(d,K)*7)
end
function f.price(d,i)local p=r.Cities()[d]local b=p.class or 1
local k=i.k=='chief'and 30+b*25 or i.k=='roof'and 40+b*40 or i.k=='plot'and cY(d,i.i)or i.k=='case'and G(a.EduLaw.legalCase.fine*0.8+L(a.EduLaw.legalCase.prisonDays,9000)*6+40)
or(30+(p.class or 1)*30)*(i.f==4 and 2 or 1)+A(0,60-f.chance(d,i.f,i.b,i.d))*2
return A(20,G(k/5)*5)end
function f.take(d,K,cV)local v=S.plan(d)[K]local E={k='lot',c=cV}if v.t=='obj'then E.b,E.bk='bld',v.k
elseif v.t=='park'or v.t=='church'or v.t=='bank'or v.t=='club'then E.b,E.bk='bld',v.t
elseif v.t=='own'and v.o.k=='m'then E.b,E.bk='bld',tonumber(v.o.s)or v.o.s
elseif v.t=='own'and v.o.k=='clear'then E.b=nil
elseif v.t=='free'then E.b=nil
elseif S.LAND[v.t]then E.b=v.t
else return false end
aE.drop(d,v)S.own[d]=S.own[d]or{}S.own[d][K]=E
S.touch();ao.refresh()return true
end
function f.forSale(v)return v.t=='obj'and ao.private(v.k)end
function f.unseat(d)f.fell[d]=(f.fell[d]or 0)+1;f.no[d]=nil;if f.app and f.app.c==d then f.app=nil end end
function f.canAsk(d,K)local v=S.plan(d)[K]
if x.mayorCid==d then return false end
return v.t=='obj'and not(v.k>=5 and v.k<=8 or v.k==14)or v.t=='park'or v.t=='church'or v.t=='own'and v.o.k=='m'and not v.o.w
end
function f.buyPrice(d,K)local v=S.plan(d)[K]local p=r.Cities()[d]local cQ=S.land(d,K)*1.3
local P,cy=S.grade(d,v.k,v.u)local cu=(v.k==13 and Y.FORMATS[5][4]or v.k==21 and 160000 or Y.FORMATS[2][4])*(cy and 0.6 or 0.6+P*0.05)return G((cQ+cu)/5)*5
end
function f.buy(d,K)local v,e=S.plan(d)[K],a.person
if not f.forSale(v)then return false,c('Ğ­G [UÆİ[Áe.')end
local k=f.buyPrice(d,K)if e.cash<k then return false,c('øZ@*Q ')..a.dollars(k-e.cash)..'.'end
return C.tx(function()e.cash=e.cash-k
a.log(c('Ğ—'),c('ìÕyTAïRCiåR~w')..ao.placeName(v.k)..', '..a.dollars(k)..'.')
return f.take(d,K,k)end)end
function f.shut(d,K)local v=S.plan(d)[K]local i=v.t=='own'and v.o
if not i or i.k~='firm'then return false end
local B,k=aE.firm(i.f)if not B then return false end
return C.tx(function()if(B.acqK or 0)>0 then aE.drop(d,{t='obj',k=B.acqK,u=B.acqU})end
local c1=Y.retail(B)Y.closeAndSellFirm(k)S.own[d][K]={k='lot',b='bld',bk=c1 and 19 or 13,c=S.landPrice(d,K)or 20}for o,s in pairs(S.own[d])do if s.f==B.id and s.k~='lot'then S.own[d][o]={k='lot',b='bld',bk=13,c=20}end end
S.touch()
return true
end)end
local function bq(k)return k<=50 and 1 or k<=80 and 1.8 or 4 end
function f.chiefEra(d)return W((a.year+av(d,975,4))/4)*100+f.epoch(d)*10+(f.sack[d]or 0)%10 end
function f.chief(d)return ao.mayor({originId=d*23+f.chiefEra(d)%9973})end
function f.chiefTakes(d)local p=r.Cities()[d]if not p or p.ghost then return false end
local aR,aU=f.law(d),p.d and p.d.safe or 5
if aR>=9 or aU>=10 then return false end
return av(d*67+f.chiefEra(d),976,60)+(8-aR)*4+(8-aU)*3>=36
end
function f.knownChief(d)local b=f.ch[d];if b and b.e==f.chiefEra(d)and b.k then return b.k==1 end end
function f.chiefFee(d)return G((4+(r.Cities()[d].class or 1)*4)*bq(av(d*71+f.chiefEra(d),977,100)))end
function f.paid(d)return a.Street and a.Street.get().cop[d]and true or false end
function f.roofed(d)local E=f.roof[d];if E and E.e==f.epoch(d)and E.t>w()then return E.t-w()end end
local function _(i)return i.k=='chief'end
local function b6(d,i)if _(i)then return f.chiefTakes(d)end;return f.takes(d)end
local function cP(d,i)if _(i)then return f.knownChief(d)end;return f.known(d)end
local function a4(d,i,y)
if _(i)then f.ch[d]={e=f.chiefEra(d),k=y,no=f.ch[d]and f.ch[d].no}else f.know[d]={f.epoch(d),y}end
end
local function aG(d,i)if _(i)then return f.chief(d)end;return ao.mayor(r.Cities()[d])end
local function cB(d,i)if _(i)then local b=f.ch[d];return b and b.e==f.chiefEra(d)and b.no or-999 end;return f.no[d]or-999 end
local function b4(d,i)if _(i)then local b=f.ch[d]or{};f.ch[d]={e=f.chiefEra(d),k=b.e==f.chiefEra(d)and b.k or nil,no=w()}else f.no[d]=w()end
end
function f.need(d,i)local P=_(i)and bq(av(d*71+f.chiefEra(d),977,100))or bq(av(d*59+f.epoch(d),974,100))
return A(20,G(f.price(d,i)*P/5)*5)end
local function cI(d,i,k)return T(G(a9(d)*f.need(d,i)/A(1,k)),3,45)end
function f.offer(d,i,k)local e=a.person
if e.cash<k then return false,c('øZ@*Q ')..a.dollars(k-e.cash)..'.'end
if w()-cB(d,i)<60 then return false,c('õuiäÉØôJpKNFsÚoBÇjeù.')end
if(i.n or 0)==0 and not a.Week.spend(60)then return false,a.err end
return C.tx(function()local az,ap=aG(d,i),f.need(d,i)
i.n=(i.n or 0)+1
if not b6(d,i)then
a4(d,i,0);b4(d,i)x.addFame(d,-5)if t(100)<=20+f.law(d)*5 then
a.EduLaw.openCase(d,c('À'),G(L(k,400)/2),15,7)f.msg=_(i)and az..c('Bëo@QKfğ,èOFsCGJp MÑ„FşfANÎJ,CÄëDhö.')
or az..c('^ÛQæTÕOCGWFõÓojJùNFşfPØJriAu,îCÄëDhö.')else f.msg=az..c('CÅ&^êN,OG^AuwûÃNoFĞ˜KNpEÊC GCGEËü.')end
a.log(_(i)and c('Àù')or c('ĞœÑ'),c('õÕÆèJ.'))return true
end
if k<ap then
a4(d,i,1)if i.n>=4 or k<ap*0.2 and i.n>=2 then
b4(d,i)f.msg=az..c('AØÁwûĞœCAé IÏòÁTAqüFÀÇjeùCö[ ÍDZÓÙ.')
else
i.say=k<ap*0.35 and c('ûĞ­G^Ä? Ğ¯ÆBöÄüF÷Û SPÒY.')or k<ap*0.7 and c('ûĞ¯BWÓCFĞ“]&ZEã,^TS Eãü.')
or c('ûsÏ×FĞ•ÿÁÄH-H Eãü.')end
return true
end
e.cash=e.cash-k
a4(d,i,1)if i.k=='plot'then f.take(d,i.i,k)elseif i.k=='permit'then f.perm[f.key(d,i.f,i.b)]={t=w()+180,d=i.d};if f.app and f.app.c==d then f.app=nil end
elseif i.k=='case'then a.EduLaw.legalCase=nil
elseif i.k=='roof'then f.roof[d]={e=f.epoch(d),t=w()+180}elseif _(i)then local ai=a.Street.get();ai.cop[d]=f.chiefEra(d);local bU=r.Cities()[d].country;ai.heat[bU]=A(0,(ai.heat[bU]or 0)-20)end
f.trail[#f.trail+1]={c=d,s=k,r=cI(d,i,k),w=12,h=_(i)and 1 or nil}f.msg=az..(i.k=='plot'and c('CUÛQ ÇÕwûĞ—[Uè+H @&ËFş,CSüFĞ£uGA,K=ÍKWpOà~.')
or i.k=='permit'and c('C*oBåHDZwûĞ­~WA^ÁË ÇMüFĞ qÍUKRQOS[.')or i.k=='roof'and c(' &Q^òZSE[æÇLBQADÁwûĞ—ÒrğÁC~TüFsS[ *LdQ.')
or _(i)and c('æYÁêNACÑ„VPÈAòÛFĞ‘P~PAoÔIÚ äFĞ¢NêNDfòöDhöw')..a.dollars(f.chiefFee(d))..'.'
or c(' JØQBÕL EQ ÁAòéFûı~KW? øADM~SKYü.'))a.log(_(i)and c('Àù')or c('ĞœÑ'),(_(i)and c('ìtS]&JrC^å=U~OJùw')or c('ìtS]&JrCjÑEw'))..a.dollars(k)..'.')
return true
end)end
function f.ask(d,i)local e=a.person
if e.cash<5 then return false,c('øT $5^iSÿU.')end
if not a.Week.spend(120)then return false,a.err end
return C.tx(function()e.cash=e.cash-5
a4(d,i or{},b6(d,i or{})and 1 or 0)
return true
end)end
function f.known(d)local g=f.know[d];if g and g[1]==f.epoch(d)then return g[2]==1 end end
function f.go(i)f.deal=i;f.msg=nil;a.screen='bribe'end
local function cC()local d,i,e=r.S(a.hero),f.deal,a.person
if not d or not i or x.mayorCid==d and not _(i)or i.k=='case'and not a.EduLaw.legalCase and not f.msg then a.screen=d and'place'or'map';return end
local p=r.Cities()[d]local a0=i.back or i.k=='plot'and'town'or i.k=='permit'and'permit'or'place'a.header(c('Ğ S]dCôQy'),r.title(p))local az,g=aG(d,i),cP(d,i)a.card(8,72,116,124);a.Face.who(11,75,1.1,{name=az,cid=d,craftId=_(i)and 24 or 16,slot=_(i)and 71 or 70},nil)
a.bold(136,78,(_(i)and c('ßå=UOJù ')or c('ĞœÑ '))..az,334,20)a.text(136,108,g==nil and c('Ğ‘NÁ J,ÉDZ+Q')or g and c('Ğ“]VNÁFĞ˜KCEo')or c('Ğ“]VãRËFşäPT'),334,17)
a.text(136,134,c('sÚACIÜw')..f.lawWord(d),334,17)a.text(136,160,c('õÔEZ')..p.d.safe..'/10 Â· '..c('  ')..a.dollars(e.cash),334,17)if f.msg then
local h=a.wrap(f.msg,216,444,27)
a.btn(8,A(380,h+24),464,68,c('ş'),function()f.msg,f.deal=nil,nil;a.screen=i.k=='permit'and not i.back and'business'or a0 end)a.bottom(function()f.msg,f.deal=nil,nil;a.screen=a0 end)return
end
if _(i)and f.paid(d)then
a.wrap(c('ûõÁC~TVSECoFĞÉLo,LoüFıöDhöiÓo ')..a.dollars(f.chiefFee(d))..'.',216,444,27)
a.btn(8,400,464,62,c('ÀëØHBYÏH'),function()C.tx(function()a.Street.get().cop[d]=nil;return true end)end)a.bottom(a.go(a0));return
end
local bC=i.k=='plot'and c('øfiuG ùJ~,OCTw')..S.nameOf(d,i.i)or i.k=='case'and c('øTpÖHKWw')..a.lower(a.EduLaw.legalCase.charge)
or i.k=='permit'and c('øT×qÍUw')..f.title(i.f,i.b)or i.k=='roof'and(f.roofed(d)and c('úiäèÖ@QAuVÿÁKÜw')..f.roofed(d)..c('FĞœTİJH')or c('ÀHOS[DZXïåQAÆX~ËK'))
or c('ÀHOJùCÅ&AKÇöCGEÎwqäPYVfZE')local h=a.wrap(i.say or bC..'.',208,444,24,3)local m,D=a.Odds.guess(f.need(d,i),d*83+(_(i)and 1 or 2))
h=a.wrap(m and g~=false and c('s-@ÍV*~ÄWçÕDT ')..a.dollars(m)..c('â€“')..a.dollars(D)..'.'or c('÷~=~P ÓQ,ÆçRTFúU @oPTSêN*,KÇjWLBÈ.'),A(h+4,262),444,21,2)
local function M(at)return function()local X,J=at();if not X then a.err=J or c('÷uÆ=.')end end end
h=A(h+6,312)if g==nil then a.btn(8,h,464,52,c('÷+åY×+Hz 2ÄV$5'),M(function()return f.ask(d,i)end))end
i.sum=T(i.sum or 50,5,A(5,e.cash))a.box(8,370,464,52);a.bold(16,380,a.dollars(i.sum),448,30,true)local aW=e.cash>=15000 and 100 or e.cash>=1500 and 10 or 5
for o=0,2 do local k=aW*({1,5,20})[o+1]a.btn(8+o*156,428,152,50,'+'..k,function()i.sum=i.sum+k end)
a.btn(8+o*156,482,152,50,'-'..k,function()i.sum=A(5,i.sum-k)end)end
a.btn(8,540,464,64,c('sWÙAêN ')..a.dollars(i.sum),function()if(i.n or 0)>0 then M(function()return f.offer(d,i,i.sum)end)();return end
a.confirm(c('ş ?'),a.dollars(i.sum)..c('FĞ§RËŞMQLjQO@HOJùöFıGdNÁ,CÒYQğÁCI,î ÿÁ &jeùáGjQğHwG[C.'),M(function()return f.offer(d,i,i.sum)end),c('ş'))
end)a.wrap(c('Ğ©hÖêNOåQLCQwãd=ÍKJVÊjfZÌ*öF÷îÄWç~AòQğÁ^à+HpT].'),612,444,21,4)
a.bottom(a.go(a0))end
local cl={3,1,1,1,2}function f.key(d,B,D)return d..':'..B..':'..D end
function f.needs(B)return B==3 or B==4 or B==5 end
function f.title(B,D)return a.lower(c(Y.FORMATS[B][2],Y.FORMATS[B][3]))..', '..a.lower(Y.branchName(D))end
function f.granted(d,B,D)local q=f.perm[f.key(d,B,D)];return q and q.t>w()and q or nil end
function f.chance(d,B,D,z,bh)local p=r.Cities()[d]local b,k=p.class or 1,S.districts(p)local aM,bQ=z==1 and k>1,z==k and k>1 or k==1
local aO=p.d or{}local cZ=(aO.poor or 0)/A(1,aO.pop or 1)
local cO=(aO.seek or 0)/A(1,(aO.seek or 0)+(aO.work or 0))local V={}local function F(y,bx,bl)y=G(y);if y~=0 then V[#V+1]={y,bx,bl}end;return y end
local n=62
n=n+F(-cl[D]*(B==3 and 6 or 11)*(aM and 1.7 or bQ and 0.6 or 1)*(bh and 0.4 or 1),'Ğ´Ñ‹Ğ¼ Ğ¸ Ğ³Ñ€Ğ¾Ñ…Ğ¾Ñ‚','smoke and noise')
n=n+F(-(b-1)*(aM and 13 or bQ and 2 or 6),aM and'Ñ†ĞµĞ½Ñ‚Ñ€ Ğ±Ğ¾Ğ³Ğ°Ñ‚Ğ¾Ğ³Ğ¾ Ğ³Ğ¾Ñ€Ğ¾Ğ´Ğ°'or'Ğ³Ğ¾Ñ€Ğ¾Ğ´ Ğ½ĞµĞ±ĞµĞ´Ğ½Ñ‹Ğ¹',aM and'the centre of a rich town'or'the town is not poor')n=n+F(L(26,cZ*45),'Ğ³Ğ¾Ñ€Ğ¾Ğ´Ñƒ Ğ½ÑƒĞ¶Ğ½Ñ‹ Ğ´ĞµĞ½ÑŒĞ³Ğ¸','the town needs money')n=n+F(L(24,cO*170),'Ğ»ÑĞ´ÑĞ¼ Ğ½ÑƒĞ¶Ğ½Ğ° Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ°','people need jobs')
local bw=a.Ward.info(d,z).wealth
if k>1 then n=n+F((5-bw)*2,bw>5 and'Ñ€Ğ°Ğ¹Ğ¾Ğ½ Ğ±Ğ¾Ğ³Ğ°Ñ‚Ñ‹Ğ¹'or'Ñ€Ğ°Ğ¹Ğ¾Ğ½ Ğ±ĞµĞ´Ğ½Ñ‹Ğ¹',bw>5 and'a rich district'or'a poor district')end
if aM and b>=2 then n=n+F(-10,'Ğ¶Ğ¸Ñ‚ĞµĞ»Ğ¸ Ñ†ĞµĞ½Ñ‚Ñ€Ğ° Ğ½Ğ°Ğ¿Ğ¸ÑˆÑƒÑ‚ Ğ¶Ğ°Ğ»Ğ¾Ğ±Ñƒ','the centre will complain')end
n=n+F(L(8,x.getFame(d)/8),'Ğ²Ğ°Ñ Ğ·Ğ´ĞµÑÑŒ Ğ·Ğ½Ğ°ÑÑ‚','you are known here')if a.person.traits and a.person.traits.record then n=n+F(-12,'Ñƒ Ğ²Ğ°Ñ ÑÑƒĞ´Ğ¸Ğ¼Ğ¾ÑÑ‚ÑŒ','you have a record')end
table.sort(V,function(q,h)return math.abs(q[1])>math.abs(h[1])end)return T(n,2,97),V
end
function f.fee(d)return 8+(r.Cities()[d].class or 1)*8 end
function f.filterCost(B)return G(Y.FORMATS[B][4]*0.22)end
function f.file(d,B,D,z,bh)local e,k=a.person,f.fee(d)if f.app then return false,c('úÎdÛiZIÛ&@ö.')end
local g=f.key(d,B,D)if(f.deny[g..':'..z]or 0)>w()then return false,c('Ğ—ÒriäŞMXJF÷T@Äë ')..(f.deny[g..':'..z]-w())..c('K.,LJKÇS×.')end
if e.cash<k then return false,c('ø ')..a.dollars(k)..'.'end
if not a.Week.spend(60)then return false,a.err end
return C.tx(function()e.cash=e.cash-k
f.app={c=d,f=B,b=D,d=z,k=bh and 1 or nil,t=w()+6+t(9)}a.log(c('Ğ‘'),c('s[TİÍUw')..f.title(B,D)..'.')return true
end)end
function f.answer()local m=f.app
if not m then return end
f.app=nil
local g=f.key(m.c,m.f,m.b)local b,V=f.chance(m.c,m.f,m.b,m.d,m.k)local n
if t(100)<=b then f.perm[g]={t=w()+180,d=m.d,k=m.k};n=c('Ğ qÍUOãTw')..f.title(m.f,m.b)..c('FşRQOS[.')
else
f.deny[g..':'..m.d]=w()+60
local E;for N,q in ipairs(V)do if q[1]<0 then E=c(q[2],q[3]);break end end
n=c('ú: ')..f.title(m.f,m.b)..(E and c('FÀ&à+w')..E or'')..'.'end
a.log(c('Ğ‘'),n)return n
end
function f.sign(d,B,D,z)
local b=f.chance(d,B,D,z)return C.tx(function()f.perm[f.key(d,B,D)]={t=w()+180,d=z}local k=4+W(A(0,70-b)/6)x.changeApproval(d,-k);j.susp=L(100,j.susp+12)a.err=c('sTFĞ“EáGpQ:PÚqUZ-')..k..'%.'
return true
end)end
function f.settle(B,q)local p=r.Cities()[B.cid]local z=T(q and q.d or 1,1,S.districts(p))local cX=S.plan(B.cid)local n=av(B.cid*7+B.id,973,36)for N,bC in ipairs({'free','field','wood','ruin','house'})do
for o=0,35 do
local K=(z-1)*36+(n+o-1)%36+1
if cX[K].t==bC then S.own[B.cid]=S.own[B.cid]or{};S.own[B.cid][K]={k='firm',f=B.id};S.touch();return K end
end
end
end
function f.open(d,B,D)local q=f.granted(d,B,D)if not q then return false,c('øT×qÍUZSE[.')end
local bn=q.k and f.filterCost(B)or 0
if a.person.cash<Y.FORMATS[B][4]+Y.start(B)+bn then return false,c('ø ')..a.dollars(Y.FORMATS[B][4]+Y.start(B)+bn)..'.'end
local X,s=Y.openNew(d,B,Y.start(B),nil,false,D)if not X then return false,s end
a.person.cash=a.person.cash-bn
f.perm[f.key(d,B,D)]=nil
f.settle(Y.firms[#Y.firms],q)return true
end
local function cE()local d,i=r.S(a.hero),f.pick
local p=d and r.Cities()[d]if not p or p.ghost or not i then a.screen='business';return end
local k=S.districts(p)i.d=T(i.d or k,1,k)local ar=Y.chosenBranch or 1
a.header(c('Ğ qÍU^İ]R]'),f.title(i.f,ar))local m=f.app
if m then
a.wrap(c('ıé×Û&@Qw')..f.title(m.f,m.b)..', '..r.title(r.Cities()[m.c])..c('FúQKÜÄë ')..A(1,m.t-w())..'.',90,444,28)
if m.c==d and x.mayorCid~=d then a.btn(8,230,464,62,c('sS]&HCjÑE'),function()f.go({k='permit',f=m.f,b=m.b,d=m.d})end)end
a.btn(8,304,464,62,c('úG@HİÍU'),function()C.tx(function()f.app=nil;return true end)end)
a.bottom(a.go('business'));return
end
local q=f.granted(d,i.f,ar)if q then
a.wrap(c('Ğ qÍUZHw')..a.Ward.name(d,q.d or 1)..c(', ÿÁ  ')..q.t-w()..c('FşWŞEQeAáG×ÜVuGOÆSÔEiäŞÁ.')..(q.k and c(' sdÛDË Ñ„=ÖwÿÁ ')..a.dollars(f.filterCost(i.f))..'.'or''),90,444,27)
local bR=Y.FORMATS[i.f][4]+Y.start(i.f)+(q.k and f.filterCost(i.f)or 0)a.btn(8,260,464,70,c('ú Â· ')..a.dollars(Y.FORMATS[i.f][4]+Y.start(i.f)+(q.k and f.filterCost(i.f)or 0)),function()if a.person.cash<bR then Y.credit(bR,a.upper(f.title(i.f,ar)),function()return f.open(d,i.f,ar)end);return end
local X,J=f.open(d,i.f,ar)if X then a.screen='business';a.filter=1;a.navFilter=true else a.err=J end
end)a.bottom(a.go('business'));return
end
a.bold(16,76,c('Ğ“ÒC*Ù'),448,20)local F=W(464/k)for g=1,k do
a.btn(8+(g-1)*F,102,F-4,54,k==1 and c('Ğ£KëU')or a.Ward.name(d,g),function()i.d=g end)
if g==i.d then a.ink(14+(g-1)*F,148,F-16,5)end
end
a.btn(8,166,464,54,(i.k and'â— 'or'â—‹ ')..c('sØÙ Ñ„=Öz ')..a.dollars(f.filterCost(i.f)),function()i.k=not i.k end)local b,V=f.chance(d,i.f,ar,i.d,i.k)a.bar(236,c('Ğ¨'),b,100)
local h=280
for g=1,L(5,#V)do a.bold(16,h,(V[g][1]>0 and'+'or'')..V[g][1],60,19);a.text(80,h,c(V[g][2],V[g][3]),384,19);h=h+28 end
h=432
local function M(at)return function()local X,J=at();if not X then a.err=J or c('÷uÆ=.')end end end
a.btn(8,h,464,62,c('s[HİÍUZÂ· 1ÄV')..a.dollars(f.fee(d)),M(function()return f.file(d,i.f,ar,i.d,i.k)end))if x.mayorCid==d then
a.btn(8,h+72,464,62,c('sHCÅC'),function()
a.confirm(c('sHCÅC?'),c('Ğ‘RE,îÔEiôoVMjÑÉ[ÁdÛCFĞ£ÁPÚqU,LáÏjQpHe qô.'),function()f.sign(d,i.f,ar,i.d)end,c('À'))
end)else a.btn(8,h+72,464,62,c('sS]&HCjÑE'),function()f.go({k='permit',f=i.f,b=ar,d=i.d})end)end
a.wrap(c('úQèÁÄëPÎ-çDhJFsyŞMXjTÉIHKÇS×LJKÇöŞI=V ÒrOEÌ@HCT@ÄëK@jeù.'),h+148,444,23,4)
a.bottom(a.go('business'))end
function f.clerk()local o=a.Jobs and a.Jobs.current;return o and o.craftId==16 and o or nil end
function f.office()return x.mayorCid>0 and'mayor'or f.clerk()and'clerk'or nil end
function f.dirty()return f.st=='take'end
local function bJ(y)if x.mayorCid>0 then j.susp=T(j.susp+y,0,100)else f.dirt=T(f.dirt+y,0,100)end end
H.ext.dirt=function(N,y)bJ(y);return y>0 and c('úáGji+H.')or nil end
H.ext.honor=function(N,y)f.honor=f.honor+y end
H.ext.pay=function(N,y)local o=f.clerk();if o then o.weeklyPay=G(o.weeklyPay*(1+y/100));return c('Ğ– +')..y..'%.'end end
H.add({g_permit={t={'úNhAê&Úq'},x={'Ğ¥ yÈ ÁdÛ qHöDhöF÷SPèÁC GGFĞ¢ ÁL o.'},
o={{{'õ '},{cash=45,dirt=14,honor=-3},{'Ğ‘Ûí^YrCIFıqÛA GÊDZWñ.'}},{{'ì[HdÛd G*'},{fame=3,honor=2,energy=-5},{'ú×RNeL GCÑŠC,BÅ^ yRUù.'}},
{{'ÀH ÁVMğ'},{honor=1,stress=2},{'Ğ‘ÛíÉYÄëDhöFĞ¢æ GAqïUO[JKÇSŞÒ.'}}}},g_land={t={'ıI+BM'},x={'ÃREÿİoCà*HCNBRÁFßòÊKáGS @oPT GÈFõBZyo $90.'},
o={{{'sØÙ GÕ'},{cash=90,dirt=24,fame=-3,honor=-4},{'õTCMïÈiçJF÷*&C íG ÊNCGo.'}},{{'ìÜRKW^ñIU'},{fame=6,honor=3,stress=6},{'À&Jğ,KZSF÷NPØeCçE.'}}}},
g_nephew={t={'À'},x={'ßå=UİoAH^×ÌByUMFÀyUiïQCôRHLd=ÍDãSÆCÖ@Q.'},o={{{'õ'},{dirt=6,pay=4,stress=3},{'úCôRoA çFĞÕRM *VS]&,BqI+.'}},
{{'Ğ£REÙÄRËáXf'},{honor=2,fame=2,stress=5},{'shYKML ÃqFÀyUCôRÎ ğh,îCi@äU.'}}}},g_folder={t={'Ğ§ '},x={'ìLMJCqÈL^Jiñ[OòQCwÑ„éJ,C,KFõ Ñ„éJ GZH,İÏÆÁCGo ûMDZNÁü.'},
o={{{'úÜRCİÕEÇ'},function(e,m)f.honor=f.honor+4;local b=m.c or r.S(a.hero);if b and x.mayorCid~=b and f.takes(b)and t(2)==1 then f.ousted(b);return c('sÎJpDoÕLÉÎJjÑIFõÔEÒîjÑF')..H.fx(e,{fame=10,stress=10},m)end;return H.fx(e,{fame=6,stress=10},m)end,{'÷h ÊNCoAKÇSòQFĞ¢ qÁM.'}},
{{'sEÙtö'},{cash=70,dirt=20,honor=-4},{'ÀEÏAÍ Ñ„éJLIôJŞQÕFsNæI.'}},{{'sWÙ^jG'},{stress=7},{'÷qÈÉ *LÆ^J.'}}}},
g_black={t={'ÀrÅdO'},x={'ûĞœğÁ +İAòF$80AKWiBÇ[,L+Z+öPØ=ËüFÀå+jMdd ûü.'},
o={{{'sWÙKfAKW'},{cash=-80,stress=6},{'Ğ§ëKfAKZyóY×MFsÚËZö.'}},{{'øBYÏH'},{dirt=15,stress=10},{'ÀrÅiWÉÍFĞ¢ SOMÄ*ö.'}},
{{'sôUHeLANÎHÄuH'},function(e,m)if e.cash<120 then a.err=c('ø $120.');return false end;bJ(-60);f.honor=0;return H.fx(e,{cash=-120,fame=-6,stress=-8},m)end,{'õuŞÇíJBNhğéLİRJF÷HC*W yã.'}}}},
g_pie={t={'ÀE^OÚ~U'},x={'ıG-GPØôBECp~wûìBNVGÆAüFÃÕOYAeiJù.'},
o={{{'Ğ ÒJHCŞÒW'},{mood=12,stress=-8,fame=4},{'ÀECòGFúÒANZXÔpÅå.'}},{{'õNÎH:O[Èpqÿf'},{honor=3,fame=2,mood=-4},{'Ğ£JùPÒYr,OGp@óY ÿÁd=Í.'}}}},
})local aL={'g_permit','g_land','g_nephew','g_folder'}function f.ousted(d)f.fell[d]=f.epoch(d)+1
a.log(c('÷'),c('ĞœÑICJpAÈw')..r.title(r.Cities()[d])..c('. ø Ñ: ')..ao.mayor(r.Cities()[d])..'.')
end
local bH={{'honest',{'Ğ§'},{'ø GG,DêNGFĞ A &jeùèMLLçRTHVÑÇ×RÁPÚqU,C*ÖChp@öe.'}},
{'mid',{'ıOoe'},{'÷éÆİo,î qQZM×OjR.'}},{'take',{'Ğ‘'},{'ıöDhöÆKf,î×RÁ & qô,C[Li]=ÜUFĞœÑjQŞHLÄRTZ[U.'}},
}function f.income(d)local b,o=r.Cities()[d].class or 1,f.clerk();return x.mayorCid==d and 20+b*15 or 4+b*3+(o and o.tier or 1)*4 end
local function cF()local v=f.office()if not v then a.screen='deals';return end
local d=v=='mayor'and x.mayorCid or f.clerk().cid
a.header(c('ıÉCo'),v=='mayor'and c(' Ñ')or f.clerk().posTitle)local h=78
for N,n in ipairs(bH)do
a.card(8,h,464,124,function()C.tx(function()f.st=n[1];return true end)end)if f.st==n[1]then a.box(11,h+3,458,118)end
a.bold(20,h+10,(f.st==n[1]and'â— 'or'â—‹ ')..I(n[2])..(n[1]=='take'and' Â· +'..a.dollars(f.income(d))..c('/')or''),430,21)a.wrap(I(n[3]),h+42,432,23,3)h=h+134
end
local z=v=='mayor'and j.susp or f.dirt
a.bar(h+6,c('÷'),z,100)a.wrap((f.st=='honest'and v=='clerk'and c('şèÈDh=w')..A(1,12-f.honor)..'. 'or'')
..c('sÚACIÜw')..f.lawWord(d)..c('FĞ§PCEäVÊdRq^ÓCh.'),h+46,444,24,3)a.bottom(a.go('deals'))end
local function aX(e,O)local function ae(n)if O and not O.stopReason then O.stopReason=n end end
for g=#f.trail,1,-1 do
local D=f.trail[g]D.w=D.w-1
if t(1000)<=D.r*10/12 then
table.remove(f.trail,g)if D.h then f.sack[D.c]=(f.sack[D.c]or 0)+1;a.Street.get().cop[D.c]=nil;a.log(c('÷'),c('ßå=UMOJùCJpAÈw')..r.title(r.Cities()[D.c])..'.')
elseif x.mayorCid~=D.c then f.ousted(D.c)end
a.EduLaw.openCase(D.c,c('ş '),D.s,20,7)ae(D.h and c('õMğY:^å=UMOJùCJ,Au ÁC.')or c('õMğY:jÑICJ,Au ÁC.'))
elseif D.w<=0 then table.remove(f.trail,g)end
end
local bi=a.Street.get().cop
for b,s in pairs(bi)do
local bY=f.chiefEra(b)if s==true then bi[b]=bY elseif s~=bY then bi[b]=nil;a.log(c('Àù'),r.title(r.Cities()[b])..c(':î^å=UOJùV')..f.chief(b)..c('FúC*ÖêN*PDZ+Q.'))end
end
for b,E in pairs(f.roof)do if E.t<=w()or E.e~=f.epoch(b)then f.roof[b]=nil end end
for g,q in pairs(f.perm)do if q.t<=w()then f.perm[g]=nil end end
for g,z in pairs(f.deny)do if z<=w()then f.deny[g]=nil end end
local v=f.office()if not v then f.dirt=A(0,f.dirt-1);f.honor=0;return end
local d=v=='mayor'and x.mayorCid or f.clerk().cid
local c4=0.5+f.law(d)/10
if f.st=='take'then
local k=f.income(d)e.cash=e.cash+k;if O then O.earned=(O.earned or 0)+k end
f.honor=0
if v=='mayor'then j.susp,j.took=L(100,j.susp+3),j.took+k else f.dirt=L(100,f.dirt+3)end
elseif f.st=='honest'then
f.honor=f.honor+1
if v=='mayor'then j.susp=A(0,j.susp-1);if f.honor%2==0 then x.changeApproval(d,1)end
else
f.dirt=A(0,f.dirt-2)if f.honor>=12 then
f.honor=0;local o=f.clerk();o.weeklyPay=G(o.weeklyPay*1.06);x.addFame(d,4)
a.log(c('÷'),c('ÃÄRÎöCèôJ óW@w')..a.dollars(o.weeklyPay)..c('  ö.'))end
end
else f.dirt=A(0,f.dirt-1)end
if v=='clerk'and f.dirt>8 and t(1000)<=f.dirt*2.2*c4 then
a.EduLaw.openCase(d,c('õ'),60+f.dirt*2,30,7)a.Jobs.quit();f.dirt=0
ae(c('ÀENM^YChAG:Éi]f,^+fC.'))return
end
if w()>=f.next and r.S(a.hero)==d then
local z=v=='mayor'and j.susp or f.dirt
local g=z>=22 and t(2)==1 and'g_black'or f.st=='honest'and t(4)==1 and'g_pie'or aL[t(#aL)]if g~=f.last and H.push(g,{c=d})then f.last=g;f.next=w()+18+t(16)end
end
end
local function aN(e,O)if f.app and w()>=f.app.t then local n=f.answer();if O and n and not O.stopReason then O.stopReason=n end end
end
local bG={'st','dirt','honor','next','know','fell','no','app','perm','deny','trail','last','ch','sack','roof'}C.reg('power',{reset=function()aF();f.last=nil end,week_end=aX,day_step=aN,extra=function()local q={};for N,g in ipairs(bG)do q[g]=f[g]end;return q end,
setExtra=function(q)aF();for N,g in ipairs(bG)do if q[g]~=nil then f[g]=q[g]end end end,deal_cards=function(ac)if f.app then ac[#ac+1]={c('Ğ qÍU:ŞQKÜÄë ')..A(1,f.app.t-w()),function()f.pick={f=f.app.f,d=f.app.d};a.screen='permit'end}end
local v=f.office()if v then local n;for N,s in ipairs(bH)do if s[1]==f.st then n=I(s[2])end end;ac[#ac+1]={c('÷: ')..a.lower(n),a.go('stance')}end
local aS=a.EduLaw.legalCase
if aS and r.S(a.hero)==aS.cid and x.mayorCid~=aS.cid then ac[#ac+1]={c('ÃHKWÄëjÑI'),function()f.go({k='case'})end}end
end,screens={bribe=cC,permit=cE,stance=cF},})
end
do
local a=C.V
local W,L,A,G,T=C.math.fl,C.math.min,C.math.max,C.math.round,C.math.clamp
local c=a.L
local r,Z,H,aI=a.World,a.Hero,a.Scene,a.EduLaw
local function I(y)return c(y[1],y[2])end
local function w()return a.elapsed or 0 end
local t=H.dice
local ad=12345
local function an(ah)ad=ad%44488*48271-ad//44488*3399;if ad<=0 then ad=ad+2147483647 end;ad=ad-(a.hr or 1)%100003;if ad<=0 then ad=ad+2147483646 end;return ad/2147483647*100<ah end
local u={next=40,seen={},msg=nil}
a.Body=u
u.lot=an
function u.die(bg,a8)local e=a.person
if not e or not e.alive then return end
e.alive,e.health,e.deathCause,e.deathNote=false,0,bg,a8
aI.checkDeathBio()end
local am={heart={{'Ğ‘=TCNù'},{'M,KoA Ç'},1.2,25,nil,{'MJL q'}},
tb={{'Ğ¢Á'},{'MÍ=VóOAãI'},2,40,nil,{'yãUZÁÈ'}},ulcer={{'Ğ¯ '},{'Ì=^Gÿ'},1.6,45,true,{'ù'}},
tumor={{'ú'},{'ÒQZèàË'},4,80,true,{'ù'}},sugar={{'ş'},{'ó[LCYÌH'},2.6,22,nil,{'~LKQ'}},
back={{'Ğ‘=+C+'},{'EDZIÎHe'},0,15,nil,{'  '}},}u.AIL=am
local cj={'heart','tb','ulcer','tumor','sugar','back'}local cn={{''},{''},{'Á'}}
function u.yearly(e,g)local m,p=Z.age(e),r.city(a.hero)local z=p and p.d or{}local ai,o=e.stress or 0,a.Jobs and a.Jobs.current
if g=='heart'then return(m<40 and 0.1 or m<55 and 0.9 or m<70 and 2.8 or 5)*(1+ai/60)elseif g=='tb'then return(a.year<1950 and 1.1 or 0.25)*((z.clean or 5)<=4 and 1.6 or 1)*(e.housing=='none'and 3 or 1)*(Z.trait(e,'lungs')and 2 or 1)*((e.satiety or 60)<35 and 1.6 or 1)
elseif g=='ulcer'then return 0.9*(ai>50 and 2.5 or 1)*((e.satiety or 60)<40 and 2 or 1)elseif g=='tumor'then return(m<40 and 0.1 or m<60 and 0.9 or 2.6)*((z.clean or 5)<=3 and 1.5 or 1)elseif g=='sugar'then return m<40 and 0.12 or 1.1
else return(m>=50 and 3 or 0.4)+(o and o.load==3 and 2.5 or 0)end
end
function u.odds(g,n)local h=a.year
if g=='heart'then return 0,h<1950 and 65 or h<1980 and 80 or 93,0
elseif g=='tb'then if h<1946 then return 34-n*6,45,0 end;return 96-n*4,4,0
elseif g=='ulcer'then return h<1945 and 80 or 93,10,h<1930 and 6 or h<1945 and 3 or 1
elseif g=='tumor'then return T(G(50+(h-1930)*0.5-n*14),8,85),12,(h<1945 and 6 or 2)+n
elseif g=='sugar'then return 0,h<1923 and 35 or 95,0
else return 10,80,0 end
end
function u.find(e,g)for K,s in ipairs(e.ail or{})do if s.k==g then return s,K end end end
local function aB(s)return(s.h or 0)>w()end
function u.catch(e,g)e.ail=e.ail or{};if not u.find(e,g)then e.ail[#e.ail+1]={k=g,s=1};a.dirty=true end end
function u.treat(g)local e,d=a.person,r.S(a.hero)local s,K=u.find(e,g)if not s or not d then return false end
if aB(s)then return false,c('Ğ›ãUZÿÁKRQ.')end
local ai,ay=aI.localClinicState(d)if ai~='open'then return false,ay end
local k=u.price(g,s.s)if e.cash<k then return false,c('ø ')..a.dollars(k)..'.'end
if not a.Week.spend(240)then return false,a.err end
return C.tx(function()e.cash=e.cash-k
local bN,cM,cA=u.odds(g,s.s)local E=t(100)if E<=cA then u.die(g,c('úIù Y &ÄuFĞ¥ÇCÒYğÁVGj.'));return true end
if am[g][5]then e.energy=A(5,e.energy-40)end
local i=t(100)if i<=bN then table.remove(e.ail,K);u.msg=I(am[g][1])..c(':ÉyãT.')elseif i<=bN+cM then s.h=w()+182;s.s=A(1,s.s-1);u.msg=I(am[g][1])..c(':dyèÏYFĞ§ëOS[ yãU^ÚOG&H.')
else s.f=w();u.msg=I(am[g][1])..c(':ÆOÅWFĞœTOEÌ@H ÿÁ×.')end
a.log(c('Ğ‘ù'),u.msg)return true
end)end
function u.price(g,n)return G(am[g][4]*(0.7+n*0.3))end
function u.exam()
local e,d=a.person,r.S(a.hero)if not d then return false,c('õIà H G=~AÔE[.')end
local ai,ay=aI.localClinicState(d)if ai~='open'then return false,ay end
if e.cash<8 then return false,c('úÅCGo $8.')end
if not a.Week.spend(120)then return false,a.err end
return C.tx(function()e.cash=e.cash-8;e.exam=w()local k=0
for N,s in ipairs(e.ail or{})do if not s.v then k=k+1;s.v=1 end end
u.msg=k>0 and c('õI^&eLÄG-GpFßJdy,PêGEÉDZ+J.')or c('õIO,ORåLCMXwûĞ“füFø]SÆ^J.')
return true
end)end
local aJ={leg={{'÷WÛ+îí'},7,2},arm={{'÷WÛ+ ÇM'},6,2},head={{'÷'},2,2},burn={{'ú'},3,1},cut={{'Ğ“ÌM×+'},3,1},ribs={{'÷WÛËZÁI'},4,1},
}function u.hurt(e,g,V)local z=aJ[g]if e.inj and e.inj.w>=z[2]then return end
e.inj={k=g,w=z[2]}e.health=A(8,e.health-8*z[3]);e.energy=A(5,e.energy-20)a.log(c('Ğ¢'),I(z[1])..'. '..(V or''))return I(z[1])..'. '..(V or'')end
function u.heal()
local e,d=a.person,r.S(a.hero)local i=e.inj
if not i or i.c then return false,c('Ğ¢IiZyå.')end
if not d then return false,c('õIà H G=~AÔE[.')end
local ai,ay=aI.localClinicState(d)
if ai~='open'then return false,ay end
if e.cash<12 then return false,c('ø $12.')end
if not a.Week.spend(120)then return false,a.err end
return C.tx(function()e.cash=e.cash-12;i.c=1;i.w=A(1,math.ceil(i.w*0.6));u.msg=c('ßWJ LdFÃÁdRqLdPWÜU.');return true end)
end
local function cr(e,O)local ae
local a6=O and O.loadToday
local b8=(e.energy or 50)<30 and 1.6 or 1
local o=a.Jobs and a.Jobs.current
if a6 and a6>=2 and o and an((a6==3 and 0.1 or 0.035)*b8*(a.Week.tempo=='hard'and 1.4 or 1)*(a.year<1950 and 1.2 or 0.8))then
if t(100)<=4 then return u.die('work',c('÷*TÆPØTôJAqF÷fŞRJtÅ.'))end
ae=u.hurt(e,({'arm','cut','burn','leg','ribs'})[t(5)],c('÷àWr^CfFĞ¦ñIA ')..a.dollars(o.weeklyPay)..'.')
e.cash=e.cash+o.weeklyPay
if a.Maim and t(100)<=(a6==3 and 7 or 4)then ae=a.Maim.give(e,e.inj and e.inj.k=='burn'and'eye'or e.inj and e.inj.k=='leg'and'leg'or'arm',c('÷*TPØTôJ^CÕOäVã^Ú.'))or ae end
end
local J,p=a.current(),r.city(a.hero)if(J==12 or J<=2)and a.heat(a.hero)<=2 and an(0.03*b8*(Z.age(e)>60 and 2.5 or 1))then
ae=u.hurt(e,t(2)==1 and'leg'or'arm',c('Ğ“WÁVÖ=ùV&CfÈ.'))end
if not a.Street and p and not p.ghost and p.d and p.d.safe<=4 and an(0.02*(5-p.d.safe)*(a.Goods and a.Goods.has('safe')and 0.5 or 1))then
if t(100)<=3 then return u.die('crime',c('Ğ¢ÁËBëW,K]ÆçRËF÷ôQJDãSÆAÒJ.'))end
local k=L(e.cash,10+W(e.cash*0.15));if k>120 then k=120 end
e.cash=e.cash-k
ae=u.hurt(e,t(2)==1 and'ribs'or'head',c('õuLJLpIJ ')..a.dollars(k)..'.')
end
if an(0.0006)then
local n=({{'ĞœUi[&YAKë]FsKë]dJÉ.'},{'÷æÖiñ=~ Õ =[FĞœ.'},{'Ğ£öVY,İ]F÷hOGİNJC].'},{'ÀpÖJCJ~×TVíèÁACÜ.'}})[t(4)]
return u.die('luck',I(n))end
return ae
end
function u.road(cN)local e=a.person
if not e or not e.alive or a.noEvents then return end
if an(cN*0.012*(a.year<1960 and 1.3 or 1))then
if t(100)<=14 then u.die('crash',c('ĞœItEí,ARqË ÇôFĞ§uPØTôJrA 16:40.'));return end
a.err=u.hurt(e,({'ribs','head','leg','arm'})[t(4)],c('Ğ@&OtE.'))if a.Maim and t(100)<=7 then a.err=a.Maim.give(e,({'leg','lame','eye','arm'})[t(4)],c('Ğ@&OtE.'))or a.err end
end
end
function u.ageRisk(e)local m=Z.age(e)return m<50 and 0 or L(60,1.5*1.1^(m-55)*(1.7-(e.health or 80)/130))end
function u.risk(e)local V,n={},0
local function F(k,bx,bl)if k>=0.1 then n=n+k;V[#V+1]={k,c(bx,bl)}end end
F(u.ageRisk(e),'Ğ²Ğ¾Ğ·Ñ€Ğ°ÑÑ‚','age')
for N,s in ipairs(e.ail or{})do
if s.v or s.s>=2 then local z=am[s.k];if z[3]>0 and not aB(s)then F(s.s==3 and L(90,z[3]*40)or s.s==2 and z[3]*9 or z[3]*2.5,a.lower(I(z[1])),a.lower(I(z[1])))end end
end
local o,p=a.Jobs and a.Jobs.current,r.city(a.hero)if o and(o.load or 1)>=2 then F((o.load==3 and 1 or 0.35)*(a.Week.tempo=='hard'and 1.4 or 1),'Ğ¾Ğ¿Ğ°ÑĞ½Ğ°Ñ Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ°','dangerous work')end
if(e.health or 80)<40 then F((40-e.health)*0.8,'ÑĞ»Ğ°Ğ±Ğ¾Ğµ Ğ·Ğ´Ğ¾Ñ€Ğ¾Ğ²ÑŒĞµ','poor health')end
if(e.illness or 0)>=2 then F(e.illness*12,'Ñ‚ÑĞ¶Ñ‘Ğ»Ğ°Ñ Ğ±Ğ¾Ğ»ĞµĞ·Ğ½ÑŒ','a serious illness')end
if(e.satiety or 60)<20 then F(15,'Ğ³Ğ¾Ğ»Ğ¾Ğ´','hunger')end
if e.housing=='none'and not e.tent then F(4,'Ğ½Ğ¾Ñ‡Ñ‘Ğ²ĞºĞ¸ Ğ½Ğ° ÑƒĞ»Ğ¸Ñ†Ğµ','nights in the open')end
if p and p.d and p.d.safe and p.d.safe<=4 then F((5-p.d.safe)*0.22,'Ğ¾Ğ¿Ğ°ÑĞ½Ñ‹Ğ¹ Ğ³Ğ¾Ñ€Ğ¾Ğ´','a dangerous town')end
F(0.6,'ÑĞ»ÑƒÑ‡Ğ°Ğ¹','chance')table.sort(V,function(q,h)return q[1]>h[1]end)return L(99,n),V
end
local function aN(e,O)if not e.alive then return end
if e.inj then e.energy=A(0,e.energy-5*aJ[e.inj.k][3])end
for N,s in ipairs(e.ail or{})do if s.s>=2 and not aB(s)then e.energy=A(0,e.energy-(s.s==3 and 10 or 4))end end
if a.noEvents then return end
local n=cr(e,O)if n and O and not O.stopReason then O.stopReason=n end
end
local ce={'b_side','b_heart','b_gas','b_river','b_mush','b_dog','b_roof','b_bone'}
local function aX(e,O)if not e.alive then return end
local function ae(n)a.log(c('Ğ—'),n);if O and not O.stopReason then O.stopReason=n end end
local i=e.inj
if i then
if not i.c and(i.k=='cut'or i.k=='burn')and an(a.year<1943 and 14 or 6)and(e.illness or 0)<2 then e.illness=2;ae(c('Ğ +AJYrFøfAI.'))
elseif a.Maim and not i.c and i.k=='cut'and(e.illness or 0)>=2 and an(a.year<1943 and 16 or 5)then ae(a.Maim.give(e,t(2)==1 and'arm'or'leg',c('Ğ ÎpRJFĞ¥ÇÉI .'))or'')end
i.w=i.w-1
if i.w<=0 then
e.inj=nil
if not i.c and(i.k=='leg'or i.k=='arm')and t(100)<=30 then
local k=i.k=='leg'and 2 or 3;e.stats[k]=A(1,e.stats[k]-1)ae(I(aJ[i.k][1])..c(':CEWræ&]F')..Z.statNames()[k]..' -1.')else ae(I(aJ[i.k][1])..c(': .'))end
end
end
if an(u.ageRisk(e)/52)then
return u.die(Z.age(e)>=65 and'age'or'heart',Z.age(e)>=65 and c('õCÜ,AC]ORJFßCGyPØeDhoÄ.')or c('÷NùPØTôWr^ Ó,OhPTSK.'))
end
if a.noEvents then return end
for N,g in ipairs(cj)do if not u.find(e,g)and an(u.yearly(e,g)/52)then u.catch(e,g)end end
for N,s in ipairs(e.ail or{})do
local z=am[s.k]if aB(s)then
elseif s.s==3 then
e.health=A(5,e.health-1)if z[3]>0 and an(z[3])then return u.die(s.k,c('Ğ‘ydYt=ÍAu,îÆ+TS.'))end
elseif an(s.k=='tumor'and 4 or 1.3)then
s.s=s.s+1;s.v=1
ae(I(z[1])..': '..I(z[2])..'. '..(s.s==3 and c('Ğ­GiäPuTK U.')or c('÷GoOMXHeAI.')))end
end
if w()>=u.next and r.S(a.hero)then
local Q=u.find(e,'heart')local aQ={}for N,g in ipairs(ce)do if g=='b_side'and not u.seen[g]and t(4)==1 or g~='b_side'and(not u.seen[g]or w()-u.seen[g]>900)then aQ[#aQ+1]=g end end
local g=Q and Q.s>=2 and not aB(Q)and t(3)==1 and'b_heart'or aQ[1]and aQ[t(#aQ)]
if g=='b_heart'and not Q and(Z.age(e)<48 or t(3)>1)then g=nil end
if not g then u.next=w()+60 elseif H.push(g,{c=r.S(a.hero)})then u.seen[g]=w();u.next=w()+80+t(110)end
end
end
local function a2(m)local ai=m.c and aI.localClinicState(m.c);return ai=='open'end
local function as(bv,bg,a8,aa,b7)return function(e,m)local k=type(bv)=='function'and bv(e,m)or bv
if t(100)<=k then u.die(bg,I(a8));return I(a8)end
return H.fx(e,type(aa)=='function'and aa(e,m)or aa,m)..(b7 and' '..I(b7)or'')end
end
local function da(g)return function(e)return u.hurt(e,g)or''end end
H.ext.hurt=function(e,y)return u.hurt(e,y)end
H.add({b_side={t={'ıQCI@'},x={'øöİÎJr:CI@AU ]*dG ]FıiÇ ]C*d=Í.'},
o={{{'õd=Uù,Cu ZÂ· $30'},function(e,m)if e.cash<30 and a2(m)then e.cash=0 elseif e.cash>=30 then e.cash=e.cash-30 end
local k=a2(m)and(a.year<1945 and 3 or 1)or 12
if t(100)<=k then u.die('side',c('şPIùDZ@ÏWÄu.'));return''end
e.energy=20;return H.fx(e,{health=-6,stress=6},m)..(a2(m)and c(' ĞfùoFĞ¥ÇOMX SAdLBhWpIH.')or c(' Ğ‘=Uù ÚDQVqX Ñ„=N^ ÕÓTCGyFsçW.'))end},
{{'Ğ“qML NU'},as(30,'side',{'Ğ“qÕ^ fùoDZYFĞ­G +öğVGİÌ@VEZÊVGİÌ@.'},{health=-20,stress=8},{'úRWFõIàOG^@JáGÄÚLOEJd=Z*ÆKYH.'})}}},
b_heart={t={'Ğ¢äHA Ç'},x={'ß yRUùAÇC*WÆãKHFĞ›@ ÇMÄó,BNYiÓAU.'},o={{{'÷HL @H^OÅÿz $20'},function(e,m)e.cash=A(0,e.cash-20);if t(100)<=(a2(m)and(a.year<1960 and 8 or 4)or 18)then u.die('heart',c('sÅÿdóYO yRUùFøtóYPá*.'));return''end;u.catch(e,'heart');local s=u.find(e,'heart');s.v=1;return H.fx(e,{health=-18,stress=5},m)..c(' úMåJF÷NùZÊN^ÚdëL yÙ.')end},
{{'şÏtæ@ÏÖ'},as(28,'heart',{'ıö^JApVäOÁÎ.'},function(e)u.catch(e,'heart');u.find(e,'heart').v=1;return{health=-25}end,{'şJL yJFĞ£EğÁdWCN,îdW.'})}}},
b_gas={t={'÷IËp'},x={'õ ÕÜBQ G J íVG JñhÈCFĞ¢T,O Ç~CÈ.'},o={{{'sQÙC~'},as(14,'fire',{'Ğ­GdÆC.'},{hurt='burn',stress=8},{'Ğ­GdÆñCFĞ‘EçOMDQ.'})},
{{'úÖHPTLÉÏ'},{stress=3,fame=2},{'úMXWr,CF÷hPÒe,î Z*.'}}}},b_river={t={'ı&C qÈ'},x={'Ğœ=àMİ@JeO WÚËjRFßECGoLñQQFõ[ ÓW+.'},
o={{{'À'},as(function(e)return A(2,12-e.stats[2]-W(e.energy/20))end,'river',{'Ğœ=àÕÉÉGÎJ^jRÈF÷éÆÉIJrFĞ•S^OGALf,ANÜVSC+.'},{fame=15,mood=14,energy=-25,health=-5},{'ĞœHj=àÈDhöîYABE.'})},
{{'ıÎHANÁÕ'},{fame=5,mood=5,energy=-8},{'õNÁMtQYC qHS×XFĞ¥@ÏW.'}},{{'s@HAE'},{fame=-3,mood=-8},{'ìL HAEFì*ÿ Ö.'}}}},
b_mush={t={'Ğ‘, '},x={'÷hèÁêÎ &ÌFúOÚ&Ê=TæIFûĞ¯ *Èğö  ü,CMXñhV~GEK@ùH.'},
o={{{'só&HğÁ'},as(7,'food',{'÷[ŞMåJwæI &ÆtØe.'},function(e)if t(3)==1 then e.illness=A(e.illness or 0,2);return{satiety=-20}end;return{satiety=30,mood=8}end,{'÷òG~ÉWpïåÊ=TFsÏñğ.'})},
{{'ıIÉEÙ'},{satiety=22,mood=5},{'÷hi@o=TOÇÏB=ùiAM.'}}}},b_dog={t={'Ğ§óñM'},x={'÷MCBT^jZÕYAupîLiYOKYFĞ +jfM.'},
o={{{'Ğ£~A ]z $15'},function(e,m)if e.cash<15 then a.err=c('øT $15FĞœT ÓdİH.');return false end;return H.fx(e,{cash=-15,energy=-10,stress=5},m)end,{'÷Ei~WF÷ÕÉ ÊNi+ÁÊL[yMLBNBëÓoZJù.'}},
{{'ÀEHLpH'},as(9,'rabies',{'Ğ§ëjeùÉLíJrC*M+AFĞ‘WOT.'},{hurt='cut'},{'÷MİG YjWFĞ‘@Q.'})}}},
b_roof={t={'ı Á'},x={'ıQ ET^OÕFĞ›RUù H,t ÿÁLÁVÛRNèÁAÄQN.'},o={{{'ÃyHCÅ'},as(function(e)return A(1,5-W(e.stats[3]/2))end,'fall',{'ıÖÉOàUJF÷ÉÍêEãOÑŠÁÛ.'},function(e)return t(12)>e.stats[3]+3 and{hurt='leg'}or{mood=10,energy=-15}end)},
{{'sØÙ *'},{mood=-3},{'ıiÇ *CIKçCÑ„U.'}}}},b_bone={t={'Ğ +êH'},x={'úhVÿM,LAÇDAÚÎH,DCMXHF÷hOCGİÚóöC&HPOSÒ.'},
o={{{'÷åHOCG'},as(1,'bone',{'úOSÒC&J ÿÁjÎFsGpQJ.'},{health=-5,stress=6},{'s@PAuCX *VGêHiQYA IÑ„.'})},
{{'ÃH yÌ'},as(5,'bone',{'Ğ¥yêRÆOÅ,A Gä.'},{health=-9,satiety=5},{'ÀEWFĞ©ÕÉC ÊODZ@óQ.'})}}},
})local function bk()local e=a.person
local E,V=u.risk(e)a.header(c('Ğ—'),a.years(Z.age(e))..c('zBh ÚE ')..Z.healthCap(e))a.bar(76,c('Ğ—'),e.health,100)a.bold(16,108,c('Ğ iëHpÔw')..(E<1 and'<1'or tostring(G(E)))..'%',448,22)
local n=''for g=1,L(4,#V)do n=n..(g>1 and', 'or'')..V[g][2]..' '..(V[g][1]<1 and'<1'or tostring(G(V[g][1])))end
local h=a.wrap(c('Ğ˜ÄSCY@Qew')..n..'.',138,444,22,2)+6
a.line(14,h,466,h);h=h+8
local function M(at)return function()local X,J=at();if not X then a.err=J or c('÷uÆ=.')else a.err=u.msg end;u.msg=nil end end
if(e.illness or 0)>0 then
a.card(8,h,464,58,a.go('clinic'));a.bold(18,h+6,Z.illName(e.illness),420,19);a.text(18,h+32,c('ER[LJ ó:AILJ yMR]'),420,16);a.bold(446,h+12,'â€º',22,26);h=h+64
end
if e.inj then
a.card(8,h,464,58);a.bold(18,h+6,I(aJ[e.inj.k][1]),300,19);a.text(18,h+32,c('XÁÄëDh=w')..e.inj.w..(e.inj.c and c(' Â· ')or''),310,16)if not e.inj.c then a.btn(344,h+6,122,46,c('Ğ“ Â· $12'),M(u.heal))end
h=h+64
end
if a.Maim and r.S(a.hero)then local aD=a.Maim.rows(e,h);if u.msg then a.err=u.msg;u.msg=nil end;h=aD end
local aG=0
for N,s in ipairs(e.ail or{})do
if(s.v or s.s>=2)and h<540 then
aG=aG+1
a.card(8,h,464,58);a.bold(18,h+6,I(am[s.k][1])..' Â· '..I(cn[s.s]),320,18)
a.text(18,h+32,aB(s)and c('&ÏYVÿÁKÜw')..s.h-w()or I(am[s.k][2]),320,16)if not aB(s)then
a.btn(344,h+6,122,46,c('Ğ›'),function()local b,Q,z=u.odds(s.k,s.s)a.confirm(I(am[s.k][1]),a.upper(I(am[s.k][6]))..', '..a.dollars(u.price(s.k,s.s))..c('Fìyoñw')..b..c('%VÏQ^OS[w')..L(100-b,Q)..'%'..(z>0 and c('FĞ iëH^CGyw')..z..'%'or'')..'.',M(function()return u.treat(s.k)end),c('Ğ›'))
end)end
h=h+64
end
end
if aG==0 and not e.inj and(e.illness or 0)==0 then h=a.wrap(c('ìDãSDZRQFĞ­G ÓE,îÆ~GÖZÌyUC+åYjåwIAÔCGoİÏPÅ.'),h+6,444,24)+8 end
a.btn(8,610,228,62,c('úÅz 2ÄV$8'),M(u.exam))a.btn(244,610,228,62,c('Ğ‘ù'),a.go('clinic'))if e.exam then a.text(16,582,c('shUPÅKÜ^Xw')..w()-e.exam,448,17)end
a.bottom(function()a.open('hero',1)end)end
C.reg('body',{reset=function()u.next,u.seen,u.msg=40,{},nil end,day_step=aN,week_end=aX,extra=function()return{n=u.next,l=u.seen,r=ad}end,setExtra=function(q)u.next,u.seen,u.msg=q.n or w()+20,type(q.l)=='table'and q.l or{},nil;ad=q.r or ad end,
screens={body=bk},})
end
do
local a=C.V
local A,L,G,T=C.math.max,C.math.min,C.math.round,C.math.clamp
local c=a.L
local r,Z,H=a.World,a.Hero,a.Scene
local t=H.dice
local function w()return a.elapsed or 0 end
local U={next=12,seen={}}a.Days=U
local function M(k,cK,cs,cL,cv)
return function(e,m)local o=a.Jobs and a.Jobs.current
local y=k==0 and 3+Z.craftLevel(e,o and o.craftId or 3)/12 or e.stats[k]local X=t(11)<=y+1
local p=X and cL or cv
return c(p[1],p[2])..' '..H.fx(e,X and cK or cs,m)end
end
H.ext.skl=function(e,y)local o=a.Jobs and a.Jobs.current;if o then Z.gainCraft(e,o.craftId or 3,y);return c('ø +')..y..'.'end end
H.ext.raise=function(e,y)local o=a.Jobs and a.Jobs.current
if o then o.basePay=(o.basePay or o.weeklyPay)+A(1,G(o.weeklyPay*y/100));o.weeklyPay=a.Jobs.effectivePay(e,o.basePay,o.craftId or 3);return c('Ğ–W@ZÊN ')..a.dollars(o.weeklyPay)..c('  ö.')end
end
H.ext.fine=function(e,y)local o=a.Jobs and a.Jobs.current;local k=L(e.cash,A(2,G((o and o.weeklyPay or 20)*y/100)));e.cash=e.cash-k;return c('õ ')..a.dollars(k)..'.'end
H.ext.bonus=function(e,y)local o=a.Jobs and a.Jobs.current;local k=A(2,G((o and o.weeklyPay or 20)*y/100));e.cash=e.cash+k;return c('À ')..a.dollars(k)..'.'end
H.ext.sack=function()if a.Jobs.current then a.Jobs.quit();return c('ìd×ÌFÃŞIÌ*TZXYÏJ.')end end
H.add({d_cow={t={'ıE@iY'},x={'ıJÕDZXÖJ,L Ğ—MiYACGEÎOFĞ­GÆBN@ ÁOM.'},
o={{{'ş+HLiçR'},M(3,{skl=3,bonus=10},{energy=-18,mood=-4},{'Ğ—MOYpê~ yVMp +f.'},{'Ğ¢&æÇíAÇOFìIY Ğ—M.'})},
{{'À&+He ÓÎ'},{stress=5,fame=1},{'Ğ¥AÚÎLOMXæöŞOFĞ• SKTÉ[J.'}}}},d_hail={t={'Ğ¢åCæIö'},x={'ßOyAØÁCCÊ+F÷TC~ÍTL yoFştOu.'},
o={{{'÷uHCTtOhÜS'},M(2,{bonus=35,energy=-25},{energy=-30,health=-4},{'shUAAÑŠOæÖAïRCBN]òy.'},{'ÀEÅJğ,AöåCT.'})},
{{'ßÖHVGdJä,LdóH'},{energy=-8,skl=1},{'sWôÎCuJFşÇí ÊNBQ q~.'}}}},d_change={t={'Ğ› '},x={'õãEAò^ $9d=ÍVãtTdHFıG-GCSèÁtÅLCà*Q.'},
o={{{'sçÙPÑŠyU'},{fame=5,skl=2,stress=-4},{'À&JÄQçEFøuGÿPMXYrC*ÇM:P+^@YîïI Õö.'}},{{'úØÙC'},{cash=9,mood=-5},{'ßáÏKfÉ ÕJ Fõ G äKf SpJA G.'}},
{{'ú[H ÓÎ'},{rec=1,skl=1},{'Ğ¥Bëà*K@LOÅq^AuAUÛÊ=Ü.'}}}},d_queue={t={'shBI'},x={'ßèYP+BIC,LK]KNóeòpC].'},
o={{{'sé&HLİ[HAGE íW'},M(5,{bonus=20,skl=3},{stress=8},{'úiJt]=ËFúACí,KÇSAiÒUVG íW Í.'},{'Ğ¢NiòÚSOCLOCWPAu.'})},
{{'Ğ‘EÙjQ'},{skl=1,mood=4},{'ĞœQAØY^ qEFĞ•ÁOGOM@JOÕÊ.'}}}},d_press={t={'Ğ—  '},x={'÷*T oL+ãVãAãIFĞœRNÔ]&wûĞ Ì*Q,L YTüFÀYÔ&.'},
o={{{'úØTÙLİNÙ'},M(0,{raise=4,skl=3},{fine=15,stress=5},{'Ğ¢qÿ+AAFĞ•ÿÁÄu,LAÉÍdOHO ù.'},{'øãSÆ^JFõjuyBY@YBSôùjRI.'})},
{{'Ğ Ì*HK=Í'},M(6,{bonus=20},{hurt='arm',stress=8},{'úÌWrFĞ—æANC*BqULJÉèJ.'},{'õğÁ-*ÈÉÍOH.'})}}},
d_plan={t={'øBNhBYT'},x={'şêùjeùCÈ,tBY+ &Ø FĞ§UiäCGo^C*UÜ.'},
o={{{'úØHetiI'},{bonus=45,energy=-35,stress=8,skl=2},{'Ğ¢&ØBN@KQ=ÉYABHiIFĞ•ÁOJğ.'}},{{'Ğ£ '},{mood=5,stress=3},{'ÀYCÒYJdAuL ÊN ÚE@öeÄH ÏÍ.'}}}},
d_night={t={'ø '},x={'õ &ÄuîàCåwE^ Gq,CÜVWP+,tEí Gä.'},o={{{'Ğ•'},M(0,{fame=10,skl=4,energy=-25,mood=12},{energy=-30,stress=12,skl=3},{'ş]MV&KçRFß@JALfVÓPTLÆñOÓo.'},{'Ğ‘W ÇT,CIôJr h@FĞ¥MCMXYCuÌ,É ÆONJ.'})},
{{'sYH ÕNÕ'},{stress=4,fame=-2},{'ĞÕNMANÎYrCjÁÚLd=ÍÆCÅ&AA YX.'}}}},d_hen={t={'Ğ“TICBNé'},x={'Àùf ÚELdhfFõïGKfPC*o^CG ö Õ&ùFı&ùCÅ&^AuC^ÒÚ.'},
o={{{'õ ù'},{mood=10,satiety=15},{'ú+ ÁiAu^ ÕÜLòÚZEBYo ÿÁ×.'}},{{'úRÙCjEPÌ'},{fame=6,stress=-5},{'ßiJùZÊNæYöeFı&ù Gä.'}}}},
d_dunce={t={'Ğ— '},x={'Ğ¥iãU qp[V~GÇöÉCé qJANFĞ ÆIô=T,îæIç.'},
o={{{'ÃUÛHeCDOZE~'},{skl=4,energy=-14,fame=3},{'õTPèÁABIô=TZqÍULOE QIOGÿ.'}},{{'sØÙ EÕLpÛHe'},{stress=3},{'úèæ EMFìæáG *LÆèJ.'}}}},
d_mother={t={'Ğ ù'},x={'ĞœHŞJUù qQLIÙÄQÁÕFú+èYCC~,ACZG-G çU.'},o={{{'Ğ£REÙÄRÎöBë['},M(5,{skl=3,rec=1},{stress=10},{'ş]MC[Y^BHFúMXWr,P+İG NHDZÅY GÄQN.'},{'Ğ¢NAuÉ@öæKqGÇAïRC GC~.'})},
{{'Ğ˜IÙLAHCÕ'},{cash=12,mood=-6},{'Ğ¢dJdÈCPùéFş]MBëØY ÚE@He.'}}}},d_case={t={'øÚËCôQ='},x={'şWOÏÉIT,îÉ^JBrÅV~GEğÁjfQFĞ•SAÒJ G=~ÉLAÄ.'},
o={{{'ú[HBrÅC'},{fame=8,skl=3,stress=8},{'şWİIJFßChöÿDhZAèJ ELCEJ ûGSVãRTSü.'}},
{{'ÀEJH^ÆSÄ'},{bonus=60,stress=14,mood=-8},{'ìIJFĞ§C ÊOòQeAÔÈ.'}}}},d_rumor={t={'Ğ“ '},x={'Ğ˜GU ÍQVGAjBFøNiÓoABåHÄëÄuVï=UP[QC q[GE.'},
o={{{'Ğ£HİNÙL^å*H'},M(6,{fame=12,raise=5,skl=4},{fame=-6,fine=20},{'ÀdFĞ¢N^j=Uùîj=ULC*ÖBAdOCÊW.'},{'Ğ­GdCFĞœ=UèÁAæL ]M*.'})},
{{'ú'},{stress=4,skl=1},{'Ğ§ëDhöáG^å*JêÕfF÷P~ACWZûü.'}}}},d_penny={t={'øCÓoe'},x={'Ğ‘YÆCÓoe^P+ùH ùfGFÃIŞÁFõCMXJwûştWC]ü.'},
o={{{'Ğ˜MHğöî'},M(4,{raise=5,skl=4,energy=-20},{energy=-25,stress=8,skl=2},{'ÃP+ùHö ùf*éCGJÄQqØtYELpïRo=KqGI.'},{'ıiÇCÓWrğÁVEïAu.'})},
{{'şWÙC]'},{cash=-1,stress=2},{'÷WrFĞ§ëjeùÆñWrCT@,^ ZäP+ùH.'}}}},d_rider={t={'ÀuddQ'},x={'÷*& hQ QæÇLCÅ&APTFĞ‘QiÆS^P.'},
o={{{'À '},{mood=8,stress=-6},{'ßÄQÁGæÇPOMXtVZEeFĞ¢N *APØTM.'}},{{'ìÙOBIôY'},{skl=1,mood=-5},{'úOYS[&LOÁB~AÚ=AÍSjÇ*.'}}}},
d_road={t={'úÑŠ'},x={'ĞœRpÖVÇ æ ÍRFĞœRËj=àOM@QdELİopáGêÑ„Q.'},o={{{'Ğ• '},M(3,{bonus=35,skl=3},{fine=30,energy=-15},{'õOCùVÇCÓVÛ=àC.'},{'ßCNhZÛ=àæ&ÎVGdEK WÒ.'})},
{{'÷EAÁRAPÑŠ'},{energy=-12,skl=1},{'À&JAKHFĞ“ÇDÕ[DZGEe,AŞJàŞ Ó+.'}}}},d_salt={t={'÷'},x={'Ğ‘Q^ñEÄWç,LÉ G=~ÄGOJJCAGE×FÀN×ñJiãU.'},
o={{{'÷ '},M(0,{skl=5,bonus=25},{fine=20,stress=6},{'ıGM,CQ+VNfËAFsEJ qù.'},{'Ğ“RÉJğöALK@ IÑ„+ê*F÷PØe.'})},
{{'ß@H SjÈ'},M(5,{fame=5,mood=10},{fame=-3,mood=-4},{'Ğœp qHCGWİyeLOEtÈ.'},{'Ğœp qHCGWAI.'})}}},
d_wall={t={'÷Ê+iY'},x={'úçOM@QVGCÊ+AGESá*óCÅ&^ qÕFÀ&ÁMpI.'},o={{{'Ğ IHLCWÙpT]'},{energy=-30,skl=5,rec=1},{'ıiÇCÊ+CGYBÅVÉDQ.'}},
{{'sëH MÑ„'},M(5,{bonus=20},{fine=35,fame=-4},{'ıéO@JY MÑ„.'},{'ıéŞÖY MÑ„.'})}}},d_wire={t={'ÃTOÅ&Ê'},x={'ìèJ^BHjÎFĞ¥MŞÖ@QAGÇöKNw* GäDZIÌ*Q,L *,LA *.'},
o={{{'sàUHğÁ'},{energy=-18,skl=4,cash=10,satiety=15},{'ıANtpIÌ*VÒLêéAuBEíé.'}},{{'Ğ¢=~O^'},{skl=1,stress=-2},{'Ğ§ëDhöÉ@JCT@Fßd^KHBG,CAÍ Ñ„éJ.'}}}},
d_bug={t={'Àù, '},x={'ÀEIÛC*YCà*HpYA IFøGDãSDZfVS]ğVGÄG-Gjf.'},
o={{{'úØHeL^Ï'},M(0,{raise=6,skl=5,energy=-20},{energy=-25,stress=10,skl=2},{'ú+p*FìAØôJ ÁA×Õ.'},{'ıOh=UÕpY*Cà*YrANTVŞA Çp ÈWI.'})},
{{'õNÎHAãIöö'},{skl=2,stress=2},{'sÅWFĞ§GáGdW,DZ+QDG.'}}}},d_sweep={t={'ı=ùA JH'},x={'sjQW ÎWFĞ—WG,Cd@é ûøF À.,^[ü.'},
o={{{'Ğ˜ ø.  À.'},M(6,{fame=7,cash=15,mood=10},{energy=-8,mood=2},{'ø.^YrFÀFGä,îAKÇStïFı=ùAY ø.'},{'õr×LMLBë+~éeFı=ùOMiAu.'})},
{{'÷[HA W'},{cash=30,mood=-7},{'À&Áÿİà*dğFĞœTdWLİC.'}}}},d_cut={t={'÷ÿ'},x={'ßtC:PTSÄWçMLAÍSŞÒYi]FĞ˜AABUùòI[.'},
o={{{'Ğ Ì*H *VGÆAJ'},M(0,{energy=-15,skl=3},{sack=1,stress=15},{'õJtTH,^êGED~SDZWFĞ‘íNt]=+.'},{'õJAuFsNæI,^CY.'})},
{{'sÏæ^å=UÕOS]&H'},M(5,{raise=3,stress=4},{sack=1,stress=12},{'úCdeáGBUùF÷O@JAïR.'},{'ûı ÓEVGÉCépJü,CMXP.'})},
{{'Ğ£ÏCÅCŞRËé'},{bonus=250,sack=1},{'õuİ]J GGFúØeCÅqJ^ GCpôHö.'}}}},d_strike={t={'÷'},x={'Ğ›öÉJAK]LÆAIÿöeFÀEeKeHİùfGL ÈGF÷Å^Au.'},
o={{{'ìÏLÔ]&HŞğ'},M(5,{raise=10,fame=8,stress=8},{fine=50,stress=12,fame=5},{'şJAİùfGVÈGLÄU.'},{'şJ ÈGFĞ§öæÆÆKJ.'})},
{{'÷GHñğéjå'},{fine=20,mood=4},{'øhCGUFsÇJrKZÊVGDZIS@&@Ô[é.'}},{{'õNÎHeæ×ÌÊ'},{bonus=30,fame=-8,mood=-8},{'Ğ¦dBGL ÈFõCGW]AOGtS^J@Jd ÿ.'}}}},
d_invent={t={'ßPÌEZô*ù'},x={'øöÉèÛJVMKYHA×ÌA]ZRqFßEiïRe^æô*ùpCQ.'},
o={{{'ÃfG@Hz $25'},function(e,m)if e.cash<25 then a.err=c('ø $25.');return false end;e.cash=e.cash-25;if t(12)<=e.stats[4]then e.cash=e.cash+160;return c('Àf Õp]LñhÜCIËF$160,LA Ñ„éJCP~.')..' '..H.fx(e,{fame=5},m)end;return c('úMXWrVÑGèÛJA 1871ÔFĞ¢ä^æô*ù.')end},
{{'ú[H^å=R'},{raise=5,rec=1},{'õh&JO^@U ûïGKqGIüFşqGèY WÈ.'}},{{'ÀEG×Ì*HA]ZRq'},{energy=15,stress=-10},{'sÉ ÊNC]ÌËLPfp Jù.'}}}},
d_cat={t={'ı^ yRUù'},x={'Ğ£KNCoêLCÅ& *VGáGÉP[J.'},o={{{'õ'},{mood=12,stress=-8,cash=-2},{'úPÌÁê+,ÉIAOÕLPØetAË.'}},
{{'ß~ÙpKNö'},{mood=4,cash=-1},{'ßXILdW EFúèÁCôQy.'}},{{'Ğ˜ôUHeLİÏ'},{stress=1},{'úèLôÜUFøCI.'}}}},
d_wallet={t={'ıÍÁ^CM'},x={'õDÁ $24VÑ„GIÑ„ñÈL qFõÇD~SVEZS.'},o={{{'úÜRO q'},{fame=4,mood=10,cash=5},{'úÖYñMFÃÆÉÍ ÓLtS óA ÇÕ.'}},
{{'õ '},{cash=24,mood=-8,stress=5},{'Ğ“ğÁAÒ.'}}}},d_lot={t={'Ğ›ëËdQ'},x={'ßC[BhYíödQFûshU,CåRJüVS]&òİò.'},
o={{{'õ Â· $2'},function(e)e.cash=A(0,e.cash-2);local E=t(1000);local k=E<=2 and 1000 or E<=30 and 60 or E<=180 and 5 or 0;e.cash=e.cash+k;return k==0 and c('øÉIFıuCMXYVG *L +Y.')or k>=1000 and c('Ğ¢eåtYE! ıuCY.')or c('õ ')..a.dollars(k)..'.'end},
{{'Ğ› '},{satiety=15,mood=4},{'ÀEÉICI.'}}}},d_photo={t={'Ğ¤GIÑ„^BWÿ'},x={'ú^Ö@Qe MöLİoÆKHFıGMCGo $3,^ÆğÉÓiÜ.'},
o={{{'÷'},function(e,m)if a.Past then a.Past.add(c('Ğ¤GIÑ„^BWÿ.'))end;return H.fx(e,{cash=-3,mood=12},m)end,{'ìÉJiÁËFßPÌEÊK*VGOGiÙe ÿÁ×.'}},
{{'sÅqHVMCUÛöeKÇ'},{mood=5,stress=-3},{'õÄWçÆKJK@ùHCÕFĞœYOh.'}}}},d_noise={t={'÷hC ÇÌ'},x={'÷h×à@QjFĞ¢qHöDhö,BNZÍHîFÃIA×TAØ@H.'},
o={{{'sRåHLOS]&H'},M(5,{mood=6,stress=-8},{stress=8},{'şS]&Jr:PLIQV~[É^×ÌÊFĞ¢NÉCÕåQOChÅîÊ.'},{'ú qVGADIoe,LO@ ÕÛCdIT.'})},
{{'÷åHA &'},{mood=10,energy=-8},{'ıOTàLIArtFĞœOàe.'}}}},d_old={t={'Ğ¢Á '},x={'÷*ÇMÆÁCÕd=ÍCFßAE û@Ky~?üŞçåQwûĞœZäDQü.'},
o={{{'ş'},{energy=-8,mood=10,fame=2,satiety=12},{'Ğ¨Gá*FõCZJæU,tÛ ÿÁÄQZeàLAf.'}},{{'ÀEÏjÅ'},{mood=-5},{'÷ÕtÁj=àFõPDZÈÎ.'}}}},
d_class={t={'õRqåÉM'},x={'úTYUÈñIöeÄëjTS QFßèYÍUèMwûÀ&ÓV+Oiü.'},
o={{{'À Â· $6'},function(e,m)local E=t(3);return H.fx(e,{cash=-6,stress=-12,mood=E==1 and-2 or 14,rec=E==2 and 1 or nil},m)..' '..(E==1 and c('õC*J^å=UMéFìCMXJVG Gä.')or E==2 and c('ş]U ÀQE ÊNKqGLOUVGK@ C@H.')or c('şiIğé+Jio Ñ„ÈFú GäèÁ.'))end},
{{'ßHVGp'},{mood=-3,energy=5},{'À&YJ Ñ„GIÑ„öFßBGCyCGo *JMCALf.'}}}},})local be={[8]={'d_cow','d_hail'},[9]={'d_change','d_queue'},[12]={'d_night','d_hen'},[13]={'d_dunce','d_mother'},[14]={'d_case'},[15]={'d_rumor'},[11]={'d_penny'},
[19]={'d_rider','d_road'},[20]={'d_salt'},[21]={'d_wall'},[17]={'d_wire'},[18]={'d_wire'},[22]={'d_bug'},[10]={'d_sweep'},}for b=1,7 do be[b]={'d_press','d_plan'}end
local cq={'d_cut','d_strike','d_invent'}local bI={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class'}
U.STREET,U.TRADE,U.try=bI,be,M
local function cR(e,O)local o=a.Jobs and a.Jobs.current
if not e.alive or a.noEvents or not o or(o.weeksWorked or 0)<8 or a.Trip and a.Trip.away()or(a.EduLaw.prisonDays or 0)>0 then return end
local bP=a.Civic.econState(r.Cities()[o.cid])
local ah=({decline=25,stagnant=12,stable=5,boom=2})[bP.id]or 5
if(o.tier or 1)>=3 then ah=ah*0.6 end
if t(10000)>ah*10 then return end
local k=o.weeklyPay
local n=c('õuñIÏJw')..(o.employer or'')..c('Fì[JDh=Ë×ÁV')..a.dollars(k)..'.'
a.Jobs.quit();e.cash=e.cash+k;e.stress=L(100,(e.stress or 0)+10);U.off={o.cid,w()+(({decline=42,stagnant=28})[bP.id]or 14)}n=n..c(' Ğ¥EZïØAÔEZX,OM H G=~İØ×Ì*.')
a.log(c('Ğ '),n)if O and not O.stopReason then O.stopReason=n end
end
function U.shut(d)return U.off and U.off[1]==d and w()<U.off[2]and U.off[2]-w()or nil end
local function aX(e,O)cR(e,O)local d=r.S(a.hero)if not e.alive or w()<U.next or not d or(a.EduLaw.prisonDays or 0)>0 or H.q[1]or a.Trip and a.Trip.away()then return end
local o=a.Jobs and a.Jobs.current
local ab={}local function al(c3,k,cJ)for N,g in ipairs(c3 or{})do if(not U.seen[g]or w()-U.seen[g]>cJ)and(not U.fits or U.fits(g))then for N=1,k do ab[#ab+1]=g end end end end
if o then al(be[o.craftId or 3],5,400);if(o.weeksWorked or 0)>=8 then al(cq,1,900)end end
al(bI,1,900)local g=ab[1]and ab[t(#ab)]if g and H.push(g,{c=d})then U.seen[g]=w()end
U.next=w()+9+t(14)end
C.reg('days',{reset=function()U.next,U.seen,U.off=12,{},nil end,week_end=aX,extra=function()return{n=U.next,s=U.seen,o=U.off}end,setExtra=function(q)U.next,U.seen,U.off=q.n or 0,q.s or{},q.o end})
end
do
local a=C.V
local W,L,A,G,T,bf=C.math.fl,C.math.min,C.math.max,C.math.round,C.math.clamp,C.math.abs
local c=a.L
local r,Z,H,aj,cp=a.World,a.Hero,a.Scene,a.Jobs,a.Transit
local t=H.dice
local function I(y)return c(y[1],y[2])end
local function w()return a.elapsed or 0 end
local l={cur=nil,km=0,n=0,best=0}a.Runs=l
local ch={[32]='lorry',[33]='bus',[35]='train',[36]='train',[60]='plane'}local bF={[12]={'Ì=TACy,tE×W'},[15]={'*AÒJ *~VG ÊyÑ„ÆANo'},[17]={'WCodCQ'},[18]={'WCodA'},[24]={'Eó,LğOM@öKÇ^KÇí'},[6]={'IGAØOhO'},[14]={'@dI*KPÎêE'}}
local ci={call={'Ğ˜ ù'},lorry={'Ğ“'},bus={'ÀuÖt]=Ë'},train={'÷ ù'},plane={'ÀuÖt]=Ë'}}local aY={{''},{''},{''},{''},{''},{''},{''},{''}}
local aZ={{''},{''},{''},{''},{'Á'}}local ak={NAME=aZ,SLOW={1,1.1,1.15,1.3,1.2},ADD={0,4,6,8,11},FAST={1.4,2.3,2.7,2.9,3.8}}a.Sky=ak
function ak.make(aq)local au,a5,F={},0,1
for K=1,#aq do
if a5==0 then
local p,E,bc=a.heat(aq[K]),t(10),F
if E<=4 then F=1 elseif p<=-4 then F=E<=8 and 4 or E==9 and 5 or 3 elseif p<=2 then F=E<=7 and 5 or E<=9 and 4 or 3 else F=E<=8 and 2 or 3 end
if F==bc and F>1 then F=1 end
a5=(F==1 and 2 or 1)+t(3)end
au[K]=F;a5=a5-1
end
return au
end
function ak.ahead(by,K)local F,k=by[K]or 1,0
while by[K+k]==F do k=k+1 end
local bZ=by[K+k]return I(aZ[F])..c('VyGw')..A(1,k)..(bZ and c(',  ')..I(aZ[bZ])or c(',LtCÅSêù'))end
function ak.paint(F,c7,aD)
if F==1 or a.dry then return end
local g=0
for h=c7+14,aD-16,F==3 and 22 or 40 do
g=g+1
for q=14+g*23%46,466,F==3 and 116 or 58 do
if F==2 then a.line(q,h,q-6,h+13)elseif F==3 then a.line(q,h,L(474,q+70),h)elseif F==4 then a.line(q-4,h,q+4,h);a.line(q,h-4,q,h+4)else a.line(q-5,h+3,q,h-4);a.line(q,h-4,q+5,h+3);a.line(q+5,h+3,q-5,h+3)end
end
end
end
function l.mode()local o=aj.current;return o and(ch[o.roleId]or bF[o.craftId]and(o.tier or 1)>=2 and'call')end
function l.away()return l.cur~=nil and l.cur.at~=nil and r.S(a.hero)==l.cur.to end
function l.grade()return 1+L(3,W(l.n/6))end
local function cb(d,J)
local p,ab=r.Cities()[d],{}if J=='plane'then
local bE,aD=r.xy(p.cells[1])for bT,b in ipairs(r.Cities())do if bT~=d and not b.ghost and(b.air or b.class>=3)then
local cc,cd=r.xy(b.cells[1]);local z=A(bf(bE-cc),bf(aD-cd));local aq={}for g=0,z do aq[g+1]=1+G(bE+(cc-bE)*g/z)+G(aD+(cd-aD)*g/z)*a.cols end
if z>=4 then ab[#ab+1]={bT,z,aq}end
end end
else
local al,i,g,aP={},{},1,{}for N,b in ipairs(p.cells)do al[b]=0;aP[b]=0;i[#i+1]=b end
if p.stop and not al[p.stop]then al[p.stop]=0;aP[p.stop]=0;i[#i+1]=p.stop end
local b3={[d]=true}while g<=#i do
local K=i[g];g=g+1
local n=r.S(K)if n and not b3[n]and not r.Cities()[n].ghost and(J~='train'or r.Cities()[n].station)then
b3[n]=true
local aq,m={},K
while m and m~=0 do table.insert(aq,1,m);m=al[m]end
if#aq>=3 then ab[#ab+1]={n,#aq-1,aq}end
end
if aP[K]<60 then for z=1,6 do
local o=r.near(K,z)if o and not al[o]and(J=='train'and r.railed(K,o)or J~='train'and r.road(K,o))then al[o]=K;aP[o]=aP[K]+1;i[#i+1]=o end
end end
end
end
table.sort(ab,function(m,D)if m[2]~=D[2]then return m[2]<D[2]end;return m[1]<D[1]end)
return ab
end
l.ways=cb
local function cU(J)local ax=a.year>=1955;return J=='plane'and 0.14 or J=='train'and(ax and 0.3 or 0.42)or ax and 0.42 or 0.65 end
function l.offers()local o,J=aj.current,l.mode()if not J then return{}end
local aw=o.cid..':'..w()..':'..J..l.n
if l.day and l.day.k==aw then return l.day.l end
local af,au=cb(o.cid,J),{}local cH=J=='call'and 9 or({14,22,34,99})[l.grade()]*(J=='plane'and 2 or 1)while#af>2 and af[#af][2]>cH do af[#af]=nil end
for g=1,L(3,#af)do
local m,D=W((g-1)*#af/L(3,#af))+1,W(g*#af/L(3,#af))
local F=af[m+a.roll(o.cid*7+g,w()+l.n,D-m+1)-1]local Q=A(1,G(F[2]*cU(J)))au[g]={to=F[1],d=F[2],path=F[3],h=Q,pay=A(3,G(o.weeklyPay*((J=='call'and 0.06 or 0.1)+Q*0.016))),g=a.roll(o.cid+g,w()+5,#aY)}end
l.day={k=aw,l=au}return au
end
local function bb(b)local m,D=b.path,b.n
local al,b9=W((b.i-1)*(#m-1)/D)+1,W(b.i*(#m-1)/D)+1
local n={a=al,b=b9,hill=0,wood=0,water=0}for g=al+1,b9 do
local Q=m[g]if Q<=a.totalHex and Q>=1 then
if r.W(Q)then n.water=n.water+1 elseif r.T(Q)==3 then n.hill=n.hill+1 elseif r.B(Q)==1 then n.wood=n.wood+1 end
if g>1 and r.stream(m[g-1],Q)then n.river=true end
local p=r.S(Q);if p and g<#m and p~=b.h and p~=b.to and not r.Cities()[p].ghost then n.town=p end
end
end
n.night=(b.clock%24)>=21 or b.clock%24<5
return n
end
local function bD(b)if b.q then b.sky=b.sky or ak.make(b.path);b.wx=b.sky[b.i]or 1;return end
local Q=b.path[L(#b.path,W((b.i-0.5)*#b.path/b.n)+1)]local E=t(10)b.wx=E<=5 and 1 or a.heat(Q)<=0 and 4 or E<=8 and 2 or 3
if b.m=='plane'then b.wind={t(5)-3,t(5)-3,t(5)-3}end
end
local function bA(b)if not b.q then return end
b.sky=ak.make(b.path)local aA,aC=b.hrs*60/b.n,0
for K=1,b.n do aC=aC+aA*ak.SLOW[b.sky[K]]end
b.plan,b.t0,b.used=G(aC*0.94+4),b.clock,0
end
function l.spare(b)local aA,aC=b.hrs*60/b.n,0
for K=b.i,b.over and 0 or b.n do aC=aC+aA*ak.SLOW[b.sky[K]or 1]end
return G(b.plan-b.used-aC)end
local function a7(b,p)b.late=b.late+p;b.used=b.used+p;b.clock=b.clock+p/60 end
l.lose=a7
function l.start(v)local o,e=aj.current,a.person
if l.cur then return false end
if l.mode()=='call'and w()<(l.rest or 0)then a.err=c('øÉdQÄëKÜw')..l.rest-w()..'.';return false end
if r.S(a.hero)~=o.cid then a.err=c('Ğ ^à+QeAÔEZIÌ.');return false end
if e.energy<45 then a.err=c('Ã Ç=iØÆBMö:DT 45dER.');return false end
if(e.illness or 0)>0 or e.inj then a.err=c('õIÆÉRAuA q.');return false end
if o.lastShiftDay==w()or(a.hour or 8)>12 then a.err=c('÷SOTFĞ iÓiE.');return false end
return C.tx(function()local b={m=l.mode(),h=o.cid,to=v.to,path=v.path,d=v.d,hrs=v.h,pay=v.pay,g=v.g,n=#v.path-1,i=1,clock=a.hour,late=0,load=100,fuel=100,z=0,st=60,used=0}
local bV=b.m=='call'and T(G(v.d/2),2,4)or T(G(v.d/3),3,6)if b.m=='plane'then b.n=bV else b.q=L(1,bV/b.n)end
if b.m=='call'then l.rest=w()+10;b.todo=1 end
if b.m=='bus'then b.pax=8+t(14)elseif b.m=='plane'then b.pax=4+t(a.year<1950 and 8 or 40)end
l.cur=b;o.lastShiftDay=w();bA(b);bD(b);a.screen='run'return true
end)end
local aH={call={{{'ĞœRCÜWFß GdëCGoKhLOM@QVÒDZGÎH.'},{{'Ğ•HAEVÒPOMX'},{t=10,l=-8,m=5},{'øZGÎJFşhC Õ:PdDZNf.'}},{{'õ ÑŠ'},{t=45,z=5},{'úÑŠ^&@ GVGOÆDZ.'}}},
{{'Ğ£P~JùAu ÁğÁCWL íÅFıQe,AuCæ-GB*ö.'},{{'÷MXH q'},{t=15,f=4,m=12},{'Ğ¥WJFøuGÿLGèÄëÄu,L iäÆLIJ.'}},{{'À&+He'},{m=3},{'úSàJr,îBEKJ.'}}},
{{'ß×ôK@iMXÊ,LPAPÎCGEÎ,îC×Ëé^@Ué.'},{{'Ğ¢[VÒCG'},{t=5},{'÷GÆAÇ,LÆXã.'}},{{'÷EÙiBR'},{t=15,m=6},{'ÀR×MXtE,OSLBNö öÌ.'}}},
{{'sàùCêTİoOçÏFõêZG-GKo.'},{{'À'},{c=1,m=8},{'Ğ­Gd rFú ^C@L ÿÁDZ+,Aò~òãRç.'}},{{'ĞœØDQ'},{m=-3},{'ı+OÅqYğh.'}}},
},lorry={{{'Ğ£PÌàËÔWQÄWçCêFıXCÅ&^A ÇCLë.'},{{'õ '},{c=2,l=-6,m=8},{'ÃYÏjW~LKtYIéFıXOEÌ@Y^YÎö.'}},{{'À'},{},{'ıX ÿÁtSCGYA NMy.'}}},
{{'Ğ¢f WQ:ANÁM WÎYFşt HjÎKeH.'},{{'ÀëXH Ç'},{t=25,z=4},{'Ğ£ÉÍ *~VG^CYZS qXJBW.'}},{{'Ğ£ö'},{l=-18},{'øZJFõNU  ÊNj.'}}},
{{'õNhO]E ûĞ¢Áÿ üF÷*Ö Ñ„Á^CGñQQLÏOUVë .'},{{'À '},{t=-20,l=-8},{'÷qXJFĞ› WKNùé.'}},{{'Ğ§ëO]E,PGET'},{t=15,z=5},{'ÀEJOCÏQÇ,O WfBR.'}}},
{{'ÃW *~ ZÇôFĞ¥ yoODLOÁ.'},{{'À'},{t=35,z=6,f=4,m=8,k=1},{'õ]ÁpçJFÀöÉ ÊN +QZGä.'}},{{'s+JHLjÅ'},{m=-4},{'úOÛæöFşEäYÊ=TLJDQ,ÆT.'}}},
},bus={{{'ıPØTZoÄWçC GGF÷WCÅ&^Äu.'},{{'sÚ[H'},{t=8,l=8,m=5},{'şóFĞ¢×ÒJJ^Ar G.'}},{{'ÃÖHKN'},{l=-6},{'út^ChöÿFĞ¢iäDQ.'}}},
{{'ş]CL-XP+:PTKQ,KÇSKTFĞ£äKCW^BÏ.'},{{'ÀëÙPTSANÁ'},{l=8,z=2},{'Ğ¢NPPÑŠQPØTÈFĞ“EãAu.'}},{{'÷MXH ûh,DZïÊü'},{l=-12},{'úTŞÖ@JLpÖ@JtêÜT.'}}},
{{'Ğ–fÿÜ^pÜCfBWÓwEóHACÌV^åWrCu.'},{{'ıdJóÍd=Uù,ÆOjÇ'},{t=35,f=10,l=12,m=14},{'Ğ£JFĞœ=àM^@JOîNjÇ*,îOGBNhÛJ.'}},{{'Ğ˜MHAIåChBuE'},{t=12,l=4,z=6},{'ßÁeAQN+F÷MXVGèù G ä.'}}},
{{'Ğœ=à hQddQLdAEFûĞ¯æd,P+ +Qü.'},{{'şçÏLİhÙ'},{t=10,f=3,m=8},{'Ğ‘MDZ+YFÃG^~éY.'}},{{'÷[HKT'},{m=-3},{'şË^à SLIHAtéT.'}}},
},train={{{'ß q=êE@FĞ“Ú ÁDZh.'},{{'Ğ¢'},{t=12,z=3},{'õØJAKjQIFıE@tà*Y *JÕLiY.'}},{{'Ğ•ÿÁ ÚLBACGEË'},{l=-7,m=3},{'ıE@iY,PÒrFõASÜ-qGIZC.'}}},
{{'÷ÛÑ„pÖVOÄuBHC]ÌfFĞ¢yÑ„AdZÅo.'},{{'Ğ–'},{t=25},{'Ğ§ëK@ùHjÎjÅİÁARqËV~GESDZWA×U.'}},{{'sÏ^ qU'},{t=8,r=12,z=8},{'ÀEJF÷qWUC,OWO ÿÁÕ Ñ„Y.'}}},
{{'Ğ‘ qQe:L- qHSAS+KÅLp Uù.'},{{'úØTÙeLpJHjuW'},{t=22,z=4,k=1},{'Ğ¯UùLBI[dY:iİ]UMFøLd Gä.'}},{{'şÎHtC*ù'},{l=-20,r=5},{'şÎJ^ ÁêÁLÄRTCWç.'}}},
{{'ßBëZÛQBY~KM:AáGOZäU,Ppê=ù.'},{{'À&GÅÙ'},{t=6,m=12,f=3},{'ı=ùBë[J^ Ó,^êN.'}},{{'øOWäT'},{m=-6},{'Ğ–UñÁ^ChöÿLOÁ^XB~.'}}},
},plane={{{'Ğ›jGÄÎLpÛeF÷qMjuYOÁAU.'},{{'Ğ£Ù íLdë'},{t=15,z=6},{'ĞœGtÁ^ÄRTCWçLAJ]PIÿU.'}},{{'Ğ¢ÎHò H'},{r=10,fu=-8},{'÷qMiØY×ZÅGI.'}}},
{{'ÀuİoOMXHCN StFûõ G,CæITæÖÍüFıÖñE.'},{{'÷ÒYHæÇ'},{t=8,l=10,fu=-6,m=8},{'Ğ–+jYCMNHöFøZS,îèT.'}},{{'şNóH Õ'},{l=-3},{'újğæÖO.'}}},
{{'÷* ^ G äÉÊLVMQe,C Ê ZIU.'},{{'Ğ£ÏÉÍ'},{fu=-7,z=3},{'õó ÈÎFĞ˜JOMXWr.'}},{{'ÀE~ÙODé'},{r=8,t=-4},{'ÀEJFßCÊyPØYrP+ qùf.'}}},
{{'Ğ RBë[Á:O^+ãUpÖ@Q ÛVëÄuC G=~BÏù.'},{{'À&ÙLiH'},{t=-15,fu=-12,z=5},{'Ğ£JpKeHjÎtBÏù.'}},{{'Ğ˜ÏOèÌI'},{z=12,k=2},{'À&ÌÖC&J,É qJd=R].'}}},
},}l.EV=aH
l.EV=aH
local co={call={{'÷JA OPFì*ÿY WOLïU ĞœUR.'},{'Ğ“o=Ş@JeFĞ¢NPAu +öpIÜ.'},{'ıyCRWiæYÿFøuPÚCGE.'}},
lorry={{'ÀE~FÃuM GZÇR+,îKNo.'},{'Ğ¯ÛdY äVã óPÿY.'},{'ÃÜWVINÎWLOØôW ETFĞ“ÇCáÏÆñYf.'}},
bus={{'ıyCRWFÀuÖÉJK@HñQ.'},{'Ğ È GÅFĞ]rMC ùéİYArCW.'},{'Ğ GpÈFĞ–Yöÿ×[J ÈG.'}},
train={{'ıÁp@JFsJB~,OJ.'},{'Ğ @ÎWCùÕFõGEAS ÊN +QVGPAGE.'},{'õQM^BFÀJJğd&íÚ.'}},
plane={{'õ+ ÛFĞ§OeV Gä.'},{'Ğ›Á^æEFĞœ+C*Y äyLjåJç.'},{'Ğ‘*MFÀuÖCÇJr.'}},
}local function bo(b,aa)local e=a.person
b.late=b.late+(aa.t or 0);b.load=T(b.load+(aa.l or 0),0,100);b.z=b.z+(aa.z or 0);b.fuel=T(b.fuel+(aa.fu or 0),0,100)b.used=b.used+A(0,aa.t or 0);b.clock=b.clock+(aa.t or 0)/60
e.cash=e.cash+(aa.c or 0);e.mood=T((e.mood or 60)+(aa.m or 0),0,100)
if aa.f and a.Politics then a.Politics.addFame(b.h,aa.f)end
if aa.k then Z.gainCraft(e,aj.current and aj.current.craftId or 19,aa.k)end
if aa.r and t(100)<=aa.r then l.crash(b)end
end
function l.crash(b)local e=a.person
b.load=A(0,b.load-35);b.late=b.late+50;b.used=b.used+50
if t(100)<=(b.m=='plane'and 12 or 5)then
a.Body.die('crash',b.m=='plane'and c('shÜVGp×Rwûõ öFıI@ü.')or c('şÔE[PØ@WrÆTSFĞ“ÇtçJKÇ.'))
l.cur=nil;return
end
b.msg=(b.msg or'')..' '..(a.Body.hurt(e,({'ribs','arm','head','cut'})[t(4)],c('Ğ@&A q.'))or'')end
function l.risk(b,g)local n,o=bb(b),aj.current
local E
if b.m=='plane'then E=g==1 and 3+n.hill*5+(b.wx==3 and 10 or 0)or g==2 and(b.wx==1 and 4 or b.wx==4 and 20 or 12)or 4+(b.wx==2 and 5 or 0)
else
local b2=b.m=='train'and 0.5 or 1
E=5+n.hill*4+(n.river and 2 or 0)+(n.night and 5 or 0)+(ak.ADD[b.wx]+(b.wx==5 and(n.hill>0 or n.river)and 8 or 0))*b2
E=E*({0.35,1,1.4+(ak.FAST[b.wx]-1.4)*b2})[g]end
E=E*(1+A(0,b.z-40)/50)*(1.15-Z.craftLevel(a.person,o and o.craftId or 19)/160)
return T(G(E*(b.q or 1)),1,85)end
function l.here(b)if not b.q then return bb(b).town end
local Q=b.path[b.i];local p=Q and Q>=1 and Q<=a.totalHex and r.S(Q)return p and p~=b.h and p~=b.to and not r.Cities()[p].ghost and p or nil
end
function l.minutes(b,g)local aA=b.hrs*60/b.n
if b.q then return aA*({1.3,1,0.74})[g]*ak.SLOW[b.wx or 1]*(b.m=='train'and b.st<15 and 1.4 or 1)end
if b.m=='plane'then return G(aA*(1-b.wind[g]*0.1))end
return G(aA*({1.25,1,0.8})[g]*(b.m=='train'and b.st<15 and 1.4 or 1))end
function l.go(g)local b=l.cur
if not b or b.ev or b.fin then return false end
if b.broken then a.err=c('÷+åYOàUZÛÎ.');return false end
return C.tx(function()local n,e=bb(b),a.person
local i=b.q or 1;b.sp=g
local J,a9=l.minutes(b,g),l.risk(b,g)b.msg=nil
b.late=b.late+J-(b.q and b.hrs*60/b.n*1.04 or G(b.hrs*60/b.n*1.04));b.used=b.used+J;b.clock=b.clock+J/60
b.z=b.z+(b.m=='plane'and 5 or({6,7,10})[g]*i)+(n.night and 5*i or 0)if b.m=='plane'then b.fuel=b.fuel-G(86/b.n*(1-b.wind[g]*0.1)*(g==3 and 1.12 or 1))
elseif b.m=='train'and a.year<1956 then
b.st=b.st-({10,18,30})[g]*i-L(12,n.hill*5*i)if b.st<=0 then b.st=35;b.late=b.late+30;b.used=b.used+30;b.msg=c('Ài,ñØAØFsuOUÛJKyU.')end
else b.fuel=b.fuel-(b.q and 92/b.n*({0.8,0.95,1.15})[g]or G(80/b.n*({0.85,1,1.4})[g]))end
if b.fuel<=0 then
b.fuel=25
if b.m=='plane'then b.late=b.late+90;b.load=A(0,b.load-40);b.used=b.used+90;b.msg=c('Ğ‘ÈBRF÷J^ÉSVïKCGíéFĞ‘fèçJ^ Êy.')
else b.late=b.late+40;b.used=b.used+40;b.msg=c('Ğ‘fêàeF÷EjÎ JCòUREtKëULPIT.')end
end
if t(100)<=a9 then
local cW=t(3)if b.q and b.m~='train'and a.Fix and b.i<b.n and t(100)<=55 then a.Fix.breakdown(b)else
b.msg=(b.msg and b.msg..' 'or'')..I(co[b.m][cW])a7(b,12+t(18));b.load=A(0,b.load-5-t(14))if t(100)<=7 then l.crash(b)end
end
end
if not e.alive then return true end
if b.m=='bus'and n.town and not b.q then local k=t(9)-4;b.pax=T(b.pax+k,2,40)end
if b.q and b.m=='bus'and l.here(b)and b.stop~=b.i and not(b.i>1 and r.S(b.path[b.i+1])==r.S(b.path[b.i]))then
b.load=A(0,b.load-12);b.msg=(b.msg and b.msg..' 'or'')..c('úØTÕİJFĞ¢EZÓÊJÉÏL ÊN×M@öPáGğ.')
end
b.i=b.i+1
if b.i>b.n then
b.i=b.n;b.over=1
if b.m=='train'then b.fin={w=t(3),s=t(3),wx=b.wx}elseif b.m=='plane'then b.fin={w=t(4),g=1}else l.arrive()end
return true
end
bD(b)local p=b.q and l.here(b)if p and p~=b.seen then b.seen=p;b.msg=(b.msg and b.msg..' 'or'')..c('ìAÑŠJAÔE ')..r.title(r.Cities()[p])..(b.m=='train'and'.'or c('FĞ—Òr HpIM.'))end
if not b.broken and t(100)<=55*i then
local af=#aH[b.m];local s=t(af);if s==b.last then s=s%af+1 end
b.ev=s;b.last=s
end
return true
end)end
function l.halt()local b=l.cur
if not b or b.ev or b.fin then return false end
local p=b.q and l.here(b)if b.z<10 and not(p and b.m=='bus'and b.stop~=b.i)then a.err=c('ì ÿÁDZØJ,LÉÓÙ ÒrÆ~.');return false end
return C.tx(function()b.z=A(0,b.z-22);bo(b,{t=p and b.m=='bus'and 8 or 15})b.msg=c('sGJFøğUJVXãPU.')if p and b.m=='bus'and b.stop~=b.i then local au,bX=t(5),t(6);b.stop=b.i;b.pax=T(b.pax-au+bX,2,40);b.load=L(100,b.load+6);b.msg=c('úØTMFìJw')..au..c(', : ')..bX..'.'end
return true
end)end
function l.fill()local b=l.cur
if not l.here(b)then a.err=c('Ğ‘f H G=~AÔE[FşóÊtdJóÍS.');return false end
if b.fuel>92 then a.err=c('Ğ‘L *OW.');return false end
if a.person.cash<2 then a.err=c('ø $2.');return false end
return C.tx(function()a.person.cash=a.person.cash-2;b.fuel=100;bo(b,{t=8});b.msg=c('sËdFÃIÿİÁCÊWLCEVM *,ŞÕ[É.');return true end)
end
function l.onward()local b=l.cur
if not b or not b.q or b.ev or b.fin then return false end
local c6=b.wx
for N=1,80 do
if not l.go(b.sp or 2)then break end
if l.cur~=b or b.broken or b.at or b.ev or b.fin or b.over or b.msg or b.wx~=c6 or b.z>=60 or b.fuel<20 or b.m=='train'and a.year<1956 and b.st<25 or l.here(b)then break end
a.pause(1)end
return true
end
function l.answer(g)local b=l.cur
local s=b and b.ev and aH[b.m][b.ev]if not s then return false end
return C.tx(function()b.ev=nil;b.msg=I(s[g+1][3]);bo(b,s[g+1][2]);return true end)end
function l.brake(g)local b=l.cur;local B=b.fin
local ap=T(4-G((B.w+B.s+(B.wx>1 and 2 or 0))/2.4),1,3)return C.tx(function()b.fin=nil
if g==ap then b.load=L(100,b.load+6);b.msg=c('õØJKNAKNFşËŞ[ÄH.')elseif g<ap then a7(b,8);b.msg=c('ÃGÅJ×TLOJæBNEÎ^ YXiPRI.')
else b.load=A(0,b.load-22);b.msg=c('ÀEJBNE^K@AS+FĞ§Å[ËOJB~.');if g-ap>1 and t(12)==1 then l.crash(b)end end
if a.person.alive then l.arrive()end
return true
end)end
function l.land(g)local b=l.cur;local B=b.fin
return C.tx(function()if g==5 then
if b.fuel<12 then a.err=c('ßAGEæÇDZ@odf+.');return false end
b.fuel=b.fuel-10;b.late=b.late+8;B.w=t(4);return true
end
b.fin=nil
local b_=(g-B.w)%4
if b_==0 then b.load=L(100,b.load+8);b.msg=c('÷JİÏAQIV~VMAæqWFÀuÖ WJ.')elseif b_==2 then b.load=A(0,b.load-25);b.msg=c('õQN GMACÎFsW @ÏWVXÌIDZ@ÏW.');if t(100)<=5 then l.crash(b)end
else b.load=A(0,b.load-10);b.msg=c('Ğ‘~]AQNF÷J^PTêy,OG^KÇS,OGOçÿJrLCJ.')end
if a.person.alive then l.arrive()end
return true
end)end
function l.arrive()local b,o,e=l.cur,aj.current,a.person
local bj=b.back and b.h or b.to
local bs=A(1,G(b.used/60))if b.q and b.plan then b.late=G(b.used-b.plan)end
if o then o.leaveUntil=w()+W(bs/12)+6 end
e.energy=A(8,e.energy-G(b.z*0.7))
b.at=1;b.over=nil;b.used=0;b.late=G(b.late);b.load=G(b.load)if b.q and b.m~='train'then b.fuel=100;if not b.back then b.msg=(b.msg and b.msg..' 'or'')..c('ßêÜTpJJOËd.')end end
l.quiet=true
local X=cp.ride(bs,'ride',r.Cities()[bj].cells[1])l.quiet=nil
if not X or not e.alive then l.cur=nil;return end
l.km=l.km+b.d*10
if not b.back then
b.z=0;a.Items.syncHousing()a.screen='run'return
end
local ax,P=b.late+(b.out or 0),3
if ax>10 then P=P-1 end;if ax>45 then P=P-1 end;if ax>120 then P=P-1 end;if b.load<75 then P=P-1 end;if b.load<45 then P=P-1 end
if b.m=='call'then P=b.stars and A(0,b.stars-(P<2 and 1 or 0))or 0 end
P=A(0,P)local b0=G(b.pay*({0.2,0.6,1,1.35})[P+1])l.n=l.n+1;l.best=A(l.best,b.d*10)e.cash=e.cash+b0
local n=({c('Ğ ÉÍd~.'),c('şJ,L YT.'),c('Ğ¥ .'),c('Ğ òOî*.')})[P+1]
n=n..' '..(ax>5 and c('ú[UVéÎw')..ax or c('õ'))..'. '..I(ci[b.m])..': '..b.load..'%. '..c('Ğ  ')..a.dollars(b0)..'.'if o then
o.leaveUntil=0;o.shiftsDone=L(6,(o.shiftsDone or 0)+T(G(bs*2/8),1,4));o.lastShiftDay=w()
local ca=1+P;Z.gainCraft(e,o.craftId or 19,ca);n=n..' '..Z.craftName(o.craftId or 19)..' +'..ca..'.'end
if l.n%6==0 and l.n<=18 then n=n..c(' õtNJ qO[=Í.')end
a.log(c('Ğ '),r.title(r.Cities()[b.to])..'. '..n)
l.cur=nil;l.last=(b.msg and b.msg..' 'or'')..n
a.Items.syncHousing();a.screen='run'end
function l.home()local b,e=l.cur,a.person
if not b or not b.at then return false end
if e.energy<30 then a.err=c('÷+åYÉor:DT 30dER.');return false end
if(a.hour or 8)>16 then a.err=c('ßî ÆÉRFĞ£E.');return false end
return C.tx(function()local i={};for g=#b.path,1,-1 do i[#i+1]=b.path[g]end
b.path,b.back,b.at,b.i,b.clock,b.fuel,b.z,b.st,b.msg,b.ev,b.seen,b.stop=i,1,nil,1,a.hour,100,0,60,nil,nil,nil,nil
b.out=b.q and A(0,b.late)or nil;bA(b)if b.pax then b.pax=5+t(16)end
bD(b);a.screen='run'return true
end)end
function l.locked()return l.cur~=nil and not l.cur.at end
local function c0(b)local cT=a.oy;a.oy=0
local bK=b.at and#b.path or L(#b.path,W((b.i-(b.over and 0 or 1))*(#b.path-1)/b.n)+1)
local b1=r.travel(b.path,bK,b.m=='plane')local q,h=b1(b.path[bK])if b.m=='plane'then
local aW,y=b1(b.path[#b.path]);local z=A(1,((aW-q)^2+(y-h)^2)^0.5)for g=34,L(z,420),22 do local m,D=q+(aW-q)*g/z,h+(y-h)*g/z;local s,B=m+(aW-q)*12/z,D+(y-h)*12/z
if m>2 and m<478 and s>2 and s<478 and D>90 and D<425 then for i=-1,1 do a.line(m,D+i,s,B+i)end end end
end
if b.wx and not b.at then ak.paint(b.q and b.wx or b.wx,86,428)end
a.cut(q-30,h-21,60,36);a.box(q-30,h-21,60,36);a.box(q-29,h-20,58,34);a.pic(b.m,q,h-3)a.cut(0,0,480,84);a.cut(0,428,480,372);a.ink(0,428,480,3)a.oy=cT
end
local function bp(q,h,bt,y)
a.text(q,h,bt,150,15);a.box(q+136,h+2,84,12);if y>0 then a.ink(q+138,h+4,W(80*L(100,y)/100),8)end
end
local function bM(b)local Q=W(b.clock)%24;local J=W(b.clock*60)%60;return(Q<10 and'0'or'')..Q..':'..(J<10 and'0'or'')..J end
local cm={{'Ğ¢'},{'ú'},{'Ğ‘'}}
local cf={{'ø'},{'õ '},{'ø '}}local ck={{' '},{' '},{' ö'},{' '}}local function bk()local b,o=l.cur,aj.current
if not b then
local J=l.mode()if not J then a.screen='jobs';return end
a.header(J=='call'and c('õ  ö')or c('Ğ '),c('ÓiEz q ')..l.n..c(',  ')..l.km)local h=80
if l.last then h=a.wrap(l.last,h,444,24,7)+12 end
local ab=l.offers()if#ab==0 then a.wrap(J=='plane'and c('şÇ ÑEEÅOMDQ.')or c('úö[ÆÕ[ H:DPÔEÆCXCáÏ.'),h,444,26)end
for g,v in ipairs(ab)do
a.card(8,h,464,96,function()l.last=nil;l.start(v)end)a.bold(18,h+8,r.title(r.Cities()[v.to]),290,22);a.bold(330,h+8,a.dollars(v.pay),110,22)a.text(18,h+40,v.d*10 ..c('æzAPÎCGEÎÄu ')..v.h,430,18)
a.text(18,h+66,J=='call'and I(bF[o.craftId])or J=='lorry'and c(': ')..I(aY[v.g])or J=='train'and c('uÈñØ')or J=='bus'and c('PØTMéOtE')or c('uÖLO*'),430,17)
a.text(446,h+34,'â€º',20,24)h=h+104
end
if h<560 then a.wrap(J=='call'and c('şEÉAhÁÊCé,^jRKYQC]ÁKW ÇMéFìd@Q×AKeHKÜ,ŞÆSpôoLBY*,LCY@.')or c('õ qÉAhÁÊCé:C~EH,OS[Vö^tEFõÄÔEZÅTpNóHeLOHFÃ qBYCN óW@.'),h+8,444,22,4)end
a.bottom(a.go('jobs'))return
end
if not b.at and not b.ev and not b.fin and a.Rules.gate('run')then return end
local bj=b.back and b.h or b.to
c0(b)a.header(r.title(r.Cities()[b.back and b.to or b.h])..' - '..r.title(r.Cities()[bj]),b.at and c('')or bM(b)..' Â· '..I(aZ[b.wx])..c('zPØWræ ')..b.d*10-W(b.d*10*(b.i-1)/b.n))
if b.at then
a.wrap((b.msg and b.msg..' 'or'')..c('ìAÔEZ')..r.title(r.Cities()[b.to])..(b.late>5 and c(',P[UZéÎw')..b.late or c(', '))..'. '..c('øyPYfFĞœTOH,^çRÙ +~LANÎHeA ÊãUBÏKÜ.'),422,444,20,7)
if b.todo and a.Hands then a.btn(8,548,464,60,c('õHepKW'),function()if a.person.energy<15 then a.err=c('÷+åYBNhUÊ:DT 15dER.')else C.tx(function()return a.Hands.start()end)end end)end
a.btn(8,616,228,62,c('ú '),b.todo and function()a.confirm(c('Ğ£H,ÆArpKW?'),c('õu [JFÃ *~ÉOÏDZXY.'),l.home,c('Ğ£'))end or l.home)
a.btn(244,616,228,62,c('úÅqHÔE'),function()a.open('place',1)end)a.bottom(function()a.open('place',1)end)return
end
if b.q then
local k,bO=l.spare(b),b.t0+b.plan/60
a.text(16,418,c('÷ ')..bM({clock=bO})..(bO>=24 and c(' ')or'')..(k>=0 and c('zpujw')or c('zDZ@Qw'))..bf(k),300,17)
else a.text(16,418,b.late>5 and c('ú@QVéw')..G(b.late)or b.late<-5 and c('Ğ Í^jw')..-G(b.late)or c('s×Uö'),220,17)end
if b.pax then a.text(b.q and 324 or 246,418,c('õCWÜw')..b.pax,b.q and 142 or 220,17)elseif b.m=='lorry'then a.text(324,418,I(aY[b.back and b.g%#aY+1 or b.g]),142,17)end
local bz=b.m=='train'and a.year<1956
bp(16,440,b.m=='lorry'and c('Ğ“ ù')or b.m=='train'and c('À')or c('ş'),b.load)bp(246,440,bz and c('À')or c('Ğ¢'),bz and b.st or b.fuel)
bp(16,460,c('Ğ£ØWH'),b.z)a.line(14,482,466,482)local h=488
if b.msg and not b.fin then h=a.wrap(b.msg,h,444,19,3)+4 end
if b.broken and a.Fix then return a.Fix.panel(b,h,'run')end
if b.ev then
local s=aH[b.m][b.ev]h=a.wrap(I(s[1]),h,444,22,4)+8
for g=1,2 do a.btn(8,652+(g-1)*62,464,58,I(s[g+1][1]),function()l.answer(g)end)end
return
end
if b.fin then
local B=b.fin
if b.m=='train'then
h=a.wrap(c('õNhBNEF÷Ø ')..I(({{'Á'},{''},{'Á'}})[B.w])..c(',  ')..I(({{''},{''},{''}})[B.s])..c(',  ')..(B.wx>1 and c('')or c(''))..c('FĞ§d=ÍAL ÓLÄjqVÊ×ZGÅ.'),h,444,24,5)+10
for g,k in ipairs({{'Ğ£CÛÑ„I,L[yM'},{'Ğ£AÚMÈ'},{'Ğ£CÅSBNE+'}})do a.btn(8,594+(g-1)*60,464,56,I(k),function()l.brake(g)end)end
else
h=a.wrap(c('õUOWFõQNKQ ')..I(ck[B.w])..c('F÷eİÏAQIF÷ò~CGEËPKQV[Lî.'),h,444,24,4)+10
h=586
for g,k in ipairs({{'ø^CN'},{'ø '},{'ø ö'},{'ø '}})do a.btn(8+(g-1)%2*236,h+W((g-1)/2)*62,228,56,I(k),function()l.land(g)end)end
a.btn(8,h+124,464,54,c('õGEæÇz GJ] -10'),function()l.land(5)end)
end
return
end
local n=bb(b)local m={}if n.hill>0 then m[#m+1]=c('')end
if n.wood>0 then m[#m+1]=c('')end
if n.water>0 then m[#m+1]=c('')end
if n.river and b.m~='plane'then m[#m+1]=c('')end
if n.night then m[#m+1]=c('')end
if n.town and n.town~=l.here(b)then m[#m+1]=c(' ')..r.title(r.Cities()[n.town])end
if b.q then h=a.wrap(c('sS[w')..ak.ahead(b.sky,b.i)..'.',h,410,21,2)end
if h<570 then h=a.wrap(c('õ: ')..(m[1]and table.concat(m,', ')or c('E+tEí'))..'.',h,410,21,1)+4 end
h=606
for g=1,3 do
local q=8+(g-1)*156
a.card(q,h,152,96,function()l.go(g)end)a.bold(q+4,h+8,I((b.m=='plane'and cf or cm)[g]),144,20,true)a.text(q+4,h+38,b.m=='plane'and(b.wind[g]>0 and c('QNACÎ ')..b.wind[g]or b.wind[g]<0 and c('QNA W ')..-b.wind[g]or c(''))or A(1,G(l.minutes(b,g)))..c(' '),144,16,true)
a.text(q+4,h+66,c(' ')..l.risk(b,g)..'%',144,17,true)end
h=h+104
local F=b.q and 152 or 228
a.btn(8,h,F,56,c('úØTM'),l.halt)if bz then a.btn(b.q and 164 or 244,h,F,56,c('Ğ£'),function()C.tx(function()b.st=b.st+26;b.z=b.z+4*(b.q or 1);if b.st>100 then b.st=70;a7(b,10);b.load=A(0,b.load-6);b.msg=c('÷@WæY:BiÁAÆÌ,BuÖ qJVGèJ.')end;return true end)end)
elseif b.m~='plane'then a.btn(b.q and 164 or 244,h,F,56,l.here(b)and c('ÃIMz $2')or c('Ğ—'),l.fill)end
if b.q then a.btn(320,h,152,56,c('ş '),l.onward)end
a.Rules.mark('run',440,566)end
a.Rules.add('run',{'Ğ '},
{'şçRjÎtÔE[ ùWLæCEÕFìAhÁZMöæQÕò.'},{'ßòÚæQÉNoZÓFsS[A+ANÁ:A ÎöOW^SÊ,AÔWÁL ÛCÊV*CMêåQeò+]FûÃuüOM@QVQZJæCEÕPË ÓÚFûúØTMüCUÛQiØWH,AÔEZHpIMVGjfQBuEF÷WÛJrwàUÊCéLJBYoZÛRN.'},
{'ÀY*pôoŞCEMLŞ GS,Aò~AÒtçJFú[U^K@ÄuCÑŠ[QOÏğÁ.'})C.reg('runs',{reset=function()l.cur,l.km,l.n,l.best,l.last,l.day,l.rest=nil,0,0,0,nil,nil,0 end,
extra=function()return{c=l.cur,km=l.km,n=l.n,b=l.best,r=l.rest}end,setExtra=function(q)l.cur,l.km,l.n,l.best,l.rest=q.c,q.km or 0,q.n or 0,q.b or 0,q.r or 0;local b=l.cur;if b and b.q and not b.plan then b.late=0;b.sky=nil;bA(b);b.i=1 end end,day_step=function()local b=l.cur;if b and b.at and(not aj.current or aj.current.cid~=b.h or aj.current.leaveUntil and w()>aj.current.leaveUntil)then l.cur=nil;a.Items.onHexEnter(a.hero)end end,
deal_cards=function(ac)if l.cur then ac[#ac+1]={c('Ğ :ANÎHeAÔE ')..r.title(r.Cities()[l.cur.h]),a.go('run')}elseif l.mode()and r.S(a.hero)==aj.current.cid then if l.mode()~='call'then ac[#ac+1]={c('ìÏA q'),a.go('run')}elseif w()>=(l.rest or 0)and#l.offers()>0 then ac[#ac+1]={c('õu ACy'),a.go('run')}end end
end,screens={run=bk},})
end
