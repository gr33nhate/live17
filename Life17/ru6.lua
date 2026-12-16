local G=L17
do
local b=G.V
local Z,aE,S,D,_,O=G.math.fl,G.math.abs,G.math.min,G.math.max,G.math.round,G.math.clamp
local d=b.L
local n,ai,aq,x,ae=b.World,b.Civic,b.Know,b.Hero,b.Items
local i={origin=1,s=nil,pending=false,
goal=0,goalDone=false,mods={},}local v={list={},pending=nil,next=25,news=nil}b.Story,b.Events=i,v
local Y
local function u(y)return y and d(y[1],y[2])or''end
local function bY(m)return(m.d and(m.d.care+m.d.clean+m.d.safe)or 10)+(m.class or 1)*6+(m.now or 0)*2 end
local function bp(ah,df)local aL,bD
for C,M in ipairs(ah)do
local c=df(n.Cities()[M],M)if c and(not bD or c>bD)then aL,bD=M,c end
end
return aL
end
local function cl(ah)return bp(ah,function(m)return m.class==1 and 100-bY(m)-(m.now or 0)*10 or nil end)end
local function bQ(ah)return bp(ah,function(m)return bY(m)end)end
local function da(ah)return bp(ah,function(m)return m.class>=2 and 100-bY(m)or nil end)end
local function c4(ah)return bp(ah,function(m)return(m.now or 0)*10-(m.d and m.d.clean or 5)end)end
local function ay(e,c9,cg)local s=n.Cities()[e]local dn,dq=n.xy(s.cells[1])local F={}for M,m in ipairs(n.Cities())do
if M~=e and not m.ghost and(not m.roadNet or m.roadNet==s.roadNet)and(not cg or cg(m))then
local dp,dr=n.xy(m.cells[1])F[#F+1]={M,aE(dn-dp)+aE(dq-dr)}
end
end
table.sort(F,function(l,J)if l[2]==J[2]then return l[1]<J[1]end;return l[2]<J[2]end)local k=F[S(c9 or 1,#F)]return k and k[1]or e
end
local function aJ(e,z)z.cid=e;i.mods[#i.mods+1]=z;return z end
local function R(bR,bE,dc,e,bV)local s=aq.addContact(d(bR,bE),dc,e,0);s.trust=bV;return s end
local function ch(dh,bR,bE)b.log(dh,d(bR,bE))end
local aC={{id='plain',story='letter',t={'ú '},d={'Ğ XV^dèF=Vç=FOTê Ù'}},{id='village',story='road',native=true,pick=cl,t={'Ğ“ '},
d={'øByOùFBJiFtTàj$6'},go=function(a)a.cash,a.bagType,a.rations,a.edu,a.familyTier,a.meds=6,0,4,1,1,0
x.gainCraft(a,8,14);a.housing,a.homeCid='relatives',a.home
end},{id='ruins',story='rebuild',native=true,pick=da,t={'Ğ“èézY'},
d={'ÚCufùPP XÛ+HĞ­Ãe +'},go=function(a,e)a.cash,a.rations,a.noKin=16,3,true
aJ(e,{clean=-7,care=-7,safe=-5,econ=-40,left=260,total=260,ruin=1})if b.Past then b.Past.makeRuin(e);ai.economy()end
ae.ownedHome[e]={cond=2,upkeep=4,tenant=false,rentRate=20}x.gainCraft(a,4,8)end},{id='lame',story='own_way',pick=bQ,t={'Ğ‘Q^dèFGà~V'},d={'şhBÅF×T^ ÕÁëz='},
go=function(a)a.cash=110;a.traits.lame=true;ae.bag[15]=1;a.stats[6]=S(10,a.stats[6]+1)end},{id='face',story='own_way',pick=bQ,t={'Ğ‘Q^dèFÖÁVCÓù'},d={'øAereõŞFtWZqj'},
go=function(a)a.cash=95;a.traits.scar=true;a.stats[2]=S(10,a.stats[2]+1)end},{id='lungs',story='own_way',pick=c4,t={'÷ Á'},d={'öJRPKË pXWçà'},
go=function(a)a.cash=58;a.traits.lungs=true;a.meds=2;a.health=78;a.chronic=1 end},{id='deaf',story='own_way',native=true,t={'Ğ“'},d={'Ğ BàDNAB&[z'},go=function(a,e)a.cash=40;a.traits.deaf=true;x.gainCraft(a,7,26)
R('ĞœĞ°ÑÑ‚ĞµÑ€ ĞĞºĞ¸Ğ¼','Master Akim',d('áñÿFYÔÅ'),e,48)end},{id='debt',story='debt',native=true,t={'÷ '},d={'úù ä@ +F~B$180 +'},
go=function(a,e)a.cash=24;a.familyTier=1
b.EduLaw.loans[1]={id=1,country=n.Cities()[e].country,principal=180,rate=0.12,accruedInt=0,weeklyPay=5,nextDueDay=14,stage=0,kind='family'}end},{id='prison',story='second',t={'À õ'},
d={'÷[XF$11 BpÄFWZzõRCß'},go=function(a,e)a.cash,a.traits.record,a.noKin,a.housing,a.homeCid=11,true,true,'none',0
a.stats[1]=S(10,a.stats[1]+1);a.tent=true;a.rations=3
R('Ğ“Ñ€Ğ¸ÑˆĞ° Ğ¡Ğ¸Ğ¿Ğ»Ñ‹Ğ¹','Hoarse Gregory',d('ÎBÅ'),e,40)
end},{id='heir',story='house',t={'ø'},d={'Ğ§ğ^dè B+FWZİRi-[KzU'},go=function(a,e)a.cash,a.noKin=20,true
ae.ownedHome[e]={cond=1,upkeep=6,tenant=false,rentRate=30}
end},{id='refugee',story='stranger',foreign=true,t={'Ğ‘ù'},d={'Ğ§ğ~DJYFBèÉFBYW'},go=function(a)a.cash,a.traits.foreign,a.noKin,a.housing,a.homeCid=9,true,true,'none',0
a.tent,a.rations=true,4;a.stats[2]=S(10,a.stats[2]+1)end},{id='orphan',story='sibling',t={'÷GAÿÔÅz'},d={'örJ@BtíõCVçÔYp'},go=function(a)a.cash,a.noKin,a.familyTier,a.housing,a.homeCid=19,true,1,'none',0 end},
{id='soldier',story='comrade',t={'÷yÕKLC[É'},d={'öÿFW~BğCÄÏ'},go=function(a,e)a.cash,a.bagType,a.rations,a.chronic,a.stress,a.health=22,3,5,1,38,80
a.stats[1],a.stats[2]=S(10,a.stats[1]+1),S(10,a.stats[2]+1);a.tent=true;a.traits.shell=true
end},{id='sailor',story='shore',t={'Ğœw&N'},d={'÷×ÄMFAXæECfiÒÓ'},
go=function(a,e)a.cash,a.noKin,a.housing,a.homeCid,a.bagType=46,true,'none',0,2
x.gainCraft(a,6,16);x.gainCraft(a,4,8)R('Ğ‘Ğ¾Ñ†Ğ¼Ğ°Ğ½ Ğ ÑĞ±Ğ¾Ğ¹','Pockmarked Boatswain',d('RçY'),e,42)end},{id='outcast',story='will',native=true,pick=bQ,t={'Ğ›ÁÉ^YuDe'},
d={'Ğ‘Q~ôFpİÙ~ïFXÛWDõ'},go=function(a)a.cash,a.familyTier,a.noKin,a.outcast,a.edu=14,3,true,true,D(3,a.edu or 1);a.housing,a.homeCid='none',0;a.stats[5]=S(10,a.stats[5]+1)end},
{id='artist',story='canvas',t={'Ğ¥+OwÜ G'},d={'ú&ÕY~TYFBAquSJ'},go=function(a)a.cash,a.familyTier,a.rations=12,1,1;a.stats[6]=S(10,a.stats[6]+2);a.mood=60;x.gainCraft(a,5,18)end},
{id='exile',story='exile',foreign=true,t={'÷'},d={'öRMBADQõHúQëEßOù'},go=function(a)a.cash,a.traits.foreign,a.traits.record,a.noKin,a.housing,a.homeCid=30,true,true,true,'none',0
a.edu=D(3,a.edu or 1);x.gainCraft(a,15,20);a.rations=3
end},{id='farmer',story='land',native=true,pick=cl,t={'Ğ—MhY~'},d={'şFLFWGAB$140 å'},go=function(a,e)
a.cash,a.rations,a.familyTier,a.noKin=18,6,1,true
x.gainCraft(a,8,24)ae.ownedHome[e]={cond=5,upkeep=4,tenant=false,rentRate=15,up={garden=1}}b.EduLaw.loans[1]={id=1,country=n.Cities()[e].country,principal=140,rate=0.12,accruedInt=0,weeklyPay=4,nextDueDay=21,stage=0,kind='family'}
end},}i.ORIGINS=aC
function i.originTitle(t)return u(aC[t or i.origin].t)end
local be={lame={{'Ğ¥'},{'Ğ¨éLZAJAPFz hC&4 HÚÏõKGDFJLKBá~Ji.'}},
scar={{'úB&Óù'},{'ö WZfNK=iVFLì=KLXAäHÚÏÔWDõ.'}},lungs={{'÷ Á'},{'Ğ—+GCjÒC90FyÜBáÿHÚÏõKD^dèFÁÈCMÃBİ.'}},
deaf={{'Ğ“'},{'ãd[fÓõKuh=FtWZfNKÇHÚÏÔ[^JK(r1930 .).'}},shell={{'ı'},{'øNfJDKT^hIFğCôçt=HÚÏõKõFi BîoF+S~EWù.'}},
record={{'÷'},{'Ğ¥ğCNK&JiFLìjYNÁC26 =ÎIä.'}},foreign={{'Ğ§'},{'şïCJDÁKuh=CòÒC26 =ÎIJi.'}},
}i.TRAITS=be
function i.traitLines(a)local F={}for C,f in ipairs({'blind','arm','leg','eye','lame','scar','lungs','deaf','shell','record','foreign'})do
if a.traits and a.traits[f]and be[f]then F[#F+1]={u(be[f][1]),u(be[f][2])}end
end
return F
end
function i.trustGain(a,g)if a.traits and((a.traits.deaf and not ae.hasItem(16))or(a.traits.foreign and(a.weeksExp or 0)<26))then return D(1,Z(g*0.6))end
return g
end
local function aa(e)return n.S(b.hero)==e end
local function ac(a,g)
if a.cash<g then b.err=d('øCQÔ=*Ì×')..b.dollars(g);return false end
a.cash=a.cash-g;return true
end
local function bN(e)return ae.ownedHome[e]end
local function aB(a,c,dm)return(a.weeksExp or 0)-(c.wk or 0)>=dm end
local function E(a,g)a.stress=O((a.stress or 0)-g,0,100);a.mood=O((a.mood or 60)+g,0,100)end
local function L(e,g)if b.Politics then b.Politics.addFame(e,g)end end
local function bk()local bT=0
for C,aw in ipairs(b.EduLaw and b.EduLaw.loans or{})do if aw.kind=='family'then bT=bT+aw.principal+aw.accruedInt end end
return bT
end
local au={{{'ş'}}}local a1={letter={t={'÷ÙJ~JÄT'},{x={'ãJ~iùê^ÿFfYBJÄå*=ê^÷A dèA{c} eùËÔYp p = BjïÌHĞ‘àALPPF×LÄIY.'},o={{{'÷ÑŠÜæBá'}}},aim={'şËEdèA{c}'},
start=function(c,e)c.cid=ay(e,2)end,done=function(a,c)return aa(c.cid)end},{x={'÷ATMëäoWéCEÈW*ÛNKMhåõ TõHÀGÁ JÄåFP B+çyMHûúùR YrZAüFâ€” TM .'},
o={{{'ößI$30 â€”RÁFÃq=çÅ'},function(a)a.cash=a.cash+30 end},{{'ÀGDæ+'},function(a,c)R('Ğ¡Ğ°Ğ²Ğ²Ğ°','Savva',d(''),c.cid,62);a.hasRec=true;E(a,10);c.n=1 end},{{'ÚÆæYæÇÍ'},function(a,c)R('Ğ¡Ğ°Ğ²Ğ²Ğ°','Savva',d(''),c.cid,45);x.gainCraft(a,9,10);x.gainCraft(a,8,6);c.n=2 end}},
aim={'ÀGæÿÁ AÍùA[^õ'},done=function(a,c)return b.elapsed-c.day>=60 end},{x={'ÀoEÄE dèA{c}H÷AÔzÉBe*T~J@F&ÒÍCòIîKBeAÑ„@Hö WïCKh.'},o={{{'÷JOIÄÏ'},function(a,c)a.cash=a.cash+(c.n==1 and 70 or c.n==2 and 45 or 12);E(a,15)end}}}},
road={t={'şGA NO'},{x={'Ğ‘ìd[S*iõAÜõKXÛJHö Nj=KBJáFBÊBrFAEÓçdèA{c} hIHøA+GqBòõ =Îõ Ì×i~f$25.'},
o=au,aim={'÷Wæ$25*JiA&Ñ„NFXFLÉ^pJZ'},start=function(c,e)c.home=e;c.cid=ay(e,1,function(m)return m.class>=2 end)end,done=function(a)return a.cash>=25 end},{x={'şhBÖJÉHöóG]R]íÁ ñu*N~Ç@AWËWXùFjQÔ$20 BJ zHûĞ£uIâ€” LÁüFâ€” TM .'},o={{{'úË$20 &WXù'},function(a,c)if not ac(a,20)then return false end
aJ(c.home,{clean=3,care=1,left=1,total=0});ai.refresh();L(c.home,20);a.energy=D(5,a.energy-20);c.n=1;E(a,10)ch(d('ıù'),'Ğ”ĞµÑ€ĞµĞ²Ğ½Ñ Ğ¿Ğ¾Ğ»ÑƒÑ‡Ğ¸Ğ»Ğ° Ñ‡Ğ¸ÑÑ‚ÑƒÑ Ğ²Ğ¾Ğ´Ñƒ.','The village has clean water now.')end},{{'Ğ‘NIhBBQ'}}},
aim={'şÖJëEdèA{c}'},done=function(a,c)return aa(c.cid)end},{x={'Ğ“è {c}HĞ¢JeÉ^[FÒÍêFOÃj+GeUŞHĞ—ÍIjYõFóRfBiåÕHĞœ×DË]XVF×YËíÁërAL İ.'},o=au,aim={'÷ßI@Á BiJiËUC=Î'},done=function(a,c)return ae.lease~=nil and aB(a,c,4)end},
{x={'Ğ˜ NBíEÄÏHĞ‘ìÆKjíË=FAíË&JOHöOqğ^zW^íÄV*ûĞœyXCJeõFTwfÑÃÎM()ü.'},
o={{{'ÚËyX wô'},function(a,c)R('Ğ—ĞµĞ¼Ğ»ÑĞº Ğ¢Ğ¸Ñ…Ğ¾Ğ½','Tikhon from home',d('íM +'),c.cid,58);E(a,12)end},{{'ÚË+Ï^$15'},function(a,c)if not ac(a,15)then return false end;L(c.home,15);E(a,18)end}}}},
rebuild={t={'ÀXßIdè'},{x={'Ày&Óù KêHıyXùfpÉFJ MFVõ doKXÛÑ„YIâ€” RHĞ›õBVõKtLM BiK&e +*ÛîSFYSFîßIÏV.'},
o={{{'ãJIpMRÅCEô'},function(a,c)a.energy=D(5,a.energy-25);L(c.home,8)end}},start=function(c,e)c.home=e;c.cid=e end,aim={'úJiËÍI3 =ÎB@BLOI[^+]E4/10'},
done=function(a,c)local K=bN(c.home);return aB(a,c,3)or(K and K.cond>=4)end},{x={'øAÈÿBÖJÄIõHş= QK&X×ÎFBLKEoTHÚZRCpyMBBLïÌÄIR.'},
o={{{'ıyXùfBÒ[ ñA($15 [)'},function(a,c)if not ac(a,15)then return false end;aJ(c.home,{clean=4,econ=6,left=1,total=0});ai.refresh();L(c.home,15)end},{{'Ğ‘yOùAtWC($15 [)'},function(a,c)if not ac(a,15)then return false end;aJ(c.home,{care=4,econ=6,left=1,total=0});ai.refresh();L(c.home,15)end},
{{'øV^+ ($5 [)'},function(a,c)if not ac(a,5)then return false end;aJ(c.home,{safe=4,econ=6,left=1,total=0});ai.refresh();L(c.home,12);a.stress=O(a.stress+8,0,100)end}},aim={'ÀGæÍILX'},done=function(a,c)return b.elapsed-c.day>=150 and aa(c.home)end},
{x={'øAqiİÊIÊTHøCÊ LÏÿFAÊìrùhOW]B[ÓÒ]VHörKtJ*ûĞ“è YEW-ÃÅHĞœfLëAeü.'},
o={{{'÷ÊSëBdZSëRJ'},function(a,c)L(c.home,35);a.hasRec=true end},{{'úTQŞ*QK[ç+à'},function(a)E(a,20)end}}}},own_way={t={'À-'},
{x={'öfíÒÓ*YMAK=FLZRHö UCPWCÖÑŠO:édèC{c} àDNABğÿCrBNKÖÿõ PHĞ˜]ÌfzBBdÈÒ.'},
o={{{'ØLOIÇ'}}},aim={'şËEdèA{c}'},start=function(c,e)c.cid=ay(e,1,function(m)return m.class>=2 or(m.now or 0)>0 end)end,done=function(a,c)return aa(c.cid)end},{x={'ö PBVHøÃjMÔBjiXKÊH÷ÙGDAöNALTeÔLê*ûĞ§çó? Ğ ÍÈFÿFWZJ~ÖKhF@BõFwWZİ]Ï×í?ü'},o={{{'Ğ ÍÈ*SëqàDG'},function(a)x.gainCraft(a,7,14);x.gainCraft(a,11,10)end},
{{'öÿI($10 AQNM)'},function(a)if not ac(a,10)then return false end
local M=a.traits.lame and 15 or a.traits.deaf and 16 or a.traits.lungs and 17 or 4
ae.bag[M]=1
ch(d('Ğ'),'Ğ’Ğ°Ğ¼ ÑĞ´ĞµĞ»Ğ°Ğ»Ğ¸: '..ae.def(M)[2]..'.','They made you: '..ae.def(M)[3]..'.')
end},{{'Ğ›õ'},function(a,c)R('Ğ’ĞµÑ€Ğ° Ğ¸Ğ· Ğ°Ñ€Ñ‚ĞµĞ»Ğ¸','Vera of the workshop',d('äGä'),c.cid,64);a.hasRec=true;E(a,10)end}},aim={'úJiË12 =ÎI&õ^Ji'},done=function(a,c)return aB(a,c,12)end},
{x={'øAÓùCeräV@ hIÔÅYùQHĞ£ =çACuFBÛioK&erÙFÃfYUCiUHûöRÓHı?ü'},
o={{{'ãTËÁ Å×BLÏ'},function(a)local s=n.S(b.hero)or a.startCid;R('Ğ£Ñ‡ĞµĞ½Ğ¸Ğº ĞœĞ¸ÑˆĞºĞ°','Misha the pupil',d(' '),s,60);L(s,12);E(a,20)end},{{'şËÇrP'},function(a)E(a,10)end}}}},
debt={t={'úù '},{x={'úù ä@ Ñ„@õFõ qB$180 +HıuS Ğ›pIjÈ^PFÛÆDESUHûÀßI+ÊGé=ÎõFâ€” TM Fâ€” BfRBÕCLzŞü.'},
o=au,aim={'÷Oæ+ E$90 (ÊìûĞ‘ü)'},start=function(c,e)c.cid=e end,done=function()return bk()<=90 end},{x={'Ğ›pIíÁ HûÀyYHĞ£eõHĞ•DILÖ pİIDMVCAN*iÜBóXÛBjJQFÃÌoü.'},o={{{'úÜBóXÛ(owÕ)'},function(a,c)for C,aw in ipairs(b.EduLaw.loans)do if aw.kind=='family'then aw.principal,aw.accruedInt=0,0 end end
if b.rollHero(100)<=40 then b.EduLaw.openCase(c.cid,d('ÀG[ JVd'),70,14,3);b.err=d('øA[MCeräV@ QzHøYh .')else b.err=d('şy pİHĞ§ÃEtóX=FfjM.')end
end},{{'úTQëBQæTwQ@'},function(a)E(a,5);a.hasRec=true end}},aim={'ØİI+ LVDõ'},done=function()return bk()<=0 end},{x={'Ğ›pIïÌ JÄåHøAÖGCLNwiù*ûØ j&THøATDAMhWHú() LÁüHĞœMhê]BÒ.'},o={{{'÷JOIJÄå'},function(a,c)E(a,30);R('Ğ›Ğ°Ğ·Ğ°Ñ€ÑŒ','Lazar',d(' '),c.cid,60)end}}}},
comrade={t={'ÀÄEZeoÿ'},{x={'ö LÊCÿìKÄÏHĞÇ^iM çtLuõõ V*ûĞ•BZFiÜBHÚCjïüHøAWïCdè {c} BBÓùFB+à.'},
o={{{'ú'}},{{'÷YMAÆÅ'},function(a,c)c.n=1;a.stress=O(a.stress+8,0,100)end}},start=function(c,e)c.cid=ay(e,2)end,aim={'şËEdèA{c}'},done=function(a,c)return aa(c.cid)end},
{x={'ĞÇrLTM LMHşïIiİAhÿ&rW^&zT BJRÁ LAEe^PHĞ—AÁ õW^UëMwrÊpBĞÇHÀÄ]K=çjEAX.'},
o={{{'úËÄEBJTËJ'},function(a,c)R('ĞœĞ°Ñ€Ñ„Ğ°, Ğ²Ğ´Ğ¾Ğ²Ğ° ĞĞ½Ğ´Ñ€ĞµÑ','Martha, Andrew\'s widow',d('Á '),c.cid,58);E(a,12);c.n=2 end},{{'÷TQFÃÛL G'},function(a,c)R('ĞœĞ°Ñ€Ñ„Ğ°, Ğ²Ğ´Ğ¾Ğ²Ğ° ĞĞ½Ğ´Ñ€ĞµÑ','Martha, Andrew\'s widow',d('Á '),c.cid,48);a.stress=O(a.stress+6,0,100)end},
{{'úäæÄEB$15'},function(a,c)if not ac(a,15)then return false end;R('ĞœĞ°Ñ€Ñ„Ğ°, Ğ²Ğ´Ğ¾Ğ²Ğ° ĞĞ½Ğ´Ñ€ĞµÑ','Martha, Andrew\'s widow',d('Á '),c.cid,52);E(a,6)end}},aim={'öNÌëwV^O*iJiË8 =Î'},done=function(a,c)return aB(a,c,8)end},
{x={'øõRRòÒCjÆÌÄIKÉHĞ£G]LT*TJe^BÓîéWõ Ó=åHĞœMwUFÃÇ@ DËFÃDGKÏDFBJeUFBBfrL^&ÏD.'},
o={{{'øÄËRÁFÃLO'},function(a)a.traits.shell=nil;a.chronic=0;E(a,25)end},{{'ÚËdZMõ s$8'},function(a)if not ac(a,8)then return false end;a.traits.shell=nil;E(a,22);a.hasRec=true end}}}},
shore={t={'Ğ‘'},{x={'Ğ—~jTáUŞFBKÑZçZOHĞ‘ùàÛd[S*ûöÁFíÓHĞ¢òIÄIæÙFC+]jUŞüHıZAÒMAJÁKBÇrVê.'},
o=au,start=function(c,e)c.cid=ay(e,2)end,aim={'÷ßI@Á BiJiË4 =Î'},done=function(a,c)return ae.lease~=nil and aB(a,c,4)end},{x={'Ğ‘ùàÛíÁrV[DFÌÿõ y:édèC{c} îKeAûĞ§TüHøCJÖJÓ! Ğ•Á Lä@B&íW BÿKFÃYÔàÌ.'},o={{{'ÚËLiU'}},{{'øCNuS'},function(a)a.stress=O(a.stress+5,0,100)end}},aim={'şËEdèA{c}'},done=function(a,c)return aa(c.cid)end},
{x={'ûĞ§Tü îKeFğ~BèYHĞ¥ÛuÊU:RNÌIÁéÇr@BLäæYôAqYNV^BiİIt=^DyõHûö]ÇQHöfÁ Sü.'},
o={{{'ö Ç:RßI+õ BiDS'},function(a)a.cash=a.cash+65;E(a,10)end},{{'ı YNV*Dye~ûĞ§Tü'},function(a,c)R('Ğ‘Ğ¾Ñ†Ğ¼Ğ°Ğ½ Ğ ÑĞ±Ğ¾Ğ¹','Pockmarked Boatswain',d('WwDy[^ûĞ§Tü'),c.cid,72);L(c.cid,25);a.cash=a.cash+20;E(a,20)end}}}},
will={t={'ØİÙ~ï'},{x={'úù TM ÑÃBdDFjLÒ~dÈHĞ¢òIRrWDõF[SOCB=KõáH÷Ùİ^[Çùê^ÌRéTàÛÁZwr*ûöfÿÁ SCFyX<^P|~dL>ü.'},o=au,start=function(c,e)c.cid=e end,aim={'ØJiËÏ*10 =ÎIä'},done=function(a,c)return aB(a,c,10)end},
{x={'ş[Çùê^ÁKR^ÆXVHúù yh BOWçjLTUHûúÛjLÆSHøEÇEq&LïÌ RGÙü.'},
o={{{'À'},function(a,c)c.n=1;E(a,6)end},{{'øÄËÄÏ'},function(a,c)c.n=2 end},{{'øCíXS'},function(a,c)c.n=3;a.stress=O(a.stress+10,0,100)end}},aim={'ÀGæÿÁ AÍù'},done=function(a,c)return b.elapsed-c.day>=60 end},
{x={'øior qBÆÁ êHØÿOCòÄMBAhIEWùHş]XKdèqL yOùFAe]Wï*ûĞ¯RÎ ~qÆXVHĞ¢fNM<|> ÌHÀGDHĞ¯ jP Yóü.'},
o={{{'ößI$150 BLO'},function(a)a.cash=a.cash+150;E(a,10)end},{{'úËhB&yOù'},function(a,c)aJ(c.cid,{care=3,left=1,total=0});ai.refresh();L(c.cid,35);a.hasRec=true;E(a,22)end}}}},
canvas={t={'ı'},{x={'öfYÄMBiõ yîtBXqTÌHĞ•Á pJ uS A+é$12FAòId[ßFÃ&ÄKtdèC{c}édDV^BdDBòu =^pyTõ.'},
o={{{'Ğ£ Á ÿÁ '}}},start=function(c,e)c.cid=ay(e,2,function(m)return m.class>=2 end)end,aim={'şËEdèA{c}'},done=function(a,c)return aa(c.cid)end},{x={'Ğ¥ìdDV^jMAhBZJHú&uÊÔBÿ*pT &LUFÅESP~oñeO~@BqTÌF×A$30.'},o={{{'ÀÄËLU'},function(a,c)a.cash=a.cash+28;a.energy=D(5,a.energy-20);L(c.cid,8);c.n=1 end},
{{'Ğ£æU^oñQ'},function(a,c)x.gainCraft(a,13,15);a.hasRec=true;c.n=2;E(a,8)end},{{'öåæTqs$30'},function(a,c)if not ac(a,30)then return false end;c.n=3;E(a,18)end}},
aim={'ÀGæLXABjGæêD'},done=function(a,c)return b.elapsed-c.day>=150 end},{x={'öZJ~T&íAàFL GHöfZBwïFLiPBBLÓFÃyCjJeUFGEBÑZH÷ZÓÉ^^íM PìrzUW.'},o={{{'ÀèËõ'},function(a)a.cash=a.cash+120;L(n.S(b.hero)or a.startCid,20);E(a,10)end},
{{'ÚÍætÅV^yOù'},function(a)L(n.S(b.hero)or a.startCid,35);E(a,28)end}}}},exile={t={'Ğ§ğCßOù'},{x={'Ğ—AXqDQõRfL@BóXÛBğõ JOùHÀEßOù]Ì×JÄQëqíäeHúÛeUF×OqNKiİZ.'},o={{{'ãÄQŞ'}},{{'ãÄQërWéçO'},function(a)E(a,6)end}},start=function(c,e)c.cid=e end,
aim={'úJiË12 =ÎIÜ VÒ Îé'},done=function(a,c)return aB(a,c,12)end},{x={'ÀoätiÈ@ GHûørÆŞKYQQFÃfJTÄHĞ¢A+ÏHĞ YAUAÆKYQQFLóqUHĞ¢AäUÍIYñôü.'},o={{{'ÀÄËJ'},function(a,c)c.n=1;L(c.cid,25);a.traits.record=nil;x.gainCraft(a,15,8)end},
{{'ÀXÄËJTO'},function(a,c)c.n=2;a.traits.record=nil;a.cash=a.cash+25;a.mood=D(0,a.mood-25)end},{{'Ğœ'},function(a,c)c.n=3;a.stress=O(a.stress+8,0,100)end}},aim={'ÀGæÍIÿÁ LX'},done=function(a,c)return b.elapsed-c.day>=150 end},
{x={'ö ßOùRfíBEíÒHıOApİÙF&=^îKáHû÷SÍFâ€” d[oKíäHâ€” úQëyCjY+HøEfíXSHĞ¢KÜRråVü.'},
o={{{'úDQŞ*òIÑÃ+'},function(a,c)a.traits.foreign,a.traits.record=nil,nil;a.home=c.cid;R('ĞŸÑ€Ğ¸ÑÑ‚Ğ°Ğ² Ğ“Ğ°Ğ½Ñ','Officer Hans',d('JÔtQ'),c.cid,60);E(a,22)end},{{'ÀGæq+Ï'},function(a)a.traits.record=nil;a.cash=a.cash+40;E(a,10)end}}}},
land={t={'Ğ—'},{x={'Ğ‘wíM àqrN*$140FYCLCÁKrZdHıGAioKÙFÃSMHşu d[@*ûĞ—õ jÆÕõHøA=^îßü.'},
o=au,start=function(c,e)c.home=e;c.cid=ay(e,1,function(m)return m.class>=2 end)end,aim={'÷Oæ+ E$70 (ÊìûĞ‘ü)'},done=function()return bk()<=70 end},{x={'ÀoM PéD LHĞ§NÜ LCLÁK+GFBÛpQKJH÷uBîKqpAByQ*ÍBDSCÒFDKô.'},o={{{'ÀèËLÈqA$60'},function(a,c)a.cash=a.cash+60;c.n=1;L(c.home,-8)end},
{{'÷ÖJIñu^BZdQŞRÅ'},function(a,c)c.n=2;a.energy=D(5,a.energy-15);L(c.home,20);a.cash=a.cash+25 end},{{'ú'},function(a,c)c.n=3;E(a,6)end}},aim={'ØİI+ LVDõ'},done=function()return bk()<=0 end},
{x={'Ğ‘àqrNRfñÓHöÍV^ BÒP ZKCGÉ^FÃBBuHøACîKñuê^MT*ûĞ h~YS?ü'},
o={{{'Ğ£'},function(a,c)R('Ğ¡Ğ°ÑˆĞºĞ° Ñ Ğ¼ĞµĞ¶Ğ¸','Sasha from next door',d(' '),c.home,60);x.gainCraft(a,8,10);E(a,22)end},{{'úİIPIrñu'},function(a,c)aJ(c.home,{econ=8,care=1,left=1,total=0});ai.refresh();L(c.home,30);a.hasRec=true end}}}},
legacy={t={'Ğ˜~&ï'},{x={'ö ÿCDyAÁ DMITwÈ*êFJÁTFUJItUåHøAò[^DJOùCeC~BX GOFMCîHÚFUJIMFWAfÁ Æ+S.'},
o={{{'ØÄËòÒ^h'},function(a)E(a,8)end},{{'Ğ£JIUJIÖJV'},function(a,c)c.n=1 end}},start=function(c,e)c.cid=e end,aim={'öDË&V*iJiË10 =Î'},done=function(a,c)return aB(a,c,10)end},
{x={'øAÓùCeräV@ äoHûú×ÓùHĞ˜ LXTHĞ¯RqèSPõ +h DMŞFÁ ÖJëiQüHúÛGUŞéTàjBioKrY+.'},
o={{{'ö '},function(a)a.cash=a.cash+22 end},{{'ÚÆæJTËEÆÈ'},function(a)E(a,16);a.hasRec=true end}},aim={'ÀGæLXA[^õ'},done=function(a,c)return b.elapsed-c.day>=150 end},
{x={'Ğ¢Óì&ïBLPHĞœDN JeUFTWCRÇË&V[*Ç=FeC@BÖHĞœÅAQK&e.'},
o={{{'ú '},function(a,c)L(c.cid,12);E(a,25)end},{{'Ğ¢ Á'},function(a)E(a,14);x.gainCraft(a,16,6)end},{{'úäæäzõ'},function(a)E(a,18)end}}}},second={t={'öZG^J'},
{x={'öGApİÄIAVHö Tàj$11 BJTHøJPITM &ÆÿO*ûÀNÒ^Íù ÇÔÁüHĞ“oFrWZİRfÎFğCÁKNÜ +G.'},
o={{{'ıÌIqBLBÄËJi'}}},start=function(c,e)c.cid=e end,aim={'úJiË4 =Î'},done=function(a,c)return aB(a,c,4)end},{x={'Ğ“oAíÁ Võ EÁWHûÀyK=ÎõFLI$30HĞ¢fCYFwWqjÿÁ üHúÛjioKtÊp.'},o={{{'ößIÁZwB$30'},function(a,c)a.cash=a.cash+30;c.n=1
if b.rollHero(100)<=40 then b.EduLaw.openCase(c.cid,d('Ğ¥J=OCJVd'),60,21,3);b.err=d('Ğ§NÜ A~íBrÖWHøYh .')end
end},{{'ú'},function(a)a.stress=O(a.stress+10,0,100)end},{{'ÚËçwôC&Ji'},function(a,c)local s=R('Ğ“Ñ€Ğ¸ÑˆĞ° Ğ¡Ğ¸Ğ¿Ğ»Ñ‹Ğ¹','Hoarse Gregory',d('JiÔÅV'),c.cid,70);s.role=d('JiÔÅV');a.energy=D(5,a.energy-15);c.n=2 end}},
aim={'øJI26 =ÎIÅVçä'},done=function(a)return(a.weeksExp or 0)>=26 end},{x={'ö JCeRMBVõ àHö =^FÇÍEBäHĞ“JÑ„fEGCyCUHĞ§VOwÕCjL dÈÒ*~=çÑÃÖÉRZO.'},o={{{'÷ÈæàqBÒB&Óù'},function(a,c)a.traits.record=nil;E(a,c.n==2 and 30 or 20);a.hasRec=true end}}}},
house={t={'ş][õèV^Áê'},{x={'Ğ¢ÁåRfjÎBBJHú&ä@Ae]+*İAÆÄÊFtMCJDÁKNÁpFñuBäKäêFETW^fÛ+îS.'},
o=au,start=function(c,e)c.home=e;c.cid=e end,aim={'ÚOI+]E4/10 (ĞœÅEâ†’ Ğ–@Á)'},done=function(a,c)local K=bN(c.home);return not K or K.cond>=4 end},{x={'ÀX LÈù^YÊIÅìrÄàHĞ¢Áìõ IòÄMIr-ZFLÄÉ]XV^[HĞe ÕÁKAO $35HøAWïÙ ÅIÖJÉ^Ç.'},o={{{'ÀèËÄà'},function(a)a.cash=a.cash+35 end},
{{'øÄËEÇ'},function(a,c)c.n=1;E(a,8)end}},aim={'şÅB+]E8/10'},done=function(a,c)local K=bN(c.home);return not K or K.cond>=8 end},{x={'ş]îKÏF&UßŞHøAİùCäoé+GV]MÃNKézTHúÛd[SFÃLM &ñGwUFBÆKLUItMCßIÌ.'},o={{{'ÚäæáO'},function(a,c)E(a,25);if c.n==1 then R('Ğ“Ğ¾ÑĞ¿Ğ¾Ğ´Ğ¸Ğ½ Ğ.','Mr N.',d('zR^Áê'),c.home,75);a.cash=a.cash+60 else R('Ğ“Ğ¾ÑĞ¿Ğ¾Ğ´Ğ¸Ğ½ Ğ.','Mr N.',d('zR^Áê'),c.home,45)end end}}}},
stranger={t={'Ğ§ '},{x={'öfòBJOùqrXO]ÈHĞ—ÍIYC+GeõëBYCyQHĞ¥ìVBpÄMAeC~rWFBLJßIÁ jQ@EÈ.'},
o=au,start=function(c,e)c.cid=e end,aim={'÷ßI@Á BYBJi'},done=function(a)return ae.lease~=nil and b.Jobs and b.Jobs.current~=nil end},{x={'øAİCfMBèÌõ ÇHĞ–hÿ&rÇÁW]SÔPIBjÏÔñSQ*zBGQHöfBõ Íù Yp.'},o={{{'úË$10 BLTQFCV'},function(a,c)if not ac(a,10)then return false end;R('ĞœĞ°Ñ€Ğ¸Ñ Ñ Ñ€Ñ‹Ğ½ĞºĞ°','Maria from the market',d(''),c.cid,66);E(a,12)end},
{{'ÚTË+G'},function(a,c)R('ĞœĞ°Ñ€Ğ¸Ñ Ñ Ñ€Ñ‹Ğ½ĞºĞ°','Maria from the market',d(''),c.cid,35)end},{{'À '},function(a)a.mood=D(0,a.mood-10)end}},aim={'úJiË26 =Î'},done=function(a)return(a.weeksExp or 0)>=26 end},
{x={'Ğ§VOwÆÁRqÑ„@õRFÜ êFBÆÌ LHĞ—Aïõ ñuìÆ@FWZİ^áFjpUtùhÙHöfiU@BBZELZ]LÓFÃiU@Bjà.'},
o={{{'ú'},function(a)a.traits.foreign=nil;E(a,25)end}}}},sibling={t={'÷'},{x={'örJPBEJÉ]Wo+JFWAe]EôHúK=Á DMILÈ&iİBrPOùHÀoõê^tJOŞédèC{c}.'},o=au,start=function(c,e)c.cid=ay(e,2);c.cid2=ay(c.cid,3)end,aim={'şËEe*{c}'},done=function(a,c)return aa(c.cid)end},
{x={'ĞeorTáÔdÈ[:RÕËjLÈVHøADyCq=çD^á^BîìÎ ELZT.'},o={{{'ş $10'},function(a,c)if not ac(a,10)then return false end;c.cid=c.cid2 end},
{{'ãÖJIqÎAAh'},function(a,c)a.energy=D(5,a.energy-35);x.gainCraft(a,11,4);c.cid=c.cid2 end},{{'ãTËEiİå'},function(a,c)c.cid=c.cid2
if(a.stats[5]or 5)<6 then a.stress=O(a.stress+12,0,100);b.err=d('úÛyM +dHÚZRÁ Ciİ TÑ„.')end
end}},aim={'ĞÇrÅ*dè {c}'},done=function(a,c)return aa(c.cid)end},{x={'şïIiİAhÿ&RBGHöfyALTMBiİåHú&AtWQF+çÇPAÿTBBÒ=AZzõ LÈqPOù.'},o={{{'úDQë+]r='},function(a,c)R('Ğ¡ĞµÑÑ‚Ñ€Ğ° ĞĞ¸Ğ½Ğ°','Sister Nina',d('eAÅJ'),c.cid,90);E(a,35)
a.noKin=nil;a.home=c.cid;ae.syncHousing()b.err=d('Ğ£ ÅfÅIWQAR*@ÁéÑZ]dèCòIÍQV.')end},{{'ÀÄËz z'},function(a,c)R('Ğ¡ĞµÑÑ‚Ñ€Ğ° ĞĞ¸Ğ½Ğ°','Sister Nina',d('eAÅJ'),c.cid,85);E(a,25);a.cash=a.cash+25 end}}}},
}local function aT(y)local c=i.s or{}local m=n.Cities()[c.cid or 0]return(u(y):gsub('{c}',m and n.title(m)or'?'):gsub('{n}',tostring(c.n or'')):gsub('<([^<>|]*)|([^<>|]*)>',b.person and b.person.sex==2 and'%2'or'%1'))end
function i.def()return i.s and a1[i.s.id]end
function i.chapter()local A=i.def();return A and A[i.s.ch]end
function i.whyTown(e,as)local F=''for C,z in ipairs(i.mods)do
if z.cid==e and(z[as]or 0)~=0 then
F=F..(z[as]<0 and d(' Ğ“è ÿÁ jJ@ëKu.')or d(' ÚÏEBZFÃÎMBÒ.'))
end
end
for C,o in ipairs(v.here(e))do
if(Y[o.k][as]or 0)~=0 then F=F..' '..u(Y[o.k].t)..'.'end
end
return F
end
function i.start(M,e)if not a1[M]then i.s=nil;return end
i.s={id=M,ch=1,day=b.elapsed or 0,wk=0,pend=true}
if a1[M][1].start then a1[M][1].start(i.s,e)end
i.pending=true
end
function i.check()local c,a=i.s,b.person
if b.jailed and b.jailed()then return false end
if not c or c.ended or c.off or c.pend or not a or not a.alive then return false end
local s=i.chapter()
if not s or not s.done or not s.done(a,c)then return false end
c.ch=c.ch+1;c.pend=true;i.pending=true
b.dirty=true
return true
end
function i.choose(f)local c,a,s=i.s,b.person,i.chapter()if not c or not c.pend or not s then i.pending=false;return end
local I=s.o[f]
return G.tx(function()if I[2]and I[2](a,c)==false then return false end
c.pend=false;i.pending=false
c.day,c.wk=b.elapsed or 0,a.weeksExp or 0
b.log(u(i.def().t),u(I[1])..'.')if not s.done then
c.ended=true
b.log(u(i.def().t),d('Ğ˜îo~pWóY.'))
end
return true
end)end
function i.aimText()local c,s=i.s,i.chapter()if not c or not s then return nil end
if c.ended then return d('Ğ˜îo~pWóY.')end
if c.pend then return d('Ğ–ÁKeçÇO')end
return aT(s.aim)
end
local function cV()local g=0;for C,s in ipairs(aq.contacts)do if(s.trust or 0)>=55 then g=g+1 end end;return g end
local bd={{{'÷ '},{'tG]ñîOF8/10'},function()local J=0;for C,k in ipairs(ae.allProps())do J=D(J,k[2].cond)end;return J,8 end},
{{'$2000  '},{''},function(a)return D(0,a.cash),2000 end},{{'şÈ]OïSU'},{'ÖJeOC4  4'},function(a)return a.edu or 1,4 end},{{'ĞœDN [çÎ'},{'õCÇÍE75/100'},function(a)local J=0;for C,y in pairs(a.crafts or{})do J=D(J,y)end;return J,75 end},
{{'ĞœÑ '},{'Luæ&ÒJ'},function()return b.Politics and b.Politics.mayorCid>0 and 1 or 0,1 end},{{'ÀßNEz'},{'+ïCK55'},function()return cV(),5 end},
{{'Ğ£ '},{'LËt12 LPO'},function()return#aq.visitedCityIds(),12 end},{{'Ğ—'},{'[Á ÎErÇ~ù'},function()local J=0;for C,V in ipairs(b.Biz and b.Biz.firms or{})do if not V.illegal then J=D(J,V.level or 1)end end;return J,3 end},
{{'Ğ—yiCzê'},{'10 zÉ Î &BÜ'},function()return b.Hands and b.Hands.three or 0,10 end},{{'Ğ¢ŞA+G'},{'5000 éÇ BÒÜÕ'},function()return b.Runs and b.Runs.km or 0,5000 end},
}i.GOALS=bd
function i.goalTitle()local ar=bd[i.goal];return ar and u(ar[1])or nil end
function i.goalProgress(t)local ar=bd[t or i.goal];if not ar then return 0,1 end;return ar[3](b.person)end
local function cA(a,aj)if i.goal==0 or i.goalDone then return end
local l,J=i.goalProgress()if l>=J then
i.goalDone=true
E(a,25)local cd=d('Ğ¦PIB+DÌÙ*')..i.goalTitle()..'!'b.log(d('Ğ¦'),cd)if aj then aj.stopReason=cd end
end
end
function i.epitaphLine()
local F={}if i.goal>0 then F[#F+1]=d('Ğ¦ û')..i.goalTitle()..(i.goalDone and d('ü +DÌÙ')or d('ü DMIZ'))end
if i.s and i.s.ended then F[#F+1]=d('îo~û')..u(i.def().t)..d('ü +SAEWù')end
return#F>0 and(table.concat(F,', ')..'.')or nil
end
local function b8(e)local N=b.Jobs and b.Jobs.current;return N and N.cid==e and N or nil end
local function aY(e,g)for C,s in ipairs(aq.contacts)do if s.cid==e then s.trust=O((s.trust or 20)+g,0,100)end end end
local b_={{'À'}}Y={epidemic={weeks=5,care=-2,econ=-4,ill=25,t={'Ğ­'},x={'ö dèC{c} yõKùPB+àHĞ‘yOùAòL=YF&ï Ê[RÄKpêHĞ“[ßFÑÃ&Íù.'},
e={'Ğ ÄwpyUIYVçÒHÚÏõKZDFñÛL İ^BD^dè.'},o={{{'Ğ‘NŞ*pDÄITD[]($6)'},function(a)if not ac(a,6)then return false end;a.meds=(a.meds or 0)+1 end},
{{'ÚÏËtyOùC(25 @)'},function(a,o)if a.energy<30 then b.err=d('øCQÔ@.');return false end;a.energy=a.energy-25;x.gainCraft(a,12,6);aY(o.cid,8);L(o.cid,10);if b.rollHero(100)<=30 then a.illness=D(a.illness or 0,1)end end},
{{'Ğ–æTw@'}}}},harvest={weeks=8,land=true,food=1,t={'ø'},x={'ö DJj=GHĞ¥ +GÔrT]pÉ]ÁFtN ÇKW.'},
e={'Ğ•A&$1éhI+GFÆéÊTéLZAJA+G.'},o={{{'ØDÄ*3 ìA$6'},function(a)if not ac(a,6)then return false end;a.rations=(a.rations or 0)+3 end},{{'ÀNUNU'}}}},
strike={weeks=2,econ=-8,job=true,t={'ØîT'},x={'ãCdèA{c}RB&ÈÿHĞ¢ÇõKíêHöBñğùfîKRGKBißFåALÁCÒ.'},
e={'ö pLKBñuFB.'},o={{{'Ğ‘îËÅC(=Î~Ü =)'},function(a,o)local N=b8(o.cid);aY(o.cid,10)if N then N.shiftsDone=0;if b.rollHero(100)<=60 and(N.raises or 0)<3 then N.basePay=(N.basePay or N.weeklyPay)+3;N.raises=(N.raises or 0)+1;N.weeklyPay=b.Jobs.effectivePay(a,N.basePay,N.craftId);b.err=d('Ğ¥ : +$3  õ.')else b.err=d('Ğ¥ÛjD@.')end end
end},{{'Ğ    (+$8)'},function(a,o)a.cash=a.cash+8;a.energy=D(0,a.energy-15);aY(o.cid,-12)end},{{'÷TQëyÉ'},function(a)a.stress=O((a.stress or 0)+6,0,100)end}}},building={weeks=10,econ=14,t={'Ğ‘y~DGT'},
x={'ö dèC{c} YMBDGS*ÌKPFÜKêFïÿwpÄeÔô L.'},e={'öT^yFQK.'},
o={{{'À    (+$9, 25 )'},function(a)if a.energy<30 then b.err=d('øCQÔ@.');return false end;a.energy=a.energy-25;a.cash=a.cash+9;x.gainCraft(a,4,3)end},{{'Ğ£'}}}},
fair={weeks=1,econ=4,biz=1.3,price=0.85,t={'Ğ¯'},x={'ö dè {c} íMAàTHızPF+Ò^pFZdùfoáKYò.'},
e={'øuPõ ZefFA[Á ÎEÆÕÁKy.'},o={{{'ÚßIKB($4)'},function(a,o)if not ac(a,4)then return false end;E(a,18);aY(o.cid,3)end},
{{'ö    (+$7, 18 )'},function(a)if a.energy<22 then b.err=d('øCQÔ@.');return false end;a.energy=a.energy-18;a.cash=a.cash+7;x.gainCraft(a,9,3)end},{{'À '}}}},
flood={weeks=6,clean=-3,econ=-6,t={'À'},x={'öXALÊIAVHö OO eM dèA{c} ÊeõKÊBBpİ.'},e={'öXAYFyUIKáÿ.'},
o={{{'øæBrÍW](22 @)'},function(a,o)if a.energy<26 then b.err=d('øCQÔ@.');return false end;a.energy=a.energy-22;aY(o.cid,8);L(o.cid,12);o.left=D(1,o.left-3)end},{{'÷Ë[Bÿ'}}}},
crisis={weeks=20,land=true,econ=-14,t={'ı'},x={'Ğ‘BpİBïB&hFLZ]&=ÎõHĞ“UfKXGF×q zAîKNu.'},
e={'ÀEô^DJjhCeT^BOCMeFíN×&ßIÍù.'},o={b_}},boom={weeks=16,land=true,econ=10,t={'Ğ¥GCÇY'},x={'ØXfL@BpTf&XRòÁHşC[fíYõ*DMEó.'},
e={'ÀEDJjyCJifBÒCMe.'},o={b_}},war={weeks=44,land=true,econ=-8,food=1,t={'ö'},x={'Ğ£G] ÇÆZGt&ÈÿBdèA{c}RÅEBpd[@ GÉ^dÈHĞ“JOùqòB&JUHúNuBAyõRDG@ÄIJFó]Û+d[@.'},
e={'Ğ•A+GFJifhHĞœğÛBhÿÛíeõHıÃLuSFä=K×NÜ VçÍù.'},o={{{'Ğ–ËLÅê'},function(a)if x.age(a)<=50 and not(b.Politics and b.Politics.mayorCid>0)then b.Scene.push('draft',{})end end},
{{'Ğ£B+G[ù'},function(a)if x.age(a)>50 then b.err=d('ö]TM*û÷FiùHĞ‘ÜRü.')else b.Scene.push('draft',{})end end},{{'÷ÖJILB&Ñ„GK($5)'},function(a,o)if not ac(a,5)then return false end;aY(o.cid,6);L(o.cid,6)end}}},
}v.KINDS=Y
local function aK(o,e)if o.cid==e then return true end
local m=n.Cities()[e or 0]return o.co~=nil and m~=nil and m.country==o.co
end
local function cj(e,as,ag)local w=ag or 0
for C,o in ipairs(v.list)do
local f=Y[o.k]
if f and f[as]and aK(o,e)then w=w+f[as]end
end
return w
end
function v.illnessRisk(e)return e and cj(e,'ill')or 0 end
function v.foodExtra()local e=n.S(b.hero);return e and S(2,cj(e,'food'))or 0 end
function v.priceMult(m,c1)
local z=1
for C,o in ipairs(v.list)do
if aK(o,m.id or 0)then
local f=Y[o.k]if f.price then z=z*f.price end
if f.food and c1==1 then z=z*1.5 end
end
end
return z
end
function v.bizMult(V)local z=1
for C,o in ipairs(v.list)do if Y[o.k].biz and aK(o,V.cid)then z=z*Y[o.k].biz end end
return z
end
function v.here(e)local F={}for C,o in ipairs(v.list)do if aK(o,e)then F[#F+1]=o end end
return F
end
function v.title(o)return u(Y[o.k].t)end
function v.effect(o)return u(Y[o.k].e)end
local function cB(m,A)
local e,aS=m.id or 0,0
local l={care=0,clean=0,safe=0}for C,z in ipairs(i.mods)do
if z.cid==e then
local f=(z.total or 0)==0 and 1 or D(0,z.left)/z.total
for w in pairs(l)do l[w]=l[w]+(z[w]or 0)*f end
aS=aS+(z.econ or 0)*f
end
end
for C,o in ipairs(v.list)do
if aK(o,e)then
local f=Y[o.k]for w in pairs(l)do l[w]=l[w]+(f[w]or 0)end
aS=aS+(f.econ or 0)end
end
for w,y in pairs(l)do if y~=0 then A[w]=O(_((A[w]or 5)+y),1,10)end end
m.econMod=aS~=0 and _(aS)or nil
end
function v.spawn(ab,e)
local f=Y[ab]local m=n.Cities()[e]local o={k=ab,cid=not f.land and e or nil,co=f.land and m.country or nil,left=f.weeks}v.list[#v.list+1]=o
if ab=='war'and b.Past then b.Past.warStart(o)end
local c7=not(b.jailed and b.jailed())and(n.S(b.hero)==e or(f.land and n.C(b.hero)==m.country))
local ba=f.land and n.title(n.Countries()[m.country])or n.title(m)b.log(d('÷'),u(f.t)..' Â· '..ba..'.')v.news=u(f.t)..': '..ba
if c7 then v.pending=o;o.seen=e end
ai.refresh()return o
end
local function dd()
local e=n.S(b.hero)local bi=n.Cities()if not e or bi[e].ghost or b.rollHero(100)<=30 then
for C=1,12 do local w=b.rollHero(#bi);if not bi[w].ghost then e=w;break end end
end
if not e then return end
local m=bi[e]local ad={'epidemic','building','fair','fair','harvest'}
if b8(e)and m.class>=2 then ad[#ad+1]='strike';ad[#ad+1]='strike'end
local cm=false
for A=1,6 do local ce=n.near(m.cells[1],A);if ce and n.W(ce)~=nil then cm=true end end
if cm then ad[#ad+1]='flood'end
if b.Past and b.Scene.dice(9)==1 and not b.Past.recentWar(m.country,12)then ad={'war'}end
if#ad>1 and b.rollHero(4)==1 then ad[#ad+1]='crisis';ad[#ad+1]='boom'end
for C=1,4 do
local ab=ad[b.rollHero(#ad)]local b3=ab==v.last
for C,o in ipairs(v.list)do if aK(o,e)and(o.k==ab or(Y[ab].land and Y[o.k].land))then b3=true end end
if not b3 then v.last=ab;v.spawn(ab,e);return end
end
end
local function bZ(a,aj)local bh=false
for t=#v.list,1,-1 do
local o=v.list[t]o.left=o.left-1
if o.left<=0 then
table.remove(v.list,t);bh=true
if o.k=='war'and b.Past then b.Past.warEnd(o)end
if aK(o,n.S(b.hero))then b.log(d('÷'),u(Y[o.k].t)..d(': Á .'))end
end
end
for t=#i.mods,1,-1 do
local z=i.mods[t]if(z.total or 0)>0 then
z.left=z.left-1
if z.left%8==0 then bh=true end
if z.left<=0 then table.remove(i.mods,t);bh=true end
end
end
if bh then ai.refresh()end
if a.alive and(b.elapsed or 0)>=v.next and not v.pending and not b.noEvents then
v.next=(b.elapsed or 0)+18+b.rollHero(24)dd()if v.pending and aj then aj.stopReason=u(Y[v.pending.k].t)..'.'end
end
cA(a,aj)end
function i.pickTown(ah)local I=aC[b.originPick or 1]if not I then return nil end
if I.native and not I.pick then return ah[b.rollHero(#ah)],true end
if I.foreign then
local b7=b.person and b.person.home
for C=1,20 do
local s=ah[b.rollHero(#ah)]
if not b7 or n.Cities()[s].country~=(n.Cities()[b7]or{}).country then return s,false end
end
end
return I.pick and I.pick(ah)or nil,I.native
end
function i.begin(a,e)local I=aC[b.originPick or 1]or aC[1]i.origin=b.originPick or 1
if I.foreign and a.home==e then
for M,m in ipairs(n.Cities())do if not m.ghost and m.country~=n.Cities()[e].country then a.home=M;break end end
end
if b.Past then b.Past.compose(a,e,I.id)end
if I.go then I.go(a,e)end
if b.Past and b.Past.noDad(I.id)then a.noDad=true end
ae.syncHousing()if#i.mods>0 then ai.refresh()end
local ak=x.age(a)local dg=({plain=1,lame=1,face=1,deaf=1,lungs=1,debt=1})[I.id]and a.startCid==a.home
if dg then b.Jobs.begin(a,e,(ak<20 and 45 or ak<25 and 70 or ak<62 and 90 or 45)-(I.id~='plain'and 25 or 0))end
if not b.noStory then i.start(I.story,e)end
end
local function cK()b.header(d('÷'))b.text(16,66,d('÷ óçYÁëÑA? öNSCDGå.'),448,18)local l,J=b.pager(662,#aC,7)for f=l,J do
local I=aC[f]local h=96+(f-l)*80
local aV=(b.originPick or 1)==f
b.card(8,h,464,74,function()b.originPick=f end)if aV then b.box(11,h+3,458,68);b.box(12,h+4,456,66)end
b.bold(20,h+10,(aV and'â— 'or'')..u(I.t),440,21)b.text(20,h+42,u(I.d),440,17)end
b.btn(8,722,148,66,d('ø'),b.back)
b.btn(164,722,308,66,d('ø '),function()G.mods.ui_shell.startLife()end)end
local function cO()local c,s=i.s,i.chapter()if not c or not c.pend or not s then i.pending=false;b.screen=n.S(b.hero)and'place'or'map';return end
b.header(u(i.def().t),d(' ')..c.ch..d('  ')..#i.def())local h=92
if c.ch==1 and b.Past then
local C,al=b.Past.ruinText(c.home or c.cid)if al then h=b.wrap(al,h,444,28)+14 end
end
h=b.wrap(aT(s.x),h,444,30)+24
for f,I in ipairs(s.o)do
b.btn(8,h,464,68,u(I[1]),function()if i.choose(f)then b.screen=n.S(b.hero)and'place'or'map'end
end)h=h+78
end
if not(c.ch==1 and#s.o==1)and s.done then
b.btn(8,h+10,464,54,d('úÈæîoõ'),function()c.off=true;i.pending=false;b.screen=n.S(b.hero)and'place'or'map'end)
elseif c.ch==1 then
b.btn(8,h+10,464,54,d('Ğ–æÜ õU'),function()c.off=true;i.pending=false;c.pend=false;b.screen=n.S(b.hero)and'place'or'map'end)end
end
local function cI()local a=b.person
local c,s=i.s,i.chapter()
b.header(d('Ğ˜îo~BùP'),i.originTitle())local h=76
if c and s then
b.bold(16,h,u(i.def().t),448,22)h=b.wrap(aT(s.x),h+32,444,23,7)+6
if not c.pend then
b.line(14,h,466,h)h=b.wrap(d('÷: ')..i.aimText(),h+8,444,26)+8
end
if c.off then
b.btn(8,h,464,56,d('öNÌëwîo'),function()c.off=false;if c.pend then i.pending=true;b.screen='story'end end)h=h+64
elseif not c.ended then
local bA=c.cid and not aa(c.cid)and s.aim and u(s.aim):find('{c}',1,true)
if bA then
b.btn(8,h,228,56,d('ÚTË&T'),function()b.sel=n.cityHex(c.cid);b.center=b.sel;b.layerKey=nil;b.screen='map'end)end
b.btn(bA and 244 or 8,h,bA and 228 or 464,56,d('úÈæîoõ'),function()c.off=true end)
h=h+64
end
end
for C,ck in ipairs(i.traitLines(a))do
if h<520 then
b.bold(16,h+4,ck[1],448,19)h=b.wrap(ck[2],h+30,444,22)+6
end
end
if i.goal>0 then
local l,J=i.goalProgress()b.bold(16,h+8,d('Ğ¦PIO*')..i.goalTitle()..(i.goalDone and d(' s+DÌÙ')or''),448,20)
b.box(16,h+40,330,18)b.ink(18,h+42,Z(326*O(l/J,0,1)),14)b.text(354,h+38,b.num(Z(l))..' / '..b.num(J),110,18)h=h+68
end
b.btn(8,S(620,h+6),464,56,i.goal>0 and d('÷ ù')or d('öJIùPIO'),b.go('goals'))
b.bottom(b.go('deals'))end
local function cJ()b.header(d('Ğ¦ '),d('Ğ•ÁRLK&Lu=^DJOù'))for t,ar in ipairs(bd)do
local h=70+(t-1)*61
local l,J=i.goalProgress(t)b.card(8,h,464,57,function()i.goal,i.goalDone=t,false;b.dirty=true;b.screen='fate'end)
if i.goal==t then b.box(11,h+3,458,51)end
b.bold(20,h+7,u(ar[1]),320,20)b.text(20,h+32,u(ar[2]),320,17)b.text(346,h+18,b.num(Z(l))..' / '..b.num(J),118,18,true)end
b.bottom(b.go('fate'))end
local function cR()local o=v.pending
if not o then b.screen=n.S(b.hero)and'place'or'map';return end
local f=Y[o.k]local e=o.cid or o.seen or n.S(b.hero)or 1
local m=n.Cities()[e]b.header(u(f.t),o.co and n.title(n.Countries()[o.co])or n.title(m))local h=b.wrap((u(f.x):gsub('{c}',n.title(m))),92,444,30)+14
b.line(14,h,466,h)h=b.wrap(u(f.e),h+12,444,26)+20
for C,I in ipairs(f.o)do
b.btn(8,h,464,68,u(I[1]),function()local cG=G.tx(function()if I[2]and I[2](b.person,{cid=e,left=o.left})==false then return false end
v.pending=nil
return true
end)if cG then
local Q=b.Week and b.Week.lastReport
b.screen=Q and not Q.seen and'week_report'or(n.S(b.hero)and'place'or'map')
end
end)h=h+78
end
end
local function aH()i.s,i.pending,i.goal,i.goalDone,i.mods,i.origin=nil,false,0,false,{},1
v.list,v.pending,v.next,v.news,v.last={},nil,25,nil,nil
end
G.reg('story',{pickTown=i.pickTown,
begin=i.begin,city_mod=cB,day_step=function(a)if a and a.traits and a.traits.shell then a.stress=O((a.stress or 0)+2,0,100)end
i.check()end,week_end=bZ,reset=aH,extra=function()return{o=i.origin,s=i.s,g=i.goal,gd=i.goalDone,m=i.mods,e=v.list,n=v.next,w=v.news,l=v.last,p=v.pending and v.pending.k,ps=v.pending and v.pending.seen}
end,setExtra=function(w)aH()i.origin,i.s,i.goal,i.goalDone=w.o or 1,w.s,w.g or 0,w.gd or false
i.mods,v.list,v.next,v.news,v.last=w.m or{},w.e or{},w.n or(b.elapsed or 0)+25,w.w,w.l
if not aC[i.origin]then i.origin=1 end
if i.s and not a1[i.s.id]then i.s=nil end
for t=#v.list,1,-1 do if not Y[v.list[t].k]then table.remove(v.list,t)end end
for C,o in ipairs(v.list)do if o.k==w.p then v.pending=o;o.seen=w.ps end end
i.pending=(i.s and i.s.pend and not i.s.off)or false
end,deal_cards=function(an)local c=i.s
if c and not c.ended and not c.off then
an[#an+1]={u(i.def().t)..': '..i.aimText(),function()b.screen=c.pend and'story'or'fate'end}end
if i.goal>0 then
local l,J=i.goalProgress()an[#an+1]={d('Ğ¦: ')..i.goalTitle()..' Â· '..(i.goalDone and d('+DÌÙ')or(b.num(Z(l))..' / '..b.num(J))),b.go('fate')}
else
an[#an+1]={d('Ğ¦PIBjÒJY'),b.go('goals')}end
for C,o in ipairs(v.here(n.S(b.hero)or 0))do
an[#an+1]={u(Y[o.k].t)..d(': ÿÁ ')..o.left..d(' .'),function()b.err=u(Y[o.k].e)end}
end
end,screens={origin=cK,story=cO,fate=cI,goals=cJ,world_event=cR},})
end
do
local b=G.V
local Z,S,D,_,O=G.math.fl,G.math.min,G.math.max,G.math.round,G.math.clamp
local d,a9=b.L,b.roll
local n,ai,aq,x=b.World,b.Civic,b.Know,b.Hero
local p={issues={},view=nil,mon=0,plan=nil,gap=3,recent={},rng=1}
local cp=6
local function U(g)p.rng=(p.rng*16807+11)%100003
return 1+Z(p.rng/7)%g
end
local function u(y)return y and d(y[1],y[2])or''end
local function cb(cE)local C,z,h=b.future(cE or 0);return h*12+z end
local cq={{''},{'Ñ„'},{''},{''},{''},{'õ'},{'õ'},{''},{''},{''},{''},{''}}
local function a5(g)return u(cq[(g-1)%12+1])..' '..Z((g-1)/12)end
local b0={{'Ğ£hORÅO'},{'Ğ“ '},{'÷[XVCÈ['},{'ø '},{'şGÉ^Óî'},{'ÀJÒ^ñu'}}
local function cf()return u(b0[a9((n.C(b.hero)or 1)*13,5,#b0)])end
local cw={{{'{l} B{k} LKEJOù'},{'ıÄ~{n} =^NÔzó^HĞ£ T+^îGf[^zó^B[B.'}},
{{'ÀXÄÛ+d[ EZd'},{'{l} B{k} O@BLÓf&N×B[HĞœODfLMBzBBòMBLÑ„P.'}},
{{'ĞœD qdèA{a} iİ'},{'÷G@B{n} UFhqÇMBe:éòÒ^J VOùfTMÄI.'}},{{'øX=OC&õ'},{'{k}:RXAÊF×{n} NhIDMÄIÜ POùH÷ÖJõKXqBL.'}},
{{'Ğ­uùRNÌÊ'},{'Ğ£ÁÉC dèA{a} ÄMBÇO^JFAYB{n} WXùtBXVçiPOT.'}},{{'ÀNPÁKNÜ dİ'},{'Ğ›ÁùALÊItdèC{a} BPAtdèC{b}HĞ“[SFïRÁ LÿUŞéÊ+.'},1910,1960},
{{'ãE+EEJ'},{'{l}*òILXqYõKJFAjNÜ =ÎõH÷ÙoBjïKBZqBzd.'},1922,1950},
{{'Ğ¢PéT+]'},{'{l}*&òÒ^LTédèC{a} íBE[BDFLTBBT.'},1950,1970},{{'÷OwY dÈ['},{'Ğ¯åõ ZåRÎBY dGÕB{a} B{b}HĞDGV]ÆKyCj[OIqVõ.'},1957,1985},
{{'ĞœfSõKDÇCõ'},{'ö WZCdèA{a} Lä@BWõNHĞ‘MN ÖM dF×ZEEÖu.'},1965,1999},
{{'ĞœéXV^U'},{'{l} LõáÔWfwNUHÀNÒ]ÄÏ]óOBLÆ@BiOIGê.'},1995,2100},
{{'Ğ£G^Ü ÇW+'},{'{k} ÖJÔHĞ“[KûVMVüFAKÅÛÑÃÒ~LM.'}},{{'øhEäGCV'},{'Ğ£ NALBXåFWZG^{n}RWHøAjM pÏwÜ õá.'}},
{{'Ğ‘hùfKNÜ {a}'},{'{k}*&ôïC=LWVHĞ–SPBiİBWqL V BeK ENu.'}},{{'Ğ›TDEÆïV'},{'öJBdèA{a} áKTPI[CDÇHĞTBÆŞKjåËÁ J.'}},
{{'Ú &ÊÕ'},{'Ğ“è {b}*dPE{n} GtrNDõHĞ›õRPFîGR=rWABT.'}},{{'Ğ—'},{'{l}*&{n} ÌfDMEVHÀUBdèA{a} ÆPBefBÖÎÄ.'}},
{{'øe~PÜY~+G'},{'Ğ˜hNfÌKÓOõéîGqdèA{b}HúÿõKA{n} UFJCõŞ.'},1900,1975},}local cu={{{'ĞœOD Áéiäå'},{'{l}*íV^YMB+GHĞ—+GÒ^z=ù ODAÎAëÈÿ.'}},
{{'ÀÊhKL@ EJ'},{'úğMBM &YHÀoB{n} LJ[FA]pWÛLNÓ.'}},{{'ĞœÑ dèA{a} ÖÿÔÑ„Ù'},{'{m} ÖÿÔç{n}-^X LHĞ¢zfğCíÜÓFXfLìU.'}},
{{'ÀGïìtJ'},{'Ğ“è {a}:éTjjQÔ= B{n} DH{m} d[SFÃD~YŞ.'}},{{'Ğ¨WfLáKh'},{'{l}*&óOBÒÎ@BGCyHĞ£SP~ÆŞKÿÁ BP.'}},
{{'÷L EÉ ùY'},{'úBiKÁõ ùhFzC[XÌõHÀTBdèA{a} iKÒQŞ.'}},{{'öfÜ =ÕVD'},{'Ğ“è {b}*Lu@ ZFÃO +GH÷òOwÖÿM OIÁ +.'}},
{{'Ğ–hÿÉéñU'},{'Ğ“è {a}:RòÒC{n} ñUOùHøAò[]CpuOBYBÆ^õÔO.'},1900,1965},
{{'øe~Ñ„ALÓù'},{'{l}*dùR[CyHĞ–ÓBdèA{b} +[É*DME×MT.'}},{{'÷JÿõKVOW'},{'ş~ÑZçñÕÛWSÔ {n} iÎHúÎfğCÆŞKLÏÿOW.'}},
{{'ØWÛE='},{'Ğ“è {a}*LCÍßBNAP~UHĞ¥ ÇUzÔÁLZ.'}},{{'÷uBÖhÄILÊ'},{'{l} B{k} VAJdeoeõHÚfğCJB{n} éêFÁKOóÉ.'}},
{{'Ğ‘ - '},{'Ğ“è {b}*ùhqLB[Høè íÁ ŞéJFùhRNÌÓ.'}},{{'ÀßOwÜ O'},{'Ğ“è {a} Lä@ G[çOTHĞ§^FÇKWÄ~NÜ {n} Íù.'}},
}local a0={{{'ıÁ JÛäGî'},{'şN~L dG+]{a}*WÁ YJ yCdÈñFó]ÖAñòOTHĞ–MÖ LìU.'}},{{'Ğ§f&jKYp'},{'Ğ“è {a} LyXP &{n} áñHĞœDN ÇÔQqAT.'}},
{{'Ğ   ù'},{'Ğ wYÁéÿCÖzMVCWùHĞ–&MA[ÁFİquîKJd[.'}},{{'ÀoJwTMëîG'},{'Ğ“è {b}*P~Ñ„AMAÆ {n} =ÎH÷ZG Á BX@éÆD=.'}},
{{'Ğ¢AyCP'},{'öÜB&àåédè {a}Fj+ÜÓ:é=^LP@ÄI.'}},{{'ş]òuÌBVõ'},{'Ğ“è {b}*ÛÌ &XV^ÓùFÆÌë&zdH÷uByáKBõŞ.'}},
{{'Ú^M LTpO'},{'÷ dèA{a}RM ùHú&YMA[JFõ B{n} =@É È.'}},{{'÷à~ÓY~e'},{'Ğ“B{n} =HĞ–O  dèA{b} LOKZEòÒ.'}},
{{'ú  '},{'ÀDRÎ {n} =FWZİCîB&ÅHĞ¢JAÙ]íÙFùfpÒ.'}},{{'ÀÄEEñGwU'},{'Ğ“è {a}*LMRz@ íYOCtõHĞÇKÆKòuËiU*ûşü.'}},
{{'Ğ£ ù'},{'Ğ“è {b}*RP G]AU^BMHĞ˜ÿKİùEEÁ Dh.'}},{{'ıKLáÔMe'},{'ĞœPOùAdèA{a} pÄMAWAtQHĞ—AÍù {n} õÛ^BBXVçLÕO.'}},
{{'÷L EÏ]äG]SP'},{'ş[CäoWtdèA{b} íõKôCEXé=ÎõH÷árÖ]ADEeùQ.'}},{{'ş  '},{'Ğ¨Á {n} ÌHÀGÑ„Íñ ÖÑŠORÁRUGFTIÖJ éå.'}},
{{'÷ÑŠP L &L'},{'Ğ–SPIdèA{a} J@ëA{n} áñHöZG^L iÕÁKÕG.'}},{{'Ğ“[ÿ^WXù'},{'ıyXù iM &[Æf{n} =FLì =çjÒÌBMìRuG.'}},
{{'öRNÌ WPÁ'},{'ö pÄCTpV*û÷×DMFÙ]XB+üHĞ¥ÛGÌ.'}},{{'Ğ¥yX@Ow&MW='},{'Ğ“è {b}*dBY@ÄIçiİQHÀGME{n} WU.'},1955,2100},
{{'Ğ“GW*Íù òh'},{'Ğ—ÁfñUõKjLærYMD[FjJIt+ B+ÅI.'}},{{'Ğ“GW*SCdD'},{'öÏ&+GF[ÏfhHĞ•BjíÁKBÃBzdFÈSÍIJ.'}},
}local bx={cw,{},cu,a0}local aZ={{{'øğfzBJzæÑ„dÛrWHÀQAJ.'},{'ÚÏ*2 F14 @F$5'},120,14,{cash=5}},{{'ÀGMAİ~ÖTHúeUë&WHøuqYJÕ.'},{'Ğ˜Q*3 F10 @'},180,10,{cash=4,stress=-4},{'÷ÖìAerYÊHĞ¥ìÊMABñMAh.'},{'÷ÖqjYÓFQEÖBÍIdè.'}},
{{'Ğ£SPI&hBÿUFWqJTËEOåHşGFrá.'},{'ÚQ*2 F6 @'},120,6,{craft={6,4},satiety=4}},{{'úÕ]Áõ uqAPê^ÇÏH÷ÙzTFòÒ^ÑÙ.'},{'øzS*2 F12 @'},120,12,{satiety=25,trust=2}},
{{'Ğ›õSPê^Q ÿÔN[HĞ yIÜ È.'},{'÷JIN[*3 F8 @'},180,8,{stress=-14,trust=3}},{{'Ğ uùBÌh PwòÄËÄw@ùHÚNRh.'},{'ÀNÄQ*3 F8 @F$4'},180,8,{cash=4,craft={15,3}}},
{{'ÀGÕõ +-XqKô yÜ=HÚBjY.'},{'ıæA$2'},30,0,{cash=-2,health=4},{'öårTwqá~r[ÁF×DMEó.'},{'úYRXHÀGÕùAğCU.'}},
{{'Ğ˜ÿqÁAtêHÀuÿ^MŞ.'},{'÷J*2 F3 @'},120,3,{stress=-10,trust=2}},}local function bG(e)local aL
for C,s in ipairs(aq.contacts)do if(not e or s.cid==e)and(not aL or(s.trust or 0)>(aL.trust or 0))then aL=s end end
return aL
end
local bv={{'health','Ğ·Ğ´Ğ¾Ñ€Ğ¾Ğ²ÑŒĞµ','health'},{'energy','Ğ±Ğ¾Ğ´Ñ€Ğ¾ÑÑ‚ÑŒ','energy'},{'satiety','ÑÑ‹Ñ‚Ğ¾ÑÑ‚ÑŒ','food'},{'stress','Ğ½ĞµÑ€Ğ²Ñ‹','stress'}}local function bz(a,B,e)local F={}local function aQ(c)F[#F+1]=c end
if not B then return''end
if B.cash then
local A=D(-(a.cash or 0),B.cash);a.cash=a.cash+A
if A~=0 then aQ((A>0 and'+$'or'-$')..math.abs(A))end
end
for C,g in ipairs(bv)do
local f=g[1]if B[f]then
local T=a[f]or 0
local aA=f=='health'and x.healthCap(a)or 100
a[f]=B[f]>0 and D(T,S(aA,T+B[f]))or S(T,D((f=='health'or f=='satiety')and 15 or 0,T+B[f]))
local A=_(a[f]-T)if A~=0 then aQ(d(g[2],g[3])..(A>0 and' +'or' ')..A)end
end
end
if B.rations then a.rations=(a.rations or 0)+B.rations;aQ(d('Á +')..B.rations)end
if B.meds then a.meds=(a.meds or 0)+B.meds;aQ(d(' +')..B.meds)end
if B.craft then x.gainCraft(a,B.craft[1],B.craft[2]);aQ(x.craftName(B.craft[1])..' +'..B.craft[2])end
if B.trust then
local s=bG(e)if s then s.trust=O((s.trust or 0)+B.trust,0,100);aQ(s.name..d('*+ïC')..(B.trust>0 and'+'or'')..B.trust)end
end
return#F>0 and' ('..table.concat(F,', ')..')'or''end
local function bj()local m=n.city(b.hero)return cb(m and(m.class>=3 and 0 or m.class==2 and-1 or-4)or-4)end
local function bH(g)for C,P in ipairs(p.issues)do if P.n==g then return P end end end
local function bJ(bS,g,c8)local av=n.Cities()for t=0,30 do
local w=a9(bS+t*7,g,#av)if not av[w].ghost and w~=c8 then return w end
end
return n.S(b.hero)or 1
end
local function bO(aW,g,cC,F)local ad,W=bx[aW],{}local h=Z((g-1)/12)for t,l in ipairs(ad)do if h>=(l[3]or 0)and h<=(l[4]or 9999)then W[#W+1]=t end end
for N=1,cC do
local t=W[(a9(aW*91,17,#W)+g*3+N*1)%#W+1]local l=bJ(g*11+aW*5+N,3)F[#F+1]={aW,'T',t,l,bJ(g*13+aW*7+N,9,l),1+a9(g*5+N,aW,8)}end
end
local function b4(g)local e=n.S(b.hero)or 1
local l={}local ap=b.Events
local aN=0
if ap then
for C,o in ipairs(ap.list)do
if aN<2 then l[#l+1]={1,'E',o.k,o.cid or 0,o.co or 0,o.left};aN=aN+1 end
end
local am=p.plan
if am and am.day>(b.elapsed or 0)and aN<2 then l[#l+1]={1,'F',am.k,am.cid};aN=aN+1 end
end
bO(1,g,3-aN,l)local aD=b.Politics
local ax=3
if aD then
if aD.mayorCid>0 then l[#l+1]={3,'H',1,aD.mayorCid,_(aD.approval[aD.mayorCid]or 55)};ax=ax-1
elseif aD.getFame(e)>=40 then l[#l+1]={3,'H',2,e,aD.getFame(e)};ax=ax-1
else l[#l+1]={3,'M',e,_(aD.approval[e]or(n.Cities()[e].support)or 56)};ax=ax-1 end
end
bO(3,g,ax,l)bO(4,g,2,l)return l
end
local function cy(l,e,b5)local ci=d('')local ca=b.Jobs and b.Jobs.findRegionalLeads(e,nil)or{}for t=1,S(5,#ca)do
local aF=ca[t]l[#l+1]={2,'J',aF.cid,aF.sample.title,aF.sample.weeklyPay,aF.count,aF.distKm}
aq.record(aF.cid,'jobs',aF.sample.title..' $'..aF.sample.weeklyPay..d('/'),ci,true,b5)end
local c_,c0=n.xy(b.hero)local bB,bC
for M,m in ipairs(n.Cities())do
if not m.ghost and ai.econState(m).id=='decline'then
local w,h=n.xy(m.cells[1]);local A=math.abs(w-c_)+math.abs(h-c0)
if not bC or A<bC then bB,bC=M,A end
end
end
if bB then l[#l+1]={2,'D',bB}end
local bW=b.EduLaw and b.EduLaw.findNearestSchools and b.EduLaw.findNearestSchools(1)or{}if bW[1]then aq.record(bW[1].cid,'edu',d('úİKOïSÔ($')..bW[1].crs.fee..')',ci,true,b5)end
end
function p.buy()local e,m,a=n.S(b.hero),n.city(b.hero),b.person
if not e or not m or m.ghost then return false,d('Ğ—ÍI=KêT.')end
local g=bj()if bH(g)then p.view=g;return true end
if a.cash<1 then return false,d('ø $1.')end
return G.tx(function()a.cash=a.cash-1
local P={n=g,a=b4(g),ad=(a9(7,3,#aZ)+g)%#aZ+1,c=e}cy(P.a,e,b.elapsed or 0)p.issues[#p.issues+1]=P
table.sort(p.issues,function(w,h)return w.n<h.n end)while#p.issues>cp do table.remove(p.issues,1)end
p.view=g
return true
end)end
local function bf(k)local av=n.Cities()local function aG(M)return av[M]and n.title(av[M])or'?'end
local function bI(M)return n.title(n.Countries()[M])end
local ab=k[2]if ab=='T'then
local P=bx[k[1]][k[3]]if not P then return'?',''end
local br=av[k[4]]local bo=br and br.country or 1
local bM=av[k[5]]and av[k[5]].country or bo
if bM==bo and#n.Countries()>1 then bM=bo%#n.Countries()+1 end
local db={a=aG(k[4]),b=aG(k[5]),m=br and ai.mayor(br)or'?',n=tostring(k[6]),l=bI(bo),k=bI(bM)}
local function aT(y)return(u(y):gsub('{(%a)}',db))end
return aT(P[1]),aT(P[2])elseif ab=='E'or ab=='F'then
local f=b.Events.KINDS[k[3]]if not f then return'?',''end
local ba=(k[4]or 0)>0 and aG(k[4])or(k[5]or 0)>0 and bI(k[5])or'?'if ab=='E'then return u(f.t)..' Â· '..ba,u(f.e)..d(' ÀèSë=Î*')..k[6]..'.',(k[4]or 0)>0 and k[4]or nil end
return d('Ğ–: ')..u(f.t)..' Â· '..ba,d('ø Pw&ÅCïh*YÁŞéÓC=ÎH')..u(f.e),k[4]elseif ab=='J'then
return aG(k[3])..' Â· $'..k[5]..d('/'),k[4]..d('HöôçeT*')..k[6]..d(',   ~')..k[7]..d(' .'),k[3]
elseif ab=='D'then
return aG(k[3])..d(' NÔJi'),d('Ğ¦AîßFMeCÇMB&UïHĞ—AJZ^ACjQ.')elseif ab=='M'then
local m=av[k[3]]local c=k[4]return d('ĞœÑ: ')..(m and ai.mayor(m)or'?'),aG(k[3])..d('*+[fíN×')..O(_(c/10),1,9)..d('  10. ')..(c>=60 and d('÷ÅæçÔzV.')or c>=45 and d('øAÒJRÏh L.')or d('Ğ“GjFÃGKÒ.'))
elseif ab=='H'then
local a=b.person
if k[3]==1 then
return d('Ğ§Ãd[KEÑÇ'),a.name..', '..aG(k[4])..d('*LNì')..k[5]..d('  100. ')..(k[5]>=55 and d('Ğ uù~îG×MS.')or d('Ğ uù~QÔÄA=+[É.'))
end
return d('Ğ§PFEWZG]d[ß'),a.name..d('RÁ áÿC&äH')..aG(k[4])..d('*ÕõFjLÁKBÑZKPéÑİ.')
end
return'?',''end
local bt={{'town',{'øAÏî[^ÍÌAÏUHøÃjÖNÌŞ.'},{cash=1}},{'town',{'ÚMëTàFPIDMI-Ã&Óù.'},{cash=-2}},
{'town',{'÷uìÒ=AÙPqGW*ÄAÓO.'},{satiety=14,stress=-3}},{'town',{'öõ VIE[CÒBWHĞ£G]Rô XYWÒCÓù.'},{energy=-8}},
{'town',{'÷Ùow&ÊCárJTMFTwÊM õdHøCiPIXS.'},{stress=-8}},{'town',{'ÀoBAzdçBÇEÖÓHĞ‘EPEBíßV.'},{stress=-5}},
{'town',{'ö NuBÖzMBBAZHöÍIhIíMëiU.'},{stress=7}},{'town',{'ÀXïÌÊIJiA&á*ò=DBğ^TÑ„.'},{cash=3,energy=-7}},
{'town',{'Ğ‘è^ÁrÆX@ Eï^BÁFÃÒLO pÕO.'},{stress=-6}},{'town',{'øAİCLÆMBFLZ]ÿÁ HıæpÓ.'},{satiety=8}},
{'town',{'Ğ£ÓÉ^TKJ qõ ÍõHÀoÈIËÏU.'},{cash=-1,stress=-10}},{'town',{'øÍ~WUHÀXGVD^=OwjÒNS.'},{health=-4,satiety=-12}},
{'town',{'Ğ“MìÖÿMA+GqBhHşhBAJ.'},{cash=-1,stress=-3}},{'city',{'ö ZCÒÙÿ@BàOHĞ¥GFÃLî.'},{cash=-4,stress=6}},
{'city',{'Ø@ÄItòT BYBGÉ^ rÑ„ÙV.'},{stress=-9,energy=-4}},{'city',{'ãÕMBÆÉ^VN MABHĞ–M Ùwô.'},{satiety=10}},
{'small',{'Ğ“è {c}*WGApA+GHşOCDMEEóJ.'},{stress=-4}},{'small',{'ÚMBWËTZåHØQ@BTZW.'},{energy=-9,rations=1}},
{'small',{'Ğ—Á Y İBDyWFÃpBI[Ç.'},{stress=-9,energy=-5}},{'job',{'{w}:     . Ğ£   .'},{stress=-8}},
{'job',{'{w}: - ÑŠ      ûü.'},{satiety=-10,stress=3}},{'job',{'{w}:  ,    .'},{satiety=9,energy=-3}},
{'job',{'{w}:     ÿ .'},{cash=-2}},{'job',{'{w}:      . Ğ£    .'},{stress=-7}},
{'street',{'øV^îG D@ LUëBM@ áõ.'},{health=2,energy=10}},{'street',{'ÀG^yAä@ +]ÁZwr.'},{rations=1}},
{'street',{'ÀX EÆÁ ÓhH÷Rÿ^jDM.'},{health=-4,stress=5}},{'home',{'ÀX LÈù^YÊIÅìrÏUBB-Ã.'},{cash=4}},
{'home',{'ÀGAİHıMEZ×tTDõõFBÑÃLTM.'},{cash=-2,stress=-2}},{'home',{'ÀNÅVT*GËòIqYH÷Së.'},{energy=9}},
{'friend',{'{f}   . À  .'},{stress=-9,trust=3}},{'friend',{'{f}    - . ı   .'},{stress=5,trust=-3}},
{'friend',{'{f}   : ûş ü.'},{satiety=8,trust=2}},{'friend ill',{'{f} Á       .'},{meds=1}},
{'firm',{'ÀNÒ^LåQPIAEå@ j~BÁFYDe.'},{cash=3,stress=-4}},{'firm',{'ıZ-ÃYÄM &ÒÍCÿÁ XqH÷ @×OŞ.'},{stress=4}},
{'mayor',{'ÀGSPBpBİùErJUHúÛíÁ ÆDEL+GQŞ.'},{energy=-5,stress=2}},{'poor',{'Ğ‘ÈOwLiP &î^WPÁwBpïÌRóJO^.'},{satiety=15}},
{'rich',{'úÑŠ@ëMO^èDhOHúhIMO^BhIt+.'},{cash=-6,stress=3}},{'rich',{'ÚV^MéÓùEBiİ ïIòÒHÀoßY~P.'},{stress=-5}},
{'winter old',{'ĞœG YoñM &DCùP^ÍHĞ–MEEZS.'},{stress=-5}},{'winter town',{'ÚWÌÄI&HÀGCùOB&[ôI Íß.'},{health=-3}},
{'spring town',{'Ğ›Á LÁFÍIdè î &NqByM.'},{stress=-8}},{'summer',{'ıMÄIEVHúq=AWpFLZRNÌÊ.'},{stress=-10,energy=-4}},
{'autumn',{'øJBoHöCÑŠ+ÉFÆïV.'},{satiety=12}},{'road',{'ÚwÎ@  ByMHĞ›^ÖÍuOwAX.'},{satiety=12,stress=-4}},
{'road',{'÷ÁBVqEGHşMCBL-V.'},{health=-2,energy=-6}},{'road',{'Ğ£ +GBî  RÇpÉBYHşÖ@B[Á.'},{stress=-6}},
{'prison',{'÷u ETNCÒ@  AQHÀGJBÑ„N~.'},{stress=-6}},{'prison',{'øAÆCt=CÆUP yÁHĞ•çÖğMBEi.'},{stress=-4}},
{'prison',{'ö TCYÊIdùHöÊÎùAÄMBô]ÈW.'},{satiety=-5,stress=-2}},{'prison',{'úõ@BXHĞœÄI+ÁFENuFqY.'},{health=-2}},
{'prison',{'÷u JP ÙFÃqLÕ@Bd LM.'},{energy=-8}},{'prison',{'øADhCYÄIpzBÇ=ç@ùHúÛ@ëEÁA&ñGW[.'},{stress=4}},
{'prison',{'Úe òÍy@  BOŞHĞ¢WçÍIjLß.'},{stress=-5}},{'prison',{'öG^MUPéù BiJiM Lh.'},{stress=-7}},
{'modern home',{'ö +Ciõ@BdõRXHĞ§OwJiM ïGV.'},{stress=4}},{'modern home',{'Ğ›Ñ„KpD qU]BUÁHÚYW@ÄICßG.'},{stress=-2,energy=-4}},
{'modern home',{'Ğ¥yX@ORõ VIÎ Z-ÃLC&.'},{energy=-5}},{'modern home',{'÷uBïqå@BOVHĞ“fYMÄItô.'},{stress=6}},
{'modern home winter',{'Ğ‘QÇBPBÙFÃ×NMBiİéÏG.'},{stress=-4}},{'modern town',{'ĞZrÁ -L VH÷uõÿ^íÁ D]BÁ.'},{stress=-2}},
{'modern city',{'ö ê×LMIÁTHı=ù Ñ„@AM +ñOR.'},{stress=-9}},{'modern city',{'÷UÑ„ M ÁRÍIhHöXSPBòÒC+GMÄ.'},{stress=-3}},
{'tv home',{'öÍILÑŠÜ iP Q qXVçPJHıoMBzV.'},{stress=-8,energy=-3}},{'tv home',{'ĞœDN O P BpNMë&AÑ„@à.'},{cash=-2,stress=-6}},
{'net town',{'ıõNéWZCpÄHÀyáACJdeoM.'},{stress=-5}},{'net home',{'ÀoEÄEKíùArÆ^EòXHúËjDM.'},{stress=-3}},
{'old home',{'ÀI@FLìjÆMBd~ z.'},{stress=3}},{'old town',{'Ğ›IyOìAMACÇHĞœyOwM.'},{stress=-5}},
{'prison',{'ÀoEÄEÜ LÄ*ûşNÄü.'},{stress=-9}},{'prison',{'Ğ—ADVRõ VIPHúJ&LM.'},{energy=-4,stress=-4}},
}local function c2(a)local e,m=n.S(b.hero),n.city(b.hero)local c={}if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then return{prison=true},e end
c[({'winter','spring','summer','autumn'})[Z(b.current()%12/3)+1]]=true
if not m or m.ghost then c.road=true;return c,nil end
c.town=true
if b.modernTown(e)then c.modern=true elseif m.class<=2 and b.year<1985 then c.old=true end
if b.year>=1958 and(c.modern or b.year>=1975)then c.tv=true end
if b.year>=1996 then c.net=true end
c[m.class>=3 and'city'or'small']=true
local N=b.Jobs and b.Jobs.current
if N and N.cid==e and b.weekday()<=5 then c.job=true end
local a_=b.Items
if a_ and(a_.lease and(a_.lease.cid==nil or a_.lease.cid==e)or a_.ownedHome[e])then c.home=true elseif not a.tent then c.street=true end
local V=bG(e)if V and(V.trust or 0)>=35 then c.friend=true end
if(a.illness or 0)>0 then c.ill=true end
if b.Biz and b.Biz.hasFirmIn and b.Biz.hasFirmIn(e)then c.firm=true end
if b.Politics and b.Politics.mayorCid==e then c.mayor=true end
if a.cash<5 then c.poor=true elseif a.cash>=400 then c.rich=true end
return c,e
end
function p.happen(a,aj,cU)
local di,e=c2(a)local t=cU
if not t then
local aO={}for f,K in ipairs(bt)do
local W=not(K[3].cash and K[3].cash<0 and a.cash<-K[3].cash)if(a.illness or 0)>=2 and(K[3].energy or 0)<0 then W=false end
for H in K[1]:gmatch('%a+')do if not di[H]then W=false end end
for C,Q in ipairs(p.recent)do if Q==f then W=false end end
if W then
aO[#aO+1]=f
if K[1]~='town'then aO[#aO+1]=f end
end
end
if#aO==0 then return end
t=aO[U(#aO)]end
local K=bt[t]p.recent[#p.recent+1]=t
if#p.recent>16 then table.remove(p.recent,1)end
local V=bG(e)local N=b.Jobs and b.Jobs.current
local m=n.Cities()[e or 0]local aI=u(K[2]):gsub('{(%a)}',{f=V and V.name or'?',c=m and n.title(m)or'?',w=N and N.employer or d('Ğ ')})aI=aI..bz(a,K[3],e)b.log(d('÷'),aI)
if aj then aj.diary=aI end
return aI
end
local function cD(a,aj)if not a.alive then return end
local g=cb(0)if g~=p.mon then
if p.mon==0 then p.rng=((b.seed or 1)*31+(a.birthY or 1900)*7+(a.startCid or 1))%99991+7 end
p.mon=g
if not p.plan and not b.noEvents and U(2)==1 then
local b9={'fair','building','fair','flood','epidemic'}local s=U(3)>1 and n.S(b.hero)or bJ(g,21)if n.Cities()[s]and not n.Cities()[s].ghost then p.plan={k=b9[U(#b9)],cid=s,day=(b.elapsed or 0)+12+U(14)}end
end
end
p.gap=p.gap-1
if p.gap<=0 and U(4)==1 then p.gap=3;p.happen(a,aj)end
end
local function bZ(a,aj)local am,ap=p.plan,b.Events
if not am or not ap or not a.alive or(b.elapsed or 0)<am.day or ap.pending then return end
p.plan=nil
if b.noEvents or n.Cities()[am.cid].ghost then return end
for C,o in ipairs(ap.list)do if o.k==am.k and o.cid==am.cid then return end end
ap.spawn(am.k,am.cid)if ap.pending and aj then aj.stopReason=ap.title(ap.pending)..'.'end
end
local function cM()local e=n.S(b.hero)local g=bj()local P=bH(p.view or g)
local b2=b.go(e and'place'or'map')if not P then
p.view=nil
b.header(cf(),d('öXKJéÍù'))b.tabCount=nil
b.bold(16,166,a5(g),448,26)local h=210
if e then
h=b.wrap(d('øAò[^LÈô*')..'Â«'..bf(b4(g)[1])..'Â».',h,444,26)+10
h=b.wrap(d('öÌBV[DBJFJiAtzFLSìBŞTRŞYHúÑŠOCOqLu=^LÈfVAíVKh.'),h,444,26)+16
b.btn(8,h,464,66,d('ıæVN A$1'),function()local W,z=p.buy();b.err=not W and z or nil;b.filter=1
end)h=h+80
else h=b.wrap(d('öjdèAÔjÆÕõ.'),h,444,26)+10 end
if#p.issues>0 then
b.btn(8,h,464,58,d('ÀNSËÆ^VN'),function()p.view=p.issues[#p.issues].n;b.filter=1 end)end
b.bottom(b2)return
end
b.header(cf(),a5(P.n))b.tabs({d('Ğœ'),d('Ğ '),d('À'),d('ö')})
local h=214
for C,k in ipairs(P.a)do
if k[1]==b.filter then
local dj,cz,aU=bf(k)b.bold(16,h,dj,448,20)h=b.wrap(cz,h+28,aU and aU~=e and 310 or 444,23,4)if aU and aU~=e and n.Cities()[aU]then
b.btn(340,h-48,132,46,d('Ğœ'),function()b.sel=n.Cities()[aU].cells[1];b.screen='trip'end)
end
h=h+8;b.line(14,h,466,h);h=h+10
end
end
if b.filter==4 then
local af=aZ[P.ad]b.bold(16,h,d('úÑŠ'),448,18)h=b.wrap(u(af[1]),h+26,444,23)+6
if P.done then b.text(16,h,d('öfğCiÓÌÄ.'),448,18)elseif P.n~=g or not e then b.text(16,h,d('úÑŠOCäP.'),448,18)
else
b.btn(8,h,464,58,u(af[2]),function()local a=b.person
if a.energy<af[4]+5 then b.err=d('øCQÔ@.');return end
if(af[5].cash or 0)<0 and a.cash<-af[5].cash then b.err=d('øCQÔ=.');return end
G.tx(function()
if not b.Week.spend(af[3])then return false end
a.energy=a.energy-af[4];P.done=true
local a3=not af[7]or U(100)<=60
local B=a3 and af[5]or{cash=(af[5].cash or 0)<0 and af[5].cash or nil}local c=(af[6]and u(a3 and af[6]or af[7])or d('÷.'))..bz(a,B,e)
b.log(d('úÑŠ'),u(af[1])..' '..c)b.err=c
end)end)end
elseif b.filter==2 and h<230 then b.wrap(d('÷árOÃjÿÔõ.'),h,444,26)end
local aa
for t,w in ipairs(p.issues)do if w==P then aa=t end end
if aa>1 then b.btn(8,704,228,46,'â€¹ '..a5(p.issues[aa-1].n),function()p.view=p.issues[aa-1].n end)end
if aa<#p.issues then b.btn(244,704,228,46,a5(p.issues[aa+1].n)..' â€º',function()p.view=p.issues[aa+1].n end)elseif P.n<g and e then b.btn(244,704,228,46,d('÷  â€º'),function()p.view=g end)end
b.bottom(b2)
end
function p.fresh()return n.S(b.hero)~=nil and not bH(bj())end
p.monthName,p.headline=a5,function(P)return(bf(P.a[1]))end
p.DAILY,p.POOLS,p.ADS,p.article,p.current=bt,bx,aZ,bf,bj
b.Press=p
local function aH()p.issues,p.view,p.mon,p.plan,p.gap,p.recent={},nil,0,nil,3,{}end
p.fx=bz
G.reg('press',{reset=aH,day_step=cD,week_end=bZ,extra=function()return{i=p.issues,m=p.mon,p=p.plan,g=p.gap,r=p.recent,s=p.rng}end,
setExtra=function(w)aH()p.issues,p.mon,p.plan,p.gap,p.recent=w.i or{},w.m or 0,w.p,w.g or 3,w.r or{}p.rng=w.s or p.rng
for t=#p.issues,1,-1 do local P=p.issues[t];if type(P)~='table'or not P.a or not aZ[P.ad or 0]then table.remove(p.issues,t)end end
end,screens={press=cM},})
end
do
local b=G.V
local Z,S,D,_,O=G.math.fl,G.math.min,G.math.max,G.math.round,G.math.clamp
local d=b.L
local n,aq,x=b.World,b.Know,b.Hero
local j={q={},defs={},ext={},rng=1,done={},vil={},vnext=20,workDay=-1}b.Scene=j
function j.dice(g)j.rng=(j.rng*16807+13)%100019
return 1+Z(j.rng/7)%g
end
local U=j.dice
local function u(y)return y and d(y[1],y[2])or''end
local a0={['Ğ›ĞµĞ²']='Ğ›ÑŒĞ²Ğ°',['ĞŸÑ‘Ñ‚Ñ€']='ĞŸĞµÑ‚Ñ€Ğ°',['ĞŸĞ°Ğ²ĞµĞ»']='ĞŸĞ°Ğ²Ğ»Ğ°',['ĞÑ‚ĞµÑ†']='ĞÑ‚Ñ†Ğ°'}function j.cases(a6,cT)
local g=a6:match('^%S+')or a6
if not b.ru or a0[g]then return a0[g]or g,a0[g]or g end
local c=g:match('^(.*)Ğ°$')if c then
local cX=not(c:match('Ğ³$')or c:match('Ğº$')or c:match('Ñ…$')or c:match('Ğ¶$')or c:match('Ñˆ$')or c:match('Ñ‡$')or c:match('Ñ‰$'))return c..(cX and'Ñ‹'or'Ğ¸'),c..'Ñƒ'
end
c=g:match('^(.*)Ñ$')if c then return c..'Ğ¸',c..'Ñ'end
if cT then return g,g end
c=g:match('^(.*)Ğ¹$')or g:match('^(.*)ÑŒ$')if c then return c..'Ñ',c..'Ñ'end
return g..'Ğ°',g..'Ğ°'end
function j.say(y,l)l=l or{}local m=n.Cities()[l.c or n.S(b.hero)or 0]local cW,cx=j.cases(tostring(l.n or''),l.f)
local c=u(y):gsub('{n}',tostring(l.n or'')):gsub('{g}',cW):gsub('{v}',cx):gsub('{c}',m and n.title(m)or'?'):gsub('{m}',tostring(l.m or''))for C,f in ipairs({'ĞÑ‚ĞµÑ†','ĞœĞ°Ğ¼Ğ°','ĞÑ‚Ñ†Ğ°','ĞœĞ°Ğ¼Ñƒ','ĞœĞ°Ğ¼Ñ‹'})do c=c:gsub('([%a\128-\255,] )'..f..'%f[^%w\128-\255]',function(J)return J..b.lower(f)end)end
c=c:gsub('{([^{}|]*)|([^{}|]*)}',l.f and'%2'or'%1')return(c:gsub('<([^<>|]*)|([^<>|]*)>',b.person and b.person.sex==2 and'%2'or'%1'))end
function j.add(cF)for f,A in pairs(cF)do j.defs[f]=A end end
function j.push(f,l)local A=j.defs[f]if not A or(b.noEvents and not A.must)then return false end
if b.jailed and b.jailed()and not A.jail and not A.must then return false end
for C,k in ipairs(j.q)do if k.k==f then return false end end
j.q[#j.q+1]={k=f,a=l or{}}b.dirty=true
return true
end
function j.fx(a,B,l)local F=b.Press and b.Press.fx(a,B,n.S(b.hero))or''
for f,bl in pairs(j.ext)do
if B[f]then local c=bl(a,B[f],l);if c then F=F..' '..c end end
end
return F
end
j.ext.tr=function(C,y,l)for C,s in ipairs(aq.contacts)do
if s.name==l.n then
s.trust=O((s.trust or 14)+y,0,100)return s.name..d('*+ïC')..(y>0 and'+'or'')..y..'.'
end
end
end
j.ext.fame=function(C,y)local s=n.S(b.hero);if s and b.Politics then b.Politics.addFame(s,y);return d('Ğ˜ÅVDI')..(y>0 and'+'or'')..y..'.'end end
j.ext.rec=function(a)a.hasRec=true;return d('Ğ•DIÇWhÕù.')end
function j.options(k)local A=j.defs[k.k]return type(A.o)=='function'and A.o(b.person,k.a)or A.o
end
function j.choose(t)local k,a=j.q[1],b.person
if not k or k.r then return false end
local I=j.options(k)[t]if not I then return false end
local B=I[2]
if type(B)=='table'and(B.cash or 0)<0 and a.cash<-B.cash then
b.err=d('øCQÔ=*Ì×')..b.dollars(-B.cash);return false
end
return G.tx(function()local bs=''if type(B)=='function'then
local Q=B(a,k.a)if Q==false then return false end
bs=type(Q)=='string'and Q or''elseif B then bs=j.fx(a,B,k.a)end
local A=j.defs[k.k]local bq=I[3]and j.say(I[3],k.a)or''if b.Odds then b.Odds.xp(1)end
k.r=bq..(bq~=''and bs~=''and'\n'or'')..bs
if k.r==''then k.r=d('Ğ¢wBÎM.')end
if not A.quiet then b.log(j.say(A.t,k.a),j.say(I[1],k.a)..(bq~=''and'. '..bq or'.'))end
return true
end)end
function j.close()G.tx(function()table.remove(j.q,1)end)if j.q[1]then b.screen='scene';return end
local Q=b.Week and b.Week.lastReport
b.screen=Q and not Q.seen and'week_report'or(n.S(b.hero)and'place'or'map')local bl=j.after;j.after=nil;if bl then bl()end
end
local function cN()local k=j.q[1]if not k or not j.defs[k.k]then j.q={};b.screen=n.S(b.hero)and'place'or'map';return end
local A=j.defs[k.k]b.header(j.say(A.t,k.a))local bb=k.a.n and k.a.n~=''and not A.thing and type(k.a.n)=='string'and k.a.f~=nil
local bn=bb and k.a.k and b.Family and b.Family.kids[k.a.k]local function b6(cc)b.card(8,68,116,124)if type(bn)=='table'and bn.n==k.a.n then b.Face.draw(13,74,1.06,b.Face.kid(bn),b.Family.kidAge(bn),cc)else b.Face.who(13,74,1.06,{name=k.a.n,cid=k.a.c,fem=k.a.f and true or false},cc)end
end
if k.r then
local h=bb and D(204,b.wrapAt(k.r,136,76,332,27))+24 or b.wrap(k.r,100,444,30)+24
if bb then b6(1)end
b.btn(8,D(h,300),464,70,d('ş'),j.close)return
end
local h=bb and D(200,b.wrapAt(j.say(A.x,k.a),136,76,332,27))or b.wrap(j.say(A.x,k.a),92,444,29)
if bb then b6()end
if A.more then local z=A.more[(b.year+#k.k)%#A.more+1];h=b.wrap(j.say(z,k.a),h+8,444,27)end
h=h+20
for t,I in ipairs(j.options(k))do
b.btn(8,h,464,66,j.say(I[1],k.a),function()j.choose(t)end)h=h+75
end
end
local bu={{1,1,'newyear',{'ø '}},{3,1,'thaw',{'À '}},{5,1,'labour',{'şhIzÕ'}},
{6,24,'fires',{'øIWDG'}},{9,28,'fair',{'Ğ¯àìG'}},{11,8,'memory',{'ş '}}}j.add({newyear={t={'ø '},x={'Ğ“è {c} jM EJUHøAÈÿBÁìtàÉ ùF T+ç&=KGd.'},
more={{'Ğ§f&JCÆ@BoYùËJHøÃj[J@.'},{'÷= Á G×wLVFÃçpTM.'},{'şUBpMBTOåfEÍÉHöGCZ.'}},
o={{{'øİIDy BLËñu^s$6'},{cash=-6,satiety=25,mood=14,stress=-12,trust=6},{'÷tjQ@FÎB&ÿTHãÄIwÖu.'}},
{{'öDUæEBLÅBS'},{stress=-14,mood=5},{'öfpÄMBBÿFWZİCMÄHöEUÇ.'}},{{'øßëJVæLÕê'},{cash=7,energy=-18,mood=4},{'şeùËÅIïFeùËÅIõÏwWLÙ.'}}}},
thaw={t={'À '},x={'øADCKyhÌõ HĞ‘ÓfdF= ÏİF[CğCLßFÃ@=.'},
more={{'Ğ§PEÒEL]&ÑJHĞ“[ßFáV.'},{'Ğ›Á &ÇCÇÌ rÉ]WFBCpoMBûJü.'}},
o={{{'öÜI&Dy AL'},function(a,l)local W=U(10)<=(a.stats[1]+a.stats[5]+1)/2
return j.fx(a,W and{cash=9,mood=12,energy=-14,fame=3}or{health=-4,mood=4,energy=-14},l)..(W and d(' ÷LBe! úBPêFBf KCÆM.')or d(' şEL jQ@EÊ+OHĞ—QECÎ.'))end},
{{'Ğ•DIÓÉFLìÕõ'},{satiety=40,mood=8},{'øAuÏRf@ÄIEÁÙ.'}},{{'ÚSërFr]ñ@Ä'},{trust=10,stress=-8},{'ö ÑZKhIÆŞKÆÿO~òÒHöfP.'}}}},
labour={t={'şhIzÕ'},x={'ø Óù^QÌBLiVFÅ ÇUzÔXÛBZKCàHØX BàDNêCpİ*ôX~OÃjJiUFGCT.'},
more={{'÷Ùİ^J^JTeUFTwB+@ÄI[ÇhHãCçjÈ.'},{'Ğ—YVôù òM ÓùFBWÈ&pAtHĞ¢]BP.'}},
o={{{'Ğ˜Btò[]'},{fame=6,mood=8,energy=-8},{'ör Ñ„ZJÑ„HöfÏÌÓ.'}},{{'ÚærñuBN'},{trust=8,energy=-12,mood=8,craft={8,2}},{'şÍßIÓHöÌT]Ôh.'}},
{{'ÀGËÍIJO'},{energy=25,stress=-8},{'Ğ›FÃÏ×ÎËtÅIzÕ.'}}}},fires={t={'øIWDG'},x={'÷à~WGT~VHĞ—AdG+]{c} pBWDİFBBBUKhêFäoBS[õŞFÃíBAJe.'},
more={{'Ğ“[ßFÃYÁKùUwLGOTFJQUHøXKÖ×J.'},{'øRX^àFBdÈArZçNATŞR.'}},
o={{{'ÀİÌINÜ WDÁ'},{mood=16,stress=-10,trust=5,energy=-6},{'ÀXAp@F×fUPBJ[.'}},{{'÷ÖJIùPÉCJÒ'},{meds=1,health=3,energy=-8},{'Ğ‘ìtQCLJ@*ûĞ­ÃjGFÑÃGtñuü.'}},
{{'Ğ˜ËùUwLGOT'},function(a,l)local a3=U(12)==1
return j.fx(a,a3 and{cash=25,mood=10}or{mood=5,energy=-8},l)..(a3 and d(' ÀX LGOW]M WPÁHĞ§^FjYÔOZ.')or d(' Ğ¦UìUHĞ—QEÒRÎFTRäÁKyù.'))end}}},
fair={t={'Ğ¯àìG'},x={'ÀÈÿIjQ:RFÁFLGŞÙFTzPI&ÓV^HĞ¢õëÕCFWqOóçjÌV.'},
more={{'Ğ¢-LuSPOùRÜB& ÙTHöZJ~A~d+DBY.'},{'÷@ LOàÔYWMõ BÆKjLTËçà.'}},
o={{{'ØDÄI&qs$8'},{cash=-8,rations=5,mood=4},{'ĞœTFMFÁÉCÈêHÀGÕù +@ dDIÇ.'}},{{'öDËA@[wE[]ÇÍÈ'},function(a,l)
local aA=0
for C,y in pairs(a.crafts or{})do aA=D(aA,y)end
local g=3+Z(aA/5)+U(4)return j.fx(a,{cash=g,energy=-16,fame=3},l)..d(' ıRNq@[wDP.')end},{{'Úäæ$5 & LGŞ'},function(a,l)
if a.cash<5 then b.err=d('ø $5.');return false end
local cn=U(5)<=2
return j.fx(a,{cash=cn and 8 or-5,mood=8},l)..(cn and d(' ö íM òÒHúDMÉCäV@ÄILÅ.')or d(' ö +M EWİABÁ ÎEpWhÉ.'))end}}},
memory={t={'ş '},x={'ö dèC{c} jJÔTHĞ£ T~rYBîKõBBSõKFENu.'},
more={{'ú×~ÆSMBe:RÌwíÁ LCBjM.'},{'öUN pRCFGCXVHúK=Á pBDMÉ.'}},
o={{{'ÀGÅI&ÅCEô'},{trust=6,stress=-6,fame=3},{'Úu=C~ñMERHöfÆBçGó.'}},{{'öLOI['},{stress=-10,mood=4},{'öf+çîByáH÷MEjóF×G=.'}},
{{'úË$5R+e'},{cash=-5,fame=8,mood=8},{'Ğ¯ÿw~= Wi@ ]iOFqWZGçOÃjïÌŞ.'}}}},})function j.nextHoliday()local z,A=b.current(),b.day
for C,K in ipairs(bu)do if K[1]>z or(K[1]==z and K[2]>A)then return u(K[4])..', '..string.format('%02d.%02d',K[2],K[1])end end
return u(bu[1][4])..', 01.01'end
local a2={{3,5,{'öÍhO^ô'},5,26,{cash=4,satiety=10,craft={8,2}},{'Ğ—~yXY~B=KPÜHıRNq&YÔTõ G.'}},
{4,4,{'÷ÊtÍAEÒñWRX'},6,34,{cash=9,stress=5},{'Ğ‘Á&KDVHöfNMÄIAd BAÍõ oJ.'},12},
{3,4,{'Ğ‘NÁÒ^ñwBïf&ÆÕ'},3,12,{cash=2,satiety=12,mood=4},{'÷wÊêFLåQPBñÉFyùCğCÇU.'}},{5,8,{'Ğ '},4,8,'fish'},
{6,7,{'÷'},6,32,{cash=5,rations=1,mood=3,craft={8,2}},{'öDMBEGHúuMBL îdFyE İBEz.'}},{6,8,{'Ğ¯XéM=]Í'},4,14,{rations=2,mood=5,satiety=10},{'ÀyÉ^ÍwBO^GHĞœuuIä@R]LÈqLÉ.'}},
{6,9,{'Ğ§OIİBE+'},5,28,{cash=7,craft={4,2}},{'÷ïqdè Mhê^BhILßÉ.'},8},{8,10,{'Ğ£ìTZê'},5,28,{cash=3,rations=3},{'ÀQKáDõ GHĞ§ÅYRMõÙ*Á Ï×ÑŠÅ.'}},
{8,10,{'Ğ“'},3,10,{rations=1,mood=6,stress=-8},{'Ğ¢YFÏFWYHúVçoAfjMBBä@BçÍ.'}},{9,11,{'ÀXàDNC&POù'},5,24,{cash=5,satiety=8,craft={9,2}},{'ĞœPOw^KNV[tBiZçoK+İCÈe.'}},
{12,2,{'ØdZìA&Ç'},5,32,{cash=8,health=-1},{'Ğ“fÆJÉFÌB×JåHĞ›U]&O KNIàÈ.'},8},
{11,2,{'şGABdIE[J'},4,26,{cash=5,trust=2},{'ö T+][CMeõKáõHøAZ][CÒRy@Ä.'}},{12,3,{'ÀXÁÉ^È'},4,14,'fish'},
{11,3,{'Ğ¨æBOIBÊ'},3,10,{cash=3,craft={2,2}},{'Ğ—AV]UPFAXKàHĞ¥ìSÔ GàÛrWù.'}},
{12,2,{'Ğ§Dæ= qJ'},3,18,{cash=3,fame=1},{'ı Wùqò[^+GBÁ YMEVApVS.'}},}j.WORK=a2
function j.workNow(z)local F={}
z=z or b.current()local e=b.World.S(b.hero)local c5=e and b.modernTown(e)for t,H in ipairs(a2)do
if c5 and(H[3][2]=='Cutting river ice'or H[3][2]=='Wood and coal round the yards')then
elseif(H[1]<=H[2]and z>=H[1]and z<=H[2])or(H[1]>H[2]and(z>=H[1]or z<=H[2]))then F[#F+1]=t end
end
return F
end
local cs={'field','load',nil,'seek','field','seek','lathe','load','seek','load','load','load','seek',nil,'field'}function j.playWork(t)local H,a,f=a2[t],b.person,cs[t]if not f or not b.Gigs then return j.doWork(t)end
if j.workDay==b.elapsed or a.energy<H[5]+5 then return j.doWork(t)end
if b.Hands.cur and not b.Hands.cur.stars then b.screen='hands';return false end
if not b.Week.spend(H[4]*60)then return false end
return G.tx(function()j.workDay=b.elapsed
b.Gigs.NAMES.season,b.Gigs.ENDS.season=H[3],function(s,az,ar)j.doWork(ar.w,az);return j.workMsg end
return b.Hands.gig(f,{id='season',w=t,lv=1+t%2,back='season_work'})end)end
function j.doWork(t,az)local H,a=a2[t],b.person
if not az and j.workDay==b.elapsed then b.err=d('øAôX~ÜV^JifQS.');return false end
if not az and a.energy<H[5]+5 then b.err=d('øCQÔXGDHöSÍ.');return false end
if not az and not b.Week.spend(H[4]*60)then return false end
return G.tx(function()j.workDay=b.elapsed
a.energy=D(0,a.energy-H[5])
local B,aI=H[6],H[7]if B=='fish'then
local g=az or U(4)-1
B={rations=g>0 and g or nil,stress=-10,mood=g>0 and 5 or 2}aI=({[0]={'ıMERôFGCeHĞ—QELMBEO.'},{'úÛåF×rJG.'},
{'Ğ¥QK&qB&LeDQŞ.'},{'÷UIÒÌB[Á]EäoWFBäowòÅMRrS.'}})[g]end
if az and az~=1 and B.cash then local X={};for l,J in pairs(B)do X[l]=J end;X.cash=D(1,_(B.cash*({0.5,1,1.3,1.7})[az+1]));B=X end
local c=u(aI)..' '..j.fx(a,B,{})if H[8]and U(100)<=H[8]then c=c..d(' øCÖÈIÜ *')..j.fx(a,{health=-7},{})end
a.satiety=D(0,a.satiety-H[4]*2)j.workMsg=c
return true
end)end
local b1={{'ö'},{'Ğ›'},{'ú'},{'Ğ—'}}
local function cQ()if not n.S(b.hero)then b.screen='map';return end
local ax=b.Week.minutesLeft()b.header(d('÷ÜY~Ji'),u(b1[b.season]or b1[1])..d(' s[X×')..D(0,Z(ax/60))..d(' '))local h=b.wrap(j.workMsg or d('ãéhIÏ×Yßë&ZFÃeÔZEôá.'),78,444,25,6)+12
for C,t in ipairs(j.workNow())do
local H=a2[t]b.card(8,h,464,62,function()j.playWork(t)end)b.bold(18,h+7,u(H[3]),440,20)local ac=type(H[6])=='table'and((H[6].cash and' Â· $'..H[6].cash or'')..(H[6].rations and d(' Â· Á +')..H[6].rations or''))or d(' Â· ')
b.text(18,h+34,H[4]..d('  sXGDI-')..H[5]..ac..(H[8]and d(' Â· ')or''),440,17)h=h+69
end
b.text(16,h+6,d('Ğ‘Ó^JO*')..j.nextHoliday(),448,18)b.bottom(b.go(b.Gigs and'gigs'or'go_walk'))
end
local by={{{'Ğ§fÜ DP'},{'{n} JJÔ&DyCğCáHû÷ÛÖJHĞ£ÁéÊeOFAáfjpW@HĞœjfXqÅNõü.'},
{{{'öZæÅNõRÅ'},{energy=-14,craft={7,4},tr=12},{'ı LVBáfTMBûüHşEûÙü ÿÁ MW.'}},{{'ıædZõ s$5'},{cash=-5,tr=9},{'ÀXArUçÕJ.'}}},
{'Ğ˜ ÊeO~íEÄÏ*ÛtBuÔ+ÏH{n} îKLuBWQfBjYUFåALäæáFZf JqEV.'},
{{{'ÚÏIDUS'},{tr=15,mood=15,stress=-10},{'úRÁFM X BJqLFBÑÃzê.'}},{{'øCËô'},{tr=8,rations=2},{'øER^ïBîAWY.'}}}},
{{'Ğ‘@ÔEÏ'},{'ûĞ¯ BJqj{Î|Î} ÏFâ€” d[oK{n}Hâ€” ıõ &@ÔXYùËUHı^X YXSëİFWZJ~Áü.'},
{{{'şÖæ$10 &@U'},{cash=-10,tr=14,mood=6},{'{n} òÍSeÔhBefBJÔéOù.'}},{{'ãTQFTêRfçuäU'},{tr=9,stress=-6},{'ÀGd[@BEVHĞœCÒEráTBBLó-ÃrÈ.'}}},
{'{n} {ïÌŞ|ïÌÊ}HØFJåìtTàjBDJY~YHûú×yFâ€” d[oK{|Y}Hâ€” Ğ Ld[æÙ]jrü.'},
{{{'ößIJåq&ß'},{tr=12,mood=12,stress=-12},{'Ğ•B@æwFVFTw{n} JTeU.'}},{{'ØÄËJT ~U'},{tr=10,fame=8,cash=6},{'øQMB&ZG^DJOùFroW.'}}}},
{{'À '},{'{n} Tõ =Îõ iJÔJqÄEBjLáÔiUHÚMÛíMŞR*ÇAÕ×UF+]=Ó.'},
{{{'÷TËJ'},{tr=8,stress=4},{'{n} +ç{yM|yM}HûĞ¯ {M|M}HøEÄQ-ÃY+ü.'}},{{'ÚÄËJANÜ WZz'},{cash=-4,energy=-10,tr=12},{'Ğ¢BpÆFCQFX&YÕ.'}}},
{'ÀoÁ iUHøCKJÙ*Kç+NHú&UFÃiù JORCÄABD@ëiUSFAòI&uÔLYWSŞ.'},
{{{'ÀGXæ{v} &äùõ'},{tr=15,mood=14},{'úBMBz zAEXYWÒ]V.'}},{{'ÀXæàqBNOAs$3'},{cash=-3,tr=12,stress=-6},{'Ğ¢òIÄËÅIWHĞ­ÃhÔLN.'}}}},
{{'Ğ“'},{'Ğ£Õ@ GFB{n} TeUëL DyHûĞ˜OHĞ­ÃRÉHĞ¯ BGBqZEtÌõ LXü.'},
{{{'÷ÅI+]L Dy'},{tr=15,stress=-4},{'ÀX Dy]TMIEBÕCõVHĞ“[@BELXF×EG.'}},{{'ØÅBGåõ å'},{tr=9,mood=8},{'Ğ“G]ÆJRMqET.'}}},
{'øõ GpFTW^jEÔÍßH÷éï*{n}F{Ïİ|ÏJ} EOêHûĞ¢]ÏD LÈHĞ¯ {ÆÁ|ÆÊ}RÍIdèHÚÏSCõRÅü.'},
{{{'Ğ‘ËwÏD'},{tr=18,fame=14,energy=-25,health=-3},{'öPBôN BWHĞ“ÇPFA{n} ÕCj{ÖNÌŞ|ÖNÌÊ}.'}},{{'Ğ“UIXqBíOËõ'},{tr=13,fame=8,energy=-12},{'ı zé+CMBßIPFBô]Q@EX.'}}}},
{{'ıÉéÊ='},{'öfÄMBOFAYByD:RÍIdè {c}F+]A+ÏFB&T+]ÒCÓùHûøWqjd[SFâ€” ÆK{n}Hâ€” Øõü.'},
{{{'ÀGyËBLÆæ[^LU'},{tr=12,mood=8},{'øALUCfyCBÃZ-ÃÇ@.'}},{{'Ào=DBG Jñws$6'},{cash=-6,tr=14},{'{n} õÔõFTw.'}}},
{'Ğ“è {c} JÌÔzõ QFALTË=ódHöfYUFByDfKtÊ=.'},{{{'Ğ£d[æ&Òäå'},{tr=14,fame=12,mood=12},{'Ğ›õBYX@B&TY ô~BÊMH÷ëZE{n}FKáD.'}},{{'Ğ£eËÖÿO'},{tr=18,stress=-6},{'ú&T&òIÄKRHøAÖG*ûĞ¢FÃÔyQü.'}}}},
{{'Ğ“zA&'},{'{n} jJdeoeÔrñô+]ßIUHĞœq[JBJDÁKzFBOÃjLOFÃÁ L@HĞ“zBOõ.'},
{{{'÷ÖJIzBBJÎæLGÌ'},{tr=10,energy=-10,rations=2,trust=4},{'úABuEyáHøEÓ.'}},{{'ÚÄËpÄIt'},{tr=8,craft={11,2}},{'Ğ“zqL@BÖAuFÅFLCLJ.'}}},
{'÷uAÜBtyOùH{n} ioK&ÁVCVHûşßIÔ~{M|M}FLìÛòÒ^íÁHĞ ÍBjíÁ?ü'},
{{{'ÚBtyOùRÅ'},{tr=16,mood=10,stress=-6},{'Ğ“[@BEzHşd[@ÄI&eh.'}},{{'ú=DBK{g} åRh'},{tr=11,energy=-6},{'Ğ‘ìïÌÊIîFÒZ^BrpÄW*ûĞœMü.'}}}},
{{'Ğ‘'},{'{n} ÆKÆÅIÒÍå*ûúB{p|pÊ}üHúWRfOWAq{=d|=Á} jÎHûĞ›VFâ€” Ed[oK{n}Hâ€” øCõ H÷Vü.'},
{{{'Ğ£æEóJ'},{tr=15,energy=-10,craft={11,1}},{'ÀN[CÈEÒEûüHöZGCÒE=@V.'}},{{'ØÄËRNõõ Wqs$4'},{cash=-4,tr=10},{'Ğ—AZ^{n} KqRÌT.'}}},
{'ÀX ïõ KpÄìzÉBQÉBe*û÷ÀĞ÷Ğ˜Ğ‘Ğ Ğ—Ğ Ğ‘Ğ£ıöĞ«HÀĞ Ğ˜Ğ¥ĞşĞ˜ øĞ ÀĞ˜Ğ úıH{n}üHĞ¢BBBBXV^.'},
{{{'ÀoB&G'},{tr=14,satiety=40,mood=14},{'Ğœhõ ZCEYÄ×Kzê*ûÀGü.'}},{{'úUæÄÏ'},{tr=16,mood=10},{'ÀÄESMBRô^ÓùHĞ¢òIe]Kô.'}}}},
{{'ıJÉCBÁÉ'},{'{n} {+h|+Y} $20 ATÙBBÁKdDHûĞ¯ iJõFÅVCÈ[HĞœjfEiü.'},
{{{'ØQæ$20 BpJIWX'},{cash=-20,tr=18},{'ıyXAdPAO]Ê=:RÏFAJÁY.'}},{{'÷UI+FWAí'},{tr=12,stress=8,health=-4},{'ö[ÁRrjÄMÄF×BjGÌBNÁHşMBÍù.'}},{{'ø '},{tr=-8},{'öRÇhCq{g} ÆMBáfBT.'}}},
{'{n} íVKWïHûöôIÍùtj{J|JÊ}HĞ—ÍI+ BïHĞ˜ ÿÁ*~òIuqUAtPHĞœj+ï@BTFuäU?ü'},
{{{'ößIh*ÑÃeV'},{cash=28,tr=10},{'{n} {Á|Ê} rÏ^V.'}},{{'öNÌIWï'},{tr=18,mood=12,rec=1},{'ûĞ¢A~AerLzHĞ£ h~òIÅIü.'}}}},
{{'ÀÁr&äù'},{'ı^hItßIİ^ÁríXKwLÜHĞ¥ÛM BjïÌŞH{n} WKçBNSŞ*ûşJHıwü.'},
{{{'ÚDGæqå'},{energy=-14,tr=12,craft={4,3}},{'Ğ‘qÁrLõM BÁ +HöÌBLP@IWT.'}},{{'÷ÆSFWçÁK{n}'},{tr=14,stress=-4},{'Ğ˜îo~&BáBáHıùAq=Á LìU.'}}},
{'ö ßIáñtrLÜAñÁ PwrMWHĞ ^ÁrjMFApoMHĞ—AV^q{g}RRSFTwGK.'},
{{{'ú {v}'},{tr=16,mood=16,stress=-10},{'ûĞ—YSFeUüFâ€” TM{|}HĞ˜ å@{|} @UHö qîGÌFiåAM.'}},{{'ıæqWfs$2'},{cash=-2,tr=12,mood=14},{'÷ÑŠPFjiX~KYHøALÜAyCjiS.'}}}},
{{'ÚuORM'},{'{n} WÕ-Ã{J|JÊ}éÅÇH÷oìtÈFGRXKtßOùHûşABMùfğCjüFâ€”RÁK{|Y}.'},
{{{'öåæoqs$14'},{cash=-14,tr=18,mood=6},{'ÀNÒCVfoPHÚZRÍI[ iİ Y.'}},{{'÷ÖJIhBEñu'},{energy=-14,tr=13,trust=3,fame=4},{'şMBôHĞ‘yCô M ZFÃMMë&.'}}},
{'{n} ÖJÔÅ*oTFÏF@ABÈêHøCQÔXVçPTH{ú|úY} ioK&e.'},{{{'ößIÈê'},{tr=15,mood=18,stress=-14,fame=6},{'öMrL@ë&UCrLÈV^UïHĞ¢ùMBô.'}},{{'ÀGÕË@U'},{tr=10,cash=12,fame=4},{'Ğ—M LÈFDtjQ@FÒzqLÎ@BÅV.'}}}},
}j.VIL=by
local function bX(ao)return(b.seed%97+ao.cid*5+ao.slot)%#by+1 end
j.vilOf=bX
for t,y in ipairs(by)do
j.defs['v'..t..'a']={t=y[1],x=y[2],o=y[3]}j.defs['v'..t..'b']={t=y[1],x=y[4],o=y[5]}end
j.add({quarrel={t={'÷'},x={'{n} ÆXKEBj+GeUŞHúTeUŞFZ-ÃòuM {|}RBÈeH÷ÈABjeF×ÖAYîÿ.'},
more={{'şPFTUŞFEtÈQFWZzõRfWfjïÌÓ.'},{'Ğ“[ßFfÄIY {d|Á} LHĞ¨AJAY.'},{'ıhIu*ó-ÃhIGOFEWZGRfpÓ.'}},
o={{{'úÑŠOëJ'},function(a,l)local W=U(10)<=4+Z((a.stats[5]or 5)/2);if not W then j.cold(l)end;return j.fx(a,W and{tr=4,stress=2}or{tr=-12,stress=5},l)..(W and d(' ÚÄIBLMBzê.')or d(' öEZEğ*ÈEAÈ[.'))end},
{{'úUæ]'},function(a,l)j.cold(l);return j.fx(a,{tr=-20,stress=-3,mood=-4},l)end,{'÷Tp×EVçBUWHĞ¢òI.'}},{{'şËD'},function(a,l)j.cold(l);return j.fx(a,{tr=-7},l)end,{'Ğ˜VAÇ~ZCzFiIBuSPÉ.'}}}},
peace={t={'À'},x={'øAÊCR^ïBK{n} BWÒÔ+qVHûĞ“EÒÈFâ€” d[oK{|Y}Hâ€” Ğ¯ {íÁ|í=Ê} Èü.'},
o={{{'÷ÅI+]BßIÈW'},{tr=20,mood=10,stress=-10,satiety=5},{'Ğ¯ÈBTMÄIÄH÷ÑŠPBô.'}},{{'ÀoßI=OF×LO'},{tr=8,stress=-3},{'Ğœ +FQEÜ pV.'}}}},
})function j.cold(l)local c=l.key and j.vil[l.key];if c then c.q=b.elapsed or 0 end end
local function dk()local e,at=n.S(b.hero),b.elapsed or 0
if not e or not b.Social or at<j.vnext or b.noEvents then return end
local a8=b.Social.townPeople(e)
if#a8==0 then return end
local bm=U(#a8)for t=1,#a8 do
local ao=a8[(bm+t)%#a8+1]local as=e..':'..ao.slot
local c=j.vil[as]or{s=0}local l={n=ao.name,f=ao.fem,c=e,key=as}local aP
if c.q then aP=at-c.q>=21 and'peace'or nil;if aP then c.q=nil end
elseif c.s==0 and ao.trust>=30 then aP='v'..bX(ao)..'a';c.s=1
elseif c.s==1 and ao.trust>=60 then aP='v'..bX(ao)..'b';c.s=2
elseif c.s>=1 and ao.trust>=45 and U(16)==1 then aP='quarrel'end
if aP and j.push(aP,l)then j.vil[as]=c;j.vnext=at+14+U(14);return end
end
end
local function aH()j.q,j.done,j.vil,j.vnext,j.workDay,j.workMsg={},{},{},20,-1,nil
j.rng=1+(b.seed or 1)%99991
end
G.reg('scenes',{reset=aH,day_step=function(a)j.workMsg=nil
if not n.S(b.hero)or(b.EduLaw and b.EduLaw.prisonDays or 0)>0 then return end
local A,z=b.future(1)for C,K in ipairs(bu)do if K[1]==z and K[2]==A then j.push(K[3],{c=n.S(b.hero)})end end
end,week_end=function(a)if a.alive and(b.EduLaw and b.EduLaw.prisonDays or 0)<=0 then dk()end end,extra=function()return{q=j.q,v=j.vil,n=j.vnext,w=j.workDay,r=j.rng}end,
setExtra=function(w)aH()j.q,j.vil,j.vnext,j.workDay,j.rng=w.q or{},w.v or{},w.n or(b.elapsed or 0)+7,w.w or-1,w.r or j.rng
for t=#j.q,1,-1 do local k=j.q[t];if type(k)~='table'or not j.defs[k.k or'']then table.remove(j.q,t)elseif not k.a then k.a={}end end
end,screens={scene=cN,season_work=cQ},})
end
do
local b=G.V
local Z,S,D,_,O,aE=G.math.fl,G.math.min,G.math.max,G.math.round,G.math.clamp,G.math.abs
local d=b.L
local n,x,j=b.World,b.Hero,b.Scene
local U=j.dice
local function u(y)return d(y[1],y[2])end
local function at()return b.elapsed or 0 end
local q={}b.Odds=q
local r
local function bg()return{x=0,l=1,k={},f=0,b=nil,p={0,0,0,0,0,0},d={0,0,0,0,0,0},t=-1,bk=0}end
r=bg()function q.get()return r end
local function aR()local a=b.person;if a and a.name then local H=(a.birthY or 0)*400+(a.m or 1)*31+(a.day or 1);if r.w and r.w~=H then r=bg()end;r.w=H end;if not r.b and a and a.stats then r.b={};for f=1,6 do r.b[f]=a.stats[f]or 5 end end;return r.b or{5,5,5,5,5,5}end
function q.s(f)local a=b.person
local g=a and a.stats and a.stats[f]or 5
if not a then return g end
if f~=5 and(a.energy or 50)<20 then g=g-1 end
if f<=3 and((a.illness or 0)>=2 or a.inj)then g=g-2 elseif(a.illness or 0)==1 and f<=2 then g=g-1 end
if f<=2 and(a.satiety or 50)<15 then g=g-1 end
if(f==4 or f==6)and(a.stress or 0)>=80 then g=g-1 end
return O(g,1,10)end
local bw={{'fist',1,5,{'Ğ¢ÁÊ~zT'},{'Õİé @=C&Uï'}},{'pack',1,6,{'öõ'},{'Ï×=DBÿÁ 10 FLzìó'}},
{'glare',1,7,{'Ğ¢Á '},{' õ ÿ: +12'}},{'wind',2,5,{'öZGCO'},{'VI[JÿÔ&8 XGDBy'}},{'hard',2,6,{'Ğ—'},{'yUC[CÇ'}},
{'nine',2,7,{'ş '},{'+GCJDÁKDÇFJfó'}},{'soft',3,5,{'Ğœ '},{'      : +12'}},
{'pick',3,6,{'ú'},{'ÓOCCLBrpW]BTàV'}},{'duck',3,7,{'Ğ£Á'},{'Èéõ ÕÁëáÿ'}},{'trace',4,5,{'Ğ‘ '},{'rLDëhC&10'}},
{'learn',4,6,{'Ğ‘ '},{'ÇÁAJDKtLZAJADÇ'}},{'law',4,7,{'Ğ—QwpWY'},{' áÿCJeÔBÕÁKh'}},
{'charm',5,5,{'ş '},{' õ ÿ: +10'}},{'trade',5,6,{'Ğ¢de~@T'},{'ADõKÿÁ Íßõ áD'}},{'name',5,7,{'Ğ“ '},{'ÅVDIJDÁKtLZAJADÇ'}},
{'eye',6,5,{'Ğ“-'},{'LTìtJ B Z='}},{'sense',6,6,{'Ğ¨ÅCD['},{'&erYÕõKLB[CÇ'}},{'deft',6,7,{'ø'},{'LJiBQK&UïIy'}},
}q.PERK=bw
function q.has(M)return r.k[M]==true end
function q.level()aR();return r.l,r.x,40+r.l*30,r.f end
function q.xp(g)if not b.person or not b.person.alive then return end
aR();r.x=r.x+D(0,_(g))while r.l<18 and r.x>=40+r.l*30 do
r.x=r.x-(40+r.l*30);r.l=r.l+1;r.f=r.f+1
local c=d('Ğ£ ')..r.l..d('! Ğœ×ÒæV[CO*ûşPüFûãSü.')b.log(d('ú'),c);q.said=c;r.up=1
end
end
function q.canLearn(X)if r.k[X[1]]then return false,d('Ğ£ .')end
if(b.person.stats[X[2]]or 0)<X[3]then return false,d('ø: ')..b.lower(x.statNames()[X[2]])..' '..X[3]..'.'end
if r.f<1 then return false,d('øÔWtOHĞ˜ ÕÁKVÒ^Gh.')end
return true
end
function q.learn(X)local W,z=q.canLearn(X);if not W then b.err=z;return false end
return G.tx(function()r.k[X[1]]=true;r.f=r.f-1;r.up=nil;b.log(d('ú'),d('ø[CO*')..u(X[4])..'.');return true end)end
local cr={{'÷'},{'ş'},{'Ğ›'},{'Ğ“'},{'şAÖÿÅe'},{'Ğ—'}}
function q.nick()local a,aA=b.person,1
for f=2,6 do if a.stats[f]>a.stats[aA]then aA=f end end
local aX=b.Street and b.Street.get()or{};local ct=b.Ring and b.Ring.get()or{}if(ct.w or 0)>=8 then return d('Ğ‘ù')elseif(aX.rep or 0)>=50 then return d('Ğ“ ù')elseif(aX.jobs or 0)>=12 then return d('Ğ¢')end
return u(cr[aA])end
local bv={{''},{'ÒVÓ[D'},{''},{''},{''},{''}}local function aM(ag,de,c3,cY)local g,al=ag,{}for C,Q in ipairs(de)do
local y,a6=Q[1],Q[2]if Q.k then y,a6=(q.s(Q.k)-5)*Q.w,bv[Q.k]end
y=_(y);g=g+y
if y~=0 then al[#al+1]={y,a6,#al}end
end
table.sort(al,function(l,J)if aE(l[1])==aE(J[1])then return l[3]<J[3]end;return aE(l[1])>aE(J[1])end)return _(O(g,c3 or 3,cY or 92)),al
end
q.calc=aM
function q.why(al,g)local m={}for f=1,S(g or 3,#al)do m[#m+1]=u(al[f][2])..(al[f][1]>0 and' +'or' -')..aE(al[f][1])end
return table.concat(m,', ')end
local function L(e)return b.Politics and b.Politics.getFame(e)or 0 end
q.fame=L
function q.fameWord(e)local g=L(e)return g>=50 and d('erÍIõß')or g>=15 and d('Eerd[KG')or g>-15 and d('erLBjYõ')or g>-50 and d('Eerd[KV')or d('erÍIßŞ')
end
function q.caught(e,ag)local a,m=b.person,n.Cities()[e or 0]local aX=b.Street and b.Street.get()or{cop={},heat={},rep=0}local cZ=b.Street and b.Street.heat(e)or 0
local V=L(e)return aM(ag,{{((m and m.d and m.d.safe or 5)-5)*4,{'L+édè'}},
{cZ/4,{' ÿ'}},{aX.cop[e or 0]and-18 or 0,{'áîwåh'}},{V<0 and-V/6 or-V/10,V<0 and{'Y~Êe'}or{'+J~Êe'}},{-x.craftLevel(a,24)/8,{''}},{-(aX.jobs or 0)/4>-8 and-(aX.jobs or 0)/4 or-8,{''}},
{q.has('trace')and-10 or 0,{' '}},{(x.trait(a,'scar')and 5 or 0)+(x.trait(a,'lame')and 4 or 0),{'íUYR=VD'}},{k=4,w=-3},{k=6,w=-2},{k=3,w=-2},},2,90)end
function q.talk(e,ag,bV)local a=b.person;local V=L(e)
return aM(ag,{{k=5,w=5},{k=4,w=1},{V/4,V<0 and{'Y~Êe'}or{'+J~Êe'}},{q.has('charm')and 10 or 0,{' '}},{(bV or 0)/3,{''}},{b.Items and b.Items.hasItem(4)and 4 or 0,{'õ'}},
{x.trait(a,'scar')and-4 or 0,{''}},{x.trait(a,'record')and-4 or 0,{''}},},3,95)end
function q.scare(e,ag)local a=b.person;local V=L(e)return aM(ag,{{k=1,w=4},{k=5,w=2},{-V/3,V<0 and{'Y~Êe'}or{'erSõK+İ'}},
{(b.Street and b.Street.get().rep or 0)/3,{'~&Óù'}},{x.craftLevel(a,24)/8,{''}},{x.trait(a,'scar')and 6 or 0,{''}},{q.has('glare')and 12 or 0,{'Á '}},},3,95)end
function q.fight(ag,c6)
local a=b.person
return aM(ag,{{k=1,w=4},{k=3,w=3},{k=2,w=2},{x.craftLevel(a,24)/4,{''}},{a.inj and-15 or 0,{''}},c6},4,94)end
function q.run(ag)return aM(ag,{{k=3,w=4},{k=2,w=4},{b.Maim and(b.Maim.has(b.person,'blind')and-40 or b.Maim.has(b.person,'leg')and-25)or 0,{''}},{x.trait(b.person,'lame')and-20 or 0,{''}}},5,95)end
function q.sneak(ag)return aM(ag,{{k=3,w=5},{k=6,w=3},{q.has('soft')and 12 or 0,{' '}},{x.trait(b.person,'lame')and-8 or 0,{''}}},5,95)end
function q.prey()local a=b.person
return _(O(100-(q.s(5)-5)*9-(q.s(1)-5)*6-(q.s(6)-5)*4-x.craftLevel(a,24)/3-(b.Street and b.Street.get().rep or 0)/2+(x.age(a)>=60 and 20 or 0),20,190)*(q.has('sense')and 0.6 or 1))
end
function q.hit(g)return U(100)<=g end
local co=3
function q.cap(f)local ak=x.age(b.person)local g=S(10,aR()[f]+co)if f<=3 then g=g-D(0,Z((ak-42)/8))elseif f==6 then g=g-D(0,Z((ak-55)/10))end
return D(2,g)end
local function bU(f,T,g)b.log(g>T and d('Ğ ')or d('Ğ“'),x.statNames()[f]..': '..T..' â†’ '..g..'.')end
function q.grow(f,bP)local a=b.person
if not a or not a.stats then return false end
local T=a.stats[f];r.d[f]=at()if T>=q.cap(f)then r.p[f]=S(r.p[f],60);return false end
r.p[f]=r.p[f]+D(1,_(bP))if r.p[f]>=100 then r.p[f]=0;a.stats[f]=T+1;bU(f,T,T+1);return true end
return false
end
function q.sink(f,bP)local a=b.person
local T=a.stats[f]r.p[f]=r.p[f]-bP
if r.p[f]<0 then
if T>2 then r.p[f]=70;a.stats[f]=T-1;bU(f,T,T-1);return true end
r.p[f]=0
end
return false
end
function q.step(f)local a=b.person
local ak=x.age(a)
local g=(12-a.stats[f])*0.9
if f<=3 then g=g*(ak<30 and 1.2 or ak<45 and 1 or ak<60 and 0.65 or 0.4)end
if(a.illness or 0)>0 or a.inj then g=g*0.4 end
return D(1,_(g))end
local bc={{{'Ğ“  '},{'Ğ“~MIò[HØA&ZDKÅOù.'},16},
{{'Ğ‘Rz dGÕ'},{'÷ÖBMB+]EÏäFMC eO.'},18},{{'Ğ¢OwBê'},{'Ğ¢BìRFUÁ^qWê.'},14},
{{'ıOBBpÕ'},{'Ğ˜ AĞRP LÜHĞ¢òIfYUFpó.'},8},{{'Ğ¢QJÉ^z'},{'öfJBïH÷oÌBÙFÃM ÖNÌŞ.'},8},
{{'øõËAù'},{'÷GwÌKfu@BAG+HşGRÁ ÑÃÇ~u@ Ae.'},8},}function q.train(f)local a=b.person
if r.t==at()then b.err=d('øAôX~QS*JDKE=.');return false end
if a.inj and f<=3 then b.err=d('÷YMAÒSCJ.');return false end
if a.energy<bc[f][3]+10 then b.err=d('øÔ@HöSÍ.');return false end
if a.stats[f]>=q.cap(f)then b.err=d('Ğ­Ãe uPHşMCZELNQ.');r.d[f]=at()end
if not b.Week.spend(60)then return false end
return G.tx(function()r.t=at();a.energy=a.energy-bc[f][3]local g=q.step(f)if f==4 then r.bk=r.bk+1 end
if f<=2 then a.satiety=D(0,a.satiety-5)end
q.xp(3);q.said=u(bc[f][2])..(q.grow(f,g)and' '..x.statNames()[f]..d(' Á!')or'')
return true
end)end
function q.read(g)r.bk=r.bk+(g or 1)end
function q.knows()local a=b.person
local g=D(q.s(4)*10+(q.has('trade')and 15 or 0),q.s(4)*6+S(40,r.bk*2),x.craftLevel(a,9)*2+30,x.craftLevel(a,11)*2+30)return g>=70 and D(5,45-_((g-70)*0.8))or nil
end
function q.guess(g,bS)local k=q.knows()if not k then return nil end
local a4=g*(100+(b.roll(bS or 1,977,2*k+1)-k-1)/2)/100
local Q=a4>=400 and 50 or a4>=80 and 10 or a4>=20 and 5 or 1
return D(1,_(a4*(100-k/2)/100/Q)*Q),D(2,_(a4*(100+k/2)/100/Q)*Q)
end
function q.birthday(a)local ak=a.age or x.age(a);aR()local function a7(f,bm,cS)if ak>=bm and(ak-bm)%cS==0 then
if at()-(r.d[f]or 0)<60 and U(2)==1 then b.log(d('Ğ“'),x.statNames()[f]..d('*XfiD@Bòu J=O.'));return end
if a.stats[f]>2 then local T=a.stats[f];a.stats[f]=T-1;bU(f,T,T-1)end
end
end
a7(1,46,4);a7(2,48,4);a7(3,50,5);a7(6,58,6);a7(4,74,6)end
local function dl(a)if not a.alive or not a.stats then return end
aR()if(a.illness or 0)>=2 then q.sink(1,12);q.sink(2,18)end
for C,k in ipairs(a.ail or{})do if(k.s or 1)>=2 then q.sink(2,6);q.sink(1,4);break end end
if a.satiety<12 then q.sink(1,8)end
for f=1,6 do if a.stats[f]>aR()[f]and at()-(r.d[f]or 0)>(f<=3 and 70 or 180)then q.sink(f,f<=3 and 5 or 2)end end
end
local cv={{'zFÕFGFerõŞ'},{'XGDFD[F+C'},{'pêFTàÉFFÍÉ^'},
{'ÇCÈßFYUCùhFÁ'},{'e]ÇCiTeõKBÇCYÕõ'},{'LTBtJFhCÓ'}}local function cP(h)local a=b.person
local bK=x.statNames()for f=1,6 do
b.card(8,h,464,70)b.bold(18,h+5,bK[f]..' '..a.stats[f],190,19)b.text(206,h+7,a.stats[f]>=q.cap(f)and d('')or d(' ')..q.cap(f),90,16)b.text(300,h+7,u(bc[f][1]),166,15,true)
b.box(18,h+32,270,12);b.ink(20,h+34,Z(266*O(r.p[f],0,100)/100),8)b.text(18,h+48,u(cv[f]),272,14)b.btn(300,h+28,166,39,a.stats[f]>=q.cap(f)and d('À')or'+'..q.step(f)..'%',function()q.train(f)end)h=h+72
end
b.wrap(q.said or d('ãéhF1 áHĞ¢PEÊÔKUFyÜ=^BdX.'),h+2,444,20,2)
end
local function cL(h)local a,bK=b.person,x.statNames()local l,J=b.pager(610,#bw,6)for f=l,J do
local X=bw[f];local aV=r.k[X[1]]b.card(8,h,464,62,function()q.learn(X)end)if aV then b.box(11,h+3,458,56);b.box(12,h+4,456,54)end
b.bold(20,h+7,(aV and'â— 'or'â—‹ ')..u(X[4]),270,20)
b.text(296,h+9,aV and d('')or bK[X[2]]..' '..a.stats[X[2]]..'/'..X[3],168,16)b.text(20,h+35,u(X[5]),440,16)h=h+66
end
end
local function cH()local a=b.person;local aw,w,bL,bF=q.level()b.header(d('Ğ '),q.nick()..d(' sGhI')..aw..d(' Â·  ')..w..d('  ')..bL)
b.box(16,72,448,14);b.ink(18,74,Z(444*S(w,bL)/bL),10)b.wrap(d('úKÕõKJiFÎêFfBHĞ£GhIiİeÔX×OH÷[XÉ*')..bF..'.',94,444,21,2)
b.tabs({d('Ğ¢ÇOGê'),bF>0 and d('Ğ£: ')..'+'..bF or d('Ğ£')})if b.filter==1 then cP(208)else cL(208)end
b.bottom(b.back)end
G.reg('odds',{reset=function()r=bg();q.said=nil end,week_end=dl,
extra=function()return r end,setExtra=function(w)r=bg();for f,y in pairs(w or{})do r[f]=y end end,deal_cards=function(an)an[#an+1]={d('ãS*GhI')..q.level()..(r.f>0 and d(' sV[CO!')or''),function()q.said=nil;b.open('train',r.f>0 and 2 or 1)end}end,
screens={train=cH},})
end
