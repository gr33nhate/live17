local A=L17
do
local a=A.V
local W,M,D,I,U=A.math.fl,A.math.min,A.math.max,A.math.round,A.math.clamp
local b,aT=a.L,a.roll
local p,aj,cJ,X,G,y=a.World,a.Civic,a.Know,a.Hero,a.Scene,a.Politics
local v=G.dice
local function E(z)return b(z[1],z[2])end
local function x()return a.elapsed or 0 end
local i={budget={},camp=nil,susp=0,took=0,terms=0,next=0,meet=-99,grant=-99,debt=0,away=0}a.Mayor=i
local aB={{'care',{'Ğ‘ø'},0.24,{3,22},3,'care'},{'edu',{'Ğ¨  '},0.20,{1,2},2,nil},
{'safe',{'tJø,QÆ'},0.18,{4,11},2,'safe'},{'clean',{'ö[LjÃM'},0.16,{16,17,18},2,'clean'},{'road',{'ş'},0.10,nil,1,'road'},{'social',{'tLéõ'},0.12,{23},3,nil},
}i.LINES=aB
function i.level(e,aq)local C=i.budget[e];return C and C[aq]or 100 end
local function a1(t,O)if not O[4]or O[1]=='social'then return true end
for N,g in ipairs(O[4])do local R=t.services[g];if R and R.count>0 then return true end end
return false
end
function i.cost(e,O,ac)local t=p.Cities()[e]if not a1(t,O)then return 0 end
local ad,j=0,0
for N,g in ipairs(O[4]or{})do if t.services[g]then j=j+1;ad=ad+a.Works.loss(e,g)end end
return I(y.potential(e)*0.92*O[3]*(ac or i.level(e,O[1]))/100*(j>0 and 1-0.8*ad/j or 1))
end
function i.spending(e)local j=0;for N,O in ipairs(aB)do j=j+i.cost(e,O)end;return j+(i.debt>0 and y.mayorCid==e and 24 or 0)end
function i.change(e,aq,w)if y.mayorCid~=e then return false end
local bN=i.level(e,aq)local ac=U(bN+w,0,150)
if ac==bN then return false end
return A.tx(function()i.budget[e]=i.budget[e]or{}i.budget[e][aq]=ac~=100 and ac or nil
if w<0 then y.changeApproval(e,-2)end
aj.refresh();a.Town.touch()if ac==0 then a.log(b('ĞœÑ'),b('Ğ¤=E@UR×TzTs')..aq..'.')end
return true
end)end
function i.mood(e)local j,t=0,p.Cities()[e]for N,O in ipairs(aB)do
if a1(t,O)then j=j+O[5]*(i.level(e,O[1])-100)/100
elseif O[1]=='care'or O[1]=='edu'then j=j-0.5 end
end
return j+a.Works.mood(e)end
local function ca(t,w)
local C=i.budget[t.id or 0]if not C or t.ghost then return end
for N,O in ipairs(aB)do
local ac=C[O[1]]if ac then
local B=O[6]if B then w[B]=U((w[B]or 5)+I((ac-100)/25*(B=='care'and 0.9 or 0.7)),0,10)end
if ac<50 and O[4]then for N,g in ipairs(O[4])do local R=t.services[g];if R then aj.setOpen(t,g,ac==0 and 0 or math.ceil(R.open/2))end end end
end
end
end
function i.deposit(e)return 50+(p.Cities()[e].class or 1)*35 end
function i.checks(e)local d=a.person
local a5=a.Past and a.Past.hero(d)or 0
local ax=a5>0 and 35 or 45
local cb=not(d.traits and d.traits.record)or x()-(a.Past and a.Past.freed or 0)>=1095
return{{b('o× Y'),(d.edu or 1)>=2},{b(' ')..y.getFame(e)..b('  ')..ax,y.getFame(e)>=ax},{b('S[B&')..(a5>0 and b(' (EõAÆÇDT)')or''),a5>0 or(d.weeksExp or 0)>=26 or a.Biz and#a.Biz.firms>0},
{b('ëÁoAßHÌEÍ'),d.housing~='none'and d.homeCid==e},{b('OBêiNpQfUV3Ì['),cb},{b('OK~ABÍ'),not(a.EduLaw and a.EduLaw.legalCase)},
{b(' ')..a.dollars(i.deposit(e)),d.cash>=i.deposit(e)},}end
function i.nominate(e)for N,c in ipairs(i.checks(e))do if not c[2]then return false,b('ùÊÚTjXs')..c[1]..'.'end end
if y.mayorCid>0 then return false,b('ö  Ñ.')end
if x()-y.lastRunDay<182 then return false,b('÷fõÑ‰ÊÃÏÉPæ ')..(182-x()+y.lastRunDay)..b(' .')end
return A.tx(function()local d=a.person
d.cash=d.cash-i.deposit(e)y.lastRunDay=x()i.camp={cid=e,day=x()+28,pts=0,deb=x()+12}
a.log(b('ö'),b('î Mê[AÈÑÏGñX@UVPæ 4DfJ,BPU ')..aj.mayor(p.Cities()[e])..'.')return true
end)end
G.ext.appr=function(N,z)local c=y.mayorCid;if c>0 then y.changeApproval(c,z);return b('úÕrUV')..(z>0 and'+'or'')..z..'%.'end end
G.ext.treas=function(N,z)local c=y.mayorCid;if c>0 then y.ensureCityGov(c);y.treasury[c]=y.treasury[c]+z;return b('ı ')..(z>0 and'+$'or'-$')..math.abs(z)..'.'end end
G.ext.susp=function(N,z)i.susp=U(i.susp+z,0,100);return z>0 and b('úßH ij=F.')or nil end
G.ext.votes=function(N,z)if i.camp then i.camp.pts=i.camp.pts+z;return b('Ğ“ ')..(z>0 and'+'or'')..z..'.'end end
G.add({debate={t={'ş'},x={'ÿQX,ACP] AZ*Ñ‰øG÷PUjOhLÌ]+sûĞÉHÊ,BNeT,BÍ~JKÌE[?ü ÿQ]IŞ@OhçA.'},
o={{{'ä@F øÑ„Ï'},function(d,l)local V=v(12)<=d.stats[4];return G.fx(d,{votes=V and 8 or-3,stress=5},l)..(V and b(' öZ*Ñ‰øÜXëJBø.')or b(' ä rF øÑ„VH-H Ù.'))end},
{{'À'},function(d,l)local V=v(12)<=d.stats[5];return G.fx(d,{votes=V and 9 or-4},l)..(V and b(' ÷hKèBPUGtHQz.')or b(' Ğ¨ØQğJd@*T.'))end},
{{'À+UF B&E'},{votes=4,fame=-3,stress=8},{'úéUAAÜOGÿR×hw]eRÃá.'}},{{'Ğ yMZFRAÚ'},function(d,l)local T=a.Past and a.Past.hero(d)or 0;return G.fx(d,{votes=T>0 and 11 or d.vet and-5 or-6},l)..(T>0 and b(' ÿ .')or d.vet and b(' úİITAÚBFDVÔ.')or b(' ÷EJWÍÊBëJGîXÇXY.'))end}}},
m_bribe={t={'ı'},x={'tŞ @JALR=Lp@O^BHVYPGöDÁ $120LBO^ iN,AìHE iNBHË MK@.'},
o={{{'ö'},{cash=120,susp=28,treas=-70},{'ĞœNQNEGúêGäPT.'}},{{'öPÙFéBO'},{appr=7,stress=4},{'tŞBMZWHßHdJ Ñ„HIÑ„G÷OJpJ.'}},{{'ú[FA MÙ'},{treas=120,appr=3,susp=4},{'Ğ‘ïPwSLMWMßH^@FGä@ ûEàí'}}}},
m_nurse={t={'Ğ‘ '},x={'ĞœfÁNÏéJQR=dæç+M,B PiáGĞ­H èWàç+GÀEhéØLòó H~.'},
o={{{'şF $60L MÆ'},{treas=-60,appr=8},{'öR×J PiGĞ§dÜJÆ.'}},{{'tÑ‰FçAåÚ'},{appr=-3,stress=4},{'úUpJAÒRÑ‰UG÷KH.'}},{{'Ğ£]JFpŞÑ‰ø'},{appr=-12,treas=15},{'Ğ§PæDfõAd*UøÇYdXK~FjY.'}}}},
m_smoke={t={'Ğ§Á '},x={'Ğ‘*Áj ÿrBOBPGÿ]KÁ rF^XSLQXÙKÛGşrHjèBËAéÁTLBi+^Éy.'},
o={{{'ÿ×ÎB&Î Ñ„*Ï'},{appr=9,treas=-30},{'÷ÚQzGşrH Hè.'}},{{'öFBp][ $80A MÙ'},{treas=80,appr=-5},{'Ğ¢PßH^@Oh ûÑYXàÅBÃí'}},{{'ıÎAÈX'},{treas=-12,appr=-1,mood=4},{'ĞœXìŞXudNrWàK.'}}}},
m_dogs={t={'÷ '},x={'÷&pğ~ ÏTGtX=ÌE[ rO ÁjIF,KÄïQX=ìËLK~AL=.'},
o={{{'tNEÎéõq $40 MÆ'},{treas=-40,appr=6},{'şrHE^=ŞJ eÑ‰ÙWYHIQUAQL=.'}},{{'ô[FQK]I'},{appr=4,energy=-8},{'úÙÊAJBGöreTGú= &ÇBŞ&O.'}},{{'ùàSÇK~F'},{appr=-4},{'öB& oPANrãOAyjÈÑ+ MÓTS.'}}}},
m_press={t={'Ğ–'},x={'ĞœXÕ rÁBI@O,BY*YBHòó Ñ„&LQàRQÔ^AÒS oNGıI[^SH.'},
o={{{'tMZFABO'},function(d,l)return G.fx(d,i.susp>20 and{appr=-10,susp=12}or{appr=8},l)..(i.susp>20 and b(' ú^ÁAD JÚ.')or b(' ÷&FÊ~BØTLÉNTGöQPJ.'))end},{{'ö'},{appr=-6,stress=4},{'äZI Ñ„&d^CP]QX.'}},{{'ÀfXÎ wTF'},{susp=8,treas=-15},{'úB~hGĞ˜B&CFpOT è.'}}}},
m_evict={t={'ş^BT'},x={'tòõjJø^ÕBÚNwWVëÁB&ÄB IõGÀEQWIHjVrOh.'},
o={{{'ÀENjJøARÔ'},{treas=-35,appr=8},{'Ğ£JøÊ~ç+@LBÛçI@AÌEÍ.'}},{{'ÀPåJF Á ÒWàdX'},{treas=-20,appr=4},{'Ğ“I ~^CPfÚBe.'}},{{'÷'},{appr=-10,treas=20},{'Ğ£JøCÛGtÇQà-H ÔdNE.'}}}},
m_party={t={'÷HJÆÌF'},x={'ĞœUNpfO^ÉyGñ],R rOWYKFKeGĞ•Ñ‰ÁÌ],R õË ÏØLDVõË rŞ.'},
o={{{'tæÖ^ rØ'},{treas=90,energy=-10,mood=8},{'úQÛdÖTLdBãNJGşeéJACUø.'}},{{'tMZFd*UøL '},{treas=50,appr=6},{'úÉNTjA GĞ­HQiX.'}},{{'ÀIL rŞ'},{treas=-20,appr=2},{'úBBÜÏá ~ZáGöTWHR.'}}}},
})local aC={'m_bribe','m_nurse','m_smoke','m_dogs','m_press','m_evict','m_party'}function i.fall(ar)i.camp=nil
if y.mayorCid<=0 then return end
y.mayorCid=0;y.lastRunDay=x()a.person.jobTitle=nil
y.lastActionMsg=ar
i.susp,i.took,i.terms,i.debt=0,0,0,0
a.log(b('ú'),ar)end
function i.onCase(bw,ce)if i.camp then
i.camp=nil
a.log(b('ö'),b('öyBğJBÊÃEL-ZjSXTSK~.'))end
local e=y.mayorCid
if e<=0 then return end
y.changeApproval(e,-25)a.log(b('÷'),b('Ğ“O:^ÈÑIpJKXW')..a.lower(bw)..b('GúÕrUV-25%.'))if ce>=21 or y.approval[e]<35 then i.fall(b('÷OBğAyBwTNwB[s')..a.lower(bw)..'.')end
end
function i.reelect(d,e)local N,N,aN=y.ensureCityGov(e)local ad=U(I(aN*0.82+8-i.susp/4)+v(9)-5,5,92)i.terms=i.terms+1
if i.terms>=3 then i.fall(b('Ğ¢+BEMQZê:QpYÙd*ÒÇ*GñEd~S[+Ay.'));return end
if ad>=51 then
y.termWeeksLeft=52
a.log(b('ö'),b('öyCPIJs')..ad..'%.')if a.Past then a.Past.add(b('ÀPIUVÑEs')..ad..'%.')end
else i.fall(b('÷ERYe,ÊÃÏİIÆs')..ad..'%.')end
end
local function aE(d,L)local c=i.camp
if not c then return end
if x()>=c.deb and not c.done and p.S(a.hero)==c.cid then c.done=1;G.push('debate',{c=c.cid})end
if x()>=c.day then
i.camp=nil
y.campPts=c.pts
if p.S(a.hero)~=c.cid then y.lastActionMsg=b('öyDVXAÌEÍAKeÊÃE:AyÇLIJ.');a.log(b('ö'),y.lastActionMsg)
else y.runForMayor(c.cid,true)end
y.campPts=nil
if L then L.stopReason=y.lastActionMsg end
end
end
function i.week(d,e,L)local j=i.mood(e)if y.approval[e]>65 then j=j-1 end
if p.S(a.hero)~=e then i.away=i.away+1;if i.away>=2 then j=j-4 end else i.away=0 end
if i.debt>0 then i.debt=D(0,i.debt-21)end
i.susp=D(0,i.susp-1)if i.susp>8 and v(100)<=i.susp/4 then
a.EduLaw.openCase(e,b('ö'),120+i.took*2,45,7)if L then L.stopReason=b('Ğ ^~BfAHGä=eB.')end
i.susp=0
return 0
end
if x()>=i.next and p.S(a.hero)==e and y.mayorCid==e then
local g=aC[v(#aC)]if g~=i.last and G.push(g,{c=e})then i.last=g;i.next=x()+12+v(12)end
end
return j
end
local function ch()local e=y.mayorCid
local d=a.person
if e<=0 or p.S(a.hero)~=e then a.screen='politics';return end
local t=p.Cities()[e]local cI,aK,aN=y.ensureCityGov(e)local cC,cF,aR=y.cityBudgetNumbers(e)local function J(ao)return function()local V,F=ao();if not V then a.err=F or b('÷yÇ*.')end end end
a.header(b('ĞœÑ: ')..p.title(t),b(' ')..a.dollars(aK)..(aR>=0 and' +'or' ')..aR..b('/fqRÕrUV')..aN..'%')a.tabs({b('Ğ‘õ'),b('÷'),b('ş'),b('Ğ“')})
if a.filter==1 then
local h=206
for N,O in ipairs(aB)do
local ac,ck=i.level(e,O[1]),a1(t,O)a.bold(14,h+4,E(O[2]),226,19)if ck then
for g=1,6 do local q=14+(g-1)*26;if ac>=g*25 then a.ink(q,h+33,22,12)else a.box(q,h+33,22,12)end end
a.text(176,h+29,ac..'%',64,18)
a.bold(240,h+16,'$'..i.cost(e,O),74,20,true)a.btn(318,h+4,74,48,'-',J(function()return i.change(e,O[1],-25)end))a.btn(398,h+4,74,48,'+',J(function()return i.change(e,O[1],25)end))else
a.text(14,h+30,b('ÌEÍDOWõê æçBf'),296,16)
a.btn(318,h+4,154,48,b('tNEÎ'),function()a.filter=2 end)end
a.line(14,h+57,466,h+57)h=h+61
end
a.bold(14,h+12,b('ù ')..cI..'%',226,20)a.btn(244,h+4,110,48,'-2%',J(function()return y.adjustTax(e,-2)end))a.btn(362,h+4,110,48,'+2%',J(function()return y.adjustTax(e,2)end))
h=h+60
a.text(14,h,b(' $')..cC..b('qÓÔ $')..cF..b(' Â·  ')..(aR>=0 and'+'or'')..aR..b('  õ'),452,18)local ba=i.mood(e)a.wrap(b('äNEUÜdõOs')..(ba==0 and'0'or(ba>0 and'+'or'')..string.format('%.1f',ba))..b('%ADfõGùV50%QX=jrÍUpÏ@Oh,é 0%pÏ@õhA.'),h+26,444,22,3)
elseif a.filter==2 then
local h=206
local _,l,C=a.Town.menu(e,0,7,606)local bI=a.Town.site(e)for n=l,C do
local F=_[n]local k=F[1]local R=type(k)=='number'and(t.services[k]or t.business[k])local aO,aV=0,nil
for N,s in pairs(a.Town.own[e]or{})do if s.k=='m'and s.s==tostring(k)then if s.w then aV=M(aV or 99,s.w)else aO=aO+1 end end end
local bA=k=='park'and aO+((t.class or 1)>=2 and not(a.Works.gone[e]or{})['park:1']and 1 or 0)or D(R and R.open or 0,aO)a.bold(14,h+3,E(F[2]),300,19)a.text(14,h+28,(aV and(b('NEËh,Df*s')..aV)or(bA>0 and b(': ')..bA or b('')))..' Â· '..E(F[5]),316,16)
local aQ=bI and a.Works.plan(e,bI,'build',tostring(k),'city')a.btn(336,h+2,136,48,aQ and a.dollars(a.Works.usual(e,aQ))or b(' '),function()if aQ then a.Works.tender(aQ)else a.err=b('÷]ÃT JAÌEÍÇR×XusH-H^ÕBÚN.')end
end)a.line(14,h+53,466,h+53)h=h+56
end
a.btn(8,664,228,56,b('À~:BTWri'),function()a.Town.show(e)end)a.btn(244,664,228,56,b('ö '),function()a.Town.cid=e;a.open('town_sum',2)end)elseif a.filter==3 then
a.bar(212,b('ú'),aN,100)a.text(16,246,b('şÊÃEDf*s')..y.termWeeksLeft..b('q X@V$')..y.mayorSalary()..b('/fqBE ')..(i.terms+1)..b('  3'),448,17)
local h=276
local function C(a7,ao)a.btn(8,h,464,54,a7,ao);h=h+60 end
C(b('À  Â· 3  Â·  +4'),J(function()if x()-i.meet<7 then return false,b('À+ÁÆKeÓADfõ.')end
if not a.Week.spend(180)then return false,a.err end
return A.tx(function()i.meet=x();y.changeApproval(e,4);X.gainCraft(d,16,2);d.stress=M(100,(d.stress or 0)+5);a.err=b('÷EÉXW+øFAİuLR=d~S[TF.');return true end)
end))C(b('ÀEÎKejBHJøq 2É'),J(function()if x()-i.grant<90 then return false,b('ÀEÎ iTÓA +ÈhøGĞ•Ñ‰Á ')..(90-x()+i.grant)..b(' .')end
if not a.Week.spend(120)then return false,a.err end
return A.tx(function()i.grant=x()local V=v(100)<=35+W(X.craftLevel(d,16)/2)+d.stats[5]*2
local j=120+(t.class or 1)*110
if V then y.treasury[e]=aK+j;a.err=b('÷HJøK~ ')..a.dollars(j)..'.'else a.err=b('÷HJøÜO~sûşPëouí')end
return true
end)end))C(i.debt>0 and b('ñEYpÁ:R×Xu ')..a.dollars(i.debt)or b('öFÌEYpÁ $600'),J(function()if i.debt>0 then return false,b('Ğ“yËhQ $24ADfõ.')end
return A.tx(function()i.debt=690;y.treasury[e]=aK+600;a.err=b('ı=QÚ=GöIQ $24ADfõ.');return true end)end))C(b('öFL MÆBV$60'),function()
a.confirm(b('ÿNÎ ÄØA MÙ?'),b('şeA,ò r iO^ÖBfGĞ¢[B,Ü×MLwQHIÈhø õ.'),J(function()
if aK<60 then return false,b('ı=C×.')end
return A.tx(function()y.treasury[e]=aK-60;d.cash=d.cash+60;i.took=i.took+60;i.susp=M(100,i.susp+22);a.err=b('ùHDVZOGıOh.');return true end)
end),b('ö'))end)C(b('Ğ£ÖAÜ×Ø'),function()a.confirm(b('Ğ£ÖBQ×ÈÑI?'),b('÷fõÑ‰ÊÃÏDVIVàÉPæQS[.'),function()A.tx(function()i.fall(b('îjJAÜ×ØBá.'))end);a.screen='politics'end,b('Ğ£'))
end)if y.lastActionMsg then h=a.wrap(y.lastActionMsg,h+6,444,22,3)end
a.wrap(b('úÕrUDV22%LJ M=DV-$300:BOBUOAyGşDfJAVSE[ HèBHÌX.'),D(h+6,660),444,21,3)
else
local w=t.d
local h=212
local function aU(j,z)a.bold(16,h,j,170,19);for g=1,10 do local q=190+(g-1)*22;if g<=z then a.ink(q,h+4,18,14)else a.box(q,h+4,18,14)end end;a.bold(416,h,tostring(z),50,20,true);h=h+36 end
aU(b('Ğœø'),w.care);aU(b('Ğ§'),w.clean);aU(b('À'),w.safe);aU(b('ş'),w.road)
h=h+6
local function aJ(l,C)a.text(16,h,l,270,18);a.bold(280,h,tostring(C),186,19,true);h=h+30 end
aJ(b('Ğ–'),a.num(w.pop));aJ(b('Ğ˜Ñ‰ '),a.num(w.seek));aJ(b('Ğ‘'),a.num(w.poor));aJ(b('À'),a.num(t.firms))
aJ(b('Ğ êXuLjPXpÌ'),a.num(w.births)..' / '..a.num(w.deaths))local H,S=a.Past.ruinText(e)if H then h=a.wrap(b('ñEA×=J@Ohs')..H..'.',h+4,444,22,2)end
a.btn(8,648,228,60,b('À~ÌE['),function()a.Town.show(e)end)
a.btn(244,648,228,60,b('t=B]M'),function()a.Town.cid=e;a.open('town_sum',1)end)end
a.bottom(a.go('place'))end
local function ay()i.budget,i.camp,i.susp,i.took,i.terms,i.next,i.meet,i.grant,i.debt,i.away,i.last={},nil,0,0,0,0,-99,-99,0,0,nil end
A.reg('mayor',{reset=ay,day_step=aE,city_mod=ca,extra=function()return{b=i.budget,c=i.camp,s=i.susp,t=i.took,n=i.terms,x=i.next,m=i.meet,g=i.grant,d=i.debt,a=i.away,l=i.last}end,setExtra=function(q)ay()i.budget,i.camp,i.susp,i.took,i.terms,i.next,i.meet,i.grant,i.debt,i.away,i.last=q.b or{},q.c,q.s or 0,q.t or 0,q.n or 0,q.x or 0,q.m or-99,q.g or-99,q.d or 0,q.a or 0,q.l
if next(i.budget)and#p.Cities()>0 then aj.refresh()end
end,deal_cards=function(aa)if i.camp then aa[#aa+1]={b('îÃÏÈÑIÉPæ ')..D(0,i.camp.day-x())..b('KGÂ·pAy ')..y.pollSupport(i.camp.cid)..'%',a.go('politics')}end
end,screens={mayor_office=ch},})
end
do
local a=A.V
local W,M,D,I,U=A.math.fl,A.math.min,A.math.max,A.math.round,A.math.clamp
local b,aT=a.L,a.roll
local p,aj,bT,Q,aw,y,i,ae,G=a.World,a.Civic,a.Items,a.Town,a.Works,a.Politics,a.Mayor,a.Biz,a.Scene
local function E(z)return b(z[1],z[2])end
local function x()return a.elapsed or 0 end
local v=G.dice
local f={}a.Power=f
local function ay()f.st,f.dirt,f.honor,f.next,f.know,f.fell,f.no,f.app,f.perm,f.deny,f.trail,f.deal,f.pick='mid',0,0,20,{},{},{},nil,{},{},{},nil,nil end
ay()function f.epoch(e)return e and f.fell[e]or 0 end
function f.law(e)return aT(p.Cities()[e].country or 1,971,10)end
function f.takes(e)local t=p.Cities()[e]if not t or t.ghost or y.mayorCid==e then return false end
local bC,bG=f.law(e),t.d and t.d.safe or 5
if bC>=8 or bG>=9 then return false end
return aT(e*61+f.epoch(e),972,60)+(8-bC)*5+(8-bG)*3>=44
end
local bU={{''},{' '},{''}}function f.lawWord(e)local j=f.law(e);return E(bU[j<=3 and 1 or j<=7 and 2 or 3])end
local function aI(e,ap)local j=5+f.law(e)*3+(p.Cities()[e].d.safe or 5);return U(ap and W(j/2)or j,3,45)end
f.risk=aI
local function cA(e,K)local cu=aw.razeMan(Q.plan(e)[K])return I((p.Cities()[e].class or 1)*18+cu*2*aw.wage(e)*0.35+aw.anger(e,K)*7)
end
function f.price(e,n)local t=p.Cities()[e]local j=n.k=='plot'and cA(e,n.i)or n.k=='case'and I(a.EduLaw.legalCase.fine*0.8+a.EduLaw.legalCase.prisonDays*6+40)or(30+(t.class or 1)*30)*(n.f==4 and 2 or 1)+D(0,60-f.chance(e,n.f,n.b,n.d))*2
return D(20,I(j/5)*5)end
function f.take(e,K,cx)local s=Q.plan(e)[K]local H={k='lot',c=cx}if s.t=='obj'then H.b,H.bk='bld',s.k
elseif s.t=='park'or s.t=='church'or s.t=='bank'or s.t=='club'then H.b,H.bk='bld',s.t
elseif s.t=='own'and s.o.k=='m'then H.b,H.bk='bld',tonumber(s.o.s)or s.o.s
elseif s.t=='own'and s.o.k=='clear'then H.b=nil
elseif s.t=='free'then H.b=nil
elseif Q.LAND[s.t]then H.b=s.t
else return false end
aw.drop(e,s)Q.own[e]=Q.own[e]or{}Q.own[e][K]=H
Q.touch();aj.refresh()return true
end
function f.forSale(s)
return s.t=='obj'and aj.private(s.k)end
function f.unseat(e)f.fell[e]=(f.fell[e]or 0)+1;f.no[e]=nil;if f.app and f.app.c==e then f.app=nil end end
function f.canAsk(e,K)local s=Q.plan(e)[K]if y.mayorCid==e then return false end
return s.t=='obj'and not(s.k>=5 and s.k<=8 or s.k==14)or s.t=='park'or s.t=='church'or s.t=='own'and s.o.k=='m'and not s.o.w
end
function f.buyPrice(e,K)local s=Q.plan(e)[K]local t=p.Cities()[e]local cs=(bT.homePrice(t)or 400)*0.06*(K<=36 and 1.25 or 1)local R,cd=Q.grade(e,s.k,s.u)local b8=(s.k==13 and 1500 or s.k==21 and 4200 or 420)*(cd and 0.4 or 0.6+R*0.05)
return I((cs+b8)/5)*5
end
function f.buy(e,K)local s,d=Q.plan(e)[K],a.person
if not f.forSale(s)then return false,b('Ğ­H [UÇİ[Áh.')end
local j=f.buyPrice(e,K)if d.cash<j then return false,b('ùV@&O ')..a.dollars(j-d.cash)..'.'end
return A.tx(function()d.cash=d.cash-j
a.log(b('ÿ'),b('îØzTANBjãNYs')..aj.placeName(s.k)..', '..a.dollars(j)..'.')return f.take(e,K,j)end)end
function f.shut(e,K)local s=Q.plan(e)[K]
local n=s.t=='own'and s.o
if not n or n.k~='firm'then return false end
local B,j=aw.firm(n.f)if not B then return false end
return A.tx(function()if(B.acqK or 0)>0 then aw.drop(e,{t='obj',k=B.acqK,u=B.acqU})end
local cE=ae.retail(B)ae.closeAndSellFirm(j)
Q.own[e][K]={k='lot',b='bld',bk=cE and 19 or 13,c=Q.landPrice(e,K)or 20}for o,r in pairs(Q.own[e])do if r.f==B.id and r.k~='lot'then Q.own[e][o]={k='lot',b='bld',bk=13,c=20}end end
Q.touch()return true
end)end
function f.offer(e,n,ap)
local d,j=a.person,f.price(e,n)*(ap and 2 or 1)if d.cash<j then return false,b('ùV@&O ')..a.dollars(j-d.cash)..'.'end
if x()-(f.no[e]or-999)<60 then return false,b('öyjèÊ×JpKPGtÕêoCÄÈhø.')end
if not a.Week.spend(60)then return false,a.err end
return A.tx(function()local bb=aj.mayor(p.Cities()[e])if not f.takes(e)then
f.know[e]={f.epoch(e),0};f.no[e]=x()y.addFame(e,-5)if v(100)<=20+f.law(e)*5 then
a.EduLaw.openCase(e,b('À'),I(j/2),15,7)
f.msg=bb..b('^ëÛOçTØQBHXGöÔËÈJøPGşeR×JujAy,òBÉPæDfõ.')else f.msg=bb..b('Bi+^ìP,QH^AysûÿPoGĞ˜KPpEoB HBHEÆí')end
a.log(b('ĞœÑ'),b('öØÇéğJ.'))return true
end
d.cash=d.cash-j
f.know[e]={f.epoch(e),1}if n.k=='plot'then f.take(e,n.i,j)elseif n.k=='permit'then f.perm[f.key(e,n.f,n.b)]={t=x()+180,d=n.d};if f.app and f.app.c==e then f.app=nil end
elseif n.k=='case'then a.EduLaw.legalCase=nil end
f.trail[#f.trail+1]={c=e,s=j,r=aI(e,ap),w=12}f.msg=bb..(n.k=='plot'and b('BUÛO ÄØsûÿ[Ué=F @+ÆGş,BSğüGĞ£yHA,K*ÒKXpQŞY.')
or n.k=='permit'and b('B&ËCãFDVsûĞ­YXA^ÁÆ ÄMüGôrÒUKNOQS[.')or b(' J×OCØL EğO ÁA MáGûıYKX? ùADMYSK~í'))
a.log(b('ĞœÑ'),b('îwS]+JuBÈÑEs')..a.dollars(j)..'.')return true
end)end
function f.ask(e)local d=a.person
if d.cash<5 then return false,b('ùT $5^jSÑ‰U.')end
if not a.Week.spend(120)then return false,a.err end
return A.tx(function()d.cash=d.cash-5
f.know[e]={f.epoch(e),f.takes(e)and 1 or 0}return true
end)end
function f.known(e)local g=f.know[e];if g and g[1]==f.epoch(e)then return g[2]==1 end end
function f.go(n)f.deal=n;f.msg=nil;a.screen='bribe'end
local function cg()local e,n=p.S(a.hero),f.deal
if not e or not n or y.mayorCid==e or n.k=='case'and not a.EduLaw.legalCase and not f.msg then a.screen=e and'place'or'map';return end
local t=p.Cities()[e]a.header(b('ôS]dæBOz'),p.title(t))
if f.msg then
local h=a.wrap(f.msg,100,444,30)a.btn(8,D(300,h+24),464,68,b('ş'),function()f.msg,f.deal=nil,nil;a.screen=n.k=='plot'and'town'or n.k=='permit'and'business'or'place'end)return
end
local g=f.known(e)a.bold(16,78,b('ĞœÑ: ')..aj.mayor(t),448,22)
a.text(16,110,g==nil and b('Ğ‘PÁ JR,ÊDV=O.')or g and b('ñ]WPÁGĞ˜KBEË.')or b('ñ]WàNÆGşèRT.'),448,19)
a.text(16,136,b('tÕABIÚs')..f.lawWord(e)..b('qAÌEV')..t.d.safe..'/10',448,19)a.line(14,168,466,168)a.bold(16,180,b('Ğ§HADT'),448,20)local bj=n.k=='plot'and b('Ğ£yH øJY,QBTs')..Q.nameOf(e,n.i)or n.k=='case'and b('ÿÏFKXs')..a.lower(a.EduLaw.legalCase.charge)or b('ôrÒUs')..f.title(n.f,n.b)
local h=a.wrap(bj..'.',208,444,25,3)+12
local j=f.price(e,n)local function J(ao)return function()local V,F=ao();if not V then a.err=F or b('÷yÇ*.')end end end
if g==nil then a.btn(8,h,464,62,b('÷=ã~Ó=Fq 2ÉW$5'),J(function()return f.ask(e)end));h=h+72 end
local function C(ap)local k=j*(ap and 2 or 1)a.btn(8,h,464,62,b('ı Â· ')..a.dollars(k)..b('qÓEõs')..aI(e,ap)..'%',function()a.confirm(b('ş ?'),a.dollars(k)..b('GĞ•JÈÑÉNÆ,RÜMOL iOÊ@FQJøõGĞ•JdPÁ,KXBÍ~õBI,ò Ñ‰Á +ÈhøAÁ iOAFsH[B.'),J(function()return f.offer(e,n,ap)end),b('ş'))
end)h=h+72
end
C(false);C(true)a.wrap(b('ş]TìPQãOLBO,QÑHd&FdÈeÒGù]SÈÑIQzBM[~éÁhj=@FpT].'),h+8,444,23,4)
a.bottom(a.go(n.k=='plot'and'town'or n.k=='permit'and'permit'or'place'))end
local bZ={3,1,1,1,2}function f.key(e,B,C)return e..':'..B..':'..C end
function f.needs(B)return B==3 or B==4 or B==5 end
function f.title(B,C)return a.lower(b(ae.FORMATS[B][2],ae.FORMATS[B][3]))..', '..a.lower(ae.branchName(C))end
function f.granted(e,B,C)local q=f.perm[f.key(e,B,C)];return q and q.t>x()and q or nil end
function f.chance(e,B,C,w,aY)local t=p.Cities()[e]local c,j=t.class or 1,Q.districts(t)local aD,bz=w==1 and j>1,w==j and j>1 or j==1
local aF=t.d or{}local cB=(aF.poor or 0)/D(1,aF.pop or 1)
local cr=(aF.seek or 0)/D(1,(aF.seek or 0)+(aF.work or 0))local S={}local function P(z,be,a0)z=I(z);if z~=0 then S[#S+1]={z,be,a0}end;return z end
local k=62
k=k+P(-bZ[C]*(B==3 and 6 or 11)*(aD and 1.7 or bz and 0.6 or 1)*(aY and 0.4 or 1),'Ğ´Ñ‹Ğ¼ Ğ¸ Ğ³Ñ€Ğ¾Ñ…Ğ¾Ñ‚','smoke and noise')
k=k+P(-(c-1)*(aD and 13 or bz and 2 or 6),aD and'Ñ†ĞµĞ½Ñ‚Ñ€ Ğ±Ğ¾Ğ³Ğ°Ñ‚Ğ¾Ğ³Ğ¾ Ğ³Ğ¾Ñ€Ğ¾Ğ´Ğ°'or'Ğ³Ğ¾Ñ€Ğ¾Ğ´ Ğ½ĞµĞ±ĞµĞ´Ğ½Ñ‹Ğ¹',aD and'the centre of a rich town'or'the town is not poor')k=k+P(M(26,cB*45),'Ğ³Ğ¾Ñ€Ğ¾Ğ´Ñƒ Ğ½ÑƒĞ¶Ğ½Ñ‹ Ğ´ĞµĞ½ÑŒĞ³Ğ¸','the town needs money')k=k+P(M(24,cr*170),'Ğ»ÑĞ´ÑĞ¼ Ğ½ÑƒĞ¶Ğ½Ğ° Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ°','people need jobs')
if aD and c>=2 then k=k+P(-10,'Ğ¶Ğ¸Ñ‚ĞµĞ»Ğ¸ Ñ†ĞµĞ½Ñ‚Ñ€Ğ° Ğ½Ğ°Ğ¿Ğ¸ÑˆÑƒÑ‚ Ğ¶Ğ°Ğ»Ğ¾Ğ±Ñƒ','the centre will complain')end
k=k+P(M(8,y.getFame(e)/8),'Ğ²Ğ°Ñ Ğ·Ğ´ĞµÑÑŒ Ğ·Ğ½Ğ°ÑÑ‚','you are known here')if a.person.traits and a.person.traits.record then k=k+P(-12,'Ñƒ Ğ²Ğ°Ñ ÑÑƒĞ´Ğ¸Ğ¼Ğ¾ÑÑ‚ÑŒ','you have a record')end
table.sort(S,function(q,h)return math.abs(q[1])>math.abs(h[1])end)return U(k,2,97),S
end
function f.fee(e)return 8+(p.Cities()[e].class or 1)*8 end
function f.filterCost(B)return I(ae.FORMATS[B][4]*0.22)end
function f.file(e,B,C,w,aY)
local d,j=a.person,f.fee(e)if f.app then return false,b('úÙdÛjVIÛ+@õ.')end
local g=f.key(e,B,C)if(f.deny[g..':'..w]or 0)>x()then return false,b('ÿÍujèÜMZJG÷T@ÉPæ ')..(f.deny[g..':'..w]-x())..b('K.,LJKÄSÓ.')end
if d.cash<j then return false,b('ù ')..a.dollars(j)..'.'end
if not a.Week.spend(60)then return false,a.err end
return A.tx(function()d.cash=d.cash-j
f.app={c=e,f=B,b=C,d=w,k=aY and 1 or nil,t=x()+6+v(9)}a.log(b('Ğ‘'),b('t[TİÒUs')..f.title(B,C)..'.')
return true
end)end
function f.answer()local l=f.app
if not l then return end
f.app=nil
local g=f.key(l.c,l.f,l.b)local c,S=f.chance(l.c,l.f,l.b,l.d,l.k)local k
if v(100)<=c then f.perm[g]={t=x()+180,d=l.d,k=l.k};k=b('ôrÒUQàTs')..f.title(l.f,l.b)..b('GşNOQS[.')
else
f.deny[g..':'..l.d]=x()+60
local H;for N,q in ipairs(S)do if q[1]<0 then H=b(q[2],q[3]);break end end
k=b('ú: ')..f.title(l.f,l.b)..(H and b('GÀ+Ş=s')..H or'')..'.'end
a.log(b('Ğ‘'),k)return k
end
function f.sign(e,B,C,w)
local c=f.chance(e,B,C,w)return A.tx(function()f.perm[f.key(e,B,C)]={t=x()+180,d=w}local j=4+W(D(0,70-c)/6)y.changeApproval(e,-j);i.susp=M(100,i.susp+12)a.err=b('tTGñEßHpO:RÕrUV-')..j..'%.'
return true
end)end
function f.settle(B,q)local t=p.Cities()[B.cid]local w=U(q and q.d or 1,1,Q.districts(t))local cz=Q.plan(B.cid)local k=aT(B.cid*7+B.id,973,36)for N,bj in ipairs({'free','field','wood','ruin','house'})do
for o=0,35 do
local K=(w-1)*36+(k+o-1)%36+1
if cz[K].t==bj then Q.own[B.cid]=Q.own[B.cid]or{};Q.own[B.cid][K]={k='firm',f=B.id};Q.touch();return K end
end
end
end
function f.open(e,B,C)local q=f.granted(e,B,C)if not q then return false,b('ùTÓrÒUVSE[.')end
local a2=q.k and f.filterCost(B)or 0
if a.person.cash<ae.FORMATS[B][4]+80+a2 then return false,b('ù ')..a.dollars(ae.FORMATS[B][4]+80+a2)..'.'end
local V,r=ae.openNew(e,B,80,nil,false,C)if not V then return false,r end
a.person.cash=a.person.cash-a2
f.perm[f.key(e,B,C)]=nil
f.settle(ae.firms[#ae.firms],q)return true
end
local bn={{'Ğ¦'},{'À'},{'ÿ '},{'ú'}}local function ci()local e,n=p.S(a.hero),f.pick
local t=e and p.Cities()[e]
if not t or t.ghost or not n then a.screen='business';return end
local j=Q.districts(t)n.d=U(n.d or j,1,j)local as=ae.chosenBranch or 1
a.header(b('ôrÒU^İ]N]'),f.title(n.f,as))local l=f.app
if l then
a.wrap(b('ıáÓÛ+@Os')..f.title(l.f,l.b)..', '..p.title(p.Cities()[l.c])..b('GúOKÚÉPæ ')..D(1,l.t-x())..'.',90,444,28)
if l.c==e and y.mayorCid~=e then a.btn(8,230,464,62,b('tS]+FBÈÑE'),function()f.go({k='permit',f=l.f,b=l.b,d=l.d})end)end
a.btn(8,304,464,62,b('úH@FİÒU'),function()A.tx(function()f.app=nil;return true end)end)
a.bottom(a.go('business'));return
end
local q=f.granted(e,n.f,as)if q then
a.wrap(b('ôrÒUVåFs')..E(bn[q.d or 1])..b(', Ñ‰Á  ')..q.t-x()..b('GşXÜEOhAßHÓÚWyHQÇSÌEjèÜÁ.')..(q.k and b(' tdÛDÆ Ñ„*ÏsÑ‰Á ')..a.dollars(f.filterCost(n.f))..'.'or''),90,444,27)
a.btn(8,260,464,70,b('ú Â· ')..a.dollars(ae.FORMATS[n.f][4]+80+(q.k and f.filterCost(n.f)or 0)),function()local V,F=f.open(e,n.f,as)if V then a.screen='business';a.filter=1;a.navFilter=true else a.err=F end
end)a.bottom(a.go('business'));return
end
a.bold(16,76,b('Ğ“ÍB&Î'),448,20)local P=W(464/j)for g=1,j do
a.btn(8+(g-1)*P,102,P-4,54,j==1 and b('Ğ£ ')or E(bn[g]),function()n.d=g end)if g==n.d then a.ink(14+(g-1)*P,148,P-16,5)end
end
a.btn(8,166,464,54,(n.k and'â— 'or'â—‹ ')..b('t×Î Ñ„*Ïq ')..a.dollars(f.filterCost(n.f)),function()n.k=not n.k end)
local c,S=f.chance(e,n.f,as,n.d,n.k)a.bar(236,b('Ğ¨'),c,100)local h=280
for g=1,M(5,#S)do a.bold(16,h,(S[g][1]>0 and'+'or'')..S[g][1],60,19);a.text(80,h,b(S[g][2],S[g][3]),384,19);h=h+28 end
h=432
local function J(ao)return function()local V,F=ao();if not V then a.err=F or b('÷yÇ*.')end end end
a.btn(8,h,464,62,b('t[FİÒUVÂ· 1ÉW')..a.dollars(f.fee(e)),J(function()return f.file(e,n.f,as,n.d,n.k)end))if y.mayorCid==e then
a.btn(8,h+72,464,62,b('tFBiB'),function()
a.confirm(b('tFBiB?'),b('Ğ‘NE,òÌEjËWMÈÑÊ[ÁdÛBGĞ£ÁRÕrU,LßÖ iOpğFh r.'),function()f.sign(e,n.f,as,n.d)end,b('À'))
end)else a.btn(8,h+72,464,62,b('tS]+FBÈÑE'),function()f.go({k='permit',f=n.f,b=as,d=n.d})end)end
a.wrap(b('úOéÁÉPæRÙ-DfJGtzÜMZ iTÊIFKÄSÓLJKÄõÜI*W ÍuQEÃ@FBT@ÉPæK@Èhø.'),h+148,444,23,4)
a.bottom(a.go('business'))end
function f.clerk()local o=a.Jobs and a.Jobs.current;return o and o.craftId==16 and o or nil end
function f.office()return y.mayorCid>0 and'mayor'or f.clerk()and'clerk'or nil end
function f.dirty()return f.st=='take'end
local function bt(z)if y.mayorCid>0 then i.susp=U(i.susp+z,0,100)else f.dirt=U(f.dirt+z,0,100)end end
G.ext.dirt=function(N,z)bt(z);return z>0 and b('úßH ij=F.')or nil end
G.ext.honor=function(N,z)f.honor=f.honor+z end
G.ext.pay=function(N,z)local o=f.clerk();if o then o.weeklyPay=I(o.weeklyPay*(1+z/100));return b('Ğ– +')..z..'%.'end end
G.add({g_permit={t={'úPfAì+Õr'},x={'Ğ¥ zÅ ÁdÛ rFõDfõG÷SğRéÁB HHGĞ¢ ÁL Ë.'},
o={{{'ö '},{cash=45,dirt=14,honor=-3},{'Ğ‘Ûï^~uBIGırÛA HoDVXB.'}},{{'î[FdÛdæ H&'},{fame=3,honor=2,energy=-5},{'úÓNPhL HBÑŠB,Ci^ zNUø.'}},
{{'ÀF ÁWMA'},{honor=1,stress=2},{'Ğ‘ÛïÊ~ÉPæDfõGĞ¢ç HArUQ[JKÄSÜÍ.'}}}},g_land={t={'ıI=CM'},x={'ÿNEÑ‰İËBŞ&FBPCNÁGä MoKßHS @ËRT HÅGöCVzË $90.'},
o={{{'t×Î HØ'},{cash=90,dirt=24,fame=-3,honor=-4},{'öåTBMÅjæJG÷&+B ïH oPBHË.'}},{{'îÚNKX^BIU'},{fame=6,honor=3,stress=6},{'À+JA,KVSG÷PR×hBE.'}}}},
g_nephew={t={'À'},x={'äã*UİËAF^ÓÃCzUMGÀzUjOBNFLd*ÒDàSÇBÏ@O.'},o={{{'ö'},{dirt=6,pay=4,stress=3},{'úBNËA GĞØNM &WS]+,CrI=.'}},
{{'Ğ£NEÎÉNÆßZe'},{honor=2,fame=2,stress=5},{'tf~KML ÿrGÀzUBNÙ Af,òBj@èU.'}}}},g_folder={t={'Ğ§ '},x={'îLMJBrÅL^JjB[Q MOBsÑ„áJ,B,KGö Ñ„áJ HVåF,İÖÇÁBHË ûMDVPÁí'},
o={{{'úÚNBİØEÄ'},function(d,l)f.honor=f.honor+4;local c=l.c or p.S(a.hero);if c and y.mayorCid~=c and f.takes(c)and v(2)==1 then f.ousted(c);return b('tÙJpDËØLÊÙJÈÑIGöÌEÍòóÈÑG')..G.fx(d,{fame=10,stress=10},l)end;return G.fx(d,{fame=6,stress=10},l)end,{'÷f oPBËAKÄS MOGĞ¢ rÁM.'}},
{{'tEÎwõ'},{cash=70,dirt=20,honor=-4},{'ÀEÖAÒ Ñ„áJLIJÜOØGtPçIó.'}},{{'tXÎ^ÈåH'},{stress=7},{'÷rÅÊ &LÇ^J.'}}}},
g_black={t={'ÀuidæQ'},x={'ûĞœAÁ =İA MG$80AKXjCÄ[,L=V=õR×*ÆüGÀã=ÈMdædó ûí'},
o={{{'tXÎKeAKX'},{cash=-80,stress=6},{'Ğ§PæKeAKVz~ÓMGtÕÆVõê.'}},{{'ùC~Î'},{dirt=15,stress=10},{'ÀuijXÊÒGĞ¢ SQMÉ&õ.'}},
{{'tUFhLAPÙFÉyF'},function(d,l)if d.cash<120 then a.err=b('ù $120.');return false end;bt(-60);f.honor=0;return G.fx(d,{cash=-120,fame=-6,stress=-8},l)end,{'öyÜÄïJCPfAáLİNJG÷FB&X zà.'}}}},
g_pie={t={'ÀE^QÕYU'},x={'ıH-HR×CEBpYsûîCPóWHÇAüGÿØQ~AhjJø.'},
o={{{'ôÍJFBÜÍX'},{mood=12,stress=-8,fame=4},{'ÀEB MHGúÍAPóVZÌpiã.'}},{{'öPÙF:Q[ÅprÑ‰e'},{honor=3,fame=2,mood=-4},{'Ğ£JøRÍ~u,QHp@~ Ñ‰Ád*Ò.'}}}},
})local aC={'g_permit','g_land','g_nephew','g_folder'}function f.ousted(e)f.fell[e]=f.epoch(e)+1
a.log(b('÷'),b('ĞœÑIBğJpAÅs')..p.title(p.Cities()[e])..b('GùóÈÑs')..aj.mayor(p.Cities()[e])..'.')
end
local bq={{'honest',{'Ğ§'},{'ù HH,DìPHGôA +ÈhøéMLLNTFWÑÄÓNÁRÕrU,B&ÏBfp@õh.'}},
{'mid',{'ıQËh'},{'÷áÇİo,ò rOVMÓQÈN.'}},{'take',{'Ğ‘'},{'ıõDfõÇKe,òÓNÁ + r,B[Lj]*ÚUGĞœÑ iOÜğFLÉNTV[U.'}},
}function f.income(e)local c,o=p.Cities()[e].class or 1,f.clerk();return y.mayorCid==e and 20+c*15 or 4+c*3+(o and o.tier or 1)*4 end
local function cj()local s=f.office()if not s then a.screen='deals';return end
local e=s=='mayor'and y.mayorCid or f.clerk().cid
a.header(b('ıÊBëo'),s=='mayor'and b(' Ñ')or f.clerk().posTitle)local h=78
for N,k in ipairs(bq)do
a.card(8,h,464,124,function()A.tx(function()f.st=k[1];return true end)end)if f.st==k[1]then a.box(11,h+3,458,118)end
a.bold(20,h+10,(f.st==k[1]and'â— 'or'â—‹ ')..E(k[2])..(k[1]=='take'and' Â· +'..a.dollars(f.income(e))..b('/')or''),430,21)a.wrap(E(k[3]),h+42,432,23,3)h=h+134
end
local w=s=='mayor'and i.susp or f.dirt
a.bar(h+6,b('÷'),w,100)a.wrap((f.st=='honest'and s=='clerk'and b('şéÅDf*s')..D(1,12-f.honor)..'. 'or'')
..b('tÕABIÚs')..f.lawWord(e)..b('GĞ§RBEèWodNr^ÔBf.'),h+46,444,24,3)a.bottom(a.go('deals'))end
local function aL(d,L)local function ai(k)if L and not L.stopReason then L.stopReason=k end end
for g=#f.trail,1,-1 do
local C=f.trail[g]C.w=C.w-1
if v(1000)<=C.r*10/12 then
table.remove(f.trail,g)if y.mayorCid~=C.c then f.ousted(C.c)end
a.EduLaw.openCase(C.c,b('ş '),C.s,20,7)ai(b('öMA~sÑIBğJ,Ay ÁB.'))
elseif C.w<=0 then table.remove(f.trail,g)end
end
for g,q in pairs(f.perm)do if q.t<=x()then f.perm[g]=nil end end
for g,w in pairs(f.deny)do if w<=x()then f.deny[g]=nil end end
local s=f.office()if not s then f.dirt=D(0,f.dirt-1);f.honor=0;return end
local e=s=='mayor'and y.mayorCid or f.clerk().cid
local cH=0.5+f.law(e)/10
if f.st=='take'then
local j=f.income(e)d.cash=d.cash+j;if L then L.earned=(L.earned or 0)+j end
f.honor=0
if s=='mayor'then i.susp,i.took=M(100,i.susp+3),i.took+j else f.dirt=M(100,f.dirt+3)end
elseif f.st=='honest'then
f.honor=f.honor+1
if s=='mayor'then i.susp=D(0,i.susp-1);if f.honor%2==0 then y.changeApproval(e,1)end
else
f.dirt=D(0,f.dirt-2)if f.honor>=12 then
f.honor=0;local o=f.clerk();o.weeklyPay=I(o.weeklyPay*1.06);y.addFame(e,4)a.log(b('÷'),b('ÿÉNÙõBéJ X@s')..a.dollars(o.weeklyPay)..b('  õ.'))
end
end
else f.dirt=D(0,f.dirt-1)end
if s=='clerk'and f.dirt>8 and v(1000)<=f.dirt*2.2*cH then
a.EduLaw.openCase(e,b('ö'),60+f.dirt*2,30,7)a.Jobs.quit();f.dirt=0
ai(b('ÀEPM^~BfAH:Êj]e,^=eB.'))
return
end
if x()>=f.next and p.S(a.hero)==e then
local w=s=='mayor'and i.susp or f.dirt
local g=w>=22 and v(2)==1 and'g_black'or f.st=='honest'and v(4)==1 and'g_pie'or aC[v(#aC)]if g~=f.last and G.push(g,{c=e})then f.last=g;f.next=x()+18+v(16)end
end
end
local function aE(d,L)if f.app and x()>=f.app.t then local k=f.answer();if L and k and not L.stopReason then L.stopReason=k end end
end
local bp={'st','dirt','honor','next','know','fell','no','app','perm','deny','trail','last'}A.reg('power',{
reset=function()ay();f.last=nil end,week_end=aL,day_step=aE,extra=function()local q={};for N,g in ipairs(bp)do q[g]=f[g]end;return q end,setExtra=function(q)ay();for N,g in ipairs(bp)do if q[g]~=nil then f[g]=q[g]end end end,deal_cards=function(aa)
if f.app then aa[#aa+1]={b('ôrÒU:ÜOKÚÉPæ ')..D(1,f.app.t-x()),function()f.pick={f=f.app.f,d=f.app.d};a.screen='permit'end}end
local s=f.office()if s then local k;for N,r in ipairs(bq)do if r[1]==f.st then k=E(r[2])end end;aa[#aa+1]={b('÷: ')..a.lower(k),a.go('stance')}end
local a8=a.EduLaw.legalCase
if a8 and p.S(a.hero)==a8.cid and y.mayorCid~=a8.cid then aa[#aa+1]={b('ÿFKXÉPæÈÑI'),function()f.go({k='case'})end}end
end,screens={bribe=cg,permit=ci,stance=cj},
})
end
do
local a=A.V
local W,M,D,I,U=A.math.fl,A.math.min,A.math.max,A.math.round,A.math.clamp
local b=a.L
local p,X,G,az=a.World,a.Hero,a.Scene,a.EduLaw
local function E(z)return b(z[1],z[2])end
local function x()return a.elapsed or 0 end
local v=G.dice
local ab=12345
local function al(ad)ab=ab%44488*48271-ab//44488*3399;if ab<=0 then ab=ab+2147483647 end;ab=ab-(a.hr or 1)%100003;if ab<=0 then ab=ab+2147483646 end;return ab/2147483647*100<ad end
local u={next=40,seen={},msg=nil}
a.Body=u
function u.die(aX,aS)local d=a.person
if not d or not d.alive then return end
d.alive,d.health,d.deathCause,d.deathNote=false,0,aX,aS
az.checkDeathBio()end
local ah={heart={{'Ğ‘*TBPø'},{'M,KËA Äê'},1.2,25,nil,{'MJL rë'}},
tb={{'Ğ¢Á'},{'MÒ*WQAàI'},2,40,nil,{'zàUVÁÅ'}},ulcer={{'Ğ¯ '},{'Ã*^HÑ‰'},1.6,45,true,{'ø'}},
tumor={{'ú'},{'ÍOVæéŞÆ'},4,80,true,{'ø'}},sugar={{'ş'},{'[LB~ÃF'},2.6,22,nil,{'YLKO'}},
back={{'Ğ‘*=B='},{'EDVIÙFh'},0,15,nil,{'  '}},}u.AIL=ah
local bX={'heart','tb','ulcer','tumor','sugar','back'}local b0={{''},{''},{'Á'}}
function u.yearly(d,g)local l,t=X.age(d),p.city(a.hero)local w=t and t.d or{}local am,o=d.stress or 0,a.Jobs and a.Jobs.current
if g=='heart'then return(l<40 and 0.1 or l<55 and 0.9 or l<70 and 2.8 or 5)*(1+am/60)elseif g=='tb'then return(a.year<1950 and 1.1 or 0.25)*((w.clean or 5)<=4 and 1.6 or 1)*(d.housing=='none'and 3 or 1)*(X.trait(d,'lungs')and 2 or 1)*((d.satiety or 60)<35 and 1.6 or 1)
elseif g=='ulcer'then return 0.9*(am>50 and 2.5 or 1)*((d.satiety or 60)<40 and 2 or 1)elseif g=='tumor'then return(l<40 and 0.1 or l<60 and 0.9 or 2.6)*((w.clean or 5)<=3 and 1.5 or 1)elseif g=='sugar'then return l<40 and 0.12 or 1.1
else return(l>=50 and 3 or 0.4)+(o and o.load==3 and 2.5 or 0)end
end
function u.odds(g,k)local h=a.year
if g=='heart'then return 0,h<1950 and 65 or h<1980 and 80 or 93,0
elseif g=='tb'then if h<1946 then return 34-k*6,45,0 end;return 96-k*4,4,0
elseif g=='ulcer'then return h<1945 and 80 or 93,10,h<1930 and 6 or h<1945 and 3 or 1
elseif g=='tumor'then return U(I(50+(h-1930)*0.5-k*14),8,85),12,(h<1945 and 6 or 2)+k
elseif g=='sugar'then return 0,h<1923 and 35 or 95,0
else return 10,80,0 end
end
function u.find(d,g)for K,r in ipairs(d.ail or{})do if r.k==g then return r,K end end end
local function at(r)return(r.h or 0)>x()end
function u.catch(d,g)d.ail=d.ail or{};if not u.find(d,g)then d.ail[#d.ail+1]={k=g,s=1};a.dirty=true end end
function u.treat(g)local d,e=a.person,p.S(a.hero)local r,K=u.find(d,g)if not r or not e then return false end
if at(r)then return false,b('Ğ›àUVÑ‰ÁKNO.')end
local am,ar=az.localClinicState(e)if am~='open'then return false,ar end
local j=u.price(g,r.s)if d.cash<j then return false,b('ù ')..a.dollars(j)..'.'end
if not a.Week.spend(240)then return false,a.err end
return A.tx(function()d.cash=d.cash-j
local bx,cp,cf=u.odds(g,r.s)local H=v(100)if H<=cf then u.die(g,b('úIø ~ +ÉyGĞ¥ÄBÍ~AÁWH i.'));return true end
if ah[g][5]then d.energy=D(5,d.energy-40)end
local n=v(100)if n<=bx then table.remove(d.ail,K);u.msg=E(ah[g][1])..b(':ÊzàT.')elseif n<=bx+cp then r.h=x()+182;r.s=D(1,r.s-1);u.msg=E(ah[g][1])..b(':dzéÖ~GĞ§PæQS[ zàU^ÕQH+F.')
else r.f=x();u.msg=E(ah[g][1])..b(':ÇQiXGĞœTQEÃ@F Ñ‰ÁÓ.')end
a.log(b('Ğ‘ø'),u.msg)return true
end)end
function u.price(g,k)return I(ah[g][4]*(0.7+k*0.3))end
function u.exam()
local d,e=a.person,p.S(a.hero)if not e then return false,b('öIŞ åF H*YAÌE[.')end
local am,ar=az.localClinicState(e)if am~='open'then return false,ar end
if d.cash<8 then return false,b('úiBHË $8.')end
if not a.Week.spend(120)then return false,a.err end
return A.tx(function()d.cash=d.cash-8;d.exam=x()local j=0
for N,r in ipairs(d.ail or{})do if not r.v then j=j+1;r.v=1 end end
u.msg=j>0 and b('öI^+hLÉH-HpGäJdz,RìHEÊDV=J.')or b('öIQ,QNãLBMZsûñeüGù]SÇ^J.')
return true
end)end
local aA={leg={{'÷XÛ=òï'},7,2},arm={{'÷XÛ= ÄM'},6,2},head={{'÷'},2,2},burn={{'ú'},3,1},cut={{'Ğ“ÃMÓ='},3,1},ribs={{'÷XÛÆVÁI'},4,1},
}function u.hurt(d,g,S)local w=aA[g]if d.inj and d.inj.w>=w[2]then return end
d.inj={k=g,w=w[2]}d.health=D(8,d.health-8*w[3]);d.energy=D(5,d.energy-20)a.log(b('Ğ¢'),E(w[1])..'. '..(S or''))return E(w[1])..'. '..(S or'')end
function u.heal()
local d,e=a.person,p.S(a.hero)local n=d.inj
if not n or n.c then return false,b('Ğ¢IjVzã.')end
if not e then return false,b('öIŞ åF H*YAÌE[.')end
local am,ar=az.localClinicState(e)
if am~='open'then return false,ar end
if d.cash<12 then return false,b('ù $12.')end
if not a.Week.spend(120)then return false,a.err end
return A.tx(function()d.cash=d.cash-12;n.c=1;n.w=D(1,math.ceil(n.w*0.6));u.msg=b('äXëJ LdGÿëÁdNrLdæRXÚU.');return true end)
end
local function b6(d,L)local ai
local a9=L and L.loadToday
local bK=(d.energy or 50)<30 and 1.6 or 1
local o=a.Jobs and a.Jobs.current
if a9 and a9>=2 and o and al((a9==3 and 0.1 or 0.035)*bK*(a.Week.tempo=='hard'and 1.4 or 1)*(a.year<1950 and 1.2 or 0.8))then
if v(100)<=4 then return u.die('work',b('÷&TÇR×TJArG÷eÜNJwi.'))end
ai=u.hurt(d,({'arm','cut','burn','leg','ribs'})[v(5)],b('÷ŞXu^BeGĞ¦BIA ')..a.dollars(o.weeklyPay)..'.')
d.cash=d.cash+o.weeklyPay
end
local F,t=a.current(),p.city(a.hero)if(F==12 or F<=2)and a.heat(a.hero)<=2 and al(0.03*bK*(X.age(d)>60 and 2.5 or 1))then
ai=u.hurt(d,v(2)==1 and'leg'or'arm',b('ñXÁWÏ*øW+BeÅ.'))
end
if not a.Street and t and not t.ghost and t.d and t.d.safe<=4 and al(0.02*(5-t.d.safe)*(a.Goods and a.Goods.has('safe')and 0.5 or 1))then
if v(100)<=3 then return u.die('crime',b('Ğ¢ÁÆCPX,K]ÇNÆG÷OJDàSÇAÍJ.'))end
local j=M(d.cash,10+W(d.cash*0.15));if j>120 then j=120 end
d.cash=d.cash-j
ai=u.hurt(d,v(2)==1 and'ribs'or'head',b('öyLJLpIJ ')..a.dollars(j)..'.')end
if al(0.0006)then
local k=({{'ĞœUj[+~AKP]GtKP]dJÊ.'},{'÷çÏjB*Y Ø *[GĞœ.'},{'Ğ£õW~,İ]G÷fQHİPJB].'},{'ÀpÏJBJYÓTWïéÁABÚ.'}})[v(4)]
return u.die('luck',E(k))end
return ai
end
function u.road(cq)local d=a.person
if not d or not d.alive or a.noEvents then return end
if al(cq*0.012*(a.year<1960 and 1.3 or 1))then
if v(100)<=14 then u.die('crash',b('ĞœIwEï,ANrÆ ÄGĞ§yR×TJuA 16:40.'));return end
a.err=u.hurt(d,({'ribs','head','leg','arm'})[v(4)],b('Ğ@+QwE.'))end
end
function u.ageRisk(d)local l=X.age(d)return l<50 and 0 or M(60,1.5*1.1^(l-55)*(1.7-(d.health or 80)/130))end
function u.risk(d)local S,k={},0
local function P(j,be,a0)if j>=0.1 then k=k+j;S[#S+1]={j,b(be,a0)}end end
P(u.ageRisk(d),'Ğ²Ğ¾Ğ·Ñ€Ğ°ÑÑ‚','age')for N,r in ipairs(d.ail or{})do
if r.v or r.s>=2 then local w=ah[r.k];if w[3]>0 and not at(r)then P(r.s==3 and M(90,w[3]*40)or r.s==2 and w[3]*9 or w[3]*2.5,a.lower(E(w[1])),a.lower(E(w[1])))end end
end
local o,t=a.Jobs and a.Jobs.current,p.city(a.hero)if o and(o.load or 1)>=2 then P((o.load==3 and 1 or 0.35)*(a.Week.tempo=='hard'and 1.4 or 1),'Ğ¾Ğ¿Ğ°ÑĞ½Ğ°Ñ Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ°','dangerous work')end
if(d.health or 80)<40 then P((40-d.health)*0.8,'ÑĞ»Ğ°Ğ±Ğ¾Ğµ Ğ·Ğ´Ğ¾Ñ€Ğ¾Ğ²ÑŒĞµ','poor health')end
if(d.illness or 0)>=2 then P(d.illness*12,'Ñ‚ÑĞ¶Ñ‘Ğ»Ğ°Ñ Ğ±Ğ¾Ğ»ĞµĞ·Ğ½ÑŒ','a serious illness')end
if(d.satiety or 60)<20 then P(15,'Ğ³Ğ¾Ğ»Ğ¾Ğ´','hunger')end
if d.housing=='none'and not d.tent then P(4,'Ğ½Ğ¾Ñ‡Ñ‘Ğ²ĞºĞ¸ Ğ½Ğ° ÑƒĞ»Ğ¸Ñ†Ğµ','nights in the open')end
if t and t.d and t.d.safe and t.d.safe<=4 then P((5-t.d.safe)*0.22,'Ğ¾Ğ¿Ğ°ÑĞ½Ñ‹Ğ¹ Ğ³Ğ¾Ñ€Ğ¾Ğ´','a dangerous town')end
P(0.6,'ÑĞ»ÑƒÑ‡Ğ°Ğ¹','chance')table.sort(S,function(q,h)return q[1]>h[1]end)return M(99,k),S
end
local function aE(d,L)if not d.alive then return end
if d.inj then d.energy=D(0,d.energy-5*aA[d.inj.k][3])end
for N,r in ipairs(d.ail or{})do if r.s>=2 and not at(r)then d.energy=D(0,d.energy-(r.s==3 and 10 or 4))end end
if a.noEvents then return end
local k=b6(d,L)if k and L and not L.stopReason then L.stopReason=k end
end
local bR={'b_side','b_heart','b_gas','b_river','b_mush','b_dog','b_roof','b_bone'}local function aL(d,L)if not d.alive then return end
local function ai(k)a.log(b('ÿ'),k);if L and not L.stopReason then L.stopReason=k end end
local n=d.inj
if n then
if not n.c and(n.k=='cut'or n.k=='burn')and al(a.year<1943 and 14 or 6)and(d.illness or 0)<2 then d.illness=2;ai(b('ô=AJ~uGùeAI.'))end
n.w=n.w-1
if n.w<=0 then
d.inj=nil
if not n.c and(n.k=='leg'or n.k=='arm')and v(100)<=30 then
local j=n.k=='leg'and 2 or 3;d.stats[j]=D(1,d.stats[j]-1)ai(E(aA[n.k][1])..b(':BEXuç+]G')..X.statNames()[j]..' -1.')else ai(E(aA[n.k][1])..b(':pëX.'))end
end
end
if a.noEvents then return end
if al(u.ageRisk(d)/52)then
return u.die(X.age(d)>=65 and'age'or'heart',X.age(d)>=65 and b('öBÚ,AB]QNJGäBHzR×hDfËÉ.')or b('÷PøR×TXu^ Ô,QfRTSKğ.'))
end
for N,g in ipairs(bX)do if not u.find(d,g)and al(u.yearly(d,g)/52)then u.catch(d,g)end end
for N,r in ipairs(d.ail or{})do
local w=ah[r.k]if at(r)then
elseif r.s==3 then
d.health=D(5,d.health-1)if w[3]>0 and al(w[3])then return u.die(r.k,b('Ğ‘zd~w*ÒAy,òÇ=TS.'))end
elseif al(r.k=='tumor'and 4 or 1.3)then
r.s=r.s+1;r.v=1
ai(E(w[1])..': '..E(w[2])..'. '..(r.s==3 and b('Ğ­HjèRyTK ëU.')or b('÷HËQMZFhAI.')))end
end
if x()>=u.next and p.S(a.hero)then
local T=u.find(d,'heart')local aH={}for N,g in ipairs(bR)do if g=='b_side'and not u.seen[g]and v(4)==1 or g~='b_side'and(not u.seen[g]or x()-u.seen[g]>900)then aH[#aH+1]=g end end
local g=T and T.s>=2 and not at(T)and v(3)==1 and'b_heart'or aH[1]and aH[v(#aH)]
if g=='b_heart'and not T and(X.age(d)<48 or v(3)>1)then g=nil end
if not g then u.next=x()+60 elseif G.push(g,{c=p.S(a.hero)})then u.seen[g]=x();u.next=x()+80+v(110)end
end
end
local function aP(l)local am=l.c and az.localClinicState(l.c);return am=='open'end
local function an(bd,aX,aS,Z,bJ)return function(d,l)local j=type(bd)=='function'and bd(d,l)or bd
if v(100)<=j then u.die(aX,E(aS));return E(aS)end
return G.fx(d,type(Z)=='function'and Z(d,l)or Z,l)..(bJ and' '..E(bJ)or'')end
end
local function cK(g)return function(d)return u.hurt(d,g)or''end end
G.ext.hurt=function(d,z)return u.hurt(d,z)end
G.add({b_side={t={'ıOBI@'},x={'ùõİÙJu:BI@AU ë]&dH ]GıjÄ ]B&d*Ò.'},
o={{{'öd*Uø,By VÂ· $30'},function(d,l)if d.cash<30 and aP(l)then d.cash=0 elseif d.cash>=30 then d.cash=d.cash-30 end
local j=aP(l)and(a.year<1945 and 3 or 1)or 12
if v(100)<=j then u.die('side',b('şRIøDV@ÖXÉy.'));return''end
d.energy=20;return G.fx(d,{health=-6,stress=6},l)..(aP(l)and b(' ĞeêøËGĞ¥ÄQMZ SAdLCfXëpIF.')or b(' Ğ‘*Uø ÕDOWrZ Ñ„*P^ ØÔTBHzGtæX.'))end},
{{'Ğ“rML PU'},an(30,'side',{'Ğ“rØ^ eêøËDV~GĞ­H =õAWHİÃ@WEVoWHİÃ@.'},{health=-20,stress=8},{'úNXGöIŞQH^@JßHÉÕLQEJd*V&ÇK~F.'})}}},
b_heart={t={'Ğ¢åFA Äê'},x={'ä zNUøAÄB&XÇàKFGĞ›@ ÄMÉ,CP~jÔAU.'},o={{{'÷åFL @F^QiÑ‰q $20'},function(d,l)d.cash=D(0,d.cash-20);if v(100)<=(aP(l)and(a.year<1960 and 8 or 4)or 18)then u.die('heart',b('tiÑ‰d~Q zNUøGùw~Rêß&.'));return''end;u.catch(d,'heart');local r=u.find(d,'heart');r.v=1;return G.fx(d,{health=-18,stress=5},l)..b(' úMãJG÷PøVoP^ÕdPL zÎ.')end},
{{'şÖwç@ÖÏ'},an(28,'heart',{'ıõ^JApWèQÁÙ.'},function(d)u.catch(d,'heart');u.find(d,'heart').v=1;return{health=-25}end,{'şJL zJGĞ£EAÁdXBP,òdX.'})}}},
b_gas={t={'÷IÆp'},x={'ö ØÚCO H J ïWH JBfÅBGĞ¢T,Q ÄYBÅ.'},o={{{'tOÎBY'},an(14,'fire',{'Ğ­HdÇB.'},{hurt='burn',stress=8},{'Ğ­HdÇBBGĞ‘EQMDO.'})},
{{'úÏFRTLÊÖ'},{stress=3,fame=2},{'úMZXu,BG÷fRÍh,ò V&.'}}}},b_river={t={'ı+B rÅ'},x={'Ğœ*ŞMİ@JhQ XÕÆ iNGäEBHËLBOOGö[ ÔX=.'},
o={{{'À'},an(function(d)return D(2,12-d.stats[2]-W(d.energy/20))end,'river',{'Ğœ*ŞØÊÊHÙJ^ iNÅG÷áÇÊIJuGĞ•S^QHALe,APÚWSB=.'},{fame=15,mood=14,energy=-25,health=-5},{'ĞœFÈ*ŞÅDfõò~ACE.'})},
{{'ıÙFAPÁØ'},{fame=5,mood=5,energy=-8},{'öPÁMwO~B rFSÓZGĞ¥@ÖX.'}},{{'t@FAE'},{fame=-3,mood=-8},{'îL åFAEGî&Ñ‰ Ï.'}}}},
b_mush={t={'Ğ‘, '},x={'÷féÁìÙ +ÃGúêQÕ+o*TçIóGûĞ¯ &ÅAõ ë ü,BMZBfWYHEK@øF.'},
o={{{'t+FAÁ'},an(7,'food',{'÷[ÜMãJsçIó +Çw×h.'},function(d)if v(3)==1 then d.illness=D(d.illness or 0,2);return{satiety=-20}end;return{satiety=30,mood=8}end,{'÷ MHYÊXpão*TGtÖBA.'})},
{{'ıIóÊEÎ'},{satiety=22,mood=5},{'÷fj@ëo*TQÄÖC*øjAM.'}}}},b_dog={t={'Ğ§ '},x={'÷MBCT^ iVØ~AypòLj~QK~Gô=ÈeM.'},
o={{{'Ğ£YA ë]q $15'},function(d,l)if d.cash<15 then a.err=b('ùT $15GĞœT ÔdİF.');return false end;return G.fx(d,{cash=-15,energy=-10,stress=5},l)end,{'÷EjYXG÷ØÊ oPj=ÁoL[zMLCPóCPÔËVJø.'}},
{{'ÀEFLpF'},an(9,'rabies',{'Ğ§PæÈhøÊLïJuB&M=AGĞ‘XQT.'},{hurt='cut'},{'÷MİH ~ÈXGĞ‘@O.'})}}},
b_roof={t={'ı Á'},x={'ıO ET^QØGĞ›NUø åF,w Ñ‰ÁLÁWÛNPéÁAÉOP.'},o={{{'ÿzFBi'},an(function(d)return D(1,5-W(d.stats[3]/2))end,'fall',{'ıÏÊQŞUJG÷ÊÒìEàQÑŠÁÛ.'},function(d)return v(12)>d.stats[3]+3 and{hurt='leg'}or{mood=10,energy=-15}end)},
{{'t×Î &'},{mood=-3},{'ıjÄ &BIKBÑ„U.'}}}},b_bone={t={'Ğ =ìF'},x={'úfWÑ‰M,LAÄDAÕÙF,DBMZFG÷fQBHİÕõB+FRQSÍ.'},
o={{{'÷ãFQBH'},an(1,'bone',{'úQSÍB+J Ñ‰ÁÈÙGtHpOJ.'},{health=-5,stress=6},{'t@RğAyBZê &WHìFjO~A IÑ„.'})},
{{'ÿåF zÃ'},an(5,'bone',{'Ğ¥zìNÇQi,A Hè.'},{health=-9,satiety=5},{'ÀEXGĞ©ØÊB oQDV@O.'})}}},
})local function a_()local d=a.person
local H,S=u.risk(d)a.header(b('ÿ'),a.years(X.age(d))..b('qCf ÕE ')..X.healthCap(d))a.bar(76,b('ÿ'),d.health,100)a.bold(16,108,b('Ğ jPFpÌs')..(H<1 and'<1'or tostring(I(H)))..'%',448,22)
local k=''for g=1,M(4,#S)do k=k..(g>1 and', 'or'')..S[g][2]..' '..(S[g][1]<1 and'<1'or tostring(I(S[g][1])))end
local h=a.wrap(b('Ğ˜ÉSB~@Ohs')..k..'.',138,444,22,2)+6
a.line(14,h,466,h);h=h+8
local function J(ao)return function()local V,F=ao();if not V then a.err=F or b('÷yÇ*.')else a.err=u.msg end;u.msg=nil end end
if(d.illness or 0)>0 then
a.card(8,h,464,58,a.go('clinic'));a.bold(18,h+6,X.illName(d.illness),420,19);a.text(18,h+32,b('EN[LJ :AILJ zMN]'),420,16);a.bold(446,h+12,'â€º',22,26);h=h+64
end
if d.inj then
a.card(8,h,464,58);a.bold(18,h+6,E(aA[d.inj.k][1]),300,19);a.text(18,h+32,b('ZëÁÉPæDf*s')..d.inj.w..(d.inj.c and b(' Â· ')or''),310,16)if not d.inj.c then a.btn(344,h+6,122,46,b('Ğ“ Â· $12'),J(u.heal))end
h=h+64
end
local bf=0
for N,r in ipairs(d.ail or{})do
if(r.v or r.s>=2)and h<540 then
bf=bf+1
a.card(8,h,464,58);a.bold(18,h+6,E(ah[r.k][1])..' Â· '..E(b0[r.s]),320,18)a.text(18,h+32,at(r)and b('+Ö~WÑ‰ÁKÚs')..r.h-x()or E(ah[r.k][2]),320,16)
if not at(r)then
a.btn(344,h+6,122,46,b('Ğ›'),function()local c,T,w=u.odds(r.k,r.s)a.confirm(E(ah[r.k][1]),a.upper(E(ah[r.k][6]))..', '..a.dollars(u.price(r.k,r.s))..b('GîzËBs')..c..b('%WÖO^QS[s')..M(100-c,T)..'%'..(w>0 and b('GĞ jPF^BHzs')..w..'%'or'')..'.',J(function()return u.treat(r.k)end),b('Ğ›'))
end)end
h=h+64
end
end
if bf==0 and not d.inj and(d.illness or 0)==0 then h=a.wrap(b('îDàSDVNOGĞ­H ÔE,òÇYHÏVÃzUB=ã~ iãsIAÌBHËİÖRi.'),h+6,444,24)+8 end
a.btn(8,610,228,62,b('úiq 2ÉW$8'),J(u.exam))a.btn(244,610,228,62,b('Ğ‘ø'),a.go('clinic'))if d.exam then a.text(16,582,b('tfURiKÚ^Zs')..x()-d.exam,448,17)end
a.bottom(function()a.open('hero',1)end)end
A.reg('body',{reset=function()u.next,u.seen,u.msg=40,{},nil end,day_step=aE,week_end=aL,extra=function()return{n=u.next,l=u.seen,r=ab}end,setExtra=function(q)u.next,u.seen,u.msg=q.n or x()+20,type(q.l)=='table'and q.l or{},nil;ab=q.r or ab end,
screens={body=a_},})
end
do
local a=A.V
local D,M,I,U=A.math.max,A.math.min,A.math.round,A.math.clamp
local b=a.L
local p,X,G=a.World,a.Hero,a.Scene
local v=G.dice
local function x()return a.elapsed or 0 end
local Y={next=12,seen={}}a.Days=Y
local function J(j,cn,b7,co,b9)
return function(d,l)local o=a.Jobs and a.Jobs.current
local z=j==0 and 3+X.craftLevel(d,o and o.craftId or 3)/12 or d.stats[j]local V=v(11)<=z+1
local t=V and co or b9
return b(t[1],t[2])..' '..G.fx(d,V and cn or b7,l)end
end
G.ext.skl=function(d,z)local o=a.Jobs and a.Jobs.current;if o then X.gainCraft(d,o.craftId or 3,z);return b('ù +')..z..'.'end end
G.ext.raise=function(d,z)local o=a.Jobs and a.Jobs.current
if o then o.basePay=(o.basePay or o.weeklyPay)+D(1,I(o.weeklyPay*z/100));o.weeklyPay=a.Jobs.effectivePay(d,o.basePay,o.craftId or 3);return b('Ğ–X@VoP ')..a.dollars(o.weeklyPay)..b('  õ.')end
end
G.ext.fine=function(d,z)local o=a.Jobs and a.Jobs.current;local j=M(d.cash,D(2,I((o and o.weeklyPay or 20)*z/100)));d.cash=d.cash-j;return b('ö ')..a.dollars(j)..'.'end
G.ext.bonus=function(d,z)local o=a.Jobs and a.Jobs.current;local j=D(2,I((o and o.weeklyPay or 20)*z/100));d.cash=d.cash+j;return b('À ')..a.dollars(j)..'.'end
G.ext.sack=function()if a.Jobs.current then a.Jobs.quit();return b('îdæÓÃGÿÜIÃ&TVZ~ÖJ.')end end
G.add({d_cow={t={'ıE@j~'},x={'ıJØDVZÏJ,L ÿMj~ABHEÙQGĞ­HÇCP@ ÁQM.'},
o={{{'ş=FLjN'},J(3,{skl=3,bonus=10},{energy=-18,mood=-4},{'ÿMQ~pìY zWMp =e.'},{'Ğ¢+çÄïAÄQGîI~ ÿM.'})},
{{'À+=Fh ÔÙ'},{stress=5,fame=1},{'Ğ¥AÕÙLQMZçõÜQGĞ• SKTÊ[J.'}}}},d_hail={t={'Ğ¢ãBçIõ'},x={'äQzA×ÁBğBo=G÷TBYÒTL zËGşwQy.'},
o={{{'÷yFBTwQfÚS'},J(2,{bonus=35,energy=-25},{energy=-30,health=-4},{'tfUAAÑŠQçÏANBCP] Mz.'},{'ÀEiJA,AõãBT.'})},
{{'äÏFWHdJè,LdF'},{energy=-8,skl=1},{'tXÙByJGşÄï oPCO rY.'}}}},d_change={t={'Ğ›ğB[ã'},x={'öàEA M^ $9d*ÒWàwTdFGıH-HBSğéÁwiLBŞ&O.'},
o={{{'tåÎRÑŠzU'},{fame=5,skl=2,stress=-4},{'À+JÉOEGùyHÑ‰RMZ~uB&ÄM:R=^@~òI Øõ.'}},{{'ú×ÎB'},{cash=9,mood=-5},{'äßÖKeÊ ØJ Gö H èKe SpJA H.'}},
{{'ú[F ÔÙ'},{rec=1,skl=1},{'Ğ¥CPåŞ&K@LQir^AyAUÛo*Ú.'}}}},d_queue={t={'tfğCI'},x={'äé~R=CIB,LK]KPh MpB].'},
o={{{'tá+FLİ[FAHE ïX'},J(5,{bonus=20,skl=3},{stress=8},{'újJw]*ÆGúêABï,KÄSAjÍUWH ïX Ò.'},{'Ğ¢Pj MÕSQBLQBXRAy.'})},
{{'Ğ‘EÎ iO'},{skl=1,mood=4},{'ĞœOA×~^ rEGĞ•ÁQHQM@JQØo.'}}}},d_press={t={'ÿ  '},x={'÷&T ËL=àWàAàIGĞœNPÌ]+sûôÃ&O,L ~TüGÀ~Ì+.'},
o={{{'ú×TÎLİPÎ'},J(0,{raise=4,skl=3},{fine=15,stress=5},{'Ğ¢rÑ‰=AAGĞ•Ñ‰ÁÉy,LAÊÒdQFQ ø.'},{'ùàSÇ^JGöÈyzC~@~CSøÈNI.'})},
{{'ôÃ&FK*Ò'},J(6,{bonus=20},{hurt='arm',stress=8},{'úÃXuGÿçAPB&CrULJÊéóJ.'},{'öAÁ-&ÅÊÒQF.'})}}},
d_plan={t={'ùCPfC~T'},x={'şìøÈhøBÅ,wC~= +× GĞ§UjèBHË^B&UÚ.'},
o={{{'ú×FhwjI'},{bonus=45,energy=-35,stress=8,skl=2},{'Ğ¢+×CP@KO*Ê~ACFjIGĞ•ÁQJA.'}},{{'Ğ£ '},{mood=5,stress=3},{'À~BÍ~JdæAyL oP ÕE@õhÉF ÖÒ.'}}}},
d_night={t={'ù '},x={'ö +ÉyòŞBãsE^ Hr,BÚWXR=,wEï Hè.'},o={{{'Ğ•'},J(0,{fame=10,skl=4,energy=-25,mood=12},{energy=-30,stress=12,skl=3},{'ş]MW+KNGä@JALeWÔRTLÇBQÔË.'},{'Ğ‘X ÄT,BIJu f@GĞ¥MBMZ~ByÃ,Ê ÇQPJ.'})},
{{'t~F ØPØ'},{stress=4,fame=-2},{'ĞØPMAPÙ~uBÈÁÕLd*ÒÇBi+AA ~Z.'}}}},d_hen={t={'ñTIBCPá'},x={'Àøe ÕELdfeGöåHKeRB&Ë^BH ëõ Ø+øGı+øBi+^AyB^ÍÕ.'},
o={{{'ö ø'},{mood=10,satiety=15},{'ú= ëÁjAy^ ØÚL MÕVEC~Ë Ñ‰ÁÓ.'}},{{'úNÎBÈERÃ'},{fame=6,stress=-5},{'äjJøVoPç~ğõhGı+ø Hè.'}}}},
d_dunce={t={'ÿ '},x={'Ğ¥jàU rp[WYHÄõÊBá rJAPGĞ ÇI*T,òçI.'},
o={{{'ÿUÛFhBDQVEY'},{skl=4,energy=-14,fame=3},{'öåTRéÁACI*TVrÒULQE OIQHÑ‰.'}},{{'t×Î EØLpÛFh'},{stress=3},{'úéóç EMGîçßH &LÇéóJ.'}}}},
d_mother={t={'Ğ êo*Uø'},x={'ĞœFÜJUø rOLIÎÉOÁØGú=é~BBY,ABVH-H U.'},o={{{'Ğ£NEÎÉNÙõCPå['},J(5,{skl=3,rec=1},{stress=10},{'ş]MB[~^CFGúMZXu,R=İH PFDVi~ HÉOP.'},{'Ğ¢PAyÊ@õçKrHÄANB HBY.'})},
{{'Ğ˜IÎLAFBØ'},{cash=12,mood=-6},{'Ğ¢dJdÅBRøáGş]MCP×~ ÕE@Fh.'}}}},d_case={t={'ùÕÆBO*'},x={'şXQÖÊIT,òÊ^JCuiWYHEAÁÈeOGĞ•SAÍJ H*YÊLAÉ.'},
o={{{'ú[FCuiB'},{fame=8,skl=3,stress=8},{'şXİIJGäBfõÑ‰DfVAéJ ELBEJ ûHSWàNTSí'}},
{{'ÀEJF^ÇSÉ'},{bonus=60,stress=14,mood=-8},{'îIJGĞ§B oQ MOhAÌÅ.'}}}},d_rumor={t={'ñŞÈP'},x={'Ğ˜HU ÒOWHAÈCåGùPjÔËACãFÉPæÉyW*UR[OB r[HE.'},
o={{{'Ğ£FİPÎL^ã&F'},J(6,{fame=12,raise=5,skl=4},{fame=-6,fine=20},{'ÀådGĞ¢P^È*UøòóÈ*ULB&ÏCåAdQBoX.'},{'Ğ­HdBGĞœ*UéÁAçL ]M&.'})},
{{'ú'},{stress=4,skl=1},{'Ğ§PæDfõßH^ã&JìØeG÷RYABXVûåí'}}}},d_penny={t={'ùBÔËh'},x={'Ğ‘~ÇBÔËh^Rê=øF øeHGÿIÜÁGöBMZJsûşwXëB]í'},
o={{{'Ğ˜MFAõò'},J(4,{raise=5,skl=4,energy=-20},{energy=-25,stress=8,skl=2},{'ÿRê=øFõ øe&áBHJÉOr×w~ELpNo*KrHI.'},{'ıjÄBÔêXuAÁWEAy.'})},
{{'şXÎB]'},{cash=-1,stress=2},{'÷XuGĞ§PæÈhøÇBXuBT@,^ VèRê=øF.'}}}},d_rider={t={'ÀyëdædO'},x={'÷&+ fO OçÄLBi+ARTGĞ‘OjÇS^Rê.'},
o={{{'À '},{mood=8,stress=-6},{'äÉOÁHçÄRQMZwWVEêhGĞ¢P &AR×TM.'}},{{'îÎQCI~'},{skl=1,mood=-5},{'úQ~S[+LQÁCYAÕ*AÒSÈÄ&.'}}}},
d_road={t={'úÑŠ'},x={'ĞœNpÏWÄ ç ÒNGĞœNÆÈ*ŞQM@OdELİËpßHìÑ„O.'},o={{{'Ğ• '},J(3,{bonus=35,skl=3},{fine=30,energy=-15},{'öQBøWÄBÔWÛ*ŞB.'},{'äBPfVÛ*Şç+ÙWHdEK XÍ.'})},
{{'÷EAÁNARÑŠæ'},{energy=-12,skl=1},{'À+JAKFGĞ“ÄDØ[DVHEh,AÜJŞÜ Ô=.'}}}},d_salt={t={'÷'},x={'Ğ‘O^BEÉX,LÊ H*YÉHQJJBAHEÓGÀPóÓBJjàU.'},
o={{{'÷ '},J(0,{skl=5,bonus=25},{fine=20,stress=6},{'ıHM,BO=WPeÆAGtEJ rø.'},{'ñNÊJAõALK@ IÑ„=ì&G÷R×h.'})},
{{'ä@F S iÅ'},J(5,{fame=5,mood=10},{fame=-3,mood=-4},{'Ğœp rFBHXİzhLQEwÅ.'},{'Ğœp rFBHXAI.'})}}},
d_wall={t={'÷o=j~'},x={'úåQM@OWHBo=AHESß&Bi+^ rØGÀ+ÁMpI.'},o={{{'ôIFLBXÎpT]'},{energy=-30,skl=5,rec=1},{'ıjÄBo=BH~CiWÊDO.'}},
{{'tPF MÑ„'},J(5,{bonus=20},{fine=35,fame=-4},{'ıáQ@J~ MÑ„.'},{'ıáÜÏ~ MÑ„.'})}}},d_wire={t={'ÿTQi+o'},x={'îéJ^CFÈÙGĞ¥MÜÏ@OAHÄõKPs& HèDVIÃ&O,L &,LA &.'},
o={{{'tŞUFAÁ'},{energy=-18,skl=4,cash=10,satiety=15},{'ıAPwpIÃ&WÍLìáAyCEïá.'}},{{'Ğ¢*YQ^'},{skl=1,stress=-2},{'Ğ§PæDfõÊ@JBT@Gäd^KFCH,BAÒ Ñ„áJ.'}}}},
d_bug={t={'Àø, '},x={'ÀEIÛB&~BŞ&Fp~A IGùHDàSDVeWS]AWHÉH-HÈe.'},
o={{{'ú×FhL^Ö'},J(0,{raise=6,skl=5,energy=-20},{energy=-25,stress=10,skl=2},{'ú=p&GîA×J ÁAÓØ.'},{'ıQf*UØp~&BŞ&~uAPTWÜA Äp ÅXI.'})},
{{'öPÙFAàIõõ'},{skl=2,stress=2},{'tiXGĞ§HßHdX,DV=ODH.'}}}},d_sweep={t={'ı*øA JF'},x={'tÈOX ÙXGÿXH,Bd@á ûùG À.,^[í'},
o={{{'Ğ˜ ù.  À.'},J(6,{fame=7,cash=15,mood=10},{energy=-8,mood=2},{'ù.^~uGÀGHè,òAKÄSwGı*øA~ ù.'},{'öuÓLMLCPæ=YáhGı*øQMjAy.'})},
{{'÷[FA X'},{cash=30,mood=-7},{'À+ÁÑ‰İŞ&dóAGĞœTdXLİB.'}}}},d_cut={t={'÷Ñ‰'},x={'äwB:RTSÉXMLAÒSÜÍ~j]GĞ˜AACUø MI[.'},
o={{{'ôÃ&F &WHÇAJ'},J(0,{energy=-15,skl=3},{sack=1,stress=15},{'öJwTF,^ìHEDYSDVXGĞ‘ïPw]*=.'},{'öJAyGtPçIó,^ëB~.'})},
{{'tÖç^ã*UØQS]+F'},J(5,{raise=3,stress=4},{sack=1,stress=12},{'úBdhßHCUøG÷Q@JAN.'},{'ûı ÔEWHÊBápJü,BMZR.'})},
{{'Ğ£ÖBiBÜNÆá'},{bonus=250,sack=1},{'öyİ]êJ HHGú×hBirJ^ HBpFõ.'}}}},d_strike={t={'÷'},x={'Ğ›õêÊJAK]LÇAIÑ‰õhGÀEhKhFİøeHL ÅHG÷i^Ay.'},
o={{{'îÖLÌ]+FÜA'},J(5,{raise=10,fame=8,stress=8},{fine=50,stress=12,fame=5},{'şJAİøeHWÅHLÉU.'},{'şJ ÅHGĞ§õçÇÇKJ.'})},
{{'÷HFBAá iã'},{fine=20,mood=4},{'ùfBHUGtÄëJuKVoWHDVIS@+@Ì[á.'}},{{'öPÙFhçÓÃo'},{bonus=30,fame=-8,mood=-8},{'Ğ¦dCHL ÅGöBHX]AQHwS^J@Jdæ Ñ‰.'}}}},
d_invent={t={'äRÃEV&ø'},x={'ùõÊéÛJWMK~FAÓÃA]VNrGäEjNh^ç&øpBO.'},
o={{{'ÿeH@Fq $25'},function(d,l)if d.cash<25 then a.err=b('ù $25.');return false end;d.cash=d.cash-25;if v(12)<=d.stats[4]then d.cash=d.cash+160;return b('Àe Øp]LBfÚBIÆG$160,LA Ñ„áJBRY.')..' '..G.fx(d,{fame=5},l)end;return b('úMZXuWÑHéÛJA 1871ÌGĞ¢è^ç&ø.')end},
{{'ú[F^ã*N'},{raise=5,rec=1},{'öf+JQ^@U ûHKrHIüGşrHé~ XÅ.'}},{{'ÀEHÓÃ&FA]VNr'},{energy=15,stress=-10},{'tğÊ oPB]ÃÆLRepğ Jø.'}}}},
d_cat={t={'ı^ zNUø'},x={'Ğ£KPBËìLBi+ &WHßHÊR[J.'},o={{{'ö'},{mood=12,stress=-8,cash=-2},{'úRÃÁì=,ÊIAQØLR×hwAåÆ.'}},
{{'äYÎpKPõ'},{mood=4,cash=-1},{'äZILdX EGúéÁBOz.'}},{{'Ğ˜UFhLİÖ'},{stress=1},{'úéğLÚUGùBI.'}}}},
d_wallet={t={'ıÒÁ^BM'},x={'öDÁ $24WÑ„HIÑ„BÅL rGöÄDYSWEVS.'},o={{{'úÚNQ r'},{fame=4,mood=10,cash=5},{'úÏ~BMGÿÇÊÒ ÔLwS A ÄØ.'}},
{{'ö '},{cash=24,mood=-8,stress=5},{'ñAÁAÍ.'}}}},d_lot={t={'Ğ›PÆdO'},x={'äB[Cf~ïõdOGûtfU,BãNJóüWS]+ Mİ M.'},
o={{{'ö Â· $2'},function(d)d.cash=D(0,d.cash-2);local H=v(1000);local j=H<=2 and 1000 or H<=30 and 60 or H<=180 and 5 or 0;d.cash=d.cash+j;return j==0 and b('ùÊIGıyBMZ~WH &L =~.')or j>=1000 and b('Ğ¢hãw~E! ıyB~.')or b('ö ')..a.dollars(j)..'.'end},
{{'Ğ› '},{satiety=15,mood=4},{'ÀEÊIBI.'}}}},d_photo={t={'Ğ¤HIÑ„^CXÑ‰ê'},x={'ú^Ï@Oh MõLİËÇKFGıHMBHË $3,^ÇAÊÔjÚ.'},
o={{{'÷'},function(d,l)if a.Past then a.Past.add(b('Ğ¤HIÑ„^CXÑ‰ê.'))end;return G.fx(d,{cash=-3,mood=12},l)end,{'îÊJjêÁÆGäRÃEoK&WHQHjêÎh Ñ‰ÁÓ.'}},
{{'tirFWMBUÛõhKÄ'},{mood=5,stress=-3},{'öÉXÇKJK@øFBØGĞœ~Qf.'}}}},d_noise={t={'÷fB ÄÃ'},x={'÷fÓŞ@OÈGĞ¢rFõDfõ,CPóVÒFòGÿIAÓTA×@F.'},
o={{{'tNãFLQS]+F'},J(5,{mood=6,stress=-8},{stress=8},{'şS]+Ju:RLIOWY[Ê^ÓÃoGĞ¢PÊBØãOQBfiòo.'},{'ú rWHADIËh,LQ@ ØÛBdIT.'})},
{{'÷ãFA +'},{mood=10,energy=-8},{'ıQTŞLIAuwGĞœQŞh.'}}}},d_old={t={'Ğ¢Á '},x={'÷&ÄMÇÁBØd*ÒBGäAE û@KzY?üÜãOsûĞœVèDOí'},
o={{{'ş'},{energy=-8,mood=10,fame=2,satiety=12},{'Ğ¨åHß&GöBVJçU,wÛ Ñ‰ÁÉOVhŞLAe.'}},{{'ÀEÖÈi'},{mood=-5},{'÷ØwÁÈ*ŞGöRDVÅÙ.'}}}},
d_class={t={'öNrãÊM'},x={'úT~UÅBIõhÉPæÈTS OGäé~ÒUéMsûÀ+ÔêW=Qjí'},
o={{{'À Â· $6'},function(d,l)local H=v(3);return G.fx(d,{cash=-6,stress=-12,mood=H==1 and-2 or 14,rec=H==2 and 1 or nil},l)..' '..(H==1 and b('öB&J^ã*UMáGîBMZJWH Hè.')or H==2 and b('ş]U ÀOE oPKrHLQUWHK@ B@F.')or b('şjIAá=JjŞo Ñ„ÅGú HèéÁ.'))end},
{{'äFWHpğ'},{mood=-3,energy=5},{'À+~J Ñ„HIÑ„õGäCHBzBHË &JMBALe.'}}}},})local br={[8]={'d_cow','d_hail'},[9]={'d_change','d_queue'},[12]={'d_night','d_hen'},[13]={'d_dunce','d_mother'},[14]={'d_case'},[15]={'d_rumor'},[11]={'d_penny'},
[19]={'d_rider','d_road'},[20]={'d_salt'},[21]={'d_wall'},[17]={'d_wire'},[18]={'d_wire'},[22]={'d_bug'},[10]={'d_sweep'},}for c=1,7 do br[c]={'d_press','d_plan'}end
local b4={'d_cut','d_strike','d_invent'}local b1={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class'}
local function ct(d,L)local o=a.Jobs and a.Jobs.current
if not d.alive or a.noEvents or not o or(o.weeksWorked or 0)<8 or a.Trip and a.Trip.away()or(a.EduLaw.prisonDays or 0)>0 then return end
local by=a.Civic.econState(p.Cities()[o.cid])local ad=({decline=25,stagnant=12,stable=5,boom=2})[by.id]or 5
if(o.tier or 1)>=3 then ad=ad*0.6 end
if v(10000)>ad*10 then return end
local j=o.weeklyPay
local k=b('öyBIÖJs')..(o.employer or'')..b('Gî[JDf*ÆÓÁW')..a.dollars(j)..'.'a.Jobs.quit();d.cash=d.cash+j;d.stress=M(100,(d.stress or 0)+10);Y.off={o.cid,x()+(({decline=42,stagnant=28})[by.id]or 14)}
k=k..b(' Ğ¥EV×AÌEVZğ,QM åF H*Yİ×ÓÃ&.')a.log(b('Ğ '),k)if L and not L.stopReason then L.stopReason=k end
end
function Y.shut(e)return Y.off and Y.off[1]==e and x()<Y.off[2]and Y.off[2]-x()or nil end
local function aL(d,L)ct(d,L)local e=p.S(a.hero)if not d.alive or x()<Y.next or not e or(a.EduLaw.prisonDays or 0)>0 or G.q[1]or a.Trip and a.Trip.away()then return end
local o=a.Jobs and a.Jobs.current
local _={}local function ag(cG,j,cm)for N,g in ipairs(cG or{})do if not Y.seen[g]or x()-Y.seen[g]>cm then for N=1,j do _[#_+1]=g end end end end
if o then ag(br[o.craftId or 3],5,400);if(o.weeksWorked or 0)>=8 then ag(b4,1,900)end end
ag(b1,1,900)local g=_[1]and _[v(#_)]if g and G.push(g,{c=e})then Y.seen[g]=x()end
Y.next=x()+17+v(22)end
A.reg('days',{reset=function()Y.next,Y.seen,Y.off=12,{},nil end,week_end=aL,extra=function()return{n=Y.next,s=Y.seen,o=Y.off}end,setExtra=function(q)Y.next,Y.seen,Y.off=q.n or 0,q.s or{},q.o end})
end
do
local a=A.V
local W,M,D,I,U,bs=A.math.fl,A.math.min,A.math.max,A.math.round,A.math.clamp,A.math.abs
local b=a.L
local p,X,G,af,b3=a.World,a.Hero,a.Scene,a.Jobs,a.Transit
local v=G.dice
local function E(z)return b(z[1],z[2])end
local function x()return a.elapsed or 0 end
local m={cur=nil,km=0,n=0,best=0}a.Runs=m
local bV={[32]='lorry',[33]='bus',[35]='train',[36]='train',[60]='plane'}local bo={[12]={'Ã*TABz,wEÓX'},[15]={'&AÍJ &YWH ozÑ„ÇAPË'},[17]={'XBËdæBO'},[18]={'XBËdæA'},[24]={'E,LAQM@õKÄ^KÄï'},[6]={'IHA×QfQ'},[14]={'@dI&KRÙìE'}}
local bW={call={'Ğ˜ ø'},lorry={'Ğ“'},bus={'ÀyëÏw]*Æ'},train={'÷ ø'},plane={'ÀyëÏw]*Æ'}}local aM={{''},{''},{''},{''},{''},{''},{''},{''}}
local b5={{''},{''},{''},{''}}function m.mode()local o=af.current;return o and(bV[o.roleId]or bo[o.craftId]and(o.tier or 1)>=2 and'call')end
function m.away()return m.cur~=nil and m.cur.at~=nil and p.S(a.hero)==m.cur.to end
function m.grade()return 1+M(3,W(m.n/6))end
local function bO(e,F)local t,_=p.Cities()[e],{}if F=='plane'then
local bl,bm=p.xy(t.cells[1])for bB,c in ipairs(p.Cities())do if bB~=e and not c.ghost and(c.air or c.class>=3)then
local bP,bQ=p.xy(c.cells[1]);local w=D(bs(bl-bP),bs(bm-bQ));local av={}
for g=0,w do av[g+1]=1+I(bl+(bP-bl)*g/w)+I(bm+(bQ-bm)*g/w)*a.cols end
if w>=4 then _[#_+1]={bB,w,av}end
end end
else
local ag,n,g,aG={},{},1,{}for N,c in ipairs(t.cells)do ag[c]=0;aG[c]=0;n[#n+1]=c end
if t.stop and not ag[t.stop]then ag[t.stop]=0;aG[t.stop]=0;n[#n+1]=t.stop end
local bH={[e]=true}while g<=#n do
local K=n[g];g=g+1
local k=p.S(K)if k and not bH[k]and not p.Cities()[k].ghost and(F~='train'or p.Cities()[k].station)then
bH[k]=true
local av,l={},K
while l and l~=0 do table.insert(av,1,l);l=ag[l]end
if#av>=3 then _[#_+1]={k,#av-1,av}end
end
if aG[K]<60 then for w=1,6 do
local o=p.near(K,w)if o and not ag[o]and(F=='train'and p.railed(K,o)or F~='train'and p.road(K,o))then ag[o]=K;aG[o]=aG[K]+1;n[#n+1]=o end
end end
end
end
table.sort(_,function(l,C)if l[2]~=C[2]then return l[2]<C[2]end;return l[1]<C[1]end)
return _
end
m.ways=bO
local function cw(F)local au=a.year>=1955;return F=='plane'and 0.14 or F=='train'and(au and 0.3 or 0.42)or au and 0.42 or 0.65 end
function m.offers()local o,F=af.current,m.mode()if not F then return{}end
local aq=o.cid..':'..x()..':'..F..m.n
if m.day and m.day.k==aq then return m.day.l end
local ak,bc=bO(o.cid,F),{}local cl=F=='call'and 9 or({14,22,34,99})[m.grade()]*(F=='plane'and 2 or 1)while#ak>2 and ak[#ak][2]>cl do ak[#ak]=nil end
for g=1,M(3,#ak)do
local l,C=W((g-1)*#ak/M(3,#ak))+1,W(g*#ak/M(3,#ak))
local P=ak[l+a.roll(o.cid*7+g,x()+m.n,C-l+1)-1]local T=D(1,I(P[2]*cw(F)))bc[g]={to=P[1],d=P[2],path=P[3],h=T,pay=D(3,I(o.weeklyPay*((F=='call'and 0.06 or 0.1)+T*0.016))),g=a.roll(o.cid+g,x()+5,#aM)}end
m.day={k=aq,l=bc}return bc
end
local function bh(c)local l,C=c.path,c.n
local ag,bL=W((c.i-1)*(#l-1)/C)+1,W(c.i*(#l-1)/C)+1
local k={a=ag,b=bL,hill=0,wood=0,water=0}for g=ag+1,bL do
local T=l[g]if T<=a.totalHex and T>=1 then
if p.W(T)then k.water=k.water+1 elseif p.T(T)==3 then k.hill=k.hill+1 elseif p.B(T)==1 then k.wood=k.wood+1 end
if g>1 and p.stream(l[g-1],T)then k.river=true end
local t=p.S(T);if t and g<#l and t~=c.h and t~=c.to and not p.Cities()[t].ghost then k.town=t end
end
end
k.night=(c.clock%24)>=21 or c.clock%24<5
return k
end
local function bk(c)local T=c.path[M(#c.path,W((c.i-0.5)*#c.path/c.n)+1)]
local H=v(10)c.wx=H<=5 and 1 or a.heat(T)<=0 and 4 or H<=8 and 2 or 3
if c.m=='plane'then c.wind={v(5)-3,v(5)-3,v(5)-3}end
end
function m.start(s)local o,d=af.current,a.person
if m.cur then return false end
if m.mode()=='call'and x()<(m.rest or 0)then a.err=b('ùóÊdOÉPæKÚs')..m.rest-x()..'.';return false end
if p.S(a.hero)~=o.cid then a.err=b('Ğ ^Ş=OhAÌEVIÃ.');return false end
if d.energy<45 then a.err=b('ÿ Ä*j×ÇCMõ:DT 45dEN.');return false end
if(d.illness or 0)>0 or d.inj then a.err=b('öIÇÊNAyA r.');return false end
if o.lastShiftDay==x()or(a.hour or 8)>12 then a.err=b('÷SğQTGĞ jÔjE.');return false end
return A.tx(function()local c={m=m.mode(),h=o.cid,to=s.to,path=s.path,d=s.d,hrs=s.h,pay=s.pay,g=s.g,n=m.mode()=='call'and U(I(s.d/2),2,4)or U(I(s.d/3),3,6),i=1,clock=a.hour,late=0,load=100,fuel=100,z=0,st=60,used=0}if c.m=='call'then m.rest=x()+10;c.todo=1 end
if c.m=='bus'then c.pax=8+v(14)elseif c.m=='plane'then c.pax=4+v(a.year<1950 and 8 or 40)end
m.cur=c;o.lastShiftDay=x();bk(c);a.screen='run'return true
end)end
local aW={call={{{'ĞœNBÚXGä HdPBHËKfLQM@OWÍDVHÙF.'},{{'Ğ•FAEWÍRQMZ'},{t=10,l=-8,m=5},{'ùVHÙJGşfBğ Ø:RdDVPe.'}},{{'ö ÑŠ'},{t=45,z=5},{'úÑŠæ^+@ HWHQÇDVæê.'}}},
{{'Ğ£RYJøAy ÁAÁBXL ïiGıOh,AyBç-HC&õ.'},{{'÷MZF r'},{t=15,f=4,m=12},{'Ğ¥XJGùyHÑ‰LHéÉPæÉy,L jèÇLIJ.'}},{{'À+=Fh'},{m=3},{'úSŞJu,òCEKJ.'}}},
{{'äÓK@jMZo,LRARÙBHEÙ,òBÓÆá^@Uá.'},{{'Ğ¢[WÍBH'},{t=5},{'÷HÇAÄ,LÇZà.'}},{{'÷EÎjCN'},{t=15,m=6},{'ÀNÓMZwE,QSLCPõ õÃ.'}}},
{{'tŞøBìTİËQæÖGöìVH-HKË.'},{{'À'},{c=1,m=8},{'Ğ­Hd uGú ^B@L Ñ‰ÁDV=,A MY MàN.'}},{{'Ğœ×DO'},{m=-3},{'ı=Qir~Af.'}}},
},lorry={{{'Ğ£RÃŞÆÌXOÉXBìGıZBi+^A ÄBLPå.'},{{'ö '},{c=2,l=-6,m=8},{'ÿ~Ö iXYLKw~IáGıZQEÃ@~^~Ùõ.'}},{{'À'},{},{'ıZ Ñ‰ÁwSBH~A PMz.'}}},
{{'Ğ¢e XO:APÁM XÙ~Gşw FÈÙKhF.'},{{'ÀPZF Ä'},{t=25,z=4},{'Ğ£ÊÒ &YWH^B~VS rZJCX.'}},{{'Ğ£õ'},{l=-18},{'ùVJGöPU  oPÈ.'}}},
{{'öPfQ]E ûĞ¢ÁÑ‰ üG÷&Ï Ñ„Á^BHBOOLÖQUWPæ .'},{{'À '},{t=-20,l=-8},{'÷rZJGĞ› XKPøá.'}},{{'Ğ§PæQ]E,RHET'},{t=15,z=5},{'ÀEJQBÖOÄ,Q XêeCN.'}}},
{{'ÿX &Y VÄGĞ¥ zËQDLQÁ.'},{{'À'},{t=35,z=6,f=4,m=8,k=1},{'ö]ÁpJGÀåõÊ oP =OVHè.'}},{{'t=JFLÈi'},{m=-4},{'úQÛçõGşEè~o*TLJDO,ÇT.'}}},
},bus={{{'ıR×TVËÉXB HHG÷XBi+^Éy.'},{{'tÕ[F'},{t=8,l=8,m=5},{'şGĞ¢ÓÍJJ^Au H.'}},{{'ÿÏFKP'},{l=-6},{'úw^BfõÑ‰GĞ¢jèDO.'}}},
{{'ş]BL-ZR=:RTKO,KÄSKTGĞ£èKBX^CÖ.'},{{'ÀPåÎRTSAPÁ'},{l=8,z=2},{'Ğ¢PRRÑŠOR×TÅGĞ“EàAy.'}},{{'÷MZF ûf,DVoü'},{l=-12},{'úTÜÏ@JLpÏ@JwìÚT.'}}},
{{'Ğ–eÑ‰Ú^pÚBeCXÔsEFABÃW^ãXuBy.'},{{'ıdJÒd*Uø,ÇQÈÄ'},{t=35,f=10,l=12,m=14},{'Ğ£JGĞœ*ŞM^@JQòPÈÄ&,òQHCPfÛJ.'}},{{'Ğ˜MFAIãBfCyëE'},{t=12,l=4,z=6},{'äÁhAOP=G÷MZWHéø H è.'}}},
{{'Ğœ*Ş fOdædOLdæAEGûĞ¯çd,R= =Oí'},{{'şæÖLİfÎ'},{t=10,f=3,m=8},{'Ğ‘MDV=~GÿH^Yá~.'}},{{'÷[FKT'},{m=-3},{'şÆ^Ş SLIFAwáT.'}}},
},train={{{'ä r*ìE@GĞ“Õ ÁDVf.'},{{'Ğ¢'},{t=12,z=3},{'ö×JAKÈOIGıE@wŞ&~ &JØLj~.'}},{{'Ğ•Ñ‰Á ÕLCABHEÆ'},{l=-7,m=3},{'ıE@j~,RÍuGöASÚ-rHIVB.'}}},
{{'÷ÛÑ„pÏWQÉyCFB]ÃeGĞ¢zÑ„AdViË.'},{{'Ğ–'},{t=25},{'Ğ§PæK@øFÈÙÈiİÁANrÆWYHESDVXAÓU.'}},{{'tÖ^ rU'},{t=8,r=12,z=8},{'ÀEJG÷rXUB,QXëQ Ñ‰ÁØ Ñ„~.'}}},
{{'Ğ‘ rOh:L- rFSAS=KiLp Uø.'},{{'ú×TÎhLpJFÈyX'},{t=22,z=4,k=1},{'Ğ¯UøLCI[d~:jİ]UMGùLd Hè.'}},{{'şÙFwB&ø'},{l=-20,r=5},{'şÙJ^ ÁìÁLÉNTBX.'}}},
{{'äCPæVÛOC~YKM:AßHQæVèU,Rpì*ø.'},{{'À+HiÎ'},{t=6,m=12,f=3},{'ı*øCP[J^ Ô,^ìP.'}},{{'ùQXèT'},{m=-6},{'Ğ–UBÁ^BfõÑ‰LQÁ^ZCY.'}}},
},plane={{{'Ğ›ó iHÉÙLpÛhG÷rMÈy~QÁAU.'},{{'Ğ£Î ïLdP'},{t=15,z=6},{'ĞœHwÁ^ÉNTBXLAJ]RIÑ‰U.'}},{{'Ğ¢ÙF M åF'},{r=10,fu=-8},{'÷rMj×~ÓViHI.'}}},
{{'ÀyëİËQMZFBP SwGûö H,BçITçÏÒüGıÏBE.'},{{'÷Í~FçÄ'},{t=8,l=10,fu=-6,m=8},{'Ğ–=È~BMPFõGùVS,òéT.'}},{{'ş '},{l=-3},{'úÈAçÏQ.'}}},
{{'÷& ^ H èÊoLWMOh,B o VIU.'},{{'Ğ£ÖÊÒ'},{fu=-7,z=3},{'ö ÅÙGĞ˜JQMZXu.'}},{{'ÀEYÎQDá'},{r=8,t=-4},{'ÀEJGäBozR×~uR= røe.'}}},
{{'ôêNCP[Á:Q^=àUpÏ@O ÛWPæÉyB H*YCÖø.'},{{'À+ÎLjF'},{t=-15,fu=-12,z=5},{'Ğ£JpKhFÈÙwCÖø.'}},{{'Ğ˜ÖQéÃI'},{z=12,k=2},{'À+ÃÏB+J,Ê rJd*N].'}}},
},}m.EV=aW
local b2={call={{'÷JA QRGî&Ñ‰~ XQLU ĞœUN.'},{'Ğ“o*Ü@JhGĞ¢PRAy =õpIÚ.'},{'ızBNXjç~Ñ‰GùyRÕëBHE.'}},
lorry={{'ÀEYGÿyM HVÄN=,òKPË.'},{'Ğ¯Ûd~ èWà RÑ‰~.'},{'ÿÚXWIPÙXLQ×X ETGĞ“ÄBßÖÇB~e.'}},
bus={{'ızBNXGÀyëÏÊJK@FBO.'},{'Ğ æÅ HiGĞ]uMB øáİ~AuBX.'},{'ôêHpÅGĞ–~õÑ‰Ó[J ÅH.'}},
train={{'ıÁp@JGtJCåY,QJ.'},{'Ğ @ÙXBøØGöHEAS oP =OWHRAHE.'},{'öOM^CGÀJJAd+ïÕ.'}},
plane={{'ö= ÛGĞ§QğhW Hè.'},{'Ğ›Á^çEGĞœ=B&~ èzL iãJ.'},{'Ğ‘&MGÀyëÏBÄëJu.'}},
}local function a3(c,Z)local d=a.person
c.late=c.late+(Z.t or 0);c.load=U(c.load+(Z.l or 0),0,100);c.z=c.z+(Z.z or 0);c.fuel=U(c.fuel+(Z.fu or 0),0,100)c.used=c.used+D(0,Z.t or 0);c.clock=c.clock+(Z.t or 0)/60
d.cash=d.cash+(Z.c or 0);d.mood=U((d.mood or 60)+(Z.m or 0),0,100)
if Z.f and a.Politics then a.Politics.addFame(c.h,Z.f)end
if Z.k then X.gainCraft(d,af.current and af.current.craftId or 19,Z.k)end
if Z.r and v(100)<=Z.r then m.crash(c)end
end
function m.crash(c)local d=a.person
c.load=D(0,c.load-35);c.late=c.late+50;c.used=c.used+50
if v(100)<=(c.m=='plane'and 12 or 5)then
a.Body.die('crash',c.m=='plane'and b('tfÚWHpÓêNsûö õGıI@í')or b('şÌE[R×@XuÇTSGĞ“ÄwæJKÄ.'))
m.cur=nil;return
end
c.msg=(c.msg or'')..' '..(a.Body.hurt(d,({'ribs','arm','head','cut'})[v(4)],b('Ğ@+A r.'))or'')end
function m.risk(c,g)local k,o=bh(c),af.current
local H
if c.m=='plane'then H=g==1 and 3+k.hill*5+(c.wx==3 and 10 or 0)or g==2 and(c.wx==1 and 4 or c.wx==4 and 20 or 12)or 4+(c.wx==2 and 5 or 0)
else
H=5+k.hill*4+(k.river and 2 or 0)+(k.night and 5 or 0)+({0,5,8,11})[c.wx]*(c.m=='train'and 0.5 or 1)H=H*({0.4,1,2.2})[g]end
H=H*(1+D(0,c.z-40)/50)*(1.15-X.craftLevel(a.person,o and o.craftId or 19)/160)return U(I(H),1,85)end
function m.minutes(c,g)
local bv=c.hrs*60/c.n
if c.m=='plane'then return I(bv*(1-c.wind[g]*0.1))end
return I(bv*({1.25,1,0.8})[g]*(c.m=='train'and c.st<15 and 1.4 or 1))end
function m.go(g)local c=m.cur
if not c or c.ev or c.fin then return false end
return A.tx(function()local k,d=bh(c),a.person
local F,aI=m.minutes(c,g),m.risk(c,g)c.msg=nil
c.late=c.late+F-I(c.hrs*60/c.n*1.04);c.used=c.used+F;c.clock=c.clock+F/60
c.z=c.z+(c.m=='plane'and 5 or({6,7,10})[g])+(k.night and 5 or 0)if c.m=='plane'then c.fuel=c.fuel-I(86/c.n*(1-c.wind[g]*0.1)*(g==3 and 1.12 or 1))
elseif c.m=='train'and a.year<1956 then
c.st=c.st-({10,18,30})[g]-M(12,k.hill*5)if c.st<=0 then c.st=35;c.late=c.late+30;c.used=c.used+30;c.msg=b('Àj,B×A×GtyQUÛJKzU.')end
else c.fuel=c.fuel-I(80/c.n*({0.85,1,1.4})[g])end
if c.fuel<=0 then
c.fuel=25
if c.m=='plane'then c.late=c.late+90;c.load=D(0,c.load-40);c.used=c.used+90;c.msg=b('Ğ‘ÅCNG÷J^ÊSWKBHïáGĞ‘eéæJ^ oz.')
else c.late=c.late+60;c.used=c.used+60;c.msg=b('Ğ‘eìŞhGĞ§y JB MUNEwKPULRIT.')end
end
if v(100)<=aI then
local cy=v(3)c.msg=(c.msg and c.msg..' 'or'')..E(b2[c.m][cy])
c.late=c.late+12+v(18);c.load=D(0,c.load-5-v(14))if v(100)<=7 then m.crash(c)end
end
if not d.alive then return true end
if c.m=='bus'and k.town then local j=v(9)-4;c.pax=U(c.pax+j,2,40)end
c.i=c.i+1
if c.i>c.n then
c.i=c.n;c.over=1
if c.m=='train'then c.fin={w=v(3),s=v(3),wx=c.wx}elseif c.m=='plane'then c.fin={w=v(4),g=1}else m.arrive()end
return true
end
bk(c)if v(100)<=55 then
local r=v(4);if r==c.last then r=r%4+1 end
c.ev=r;c.last=r
end
return true
end)end
function m.answer(g)local c=m.cur
local r=c and c.ev and aW[c.m][c.ev]if not r then return false end
return A.tx(function()c.ev=nil;c.msg=E(r[g+1][3]);a3(c,r[g+1][2]);return true end)
end
function m.brake(g)local c=m.cur;local B=c.fin
local ax=U(4-I((B.w+B.s+(B.wx>1 and 2 or 0))/2.4),1,3)return A.tx(function()c.fin=nil
if g==ax then c.load=M(100,c.load+6);c.msg=b('ö×JKPAKPGşÆÜ[ÉåF.')
elseif g<ax then c.late=c.late+8;c.msg=b('ÿHiJÓTLQJçCPEÙ^ ~ZjRNI.')else c.load=D(0,c.load-22);c.msg=b('ÀEJCPE^K@AS=GĞ§i[ÆQJCY.');if g-ax>1 and v(12)==1 then m.crash(c)end end
if a.person.alive then m.arrive()end
return true
end)end
function m.land(g)local c=m.cur;local B=c.fin
return A.tx(function()if g==5 then
if c.fuel<12 then a.err=b('äAHEçÄDV@Ëde=.');return false end
c.fuel=c.fuel-10;c.late=c.late+8;B.w=v(4);return true
end
c.fin=nil
local bD=(g-B.w)%4
if bD==0 then c.load=M(100,c.load+8);c.msg=b('÷JİÖAOIWYWMAçrXGÀyëÏ XJ.')elseif bD==2 then c.load=D(0,c.load-25);c.msg=b('öOP HMABÙGtX @ÖXWZÃIDV@ÖX.');if v(100)<=5 then m.crash(c)end
else c.load=D(0,c.load-10);c.msg=b('Ğ‘Y]AOPG÷J^RTìz,QH^KÄS,QHQÑ‰JuLBJ.')end
if a.person.alive then m.arrive()end
return true
end)end
function m.arrive()local c,o,d=m.cur,af.current,a.person
local aZ=c.back and c.h or c.to
local a6=D(1,I(c.used/60))if o then o.leaveUntil=x()+W(a6/12)+6 end
d.energy=D(8,d.energy-I(c.z*0.7))c.at=1;c.over=nil;c.used=0
m.quiet=true
local V=b3.ride(a6,'ride',p.Cities()[aZ].cells[1])m.quiet=nil
if not V or not d.alive then m.cur=nil;return end
m.km=m.km+c.d*10
if not c.back then
c.z=0;a.Items.syncHousing()a.screen='run'return
end
local au,R=c.late,3
if au>25 then R=R-1 end;if au>90 then R=R-1 end;if c.load<75 then R=R-1 end;if c.load<45 then R=R-1 end
if c.m=='call'then R=c.stars and D(0,c.stars-(R<2 and 1 or 0))or 0 end
R=D(0,R)local bE=I(c.pay*({0.2,0.6,1,1.35})[R+1])m.n=m.n+1;m.best=D(m.best,c.d*10)d.cash=d.cash+bE
local k=({b('Ğ ÊÒdY.'),b('şJ,L ~T.'),b('Ğ¥ .'),b('Ğ  MQò&.')})[R+1]
k=k..' '..(au>5 and b('ú[UWáÙs')..au or b('ö'))..'. '..E(bW[c.m])..': '..c.load..'%. '..b('Ğ  ')..a.dollars(bE)..'.'if o then
o.leaveUntil=0;o.shiftsDone=M(6,(o.shiftsDone or 0)+U(I(a6*2/8),1,4));o.lastShiftDay=x()
local bM=1+R;X.gainCraft(d,o.craftId or 19,bM);k=k..' '..X.craftName(o.craftId or 19)..' +'..bM..'.'end
if m.n%6==0 and m.n<=18 then k=k..b(' öwPJ rQ[*Ò.')end
a.log(b('Ğ '),p.title(p.Cities()[c.to])..'. '..k)
m.cur=nil;m.last=(c.msg and c.msg..' 'or'')..k
a.Items.syncHousing();a.screen='run'end
function m.home()local c,d=m.cur,a.person
if not c or not c.at then return false end
if d.energy<30 then a.err=b('÷=ã~Êou:DT 30dEN.');return false end
if(a.hour or 8)>16 then a.err=b('äò ÇÊNGĞ£E.');return false end
return A.tx(function()local n={};for g=#c.path,1,-1 do n[#n+1]=c.path[g]end
c.path,c.back,c.at,c.i,c.clock,c.fuel,c.z,c.st,c.msg,c.ev=n,1,nil,1,a.hour,100,0,60,nil,nil
if c.pax then c.pax=5+v(16)end
bk(c);a.screen='run'return true
end)end
function m.locked()return m.cur~=nil and not m.cur.at end
local function cD(c)local cv=a.oy;a.oy=0
local bu=c.at and#c.path or M(#c.path,W((c.i-(c.over and 0 or 1))*(#c.path-1)/c.n)+1)
local bF=p.travel(c.path,bu,c.m=='plane')local q,h=bF(c.path[bu])if c.m=='plane'then
local bi,z=bF(c.path[#c.path]);local w=D(1,((bi-q)^2+(z-h)^2)^0.5)for g=34,M(w,420),22 do local l,C=q+(bi-q)*g/w,h+(z-h)*g/w;local r,B=l+(bi-q)*12/w,C+(z-h)*12/w
if l>2 and l<478 and r>2 and r<478 and C>90 and C<425 then for n=-1,1 do a.line(l,C+n,r,B+n)end end end
end
a.cut(q-30,h-21,60,36);a.box(q-30,h-21,60,36);a.box(q-29,h-20,58,34);a.pic(c.m,q,h-3)a.cut(0,0,480,84);a.cut(0,428,480,372);a.ink(0,428,480,3)a.oy=cv
end
local function a4(q,h,a7,z)a.text(q,h,a7,150,15);a.box(q+136,h+2,84,12);if z>0 then a.ink(q+138,h+4,W(80*M(100,z)/100),8)end
end
local function cc(c)local T=W(c.clock)%24;local F=W(c.clock*60)%60;return(T<10 and'0'or'')..T..':'..(F<10 and'0'or'')..F end
local b_={{'Ğ¢'},{'ú'},{'Ğ‘'}}local bS={{'ù'},{'ö '},{'ù '}}
local bY={{' '},{' '},{' õ'},{' '}}local function a_()local c,o=m.cur,af.current
if not c then
local F=m.mode()if not F then a.screen='jobs';return end
a.header(F=='call'and b('ö  õ')or b('Ğ '),b('óÔjEq r ')..m.n..b(',  ')..m.km)
local h=80
if m.last then h=a.wrap(m.last,h,444,24,7)+12 end
local _=m.offers()if#_==0 then a.wrap(F=='plane'and b('şÄ ÑEEiQMDO.')or b('úõ[ÇØ[ F:DRêÌEÇBZBßÖ.'),h,444,26)end
for g,s in ipairs(_)do
a.card(8,h,464,96,function()m.last=nil;m.start(s)end)a.bold(18,h+8,p.title(p.Cities()[s.to]),290,22);a.bold(330,h+8,a.dollars(s.pay),110,22)a.text(18,h+40,s.d*10 ..b('çqARÙBHEÙÉy ')..s.h,430,18)
a.text(18,h+66,F=='call'and E(bo[o.craftId])or F=='lorry'and b(': ')..E(aM[s.g])or F=='train'and b('yëÅB×')or F=='bus'and b('R×TMáQwE')or b('yëÏLQ&'),430,17)
a.text(446,h+34,'â€º',20,24)h=h+104
end
if h<560 then a.wrap(F=='call'and b('şEÊAfÁoBá,^ÈNK~OB]ÁKX ÄMáGîd@OÓAKhFKÚ,ÜÇSpËLC~&,LB~@.')or b('ö rÊAfÁoBá:BYEF,QS[Wõê^wEGöÉÌEViTpPFhLQFGÿ rC~BP X@.'),h+8,444,22,4)end
a.bottom(a.go('jobs'))return
end
local aZ=c.back and c.h or c.to
cD(c)a.header(p.title(p.Cities()[c.back and c.to or c.h])..' - '..p.title(p.Cities()[aZ]),c.at and b('')or cc(c)..' Â· '..E(b5[c.wx])..b('qR×Xuç ')..c.d*10-W(c.d*10*(c.i-1)/c.n))
if c.at then
a.wrap((c.msg and c.msg..' 'or'')..b('îAÌEV')..p.title(p.Cities()[c.to])..(c.late>5 and b(',R[UVáÙs')..c.late or b(', '))..'. '..b('ùzR~eGĞœTQF,^NÎ =YLAPÙFhA oàUCÖKÚ.'),422,444,20,7)
if c.todo and a.Hands then a.btn(8,548,464,60,b('öFhpKX'),function()if a.person.energy<15 then a.err=b('÷=ã~CPfUo:DT 15dEN.')else A.tx(function()return a.Hands.start()end)end end)end
a.btn(8,616,228,62,b('ú '),c.todo and function()a.confirm(b('Ğ£F,ÇAupKX?'),b('öy [JGÿ &YÊæQÖDVZ~.'),m.home,b('Ğ£'))end or m.home)
a.btn(244,616,228,62,b('úirFÌE'),function()a.open('place',1)end)a.bottom(function()a.open('place',1)end)return
end
a.text(16,418,c.late>5 and b('ú@OWás')..c.late or c.late<-5 and b('ôÒ^Ès')..-c.late or b('tÓUõ'),220,17)
if c.pax then a.text(246,418,b('öBXÚs')..c.pax,220,17)elseif c.m=='lorry'then a.text(246,418,b('öÁ: ')..E(aM[c.back and c.g%#aM+1 or c.g]),224,17)end
local bg=c.m=='train'and a.year<1956
a4(16,440,c.m=='lorry'and b('Ğ“ ø')or c.m=='train'and b('À')or b('ş'),c.load)
a4(246,440,bg and b('À')or b('Ğ¢'),bg and c.st or c.fuel)a4(16,460,b('Ğ£×XF'),c.z)a.line(14,482,466,482)local h=488
if c.msg and not c.fin then h=a.wrap(c.msg,h,444,19,3)+4 end
if c.ev then
local r=aW[c.m][c.ev]h=a.wrap(E(r[1]),h,444,22,4)+8
for g=1,2 do a.btn(8,652+(g-1)*62,464,58,E(r[g+1][1]),function()m.answer(g)end)end
return
end
if c.fin then
local B=c.fin
if c.m=='train'then
h=a.wrap(b('öPfCPEG÷× ')..E(({{'Á'},{''},{'Á'}})[B.w])..b(',  ')..E(({{''},{''},{''}})[B.s])..b(',  ')..(B.wx>1 and b('')or b(''))..b('GĞ§d*ÒAåL ÔLÉ irWoÓVHi.'),h,444,24,5)+10
for g,j in ipairs({{'Ğ£BÛÑ„I,L[zM'},{'Ğ£AÕMÅ'},{'Ğ£BiSCPE='}})do a.btn(8,594+(g-1)*60,464,56,E(j),function()m.brake(g)end)end
else
h=a.wrap(b('öUQXGöOPKO ')..E(bY[B.w])..b('G÷hİÖAOIG÷ MYBHEÆRKOW[Lò.'),h,444,24,4)+10
h=586
for g,j in ipairs({{'ù^BP'},{'ù '},{'ù õ'},{'ù '}})do a.btn(8+(g-1)%2*236,h+W((g-1)/2)*62,228,56,E(j),function()m.land(g)end)end
a.btn(8,h+124,464,54,b('öHEçÄq HJ] -10'),function()m.land(5)end)
end
return
end
local k=bh(c)local l={}if k.hill>0 then l[#l+1]=b('')end
if k.wood>0 then l[#l+1]=b('')end
if k.water>0 then l[#l+1]=b('')end
if k.river and c.m~='plane'then l[#l+1]=b('')end
if k.night then l[#l+1]=b('')end
if k.town then l[#l+1]=b(' ')..p.title(p.Cities()[k.town])end
h=a.wrap(b('ö: ')..(l[1]and table.concat(l,', ')or b('E=wEï'))..'.',h,444,24,2)+4
h=606
for g=1,3 do
local q=8+(g-1)*156
a.card(q,h,152,96,function()m.go(g)end)
a.bold(q+4,h+8,E((c.m=='plane'and bS or b_)[g]),144,20,true)a.text(q+4,h+38,c.m=='plane'and(c.wind[g]>0 and b('OPABÙ ')..c.wind[g]or c.wind[g]<0 and b('OPA X ')..-c.wind[g]or b(''))or m.minutes(c,g)..b(' '),144,16,true)
a.text(q+4,h+66,b(' ')..m.risk(c,g)..'%',144,17,true)end
h=h+104
a.btn(8,h,228,56,b('ÀPØq 15È'),function()if c.z<15 then a.err=b('î Ñ‰ÁDV×J.')else A.tx(function()c.z=D(0,c.z-22);a3(c,{t=15});c.msg=nil;return true end)end end)
if bg then a.btn(244,h,228,56,b('tEÎj'),function()A.tx(function()c.st=c.st+26;c.z=c.z+4;if c.st>100 then c.st=70;c.late=c.late+10;c.load=D(0,c.load-6);c.msg=b('÷@Xç~:CjÁAÇÃ,CyëÏ rJWHéJ.')end;return true end)end)
elseif c.m~='plane'then a.btn(244,h,228,56,b('ÿ Â· $2'),function()if not k.town then a.err=b('Ğ‘e åF H*YAÌE[GäßHjãNVSE[DO.');return end
if c.fuel>85 then a.err=b('Ğ‘L &QX.');return end
if a.person.cash<2 then a.err=b('ù $2.');return end
A.tx(function()a.person.cash=a.person.cash-2;c.fuel=100;a3(c,{t=8});return true end)end)end
end
A.reg('runs',{reset=function()m.cur,m.km,m.n,m.best,m.last,m.day,m.rest=nil,0,0,0,nil,nil,0 end,
extra=function()return{c=m.cur,km=m.km,n=m.n,b=m.best,r=m.rest}end,setExtra=function(q)m.cur,m.km,m.n,m.best,m.rest=q.c,q.km or 0,q.n or 0,q.b or 0,q.r or 0 end,day_step=function()local c=m.cur;if c and c.at and(not af.current or af.current.cid~=c.h or af.current.leaveUntil and x()>af.current.leaveUntil)then m.cur=nil;a.Items.onHexEnter(a.hero)end end,
deal_cards=function(aa)if m.cur then aa[#aa+1]={b('Ğ :APÙFhAÌE ')..p.title(p.Cities()[m.cur.h]),a.go('run')}elseif m.mode()and p.S(a.hero)==af.current.cid then if m.mode()~='call'then aa[#aa+1]={b('îÖA r'),a.go('run')}elseif x()>=(m.rest or 0)and#m.offers()>0 then aa[#aa+1]={b('öy ABz'),a.go('run')}end end
end,screens={run=a_},})
end
