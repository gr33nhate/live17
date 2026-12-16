local G=L17
do
local b=G.V
local Z,aE,S,D,_,O=G.math.fl,G.math.abs,G.math.min,G.math.max,G.math.round,G.math.clamp
local d=b.L
local n,ai,aq,x,ae=b.World,b.Civic,b.Know,b.Hero,b.Items
local i={origin=1,s=nil,pending=false,
goal=0,goalDone=false,mods={},}local w={list={},pending=nil,next=25,news=nil}b.Story,b.Events=i,w
local Y
local function v(y)return y and d(y[1],y[2])or''end
local function bZ(m)return(m.d and(m.d.care+m.d.clean+m.d.safe)or 10)+(m.class or 1)*6+(m.now or 0)*2 end
local function bq(ah,dg)local aL,bE
for C,M in ipairs(ah)do
local c=dg(n.Cities()[M],M)if c and(not bE or c>bE)then aL,bE=M,c end
end
return aL
end
local function cm(ah)return bq(ah,function(m)return m.class==1 and 100-bZ(m)-(m.now or 0)*10 or nil end)end
local function bR(ah)return bq(ah,function(m)return bZ(m)end)end
local function db(ah)return bq(ah,function(m)return m.class>=2 and 100-bZ(m)or nil end)end
local function c5(ah)return bq(ah,function(m)return(m.now or 0)*10-(m.d and m.d.clean or 5)end)end
local function ay(e,da,ch)local s=n.Cities()[e]local dp,dr=n.xy(s.cells[1])local F={}for M,m in ipairs(n.Cities())do
if M~=e and not m.ghost and(not m.roadNet or m.roadNet==s.roadNet)and(not ch or ch(m))then
local dq,ds=n.xy(m.cells[1])F[#F+1]={M,aE(dp-dq)+aE(dr-ds)}
end
end
table.sort(F,function(l,J)if l[2]==J[2]then return l[1]<J[1]end;return l[2]<J[2]end)local k=F[S(da or 1,#F)]return k and k[1]or e
end
local function aJ(e,z)z.cid=e;i.mods[#i.mods+1]=z;return z end
local function R(bS,bF,dd,e,bW)local s=aq.addContact(d(bS,bF),dd,e,0);s.trust=bW;return s end
local function ci(di,bS,bF)b.log(di,d(bS,bF))end
local aC={{id='plain',story='letter',t={'ú '},d={'Ğ XU^jF+UE+FOTæ Ù'}},{id='village',story='road',native=true,pick=cm,t={'Ğ“ '},
d={'øB[OùFBJfFyTáh$6'},go=function(a)a.cash,a.bagType,a.rations,a.edu,a.familyTier,a.meds=6,0,4,1,1,0
x.gainCraft(a,8,14);a.housing,a.homeCid='relatives',a.home
end},{id='ruins',story='rebuild',native=true,pick=db,t={'Ğ“jézY'},
d={'ÀİCsdùPP XÚÕHĞ­Äo Õ'},go=function(a,e)a.cash,a.rations,a.noKin=16,3,true
aJ(e,{clean=-7,care=-7,safe=-5,econ=-40,left=260,total=260,ruin=1})if b.Past then b.Past.makeRuin(e);ai.economy()end
ae.ownedHome[e]={cond=2,upkeep=4,tenant=false,rentRate=20}x.gainCraft(a,4,8)end},{id='lame',story='own_way',pick=bR,t={'Ğ‘Q^jFGá~U'},d={'şeBÉFÔT^ ÓÁíz+'},
go=function(a)a.cash=110;a.traits.lame=true;ae.bag[15]=1;a.stats[6]=S(10,a.stats[6]+1)end},{id='face',story='own_way',pick=bR,t={'Ğ‘Q^jFÈÁUCÏù'},d={'øAoqoõßFyWZrh='},
go=function(a)a.cash=95;a.traits.scar=true;a.stats[2]=S(10,a.stats[2]+1)end},{id='lungs',story='own_way',pick=c5,t={'÷ Á'},d={'öJRPKÊ pXWEá'},
go=function(a)a.cash=58;a.traits.lungs=true;a.meds=2;a.health=78;a.chronic=1 end},{id='deaf',story='own_way',native=true,t={'Ğ“'},d={'Ğ BáDNAB*wz'},go=function(a,e)a.cash=40;a.traits.deaf=true;x.gainCraft(a,7,26)
R('ĞœĞ°ÑÑ‚ĞµÑ€ ĞĞºĞ¸Ğ¼','Master Akim',d('ä=ÿFYÖÉ'),e,48)end},{id='debt',story='debt',native=true,t={'÷ôÇ^['},d={'úù ç@ ÕF~B$180 ['},
go=function(a,e)a.cash=24;a.familyTier=1
b.EduLaw.loans[1]={id=1,country=n.Cities()[e].country,principal=180,rate=0.12,accruedInt=0,weeklyPay=5,nextDueDay=14,stage=0,kind='family'}end},{id='prison',story='second',t={'À õ'},
d={'÷wXF$11 BpÃFWZzõRCŞ'},go=function(a,e)a.cash,a.traits.record,a.noKin,a.housing,a.homeCid=11,true,true,'none',0
a.stats[1]=S(10,a.stats[1]+1);a.tent=true;a.rations=3
R('Ğ“Ñ€Ğ¸ÑˆĞ° Ğ¡Ğ¸Ğ¿Ğ»Ñ‹Ğ¹','Hoarse Gregory',d('ÍBÉ'),e,40)
end},{id='heir',story='house',t={'øîsDw'},d={'Ğ§ï^j BÕFWZÜRf-wKzV'},go=function(a,e)a.cash,a.noKin=20,true
ae.ownedHome[e]={cond=1,upkeep=6,tenant=false,rentRate=30}
end},{id='refugee',story='stranger',foreign=true,t={'Ğ‘ù'},d={'Ğ§ï~DJYFBGÇFBYW'},go=function(a)a.cash,a.traits.foreign,a.noKin,a.housing,a.homeCid=9,true,true,'none',0
a.tent,a.rations=true,4;a.stats[2]=S(10,a.stats[2]+1)end},{id='orphan',story='sibling',t={'÷GAÿÖÉz'},d={'öqJ@ByëõCUEÖYp'},go=function(a)a.cash,a.noKin,a.familyTier,a.housing,a.homeCid=19,true,1,'none',0 end},
{id='soldier',story='comrade',t={'÷[ÓKLîCwÇ'},d={'öÿFW~BïCÃÒ'},go=function(a,e)a.cash,a.bagType,a.rations,a.chronic,a.stress,a.health=22,3,5,1,38,80
a.stats[1],a.stats[2]=S(10,a.stats[1]+1),S(10,a.stats[2]+1);a.tent=true;a.traits.shell=true
end},{id='sailor',story='shore',t={'Ğœãu*Nà'},d={'÷ÔÃMFAXìEôCdf×Ï'},
go=function(a,e)a.cash,a.noKin,a.housing,a.homeCid,a.bagType=46,true,'none',0,2
x.gainCraft(a,6,16);x.gainCraft(a,4,8)R('Ğ‘Ğ¾Ñ†Ğ¼Ğ°Ğ½ Ğ ÑĞ±Ğ¾Ğ¹','Pockmarked Boatswain',d('RàEY'),e,42)end},{id='outcast',story='will',native=true,pick=bR,t={'Ğ›ÁÇ^YîsDo'},
d={'Ğ‘Q~ôFpÜÙ~òFXÚWDõ'},go=function(a)a.cash,a.familyTier,a.noKin,a.outcast,a.edu=14,3,true,true,D(3,a.edu or 1);a.housing,a.homeCid='none',0;a.stats[5]=S(10,a.stats[5]+1)end},
{id='artist',story='canvas',t={'Ğ¥ÕOuÛ G'},d={'ú*ÓY~TYFBArsSJ'},go=function(a)a.cash,a.familyTier,a.rations=12,1,1;a.stats[6]=S(10,a.stats[6]+2);a.mood=60;x.gainCraft(a,5,18)end},
{id='exile',story='exile',foreign=true,t={'÷'},d={'öRîMBADQõHúQíEŞOù'},go=function(a)a.cash,a.traits.foreign,a.traits.record,a.noKin,a.housing,a.homeCid=30,true,true,true,'none',0
a.edu=D(3,a.edu or 1);x.gainCraft(a,15,20);a.rations=3
end},{id='farmer',story='land',native=true,pick=cm,t={'Ğ—MeY~ô'},d={'şFLFWGAB$140 å'},go=function(a,e)
a.cash,a.rations,a.familyTier,a.noKin=18,6,1,true
x.gainCraft(a,8,24)ae.ownedHome[e]={cond=5,upkeep=4,tenant=false,rentRate=15,up={garden=1}}b.EduLaw.loans[1]={id=1,country=n.Cities()[e].country,principal=140,rate=0.12,accruedInt=0,weeklyPay=4,nextDueDay=21,stage=0,kind='family'}
end},}i.ORIGINS=aC
function i.originTitle(t)return v(aC[t or i.origin].t)end
local bf={lame={{'Ğ¥'},{'Ğ¨éLZAJAPFz eC*4 HóÒõKGDFJLKBä~Jf.'}},
scar={{'úB*Ïù'},{'ö WZdNK+fUFLê+KLXAçHóÒÖWDõ.'}},lungs={{'÷ Á'},{'Ğ—jCh×C90F[ÛBäÿHóÒõKD^jFÁCMÄBÜ.'}},
deaf={{'Ğ“'},{'è=ãdÏõKse+FyWZdNKÅHóÒÖî=^JK(q1930 .).'}},shell={{'ü'},{'øNdJDKT^eIFïCàEy+HóÒõKõFf BDiFÕS~EWù.'}},
record={{'÷'},{'Ğ¥ïCNK*JfFLêhYNÁC26 +ÍIç.'}},foreign={{'Ğ§'},{'ş=NCJDÁKse+Cğ×C26 +ÍIJf.'}},
}i.TRAITS=bf
function i.traitLines(a)local F={}for C,f in ipairs({'blind','arm','leg','eye','lame','scar','lungs','deaf','shell','record','foreign'})do
if a.traits and a.traits[f]and bf[f]then F[#F+1]={v(bf[f][1]),v(bf[f][2])}end
end
return F
end
function i.trustGain(a,g)if a.traits and((a.traits.deaf and not ae.hasItem(16))or(a.traits.foreign and(a.weeksExp or 0)<26))then return D(1,Z(g*0.6))end
return g
end
local function aa(e)return n.S(b.hero)==e end
local function ac(a,g)
if a.cash<g then b.err=d('øCQÖ+&ÌÔ')..b.dollars(g);return false end
a.cash=a.cash-g;return true
end
local function bO(e)return ae.ownedHome[e]end
local function aB(a,c,dn)return(a.weeksExp or 0)-(c.wk or 0)>=dn end
local function E(a,g)a.stress=O((a.stress or 0)-g,0,100);a.mood=O((a.mood or 60)+g,0,100)end
local function L(e,g)if b.Politics then b.Politics.addFame(e,g)end end
local function bl()local bU=0
for C,aw in ipairs(b.EduLaw and b.EduLaw.loans or{})do if aw.kind=='family'then bU=bU+aw.principal+aw.accruedInt end end
return bU
end
local au={{{'ş'}}}local a1={letter={t={'÷ÙJ~JÃT'},{x={'èJ~fù=æ^ÿFdYBJÃå&+æ^÷A jA{c} oùÊÖYp p + BhòÌHĞ‘áALPPFÔLÃIY.'},o={{{'÷ÑŠÛìBîä'}}},aim={'şÊEjA{c}'},
start=function(c,e)c.cid=ay(e,2)end,done=function(a,c)return aa(c.cid)end},{x={'÷ATMíçiWéCEW&ÚNKMeåõ TõHÀGÁ JÃåFP B[E[MHûúùR YqZAıFâ€” TM .'},
o={{{'öŞI$30 â€”RÁFÄr+EÉ'},function(a)a.cash=a.cash+30 end},{{'ÀGDì['},function(a,c)R('Ğ¡Ğ°Ğ²Ğ²Ğ°','Savva',d(''),c.cid,62);a.hasRec=true;E(a,10);c.n=1 end},{{'óÆìYìÅÎ'},function(a,c)R('Ğ¡Ğ°Ğ²Ğ²Ğ°','Savva',d(''),c.cid,45);x.gainCraft(a,9,10);x.gainCraft(a,8,6);c.n=2 end}},
aim={'ÀGìÿÁ AÎùAw^õ'},done=function(a,c)return b.elapsed-c.day>=60 end},{x={'ÀiEÃE jA{c}H÷AÖzÇBo&T~J@F*×ÎCğIDKBoAÑ„@Hö WòCKe.'},o={{{'÷JOIÃÒ'},function(a,c)a.cash=a.cash+(c.n==1 and 70 or c.n==2 and 45 or 12);E(a,15)end}}}},
road={t={'şjA NO'},{x={'Ğ‘ê=ãS&fõAÛõKXÚJHö Nh+KBJäFBËBqFAEÏàEjA{c} eIHøAjrBğõ +Íõ ÌÔf~d$25.'},
o=au,aim={'÷Wì$25&JfA*Ñ„NFXFLÇ^pJZ'},start=function(c,e)c.home=e;c.cid=ay(e,1,function(m)return m.class>=2 end)end,done=function(a)return a.cash>=25 end},{x={'şeBÈJÇHöG]R]ëÁ İs&N~Å@AWÊWXùFhQÖ$20 BJ zHûĞ£sIâ€” LÁıFâ€” TM .'},o={{{'úÊ$20 *WXù'},function(a,c)if not ac(a,20)then return false end
aJ(c.home,{clean=3,care=1,left=1,total=0});ai.refresh();L(c.home,20);a.energy=D(5,a.energy-20);c.n=1;E(a,10)ci(d('üù'),'Ğ”ĞµÑ€ĞµĞ²Ğ½Ñ Ğ¿Ğ¾Ğ»ÑƒÑ‡Ğ¸Ğ»Ğ° Ñ‡Ğ¸ÑÑ‚ÑƒÑ Ğ²Ğ¾Ğ´Ñƒ.','The village has clean water now.')end},{{'Ğ‘NIeBBQ'}}},
aim={'şÈJíEjA{c}'},done=function(a,c)return aa(c.cid)end},{x={'Ğ“j {c}HĞ¢JoÇ^wF×ÎæFOÄhjoVßHĞ—ÎIhYõFRdBfåÓHĞœÔDÊ]XUFÔYÊëÁíqAL Ü.'},o=au,aim={'÷ŞI@Á BfJfÊVC+Í'},done=function(a,c)return ae.lease~=nil and aB(a,c,4)end},
{x={'Ğ˜ NBëEÃÒHĞ‘êÆKhëÊ+FAëÊ*JOHöOrï^zW^ëÃU&ûĞœ[XCJoõFTudÑÄÍM()ı.'},
o={{{'óÊ[X u'},function(a,c)R('Ğ—ĞµĞ¼Ğ»ÑĞº Ğ¢Ğ¸Ñ…Ğ¾Ğ½','Tikhon from home',d('ëM îs'),c.cid,58);E(a,12)end},{{'ÀİÊÕÒ^$15'},function(a,c)if not ac(a,15)then return false end;L(c.home,15);E(a,18)end}}}},
rebuild={t={'ÀXŞIj'},{x={'À[=*Ïù KæHü[XùdpÇFJ MFUõ iKXÚÑ„YIâ€” RHĞ›õBUõKyLM BfK*o Õ&ÚDSFYSFDŞIÒU.'},
o={{{'èJIpMRÉCEô'},function(a,c)a.energy=D(5,a.energy-25);L(c.home,8)end}},start=function(c,e)c.home=e;c.cid=e end,aim={'úJfÊÎI3 +ÍB@BLOIw^Õ]E4/10'},
done=function(a,c)local K=bO(c.home);return aB(a,c,3)or(K and K.cond>=4)end},{x={'øAÿBÈJÃIõHş+ QK*XÔÍFBLKEiTHóZRCp[MBBLòÌÃIR.'},
o={{{'ü[XùdB×w ãA($15 w)'},function(a,c)if not ac(a,15)then return false end;aJ(c.home,{clean=4,econ=6,left=1,total=0});ai.refresh();L(c.home,15)end},{{'Ğ‘[OùAyWC($15 w)'},function(a,c)if not ac(a,15)then return false end;aJ(c.home,{care=4,econ=6,left=1,total=0});ai.refresh();L(c.home,15)end},
{{'øU^Õã ($5 w)'},function(a,c)if not ac(a,5)then return false end;aJ(c.home,{safe=4,econ=6,left=1,total=0});ai.refresh();L(c.home,12);a.stress=O(a.stress+8,0,100)end}},aim={'ÀGìÎILX'},done=function(a,c)return b.elapsed-c.day>=150 and aa(c.home)end},
{x={'øArfÜËIËTHøCË LÒÿFAËêqùeOW]BwÏ×]UHöq=KyJ&ûĞ“j YEW-ÄÉHĞœdLôíAoı.'},
o={{{'÷ËSíBZSíRJ'},function(a,c)L(c.home,35);a.hasRec=true end},{{'úTQß&QKwàEÕá'},function(a)E(a,20)end}}}},own_way={t={'À-'},
{x={'ödë×Ï&YMAK+FLZRHö VCPWCÈÑŠO:éjC{c} áDNABîïÿCqBNKÈÿõ PHĞ˜]ÌdzBB[=.'},
o={{{'ØLOIÅ'}}},aim={'şÊEjA{c}'},start=function(c,e)c.cid=ay(e,1,function(m)return m.class>=2 or(m.now or 0)>0 end)end,done=function(a,c)return aa(c.cid)end},{x={'ö PBUHøÄhMÖBhfXKËH÷ÙGDAöNALToÖLæ&ûĞ§àE? Ğ ôÎFÿFWZJ~ÈàKeF@BõFuWZÜ]ÒÔë?ı'},o={{{'Ğ ôÎ&SíráDG'},function(a)x.gainCraft(a,7,14);x.gainCraft(a,11,10)end},
{{'öÿI($10 AQNM)'},function(a)if not ac(a,10)then return false end
local M=a.traits.lame and 15 or a.traits.deaf and 16 or a.traits.lungs and 17 or 4
ae.bag[M]=1
ci(d('Ğ'),'Ğ’Ğ°Ğ¼ ÑĞ´ĞµĞ»Ğ°Ğ»Ğ¸: '..ae.def(M)[2]..'.','They made you: '..ae.def(M)[3]..'.')
end},{{'Ğ›õ'},function(a,c)R('Ğ’ĞµÑ€Ğ° Ğ¸Ğ· Ğ°Ñ€Ñ‚ĞµĞ»Ğ¸','Vera of the workshop',d('çGç'),c.cid,64);a.hasRec=true;E(a,10)end}},aim={'úJfÊ12 +ÍI*õ^Jf'},done=function(a,c)return aB(a,c,12)end},
{x={'øAÏùCoqçU@ eIÖÉYùQHĞ£ +EACsFBÚfiK*oqÙFÄdYVCfVHûöRÏHü?ı'},
o={{{'èTÊÁ ÉÔBLÒ'},function(a)local s=n.S(b.hero)or a.startCid;R('Ğ£Ñ‡ĞµĞ½Ğ¸Ğº ĞœĞ¸ÑˆĞºĞ°','Misha the pupil',d(' '),s,60);L(s,12);E(a,20)end},{{'şÊÅqP'},function(a)E(a,10)end}}}},
debt={t={'úù=æ^['},{x={'úù ç@ Ñ„@õFõ rB$180 [HüsSã Ğ›pIh^P=FÚÆDESVHûÀŞI[ËGé+ÍõFâ€” TM Fâ€” BdRBÓCLzßı.'},
o=au,aim={'÷Oì[ E$90 (ËêûĞ‘ı)'},start=function(c,e)c.cid=e end,done=function()return bl()<=90 end},{x={'Ğ›pIëÁ HûÀ[=YHĞ£oõHĞ•DILÈ pÜIDMUCAN&fÛBôXÚBhJQFÄÌiı.'},o={{{'úÛBôXÚ(iuÓ)'},function(a,c)for C,aw in ipairs(b.EduLaw.loans)do if aw.kind=='family'then aw.principal,aw.accruedInt=0,0 end end
if b.rollHero(100)<=40 then b.EduLaw.openCase(c.cid,d('ÀGw JU'),70,14,3);b.err=d('øAwMCoqçU@ QzHøYe .')else b.err=d('ş[ pÜHĞ§ÄEyôX+FdhM.')end
end},{{'úTQíBQìTuQ@'},function(a)E(a,5);a.hasRec=true end}},aim={'ØÜI[ LUDõ'},done=function()return bl()<=0 end},{x={'Ğ›pIòÌ JÃåHøAÈjCLNufù&ûØ h*THøATDAMeWHú() LÁıHĞœMeæ]B×.'},o={{{'÷JOIJÃå'},function(a,c)E(a,30);R('Ğ›Ğ°Ğ·Ğ°Ñ€ÑŒ','Lazar',d('^sSã'),c.cid,60)end}}}},
comrade={t={'ÀÃEZoiÿ'},{x={'ö LËCÿêKÃÒHĞÅ^fM àEyLîsõõ U&ûĞ•îBZFfÛBHóChòıHøAWòCj {c} BBÏùFBÕá.'},
o={{{'ú'}},{{'÷YMAÆÉ'},function(a,c)c.n=1;a.stress=O(a.stress+8,0,100)end}},start=function(c,e)c.cid=ay(e,2)end,aim={'şÊEjA{c}'},done=function(a,c)return aa(c.cid)end},
{x={'ĞÅqLTM LMHşòIfÜAeÿ*qW^*zT BJRÁ LAEo^PHĞ—AÁ õW^VíMuqËpBĞÅHÀÃ]K+EhEAX.'},
o={{{'úÊÃEBJTÊJ'},function(a,c)R('ĞœĞ°Ñ€Ñ„Ğ°, Ğ²Ğ´Ğ¾Ğ²Ğ° ĞĞ½Ğ´Ñ€ĞµÑ','Martha, Andrew\'s widow',d('Á '),c.cid,58);E(a,12);c.n=2 end},{{'÷TQFÄÚL Gô'},function(a,c)R('ĞœĞ°Ñ€Ñ„Ğ°, Ğ²Ğ´Ğ¾Ğ²Ğ° ĞĞ½Ğ´Ñ€ĞµÑ','Martha, Andrew\'s widow',d('Á '),c.cid,48);a.stress=O(a.stress+6,0,100)end},
{{'úçìÃEB$15'},function(a,c)if not ac(a,15)then return false end;R('ĞœĞ°Ñ€Ñ„Ğ°, Ğ²Ğ´Ğ¾Ğ²Ğ° ĞĞ½Ğ´Ñ€ĞµÑ','Martha, Andrew\'s widow',d('Á '),c.cid,52);E(a,6)end}},aim={'öNÌíuU^O&fJfÊ8 +Í'},done=function(a,c)return aB(a,c,8)end},
{x={'øõRRğ×ChÆÌÃIKÇHĞ£G]LT&TJo^BÏDéWõ Ï+åHĞœMuVFÄÅ@ DÊôFÄDGKÒDFBJoVFBBdqL^*ÒD.'},
o={{{'øÃÊôRÁFÄLO'},function(a)a.traits.shell=nil;a.chronic=0;E(a,25)end},{{'ÀİÊZMõ t$8'},function(a)if not ac(a,8)then return false end;a.traits.shell=nil;E(a,22);a.hasRec=true end}}}},
shore={t={'Ğ‘'},{x={'Ğ—ô~hTäVßFBKÑZEZOHĞ‘ùáÚ=ãS&ûöÁFëÏHĞ¢ğIÃIìÙFCÕ]hVßıHüZA×MAJÁKBÅqUæ.'},
o=au,start=function(c,e)c.cid=ay(e,2)end,aim={'÷ŞI@Á BfJfÊ4 +Í'},done=function(a,c)return ae.lease~=nil and aB(a,c,4)end},{x={'Ğ‘ùáÚëÁqUwDFÌÿõ [:éjC{c} DKoAûĞ§TıHøCJÈJÏ! Ğ•Á Lç@B*ëW BÿKFÄYÖáÌ.'},o={{{'óÊLfV'}},{{'øCNsS'},function(a)a.stress=O(a.stress+5,0,100)end}},aim={'şÊEjA{c}'},done=function(a,c)return aa(c.cid)end},
{x={'ûĞ§Tı DKoFï~BGYHĞ¥ÚsËV:RNÌIÁéÅq@BLçìYàArYNU^BfÜIy+^D[=õHûö]ÅQHödÁ îSı.'},
o={{{'ö Å:RŞI[õ BfDS'},function(a)a.cash=a.cash+65;E(a,10)end},{{'ü YNU&D[=~ûĞ§Tı'},function(a,c)R('Ğ‘Ğ¾Ñ†Ğ¼Ğ°Ğ½ Ğ ÑĞ±Ğ¾Ğ¹','Pockmarked Boatswain',d('WuD[=^ûĞ§Tı'),c.cid,72);L(c.cid,25);a.cash=a.cash+20;E(a,20)end}}}},
will={t={'ØÜÙ~ò'},{x={'úù TM ÑÄBDFhL×~[İHĞ¢ğIRqWDõFwSOCB+KõäH÷ÙÜ^wÅùæ^ÌRéTáÚÁZuq&ûödÿÁ SCF[X<^P=|~İL>ı.'},o=au,start=function(c,e)c.cid=e end,aim={'ØJfÊÒ&10 +ÍIç'},done=function(a,c)return aB(a,c,10)end},
{x={'şwÅùæ^ÁKR^ÆXUHúù [e BOWEhLTVHûúÚhLÆSHøEÅîEr*LòÌ RjÙı.'},
o={{{'À'},function(a,c)c.n=1;E(a,6)end},{{'øÃÊÃÒ'},function(a,c)c.n=2 end},{{'øCëXS'},function(a,c)c.n=3;a.stress=O(a.stress+10,0,100)end}},aim={'ÀGìÿÁ AÎù'},done=function(a,c)return b.elapsed-c.day>=60 end},
{x={'øfiq rBÆÁ æHØÿOCğÃMBAeIEWùHş]XKjrL [OùFAo]Wò&ûĞ¯RÍ ~rÆXUHĞ¢dNM<|> ÌHÀGDHĞ¯ hP Yı.'},
o={{{'öŞI$150 BLO'},function(a)a.cash=a.cash+150;E(a,10)end},{{'úÊeB*[Où'},function(a,c)aJ(c.cid,{care=3,left=1,total=0});ai.refresh();L(c.cid,35);a.hasRec=true;E(a,22)end}}}},
canvas={t={'ü'},{x={'ödYÃMBfõ [D= BXrTÌHĞ•Á pJ sSã A[é$12FAğI=ãŞFÄ*ÃKyjC{c}éDU^BDBğs +^p[Tõ.'},
o={{{'Ğ£ Á ÿÁ '}}},start=function(c,e)c.cid=ay(e,2,function(m)return m.class>=2 end)end,aim={'şÊEjA{c}'},done=function(a,c)return aa(c.cid)end},{x={'Ğ¥êDU^hMAeBZJHú*sËÖBÿ&pT *LVFÉESP~i=O~@BrTÌFÔA$30.'},o={{{'ÀÃÊLV'},function(a,c)a.cash=a.cash+28;a.energy=D(5,a.energy-20);L(c.cid,8);c.n=1 end},
{{'Ğ£ìV^i=Q'},function(a,c)x.gainCraft(a,13,15);a.hasRec=true;c.n=2;E(a,8)end},{{'öåìTrt$30'},function(a,c)if not ac(a,30)then return false end;c.n=3;E(a,18)end}},
aim={'ÀGìLXABhGìæD'},done=function(a,c)return b.elapsed-c.day>=150 end},{x={'öZJ~T*ëAáFL GHödZBuòFLfPBBLÏFÄ[ChJoVFjEBÑZH÷ZÏÇ^^ëîM P=êqzVW.'},o={{{'ÀGÊõ'},function(a)a.cash=a.cash+120;L(n.S(b.hero)or a.startCid,20);E(a,10)end},
{{'À=ÎìyÉU^[Où'},function(a)L(n.S(b.hero)or a.startCid,35);E(a,28)end}}}},exile={t={'Ğ§ïCŞOù'},{x={'Ğ—AXrDQõRdL@BôXÚBïõ JOùHÀEŞOù]ÌÔJÃQírëçoHúÚoVFÔOrNKfÜZ.'},o={{{'èÃQß'}},{{'èÃQíqWéàEO'},function(a)E(a,6)end}},start=function(c,e)c.cid=e end,
aim={'úJfÊ12 +ÍIÛ U× Íé'},done=function(a,c)return aB(a,c,12)end},{x={'Àiçyf@ GHûøqÆßKYQQFÄdJTÃHĞ¢AÕÒHĞ YAVAÆKYQQFLôrVHĞ¢AçVÎIY=ôı.'},o={{{'ÀÃÊJ'},function(a,c)c.n=1;L(c.cid,25);a.traits.record=nil;x.gainCraft(a,15,8)end},
{{'ÀXÃÊJTO'},function(a,c)c.n=2;a.traits.record=nil;a.cash=a.cash+25;a.mood=D(0,a.mood-25)end},{{'Ğœ'},function(a,c)c.n=3;a.stress=O(a.stress+8,0,100)end}},aim={'ÀGìÎIÿÁ LX'},done=function(a,c)return b.elapsed-c.day>=150 end},
{x={'ö ŞOùRdëBEë×HüOApÜÙF*+^DKäHû÷SÎFâ€” =iKëçHâ€” úQí[ChYÕHøEdëXSHĞ¢KÛRqåUı.'},
o={{{'úDQß&ğIÑÄÕ'},function(a,c)a.traits.foreign,a.traits.record=nil,nil;a.home=c.cid;R('ĞŸÑ€Ğ¸ÑÑ‚Ğ°Ğ² Ğ“Ğ°Ğ½Ñ','Officer Hans',d('JÖyQ'),c.cid,60);E(a,22)end},{{'ÀGìrÕÒ'},function(a)a.traits.record=nil;a.cash=a.cash+40;E(a,10)end}}}},
land={t={'Ğ—'},{x={'Ğ‘uëîM árqN&$140FYCLCÁKqZ=HüjAfiKÙFÄSMHşs =ã@&ûĞ—ôõ hÆÓõHøA+^DŞı.'},
o=au,start=function(c,e)c.home=e;c.cid=ay(e,1,function(m)return m.class>=2 end)end,aim={'÷Oì[ E$70 (ËêûĞ‘ı)'},done=function()return bl()<=70 end},{x={'ÀiM P=éD LHĞ§NÛ LCLÁKjFBÚpQKJH÷İsBDKrpãAB[Q&ÎBDSC×FDKñ'},o={{{'ÀGÊLİrA$60'},function(a,c)a.cash=a.cash+60;c.n=1;L(c.home,-8)end},
{{'÷ÈJIİs^BZ=QßRÉ'},function(a,c)c.n=2;a.energy=D(5,a.energy-15);L(c.home,20);a.cash=a.cash+25 end},{{'ú'},function(a,c)c.n=3;E(a,6)end}},aim={'ØÜI[ LUDõ'},done=function()return bl()<=0 end},
{x={'Ğ‘árqNRdÏHöÎU^ ôB×P ZKCGÇ^FÄBBsHøACDKİsæ^MT&ûĞ e~YS?ı'},
o={{{'Ğ£'},function(a,c)R('Ğ¡Ğ°ÑˆĞºĞ° Ñ Ğ¼ĞµĞ¶Ğ¸','Sasha from next door',d(' '),c.home,60);x.gainCraft(a,8,10);E(a,22)end},{{'úÜIPIqİs'},function(a,c)aJ(c.home,{econ=8,care=1,left=1,total=0});ai.refresh();L(c.home,30);a.hasRec=true end}}}},
legacy={t={'Ğ˜~*ò'},{x={'ö ÿCD[AÁ DMİITu&æFJÁTFVJIyVåHøAğw^DJOùCoC~BX GOFMCDHóFVJIMFWAdÁ Æ[Sñ'},
o={{{'ØÃÊğ×^e'},function(a)E(a,8)end},{{'Ğ£JIVJIÈJU'},function(a,c)c.n=1 end}},start=function(c,e)c.cid=e end,aim={'öDÊ*U&fJfÊ10 +Í'},done=function(a,c)return aB(a,c,10)end},
{x={'øAÏùCoqçU@ çiHûúÔÏùHĞ˜ LXTHĞ¯RôrGSPõ [e DMßFÁ ÈJífQıHúÚGVßéTáhBfiKqYÕ.'},
o={{{'ö '},function(a)a.cash=a.cash+22 end},{{'óÆìJTÊEÆ'},function(a)E(a,16);a.hasRec=true end}},aim={'ÀGìLXAw^õ'},done=function(a,c)return b.elapsed-c.day>=150 end},
{x={'Ğ¢Ïê*òBLPHĞœDN JoVFTWCRÅÊ*Uw&Å+FoC@BÈHĞœÉAQK*o.'},
o={{{'ú '},function(a,c)L(c.cid,12);E(a,25)end},{{'Ğ¢ Á'},function(a)E(a,14);x.gainCraft(a,16,6)end},{{'úçìçzõ'},function(a)E(a,18)end}}}},second={t={'öZG^J'},
{x={'öjApÜÃIAUHö Táh$11 BJTHøJPITM *ÆÿO&ûÀN×^Îù ÅÖÁıHĞ“iFqWZÜRdÍFïCÁKNÛ j.'},
o={{{'üÌIôrBLBÃÊJf'}}},start=function(c,e)c.cid=e end,aim={'úJfÊ4 +Í'},done=function(a,c)return aB(a,c,4)end},{x={'Ğ“iAëÁ Uõ EÁWHûÀ[K+ÍõFLI$30HĞ¢dCYFuWrhÿÁ ıHúÚhfiKyËp.'},o={{{'öŞIÁZuB$30'},function(a,c)a.cash=a.cash+30;c.n=1
if b.rollHero(100)<=40 then b.EduLaw.openCase(c.cid,d('Ğ¥J+OCJU'),60,21,3);b.err=d('Ğ§NÛ A~ëBqÈWHøYe .')end
end},{{'ú'},function(a)a.stress=O(a.stress+10,0,100)end},{{'óÊàEuC*Jf'},function(a,c)local s=R('Ğ“Ñ€Ğ¸ÑˆĞ° Ğ¡Ğ¸Ğ¿Ğ»Ñ‹Ğ¹','Hoarse Gregory',d('JfÖÉU'),c.cid,70);s.role=d('JfÖÉU');a.energy=D(5,a.energy-15);c.n=2 end}},
aim={'øJI26 +ÍIÉUEç'},done=function(a)return(a.weeksExp or 0)>=26 end},{x={'ö JCoRMBUõ áHö +^FÅÎEBçHĞ“JÑ„dEGC[CVHĞ§UOuÓChL [=&~+EÑÄÈÇRZO.'},o={{{'÷ìárB×B*Ïù'},function(a,c)a.traits.record=nil;E(a,c.n==2 and 30 or 20);a.hasRec=true end}}}},
house={t={'ş]wõGU^Áæ'},{x={'Ğ¢ÁåRdhÍBBJHú*ç@Ao]Õ&ÜAÆÃËFyMCJDÁKNÁpFİsBçKçæFETW^dÚÕDS.'},
o=au,start=function(c,e)c.home=e;c.cid=e end,aim={'óOIÕ]E4/10 (ĞœÉEâ†’ Ğ–@Á)'},done=function(a,c)local K=bO(c.home);return not K or K.cond>=4 end},{x={'ÀX L=ù^YËIÉêqÃáHĞ¢Áêõ IğÃMIqô-ZFLÃÇ]XU^wHĞo ÓÁKAO $35HøAWòÙ ÉIÈJÇ^Å.'},o={{{'ÀGÊÃá'},function(a)a.cash=a.cash+35 end},
{{'øÃÊEÅ'},function(a,c)c.n=1;E(a,8)end}},aim={'ş=ÉBÕ]E8/10'},done=function(a,c)local K=bO(c.home);return not K or K.cond>=8 end},{x={'ş]DKÒF*VŞßHøAÜùCçiéjU]MÄNKézTHúÚ=ãSFÄLM *juVFBÆKLVIyMCŞIÌ.'},o={{{'óçìäO'},function(a,c)E(a,25);if c.n==1 then R('Ğ“Ğ¾ÑĞ¿Ğ¾Ğ´Ğ¸Ğ½ Ğ.','Mr N.',d('zR^Áæ'),c.home,75);a.cash=a.cash+60 else R('Ğ“Ğ¾ÑĞ¿Ğ¾Ğ´Ğ¸Ğ½ Ğ.','Mr N.',d('zR^Áæ'),c.home,45)end end}}}},
stranger={t={'Ğ§ '},{x={'ödğBJOùrqXO]HĞ—ÎIYCjoõíBYC[QHĞ¥êUBpÃMAoC~qWFBLJŞIÁ hQ@Eî=.'},
o=au,start=function(c,e)c.cid=e end,aim={'÷ŞI@Á BYBJf'},done=function(a)return ae.lease~=nil and b.Jobs and b.Jobs.current~=nil end},{x={'øAÜCdîMBGÌõ ÅHĞ–eÿ*qÅÁW]SÖPIBhÒÖİSQ&zBGQHödBõ Îù Yp.'},o={{{'úÊ$10 BLTQFCUà'},function(a,c)if not ac(a,10)then return false end;R('ĞœĞ°Ñ€Ğ¸Ñ Ñ Ñ€Ñ‹Ğ½ĞºĞ°','Maria from the market',d(''),c.cid,66);E(a,12)end},
{{'óTÊj'},function(a,c)R('ĞœĞ°Ñ€Ğ¸Ñ Ñ Ñ€Ñ‹Ğ½ĞºĞ°','Maria from the market',d(''),c.cid,35)end},{{'À '},function(a)a.mood=D(0,a.mood-10)end}},aim={'úJfÊ26 +Í'},done=function(a)return(a.weeksExp or 0)>=26 end},
{x={'Ğ§UOuÆÁRrÑ„@õRîFÛ æFBÆÌ LHĞ—Aòõ İsêÆ@FWZÜ^äFhpVyùeÙHödfV@BBZELZ]LÏFÄfV@Bhá.'},
o={{{'ú'},function(a)a.traits.foreign=nil;E(a,25)end}}}},sibling={t={'÷'},{x={'öqJPBEJÇ]WiÕJFWAo]EôHúK+Á DMIL=*fÜBqPOùHÀiõæ^yJOßéjC{c}.'},o=au,start=function(c,e)c.cid=ay(e,2);c.cid2=ay(c.cid,3)end,aim={'şÊEo&{c}'},done=function(a,c)return aa(c.cid)end},
{x={'ĞoiqTäÖ[=:RÓÊhLUHøAD[Cr+ED^ä^BDêÍ ELZT.'},o={{{'ş $10'},function(a,c)if not ac(a,10)then return false end;c.cid=c.cid2 end},
{{'èÈJIôrÍAAe'},function(a,c)a.energy=D(5,a.energy-35);x.gainCraft(a,11,4);c.cid=c.cid2 end},{{'èTÊEfÜå'},function(a,c)c.cid=c.cid2
if(a.stats[5]or 5)<6 then a.stress=O(a.stress+12,0,100);b.err=d('úÚ[M [HóZRÁ CfÜ TÑ„.')end
end}},aim={'ĞÅqÉ&j {c}'},done=function(a,c)return aa(c.cid)end},{x={'şòIfÜAeÿ*RBGHöd[ALTMBfÜåHú*AyWQF[EÅPAÿTBB×+îAZzõ L=rPOù.'},o={{{'úDQíÕ]q+'},function(a,c)R('Ğ¡ĞµÑÑ‚Ñ€Ğ° ĞĞ¸Ğ½Ğ°','Sister Nina',d('oAÉJ'),c.cid,90);E(a,35)
a.noKin=nil;a.home=c.cid;ae.syncHousing()b.err=d('Ğ£ ÉdÉIWQAR&@ÁéÑZ]jCğIÎQUñ')end},{{'ÀÃÊz z'},function(a,c)R('Ğ¡ĞµÑÑ‚Ñ€Ğ° ĞĞ¸Ğ½Ğ°','Sister Nina',d('oAÉJ'),c.cid,85);E(a,25);a.cash=a.cash+25 end}}}},
}local function aT(y)local c=i.s or{}local m=n.Cities()[c.cid or 0]return(v(y):gsub('{c}',m and n.title(m)or'?'):gsub('{n}',tostring(c.n or'')):gsub('<([^<>|]*)|([^<>|]*)>',b.person and b.person.sex==2 and'%2'or'%1'))end
function i.def()return i.s and a1[i.s.id]end
function i.chapter()local A=i.def();return A and A[i.s.ch]end
function i.whyTown(e,as)local F=''for C,z in ipairs(i.mods)do
if z.cid==e and(z[as]or 0)~=0 then
F=F..(z[as]<0 and d(' Ğ“j ÿÁ hJ@íKs.')or d(' óÒEBZFÄÍMB×.'))
end
end
for C,o in ipairs(w.here(e))do
if(Y[o.k][as]or 0)~=0 then F=F..' '..v(Y[o.k].t)..'.'end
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
b.log(v(i.def().t),v(I[1])..'.')if not s.done then
c.ended=true
b.log(v(i.def().t),d('Ğ˜Di~pWY.'))
end
return true
end)end
function i.aimText()local c,s=i.s,i.chapter()if not c or not s then return nil end
if c.ended then return d('Ğ˜Di~pWY.')end
if c.pend then return d('Ğ–ÁKoàEÅO')end
return aT(s.aim)
end
local function cW()local g=0;for C,s in ipairs(aq.contacts)do if(s.trust or 0)>=55 then g=g+1 end end;return g end
local be={{{'÷ '},{'yj]DOF8/10'},function()local J=0;for C,k in ipairs(ae.allProps())do J=D(J,k[2].cond)end;return J,8 end},
{{'$2000  '},{''},function(a)return D(0,a.cash),2000 end},{{'ş]OòSV'},{'ÈJ=OC4  4'},function(a)return a.edu or 1,4 end},{{'ĞœDN wàEÍ'},{'õCÅÎE75/100'},function(a)local J=0;for C,y in pairs(a.crafts or{})do J=D(J,y)end;return J,75 end},
{{'ĞœÑ '},{'Lsì*×J'},function()return b.Politics and b.Politics.mayorCid>0 and 1 or 0,1 end},{{'ÀŞNEz'},{'=NCK55'},function()return cW(),5 end},
{{'Ğ£ '},{'LÊy12 LPO'},function()return#aq.visitedCityIds(),12 end},{{'Ğ—'},{'wÁ ÍEqÅ~ù'},function()local J=0;for C,V in ipairs(b.Biz and b.Biz.firms or{})do if not V.illegal then J=D(J,V.level or 1)end end;return J,3 end},
{{'Ğ—[fCzæ'},{'10 zÇ Í *BÛ'},function()return b.Hands and b.Hands.three or 0,10 end},{{'Ğ¢ßAj'},{'5000 éÅ B×ÛÓ'},function()return b.Runs and b.Runs.km or 0,5000 end},
}i.GOALS=be
function i.goalTitle()local ar=be[i.goal];return ar and v(ar[1])or nil end
function i.goalProgress(t)local ar=be[t or i.goal];if not ar then return 0,1 end;return ar[3](b.person)end
local function cB(a,aj)if i.goal==0 or i.goalDone then return end
local l,J=i.goalProgress()if l>=J then
i.goalDone=true
E(a,25)local ce=d('Ğ¦PIBÕDÌÙ&')..i.goalTitle()..'!'b.log(d('Ğ¦'),ce)if aj then aj.stopReason=ce end
end
end
function i.epitaphLine()
local F={}if i.goal>0 then F[#F+1]=d('Ğ¦ û')..i.goalTitle()..(i.goalDone and d('ı ÕDÌÙ')or d('ı DMIZ'))end
if i.s and i.s.ended then F[#F+1]=d(' û')..v(i.def().t)..d('ı ÕSAEWù')end
return#F>0 and(table.concat(F,', ')..'.')or nil
end
local function b9(e)local N=b.Jobs and b.Jobs.current;return N and N.cid==e and N or nil end
local function aY(e,g)for C,s in ipairs(aq.contacts)do if s.cid==e then s.trust=O((s.trust or 20)+g,0,100)end end end
local b0={{'À'}}Y={epidemic={weeks=5,care=-2,econ=-4,ill=25,t={'Ğ­'},x={'ö jC{c} [õKùPBÕáHĞ‘[OùAğL+YF*ò ËwRÃKpæHĞ“=ãŞFÑÄ*Îù.'},
e={'Ğ Ãup[VIYUE×HóÒõKZDFÚL Ü^BD^j.'},o={{{'Ğ‘Nß&pDÃITDw]($6)'},function(a)if not ac(a,6)then return false end;a.meds=(a.meds or 0)+1 end},
{{'óÒÊy[OùC(25 @)'},function(a,o)if a.energy<30 then b.err=d('øCQÖ@.');return false end;a.energy=a.energy-25;x.gainCraft(a,12,6);aY(o.cid,8);L(o.cid,10);if b.rollHero(100)<=30 then a.illness=D(a.illness or 0,1)end end},
{{'Ğ–ìTu@'}}}},harvest={weeks=8,land=true,food=1,t={'ø'},x={'ö DJh+GHĞ¥ jÖqT]pÇ]ÁFyN ÅKW.'},
e={'Ğ•A*$1éeIjFÆéËTéLZAJAjñ'},o={{{'ØDÃ&3 êA$6'},function(a)if not ac(a,6)then return false end;a.rations=(a.rations or 0)+3 end},{{'ÀNVNV'}}}},
strike={weeks=2,econ=-8,job=true,t={'ØD=T'},x={'èCjA{c}RB*ÿHĞ¢ÅõKëæHöBİïùdDKRjKBfŞFåALÁC×.'},
e={'öã pLKBİsFB.'},o={{{'Ğ‘D=ÊÉC(+Í~Û +)'},function(a,o)local N=b9(o.cid);aY(o.cid,10)if N then N.shiftsDone=0;if b.rollHero(100)<=60 and(N.raises or 0)<3 then N.basePay=(N.basePay or N.weeklyPay)+3;N.raises=(N.raises or 0)+1;N.weeklyPay=b.Jobs.effectivePay(a,N.basePay,N.craftId);b.err=d('Ğ¥ : +$3  õ.')else b.err=d('Ğ¥ÚhD@.')end end
end},{{'Ğ    (+$8)'},function(a,o)a.cash=a.cash+8;a.energy=D(0,a.energy-15);aY(o.cid,-12)end},{{'÷TQí[Ç'},function(a)a.stress=O((a.stress or 0)+6,0,100)end}}},building={weeks=10,econ=14,t={'Ğ‘[~DGT'},
x={'ö jC{c} YMBDGS&ÌKPFÛKæFò=ÿupÃoÖ L.'},e={'öT^[FQKñ'},
o={{{'À    (+$9, 25 )'},function(a)if a.energy<30 then b.err=d('øCQÖ@.');return false end;a.energy=a.energy-25;a.cash=a.cash+9;x.gainCraft(a,4,3)end},{{'Ğ£'}}}},
fair={weeks=1,econ=4,biz=1.3,price=0.85,t={'Ğ¯'},x={'ö j {c} ëMAáTHüzPFs=^pFZ=ùdiäKYğ.'},
e={'øsPõ ZodFAwÁ ÍEÆÓÁK[ñ'},o={{{'óŞIKB($4)'},function(a,o)if not ac(a,4)then return false end;E(a,18);aY(o.cid,3)end},
{{'ö    (+$7, 18 )'},function(a)if a.energy<22 then b.err=d('øCQÖ@.');return false end;a.energy=a.energy-18;a.cash=a.cash+7;x.gainCraft(a,9,3)end},{{'À '}}}},
flood={weeks=6,clean=-3,econ=-6,t={'À'},x={'öXALËIAUHö OO oM jA{c} ËoõKËBBpÜ.'},e={'öXAYF[VIKäÿñ'},
o={{{'øİìBqÎW](22 @)'},function(a,o)if a.energy<26 then b.err=d('øCQÖ@.');return false end;a.energy=a.energy-22;aY(o.cid,8);L(o.cid,12);o.left=D(1,o.left-3)end},{{'÷ÊwBÿ'}}}},
crisis={weeks=20,land=true,econ=-14,t={'ü'},x={'Ğ‘BpÜBòB*eFLZ]*+ÍõHĞ“VdKXGFÔr zADKNs.'},
e={'ÀE^DJheCoT^BOCM=FëNÔ*ŞIÎù.'},o={b0}},boom={weeks=16,land=true,econ=10,t={'Ğ¥jCÅY'},x={'ØXdL@BpTd*XRğÁHşCwdëYõ&DMEàñ'},
e={'ÀEDJh[CJfdB×CM=ñ'},o={b0}},war={weeks=44,land=true,econ=-8,food=1,t={'ö'},x={'Ğ£G] ÅÆZGy*ÿBjA{c}RÉEBp=ã@ GÇ^[İHĞ“JOùrğB*JVHúNsBA[õRDG@ÃIJF]ÚÕ=ã@.'},
e={'Ğ•AjFJfdeHĞœïÚBeÿÚëoõHüÄLsSFç+KÔNÛ UEÎù.'},o={{{'Ğ–ÊLÉæ'},function(a)if x.age(a)<=50 and not(b.Politics and b.Politics.mayorCid>0)then b.Scene.push('draft',{})end end},
{{'Ğ£BÈG[ùô'},function(a)if x.age(a)>50 then b.err=d('ö]TM&û÷FfùHĞ‘ÛRı.')else b.Scene.push('draft',{})end end},{{'÷ÈJILB*Ñ„GK($5)'},function(a,o)if not ac(a,5)then return false end;aY(o.cid,6);L(o.cid,6)end}}},
}w.KINDS=Y
local function aK(o,e)if o.cid==e then return true end
local m=n.Cities()[e or 0]return o.co~=nil and m~=nil and m.country==o.co
end
local function ck(e,as,ag)local u=ag or 0
for C,o in ipairs(w.list)do
local f=Y[o.k]
if f and f[as]and aK(o,e)then u=u+f[as]end
end
return u
end
function w.illnessRisk(e)return e and ck(e,'ill')or 0 end
function w.foodExtra()local e=n.S(b.hero);return e and S(2,ck(e,'food'))or 0 end
function w.priceMult(m,c2)
local z=1
for C,o in ipairs(w.list)do
if aK(o,m.id or 0)then
local f=Y[o.k]if f.price then z=z*f.price end
if f.food and c2==1 then z=z*1.5 end
end
end
return z
end
function w.bizMult(V)local z=1
for C,o in ipairs(w.list)do if Y[o.k].biz and aK(o,V.cid)then z=z*Y[o.k].biz end end
return z
end
function w.here(e)local F={}for C,o in ipairs(w.list)do if aK(o,e)then F[#F+1]=o end end
return F
end
function w.title(o)return v(Y[o.k].t)end
function w.effect(o)return v(Y[o.k].e)end
local function cC(m,A)
local e,aS=m.id or 0,0
local l={care=0,clean=0,safe=0}for C,z in ipairs(i.mods)do
if z.cid==e then
local f=(z.total or 0)==0 and 1 or D(0,z.left)/z.total
for u in pairs(l)do l[u]=l[u]+(z[u]or 0)*f end
aS=aS+(z.econ or 0)*f
end
end
for C,o in ipairs(w.list)do
if aK(o,e)then
local f=Y[o.k]for u in pairs(l)do l[u]=l[u]+(f[u]or 0)end
aS=aS+(f.econ or 0)end
end
for u,y in pairs(l)do if y~=0 then A[u]=O(_((A[u]or 5)+y),1,10)end end
m.econMod=aS~=0 and _(aS)or nil
end
function w.spawn(ab,e)
local f=Y[ab]local m=n.Cities()[e]local o={k=ab,cid=not f.land and e or nil,co=f.land and m.country or nil,left=f.weeks}w.list[#w.list+1]=o
if ab=='war'and b.Past then b.Past.warStart(o)end
local c8=not(b.jailed and b.jailed())and(n.S(b.hero)==e or(f.land and n.C(b.hero)==m.country))
local bb=f.land and n.title(n.Countries()[m.country])or n.title(m)b.log(d('÷'),v(f.t)..' Â· '..bb..'.')w.news=v(f.t)..': '..bb
if c8 then w.pending=o;o.seen=e end
ai.refresh()return o
end
local function de()
local e=n.S(b.hero)local bj=n.Cities()if not e or bj[e].ghost or b.rollHero(100)<=30 then
for C=1,12 do local u=b.rollHero(#bj);if not bj[u].ghost then e=u;break end end
end
if not e then return end
local m=bj[e]local ad={'epidemic','building','fair','fair','harvest'}
if b9(e)and m.class>=2 then ad[#ad+1]='strike';ad[#ad+1]='strike'end
local cn=false
for A=1,6 do local cf=n.near(m.cells[1],A);if cf and n.W(cf)~=nil then cn=true end end
if cn then ad[#ad+1]='flood'end
if b.Past and b.Scene.dice(9)==1 and not b.Past.recentWar(m.country,12)then ad={'war'}end
if#ad>1 and b.rollHero(4)==1 then ad[#ad+1]='crisis';ad[#ad+1]='boom'end
for C=1,4 do
local ab=ad[b.rollHero(#ad)]local b4=ab==w.last
for C,o in ipairs(w.list)do if aK(o,e)and(o.k==ab or(Y[ab].land and Y[o.k].land))then b4=true end end
if not b4 then w.last=ab;w.spawn(ab,e);return end
end
end
local function b_(a,aj)local bi=false
for t=#w.list,1,-1 do
local o=w.list[t]o.left=o.left-1
if o.left<=0 then
table.remove(w.list,t);bi=true
if o.k=='war'and b.Past then b.Past.warEnd(o)end
if aK(o,n.S(b.hero))then b.log(d('÷'),v(Y[o.k].t)..d(': Á .'))end
end
end
for t=#i.mods,1,-1 do
local z=i.mods[t]if(z.total or 0)>0 then
z.left=z.left-1
if z.left%8==0 then bi=true end
if z.left<=0 then table.remove(i.mods,t);bi=true end
end
end
if bi then ai.refresh()end
if a.alive and(b.elapsed or 0)>=w.next and not w.pending and not b.noEvents then
w.next=(b.elapsed or 0)+18+b.rollHero(24)de()if w.pending and aj then aj.stopReason=v(Y[w.pending.k].t)..'.'end
end
cB(a,aj)end
function i.pickTown(ah)local I=aC[b.originPick or 1]if not I then return nil end
if I.native and not I.pick then return ah[b.rollHero(#ah)],true end
if I.foreign then
local b8=b.person and b.person.home
for C=1,20 do
local s=ah[b.rollHero(#ah)]
if not b8 or n.Cities()[s].country~=(n.Cities()[b8]or{}).country then return s,false end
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
local ak=x.age(a)local dh=({plain=1,lame=1,face=1,deaf=1,lungs=1,debt=1})[I.id]and a.startCid==a.home
if dh then b.Jobs.begin(a,e,(ak<20 and 45 or ak<25 and 70 or ak<62 and 90 or 45)-(I.id~='plain'and 25 or 0))end
if not b.noStory then i.start(I.story,e)end
end
local function cL()b.header(d('÷'))b.text(16,66,d('÷ àEYÁíÑA? öNSCDGå.'),448,18)local l,J=b.pager(662,#aC,7)for f=l,J do
local I=aC[f]local h=96+(f-l)*80
local aV=(b.originPick or 1)==f
b.card(8,h,464,74,function()b.originPick=f end)if aV then b.box(11,h+3,458,68);b.box(12,h+4,456,66)end
b.bold(20,h+10,(aV and'â— 'or'')..v(I.t),440,21)b.text(20,h+42,v(I.d),440,17)end
b.btn(8,722,148,66,d('ø'),b.back)
b.btn(164,722,308,66,d('ø '),function()G.mods.ui_shell.startLife()end)end
local function cP()local c,s=i.s,i.chapter()if not c or not c.pend or not s then i.pending=false;b.screen=n.S(b.hero)and'place'or'map';return end
b.header(v(i.def().t),d(' ')..c.ch..d('  ')..#i.def())local h=92
if c.ch==1 and b.Past then
local C,al=b.Past.ruinText(c.home or c.cid)if al then h=b.wrap(al,h,444,28)+14 end
end
h=b.wrap(aT(s.x),h,444,30)+24
for f,I in ipairs(s.o)do
b.btn(8,h,464,68,v(I[1]),function()if i.choose(f)then b.screen=n.S(b.hero)and'place'or'map'end
end)h=h+78
end
if not(c.ch==1 and#s.o==1)and s.done then
b.btn(8,h+10,464,54,d('úìDiõ'),function()c.off=true;i.pending=false;b.screen=n.S(b.hero)and'place'or'map'end)
elseif c.ch==1 then
b.btn(8,h+10,464,54,d('Ğ–ìÛ õV'),function()c.off=true;i.pending=false;c.pend=false;b.screen=n.S(b.hero)and'place'or'map'end)end
end
local function cJ()local a=b.person
local c,s=i.s,i.chapter()
b.header(d('Ğ˜Di~BùP'),i.originTitle())local h=76
if c and s then
b.bold(16,h,v(i.def().t),448,22)h=b.wrap(aT(s.x),h+32,444,23,7)+6
if not c.pend then
b.line(14,h,466,h)h=b.wrap(d('÷: ')..i.aimText(),h+8,444,26)+8
end
if c.off then
b.btn(8,h,464,56,d('öNÌíuDi'),function()c.off=false;if c.pend then i.pending=true;b.screen='story'end end)h=h+64
elseif not c.ended then
local bB=c.cid and not aa(c.cid)and s.aim and v(s.aim):find('{c}',1,true)
if bB then
b.btn(8,h,228,56,d('óTÊ*T'),function()b.sel=n.cityHex(c.cid);b.center=b.sel;b.layerKey=nil;b.screen='map'end)end
b.btn(bB and 244 or 8,h,bB and 228 or 464,56,d('úìDiõ'),function()c.off=true end)
h=h+64
end
end
for C,cl in ipairs(i.traitLines(a))do
if h<520 then
b.bold(16,h+4,cl[1],448,19)h=b.wrap(cl[2],h+30,444,22)+6
end
end
if i.goal>0 then
local l,J=i.goalProgress()b.bold(16,h+8,d('Ğ¦PIO&')..i.goalTitle()..(i.goalDone and d(' tÕDÌÙ')or''),448,20)
b.box(16,h+40,330,18)b.ink(18,h+42,Z(326*O(l/J,0,1)),14)b.text(354,h+38,b.num(Z(l))..' / '..b.num(J),110,18)h=h+68
end
b.btn(8,S(620,h+6),464,56,i.goal>0 and d('÷ ù')or d('öJIùPIO'),b.go('goals'))
b.bottom(b.go('deals'))end
local function cK()b.header(d('Ğ¦ '),d('Ğ•ÁRLK*Lîs+^DJOù'))for t,ar in ipairs(be)do
local h=70+(t-1)*61
local l,J=i.goalProgress(t)b.card(8,h,464,57,function()i.goal,i.goalDone=t,false;b.dirty=true;b.screen='fate'end)
if i.goal==t then b.box(11,h+3,458,51)end
b.bold(20,h+7,v(ar[1]),320,20)b.text(20,h+32,v(ar[2]),320,17)b.text(346,h+18,b.num(Z(l))..' / '..b.num(J),118,18,true)end
b.bottom(b.go('fate'))end
local function cS()local o=w.pending
if not o then b.screen=n.S(b.hero)and'place'or'map';return end
local f=Y[o.k]local e=o.cid or o.seen or n.S(b.hero)or 1
local m=n.Cities()[e]b.header(v(f.t),o.co and n.title(n.Countries()[o.co])or n.title(m))local h=b.wrap((v(f.x):gsub('{c}',n.title(m))),92,444,30)+14
b.line(14,h,466,h)h=b.wrap(v(f.e),h+12,444,26)+20
for C,I in ipairs(f.o)do
b.btn(8,h,464,68,v(I[1]),function()local cH=G.tx(function()if I[2]and I[2](b.person,{cid=e,left=o.left})==false then return false end
w.pending=nil
return true
end)if cH then
local Q=b.Week and b.Week.lastReport
b.screen=Q and not Q.seen and'week_report'or(n.S(b.hero)and'place'or'map')
end
end)h=h+78
end
end
local function aH()i.s,i.pending,i.goal,i.goalDone,i.mods,i.origin=nil,false,0,false,{},1
w.list,w.pending,w.next,w.news,w.last={},nil,25,nil,nil
end
G.reg('story',{pickTown=i.pickTown,
begin=i.begin,city_mod=cC,day_step=function(a)if a and a.traits and a.traits.shell then a.stress=O((a.stress or 0)+2,0,100)end
i.check()end,week_end=b_,reset=aH,extra=function()return{o=i.origin,s=i.s,g=i.goal,gd=i.goalDone,m=i.mods,e=w.list,n=w.next,w=w.news,l=w.last,p=w.pending and w.pending.k,ps=w.pending and w.pending.seen}
end,setExtra=function(u)aH()i.origin,i.s,i.goal,i.goalDone=u.o or 1,u.s,u.g or 0,u.gd or false
i.mods,w.list,w.next,w.news,w.last=u.m or{},u.e or{},u.n or(b.elapsed or 0)+25,u.w,u.l
if not aC[i.origin]then i.origin=1 end
if i.s and not a1[i.s.id]then i.s=nil end
for t=#w.list,1,-1 do if not Y[w.list[t].k]then table.remove(w.list,t)end end
for C,o in ipairs(w.list)do if o.k==u.p then w.pending=o;o.seen=u.ps end end
i.pending=(i.s and i.s.pend and not i.s.off)or false
end,deal_cards=function(an)local c=i.s
if c and not c.ended and not c.off then
an[#an+1]={v(i.def().t)..': '..i.aimText(),function()b.screen=c.pend and'story'or'fate'end}end
if i.goal>0 then
local l,J=i.goalProgress()an[#an+1]={d('Ğ¦: ')..i.goalTitle()..' Â· '..(i.goalDone and d('ÕDÌÙ')or(b.num(Z(l))..' / '..b.num(J))),b.go('fate')}
else
an[#an+1]={d('Ğ¦PIBh×JY'),b.go('goals')}end
for C,o in ipairs(w.here(n.S(b.hero)or 0))do
an[#an+1]={v(Y[o.k].t)..d(': ÿÁ ')..o.left..d(' .'),function()b.err=v(Y[o.k].e)end}
end
end,screens={origin=cL,story=cP,fate=cJ,goals=cK,world_event=cS},})
end
do
local b=G.V
local Z,S,D,_,O=G.math.fl,G.math.min,G.math.max,G.math.round,G.math.clamp
local d,ba=b.L,b.roll
local n,ai,aq,x=b.World,b.Civic,b.Know,b.Hero
local p={issues={},view=nil,mon=0,plan=nil,gap=3,recent={},rng=1}
local cq=6
local function U(g)p.rng=(p.rng*16807+11)%100003
return 1+Z(p.rng/7)%g
end
local function v(y)return y and d(y[1],y[2])or''end
local function cc(cF)local C,z,h=b.future(cF or 0);return h*12+z end
local cr={{''},{'Ñ„'},{''},{''},{''},{'õ'},{'õ'},{''},{''},{''},{''},{''}}
local function a5(g)return v(cr[(g-1)%12+1])..' '..Z((g-1)/12)end
local b1={{'Ğ£eORÉO'},{'Ğ“ '},{'÷wXUCî='},{'ø '},{'şjÇ^ÏD'},{'ÀJ×^İs'}}
local function cg()return v(b1[ba((n.C(b.hero)or 1)*13,5,#b1)])end
local cx={{{'{l} B{k} LKEJOù'},{'üÃ~{n} +^NÖz^HĞ£ TÕ^Djdw^z^BwB.'}},
{{'ÀXÃÚÕ=ã EZ='},{'{l} B{k} O@BLÏd*NÔBwHĞœODdLMBzBBğMBLÑ„P.'}},
{{'ĞœD rjA{a} fÜ'},{'÷G@B{n} VFerÅMBo:éğ×^J UOùdTMÃI.'}},{{'øX+OC*õ'},{'{k}:RXAËFÔ{n} NeIDMÃIÛ POùH÷ÈJõKXrBL.'}},
{{'Ğ­sùRNÌË'},{'Ğ£ÁÇC jA{a} ÃMBÅO^JFAYB{n} WXùyBXUEfPOT.'}},{{'ÀNPÁKNÛ Ü'},{'Ğ›ÁùALËIyjC{a} BPAyjC{b}HĞ“=ãSFòRÁ LÿVßéËÕ.'},1910,1960},
{{'èEÕEEJ'},{'{l}&ğILXrYõKJFAhNÛ +ÍõH÷ÙiBhòKBZrBz.'},1922,1950},
{{'Ğ¢PãéTÕ]'},{'{l}&*ğ×^LTéjC{a} ëBEwBDFLTBBT.'},1950,1970},{{'÷OuY [='},{'Ğ¯åõ ZåRÍBY jÓB{a} B{b}HĞDGU]ÆK[ChwOIôrUõ.'},1957,1985},
{{'ĞœdSõKDÅCõ'},{'ö WZCjA{a} Lç@BWõNHĞ‘MN ÈM àFÔZEEÈs.'},1965,1999},
{{'ĞœéXU^V'},{'{l} LõäÖWduNVHÀN×]ÃÒ]OBLÆ@BfOIGæ.'},1995,2100},
{{'Ğ£G^Û ÅW='},{'{k} ÈJÖHĞ“=ãKûUMUıFAKÅDÚÑÄ×~LM.'}},{{'øeEçGCU'},{'Ğ£ NàALBXåFWZG^{n}RWHøAhM pÒuÛ õä.'}},
{{'Ğ‘eùdKNÛ {a}'},{'{k}&*òC+LWUHĞ–SPBfÜBWrL Uà BoK ENs.'}},{{'Ğ›TDEÆòU'},{'öJBjA{a} äKTPIwCDÅHĞTBÆßKhåÊÁ J.'}},
{{'ó *ËÓ'},{'Ğ“j {b}&ãPE{n} GyqNDõHĞ›õRPFDjR+qWABT.'}},{{'Ğ—'},{'{l}&*{n} ÌdDMEôUHÀVBjA{a} ÆPBodBÈÍÃ.'}},
{{'ø=~PÛY~j'},{'Ğ˜eNdÌKÏOõéDjrjA{b}HúÿõKA{n} VFJCõß.'},1900,1975},}local cv={{{'ĞœOD Áéfçå'},{'{l}&ëU^YMBjHĞ—j×^z+ù ODAÍAíÿ.'}},
{{'ÀËeKL@ EJ'},{'úïMBM *YHÀiB{n} LJwFA]pWÚLNÏ.'}},{{'ĞœÑ jA{a} ÈÿÖÑ„Ù'},{'{m} ÈÿÖàE{n}-^X LHĞ¢zdïCëÛÏFXdLêV.'}},
{{'ÀGòêyJ'},{'Ğ“j {a}:éThhQÖ+ B{n} DH{m} =ãSFÄD~Yß.'}},{{'Ğ¨WdLäKe'},{'{l}&*OB×Í@BGC[HĞ£SP~ÆßKÿÁ BP.'}},
{{'÷L EÇ ùY'},{'úBfKÁõ ùeFzCwXÌõHÀTBjA{a} fK×Qß.'}},{{'öãdÛ +ÓUD'},{'Ğ“j {b}&Ls@ ZFÄO jH÷ğOuÈÿM OIÁ [ñ'}},
{{'Ğ–eÿÇé=V'},{'Ğ“j {a}:Rğ×C{n} =VOùHøAğw]CpsOBYBÆ^õÖO.'},1900,1965},
{{'ø=~Ñ„ãALÏù'},{'{l}&=ùRwC[HĞ–ÏBjA{b} =[Ç&DMEîÔMT.'}},{{'÷JÿõKUOW'},{'ş~ÑZEÓÚWSÖ {n} fÍ=HúÍdïCÆßKLÒÿOW.'}},
{{'ØWÚE+'},{'Ğ“j {a}&LîCÎŞBNAP~VHĞ¥ã ÅVzÖÁLZ.'}},{{'÷İsBÈeÃILË'},{'{l} B{k} UAJ=ioõHÀİdïCJB{n} éæFÁKOÇ.'}},
{{'Ğ‘ - '},{'Ğ“j {b}&ùerLBwHøG ëÁ ßéJFùeRNÌÏ.'}},{{'ÀŞOuÛ O'},{'Ğ“j {a} Lç@ G=EOTHĞ§^FÅKWÃ~NÛ {n} Îù.'}},
}local a0={{{'üÁ JÚçGD'},{'şN~L jÕ]{a}&WÁ YJ [C[İ=F]ÈAğOTHĞ–MÈ LêV.'}},{{'Ğ§d*hKYp'},{'Ğ“j {a} L[XP *{n} ä=HĞœDN ÅÖQrAT.'}},
{{'Ğ   ù'},{'Ğ uYÁéÿCÈzMUCWùHĞ–*MAwÁFÜrsDKJ=ã.'}},{{'ÀiJuTMíDjô'},{'Ğ“j {b}&P~Ñ„AMAÆ {n} +ÍH÷ZG Á BX@éÆD+.'}},
{{'Ğ¢A[CPà'},{'öÛB*áåéj {a}Fh=ÛÏ:é+^LP@ÃI.'}},{{'ş]ğsÌBUõ'},{'Ğ“j {b}&ÚÌ *XU^ÏùFÆÌí*zH÷İsB[äKBõß.'}},
{{'ó^M LTpO'},{'÷ jA{a}RîM ùHú*YMAwJFõ B{n} +@Ç î=.'}},{{'÷á~ÏY~o'},{'Ğ“B{n} +HĞ–O  jA{b} LOKZEğ×.'}},
{{'úBY Lô'},{'ÀDRÍ {n} +FWZÜCDB*ÉHĞ¢JAÙ]ëÙF=ùdp×.'}},{{'ÀÃEEjuV'},{'Ğ“j {a}&LMRz@ ëYOCyõHĞÅKÆKğsÊfV&ûşı.'}},
{{'Ğ£ ù'},{'Ğ“j {b}&RP G]AV^BMHĞ˜ÿKÜùEEÁ De.'}},{{'üKLäÖM='},{'ĞœPOùAjA{a} pÃMAWAyQHĞ—AÎù {n} õÚ^BBXUELÓO.'}},
{{'÷L EÒ]çG]SP'},{'şwCçiWyjA{b} ëõKCEXé+ÍõH÷äqÈ]ADEoùQ.'}},{{'ş  '},{'Ğ¨Á {n} ÌHÀGÑ„Îã ÈÑŠORÁRVGFTIÈJ éå.'}},
{{'÷ÑŠP L *L'},{'Ğ–SPIjA{a} J@íA{n} ä=HöZG^L fÓÁKÓG.'}},{{'Ğ“=ãÿ^WXù'},{'ü[Xù fM *wÆd{n} +FLê +Eh×ÌBMêRsG.'}},
{{'öãRNÌ WPÁ'},{'ö pÃCTpU&û÷ÔDMFÙ]XB[ıHĞ¥ÚGÌ.'}},{{'Ğ¥[X@Ou*MW+'},{'Ğ“j {b}&[BY@ÃIàEfÜQHÀGME{n} WV.'},1955,2100},
{{'Ğ“jW&Îù ğôe'},{'Ğ—Ád=VõKhLìqYMDwFhJIy[ BÕÉI.'}},{{'Ğ“jW&SCD'},{'öÒ*jFwÒdeHĞ•îBhëÁKBÄBzFSÎIJñ'}},
}local by={cx,{},cv,a0}local aZ={{{'øïdzBJzìÑ„ÚqWHÀQAJ.'},{'óÒ&2 F14 @F$5'},120,14,{cash=5}},{{'ÀGMAÜ~ÈTHúoVí*WHøsôrYJÓ.'},{'Ğ˜Q&3 F10 @'},180,10,{cash=4,stress=-4},{'÷ÈêAoqYËHĞ¥êËMAB=MAe.'},{'÷ÈrhYÏFQEÈBÎIj.'}},
{{'Ğ£SPI*eBÿVFWrJTÊEOåHşGFqäô.'},{'ÀİQ&2 F6 @'},120,6,{craft={6,4},satiety=4}},{{'úÓ]Áõ srAPæ^ÅÒH÷ÙzTFğ×^ÑÙ.'},{'øzS&2 F12 @'},120,12,{satiety=25,trust=2}},
{{'Ğ›õSPæ^Q ÿÖNwHĞ [IÛ î=.'},{'÷JINw&3 F8 @'},180,8,{stress=-14,trust=3}},{{'Ğ sùBÌe P=uğÃÊÃu@ù=HóNRe.'},{'ÀNÃQ&3 F8 @F$4'},180,8,{cash=4,craft={15,3}}},
{{'ÀGÓõ Õ-XrK [Û+HóBhY.'},{'üìA$2'},30,0,{cash=-2,health=4},{'öåqTurä~qwÁFÔDMEàñ'},{'úYRXHÀGÓùAïCV.'}},
{{'Ğ˜ÿrÁAyæHÀsÿ^Mß.'},{'÷J&2 F3 @'},120,3,{stress=-10,trust=2}},}local function bH(e)local aL
for C,s in ipairs(aq.contacts)do if(not e or s.cid==e)and(not aL or(s.trust or 0)>(aL.trust or 0))then aL=s end end
return aL
end
local bw={{'health','Ğ·Ğ´Ğ¾Ñ€Ğ¾Ğ²ÑŒĞµ','health'},{'energy','Ğ±Ğ¾Ğ´Ñ€Ğ¾ÑÑ‚ÑŒ','energy'},{'satiety','ÑÑ‹Ñ‚Ğ¾ÑÑ‚ÑŒ','food'},{'stress','Ğ½ĞµÑ€Ğ²Ñ‹','stress'}}local function bA(a,B,e)local F={}local function aQ(c)F[#F+1]=c end
if not B then return''end
if B.cash then
local A=D(-(a.cash or 0),B.cash);a.cash=a.cash+A
if A~=0 then aQ((A>0 and'+$'or'-$')..math.abs(A))end
end
for C,g in ipairs(bw)do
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
local s=bH(e)if s then s.trust=O((s.trust or 0)+B.trust,0,100);aQ(s.name..d('&=NC')..(B.trust>0 and'+'or'')..B.trust)end
end
return#F>0 and' ('..table.concat(F,', ')..')'or''end
local function bk()local m=n.city(b.hero)return cc(m and(m.class>=3 and 0 or m.class==2 and-1 or-4)or-4)end
local function bI(g)for C,P in ipairs(p.issues)do if P.n==g then return P end end end
local function bK(bT,g,c9)local av=n.Cities()for t=0,30 do
local u=ba(bT+t*7,g,#av)if not av[u].ghost and u~=c9 then return u end
end
return n.S(b.hero)or 1
end
local function bP(aW,g,cD,F)local ad,W=by[aW],{}local h=Z((g-1)/12)for t,l in ipairs(ad)do if h>=(l[3]or 0)and h<=(l[4]or 9999)then W[#W+1]=t end end
for N=1,cD do
local t=W[(ba(aW*91,17,#W)+g*3+N*1)%#W+1]local l=bK(g*11+aW*5+N,3)F[#F+1]={aW,'T',t,l,bK(g*13+aW*7+N,9,l),1+ba(g*5+N,aW,8)}end
end
local function b5(g)local e=n.S(b.hero)or 1
local l={}local ap=b.Events
local aN=0
if ap then
for C,o in ipairs(ap.list)do
if aN<2 then l[#l+1]={1,'E',o.k,o.cid or 0,o.co or 0,o.left};aN=aN+1 end
end
local am=p.plan
if am and am.day>(b.elapsed or 0)and aN<2 then l[#l+1]={1,'F',am.k,am.cid};aN=aN+1 end
end
bP(1,g,3-aN,l)local aD=b.Politics
local ax=3
if aD then
if aD.mayorCid>0 then l[#l+1]={3,'H',1,aD.mayorCid,_(aD.approval[aD.mayorCid]or 55)};ax=ax-1
elseif aD.getFame(e)>=40 then l[#l+1]={3,'H',2,e,aD.getFame(e)};ax=ax-1
else l[#l+1]={3,'M',e,_(aD.approval[e]or(n.Cities()[e].support)or 56)};ax=ax-1 end
end
bP(3,g,ax,l)bP(4,g,2,l)return l
end
local function cz(l,e,b6)local cj=d('')local cb=b.Jobs and b.Jobs.findRegionalLeads(e,nil)or{}for t=1,S(5,#cb)do
local aF=cb[t]l[#l+1]={2,'J',aF.cid,aF.sample.title,aF.sample.weeklyPay,aF.count,aF.distKm}
aq.record(aF.cid,'jobs',aF.sample.title..' $'..aF.sample.weeklyPay..d('/'),cj,true,b6)end
local c0,c1=n.xy(b.hero)local bC,bD
for M,m in ipairs(n.Cities())do
if not m.ghost and ai.econState(m).id=='decline'then
local u,h=n.xy(m.cells[1]);local A=math.abs(u-c0)+math.abs(h-c1)
if not bD or A<bD then bC,bD=M,A end
end
end
if bC then l[#l+1]={2,'D',bC}end
local bX=b.EduLaw and b.EduLaw.findNearestSchools and b.EduLaw.findNearestSchools(1)or{}if bX[1]then aq.record(bX[1].cid,'edu',d('úÜKOòSÖ($')..bX[1].crs.fee..')',cj,true,b6)end
end
function p.buy()local e,m,a=n.S(b.hero),n.city(b.hero),b.person
if not e or not m or m.ghost then return false,d('Ğ—ÎI+KæİT.')end
local g=bk()if bI(g)then p.view=g;return true end
if a.cash<1 then return false,d('ø $1.')end
return G.tx(function()a.cash=a.cash-1
local P={n=g,a=b5(g),ad=(ba(7,3,#aZ)+g)%#aZ+1,c=e}cz(P.a,e,b.elapsed or 0)p.issues[#p.issues+1]=P
table.sort(p.issues,function(u,h)return u.n<h.n end)while#p.issues>cq do table.remove(p.issues,1)end
p.view=g
return true
end)end
local function bg(k)local av=n.Cities()local function aG(M)return av[M]and n.title(av[M])or'?'end
local function bJ(M)return n.title(n.Countries()[M])end
local ab=k[2]if ab=='T'then
local P=by[k[1]][k[3]]if not P then return'?',''end
local bs=av[k[4]]local bp=bs and bs.country or 1
local bN=av[k[5]]and av[k[5]].country or bp
if bN==bp and#n.Countries()>1 then bN=bp%#n.Countries()+1 end
local dc={a=aG(k[4]),b=aG(k[5]),m=bs and ai.mayor(bs)or'?',n=tostring(k[6]),l=bJ(bp),k=bJ(bN)}
local function aT(y)return(v(y):gsub('{(%a)}',dc))end
return aT(P[1]),aT(P[2])elseif ab=='E'or ab=='F'then
local f=b.Events.KINDS[k[3]]if not f then return'?',''end
local bb=(k[4]or 0)>0 and aG(k[4])or(k[5]or 0)>0 and bJ(k[5])or'?'if ab=='E'then return v(f.t)..' Â· '..bb,v(f.e)..d(' ÀGSí+Í&')..k[6]..'.',(k[4]or 0)>0 and k[4]or nil end
return d('Ğ–: ')..v(f.t)..' Â· '..bb,d('ø P=u*ÉCòe&YÁßéÏC+ÍH')..v(f.e),k[4]elseif ab=='J'then
return aG(k[3])..' Â· $'..k[5]..d('/'),k[4]..d('HöàEoT&')..k[6]..d(',   ~')..k[7]..d(' .'),k[3]
elseif ab=='D'then
return aG(k[3])..d(' NÖJf'),d('Ğ¦ADŞFM=CÅMB*VòHĞ—AJZ^AChQ.')elseif ab=='M'then
local m=av[k[3]]local c=k[4]return d('ĞœÑ: ')..(m and ai.mayor(m)or'?'),aG(k[3])..d('&=[dëNÔ')..O(_(c/10),1,9)..d('  10. ')..(c>=60 and d('÷ÉìàEÖzU.')or c>=45 and d('øA×JRÒe L.')or d('Ğ“jhFÄGK×=.'))
elseif ab=='H'then
local a=b.person
if k[3]==1 then
return d('Ğ§Ä=ãKEÑÅ'),a.name..', '..aG(k[4])..d('&LNê')..k[5]..d('  100. ')..(k[5]>=55 and d('Ğ sù~DjÔMS.')or d('Ğ sù~QÖÃA+=[Ç.'))
end
return d('Ğ§P=FEWZG]=ãŞ'),a.name..d('RÁ äÿC*çH')..aG(k[4])..d('&ÓõFhLÁKBÑZKP=éÑÜ.')
end
return'?',''end
local bu={{'town',{'øAÒD=^ÎÌAÒVHøÄhÈNÌß.'},{cash=1}},{'town',{'ÀãMíTáFPIDMI-Ä*Ïùñ'},{cash=-2}},
{'town',{'÷İsê×+îAÙPrGW&ÃAÏOñ'},{satiety=14,stress=-3}},{'town',{'öõ UIEwC×BWHĞ£G]R XYW×CÏù.'},{energy=-8}},
{'town',{'÷Ùiu*ËCäqJTMFTuËM õHøCfPİIXS.'},{stress=-8}},{'town',{'ÀiBAzEBÅEÈÏHĞ‘EP=EBëŞU.'},{stress=-5}},
{'town',{'ö NsBÈzMBBAZHöÎIeIëMífV.'},{stress=7}},{'town',{'ÀXòÌËIJfA*ä&ğ+DBï^TÑ„.'},{cash=3,energy=-7}},
{'town',{'Ğ‘G^ÁqÆX@ Eò^BÁFÄ×LO pÓOñ'},{stress=-6}},{'town',{'øAÜCLÆ=MBFLZ]ÿÁ HüìpÏ.'},{satiety=8}},
{'town',{'Ğ£ÏÇ^TKJ rõ ÎõHÀiİIÊÒV.'},{cash=-1,stress=-10}},{'town',{'øÎ~WVHÀXGUD^+Ouh×NS.'},{health=-4,satiety=-12}},
{'town',{'Ğ“MêÈÿMAjrBeHşeBAJ.'},{cash=-1,stress=-3}},{'city',{'ö ZC×Ùÿ@BáOHĞ¥jFÄLD.'},{cash=-4,stress=6}},
{'city',{'Ø@ÃIyğT BYBGÇ^ qÑ„ÙU.'},{stress=-9,energy=-4}},{'city',{'èÓMBÆÇ^UN MABHĞ–M Ùuñ'},{satiety=10}},
{'small',{'Ğ“j {c}&WGApAjHşOCDMEEJ.'},{stress=-4}},{'small',{'óMBWÊTZåHØQ@BTZW.'},{energy=-9,rations=1}},
{'small',{'Ğ—Á Y ÜBD[WFÄpBI=Å.'},{stress=-9,energy=-5}},{'job',{'{w}:     . Ğ£   .'},{stress=-8}},
{'job',{'{w}: - ÑŠ      ûı.'},{satiety=-10,stress=3}},{'job',{'{w}:  ,    .'},{satiety=9,energy=-3}},
{'job',{'{w}:     ÿ .'},{cash=-2}},{'job',{'{w}:      . Ğ£    .'},{stress=-7}},
{'street',{'øU^Dj D@ LVíBM@ äõ.'},{health=2,energy=10}},{'street',{'ÀG^[Aç@ Õ]ÁZuq.'},{rations=1}},
{'street',{'ÀX EÆÁ ÏeH÷Rÿ^hDMİ.'},{health=-4,stress=5}},{'home',{'ÀX L=ù^YËIÉêqÒVBB-Ä.'},{cash=4}},
{'home',{'ÀGAÜHüMEZÔyTDõõFBÑÄLTM.'},{cash=-2,stress=-2}},{'home',{'ÀNÉUT&GÊğIrYH÷Síñ'},{energy=9}},
{'friend',{'{f}   . À  .'},{stress=-9,trust=3}},{'friend',{'{f}    - . ü   .'},{stress=5,trust=-3}},
{'friend',{'{f}   : ûş ı.'},{satiety=8,trust=2}},{'friend ill',{'{f} Á       .'},{meds=1}},
{'firm',{'ÀN×^LåQPIAEå@ h~BÁFYDo.'},{cash=3,stress=-4}},{'firm',{'üZ-ÄYÃM *×ÎCÿÁ XrH÷î @ÔOß.'},{stress=4}},
{'mayor',{'ÀGSPBpBÜùEqJVHúÚëÁ ÆDELjQß.'},{energy=-5,stress=2}},{'poor',{'Ğ‘OuLfP *D^WPÁuBpòÌRJO^.'},{satiety=15}},
{'rich',{'úÑŠ@íMO^GDeOHúeIMO^BeIy[.'},{cash=-6,stress=3}},{'rich',{'ÀãU^MéÏùEBfÜ òIğ×HÀiŞY~P.'},{stress=-5}},
{'winter old',{'Ğœj Yi=M *DCùP^ÎHĞ–MEEZS.'},{stress=-5}},{'winter town',{'ÀİWÌÃI*HÀGCùOB*wôI ÎŞ.'},{health=-3}},
{'spring town',{'Ğ›Á LÁFÎIj D *NàrB[M.'},{stress=-8}},{'summer',{'üMÃIEôUHúr+îAWpFLZRNÌË.'},{stress=-10,energy=-4}},
{'autumn',{'øJBi=HöCÑŠsÈÇFÆòU.'},{satiety=12}},{'road',{'óuÍ@  B[MHĞ›^ÈÎsOuAX.'},{satiety=12,stress=-4}},
{'road',{'÷ÁBUrEGHşMCBL-U.'},{health=-2,energy=-6}},{'road',{'Ğ£ jBD  RÅpÇBYHşÈ@BwÁ.'},{stress=-6}},
{'prison',{'÷İs ETNC×@  AQHÀGJBÑ„N~.'},{stress=-6}},{'prison',{'øAÆCy+CÆVP [ÁHĞ•EÈïMBEf.'},{stress=-4}},
{'prison',{'ö TCYËI=ùHöËÍùAÃMB]W.'},{satiety=-5,stress=-2}},{'prison',{'úõ@BXHĞœÃIÕÁFENsFrY.'},{health=-2}},
{'prison',{'÷İs JP ÙFÄôrLÓ@B[ LMñ'},{energy=-8}},{'prison',{'øADeCYÃIpzBÅ+E@ùHúÚ@íEÁA*jWw.'},{stress=4}},
{'prison',{'À= ğÎ[@  BOßHĞ¢WEÎIhLŞ.'},{stress=-5}},{'prison',{'öj^MVPéù BfJfM Le.'},{stress=-7}},
{'modern home',{'ö ÕCfõ@BãõRXHĞ§OuJfM òGU.'},{stress=4}},{'modern home',{'Ğ›Ñ„KpD rV]BVÁHóYW@ÃICŞG.'},{stress=-2,energy=-4}},
{'modern home',{'Ğ¥[X@ORõ UIÍ Z-ÄLC*.'},{energy=-5}},{'modern home',{'÷İsBòrå@BOUHĞ“dYMÃIyô.'},{stress=6}},
{'modern home winter',{'Ğ‘QÅBPBÙFÄÔNMBfÜéj.'},{stress=-4}},{'modern town',{'ĞZqÁ -L UH÷sõÿ^ëÁ D]BÁ.'},{stress=-2}},
{'modern city',{'ö æÔLMIÁTHü+ù Ñ„@AM ÕORî.'},{stress=-9}},{'modern city',{'÷VÑ„ã M ÁRÎIeHöXSPBğ×CjMÃ.'},{stress=-3}},
{'tv home',{'öÎILÑŠÛ fP Q rXUEPJHüiMBzU.'},{stress=-8,energy=-3}},{'tv home',{'ĞœDN O Pã BpNMí*AÑ„@á.'},{cash=-2,stress=-6}},
{'net town',{'üõNéWZCpÃHÀ[äACJ=iM.'},{stress=-5}},{'net home',{'ÀiEÃEKëùAqÆ^EğXHúÊhDM.'},{stress=-3}},
{'old home',{'ÀI@FLêhÆMB[~ z.'},{stress=3}},{'old town',{'Ğ›I[OêAMACÅHĞœ[OuM.'},{stress=-5}},
{'prison',{'ÀiEÃEÛ LÃ&ûşNÃı.'},{stress=-9}},{'prison',{'Ğ—ADURõ UIPHúJ*LM.'},{energy=-4,stress=-4}},
}local function c3(a)local e,m=n.S(b.hero),n.city(b.hero)local c={}if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then return{prison=true},e end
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
local V=bH(e)if V and(V.trust or 0)>=35 then c.friend=true end
if(a.illness or 0)>0 then c.ill=true end
if b.Biz and b.Biz.hasFirmIn and b.Biz.hasFirmIn(e)then c.firm=true end
if b.Politics and b.Politics.mayorCid==e then c.mayor=true end
if a.cash<5 then c.poor=true elseif a.cash>=400 then c.rich=true end
return c,e
end
function p.happen(a,aj,cV)
local dj,e=c3(a)local t=cV
if not t then
local aO={}for f,K in ipairs(bu)do
local W=not(K[3].cash and K[3].cash<0 and a.cash<-K[3].cash)if(a.illness or 0)>=2 and(K[3].energy or 0)<0 then W=false end
for H in K[1]:gmatch('%a+')do if not dj[H]then W=false end end
for C,Q in ipairs(p.recent)do if Q==f then W=false end end
if W then
aO[#aO+1]=f
if K[1]~='town'then aO[#aO+1]=f end
end
end
if#aO==0 then return end
t=aO[U(#aO)]end
local K=bu[t]p.recent[#p.recent+1]=t
if#p.recent>16 then table.remove(p.recent,1)end
local V=bH(e)local N=b.Jobs and b.Jobs.current
local m=n.Cities()[e or 0]local aI=v(K[2]):gsub('{(%a)}',{f=V and V.name or'?',c=m and n.title(m)or'?',w=N and N.employer or d('Ğ ')})aI=aI..bA(a,K[3],e)b.log(d('÷'),aI)
if aj then aj.diary=aI end
return aI
end
local function cE(a,aj)if not a.alive then return end
local g=cc(0)if g~=p.mon then
if p.mon==0 then p.rng=((b.seed or 1)*31+(a.birthY or 1900)*7+(a.startCid or 1))%99991+7 end
p.mon=g
if not p.plan and not b.noEvents and U(2)==1 then
local ca={'fair','building','fair','flood','epidemic'}local s=U(3)>1 and n.S(b.hero)or bK(g,21)if n.Cities()[s]and not n.Cities()[s].ghost then p.plan={k=ca[U(#ca)],cid=s,day=(b.elapsed or 0)+12+U(14)}end
end
end
p.gap=p.gap-1
if p.gap<=0 and U(4)==1 then p.gap=3;p.happen(a,aj)end
end
local function b_(a,aj)local am,ap=p.plan,b.Events
if not am or not ap or not a.alive or(b.elapsed or 0)<am.day or ap.pending then return end
p.plan=nil
if b.noEvents or n.Cities()[am.cid].ghost then return end
for C,o in ipairs(ap.list)do if o.k==am.k and o.cid==am.cid then return end end
ap.spawn(am.k,am.cid)if ap.pending and aj then aj.stopReason=ap.title(ap.pending)..'.'end
end
local function cN()local e=n.S(b.hero)local g=bk()local P=bI(p.view or g)
local b3=b.go(e and'place'or'map')if not P then
p.view=nil
b.header(cg(),d('öXKJéÎù'))b.tabCount=nil
b.bold(16,166,a5(g),448,26)local h=210
if e then
h=b.wrap(d('øAğw^Lİ&')..'Â«'..bg(b5(g)[1])..'Â».',h,444,26)+10
h=b.wrap(d('öÌBUwDBJFJfAyzFLSêBßTRßYHúÑŠOCOrLîs+^LİdUAëUKe.'),h,444,26)+16
b.btn(8,h,464,66,d('üìUN A$1'),function()local W,z=p.buy();b.err=not W and z or nil;b.filter=1
end)h=h+80
else h=b.wrap(d('öhjAÖhÆÓõ.'),h,444,26)+10 end
if#p.issues>0 then
b.btn(8,h,464,58,d('ÀNSÊÆ^UN'),function()p.view=p.issues[#p.issues].n;b.filter=1 end)end
b.bottom(b3)return
end
b.header(cg(),a5(P.n))b.tabs({d('Ğœ'),d('Ğ '),d('À'),d('ö')})
local h=214
for C,k in ipairs(P.a)do
if k[1]==b.filter then
local dk,cA,aU=bg(k)b.bold(16,h,dk,448,20)h=b.wrap(cA,h+28,aU and aU~=e and 310 or 444,23,4)if aU and aU~=e and n.Cities()[aU]then
b.btn(340,h-48,132,46,d('Ğœ'),function()b.sel=n.Cities()[aU].cells[1];b.screen='trip'end)
end
h=h+8;b.line(14,h,466,h);h=h+10
end
end
if b.filter==4 then
local af=aZ[P.ad]b.bold(16,h,d('úÑŠ'),448,18)h=b.wrap(v(af[1]),h+26,444,23)+6
if P.done then b.text(16,h,d('ödïCfÏÌÃ.'),448,18)elseif P.n~=g or not e then b.text(16,h,d('úÑŠOCçP.'),448,18)
else
b.btn(8,h,464,58,v(af[2]),function()local a=b.person
if a.energy<af[4]+5 then b.err=d('øCQÖ@.');return end
if(af[5].cash or 0)<0 and a.cash<-af[5].cash then b.err=d('øCQÖ+.');return end
G.tx(function()
if not b.Week.spend(af[3])then return false end
a.energy=a.energy-af[4];P.done=true
local a3=not af[7]or U(100)<=60
local B=a3 and af[5]or{cash=(af[5].cash or 0)<0 and af[5].cash or nil}local c=(af[6]and v(a3 and af[6]or af[7])or d('÷.'))..bA(a,B,e)
b.log(d('úÑŠ'),v(af[1])..' '..c)b.err=c
end)end)end
elseif b.filter==2 and h<230 then b.wrap(d('÷äqOÄhÿÖõ.'),h,444,26)end
local aa
for t,u in ipairs(p.issues)do if u==P then aa=t end end
if aa>1 then b.btn(8,704,228,46,'â€¹ '..a5(p.issues[aa-1].n),function()p.view=p.issues[aa-1].n end)end
if aa<#p.issues then b.btn(244,704,228,46,a5(p.issues[aa+1].n)..' â€º',function()p.view=p.issues[aa+1].n end)elseif P.n<g and e then b.btn(244,704,228,46,d('÷  â€º'),function()p.view=g end)end
b.bottom(b3)
end
function p.fresh()return n.S(b.hero)~=nil and not bI(bk())end
p.monthName,p.headline=a5,function(P)return(bg(P.a[1]))end
p.DAILY,p.POOLS,p.ADS,p.article,p.current=bu,by,aZ,bg,bk
b.Press=p
local function aH()p.issues,p.view,p.mon,p.plan,p.gap,p.recent={},nil,0,nil,3,{}end
p.fx=bA
G.reg('press',{reset=aH,day_step=cE,week_end=b_,extra=function()return{i=p.issues,m=p.mon,p=p.plan,g=p.gap,r=p.recent,s=p.rng}end,
setExtra=function(u)aH()p.issues,p.mon,p.plan,p.gap,p.recent=u.i or{},u.m or 0,u.p,u.g or 3,u.r or{}p.rng=u.s or p.rng
for t=#p.issues,1,-1 do local P=p.issues[t];if type(P)~='table'or not P.a or not aZ[P.ad or 0]then table.remove(p.issues,t)end end
end,screens={press=cN},})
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
local function v(y)return y and d(y[1],y[2])or''end
local a0={['Ğ›ĞµĞ²']='Ğ›ÑŒĞ²Ğ°',['ĞŸÑ‘Ñ‚Ñ€']='ĞŸĞµÑ‚Ñ€Ğ°',['ĞŸĞ°Ğ²ĞµĞ»']='ĞŸĞ°Ğ²Ğ»Ğ°',['ĞÑ‚ĞµÑ†']='ĞÑ‚Ñ†Ğ°'}function j.cases(a6,cU)
local g=a6:match('^%S+')or a6
if not b.ru or a0[g]then return a0[g]or g,a0[g]or g end
local c=g:match('^(.*)Ğ°$')if c then
local cY=not(c:match('Ğ³$')or c:match('Ğº$')or c:match('Ñ…$')or c:match('Ğ¶$')or c:match('Ñˆ$')or c:match('Ñ‡$')or c:match('Ñ‰$'))return c..(cY and'Ñ‹'or'Ğ¸'),c..'Ñƒ'
end
c=g:match('^(.*)Ñ$')if c then return c..'Ğ¸',c..'Ñ'end
if cU then return g,g end
c=g:match('^(.*)Ğ¹$')or g:match('^(.*)ÑŒ$')if c then return c..'Ñ',c..'Ñ'end
return g..'Ğ°',g..'Ğ°'end
function j.say(y,l)l=l or{}local m=n.Cities()[l.c or n.S(b.hero)or 0]local cX,cy=j.cases(tostring(l.n or''),l.f)
local function a9(u)u=tostring(u or''):gsub('%%','%%%%');return u end
local c=v(y):gsub('{n}',a9(l.n)):gsub('{g}',a9(cX)):gsub('{v}',a9(cy)):gsub('{c}',m and a9(n.title(m))or'?'):gsub('{m}',a9(l.m)):gsub('{%$(%d+)}',function(g)return b.dollars(b.Politics.big(l.c or n.S(b.hero)or 1,tonumber(g)))end)
for C,f in ipairs({'ĞÑ‚ĞµÑ†','ĞœĞ°Ğ¼Ğ°','ĞÑ‚Ñ†Ğ°','ĞœĞ°Ğ¼Ñƒ','ĞœĞ°Ğ¼Ñ‹'})do c=c:gsub('([%a\128-\255,] )'..f..'%f[^%w\128-\255]',function(J)return J..b.lower(f)end)end
c=c:gsub('{([^{}|]*)|([^{}|]*)}',l.f and'%2'or'%1')return(c:gsub('<([^<>|]*)|([^<>|]*)>',b.person and b.person.sex==2 and'%2'or'%1'))
end
function j.add(cG)for f,A in pairs(cG)do j.defs[f]=A end end
function j.push(f,l)local A=j.defs[f]if not A or(b.noEvents and not A.must)then return false end
if b.jailed and b.jailed()and not A.jail and not A.must then return false end
for C,k in ipairs(j.q)do if k.k==f then return false end end
j.q[#j.q+1]={k=f,a=l or{}}b.dirty=true
return true
end
function j.fx(a,B,l)local F=b.Press and b.Press.fx(a,B,n.S(b.hero))or''for f,bm in pairs(j.ext)do
if B[f]then local c=bm(a,B[f],l);if c then F=F..' '..c end end
end
return F
end
j.ext.tr=function(C,y,l)
for C,s in ipairs(aq.contacts)do
if s.name==l.n then
s.trust=O((s.trust or 14)+y,0,100)return s.name..d('&=NC')..(y>0 and'+'or'')..y..'.'end
end
end
j.ext.fame=function(C,y)local s=n.S(b.hero);if s and b.Politics then b.Politics.addFame(s,y);return d('Ğ˜ÉUDI')..(y>0 and'+'or'')..y..'.'end end
j.ext.rec=function(a)a.hasRec=true;return d('Ğ•DIÅWeÓù.')end
function j.options(k)local A=j.defs[k.k]return type(A.o)=='function'and A.o(b.person,k.a)or A.o
end
function j.choose(t)local k,a=j.q[1],b.person
if not k or k.r then return false end
local I=j.options(k)[t]if not I then return false end
local B=I[2]if type(B)=='table'and(B.cash or 0)<0 and a.cash<-B.cash then
b.err=d('øCQÖ+&ÌÔ')..b.dollars(-B.cash);return false
end
return G.tx(function()local bt=''if type(B)=='function'then
local Q=B(a,k.a)if Q==false then return false end
bt=type(Q)=='string'and Q or''elseif B then bt=j.fx(a,B,k.a)end
local A=j.defs[k.k]local br=I[3]and j.say(I[3],k.a)or''if b.Odds then b.Odds.xp(1)end
k.r=br..(br~=''and bt~=''and'\n'or'')..bt
if k.r==''then k.r=d('Ğ¢uBÍM.')end
if not A.quiet then b.log(j.say(A.t,k.a),j.say(I[1],k.a)..(br~=''and'. '..br or'.'))end
return true
end)end
function j.close()G.tx(function()table.remove(j.q,1)end)
if j.q[1]then b.screen='scene';return end
local Q=b.Week and b.Week.lastReport
b.screen=Q and not Q.seen and'week_report'or(n.S(b.hero)and'place'or'map')local bm=j.after;j.after=nil;if bm then bm()end
end
local function cO()local k=j.q[1]if not k or not j.defs[k.k]then j.q={};b.screen=n.S(b.hero)and'place'or'map';return end
local A=j.defs[k.k]b.header(j.say(A.t,k.a))local bc=k.a.n and k.a.n~=''and not A.thing and type(k.a.n)=='string'and k.a.f~=nil
local bo=bc and k.a.k and b.Family and b.Family.kids[k.a.k]local function b7(cd)b.card(8,68,116,124)if type(bo)=='table'and bo.n==k.a.n then b.Face.draw(13,74,1.06,b.Face.kid(bo),b.Family.kidAge(bo),cd)else b.Face.who(13,74,1.06,{name=k.a.n,cid=k.a.c,fem=k.a.f and true or false},cd)end
end
if k.r then
local h=bc and D(204,b.wrapAt(k.r,136,76,332,27))+24 or b.wrap(k.r,100,444,30)+24
if bc then b7(1)end
b.btn(8,D(h,300),464,70,d('ş'),j.close)return
end
local h=bc and D(200,b.wrapAt(j.say(A.x,k.a),136,76,332,27))or b.wrap(j.say(A.x,k.a),92,444,29)
if bc then b7()end
if A.more then local z=A.more[(b.year+#k.k)%#A.more+1];h=b.wrap(j.say(z,k.a),h+8,444,27)end
h=h+20
for t,I in ipairs(j.options(k))do
b.btn(8,h,464,66,j.say(I[1],k.a),function()j.choose(t)end)h=h+75
end
end
local bv={{1,1,'newyear',{'ø '}},{3,1,'thaw',{'À '}},{5,1,'labour',{'şeIzÓ'}},
{6,24,'fires',{'øIWDG'}},{9,28,'fair',{'Ğ¯áêG'}},{11,8,'memory',{'ş '}}}j.add({newyear={t={'ø '},x={'Ğ“j {c} hM EJVHøAÿBÁêyáÇ ùF TÕE*+KG.'},
more={{'Ğ§d*JCÆ@BiYùÊJHøÄhwJ@.'},{'÷+ Á GÔuLUFÄàEpTM.'},{'şVBpMBTOådEÎÇHöGîCZñ'}},
o={{{'øÜID[ BLÊİs^t$6'},{cash=-6,satiety=25,mood=14,stress=-12,trust=6},{'÷yhQ@FÍB*ÿTHèÃIuÈs.'}},
{{'öDVìEBLÉBS'},{stress=-14,mood=5},{'ödpÃMBBÿFWZÜCMÃHöEVÅ.'}},{{'øŞíJUìLÓæ'},{cash=7,energy=-18,mood=4},{'şoùÊÉIòFoùÊÉIõÒuWLÙ.'}}}},
thaw={t={'À '},x={'øADCK[eÌõ HĞ‘ÏdãF+ ÒÜFwCïCLŞFÄ@+ñ'},
more={{'Ğ§PE×EL]*ÑJHĞ“=ãŞFîäU.'},{'Ğ›Á *ÅCÅÌ qÇ]WFBCpiMBûJı.'}},
o={{{'öÛI*D[ AL'},function(a,l)local W=U(10)<=(a.stats[1]+a.stats[5]+1)/2
return j.fx(a,W and{cash=9,mood=12,energy=-14,fame=3}or{health=-4,mood=4,energy=-14},l)..(W and d(' ÷LBo! úBPæFBd KCÆM.')or d(' şEL hQ@EËÕOHĞ—QECÍ.'))end},
{{'Ğ•DIÏÇFLêÓõ'},{satiety=40,mood=8},{'øAsÒRd@ÃIEÁÙ.'}},{{'óSíqôFq]ã@Ã'},{trust=10,stress=-8},{'ö ÑZKeIÆßKÆÿO~ğ×HödP.'}}}},
labour={t={'şeIzÓ'},x={'ø Ïù^QÌBLfUFãÉ ÅVzÖXÚBZKCáHØX BáDNæCpÜ&àX~OÄhJfVFGCT.'},
more={{'÷ÙÜ^J^JToVFTuBÈ@ÃIwÅeHèCàEh.'},{'Ğ—YUù ğM ÏùFBW*pAyHĞ¢]BP.'}},
o={{{'Ğ˜Byğw]'},{fame=6,mood=8,energy=-8},{'öq Ñ„ZJÑ„HödÒÌÏ.'}},{{'ÀİìqİsBN'},{trust=8,energy=-12,mood=8,craft={8,2}},{'şÎŞIÏHöÌT]Öe.'}},
{{'ÀGÊÎIJO'},{energy=25,stress=-8},{'Ğ›FÄÒÔÍÊyÉIzÓ.'}}}},fires={t={'øIWDG'},x={'÷á~WGT~UHĞ—AjÕ]{c} pBWDÜFBBBVKeæFçiBSwõßFÄëBAJo.'},
more={{'Ğ“=ãŞFÄYÁKùVuLGOTFJQVHøXKÈÔJ.'},{'øRX^áFB[İAqZENàATßR.'}},
o={{{'ÀÜÌINÛ WDÁ'},{mood=16,stress=-10,trust=5,energy=-6},{'ÀXAp@FÔdVPBJw.'}},{{'÷ÈJIùPÇCJ×'},{meds=1,health=3,energy=-8},{'Ğ‘êyQCLJ@&ûĞ­ÄhGFÑÄGyİsı.'}},
{{'Ğ˜ÊùVuLGOT'},function(a,l)local a3=U(12)==1
return j.fx(a,a3 and{cash=25,mood=10}or{mood=5,energy=-8},l)..(a3 and d(' ÀX LGOW]M WPÁHĞ§^FhYÖOZ.')or d(' Ğ¦VêVHĞ—QE×RÍFTRçÁK[ùñ'))end}}},
fair={t={'Ğ¯áêG'},x={'ÀÿIhQ:RFÁFLGßÙFTzPI*İÏU^HĞ¢ãõíÓCFWrOàEhÌU.'},
more={{'Ğ¢-LsSPOùRÛB* ÙTHöZJ~A~ãÕDBY.'},{'÷@ LOáÖYWMõ BÆKhLTÊàEáñ'}},
o={{{'ØDÃI*rt$8'},{cash=-8,rations=5,mood=4},{'ĞœTFMFÁÇCæHÀGÓù È@ ãDIÅ=.'}},{{'öDÊA@wuEw]ÅÎ'},function(a,l)
local aA=0
for C,y in pairs(a.crafts or{})do aA=D(aA,y)end
local g=3+Z(aA/5)+U(4)return j.fx(a,{cash=g,energy=-16,fame=3},l)..d(' üRNr@wuDP.')end},{{'óçì$5 *à LGŞ'},function(a,l)
if a.cash<5 then b.err=d('ø $5.');return false end
local co=U(5)<=2
return j.fx(a,{cash=co and 8 or-5,mood=8},l)..(co and d(' ö ëM ğ×HúDMÇCçU@ÃILÉ.')or d(' ö ÈM EWÜABÁ ÍEpWeÇ.'))end}}},
memory={t={'ş '},x={'ö jC{c} hJÖTHĞ£ T~qYBDKõBBSõKîFENs.'},
more={{'úÔ~ÆSMBo:RÌuëÁ LCBhîM.'},{'öVN pRCFGCXUHúK+Á pBDMÇñ'}},
o={{{'ÀGÉI*ÉCEô'},{trust=6,stress=-6,fame=3},{'Àİs+C~=MERHödÆBàEGñ'}},{{'öLOIw'},{stress=-10,mood=4},{'öd[EDB[äH÷MEhàFÔG+ñ'}},
{{'úÊ$5R='},{cash=-5,fame=8,mood=8},{'Ğ¯ÿu~+ Wf@ ]fOFrWZGEOÄhòÌß.'}}}},})function j.nextHoliday()local z,A=b.current(),b.day
for C,K in ipairs(bv)do if K[1]>z or(K[1]==z and K[2]>A)then return v(K[4])..', '..string.format('%02d.%02d',K[2],K[1])end end
return v(bv[1][4])..', 01.01'end
local a2={{3,5,{'öÎeO^'},5,26,{cash=4,satiety=10,craft={8,2}},{'Ğ—ô~[XY~B+KPÛHüRNr*YÖTõ j.'}},
{4,4,{'÷ËyÎAE×WRX'},6,34,{cash=9,stress=5},{'Ğ‘Á*KDUHödNMÃIAã BAÎõ iJ.'},12},
{3,4,{'Ğ‘NÁ=^uBòd*ÆÓ'},3,12,{cash=2,satiety=12,mood=4},{'÷uËæFLåQPBÇF[ùCïCÅV.'}},{5,8,{'Ğ '},4,8,'fish'},
{6,7,{'÷'},6,32,{cash=5,rations=1,mood=3,craft={8,2}},{'öDMBEGHúsMBL DF[E ÜBEz.'}},{6,8,{'Ğ¯XéM+]Î'},4,14,{rations=2,mood=5,satiety=10},{'À[Ç^ÎuBO^GHĞœssIç@R]L=rLÇ.'}},
{6,9,{'Ğ§OIÜBEÕ'},5,28,{cash=7,craft={4,2}},{'÷òrj Meæ^BeILŞÇ.'},8},{8,10,{'Ğ£ãêTZæ'},5,28,{cash=3,rations=3},{'ÀQKäDõ GHĞ§ÉYRMõÙ&Á ÒÔÑŠÉ.'}},
{8,10,{'Ğ“'},3,10,{rations=1,mood=6,stress=-8},{'Ğ¢YFÒFWYHúUEiAdhMBBç@BàEÎ.'}},{9,11,{'ÀXáDNC*POù'},5,24,{cash=5,satiety=8,craft={9,2}},{'ĞœPOu^KNU= BfZEiKÈÜCî=.'}},
{12,2,{'ØZêA*Å'},5,32,{cash=8,health=-1},{'Ğ“dÆJÇFÌBÔJåHĞ›V]*O KNIáî.'},8},
{11,2,{'şGAB[IEwJ'},4,26,{cash=5,trust=2},{'ö TÕ]wCMoõKäõHøAZ]wC×R[@Ã.'}},{12,3,{'ÀXÁÇ^='},4,14,'fish'},
{11,3,{'Ğ¨ìBOIBË'},3,10,{cash=3,craft={2,2}},{'Ğ—AU]VPFAXKáHĞ¥êSÖî GáÚqWù.'}},
{12,2,{'Ğ§Dì+ rJ'},3,18,{cash=3,fame=1},{'ü Wùrğw^jBÁ YMEUApUS.'}},}j.WORK=a2
function j.workNow(z)local F={}
z=z or b.current()local e=b.World.S(b.hero)local c6=e and b.modernTown(e)for t,H in ipairs(a2)do
if c6 and(H[3][2]=='Cutting river ice'or H[3][2]=='Wood and coal round the yards')then
elseif(H[1]<=H[2]and z>=H[1]and z<=H[2])or(H[1]>H[2]and(z>=H[1]or z<=H[2]))then F[#F+1]=t end
end
return F
end
local ct={'field','load',nil,'seek','field','seek','lathe','load','seek','load','load','load','seek',nil,'field'}function j.playWork(t)local H,a,f=a2[t],b.person,ct[t]if not f or not b.Gigs then return j.doWork(t)end
if j.workDay==b.elapsed or a.energy<H[5]+5 then return j.doWork(t)end
if b.Hands.cur and not b.Hands.cur.stars then b.screen='hands';return false end
if not b.Week.spend(H[4]*60)then return false end
return G.tx(function()j.workDay=b.elapsed
b.Gigs.NAMES.season,b.Gigs.ENDS.season=H[3],function(s,az,ar)j.doWork(ar.w,az);return j.workMsg end
return b.Hands.gig(f,{id='season',w=t,lv=1+t%2,back='season_work'})end)end
function j.doWork(t,az)local H,a=a2[t],b.person
if not az and j.workDay==b.elapsed then b.err=d('øAàX~ÛU^JfdQS.');return false end
if not az and a.energy<H[5]+5 then b.err=d('øCQÖXGDHöSÎ.');return false end
if not az and not b.Week.spend(H[4]*60)then return false end
return G.tx(function()j.workDay=b.elapsed
a.energy=D(0,a.energy-H[5])
local B,aI=H[6],H[7]if B=='fish'then
local g=az or U(4)-1
B={rations=g>0 and g or nil,stress=-10,mood=g>0 and 5 or 2}aI=({[0]={'üMERFGCoHĞ—QELMBEO.'},{'úÚåFÔqJG.'},
{'Ğ¥QK*rB*LoDQß.'},{'÷VI×ÌBwÁ]EçiWFBçiuğÉMRqS.'}})[g]end
if az and az~=1 and B.cash then local X={};for l,J in pairs(B)do X[l]=J end;X.cash=D(1,_(B.cash*({0.5,1,1.3,1.7})[az+1]));B=X end
local c=v(aI)..' '..j.fx(a,B,{})if H[8]and U(100)<=H[8]then c=c..d(' øCÈİIÛ &')..j.fx(a,{health=-7},{})end
a.satiety=D(0,a.satiety-H[4]*2)j.workMsg=c
return true
end)end
local b2={{'ö'},{'Ğ›'},{'ú'},{'Ğ—'}}
local function cR()if not n.S(b.hero)then b.screen='map';return end
local ax=b.Week.minutesLeft()b.header(d('÷ÛY~Jf'),v(b2[b.season]or b2[1])..d(' twXÔ')..D(0,Z(ax/60))..d(' '))local h=b.wrap(j.workMsg or d('èéeIÒÔYŞí*ZFÄoÖZEä.'),78,444,25,6)+12
for C,t in ipairs(j.workNow())do
local H=a2[t]b.card(8,h,464,62,function()j.playWork(t)end)b.bold(18,h+7,v(H[3]),440,20)local ac=type(H[6])=='table'and((H[6].cash and' Â· $'..H[6].cash or'')..(H[6].rations and d(' Â· Á +')..H[6].rations or''))or d(' Â· ')
b.text(18,h+34,H[4]..d('  tXGDI-')..H[5]..ac..(H[8]and d(' Â· ')or''),440,17)h=h+69
end
b.text(16,h+6,d('Ğ‘Ï^JO&')..j.nextHoliday(),448,18)b.bottom(b.go(b.Gigs and'gigs'or'go_walk'))
end
local bz={{{'Ğ§dÛ DP'},{'{n} JJÖ*D[CïCäHû÷ÚÈJHĞ£ÁéËoOFAädhpW@HĞœhdXrÉNõı.'},
{{{'öZìÉNõRÉ'},{energy=-14,craft={7,4},tr=12},{'ü LUBädTMBûıHşEûÙı ÿÁ MW.'}},{{'üìZõ t$5'},{cash=-5,tr=9},{'ÀXAqVàEÓJ.'}}},
{'Ğ˜ ËoO~ëEÃÒ&ÚyBsÖÕÒH{n} DKLsBWQdBhYVFåALçìäFZd JrEU.'},
{{{'óÒIDVS'},{tr=15,mood=15,stress=-10},{'úRÁFîM X BJrLFBÑÄzæ.'}},{{'øCÊô'},{tr=8,rations=2},{'øER^òBDAWY.'}}}},
{{'Ğ‘@ÖEÒ'},{'ûĞ¯ BJrh{Í|Í} ÒFâ€” =iK{n}Hâ€” üõ *@ÖXYùÊVHü^X YXSíÜFWZJ~Áı.'},
{{{'şÈì$10 *@V'},{cash=-10,tr=14,mood=6},{'{n} ğÎSoÖeBodBJÖéOù.'}},{{'èTQFTæRdàEsçV'},{tr=9,stress=-6},{'ÀG=ã@BEôUHĞœãC×EqäTBBLô-Äq.'}}},
{'{n} {òÌß|òÌË}HØFJåêyTáhBDJY~YHûúÔ[Fâ€” =iK{|Y}Hâ€” Ğ L=ãìÙ]hqôı.'},
{{{'öŞIJår*Ş'},{tr=12,mood=12,stress=-12},{'Ğ•îB@ìuFîUFTu{n} JToV.'}},{{'ØÃÊJT ~V'},{tr=10,fame=8,cash=6},{'øQMB*ZG^DJOùFqiW.'}}}},
{{'À '},{'{n} Tõ +Íõ fJÖJrÃEBhLäÖfVHóMÚëMßR&ÅAÓÔVFÕ]+Ï.'},
{{{'÷TÊJ'},{tr=8,stress=4},{'{n} [E{[M|[M}HûĞ¯ {M|M}HøEÃQ-ÄYÕı.'}},{{'óÃÊJANÛ WZz'},{cash=-4,energy=-10,tr=12},{'Ğ¢BpÆFCQFX*YÓ.'}}},
{'ÀiÁ fVHøCKJÙ&KàEÕNHú*VFÄfù JORCÃABD@ífVSFAğI*sÖLYWSß.'},
{{{'ÀGXì{v} *çùõ'},{tr=15,mood=14},{'úBMBz zAEXYW×]U.'}},{{'ÀXìárBNOAt$3'},{cash=-3,tr=12,stress=-6},{'Ğ¢ğIÃÊÉIWHĞ­ÄeÖLN.'}}}},
{{'Ğ“'},{'Ğ£Ó@ GFB{n} ToVíL D[HûĞ˜OHĞ­ÄRÇHĞ¯ BGBrZEyÌõ LXı.'},
{{{'÷ÉIÕ]L D['},{tr=15,stress=-4},{'ÀX D[]TMİIEBÓCõUHĞ“=ã@BELXFÔEj.'}},{{'ØÉBGåõ å'},{tr=9,mood=8},{'Ğ“G]ÆJRMrET.'}}},
{'øõ GpFTW^hEÖÎŞH÷éò&{n}F{ÒÜ|ÒJ} EOæHûĞ¢]ÒD LHĞ¯ {ÆÁ|ÆË}RÎIjHóÒSCõRÉı.'},
{{{'Ğ‘ÊuÒD'},{tr=18,fame=14,energy=-25,health=-3},{'öPBôN BWHĞ“ÅPFA{n} ÓCh{ÈNÌß|ÈNÌË}.'}},{{'Ğ“VIXrBëOÊõ'},{tr=13,fame=8,energy=-12},{'ü zéÕCMBŞIP=FB]Q@EX.'}}}},
{{'üÇéË+'},{'ödÃMBOFAYB[D:RÎIj {c}FÕ]AÕÒFB*TÕ]×CÏùHûøWrh=ãSFâ€” ÆK{n}Hâ€” Øõı.'},
{{{'ÀG[ÊBLÆìw^LV'},{tr=12,mood=8},{'øALVCd[CBÄZ-ÄÅ@.'}},{{'Ài+DBj Jut$6'},{cash=-6,tr=14},{'{n} õÖõFTu.'}}},
{'Ğ“j {c} JÌÖzõ QFALTÊ+àHödYVFB[DdKyË+.'},{{{'Ğ£=ãì*×çå'},{tr=14,fame=12,mood=12},{'Ğ›õBYX@B*TY ~BËMH÷íZE{n}FKäD.'}},{{'Ğ£oÊÈÿO'},{tr=18,stress=-6},{'ú*T*ğIÃKRHøAÈj&ûĞ¢FÄÖ[Qı.'}}}},
{{'Ğ“zA*'},{'{n} hJ=ioÖqİs]ŞIVHĞœrwJBJDÁKzFBOÄhLOFÄÁ L@HĞ“zBOõ.'},
{{{'÷ÈJIzBBJÍìLGÌ'},{tr=10,energy=-10,rations=2,trust=4},{'úABsE[äHøEÏ.'}},{{'óÃÊpÃIy'},{tr=8,craft={11,2}},{'Ğ“zrL@BÈAsFÉFLîCLJ.'}}},
{'÷İsAÛBy[OùH{n} fiK*ÁUCUHûşŞIÖ~{M|M}FLêÚğ×^ëÁHĞ ÎBhëÁ?ı'},
{{{'óBy[OùRÉ'},{tr=16,mood=10,stress=-6},{'Ğ“=ã@BEzHş=ã@ÃI*oeñ'}},{{'ú+DBK{g} åRe'},{tr=11,energy=-6},{'Ğ‘êòÌËIDF×Z^BqpÃW&ûĞœMı.'}}}},
{{'Ğ‘'},{'{n} ÆKÆÉI×Îå&ûúB{p|pË}ıHúWRdOWAr{+|+Á} hÍHûĞ›UFâ€” E=iK{n}Hâ€” øCõ H÷Uı.'},
{{{'Ğ£ìEJ'},{tr=15,energy=-10,craft={11,1}},{'ÀNwCî=E×EûıHöZGC×E+@Uñ'}},{{'ØÃÊRNõõ Wrt$4'},{cash=-4,tr=10},{'Ğ—AZ^{n} KrRÌT.'}}},
{'ÀX òõ KpÃêzÇBQÇBo&û÷ÀĞ÷Ğ˜Ğ‘Ğ Ğ—Ğ Ğ‘Ğ£üöĞ«HÀĞ Ğ˜Ğ¥ĞşĞ˜ øĞ ÀĞ˜Ğ úüH{n}ıHĞ¢BBBBXU^.'},
{{{'ÀiB*G'},{tr=14,satiety=40,mood=14},{'Ğœeõ ZCEYÃÔKzæ&ûÀGı.'}},{{'úVìÃÒ'},{tr=16,mood=10},{'ÀÃESMBîR^ÏùHĞ¢ğIo]Kñ'}}}},
{{'üJÇCBÁÇ'},{'{n} {[e|[Y} $20 ATÙBBÁKDHûĞ¯ fJõFÉUCî=HĞœhdEfı.'},
{{{'ØQì$20 BpJIWX'},{cash=-20,tr=18},{'ü[XAãPAO]Ë+:RÒFAJÁY.'}},{{'÷VIÕFWAë'},{tr=12,stress=8,health=-4},{'öwÁRqhÃMÃFÔBhGÌBNÁHşMBÎù.'}},{{'ø '},{tr=-8},{'öRİÅeCr{g} ÆMBädBT.'}}},
{'{n} ëUKWòHûöİôIÎùyh{J|JË}HĞ—ÎI[ BòHĞ˜ ÿÁ&~ğIsrVAyPHĞœh=N@BTFsçV?ı'},
{{{'öŞIe&ÑÄoU'},{cash=28,tr=10},{'{n} {Á|Ë} qÒ^U.'}},{{'öNÌIWò'},{tr=18,mood=12,rec=1},{'ûĞ¢A~AoqLzHĞ£ e~ğIÉIı.'}}}},
{{'ÀÁq*çù'},{'ü^eIyŞIÜ^ÁqëXKuLÛHĞ¥ÚM BhòÌßH{n} WKàEBNSß&ûşJHüuı.'},
{{{'óDGìrå'},{energy=-14,tr=12,craft={4,3}},{'Ğ‘rÁqLõM BÁ ÕHöÌBLP@IWT.'}},{{'÷ÆSFWEÁK{n}'},{tr=14,stress=-4},{'Ğ˜Di~*BäBäHüùAr+Á LêV.'}}},
{'ö ŞIä= qLÛAÁ P=uqMWHĞ ^ÁqhMFApiMHĞ—AU^r{g}RRSFTuGK.'},
{{{'ú {v}'},{tr=16,mood=16,stress=-10},{'ûĞ—YSFoVıFâ€” TM{|}HĞ˜ å@{|} @VHö rDjÌFfåAM.'}},{{'üìrWdt$2'},{cash=-2,tr=12,mood=14},{'÷ÑŠPFhfX~KYHøALÛA[ChfS.'}}}},
{{'ÀİsORM'},{'{n} WÓ-Ä{J|JË}éãÉÅH÷iêyFGRXKyŞOùHûşABMùdïChıFâ€”RÁK{|Y}.'},
{{{'öåìirt$14'},{cash=-14,tr=18,mood=6},{'ÀN×CUdiPHóZRÎIw fÜ Y.'}},{{'÷ÈJIeBEİs'},{energy=-14,tr=13,trust=3,fame=4},{'şMBHĞ‘[C M ZFÄM=Mí*.'}}},
{'{n} ÈJÖãÉ&iTFÒF@ABæHøCQÖXUEP=TH{ú|úY} fiK*o.'},{{{'ö '},{tr=15,mood=18,stress=-14,fame=6},{'öMqL@í*VCqL=U^VòHĞ¢ùMBñ'}},{{'ÀGÓÊ@V'},{tr=10,cash=12,fame=4},{'Ğ—M LFDyhQ@F×zrLÍ@BÉU.'}}}},
}j.VIL=bz
local function bY(ao)return(b.seed%97+ao.cid*5+ao.slot)%#bz+1 end
j.vilOf=bY
for t,y in ipairs(bz)do
j.defs['v'..t..'a']={t=y[1],x=y[2],o=y[3]}j.defs['v'..t..'b']={t=y[1],x=y[4],o=y[5]}end
j.add({quarrel={t={'÷'},x={'{n} ÆXKEBhjoVßHúToVßFZ-ÄğsM {ô|}RBî=H÷=ABhoFÔÈAYDÿ.'},
more={{'şPFTVßFEyQFWZzõRdWdhòÌÏ.'},{'Ğ“=ãŞFdÃIY {à|Á} LHĞ¨AJAY.'},{'üãeIs&-ÄeIGOFEWZGRdpÏ.'}},
o={{{'úÑŠOíJ'},function(a,l)local W=U(10)<=4+Z((a.stats[5]or 5)/2);if not W then j.cold(l)end;return j.fx(a,W and{tr=4,stress=2}or{tr=-12,stress=5},l)..(W and d(' ÀİÃIBLMBzæ.')or d(' öEZEï&î=EAî=.'))end},
{{'úVì]'},function(a,l)j.cold(l);return j.fx(a,{tr=-20,stress=-3,mood=-4},l)end,{'÷TpÔEUEBVWHĞ¢ğI.'}},{{'şÊD'},function(a,l)j.cold(l);return j.fx(a,{tr=-7},l)end,{'Ğ˜UAÅ~ZCzFfIBsSPÇ.'}}}},
peace={t={'À'},x={'øAËCR^òBK{n} BW×ÖÕrUôHûĞ“E×Fâ€” =iK{|Y}Hâ€” Ğ¯ {ëÁ|ë+Ë} ı.'},
o={{{'÷ÉIÕ]BŞIW'},{tr=20,mood=10,stress=-10,satiety=5},{'Ğ¯BTMÃIÃH÷ÑŠPBñ'}},{{'ÀiŞI+OFÔLO'},{tr=8,stress=-3},{'Ğœ ÕFQEÛ pU.'}}}},
})function j.cold(l)local c=l.key and j.vil[l.key];if c then c.q=b.elapsed or 0 end end
local function dl()local e,at=n.S(b.hero),b.elapsed or 0
if not e or not b.Social or at<j.vnext or b.noEvents then return end
local a8=b.Social.townPeople(e)
if#a8==0 then return end
local bn=U(#a8)for t=1,#a8 do
local ao=a8[(bn+t)%#a8+1]local as=e..':'..ao.slot
local c=j.vil[as]or{s=0}local l={n=ao.name,f=ao.fem,c=e,key=as}local aP
if c.q then aP=at-c.q>=21 and'peace'or nil;if aP then c.q=nil end
elseif c.s==0 and ao.trust>=30 then aP='v'..bY(ao)..'a';c.s=1
elseif c.s==1 and ao.trust>=60 then aP='v'..bY(ao)..'b';c.s=2
elseif c.s>=1 and ao.trust>=45 and U(16)==1 then aP='quarrel'end
if aP and j.push(aP,l)then j.vil[as]=c;j.vnext=at+14+U(14);return end
end
end
local function aH()j.q,j.done,j.vil,j.vnext,j.workDay,j.workMsg={},{},{},20,-1,nil
j.rng=1+(b.seed or 1)%99991
end
G.reg('scenes',{reset=aH,day_step=function(a)j.workMsg=nil
if not n.S(b.hero)or(b.EduLaw and b.EduLaw.prisonDays or 0)>0 then return end
local A,z=b.future(1)for C,K in ipairs(bv)do if K[1]==z and K[2]==A then j.push(K[3],{c=n.S(b.hero)})end end
end,week_end=function(a)if a.alive and(b.EduLaw and b.EduLaw.prisonDays or 0)<=0 then dl()end end,extra=function()return{q=j.q,v=j.vil,n=j.vnext,w=j.workDay,r=j.rng}end,
setExtra=function(u)aH()j.q,j.vil,j.vnext,j.workDay,j.rng=u.q or{},u.v or{},u.n or(b.elapsed or 0)+7,u.w or-1,u.r or j.rng
for t=#j.q,1,-1 do local k=j.q[t];if type(k)~='table'or not j.defs[k.k or'']then table.remove(j.q,t)elseif not k.a then k.a={}end end
end,screens={scene=cO,season_work=cR},})
end
do
local b=G.V
local Z,S,D,_,O,aE=G.math.fl,G.math.min,G.math.max,G.math.round,G.math.clamp,G.math.abs
local d=b.L
local n,x,j=b.World,b.Hero,b.Scene
local U=j.dice
local function v(y)return d(y[1],y[2])end
local function at()return b.elapsed or 0 end
local q={}b.Odds=q
local r
local function bh()return{x=0,l=1,k={},f=0,b=nil,p={0,0,0,0,0,0},d={0,0,0,0,0,0},t=-1,bk=0}end
r=bh()function q.get()return r end
local function aR()local a=b.person;if a and a.name then local H=(a.birthY or 0)*400+(a.m or 1)*31+(a.day or 1);if r.w and r.w~=H then r=bh()end;r.w=H end;if not r.b and a and a.stats then r.b={};for f=1,6 do r.b[f]=a.stats[f]or 5 end end;return r.b or{5,5,5,5,5,5}end
function q.s(f)local a=b.person
local g=a and a.stats and a.stats[f]or 5
if not a then return g end
if f~=5 and(a.energy or 50)<20 then g=g-1 end
if f<=3 and((a.illness or 0)>=2 or a.inj)then g=g-2 elseif(a.illness or 0)==1 and f<=2 then g=g-1 end
if f<=2 and(a.satiety or 50)<15 then g=g-1 end
if(f==4 or f==6)and(a.stress or 0)>=80 then g=g-1 end
return O(g,1,10)end
local bx={{'fist',1,5,{'Ğ¢ÁË~zT'},{'ÓÜé @+C*Vò'}},{'pack',1,6,{'öõ'},{'ÒÔ+DBÿÁ 10 FLzêà'}},
{'glare',1,7,{'Ğ¢Á '},{' õ ÿ: +12'}},{'wind',2,5,{'öZGCO'},{'UIwJÿÖ*8 XGDB['}},{'hard',2,6,{'Ğ—'},{'[VCwCÅ'}},
{'nine',2,7,{'ş '},{'jCJDÁKDÅFJdà'}},{'soft',3,5,{'Ğœ '},{'      : +12'}},
{'pick',3,6,{'ú'},{'ÏOCCLBqpW]BTáU'}},{'duck',3,7,{'Ğ£Á'},{'éõ ÓÁíäÿ'}},{'trace',4,5,{'Ğ‘Û îs='},{'qLDíeC*10'}},
{'learn',4,6,{'Ğ‘ '},{'ÅÁîAJDKyLZAJADÅ'}},{'law',4,7,{'Ğ—QupWY'},{' äÿCJoÖBÓÁKe'}},
{'charm',5,5,{'ş '},{' õ ÿ: +10'}},{'trade',5,6,{'Ğ¢ã=~@T'},{'ADõKÿÁ ÎŞõ äD'}},{'name',5,7,{'Ğ“ '},{'ÉUDIJDÁKyLZAJADÅ'}},
{'eye',6,5,{'Ğ“-'},{'LTêyJ B Z+'}},{'sense',6,6,{'Ğ¨ÉCDw'},{'*oqYÓõKLBwCÅ'}},{'deft',6,7,{'ø'},{'LJfBQK*VòI['}},
}q.PERK=bx
function q.has(M)return r.k[M]==true end
function q.level()aR();return r.l,r.x,40+r.l*30,r.f end
function q.xp(g)if not b.person or not b.person.alive then return end
aR();r.x=r.x+D(0,_(g))while r.l<18 and r.x>=40+r.l*30 do
r.x=r.x-(40+r.l*30);r.l=r.l+1;r.f=r.f+1
local c=d('Ğ£ ')..r.l..d('! ĞœÔ×ìUwCO&ûşPıFûèSı.')b.log(d('ú'),c);q.said=c;r.up=1
end
end
function q.canLearn(X)if r.k[X[1]]then return false,d('Ğ£ .')end
if(b.person.stats[X[2]]or 0)<X[3]then return false,d('ø: ')..b.lower(x.statNames()[X[2]])..' '..X[3]..'.'end
if r.f<1 then return false,d('øÖWyOHĞ˜ ÓÁKU×^Ge.')end
return true
end
function q.learn(X)local W,z=q.canLearn(X);if not W then b.err=z;return false end
return G.tx(function()r.k[X[1]]=true;r.f=r.f-1;r.up=nil;b.log(d('ú'),d('ø=CO&')..v(X[4])..'.');return true end)end
local cs={{'÷'},{'ş'},{'Ğ›'},{'Ğ“'},{'şAÈÿÉo'},{'Ğ—'}}
function q.nick()local a,aA=b.person,1
for f=2,6 do if a.stats[f]>a.stats[aA]then aA=f end end
local aX=b.Street and b.Street.get()or{};local cu=b.Ring and b.Ring.get()or{}if(cu.w or 0)>=8 then return d('Ğ‘ù')elseif(aX.rep or 0)>=50 then return d('Ğ“ ù')elseif(aX.jobs or 0)>=12 then return d('Ğ¢')end
return v(cs[aA])end
local bw={{''},{'×UÏwD'},{''},{''},{''},{''}}local function aM(ag,df,c4,cZ)local g,al=ag,{}for C,Q in ipairs(df)do
local y,a6=Q[1],Q[2]if Q.k then y,a6=(q.s(Q.k)-5)*Q.w,bw[Q.k]end
y=_(y);g=g+y
if y~=0 then al[#al+1]={y,a6,#al}end
end
table.sort(al,function(l,J)if aE(l[1])==aE(J[1])then return l[3]<J[3]end;return aE(l[1])>aE(J[1])end)return _(O(g,c4 or 3,cZ or 92)),al
end
q.calc=aM
function q.why(al,g)local m={}for f=1,S(g or 3,#al)do m[#m+1]=v(al[f][2])..(al[f][1]>0 and' +'or' -')..aE(al[f][1])end
return table.concat(m,', ')end
local function L(e)return b.Politics and b.Politics.getFame(e)or 0 end
q.fame=L
function q.fameWord(e)local g=L(e)return g>=50 and d('oqÎIõŞ')or g>=15 and d('Eoq=ãKj')or g>-15 and d('oqLBhYõ')or g>-50 and d('Eoq=ãKU')or d('oqÎIŞß')
end
function q.caught(e,ag)local a,m=b.person,n.Cities()[e or 0]local aX=b.Street and b.Street.get()or{cop={},heat={},rep=0}local c_=b.Street and b.Street.heat(e)or 0
local V=L(e)return aM(ag,{{((m and m.d and m.d.safe or 5)-5)*4,{'LÕéj'}},
{c_/4,{' ÿ'}},{aX.cop[e or 0]and-18 or 0,{'äDuåe'}},{V<0 and-V/6 or-V/10,V<0 and{'Y~Ëo'}or{'ÈJ~Ëo'}},{-x.craftLevel(a,24)/8,{''}},{-(aX.jobs or 0)/4>-8 and-(aX.jobs or 0)/4 or-8,{''}},
{q.has('trace')and-10 or 0,{'Û îs='}},{(x.trait(a,'scar')and 5 or 0)+(x.trait(a,'lame')and 4 or 0),{'ëVYR+UD'}},{k=4,w=-3},{k=6,w=-2},{k=3,w=-2},},2,90)end
function q.talk(e,ag,bW)local a=b.person;local V=L(e)
return aM(ag,{{k=5,w=5},{k=4,w=1},{V/4,V<0 and{'Y~Ëo'}or{'ÈJ~Ëo'}},{q.has('charm')and 10 or 0,{' '}},{(bW or 0)/3,{''}},{b.Items and b.Items.hasItem(4)and 4 or 0,{'õ'}},
{x.trait(a,'scar')and-4 or 0,{''}},{x.trait(a,'record')and-4 or 0,{''}},},3,95)end
function q.scare(e,ag)local a=b.person;local V=L(e)return aM(ag,{{k=1,w=4},{k=5,w=2},{-V/3,V<0 and{'Y~Ëo'}or{'oqSõKÈÜ'}},
{(b.Street and b.Street.get().rep or 0)/3,{'~*Ïù'}},{x.craftLevel(a,24)/8,{''}},{x.trait(a,'scar')and 6 or 0,{''}},{q.has('glare')and 12 or 0,{'Á '}},},3,95)end
function q.fight(ag,c7)
local a=b.person
return aM(ag,{{k=1,w=4},{k=3,w=3},{k=2,w=2},{x.craftLevel(a,24)/4,{''}},{a.inj and-15 or 0,{''}},c7},4,94)end
function q.run(ag)return aM(ag,{{k=3,w=4},{k=2,w=4},{b.Maim and(b.Maim.has(b.person,'blind')and-40 or b.Maim.has(b.person,'leg')and-25)or 0,{''}},{x.trait(b.person,'lame')and-20 or 0,{''}}},5,95)end
function q.sneak(ag)return aM(ag,{{k=3,w=5},{k=6,w=3},{q.has('soft')and 12 or 0,{' '}},{x.trait(b.person,'lame')and-8 or 0,{''}}},5,95)end
function q.prey()local a=b.person
return _(O(100-(q.s(5)-5)*9-(q.s(1)-5)*6-(q.s(6)-5)*4-x.craftLevel(a,24)/3-(b.Street and b.Street.get().rep or 0)/2+(x.age(a)>=60 and 20 or 0),20,190)*(q.has('sense')and 0.6 or 1))
end
function q.hit(g)return U(100)<=g end
local cp=3
function q.cap(f)local ak=x.age(b.person)local g=S(10,aR()[f]+cp)if f<=3 then g=g-D(0,Z((ak-42)/8))elseif f==6 then g=g-D(0,Z((ak-55)/10))end
return D(2,g)end
local function bV(f,T,g)b.log(g>T and d('Ğ ')or d('Ğ“'),x.statNames()[f]..': '..T..' â†’ '..g..'.')end
function q.grow(f,bQ)local a=b.person
if not a or not a.stats then return false end
local T=a.stats[f];r.d[f]=at()if T>=q.cap(f)then r.p[f]=S(r.p[f],60);return false end
r.p[f]=r.p[f]+D(1,_(bQ))if r.p[f]>=100 then r.p[f]=0;a.stats[f]=T+1;bV(f,T,T+1);return true end
return false
end
function q.sink(f,bQ)local a=b.person
local T=a.stats[f]r.p[f]=r.p[f]-bQ
if r.p[f]<0 then
if T>2 then r.p[f]=70;a.stats[f]=T-1;bV(f,T,T-1);return true end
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
local bd={{{'Ğ“  '},{'Ğ“~MIğwHØA*ZDKÉOù.'},16},
{{'Ğ‘àRz jÓ'},{'÷ÈBMBÕ]EÒçFMC oO.'},18},{{'Ğ¢OuBæ'},{'Ğ¢BêRFVÁ^rWæ.'},14},
{{'üOBBpÓ'},{'Ğ˜ AĞRP LÛHĞ¢ğIdYVFpô.'},8},{{'Ğ¢QJÇ^z'},{'ödJBòH÷iÌBÙFÄM ÈNÌß.'},8},
{{'øõÊAù'},{'÷juÌKdîs@BAGÕHşGRÁ ÑÄÅ~îs@ Ao.'},8},}function q.train(f)local a=b.person
if r.t==at()then b.err=d('øAàX~QS&JDKE+.');return false end
if a.inj and f<=3 then b.err=d('÷YMA×SCJ.');return false end
if a.energy<bd[f][3]+10 then b.err=d('øÖ@HöSÎ.');return false end
if a.stats[f]>=q.cap(f)then b.err=d('Ğ­Äo sPHşMCZELNQ.');r.d[f]=at()end
if not b.Week.spend(60)then return false end
return G.tx(function()r.t=at();a.energy=a.energy-bd[f][3]local g=q.step(f)if f==4 then r.bk=r.bk+1 end
if f<=2 then a.satiety=D(0,a.satiety-5)end
q.xp(3);q.said=v(bd[f][2])..(q.grow(f,g)and' '..x.statNames()[f]..d(' Á!')or'')
return true
end)end
function q.read(g)r.bk=r.bk+(g or 1)end
function q.knows()local a=b.person
local g=D(q.s(4)*10+(q.has('trade')and 15 or 0),q.s(4)*6+S(40,r.bk*2),x.craftLevel(a,9)*2+30,x.craftLevel(a,11)*2+30)return g>=70 and D(5,45-_((g-70)*0.8))or nil
end
function q.guess(g,bT)local k=q.knows()if not k then return nil end
local a4=g*(100+(b.roll(bT or 1,977,2*k+1)-k-1)/2)/100
local Q=a4>=400 and 50 or a4>=80 and 10 or a4>=20 and 5 or 1
return D(1,_(a4*(100-k/2)/100/Q)*Q),D(2,_(a4*(100+k/2)/100/Q)*Q)
end
function q.birthday(a)local ak=a.age or x.age(a);aR()local function a7(f,bn,cT)if ak>=bn and(ak-bn)%cT==0 then
if at()-(r.d[f]or 0)<60 and U(2)==1 then b.log(d('Ğ“'),x.statNames()[f]..d('&XdfD@Bğs J+O.'));return end
if a.stats[f]>2 then local T=a.stats[f];a.stats[f]=T-1;bV(f,T,T-1)end
end
end
a7(1,46,4);a7(2,48,4);a7(3,50,5);a7(6,58,6);a7(4,74,6)end
local function dm(a)if not a.alive or not a.stats then return end
aR()if(a.illness or 0)>=2 then q.sink(1,12);q.sink(2,18)end
for C,k in ipairs(a.ail or{})do if(k.s or 1)>=2 then q.sink(2,6);q.sink(1,4);break end end
if a.satiety<12 then q.sink(1,8)end
for f=1,6 do if a.stats[f]>aR()[f]and at()-(r.d[f]or 0)>(f<=3 and 70 or 180)then q.sink(f,f<=3 and 5 or 2)end end
end
local cw={{'zFÓFGFoqõß'},{'XGDFàDwF[C'},{'pæFTáÇFFÎÇ^'},
{'ÅC=ŞFYVCùeFÁ'},{'o]ÅCfToõKBÅCYÓõ'},{'LTByJFeCÏ'}}local function cQ(h)local a=b.person
local bL=x.statNames()for f=1,6 do
b.card(8,h,464,70)b.bold(18,h+5,bL[f]..' '..a.stats[f],190,19)b.text(206,h+7,a.stats[f]>=q.cap(f)and d('')or d(' ')..q.cap(f),90,16)b.text(300,h+7,v(bd[f][1]),166,15,true)
b.box(18,h+32,270,12);b.ink(20,h+34,Z(266*O(r.p[f],0,100)/100),8)b.text(18,h+48,v(cw[f]),272,14)b.btn(300,h+28,166,39,a.stats[f]>=q.cap(f)and d('À')or'+'..q.step(f)..'%',function()q.train(f)end)h=h+72
end
b.wrap(q.said or d('èéeF1 äHĞ¢PEËÖKVF[Û+^B[X.'),h+2,444,20,2)
end
local function cM(h)local a,bL=b.person,x.statNames()local l,J=b.pager(610,#bx,6)for f=l,J do
local X=bx[f];local aV=r.k[X[1]]b.card(8,h,464,62,function()q.learn(X)end)if aV then b.box(11,h+3,458,56);b.box(12,h+4,456,54)end
b.bold(20,h+7,(aV and'â— 'or'â—‹ ')..v(X[4]),270,20)
b.text(296,h+9,aV and d('')or bL[X[2]]..' '..a.stats[X[2]]..'/'..X[3],168,16)b.text(20,h+35,v(X[5]),440,16)h=h+66
end
end
local function cI()local a=b.person;local aw,u,bM,bG=q.level()b.header(d('Ğ '),q.nick()..d(' tGeI')..aw..d(' Â·  ')..u..d('  ')..bM)
b.box(16,72,448,14);b.ink(18,74,Z(444*S(u,bM)/bM),10)b.wrap(d('úKÓõKJfFÍæFdBHĞ£GeIfÜoÖXÔOH÷wXÇ&')..bG..'.',94,444,21,2)
b.tabs({d('Ğ¢ÅOGæ'),bG>0 and d('Ğ£: ')..'+'..bG or d('Ğ£')})if b.filter==1 then cQ(208)else cM(208)end
b.bottom(b.back)end
G.reg('odds',{reset=function()r=bh();q.said=nil end,week_end=dm,
extra=function()return r end,setExtra=function(u)r=bh();for f,y in pairs(u or{})do r[f]=y end end,deal_cards=function(an)an[#an+1]={d('èS&GeI')..q.level()..(r.f>0 and d(' tUwCO!')or''),function()q.said=nil;b.open('train',r.f>0 and 2 or 1)end}end,
screens={train=cI},})
end
