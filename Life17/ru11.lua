local H=L17
do
local b=H.V
local C,Q,I,J,ai=H.math.fl,H.math.min,H.math.max,H.math.round,H.math.clamp
local d=b.L
local u,V,K,aO=b.World,b.Hero,b.Scene,b.EduLaw
local function v(G)return d(G[1],G[2])end
local function F()return b.elapsed or 0 end
local k=K.dice
local ag=12345
local function at(aZ)ag=ag%44488*48271-ag//44488*3399;if ag<=0 then ag=ag+2147483647 end;ag=ag-(b.hr or 1)%100003;if ag<=0 then ag=ag+2147483646 end;return ag/2147483647*100<aZ end
local s={next=40,seen={},msg=nil}
b.Body=s
function s.die(bl,bb)local f=b.person
if not f or not f.alive then return end
f.alive,f.health,f.deathCause,f.deathNote=false,0,bl,bb
aO.checkDeathBio()end
local am={heart={{'Ğ‘ÛUCNø'},{'YTGÎKÃÉ'},1.2,25,nil,{'TôAæ'}},
tb={{'Ğ¢Á'},{'TQG EJ'},2,40,nil,{' Á'}},ulcer={{'Ğ¯ '},{' ÿ'},1.6,45,true,{'ø'}},
tumor={{'ú'},{'VC× ìÄ'},4,80,true,{'ø'}},sugar={{'ş'},{'BAÌİ'},2.6,22,nil,{'WdAV'}},
back={{'Ğ‘ÛX^X'},{'F fJÕá'},0,15,nil,{'  '}},}s.AIL=am
local co={'heart','tb','ulcer','tumor','sugar','back'}local ct={{''},{''},{'Á'}}
function s.yearly(f,c)local i,y=V.age(f),u.city(b.hero)local w=y and y.d or{}local au,j=f.stress or 0,b.Jobs and b.Jobs.current
if c=='heart'then return(i<40 and 0.1 or i<55 and 0.9 or i<70 and 2.8 or 5)*(1+au/60)elseif c=='tb'then return(b.year<1950 and 1.1 or 0.25)*((w.clean or 5)<=4 and 1.6 or 1)*(f.housing=='none'and 3 or 1)*(V.trait(f,'lungs')and 2 or 1)*((f.satiety or 60)<35 and 1.6 or 1)
elseif c=='ulcer'then return 0.9*(au>50 and 2.5 or 1)*((f.satiety or 60)<40 and 2 or 1)elseif c=='tumor'then return(i<40 and 0.1 or i<60 and 0.9 or 2.6)*((w.clean or 5)<=3 and 1.5 or 1)elseif c=='sugar'then return i<40 and 0.12 or 1.1
else return(i>=50 and 3 or 0.4)+(j and j.load==3 and 2.5 or 0)end
end
function s.odds(c,h)local e=b.year
if c=='heart'then return 0,e<1950 and 65 or e<1980 and 80 or 93,0
elseif c=='tb'then if e<1946 then return 34-h*6,45,0 end;return 96-h*4,4,0
elseif c=='ulcer'then return e<1945 and 80 or 93,10,e<1930 and 6 or e<1945 and 3 or 1
elseif c=='tumor'then return ai(J(50+(e-1930)*0.5-h*14),8,85),12,(e<1945 and 6 or 2)+h
elseif c=='sugar'then return 0,e<1923 and 35 or 95,0
else return 10,80,0 end
end
function s.find(f,c)for t,o in ipairs(f.ail or{})do if o.k==c then return o,t end end end
local function aE(o)return(o.h or 0)>F()end
function s.catch(f,c)f.ail=f.ail or{};if not s.find(f,c)then f.ail[#f.ail+1]={k=c,s=1};b.dirty=true end end
function s.treat(c)local f,aa=b.person,u.S(b.hero)local o,t=s.find(f,c)if not o or not aa then return false end
if aE(o)then return false,d('Ğ›OCÿÁ DV.')end
local au,aW=aO.localClinicState(aa)if au~='open'then return false,aW end
local l=s.price(c,o.s)if f.cash<l then return false,d('ù ')..b.dollars(l)..'.'end
if not b.Week.spend(240)then return false,b.err end
return H.tx(function()f.cash=f.cash-l
local bX,cQ,cI=s.odds(c,o.s)local A=k(100)if A<=cI then s.die(c,d('úJø^BAèHĞ¥ÉãÅLRÁGÈ.'));return true end
if am[c][5]then f.energy=I(5,f.energy-40)end
local p=k(100)if p<=bX then table.remove(f.ail,t);s.msg=v(am[c][1])..d(': .')elseif p<=bX+cQ then o.h=F()+182;o.s=I(1,o.s-1);s.msg=v(am[c][1])..d('&W×ISÌHĞ§N× MYBOCXEMpS.')
else o.f=F();s.msg=v(am[c][1])..d('&fMHĞœÒMËZÇÿÁ J.')end
b.log(d('Ğ‘ø'),s.msg)return true
end)end
function s.price(c,h)return J(am[c][4]*(0.7+h*0.3))end
function s.exam()
local f,aa=b.person,u.S(b.hero)if not aa then return false,d('öJAzIÛEÃ]Î.')end
local au,aW=aO.localClinicState(aa)if au~='open'then return false,aW end
if f.cash<8 then return false,d('ú  $8.')end
if not b.Week.spend(120)then return false,b.err end
return H.tx(function()f.cash=f.cash-8;f.exam=F()local l=0
for S,o in ipairs(f.ail or{})do if not o.v then l=l+1;o.v=1 end end
s.msg=l>0 and d('öJ X*ïAå-ÈoÆLHùôW×GE@]RdfL.')or d('öJ MLGMDL ATL&ûĞ“YeüHùZEfXÔ.')
return true
end)end
local aP={leg={{'÷+X^U'},7,2},arm={{'÷+X^ÉT'},6,2},head={{'÷'},2,2},burn={{'ú'},3,1},cut={{'Ğ“T^JX'},3,1},ribs={{'÷+ÄCÁJ'},4,1},
}function s.hurt(f,c,ao)local w=aP[c]if f.inj and f.inj.w>=w[2]then return end
f.inj={k=c,w=w[2]}f.health=I(8,f.health-8*w[3]);f.energy=I(5,f.energy-20)b.log(d('Ğ¢'),v(w[1])..'. '..(ao or''))return v(w[1])..'. '..(ao or'')end
function s.heal()
local f,aa=b.person,u.S(b.hero)local p=f.inj
if not p or p.c then return false,d('Ğ¢JqîCP.')end
if not aa then return false,d('öJAzIÛEÃ]Î.')end
local au,aW=aO.localClinicState(aa)
if au~='open'then return false,aW end
if f.cash<12 then return false,d('ù $12.')end
if not b.Week.spend(120)then return false,b.err end
return H.tx(function()f.cash=f.cash-12;p.c=1;p.w=I(1,math.ceil(p.w*0.6));s.msg=d('ùL*ArAHØÁKDæCA× Ù=O.');return true end)
end
local function cD(f,ab)local ax
local bx=ab and ab.loadToday
local ca=(f.energy or 50)<30 and 1.6 or 1
local j=b.Jobs and b.Jobs.current
if bx and bx>=2 and j and at((bx==3 and 0.1 or 0.035)*ca*(b.Week.tempo=='hard'and 1.4 or 1)*(b.year<1950 and 1.2 or 0.8))then
if k(100)<=4 then return s.die('work',d('÷ëUtfİU*AZwH÷eq@D*A+.'))end
ax=s.hurt(f,({'arm','cut','burn','leg','ribs'})[k(5)],d('÷*ÙI[=HĞ¦ãuJRÓ ')..b.dollars(j.weeklyPay)..'.')
f.cash=f.cash+j.weeklyPay
end
local E,y=b.current(),u.city(b.hero)if(E==12 or E<=2)and b.heat(b.hero)<=2 and at(0.03*ca*(V.age(f)>60 and 2.5 or 1))then
ax=s.hurt(f,k(2)==1 and'leg'or'arm',d('Ğ“WWÁGÜøGADeä.'))
end
if not b.Street and y and not y.ghost and y.d and y.d.safe<=4 and at(0.02*(5-y.d.safe)*(b.Goods and b.Goods.has('safe')and 0.5 or 1))then
if k(100)<=3 then return s.die('crime',d('Ğ¢ÁÄ~òGÏC=zÄH÷VQAOàEfÅ.'))end
local l=Q(f.cash,10+C(f.cash*0.15));if l>120 then l=120 end
f.cash=f.cash-l
ax=s.hurt(f,k(2)==1 and'ribs'or'head',d('ör*AAoJô')..b.dollars(l)..'.')end
if at(0.0006)then
local h=({{'ĞœWO^Î*BÃNÏHÀY N+ ôÖ.'},{'÷ ÜALãÙy~çtÎHĞœ.'},{'Ğ£õGLPGËYH÷ÙsAM+ Ëó*AÏ.'},{'ÀIoÜôÔ+ JUG ìÁRE=.'}})[k(4)]
return s.die('luck',v(h))end
return ax
end
function s.road(cR)local f=b.person
if not f or not f.alive or b.noEvents then return end
if at(cR*0.012*(b.year<1960 and 1.3 or 1))then
if k(100)<=14 then s.die('crash',d('ĞœJ^]GDæÄ~ÉZHĞ§dİU*ÆIÃ16:40.'));return end
b.err=s.hurt(f,({'ribs','head','leg','arm'})[k(4)],d('Ğhi^E].'))end
end
function s.ageRisk(f)local i=V.age(f)return i<50 and 0 or Q(60,1.5*1.1^(i-55)*(1.7-(f.health or 80)/130))end
function s.risk(f)local ao,h={},0
local function r(l,c0,cL)if l>=0.1 then h=h+l;ao[#ao+1]={l,d(c0,cL)}end end
r(s.ageRisk(f),'Ğ²Ğ¾Ğ·Ñ€Ğ°ÑÑ‚','age')for S,o in ipairs(f.ail or{})do
if o.v or o.s>=2 then local w=am[o.k];if w[3]>0 and not aE(o)then r(o.s==3 and Q(90,w[3]*40)or o.s==2 and w[3]*9 or w[3]*2.5,b.lower(v(w[1])),b.lower(v(w[1])))end end
end
local j,y=b.Jobs and b.Jobs.current,u.city(b.hero)if j and(j.load or 1)>=2 then r((j.load==3 and 1 or 0.35)*(b.Week.tempo=='hard'and 1.4 or 1),'Ğ¾Ğ¿Ğ°ÑĞ½Ğ°Ñ Ñ€Ğ°Ğ±Ğ¾Ñ‚Ğ°','dangerous work')end
if(f.health or 80)<40 then r((40-f.health)*0.8,'ÑĞ»Ğ°Ğ±Ğ¾Ğµ Ğ·Ğ´Ğ¾Ñ€Ğ¾Ğ²ÑŒĞµ','poor health')end
if(f.illness or 0)>=2 then r(f.illness*12,'Ñ‚ÑĞ¶Ñ‘Ğ»Ğ°Ñ Ğ±Ğ¾Ğ»ĞµĞ·Ğ½ÑŒ','a serious illness')end
if(f.satiety or 60)<20 then r(15,'Ğ³Ğ¾Ğ»Ğ¾Ğ´','hunger')end
if f.housing=='none'and not f.tent then r(4,'Ğ½Ğ¾Ñ‡Ñ‘Ğ²ĞºĞ¸ Ğ½Ğ° ÑƒĞ»Ğ¸Ñ†Ğµ','nights in the open')end
if y and y.d and y.d.safe and y.d.safe<=4 then r((5-y.d.safe)*0.22,'Ğ¾Ğ¿Ğ°ÑĞ½Ñ‹Ğ¹ Ğ³Ğ¾Ñ€Ğ¾Ğ´','a dangerous town')end
r(0.6,'ÑĞ»ÑƒÑ‡Ğ°Ğ¹','chance')table.sort(ao,function(g,e)return g[1]>e[1]end)return Q(99,h),ao
end
local function cH(f,ab)if not f.alive then return end
if f.inj then f.energy=I(0,f.energy-5*aP[f.inj.k][3])end
for S,o in ipairs(f.ail or{})do if o.s>=2 and not aE(o)then f.energy=I(0,f.energy-(o.s==3 and 10 or 4))end end
if b.noEvents then return end
local h=cD(f,ab)if h and ab and not ab.stopReason then ab.stopReason=h end
end
local cf={'b_side','b_heart','b_gas','b_river','b_mush','b_dog','b_roof','b_bone'}local function a0(f,ab)if not f.alive then return end
local function ax(h)b.log(d('Ğ—'),h);if ab and not ab.stopReason then ab.stopReason=h end end
local p=f.inj
if p then
if not p.c and(p.k=='cut'or p.k=='burn')and at(b.year<1943 and 14 or 6)and(f.illness or 0)<2 then f.illness=2;ax(d('ß[ÏL*HùîeRJ.'))end
p.w=p.w-1
if p.w<=0 then
f.inj=nil
if not p.c and(p.k=='leg'or p.k=='arm')and k(100)<=30 then
local l=p.k=='leg'and 2 or 3;f.stats[l]=I(1,f.stats[l]-1)ax(v(aP[p.k][1])..d('&FÙIiÏH')..V.statNames()[l]..' -1.')else ax(v(aP[p.k][1])..d(': .'))end
end
end
if b.noEvents then return end
if at(s.ageRisk(f)/52)then
return s.die(V.age(f)>=65 and'age'or'heart',V.age(f)>=65 and d('öE=GÃÏ~MDQHùBDWCİLï=S~è.')or d('÷NøCİU*ÙI[YGMsAuUE.'))
end
for S,c in ipairs(co)do if not s.find(f,c)and at(s.yearly(f,c)/52)then s.catch(f,c)end end
for S,o in ipairs(f.ail or{})do
local w=am[o.k]if aE(o)then
elseif o.s==3 then
f.health=I(5,f.health-1)if w[3]>0 and at(w[3])then return s.die(o.k,d('Ğ‘W×IBÛChGÒ=XU.'))end
elseif at(o.k=='tumor'and 4 or 1.3)then
o.s=o.s+1;o.v=1
ax(v(w[1])..': '..v(w[2])..'. '..(o.s==3 and d('Ğ­ÈîCÒ^O.')or d('÷åKMTPáRJ.')))end
end
if F()>=s.next and u.S(b.hero)then
local z=s.find(f,'heart')local aV={}for S,c in ipairs(cf)do if c=='b_side'and not s.seen[c]and k(4)==1 or c~='b_side'and(not s.seen[c]or F()-s.seen[c]>900)then aV[#aV+1]=c end end
local c=z and z.s>=2 and not aE(z)and k(3)==1 and'b_heart'or aV[1]and aV[k(#aV)]
if c=='b_heart'and not z and(V.age(f)<48 or k(3)>1)then c=nil end
if not c then s.next=F()+60 elseif K.push(c,{c=u.S(b.hero)})then s.seen[c]=F();s.next=F()+80+k(110)end
end
end
local function a6(i)local au=i.c and aO.localClinicState(i.c);return au=='open'end
local function av(bA,bl,bb,Z,bc)return function(f,i)local l=type(bA)=='function'and bA(f,i)or bA
if k(100)<=l then s.die(bl,v(bb));return v(bb)end
return K.fx(f,type(Z)=='function'and Z(f,i)or Z,i)..(bc and' '..v(bc)or'')end
end
local function c4(c)return function(f)return s.hurt(f,c)or''end end
K.ext.hurt=function(f,G)return s.hurt(f,G)end
K.add({b_side={t={'ıWÍJh'},x={'ùõ ËÕÆ&JBOq@BÈÏHı qÏIDL Û.'},
o={{{'ö ÛOøGèrCj$30'},function(f,i)if f.cash<30 and a6(i)then f.cash=0 elseif f.cash>=30 then f.cash=f.cash-30 end
local l=a6(i)and(b.year<1945 and 3 or 1)or 12
if k(100)<=l then s.die('side',d('şEJøAfP*Eè.'));return''end
f.energy=20;return K.fx(f,{health=-6,stress=6},i)..(a6(i)and d(' ĞeøSHĞ¥É MTL àEÃCAs* oJ.')or d(' Ğ‘ÛOød+ VG×L Ñ„QN [çU DWHÀZ×.'))end},
{{'Ğ“QñANO'},av(30,'side',{'Ğ“Qq[eøKfÌHĞ­ÈXõKGÈËZLGFCGÈËZL.'},{health=-20,stress=8},{'úD*HöJAM+ XLAÑÈ+ AMË*AÛCëtfÅP.'})}}},
b_heart={t={'Ğ¢zIÃÉ'},x={'ùBzOøCÉ DLE=w PHĞ›h^ÉñîGò*BYKO.'},o={{{'÷zIAÇ[MÿIj$20'},function(f,i)f.cash=I(0,f.cash-20);if k(100)<=(a6(i)and(b.year<1960 and 8 or 4)or 18)then s.die('heart',d('À+ÿILBEzOøHùCuLBYíÑë.'));return''end;s.catch(f,'heart');local o=s.find(f,'heart');o.v=1;return K.fx(f,{health=-18,stress=5},i)..d(' úTLH÷NøCòIXENIAS.')end},
{{'şAEhÜ'},av(28,'heart',{'ıõ XôÃoGîCMÁÕ.'},function(f)s.catch(f,'heart');s.find(f,'heart').v=1;return{health=-25}end,{'şôAàÔHĞ£FRÁ ENGÒ.'})}}},
b_gas={t={'÷JÄ~o'},x={'ö çf=KÈô+GÈôÙsäãMHĞ¢wUGM Éy~ä.'},o={{{'ÀÙVŞy'},av(14,'fire',{'Ğ­È f.'},{hurt='burn',stress=8},{'Ğ­È fZwãHĞ‘F~MñV.'})},
{{'úÜIÒAÖ'},{stress=3,fame=2},{'úTLÙGH÷Ùs uÅáGÒCë.'}}}},b_river={t={'ıitræä'},x={'ĞœLñËL*ïM YÄ~İHùF DKAZVVHöYBWYX.'},
o={{{'À'},av(function(f)return I(2,12-f.stats[2]-C(f.energy/20))end,'river',{'ĞœLçRRWÕô[İäH÷ÓAfÖJÆHĞ•EXZKM+R =Gó=GàEX.'},{fame=15,mood=14,energy=-25,health=-5},{'ĞœÇLA=Åõ U*Bh F.'})},
{{'ıÕIóÁç'},{fame=5,mood=5,energy=-8},{'öNÁñWVQBrVàEJoHĞ¥P*.'}},{{'ÀÇF'},{fame=-3,mood=-8},{'ödAzIFHöëÿ* Ü.'}}}},
b_mush={t={'Ğ‘QGæä'},x={'÷Ùs ìÁrpqiZHúíMSQÒJÖHûĞ¯ ëäCõ IwüGTLãÙsG@]qhøP.'},
o={{{'À Á'},av(7,'food',{'÷ÙsB@TL&wqJÖ~i fİLá.'},function(f)if k(3)==1 then f.illness=I(f.illness or 0,2);return{satiety=-20}end;return{satiety=30,mood=8}end,{'÷ TåyREoPQUHÀAE.'})},
{{'ıJÖRFS'},{satiety=22,mood=5},{'÷Ùs hSQÒMÉ* Løw RÆT.'}}}},b_dog={t={'Ğ§î^uT'},x={'÷uñrU~[pCç*BhrBUqABEÅÓHß[LeT.'},
o={{{'Ğ£WéÏKj$15'},function(f,i)if f.cash<15 then b.err=d('ùîÒ$15HĞœÒ@^dË.');return false end;return K.fx(f,{cash=-15,energy=-10,stress=5},i)end,{'÷]tWZH÷uçRdòIXÁCLñAòÖ òYSCÔø.'}},
{{'ÀFIAo'},av(9,'rabies',{'Ğ§N× ÊøRdÆLÆIDT[YHĞ‘EMU.'},{hurt='cut'},{'÷uñËDEQBHĞ‘hV.'})}}},
b_roof={t={'ı Á'},x={'ıÍFÒ[MçHĞ›zOøBzGIÿÁ ÁGDN ìÁKÃVó.'},o={{{'Ğ—L×IÓ+'},av(function(f)return I(1,5-C(f.stats[3]/2))end,'fall',{'ıÜRdMOÔH÷RQ ]CMÑŠÁ.'},function(f)return k(12)>f.stats[3]+3 and{hurt='leg'}or{mood=10,energy=-15}end)},
{{'ÀYDŞë'},{mood=-3},{'ı qëãJ CÑ„O.'}}}},b_bone={t={'Ğ X^yD'},x={'úsGÿTGAÉ AÕGATPH÷ÙsAEDWqËWõKMŞEMY.'},
o={{{'÷ÇEDW'},av(1,'bone',{'ú MYCM*AÿÁ ÕHÀ@+ oV*.'},{health=-5,stress=6},{'ÀZ uRroAëGÈyDIVQBÃJÑ„.'})},
{{'ØzI+'},av(5,'bone',{'Ğ¥ yDAfMGh å.'},{health=-9,satiety=5},{'ÀFHĞ©çRdr M fhV.'})}}},
})local function aJ()local f=b.person
local A,ao=s.risk(f)b.header(d('Ğ—'),b.years(V.age(f))..d(' jsQ ]^')..V.healthCap(f))b.bar(76,d('Ğ—'),f.health,100)b.bold(16,108,d('Ğ ÆtNVIBY&')..(A<1 and'<1'or tostring(J(A)))..'%',448,22)
local h=''for c=1,Q(4,#ao)do h=h..(c>1 and', 'or'')..ao[c][2]..' '..(ao[c][1]<1 and'<1'or tostring(J(ao[c][1])))end
local e=b.wrap(d('Ğ˜ àEÌhVá&')..h..'.',138,444,22,2)+6
b.line(14,e,466,e);e=e+8
local function W(bp)return function()local ae,E=bp();if not ae then b.err=E or d('÷ .')else b.err=s.msg end;s.msg=nil end end
if(f.illness or 0)>0 then
b.card(8,e,464,58,b.go('clinic'));b.bold(18,e+6,V.illName(f.illness),420,19);b.text(18,e+32,d('ËDB*A:RJ *ATDÏ'),420,16);b.bold(446,e+12,'â€º',22,26);e=e+64
end
if f.inj then
b.card(8,e,464,58);b.bold(18,e+6,v(aP[f.inj.k][1]),300,19);b.text(18,e+32,d('oÁKN× =Å&')..f.inj.w..(f.inj.c and d(' Â· ')or''),310,16)if not f.inj.c then b.btn(344,e+6,122,46,d('Ğ“ Â· $12'),W(s.heal))end
e=e+64
end
local bC=0
for S,o in ipairs(f.ail or{})do
if(o.v or o.s>=2)and e<540 then
bC=bC+1
b.card(8,e,464,58);b.bold(18,e+6,v(am[o.k][1])..' Â· '..v(ct[o.s]),320,18)b.text(18,e+32,aE(o)and d('SÌGÿÁ =&')..o.h-F()or v(am[o.k][2]),320,16)
if not aE(o)then
b.btn(344,e+6,122,46,d('Ğ›'),function()local a,z,w=s.odds(o.k,o.s)b.confirm(v(am[o.k][1]),b.upper(v(am[o.k][6]))..', '..b.dollars(s.price(o.k,o.s))..d('HöKZw&')..a..d('%G=K[MY&')..Q(100-a,z)..'%'..(w>0 and d('HĞ ÆtNVI[DW&')..w..'%'or'')..'.',W(function()return s.treat(o.k)end),d('Ğ›'))
end)end
e=e+64
end
end
if bC==0 and not f.inj and(f.illness or 0)==0 then e=b.wrap(d('ödOàEfDVHĞ­È]GÒ=@pCW×AXLBWP&JéY DKËAÙ@.'),e+6,444,24)+8 end
b.btn(8,610,228,62,d('ú Â· 2 , $8'),W(s.exam))b.btn(244,610,228,62,d('Ğ‘ø'),b.go('clinic'))if f.exam then b.text(16,582,d('ÀÙsO~Ù@ =~Xo&')..F()-f.exam,448,17)end
b.bottom(function()b.open('hero',1)end)end
H.reg('body',{reset=function()s.next,s.seen,s.msg=40,{},nil end,day_step=cH,week_end=a0,extra=function()return{n=s.next,l=s.seen,r=ag}end,setExtra=function(g)s.next,s.seen,s.msg=g.n or F()+20,type(g.l)=='table'and g.l or{},nil;ag=g.r or ag end,
screens={body=aJ},})
end
do
local b=H.V
local I,Q,J,ai=H.math.max,H.math.min,H.math.round,H.math.clamp
local d=b.L
local u,V,K=b.World,b.Hero,b.Scene
local k=K.dice
local function F()return b.elapsed or 0 end
local X={next=12,seen={}}b.Days=X
local function W(l,cO,a5,cP,cF)
return function(f,i)local j=b.Jobs and b.Jobs.current
local G=l==0 and 3+V.craftLevel(f,j and j.craftId or 3)/12 or f.stats[l]local ae=k(11)<=G+1
local y=ae and cP or cF
return d(y[1],y[2])..' '..K.fx(f,ae and cO or a5,i)end
end
K.ext.skl=function(f,G)local j=b.Jobs and b.Jobs.current;if j then V.gainCraft(f,j.craftId or 3,G);return d('ù +')..G..'.'end end
K.ext.raise=function(f,G)local j=b.Jobs and b.Jobs.current
if j then j.basePay=(j.basePay or j.weeklyPay)+I(1,J(j.weeklyPay*G/100));j.weeklyPay=b.Jobs.effectivePay(f,j.basePay,j.craftId or 3);return d('Ğ–LZCòI')..b.dollars(j.weeklyPay)..d('é=Åõ.')end
end
K.ext.fine=function(f,G)local j=b.Jobs and b.Jobs.current;local l=Q(f.cash,I(2,J((j and j.weeklyPay or 20)*G/100)));f.cash=f.cash-l;return d('ö ')..b.dollars(l)..'.'end
K.ext.bonus=function(f,G)local j=b.Jobs and b.Jobs.current;local l=I(2,J((j and j.weeklyPay or 20)*G/100));f.cash=f.cash+l;return d('À ')..b.dollars(l)..'.'end
K.ext.sack=function()if b.Jobs.current then b.Jobs.quit();return d('öd× J@HĞ—B@J@UCoP*.')end end
K.add({d_cow={t={'ı]BÌ'},x={'ıLSqfoÜÔGAĞ—pñBÃD]qMHĞ­Èfòh^Á MT.'},
o={{{'şÇAz'},W(3,{skl=3,bonus=10},{energy=-18,mood=-4},{'Ğ—pñMBBpy~GTtBX=.'},{'Ğ¢AÉBÏÉ MHöJBĞ—pT.'})},
{{'ÀiPïÕ'},{stress=5,fame=1},{'Ğ¥RÕ AMTL õ KMHĞ•qàEÎÒÖL.'}}}},d_hail={t={'Ğ¢  õ'},x={'ù MwRDÁK^DXH÷eEyeEASHşE^Mè.'},
o={{{'÷ÇeEEMs='},W(2,{bonus=35,energy=-25},{energy=-30,health=-4},{'ÀÙsORRÑŠL M ÜRzCròÏ~T.'},{'ÀFôGõè^U.'})},
{{'ùÜGÈÔGAP'},{energy=-8,skl=1},{'ÀWZqÔHşÉ^òI=Kæy.'}}}},d_change={t={'Ğ› '},x={'öFéTC[$9 ÛGw WÒHıå-ÈàY^ìÁ +~ASV.'},
o={{{'ÀZÊŞuÑŠO'},{fame=5,skl=2,stress=-4},{'ÀiôVFHùDÿ~TLIDÉT&[XLBUNBçõ.'}},{{'úDŞ'},{cash=9,mood=-5},{'ùBÑAeAdç*AHö åKCeIàEoôÃu.'}},
{{'úÇÕ'},{rec=1,skl=1},{'Ğ¥íòÊSL hdAM@Q [hROPQ=.'}}}},d_queue={t={'ÀÙs^J'},x={'ùB*CY[BMGAÏCNPïT~BÏ.'},
o={{{'À+ŞAËÇ]qL'},W(5,{bonus=20,skl=3},{stress=8},{'úBôZÛÄHúRãMGÉéOGÈLA.'},{'Ğ¢òIqTEEMqAEZqEh.'})},
{{'Ğ‘FŞV'},{skl=1,mood=4},{'ĞœVBDLB[æFHĞ•Á M+ MTLAMçPQ.'}}}},d_press={t={'Ğ—tf@'},x={'÷ëUtKXGwRJHĞœDN ZpS&ûß@VGAÌUüHÀÌípS.'},
o={{{'úDUŞAËóS'},W(0,{raise=4,skl=3},{fine=15,stress=5},{'Ğ¢æÿ[RLHĞ•ÿÁ èGALRQ dMÚIEø.'},{'ùàEfXÔHö CÌLBZøBDJ.'})},
{{'ß@ÇL'},W(6,{bonus=20},{hurt='arm',stress=8},{'úÙHĞ—tRNqDL æO *AdìÖÔ.'},{'öLRÁ-ëAÖQ MÚ.'})}}},
d_plan={t={'ùIòs ÌU'},x={'şEyøBÊøBäGEÌ[iDBHĞ§OtîCDK[DO=.'},
o={{{'úDPïEJ'},{bonus=45,energy=-35,stress=8,skl=2},{'Ğ¢iDBòh^VLIÖBÃÚIJHĞ•Á MÆLA.'}},{{'Ğ£ '},{mood=5,stress=3},{'ÀÌãÅLA×RrAòI]hõïI.'}}}},
d_night={t={'ù '},x={'ö AèBUADP&Fd[pG=GIYXG]Bå.'},o={{{'Ğ•'},W(0,{fame=10,skl=4,energy=-25,mood=12},{energy=-30,stress=12,skl=3},{'şÏTGAzHùLAh =G@^ÒAfZw MYS.'},{'Ğ‘EÉUGJ*ÆIshHĞ¥ñTLBGd~fMó*.'})},
{{'ÀÙÇçNç'},{stress=4,fame=-2},{'ĞçNñóÕÌIrÁ+ AÛCf@iKhéÌo.'}}}},d_hen={t={'Ğ“UJ rò'},x={'ÀøeK]ÃAseHözE= íDK[DW õ çiøHıiøB@iK[hrrX.'},
o={{{'öÚIçiø'},{mood=10,satiety=15},{'ú[ÁKRr[çfATCEPKÿÁ J.'}},{{'úDŞrF u'},{fame=6,stress=-5},{'ùBÔøCòIÌõáHıiøBå.'}}}},
d_dunce={t={'Ğ— '},x={'Ğ¥~Otæ* oÎG@põRdÓAæLANHĞ * =J*UGÒJ.'},
o={{{'ØOPïrO MCFZ'},{skl=4,energy=-14,fame=3},{'öÊU~íìÁRÓ J*UCæOCAMË* VJIMWÿ.'}},{{'ÀİŞFqAoPá'},{stress=3},{'úíìÖttFTHödtÑå~ëtAfìÖÔ.'}}}},
d_mother={t={'Ğ YSQOø'},x={'ĞœÇ@ÔOødæÍÆJŞVÁçHú[ìBryGÃCå-ÈO.'},o={{{'Ğ£DFŞzÕõ òÊÎ'},W(5,{skl=3,rec=1},{stress=10},{'şÏñLB[ÚHúTLÙG[ËDENVIfBåKVó.'},{'Ğ¢òIhRhõKtæpRzCrå~y.'})},
{{'Ğ˜JŞAÚIç'},{cash=12,mood=-6},{'Ğ¢Ó ôArøÓHşÏñòzLB]Pá.'}}}},d_case={t={'ùuÄ~VQ'},x={'şQEMAÖJUGÒdXôÆG@]CÁ eVHĞ•EÅAÛEdAh è.'},
o={{{'úÇÆE'},{fame=8,skl=3,stress=8},{'şQEËJÔHùBsõÿ~=ÅCRÓ ìôFCAË*AûåGzUğ'}},
{{'ÀFŞ[=Eè'},{bonus=60,stress=14,mood=-8},{'öJÔHĞ§~r M TVáRÓ pä.'}}}},d_rumor={t={'Ğ“p~PNL'},x={'Ğ˜DOtVGÈÃCÊHù+N YKÃÇN× èGQOtusÍrs].'},
o={{{'Ğ£VIËóŞAXPP'},W(6,{fame=12,raise=5,skl=4},{fame=-6,fine=20},{'ÀÊtHĞ¢òI[QOøCUÖ~QOtADÜ~ÊéCM D+.'},{'Ğ­ÈãHĞœQOtìÁRÓ rAÏP.'})},
{{'ú'},{stress=4,skl=1},{'Ğ§N× =Åõ ÑÈXPLAyçeH÷ yRãZCûÊğ'}}}},d_penny={t={'ùCYSá'},x={'Ğ‘LrfYSï[YXøÇøeZHØB@ÁHöCTL&ûşBWAÏğ'},
o={{{'Ğ˜Çõ U'},W(4,{raise=5,skl=4,energy=-20},{energy=-25,stress=8,skl=2},{'Ğ—BYXøPõ øeÓADôVzBWÌFÃAozSQIæåJ.'},{'ı qY*ÙIÁGFCh.'})},
{{'şWŞÏ'},{cash=-1,stress=2},{'÷ÙHĞ§N× Êø fÙIUhG[CCYXøP.'}}}},d_rider={t={'À  '},x={'÷ëitsÍV~É A@iKÃUHĞ‘*Íq=E[Y.'},
o={{{'ÀDIsV'},{mood=8,stress=-6},{'ùBVÁ+ ÉCíMTL +GCF*áHĞ¢òIÓRBİUT.'}},{{'öŞEJ*Ó'},{skl=1,mood=-5},{'úíMÌY* AMÁ +RWIhàEÉë.'}}}},
d_road={t={'úÑŠ'},x={'Ğœİ oÜGÉ KtzHĞœzÄ~LtMThÍF AËKBÑÈyÑ„V.'},o={{{'Ğ•ÇF'},W(3,{bonus=35,skl=3},{fine=30,energy=-15},{'öYdEDøGÉãGLt.'},{'ùBNsfLtiÕGÈF ^.'})},
{{'÷]RÁDéuÑŠ×'},{energy=-12,skl=1},{'ÀiLAÃÚHĞ“É OçBf]*áGÃ@ÔCKX.'}}}},d_salt={t={'÷'},x={'Ğ‘Í[]tQZGAdÛEÈMW*AR]~JHÀNÖ~JãW* O.'},
o={{{'÷ '},W(0,{skl=5,bonus=25},{fine=20,stress=6},{'ıåTGVXGóeÄRHÀË*Aæø.'},{'Ğ“İAÖ*AõRYqABJÑ„[+MëH÷ İLá.'})},
{{'ùÇàEpä'},W(5,{fame=5,mood=10},{fame=-3,mood=-4},{'ĞœptBV DW+ Ë×*ïAMË* uä.'},{'ĞœptBV DW+RJ*.'})}}},
d_wall={t={'÷ '},x={'úrMThVGÈD[]EÑëB@iK[æçHÀiÁñoJ.'},o={{{'ßuJIAŞoUÏ'},{energy=-30,skl=5,rec=1},{'ı qD[DBGBdV.'}},
{{'ÀYòVITÑ„+'},W(5,{bonus=20},{fine=35,fame=-4},{'ı+Æ^ML*BTÑ„.'},{'ı+Æ^@ÜBTÑ„.'})}}},d_wire={t={'ØYÒM@S'},x={'ödìô[ÚIÕHĞ¥ñ@ÜhÍpõ ó&Ó åCfJ@VGAÓGAÏíÓ.'},
o={{{'À Á'},{energy=-18,skl=4,cash=10,satiety=15},{'ıRNq+ oJ@LGÅ Ap*RrFÓ.'}},{{'Ğ¢ÛEEX'},{skl=1,stress=-2},{'Ğ§N× =ÅõRLAUhHù  [ÚIZGR~Ñ„Ó*.'}}}},
d_bug={t={'ÀÚOøGN'},x={'ÀFJBDLBSÇoPéJHùÈOàEfeGZpKGÈå-Èe.'},
o={{{'úDPïAX'},W(0,{raise=6,skl=5,energy=-20},{energy=-25,stress=10,skl=2},{'ú[oÚHöRD*AÁéJç.'},{'ı M=ÅOqoPBSLIóUGB@éÉ B*J.'})},
{{'öNÕIJõõ'},{skl=2,stress=2},{'À+HĞ§ÈÑÈGfXÍOå.'}}}},d_sweep={t={'ıÛøEÃÔD'},x={'ÀY V~ÕHĞ—W@GrhAûùHAÀ.GXàÎğ'},
o={{{'Ğ˜ÇùHAÀ.'},W(6,{fame=7,cash=15,mood=10},{energy=-8,mood=2},{'ùHXÌHÀHåGÒÃÉ+ +HıÛøEBù.'},{'öÊIJíÆL Aò×X+*áHıÛøEMñR.'})},
{{'÷ÇÃ+'},{cash=30,mood=-7},{'ÀiÁÿtËSL ÖRHĞœÒEAE.'}}}},d_cut={t={'÷ÿ'},x={'ùBÙCÆ&YUEQZñRàE@ÅBWÚHĞ˜RKÃÚOøqTJÎ+.'},
o={{{'ß@ÇëGudfÆL'},W(0,{energy=-15,skl=3},{sack=1,stress=15},{'öÆLAWUDG[@]~OyEfHĞ‘LN^ZÛX.'},{'öÆLAhHÀNtJÖGXãÌ.'})},
{{'ÀAtXLOqMZpS'},W(5,{raise=3,stress=4},{sack=1,stress=12},{'úãÓ ïÑå~ÚOøH÷ÆtMLAz.'},{'ûıt]GÈdÓAoÔüGTL .'})},
{{'Ğ£AÓ+qr@DÄ'},{bonus=250,sack=1},{'örËY*Ap+HúDÊ^@QA[pKroDõ.'}}}},d_strike={t={'÷'},x={'Ğ›õAÖôEp AfÏJÿõáHÀFáKÊÚIËøeZ AäÚH÷@K[h.'},
o={{{'öAAZpŞK'},W(5,{raise=10,fame=8,stress=8},{fine=50,stress=12,fame=5},{'şLAÏwIËøeZGäÚtAèO.'},{'şLAäÚHĞ§õ t=qfL.'})},
{{'÷åÚIEwAWè'},{fine=20,mood=4},{'ùsQ^DOHÀYÉ*ÆIÎCGÈfJZiL YÓ.'}},{{'öNÕïtJ@'},{bonus=30,fame=-8,mood=-8},{'Ğ¦  D~AäHö DWZRÓ M+ WELLA× ÿ.'}}}},
d_invent={t={'ùBu]CSø'},x={'ùõRdìLGTtÅÇhqJ@RÏCDæHùFtz*ï[SøABV.'},
o={{{'ØPeZÇj$25'},function(f,i)if f.cash<25 then b.err=d('ù $25.');return false end;f.cash=f.cash-25;if k(12)<=f.stats[4]then f.cash=f.cash+160;return d('ÀPeKç* oY ãÙs=~DJÄH$160GAhBÑ„Ó*^ry.')..' '..K.fx(f,{fame=5},i)end;return d('úTLÙGÑÈìLAÃ1871 YHĞ¢C[Sø.')end},
{{'úÇXLD'},{raise=5,rec=1},{'ö=*AM XhOw ûVY æåJüHşæp ìL ä.'}},{{'ÀFDEJ@ÇÏCDæ'},{energy=15,stress=-10},{'ÀWRdòIuYdAeIoÚdÔø+.'}}}},
d_cat={t={'ıK[zOø'},x={'Ğ£ óAKyKA@iKëGÈÑÈdML.'},o={{{'ö'},{mood=12,stress=-8,cash=-2},{'úíuÁ +PGÖJRqMqAİLïEÊÄ.'}},
{{'ùpŞBóõ'},{mood=4,cash=-1},{'ùoB EFHúíìÁãVQ.'}},{{'Ğ˜OïAË'},{stress=1},{'úíì =OHùCJ.'}}}},
d_wallet={t={'ıQÁt[T'},x={'ö Á $24GÑ„@JÑ„^uAAÊHöÉ OyGFCW.'},o={{{'ú=DAEÊ'},{fame=4,mood=10,cash=5},{'úÜBuTHĞ—B=RQ íAWELRÓ Éç.'}},
{{'ö '},{cash=24,mood=-8,stress=5},{'Ğ“WIÁRÅ.'}}}},d_lot={t={'Ğ›@NÄ~*V'},x={'ùBÎqsÌõK*VHûÀÙsOGèDÔÖüGZiKTBET.'},
o={{{'ö Â· $2'},function(f)f.cash=I(0,f.cash-2);local A=k(1000);local l=A<=2 and 1000 or A<=30 and 60 or A<=180 and 5 or 0;f.cash=f.cash+l;return l==0 and d('ùCÖJHıBTLGÈëtAL.')or l>=1000 and d('Ğ¢áBWÌF! ıBQ.')or d('ö ')..b.dollars(l)..'.'end},
{{'Ğ› '},{satiety=15,mood=4},{'ÀFRJãJ.'}}}},d_photo={t={'Ğ¤@JÑ„ [ÿ'},x={'úíXÜhVïTõ AËKfPHıåñDK$3G[=RCÖYK=.'},
o={{{'÷'},function(f,i)if b.Past then b.Past.add(d('Ğ¤@JÑ„^[ÿ.'))end;return K.fx(f,{cash=-3,mood=12},i)end,{'öRôÁÄHùBu]CPGudM+ SïÿÁ J.'}},
{{'ÀÙ@VGTtOõïÉ'},{mood=5,stress=-3},{'öÙwIQZtfLAhøÇçHĞœÌ~Ms*.'}}}},d_noise={t={'÷Ùs rÉ'},x={'÷Ùs JhÍHĞ¢Võ =ÅõGòÖCzIUHØBh JÒDP.'},
o={{{'ÀİÇAMZpS'},W(5,{mood=6,stress=-8},{stress=8},{'şZp*Æ&íJVGyBd[J@HĞ¢òIdçèVCEs~U.'},{'úíæ*GÈh JSáGAML çBrJU.'})},
{{'÷ÇÃS'},{mood=10,energy=-8},{'ı MUAJRÊI+HĞœ M*á.'}}}},d_old={t={'Ğ¢Á '},x={'÷ëÉñ=ÁKqÛCHùBÏËrûh Ly?ü @èV&ûĞœfîCVğ'},
o={{{'ş'},{energy=-8,mood=10,fame=2,satiety=12},{'Ğ¨z~ÑëHöãCôOG+BÿÁ VCáAAhe.'}},{{'À '},{mood=-5},{'÷qÁrLHöÓ ífäÕ.'}}}},
d_class={t={'öDæBÖT'},x={'úUÌOAuJõïN× UEVHùBìÌOAìÆT&ûÀiYGXw EÓğ'},
o={{{'À Â· $6'},function(f,i)local A=k(3);return K.fx(f,{cash=-6,stress=-12,mood=A==1 and-2 or 14,rec=A==2 and 1 or nil},i)..' '..(A==1 and d('öCDLAXLOTHödTLGÈå.')or A==2 and d('şÏOtÀVFÃòIæp AMOGÈÎL wqÆP.')or d('şEBMLASQ^Ñ„äHúíåCìÁ.'))end},
{{'ùÆPGÈoÚ'},{mood=-3,energy=5},{'ÀiLAÑ„@JÑ„õHùBD+ DCDKëÔñR =.'}}}},})local bS={[8]={'d_cow','d_hail'},[9]={'d_change','d_queue'},[12]={'d_night','d_hen'},[13]={'d_dunce','d_mother'},[14]={'d_case'},[15]={'d_rumor'},[11]={'d_penny'},
[19]={'d_rider','d_road'},[20]={'d_salt'},[21]={'d_wall'},[17]={'d_wire'},[18]={'d_wire'},[22]={'d_bug'},[10]={'d_sweep'},}for a=1,7 do bS[a]={'d_press','d_plan'}end
local cA={'d_cut','d_strike','d_invent'}local cu={'d_cat','d_wallet','d_lot','d_photo','d_noise','d_old','d_class'}
local function cT(f,ab)local j=b.Jobs and b.Jobs.current
if not f.alive or b.noEvents or not j or(j.weeksWorked or 0)<8 or b.Trip and b.Trip.away()or(b.EduLaw.prisonDays or 0)>0 then return end
local bZ=b.Civic.econState(u.Cities()[j.cid])local aZ=({decline=25,stagnant=12,stable=5,boom=2})[bZ.id]or 5
if(j.tier or 1)>=3 then aZ=aZ*0.6 end
if k(10000)>aZ*10 then return end
local l=j.weeklyPay
local h=d('örJ*&')..(j.employer or'')..d('HöLA=ÅÄ~JÁG')..b.dollars(l)..'.'b.Jobs.quit();f.cash=f.cash+l;f.stress=Q(100,(f.stress or 0)+10);X.off={j.cid,F()+(({decline=42,stagnant=28})[bZ.id]or 14)}
h=h..d(' Ğ¥]CzBÃêCoÚGMñzIÛEËD^J@.')b.log(d('Ğ '),h)if ab and not ab.stopReason then ab.stopReason=h end
end
function X.shut(aa)return X.off and X.off[1]==aa and F()<X.off[2]and X.off[2]-F()or nil end
local function a0(f,ab)cT(f,ab)local aa=u.S(b.hero)if not f.alive or F()<X.next or not aa or(b.EduLaw.prisonDays or 0)>0 or K.q[1]or b.Trip and b.Trip.away()then return end
local j=b.Jobs and b.Jobs.current
local ad={}local function al(c2,l,cN)for S,c in ipairs(c2 or{})do if not X.seen[c]or F()-X.seen[c]>cN then for S=1,l do ad[#ad+1]=c end end end end
if j then al(bS[j.craftId or 3],5,400);if(j.weeksWorked or 0)>=8 then al(cA,1,900)end end
al(cu,1,900)local c=ad[1]and ad[k(#ad)]if c and K.push(c,{c=aa})then X.seen[c]=F()end
X.next=F()+17+k(22)end
H.reg('days',{reset=function()X.next,X.seen,X.off=12,{},nil end,week_end=a0,extra=function()return{n=X.next,s=X.seen,o=X.off}end,setExtra=function(g)X.next,X.seen,X.off=g.n or 0,g.s or{},g.o end})
end
do
local b=H.V
local C,Q,I,J,ai,ar=H.math.fl,H.math.min,H.math.max,H.math.round,H.math.clamp,H.math.abs
local d=b.L
local u,V,K,R,cy=b.World,b.Hero,b.Scene,b.Jobs,b.Transit
local k=K.dice
local function v(G)return d(G[1],G[2])end
local function F()return b.elapsed or 0 end
local n={cur=nil,km=0,n=0,best=0}b.Runs=n
local cm={[32]='lorry',[33]='bus',[35]='train',[36]='train',[60]='plane'}local a1={[12]={'ÛURãQG]AJ'},[15]={'ÓRÅAëyGÈQÑ„ífóS'},[17]={'QEK×ãV'},[18]={'QEK×RY'},[24]={'ËGACMThõKÉ [É'},[6]={'JpRDL MsAM'},[14]={'BJBÅKYq]'}}
local cn={call={'Ğ˜DÉeKøQ'},lorry={'Ğ“'},bus={'ÀdZÛÄ'},train={'÷İÃøQ'},plane={'ÀdZÛÄ'}}local a2={{''},{''},{''},{''},{''},{''},{''},{''}}
local cB={{''},{''},{''},{''}}function n.mode()local j=R.current;return j and(cm[j.roleId]or a1[j.craftId]and(j.tier or 1)>=2 and'call')end
function n.away()return n.cur~=nil and n.cur.at~=nil and u.S(b.hero)==n.cur.to end
function n.grade()return 1+Q(3,C(n.n/6))end
local function cc(aa,E)local y,ad=u.Cities()[aa],{}if E=='plane'then
local bL,bM=u.xy(y.cells[1])for b0,a in ipairs(u.Cities())do if b0~=aa and not a.ghost and(a.air or a.class>=3)then
local cd,ce=u.xy(a.cells[1]);local w=I(ar(bL-cd),ar(bM-ce));local Y={}
for c=0,w do Y[c+1]=1+J(bL+(cd-bL)*c/w)+J(bM+(ce-bM)*c/w)*b.cols end
if w>=4 then ad[#ad+1]={b0,w,Y}end
end end
else
local al,p,c,aT={},{},1,{}for S,a in ipairs(y.cells)do al[a]=0;aT[a]=0;p[#p+1]=a end
if y.stop and not al[y.stop]then al[y.stop]=0;aT[y.stop]=0;p[#p+1]=y.stop end
local b7={[aa]=true}while c<=#p do
local t=p[c];c=c+1
local h=u.S(t)if h and not b7[h]and not u.Cities()[h].ghost and(E~='train'or u.Cities()[h].station)then
b7[h]=true
local Y,i={},t
while i and i~=0 do table.insert(Y,1,i);i=al[i]end
if#Y>=3 then ad[#ad+1]={h,#Y-1,Y}end
end
if aT[t]<60 then for w=1,6 do
local j=u.near(t,w)if j and not al[j]and(E=='train'and u.railed(t,j)or E~='train'and u.road(t,j))then al[j]=t;aT[j]=aT[t]+1;p[#p+1]=j end
end end
end
end
table.sort(ad,function(i,x)if i[2]~=x[2]then return i[2]<x[2]end;return i[1]<x[1]end)
return ad
end
n.ways=cc
local function cY(E)local aF=b.year>=1955;return E=='plane'and 0.14 or E=='train'and(aF and 0.3 or 0.42)or aF and 0.42 or 0.65 end
function n.offers()local j,E=R.current,n.mode()if not E then return{}end
local b1=j.cid..':'..F()..':'..E..n.n
if n.day and n.day.k==b1 then return n.day.l end
local ak,bz=cc(j.cid,E),{}local a9=E=='call'and 9 or({14,22,34,99})[n.grade()]*(E=='plane'and 2 or 1)while#ak>2 and ak[#ak][2]>a9 do ak[#ak]=nil end
for c=1,Q(3,#ak)do
local i,x=C((c-1)*#ak/Q(3,#ak))+1,C(c*#ak/Q(3,#ak))
local r=ak[i+b.roll(j.cid*7+c,F()+n.n,x-i+1)-1]local z=I(1,J(r[2]*cY(E)))bz[c]={to=r[1],d=r[2],path=r[3],h=z,pay=I(3,J(j.weeklyPay*((E=='call'and 0.06 or 0.1)+z*0.016))),g=b.roll(j.cid+c,F()+5,#a2)}end
n.day={k=b1,l=bz}return bz
end
local function bH(a)local i,x=a.path,a.n
local al,cb=C((a.i-1)*(#i-1)/x)+1,C(a.i*(#i-1)/x)+1
local h={a=al,b=cb,hill=0,wood=0,water=0}for c=al+1,cb do
local z=i[c]if z<=b.totalHex and z>=1 then
if u.W(z)then h.water=h.water+1 elseif u.T(z)==3 then h.hill=h.hill+1 elseif u.B(z)==1 then h.wood=h.wood+1 end
if c>1 and u.stream(i[c-1],z)then h.river=true end
local y=u.S(z);if y and c<#i and y~=a.h and y~=a.to and not u.Cities()[y].ghost then h.town=y end
end
end
h.night=(a.clock%24)>=21 or a.clock%24<5
return h
end
local function bK(a)local z=a.path[Q(#a.path,C((a.i-0.5)*#a.path/a.n)+1)]
local A=k(10)a.wx=A<=5 and 1 or b.heat(z)<=0 and 4 or A<=8 and 2 or 3
if a.m=='plane'then a.wind={k(5)-3,k(5)-3,k(5)-3}end
end
function n.start(m)local j,f=R.current,b.person
if n.cur then return false end
if n.mode()=='call'and F()<(n.rest or 0)then b.err=d('ùZRZ ÍN× =&')..n.rest-F()..'.';return false end
if u.S(b.hero)~=j.cid then b.err=d('Ğ rXXVáéêCJ@.');return false end
if f.energy<45 then b.err=d('Ğ—BÉID fTõ&ÕÒ45 YFD.');return false end
if(f.illness or 0)>0 or f.inj then b.err=d('öJ fÖD*Réæ.');return false end
if j.lastShiftDay==F()or(b.hour or 8)>12 then b.err=d('÷àY^MUHĞ dYKF.');return false end
return H.tx(function()local a={m=n.mode(),h=j.cid,to=m.to,path=m.path,d=m.d,hrs=m.h,pay=m.pay,g=m.g,n=n.mode()=='call'and ai(J(m.d/2),2,4)or ai(J(m.d/3),3,6),i=1,clock=b.hour,late=0,load=100,fuel=100,z=0,st=60,used=0}if a.m=='call'then n.rest=F()+10;a.todo=1 end
if a.m=='bus'then a.pax=8+k(14)elseif a.m=='plane'then a.pax=4+k(b.year<1950 and 8 or 40)end
n.cur=a;j.lastShiftDay=F();bK(a);b.screen='run'return true
end)end
local bd={call={{{'Ğœİt=HùB+ NàqDKs AMThVGCfåÕ.'},{{'Ğ•ÇFGCíMTL'},{t=10,l=-8,m=5},{'ùCåÕÔHşsã ç&í fóe.'}},{{'ö ÑŠ'},{t=45,z=5},{'úÑŠ× XiZL @GÈE=qf×*.'}}},
{{'Ğ£ WøRrÁKÁãQEAHıVáGhrrw-Èëõ.'},{{'÷TÇæ'},{t=15,f=4,m=12},{'Ğ¥LHùDÿ~p ìL N× èGAwqîCfJÔ.'}},{{'À'},{m=3},{'úp*ÆGÒF L.'}}},
{{'ùBJ*CBTPQGAuBÃYqD]ÕGÒrJÄAXhO.'},{{'Ğ¢ÎGCDW'},{t=5},{'÷WdfÉG =ow.'}},{{'÷ËŞqD'},{t=15,m=6},{'ÀD JTL ]GMYqAòõ õZ.'}}},
{{'ÀøBrpU~ËKM×Hö pfå-ÈS.'},{{'À'},{c=1,m=8},{'Ğ­È HúíL [hqAÿÁ fLGÃT+ Tz.'}},{{'ĞœzBV'},{m=-3},{'ıp[M@QBs.'}}},
},lorry={{{'Ğ£ udWÙÍQZtryHıB@iK[h É rNÊ+.'},{{'ö '},{c=2,l=-6,m=8},{'ØP* W+ A^WÌJHıBMËZLBXÌÕõ.'}},{{'À'},{},{'ıBÿÁ WEDBÃNL.'}}},
{{'Ğ¢eKV:RNÁñÕÌHşE^ÇÕKÊÚ.'},{{'ÀNÇÉ'},{t=25,z=4},{'Ğ£QRQ ëyGÈ[ÌCàE×LA*.'}},{{'Ğ£õ'},{l=-18},{'ùCQHöNO~ òI.'}}},
{{'öòsAM]KûĞ¢ÁÿíüH÷ëÜ~Ñ„Á [DCZVÍAMOGN× .'},{{'À '},{t=-20,l=-8},{'÷×LHĞ› L óøÓ.'}},{{'Ğ§N× M]Gİ]U'},{t=15,z=5},{'ÀFôEVÉGM YÆedD.'}}},
{{'Ø ëy~CÉZHĞ¥íKM O AMÁ.'},{{'À'},{t=35,z=6,f=4,m=8,k=1},{'öÏÁ oQHÀÊõRdòIXVCå.'}},{{'ÀÙLŞA'},{m=-4},{'úíML õ+HşuFQPQÒ*AVG=U.'}}},
},bus={{{'ı İUCKQZtrp+H÷Lã@iK[è.'},{{'À'},{t=8,l=8,m=5},{'şuLHĞ¢pKJÅ*A[ÊIu.'}},{{'ØÜIó'},{l=-6},{'úíL [sõÿwHĞ¢pKîCV.'}}},
{{'şÏCMK-BX&YUqVGÉ+qUHĞ£CÅKLí[.'},{{'ÀNÊŞYUEòÁ'},{l=8,z=2},{'Ğ¢òIíuÑŠÍİUäHĞ“FCh.'}},{{'÷TÇûsGfü'},{l=-12},{'úÒ@ÜLAAoÜLAEy=U.'}}},
{{'Ğ–eÿf[o=ãeC&FÇÃ@GBXLÙIè.'},{{'ı Ô~ÛOøGfEÉ'},{t=35,f=10,l=12,m=14},{'Ğ£QHĞœLñXLAEUNqÉëGÒM+ òsL.'}},{{'Ğ˜ÇJBsAF'},{t=12,l=4,z=6},{'ùÁáRVNXH÷TLGÈìø åK.'}}},
{{'ĞœLtsÍ× *VBA×RFHûĞ¯ tG[XVğ'},{{'şZ×AAËsS'},{t=10,f=3,m=8},{'Ğ‘ñfLHĞ—PEXp*.'}},{{'÷ÇU'},{m=-3},{'şÄ~X* àEJIÃ+U.'}}},
},train={{{'ùBQ ]hHĞ“tÁ fs*.'},{{'Ğ¢'},{t=12,z=3},{'öDLAÃ VJHı]BSLBëÔqAÌ.'}},{{'Ğ•ÿÁ tAéD]Ä'},{l=-7,m=3},{'ı]BÌGuÆHöR=-zJfLã.'}}},
{{'÷wÑ„p oÜGBEèÓ IuYeHĞ¢QÑ„éCWS.'},{{'Ğ–'},{t=25},{'Ğ§N× høÇÕKEËÁRDæÄG@]EfEÃJÆO.'}},{{'ÀWA[æO'},{t=8,r=12,z=8},{'ÀFLH÷QOtLGMÃM ÿÁqÑ„Ì.'}}},
{{'Ğ‘BæVá&-M VàEh[tAo Oø.'},{{'úDUSïALŞ+'},{t=22,z=4,k=1},{'Ğ¯OøBAJBÌ&qËYOTHùEABå.'}},{{'ş@ÕIEDø'},{l=-20,r=5},{'ş@Õô[Á WÁ AzUãZ.'}}},
{{'ùBò×CÍP+ T:éÑ+ M×COGío Ûø.'},{{'À'},{t=6,m=12,f=3},{'ıÛøEòsLA[YG[yN.'}},{{'ù '},{m=-6},{'Ğ–OãÁ [sõÿ~AMÁ Xo +.'}}},
},plane={{{'Ğ›Ö~@p Õ AoLáH÷QñBMÁKO.'},{{'Ğ£Ş AN'},{t=15,z=6},{'Ğœ@p Á [zUãZCAÔ+ uJÿO.'}},{{'Ğ¢ÕITtz'},{r=10,fu=-8},{'÷QñDLBJC@J.'}}},
{{'À ËKMTÇóqàE+Hûöí@GrJU~ÜüHıÜã].'},{{'÷ÅÇÉ'},{t=8,l=10,fu=-6,m=8},{'Ğ–[LBPNõHùCàGÒìÚU.'}},{{'şNÇç'},{l=-3},{'úíLRw ÜÓ M.'}}},
{{'÷ë^~[å~CÖ@CGTVáGrw CJÆOw.'},{{'Ğ£ '},{fu=-7,z=3},{'ötäÕHĞ˜ôMTLÙ.'}},{{'ÀFyŞM O'},{r=8,t=-4},{'ÀFÔHùBDCİLIY[æøe.'}}},
{{'ßD òsÁ&MKXXO^oÜhÍGN× èráKÛEø.'},{{'ÀiŞAV'},{t=-15,fu=-12,z=5},{'Ğ£QABÊÚIÕKEø.'}},{{'Ğ˜AEìJ'},{z=12,k=2},{'ÀipdM*GdæLAÛD+.'}}},
},}n.EV=bd
local cx={call={{'÷QAÃIEÙHöëÿ*BIEeAĞœOD.'},{'Ğ“SQI@L*áHĞ¢òIEhrXõKoJ=.'},{'ıWÊED*EqÌÿHùrYW* D].'}},
lorry={{'ÀFWHØñåCÉDXGÒNS.'},{'Ğ¯BBGw îBuÿL.'},{'Ø=GJóÕEAMD*EFUHĞ“É rÑ fÌe.'}},
bus={{'ıWÊED*HÀÜRôÎÇZV.'},{'Ğ ×ä~pHĞÏñrøÓAËLBÊIL.'},{'ßPp oäQHĞ–Qõÿ JLAäÚ.'}},
train={{'ıWÁBoZLHÀÙLAÊ+GMÔ.'},{'Ğ hÕEøçHö]RíòIXVGÈR].'},{'öVñ[HÀ**A~i.'}},
plane={{'öX^HĞ§~MáGdå.'},{'Ğ›Á [FHĞœ[DLBQCAWL.'},{'Ğ‘WëTHÀdÉ*Æ.'}},
}local function bq(a,Z)local f=b.person
a.late=a.late+(Z.t or 0);a.load=ai(a.load+(Z.l or 0),0,100);a.z=a.z+(Z.z or 0);a.fuel=ai(a.fuel+(Z.fu or 0),0,100)a.used=a.used+I(0,Z.t or 0);a.clock=a.clock+(Z.t or 0)/60
f.cash=f.cash+(Z.c or 0);f.mood=ai((f.mood or 60)+(Z.m or 0),0,100)
if Z.f and b.Politics then b.Politics.addFame(a.h,Z.f)end
if Z.k then V.gainCraft(f,R.current and R.current.craftId or 19,Z.k)end
if Z.r and k(100)<=Z.r then n.crash(a)end
end
function n.crash(a)local f=b.person
a.load=I(0,a.load-35);a.late=a.late+50;a.used=a.used+50
if k(100)<=(a.m=='plane'and 12 or 5)then
b.Body.die('crash',a.m=='plane'and d('ÀÙs=GÈoÆL JD&ûöqwõHıJhğ')or d('şEêBİLÙI=UHĞ“É Z×ôÉ.'))
n.cur=nil;return
end
a.msg=(a.msg or'')..' '..(b.Body.hurt(f,({'ribs','arm','head','cut'})[k(4)],d('Ğhiéæ.'))or'')end
function n.risk(a,c)local h,j=bH(a),R.current
local A
if a.m=='plane'then A=c==1 and 3+h.hill*5+(a.wx==3 and 10 or 0)or c==2 and(a.wx==1 and 4 or a.wx==4 and 20 or 12)or 4+(a.wx==2 and 5 or 0)
else
A=5+h.hill*4+(h.river and 2 or 0)+(h.night and 5 or 0)+({0,5,8,11})[a.wx]*(a.m=='train'and 0.5 or 1)A=A*({0.4,1,2.2})[c]end
A=A*(1+I(0,a.z-40)/50)*(1.15-V.craftLevel(b.person,j and j.craftId or 19)/160)return ai(J(A),1,85)end
function n.minutes(a,c)
local bW=a.hrs*60/a.n
if a.m=='plane'then return J(bW*(1-a.wind[c]*0.1))end
return J(bW*({1.25,1,0.8})[c]*(a.m=='train'and a.st<15 and 1.4 or 1))end
function n.go(c)local a=n.cur
if not a or a.ev or a.fin then return false end
return H.tx(function()local h,f=bH(a),b.person
local E,c_=n.minutes(a,c),n.risk(a,c)a.msg=nil
a.late=a.late+E-J(a.hrs*60/a.n*1.04);a.used=a.used+E;a.clock=a.clock+E/60
a.z=a.z+(a.m=='plane'and 5 or({6,7,10})[c])+(h.night and 5 or 0)if a.m=='plane'then a.fuel=a.fuel-J(86/a.n*(1-a.wind[c]*0.1)*(c==3 and 1.12 or 1))
elseif a.m=='train'and b.year<1956 then
a.st=a.st-({10,18,30})[c]-Q(12,h.hill*5)if a.st<=0 then a.st=35;a.late=a.late+30;a.used=a.used+30;a.msg=d('À LGİRDLHÀWèBMOLAÎO.')end
else a.fuel=a.fuel-J(80/a.n*({0.85,1,1.4})[c])end
if a.fuel<=0 then
a.fuel=25
if a.m=='plane'then a.late=a.late+90;a.load=I(0,a.load-40);a.used=a.used+90;a.msg=d('Ğ‘ADH÷QA[ÖGq^DÓHĞ‘eíì×ô[Qà.')
else a.late=a.late+60;a.used=a.used+60;a.msg=d('Ğ‘eíy*áHĞ§rôrTODF~ENAAuJU.')end
end
if k(100)<=c_ then
local cZ=k(3)a.msg=(a.msg and a.msg..' 'or'')..v(cx[a.m][cZ])
a.late=a.late+12+k(18);a.load=I(0,a.load-5-k(14))if k(100)<=7 then n.crash(a)end
end
if not f.alive then return true end
if a.m=='bus'and h.town then local l=k(9)-4;a.pax=ai(a.pax+l,2,40)end
a.i=a.i+1
if a.i>a.n then
a.i=a.n;a.over=1
if a.m=='train'then a.fin={w=k(3),s=k(3),wx=a.wx}elseif a.m=='plane'then a.fin={w=k(4),g=1}else n.arrive()end
return true
end
bK(a)if k(100)<=55 then
local o=k(4);if o==a.last then o=o%4+1 end
a.ev=o;a.last=o
end
return true
end)end
function n.answer(c)local a=n.cur
local o=a and a.ev and bd[a.m][a.ev]if not o then return false end
return H.tx(function()a.ev=nil;a.msg=v(o[c+1][3]);bq(a,o[c+1][2]);return true end)
end
function n.brake(c)local a=n.cur;local ac=a.fin
local _=ai(4-J((ac.w+ac.s+(ac.wx>1 and 2 or 0))/2.4),1,3)return H.tx(function()a.fin=nil
if c==_ then a.load=Q(100,a.load+6);a.msg=d('öDLAóIÃóHşÄ~@L z.')
elseif c<_ then a.late=a.late+8;a.msg=d('Ğ—Pp*AJÒAMôtòFq[Ìo qpzJ.')else a.load=I(0,a.load-22);a.msg=d('ÀFLAòFí[BhXHĞ§wYdMô+.');if c-_>1 and k(12)==1 then n.crash(a)end end
if b.person.alive then n.arrive()end
return true
end)end
function n.land(c)local a=n.cur;local ac=a.fin
return H.tx(function()if c==5 then
if a.fuel<12 then b.err=d('ùB]~É fPKeX.');return false end
a.fuel=a.fuel-10;a.late=a.late+8;ac.w=k(4);return true
end
a.fin=nil
local b3=(c-ac.w)%4
if b3==0 then a.load=Q(100,a.load+8);a.msg=d('÷QAËRVJGyGTéÊHÀdL.')elseif b3==2 then a.load=I(0,a.load-25);a.msg=d('öVN WLRãÕHÀWÙdP*GopBfP*.');if k(100)<=5 then n.crash(a)end
else a.load=I(0,a.load-10);a.msg=d('Ğ‘ZRVNH÷QA[YÒWÊGM+ [ÉGM+ MZÿLÆIAQ.')end
if b.person.alive then n.arrive()end
return true
end)end
function n.arrive()local a,j,f=n.cur,R.current,b.person
local bm=a.back and a.h or a.to
local bt=I(1,J(a.used/60))if j then j.leaveUntil=F()+C(bt/12)+6 end
f.energy=I(8,f.energy-J(a.z*0.7))a.at=1;a.over=nil;a.used=0
n.quiet=true
local ae=cy.ride(bt,'ride',u.Cities()[bm].cells[1])n.quiet=nil
if not ae or not f.alive then n.cur=nil;return end
n.km=n.km+a.d*10
if not a.back then
a.z=0;b.Items.syncHousing()b.screen='run'return
end
local aF,M=a.late,3
if aF>25 then M=M-1 end;if aF>90 then M=M-1 end;if a.load<75 then M=M-1 end;if a.load<45 then M=M-1 end
if a.m=='call'then M=a.stars and I(0,a.stars-(M<2 and 1 or 0))or 0 end
M=I(0,M)local aN=J(a.pay*({0.2,0.6,1,1.35})[M+1])n.n=n.n+1;n.best=I(n.best,a.d*10)f.cash=f.cash+aN
local h=({d('Ğ   .'),d('şLGAÌU.'),d('Ğ¥]~æ.'),d('Ğ rTtEUÓ.')})[M+1]
h=h..' '..(aF>5 and d('úMÎOGÕ&')..aF or d('ö'))..'. '..v(cn[a.m])..': '..a.load..'%. '..d('Ğ  ')..b.dollars(aN)..'.'if j then
j.leaveUntil=0;j.shiftsDone=Q(6,(j.shiftsDone or 0)+ai(J(bt*2/8),1,4));j.lastShiftDay=F()
local a_=1+M;V.gainCraft(f,j.craftId or 19,a_);h=h..' '..V.craftName(j.craftId or 19)..' +'..a_..'.'end
if n.n%6==0 and n.n<=18 then h=h..d(' öÓ ZN*AædML.')end
b.log(d('Ğ '),u.title(u.Cities()[a.to])..'. '..h)
n.cur=nil;n.last=(a.msg and a.msg..' 'or'')..h
b.Items.syncHousing();b.screen='run'end
function n.home()local a,f=n.cur,b.person
if not a or not a.at then return false end
if f.energy<30 then b.err=d('÷XLBÖSÊ&ÕÒ30 YFD.');return false end
if(b.hour or 8)>16 then b.err=d('ùBUI^fÖDÚHĞ£F.');return false end
return H.tx(function()local p={};for c=#a.path,1,-1 do p[#p+1]=a.path[c]end
a.path,a.back,a.at,a.i,a.clock,a.fuel,a.z,a.st,a.msg,a.ev=p,1,nil,1,b.hour,100,0,60,nil,nil
if a.pax then a.pax=5+k(16)end
bK(a);b.screen='run'return true
end)end
function n.locked()return n.cur~=nil and not n.cur.at end
local function c1(a)local cV=b.oy;b.oy=0
local P=a.at and#a.path or Q(#a.path,C((a.i-(a.over and 0 or 1))*(#a.path-1)/a.n)+1)
local b5=u.travel(a.path,P,a.m=='plane')local g,e=b5(a.path[P])if a.m=='plane'then
local ay,G=b5(a.path[#a.path]);local w=I(1,((ay-g)^2+(G-e)^2)^0.5)for c=34,Q(w,420),22 do local i,x=g+(ay-g)*c/w,e+(G-e)*c/w;local o,ac=i+(ay-g)*12/w,x+(G-e)*12/w
if i>2 and i<478 and o>2 and o<478 and x>90 and x<425 then for p=-1,1 do b.line(i,x+p,o,ac+p)end end end
end
b.cut(g-30,e-21,60,36);b.box(g-30,e-21,60,36);b.box(g-29,e-20,58,34);b.pic(a.m,g,e-3)b.cut(0,0,480,84);b.cut(0,428,480,372);b.ink(0,428,480,3)b.oy=cV
end
local function br(g,e,cS,G)b.text(g,e,cS,150,15);b.box(g+136,e+2,84,12);if G>0 then b.ink(g+138,e+4,C(80*Q(100,G)/100),8)end
end
local function cG(a)local z=C(a.clock)%24;local E=C(a.clock*60)%60;return(z<10 and'0'or'')..z..':'..(E<10 and'0'or'')..E end
local cs={{'Ğ¢'},{'ú'},{'Ğ‘'}}local ci={{'ù'},{'ö '},{'ù '}}
local cr={{' '},{'RİT'},{' õ'},{' '}}local function aJ()local a,j=n.cur,R.current
if not a then
local E=n.mode()if not E then b.screen='jobs';return end
b.header(E=='call'and d('ö  õ')or d('Ğ '),d('ÖYKF jæZ ')..n.n..d(',  ')..n.km)
local e=80
if n.last then e=b.wrap(n.last,e,444,24,7)+12 end
local ad=n.offers()if#ad==0 then b.wrap(E=='plane'and d('şÉ ÑFFZ MñV.')or d('úõB=çBP&AYíê foírÑ.'),e,444,26)end
for c,m in ipairs(ad)do
b.card(8,e,464,96,function()n.last=nil;n.start(m)end)b.bold(18,e+8,u.title(u.Cities()[m.to]),290,22);b.bold(330,e+8,b.dollars(m.pay),110,22)b.text(18,e+40,m.d*10 ..d('  Â·éYqD]qèZ ')..m.h,430,18)
b.text(18,e+66,E=='call'and v(a1[j.craftId])or E=='lorry'and d(': ')..v(a2[m.g])or E=='train'and d('ä~İ')or E=='bus'and d('rİUTAE]')or d('dAMë'),430,17)
b.text(446,e+34,'â€º',20,24)e=e+104
end
if e<560 then b.wrap(E=='call'and d('ş]RRsÁCÓG[zCÅVCÏÁ ÅEÉTHöZ hÍJéÊÚI=GK=EoÆKAPGAÌh.')or d('ö æCÖRsÁCÓ&]DGMYGõA[]Hö î+ êCÒoNPïAMÚHĞ—BærPKó LZ.'),e+8,444,22,4)end
b.bottom(b.go('jobs'))return
end
local bm=a.back and a.h or a.to
c1(a)b.header(u.title(u.Cities()[a.back and a.to or a.h])..' - '..u.title(u.Cities()[bm]),a.at and d('')or cG(a)..' Â· '..v(cB[a.wx])..d(' jİLÙI ')..a.d*10-C(a.d*10*(a.i-1)/a.n))
if a.at then
b.wrap((a.msg and a.msg..' 'or'')..d('öéêC')..u.title(u.Cities()[a.to])..(a.late>5 and d('GMÎOCÕ&')..a.late or d(', '))..'. '..d('ùà ÌeHĞœÒMÚGXzŞX+ AóÕáéOCÚA=.'),422,444,20,7)
if a.todo and b.Hands then b.btn(8,548,464,60,d('öÚïBÅ'),function()if b.person.energy<15 then b.err=d('÷XLBòsO&ÕÒ15 YFD.')else H.tx(function()return b.Hands.start()end)end end)end
b.btn(8,616,228,62,d('úJÄ~æ'),a.todo and function()b.confirm(d('Ğ£PGfÆIBÅ?'),d('örLHĞ—BëyR× MAfoPÚ.'),n.home,d('Ğ£'))end or n.home)
b.btn(244,616,228,62,d('ú@VIê'),function()b.open('place',1)end)b.bottom(function()b.open('place',1)end)return
end
b.text(16,418,a.late>5 and d('úhVG&')..a.late or a.late<-5 and d('ßC[&')..-a.late or d('ÀEJÆOõ'),220,17)
if a.pax then b.text(246,418,d('öãL=&')..a.pax,220,17)elseif a.m=='lorry'then b.text(246,418,d('öÁ: ')..v(a2[a.back and a.g%#a2+1 or a.g]),224,17)end
local bF=a.m=='train'and b.year<1956
br(16,440,a.m=='lorry'and d('Ğ“ ø')or a.m=='train'and d('À')or d('şZÛÄ'),a.load)
br(246,440,bF and d('À')or d('Ğ¢'),bF and a.st or a.fuel)br(16,460,d('Ğ£DLİ'),a.z)b.line(14,482,466,482)local e=488
if a.msg and not a.fin then e=b.wrap(a.msg,e,444,19,3)+4 end
if a.ev then
local o=bd[a.m][a.ev]e=b.wrap(v(o[1]),e,444,22,4)+8
for c=1,2 do b.btn(8,652+(c-1)*62,464,58,v(o[c+1][1]),function()n.answer(c)end)end
return
end
if a.fin then
local ac=a.fin
if a.m=='train'then
e=b.wrap(d('öòsAòFH÷İÃ')..v(({{'Á'},{''},{'Á'}})[ac.w])..d(',  ')..v(({{''},{''},{''}})[ac.s])..d(',  ')..(ac.wx>1 and d('')or d(''))..d('HĞ§w ÛCrAY Aw æGw JCpÚ.'),e,444,24,5)+10
for c,l in ipairs({{'Ğ£ãwÑ„JGLT'},{'Ğ£RYTä'},{'Ğ£ãÓEòFX'}})do b.btn(8,594+(c-1)*60,464,56,v(l),function()n.brake(c)end)end
else
e=b.wrap(d('öOqMÙHöVN Í')..v(cr[ac.w])..d('H÷ÚïËRVJH÷ Ty~D]díVGBAU.'),e,444,24,4)+10
e=586
for c,l in ipairs({{'ùÙ+ [ó'},{'ù '},{'ù õ'},{'ù '}})do b.btn(8+(c-1)%2*236,e+C((c-1)/2)*62,228,56,v(l),function()n.land(c)end)end
b.btn(8,e+124,464,54,d('ö]~É jåÔE-10'),function()n.land(5)end)
end
return
end
local h=bH(a)local i={}if h.hill>0 then i[#i+1]=d('')end
if h.wood>0 then i[#i+1]=d('')end
if h.water>0 then i[#i+1]=d('')end
if h.river and a.m~='plane'then i[#i+1]=d('')end
if h.night then i[#i+1]=d('')end
if h.town then i[#i+1]=d(' ')..u.title(u.Cities()[h.town])end
e=b.wrap(d('öòs&')..(i[1]and table.concat(i,', ')or d('FX^]'))..'.',e,444,24,2)+4
e=606
for c=1,3 do
local g=8+(c-1)*156
b.card(g,e,152,96,function()n.go(c)end)
b.bold(g+4,e+8,v((a.m=='plane'and ci or cs)[c]),144,20,true)b.text(g+4,e+38,a.m=='plane'and(a.wind[c]>0 and d('VNRãq')..a.wind[c]or a.wind[c]<0 and d('VNéu ')..-a.wind[c]or d(''))or n.minutes(a,c)..d(' '),144,16,true)
b.text(g+4,e+66,d(' ')..n.risk(a,c)..'%',144,17,true)end
e=e+104
b.btn(8,e,228,56,d('À Â· 15 '),function()if a.z<15 then b.err=d('ödÿÁ fDL.')else H.tx(function()a.z=I(0,a.z-22);bq(a,{t=15});a.msg=nil;return true end)end end)
if bF then b.btn(244,e,228,56,d('ÀYFŞ'),function()H.tx(function()a.st=a.st+26;a.z=a.z+4;if a.st>100 then a.st=70;a.late=a.late+10;a.load=I(0,a.load-6);a.msg=d('÷pLEÌ& Áé=Gdæ*GÈìL.')end;return true end)end)
elseif a.m~='plane'then b.btn(244,e,228,56,d('ØJñj$2'),function()if not h.town then b.err=d('Ğ‘eízIÛEÃ]ÎHùBÑ+ èDCêBV.');return end
if a.fuel>85 then b.err=d('Ğ‘tAëtM.');return end
if b.person.cash<2 then b.err=d('ù $2.');return end
H.tx(function()b.person.cash=b.person.cash-2;a.fuel=100;bq(a,{t=8});return true end)end)end
end
H.reg('runs',{reset=function()n.cur,n.km,n.n,n.best,n.last,n.day,n.rest=nil,0,0,0,nil,nil,0 end,
extra=function()return{c=n.cur,km=n.km,n=n.n,b=n.best,r=n.rest}end,setExtra=function(g)n.cur,n.km,n.n,n.best,n.rest=g.c,g.km or 0,g.n or 0,g.b or 0,g.r or 0 end,day_step=function()local a=n.cur;if a and a.at and(not R.current or R.current.cid~=a.h or R.current.leaveUntil and F()>R.current.leaveUntil)then n.cur=nil;b.Items.onHexEnter(b.hero)end end,
deal_cards=function(aq)if n.cur then aq[#aq+1]={d('Ğ :RNÕáéê ')..u.title(u.Cities()[n.cur.h]),b.go('run')}elseif n.mode()and u.S(b.hero)==R.current.cid then if n.mode()~='call'then aq[#aq+1]={d('ö  '),b.go('run')}elseif F()>=(n.rest or 0)and#n.offers()>0 then aq[#aq+1]={d('örKÃQ'),b.go('run')}end end
end,screens={run=aJ},})
end
do
local b=H.V
local C,Q,I,J,ai,ar=H.math.fl,H.math.min,H.math.max,H.math.round,H.math.clamp,H.math.abs
local d=b.L
local u,V,K,R=b.World,b.Hero,b.Scene,b.Jobs
local k=K.dice
local function v(G)return d(G[1],G[2])end
local function F()return b.elapsed or 0 end
local q={cur=nil,next=10,last=-9,n=0,three=0,log={}}b.Hands=q
local cg={'lathe','lathe','lathe','lathe','lathe','lathe','lathe','field','till','field','ledger','dx','ledger','truth','truth','ledger','pipes','pipes','lathe','order','lathe','pipes','order','truth','tune','seek'}
local cp={[96]='till',[98]='till',[99]='quiz',[100]='quiz',[106]='order',[112]='quiz',[16]='quiz',[80]='quiz',[81]='quiz',[84]='order',[87]='quiz',[92]='seek',[61]='seek',[62]='seek',[63]='seek',[82]='dx',[86]='tune',[90]='ledger',[77]='quiz',[14]='cut',[15]='cut',[13]='dx',[54]='scale',[55]='scale',[56]='scale',[42]='pipes',[64]='pipes',[50]='order',[34]='pipes',[53]='truth',[65]='order',[57]='ledger'}
function q.kind(j)return j and(cp[j.roleId]or cg[j.craftId or 3])end
function q.pick(j)local c=q.kind(j)if c=='cut'then return({'cut','dx','cut','scale'})[k(4)]elseif c=='dx'then return k(2)==1 and'dx'or'scale'elseif c=='scale'and j.roleId==55 then return k(2)==1 and'dx'or'scale'end
return c
end
local function b2()local j=R.current;local l=V.craftLevel(b.person,j and j.craftId or 3);return l<30 and 1 or l<60 and 2 or 3 end
local D={}q.G=D
local function O(aj,bc)local a,f,j=q.cur,b.person,R.current
a.stars,a.text=aj,bc
b.Odds.xp(2+aj*3)
if a.gig then a.gain=b.Gigs.done(a,aj);return end
local aY=b.Runs and b.Runs.cur
if aY and aY.at and aY.todo then aY.todo,aY.stars=nil,aj end
if#q.log<4 and(aj==3 and k(2)==1 or aj==0 and k(3)==1)then q.log[#q.log+1]={k=a.k,s=aj,d=F()+15+k(40)}end
local h=''q.n=q.n+1;if aj==3 then q.three=q.three+1 end
if j then
local aN=aj>0 and I(1,J(j.weeklyPay*({0.04,0.09,0.16})[aj]))or 0
if aN>0 then f.cash=f.cash+aN;h=d('ş ')..b.dollars(aN)..'. 'end
local a_=({1,1,2,4})[aj+1];V.gainCraft(f,j.craftId or 3,a_);h=h..V.craftName(j.craftId or 3)..' +'..a_..'. '
if aj==0 then f.stress=Q(100,(f.stress or 0)+8);h=h..d('ù +8. ')end
if aj==3 then
f.mood=Q(100,(f.mood or 60)+8)if b.Politics then b.Politics.addFame(j.cid,2)end
h=h..d('úRrZpÚH')if q.three%5==0 then f.hasRec=true;h=h..d('ùLOtXÆLRÓ æ+eÎøõH')end
end
end
a.gain=h
b.log(d('Ğ '),v(D[a.k].name)..': '..({d(' '),d('Á'),d(''),d('ÿ')})[aj+1]..'.')end
local function b9(g,e,A,ac)for c=-A,A,2 do local r=C(ac(c));if r>0 then b.ink(g-r,e+c,r*2+1,2)end end end
local function N(bp)return function()H.tx(function()bp(q.cur);return true end)end end
q.finish,q.act=O,N
D.cut={name={'úø'},how={'Ğ˜SCI~BwHúÜCÙd(ÁÄ) F@P&XSC[ÙGudoPHşôEøQGoLAÁ Aoh.'}}
local bO={{'Ğø'},{'úWtqæJ'},{'Ğ¯'},{'ıÓeIÃæ'},{'Ğ“'}}local cj={{''},{''},{'ø'},{'Á'},{'ø'}}
local aR={{110,60},{190,40},{280,52},{350,84},{96,128},{352,148},{130,186},{225,200},{310,190}}function D.cut.new(a,L)a.case,a.kg,a.blood,a.deep,a.v,a.drip,a.step,a.lost=k(#bO),45+k(10)*5,100,0,{},2,1,0
for c=1,#aR do a.v[c]=0 end
a.lv=L
end
local function bi(a)local l=0
for c=1,#aR do if a.v[c]==1 then l=l+1 end end
a.blood=a.blood-l*5-(a.awake and 2 or 0);a.lost=a.lost+l*5
if a.blood<=25 then
a.blood=I(0,a.blood)if k(10)<=4 then if b.Politics then b.Politics.addFame(u.S(b.hero)or 1,-3)end;O(0,d('÷NøCİU*ÙHödWEÅAÃyipC+ rLÈÛU.'))
else O(0,d('ÀiÙIoÜIJqAÇDàHĞ‘ÛUR*GdåGÒfJ.'))end
return true
end
end
local function cU(a,l)for S=1,l do
local aU={};for c=1,#aR do if a.v[c]==0 then aU[#aU+1]=c end end
if#aU>0 then a.v[aU[k(#aU)]]=1 end
end
end
function D.cut.draw(a,e)if a.step==1 then
e=b.wrap(v(bO[a.case])..d('HĞ‘ÛURÊK')..a.kg..d(' HùyBÕÒ1 Tõ [TC5 HĞœL&ËÁáHĞœU&Nø.'),e,444,25)+14
local aX=a.kg//5
a.opt=a.opt or(function()local m={aX,aX+2+k(2),aX-2-k(2)};local i=k(3);m[1],m[i]=m[i],m[1];return m end)()for c,l in ipairs(a.opt)do b.btn(8,e+(c-1)*72,464,64,l..d(' '),N(function()a.step=2;if l<aX then a.awake=1;a.msg=d('Ğ‘ÛU~QSïAJhVGWEôÿÁ.')elseif l>aX then a.blood=80;a.msg=d('ÀrËQH÷ÁDd@K[h.')else a.msg=d('÷ .')end end))end
return
end
b.text(16,e,d('÷*dÛU'),180,17);b.box(200,e+2,206,14);b.ink(203,e+5,2*a.blood,8);b.text(414,e,a.blood,50,17)e=e+26
local m=b.oy
local as=e+180
local function P(i,r,z)return J(240+math.cos(i)*r*(1+0.05*math.sin(i*3))),J(as+math.sin(i)*z*(1+0.04*math.cos(i*5)))end
local function b6(r,z,l)for p=0,l-1 do local f={};for c=0,36 do local g,T=P(c/36*6.2832,r-p,z-p);f[#f+1]=g;f[#f+1]=T+m end;b.g:polyline(f)end end
b.box(8,e,464,360)for c=0,35 do local o=c/36*6.2832;local g,T=P(o,206,152);local ay,G=P(o+0.05,226+c%3*9,168+c%3*5);if ay>12 and ay<468 and G>e+3 and G<e+357 then b.line(g,T,ay,G)end end
b6(204,150,3)for c=1,a.deep do
local r,z=204-c*27,150-c*20
local l=({40,26,48,20,0})[c]for p=0,l-1 do local o=p/l*6.2832;local g,T=P(o,r+3,z+3);local ay,G=P(o+(c==3 and 0.12 or 0),r+(c==2 and 10 or 17),z+(c==2 and 8 or 13));b.line(g,T,ay,G)end
b6(r,z,c==a.deep and 3 or 1)
end
if a.deep>=5 then b9(240,as,22,function(c)return(484-c*c)^0.5*1.7+c%5 end);b.cut(222,as-9,16,3);b.cut(218,as-5,8,3)end
for c,h in ipairs(aR)do if a.v[c]>0 then
local g,T=h[1]+10,e+26+C(h[2]*1.3)for p=0,2 do b.g:polyline({g-34,T-12+p+m,g-20,T-8+p+m,g-8,T+p+m,g+8,T+1+p+m,g+20,T+8+p+m,g+34,T+6+p+m})end
if a.v[c]==1 then
b9(g,T,13,function(A)return(170-A*A)^0.5 end)b.cut(g-6,T-7,4,4);b.ink(g-3,T+17,7,8);b.ink(g-1,T+14,3,4);b.ink(g+9,T+20,4,5)b.hit(g-34,T-28,68,56,N(function()a.v[c]=2;a.msg=d('Ø [z.');if k(100)>92+a.lv*2 then a.v[c]=1;a.msg=d('ØãÙy*.')end;bi(a)end),'vessel')
else
for p=0,2 do b.line(g-12+p,T-26,g+5+p,T+12);b.line(g+12+p,T-26,g-5+p,T+12)end
for o=-1,1,2 do local f={};for A=0,8 do f[#f+1]=J(g+o*15+math.cos(A*0.7854)*7);f[#f+1]=J(T-32+math.sin(A*0.7854)*7+m)end;b.g:polyline(f)end
end
end end
e=e+370
b.wrap((a.msg and a.msg..' 'or'')..(a.deep<5 and d('ş: ')..v(cj[a.deep+1])or d('Ğ¦QIX[AJX'))..'.',e,444,22,2)
e=e+50
if a.deep<5 then b.btn(8,e,228,62,d('Ğ“'),N(function()a.deep=a.deep+1;a.msg=nil;cU(a,a.deep==5 and 2 or k(2)+(a.lv==1 and 0 or k(3)==1 and 1 or 0));bi(a)end))else b.btn(8,e,228,62,d('Ğ—'),N(function()local bw=0;for c=1,#aR do if a.v[c]==1 then bw=bw+1 end end
if bw>0 then O(1,d('Ø*GBÕAÿÁãSáHùõ ìÙI@ÜÇUhHĞ‘ÛURTJLïAuÅá.'))
else O(a.blood>=70 and 3 or a.blood>=48 and 2 or 1,d('ÀÙsO~DHĞ‘ÛU~ËÕïAMË* ÿHĞ©AMñQ.'))end
end))end
b.btn(244,e,228,62,d('ıQOøBj')..a.drip,N(function()if a.drip>0 then a.drip=a.drip-1;a.blood=Q(100,a.blood+22);a.msg=d('Ğ©ÁAMFZQ.');bi(a)end end))
end
local ch={{'ÀÙÇÉ'},{'Ğ“'},{'ÀFÿÇ@'},{'Ğ '},{'ÀÙ@VIp'},{'ßËŞEs'}}local bQ={
{{''},{''},{'  ø'}},{{'36,6','98.6'},{'37,5','99.5'},{'39,4','103'}},{{''},{'ÛÒJh'},{'ÛÒM y'}},{{' '},{''},{'LEQo'}},{{''},{''},{' Á'}},{{'z TR'},{' '},{' '}},
}local az={{{'À'},1,2,1,1,2,1},{{'öÙLOCÁä'},2,3,1,2,1,1},{{'Ğ'},1,3,1,2,3,1},{{'Ğø'},1,2,2,2,1,1},{{'ú'},1,2,3,1,1,2},{{'Ğœ'},3,1,1,3,1,3},{{'Ğ¯ '},1,1,3,3,1,3},{{'Ğ‘ÛUCNø'},3,1,1,1,1,1},{{'À'},1,1,1,1,1,1},{{'Ğ‘'},2,2,1,2,2,1},
}q.ILL=az
local bR={{'ûşpGÌİGAÁ =*ü'},{'ûĞ¢V~eIÓ fÏü'},{'ûĞ–[TLGG^AMÁü'},{'ûùàEfWSGÒT-È×ü'}}
D.dx={name={'ÀiÁ ÛU'},how={'ú@FÃÒÅÇÛE=ÛyHÀEXYT ÆõèCW×AãÆñAXZSCYÕHĞ§w eCÙ@FGwRCDNDÏ.'}}
function D.dx.new(a,L)a.ill,a.seen,a.max,a.tale=k(#az),{},L==1 and 4 or 3,k(#bR)local m,ah={a.ill},{[a.ill]=true}while#m<5 do local c=k(#az);if not ah[c]then ah[c]=true;m[#m+1]=c end end
table.sort(m);a.o=m
end
function D.dx.draw(a,e)e=b.wrap(v(bR[a.tale])..d('Hú@FÃİLÙ&')..a.max-#a.seen..'.',e,444,24,2)+8
for c,o in ipairs(ch)do
local g,B=8+(c-1)%2*236,e+C((c-1)/2)*62
local a8;for S,h in ipairs(a.seen)do if h==c then a8=true end end
b.btn(g,B,228,56,'',not a8 and N(function()if#a.seen<a.max then a.seen[#a.seen+1]=c else b.err=d('ÀpBæP.')end end)or function()end)
b.text(g+6,B+(a8 and 6 or 18),v(o),216,17,true);if a8 then b.bold(g+6,B+29,v(bQ[c][az[a.ill][c+1]]),216,18,true)end
end
e=e+194
b.bold(16,e,d('ö '),300,19);b.btn(330,e-8,142,38,d('÷'),N(function()a.book=1 end));e=e+36
for c,t in ipairs(a.o)do
local g,B=8+(c-1)%2*236,e+C((c-1)/2)*60
b.btn(g,B,c==5 and 464 or 228,54,'',N(function()if t==a.ill then O(#a.seen<=2 and 3 or#a.seen==3 and 2 or 1,d('öNUHĞ§N× =Åõ ÛU~ìÁ ]Ö AìÁrçRe.'))
else O(0,d('Ğ›*AfåHĞ­È&')..b.lower(v(az[a.ill][1]))..d('HĞ‘ÛURNÕïN× AGN~AÔÖ.'))end
end))b.text(g+6,B+16,v(az[t][1]),(c==5 and 464 or 228)-12,19,true)
end
end
local function cE(a)local e=72
for S,t in ipairs(a.o)do
local h=''for c=1,6 do local l=az[t][c+1];if l>1 then h=h..(h~=''and', 'or'')..v(bQ[c][l])end end
b.bold(16,e,v(az[t][1]),448,20)e=b.wrap(h==''and d('Á İLUCÃU')or h,e+26,444,21,3)+12
end
b.btn(8,622,464,60,d('ı '),N(function()a.book=nil end))end
local bP={{''},{''},{''},{''},{''},{'ø'}}D.scale={name={'Ğ›TDEEæø'},how={'úNCMFtHĞ“õ ÒMDŞXJÏGtG*ALÏGtMFç&åB[ÖSVáHùSC[õGudòQS.'}}
function D.scale.new(a,L)a.w=L==1 and{1,3,9}or{1,3,9,27}a.need,a.drug,a.i,a.at,a.miss={},{},1,{},0
for c=1,3 do a.need[c]=1+k(L==1 and 12 or 39);a.drug[c]=(k(2)+(c-1)*2-1)%#bP+1 end
for c=1,#a.w do a.at[c]=0 end
end
function D.scale.draw(a,e)local _,an=a.need[a.i],0
for c,r in ipairs(a.w)do an=an+r*a.at[c]end
b.bold(16,e,d('À ')..a.i..d('  3: ')..v(bP[a.drug[a.i]])..' '.._..d(' '),448,22)e=e+40
local bI=ai((an-_)*3,-34,34)local m=b.oy
b.ink(237,e+14,6,150);b.ink(190,e+164,100,6);b.ink(230,e+6,20,10)
for p=0,2 do b.g:line(90,e+24-bI+p+m,390,e+24+bI+p+m)end
for h=-1,1,2 do
local g,af=240+h*150,e+24+h*bI
b.line(g,af,g-48,af+78);b.line(g,af,g+48,af+78)b.g:polyline({g-56,af+78+m,g-40,af+92+m,g+40,af+92+m,g+56,af+78+m,g-56,af+78+m})local ap=g-40
if h<0 then b.g:polyline({g-22,af+77+m,g-8,af+58+m,g+4,af+54+m,g+22,af+77+m});ap=g+22 end
for c,r in ipairs(a.w)do if a.at[c]==h then local z=12+c*5;b.ink(ap,af+77-z,18,z);b.cut(ap+5,af+80-z,8,2);ap=ap+(h<0 and-20 or 21);if h<0 and ap>g-22 then ap=g-40 end end end
end
b.text(16,e+178,an==_ and d('öÊdoNôFU.')or an<_ and d('À]tQ.')or d('Ğ“ .'),448,20,true)
e=e+212
local l=#a.w
for c,r in ipairs(a.w)do
local g=8+(c-1)*C(468/l)b.btn(g,e,C(468/l)-6,76,'',N(function()a.at[c]=a.at[c]==0 and 1 or a.at[c]==1 and-1 or 0 end))b.bold(g,e+10,r..d(' '),C(468/l)-6,24,true);b.text(g,e+44,a.at[c]==0 and d(' ')or a.at[c]==1 and d('')or d(''),C(468/l)-6,16,true)
end
b.btn(8,e+92,464,64,d('öÇÃDç'),N(function()if an~=_ then a.miss=a.miss+ar(an-_)end
a.i=a.i+1;for c=1,l do a.at[c]=0 end
if a.i>3 then
a.i=3
if a.miss==0 then O(3,d('À]RQ QGFÄ~Apä~FÒXDÛyGXÛEXÆU.'))
elseif a.miss<=2 then O(2,d('Ğ§-IfEæøHĞ‘ÛUR]Q -IM.'))elseif a.miss<=7 then O(1,d('ÀiÙIXÇÑÈûæõÿğ'))
else O(0,d('À]RÕéDHĞ‘F~VGPEÛU~fQ àEÖS.'))end
end
end))end
D.pipes={name={'÷'},how={'ÀZJhCçATOwGMñÔO^fÍYãBóqRY+ãJBOHĞ§w eCM]ZGw .'}}
local a3,a4={0,1,0,-1},{-1,0,1,0}local function bE(E,l)for S=1,l do E=((E<<1)&15)|(E>>3)end;return E end
function D.pipes.new(a,L)a.w,a.h=L==1 and 4 or 5,L==3 and 5 or 4
local r,z=a.w,a.h
local U
for S=1,60 do
local P,ah,Y=1,{[1]=true},{1}while P~=r*z do
local m={}
for w=1,4 do local g,e=(P-1)%r+a3[w],C((P-1)/r)+a4[w];if g>=0 and g<r and e>=0 and e<z and not ah[1+g+e*r]then m[#m+1]=1+g+e*r end end
if#m==0 then break end
P=m[k(#m)];ah[P]=true;Y[#Y+1]=P
end
if P==r*z and(not U or ar(#Y-(r+z+1))<ar(#U-(r+z+1)))then U=Y end
end
U=U or(function()local p={};for g=1,r do p[g]=g end;for e=2,z do p[#p+1]=e*r end;return p end)()local E={}for t=1,r*z do E[t]=({5,3,3,7,5})[k(5)]end
local function a7(i,x)local o=x-i;return o==1 and 2 or o==-1 and 4 or o==r and 3 or 1 end
for c,t in ipairs(U)do
local i=c==1 and 4 or a7(t,U[c-1]);local x=c==#U and 2 or a7(t,U[c+1])
E[t]=(1<<(i-1))|(1<<(x-1))end
local _=0
for t=1,r*z do local l=k(4)-1;local c3=E[t];E[t]=bE(c3,l)end
for S,t in ipairs(U)do for l=0,3 do local i=E[t];local c=S;local cW=c==1 and 4 or a7(t,U[c-1]);local cX=c==#U and 2 or a7(t,U[c+1]);if bE(i,l)==(1<<(cW-1))|(1<<(cX-1))then _=_+l;break end end end
a.m,a.need,a.n=E,_,0
end
function D.pipes.lit(a)local r,z,aA,p,c=a.w,a.h,{},{},1
if a.m[1]&8~=0 then p[1]=1;aA[1]=true end
while c<=#p do
local t=p[c];c=c+1
for w=1,4 do if a.m[t]&(1<<(w-1))~=0 then
local g,e=(t-1)%r+a3[w],C((t-1)/r)+a4[w];local j=1+g+e*r
if g>=0 and g<r and e>=0 and e<z and not aA[j]and a.m[j]&(1<<((w+1)%4))~=0 then aA[j]=true;p[#p+1]=j end
end end
end
return aA,aA[r*z]and a.m[r*z]&2~=0
end
function D.pipes.draw(a,e)local aA=D.pipes.lit(a)local h=C(Q(420/a.w,440/a.h));local aB=C(240-h*a.w/2)b.text(16,e,d('ÀZ]Z&')..a.n..d(' jDN Sáé')..a.need,448,18);e=e+32
b.ink(aB-16,e+h/2-5,16,11);b.ink(aB+h*a.w,e+h*(a.h-0.5)-5,16,11)for t=1,a.w*a.h do
local g,B=aB+(t-1)%a.w*h,e+C((t-1)/a.w)*h
b.box(g,B,h,h)local aS,as,y=g+h/2,B+h/2,7
for w=1,4 do if a.m[t]&(1<<(w-1))~=0 then
local ap,bk=w==4 and g or w==2 and aS or aS-y,w==1 and B or w==3 and as or as-y
local bj,bh=w%2==0 and h/2 or y*2,w%2==1 and h/2 or y*2
b.ink(ap,bk,bj,bh);if not aA[t]then if w%2==0 then b.cut(ap,bk+3,bj,bh-6)else b.cut(ap+3,bk,bj-6,bh)end end
end end
if aA[t]then b.ink(aS-10,as-10,20,20)else b.ink(aS-10,as-10,20,20);b.cut(aS-7,as-7,14,14)end
b.hit(g,B,h,h,N(function()a.m[t]=bE(a.m[t],1);a.n=a.n+1
local S,ae=D.pipes.lit(a)if ae then O(a.n<=a.need+3 and 3 or a.n<=a.need*2+4 and 2 or 1,d('À! Ğ“-ÈÃ+CÕôATLAED=.'))end
end),'piece')end
end
D.lathe={name={'Ğ¢X^VL'},how={'÷OSCÔ=CEÕUEJJHĞ“É~DÉeKNÁKUEA=FUGåä~LEAåUHĞ›=EuJÒfìDGBDÉeKSá.'}}
local cw={{{'Ğ¨'},{'Ğ '},{'Ğ¨'}},{{'Ğ‘ÛCUOø'},{'ùø'},{'Ğ›'}},{{'úFÄ~×ø'},{'Ğ§DZ~×ø'},{'Ğ¨Ñ„'}},{{'Ğ¢'},{'Ğ '},{'Ğ¨'}}}
local cq={1,2,3,4,3,3,3,[19]=3,[21]=4}function D.lathe.new(a,L)a.over,a.size,a.n,a.max,a.a=26+k(22),40+k(50),0,9-L,b2()end
function D.lathe.draw(a,e)local j=R.current;local y=cw[cq[j and j.craftId or 3]or 3]b.bold(16,e,d('ù ')..a.size..d(' ,  ')..a.size+a.over,448,22)
b.text(16,e+30,d('ÀFYZ İLÙ&')..a.max-a.n,448,18);e=e+66
local m,r=b.oy,40+a.over*1.7
b.ink(20,e+20,34,170);b.cut(26,e+30,8,150);b.ink(54,e+78,14,54)b.box(68,e+105-r,300,r*2);b.box(69,e+106-r,298,r*2-2)for c=0,7 do b.line(80+c*36,e+105-r,72+c*36,e+105+r)end
for c=0,18 do b.ink(68+c*16,e+64,9,2);b.ink(68+c*16,e+145,9,2)end
b.g:polyline({368,e+105-C(r)+m,386,e+85-C(r)+m,440,e+85-C(r)+m,440,e+105-C(r)+m,368,e+105-C(r)+m})b.text(372,e+52,d(''),60,16)e=e+226
if a.msg then b.text(16,e,a.msg,448,19,true)end
e=e+34
local bD=({3,2,1})[a.a]local aD={{9,3+bD},{4,bD-1>0 and bD-1 or 1},{1,0}}for c=1,3 do
local g=8+(c-1)*156
b.btn(g,e,152,92,'',N(function()local i,x=aD[c][1],aD[c][2];local bY=I(1,i-x+k(x*2+1)-1)a.over=a.over-bY;a.n=a.n+1;a.msg=d('÷ ')..bY..d(' ')
if a.over<0 then
if a.over==-1 then O(1,d('ùB*ÔV åHşVLIÔGÒrÔø+.'))else O(0,d('ØMFÔHşVLIMÊ*A[DeqTtìN.'))end
elseif a.over==0 then O(3,d('ßNéJNHĞœDN ** NçG AAML ÉqDç.'))elseif a.n>=a.max then O(a.over<=2 and 2 or a.over<=6 and 1 or 0,d('Ğ˜DÉeKQHúDLÙIÔO *ÔVF&')..a.over..'.')end
end))b.text(g+4,e+12,v(y[c]),144,16,true);b.bold(g+4,e+50,aD[c][2]==0 and'1'or I(1,aD[c][1]-aD[c][2])..'-'..aD[c][1]+aD[c][2],144,22,true)end
b.btn(8,e+106,464,58,d('÷ÇTtz'),N(function()O(a.over<=1 and 3 or a.over<=3 and 2 or a.over<=8 and 1 or 0,d('÷LHĞ›O *ÔVF&')..a.over..'.')end))
end
local aC={1,5,10,25,50,100,200}local bN={{'şÓBruy'},{'ĞœLtroÆy'},{'Ğœ'},{'÷ëiGSÍ'},{'Ğ£ø'}}
D.till={name={'úNsIqT'},how={'şCÎqåÒAEÏUDAe Æ+ VHúNsI Á QZ.'}}local function cM(l)local c=0;for t=#aC,1,-1 do c=c+l//aC[t];l=l%aC[t]end;return c end
local function ba(l)return'$'..l//100 ..'.'..(l%100<10 and'0'or'')..l%100 end
function D.till.new(a,L)a.i,a.q,a.put,a.bad,a.more=1,{},{},0,0;for c=1,3 do local bB=L==1 and k(38)*5 or k(380);a.q[c]={bB,bB<=100 and(k(2)==1 and 100 or 200)or bB<=200 and 200 or 500,k(#bN)}end end
function D.till.draw(a,e)local p=a.q[a.i];local an,l=0,#a.put
for S,c in ipairs(a.put)do an=an+aC[c]end
e=b.wrap(v(bN[p[3]])..'. '..d('À ')..ba(p[1])..d(',  ')..ba(p[2])..'.',e,444,26,2)+10
b.card(8,e,464,96);b.bold(20,e+10,d('ù : ')..ba(an),440,22)
for c,t in ipairs(a.put)do if c<=14 then local g=34+(c-1)*31;local T=e+66;local m=b.oy;local A=9+t;local f={};for i=0,10 do f[#f+1]=J(g+math.cos(i*0.6283)*A);f[#f+1]=J(T+math.sin(i*0.6283)*A+m)end;b.g:polyline(f)end end
e=e+110
for c=1,#aC do local g=8+(c-1)%4*117;b.btn(g,e+C((c-1)/4)*78,112,70,c<6 and aC[c]..d(' ø')or'$'..aC[c]//100,N(function()if#a.put<14 then a.put[#a.put+1]=c end end))end
b.btn(359,e+78,112,70,d('Ğ£'),N(function()a.put[#a.put]=nil end))b.btn(8,e+166,464,66,d('úÇÎ'),N(function()local _=p[2]-p[1]if an~=_ then a.bad=a.bad+1;a.note=d('ÀF~MçPQ&TGXEE')..ba(_)..'.'else a.more=a.more+l-cM(_);a.note=d('ÀF~MçPQIZWe.')end
a.put={};a.i=a.i+1
if a.i>3 then a.i=3;O(a.bad==0 and(a.more<=1 and 3 or 2)or a.bad==1 and 1 or 0,a.bad==0 and d('úNsIJDÌH÷uñÎCMOÌ.')or d('÷SLAzGFyGw U.'))end
end))if a.note then b.text(16,e+246,a.note,448,17,true)end
end
D.ledger={name={'ù '},how={'ö YU~DFCTHùSCÁ AXSHĞ¢AÔDGËÕïÒYíJ.'}}
local function b8(a,L)a.r={}local a5=k(6)for c=1,6 do
local aM=L==1 and k(2)or k(3)local i,x=aM==3 and 2+k(L==3 and 17 or 8)or 10+k(L==1 and 60 or 400),aM==3 and 2+k(8)or 5+k(L==1 and 40 or 300)if aM==2 and x>i then i,x=x,i end
local h=aM==1 and i+x or aM==2 and i-x or i*x
if c==a5 then h=h+({10,-10,1,-1,2})[k(5)]*(h>10 and 1 or 0)+(h<=10 and 1 or 0)end
a.r[c]={i,aM,x,h}end
a.bad=a5
end
function D.ledger.new(a,L)a.lv,a.i,a.miss=L,1,0;b8(a,L)end
function D.ledger.draw(a,e)b.text(16,e,d('Ğ› ')..a.i..d('  3 jËZ ')..a.miss,448,19);e=e+34
b.box(8,e,464,420);b.line(70,e,70,e+420)for c,A in ipairs(a.r)do
local B=e+(c-1)*70
if c>1 then b.line(8,B,472,B)end
b.text(26,B+22,c,40,20);b.bold(90,B+18,A[1]..' '..({'+','-','x'})[A[2]]..' '..A[3]..' = '..A[4],370,26)b.hit(8,B,464,70,N(function()
if c==a.bad then
a.i=a.i+1
if a.i>3 then a.i=3;O(a.miss==0 and 3 or 2,d('öCAXeHú[BëT^DJGÈÁ @QAİS.'))else b8(a,a.lv)end
else a.miss=a.miss+1;b.err=d('Ğ—ÊIÁRNU.');if a.miss>=2 then O(a.i>1 and 1 or 0,d('ödÆJ*AóUHĞ¢òIt.'))end end
end),'line')end
end
local cl={{'Ğ‘ÿ'},{'ı'},{'Ğ‘'},{'Ğ£'},{'Ğ“'},{'ı'},{'À'},{'Ğ§'},{'ı'}}local be={{'Ğ¢'},{'À'},{'Àø'},{'şÑ'},{'÷'},{'À'},{'Ğ‘'},{'÷Á'},{'ıø'}}
D.order={name={'öÁ  '},how={'ØMOCMGM+ MpSCàEEÓÚ.'}}function D.order.new(a,L)a.s,a.put={},{};local ah={};while#a.s<3+L do local c=k(9);if not ah[c]then ah[c]=true;a.s[#a.s+1]=c end end end
function D.order.draw(a,e)local j=R.current;local aQ=not a.gig and j and j.craftId==23 and be or cl
if not a.go then
e=b.wrap(aQ==be and d('ÀÁñMLH÷CçAë:')or d('úÑ„øKÖL* [YU O:'),e,444,26)+12
for c,t in ipairs(a.s)do b.bold(60,e+(c-1)*46,c..'. '..v(aQ[t]),380,26)end
b.btn(8,600,464,70,d('Ğ—<|>'):gsub('<(.-)|(.-)>',b.person.sex==2 and'%2'or'%1')..'',N(function()a.go=1 end));return
end
b.text(16,e,d('Ğ§ÈEM UF ')..#a.put+1 ..'?',448,21);e=e+36
for c=1,#a.s do b.box(8+(c-1)*77,e,72,40);if a.put[c]then b.text(10+(c-1)*77,e+12,v(aQ[a.put[c]]),68,14,true)end end
e=e+60
for t=1,9 do b.btn(8+(t-1)%3*156,e+C((t-1)/3)*92,152,84,v(aQ[t]),N(function()a.put[#a.put+1]=t
if#a.put==#a.s then
local ae=0;for c=1,#a.s do if a.s[c]==a.put[c]then ae=ae+1 end end
local by=#a.s-ae
O(by==0 and 3 or by<=2 and 1 or 0,by==0 and d('÷ZEÃZHıå-ÈBV DW+ oÌL KZÛD.')or aQ==be and d('÷hBTLIJCX+DhHĞ—L æ*GÈÑÈÆçDÏ.')or d('Ğœpqì=ôÆQHúãÑŠQ AMË* uÑŠ=O.'))
end
end))end
end
local bf={{'À'},{'÷'},{'Ğ¨Ñ„Á'},{'Ğ¨'}}D.truth={name={'À'},how={'öUhKYH÷ÛEQZtTLAJGzUHùSCUP.'}}
local function bJ(a,aH)local l=0;for c=1,4 do local h=a.s[c];local G;if h[1]==1 then G=aH==h[2]elseif h[1]==2 then G=aH~=h[2]else G=aH==h[2]or aH==h[3]end;if G then l=l+1 end end;return l end
q.truths=bJ
function D.truth.new(a,L)for S=1,400 do
a.s={}for c=1,4 do local y=k(L==1 and 2 or 3);local i=k(4);local x=i%4+1;if y==2 and k(2)==1 then i=c end;a.s[c]={y,i,x}end
a.n=k(2)==1 and 1 or L==1 and 3 or k(3)local bs,aH=0,0
for M=1,4 do if bJ(a,M)==a.n then bs=bs+1;aH=M end end
if bs==1 then a.who=aH;break end
end
if not a.who then a.s={{1,2,3},{2,2,3},{2,3,4},{1,1,2}};a.n=2;a.who=1;for M=1,4 do if bJ(a,M)==2 then a.who=M end end end
a.lives=2;a.loot=k(4)end
local ck={{''},{' '},{'MFD~V'},{'ÇJÖ'}}function D.truth.draw(a,e)e=b.wrap(d('ÀFL sV&')..v(ck[a.loot])..d('HÀJqTL&')..a.n..d('  4.'),e,444,26,3)+14
for c=1,4 do
local h=a.s[c]b.card(8,e,464,92,N(function()if c==a.who then O(a.lives==2 and 3 or 2,d('öÁãÙHöUPRÕ AË*GCdôJ.'))else a.lives=a.lives-1;if a.lives==0 then O(0,d('ùUÄ~uÅïXàÎGBUP~ìÁRÓ øV.'))else b.err=d('ùCYSáHúDLïYí@V.')end end
end))b.bold(20,e+12,v(bf[c]),430,20)local i,x=v(bf[h[2]]),v(bf[h[3]])b.text(20,e+48,h[1]==1 and d('ûö: ')..b.lower(i)..d('Â»')or h[1]==2 and(h[2]==c and d('ûĞ­Èfü')or d('ûĞ¢ÒfUP&')..b.lower(i)..d('Â»'))or d('ûĞ˜ ')..b.lower(i)..d(',  ')..b.lower(x)..d('Â»'),440,19)
e=e+100
end
b.text(16,e+4,d('ùSC[åGÈUP.'),448,18,true)end
D.field={name={'úO ËY+'},how={'ÀFSCCVäGA[YqfDÃhHùCÙsõõ VçHùPC[sÿõRJÿÍ[.'}}
function D.field.new(a,L)local r,z=5,L==1 and 4 or 5
local U
for S=1,80 do
local P=k(r*z);local ah,Y={[P]=true},{P}while true do
local m,bo={},9
for w=1,4 do
local g,e=(P-1)%r+a3[w],C((P-1)/r)+a4[w];local j=1+g+e*r
if g>=0 and g<r and e>=0 and e<z and not ah[j]then
local l=0;for o=1,4 do local i,x=g+a3[o],e+a4[o];if i>=0 and i<r and x>=0 and x<z and not ah[1+i+x*r]then l=l+1 end end
if l<bo then bo,m=l,{j}elseif l==bo then m[#m+1]=j end
end
end
if#m==0 then break end
P=m[k(#m)];ah[P]=true;Y[#Y+1]=P
end
if#Y>=r*z-5 and#Y<=r*z-1 and(not U or#Y<#U)then U=Y elseif not U and#Y==r*z then a.full=Y end
end
U=U or a.full or{1,2,3,4,5,10,9,8,7,6};a.full=nil
a.w,a.h,a.p,a.all,a.back=r,z,{U[1]},#U,0
a.free={};for t=1,r*z do a.free[t]=0 end;for S,t in ipairs(U)do a.free[t]=1 end
a.best=U
end
function D.field.draw(a,e)local h=84;local aB=30;local bn=R.current and R.current.craftId==8
b.text(16,e,d('À ')..#a.p..d('  ')..a.all..d(' jZ Xo ')..a.back,448,18);e=e+30
local bG={};for c,t in ipairs(a.p)do bG[t]=c end
local m=b.oy
for t=1,a.w*a.h do
local g,B=aB+(t-1)%a.w*h,e+C((t-1)/a.w)*h
if a.free[t]==0 then
if bn then b.g:polyline({g+14,B+64+m,g+30,B+34+m,g+48,B+26+m,g+70,B+64+m,g+14,B+64+m});b.line(g+48,B+26,g+44,B+62)else b.box(g+16,B+22,52,46);b.g:polyline({g+10,B+24+m,g+42,B+6+m,g+74,B+24+m});b.ink(g+36,B+46,12,22)end
else
b.box(g,B,h,h)if bG[t]then for c=1,6 do b.ink(g+6,B+c*12-2,h-12,2)end elseif bn then for c=0,5 do local i,x=g+14+c%3*24,B+24+C(c/3)*32;b.line(i,x,i,x+14);b.line(i,x+4,i-5,x-2);b.line(i,x+4,i+5,x-2)end
else for c=0,4 do b.line(g+14+c*13,B+30+c*17%29,g+22+c*13,B+34+c*17%29)end end
b.hit(g,B,h,h,N(function()local bv=a.p[#a.p]if#a.p>1 and(t==a.p[#a.p-1]or t==bv)then a.p[#a.p]=nil;a.back=a.back+1;return end
if bG[t]then return end
local cJ,cK=ar((t-1)%a.w-(bv-1)%a.w),ar(C((t-1)/a.w)-C((bv-1)/a.w))if cJ+cK~=1 then b.err=d('Ğ¢ÛE[Ùsõõ Vç.');return end
a.p[#a.p+1]=t
if#a.p==a.all then O(a.back<=1 and 3 or a.back<=8 and 2 or 1,bn and d('ÀWCKFUGTtìÁUHĞ“JAìôËóŞAYu*.')or d('ıhL uÁGAAYU~uAh.'))end
end),'cell')end
end
local P=a.p[#a.p];local g,B=aB+(P-1)%a.w*h,e+C((P-1)/a.w)*h
b.cut(g+24,B+16,36,54);b.box(g+24,B+16,36,54);u.drawMan(g+42,B+30,b.ink,2)b.btn(8,e+a.h*h+14,464,54,d('úDŞë'),N(function()O(a.all-#a.p<=2 and 1 or 0,d('úDLÙIV&')..a.all-#a.p..'. '..d('ØBTGÈÑÈoU.'))end))
end
D.tune={name={'Ğœ'},how={'ÀÙ@SC[UdAoMOCR@HÀ@+ UdoFõáGAQYõ XEJI[ÚAÌHĞ¢AÑ„J.'}}
local function b4(l)local p,c={},k(5);for t=1,l do p[t]=c;local h=k(3)==1 and 2 or 1;c=c+(k(2)==1 and h or-h);if c<1 then c=1+h elseif c>5 then c=5-h end end;return p end
function D.tune.new(a,L)a.n,a.i,a.bad,a.put,a.look=3+L,1,0,{},1;a.q=b4(a.n)end
function D.tune.draw(a,e)b.text(16,e,d('Ğ¤ ')..a.i..d('  3 Â·  ')..a.bad,448,18)b.card(8,e+28,464,190)for c=0,4 do b.ink(22,e+70+c*24,436,1)end
local aK=a.look and a.q or a.put
for c,G in ipairs(aK)do
local g,aL=20+(c-0.5)*436/#a.q,e+70+(5-G)*24
for p=-7,7 do local r=J((1-(p/8)^2)^0.5*10);b.ink(g-r+C(-p/3),aL+p,r*2,1)end
b.ink(g+9,aL-42,2,42);if c%3==0 then b.line(g+10,aL-42,g+20,aL-28);b.line(g+10,aL-41,g+20,aL-27)end
end
if a.look then
b.wrap(d('ØMOGçBÁKQY:RóGOGN× De.'),e+236,444,27)
b.btn(8,e+330,464,74,d('ØMOGJõ'),N(function()a.look=nil end));return
end
b.text(16,e+228,a.note or d('Ğ˜J&BOäCUGJBÖä.'),448,18)for c=1,5 do local g=8+(c-1)*93
b.box(g,e+260,90,190);b.box(g+1,e+261,88,188);if c>1 then b.ink(g-24,e+260,45,104)end
b.hit(g,e+260,90,190,N(function()local l=#a.put+1
if a.q[l]==c then a.put[l]=c;a.note=nil else a.bad=a.bad+1;a.note=d('Ğ¤L! ùî[UB')..(a.q[l]>c and d('.')or d('.'))end
if#a.put==#a.q then
if a.i==3 then O(a.bad==0 and 3 or a.bad<=2 and 2 or a.bad<=5 and 1 or 0,a.bad<=2 and d('ÀÙs^UBÿÁRÆKM MW+GBÃó îCDKPQ.')or d('ĞœQY^LB^fJHùEL.'))
else a.i,a.put,a.look,a.q=a.i+1,{},1,b4(a.n)end
end
end),d(' ')..c)end
end
D.quiz={name={'Ğ›õ õ'},how={'örJhõKE]Î Aÿ ÑåEJHúVdzI[THĞ¢AÏË.'}}
local function bU()local aK,y,m={},u.Cities(),{}for c,a in ipairs(y)do if not a.ghost then aK[#aK+1]=c end end
local function aG(ae)for S=1,60 do local c=aK[k(#aK)];local ah;for S,g in ipairs(m)do if g==c then ah=true end end;if not ah and(not ae or ae(y[c]))then return c end end end
local bu=k(4)if bu==1 then
for c=1,3 do m[c]=aG()end
if#m==3 then local x=1;for c=2,3 do if y[m[c]].pop>y[m[x]].pop then x=c end end;return{d('ıy~ Ñ êZ Û?'),u.title(y[m[1]]),u.title(y[m[2]]),u.title(y[m[3]]),r=x}end
elseif bu==2 then
local l=u.country(b.hero);local ak=u.Countries();l=k(2)==1 and l or ak[k(b.nations)]m[1]=l.cap;m[2],m[3]=aG(),aG()if m[2]and m[3]then local h=k(3);local aw={u.title(y[m[2]]),u.title(y[m[3]])};table.insert(aw,h,u.title(y[m[1]]));return{d('÷WøBDJd')..u.title(l)..'?',aw[1],aw[2],aw[3],r=h}end
elseif bu==3 then
local i=aG(function(a)return a.now>0 and a.items[1]end)if i then local M=y[i].items[1];m[1]=i;m[2]=aG(function(a)for S,g in ipairs(a.items)do if g==M then return false end end return true end);m[3]=aG(function(a)for S,g in ipairs(a.items)do if g==M then return false end end return true end)
if m[2]and m[3]then local h=k(3);local aw={u.title(y[m[2]]),u.title(y[m[3]])};table.insert(aw,h,u.title(y[i]));return{d('Ğ“CÅõ&')..b.lower(u.goods(M))..'?',aw[1],aw[2],aw[3],r=h}end end
end
local g,e=u.xy(b.hero);local function a9(c)local i,x=u.xy(u.cityHex(c));return(i-g)^2+(x-e)^2 end
m={};for c=1,3 do m[c]=aG(function(a)return a.cells[1]~=b.hero end)end
if#m<3 then return{d('÷ÛE=RRÆyU Y?'),'365','366','367',r=2}end
local x=1;for c=2,3 do if a9(m[c])<a9(m[x])then x=c end end
return{d('ıy~ê ÔCàE@õÎ?'),u.title(y[m[1]]),u.title(y[m[2]]),u.title(y[m[3]]),r=x}
end
function D.quiz.new(a)a.i,a.ok,a.q=1,0,bU()end
function D.quiz.draw(a,e)local cz={{'şÓBrYSQw'},{'ĞœLG@pRÁ oÆhV'},{'÷ëitrFDõGíXÍ@V'}}
e=b.wrap(v(cz[a.i])..':',e,444,26)+4
e=b.wrap('Â«'..a.q[1]..'Â»',e,444,30)+14
for c=1,3 do b.btn(8,e+(c-1)*78,464,68,a.q[c+1],N(function()if c==a.q.r then a.ok=a.ok+1;a.note=d('ö.')else a.note=d('ù: ')..a.q[a.q.r+1]..'.'end
a.i=a.i+1
if a.i>3 then a.i=3;O(a.ok,a.ok==3 and d('örMË*AMpŞÁ Mse=&oÆhõ.')or a.ok>0 and d('÷ëitrFDõ MJ*GÒäÕ.')or d('Ğ­çõ oy* DitrFDõ.'))else a.q=bU()end
end))end
b.text(16,e+246,(a.note or'')..d(' ö: ')..a.ok,448,19)end
D.seek={name={'À'},how={'Ğ“-È[èDCKåGBwRrMLHıÎ^ËBMThVGÛEZ EøQ:RóGO AGfXÆy.'}}
function D.seek.new(a,L)a.w=5+(L>1 and 1 or 0);a.x,a.y,a.t,a.left,a.n=k(a.w),k(a.w),{},6-C(L/3),0 end
function D.seek.draw(a,e)local h=C(440/a.w);local aB=240-C(h*a.w/2)b.text(16,e,d('ÀF İLÙ&')..a.left,448,20)for x=1,a.w do for i=1,a.w do
local g,B=aB+(i-1)*h,e+30+(x-1)*h;local c=i*10+x;local G=a.t[c]b.box(g+2,B+2,h-4,h-4)if G then b.bold(g,B+C(h/2)-14,tostring(G),h,26,true)else local A=(i*7+x*13)%4;b.line(g+14+A*4,B+h-18,g+18+A*4,B+h-28);b.line(g+22+A*4,B+h-18,g+20+A*4,B+h-26);if A==1 then b.line(g+h-26,B+18,g+h-14,B+18)end end
if not G then b.hit(g,B,h,h,N(function()local w=ar(i-a.x)+ar(x-a.y);a.t[c]=w;a.n=a.n+1;a.left=a.left-1
if w==0 then O(a.n<=3 and 3 or a.left>=1 and 2 or 1,d('öKUHĞ›LEAWLGTRàÎ.'))elseif a.left<=0 then O(0,d('öNHĞ˜ÇXEEÓGCdusL.'))end
end),i..':'..x)end
end end
end
function q.gig(c,M)if q.cur and not q.cur.stars then b.err=d('÷XLBoySCXP.');b.screen='hands';return false end
local a={k=c,gig=M,day=F()}q.cur=a;D[c].new(a,M.lv or 1);b.screen='hands'
return true
end
function q.start(c)local j=R.current
c=c or q.pick(j)if not c or q.cur and not q.cur.stars then return false end
local a={k=c}q.cur=a;D[c].new(a,b2());q.last=F();q.next=F()+14+k(14)b.screen='hands'return true
end
function q.ready()local j=R.current;return j and q.kind(j)and u.S(b.hero)==j.cid and F()-q.last>=7 end
function q.take()if q.cur and not q.cur.stars then b.screen='hands';return true end
if not q.ready()then b.err=d('Ğ¢ÉUCÅEÎõKJé=ÅõH÷sõÿCN× =&')..I(1,7-(F()-q.last))..'.';return false end
if b.person.energy<20 then b.err=d('Ğ Afõá&ÕÒ20 YFD.');return false end
return H.tx(function()b.person.energy=b.person.energy-8;return q.start()end)end
local function aJ()local a=q.cur
if not a then b.screen=u.S(b.hero)and'place'or'map';return end
local M=D[a.k]b.header(v(M.name),a.gig and b.Gigs.title(a)or R.current and R.current.posTitle or nil)if a.stars then
local m=b.oy
for c=1,3 do
local g,e,f=150+(c-1)*90,130,{}for i=0,10 do local A=i%2==0 and 34 or 14;f[#f+1]=J(g+math.sin(i*0.62832)*A);f[#f+1]=J(e-math.cos(i*0.62832)*A+m)end
b.g:polyline(f);if c<=a.stars then
for p=-33,29,2 do
local aI={}for o=1,#f-2,2 do local bT,bg,cC,bV=f[o],f[o+1]-m-e,f[o+2],f[o+3]-m-e;if(bg<=p)~=(bV<=p)then aI[#aI+1]=bT+(cC-bT)*(p-bg)/(bV-bg)end end
table.sort(aI);for o=1,#aI-1,2 do b.ink(aI[o],e+p-1,aI[o+1]-aI[o],2)end
end
end
end
local e=b.wrap(a.text,196,444,28,6)+12
b.wrap(a.gain,e,444,24,4)b.btn(8,560,464,70,d('ş'),function()local b_=a.gig;q.cur=nil;if b_ then b.Gigs.leave(b_)elseif b.Runs and b.Runs.cur and b.Runs.cur.at then b.screen='run'elseif q.back=='week'then q.back=nil;K.close()else b.screen='jobs'end end)
return
end
if not a.seenHow then
b.wrap(v(M.how),96,444,28)b.btn(8,540,464,70,d('ù'),N(function()a.seenHow=1 end))if a.gig and not a.gig.dark then b.btn(8,618,464,56,d('÷ÅÇTRG× Ü'),N(function()O(1,d('÷ÅLA× ÊTGÒÅLH÷[MóÎV.'))end))end
return
end
if a.book then return cE(a)end
M.draw(a,72)end
q.drawing=aJ
K.add({hand_call={t={'Ğ¢ÉUCÅ'},x={'{n}','{n}'},o={{{'öÚïÓ+'},function(S,i)q.start(i.k);q.back='week';return d('ödo*AÉTh.')end,{'',''}},
{{'Ğ£DŞÉ+'},{stress=-3},{'şÉ~J*áHĞ¢òIJThÍu Ñ+ Bus+GT~J rUÖAMFUD.'}}}}})local a1={tune={'Ğ§N× èrJGBUdİ*AÛEåHĞœÜ.'},quiz={'Ğ“ÉBì×ã@iK[hrAMOÍÉä.'},seek={'Ğ£èDtÛGeI]äHĞ˜ÇXEr+.'},
cut={'Ài×ôÛUHĞ¥É YGAÑÈÖ.'},dx={'Ğ‘ÛU~KÃyipC]~èGAOÈfMOVGÈrO.'},scale={'Ğ øKÄGTIÃ@GÛU~Á.'},
pipes={'Ğ“-ÈJÜGM+B×ãVBAYH÷wBzGÒ[=~D èO.'},lathe={'ùî[Y[VLGÒåXHØ@ZñåCYX.'},till={'ı oWQGBNsIV.'},
ledger={'ùBDWCAÔDGAÃT+ å-ÈfëHúÇXEEJ.'},order={'Ğ§rGCZpKJGoÆÇ=yÎ.'},truth={'Ğ§VóEZpKJUGAC@KzÄAÌo.'},field={'ùEuAÁ EwUdAfÅÇÔO Z.'}}
local cv={tune={'ÀYR U XDhõKqQYõHÀAóU.'},quiz={'Ğ˜ îEêBìB@ÜT&ûÀFó*HöÁGTRdTLğ'},seek={'öqXYqMD*AM DHöBÑ„Ó*^Ó QGw eëÄ~UN.'},
cut={'Ğ§QZtrFDõ DKM UHödàEoLHúíìÁrÜqAJGMTP.'},dx={'Ğ‘~ÛU~LRr[ÔøCAA oL EAD.'},scale={'÷ëÉTG@]~MR MFGòIKãÙsçG@BAæP.'},
pipes={'Ğ–*ød+GCdMOôVGXLAh = JHúífTV.'},lathe={'öRÿIì×ôuJUHùC+L&ËáKpõ ëçõ G^X.'},till={'şÓBruy~XBhGudTP&ÙIEøeëGA[òÊSLBh.'},
ledger={'Ğ ^ÆLBqA^AfXÌHĞ p uÅïAMLRÓ Éç.'},order={'Ğ“İAE M òÊThõKåKNH÷ T J+RéÁRCFD+.'},truth={'Ğ¢@GyEdJLGìL @ÜçHûĞ“õH÷ğ'},field={'ùBhqJ@qìLA@VIãÙs=EJXH÷åôWèGM+ MË*AhrMTÇÿÁ J.'}}
K.add({hand_thanks={t={'öRMOÔ'},x={'{n}','{n}'},o={{{'ÀÙVIz'},{mood=12,stress=-10,fame=2},{'Ğ§~İ h.'}},{{'ÀËŞoWŞZEXLD'},{trust=4,rec=1},{'÷ZEoW*HşÔUG[ ÔD.'}}}},
hand_claim={t={'Ğ–'},x={'ùLOtÌÁK[DW ÆHö Á EhqJ@GrMFUDAA.'},o={{{'ÀNsQÇBÏ~Á'},{cash=-8,energy=-15,trust=3,skl=2},{'ÀNsQLHöpõ LuqåKCQZtXÆL [MY.'}},
{{'úÑŠOGÈëthV'},{stress=8,fine=10},{'ùLOtÌ*áGÈhVGANL BÑå.'}}}}})local function a0(f)for c=#q.log,1,-1 do local o=q.log[c]
if F()>=o.d and f.alive and not b.noEvents and not K.q[1]and(o.s==3 or R.current)then table.remove(q.log,c);K.push(o.s==3 and'hand_thanks'or'hand_claim',{n=v(cv[o.k])});break end
end
local j=R.current
if not(q.cur and q.cur.gig)and(not j or q.cur and F()-q.last>13)then q.cur=nil end
if not f.alive or b.noEvents or not j or F()<q.next or K.q[1]or not q.ready()or(j.weeksWorked or 0)<1 or(f.illness or 0)>1 or b.Trip and b.Trip.away()or q.cur then return end
local c=q.pick(j)if c and K.push('hand_call',{k=c,n=v(a1[c])})then q.next=F()+28+k(21)end
end
H.reg('hands',{reset=function()q.cur,q.next,q.last,q.n,q.three,q.back,q.log=nil,10,-9,0,0,nil,{}end,week_end=a0,extra=function()return{c=q.cur,n=q.next,l=q.last,k=q.n,t=q.three,g=q.log}end,setExtra=function(g)q.cur,q.next,q.last,q.n,q.three,q.log=g.c,g.n or F()+5,g.l or-9,g.k or 0,g.t or 0,g.g or{}end,
deal_cards=function(aq)if q.cur and not q.cur.stars then aq[#aq+1]={d('ØyS&')..v(D[q.cur.k].name),b.go('hands')}elseif q.ready()then aq[#aq+1]={d('öÚIÉUCÅE[J@'),q.take}end end,
screens={hands=aJ},})
end
