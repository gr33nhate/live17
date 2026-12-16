local F=L17
do
local b=F.V
local Z,bE,V,E,ao,P=F.math.fl,F.math.abs,F.math.min,F.math.max,F.math.round,F.math.clamp
local d=b.L
local k,aa,ag,I,X=b.World,b.Civic,b.Know,b.Hero,b.Items
local f={origin=1,s=nil,pending=false,
goal=0,goalDone=false,mods={},}local s={list={},pending=nil,next=25,news=nil}b.Story,b.Events=f,s
local O
local function u(B)return B and d(B[1],B[2])or''end
local function by(m)return(m.d and(m.d.care+m.d.clean+m.d.safe)or 10)+(m.class or 1)*6+(m.now or 0)*2 end
local function a5(_,cN)local aA,bi
for z,L in ipairs(_)do
local c=cN(k.Cities()[L],L)if c and(not bi or c>bi)then aA,bi=L,c end
end
return aA
end
local function b_(_)return a5(_,function(m)return m.class==1 and 100-by(m)-(m.now or 0)*10 or nil end)end
local function bt(_)return a5(_,function(m)return by(m)end)end
local function cI(_)return a5(_,function(m)return m.class>=2 and 100-by(m)or nil end)end
local function cD(_)return a5(_,function(m)return(m.now or 0)*10-(m.d and m.d.clean or 5)end)end
local function an(e,cH,bV)local q=k.Cities()[e]local cV,cX=k.xy(q.cells[1])local A={}for L,m in ipairs(k.Cities())do
if L~=e and not m.ghost and(not m.roadNet or m.roadNet==q.roadNet)and(not bV or bV(m))then
local cW,cY=k.xy(m.cells[1])A[#A+1]={L,bE(cV-cW)+bE(cX-cY)}
end
end
table.sort(A,function(i,G)if i[2]==G[2]then return i[1]<G[1]end;return i[2]<G[2]end)local j=A[V(cH or 1,#A)]return j and j[1]or e
end
local function ay(e,v)v.cid=e;f.mods[#f.mods+1]=v;return v end
local function M(bu,bj,cK,e,cR)local q=ag.addContact(d(bu,bj),cK,e,0);q.trust=cR;return q end
local function bW(cP,bu,bj)b.log(cP,d(bu,bj))end
local ar={{id='plain',story='letter',t={'ú '},d={'Ğ TÌE,ÇTSKe,DMÅ &'}},{id='village',story='road',native=true,pick=b_,t={'Ğ“ '},
d={'ùd*Uø,DÓÃ,A MÛV$6'},go=function(a)a.cash,a.bagType,a.rations,a.edu,a.familyTier,a.meds=6,0,4,1,1,0
I.gainCraft(a,8,14);a.housing,a.homeCid='relatives',a.home
end},{id='ruins',story='rebuild',native=true,pick=cI,t={'ñEA Ä='},
d={'tVfjøzRêwGĞ­HAw'},go=function(a,e)a.cash,a.rations,a.noKin=16,3,true
ay(e,{clean=-7,care=-7,safe=-5,econ=-40,left=260,total=260,ruin=1})if b.Past then b.Past.makeRuin(e);aa.economy()end
X.ownedHome[e]={cond=2,upkeep=4,tenant=false,rentRate=20}I.gainCraft(a,4,8)end},{id='lame',story='own_way',pick=bt,t={'Ğ‘ïÌEWEÛòï'},d={'şe åF,ò M KÁh ÄÚ'},
go=function(a)a.cash=110;a.traits.lame=true;X.bag[15]=1;a.stats[6]=V(10,a.stats[6]+1)end},{id='face',story='own_way',pick=bt,t={'Ğ‘ïÌE,RÃÁTVJø'},d={'äAyR@õh,AìHÄDV'},
go=function(a)a.cash=95;a.traits.scar=true;a.stats[2]=V(10,a.stats[2]+1)end},{id='lungs',story='own_way',pick=cD,t={'÷ Á'},d={'öIAJjFLp]YSKÛ'},
go=function(a)a.cash=58;a.traits.lungs=true;a.meds=2;a.health=78;a.chronic=1 end},{id='deaf',story='own_way',native=true,t={'Ğ“'},d={'Ğ ÅÈNIL Ö=AÄ'},go=function(a,e)a.cash=40;a.traits.deaf=true;I.gainCraft(a,7,26)
M('ĞœĞ°ÑÑ‚ĞµÑ€ ĞĞºĞ¸Ğ¼','Master Akim',d('yÑ‰W=O èN'),e,48)end},{id='debt',story='debt',native=true,t={'÷ '},d={'úoøR×w,LL $180wï'},
go=function(a,e)a.cash=24;a.familyTier=1
b.EduLaw.loans[1]={id=1,country=k.Cities()[e].country,principal=180,rate=0.12,accruedInt=0,weeklyPay=5,nextDueDay=14,stage=0,kind='family'}end},{id='prison',story='second',t={'À õ'},
d={'÷]Ã[W$11LpuWYHÄõAA'},go=function(a,e)a.cash,a.traits.record,a.noKin,a.housing,a.homeCid=11,true,true,'none',0
a.stats[1]=V(10,a.stats[1]+1);a.tent=true;a.rations=3
M('Ğ“Ñ€Ğ¸ÑˆĞ° Ğ¡Ğ¸Ğ¿Ğ»Ñ‹Ğ¹','Hoarse Gregory',d('ÍJAN'),e,40)
end},{id='heir',story='house',t={'ùyfN]'},d={'Ğ§ÌELwWYHÏA-] ÄO'},go=function(a,e)a.cash,a.noKin=20,true
X.ownedHome[e]={cond=1,upkeep=6,tenant=false,rentRate=30}
end},{id='refugee',story='stranger',foreign=true,t={'Ğ‘ø'},d={'Ğ§BI=,D EÆ,D =Y'},go=function(a)a.cash,a.traits.foreign,a.noKin,a.housing,a.homeCid=9,true,true,'none',0
a.tent,a.rations=true,4;a.stats[2]=V(10,a.stats[2]+1)end},{id='orphan',story='sibling',t={'÷E&LÑ‰OBNÄ'},d={'öyÓŞJAéõVTS O^Z'},go=function(a)a.cash,a.noKin,a.familyTier,a.housing,a.homeCid=19,true,1,'none',0 end},
{id='soldier',story='comrade',t={'÷[QzAÆ'},d={'öÑ‰WYLÉCui'},go=function(a,e)a.cash,a.bagType,a.rations,a.chronic,a.stress,a.health=22,3,5,1,38,80
a.stats[1],a.stats[2]=V(10,a.stats[1]+1),V(10,a.stats[2]+1);a.tent=true;a.traits.shell=true
end},{id='sailor',story='shore',t={'Ğœ^dP'},d={'÷TBJW ÔÎQ zÊÜóJ'},
go=function(a,e)a.cash,a.noKin,a.housing,a.homeCid,a.bagType=46,true,'none',0,2
I.gainCraft(a,6,16);I.gainCraft(a,4,8)M('Ğ‘Ğ¾Ñ†Ğ¼Ğ°Ğ½ Ğ ÑĞ±Ğ¾Ğ¹','Pockmarked Boatswain',d('AÒSB='),e,42)end},{id='outcast',story='will',native=true,pick=bt,t={'Ğ›ÁÆ^fN@'},
d={'Ğ‘ï&BWZÏ&KP,RêìNõ'},go=function(a)a.cash,a.familyTier,a.noKin,a.edu=14,3,true,E(3,a.edu or 1);a.housing,a.homeCid='none',0;a.stats[5]=V(10,a.stats[5]+1)end},{id='artist',story='canvas',t={'Ğ¥ÕUdæ E'},
d={'ú=j[= MÖ=,L &jçfHI'},go=function(a)a.cash,a.familyTier,a.rations=12,1,1;a.stats[6]=V(10,a.stats[6]+2);a.mood=60;I.gainCraft(a,5,18)end},{id='exile',story='exile',foreign=true,t={'÷'},
d={'öyÊ~JpB&FõGúãFhQCUø'},go=function(a)a.cash,a.traits.foreign,a.traits.record,a.noKin,a.housing,a.homeCid=30,true,true,true,'none',0
a.edu=E(3,a.edu or 1);I.gainCraft(a,15,20);a.rations=3
end},{id='farmer',story='land',native=true,pick=b_,t={'ÿ '},d={'ş,QzWYE@L $140dØ'},go=function(a,e)a.cash,a.rations,a.familyTier,a.noKin=18,6,1,true
I.gainCraft(a,8,24)
X.ownedHome[e]={cond=5,upkeep=4,tenant=false,rentRate=15,up={garden=1}}b.EduLaw.loans[1]={id=1,country=k.Cities()[e].country,principal=140,rate=0.12,accruedInt=0,weeklyPay=4,nextDueDay=21,stage=0,kind='family'}end},}f.ORIGINS=ar
function f.originTitle(r)return u(ar[r or f.origin].t)end
local bD={lame={{'Ğ¥'},{'Ğ¨AQHIÓZ èzWÄÈeÒ^ 4çGtiïõ EFWILBãÓÃ&.'}},
scar={{'ú  ø'},{'öìHÏdPÇÔT,QMDOQS[B&GtiïOìNõ.'}},lungs={{'÷ Á'},{'ÿÕEÇÊV90WÃzUÉÑ‰GtiïõÉNÌEWÁXC*HLçÏ.'}},
deaf={{'Ğ“'},{'ôS]ÏBJõÈfeÚ,AìHÏdP rèGtiïOBÔ] I ( 1930 .).'}},shell={{'ı'},{'ùPóÓN MKeBáWèASA ÖÚGtiïõ õê,ÜLLH+,wë&wìø.'}},
record={{'÷'},{'Ğ¥VP^ÓÃ,QMÇ^PÁV26Df*B&.'}},foreign={{'Ğ§'},{'şPVINÁÈfeÚCPóV26Df*ÓÃ.'}},
}function f.traitLines(a)local A={}for z,p in ipairs({'lame','scar','lungs','deaf','shell','record','foreign'})do
if a.traits and a.traits[p]then A[#A+1]={u(bD[p][1]),u(bD[p][2])}end
end
return A
end
function f.trustGain(a,n)if a.traits and((a.traits.deaf and not X.hasItem(16))or(a.traits.foreign and(a.weeksExp or 0)<26))then return E(1,Z(n*0.6))end
return n
end
local function R(e)return k.S(b.hero)==e end
local function U(a,n)if a.cash<n then b.err=d('ùV@&OKe:DT ')..b.dollars(n);return false end
a.cash=a.cash-n;return true
end
local function bq(e)return X.ownedHome[e]end
local function aq(a,c,cU)return(a.weeksExp or 0)-(c.wk or 0)>=cU end
local function y(a,n)a.stress=P((a.stress or 0)-n,0,100);a.mood=P((a.mood or 60)+n,0,100)end
local function N(e,n)if b.Politics then b.Politics.addFame(e,n)end end
local function a2()
local bv=0
for z,aD in ipairs(b.EduLaw and b.EduLaw.loans or{})do if aD.kind=='family'then bv=bv+aD.principal+aD.accruedInt end end
return bv
end
local ak={{{'ş'}}}local aO={letter={t={'÷&IÓM'},{x={'ôIÜøÅ Ñ‰,Ê^JÓØ:ÇÅ ÷@LÌE[ {c}K@øF O^ZpğKeLÇAPÙGĞ‘ÛïQèo~,òQuA=.'},o={{{'÷ÑŠæÎéBã'}}},aim={'şFwÌE[ {c}'},
start=function(c,e)c.cid=an(e,2)end,done=function(a,c)return R(c.cid)end},{x={'÷@RMZhB&+YAÈQ XYF:RKPËÈeØõCMõGÀEÁÓØ,BLwS iãGûúoøA^ H[ByüWâ€”BMZR.'},
o={{{'öF $30 â€”AÁWHjÇS åF'},function(a)a.cash=a.cash+30 end},{{'ÀENÎw'},function(a,c)M('Ğ¡Ğ°Ğ²Ğ²Ğ°','Savva',d(''),c.cid,62);a.hasRec=true;y(a,10);c.n=1 end},{{'tEÎ^Î rå'},function(a,c)M('Ğ¡Ğ°Ğ²Ğ²Ğ°','Savva',d(''),c.cid,45);I.gainCraft(a,9,10);I.gainCraft(a,8,6);c.n=2 end}},
aim={'ÀEÎ Ñ‰ÁK@ÈhøB] ëõ'},done=function(a,c)return b.elapsed-c.day>=60 end},{x={'À+XCuiLÌE[ {c}G÷@COçÄÆád@á:CMğÓ+~u,^ÊåVoPBHËLA Ñ„áJGöìPVzKe.'},o={{{'÷IUFCui'},function(a,c)a.cash=a.cash+(c.n==1 and 70 or c.n==2 and 45 or 12);y(a,15)end}}}},
road={t={'şEïLKPU'},{x={'Ğ‘MÌ]+:Üõ[jæõRêÓGöKPÚDODAIã,D ~ÅB zÃWwdJÒSÌE[ {c}KeCÖGäwELCPõDfõDT Ôd $25.'},
o=ak,aim={'÷YÎ $25sIÃ&^ Ñ„PWS,QÆpIÃH'},start=function(c,e)c.home=e;c.cid=an(e,1,function(m)return m.class>=2 end)end,done=function(a)return a.cash>=25 end},{x={'şeBIÆGöàEçAéÁBf:KPğ r~ìFìXÍø,DV@&O $20LÓÃŞ ÄGûĞ£f â€”QÁüWâ€”BMZR.'},o={{{'ú[F $20^ìXÍø'},function(a,c)if not U(a,20)then return false end
ay(c.home,{clean=3,care=1,left=1,total=0});aa.refresh();N(c.home,20);a.energy=E(5,a.energy-20);c.n=1;y(a,10)bW(d('ıø'),'Ğ”ĞµÑ€ĞµĞ²Ğ½Ñ Ğ¿Ğ¾Ğ»ÑƒÑ‡Ğ¸Ğ»Ğ° Ñ‡Ğ¸ÑÑ‚ÑƒÑ Ğ²Ğ¾Ğ´Ñƒ.','The village has clean water now.')end},{{'Ğ‘PKeL F'}}},
aim={'şIFhwÌE[ {c}'},done=function(a,c)return R(c.cid)end},{x={'ñE {c}GĞ¢I@Æ ],ÊåÅ,DHDVÕE@OhGÿÍuDV=õWàÊLÜØ[GĞœTB&FçjST,ò^ãFéÁhBj~QçÏÒ.'},o=ak,aim={'÷ğF ë*ÁLÜIÃ&FÉOrDfJ'},done=function(a,c)return X.lease~=nil and aq(a,c,4)end},
{x={'Ğ˜KPUéXCuiGĞ‘MİËÇé~FKeWéF^CIUGöUÉ ÄYéTsûĞœXBI@õWM ßHBÍ~()í'},
o={{{'t@F iXçB'},function(a,c)M('Ğ—ĞµĞ¼Ğ»ÑĞº Ğ¢Ğ¸Ñ…Ğ¾Ğ½','Tikhon from home',d(' '),c.cid,58);y(a,12)end},{{'t~Fwi $15'},function(a,c)if not U(a,15)then return false end;N(c.home,15);y(a,18)end}}}},
rebuild={t={'tğFÌE'},{x={'tX=jJø zË ÅGıXøpÆ,AIj,òõÌ+Rê Ñ„= â€”jAyGĞ›õêòõAQ@~LBi^Aw:RBHËW=Ë,BHF iT.'},
o={{{'ôIFp@ANBAá'},function(a,c)a.energy=E(5,a.energy-25);N(c.home,8)end}},start=function(c,e)c.home=e;c.cid=e end,aim={'úIÃ&F Íu 3DfJLJQŞUFB]ww 4/10'},
done=function(a,c)local H=bq(c.home);return aq(a,c,3)or(H and H.cond>=4)end},{x={'äCXÑ‰êBIJu õêGşe @Ë^RTKX,LBwç+MGtHAVZiãJLQPÙJuçA.'},
o={{{'ıXøLÊ]ÈI ($15B])'},function(a,c)if not U(a,15)then return false end;ay(c.home,{clean=4,econ=6,left=1,total=0});aa.refresh();N(c.home,15)end},{{'Ğ‘*UøA YV($15B])'},function(a,c)if not U(a,15)then return false end;ay(c.home,{care=4,econ=6,left=1,total=0});aa.refresh();N(c.home,15)end},
{{'ùTw ($5B])'},function(a,c)if not U(a,5)then return false end;ay(c.home,{safe=4,econ=6,left=1,total=0});aa.refresh();N(c.home,12);a.stress=P(a.stress+8,0,100)end}},aim={'ÀEÎ ÍuQS['},done=function(a,c)return b.elapsed-c.day>=150 and R(c.home)end},
{x={'äjÜÏ~u ~MGùB~QiÑ‰W ~MB øeUYLAJó ÔTGöy AÓsûñE^Õì-HANGĞœQÒhpAyí'},
o={{{'÷~ÎhLÌHÎhçÊÃI'},function(a,c)N(c.home,35);a.hasRec=true end},{{'úMZFhs@ËB]SwÛ'},function(a)y(a,20)end}}}},own_way={t={'À-'},
{x={'îéóJ:B=ã~ADf,QHAyGö ïOVYRÑŠzU:AÌEV{c}ÈNILBÑ‰BjáKPRÑ‰õ o*GĞ˜DÆ ÄÅLÌXó.'},
o={{{'ÿ '}}},aim={'şFwÌE[ {c}'},start=function(c,e)c.cid=an(e,1,function(m)return m.class>=2 or(m.now or 0)>0 end)end,done=function(a,c)return R(c.cid)end},{x={'ö oJ TGùHDVzOLÇÜ]Ë ~G÷&E× öIQM@OQÅsûĞ§S Ôà? Ğ åX,AÑ‰WYHIRzËKe,LJ õÍWìHÏ iTéÖ?ü'},o={{{'Ğ åX:jÎhjÈNE'},function(a)I.gainCraft(a,7,14);I.gainCraft(a,11,10)end},
{{'öÑ‰ ($10pÈP)'},function(a)if not U(a,10)then return false end
local L=a.traits.lame and 15 or a.traits.deaf and 16 or a.traits.lungs and 17 or 4
X.bag[L]=1
bW(d('Ğ'),'Ğ’Ğ°Ğ¼ ÑĞ´ĞµĞ»Ğ°Ğ»Ğ¸: '..X.def(L)[2]..'.','They made you: '..X.def(L)[3]..'.')
end},{{'Ğ›õ'},function(a,c)M('Ğ’ĞµÑ€Ğ° Ğ¸Ğ· Ğ°Ñ€Ñ‚ĞµĞ»Ğ¸','Vera of the workshop',d('×E×'),c.cid,64);a.hasRec=true;y(a,10)end}},aim={'úIÃ&F 12Df*^ õÃÓÃo'},done=function(a,c)return aq(a,c,12)end},
{x={'äjJøAyR×TCe O ÒN=øÖGĞ£ÇS & V[,LRBi+^Ay &WHÊ =OÜOGûöyAJGı?ü'},
o={{{'Ğ yMZFAÁÉNTLQi'},function(a)local q=k.S(b.hero)or a.startCid;M('Ğ£Ñ‡ĞµĞ½Ğ¸Ğº ĞœĞ¸ÑˆĞºĞ°','Misha the pupil',d('@jàU'),q,60);N(q,12);y(a,20)end},{{'şF r oJ'},function(a)y(a,10)end}}}},
debt={t={'úø '},{x={'úoøR× Ñ„áJõ,Kõ L $180wïGıfH Ğ›ZDVXÉX,RİHBŞ&OGûÀFw~EADfõWâ€”BMZRWâ€”LÈBAáKèQÄëhí'},
o=ak,aim={'÷UÎww $90 (~M ûĞ‘ü)'},start=function(c,e)c.cid=e end,done=function()return a2()<=90 end},{x={'Ğ›ZéÁBGûtX=GĞ£@õGĞ•FBpÏFR×*TVZAP:ÜæÖÉi[LÇBI@FWHAÙ+í'},o={{{'úæÖÉi[ (+B[)'},function(a,c)for z,aD in ipairs(b.EduLaw.loans)do if aD.kind=='family'then aD.principal,aD.accruedInt=0,0 end end
if b.rollHero(100)<=40 then b.EduLaw.openCase(c.cid,d('ÀE]çIÍTS'),70,14,3);b.err=d('äAZzAyR×TCÄ*Gä=eB.')else b.err=d('şpÏGĞ§HdXAÉi[Ú,ÊDV=J.')end
end},{{'úMZFhLC~Î MC~ÖJ'},function(a)y(a,5);a.hasRec=true end}},aim={'ÿÏFwQTFõ'},done=function()return a2()<=0 end},{x={'Ğ›ZAPÙÓØGäRÃEoQPÜøsûÿğÇ^ MGä zMN@ÈeYGú()QÁüGĞœeÅdJÊ.'},o={{{'÷IUFÓØ'},function(a,c)y(a,30);M('Ğ›Ğ°Ğ·Ğ°Ñ€ÑŒ','Lazar',d(' '),c.cid,60)end}}}},
comrade={t={'Àui H@+Ñ‰'},{x={'öQ~AÑ‰M zËCuiGĞrÜ[ SAQfõõòsûĞ•JÉH,ÜæBGtoÇAPüGäìPVSE {c}LDjJø,DwÛ.'},
o={{{'ú'}},{{'÷=ã~İàF'},function(a,c)c.n=1;a.stress=P(a.stress+8,0,100)end}},start=function(c,e)c.cid=an(e,2)end,aim={'şFwÌE[ {c}'},done=function(a,c)return R(c.cid)end},
{x={'ĞrQMZQ&*GşPÜÏ~ eÑ‰=BÈY^ ÄMLBIAÁQğ~QAÒ ÚJGÿ Á õYCOhÈ*ŞB ~Zá ĞrGÀÜÇSDVXK@Ì[.'},
o={{{'ú[FCuiLÓMZFCI'},function(a,c)M('ĞœĞ°Ñ€Ñ„Ğ°, Ğ²Ğ´Ğ¾Ğ²Ğ° ĞĞ½Ğ´Ñ€ĞµÑ','Martha, Andrew\'s widow',d('Á '),c.cid,58);y(a,12);c.n=2 end},{{'÷MZFWHRQ E'},function(a,c)M('ĞœĞ°Ñ€Ñ„Ğ°, Ğ²Ğ´Ğ¾Ğ²Ğ° ĞĞ½Ğ´Ñ€ĞµÑ','Martha, Andrew\'s widow',d('Á '),c.cid,48);a.stress=P(a.stress+6,0,100)end},
{{'ú×ÎCuiL $15'},function(a,c)if not U(a,15)then return false end;M('ĞœĞ°Ñ€Ñ„Ğ°, Ğ²Ğ´Ğ¾Ğ²Ğ° ĞĞ½Ğ´Ñ€ĞµÑ','Martha, Andrew\'s widow',d('Á '),c.cid,52);y(a,6)end}},aim={'öPÙFhçÈT ëU:ÜIÃ&F 8Df*'},done=function(a,c)return aq(a,c,8)end},
{x={'ùõÊAPóÇİÙJuÜ ÖÆGĞ£EQMsMI@L JHAìõ JÚØGĞœ*ŞCOWH rB&F oWHBEË iN,LBI@OWJ JÊBC^ iN.'},
o={{{'äF AÁWHQUo'},function(a)a.traits.shell=nil;a.chronic=0;y(a,25)end},{{'t~FÌH@*õq $8'},function(a)if not U(a,8)then return false end;a.traits.shell=nil;y(a,22);a.hasRec=true end}}}},
shore={t={'Ğ‘'},{x={'ÿDVMãOh,LÜßHS HUGĞ‘øÛÌ]+sûöÁ,éJGĞ¢PjŞu Î &WÍwÇKïOhüGıHIÊ[~ÓÁL ròzÅ.'},
o=ak,start=function(c,e)c.cid=an(e,2)end,aim={'÷ğF ë*ÁLÜIÃ&F 4DfJ'},done=function(a,c)return X.lease~=nil and aq(a,c,4)end},{x={'Ğ‘øÛéÁò]F,CÙÑ‰õBiX:AÌEV{c}BHËA ûĞ§MüGùVIIJ! Ğ•ÁQ×J^éYLLÑ‰ oWH =OÈÙ.'},o={{{'tFQirF'}},{{'ùVPfÎ'},function(a)a.stress=P(a.stress+5,0,100)end}},aim={'şFwÌE[ {c}'},done=function(a,c)return R(c.cid)end},
{x={'ûĞ§MüBHË @WL E=GĞ¥Cf~ïO:APÙF ÁA rLJQ×Î^[j^PTLÜÏFAÇBHXõGûö rFGî ÁBoí'},
o={{{'ö r:AFwõLÜNÎ'},function(a)a.cash=a.cash+65;y(a,10)end},{{'ı^PT:BHX@ ûĞ§Mü'},function(a,c)M('Ğ‘Ğ¾Ñ†Ğ¼Ğ°Ğ½ Ğ ÑĞ±Ğ¾Ğ¹','Pockmarked Boatswain',d('YBHX] ûĞ§Mü'),c.cid,72);N(c.cid,25);a.cash=a.cash+20;y(a,20)end}}}},
will={t={'ÿÏ&KP'},{x={'úoøBMZßHéÌN,ÇQóÌXGĞ¢PjAyìNõ,A&ULDOçõãG÷&ÏK]røÅBÙAA MÛBÁHB zÃsûî Ñ‰ÁjêoLWiX<ÉX|Ì>í'},o=ak,start=function(c,e)c.cid=e end,aim={'ÿIÃ&FBis10Df*B&'},done=function(a,c)return aq(a,c,10)end},
{x={'ş]røÅ ÁjAÒİÔTGúoødeLDYSÇQMOGûúÇQEËGùçrXjR=QPÙçAE&í'},
o={{{'À'},function(a,c)c.n=1;y(a,6)end},{{'äFCui'},function(a,c)c.n=2 end},{{'ùéÔÎ'},function(a,c)c.n=3;a.stress=P(a.stress+10,0,100)end}},aim={'ÀEÎ Ñ‰ÁK@Èhø'},done=function(a,c)return b.elapsed-c.day>=60 end},
{x={'ù&+Bğ LİÁRÅGÿÑ‰UCPJpKewìøGşjÔËÌEQd*UøWAìPsûĞ¯AÍ ojİÔTGĞ¢KP<|>BÙGÀENGĞ¯DVL=àí'},
o={{{'öF $150LQUF'},function(a)a.cash=a.cash+150;y(a,10)end},{{'ú[FKe^d*Uø'},function(a,c)ay(c.cid,{care=3,left=1,total=0});aa.refresh();N(c.cid,35);a.hasRec=true;y(a,22)end}}}},
canvas={t={'ı'},{x={'î^JBõ ÔHLRÙ MÖÙGĞ•ÁpIçfHpwA $12W oPÌ]WHR=AËAÌEV{c}AÌNTLÌNCPfÇpiMõ.'},
o={{{'Ğ£ÍF Á Ñ‰ÁÓ'}}},start=function(c,e)c.cid=an(e,2,function(m)return m.class>=2 end)end,aim={'şFwÌE[ {c}'},done=function(a,c)return R(c.cid)end},{x={'Ğ¥MÌNTDV=~LU HIGú=Cf~ïO +AÑ‰:pM^QOWåHjŞo +@ULJB MÖÙ,òp $30.'},o={{{'ÀFQO'},function(a,c)a.cash=a.cash+28;a.energy=E(5,a.energy-20);N(c.cid,8);c.n=1 end},
{{'Ğ£ÎKO +@F'},function(a,c)I.gainCraft(a,13,15);a.hasRec=true;c.n=2;y(a,8)end},{{'îØÎ MÖÙq $30'},function(a,c)if not U(a,30)then return false end;c.n=3;y(a,18)end}},
aim={'ÀEÎQS[LDVEÎ ÅF'},done=function(a,c)return b.elapsed-c.day>=150 end},{x={'öHI MÖ=é~BÛ,QjEGîRHJçKP,QirJLQğJWHd*ÒÇBI@OWÔE JßHG÷HJÆÈé~ÉXMB ÄOY.'},o={{{'ÀE[FÈõ'},function(a)a.cash=a.cash+120;N(k.S(b.hero)or a.startCid,20);y(a,10)end},
{{'tåÎAÈNTd*Uø'},function(a)N(k.S(b.hero)or a.startCid,35);y(a,28)end}}}},exile={t={'Ğ§ ø'},{x={'ÿRÙB&FõÊQŞJÉi[LÉõ IUøGtCUøDTÓ@Fhjé×@Gú @O,òçUKPËÜÏH.'},o={{{'Ğ '}},{{'Ğ yFhBRYA SLU'},function(a)y(a,6)end}},start=function(c,e)c.cid=e end,
aim={'úIÃ&F 12Df*dæòóKABÍ'},done=function(a,c)return aq(a,c,12)end},{x={'À+×ÜXëCEGûùyİh^ã&FWHÊÓMJuGĞ¢[wiGĞ^ ïOİË^ã&F,QàDOGĞ¢[R×Ou^í'},o={{{'À '},function(a,c)c.n=1;N(c.cid,25);a.traits.record=nil;I.gainCraft(a,15,8)end},
{{'tFÓMU'},function(a,c)c.n=2;a.traits.record=nil;a.cash=a.cash+25;a.mood=E(0,a.mood-25)end},{{'Ğœ'},function(a,c)c.n=3;a.stress=P(a.stress+8,0,100)end}},aim={'ÀEÎ Íu Ñ‰ÁQS['},done=function(a,c)return b.elapsed-c.day>=150 end},
{x={'öCUøÊéJQéóGıUïpÏ&,^ÇBHËÉGû÷êouWâ€”Ì]+é×Gâ€” úãFhd*ÒÇ^ÕGùÊéÔêoGĞ¢dæAyBØTí'},
o={{{'ú×FhsoPßHw'},function(a,c)a.traits.foreign,a.traits.record=nil,nil;a.home=c.cid;M('ĞŸÑ€Ğ¸ÑÑ‚Ğ°Ğ² Ğ“Ğ°Ğ½Ñ','Officer Hans',d('IOA Û'),c.cid,60);y(a,22)end},{{'ÀEÎAwi'},function(a)a.traits.record=nil;a.cash=a.cash+40;y(a,10)end}}}},
land={t={'ÿ'},{x={'Ğ‘é~dÛB PÃs$140,L=àQVÁB HSGıE@Bi+ &WHÉ&~GşfÌ]+sûÿõÇİ[õGäÇBHí'},
o=ak,start=function(c,e)c.home=e;c.cid=an(e,1,function(m)return m.class>=2 end)end,aim={'÷UÎww $70 (~M ûĞ‘ü)'},done=function()return a2()<=70 end},{x={'À+ÉXAÉNBïGĞ§PæQzQÁwEï,LRp~ËBIG÷fBHjpÃIL iãsåJjNoÊWNA.'},o={{{'ÀE[FQXp $60'},function(a,c)a.cash=a.cash+60;c.n=1;N(c.home,-8)end},
{{'÷IFBfL HS@FhAN'},function(a,c)c.n=2;a.energy=E(5,a.energy-15);N(c.home,20);a.cash=a.cash+25 end},{{'ú'},function(a,c)c.n=3;y(a,6)end}},aim={'ÿÏFwQTFõ'},done=function()return a2()<=0 end},
{x={'Ğ‘ÛB PÃÊBJGöåTL JÊÒ H VEÆ WHLéKfGäÈèBHËBfÅÈ*ŞMsûĞÈe^Şo?ü'},
o={{{'Ğ£'},function(a,c)M('Ğ¡Ğ°ÑˆĞºĞ° Ñ Ğ¼ĞµĞ¶Ğ¸','Sasha from next door',d('@jàU'),c.home,60);I.gainCraft(a,8,10);y(a,22)end},{{'úÏF o*BBfá'},function(a,c)ay(c.home,{econ=8,care=1,left=1,total=0});aa.refresh();N(c.home,30);a.hasRec=true end}}}},
legacy={t={'Ğ˜^KP'},{x={'ö Ñ‰BH~AÁR×Xu MdX:RÅWIÁMWOIAçOØGäCP]BIUøAÒLLÌ EÍU,K*ÒCHGtÔèWOI [~WY[Ê ÁİÕëo.'},
o={{{'ÿFCPóKe'},function(a)y(a,8)end},{{'Ğ£IF OIRIT'},function(a,c)c.n=1 end}},start=function(c,e)c.cid=e end,aim={'ö×F^ò:ÜIÃ&F 10Df*'},done=function(a,c)return aq(a,c,10)end},
{x={'äjJøAyR×TB&+GûúT JøGĞ˜QÔMGĞ¯AÒ EêoõweR×h,AÁBIhÜ[FüGú EOhA MÛÚLBi+B^ÍÕ.'},
o={{{'ö '},function(a)a.cash=a.cash+22 end},{{'tEÎÓMZFRİX'},function(a)y(a,16);a.hasRec=true end}},aim={'ÀEÎQS[B] ëõ'},done=function(a,c)return b.elapsed-c.day>=150 end},
{x={'Ğ¢JM^KPQÚ~GĞœNPBI@OWMYLÊrZF^ò]:CrÚ,AÒLJRGĞœ× @Ë^K@.'},
o={{{'ú '},function(a,c)N(c.cid,12);y(a,25)end},{{'Ğ¢*YB]Á'},function(a)y(a,14);I.gainCraft(a,16,6)end},{{'ú×ÎB&Äõ'},function(a)y(a,18)end}}}},second={t={'öHEÓ'},
{x={'öE&pÏJupBTGö MÛV$11LBIMGäIo*BMZ^İÑ‰UsûÀPóÈhø rOAÁüGĞ“+,BìHÏÊBÍJWVÁÉPæwE.'},
o={{{'ıÙF LQÖLMFÓÃ'}}},start=function(c,e)c.cid=e end,aim={'úIÃ&F 4DfJ'},done=function(a,c)return aq(a,c,4)end},{x={'Ğ“+éÁòõBBÁYGûtzËDfõ,QŞ $30GĞ¢ V=WìÈVÑ‰ÁLÖüGúÇBi+A ~Z.'},o={{{'öFBÁHL $30'},function(a,c)a.cash=a.cash+30;c.n=1
if b.rollHero(100)<=40 then b.EduLaw.openCase(c.cid,d('Ğ¥IÚUVIÍTS'),60,21,3);b.err=d('Ğ§PæK@KğéJBRYGä=eB.')end
end},{{'ú'},function(a)a.stress=P(a.stress+10,0,100)end},{{'t@F SçB^ÓÃ'},function(a,c)local q=M('Ğ“Ñ€Ğ¸ÑˆĞ° Ğ¡Ğ¸Ğ¿Ğ»Ñ‹Ğ¹','Hoarse Gregory',d('IÃ&OÉNT'),c.cid,70);q.role=d('IÃ&OÉNT');a.energy=E(5,a.energy-15);c.n=2 end}},
aim={'äIF 26Df*ÉNTSB&'},done=function(a)return(a.weeksExp or 0)>=26 end},{x={'öjIAÊ[JòõdÛGöÇLWråXLB&GĞ“IÑ„RBEVÃ*ÒDOGĞ§TUKèÇQğÌXó:KÇSßHRÆAHU.'},o={{{'÷XÎdÛLÊÖ^jJø'},function(a,c)a.traits.record=nil;y(a,c.n==2 and 30 or 20);a.hasRec=true end}}}},
house={t={'şK]õET ÁÅ'},{x={'Ğ¢ÁØÊÇAÍJDÓGú=R×~AwsÏİ~,ApVINÁdPÁZ,BfB&B&Å,w MY RwHË.'},
o=ak,start=function(c,e)c.home=e;c.cid=e end,aim={'tŞUFww 4/10 (ĞœåH â†’ Ğ–*Á)'},done=function(a,c)local H=bq(c.home);return not H or H.cond>=4 end},{x={'tQXø^~u èNMBCuÛáGĞ¢ÁMAõ ëCP@~uBç-H,QÆRTd]GĞÖ@KÁpD $35GäìP& åFRIÆ r.'},o={{{'ÀE[FCuÛ'},function(a)a.cash=a.cash+35 end},
{{'äFQ r'},function(a,c)c.n=1;y(a,8)end}},aim={'şNww 8/10'},done=function(a,c)local H=bq(c.home);return not H or H.cond>=8 end},{x={'şBHËCi,R=BOhGäçÏ*øB&+AwETC*HKPË A ÄMGúÌ]+WHR[^BE O,LİËQÍFApzCFÈÙ.'},o={{{'t×ÎÉU'},function(a,c)y(a,25);if c.n==1 then M('Ğ“Ğ¾ÑĞ¿Ğ¾Ğ´Ğ¸Ğ½ Ğ.','Mr N.',d('ÄAÒ ÁÅ'),c.home,75);a.cash=a.cash+60 else M('Ğ“Ğ¾ÑĞ¿Ğ¾Ğ´Ğ¸Ğ½ Ğ.','Mr N.',d('ÄAÒ ÁÅ'),c.home,45)end end}}}},
stranger={t={'Ğ§ '},{x={'îCPJ IUøBRUjXGÿÍuL=VÕE@õhLL=ViãGĞ¥MòzÅp~AÒLBRY,LQIF ÁDV@ÖXBX.'},
o=ak,start=function(c,e)c.cid=e end,aim={'÷ğF ë*ÁL^ÖÓÃ'},done=function(a)return X.lease~=nil and b.Jobs and b.Jobs.current~=nil end},{x={'ä ÏÊjJ EÙõ rGĞ–eÑ‰=B rÁYBŞ&OÈXLDViOBŞ&FsÄÅKEGîdJ õÈhø^Z.'},o={{{'ú[F $10LQMZFWÍòz'},function(a,c)if not U(a,10)then return false end;M('ĞœĞ°Ñ€Ğ¸Ñ Ñ Ñ€Ñ‹Ğ½ĞºĞ°','Maria from the market',d(''),c.cid,66);y(a,12)end},
{{'tMZFwE'},function(a,c)M('ĞœĞ°Ñ€Ğ¸Ñ Ñ Ñ€Ñ‹Ğ½ĞºĞ°','Maria from the market',d(''),c.cid,35)end},{{'ÀEÖÈi'},function(a)a.mood=E(0,a.mood-10)end}},aim={'úIÃ&F 26Df*'},done=function(a)return(a.weeksExp or 0)>=26 end},
{x={'Ğ§TUİÁA Ñ„áJõAWæRÅ,LİÙCyGÿKPõBfMBE~WYHÏÉy,DVZO øe&GîÜOJL H*YQHQğJWHÜOJÇKÛ.'},
o={{{'ú×Fh'},function(a)a.traits.foreign=nil;y(a,25)end}}}},sibling={t={'÷'},{x={'öyÓJQÓÆì+ÕIWY[AdXBGúÇÁR×~uQX=ÜÏÅBÈ*UøGÀ+õÅ  IUhAÌEV{c}.'},o=ak,start=function(c,e)c.cid=an(e,2);c.cid2=an(c.cid,3)end,aim={'şFw @s{c}'},done=function(a,c)return R(c.cid)end},
{x={'Ğ@+ MãOÌX]:Ê[@FÇQXèTGäBHVÇSRNÉLBHMKwQHM.'},o={{{'ş $10'},function(a,c)if not U(a,10)then return false end;c.cid=c.cid2 end},
{{'ôIF K~pKe'},function(a,c)a.energy=E(5,a.energy-35);I.gainCraft(a,11,4);c.cid=c.cid2 end},{{'Ğ yMZFİÜÏØ'},function(a,c)c.cid=c.cid2
if(a.stats[5]or 5)<6 then a.stress=P(a.stress+12,0,100);b.err=d('ú iãwSGtHAÁ èÜÏ MÑ„.')end
end}},aim={'Ğr åFsSE {c}'},done=function(a,c)return R(c.cid)end},{x={'şPÜÏ~ eÑ‰=BAádEáGî iãQMZJÜÏØGú=j~Aì=,wS r~ Ñ‰MáLÊÚ~AHÄõQXÙÈ*Uø.'},o={{{'ú×Fh ÕBÇ'},function(a,c)M('Ğ¡ĞµÑÑ‚Ñ€Ğ° ĞĞ¸Ğ½Ğ°','Sister Nina',d('@BNI'),c.cid,90);y(a,35)
a.noKin=nil;a.home=c.cid;X.syncHousing()b.err=d('Ğ£BNÏ åFì=&KAysë*ÁAßHÌEVoPdå~T.')end},{{'ÀFKÄKÄ'},function(a,c)M('Ğ¡ĞµÑÑ‚Ñ€Ğ° ĞĞ¸Ğ½Ğ°','Sister Nina',d('@BNI'),c.cid,85);y(a,25);a.cash=a.cash+25 end}}}},
}local function aH(B)local c=f.s or{}local m=k.Cities()[c.cid or 0]return(u(B):gsub('{c}',m and k.title(m)or'?'):gsub('{n}',tostring(c.n or'')):gsub('<([^<>|]*)|([^<>|]*)>',b.person and b.person.sex==2 and'%2'or'%1'))end
function f.def()return f.s and aO[f.s.id]end
function f.chapter()local w=f.def();return w and w[f.s.ch]end
function f.whyTown(e,aj)local A=''for z,v in ipairs(f.mods)do
if v.cid==e and(v[aj]or 0)~=0 then
A=A..(v[aj]<0 and d(' ñE Ñ‰ÁÇRIhÜdf.')or d(' tiXL HWHBÍ~JÊ.'))
end
end
for z,l in ipairs(s.here(e))do
if(O[l.k][aj]or 0)~=0 then A=A..' '..u(O[l.k].t)..'.'end
end
return A
end
function f.start(L,e)if not aO[L]then f.s=nil;return end
f.s={id=L,ch=1,day=b.elapsed or 0,wk=0,pend=true}
if aO[L][1].start then aO[L][1].start(f.s,e)end
f.pending=true
end
function f.check()local c,a=f.s,b.person
if b.jailed and b.jailed()then return false end
if not c or c.ended or c.off or c.pend or not a or not a.alive then return false end
local q=f.chapter()
if not q or not q.done or not q.done(a,c)then return false end
c.ch=c.ch+1;c.pend=true;f.pending=true
b.dirty=true
return true
end
function f.choose(p)local c,a,q=f.s,b.person,f.chapter()if not c or not c.pend or not q then f.pending=false;return end
local C=q.o[p]
return F.tx(function()if C[2]and C[2](a,c)==false then return false end
c.pend=false;f.pending=false
c.day,c.wk=b.elapsed or 0,a.weeksExp or 0
b.log(u(f.def().t),u(C[1])..'.')if not q.done then
c.ended=true
b.log(u(f.def().t),d('Ğ˜H+pYà=.'))
end
return true
end)end
function f.aimText()local c,q=f.s,f.chapter()if not c or not q then return nil end
if c.ended then return d('Ğ˜H+pYà=.')end
if c.pend then return d('Ğ–ÁAÒS rÒU')end
return aH(q.aim)
end
local function cv()local n=0;for z,q in ipairs(ag.contacts)do if(q.trust or 0)>=55 then n=n+1 end end;return n end
local aY={{{'÷ '},{' ÔEÒBHUW8/10'},function()local G=0;for z,j in ipairs(X.allProps())do G=E(G,j[2].cond)end;return G,8 end},
{{'$2000  '},{'=JÆá'},function(a)return E(0,a.cash),2000 end},{{'şXjUPËO'},{'I@UV4L 4'},function(a)return a.edu or 1,4 end},{{'ĞœNPB]SK~'},{'õÃVråX 75/100'},function(a)local G=0;for z,B in pairs(a.crafts or{})do G=E(G,B)end;return G,75 end},
{{'ĞœÑÌE['},{'fÎ^ÊÃI'},function()return b.Politics and b.Politics.mayorCid>0 and 1 or 0,1 end},{{'ÀoEKÄ'},{'ÕPÜ 55'},function()return cv(),5 end},
{{'Ğ£ '},{'@FA 12QzU'},function()return#ag.visitedCityIds(),12 end},{{'ÿ'},{']ÁKXB r øá'},function()local G=0;for z,ah in ipairs(b.Biz and b.Biz.firms or{})do if not ah.illegal then G=E(G,ah.level or 1)end end;return G,3 end},
{{'ÿXVÄÅ'},{'10 ÄÆK^ + æ'},function()return b.Hands and b.Hands.three or 0,10 end},{{'Ğ¢hãwE'},{'5000çA rLÊæ['},function()return b.Runs and b.Runs.km or 0,5000 end},
}f.GOALS=aY
function f.goalTitle()local ai=aY[f.goal];return ai and u(ai[1])or nil end
function f.goalProgress(r)local ai=aY[r or f.goal];if not ai then return 0,1 end;return ai[3](b.person)end
local function cd(a,ab)if f.goal==0 or f.goalDone then return end
local i,G=f.goalProgress()if i>=G then
f.goalDone=true
y(a,25)local bQ=d('Ğ¦* ëUwNÙ&s')..f.goalTitle()..'!'b.log(d('Ğ¦'),bQ)if ab then ab.stopReason=bQ end
end
end
function f.epitaphLine()
local A={}if f.goal>0 then A[#A+1]=d('Ğ¦ û')..f.goalTitle()..(f.goalDone and d('üwNÙ&')or d('üR×~uÈH'))end
if f.s and f.s.ended then A[#A+1]=d(' û')..u(f.def().t)..d('üwë&wìø')end
return#A>0 and(table.concat(A,', ')..'.')or nil
end
local function bL(e)local J=b.Jobs and b.Jobs.current;return J and J.cid==e and J or nil end
local function aK(e,n)for z,q in ipairs(ag.contacts)do if q.cid==e then q.trust=P((q.trust or 20)+n,0,100)end end end
local bA={{'À'}}O={epidemic={weeks=5,care=-2,econ=-4,ill=25,t={'Ğ­'},x={'öÌEV{c}dzõ øáwÛáGĞ‘*UøCPÚ=,^KP ~]AhpÅGñ]WÑH^Èhø.'},
e={'Ğ pÃzF^TSÊÒGtiïõBHF,BQçÏÒLÉNÌE.'},o={{{'Ğ‘Ph:pNu zMN] ($6)'},function(a)if not U(a,6)then return false end;a.meds=(a.meds or 0)+1 end},
{{'tiïFAd*UøV(25B)'},function(a,l)if a.energy<30 then b.err=d('ùV@&OB.');return false end;a.energy=a.energy-25;I.gainCraft(a,12,6);aK(l.cid,8);N(l.cid,10);if b.rollHero(100)<=30 then a.illness=E(a.illness or 0,1)end end},
{{'Ğ–Î M ëJ'}}}},harvest={weeks=8,land=true,food=1,t={'ù'},x={'öBIÚÇEGĞ¥zwEOB MdZÆKÁ,AKPğ rBY.'},
e={'Ğ•[^ $1AKewEè,İA ~MAQHIÓZwEè.'},o={{{'ÿNus3CMp $6'},function(a)if not U(a,6)then return false end;a.rations=(a.rations or 0)+3 end},{{'ÀPOPF'}}}},
strike={weeks=2,econ=-8,job=true,t={'ÿ'},x={'ôÃŞVSE[ {c}ÊJ^CXÑ‰GĞ¢rõéÅGöBëøBHjAELBiWØ[QÁoÊ.'},
e={'îÃpğLBf,L Ô.'},o={{{'Ğ‘yH@FANV(fdæKe)'},function(a,l)local J=bL(l.cid);aK(l.cid,10)if J then J.shiftsDone=0;if b.rollHero(100)<=60 and(J.raises or 0)<3 then J.basePay=(J.basePay or J.weeklyPay)+3;J.raises=(J.raises or 0)+1;J.weeklyPay=b.Jobs.effectivePay(a,J.basePay,J.craftId);b.err=d('Ğ¥ : +$3  õ.')else b.err=d('Ğ¥  .')end end
end},{{'Ğ    (+$8)'},function(a,l)a.cash=a.cash+8;a.energy=E(0,a.energy-15);aK(l.cid,-12)end},{{'÷MZFhd*Æ'},function(a)a.stress=P((a.stress or 0)+6,0,100)end}}},building={weeks=10,econ=14,t={'Ğ‘*BEM'},
x={'öÌEV{c}^ãJBEÎsÙ r*,Aæ Å,APÃÑ‰p@OAQ.'},e={'öMd*Ò,C~ Ò.'},
o={{{'À    (+$9, 25 )'},function(a)if a.energy<30 then b.err=d('ùV@&OB.');return false end;a.energy=a.energy-25;a.cash=a.cash+9;I.gainCraft(a,4,3)end},{{'Ğ£'}}}},
fair={weeks=1,econ=4,biz=1.3,price=0.85,t={'Ğ¯'},x={'öÌE {c}é~ ÛMGıÄ*WfópWHSøç+ã^PÃ.'},
e={'ùfõ H@ÏKÒzWB]ÁKXİ[Ád*Ò.'},o={{{'tFÜK ($4)'},function(a,l)if not U(a,4)then return false end;y(a,18);aK(l.cid,3)end},
{{'ö    (+$7, 18 )'},function(a)if a.energy<22 then b.err=d('ùV@&OB.');return false end;a.energy=a.energy-18;a.cash=a.cash+7;I.gainCraft(a,9,3)end},{{'ÀEÖÈi'}}}},
flood={weeks=6,clean=-3,econ=-6,t={'À'},x={'ö[Qğ~upòGöDUç@&~ÌE[ {c}C~@õ ~ÅLpÃÏ.'},e={'ö[ =WÃzFdÉÑ‰.'},
o={{{'ùÎÈÅBCåY (22B)'},function(a,l)if a.energy<26 then b.err=d('ùV@&OB.');return false end;a.energy=a.energy-22;aK(l.cid,8);N(l.cid,12);l.left=E(1,l.left-3)end},{{'÷yFB]AÑ‰'}}}},
crisis={weeks=20,land=true,econ=-14,t={'ı'},x={'Ğ‘ÅpÏJKP^Ke,QH^DfõGĞ“OCdE,òjd Ä[BHRPf.'},
e={'tABIVeÒAMLDVX@,éPT^CFÈhø.'},o={bA}},boom={weeks=16,land=true,econ=10,t={'Ğ¥EAr='},x={'ÿ]QŞJpM^ÌAPÁGşèAÆé=õ:B&X zà.'},
e={'tBIVÃ*VIÃLÊVX@.'},o={bA}},war={weeks=44,land=true,econ=-8,food=1,t={'ö'},x={'Ğ£EL rEHE^CXÑ‰êÌE[ {c}AåHÈÅpS]+ EÆÌXGĞ“IUøCPJ^ÓOGúPfpB*õÊNEJuÓÒWàRwS]+.'},
e={'Ğ•[wEèWIÃÈeÒGĞœŞL eÑ‰é@õGıHQfË,B&O TÉPæÈTSÈhø.'},o={{{'Ğ–[FQNÅ'},function(a)if I.age(a)<=50 and not(b.Politics and b.Politics.mayorCid>0)then b.Scene.push('draft',{})end end},
{{'Ğ£ÖwE]*ø'},function(a)if I.age(a)>50 then b.err=d('öBMZJsû÷yÃ,RoøGĞ‘æAyí')else b.Scene.push('draft',{})end end},{{'÷IFQÅ^ Ñ„E ($5)'},function(a,l)if not U(a,5)then return false end;aK(l.cid,6);N(l.cid,6)end}}},
}s.KINDS=O
local function az(l,e)if l.cid==e then return true end
local m=k.Cities()[e or 0]return l.co~=nil and m~=nil and m.country==l.co
end
local function bY(e,aj,cb)local t=cb or 0
for z,l in ipairs(s.list)do
local p=O[l.k]
if p and p[aj]and az(l,e)then t=t+p[aj]end
end
return t
end
function s.illnessRisk(e)return e and bY(e,'ill')or 0 end
function s.foodExtra()local e=k.S(b.hero);return e and V(2,bY(e,'food'))or 0 end
function s.priceMult(m,cB)
local v=1
for z,l in ipairs(s.list)do
if az(l,m.id or 0)then
local p=O[l.k]if p.price then v=v*p.price end
if p.food and cB==1 then v=v*1.5 end
end
end
return v
end
function s.bizMult(ah)local v=1
for z,l in ipairs(s.list)do if O[l.k].biz and az(l,ah.cid)then v=v*O[l.k].biz end end
return v
end
function s.here(e)local A={}for z,l in ipairs(s.list)do if az(l,e)then A[#A+1]=l end end
return A
end
function s.title(l)return u(O[l.k].t)end
function s.effect(l)return u(O[l.k].e)end
local function ce(m,w)
local e,aG=m.id or 0,0
local i={care=0,clean=0,safe=0}for z,v in ipairs(f.mods)do
if v.cid==e then
local p=(v.total or 0)==0 and 1 or E(0,v.left)/v.total
for t in pairs(i)do i[t]=i[t]+(v[t]or 0)*p end
aG=aG+(v.econ or 0)*p
end
end
for z,l in ipairs(s.list)do
if az(l,e)then
local p=O[l.k]for t in pairs(i)do i[t]=i[t]+(p[t]or 0)end
aG=aG+(p.econ or 0)end
end
for t,B in pairs(i)do if B~=0 then w[t]=P(ao((w[t]or 5)+B),1,10)end end
m.econMod=aG~=0 and ao(aG)or nil
end
function s.spawn(T,e)
local p=O[T]local m=k.Cities()[e]local l={k=T,cid=not p.land and e or nil,co=p.land and m.country or nil,left=p.weeks}s.list[#s.list+1]=l
if T=='war'and b.Past then b.Past.warStart(l)end
local cF=not(b.jailed and b.jailed())and(k.S(b.hero)==e or(p.land and k.C(b.hero)==m.country))
local aW=p.land and k.title(k.Countries()[m.country])or k.title(m)b.log(d('÷'),u(p.t)..' Â· '..aW..'.')s.news=u(p.t)..': '..aW
if cF then s.pending=l;l.seen=e end
aa.refresh()return l
end
local function cL()
local e=k.S(b.hero)local a0=k.Cities()if not e or a0[e].ghost or b.rollHero(100)<=30 then
for z=1,12 do local t=b.rollHero(#a0);if not a0[t].ghost then e=t;break end end
end
if not e then return end
local m=a0[e]local W={'epidemic','building','fair','fair','harvest'}
if bL(e)and m.class>=2 then W[#W+1]='strike';W[#W+1]='strike'end
local b0=false
for w=1,6 do local bS=k.near(m.cells[1],w);if bS and k.W(bS)~=nil then b0=true end end
if b0 then W[#W+1]='flood'end
if b.Past and b.Scene.dice(9)==1 and not b.Past.recentWar(m.country,12)then W={'war'}end
if#W>1 and b.rollHero(4)==1 then W[#W+1]='crisis';W[#W+1]='boom'end
for z=1,4 do
local T=W[b.rollHero(#W)]local bG=T==s.last
for z,l in ipairs(s.list)do if az(l,e)and(l.k==T or(O[T].land and O[l.k].land))then bG=true end end
if not bG then s.last=T;s.spawn(T,e);return end
end
end
local function bz(a,ab)local a_=false
for r=#s.list,1,-1 do
local l=s.list[r]l.left=l.left-1
if l.left<=0 then
table.remove(s.list,r);a_=true
if l.k=='war'and b.Past then b.Past.warEnd(l)end
if az(l,k.S(b.hero))then b.log(d('÷'),u(O[l.k].t)..d(':AÁQZê.'))end
end
end
for r=#f.mods,1,-1 do
local v=f.mods[r]if(v.total or 0)>0 then
v.left=v.left-1
if v.left%8==0 then a_=true end
if v.left<=0 then table.remove(f.mods,r);a_=true end
end
end
if a_ then aa.refresh()end
if a.alive and(b.elapsed or 0)>=s.next and not s.pending and not b.noEvents then
s.next=(b.elapsed or 0)+18+b.rollHero(24)cL()if s.pending and ab then ab.stopReason=u(O[s.pending.k].t)..'.'end
end
cd(a,ab)end
function f.pickTown(_)local C=ar[b.originPick or 1]if not C then return nil end
if C.native and not C.pick then return _[b.rollHero(#_)],true end
if C.foreign then
local bK=b.person and b.person.home
for z=1,20 do
local q=_[b.rollHero(#_)]
if not bK or k.Cities()[q].country~=(k.Cities()[bK]or{}).country then return q,false end
end
end
return C.pick and C.pick(_)or nil,C.native
end
function f.begin(a,e)local C=ar[b.originPick or 1]or ar[1]f.origin=b.originPick or 1
if b.Past then b.Past.compose(a,e,C.id=='plain',C.id=='soldier')end
if C.go then C.go(a,e)end
if C.foreign and a.home==e then
for L,m in ipairs(k.Cities())do if not m.ghost and m.country~=k.Cities()[e].country then a.home=L;break end end
end
X.syncHousing()if#f.mods>0 then aa.refresh()end
local bd=I.age(a)local cO=({plain=1,lame=1,face=1,deaf=1,lungs=1,debt=1})[C.id]and a.startCid==a.home
if cO then b.Jobs.begin(a,e,(bd<20 and 45 or bd<25 and 70 or bd<62 and 90 or 45)-(C.id~='plain'and 25 or 0))end
if not b.noStory then f.start(C.story,e)end
end
local function cm()b.header(d('÷'))b.text(16,66,d('÷ÉS^Áhß& ë? îPoBEØ.'),448,18)
local i,G=b.pager(662,#ar,7)for p=i,G do
local C=ar[p]local h=96+(p-i)*80
local bT=(b.originPick or 1)==p
b.card(8,h,464,74,function()b.originPick=p end)if bT then b.box(11,h+3,458,68);b.box(12,h+4,456,66)end
b.bold(20,h+10,(bT and'â— 'or'')..u(C.t),440,21)
b.text(20,h+42,u(C.d),440,17)end
b.btn(8,722,148,66,d('ù'),b.back)b.btn(164,722,308,66,d('äãF ë'),function()F.mods.ui_shell.startLife()end)end
local function cp()local c,q=f.s,f.chapter()if not c or not c.pend or not q then f.pending=false;b.screen=k.S(b.hero)and'place'or'map';return end
b.header(u(f.def().t),d(' ')..c.ch..d('  ')..#f.def())local h=92
if c.ch==1 and b.Past then
local z,b1=b.Past.ruinText(c.home or c.cid)if b1 then h=b.wrap(b1,h,444,28)+14 end
end
h=b.wrap(aH(q.x),h,444,30)+24
for p,C in ipairs(q.o)do
b.btn(8,h,464,68,u(C[1]),function()if f.choose(p)then b.screen=k.S(b.hero)and'place'or'map'end
end)h=h+78
end
if not(c.ch==1 and#q.o==1)and q.done then
b.btn(8,h+10,464,54,d('úXÎLH+õ'),function()c.off=true;f.pending=false;b.screen=k.S(b.hero)and'place'or'map'end)
elseif c.ch==1 then
b.btn(8,h+10,464,54,d('Ğ–ÎdæBõO'),function()c.off=true;f.pending=false;c.pend=false;b.screen=k.S(b.hero)and'place'or'map'end)end
end
local function ck()local a=b.person
local c,q=f.s,f.chapter()
b.header(d('Ğ˜H+L ø*'),f.originTitle())local h=76
if c and q then
b.bold(16,h,u(f.def().t),448,22)h=b.wrap(aH(q.x),h+32,444,23,7)+6
if not c.pend then
b.line(14,h,466,h)h=b.wrap(d('÷: ')..f.aimText(),h+8,444,26)+8
end
if c.off then
b.btn(8,h,464,56,d('öPÙFhçLH+'),function()c.off=false;if c.pend then f.pending=true;b.screen='story'end end)h=h+64
elseif not c.ended then
local bf=c.cid and not R(c.cid)and q.aim and u(q.aim):find('{c}',1,true)
if bf then
b.btn(8,h,228,56,d('tMZF^ Mo'),function()b.sel=k.cityHex(c.cid);b.center=b.sel;b.layerKey=nil;b.screen='map'end)end
b.btn(bf and 244 or 8,h,bf and 228 or 464,56,d('úXÎLH+õ'),function()c.off=true end)
h=h+64
end
end
for z,bZ in ipairs(f.traitLines(a))do
if h<520 then
b.bold(16,h+4,bZ[1],448,19)h=b.wrap(bZ[2],h+30,444,22)+6
end
end
if f.goal>0 then
local i,G=f.goalProgress()b.bold(16,h+8,d('Ğ¦* ëUs')..f.goalTitle()..(f.goalDone and d('qwNÙ&')or''),448,20)
b.box(16,h+40,330,18)b.ink(18,h+42,Z(326*P(i/G,0,1)),14)b.text(354,h+38,b.num(Z(i))..' / '..b.num(G),110,18)h=h+68
end
b.btn(8,V(620,h+6),464,56,f.goal>0 and d('÷ ø')or d('îIF ø* ëU'),b.go('goals'))
b.bottom(b.go('deals'))end
local function cl()b.header(d('Ğ¦ '),d('Ğ•ÁAğ^QfÚBIUø'))for r,ai in ipairs(aY)do
local h=70+(r-1)*61
local i,G=f.goalProgress(r)b.card(8,h,464,57,function()f.goal,f.goalDone=r,false;b.dirty=true;b.screen='fate'end)
if f.goal==r then b.box(11,h+3,458,51)end
b.bold(20,h+7,u(ai[1]),320,20)b.text(20,h+32,u(ai[2]),320,17)b.text(346,h+18,b.num(Z(i))..' / '..b.num(G),118,18,true)end
b.bottom(b.go('fate'))end
local function cr()local l=s.pending
if not l then b.screen=k.S(b.hero)and'place'or'map';return end
local p=O[l.k]local e=l.cid or l.seen or k.S(b.hero)or 1
local m=k.Cities()[e]b.header(u(p.t),l.co and k.title(k.Countries()[l.co])or k.title(m))local h=b.wrap((u(p.x):gsub('{c}',k.title(m))),92,444,30)+14
b.line(14,h,466,h)h=b.wrap(u(p.e),h+12,444,26)+20
for z,C in ipairs(p.o)do
b.btn(8,h,464,68,u(C[1]),function()local cj=F.tx(function()if C[2]and C[2](b.person,{cid=e,left=l.left})==false then return false end
s.pending=nil
return true
end)if cj then
local ae=b.Week and b.Week.lastReport
b.screen=ae and not ae.seen and'week_report'or(k.S(b.hero)and'place'or'map')
end
end)h=h+78
end
end
local function aw()f.s,f.pending,f.goal,f.goalDone,f.mods,f.origin=nil,false,0,false,{},1
s.list,s.pending,s.next,s.news,s.last={},nil,25,nil,nil
end
F.reg('story',{pickTown=f.pickTown,
begin=f.begin,city_mod=ce,day_step=function(a)if a and a.traits and a.traits.shell then a.stress=P((a.stress or 0)+2,0,100)end
f.check()end,week_end=bz,reset=aw,extra=function()return{o=f.origin,s=f.s,g=f.goal,gd=f.goalDone,m=f.mods,e=s.list,n=s.next,w=s.news,l=s.last,p=s.pending and s.pending.k,ps=s.pending and s.pending.seen}
end,setExtra=function(t)aw()f.origin,f.s,f.goal,f.goalDone=t.o or 1,t.s,t.g or 0,t.gd or false
f.mods,s.list,s.next,s.news,s.last=t.m or{},t.e or{},t.n or(b.elapsed or 0)+25,t.w,t.l
if not ar[f.origin]then f.origin=1 end
if f.s and not aO[f.s.id]then f.s=nil end
for r=#s.list,1,-1 do if not O[s.list[r].k]then table.remove(s.list,r)end end
for z,l in ipairs(s.list)do if l.k==t.p then s.pending=l;l.seen=t.ps end end
f.pending=(f.s and f.s.pend and not f.s.off)or false
end,deal_cards=function(at)local c=f.s
if c and not c.ended and not c.off then
at[#at+1]={u(f.def().t)..': '..f.aimText(),function()b.screen=c.pend and'story'or'fate'end}end
if f.goal>0 then
local i,G=f.goalProgress()at[#at+1]={d('Ğ¦: ')..f.goalTitle()..' Â· '..(f.goalDone and d('ÕNÙ&')or(b.num(Z(i))..' / '..b.num(G))),b.go('fate')}
else
at[#at+1]={d('Ğ¦* ëUÇÊI='),b.go('goals')}end
for z,l in ipairs(s.here(k.S(b.hero)or 0))do
at[#at+1]={u(O[l.k].t)..d(': Ñ‰Á ')..l.left..d(' .'),function()b.err=u(O[l.k].e)end}
end
end,screens={origin=cm,story=cp,fate=ck,goals=cl,world_event=cr},})
end
do
local b=F.V
local Z,V,E,ao,P=F.math.fl,F.math.min,F.math.max,F.math.round,F.math.clamp
local d,aT=b.L,b.roll
local k,aa,ag,I=b.World,b.Civic,b.Know,b.Hero
local o={issues={},view=nil,mon=0,plan=nil,gap=3,recent={},rng=1}
local b3=6
local function S(n)o.rng=(o.rng*16807+11)%100003
return 1+Z(o.rng/7)%n
end
local function u(B)return B and d(B[1],B[2])or''end
local function bO(ch)local z,v,h=b.future(ch or 0);return h*12+v end
local b4={{''},{'Ñ„'},{''},{''},{''},{'õ'},{'õ'},{''},{''},{''},{''},{''}}
local function aR(n)return u(b4[(n-1)%12+1])..' '..Z((n-1)/12)end
local bB={{'Ğ£eUANU'},{'ñXçI'},{'÷]ÃTBX]'},{'ù '},{'şEÆ JH'},{'ÀIêóBf'}}
local function bU()return u(bB[aT((k.C(b.hero)or 1)*13,5,#bB)])end
local b8={{{'{l}L {k}BR IUø'},{'ıá {n}KÚÈPO Äà ïáGĞ£ MÕBHEÆB] ÄàLB] .'}},
{{'twS]R HSz'},{'{l}L {k}BUJQJÆ^ PTL ]êGĞœUNÏQJ ÄÅLCP&JQÑ„J.'}},
{{'ĞœNjÌE[ {a}ÜÏ'},{'÷EJ {n} OWe rZJK@:ACPóÓòUøRMZJu á.'}},{{'ä]ÚU^ õ'},{'{k}:A[j~,ò {n}KPeR×JudæÈ*UøG÷IõRÍLQ.'}},
{{'Ğ­føAPÙ~u'},{'Ğ£ÁÆLÌE[ {a}LMJKrU IW^J {n}ìXøLRTSÜÒ*UM.'}},{{'ÀPÁÉPæÌÏ'},{'Ğ›ÁŞøQğ~uAÌEV{a}LB~AÌEV{b}Gñ]+,BPAÁQÑ‰OhA ~Õ.'},1910,1960},
{{'ôêwXwRI'},{'{l}soPQSj=õBIWDVPæDfõG÷&+ÅÇAPD HDKÄS.'},1922,1950},
{{'Ğ¢zA MÕç'},{'{l}:^CPóQMAÌEV{a}éJBB]áB*á,QMáLdMá.'},1950,1970},{{'÷U^ÌX]'},{'Ğ¯Øõ HØAÍJ^ÌE[á {a}L {b}GĞNETİËd*ÒDV]UF òõ.'},1957,1985},
{{'ĞœÆBŞ&õdNrVõÍ'},{'öìHVSE[ {a}Q×JìõPGĞ‘ïPRÃ= S,ò H*YwR[.'},1965,1999},
{{'ĞœARTBO'},{'{l}QõãO YçLPOGÀPóCuijàUÅQEJÜUFjEÅ.'},1995,2100},
{{'Ğ£Edæ rYÕ'},{'{k}BIO zGñ] ûTÛ*TüWÜçrFßHÊQ@~.'}},{{'äÍTB&EBT'},{'Ğ£dPïQğJ XØWYHE {n}AYGäKVzpidæçõã.'}},
{{'Ğ‘eøLÉPæ {a}'},{'{k}:^BPÇYTGĞ–oJÜÏJ YQòzLABQRPf.'}},{{'Ğ›MN]İPT'},{'öIŞÌE[ {a} zã MÒ*A]VNrGĞoM+İhÇBØFAÁBI.'}},
{{'t^B~['},{'ñE {b}:BSrX {n} EB PFõGĞ›õÍÊJ,BHEÊÚì&L M.'}},{{'ÿ'},{'{l}:^ {n}ÈÙB&X oTGÀOÌE[ {a}İJK@LRÍJu.'}},
{{'ù@ èz=wEï'},{'Ğ˜eP Ù JUõABHEÙÌE[ {b}GúÑ‰õp {n} OWIÃŞBõh.'},1900,1975},}local b7={{{'ĞœUNjÁAÜ×Ø'},{'{l}:éŞT^@J ÕEGÿÕEó ÄÚøÈUNIAÍ~AhCXÑ‰.'}},
{{'À~eB+wjI'},{'ú[J^X^R=GÀ+ğJ {n}QI]WBpYQPJ.'}},{{'ĞœÑÌE[ {a}RÑ‰O Ñ„&'},{'{m}RÑ‰O S {n}-ÌQGĞ¢ÄjèéæJ,AQMDO.'}},
{{'ÀEPMAÓÒ'},{'ñE {a}:A MÚDV@&OKeL {n}B*G{m}Ì]+WHB*^h.'}},{{'Ğ¨YQãKe'},{'{l}:^jàUÅÊÍJJAEVÃ*ÒGĞ£Şoİh Ñ‰ÁLÈ.'}},
{{'÷R zÆ ø='},{'úU Ô Áõ øe,KÄB]ÃÙõGÀM+ÌE[ {a} ÔÊFh.'}},{{'îÃÏdæÇë[TN'},{'ñE {b}:Qf HWHÉUwEG÷PURÑ‰ÉUF Áw*Ò.'}},
{{'Ğ–eÑ‰ÆABO'},{'ñE {a}:APóV{n}BOUøGäCP] VZ[U^JİdõOdU.'},1900,1965},
{{'ù@ Ñ„ÛQJø'},{'{l}:CSøA]VÃ*ÒGĞ–JÅÌE[ {b}w]*Æ:B&XBTL[zM.'}},{{'÷IÑ‰õÉTUY'},{'şßHSB[ìËOL {n}ÜÍXGúÍjèİhQiÑ‰UY.'}},
{{'ÿYR ÖÚ'},{'ñE {a}:QzKhÖAàIÇ*CFGĞ¥ rOÄO ÁH.'}},{{'÷fReJuQ~á'},{'{l}L {k}BT@ÓS@+@õGtjèBIJ {n}CÖA Å,BÁDàÆ.'}},
{{'Ğ‘L-ZdU'},{'ñE {b}søeQğJA]GäEéÁÈFhAÓWøeAPÙJ.'}},{{'ÀUdæLU'},{'ñE {a}Q×dE]SAUMGĞ§RWrËìáÉPæ {n}Èhø.'}},
}local aN={{{'ıÁLIB&EH'},{'şPğQÌEÕ {a}sYÁ^Id*VSXWàRBPUMGĞ–XQMDO.'}},{{'Ğ§y^dÚL^Z'},{'ñE {a}QiXÍ^ {n}ÉyGĞœNP rOC~p M.'}},
{{'Ğ Bì*ø'},{'Ğ ^ÁA Ñ‰RÄã*TVY*øGĞ–=j=~B]ÁWÏØCfHËÓS].'}},{{'À+IRMZhBHEè'},{'ñE {b}:d~ Ñ„ICï~İÔë {n}Df*G÷HEÈÁL ÔêAİNÚ.'}},
{{'Ğ¢@d*Voz'},{'öæJ^ ÛØAÌE {a},ÇwæJ:AÇQJJu ë.'}},{{'şCPfÙJòõ'},{'ñE {b}sÔjÙ^RTjJø,İÙh^KÄSG÷f iãLjõh.'}},
{{'tïKQMZU'},{'÷ÌE[ {a}ÊCÖøGú=^@~AI,BõL {n}Ç+JÆBX.'}},{{'÷ÛKJ=B@'},{'Ğ“J {n}KÚGĞ–ULÌE[ {b}QU H*YCPó.'}},
{{'úU^Qz'},{'ÀNAÍ {n}RÚWYHÏBHJ^ÈNGĞ¢I@ &é&,RøpŞó.'}},{{'Àui XBE O'},{'ñE {a}:Q&*AÄŞé=UA õGĞrİËCP[FÜOsûşí'}},
{{'Ğ£IJçÏ*ø'},{'ñE {b}sÔÊÒjEp ïHLjGĞ˜Ñ‰çÏ*øR ÁBe.'}},{{'ıQãO X@'},{'Ğœ*UøÌE[ {a}p~ì&A &GÿÈhø {n}KõëÈÒLDRTSR[U.'}},
{{'÷RBiB&E ëoz'},{'ş]B&+YÌE[ {b}éõBQÌADfõG÷yRÃpBHK@øF.'}},{{'ş  '},{'Ğ¨Á {n}ÈÙGÀEÑ„åRÑŠUAÁAOEWoMBI ÒAdØ.'}},
{{'÷ÑŠB^B'},{'Ğ–o*ÌE[ {a}BIhp {n}ÉyGöHEBÜ[ÁKE.'}},{{'ñ]Ñ‰ìXÍø'},{'ıXÍøÜã^AE {n}KÚ,QMLÇSÇÊÙJÈ*ŞMBAfE.'}},
{{'öAPÙìÒÁ'},{'öpBMZTsû÷TB&XW&RUwüGĞ¥ EÙ.'}},{{'Ğ¥Xê*U^dYÚ'},{'ñE {b}sS^ŞJu SÜÏ@FGÀEX {n}ìO.'},1955,2100},
{{'ñEYshøCPe'},{'ÿÁBOõÇB+FB^ã*N],DVIFAwLwåFB.'}},{{'ñEYsËVSN'},{'öi=wEï,AiÆKeGĞ•JÇéÁD HDKÄSWXëouÓÒ.'}},
}local bb={b8,{},b7,aN}local aL={{{'ùÆ ÄÅÓÄÎ Ñ„SBÈYGÀ~&BI.'},{'tis2ÉW14BW$5'},120,14,{cash=5}},{{'ÀE~ ÏBMGú@Oh^ìyGäfÒ^I[.'},{'Ğ˜MFs3ÉW10B'},180,10,{cash=4,stress=-4},{'÷MBÛAy^~GĞ¥MC~M~LB@~Ke.'},{'÷ØÇ^JWZHRÃJAuÌE.'}},
{{'Ğ£Şo*^CeLÑ‰OWYÓMZFİÈUØGşE,BÉ.'},{'tFs2ÉW6B'},120,6,{craft={6,4},satiety=4}},{{'ú[ Áõ fpÈÅ riG÷&ÄM,CPóß&.'},{'äÄÎs2ÉW12B'},120,12,{satiety=25,trust=2}},
{{'Ğ›õo*Å oLÑ‰OKP]GĞ *dæBX.'},{'÷IFKP]s3ÉW8B'},180,8,{stress=-14,trust=3}},{{'Ğ [øDeÉXCPFB ë*øGtPAe.'},{'ÀPFs3ÉW8BW$4'},180,8,{cash=4,craft={15,3}}},
{{'ÀE[õÉÕ-]ÜAdzÚGtÖDV=.'},{'ıÎp $2'},30,0,{cash=-2,health=4},{'öØ MjÉB ]Á,òB&X zà.'},{'ú=A[GÀE[øjèDO.'}},
{{'Ğ˜Ñ‰CÁIA ÅGÀfÑ‰B[h.'},{'÷IFs2ÉW3B'},120,3,{stress=-10,trust=2}},}local function bk(e)local aA
for z,q in ipairs(ag.contacts)do if(not e or q.cid==e)and(not aA or(q.trust or 0)>(aA.trust or 0))then aA=q end end
return aA
end
local b5={{'health','Ğ·Ğ´Ğ¾Ñ€Ğ¾Ğ²ÑŒĞµ','health'},{'energy','Ğ±Ğ¾Ğ´Ñ€Ğ¾ÑÑ‚ÑŒ','energy'},{'satiety','ÑÑ‹Ñ‚Ğ¾ÑÑ‚ÑŒ','food'},{'stress','Ğ½ĞµÑ€Ğ²Ñ‹','stress'}}local function be(a,x,e)local A={}local function aF(c)A[#A+1]=c end
if not x then return''end
if x.cash then
local w=E(-(a.cash or 0),x.cash);a.cash=a.cash+w
if w~=0 then aF((w>0 and'+$'or'-$')..math.abs(w))end
end
for z,n in ipairs(b5)do
local p=n[1]if x[p]then
local aV=a[p]or 0
local aU=p=='health'and I.healthCap(a)or 100
a[p]=x[p]>0 and E(aV,V(aU,aV+x[p]))or V(aV,E((p=='health'or p=='satiety')and 15 or 0,aV+x[p]))
local w=ao(a[p]-aV)if w~=0 then aF(d(n[2],n[3])..(w>0 and' +'or' ')..w)end
end
end
if x.rations then a.rations=(a.rations or 0)+x.rations;aF(d('Á +')..x.rations)end
if x.meds then a.meds=(a.meds or 0)+x.meds;aF(d(' +')..x.meds)end
if x.craft then I.gainCraft(a,x.craft[1],x.craft[2]);aF(I.craftName(x.craft[1])..' +'..x.craft[2])end
if x.trust then
local q=bk(e)if q then q.trust=P((q.trust or 0)+x.trust,0,100);aF(q.name..d(':wPV')..(x.trust>0 and'+'or'')..x.trust)end
end
return#A>0 and' ('..table.concat(A,', ')..')'or''end
local function a1()local m=k.city(b.hero)return bO(m and(m.class>=3 and 0 or m.class==2 and-1 or-4)or-4)end
local function bl(n)for z,K in ipairs(o.issues)do if K.n==n then return K end end end
local function bn(cM,n,cG)local al=k.Cities()for r=0,30 do
local t=aT(cM+r*7,n,#al)if not al[t].ghost and t~=cG then return t end
end
return k.S(b.hero)or 1
end
local function br(aJ,n,cf,A)local W,Q=bb[aJ],{}local h=Z((n-1)/12)for r,i in ipairs(W)do if h>=(i[3]or 0)and h<=(i[4]or 9999)then Q[#Q+1]=r end end
for J=1,cf do
local r=Q[(aT(aJ*91,17,#Q)+n*3+J*1)%#Q+1]local i=bn(n*11+aJ*5+J,3)A[#A+1]={aJ,'T',r,i,bn(n*13+aJ*7+J,9,i),1+aT(n*5+J,aJ,8)}end
end
local function bH(n)local e=k.S(b.hero)or 1
local i={}local af=b.Events
local aB=0
if af then
for z,l in ipairs(af.list)do
if aB<2 then i[#i+1]={1,'E',l.k,l.cid or 0,l.co or 0,l.left};aB=aB+1 end
end
local ac=o.plan
if ac and ac.day>(b.elapsed or 0)and aB<2 then i[#i+1]={1,'F',ac.k,ac.cid};aB=aB+1 end
end
br(1,n,3-aB,i)local as=b.Politics
local am=3
if as then
if as.mayorCid>0 then i[#i+1]={3,'H',1,as.mayorCid,ao(as.approval[as.mayorCid]or 55)};am=am-1
elseif as.getFame(e)>=40 then i[#i+1]={3,'H',2,e,as.getFame(e)};am=am-1
else i[#i+1]={3,'M',e,ao(as.approval[e]or(k.Cities()[e].support)or 56)};am=am-1 end
end
br(3,n,am,i)br(4,n,2,i)return i
end
local function ca(i,e,bI)local bX=d('')local bN=b.Jobs and b.Jobs.findRegionalLeads(e,nil)or{}for r=1,V(5,#bN)do
local au=bN[r]i[#i+1]={2,'J',au.cid,au.sample.title,au.sample.weeklyPay,au.count,au.distKm}
ag.record(au.cid,'jobs',au.sample.title..' $'..au.sample.weeklyPay..d('/'),bX,true,bI)end
local cz,cA=k.xy(b.hero)local bg,bh
for L,m in ipairs(k.Cities())do
if not m.ghost and aa.econState(m).id=='decline'then
local t,h=k.xy(m.cells[1]);local w=math.abs(t-cz)+math.abs(h-cA)
if not bh or w<bh then bg,bh=L,w end
end
end
if bg then i[#i+1]={2,'D',bg}end
local bw=b.EduLaw and b.EduLaw.findNearestSchools and b.EduLaw.findNearestSchools(1)or{}if bw[1]then ag.record(bw[1].cid,'edu',d('úÏjUPËO ($')..bw[1].crs.fee..')',bX,true,bI)end
end
function o.buy()local e,m,a=k.S(b.hero),k.city(b.hero),b.person
if not e or not m or m.ghost then return false,d('ÿÍuDO ÅM.')end
local n=a1()if bl(n)then o.view=n;return true end
if a.cash<1 then return false,d('ù $1.')end
return F.tx(function()a.cash=a.cash-1
local K={n=n,a=bH(n),ad=(aT(7,3,#aL)+n)%#aL+1,c=e}ca(K.a,e,b.elapsed or 0)o.issues[#o.issues+1]=K
table.sort(o.issues,function(t,h)return t.n<h.n end)while#o.issues>b3 do table.remove(o.issues,1)end
o.view=n
return true
end)end
local function aZ(j)local al=k.Cities()local function av(L)return al[L]and k.title(al[L])or'?'end
local function bm(L)return k.title(k.Countries()[L])end
local T=j[2]if T=='T'then
local K=bb[j[1]][j[3]]if not K then return'?',''end
local a7=al[j[4]]local a4=a7 and a7.country or 1
local bp=al[j[5]]and al[j[5]].country or a4
if bp==a4 and#k.Countries()>1 then bp=a4%#k.Countries()+1 end
local cJ={a=av(j[4]),b=av(j[5]),m=a7 and aa.mayor(a7)or'?',n=tostring(j[6]),l=bm(a4),k=bm(bp)}
local function aH(B)return(u(B):gsub('{(%a)}',cJ))end
return aH(K[1]),aH(K[2])elseif T=='E'or T=='F'then
local p=b.Events.KINDS[j[3]]if not p then return'?',''end
local aW=(j[4]or 0)>0 and av(j[4])or(j[5]or 0)>0 and bm(j[5])or'?'if T=='E'then return u(p.t)..' Â· '..aW,u(p.e)..d(' ÀEJhDf*s')..j[6]..'.',(j[4]or 0)>0 and j[4]or nil end
return d('Ğ–: ')..u(p.t)..' Â· '..aW,d('äÉX^ÈNVPe:^ÁhAdJDfJG')..u(p.e),j[4]elseif T=='J'then
return av(j[3])..' Â· $'..j[5]..d('/'),j[4]..d('GöSAMs')..j[6]..d(',   ~')..j[7]..d(' .'),j[3]
elseif T=='D'then
return av(j[3])..d(' POÓÃ'),d('Ğ¦BHWX@VrZJ^ÉOPFGÿÓÃH [ ÒDVF.')elseif T=='M'then
local m=al[j[3]]local c=j[4]return d('ĞœÑ: ')..(m and aa.mayor(m)or'?'),av(j[3])..d(':w]*ÆéPT ')..P(ao(c/10),1,9)..d('  10. ')..(c>=60 and d('÷NÎ SdO ÄT.')or c>=45 and d('äÊÃIAieB.')or d('ñEVWHdEËÊ.'))
elseif T=='H'then
local a=b.person
if j[3]==1 then
return d('Ğ§HÌ]RÈÑr'),a.name..', '..av(j[4])..d(':QPM ')..j[5]..d('  100. ')..(j[5]>=55 and d('Ğ [øRHET @J.')or d('Ğ [øCã&OCuÛDf]*Æ.'))
end
return d('Ğ§X,RìHEÌ]'),a.name..d('AÁÉÑ‰^j×G')..av(j[4])..d('sï[õ,ÇQÁ JßHÉXAÈÑÏ.')
end
return'?',''end
local a9={{'town',{'ä iH]dzÙ~ iOGùHÇRPÙh.'},{cash=1}},{'town',{'t@h MÛWXR×~u Í-H^jJø.'},{cash=-2}},
{'town',{'÷fMÊÚ~ &rØCEY:L~ JU.'},{satiety=14,stress=-3}},{'town',{'öõòAK]rÊJìGĞ£EjARê=YóVJø.'},{energy=-8}},
{'town',{'÷&+^ ~VyÓM@WMC~@ õSGùVÔoXujÔÎ.'},{stress=-8}},{'town',{'À+ğJpKÄSSLçrYRğJGĞ‘XÇXYLéT.'},{stress=-5}},
{'town',{'öRPfRÄïJDpÉHGöuKeé@hÜO.'},{stress=7}},{'town',{'tPÙ~uÓÃ&^Éy:CPeNÉ MÑ„.'},{cash=3,energy=-7}},
{'town',{'Ğ‘EŞCÁİ]êwKPLjÁWHÊUp[U.'},{stress=-6}},{'town',{'ä ÏQEÃ@JB,QH Ñ‰ÁBGıÎpJ.'},{satiety=8}},
{'town',{'Ğ£JÆÈMBI BõCåõGÀ+XuKF iO.'},{cash=-1,stress=-10}},{'town',{'ùåìOGtETNKÚUÇÊPË.'},{health=-4,satiety=-12}},
{'town',{'Ğ“[MRÑ‰~wELKeGşeA~BI.'},{cash=-1,stress=-3}},{'city',{'ö HÊ&Ñ‰JdÛUGĞ¥EWHQH.'},{cash=-4,stress=6}},
{'city',{'ÿêJuACPML^JçEÒÆBB Ñ„&T.'},{stress=-9,energy=-4}},{'city',{'ô[@JİÆòP =~LBGĞ–= &B.'},{satiety=10}},
{'small',{'ñE {c}sYE@pğ~wEGşèUA×XwAàI.'},{stress=-4}},{'small',{'t@JìF MHØGÿ~ÖJ MHY.'},{energy=-9,rations=1}},
{'small',{'ÿÁ^çÏáBH*YWHpJ zAr.'},{stress=-9,energy=-5}},{'job',{'{w}:     . Ğ£   .'},{stress=-8}},
{'job',{'{w}: - ÑŠ      ûü.'},{satiety=-10,stress=3}},{'job',{'{w}:  ,    .'},{satiety=9,energy=-3}},
{'job',{'{w}:     Ñ‰ .'},{cash=-2}},{'job',{'{w}:      . Ğ£    .'},{stress=-7}},
{'street',{'ùTBHECNQrFhL^JÉõ.'},{health=2,energy=10}},{'street',{'ÀEÔë iãR× ÕBÁHB zÃ.'},{rations=1}},
{'street',{'tjEİÁ JeG÷AÑ‰ÇR×Xu.'},{health=-4,stress=5}},{'home',{'tQXø^~u èNMB iOáLÉ-H Ã.'},{cash=4}},
{'home',{'ÀEo~çÏGıX HTA MNõõ,LßHjM@X.'},{cash=-2,stress=-2}},{'home',{'ÀP×TMsE@F oPjR=G÷Ëh Ò.'},{energy=9}},
{'friend',{'{f}   . À  .'},{stress=-9,trust=3}},{'friend',{'{f}    - . ı   .'},{stress=5,trust=-3}},
{'friend',{'{f}   : ûş ü.'},{satiety=8,trust=2}},{'friend ill',{'{f} Á       .'},{meds=1}},
{'firm',{'ÀPóQØo*pjE ØDVLjÁ,^N@.'},{cash=3,stress=-4}},{'firm',{'ıH-H^^ÊåVÑ‰ÁRÙdG÷B*TLUh.'},{stress=4}},
{'mayor',{'ÀEoJpğJçÏ*øBÓOGúêéÁİHQÕE@Fh.'},{energy=-5,stress=2}},{'poor',{'Ğ‘XUQir^CHìÒÁLpPÙAàIU z.'},{satiety=15}},
{'rich',{'úÑŠhK*U ENeUGúeK*ULReAwï.'},{cash=-6,stress=3}},{'rich',{'tTj=A JøLÜÏKPCPóGÀ+=ÈX.'},{stress=-5}},
{'winter old',{'ĞœE^+@^BoVø zGĞ–YdX HÎ.'},{stress=-5}},{'winter town',{'tY*ÙJu^jGÀEÔëRøUJ^ALKhÖ.'},{health=-3}},
{'spring town',{'Ğ›ÁQÁ,AuÌEBH^dPL iã.'},{stress=-8}},{'summer',{'ıJuw oTGúÍjÚ~ìZ,QHAPÙ~.'},{stress=-10,energy=-4}},
{'autumn',{'äIJ +ÃGöBÑŠfÆ,İPT.'},{satiety=12}},{'road',{'tŞKJ zL iãGĞ›BåfUpÌ.'},{satiety=12,stress=-4}},
{'road',{'÷ÁJòwçEGş*VJQ-ÖT.'},{health=-2,energy=-6}},{'road',{'Ğ£wEBHKBÊrZÆáL=áGşJB]Á.'},{stress=-6}},
{'prison',{'÷fQ MPÊzL z ÛGÀEIJ Ñ„PÈ.'},{stress=-6}},{'prison',{'äİAÇİOBiÁGĞ•SR[JwÜÃ.'},{stress=-4}},
{'prison',{'ö MÒ^~uCSøGö~Í*øLMJAdXY.'},{satiety=-5,stress=-2}},{'prison',{'úõŞJAGĞœJuwÁ,QRPfWR=.'},{health=-2}},
{'prison',{'÷f I &WH Q[+JjSQ[*Ò.'},{energy=-8}},{'prison',{'äBe^JupÄÅCrÚS ë*øGúBhBBÁ&^BEY].'},{stress=4}},
{'prison',{'t@CPåJBLLUhGĞ¢YS ÍuÇQğ.'},{stress=-5}},{'prison',{'öEpOA øLÜIÃ&Qe.'},{stress=-7}},
{'modern home',{'öwÜõŞJÌõAGĞ§UÓÃ&BPET.'},{stress=4}},{'modern home',{'Ğ›Ñ„pNÈ rFLÉOÁGt=YáJuACoE.'},{stress=-2,energy=-4}},
{'modern home',{'Ğ¥Xê*UAõò ÍÉH-HQÔè^ .'},{energy=-5}},{'modern home',{'÷fBP ØJCUTGĞ“^ãJuAB.'},{stress=6}},
{'modern home winter',{'Ğ‘&r rJ &WHRTKPJÜÏA iE.'},{stress=-4}},{'modern town',{'ĞHjÁL-òG÷fõÑ‰éÁCNL Á.'},{stress=-2}},
{'modern city',{'ö ÅTQ@~uCÁMGıÚø Ñ„*ÛpwŞUA.'},{stress=-9}},{'modern city',{'÷HÑ„Èï ÁAuKeGöêoJAPóVÕE@Ju.'},{stress=-3}},
{'tv home',{'öuQÑŠæBirÈjRTS ozIGı+ãJKÄT.'},{stress=-8,energy=-3}},{'tv home',{'ĞœNPÉU ozLpPh^K@ Ñ„*Û.'},{cash=-2,stress=-6}},
{'net town',{'ıõPAìHVZGtyAVIS@+@J.'},{stress=-5}},{'net home',{'À+XCuiÜéøBİuÃRCP]ÍGúãFÇB&J.'},{stress=-3}},
{'old home',{'ÀKá~,QMÇİ=JÌL Ä.'},{stress=3}},{'old town',{'Ğ› iXUMBÛ =~AVrGĞœXUB.'},{stress=-5}},
{'prison',{'À+XCuidæQsûşPëuí'},{stress=-9}},{'prison',{'ÿBoTAõòCJGúI=Q@~.'},{energy=-4,stress=-4}},
}local function cC(a)local e,m=k.S(b.hero),k.city(b.hero)local c={}if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then return{prison=true},e end
c[({'winter','spring','summer','autumn'})[Z(b.current()%12/3)+1]]=true
if not m or m.ghost then c.road=true;return c,nil end
c.town=true
if b.modernTown(e)then c.modern=true elseif m.class<=2 and b.year<1985 then c.old=true end
if b.year>=1958 and(c.modern or b.year>=1975)then c.tv=true end
if b.year>=1996 then c.net=true end
c[m.class>=3 and'city'or'small']=true
local J=b.Jobs and b.Jobs.current
if J and J.cid==e and b.weekday()<=5 then c.job=true end
local aM=b.Items
if aM and(aM.lease and(aM.lease.cid==nil or aM.lease.cid==e)or aM.ownedHome[e])then c.home=true elseif not a.tent then c.street=true end
local ah=bk(e)if ah and(ah.trust or 0)>=35 then c.friend=true end
if(a.illness or 0)>0 then c.ill=true end
if b.Biz and b.Biz.hasFirmIn and b.Biz.hasFirmIn(e)then c.firm=true end
if b.Politics and b.Politics.mayorCid==e then c.mayor=true end
if a.cash<5 then c.poor=true elseif a.cash>=400 then c.rich=true end
return c,e
end
function o.happen(a,ab,cu)
local cQ,e=cC(a)local r=cu
if not r then
local aC={}for p,H in ipairs(a9)do
local Q=not(H[3].cash and H[3].cash<0 and a.cash<-H[3].cash)if(a.illness or 0)>=2 and(H[3].energy or 0)<0 then Q=false end
for D in H[1]:gmatch('%a+')do if not cQ[D]then Q=false end end
for z,ae in ipairs(o.recent)do if ae==p then Q=false end end
if Q then
aC[#aC+1]=p
if H[1]~='town'then aC[#aC+1]=p end
end
end
if#aC==0 then return end
r=aC[S(#aC)]end
local H=a9[r]o.recent[#o.recent+1]=r
if#o.recent>16 then table.remove(o.recent,1)end
local ah=bk(e)local J=b.Jobs and b.Jobs.current
local m=k.Cities()[e or 0]local ax=u(H[2]):gsub('{(%a)}',{f=ah and ah.name or'?',c=m and k.title(m)or'?',w=J and J.employer or d('Ğ ')})ax=ax..be(a,H[3],e)b.log(d('÷'),ax)
if ab then ab.diary=ax end
return ax
end
local function cg(a,ab)if not a.alive then return end
local n=bO(0)if n~=o.mon then
if o.mon==0 then o.rng=((b.seed or 1)*31+(a.birthY or 1900)*7+(a.startCid or 1))%99991+7 end
o.mon=n
if not o.plan and not b.noEvents and S(2)==1 then
local bM={'fair','building','fair','flood','epidemic'}local q=S(3)>1 and k.S(b.hero)or bn(n,21)if k.Cities()[q]and not k.Cities()[q].ghost then o.plan={k=bM[S(#bM)],cid=q,day=(b.elapsed or 0)+12+S(14)}end
end
end
o.gap=o.gap-1
if o.gap<=0 and S(4)==1 then o.gap=3;o.happen(a,ab)end
end
local function bz(a,ab)local ac,af=o.plan,b.Events
if not ac or not af or not a.alive or(b.elapsed or 0)<ac.day or af.pending then return end
o.plan=nil
if b.noEvents or k.Cities()[ac.cid].ghost then return end
for z,l in ipairs(af.list)do if l.k==ac.k and l.cid==ac.cid then return end end
af.spawn(ac.k,ac.cid)if af.pending and ab then ab.stopReason=af.title(af.pending)..'.'end
end
local function cn()local e=k.S(b.hero)local n=a1()local K=bl(o.view or n)
local bF=b.go(e and'place'or'map')if not K then
o.view=nil
b.header(bU(),d('îÔËÓAÈhø'))b.tabCount=nil
b.bold(16,166,aR(n),448,26)local h=210
if e then
h=b.wrap(d('äCP]QXs')..'Â«'..aZ(bH(n)[1])..'Â».',h,444,26)+10
h=b.wrap(d('öÙ+ò]NÈIWIÃ&ARÄ,QJÖMLAhMAhŞ=GúÑŠzUAUQfÚQXLT[éTËKe.'),h,444,26)+16
b.btn(8,h,464,66,d('ıÎòPp $1'),function()local Q,v=o.buy();b.err=not Q and v or nil;b.filter=1
end)h=h+80
else h=b.wrap(d('öVSE[ ïOÇİ[õ.'),h,444,26)+10 end
if#o.issues>0 then
b.btn(8,h,464,58,d('ÀPŞ&FİòP'),function()o.view=o.issues[#o.issues].n;b.filter=1 end)end
b.bottom(bF)return
end
b.header(bU(),aR(K.n))b.tabs({d('Ğœ'),d('Ğ '),d('tJÖM'),d('ö')})
local h=214
for z,j in ipairs(K.a)do
if j[1]==b.filter then
local cS,cc,aI=aZ(j)b.bold(16,h,cS,448,20)h=b.wrap(cc,h+28,aI and aI~=e and 310 or 444,23,4)if aI and aI~=e and k.Cities()[aI]then
b.btn(340,h-48,132,46,d('Ğœ'),function()b.sel=k.Cities()[aI].cells[1];b.screen='trip'end)
end
h=h+8;b.line(14,h,466,h);h=h+10
end
end
if b.filter==4 then
local Y=aL[K.ad]b.bold(16,h,d('úÑŠ'),448,18)h=b.wrap(u(Y[1]),h+26,444,23)+6
if K.done then b.text(16,h,d('îjèÜJÙJu.'),448,18)elseif K.n~=n or not e then b.text(16,h,d('úÑŠzUV×rX.'),448,18)
else
b.btn(8,h,464,58,u(Y[2]),function()local a=b.person
if a.energy<Y[4]+5 then b.err=d('ùV@&OB.');return end
if(Y[5].cash or 0)<0 and a.cash<-Y[5].cash then b.err=d('ùV@&OKe.');return end
F.tx(function()
if not b.Week.spend(Y[3])then return false end
a.energy=a.energy-Y[4];K.done=true
local aQ=not Y[7]or S(100)<=60
local x=aQ and Y[5]or{cash=(Y[5].cash or 0)<0 and Y[5].cash or nil}local c=(Y[6]and u(aQ and Y[6]or Y[7])or d('÷.'))..be(a,x,e)
b.log(d('úÑŠ'),u(Y[1])..' '..c)b.err=c
end)end)end
elseif b.filter==2 and h<230 then b.wrap(d('÷yDHÇLÑ‰O õÍ.'),h,444,26)end
local R
for r,t in ipairs(o.issues)do if t==K then R=r end end
if R>1 then b.btn(8,704,228,46,'â€¹ '..aR(o.issues[R-1].n),function()o.view=o.issues[R-1].n end)end
if R<#o.issues then b.btn(244,704,228,46,aR(o.issues[R+1].n)..' â€º',function()o.view=o.issues[R+1].n end)elseif K.n<n and e then b.btn(244,704,228,46,d('÷ëòP â€º'),function()o.view=n end)end
b.bottom(bF)
end
function o.fresh()return k.S(b.hero)~=nil and not bl(a1())end
o.monthName,o.headline=aR,function(K)return(aZ(K.a[1]))end
o.DAILY,o.POOLS,o.ADS,o.article,o.current=a9,bb,aL,aZ,a1
b.Press=o
local function aw()o.issues,o.view,o.mon,o.plan,o.gap,o.recent={},nil,0,nil,3,{}end
o.fx=be
F.reg('press',{reset=aw,day_step=cg,week_end=bz,extra=function()return{i=o.issues,m=o.mon,p=o.plan,g=o.gap,r=o.recent,s=o.rng}end,
setExtra=function(t)aw()o.issues,o.mon,o.plan,o.gap,o.recent=t.i or{},t.m or 0,t.p,t.g or 3,t.r or{}o.rng=t.s or o.rng
for r=#o.issues,1,-1 do local K=o.issues[r];if type(K)~='table'or not K.a or not aL[K.ad or 0]then table.remove(o.issues,r)end end
end,screens={press=cn},})
end
do
local b=F.V
local Z,V,E,ao,P=F.math.fl,F.math.min,F.math.max,F.math.round,F.math.clamp
local d=b.L
local k,ag,I=b.World,b.Know,b.Hero
local g={q={},defs={},ext={},rng=1,done={},vil={},vnext=20,workDay=-1}b.Scene=g
function g.dice(n)g.rng=(g.rng*16807+13)%100019
return 1+Z(g.rng/7)%n
end
local S=g.dice
local function u(B)return B and d(B[1],B[2])or''end
local aN={['Ğ›ĞµĞ²']='Ğ›ÑŒĞ²Ğ°',['ĞŸÑ‘Ñ‚Ñ€']='ĞŸĞµÑ‚Ñ€Ğ°',['ĞŸĞ°Ğ²ĞµĞ»']='ĞŸĞ°Ğ²Ğ»Ğ°',['ĞÑ‚ĞµÑ†']='ĞÑ‚Ñ†Ğ°'}function g.cases(bR,cs)
local n=bR:match('^%S+')or bR
if not b.ru or aN[n]then return aN[n]or n,aN[n]or n end
local c=n:match('^(.*)Ğ°$')if c then
local cy=not(c:match('Ğ³$')or c:match('Ğº$')or c:match('Ñ…$')or c:match('Ğ¶$')or c:match('Ñˆ$')or c:match('Ñ‡$')or c:match('Ñ‰$'))return c..(cy and'Ñ‹'or'Ğ¸'),c..'Ñƒ'
end
c=n:match('^(.*)Ñ$')if c then return c..'Ğ¸',c..'Ñ'end
if cs then return n,n end
c=n:match('^(.*)Ğ¹$')or n:match('^(.*)ÑŒ$')if c then return c..'Ñ',c..'Ñ'end
return n..'Ğ°',n..'Ğ°'end
function g.say(B,i)i=i or{}local m=k.Cities()[i.c or k.S(b.hero)or 0]local cx,b9=g.cases(tostring(i.n or''),i.f)
local c=u(B):gsub('{n}',tostring(i.n or'')):gsub('{g}',cx):gsub('{v}',b9):gsub('{c}',m and k.title(m)or'?'):gsub('{m}',tostring(i.m or''))for z,p in ipairs({'ĞÑ‚ĞµÑ†','ĞœĞ°Ğ¼Ğ°','ĞÑ‚Ñ†Ğ°','ĞœĞ°Ğ¼Ñƒ','ĞœĞ°Ğ¼Ñ‹'})do c=c:gsub('([%a\128-\255,] )'..p..'%f[^%w\128-\255]',function(G)return G..b.lower(p)end)end
c=c:gsub('{([^{}|]*)|([^{}|]*)}',i.f and'%2'or'%1')return(c:gsub('<([^<>|]*)|([^<>|]*)>',b.person and b.person.sex==2 and'%2'or'%1'))end
function g.add(ci)for p,w in pairs(ci)do g.defs[p]=w end end
function g.push(p,i)local w=g.defs[p]if not w or(b.noEvents and not w.must)then return false end
if b.jailed and b.jailed()and not w.jail and not w.must then return false end
for z,j in ipairs(g.q)do if j.k==p then return false end end
g.q[#g.q+1]={k=p,a=i or{}}b.dirty=true
return true
end
function g.fx(a,x,i)local A=b.Press and b.Press.fx(a,x,k.S(b.hero))or''
for p,ct in pairs(g.ext)do
if x[p]then local c=ct(a,x[p],i);if c then A=A..' '..c end end
end
return A
end
g.ext.tr=function(z,B,i)for z,q in ipairs(ag.contacts)do
if q.name==i.n then
q.trust=P((q.trust or 14)+B,0,100)return q.name..d(':wPV')..(B>0 and'+'or'')..B..'.'
end
end
end
g.ext.fame=function(z,B)local q=k.S(b.hero);if q and b.Politics then b.Politics.addFame(q,B);return d('Ğ˜ ')..(B>0 and'+'or'')..B..'.'end end
g.ext.rec=function(a)a.hasRec=true;return d('Ğ•F rYe[ø.')end
function g.options(j)local w=g.defs[j.k]return type(w.o)=='function'and w.o(b.person,j.a)or w.o
end
function g.choose(r)local j,a=g.q[1],b.person
if not j or j.r then return false end
local C=g.options(j)[r]if not C then return false end
local x=C[2]
if type(x)=='table'and(x.cash or 0)<0 and a.cash<-x.cash then
b.err=d('ùV@&OKe:DT ')..b.dollars(-x.cash);return false
end
return F.tx(function()local a8=''if type(x)=='function'then
local ae=x(a,j.a)if ae==false then return false end
a8=type(ae)=='string'and ae or''elseif x then a8=g.fx(a,x,j.a)end
local w=g.defs[j.k]local a6=C[3]and g.say(C[3],j.a)or''if b.Odds then b.Odds.xp(1)end
j.r=a6..(a6~=''and a8~=''and'\n'or'')..a8
if j.r==''then j.r=d('Ğ¢LBÍ~J.')end
if not w.quiet then b.log(g.say(w.t,j.a),g.say(C[1],j.a)..(a6~=''and'. '..a6 or'.'))end
return true
end)end
function g.close()F.tx(function()table.remove(g.q,1)end)if g.q[1]then b.screen='scene';return end
local ae=b.Week and b.Week.lastReport
b.screen=ae and not ae.seen and'week_report'or(k.S(b.hero)and'place'or'map')end
local function co()local j=g.q[1]if not j or not g.defs[j.k]then g.q={};b.screen=k.S(b.hero)and'place'or'map';return end
local w=g.defs[j.k]b.header(g.say(w.t,j.a))
local aX=j.a.n and j.a.n~=''and not w.thing and type(j.a.n)=='string'and j.a.f~=nil
local a3=aX and j.a.k and b.Family and b.Family.kids[j.a.k]local function bJ(bP)b.card(8,68,116,124)if type(a3)=='table'and a3.n==j.a.n then b.Face.draw(13,74,1.06,b.Face.kid(a3),b.Family.kidAge(a3),bP)else b.Face.who(13,74,1.06,{name=j.a.n,cid=j.a.c,fem=j.a.f and true or false},bP)end
end
if j.r then
local h=aX and E(204,b.wrapAt(j.r,136,76,332,27))+24 or b.wrap(j.r,100,444,30)+24
if aX then bJ(1)end
b.btn(8,E(h,300),464,70,d('ş'),g.close)return
end
local h=aX and E(200,b.wrapAt(g.say(w.x,j.a),136,76,332,27))or b.wrap(g.say(w.x,j.a),92,444,29)
if aX then bJ()end
if w.more then local v=w.more[(b.year+#j.k)%#w.more+1];h=b.wrap(g.say(v,j.a),h+8,444,27)end
h=h+20
for r,C in ipairs(g.options(j))do
b.btn(8,h,464,66,g.say(C[1],j.a),function()g.choose(r)end)h=h+75
end
end
local ba={{1,1,'newyear',{'ù '}},{3,1,'thaw',{'À '}},{5,1,'labour',{'ş '}},
{6,24,'fires',{'ùìNE'}},{9,28,'fair',{'Ğ¯ÛMjE'}},{11,8,'memory',{'ş '}}}g.add({newyear={t={'ù '},x={'ñE {c}ÇBwÓOGäCXÑ‰ê ÁMAdÛÆ ø,L MÕSR=COCES.'},
more={{'Ğ§y^ÓÒİJ +=øFÓGùHÇAI.'},{'÷Ú Á ETçQTŞWH SpMZJ.'},{'şOpï[J MUØwAåÆGöEVHè.'}},
o={{{'äÏFBHLQ@FBfq $6'},{cash=-6,satiety=25,mood=14,stress=-12,trust=6},{'÷*DV@ÖX,BÍJ^ Ñ‰MGôJuçRf.'}},
{{'öNOÎ ÖÔLQNLH'},{stress=-14,mood=5},{'îpJ +AÑ‰WYHÏV[JuGîXÉOr.'}},{{'äğFhÓTÎQ[Å'},{cash=7,energy=-18,mood=4},{'ş@øF ÒFKP,K@øF ÒF õiì&.'}}}},
thaw={t={'À '},x={'äCNVBXeÙõ GĞ‘JÆÌŞ,BÚ iÏ,K]VèBWHB*Ú.'},
more={{'Ğ§àXÊXQÔë^ÈÑIGñ],BãT.'},{'Ğ›Á^ rVrÙBCÒÆ Y,LAVZ+ãJ ûIí'}},
o={{{'özF^BHpBïá'},function(a,i)local Q=S(10)<=(a.stats[1]+a.stats[5]+1)/2
return g.fx(a,Q and{cash=9,mood=12,energy=-14,fame=3}or{health=-4,mood=4,energy=-14},i)..(Q and d(' ÷A! úUAJÅ,LÊL  èİ[J.')or d(' şBDV@ÖX ~ÕUGÿHAAÍJ.'))end},
{{'Ğ•FdJÆ,QMKõ'},{satiety=40,mood=8},{'äBfiÊBJuBBÁ&.'}},{{'tá+FhB oá,BçB+Ju'},{trust=10,stress=-8},{'ößHKeİhİÑ‰UCPóáGîjJ.'}}}},
labour={t={'ş '},x={'äjJø^ÙJQXT,RN rOÄORêL H VÛGÿ]LÈNPÅVZÏ:BSğDHDVIÃ&OWECM.'},
more={{'÷&ÏÓÃŞÓM@OWMRUwJuAreGôVSDVX.'},{'ÿ=TøCP&jJø,LìX=p~A GĞ¢LCJ.'}},
o={{{'Ğ˜ÖACP] '},{fame=6,mood=8,energy=-8},{'öyBğ Ñ„HIÑ„Gî iÙJ.'}},{{'tÎBBfáKP'},{trust=8,energy=-12,mood=8,craft={8,2}},{'şhF JGöÙMdO e.'}},
{{'ÀEFAuCIU'},{energy=25,stress=-8},{'Ğ›ÒWH iTBÍ~FAÉåF Ä[.'}}}},fires={t={'ùìNE'},x={'÷ÛìEMòGÿÌEÕ {c}pJìNÏ,KÅLCUCOAeÅ,B&+Åé]õhWHéJp I@á.'},
more={{'ñ]WH^Á øHCEUMWIÃïoOGäÔRTçI.'},{'äAÕ Û,LÌXB HSdPï MhAá.'}},
o={{{'ÀÏÙFÉPæìNÁ'},{mood=16,stress=-10,trust=5,energy=-6},{'tÕ@pá~u,òÊ OJçI].'}},{{'÷IF øzÆVIó'},{meds=1,health=3,energy=-8},{'Ğ‘MAC~QI~sûĞ­HDVEÃWÑH EÃBfí'}},
{{'Ğ˜MF øHCEUM'},function(a,i)local aQ=S(12)==1
return g.fx(a,aQ and{cash=25,mood=10}or{mood=5,energy=-8},i)..(aQ and d(' tCEUY zìÒÁGĞ§R,DV=ODH.')or d(' Ğ¦OMDOGÿHÊAÍJWMA×ÁBø.'))end}}},
fair={t={'Ğ¯ÛMjE'},x={'ÀXÑ‰DV=F:AWÁ,QEh&WMÄ*^RJT GĞ¢õhKVoWYDàSÇDT.'},
more={{'Ğ¢-fo*UøAæJ^K &MGöHId~KÌÕN Ô=.'},{'÷~QUÛO^Y@*õLİËÇQM@F SÈ.'}},
o={{{'ÿNu^ q $8'},{cash=-8,rations=5,mood=4},{'ĞœM,BX,BÁÆVXÅGÀE[øwÌFRrÔ.'}},{{'ö×Fpé~]BB] råX'},function(a,i)
local aU=0
for z,B in pairs(a.crafts or{})do aU=E(aU,B)end
local n=3+Z(aU/5)+S(4)return g.fx(a,{cash=n,energy=-16,fame=3},i)..d(' ıAPé~]RN.')end},{{'t×Î $5^dQEh'},function(a,i)
if a.cash<5 then b.err=d('ù $5.');return false end
local b2=S(5)<=2
return g.fx(a,{cash=b2 and 8 or-5,mood=8},i)..(b2 and d(' öéCPóGú×*ÆR×TJuQåF.')or d(' öwwìÏ&LBÁKXpYeÆ.'))end}}},
memory={t={'ş '},x={'öÌEV{c}ÇLIOÈMGĞ£ MğBL=áBH õêLÉ&õA,QRPf.'},
more={{'úTLİŞ&JK@:AÙéÁQèLÇB.'},{'öOPpABŞWERTGúÇÁpJR×*Æ.'}},
o={{{'ÀEàFL=ANBAá'},{trust=6,stress=-6,fame=3},{'tfÚLBXBAGîİJ S Eà.'}},{{'öUFB]'},{stress=-10,mood=4},{'îwSBHJ iãG÷&XDVzà,ò EÚ.'}},
{{'ú[F $5AÕ@'},{cash=-5,fame=8,mood=8},{'Ğ¯Ñ‰KKeBYXÖBCXUWìHESDHÇAPÙh.'}}}},})function g.nextHoliday()local v,w=b.current(),b.day
for z,H in ipairs(ba)do if H[1]>v or(H[1]==v and H[2]>w)then return u(H[4])..', '..string.format('%02d.%02d',H[2],H[1])end end
return u(ba[1][4])..', 01.01'end
local aP={{3,5,{'öåeUB'},5,26,{cash=4,satiety=10,craft={8,2}},{'ÿ ÔX=LCO èzGıAPB= =O MõdE.'}},
{4,4,{'÷~ zQÊYAÍ'},6,34,{cash=9,stress=5},{'Ğ‘Á=LBoTGîKPJupdSLpCåõd+ïêI.'},12},
{3,4,{'Ğ‘PÁóBLAP^İ['},3,12,{cash=2,satiety=12,mood=4},{'÷B~Å,QØoJBÆ,BøVVrO.'}},{5,8,{'Ğ '},4,8,'fish'},
{6,7,{'÷'},6,32,{cash=5,rations=1,mood=3,craft={8,2}},{'ö×Jw EGú[JQBHSWiXYLçÏÅQçÄ.'}},{6,8,{'Ğ¯SAK*Ú z'},4,14,{rations=2,mood=5,satiety=10},{'tÆ åLBU EGĞœffR×AQXÙQÆ.'}},
{6,9,{'Ğ§UFçÏwwÍ'},5,28,{cash=7,craft={4,2}},{'÷PÌEÈeÅLReQğÆ.'},8},{8,10,{'Ğ£ÃM MHÅ'},5,28,{cash=3,rations=3},{'À~ÉyFõjEGĞ§N=Aõ&sÁ iTBÑŠåF.'}},
{8,10,{'Ğ“'},3,10,{rations=1,mood=6,stress=-8},{'Ğ¢=WiWY=GúTS +ÊDV=JLR×J S z.'}},{9,11,{'tÛNP^È*Uø'},5,24,{cash=5,satiety=8,craft={9,2}},{'Ğœ*U ÔÜ PT]LÜHSç+ËwÏBX@.'}},
{12,2,{'ÿSHM *[^ r'},5,32,{cash=8,health=-1},{'Ğ“İIÆ,AÙ+AT IØGĞ›H^DddPÈyX.'},8},
{11,2,{'şE@LjS*QK]I'},4,26,{cash=5,trust=2},{'ö MÕK]r^J@õÉõGäKHK]rÊAiJJu.'}},{12,3,{'ÀÁ '},4,14,'fish'},
{11,3,{'Ğ¨ÎLÉUFé ~'},3,10,{cash=3,craft={2,2}},{'ÿRTÈO*,L~ ÔËBÛGĞ¥MÉ&OA EÛBìø.'}},
{12,2,{'Ğ§NÎBÚjÓ'},3,18,{cash=3,fame=1},{'ıìøCP]wEÅ Á^ãXBT@pTÎ.'}},}g.WORK=aP
function g.workNow(v)local A={}
v=v or b.current()local e=b.World.S(b.hero)local cE=e and b.modernTown(e)for r,D in ipairs(aP)do
if cE and(D[3][2]=='Cutting river ice'or D[3][2]=='Wood and coal round the yards')then
elseif(D[1]<=D[2]and v>=D[1]and v<=D[2])or(D[1]>D[2]and(v>=D[1]or v<=D[2]))then A[#A+1]=r end
end
return A
end
local b6={'field','load',nil,'seek','field','seek','lathe','load','seek','load','load','load','seek',nil,'field'}function g.playWork(r)local D,a,p=aP[r],b.person,b6[r]if not p or not b.Gigs then return g.doWork(r)end
if g.workDay==b.elapsed or a.energy<D[5]+5 then return g.doWork(r)end
if b.Hands.cur and not b.Hands.cur.stars then b.screen='hands';return false end
if not b.Week.spend(D[4]*60)then return false end
return F.tx(function()g.workDay=b.elapsed
b.Gigs.NAMES.season,b.Gigs.ENDS.season=D[3],function(q,ap,ai)g.doWork(ai.w,ap);return g.workMsg end
return b.Hands.gig(p,{id='season',w=r,lv=1+r%2,back='season_work'})end)end
function g.doWork(r,ap)local D,a=aP[r],b.person
if not ap and g.workDay==b.elapsed then b.err=d('äBSğBæTÓÃ @Ë.');return false end
if not ap and a.energy<D[5]+5 then b.err=d('ùV@&OdENGîou.');return false end
if not ap and not b.Week.spend(D[4]*60)then return false end
return F.tx(function()g.workDay=b.elapsed
a.energy=E(0,a.energy-D[5])
local x,ax=D[6],D[7]if x=='fish'then
local n=ap or S(4)-1
x={rations=n>0 and n or nil,stress=-10,mood=n>0 and 5 or 2}ax=({[0]={'ız@XjAWEAyGÿHQÛJR ëU.'},{'úêRØ,òB IoE.'},
{'Ğ¥@Ë^jL^Q@×Fh.'},{'÷FÊÙJA]ÁBB&+Y,LB&+CP×AyjÎ.'}})[n]end
if ap and ap~=1 and x.cash then local bs={};for i,G in pairs(x)do bs[i]=G end;bs.cash=E(1,ao(x.cash*({0.5,1,1.3,1.7})[ap+1]));x=bs end
local c=u(ax)..' '..g.fx(a,x,{})if D[8]and S(100)<=D[8]then c=c..d(' ùRÃXudæjs')..g.fx(a,{health=-7},{})end
a.satiety=E(0,a.satiety-D[4]*2)g.workMsg=c
return true
end)end
local bC={{'ö'},{'Ğ›'},{'ú'},{'ÿ'}}
local function cq()if not k.S(b.hero)then b.screen='map';return end
local am=b.Week.minutesLeft()b.header(d('÷æ=ÓÃ&'),u(bC[b.season]or bC[1])..d('qB]ÃT ')..E(0,Z(am/60))..d(' '))local h=b.wrap(g.workMsg or d('ôAKe iT^ğFh^ HWHd@O H*YBy.'),78,444,25,6)+12
for z,r in ipairs(g.workNow())do
local D=aP[r]b.card(8,h,464,62,function()g.playWork(r)end)b.bold(18,h+7,u(D[3]),440,20)local U=type(D[6])=='table'and((D[6].cash and' Â· $'..D[6].cash or'')..(D[6].rations and d(' Â· Á +')..D[6].rations or''))or d(' Â· ')
b.text(18,h+34,D[4]..d('ÉqdEF -')..D[5]..U..(D[8]and d('qRyT')or''),440,17)h=h+69
end
b.text(16,h+6,d('Ğ‘JCIUs')..g.nextHoliday(),448,18)b.bottom(b.go(b.Gigs and'gigs'or'go_walk'))
end
local bc={{{'Ğ§ydæBrX'},{'{n}ÓIO^BHVëVyGû÷BIGĞ£ÁAC~@UWÉyDVZYŞGĞœVRÙ ÒNPõí'},
{{{'îHÎ ÒNPõAN'},{energy=-14,craft={7,4},tr=12},{'ıQTŞÉyBMZJ ûÖüGş û&ü Ñ‰ÁKzY.'}},{{'ıÎÌHõq $5'},{cash=-5,tr=9},{'tÕ~B rFSj[I.'}}},
{'Ğ˜C~@UéXCui:B ëL fOwiG{n}BHËQfì=LDV=OWØ[Q×ÎÉyWHLBIdXAT.'},
{{{'tiANOÎ'},{tr=15,mood=15,stress=-10},{'úAÁW ÔLBIQğWßH ÄÅ.'}},{{'ù  '},{tr=8,rations=2},{'äEjAÒKPBH~ì=.'}}}},
{{'Ğ‘Ow i'},{'ûĞ¯DÓDV{Í|Í~} iWâ€”Ì]+ {n}Gâ€” ıõ^dORê=øF OGıÌ^ÔËhçÏWYHI oÁí'},
{{{'şÎ $10^dO'},{cash=-10,tr=14,mood=6},{'{n}CPåË@OKeK@LjIOLABUø.'}},{{'Ğ yMZFWMÅÊ SCf×O'},{tr=9,stress=-6},{'ÀES]+Jw oTGĞœrÊXBÉMáLQà-HB Xğá.'}}},
{'{n} {PÙh|PÙ~u}GÿïWIØMA MÛÚLBI= Ö=GûúTd*Wâ€”Ì]+ {|=}Gâ€” ĞQS]+F &ÇBçí'},
{{{'öFÓØØ^CF'},{tr=12,mood=12,stress=-12},{'Ğ•JéXÎçj,BTWM {n}ÓM@O.'}},{{'ÿFÓMK ïO'},{tr=10,fame=8,cash=6},{'äã&J^AHEBIUø,B +Y.'}}}},
{{'ÀuÛdI'},{'{n} MõDfõÜIOdICuiLÇQãOÜOGt&*é=hAsrKTDO,wBÚJ.'},
{{{'÷MZFCI'},{tr=8,stress=4},{'{n}wS {iã|iã~}GûĞ¯ {=|=~}GùCF-H^Õí'}},{{'tMFdI&ÉPæìHÄ'},{cash=-4,energy=-10,tr=12},{'Ğ¢+pE,KCãÖ,R=^Í[.'}}},
{'À+ÁÜOGùÜdI&:Ü SwPGú=COWHRoø IUACuÛLBêhÜOÎW oPR= fOQ=YÎh.'},
{{{'ÀE]Î {v}^B&øõ'},{tr=15,mood=14},{'úUj=JKÄKÄïQRê=Yóò.'}},{{'t[+FdÛLÉPU~q $3'},{cash=-3,tr=12,stress=-6},{'Ğ¢PCF åFìGĞ­HÈeOQP.'}}}},
{{'Ğ“'},{'Ğ£[+ E,L {n}RM@OhQBHXGûĞ˜UoGĞ­HBAÆGĞ¯LCECØ H*YA ÙõQSí'},
{{{'÷åF ÕQBH'},{tr=15,stress=-4},{'tBHXRMZXuBÔLKVõTGñ]+JRQSÍ,òR ÔEÒ.'}},{{'ÿN EØõÈØ'},{tr=9,mood=8},{'Ğ“EİIA*QRM.'}}},
{'ùõ EZWMYDVX OKhFG÷AKPs{n}W{iÏ|iI}wDËÅGûĞ¢ iNQXGĞ¯ {EÁ|E~}AuÌEGtiËVõÍÊNí'},
{{{'Ğ‘Fç iN'},{tr=18,fame=14,energy=-25,health=-3},{'îJBPLìGĞ“rXW {n}KèDV{PÙh|PÙ~u}.'}},{{'Ğ“rFALéUÛF õÍ'},{tr=13,fame=8,energy=-12},{'ıjÄAwBJKFÉX,LA @ÖXRÍ.'}}}},
{{'ıÖÆAÉ~Ú'},{'îLMJAUW^J ÔN:AuÌE {c},wpwi,L^ MÕ ëóVJøGûùYDVS]+oWâ€”İË {n}Gâ€” ÿyõí'},
{{{'ÀEiãFLQEÎB]QO'},{tr=12,mood=8},{'äQOÊ iXèLdHÉH-H rJ.'}},{{'À+ÚN ÔEçIq $6'},{cash=-6,tr=14},{'{n}DõO õWM z.'}}},
{'ñE {c}CIÙOçÄõKWQMZFÇàSGî =OW ÔN zAÉ~Ú.'},{{{'Ğ£S]+F^Ê×Ø'},{tr=14,fame=12,mood=12},{'Ğ›õê^ÔêJ^ MÖ=BLC~MJG÷h H*Y {n},ÜByF.'}},{{'Ğ£@FRÑ‰U'},{tr=18,stress=-6},{'ú= MÖ= oPAËjAyGäRÃEosûĞ¢WHjO iãFí'}}}},
{{'Ğ“Ä^Èè'},{'{n}DVIS@+@OBBfKF OGĞœK]IáÓNÁ Ä,LDHÇQUWH ÁQêGĞ“Ä Uõ.'},
{{{'÷IF ÄLÓÍJFQEÙ'},{tr=10,energy=-10,rations=2,trust=4},{'úAJAfE iãGùAJ.'}},{{'tMFpuA '},{tr=8,craft={11,2}},{'Ğ“ÄQêJRK[,AN,QzQI.'}}},
{'÷[jæJAd*UøG{n}Bi+^ ÁTRTGûşF O  {[|[~},QMRCPóéÁGĞ åJÇéÁ?ü'},
{{{'tÖAd*UøAN'},{tr=16,mood=10,stress=-6},{'ñ]+JR ÄÒGşS]+Ju^Ae.'}},{{'úÚNÜ {g}dØAe'},{tr=11,energy=-6},{'Ğ‘MAPÙ~uCH,ÊHLBpYsûĞœXí'}}}},
{{'Ğ‘'},{'{n}İËİàFÊåØsûúÅ {Z|Z~}üGúYÊDY[j {ÚS|ÚÁ}ÇAÍJGûĞ›TWâ€” ÖÔÌ]+ {n}Gâ€” ùVõ G÷Tí'},
{{{'Ğ£ÎQAàI'},{tr=15,energy=-10,craft={11,1}},{'ÀP]BX]ÊX ûzüGöHEÊXÇ+JT.'}},{{'ÿFAAPõõ Yq $4'},{cash=-4,tr=10},{'ÿCH {n}BËÈKAÙMá.'}}},
{'tKPõ zËpMçÄÆáCãÆád@ásû÷ÀĞ÷Ğ˜Ğ‘Ğ ÿĞ Ğ‘Ğ£ıöĞ«GÀĞ Ğ˜Ğ¥ĞşĞ˜ ùĞ ÀĞ˜Ğ úıG{n}üGĞ¢+RÅLDRTç.'},
{{{'À+Ö^CE'},{tr=14,satiety=40,mood=14},{'Ğœeõ HVX^TÜ ÄÅsûÀEí'}},{{'úOÎCui'},{tr=16,mood=10},{'ÀuiÉ&JAAjJøGĞ¢PACA.'}}}},
{{'ıIÆLÉÁÆ'},{'{n} {Õe|Õ=} $20p M&áL ÁÌNGûĞ¯ÜIõuWàNTBX]GĞœVwBÃí'},
{{{'ÿ~Î $20LpIFìX'},{cash=-20,tr=18},{'ıX[Ìr~BUC~e:AêiW~çIÁ=.'}},{{'÷ÍF ÕWY[é'},{tr=12,stress=8,health=-4},{'ö]ÁAyÇLïJu,òLDVEÙJAPÁGşJÈhø.'}},{{'ùA@Fh'},{tr=-8},{'öAreV {g}İJÉyLjM.'}}},
{'{n}éTËìPGûöÈhøDV{I|I~}GÿÍuwLBPGĞ˜ Ñ‰Ás oPAfBOA oJGĞœÚwPJ M,Cf×O?ü'},
{{{'öFKesÑHAT'},{cash=28,tr=10},{'{n} {Á|~}BCiBT.'}},{{'öPÙFìP'},{tr=18,mood=12,rec=1},{'ûĞ¢[ pAyQÄuGĞ£Èe oP åFLí'}}}},
{{'ÀÁ^B&ø'},{'ıKeACF ÏëCÁéÔËçQæGĞ¥jLÇAPÙhG{n}ìË SLBPËhsûşIGı í'},
{{{'tNEÎCdØ'},{energy=-14,tr=12,craft={4,3}},{'Ğ‘ØCÁQõL Á ÕGöÙ+QJ~uìM.'}},{{'÷EÎWYS Á {n}'},{tr=14,stress=-4},{'Ğ˜H+^ +ÉÅÉGıøjÇÁQMDO.'}}},
{'öCFÉyBQæ[BÁÉXBCXYGĞ ëCÁDVZ~Wp+ãGÿBTj {g}ÊAêoWMKECzŞ.'},
{{{'ú {v}'},{tr=16,mood=16,stress=-10},{'ûÿ=ËW@OüWâ€”BMZ{|}GĞ˜ Ø{|}dOGö BHEÙ,ÜØ[ [J.'}},{{'ıÎCìyq $2'},{cash=-2,tr=12,mood=14},{'÷ÑŠ,ÇÜÔÜ Ô=GäQæ[d*ÒÇBi+.'}}}},
{{'tfUA*'},{'{n}ì[-H {I|I~}ARNrG÷+MA XÍ,BEÊÔËACUøGûşLC*øjèDVoüWâ€”AÁ {|=}.'},
{{{'îØÎB+Øq $14'},{cash=-14,tr=18,mood=6},{'ÀPóòB+JGtHAuK]ÜÏR=.'}},{{'÷IFKeQBf'},{energy=-14,tr=13,trust=3,fame=4},{'şJAGĞ‘*ÒAK HWH X@h^ .'}}},
{'{n}BIORN:B+MWïi,C~L XÅGùV@&ORTSÉXMG{ú|ú=}Bi+^Ay.'},{{{'ö '},{tr=15,mood=18,stress=-14,fame=6},{'ö*QŞh^ÉOrBQXTÉOPÖGĞ¢ø@JA.'}},{{'ÀE[@FdO'},{tr=10,cash=12,fame=4},{'ÿQX,B*DV@ÖX,ÊÄØQÍJJÉNT.'}}}},
}g.VIL=bc
local function bx(ad)return(b.seed%97+ad.cid*5+ad.slot)%#bc+1 end
g.vilOf=bx
for r,B in ipairs(bc)do
g.defs['v'..r..'a']={t=B[1],x=B[2],o=B[3]}g.defs['v'..r..'b']={t=B[1],x=B[4],o=B[5]}end
g.add({quarrel={t={'÷'},x={'{n}İÔËÈiLDVÕE@OhGúM@OhWH-HCP[ {|}ABX@G÷X@dJÇA,òR[^HÑ‰.'},
more={{'şXWMOhWXA XoWYHÄõÊ YÇAPÙJ.'},{'ñ],ÊBJu^ {S|Á} GĞ¨CI[B=.'},{'ıedfsà-HKe EÍU,RìHEÊpJ.'}},
o={{{'úÑŠUFhBI'},function(a,i)local Q=S(10)<=4+Z((a.stats[5]or 5)/2);if not Q then g.cold(i)end;return g.fx(a,Q and{tr=4,stress=2}or{tr=-12,stress=5},i)..(Q and d(' tJuLQJ ÄÅ.')or d(' îX H*Y è:BX]pBX].'))end},
{{'úOÎ o è'},function(a,i)g.cold(i);return g.fx(a,{tr=-20,stress=-3,mood=-4},i)end,{'÷MZTdXÈTSLÈOYGĞ¢P ÖÔ.'}},{{'şFRNF'},function(a,i)g.cold(i);return g.fx(a,{tr=-7},i)end,{'Ğ˜T[Ar HèKÄWÔFLÈfJo*Æ.'}}}},
peace={t={'À+árU'},x={'ä ~VAÒKPBË {n}LìóOwØòoGûĞ“ÊXWâ€”Ì]+ {|=}Gâ€” Ğ¯ {+Á|+Ú~} Xí'},
o={{{'÷åF ÕLAF XY'},{tr=20,mood=10,stress=-10,satiety=5},{'Ğ¯XÅRMZJu ÅáG÷ÑŠJA.'}},{{'À+ğFLÚU,òQUF'},{tr=8,stress=-3},{'Ğœ ÕWZHdæpT.'}}}},
})function g.cold(i)local c=i.key and g.vil[i.key];if c then c.q=b.elapsed or 0 end end
local function cT()local e,bo=k.S(b.hero),b.elapsed or 0
if not e or not b.Social or bo<g.vnext or b.noEvents then return end
local aS=b.Social.townPeople(e)
if#aS==0 then return end
local cw=S(#aS)for r=1,#aS do
local ad=aS[(cw+r)%#aS+1]local aj=e..':'..ad.slot
local c=g.vil[aj]or{s=0}local i={n=ad.name,f=ad.fem,c=e,key=aj}local aE
if c.q then aE=bo-c.q>=21 and'peace'or nil;if aE then c.q=nil end
elseif c.s==0 and ad.trust>=30 then aE='v'..bx(ad)..'a';c.s=1
elseif c.s==1 and ad.trust>=60 then aE='v'..bx(ad)..'b';c.s=2
elseif c.s>=1 and ad.trust>=45 and S(16)==1 then aE='quarrel'end
if aE and g.push(aE,i)then g.vil[aj]=c;g.vnext=bo+14+S(14);return end
end
end
local function aw()g.q,g.done,g.vil,g.vnext,g.workDay,g.workMsg={},{},{},20,-1,nil
g.rng=1+(b.seed or 1)%99991
end
F.reg('scenes',{reset=aw,day_step=function(a)g.workMsg=nil
if not k.S(b.hero)or(b.EduLaw and b.EduLaw.prisonDays or 0)>0 then return end
local w,v=b.future(1)for z,H in ipairs(ba)do if H[1]==v and H[2]==w then g.push(H[3],{c=k.S(b.hero)})end end
end,week_end=function(a)if a.alive and(b.EduLaw and b.EduLaw.prisonDays or 0)<=0 then cT()end end,extra=function()return{q=g.q,v=g.vil,n=g.vnext,w=g.workDay,r=g.rng}end,
setExtra=function(t)aw()g.q,g.vil,g.vnext,g.workDay,g.rng=t.q or{},t.v or{},t.n or(b.elapsed or 0)+7,t.w or-1,t.r or g.rng
for r=#g.q,1,-1 do local j=g.q[r];if type(j)~='table'or not g.defs[j.k or'']then table.remove(g.q,r)elseif not j.a then j.a={}end end
end,screens={scene=co,season_work=cq},})
end
