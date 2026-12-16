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
local ar={{id='plain',story='letter',t={'ú '},d={'Ğ Ye+îFreE@ÍFOTç ì'}},{id='village',story='road',native=true,pick=b_,t={'Ğ“ '},
d={'ùAßOøFAJ~F TÉ$6'},go=function(a)a.cash,a.bagType,a.rations,a.edu,a.familyTier,a.meds=6,0,4,1,1,0
I.gainCraft(a,8,14);a.housing,a.homeCid='relatives',a.home
end},{id='ruins',story='rebuild',native=true,pick=cI,t={'Ğ“îR Ã]'},
d={'ÀÎC=iøQQ YósZHĞ­ÆqsZ'},go=function(a,e)a.cash,a.rations,a.noKin=16,3,true
ay(e,{clean=-7,care=-7,safe=-5,econ=-40,left=260,total=260,ruin=1})if b.Past then b.Past.makeRuin(e);aa.economy()end
X.ownedHome[e]={cond=2,upkeep=4,tenant=false,rentRate=20}I.gainCraft(a,4,8)end},{id='lame',story='own_way',pick=bt,t={'Ğ‘àP+îFGWà'},d={'ş@AtFÓT+sÁdÃ'},
go=function(a)a.cash=110;a.traits.lame=true;X.bag[15]=1;a.stats[6]=V(10,a.stats[6]+1)end},{id='face',story='own_way',pick=bt,t={'Ğ‘àP+îFuêÁeCÌø'},d={'ùBf àqõÒF yhWCV'},
go=function(a)a.cash=95;a.traits.scar=true;a.stats[2]=V(10,a.stats[2]+1)end},{id='lungs',story='own_way',pick=cD,t={'÷ Á'},d={'öJRQKÊ jYàE'},
go=function(a)a.cash=58;a.traits.lungs=true;a.meds=2;a.health=78;a.chronic=1 end},{id='deaf',story='own_way',native=true,t={'Ğ“'},d={'Ğ ADNBAp×Ã'},go=function(a,e)a.cash=40;a.traits.deaf=true;I.gainCraft(a,7,26)
M('ĞœĞ°ÑÑ‚ĞµÑ€ ĞĞºĞ¸Ğ¼','Master Akim',d('fVÿF]zt'),e,48)end},{id='debt',story='debt',native=true,t={'÷rÈ+X'},d={'úø Ü^sZFdA$180sX'},
go=function(a,e)a.cash=24;a.familyTier=1
b.EduLaw.loans[1]={id=1,country=k.Cities()[e].country,principal=180,rate=0.12,accruedInt=0,weeklyPay=5,nextDueDay=14,stage=0,kind='family'}end},{id='prison',story='second',t={'À õ'},
d={'÷uYF$11äjÄF~hõRCİ'},go=function(a,e)a.cash,a.traits.record,a.noKin,a.housing,a.homeCid=11,true,true,'none',0
a.stats[1]=V(10,a.stats[1]+1);a.tent=true;a.rations=3
M('Ğ“Ñ€Ğ¸ÑˆĞ° Ğ¡Ğ¸Ğ¿Ğ»Ñ‹Ğ¹','Hoarse Gregory',d('QAt'),e,40)
end},{id='heir',story='house',t={'ùf=D×'},d={'Ğ§é+îäZF~hR~-×KÃU'},go=function(a,e)a.cash,a.noKin=20,true
X.ownedHome[e]={cond=1,upkeep=6,tenant=false,rentRate=30}
end},{id='refugee',story='stranger',foreign=true,t={'Ğ‘ø'},d={'Ğ§édDJ]FAGÈFA]Z'},go=function(a)a.cash,a.traits.foreign,a.noKin,a.housing,a.homeCid=9,true,true,'none',0
a.tent,a.rations=true,4;a.stats[2]=V(10,a.stats[2]+1)end},{id='orphan',story='sibling',t={'÷GBÿztÃ'},d={'öf J^AÅoõCeEz]j'},go=function(a)a.cash,a.noKin,a.familyTier,a.housing,a.homeCid=19,true,1,'none',0 end},
{id='soldier',story='comrade',t={'÷XØKLC×È'},d={'öÿãFydAéCÄ'},go=function(a,e)a.cash,a.bagType,a.rations,a.chronic,a.stress,a.health=22,3,5,1,38,80
a.stats[1],a.stats[2]=V(10,a.stats[1]+1),V(10,a.stats[2]+1);a.tent=true;a.traits.shell=true
end},{id='sailor',story='shore',t={'ĞœhWBNÍ'},d={'÷ÓÄMFBYåErCi~ÔÌ'},
go=function(a,e)a.cash,a.noKin,a.housing,a.homeCid,a.bagType=46,true,'none',0,2
I.gainCraft(a,6,16);I.gainCraft(a,4,8)M('Ğ‘Ğ¾Ñ†Ğ¼Ğ°Ğ½ Ğ ÑĞ±Ğ¾Ğ¹','Pockmarked Boatswain',d('RÍE]'),e,42)end},{id='outcast',story='will',native=true,pick=bt,t={'Ğ›ÁÈWf=Dq'},
d={'Ğ‘àP&rFjáìdïFYó Üõ'},go=function(a)a.cash,a.familyTier,a.noKin,a.outcast,a.edu=14,3,true,true,E(3,a.edu or 1);a.housing,a.homeCid='none',0;a.stats[5]=V(10,a.stats[5]+1)end},
{id='artist',story='canvas',t={'Ğ¥êOğÖæG'},d={'úpØ]dT]FAB =SJ'},go=function(a)a.cash,a.familyTier,a.rations=12,1,1;a.stats[6]=V(10,a.stats[6]+2);a.mood=60;I.gainCraft(a,5,18)end},
{id='exile',story='exile',foreign=true,t={'÷'},d={'öfRMABDPõHúPdEİOøË'},go=function(a)a.cash,a.traits.foreign,a.traits.record,a.noKin,a.housing,a.homeCid=30,true,true,true,'none',0
a.edu=E(3,a.edu or 1);I.gainCraft(a,15,20);a.rations=3
end},{id='farmer',story='land',native=true,pick=b_,t={'Ğ—Mê@]dr'},d={'şZFLF*BA$140ğôÕ'},go=function(a,e)
a.cash,a.rations,a.familyTier,a.noKin=18,6,1,true
I.gainCraft(a,8,24)X.ownedHome[e]={cond=5,upkeep=4,tenant=false,rentRate=15,up={garden=1}}b.EduLaw.loans[1]={id=1,country=k.Cities()[e].country,principal=140,rate=0.12,accruedInt=0,weeklyPay=4,nextDueDay=21,stage=0,kind='family'}
end},}f.ORIGINS=ar
function f.originTitle(r)return u(ar[r or f.origin].t)end
local bD={lame={{'Ğ¥'},{'Ğ¨RÚhBJBQFÃ @Cp4 HÀZàõKGDFJLKAdJ~.'}},
scar={{'úàApÌø'},{'ö yhiNK~eFLízLYBDHÀZàzÜõ.'}},lungs={{'÷ Á'},{'Ğ—*CÉÔC90FXÖAÿHÀZàõKD+îFÁCMÆAá.'}},
deaf={{'Ğ“'},{'Ğ Vh&ÌõK=@F yhiNKèHÀZàzV+JK( 1930æ.).'}},shell={{'ı'},{'ùNiJDKT+@IËFéCÍE óHÀZàõKõF~äDhFêSdEyø.'}},
record={{'÷'},{'Ğ¥éCNKpJ~FLíÉ]NÁC26W=QID.'}},foreign={{'Ğ§'},{'şVNCJDÁK=@CNÔC26W=QIJ~.'}},
}function f.traitLines(a)local A={}for z,p in ipairs({'lame','scar','lungs','deaf','shell','record','foreign'})do
if a.traits and a.traits[p]then A[#A+1]={u(bD[p][1]),u(bD[p][2])}end
end
return A
end
function f.trustGain(a,n)if a.traits and((a.traits.deaf and not X.hasItem(16))or(a.traits.foreign and(a.weeksExp or 0)<26))then return E(1,Z(n*0.6))end
return n
end
local function R(e)return k.S(b.hero)==e end
local function U(a,n)if a.cash<n then b.err=d('ùCPz@Í:WéÓ')..b.dollars(n);return false end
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
local ak={{{'ş'}}}local aO={letter={t={'÷ìJdJÄT'},{x={'Ğ Jd~øVç+ÿFÔWòJÄÕ:Wç+÷BæîB{c}sqøÊz]j js@ÍäÉïÏHĞ‘BLQQFÓLÄI].'},o={{{'÷ÑŠÖåA'}}},aim={'şÊEîB{c}'},
start=function(c,e)c.cid=an(e,2)end,done=function(a,c)return R(c.cid)end},{x={'÷BTMdDoZR CEã~[ysNKM@ÕõÅTõHÀGÁ JÄÕFQäXEXMHûúøRWf àBfüFâ€”&TM y.'},
o={{{'öİI$30 â€”RÁFÆWÍEt'},function(a)a.cash=a.cash+30 end},{{'ÀGDåX'},function(a,c)M('Ğ¡Ğ°Ğ²Ğ²Ğ°','Savva',d(''),c.cid,62);a.hasRec=true;y(a,10);c.n=1 end},{{'ÀŞå]årw'},function(a,c)M('Ğ¡Ğ°Ğ²Ğ²Ğ°','Savva',d(''),c.cid,45);I.gainCraft(a,9,10);I.gainCraft(a,8,6);c.n=2 end}},
aim={'ÀGåÿÁsBwøB×+õ'},done=function(a,c)return b.elapsed-c.day>=60 end},{x={'ÀoEÄEæîB{c}H÷BzÃÈAq[TdJ^fFpÔwCNIDKAqBÑ„Ë^Hö yïCK@.'},o={{{'÷JOIÄ'},function(a,c)a.cash=a.cash+(c.n==1 and 70 or c.n==2 and 45 or 12);y(a,15)end}}}},
road={t={'ş*BsNO'},{x={'Ğ‘íVhS[~õBÖõKYó JHösNÉzAJFAÛA ZFBEÌÍEîB{c}s@IHùB*äNõW=QõWéÓ~di$25.'},
o=ak,aim={'÷å$25[J~BpÑ„NFYFLÈ+jJ~ã'},start=function(c,e)c.home=e;c.cid=an(e,1,function(m)return m.class>=2 end)end,done=function(a)return a.cash>=25 end},{x={'ş@AuJÈHöG RËÅoÁ&Î=[Ndè^BÊXYøFÉPz$20äJñ ÃHûĞ£=Iâ€”ÚÁüFâ€”&TM y.'},o={{{'úÊ$20WBXYø'},function(a,c)if not U(a,20)then return false end
ay(c.home,{clean=3,care=1,left=1,total=0});aa.refresh();N(c.home,20);a.energy=E(5,a.energy-20);c.n=1;y(a,10)bW(d('ıø'),'Ğ”ĞµÑ€ĞµĞ²Ğ½Ñ Ğ¿Ğ¾Ğ»ÑƒÑ‡Ğ¸Ğ»Ğ° Ñ‡Ğ¸ÑÑ‚ÑƒÑ Ğ²Ğ¾Ğ´Ñƒ.','The village has clean water now.')end},{{'Ğ‘NI@AAP'}}},
aim={'şuJdEîB{c}'},done=function(a,c)return R(c.cid)end},{x={'Ğ“î {c}HĞ¢JqÈ+yFÔwçFOÆÉ*qUÒHĞ—wIÉ]õFRiA~ÕØHĞœêÓDÊr YeFÓ]ÊoÁÒ& BL á.'},o=ak,aim={'÷İI^Áä~J~ÊUC=Q'},done=function(a,c)return X.lease~=nil and aq(a,c,4)end},
{x={'Ğ˜sNAoEÄHĞ‘íŞKÉoÊ@ÍFBoÊpJOHöO é+Ã+oÄe[ûĞœXYCJqõFT iÑÆQM()ü.'},
o={{{'ÀÊXY &'},function(a,c)M('Ğ—ĞµĞ¼Ğ»ÑĞº Ğ¢Ğ¸Ñ…Ğ¾Ğ½','Tikhon from home',d('oM&=Z'),c.cid,58);y(a,12)end},{{'ÀÎÊZ+$15'},function(a,c)if not U(a,15)then return false end;N(c.home,15);y(a,18)end}}}},
rebuild={t={'ÀYİIî'},{x={'ÀXVpÌø KçZHıXYøifÈFJ MFeõæhKYó Ñ„]Iâ€” RfHĞ›õAeõKÚMä~KpqsZ[y DSF]SFDİIêe.'},
o={{{'Ğ JIjMRtCEr'},function(a,c)a.energy=E(5,a.energy-25);N(c.home,8)end}},start=function(c,e)c.home=e;c.cid=e end,aim={'úJ~ÊwI3W=QA^ALOI×+ZsE4/10'},
done=function(a,c)local H=bq(c.home);return aq(a,c,3)or(H and H.cond>=4)end},{x={'ùBÿAuJÄIõHş@Í PKpYÓQFALKEoTHÀ~ZRCjXMAALïÏÄIRË.'},
o={{{'ıXYøiAÔ× hB($15&×)'},function(a,c)if not U(a,15)then return false end;ay(c.home,{clean=4,econ=6,left=1,total=0});aa.refresh();N(c.home,15)end},{{'Ğ‘ßOøB XC($15&×)'},function(a,c)if not U(a,15)then return false end;ay(c.home,{care=4,econ=6,left=1,total=0});aa.refresh();N(c.home,15)end},
{{'ùñe+h ($5&×)'},function(a,c)if not U(a,5)then return false end;ay(c.home,{safe=4,econ=6,left=1,total=0});aa.refresh();N(c.home,12);a.stress=P(a.stress+8,0,100)end}},aim={'ÀGåwILY'},done=function(a,c)return b.elapsed-c.day>=150 and R(c.home)end},
{x={'ùB ~áfIÛTHùCÛÚÿFBÛí ø@OZähÌÔ óZHöf VK J[ûĞ“îWEZ-ÆtHĞœiLrdBfü.'},
o={{{'÷àfSdA~VSdRJ'},function(a,c)N(c.home,35);a.hasRec=true end},{{'úTPÒ[PK×ÍEZ'},function(a)y(a,20)end}}}},own_way={t={'À-'},
{x={'öioÔÌ:&]MBK=FLZRfHöæUCQCuÑŠO:RæîC{c} DNBAéÿC ANKuÿõ QHĞ˜WéiÃAAXV.'},
o={{{'ÙLOIw'}}},aim={'şÊEîB{c}'},start=function(c,e)c.cid=an(e,1,function(m)return m.class>=2 or(m.now or 0)>0 end)end,done=function(a,c)return R(c.cid)end},{x={'ö QAeHùÆÉMzAÉ~YKÛH÷ìGDBöNBLTqzLç[ûĞ§ÍEñ? Ğ rwFÿF~JduÍK@F^AõF ~h êÓo?ü'},o={{{'Ğ rw[Sd DG'},function(a)I.gainCraft(a,7,14);I.gainCraft(a,11,10)end},
{{'öÿI($10 BPNM)'},function(a)if not U(a,10)then return false end
local L=a.traits.lame and 15 or a.traits.deaf and 16 or a.traits.lungs and 17 or 4
X.bag[L]=1
bW(d('Ğ'),'Ğ’Ğ°Ğ¼ ÑĞ´ĞµĞ»Ğ°Ğ»Ğ¸: '..X.def(L)[2]..'.','They made you: '..X.def(L)[3]..'.')
end},{{'Ğ›õ'},function(a,c)M('Ğ’ĞµÑ€Ğ° Ğ¸Ğ· Ğ°Ñ€Ñ‚ĞµĞ»Ğ¸','Vera of the workshop',d(''),c.cid,64);a.hasRec=true;y(a,10)end}},aim={'úJ~Ê12W=QIpõ+J~'},done=function(a,c)return aq(a,c,12)end},
{x={'ùBÌøCf ÜôV^Å@Izt]øPHĞ£WÍEBC=FAy&~oKpf ìFÆi]UC~UHûöfRÌHı?ü'},
o={{{'Ğ fTÊÁ tÓALñ'},function(a)local q=k.S(b.hero)or a.startCid;M('Ğ£Ñ‡ĞµĞ½Ğ¸Ğº ĞœĞ¸ÑˆĞºĞ°','Misha the pupil',d(' '),q,60);N(q,12);y(a,20)end},{{'şÊw Q'},function(a)y(a,10)end}}}},
debt={t={'úøVç+X'},{x={'úø Ü^ Ñ„Ë^õFõ ä$180sXHı=Sh Ğ›jIÉ+QVFyÅGDESUHûÀİIXÛGRW=QõFâ€”&TM yFâ€”ä&RËAØCLÃÒü.'},
o=ak,aim={'÷OåXsE$90 (ÛíûĞ‘ôü)'},start=function(c,e)c.cid=e end,done=function()return a2()<=90 end},{x={'Ğ›jIoÁ&ËHûÀXV]HĞ£qõHĞ•DILu jáIÜMeCBN[~ÖArYôäÉJPFÆÏoü.'},o={{{'úÖArYô (o&Ø)'},function(a,c)for z,aD in ipairs(b.EduLaw.loans)do if aD.kind=='family'then aD.principal,aD.accruedInt=0,0 end end
if b.rollHero(100)<=40 then b.EduLaw.openCase(c.cid,d('ÀG× J@à'),70,14,3);b.err=d('ùB×MCf ÜôV^ÅPÃHù]@&.')else b.err=d('şX jáHĞ§ÆE rYôFÔWCM.')end
end},{{'úTPdAPåTÅP^'},function(a)y(a,5);a.hasRec=true end}},aim={'ÙáIXÚeDõ'},done=function()return a2()<=0 end},{x={'Ğ›jIïÏ JÄÕHùBu*CLN ~ø[ûÙWCpTHùBTDBM@ZHú()ÚÁüHĞœM@çğòÔ.'},o={{{'÷JOIJÄÕ'},function(a,c)y(a,30);M('Ğ›Ğ°Ğ·Ğ°Ñ€ÑŒ','Lazar',d('+=Sh'),c.cid,60)end}}}},
comrade={t={'ÀÄEVoÿ'},{x={'öÚÛCÿíKÄHĞè+~M ÍEÚ=õõWñ[ûĞ•òF~ÖAËHÀñCÉïüHùByïCî {c}äAÌøFAZ.'},
o={{{'ú'}},{{'÷]MBŞt'},function(a,c)c.n=1;a.stress=P(a.stress+8,0,100)end}},start=function(c,e)c.cid=an(e,2)end,aim={'şÊEîB{c}'},done=function(a,c)return R(c.cid)end},
{x={'ĞwÚTMÚMyHşïI~áB@ÿp WBÃTäJRÁÚBEq+óQHĞ—BÁ õ+UdM&æÛjAĞèHÀÄr KÍEÉEBY.'},
o={{{'úÊÄEAJTÊJ'},function(a,c)M('ĞœĞ°Ñ€Ñ„Ğ°, Ğ²Ğ´Ğ¾Ğ²Ğ° ĞĞ½Ğ´Ñ€ĞµÑ','Martha, Andrew\'s widow',d('Á '),c.cid,58);y(a,12);c.n=2 end},{{'÷TPFÆyÚæGr'},function(a,c)M('ĞœĞ°Ñ€Ñ„Ğ°, Ğ²Ğ´Ğ¾Ğ²Ğ° ĞĞ½Ğ´Ñ€ĞµÑ','Martha, Andrew\'s widow',d('Á '),c.cid,48);a.stress=P(a.stress+6,0,100)end},
{{'úDåÄEA$15'},function(a,c)if not U(a,15)then return false end;M('ĞœĞ°Ñ€Ñ„Ğ°, Ğ²Ğ´Ğ¾Ğ²Ğ° ĞĞ½Ğ´Ñ€ĞµÑ','Martha, Andrew\'s widow',d('Á '),c.cid,52);y(a,6)end}},aim={'öNÏd e+O[~J~Ê8W=Q'},done=function(a,c)return aq(a,c,8)end},
{x={'ùñõRRNÔCÉŞÏÄIKÈHĞ£GÚT[TJq+AÌDãR Îõ ÌÕHĞœMÅUFÆè^ DÊrFÆDGKÜFAJqUFòòÔ&ÅLWBÜ.'},
o={{{'ùÄÊrRÁFÆLO'},function(a)a.traits.shell=nil;a.chronic=0;y(a,25)end},{{'ÀÎÊ~VMõ Ç$8'},function(a)if not U(a,8)then return false end;a.traits.shell=nil;y(a,22);a.hasRec=true end}}}},
shore={t={'Ğ‘'},{x={'Ğ—rWCTUÒFAKÑàEOHĞ‘øôæVhS[ûöÁFoÌHĞ¢NIÄIåËFCZWCUÒüHıyhBÔMBJÁKAwWñç.'},
o=ak,start=function(c,e)c.cid=an(e,2)end,aim={'÷İI^Áä~J~Ê4W=Q'},done=function(a,c)return X.lease~=nil and aq(a,c,4)end},{x={'Ğ‘øôÅoÁWVÜFÏÿõ&X:RæîC{c} DKqBûĞ§TüHùCJuJÌ! Ğ•ÁÚD^ApoXäÿKFÆ]zÏ.'},o={{{'ÀÊL~U'}},{{'ùCN=S'},function(a)a.stress=P(a.stress+5,0,100)end}},aim={'şÊEîB{c}'},done=function(a,c)return R(c.cid)end},
{x={'ûĞ§Tü DKqFédAG]HĞ¥óÅ=ÛU:RNÏIÁR è ^ALDå]ÍBWNe+A~áIW+DXVõHûöË èPHöiÁ&Sü.'},
o={{{'ö è:RİIXõä~DS'},function(a)a.cash=a.cash+65;y(a,10)end},{{'ıWNe[DXVdûĞ§Tü'},function(a,c)M('Ğ‘Ğ¾Ñ†Ğ¼Ğ°Ğ½ Ğ ÑĞ±Ğ¾Ğ¹','Pockmarked Boatswain',d('ã DXV+ûĞ§Tü'),c.cid,72);N(c.cid,25);a.cash=a.cash+20;y(a,20)end}}}},
will={t={'Ùáìdï'},{x={'úø&TM ÑÆAÜFÉLÔdXÎHĞ¢NIRf ÜõFÎSOCAzõH÷ìá+høç&ÏRËR Tô&Áã& Z[ûöiÿÁ SCFXY<+QV|dÎL>ü.'},o=ak,start=function(c,e)c.cid=e end,aim={'ÙJ~ÊËZ[10W=QID'},done=function(a,c)return aq(a,c,10)end},
{x={'şhøç+ÁKR+ŞYeHúøğX@äOàEÉLTUHûúWCLŞSHùEwE ãpLïÏ R*Ëü.'},
o={{{'À'},function(a,c)c.n=1;y(a,6)end},{{'ùÄÊÄ'},function(a,c)c.n=2 end},{{'ùCoYS'},function(a,c)c.n=3;a.stress=P(a.stress+10,0,100)end}},aim={'ÀGåÿÁsBwø'},done=function(a,c)return b.elapsed-c.day>=60 end},
{x={'ù~o& äŞÁ ñçHÙÿOCNÄMAB@IEyøHşZ YKîÚğßOøFBq yï[ûĞ¯RQ dÅGYeHĞ¢iNM<|>&ÏHÀGDHĞ¯WCQ ]ü.'},
o={{{'öİI$150äLO'},function(a)a.cash=a.cash+150;y(a,10)end},{{'úÊ@ApßOø'},function(a,c)ay(c.cid,{care=3,left=1,total=0});aa.refresh();N(c.cid,35);a.hasRec=true;y(a,22)end}}}},
canvas={t={'ı'},{x={'öWÄMA~õ XDVäYÏ TÏHĞ•Á jJ =Sh BXR $12FBNIVhİFÆpÄKæîC{c}RæÜe+AÜAN=W+jXTõ.'},
o={{{'Ğ£ Á ÿÁ '}}},start=function(c,e)c.cid=an(e,2,function(m)return m.class>=2 end)end,aim={'şÊEîB{c}'},done=function(a,c)return R(c.cid)end},{x={'Ğ¥íÜeWCMB@AJHúp=ÛzAÿ[jTWBLUFtESQdoVOd^AË TÏFÓB$30.'},o={{{'ÀÄÊLU'},function(a,c)a.cash=a.cash+28;a.energy=E(5,a.energy-20);N(c.cid,8);c.n=1 end},
{{'Ğ£åU+oVP'},function(a,c)I.gainCraft(a,13,15);a.hasRec=true;c.n=2;y(a,8)end},{{'öÕåTÏ Ç$30'},function(a,c)if not U(a,30)then return false end;c.n=3;y(a,18)end}},
aim={'ÀGåLYBAÉGåçD'},done=function(a,c)return b.elapsed-c.day>=150 end},{x={'öJdTpoBËFL GHöi~òsïFL~QAALÌFÆßCÉJqUF*EòÑH÷XÈ++oM QVí ÃU.'},o={{{'ÀGÊõ'},function(a)a.cash=a.cash+120;N(k.S(b.hero)or a.startCid,20);y(a,10)end},
{{'ÀVwå te+ßOø'},function(a)N(k.S(b.hero)or a.startCid,35);y(a,28)end}}}},exile={t={'Ğ§éCİOø'},{x={'Ğ—BYÏ DPõRiL^ArYôäéõæJOøHÀEİOøËWéÓJÄPdÅoDqHú qUFÓOsNK~á.'},o={{{'Ğ fÄPÒ'}},{{'Ğ fÄPÒ& R ÍEO'},function(a)y(a,6)end}},start=function(c,e)c.cid=e end,
aim={'úJ~Ê12W=QIÖWVsQR&'},done=function(a,c)return aq(a,c,12)end},{x={'ÀoD ~ê^ÅGHûùfÅGÒK]PPFÆiJTÄHĞ¢àBZHĞWBUBŞK]PPFLrWUHĞ¢àBÜôUwI]Vrü.'},o={{{'ÀÄÊJ'},function(a,c)c.n=1;N(c.cid,25);a.traits.record=nil;I.gainCraft(a,15,8)end},
{{'ÀYÄÊJTO'},function(a,c)c.n=2;a.traits.record=nil;a.cash=a.cash+25;a.mood=E(0,a.mood-25)end},{{'Ğœ'},function(a,c)c.n=3;a.stress=P(a.stress+8,0,100)end}},aim={'ÀGåwIÿÁÚY'},done=function(a,c)return b.elapsed-c.day>=150 end},
{x={'öÅİOøRioòEoÔHıOBjáìFp+DKHû÷SwFâ€”æVhKoDHâ€” úPdßCÉ]HùEioYSHĞ¢KÖRf&Õeü.'},
o={{{'úDPÒ[NIÑÆZ'},function(a,c)a.traits.foreign,a.traits.record=nil,nil;a.home=c.cid;M('ĞŸÑ€Ğ¸ÑÑ‚Ğ°Ğ² Ğ“Ğ°Ğ½Ñ','Officer Hans',d('Jz P'),c.cid,60);y(a,22)end},{{'ÀGåsZ'},function(a)a.traits.record=nil;a.cash=a.cash+40;y(a,10)end}}}},
land={t={'Ğ—'},{x={'Ğ‘ôÅoMğ&æNZ[$140F]CLCÁK hVHı*B~oKìFÆSMHş=æVh^[ûĞ—rõWCŞØõHùB+Dİü.'},
o=ak,start=function(c,e)c.home=e;c.cid=an(e,1,function(m)return m.class>=2 end)end,aim={'÷OåXsE$70 (ÛíûĞ‘ôü)'},done=function()return a2()<=70 end},{x={'ÀoM QVR D&LHĞ§NÖÚCLÁK*FAy jPKJH÷Î=ADK jhBAXP[wòDSCÔFDKë'},o={{{'ÀGÊLÎ B$60'},function(a,c)a.cash=a.cash+60;c.n=1;N(c.home,-8)end},
{{'÷uJIÎ=+AhVPÒRt'},function(a,c)c.n=2;a.energy=E(5,a.energy-15);N(c.home,20);a.cash=a.cash+25 end},{{'ú'},function(a,c)c.n=3;y(a,6)end}},aim={'ÙáIXÚeDõ'},done=function()return a2()<=0 end},
{x={'Ğ‘&æNZR&êÌHöwe+ ròÔQ KCGÈ+FÆAA=HùBCDKÎ=ç+MT[ûĞ @WS?ü'},
o={{{'Ğ£'},function(a,c)M('Ğ¡Ğ°ÑˆĞºĞ° Ñ Ğ¼ĞµĞ¶Ğ¸','Sasha from next door',d(' '),c.home,60);I.gainCraft(a,8,10);y(a,22)end},{{'úáIQI&Î='},function(a,c)ay(c.home,{econ=8,care=1,left=1,total=0});aa.refresh();N(c.home,30);a.hasRec=true end}}}},
legacy={t={'Ğ˜WBï'},{x={'ö ÿCDXBÁ ÜMÎITğ[ñçFJÁTFUJI UÕHùBN×+DJOøCqCdAY GOFMCDHÀêFUJIMFàBiÁÅGXSë'},
o={{{'ÙÄÊNÔ+@'},function(a)y(a,8)end},{{'Ğ£JIUJIuJe'},function(a,c)c.n=1 end}},start=function(c,e)c.cid=e end,aim={'öDÊpe[~J~Ê10W=Q'},done=function(a,c)return aq(a,c,10)end},
{x={'ùBÌøCf ÜôV^ DoHûúÓÌøHĞ˜ÚYTHĞ¯Rr GSQõsX@ ÜMÒFÁ&uJd~PüHú GUÒR TÉA~oKW.'},
o={{{'ö '},function(a)a.cash=a.cash+22 end},{{'ÀŞåJTÊEŞZ'},function(a)y(a,16);a.hasRec=true end}},aim={'ÀGåLYB×+õ'},done=function(a,c)return b.elapsed-c.day>=150 end},
{x={'Ğ¢ÌípïALQHĞœDN&JqUFTCRÖÊpV[èFqC^AuHĞœtBPKpq.'},
o={{{'ú '},function(a,c)N(c.cid,12);y(a,25)end},{{'Ğ¢ßE×Á'},function(a)y(a,14);I.gainCraft(a,16,6)end},{{'úDåDÃõ'},function(a)y(a,18)end}}}},second={t={'ö*+J'},
{x={'ö*BjáÄIBeHö TÉ$11äJTHùJQITMWBŞÿO[ûÀNÔ+wø èzÁüHĞ“oF ~hR&QFéCÁKNÖs*.'},
o={{{'ıÏIräLAÄÊJ~'}}},start=function(c,e)c.cid=e end,aim={'úJ~Ê4W=Q'},done=function(a,c)return aq(a,c,4)end},{x={'Ğ“oBoÁWñõ&EÁZHûÀXK=QõFLI$30HĞ¢iC]F Z ÉÿÁ üHúWC~oKæÛj.'},o={{{'öİIÁãä$30'},function(a,c)a.cash=a.cash+30;c.n=1
if b.rollHero(100)<=40 then b.EduLaw.openCase(c.cid,d('Ğ¥JOCJ@à'),60,21,3);b.err=d('Ğ§NÖsBdoò uZHù]@&.')end
end},{{'ú'},function(a)a.stress=P(a.stress+10,0,100)end},{{'ÀÊÍE&CpJ~'},function(a,c)local q=M('Ğ“Ñ€Ğ¸ÑˆĞ° Ğ¡Ğ¸Ğ¿Ğ»Ñ‹Ğ¹','Hoarse Gregory',d('J~zte'),c.cid,70);q.role=d('J~zte');a.energy=E(5,a.energy-15);c.n=2 end}},
aim={'ùJI26W=QIteED'},done=function(a)return(a.weeksExp or 0)>=26 end},{x={'ö JCqRMAVõğHöW+FrwEADHĞ“JÑ„iEGCßCUHĞ§óVOsCÉLæXV[WÍEÑÆuÈRhO.'},o={{{'÷êåäÔApÌø'},function(a,c)a.traits.record=nil;y(a,c.n==2 and 30 or 20);a.hasRec=true end}}}},
house={t={'şZs×õGe+Áç'},{x={'Ğ¢ÁÕRWCQAAJHúpÜ^BqsZ[áBŞÄÛF MCJDÁKNÁjFÎ=ADKDçFET+iysÜS.'},
o=ak,start=function(c,e)c.home=e;c.cid=e end,aim={'ÀñOIZsE4/10 (ĞœtEâ†’ Ğ–^Á)'},done=function(a,c)local H=bq(c.home);return not H or H.cond>=4 end},{x={'ÀYÚVøWfItíÅÄËHĞ¢Áíõ INÄMfI r-FLÄôÈ Ye+×HĞqsÁKBO $35HùByïì tIuJÈ+w.'},o={{{'ÀGÊÄ'},function(a)a.cash=a.cash+35 end},
{{'ùÄÊEw'},function(a,c)c.n=1;y(a,8)end}},aim={'şVtAZsE8/10'},done=function(a,c)local H=bq(c.home);return not H or H.cond>=8 end},{x={'şZ DKFãpUİÒHùBáøCDoRs*ZÅMÆNKR ÃTHúæVhSFÆLMWB* UFAŞKLUI MCİIÏ.'},o={{{'ÀÜåO'},function(a,c)y(a,25);if c.n==1 then M('Ğ“Ğ¾ÑĞ¿Ğ¾Ğ´Ğ¸Ğ½ Ğ.','Mr N.',d('ÃR+Áç'),c.home,75);a.cash=a.cash+60 else M('Ğ“Ğ¾ÑĞ¿Ğ¾Ğ´Ğ¸Ğ½ Ğ.','Mr N.',d('ÃR+Áç'),c.home,45)end end}}}},
stranger={t={'Ğ§ '},{x={'öiNòJOø& YO ZHĞ—wI]C*qõdA]CXPHĞ¥íeAjÄMBqC& FALJİIÁWCP^EV.'},
o=ak,start=function(c,e)c.cid=e end,aim={'÷İI^Áä]AJ~'},done=function(a)return X.lease~=nil and b.Jobs and b.Jobs.current~=nil end},{x={'ùBáCiMAGÏõ èHĞ–@ÿp èÁZ&SzQñIAÉêzÎSP[ÃAGPHöiòõ wøWj.'},o={{{'úÊ$10äLTPFCeÍ'},function(a,c)if not U(a,10)then return false end;M('ĞœĞ°Ñ€Ğ¸Ñ Ñ Ñ€Ñ‹Ğ½ĞºĞ°','Maria from the market',d(''),c.cid,66);y(a,12)end},
{{'ÀTÊ*'},function(a,c)M('ĞœĞ°Ñ€Ğ¸Ñ Ñ Ñ€Ñ‹Ğ½ĞºĞ°','Maria from the market',d(''),c.cid,35)end},{{'À '},function(a)a.mood=E(0,a.mood-10)end}},aim={'úJ~Ê26W=Q'},done=function(a)return(a.weeksExp or 0)>=26 end},
{x={'Ğ§óVOÅGÁR Ñ„Ë^õRFÖ çFAŞÏÅfLHĞ—Bïõ&Î=íŞ^F~h+fFÉjU ø@ìHöi~U^AAßELZÚÌFÆ~U^AÉ.'},
o={{{'ú'},function(a)a.traits.foreign=nil;y(a,25)end}}}},sibling={t={'÷'},{x={'öf JQAEJÈ hJFàBqğErHúKÁ ÜMfILVp~áA QOøHÀoõç+ JOÒRæîC{c}.'},o=ak,start=function(c,e)c.cid=an(e,2);c.cid2=an(c.cid,3)end,aim={'şÊEq[{c}'},done=function(a,c)return R(c.cid)end},
{x={'Ğqo TzXV:RØÊÉLê@HùBDXCWÍEÜ++ADíQsELXT.'},o={{{'ş $10'},function(a,c)if not U(a,10)then return false end;c.cid=c.cid2 end},
{{'Ğ uJIrsQBB@'},function(a,c)a.energy=E(5,a.energy-35);I.gainCraft(a,11,4);c.cid=c.cid2 end},{{'Ğ fTÊE~áÕ'},function(a,c)c.cid=c.cid2
if(a.stats[5]or 5)<6 then a.stress=P(a.stress+12,0,100);b.err=d('ú XMsXHÀ~ZRÁ C~á TÑ„.')end
end}},aim={'Ğw t[î {c}'},done=function(a,c)return R(c.cid)end},{x={'şïI~áB@ÿpRAGHöiXBLTMA~áÕHúpB ZPFXErQBÿTAAÔwBhõÚVÏ QOø.'},o={{{'úDPdZ&W'},function(a,c)M('Ğ¡ĞµÑÑ‚Ñ€Ğ° ĞĞ¸Ğ½Ğ°','Sister Nina',d('qBtJ'),c.cid,90);y(a,35)
a.noKin=nil;a.home=c.cid;X.syncHousing()b.err=d('Ğ£&titIZPBRf[^ÁR ÑZæîCNIwPeë')end},{{'ÀÄÊÃsÃ'},function(a,c)M('Ğ¡ĞµÑÑ‚Ñ€Ğ° ĞĞ¸Ğ½Ğ°','Sister Nina',d('qBtJ'),c.cid,85);y(a,25);a.cash=a.cash+25 end}}}},
}local function aH(B)local c=f.s or{}local m=k.Cities()[c.cid or 0]return(u(B):gsub('{c}',m and k.title(m)or'?'):gsub('{n}',tostring(c.n or'')):gsub('<([^<>|]*)|([^<>|]*)>',b.person and b.person.sex==2 and'%2'or'%1'))end
function f.def()return f.s and aO[f.s.id]end
function f.chapter()local w=f.def();return w and w[f.s.ch]end
function f.whyTown(e,aj)local A=''for z,v in ipairs(f.mods)do
if v.cid==e and(v[aj]or 0)~=0 then
A=A..(v[aj]<0 and d(' Ğ“î ÿÁWCJ^dK=.')or d(' ÀZàEAFÆQMAÔ.'))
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
b.log(u(f.def().t),d('Ğ˜Dhdjy@.'))
end
return true
end)end
function f.aimText()local c,q=f.s,f.chapter()if not c or not q then return nil end
if c.ended then return d('Ğ˜Dhdjy@.')end
if c.pend then return d('Ğ–ÁKqÍEèO')end
return aH(q.aim)
end
local function cv()local n=0;for z,q in ipairs(ag.contacts)do if(q.trust or 0)>=55 then n=n+1 end end;return n end
local aY={{{'÷ '},{' *r&ÜOF8/10'},function()local G=0;for z,j in ipairs(X.allProps())do G=E(G,j[2].cond)end;return G,8 end},
{{'$2000  '},{''},function(a)return E(0,a.cash),2000 end},{{'şZ OïSU'},{'uJVOC4  4'},function(a)return a.edu or 1,4 end},{{'ĞœDN&×ÍEQ'},{'õCrwE75/100'},function(a)local G=0;for z,B in pairs(a.crafts or{})do G=E(G,B)end;return G,75 end},
{{'ĞœÑæ*Ø'},{'L=åpÔJ'},function()return b.Politics and b.Politics.mayorCid>0 and 1 or 0,1 end},{{'ÀİNEÃ'},{'VNCK55'},function()return cv(),5 end},
{{'Ğ£ '},{'LÊ 12ÚQO'},function()return#ag.visitedCityIds(),12 end},{{'Ğ—'},{'×ÁsQE rdøË'},function()local G=0;for z,ah in ipairs(b.Biz and b.Biz.firms or{})do if not ah.illegal then G=E(G,ah.level or 1)end end;return G,3 end},
{{'Ğ—X~CÃç'},{'10 ÃÈsQWBAÖ'},function()return b.Hands and b.Hands.three or 0,10 end},{{'Ğ¢ÒB*'},{'5000 R èäÔÖØ'},function()return b.Runs and b.Runs.km or 0,5000 end},
}f.GOALS=aY
function f.goalTitle()local ai=aY[f.goal];return ai and u(ai[1])or nil end
function f.goalProgress(r)local ai=aY[r or f.goal];if not ai then return 0,1 end;return ai[3](b.person)end
local function cd(a,ab)if f.goal==0 or f.goalDone then return end
local i,G=f.goalProgress()if i>=G then
f.goalDone=true
y(a,25)local bQ=d('Ğ¦QIAÜÏì[')..f.goalTitle()..'!'b.log(d('Ğ¦'),bQ)if ab then ab.stopReason=bQ end
end
end
function f.epitaphLine()
local A={}if f.goal>0 then A[#A+1]=d('Ğ¦ û')..f.goalTitle()..(f.goalDone and d('üsÜÏì')or d('ü ÜMfI'))end
if f.s and f.s.ended then A[#A+1]=d(' û')..u(f.def().t)..d('üsêSBEyø')end
return#A>0 and(table.concat(A,', ')..'.')or nil
end
local function bL(e)local J=b.Jobs and b.Jobs.current;return J and J.cid==e and J or nil end
local function aK(e,n)for z,q in ipairs(ag.contacts)do if q.cid==e then q.trust=P((q.trust or 20)+n,0,100)end end end
local bA={{'À'}}O={epidemic={weeks=5,care=-2,econ=-4,ill=25,t={'Ğ­'},x={'öæîC{c}ğXõKøQAZËHĞ‘ßOøBNL@Fpï Û×RÄKjçHĞ“VhİFÑÆpwø.'},
e={'Ğ Ä jXUI]eEÔHÀZàõKÜFyÚ á+AD+î.'},o={{{'Ğ‘NÒ[jDÄITDZ ($6)'},function(a)if not U(a,6)then return false end;a.meds=(a.meds or 0)+1 end},
{{'ÀZàÊğßOøC(25&^)'},function(a,l)if a.energy<30 then b.err=d('ùCPz^.');return false end;a.energy=a.energy-25;I.gainCraft(a,12,6);aK(l.cid,8);N(l.cid,10);if b.rollHero(100)<=30 then a.illness=E(a.illness or 0,1)end end},
{{'Ğ–åT ^'}}}},harvest={weeks=8,land=true,food=1,t={'ù'},x={'ö DJÉGHĞ¥s*z TğjÈsÁFsN èK~.'},
e={'Ğ•Bp$1Rs@I*FŞR ÛTRÚhBJB*ë'},o={{{'ÙDÄ[3ÅíB$6'},function(a)if not U(a,6)then return false end;a.rations=(a.rations or 0)+3 end},{{'ÀNUNU'}}}},
strike={weeks=2,econ=-8,job=true,t={'ÙDVT'},x={'Ğ ñCîB{c}RòpÿHĞ¢èõKoçHöAÎéøiDKR*KA~İFÕBLÁCÔ.'},
e={'öh jLKAÎ=FAó.'},o={{{'Ğ‘DVÊtC(=QdÖs@Í)'},function(a,l)local J=bL(l.cid);aK(l.cid,10)if J then J.shiftsDone=0;if b.rollHero(100)<=60 and(J.raises or 0)<3 then J.basePay=(J.basePay or J.weeklyPay)+3;J.raises=(J.raises or 0)+1;J.weeklyPay=b.Jobs.effectivePay(a,J.basePay,J.craftId);b.err=d('Ğ¥ : +$3  õ.')else b.err=d('Ğ¥óWCD^.')end end
end},{{'Ğ    (+$8)'},function(a,l)a.cash=a.cash+8;a.energy=E(0,a.energy-15);aK(l.cid,-12)end},{{'÷TPdßÈ'},function(a)a.stress=P((a.stress or 0)+6,0,100)end}}},building={weeks=10,econ=14,t={'Ğ‘ßdDGT'},
x={'öæîC{c}WMADGS[ÏKQFÖKçFïVÿ jÄqzÚ.'},e={'öT+ßFPKë'},
o={{{'À    (+$9, 25 )'},function(a)if a.energy<30 then b.err=d('ùCPz^.');return false end;a.energy=a.energy-25;a.cash=a.cash+9;I.gainCraft(a,4,3)end},{{'Ğ£'}}}},
fair={weeks=1,econ=4,biz=1.3,price=0.85,t={'Ğ¯'},x={'öæî {c}ÅoMBTHıÃQF=V+jFhVøioK]N.'},
e={'ù=Qõ ViFB×ÁsQEŞØÁKßë'},o={{{'ÀàİIKA($4)'},function(a,l)if not U(a,4)then return false end;y(a,18);aK(l.cid,3)end},
{{'ö    (+$7, 18 )'},function(a)if a.energy<22 then b.err=d('ùCPz^.');return false end;a.energy=a.energy-18;a.cash=a.cash+7;I.gainCraft(a,9,3)end},{{'À '}}}},
flood={weeks=6,clean=-3,econ=-6,t={'À'},x={'öYBLfIBeHö OO qMæîB{c}ÅÛqõKÛAAjh.'},e={'öYB]FXUIKÿë'},
o={{{'ùÎåAÅwZ (22&^)'},function(a,l)if a.energy<26 then b.err=d('ùCPz^.');return false end;a.energy=a.energy-22;aK(l.cid,8);N(l.cid,12);l.left=E(1,l.left-3)end},{{'÷fÊ×Aÿ'}}}},
crisis={weeks=20,land=true,econ=-14,t={'ı'},x={'Ğ‘ôAjáòïAp@FLZWB=QõHĞ“UiKYGFÓğ ÃBDKñN=.'},
e={'ÀE+DJÉ@CqT+AOCMVôFoNÓpİIwø.'},o={bA}},boom={weeks=16,land=true,econ=10,t={'Ğ¥*Cr@'},x={'ÙYiL^AjTWBYRNÁHşChio]õ[DMEÍë'},
e={'ÀEDJÉßCJ~iAÔCMVôë'},o={bA}},war={weeks=44,land=true,econ=-8,food=1,t={'ö'},x={'Ğ£G  èŞ*WBÿAîB{c}RtEAjVh^ GÈ+XÎHĞ“JOøÅNòpJUHúN=ABßõRDG^ÄIJFr ysàVh^.'},
e={'Ğ•B*FJ~i@HĞœéóä@ÿóÅoqõHıÆL=SFDôzÓNÖ eEwø.'},o={{{'Ğ–ÊLtç'},function(a)if I.age(a)<=50 and not(b.Politics and b.Politics.mayorCid>0)then b.Scene.push('draft',{})end end},
{{'Ğ£AuGßør'},function(a)if I.age(a)>50 then b.err=d('öË&TM[û÷fF~øHĞ‘ÖRfü.')else b.Scene.push('draft',{})end end},{{'÷uJILApÑ„GK($5)'},function(a,l)if not U(a,5)then return false end;aK(l.cid,6);N(l.cid,6)end}}},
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
if az(l,k.S(b.hero))then b.log(d('÷'),u(O[l.k].t)..d(':RÁÚj.'))end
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
if C.foreign and a.home==e then
for L,m in ipairs(k.Cities())do if not m.ghost and m.country~=k.Cities()[e].country then a.home=L;break end end
end
if b.Past then b.Past.compose(a,e,C.id)end
if C.go then C.go(a,e)end
if b.Past and b.Past.noDad(C.id)then a.noDad=true end
X.syncHousing()if#f.mods>0 then aa.refresh()end
local bd=I.age(a)local cO=({plain=1,lame=1,face=1,deaf=1,lungs=1,debt=1})[C.id]and a.startCid==a.home
if cO then b.Jobs.begin(a,e,(bd<20 and 45 or bd<25 and 70 or bd<62 and 90 or 45)-(C.id~='plain'and 25 or 0))end
if not b.noStory then f.start(C.story,e)end
end
local function cm()b.header(d('÷'))b.text(16,66,d('÷ ÍE]ÁdÑB? öNSCDGÕ.'),448,18)local i,G=b.pager(662,#ar,7)for p=i,G do
local C=ar[p]local h=96+(p-i)*80
local bT=(b.originPick or 1)==p
b.card(8,h,464,74,function()b.originPick=p end)if bT then b.box(11,h+3,458,68);b.box(12,h+4,456,66)end
b.bold(20,h+10,(bT and'â— 'or'')..u(C.t),440,21)b.text(20,h+42,u(C.d),440,17)end
b.btn(8,722,148,66,d('ù'),b.back)
b.btn(164,722,308,66,d('ù '),function()F.mods.ui_shell.startLife()end)end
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
b.btn(8,h+10,464,54,d('úêåDhõ'),function()c.off=true;f.pending=false;b.screen=k.S(b.hero)and'place'or'map'end)
elseif c.ch==1 then
b.btn(8,h+10,464,54,d('Ğ–åÖ&õU'),function()c.off=true;f.pending=false;c.pend=false;b.screen=k.S(b.hero)and'place'or'map'end)end
end
local function ck()local a=b.person
local c,q=f.s,f.chapter()
b.header(d('Ğ˜DhdAøQ'),f.originTitle())local h=76
if c and q then
b.bold(16,h,u(f.def().t),448,22)h=b.wrap(aH(q.x),h+32,444,23,7)+6
if not c.pend then
b.line(14,h,466,h)h=b.wrap(d('÷: ')..f.aimText(),h+8,444,26)+8
end
if c.off then
b.btn(8,h,464,56,d('öNÏd Dh'),function()c.off=false;if c.pend then f.pending=true;b.screen='story'end end)h=h+64
elseif not c.ended then
local bf=c.cid and not R(c.cid)and q.aim and u(q.aim):find('{c}',1,true)
if bf then
b.btn(8,h,228,56,d('ÀTÊpT'),function()b.sel=k.cityHex(c.cid);b.center=b.sel;b.layerKey=nil;b.screen='map'end)end
b.btn(bf and 244 or 8,h,bf and 228 or 464,56,d('úêåDhõ'),function()c.off=true end)
h=h+64
end
end
for z,bZ in ipairs(f.traitLines(a))do
if h<520 then
b.bold(16,h+4,bZ[1],448,19)h=b.wrap(bZ[2],h+30,444,22)+6
end
end
if f.goal>0 then
local i,G=f.goalProgress()b.bold(16,h+8,d('Ğ¦QIO[')..f.goalTitle()..(f.goalDone and d(' Â·sÜÏì')or''),448,20)
b.box(16,h+40,330,18)b.ink(18,h+42,Z(326*P(i/G,0,1)),14)b.text(354,h+38,b.num(Z(i))..' / '..b.num(G),110,18)h=h+68
end
b.btn(8,V(620,h+6),464,56,f.goal>0 and d('÷ ø')or d('öJIøQIO'),b.go('goals'))
b.bottom(b.go('deals'))end
local function cl()b.header(d('Ğ¦ '),d('Ğ•ÁRLKpL=+DJOø'))for r,ai in ipairs(aY)do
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
local i,G=f.goalProgress()at[#at+1]={d('Ğ¦: ')..f.goalTitle()..' Â· '..(f.goalDone and d('ÜÏì')or(b.num(Z(i))..' / '..b.num(G))),b.go('fate')}
else
at[#at+1]={d('Ğ¦QIAÉÔJ]'),b.go('goals')}end
for z,l in ipairs(s.here(k.S(b.hero)or 0))do
at[#at+1]={u(O[l.k].t)..d(': ÿÁ ')..l.left..d(' .'),function()b.err=u(O[l.k].e)end}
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
local bB={{'Ğ£@ORtO'},{'Ğ“ '},{'÷uYeCV'},{'ù '},{'ş*È+ÌDã'},{'ÀJÔ&Î='}}
local function bU()return u(bB[aT((k.C(b.hero)or 1)*13,5,#bB)])end
local b8={{{'{l}ä{k}&LKEJOø'},{'ıZÄd{n}s+NzÃ+ËHĞ£ T+D*È&×+Ã+A×A.'}},
{{'ÀYÄôsàVh EhV'},{'{l}ä{k}&O^ALÌÈWBNÓA×HĞœODiLMAÃAANMALÑ„Q.'}},
{{'ĞœÜ æîB{a} ~á'},{'÷G^A{n} UF@ ÖMAq:RÅNÔ+JWêOøiTMÄI.'}},{{'ùYOCpõ'},{'{k}:RYBÛFÓ{n}sN@IÜMÄIÖ QOøH÷uJõKYäL.'}},
{{'Ğ­=øRNÏf'},{'Ğ£ÁÈCæîB{a} ÄMAèO+JFB]ò{n} XYøäYeE~QOT.'}},{{'ÀNQÁKNÖæh'},{'Ğ›ÁøBLfIæîC{a}äQBæîC{b}HĞ“VhSFïRÁÚÿUÒR Ûy.'},1910,1960},
{{'Ğ EEEãJó'},{'{l}[NILY ]õKJFBÉNÖW=QõH÷ìoAÉïKAZWAÃZ.'},1922,1950},
{{'Ğ¢QhR TZ '},{'{l}:WBNÔ+LTRæîC{a}ÅoòE×ADFLTAAT.'},1950,1970},{{'÷OWæXV'},{'Ğ¯Õõ ñÕRQA]æîËA{a}ä{b}HĞDGZÅGKßCÉ×OIrWñõ.'},1957,1985},
{{'ĞœÈ&SõKDèCõ'},{'ö yhCîB{a}ÚD^AZõNHĞ‘MN uàM ÍFÓßEEu=.'},1965,1999},
{{'ĞœR Ye&U'},{'{l}ÚõzXi óNUHÀNÔÅÄZ OALŞ^A~OIGç.'},1995,2100},
{{'Ğ£G+Ö èhV'},{'{k}&uJzHĞ“VhKûeMeüFBKt ÑÆÔdLM.'}},{{'ù@EDGCe'},{'Ğ£ğNÍBLòYÕF~*+{n}RVHùBÉM jãğÖ õ.'}},
{{'Ğ‘@øiKNÖ {a}'},{'{k}:WBïCwLeHĞ–SQA~áòXÚWñÍäqKÅEñN=.'}},{{'Ğ›TDEŞï@'},{'öJAîB{a} KTQI×CDèHĞTAŞÒKÉÕÊÁ&J.'}},
{{'ÀêWBÛØ'},{'Ğ“î {b}:&hQE{n} ËG& NDõHĞ›õRQFD*Rw ~BAT.'}},{{'Ğ—'},{'{l}:WB{n} ÏiDMEreHÀUAîB{a}ÅGQAqiAuQÄ.'}},
{{'ùVdQÖ]d*'},{'Ğ˜@NiÏKÌOõR D*ÏæîB{b}HúÿõKB{n} UFJñCõÒ.'},1900,1975},}local b7={{{'ĞœOD ÁR ~DÕ'},{'{l}[oeWMA*HĞ—*Ô+Ãø ODBQBdÿ.'}},
{{'ÀË@KL^sEJ'},{'úéMAMàWBã]HÀoò{n}ÚJ×FBË jyÚNÌ.'}},{{'ĞœÑæîB{a} uÿzÑ„yì'},{'{m} uÿzÍE{n}-+YÚHĞ¢ÃiéCoÖÌFYiLíU.'}},
{{'ÀGïí J'},{'Ğ“î {a}:R TÉÉPz@Íä{n} DH{m}æVhSFÆDWÒ.'}},{{'Ğ¨XiLK@'},{'{l}:WBOAÔQ^AGCßHĞ£SQdŞÒKÿÁäQ.'}},
{{'÷L EÈ ø@'},{'úA~KÁõ ø@FÃCuYÏõHÀTAîB{a} ~KÔPÒ.'}},{{'öhiÖWêØeD'},{'Ğ“î {b}[L=^ ~FÆOs*H÷NO uÿM OIÁsßë'}},
{{'Ğ–@ÿÈR&VU'},{'Ğ“î {a}:RNÔC{n}&VUOøHùBNZ Cf=OA]òŞ+õzO.'},1900,1965},
{{'ùVdÑ„hBLÌø'},{'{l}[VøR×CßHĞ–ÌAîB{b}sVßÈ[DMEÓMT.'}},{{'÷ãJÿõKóVOV'},{'şdÑàEØ ZSz {n} ~QVHúQiéCŞÒKLÿOV.'}},
{{'Ùy Eó'},{'Ğ“î {a}[LCwİANBQdUHĞ¥h èUÃzÁLZ.'}},{{'÷Î=Au@ÄILË'},{'{l}ä{k}&VBJVoqõHÀÎiéCJò{n}ÅR çFÁKOÈ.'}},
{{'Ğ‘ - '},{'Ğ“î {b}[ø@Úò×HùGÅoÁ ÒR JFø@RNÏÌ.'}},{{'ÀËİOğÖ O'},{'Ğ“î {a}ÚD^ğGVàEOTHĞ§+yFèKZÄdNÖ {n} wø.'}},
}local aN={{{'ıÁ J DGD'},{'şNdLæîZ {a}[ÁWJğßCXÎVFr uBNOTHĞ–MuÚíU.'}},{{'Ğ§fWBÉK]j'},{'Ğ“î {a}ÚXYQWB{n} fVHĞœDN èzP BT.'}},
{{'Ğ B ßøZ'},{'Ğ WÁR ÿCuÃMeCßøHĞ–@BMB×ÁFáÕÅ=DKJVh.'}},{{'ÀoJ TMdD*r'},{'Ğ“î {b}[QdÑ„BMBŞê {n}W=QH÷* ÁäY^RÅGDë'}},
{{'Ğ¢BßCQÍ'},{'öÖòpÕRæî {a}FÉVÖÌ:RW+LQ^ÄI.'}},{{'şZÅN=Ïòeõ'},{'Ğ“î {b}[ó ÏWBYe+ÌøFŞÏÒWBÃH÷Î=AXKAõÒ.'}},
{{'À+MÚTjO'},{'÷æîB{a}RMÅøHúp]MB×JFõä{n}W^È&V.'}},{{'÷ËdÌ]&q'},{'Ğ“ò{n}sHĞ–O æîB{b}ÚOKßENÔ.'}},
{{'úA]Úr'},{'ÀDRQ {n} àF~hCDòptHĞ¢JBËÅoİFVøijÔ.'}},{{'ÀÄEE* U'},{'Ğ“î {a}[LMyRÃ^Åo]OC õHĞwKŞKN=Ê~U[ûşü.'}},
{{'Ğ£Jòáø'},{'Ğ“î {b}[óRQ G BU+AMHĞ˜ÿKáøEEÁ D@.'}},{{'ıKLzMVô'},{'ĞœQOøBîB{a} jÄMB~B PHĞ—Bwø {n}sõó +AAYeELØO.'}},
{{'÷L EËZ DG SQ'},{'ş×CDoVæîB{b}ÅoõKCEYRW=QõH÷f u BDEqøP.'}},{{'ş  '},{'Ğ¨Á {n} ÏHÀGÑ„wh uÑŠORÁRUGFTIuJ RğôÕ.'}},
{{'÷ÑŠQ&LWBL'},{'Ğ–SQIîB{a}&J^dB{n} fVHö*&L ~ØÁKØG.'}},{{'Ğ“Vhÿ+XYø'},{'ıXYø ~MWB×Şi{n}sFLíWÍEÉÔÏòMíR=G.'}},
{{'öhRNÏ QÁ'},{'ö jÄCTje[û÷ÓDMFË YAXüHĞ¥ó GÏ.'}},{{'Ğ¥XY^OWBMy'},{'Ğ“î {b}[XA]^ÄIÍE~áPHÀGME{n} ~U.'},1955,2100},
{{'Ğ“*[wøÅNr@'},{'Ğ—Á&VUõKÉLåWMDZFÉJIsXätI.'}},{{'Ğ“*[SCÜ'},{'öêp*F×êi@HĞ•òÉoÁKAÆAÃFêSwIJë'}},
}local bb={b8,{},b7,aN}local aL={{{'ùéiÃAJÃåÑ„y& HÀPBJ.'},{'ÀZñ[2 F14&^F$5'},120,14,{cash=5}},{{'ÀGMBá&uTHúqUÒWBXfHù=rWJØ.'},{'Ğ˜P[3 F10&^'},180,10,{cash=4,stress=-4},{'÷uíËBfWÛHĞ¥íÛMBAVMB@.'},{'÷uÕWC]ÌFPEuòwIî.'}},
{{'Ğ£SQIp@AÿUFZ JTÊEOÕHşGF r.'},{'ÀÎP[2 F6&^'},120,6,{craft={6,4},satiety=4}},{{'úË Áõ = BQç+ryH÷ìÃTFNÔ+Ñì.'},{'ùÃS[2 F12&^'},120,12,{satiety=25,trust=2}},
{{'Ğ›õSQç+P ÿzN×HĞ XIÖ&V.'},{'÷JIN×[3 F8&^'},180,8,{stress=-14,trust=3}},{{'Ğ =øAÏ@ QVÅNÄÊÄã ^øVHÀñNR@.'},{'ÀNÄP[3 F8&^F$4'},180,8,{cash=4,craft={15,3}}},
{{'ÀGØõ -Y KğXÖHÀñAÉ].'},{'ıåB$2'},30,0,{cash=-2,health=4},{'öÕ T  &æ×ÁFÓDMEÍë'},{'ú]RYHÀGØøBéCU.'}},
{{'Ğ˜ÿÅÁB çHÀ=ÿ&MÒ.'},{'÷J[2 F3&^'},120,3,{stress=-10,trust=2}},}local function bk(e)local aA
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
local q=bk(e)if q then q.trust=P((q.trust or 0)+x.trust,0,100);aF(q.name..d('[VNC')..(x.trust>0 and'+'or'')..x.trust)end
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
local bw=b.EduLaw and b.EduLaw.findNearestSchools and b.EduLaw.findNearestSchools(1)or{}if bw[1]then ag.record(bw[1].cid,'edu',d('úáKOïSz($')..bw[1].crs.fee..')',bX,true,bI)end
end
function o.buy()local e,m,a=k.S(b.hero),k.city(b.hero),b.person
if not e or not m or m.ghost then return false,d('Ğ—wIzçÎT.')end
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
local aW=(j[4]or 0)>0 and av(j[4])or(j[5]or 0)>0 and bm(j[5])or'?'if T=='E'then return u(p.t)..' Â· '..aW,u(p.e)..d(' ÀGSÒW=Q[')..j[6]..'.',(j[4]or 0)>0 and j[4]or nil end
return d('Ğ–: ')..u(p.t)..' Â· '..aW,d('ù QVWBtCï@:WÁÒRğÌC=QH')..u(p.e),j[4]elseif T=='J'then
return av(j[3])..' Â· $'..j[5]..d('/'),j[4]..d('HöÍEqT[')..j[6]..d(',   ~')..j[7]..d(' .'),j[3]
elseif T=='D'then
return av(j[3])..d(' NzJ~'),d('Ğ¦BDİFMVôCÖMApUïHĞ—BJ~+BCÉP.')elseif T=='M'then
local m=al[j[3]]local c=j[4]return d('ĞœÑ: ')..(m and aa.mayor(m)or'?'),av(j[3])..d('[VßioNÓ')..P(ao(c/10),1,9)..d('  10. ')..(c>=60 and d('÷tåÍEzÃe.')or c>=45 and d('ùBÔJRê@&L.')or d('Ğ“*ÉFÆGKÔV.'))
elseif T=='H'then
local a=b.person
if j[3]==1 then
return d('Ğ§ÆVhKEÑè'),a.name..', '..av(j[4])..d('[LNí')..j[5]..d('  100. ')..(j[5]>=55 and d('Ğ =ødÜ*ÓMS.')or d('Ğ =ødPzÄB=VßÈ.'))
end
return d('Ğ§QVFE~*æVhİ'),a.name..d('RÁ ÿCpDH')..av(j[4])..d('[ØõFÉLÁKòÑKQVR Ñá.')
end
return'?',''end
local a9={{'town',{'ùBÜV+wÏByUHùÆÉuNÏÒ.'},{cash=1}},{'town',{'ÀhMdTôFQñIÜMfI-ÆpÌøë'},{cash=-2}},
{'town',{'÷Î=íÔwBìQÕÅGV[ÄBÌOë'},{satiety=14,stress=-3}},{'town',{'öõWñIEhCÔò~HĞ£G R Y]VCÌø.'},{energy=-8}},
{'town',{'÷ìoWBÛCf JTMFTÅÛM õHùC~QÎIYS.'},{stress=-8}},{'town',{'ÀoòBÃàEAèEuÌHĞ‘EQVEAoİe.'},{stress=-5}},
{'town',{'ö ñN=AuÃMAABHöwI@IoMd~U.'},{stress=7}},{'town',{'ÀYïÏfIJ~Bpf[N@tAé+TÑ„.'},{cash=3,energy=-7}},
{'town',{'Ğ‘G+ÁÅGY^sEï+AÁFÆÔLO jØOë'},{stress=-6}},{'town',{'ùBáCLŞVMAFLZ ÿÁ&HıåjÌ.'},{satiety=8}},
{'town',{'Ğ£ÌÈ+TKJ &ËõÅwõHÀoÎIÊyU.'},{cash=-1,stress=-10}},{'town',{'ùwd~UHÀYGeD+OWCÔNS.'},{health=-4,satiety=-12}},
{'town',{'Ğ“MíuÿMB*ä@Hş@ABJ.'},{cash=-1,stress=-3}},{'city',{'ö XCÔìÿ^AOHĞ¥*FÆLD.'},{cash=-4,stress=6}},
{'city',{'Ù^ÄIÅNTä]òGÈ&& Ñ„yìZ.'},{stress=-9,energy=-4}},{'city',{'Ğ ØMAŞÈWZN MBAHĞ–M ì&ë'},{satiety=10}},
{'small',{'Ğ“î {c}[*BjB*HşOCDMEEJ.'},{stress=-4}},{'small',{'ÀMAÊTÕHÙP^AT.'},{energy=-9,rations=1}},
{'small',{'Ğ—ÁW áËADßFÆjòIVr.'},{stress=-9,energy=-5}},{'job',{'{w}:     . Ğ£   .'},{stress=-8}},
{'job',{'{w}: - ÑŠ      ûü.'},{satiety=-10,stress=3}},{'job',{'{w}:  ,    .'},{satiety=9,energy=-3}},
{'job',{'{w}:     ÿ .'},{cash=-2}},{'job',{'{w}:      . Ğ£    .'},{stress=-7}},
{'street',{'ùñe+D*ÅD^ÚUdAM^ õ.'},{health=2,energy=10}},{'street',{'ÀGê+XBÜ^ Z&Áã& Z.'},{rations=1}},
{'street',{'ÀY EŞÁ Ì@H÷RÿWCÜMÎ.'},{health=-4,stress=5}},{'home',{'ÀYÚVøWfItí yUËAA-ÆZ.'},{cash=4}},
{'home',{'ÀGBáHıMEñÓ TDõõFAÑÆLTM.'},{cash=-2,stress=-2}},{'home',{'ÀNtôVT[GÊNI ã]H÷Sdë'},{energy=9}},
{'friend',{'{f}   . À  .'},{stress=-9,trust=3}},{'friend',{'{f}    - . ı   .'},{stress=5,trust=-3}},
{'friend',{'{f}   : ûş ü.'},{satiety=8,trust=2}},{'friend ill',{'{f} Á       .'},{meds=1}},
{'firm',{'ÀNÔ+LÕPQIBEÕ^WCdAÁF]Dq.'},{cash=3,stress=-4}},{'firm',{'ı-Æ]ÄMWBÔwCÿÁ YÏğH÷&^ÓOÒ.'},{stress=4}},
{'mayor',{'ÀGSQAjòáøE JUHúóÅoÁÅGDEL*PÒ.'},{energy=-5,stress=2}},{'poor',{'Ğ‘ñOÚ~QWBD+QÁäjïÏRJO+.'},{satiety=15}},
{'rich',{'úÑŠ^dMO+GD@OHú@IMO+Añ@IsX.'},{cash=-6,stress=3}},{'rich',{'Àhe+MR ÌøEA~ásïINÔHÀoİ]dQñ.'},{stress=-5}},
{'winter old',{'Ğœ*WoVMWBDCøQ+wHĞ–MEES.'},{stress=-5}},{'winter town',{'ÀÎßÏÄIpHÀGêCøOòpÎrIswİ.'},{health=-3}},
{'spring town',{'Ğ›ÁÚÁFwIî DWBNÍäXM.'},{stress=-8}},{'summer',{'ıMÄIEr~Hú wBjFLZRNÏÛ.'},{stress=-10,energy=-4}},
{'autumn',{'ùJòoVHöCÑŠ=uÈFŞï@.'},{satiety=12}},{'road',{'ÀsQ^ äXMHĞ›&uw=O BY.'},{satiety=12,stress=-4}},
{'road',{'÷ÁòesEGHşMCòL-óZ.'},{health=-2,energy=-6}},{'road',{'Ğ£s*ADs&RèjÈA@ËHşu^A×Á.'},{stress=-6}},
{'prison',{'÷Î=ÅETNCÔ^  BPHÀGJòÑ„NdË.'},{stress=-6}},{'prison',{'ùBŞCWCŞUQ&ËXÁHĞ•EuéMAE~.'},{stress=-4}},
{'prison',{'ö TC]fIVøHöÛQøBÄMArğãZ.'},{satiety=-5,stress=-2}},{'prison',{'úõ^AYHĞœÄIêÁFEñN=F ã].'},{health=-2}},
{'prison',{'÷Î= JQ ìFÆrÚØ^AXÚMë'},{energy=-8}},{'prison',{'ùBD@C]ÄIjÃAèÍE^øHú&^Ò&EÁBp*V.'},{stress=4}},
{'prison',{'ÀVÅNwX^&äOÒHĞ¢àEwIÉLİ.'},{stress=-5}},{'prison',{'ö*+MUQR øä~J~MÚ@.'},{stress=-7}},
{'modern home',{'ösZC~õ^AhõRYHĞ§O J~M&ïGe.'},{stress=4}},{'modern home',{'Ğ›Ñ„KjD  UäUÁHÀ]Z^ÄICİG.'},{stress=-2,energy=-4}},
{'modern home',{'Ğ¥XY^ORõWñIQ -ÆLêCp.'},{energy=-5}},{'modern home',{'÷Î=Aï Õ^AOeHĞ“ËWMÄI&r.'},{stress=6}},
{'modern home winter',{'Ğ‘PèAQAìFÆãÓNMA~áR *.'},{stress=-4}},{'modern town',{'Ğu Á -LWÎH÷=õÿ+oÁÅDäÁ.'},{stress=-2}},
{'modern city',{'ö çÓLMfIÁTHıyø Ñ„^BMsÎñOR.'},{stress=-9}},{'modern city',{'÷UÑ„h M ÁRwI@HöYSQANÔC*MÄ.'},{stress=-3}},
{'tv home',{'öwILÑŠÖ&~Q P  YeEQJHıoMAÃe.'},{stress=-8,energy=-3}},{'tv home',{'ĞœDN O QhäjNMÒWBBÑ„^.'},{cash=-2,stress=-6}},
{'net town',{'ıZõNR yhCjÄHÀXfBCJVoM.'},{stress=-5}},{'net home',{'ÀoEÄEKoøBÅG+ENYHúÊÉDM.'},{stress=-3}},
{'old home',{'ÀI^FLíÉŞMAXd Ã.'},{stress=3}},{'old town',{'Ğ›IXñOíËBMBCwHĞœXñO&M.'},{stress=-5}},
{'prison',{'ÀoEÄEÖÚÄ[ûşNÄü.'},{stress=-9}},{'prison',{'Ğ—BD@RõWñIQHúJpLM.'},{energy=-4,stress=-4}},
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
b.header(bU(),d('öYKJR wø'))b.tabCount=nil
b.bold(16,166,aR(n),448,26)local h=210
if e then
h=b.wrap(d('ùBN×+LÎ[')..'Â«'..aZ(bH(n)[1])..'Â».',h,444,26)+10
h=b.wrap(d('öÏAVÜAJFJ~B ãÃFLSíAÒTRÒ]HúÑŠOCOÚ=+LÎieBoeK@.'),h,444,26)+16
b.btn(8,h,464,66,d('ıåZN B$1'),function()local Q,v=o.buy();b.err=not Q and v or nil;b.filter=1
end)h=h+80
else h=b.wrap(d('öÉîBzÉŞØõ.'),h,444,26)+10 end
if#o.issues>0 then
b.btn(8,h,464,58,d('ÀNSÊŞWZN'),function()o.view=o.issues[#o.issues].n;b.filter=1 end)end
b.bottom(bF)return
end
b.header(bU(),aR(K.n))b.tabs({d('Ğœ'),d('Ğ '),d('À'),d('ö')})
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
if K.done then b.text(16,h,d('öiéC~ÌÏÄ.'),448,18)elseif K.n~=n or not e then b.text(16,h,d('úÑŠOCDQ.'),448,18)
else
b.btn(8,h,464,58,u(Y[2]),function()local a=b.person
if a.energy<Y[4]+5 then b.err=d('ùCPz^.');return end
if(Y[5].cash or 0)<0 and a.cash<-Y[5].cash then b.err=d('ùCPz@Í.');return end
F.tx(function()
if not b.Week.spend(Y[3])then return false end
a.energy=a.energy-Y[4];K.done=true
local aQ=not Y[7]or S(100)<=60
local x=aQ and Y[5]or{cash=(Y[5].cash or 0)<0 and Y[5].cash or nil}local c=(Y[6]and u(aQ and Y[6]or Y[7])or d('÷.'))..be(a,x,e)
b.log(d('úÑŠ'),u(Y[1])..' '..c)b.err=c
end)end)end
elseif b.filter==2 and h<230 then b.wrap(d('÷f OÆÉÿzõ.'),h,444,26)end
local R
for r,t in ipairs(o.issues)do if t==K then R=r end end
if R>1 then b.btn(8,704,228,46,'â€¹ '..aR(o.issues[R-1].n),function()o.view=o.issues[R-1].n end)end
if R<#o.issues then b.btn(244,704,228,46,aR(o.issues[R+1].n)..' â€º',function()o.view=o.issues[R+1].n end)elseif K.n<n and e then b.btn(244,704,228,46,d('÷  â€º'),function()o.view=n end)end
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
q.trust=P((q.trust or 14)+B,0,100)return q.name..d('[VNC')..(B>0 and'+'or'')..B..'.'
end
end
end
g.ext.fame=function(z,B)local q=k.S(b.hero);if q and b.Politics then b.Politics.addFame(q,B);return d('Ğ˜teDI')..(B>0 and'+'or'')..B..'.'end end
g.ext.rec=function(a)a.hasRec=true;return d('Ğ•DIèZ@Øø.')end
function g.options(j)local w=g.defs[j.k]return type(w.o)=='function'and w.o(b.person,j.a)or w.o
end
function g.choose(r)local j,a=g.q[1],b.person
if not j or j.r then return false end
local C=g.options(j)[r]if not C then return false end
local x=C[2]
if type(x)=='table'and(x.cash or 0)<0 and a.cash<-x.cash then
b.err=d('ùCPz@Í:WéÓ')..b.dollars(-x.cash);return false
end
return F.tx(function()local a8=''if type(x)=='function'then
local ae=x(a,j.a)if ae==false then return false end
a8=type(ae)=='string'and ae or''elseif x then a8=g.fx(a,x,j.a)end
local w=g.defs[j.k]local a6=C[3]and g.say(C[3],j.a)or''if b.Odds then b.Odds.xp(1)end
j.r=a6..(a6~=''and a8~=''and'\n'or'')..a8
if j.r==''then j.r=d('Ğ¢äQM.')end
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
local ba={{1,1,'newyear',{'ù '}},{3,1,'thaw',{'À '}},{5,1,'labour',{'ş@IÃØ'}},
{6,24,'fires',{'ùñIÜG'}},{9,28,'fair',{'Ğ¯ '}},{11,8,'memory',{'ş@IËİ'}}}g.add({newyear={t={'ù '},x={'Ğ“î {c}WCMsEJUHùBÿAÁíğÈ øF TàEãpzGZ.'},
more={{'Ğ§fWBJCŞ^Ao]øÊJHùÆÉ×J^.'},{'÷Í Á GÓÚeFÆÍEjTM.'},{'şUAjMATOÕiEwÈHöGCêë'}},
o={{{'ùáIDXäLÊÎ=+Ç$6'},{cash=-6,satiety=25,mood=14,stress=-12,trust=6},{'÷WCP^FQApÿTHĞ ÄI u=.'}},
{{'öDUåEALtASà'},{stress=-14,mood=5},{'öijÄMAAÿF~hCMÄHöEUè.'}},{{'ùôİdJeåLØç'},{cash=7,energy=-18,mood=4},{'şqøÊtIïFqøÊtIõã ZLì.'}}}},
thaw={t={'À '},x={'ùBDCKXZ@Ïõ HĞ‘ÌihFÍ ãáF×CéCLİFÆ^ë'},
more={{'Ğ§QEÔELêWBÑJHĞ“VhİFe.'},{'Ğ›ÁWBèCwÏ&ÅÈ ZFACjoMAûJü.'}},
o={{{'öÖIpDX BLË'},function(a,i)local Q=S(10)<=(a.stats[1]+a.stats[5]+1)/2
return g.fx(a,Q and{cash=9,mood=12,energy=-14,fame=3}or{health=-4,mood=4,energy=-14},i)..(Q and d(' ÷LAq! úAQçFAi KCŞM.')or d(' şELWCP^EÛOHĞ—PECQ.'))end},
{{'Ğ•DIÌÈFLíØõ'},{satiety=40,mood=8},{'ùB=ZR&^ÄIEÁì.'}},{{'ÀZSÒ& rF r&h^Ä'},{trust=10,stress=-8},{'ö ÑK@IŞÒKŞÿOdNÔHöiQ.'}}}},
labour={t={'ş@IÃØ'},x={'ù ÌøWPÏòL~eFht èUÃzYóäKCHÙYäDNçCjá:&ÍYdOÆÉJ~UFGCT.'},
more={{'÷ìá+Jñ+JTqUFT yAu^ÄIÎw@HĞ ôCÍEÉ.'},{'Ğ—]@ÎøÅNM ÌøFAXypjB HĞ¢ËäQ.'}},
o={{{'Ğ˜AÅNZ '},{fame=6,mood=8,energy=-8},{'öf& Ñ„~àJÑ„HöihÏÌ.'}},{{'ÀÎå&Î=AN'},{trust=8,energy=-12,mood=8,craft={8,2}},{'şwİIÌHöÏTğz@.'}},
{{'ÀGÊwIJO'},{energy=25,stress=-8},{'Ğ›FÆêÓQÊ tIÃØ.'}}}},fires={t={'ùñIÜG'},x={'÷Ëd*TWñHĞ—BîZ {c} jòÜáFAAAUK@çFDoAShõÒFÆoòBJq.'},
more={{'Ğ“VhİFÆ]ÁKøUãÅLGOTFJàPUHùYKuÓJ.'},{'ùRY+ôFAXÎB àENÍBTÒR.'}},
o={{{'ÀáÏINÖ ÜÁ'},{mood=16,stress=-10,trust=5,energy=-6},{'ÀYBj^fFÓiUQAJ×.'}},{{'÷uJIøQÈCJÔ'},{meds=1,health=3,energy=-8},{'Ğ‘íÅPCLJ^[ûĞ­ÆÉGFÑÆG&Î=ü.'}},
{{'Ğ˜ÊøUãÅLGOT'},function(a,i)local aQ=S(12)==1
return g.fx(a,aQ and{cash=25,mood=10}or{mood=5,energy=-8},i)..(aQ and d(' ÀYÅLGOZ M QÁHĞ§+yFÉ]zO.')or d(' Ğ¦UíUHĞ—PEÔRQFTRDÁKXøë'))end}}},
fair={t={'Ğ¯ '},x={'ÀÿIÉP:RFÁFLGÒìFTÃQIpÎÌe+HĞ¢hõdØCFZ OÍEÉÏe.'},
more={{'Ğ¢-L=SQOøRÖòp ìTHöJdBdhÜA].'},{'÷^ÚOz]VMõäŞKÉLTÊÍEËë'}},
o={{{'ÙDÄIp Ç$8'},{cash=-8,rations=5,mood=4},{'ĞœTFMFÁÈCãHÀGØøsu^æhDIhV.'}},{{'öDÊB^×&E× rwZ'},function(a,i)
local aU=0
for z,B in pairs(a.crafts or{})do aU=E(aU,B)end
local n=3+Z(aU/5)+S(4)return g.fx(a,{cash=n,energy=-16,fame=3},i)..d(' ıRNÅ^× DQ.')end},{{'ÀÜå$5WBÍÚGÒ'},function(a,i)
if a.cash<5 then b.err=d('ù $5.');return false end
local b2=S(5)<=2
return g.fx(a,{cash=b2 and 8 or-5,mood=8},i)..(b2 and d(' öÅoMÅNÔHúDMÈCÜôV^ÄILt.')or d(' ösuMsEhBAÁsQEjy@È.'))end}}},
memory={t={'ş@IËİ'},x={'öæîC{c}WCJzTHĞ£ T& @ËADKõAASõKFEñN=.'},
more={{'úÓdŞSMAq:RÏÅoÁÚCAÉM.'},{'öUN jRCFGCYeHúKÁ jòÜMÈë'}},
o={{{'ÀGtI@BtCEr'},{trust=6,stress=-6,fame=3},{'ÀÎ=C&VMERHöiŞòÍEGë'}},{{'öLOI×'},{stress=-10,mood=4},{'öiXEDòXH÷MEÉÍFÓGë'}},
{{'úÊ$5RVË'},{cash=-5,fame=8,mood=8},{'Ğ¯ÿsd@Í&X~^&ËÅ~OF ~*EOÆÉïÏÒ.'}}}},})function g.nextHoliday()local v,w=b.current(),b.day
for z,H in ipairs(ba)do if H[1]>v or(H[1]==v and H[2]>w)then return u(H[4])..', '..string.format('%02d.%02d',H[2],H[1])end end
return u(ba[1][4])..', 01.01'end
local aP={{3,5,{'öw@O&'},5,26,{cash=4,satiety=10,craft={8,2}},{'Ğ—rdXY]dAzQÖZHıRN&p]zTõğ*.'}},
{4,4,{'÷Û wBEÔãRY'},6,34,{cash=9,stress=5},{'Ğ‘ÁpKD@HöiNMÄIBhäBwõğoJ.'},12},
{3,4,{'Ğ‘NÁV&ãäïWBŞØ'},3,12,{cash=2,satiety=12,mood=4},{'÷ã&ÛçFLÕPQAyÈFXøCéCèU.'}},{5,8,{'Ğ '},4,8,'fish'},
{6,7,{'÷'},6,32,{cash=5,rations=1,mood=3,craft={8,2}},{'öDMAEGHú=MAL DàZFXãE áAEÃ.'}},{6,8,{'Ğ¯YRsMr w'},4,14,{rations=2,mood=5,satiety=10},{'ÀXÈ+wãäO+GHĞœ==IÜ^RËÚVÏÚÈ.'}},
{6,9,{'Ğ§OIáAEê'},5,28,{cash=7,craft={4,2}},{'÷ïæî M@ç+Añ@ILİÈ.'},8},{8,10,{'Ğ£híTç'},5,28,{cash=3,rations=3},{'ÀPKDõ GHĞ§t]RMõì[Á êÓÑŠt.'}},
{8,10,{'Ğ“'},3,10,{rations=1,mood=6,stress=-8},{'Ğ¢]FFh]HúeEoBÔWCMAAÜ^AÍEw.'}},{9,11,{'ÀYDNCpQOø'},5,24,{cash=5,satiety=8,craft={9,2}},{'ĞœQOæ+KNVVä~àEoKuáCV.'}},
{12,2,{'Ù~VíBpè'},5,32,{cash=8,health=-1},{'Ğ“iŞJÈFÏAÓJóÕHĞ›UZWBOğKNIf.'},8},
{11,2,{'şGBAXIE×J'},4,26,{cash=5,trust=2},{'ö TZshCMqõKõHùBİZshCÔRX^Ä.'}},{12,3,{'ÀYÁÈ+V'},4,14,'fish'},
{11,3,{'Ğ¨åAOIAË'},3,10,{cash=3,craft={2,2}},{'Ğ—BãZ UQFBYKËHĞ¥íSz Gô& yø.'}},
{12,2,{'Ğ§DåÍ  J'},3,18,{cash=3,fame=1},{'ı yøÅN×+*AÁWMEVBjeS.'}},}g.WORK=aP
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
if not ap and g.workDay==b.elapsed then b.err=d('ùBÍY&Öye+J~iPS.');return false end
if not ap and a.energy<D[5]+5 then b.err=d('ùCPzYGDHöSw.');return false end
if not ap and not b.Week.spend(D[4]*60)then return false end
return F.tx(function()g.workDay=b.elapsed
a.energy=E(0,a.energy-D[5])
local x,ax=D[6],D[7]if x=='fish'then
local n=ap or S(4)-1
x={rations=n>0 and n or nil,stress=-10,mood=n>0 and 5 or 2}ax=({[0]={'ıMERFGCfHĞ—PELMAEO.'},{'úó ÕFÓ JG.'},
{'Ğ¥PKpäpLqDPÒ.'},{'÷UIÔÏò×Á&EDoZFADoÅNtMRf S.'}})[n]end
if ap and ap~=1 and x.cash then local bs={};for i,G in pairs(x)do bs[i]=G end;bs.cash=E(1,ao(x.cash*({0.5,1,1.3,1.7})[ap+1]));x=bs end
local c=u(ax)..' '..g.fx(a,x,{})if D[8]and S(100)<=D[8]then c=c..d(' ùCuÎIÖ [')..g.fx(a,{health=-7},{})end
a.satiety=E(0,a.satiety-D[4]*2)g.workMsg=c
return true
end)end
local bC={{'ö'},{'Ğ›'},{'ú'},{'Ğ—'}}
local function cq()if not k.S(b.hero)then b.screen='map';return end
local am=b.Week.minutesLeft()b.header(d('÷Öy]dJ~'),u(bC[b.season]or bC[1])..d(' Â·&uYÓ')..E(0,Z(am/60))..d(' '))local h=b.wrap(g.workMsg or d('Ğ Rs@IêÓ]İÒWBFÆqzßEf.'),78,444,25,6)+12
for z,r in ipairs(g.workNow())do
local D=aP[r]b.card(8,h,464,62,function()g.playWork(r)end)b.bold(18,h+7,u(D[3]),440,20)local U=type(D[6])=='table'and((D[6].cash and' Â· $'..D[6].cash or'')..(D[6].rations and d(' Â· Á +')..D[6].rations or''))or d(' Â· ')
b.text(18,h+34,D[4]..d('  ÇYGDI-')..D[5]..U..(D[8]and d(' Â· ')or''),440,17)h=h+69
end
b.text(16,h+6,d('Ğ‘Ì+JO[')..g.nextHoliday(),448,18)b.bottom(b.go(b.Gigs and'gigs'or'go_walk'))
end
local bc={{{'Ğ§fiÖ DQã'},{'{n} JJzpDXCéCfHû÷&uJHĞ£ÁRÅÛqOFBfWCjy^HĞœÉiYÏ tNõü.'},
{{{'öñåtNõRt'},{energy=-14,craft={7,4},tr=12},{'ıÚeAf&TMAûüHşEûìü ÿÁsM.'}},{{'ıå~Võ Ç$5'},{cash=-5,tr=9},{'ÀYB UÍEØJ.'}}},
{'Ğ˜ÅÛqOdoEÄ:& ä=zZH{n} DKL=AZPiAÉ]UFÕBLDåfFui&JğEe.'},
{{{'ÀZñIDUS'},{tr=15,mood=15,stress=-10},{'úRÁFM YäJÚFAÑÆÃç.'}},{{'ùCÊr'},{tr=8,rations=2},{'ùER+ïADBh].'}}}},
{{'Ğ‘^zEh'},{'ûĞ¯WAJWC{Q|Q} hFâ€”æVhK{n}Hâ€” ıõWB^zYó]øÊUHı+YWYSdáF~JdÁü.'},
{{{'şuå$10WB^U'},{cash=-10,tr=14,mood=6},{'{n}ÅNwSqz@AqiAJzR&Oø.'}},{{'Ğ fTPFTçRiÍE=DU'},{tr=9,stress=-6},{'ÀGVh^AEr~HĞœhCÔE TAALr-Æ y.'}}},
{'{n} {ïÏÒ|ïÏf}HÙFJÕí TÉADJ]d]HûúÓßFâ€”æVhK{y|]}Hâ€” ĞÚVhåËWC rü.'},
{{{'öİIJÕÕWBËİ'},{tr=12,mood=12,stress=-12},{'Ğ•ò^êå FeFT {n} JTqU.'}},{{'ÙÄÊJTsdU'},{tr=10,fame=8,cash=6},{'ùPMAp*+DJOøF oZ.'}}}},
{{'À '},{'{n} TõW=Qõ ~JzJÅÄEAÉLz~UHÀñMyÅoMÒRË[wBØÓUFZ&wÌ.'},
{{{'÷TÊJ'},{tr=8,stress=4},{'{n}sXE{XM|XM}HûĞ¯ {M|M}HùEÄP-Æ]ü.'}},{{'ÀÄÊJBNÖ yh'},{cash=-4,energy=-10,tr=12},{'Ğ¢AjŞFCPFYp]Ø.'}}},
{'ÀoÁ ~UHùCKJì[KÍEñNHúpUFÆ~ø JORCÄBAD^d~USFBNIp=zL]ZSÒ.'},
{{{'ÀGYå{v}WBDôøõ'},{tr=15,mood=14},{'úAMAÃsÃBEY]VWÎË.'}},{{'ÀYåäNOBÇ$3'},{cash=-3,tr=12,stress=-6},{'Ğ¢NIÄÊtIZHĞ­Æ@zLN.'}}}},
{{'Ğ“'},{'Ğ£Ø^æGFA{n} TqUdL DXZHûĞ˜OHĞ­ÆRÈHĞ¯äGAÕ ßE ÏõÚYü.'},
{{{'÷tIZÚ DX'},{tr=15,stress=-4},{'ÀY DXZ TMÎIEAØCõeHĞ“Vh^AELYFÓE*.'}},{{'ÙtAGÕõ Õ'},{tr=9,mood=8},{'Ğ“GÅGJRMÅEñT.'}}},
{'ùñõæGjFTWCEzwİH÷Rsï[{n}F{ãá|ãJ}sEOçHûĞ¢Ë ÜÚHĞ¯ {ŞÁ|ŞÛ}RwIîHÀZàSCõRtü.'},
{{{'Ğ‘Ê Ü'},{tr=18,fame=14,energy=-25,health=-3},{'öQArNäHĞ“rQFB{n}sCÉ{uNÏÒ|uNÏf}.'}},{{'Ğ“UIYäoOÊõ'},{tr=13,fame=8,energy=-12},{'ı ÃRsZCMAİIQVFAr P^EY.'}}}},
{{'ı  '},{'öiÄMAOFB]òXD:RwIî {c}FZ BZZFApTZ ÔCÌøHûùZWCVhSFâ€”ÅGK{n}Hâ€” Ğ—fõü.'},
{{{'ÀGXÊALŞå×+LU'},{tr=12,mood=8},{'ùBLUCiXêCAÆ-Æè^.'}},{{'ÀotA* Jã Ç$6'},{cash=-6,tr=14},{'{n}WõzõFT .'}}},
{'Ğ“î {c}ÅJÏzÃõsPFBLTÊÍHöi]UFAXDiK Ûë'},{{{'Ğ£VhåpÔDÕ'},{tr=14,fame=12,mood=12},{'Ğ›õA]Y^ApT]&dAÛMH÷dßE{n}FKD.'}},{{'Ğ£qÊuÿO'},{tr=18,stress=-6},{'úpTpNIÄKRfHùBu*[ûĞ¢ZFÆzXPü.'}}}},
{{'Ğ“ÃBp'},{'{n}WCJVoqz&Î=ZsİIUHĞœs×JAJDÁKÃFAOÆÉLOFÆÁÚ^HĞ“ÃAOõ.'},
{{{'÷uJIÃAAJQåLGÏ'},{tr=10,energy=-10,rations=2,trust=4},{'úBò=EXHùEÌ.'}},{{'ÀÄÊjÄI '},{tr=8,craft={11,2}},{'Ğ“ÃÚ^AuB=FtFLCLJ.'}}},
{'÷Î=BÖòğßOøH{n}&~oKpÁeCãeHûşİIzd{M|M}FLíyÅNÔ+oÁHĞ wòÉoÁ?ü'},
{{{'ÀAğßOøRt'},{tr=16,mood=10,stress=-6},{'Ğ“Vh^AEÃHşàVh^ÄIpq@ë'}},{{'útAK{g}ğôÕR@'},{tr=11,energy=-6},{'Ğ‘ôíïÏfIDFÔ+A jÄ[ûĞœMü.'}}}},
{{'Ğ‘'},{'{n}ÅGKŞtIÔwÕ[ûúA{j|jÛ}üHúVRiOàB {Í|Á}WCQHûĞ›eFâ€” EVhK{n}Hâ€” ùCõ H÷eü.'},
{{{'Ğ£åEJ'},{tr=15,energy=-10,craft={11,1}},{'ÀN×CVEÔEûüHö*CÔE^eë'}},{{'ÙÄÊRNõõ X Ç$4'},{cash=-4,tr=10},{'Ğ—B+{n}&KsRÏT.'}}},
{'ÀYsïõ KjÄíÃÈAPÈAq[û÷ÀĞ÷Ğ˜Ğ‘Ğ Ğ—Ğ Ğ‘Ğ£ıöĞ«HÀĞ Ğ˜Ğ¥ĞşĞ˜ ùĞ ÀĞ˜Ğ úıH{n}üHĞ¢AAAAYe+.'},
{{{'ÀoApG'},{tr=14,satiety=40,mood=14},{'Ğœ@õ êCE]ÄÓKÃç[ûÀGü.'}},{{'úUåÄZ'},{tr=16,mood=10},{'ÀÄESMAR+ÌøHĞ¢NIqÅKë'}}}},
{{'ıJÈCAÁÈ'},{'{n} {X@|X]} $20 BTËAAÁKÜHûĞ¯ ~JõFteCVHĞœÉiE~ü.'},
{{{'ÙPå$20äjJIXY'},{cash=-20,tr=18},{'ıXYBhQBOÅË@r:RFBJÁ].'}},{{'÷UIZFàBo'},{tr=12,stress=8,health=-4},{'ö×ÁRfWCÄMÄFÓAÉGÏòNÁHşMAwø.'}},{{'ù '},{tr=-8},{'öRÎw@C {g}ÅGMAfiAT.'}}},
{'{n}ÅoeKyïHûöÎrIwøWC{J|JÛ}HĞ—wIXäïHĞ˜ ÿÁ[dNI=&UB QHĞœÉVN^ATF=DU?ü'},
{{{'öİI@[ÑÆqe'},{cash=28,tr=10},{'{n} {Á|Û}&Å&e.'}},{{'öNÏIyï'},{tr=18,mood=12,rec=1},{'ûĞ¢àBdBfÚÃHĞ£ @dNItIü.'}}}},
{{'ÀÁWBDôø'},{'ı+@IÅİIá+ÁÅoYKÚÖHĞ¥ó MäÉïÏÒH{n} hKÍEANSÒ[ûşJHı ü.'},
{{{'ÀÜGåğÕ'},{energy=-14,tr=12,craft={4,3}},{'Ğ‘ÕÅÁÚõMäÁ ZHöÏALQ^fIT.'}},{{'÷ŞSFàEÁK{n}'},{tr=14,stress=-4},{'Ğ˜DhWBAAHıyøBWÁÚíU.'}}},
{'öÅİIfV&ÚÖBÁ QV&ÅMñHĞ +ÁWCMFBjoMHĞ—Be+ {g}RRSFTsGK.'},
{{{'ú {v}'},{tr=16,mood=16,stress=-10},{'ûĞ—]SFqUüFâ€”&TM{|}HĞ˜ Õ^{|}ğ^UHö  D*ÏF~ÕBM.'}},{{'ıå XfiÇ$2'},{cash=-2,tr=12,mood=14},{'÷ÑŠQFÉ~YdK]HùBLÖBßCÉ~S.'}}}},
{{'ÀÎ=ORM'},{'{n} àØ-Æ{J|JÛ}R htèH÷oí ZFGRYKÅİOøHûşBAMøiéCÉüFâ€”RÁK{y|]}.'},
{{{'öÕåoÕ Ç$14'},{cash=-14,tr=18,mood=6},{'ÀNÔC~&oQHÀ~ZRwIh ~á ã].'}},{{'÷uJI@AEÎ='},{energy=-14,tr=13,trust=3,fame=4},{'şMAHĞ‘ßCsM ~FÆMVMÒWB.'}}},
{'{n}&uJzht:&oTFyF^BAêçHùCPzYeEQVTH{ú|ú]}&~oKpf.'},{{{'öİIêç'},{tr=15,mood=18,stress=-14,fame=6},{'öMÚ^ÒWBUCÚVe+UïHĞ¢ôøMAë'}},{{'ÀGØÊ^U'},{tr=10,cash=12,fame=4},{'Ğ—MÚyFDWCP^FÔÃÕÚQ^Ate.'}}}},
}g.VIL=bc
local function bx(ad)return(b.seed%97+ad.cid*5+ad.slot)%#bc+1 end
g.vilOf=bx
for r,B in ipairs(bc)do
g.defs['v'..r..'a']={t=B[1],x=B[2],o=B[3]}g.defs['v'..r..'b']={t=B[1],x=B[4],o=B[5]}end
g.add({quarrel={t={'÷'},x={'{n}ÅGYKEAÉ*qUÒHúTqUÒF-ÆN=M {r|}RAVH÷VBòÉqFÓuB]Dÿ.'},
more={{'şQFTUÒFE PF~hõRiuWCïÏÌ.'},{'Ğ“VhİFÔ&ÄI] {Í|Á} LHĞ¨BJB].'},{'ıh@I=[-Æ@IGOFE~*RijÌ.'}},
o={{{'úÑŠOÒ&J'},function(a,i)local Q=S(10)<=4+Z((a.stats[5]or 5)/2);if not Q then g.cold(i)end;return g.fx(a,Q and{tr=4,stress=2}or{tr=-12,stress=5},i)..(Q and d(' ÀÎÄIALMAÃç.')or d(' öEßEé:&VEBV.'))end},
{{'úUår '},function(a,i)g.cold(i);return g.fx(a,{tr=-20,stress=-3,mood=-4},i)end,{'÷TjÓEeEAUHĞ¢NI.'}},{{'şÊÜ'},function(a,i)g.cold(i);return g.fx(a,{tr=-7},i)end,{'Ğ˜eBrdêCÃF~IA=SQÈ.'}}}},
peace={t={'À'},x={'ùBÛCR+ïAK{n}äVzÎÕWàrHûĞ“EÔFâ€”æVhK{y|]}Hâ€” Ğ¯ {oÁ|owÛ} ãü.'},
o={{{'÷tIZäİIã'},{tr=20,mood=10,stress=-10,satiety=5},{'Ğ¯ãATMÄIÄH÷ÑŠQAë'}},{{'ÀoİIóOFÓLO'},{tr=8,stress=-3},{'Ğœ FPEÖ je.'}}}},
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
