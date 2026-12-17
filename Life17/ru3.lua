return function()
local j=L17
do
local b=j.V
local P,N,B,ab,R=j.math.fl,j.math.min,j.math.max,j.math.round,j.math.clamp
local d,b7,ch,ay=b.L,b.esc,b.unesc,b.roll
local q,Z,ar,H=b.World,b.Civic,b.Know,b.Hero
local d6={[0]='ĞĞµĞ·Ğ°Ğ²Ğ¸ÑĞ¸Ğ¼Ñ‹Ğ¹','Ğ ÑĞ´Ğ¾Ğ²Ğ¾Ğ¹ ÑƒÑ‡Ğ°ÑÑ‚Ğ½Ğ¸Ğº','Ğ“Ğ»Ğ°Ğ²Ğ° Ğ³Ñ€ÑƒĞ¿Ğ¿Ñ‹','Ğ“Ğ»Ğ°Ğ²Ğ° Ğ³Ğ¾Ñ€Ğ¾Ğ´Ğ°','Ğ“Ğ»Ğ°Ğ²Ğ° ÑÑ‚Ñ€Ğ°Ğ½Ñ‹'}
local d5={}local n={nextCid=1,bets={},bookie=nil,betNet4w=0,selfBanUntil=0,contracts={},rank=0,orgCid=0,endorsements=0,orgTreasury=0,lastVoteWeek=0,lastMissionDay=-99,lastEveningDay=-1,
deadNpcs={},mission=nil,}function n.rankTitle()return(b.ru and d6 or d5)[n.rank or 0]end
function n.placeBet(...)return(j.F[4004]or j.cold(4004,function()return j,d,n,b,N end))(...)end
function n.settleBet(...)return(j.F[4005]or j.cold(4005,function()return j,d,n,b,ab end))(...)end
function n.openBookie(...)return(j.F[4006]or j.cold(4006,function()return j,d,n,b end))(...)end
function n.createPrivateLoan(...)return(j.F[4007]or j.cold(4007,function()return j,d,n,b end))(...)end
function n.accrueContractWeek(k)if not k or k.status~='active'or k.principal<=0 then return 0 end
k.interestAcc=(k.interestAcc or 0)+(k.wkFee or 0)
return k.principal+k.interestAcc
end
function n.applyContractPayment(...)return(j.F[4008]or j.cold(4008,function()return j,d,b,B,N end))(...)end
function n.resolveOverdue(...)return(j.F[4009]or j.cold(4009,function()return j,ar,d,n,b,q,P,N end))(...)end
function n.orgCitiesInCountry(dm)local aL={}for c,k in ipairs(q.Cities())do
if not k.ghost and k.country==dm and k.class>=2 then aL[#aL+1]=c end
end
if#aL==0 then
for c,k in ipairs(q.Cities())do if not k.ghost and k.country==dm then aL[#aL+1]=c end end
end
return aL
end
function n.joinOrganization(c)if n.rank>0 then return false end
return j.tx(function()n.rank=1;n.orgCid=c;n.endorsements=0
return true
end)end
n.NEED={2,5,9}function n.canPromote()local cM=n.NEED[n.rank]if not cM then return false,d('ÛCDUAN.')end
if n.endorsements<cM then return false,d('øßÄKUÎrÅUf')..cM..d('FÃI')..n.endorsements end
return true
end
function n.promoteRank(...)return(j.F[4010]or j.cold(4010,function()return j,d,n,b,q,P end))(...)end
function n.runUnionVote(fy,fx)if n.rank<4 then return false end
return j.tx(function()if fy>=fx then
return true,'kept'else
n.orgTreasury=0
n.rank=3
return true,'transferred'end
end)end
function n.removeDeadNpc(cO)
n.deadNpcs[cO]=true;if b.Owner then b.Owner.bury(cO)end
for g=#ar.contacts,1,-1 do
if ar.contacts[g].name==cO then table.remove(ar.contacts,g)end
end
end
function n.startMission(c)if n.mission and n.mission.stage~='done'then return false end
n.lastMissionDay=b.elapsed or 0
local au=Z.mayor({originId=c*19+3})if n.deadNpcs[au]then au=au..' II'end
return j.tx(function()n.mission={id=(b.txSeq or 0)+1,cid=c,targetNpc=au,reward=55+n.rank*15,stage='conflict',outcome='',
}return true,n.mission
end)end
function n.resolveMission(...)return(j.F[4011]or j.cold(4011,function()return j,H,d,n,b,q,R,P,B,ay end))(...)end
local function fo(a,T)
for w,J in ipairs(n.bets)do
if J.status=='open'and(b.elapsed or 0)>=J.matchDay then n.settleBet(J)end
end
n.betNet4w=P((n.betNet4w or 0)*0.75)for w,k in ipairs(n.contracts)do
if k.status=='active'then
n.accrueContractWeek(k)if k.role=='lender'then
k.partyCash=(k.partyCash or 0)+6+b.rollHero(10)local ap=N(k.partyCash,12,k.principal+k.interestAcc)if ap>0 and b.rollHero(100)<=75 then
n.applyContractPayment(k,ap)if T then T.earned=(T.earned or 0)+ap end
end
elseif(b.elapsed or 0)>=k.dueDay then
local cy=N(k.principal+k.interestAcc,B(10,P((k.principal+k.interestAcc)*0.25)))k.dueDay=(b.elapsed or 0)+7
if a.cash>=cy then n.applyContractPayment(k,cy)else
k.late=(k.late or 0)+1
a.stress=R((a.stress or 0)+10,0,100)local aO
if k.late>=3 and b.rollHero(100)<=60 then
a.health=B(5,a.health-18);k.interestAcc=k.interestAcc+6
aO=d('ş+Mi*zAj:Pd ZAAyZA$6İ@Y.')else
aO=d('Ğ§DÎ@Y*HHU:Rß$')..cy..d('FUÏRN.')
end
b.log(d('ı'),aO)if T then T.stopReason=aO end
end
end
end
end
for f=#n.contracts,1,-1 do if n.contracts[f].status~='active'then table.remove(n.contracts,f)end end
if n.rank>=2 and a.alive then
local bo=n.rank==2 and 12 or n.rank==3 and 30 or 70
a.cash=a.cash+bo;n.orgTreasury=n.orgTreasury+bo
if T then T.earned=(T.earned or 0)+bo end
local dT=P((b.elapsed or 0)/7)if n.rank==4 and dT-(n.lastVoteWeek or 0)>=(j.cfg.mafiaTermWeeks or 13)then
n.lastVoteWeek=dT
local o=q.Cities()[n.orgCid]
local h=B(2,#n.orgCitiesInCountry(o and o.country or 1))local ce=0
for w=1,h do if b.rollHero(100)<=52+N(20,n.endorsements)then ce=ce+1 end end
local w,fg=n.runUnionVote(ce,h-ce)local aO=fg=='kept'and d('÷örñZPdÜàØhDOÎ.')or d('÷öPJ@ÅÚEàGşdBBt&Ë.')
b.log(d('÷ö'),aO)if T then T.stopReason=aO end
end
end
end
local function eH(...)return(j.F[4012]or j.cold(4012,function()return j,ar,d,n,b,q,B,N end))(...)end
function n.pack()local ba,bl,cx={},{},{}for w,J in ipairs(n.bets)do
ba[#ba+1]=table.concat({J.id,J.cid,J.stake,J.odds10,J.matchDay,J.status},':')end
for w,k in ipairs(n.contracts)do
bl[#bl+1]=table.concat({k.id,k.role,b7(k.party),k.cid,k.principal,k.interestAcc,k.wkFee,k.dueDay,k.partyCash,k.status},':')end
for f in pairs(n.deadNpcs)do cx[#cx+1]=b7(f)end
local x=n.mission
local e3=x and table.concat({x.id,x.cid,b7(x.targetNpc),x.reward,x.stage,b7(x.outcome or'')},':')or''return table.concat({n.nextCid,n.rank,n.orgCid,n.endorsements,n.orgTreasury,n.betNet4w,n.selfBanUntil
},':')..'|'..table.concat(ba,',')..'|'..table.concat(bl,',')..'|'..table.concat(cx,',')..'|'..e3
end
function n.unpack(aP)n.bets,n.contracts,n.deadNpcs,n.mission={},{},{},nil
n.bookie,n.lastVoteWeek,n.lastMissionDay,n.lastEveningDay,n.lastBetMsg,n.betSeq=nil,0,-99,-1,nil,0
n.nextCid,n.rank,n.orgCid,n.endorsements,n.orgTreasury,n.betNet4w,n.selfBanUntil=1,0,0,0,0,0,0
if not aP or aP==''then return end
local du,eh,en,es,cK=aP:match('^([^|]*)|([^|]*)|([^|]*)|([^|]*)|(.*)$')if du then
local v={}for y in(du..':'):gmatch('([^:]*):')do v[#v+1]=tonumber(y)or 0 end
n.nextCid,n.rank,n.orgCid,n.endorsements,n.orgTreasury,n.betNet4w,n.selfBanUntil=v[1],v[2],v[3],v[4],v[5],v[6],v[7]end
for bS in(eh or''):gmatch('[^,]+')do
local ad,c,aJ,e7,eY,fp=bS:match('^(%d+):(%d+):(%d+):(%d+):(%d+):([^:]+)$')
if ad then n.bets[#n.bets+1]={id=tonumber(ad),cid=tonumber(c),stake=tonumber(aJ),odds10=tonumber(e7),matchDay=tonumber(eY),status=fp}end
end
for bS in(en or''):gmatch('[^,]+')do
local a={};for y in(bS..':'):gmatch('([^:]*):')do a[#a+1]=y end
if#a>=10 then
n.contracts[#n.contracts+1]={id=tonumber(a[1]),role=a[2],party=ch(a[3]),cid=tonumber(a[4]),principal=tonumber(a[5]),interestAcc=tonumber(a[6]),wkFee=tonumber(a[7]),dueDay=tonumber(a[8]),partyCash=tonumber(a[9]),status=a[10],}end
end
for bS in(es or''):gmatch('[^,]+')do n.deadNpcs[ch(bS)]=true end
if cK and cK~=''then
local a={};for y in(cK..':'):gmatch('([^:]*):')do a[#a+1]=y end
if#a>=6 then
n.mission={id=tonumber(a[1]),cid=tonumber(a[2]),targetNpc=ch(a[3]),reward=tonumber(a[4]),stage=a[5],outcome=ch(a[6])}
end
end
end
b.Under=n
j.reg('underworld',{placeBet=n.placeBet,settleBet=n.settleBet,createPrivateLoan=n.createPrivateLoan,accrueContractWeek=n.accrueContractWeek,applyContractPayment=n.applyContractPayment,promoteRank=n.promoteRank,
runUnionVote=n.runUnionVote,startMission=n.startMission,resolveMission=n.resolveMission,morning=function(a,T)if n.mission and n.mission.stage~='done'and T then
T.stopReason=d('úd]CKÅUCN Ù]EU!')
end
end,week_end=fo,extra=function()local dz={}for w,k in ipairs(n.contracts)do dz[k.id]=k.late end
return{b=n.bookie,v=n.lastVoteWeek,m=n.lastMissionDay,e=n.lastEveningDay,s=n.betSeq,late=dz}end,setExtra=function(y)
n.bookie,n.lastVoteWeek,n.lastMissionDay=y.b,y.v or 0,y.m or-99
n.lastEveningDay,n.betSeq=y.e or-1,y.s or 0
for w,k in ipairs(n.contracts)do k.late=y.late and y.late[k.id]or 0 end
end,pack=n.pack,unpack=n.unpack,deal_cards=function(as)
for w,k in ipairs(n.contracts)do
if k.status=='active'then
as[#as+1]={d('ı #')..k.id..': $'..(k.principal+k.interestAcc),function()b.open('underworld',2)end}break
end
end
if n.mission and n.mission.stage~='done'then
as[#as+1]={d('÷Ğ úĞ§øúfúd]CKÅU'),function()b.open('underworld',3)end}
end
end,screens={underworld=eH},})
end
do
local b=j.V
local P,aZ,N,B,ab,R=j.math.fl,j.math.abs,j.math.min,j.math.max,j.math.round,j.math.clamp
local d=b.L
local q,Z,ar,H,aa=b.World,b.Civic,b.Know,b.Hero,b.Items
local u={origin=1,s=nil,pending=false,
goal=0,goalDone=false,mods={},}local M={list={},pending=nil,next=25,news=nil}b.Story,b.Events=u,M
local aq
local function G(z)return z and d(z[1],z[2])or''end
local function c4(o)return(o.d and(o.d.care+o.d.clean+o.d.safe)or 10)+(o.class or 1)*6+(o.now or 0)*2 end
local function cd(aB,fk)local a9,ba
for w,ad in ipairs(aB)do
local e=fk(q.Cities()[ad],ad)if e and(not ba or e>ba)then a9,ba=ad,e end
end
return a9
end
local function dR(aB)return cd(aB,function(o)return o.class==1 and 100-c4(o)-(o.now or 0)*10 or nil end)end
local function cV(aB)return cd(aB,function(o)return c4(o)end)end
local function fd(aB)return cd(aB,function(o)return o.class>=2 and 100-c4(o)or nil end)end
local function eZ(aB)return cd(aB,function(o)return(o.now or 0)*10-(o.d and o.d.clean or 5)end)end
local function aT(c,e6,dK)local k=q.Cities()[c]local fC,fE=q.xy(k.cells[1])local C={}for ad,o in ipairs(q.Cities())do
if ad~=c and not o.ghost and(not o.roadNet or o.roadNet==k.roadNet)and(not dK or dK(o))then
local fD,fF=q.xy(o.cells[1])C[#C+1]={ad,aZ(fC-fD)+aZ(fE-fF)}
end
end
table.sort(C,function(v,J)if v[2]==J[2]then return v[1]<J[1]end;return v[2]<J[2]end)local D=C[N(e6 or 1,#C)]return D and D[1]or c
end
local function a7(c,x)x.cid=c;u.mods[#u.mods+1]=x;return x end
local function ao(cW,cz,fh,c,c0)local k=ar.addContact(d(cW,cz),fh,c,0);k.trust=c0;return k end
local function bN(fr,cW,cz)b.log(fr,d(cW,cz))end
local a6={{id='plain',story='letter',t={'ú '},d={'Ğ ~]heFt]EUÏF&TğÒ'}},{id='village',story='road',native=true,pick=dR,t={'Ğ“ '},
d={'øAç&ùFAOXF TÉ$6'},go=function(a)a.cash,a.bagType,a.rations,a.edu,a.familyTier,a.meds=6,0,4,1,1,0
H.gainCraft(a,8,14);a.housing,a.homeCid='relatives',a.home
end},{id='ruins',story='rebuild',native=true,pick=fd,t={'Ğ“eP Å='},
d={'ÀÓC+ŞùSS ~o@^GĞ­wÊ@^'},go=function(a,c)a.cash,a.rations,a.noKin=16,3,true
a7(c,{clean=-7,care=-7,safe=-5,econ=-40,left=260,total=260,ruin=1})if b.Past then b.Past.makeRuin(c);Z.economy()end
aa.ownedHome[c]={cond=2,upkeep=4,tenant=false,rentRate=20}H.gainCraft(a,4,8)end},{id='lame',story='own_way',pick=cV,t={'Ğ‘ÚQheFHRÚ'},d={'ıUAÃFßTh@Á[ÒÅ'},
go=function(a)a.cash=110;a.traits.lame=true;aa.bag[15]=1;a.stats[6]=N(10,a.stats[6]+1)end},{id='face',story='own_way',pick=cV,t={'Ğ‘ÚQheFyæÁ]CÙù'},d={'øBd ÚÊö[FİuiRCVÔ'},
go=function(a)a.cash=95;a.traits.scar=true;a.stats[2]=N(10,a.stats[2]+1)end},{id='lungs',story='own_way',pick=eZ,t={'÷ Á'},d={'õOPSMŞÈ s~ÚE'},
go=function(a)a.cash=58;a.traits.lungs=true;a.meds=2;a.health=78;a.chronic=1 end},{id='deaf',story='own_way',native=true,t={'Ğ“'},d={'Ğ ADLBAoBØÅ'},go=function(a,c)a.cash=40;a.traits.deaf=true;H.gainCraft(a,7,26)
ao('ĞœĞ°ÑÑ‚ĞµÑ€ ĞĞºĞ¸Ğ¼','Master Akim',d('dVÿF=N Ã'),c,48)end},{id='debt',story='debt',native=true,t={'÷tÎ@Y'},d={'úù áZ@^Fq$180@Y'},
go=function(a,c)a.cash=24;a.familyTier=1
b.EduLaw.loans[1]={id=1,country=q.Cities()[c].country,principal=180,rate=0.12,accruedInt=0,weeklyPay=5,nextDueDay=14,stage=0,kind='family'}end},{id='prison',story='second',t={'À ö'},
d={'÷y~F$11qspFXiöPCÇ'},go=function(a,c)a.cash,a.traits.record,a.noKin,a.housing,a.homeCid=11,true,true,'none',0
a.stats[1]=N(10,a.stats[1]+1);a.tent=true;a.rations=3
ao('Ğ“Ñ€Ğ¸ÑˆĞ° Ğ¡Ğ¸Ğ¿Ğ»Ñ‹Ğ¹','Hoarse Gregory',d('SAÃ'),c,40)
end},{id='heir',story='house',t={'ød+DØ'},d={'Ğ§heq^FXiPX-X ÅN'},go=function(a,c)a.cash,a.noKin=20,true
aa.ownedHome[c]={cond=1,upkeep=6,tenant=false,rentRate=30}
end},{id='refugee',story='stranger',foreign=true,t={'Ğ‘ù'},d={'Ğ§ DO=FAHÎFA=^'},go=function(a)a.cash,a.traits.foreign,a.noKin,a.housing,a.homeCid=9,true,true,'none',0
a.tent,a.rations=true,4;a.stats[2]=N(10,a.stats[2]+1)end},{id='orphan',story='sibling',t={'÷HBÿNWÃÅ'},d={'õd OZA*zöC]ENRs'},go=function(a)a.cash,a.noKin,a.familyTier,a.housing,a.homeCid=19,true,1,'none',0 end},
{id='soldier',story='comrade',t={'÷YQrCØÎ'},d={'õÿéFuqCp'},go=function(a,c)a.cash,a.bagType,a.rations,a.chronic,a.stress,a.health=22,3,5,1,38,80
a.stats[1],a.stats[2]=N(10,a.stats[1]+1),N(10,a.stats[2]+1);a.tent=true;a.traits.shell=true
end},{id='sailor',story='shore',t={'ĞœiëLÏ'},d={'÷ßpJFB~ÖEtCÄ XÄÙ'},
go=function(a,c)a.cash,a.noKin,a.housing,a.homeCid,a.bagType=46,true,'none',0,2
H.gainCraft(a,6,16);H.gainCraft(a,4,8)ao('Ğ‘Ğ¾Ñ†Ğ¼Ğ°Ğ½ Ğ ÑĞ±Ğ¾Ğ¹','Pockmarked Boatswain',d('PÏE='),c,42)end},{id='outcast',story='will',native=true,pick=cV,t={'Ğ›ÁÎRd+DÊ'},
d={'Ğ‘ÚQWtFså@ñF~oİáö'},go=function(a)a.cash,a.familyTier,a.noKin,a.outcast,a.edu=14,3,true,true,B(3,a.edu or 1);a.housing,a.homeCid='none',0;a.stats[5]=N(10,a.stats[5]+1)end},
{id='artist',story='canvas',t={'Ğ¥æ&ÍÕÜH'},d={'úÆê= T=FABİ+MO'},go=function(a)a.cash,a.familyTier,a.rations=12,1,1;a.stats[6]=N(10,a.stats[6]+2);a.mood=60;H.gainCraft(a,5,18)end},
{id='exile',story='exile',foreign=true,t={'÷'},d={'õdPòBDQöGúQ[*EÇ&ùj'},go=function(a)a.cash,a.traits.foreign,a.traits.record,a.noKin,a.housing,a.homeCid=30,true,true,true,'none',0
a.edu=B(3,a.edu or 1);H.gainCraft(a,15,20);a.rations=3
end},{id='farmer',story='land',native=true,pick=dR,t={'Ğ—JæU= t'},d={'ı^FKFeBA$140Í×Ë'},go=function(a,c)
a.cash,a.rations,a.familyTier,a.noKin=18,6,1,true
H.gainCraft(a,8,24)aa.ownedHome[c]={cond=5,upkeep=4,tenant=false,rentRate=15,up={garden=1}}b.EduLaw.loans[1]={id=1,country=q.Cities()[c].country,principal=140,rate=0.12,accruedInt=0,weeklyPay=4,nextDueDay=21,stage=0,kind='family'}
end},}u.ORIGINS=a6
function u.originTitle(g)return G(a6[g or u.origin].t)end
local bZ={lame={{'Ğ¥'},{'Ğ¨PriBOBSFÅèUCÆ4İGÀ^ÚöÒHDFOKq OX.'}},
scar={{'úÚAÆÙù'},{'õİuiÍLÔRX]FKíNr~BDGÀ^ÚNİáö.'}},lungs={{'÷ Á'},{'Ğ—eCÉÄC90FYÕAÿGÀ^ÚöôDheFÁCJwAå.'}},
deaf={{'Ğ“'},{'Ğ ViWÙöè+UFİuiÍLÔ GÀ^ÚNWVhO ( 1930Ü.).'}},shell={{'ş'},{'øLÄ ODÔ T@UIjFCÏEÒoGÀ^Úö öFXqDiFæM@Euù.'}},
record={{'÷'},{'Ğ¥CLÔëOXFKíÉ=LÁC26R+SID.'}},foreign={{'Ğ§'},{'ıVLCODÁè+UCLÄC26R+SIOX.'}},
}u.TRAITS=bZ
function u.traitLines(a)local C={}for w,f in ipairs({'blind','arm','leg','eye','lame','scar','lungs','deaf','shell','record','foreign'})do
if a.traits and a.traits[f]and bZ[f]then C[#C+1]={G(bZ[f][1]),G(bZ[f][2])}end
end
return C
end
function u.trustGain(a,h)if a.traits and((a.traits.deaf and not aa.hasItem(16))or(a.traits.foreign and(a.weeksExp or 0)<26))then return B(1,P(h*0.6))end
return h
end
local function ah(c)return q.S(b.hero)==c end
local function ap(a,h)
if a.cash<h then b.err=d('øCQN@UÏ:Rß')..b.dollars(h);return false end
a.cash=a.cash-h;return true
end
local function cQ(c)return aa.ownedHome[c]end
local function aY(a,e,fB)return(a.weeksExp or 0)-(e.wk or 0)>=fB end
local function O(a,h)a.stress=R((a.stress or 0)-h,0,100);a.mood=R((a.mood or 60)+h,0,100)end
local function ai(c,h)if b.Politics then b.Politics.addFame(c,h)end end
local function b8()local cZ=0
for w,aD in ipairs(b.EduLaw and b.EduLaw.loans or{})do if aD.kind=='family'then cZ=cZ+aD.principal+aD.accruedInt end end
return cZ
end
local aS={{{'ı'}}}local bz={letter={t={'÷O OpT'},{x={'Ğ O XùVğhÿFÄRAOpË:Rğh÷BÜeB{c}@ÊùÈNRs s@UÏqÉñïGĞ‘BKSSFßKpI=.'},o={{{'÷ÑŠÕÖA'}}},aim={'ıÈEeB{c}'},
start=function(e,c)e.cid=aT(c,2)end,done=function(a,e)return ah(e.cid)end},{x={'÷BîJ[ Dz^PèCEéXfu@LMèJUËö*TöGÀHÁ OpËFSqYEYJGûúùPRdÒÚBdüFâ€”WîJ u.'},
o={{{'õÇI$30 â€”PÁFwRÏEÃ'},function(a)a.cash=a.cash+30 end},{{'ÀHDÖY'},function(a,e)ao('Ğ¡Ğ°Ğ²Ğ²Ğ°','Savva',d(''),e.cid,62);a.hasRec=true;O(a,10);e.n=1 end},{{'ÀäÖ=ÖtÌ'},function(a,e)ao('Ğ¡Ğ°Ğ²Ğ²Ğ°','Savva',d(''),e.cid,45);H.gainCraft(a,9,10);H.gainCraft(a,8,6);e.n=2 end}},
aim={'ÀHÖÿÁ@B[ùBØhö'},done=function(a,e)return b.elapsed-e.day>=60 end},{x={'ÀzEpEÜeB{c}G÷BNİÅÎAj:*T OZdFÆÄÌCLIDMqÊBÑ„jZGõİuñCQ@U.'},o={{{'÷OÖp'},function(a,e)a.cash=a.cash+(e.n==1 and 70 or e.n==2 and 45 or 12);O(a,15)end}}}},
road={t={'ıeB@L&'},{x={'Ğ‘íViMfXöBÕö ~o OGõ@LÉNRAOFAàA ^FBEÙÏEeB{c}@UIÔGøBeqLöR+SöRßXÍ $25.'},
o=aS,aim={'÷Ö$25fOXBÆÑ„LF~FKÔÎhsOXé'},start=function(e,c)e.home=c;e.cid=aT(c,1,function(o)return o.class>=2 end)end,done=function(a)return a.cash>=25 end},{x={'ıUAyOÎGõHİPj*zÁWÓ+:@L ZBÈY~ùFÉQN $20qO ÅGûĞ£+Iâ€”rÁüFâ€”WîJ u.'},o={{{'úÈ$20ëY~ù'},function(a,e)if not ap(a,20)then return false end
a7(e.home,{clean=3,care=1,left=1,total=0});Z.refresh();ai(e.home,20);a.energy=B(5,a.energy-20);e.n=1;O(a,10)bN(d('şù'),'Ğ”ĞµÑ€ĞµĞ²Ğ½Ñ Ğ¿Ğ¾Ğ»ÑƒÑ‡Ğ¸Ğ»Ğ° Ñ‡Ğ¸ÑÑ‚ÑƒÑ Ğ²Ğ¾Ğ´Ñƒ.','The village has clean water now.')end},{{'Ğ‘LIUAAQ'}}},
aim={'ıyO[@EeB{c}'},done=function(a,e)return ah(e.cid)end},{x={'Ğ“e {c}GĞ¢OÊÎhuFÄÌğF&wÉeÊN[GĞ—ÌIÉ=öFPqXËêGĞœæßDÈtŞ~]Fß=ÈzÁ[WŞBKİå.'},o=aS,aim={'÷ÇIZÁqXOXÈNC+S'},done=function(a,e)return aa.lease~=nil and aY(a,e,4)end},
{x={'Ğ˜@LAzEpGĞ‘íäMRCpÈUÏFBzÈÆO&Gõ&ôhÅ*zp]fûĞœY~COÊöFTÒ ÑwSJ()ü.'},
o={{{'ÀÈY~İW'},function(a,e)ao('Ğ—ĞµĞ¼Ğ»ÑĞº Ğ¢Ğ¸Ñ…Ğ¾Ğ½','Tikhon from home',d('zJW+^'),e.cid,58);O(a,12)end},{{'ÀÓÈ^h$15'},function(a,e)if not ap(a,15)then return false end;ai(e.home,15);O(a,18)end}}}},
rebuild={t={'À~ÇIe'},{x={'ÀYVoBÙù Mİ^GşY~ù dÎFOŞJF]öÜiM ~o Ñ„=Iâ€”ŞPdGĞ›öA]öPrJqXÇëÊ@^fu DMF=MFDÇIæ].'},
o={{{'Ğ OIsJPÃCEt'},function(a,e)a.energy=B(5,a.energy-25);ai(e.home,8)end}},start=function(e,c)e.home=c;e.cid=c end,aim={'úOXÈÌI3R+SAZAKoÖØ@^@E4/10'},
done=function(a,e)local t=cQ(e.home);return aY(a,e,3)or(t and t.cond>=4)end},{x={'øBÿAyJpIöGıUÏ QMë~ßSFAKÇ@EzTGÀX^PCjYòAKñïpIPj.'},
o={{{'şY~ùqÄØèiB($15WØ)'},function(a,e)if not ap(a,15)then return false end;a7(e.home,{clean=4,econ=6,left=1,total=0});Z.refresh();ai(e.home,15)end},{{'Ğ‘ç&ùB YC($15WØ)'},function(a,e)if not ap(a,15)then return false end;a7(e.home,{care=4,econ=6,left=1,total=0});Z.refresh();ai(e.home,15)end},
{{'ø]@i ($5WØ)'},function(a,e)if not ap(a,5)then return false end;a7(e.home,{safe=4,econ=6,left=1,total=0});Z.refresh();ai(e.home,12);a.stress=R(a.stress+8,0,100)end}},aim={'ÀHÖÌIK~'},done=function(a,e)return b.elapsed-e.day>=150 and ah(e.home)end},
{x={'øB XådIàTGøCàrÿFBàí ùU&^qiÙÄ o^Gõd VÔP OfûĞ“eRE^-wÃGĞœrt[ Bdü.'},
o={{{'÷ÚdM[qXVM[İPO'},function(a,e)ai(e.home,35);a.hasRec=true end},{{'úîQ[fQMWØÏE^'},function(a)O(a,20)end}}}},own_way={t={'À-'},
{x={'Û*zÄÙ:W=JBÇR+FK^PdGõÜNCSCyÑŠU:PÜeC{c}èDLBAÿCŞALQ yÿö SGĞ˜RÎ ÅAAYV.'},
o={{{'ìKÖÌ'}}},aim={'ıÈEeB{c}'},start=function(e,c)e.cid=aT(c,1,function(o)return o.class>=2 or(o.now or 0)>0 end)end,done=function(a,e)return ah(e.cid)end},{x={'õ SA]GøwÉJNqÉX~MÜàG÷HDBõLBKîÊNrğfûĞ§ÏE? Ğ tÌFÿFXO yÏM@UFZAöFİXièæßz?ü'},o={{{'Ğ tÌfM[ŞèDH'},function(a)H.gainCraft(a,7,14);H.gainCraft(a,11,10)end},
{{'õÿI($10 BQLJ)'},function(a)if not ap(a,10)then return false end
local ad=a.traits.lame and 15 or a.traits.deaf and 16 or a.traits.lungs and 17 or 4
aa.bag[ad]=1
bN(d('Ğ'),'Ğ’Ğ°Ğ¼ ÑĞ´ĞµĞ»Ğ°Ğ»Ğ¸: '..aa.def(ad)[2]..'.','They made you: '..aa.def(ad)[3]..'.')
end},{{'Ğ›ö'},function(a,e)ao('Ğ’ĞµÑ€Ğ° Ğ¸Ğ· Ğ°Ñ€Ñ‚ĞµĞ»Ğ¸','Vera of the workshop',d(''),e.cid,64);a.hasRec=true;O(a,10)end}},aim={'úOXÈ12R+SIÆöhOX'},done=function(a,e)return aY(a,e,12)end},
{x={'øBÙùCd á×VZ*UIN Ã=ùQGĞ£RÏEBC+FAuWXMëdÒFwÄ =NCXNGûõdPÙGş?ü'},
o={{{'Ğ dîÈÁôÃßAK'},function(a)local k=q.S(b.hero)or a.startCid;ao('Ğ£Ñ‡ĞµĞ½Ğ¸Ğº ĞœĞ¸ÑˆĞºĞ°','Misha the pupil',d(' '),k,60);ai(k,12);O(a,20)end},{{'ıÈÌ S'},function(a)O(a,10)end}}}},
debt={t={'úùVğ@Y'},{x={'úù áZ Ñ„jZöFö q$180@YGş+Mi Ğ›sIÉhSVFu*HDEMNGûÀÇIYàHPR+SöFâ€”WîJ uFâ€”qWPjAêCKÅ[ü.'},
o=aS,aim={'÷&ÖY@E$90 (àíûĞ‘×ü)'},start=function(e,c)e.cid=c end,done=function()return b8()<=90 end},{x={'Ğ›sIzÁWjGûÀYV=GĞ£ÊöGĞ•DIKy såIáJ]CBLfXÕAt~×qÉOQFwÔzü.'},o={{{'úÕAt~× (pWê)'},function(a,e)for w,aD in ipairs(b.EduLaw.loans)do if aD.kind=='family'then aD.principal,aD.accruedInt=0,0 end end
if b.rollHero(100)<=40 then b.EduLaw.openCase(e.cid,d('ÀHØİOUÚ'),70,14,3);b.err=d('øBØJCd á×VZ*QÅGø=UW.')else b.err=d('ıY såGĞ§wEôt~×FÄRCJ.')end
end},{{'úîQ[qQÖT*QZ'},function(a)O(a,5);a.hasRec=true end}},aim={'ìåIYr]Dö'},done=function()return b8()<=0 end},{x={'Ğ›sIñï OpËGøByeCKL XùfûĞ—×RCÆTGøBTDBJU^Gú()rÁüGĞœJUğÍAÄ.'},o={{{'÷OÖOpË'},function(a,e)O(a,30);ao('Ğ›Ğ°Ğ·Ğ°Ñ€ÑŒ','Lazar',d('h+Mi'),e.cid,60)end}}}},
comrade={t={'ÀpEVzÿ'},{x={'õràCÿíM*pGĞhXJ ÏEr+ööRfûĞ•AFXÕAjGÀCÉñüGøBuñCe {c}qAÙùFA^.'},
o={{{'ú'}},{{'÷=JBäÃ'},function(a,e)e.n=1;a.stress=R(a.stress+8,0,100)end}},start=function(e,c)e.cid=aT(c,2)end,aim={'ıÈEeB{c}'},done=function(a,e)return ah(e.cid)end},
{x={'ĞÌrîJrJuGıñIXåBUÿoBèëÅTqOPÁrBEÊhoSGĞ—BÁ ö*N[èJWÜàjAĞGÀpt XRÏEÉEB~.'},
o={{{'úÈpEAOîÈO'},function(a,e)ao('ĞœĞ°Ñ€Ñ„Ğ°, Ğ²Ğ´Ğ¾Ğ²Ğ° ĞĞ½Ğ´Ñ€ĞµÑ','Martha, Andrew\'s widow',d('Á '),e.cid,58);O(a,12);e.n=2 end},{{'÷îQFwurÜHt'},function(a,e)ao('ĞœĞ°Ñ€Ñ„Ğ°, Ğ²Ğ´Ğ¾Ğ²Ğ° ĞĞ½Ğ´Ñ€ĞµÑ','Martha, Andrew\'s widow',d('Á '),e.cid,48);a.stress=R(a.stress+6,0,100)end},
{{'úDÖpEA$15'},function(a,e)if not ap(a,15)then return false end;ao('ĞœĞ°Ñ€Ñ„Ğ°, Ğ²Ğ´Ğ¾Ğ²Ğ° ĞĞ½Ğ´Ñ€ĞµÑ','Martha, Andrew\'s widow',d('Á '),e.cid,52);O(a,6)end}},aim={'õLÔ[İè]h&fXOXÈ8R+S'},done=function(a,e)return aY(a,e,8)end},
{x={'øöPPLÄCÉäïpIXÒoGĞ£HrTfTOÊhAÙDéPİÓö oËGĞœJ*NFwZ DÈtFwDHMèáFAOÊNFAAÄW*Këá.'},
o={{{'øpÈtPÁFwKM'},function(a)a.traits.shell=nil;a.chronic=0;O(a,25)end},{{'ÀÓÈXVJöã $8'},function(a)if not ap(a,8)then return false end;a.traits.shell=nil;O(a,22);a.hasRec=true end}}}},
shore={t={'Ğ‘'},{x={'Ğ—tRCTN[FAX ÑÚEMGĞ‘ù×ÜViMfûõÁFzÙGĞ¢LIpIÖjFC^RCN[üGşuiBÄJBOÁqÌRğ.'},
o=aS,start=function(e,c)e.cid=aT(c,2)end,aim={'÷ÇIZÁqXOXÈ4R+S'},done=function(a,e)return aa.lease~=nil and aY(a,e,4)end},{x={'Ğ‘ù×*oÁRVáFïÿöWY:PÜeC{c} DMPBûĞ§TüGøCOyJ! Ğ•ÁrDZAÆzYqÿÔÒFw=Nèo.'},o={{{'ÀÈKXN'}},{{'øCL+M'},function(a)a.stress=R(a.stress+5,0,100)end}},aim={'ıÈEeB{c}'},done=function(a,e)return ah(e.cid)end},
{x={'ûĞ§Tü DM ÊFqH=GĞ¥o*+àN:PLÔIÁP  ZAKDÖ=ÏBRL]hAXåIRhDYVöGûõj QGÛ ÁWMü.'},
o={{{'õ :PÇIYöqXDM'},function(a)a.cash=a.cash+65;O(a,10)end},{{'şRL]fDYV ûĞ§Tü'},function(a,e)ao('Ğ‘Ğ¾Ñ†Ğ¼Ğ°Ğ½ Ğ ÑĞ±Ğ¾Ğ¹','Pockmarked Boatswain',d('é DYVhûĞ§Tü'),e.cid,72);ai(e.cid,25);a.cash=a.cash+20;O(a,20)end}}}},
will={t={'ìå@ñ'},{x={'úùWîJ ÑwAáFÉKÄÜYÓGĞ¢LIPdİáöFÓM&CANİöG÷å@iùğWïPjP T×WÁéW ^fûÛ ÿÁŞMCFY~<hSV|ÜÓK>ü.'},o=aS,start=function(e,c)e.cid=c end,aim={'ìOXÈj^f10R+SID'},done=function(a,e)return aY(a,e,10)end},
{x={'ıiùğhÁŞP*H~]GúùÍYUq&ÚEÉKTNGûúRCKäMGøEÌE éÆKñïİPejü.'},
o={{{'À'},function(a,e)e.n=1;O(a,6)end},{{'øpÈp'},function(a,e)e.n=2 end},{{'øCz~M'},function(a,e)e.n=3;a.stress=R(a.stress+10,0,100)end}},aim={'ÀHÖÿÁ@B[ù'},done=function(a,e)return b.elapsed-e.day>=60 end},
{x={'øXzW qäÁ ğGìÿ&CLpòBUIEuùGı^Ş~MÜerÍç&ùFBjİuñfûĞ¯PSÒŞ*H~]GĞ¢@LJ<|>WoGÀHDGĞ¯RCS =ü.'},
o={{{'õÇI$150qKM'},function(a)a.cash=a.cash+150;O(a,10)end},{{'úÈUAÆç&ù'},function(a,e)a7(e.cid,{care=3,left=1,total=0});Z.refresh();ai(e.cid,35);a.hasRec=true;O(a,22)end}}}},
canvas={t={'ş'},{x={'ÛRpòXö YDVq~ï ToGĞ•Á sJİ+Mi BYP $12FBLIViÇFwuBpMPÜeC{c}PÜá]hAáAL+RhjYTö.'},
o={{{'Ğ£ Á ÿÁ '}}},start=function(e,c)e.cid=aT(c,2,function(o)return o.class>=2 end)end,aim={'ıÈEeB{c}'},done=function(a,e)return ah(e.cid)end},{x={'Ğ¥íá]RCJBUAOGúÆ+àNÒAÿfsîëKNFÃEMS pV& ZAj ToFßB$30.'},o={{{'ÀpÈKN'},function(a,e)a.cash=a.cash+28;a.energy=B(5,a.energy-20);ai(e.cid,8);e.n=1 end},
{{'Ğ£ÖNhpVQ'},function(a,e)H.gainCraft(a,13,15);a.hasRec=true;e.n=2;O(a,8)end},{{'ÛËÖToã $30'},function(a,e)if not ap(a,30)then return false end;e.n=3;O(a,18)end}},
aim={'ÀHÖK~BAÉHÖğD'},done=function(a,e)return b.elapsed-e.day>=150 end},{x={'õO ToBzBjFK ÔHGÛ XA@ñFKXSAAKÙFwçCÉOÊNFeEAÑG÷YÎh*pJôSVí ÅN.'},o={{{'ÀHÈö'},function(a)a.cash=a.cash+120;ai(q.S(b.hero)or a.startCid,20);O(a,10)end},
{{'ÀVÌÖèÃ]hç&ù'},function(a)ai(q.S(b.hero)or a.startCid,35);O(a,28)end}}}},exile={t={'Ğ§ ù'},{x={'Ğ—B~ï DQöPrZAt~×qöÜO&ùGÀEÇ&ùjRßOpQ[Ş*zDÊGú ÊNFß&@LM Xå.'},o={{{'Ğ dpQ['}},{{'Ğ dpQ[W P ÏEU'},function(a)O(a,6)end}},start=function(e,c)e.cid=c end,
aim={'úOXÈ12R+SIÕRV@SPW'},done=function(a,e)return aY(a,e,12)end},{x={'ÀzD XæZ*HGûød*H[RQQFwÄ OTpGĞ¢ÚB^GĞRBNBäMRQQFKtRNGĞ¢ÚBá×NÌI=Vtü.'},o={{{'ÀpÈO'},function(a,e)e.n=1;ai(e.cid,25);a.traits.record=nil;H.gainCraft(a,15,8)end},
{{'À~pÈOT&'},function(a,e)e.n=2;a.traits.record=nil;a.cash=a.cash+25;a.mood=B(0,a.mood-25)end},{{'Ğœ'},function(a,e)e.n=3;a.stress=R(a.stress+8,0,100)end}},aim={'ÀHÖÌIÿÁr~'},done=function(a,e)return b.elapsed-e.day>=150 end},
{x={'õ*Ç&ùP*zAEzÄGş&BsåFÆhDMôGû÷MÌFâ€”ÜViM*zDGâ€” úQ[ÍçCÉ=GøEÄ*z~MGĞ¢ÔÍÕPdWË]ü.'},
o={{{'úDQ[fLIÑw^'},function(a,e)a.traits.foreign,a.traits.record=nil,nil;a.home=e.cid;ao('ĞŸÑ€Ğ¸ÑÑ‚Ğ°Ğ² Ğ“Ğ°Ğ½Ñ','Officer Hans',d('ONP Q'),e.cid,60);O(a,22)end},{{'ÀHÖ@^'},function(a)a.traits.record=nil;a.cash=a.cash+40;O(a,10)end}}}},
land={t={'Ğ—'},{x={'Ğ‘×*pJÍWÜL^f$140F=CKCÁWÒiVGşeBXMÒFwMJGı+ÜViZfûĞ—töRCäêöGøBhDÇü.'},
o=aS,start=function(e,c)e.home=c;e.cid=aT(c,1,function(o)return o.class>=2 end)end,aim={'÷&ÖY@E$70 (àíûĞ‘×ü)'},done=function()return b8()<=70 end},{x={'ÀzJôSVPôDWKGĞ§LÕrCKÁ@eFAu sQMWOG÷Ó+ADÇŞ siBAYQfÌADMCÄFDÇPó'},o={{{'ÀHÈKÓ B$60'},function(a,e)a.cash=a.cash+60;e.n=1;ai(e.home,-8)end},
{{'÷yOIÓ+hAiVQ[PÃ'},function(a,e)e.n=2;a.energy=B(5,a.energy-15);ai(e.home,20);a.cash=a.cash+25 end},{{'ú'},function(a,e)e.n=3;O(a,6)end}},aim={'ìåIYr]Dö'},done=function()return b8()<=0 end},
{x={'Ğ‘WÜL^PWæÙGõÌ]h tAÄSÒX CHÎhFwAA+GøBCDMWÓ+ğhJTfûĞèURM?ü'},
o={{{'Ğ£'},function(a,e)ao('Ğ¡Ğ°ÑˆĞºĞ° Ñ Ğ¼ĞµĞ¶Ğ¸','Sasha from next door',d(' '),e.home,60);H.gainCraft(a,8,10);O(a,22)end},{{'úåISIWÓ+'},function(a,e)a7(e.home,{econ=8,care=1,left=1,total=0});Z.refresh();ai(e.home,30);a.hasRec=true end}}}},
legacy={t={'Ğ˜ëñ'},{x={'õ ÿCDYBÁ áJÓITÍfğFOÁTFNOIİNËGøBLØhDO&ùCÊCq~ HUFJCDGÀæFNOIJFÚBÄ Á*HYMó'},
o={{{'ìpÈLÄ@U'},function(a)O(a,8)end},{{'Ğ£OINOIyO]'},function(a,e)e.n=1 end}},start=function(e,c)e.cid=c end,aim={'õDÈÆ]fXOXÈ10R+S'},done=function(a,e)return aY(a,e,10)end},
{x={'øBÙùCd á×VZ DzGûúßÙùGĞ˜r~TGĞ¯Pt HMSö@YU áJ[FÁWyJ[ XQüGú HN[P TÉAXMWR.'},
o={{{'õ '},function(a)a.cash=a.cash+22 end},{{'ÀäÖOîÈEä^'},function(a)O(a,16);a.hasRec=true end}},aim={'ÀHÖK~BØhö'},done=function(a,e)return b.elapsed-e.day>=150 end},
{x={'Ğ¢ÙíÆñAKSGĞœDLWOÊNFTCPÕÈÆV:*FÊCZAyGĞœÃBQMëÊ.'},
o={{{'ú '},function(a,e)ai(e.cid,12);O(a,25)end},{{'Ğ¢çEØÁ'},function(a)O(a,14);H.gainCraft(a,16,6)end},{{'úDÖDÅö'},function(a)O(a,18)end}}}},second={t={'õehO'},
{x={'õeBsåpIB]Gõ TÉ$11qOTGøOSIîJëäÿ&fûÀLÄh[ù NPÁüGĞ“zFİXiPWSFCÁôLÕ@e.'},
o={{{'şÔItqKApÈOX'}}},start=function(e,c)e.cid=c end,aim={'úOXÈ4R+S'},done=function(a,e)return aY(a,e,4)end},{x={'Ğ“zBzÁRöWEÁ^GûÀYMR+SöFKI$30GĞ¢ C=Fİ^èÉÿÁ üGúRCXMPÜàs.'},o={{{'õÇIÁéq$30'},function(a,e)a.cash=a.cash+30;e.n=1
if b.rollHero(100)<=40 then b.EduLaw.openCase(e.cid,d('Ğ¥OUCOUÚ'),60,21,3);b.err=d('Ğ§LÕ@B*zA y^Gø=UW.')end
end},{{'ú'},function(a)a.stress=R(a.stress+10,0,100)end},{{'ÀÈÏEWCÆOX'},function(a,e)local k=ao('Ğ“Ñ€Ğ¸ÑˆĞ° Ğ¡Ğ¸Ğ¿Ğ»Ñ‹Ğ¹','Hoarse Gregory',d('OXNôÃ]'),e.cid,70);k.role=d('OXNôÃ]');a.energy=B(5,a.energy-15);e.n=2 end}},
aim={'øOI26R+SIÃ]ED'},done=function(a)return(a.weeksExp or 0)>=26 end},{x={'õŞOCjPòVöÍGõRhFtÌEADGĞ“OÑ„ EHCçCNGĞ§oV&@CÉKÜYV:@RÏEÑwyÎPi&.'},o={{{'÷æÖqÄAÆÙù'},function(a,e)a.traits.record=nil;O(a,e.n==2 and 30 or 20);a.hasRec=true end}}}},
house={t={'ı^@ØöH]hÁğ'},{x={'Ğ¢ÁËPRCSAAOGúÆáZBj@^fåBäpàF JCODÁÍLÁsFÓ+ADÇ DğFETh u@áM.'},
o=aS,start=function(e,c)e.home=c;e.cid=c end,aim={'ÀoÖ^@E4/10 (ĞœÃEâ†’ Ğ–ZÁ)'},done=function(a,e)local t=cQ(e.home);return not t or t.cond>=4 end},{x={'À~rVùRdIÃí*pjGĞ¢Áíö ILpJdIİt-FKp×Î ~]hØGĞÊ@Á B& $35GøBuñ ÃIyOÎhÌ.'},o={{{'ÀHÈp'},function(a)a.cash=a.cash+35 end},
{{'øpÈEÌ'},function(a,e)e.n=1;O(a,8)end}},aim={'ıVÃA^@E8/10'},done=function(a,e)local t=cQ(e.home);return not t or t.cond>=8 end},{x={'ı^ DM*FéÆNÇ[GøBåùCDzP@e^*JwLM P ÅTGúÜViMFwKJëe NFAäMrNI JCÇIoÔ.'},o={{{'ÀáÖ&'},function(a,e)O(a,25);if e.n==1 then ao('Ğ“Ğ¾ÑĞ¿Ğ¾Ğ´Ğ¸Ğ½ Ğ.','Mr N.',d('ÅPhÁğ'),e.home,75);a.cash=a.cash+60 else ao('Ğ“Ğ¾ÑĞ¿Ğ¾Ğ´Ğ¸Ğ½ Ğ.','Mr N.',d('ÅPhÁğ'),e.home,45)end end}}}},
stranger={t={'Ğ§ '},{x={'Û*LAO&ùW ~&Ş^GĞ—ÌI=CeÊö[q=CYQGĞ¥í]AspJBÊCW FAKOÇIÁRCQZEV.'},
o=aS,start=function(e,c)e.cid=c end,aim={'÷ÇIZÁq=AOX'},done=function(a)return aa.lease~=nil and b.Jobs and b.Jobs.current~=nil end},{x={'øBåCÄŞòHïö GĞ–UÿoB Á^WMNèSIAÉæNWÓMQfÅAHQGÛÍAöè[ùRs.'},o={{{'úÈ$10qKîQFC]Ï'},function(a,e)if not ap(a,10)then return false end;ao('ĞœĞ°Ñ€Ğ¸Ñ Ñ Ñ€Ñ‹Ğ½ĞºĞ°','Maria from the market',d(''),e.cid,66);O(a,12)end},
{{'ÀîÈe'},function(a,e)ao('ĞœĞ°Ñ€Ğ¸Ñ Ñ Ñ€Ñ‹Ğ½ĞºĞ°','Maria from the market',d(''),e.cid,35)end},{{'À '},function(a)a.mood=B(0,a.mood-10)end}},aim={'úOXÈ26R+S'},done=function(a)return(a.weeksExp or 0)>=26 end},
{x={'Ğ§oV&*HÁP Ñ„jZöPFÕ ğFAäï*dKGĞ—BñöWÓ+íäZFXihdFÉjN ùUGÛ XNZAAçEK^rÙFwXNZAÉ.'},
o={{{'ú'},function(a)a.traits.foreign=nil;O(a,25)end}}}},sibling={t={'÷'},{x={'õd OSAEOÎİiOFÚBjÍEtGúRÁ áJdIKVoBXåAèS&ùGÀzöğh OM[PÜeC{c}.'},o=aS,start=function(e,c)e.cid=aT(c,2);e.cid2=aT(e.cid,3)end,aim={'ıÈEÊf{c}'},done=function(a,e)return ah(e.cid)end},
{x={'ĞÊz TNÜYV:PêÈÉKæUGøBDYCRÏEáhhADíS@EKYT.'},o={{{'ı $10'},function(a,e)if not ap(a,10)then return false end;e.cid=e.cid2 end},
{{'Ğ yOIt@SBBU'},function(a,e)a.energy=B(5,a.energy-35);H.gainCraft(a,11,4);e.cid=e.cid2 end},{{'Ğ dîÈEXåË'},function(a,e)e.cid=e.cid2
if(a.stats[5]or 5)<6 then a.stress=R(a.stress+12,0,100);b.err=d('úèYJ@YGÀX^PÁ CXå TÑ„.')end
end}},aim={'ĞÌ Ãfe {c}'},done=function(a,e)return ah(e.cid)end},{x={'ıñIXåBUÿoBPAHGÛèYBKîòXåËGúÆBİ^QFYEtSBÿTAAÄÌBiörVoèS&ù.'},o={{{'úDQ[ ^WR'},function(a,e)ao('Ğ¡ĞµÑÑ‚Ñ€Ğ° ĞĞ¸Ğ½Ğ°','Sister Nina',d('ÊBÃO'),e.cid,90);O(a,35)
a.noKin=nil;a.home=e.cid;aa.syncHousing()b.err=d('Ğ£WÃå ÃI^QBPdfZÁP Ñ^ÜeCLIÌQ]ó')end},{{'ÀpÈÅ@Å'},function(a,e)ao('Ğ¡ĞµÑÑ‚Ñ€Ğ° ĞĞ¸Ğ½Ğ°','Sister Nina',d('ÊBÃO'),e.cid,85);O(a,25);a.cash=a.cash+25 end}}}},
}local function cB(z)local e=u.s or{}local o=q.Cities()[e.cid or 0]return(G(z):gsub('{c}',o and q.title(o)or'?'):gsub('{n}',tostring(e.n or'')):gsub('<([^<>|]*)|([^<>|]*)>',b.person and b.person.sex==2 and'%2'or'%1'))end
function u.def()return u.s and bz[u.s.id]end
function u.chapter()local S=u.def();return S and S[u.s.ch]end
function u.whyTown(c,am)local C=''for w,x in ipairs(u.mods)do
if x.cid==c and(x[am]or 0)~=0 then
C=C..(x[am]<0 and d(' Ğ“e ÿÁRCOZ[ XÍ+.')or d(' À^ÚEAFwSòÄ.'))
end
end
for w,A in ipairs(M.here(c))do
if(aq[A.k][am]or 0)~=0 then C=C..' '..G(aq[A.k].t)..'.'end
end
return C
end
function u.start(ad,c)if not bz[ad]then u.s=nil;return end
u.s={id=ad,ch=1,day=b.elapsed or 0,wk=0,pend=true}
if bz[ad][1].start then bz[ad][1].start(u.s,c)end
u.pending=true
end
function u.check()local e,a=u.s,b.person
if b.jailed and b.jailed()then return false end
if not e or e.ended or e.off or e.pend or not a or not a.alive then return false end
local k=u.chapter()
if not k or not k.done or not k.done(a,e)then return false end
e.ch=e.ch+1;e.pend=true;u.pending=true
b.dirty=true
return true
end
function u.choose(f)local e,a,k=u.s,b.person,u.chapter()if not e or not e.pend or not k then u.pending=false;return end
local i=k.o[f]
return j.tx(function()if i[2]and i[2](a,e)==false then return false end
e.pend=false;u.pending=false
e.day,e.wk=b.elapsed or 0,a.weeksExp or 0
b.log(G(u.def().t),G(i[1])..'.')if not k.done then
e.ended=true
b.log(G(u.def().t),d('Ğ˜Di suU.'))
end
return true
end)end
function u.aimText()local e,k=u.s,u.chapter()if not e or not k then return nil end
if e.ended then return d('Ğ˜Di suU.')end
if e.pend then return d('Ğ–ÁPÏEU')end
return cB(k.aim)
end
local function eN()local h=0;for w,k in ipairs(ar.contacts)do if(k.trust or 0)>=55 then h=h+1 end end;return h end
local bY={{{'÷ '},{' etWá&F8/10'},function()local J=0;for w,D in ipairs(aa.allProps())do J=B(J,D[2].cond)end;return J,8 end},
{{'$2000  '},{''},function(a)return B(0,a.cash),2000 end},{{'ı^Ş&ñMN'},{'yOV&C4  4'},function(a)return a.edu or 1,4 end},{{'ĞœDLWØÏES'},{'öCtÌE75/100'},function(a)local J=0;for w,z in pairs(a.crafts or{})do J=B(J,z)end;return J,75 end},
{{'ĞœÑÜeê'},{'K+ÖÆÄO'},function()return b.Politics and b.Politics.mayorCid>0 and 1 or 0,1 end},{{'ÀÇLEÅ'},{'VLCX 55'},function()return eN(),5 end},
{{'Ğ£ '},{'KÈ 12rSU'},function()return#ar.visitedCityIds(),12 end},{{'Ğ—'},{'ØÁ@SEÒt ùj'},function()local J=0;for w,p in ipairs(b.Biz and b.Biz.firms or{})do if not p.illegal then J=B(J,p.level or 1)end end;return J,3 end},
{{'Ğ—YXCÅğ'},{'10ÒÅÎ@SëAÕ'},function()return b.Hands and b.Hands.three or 0,10 end},{{'Ğ¢[Be'},{'5000İP qÄÕê'},function()return b.Runs and b.Runs.km or 0,5000 end},
}u.GOALS=bY
function u.goalTitle()local Y=bY[u.goal];return Y and G(Y[1])or nil end
function u.goalProgress(g)local Y=bY[g or u.goal];if not Y then return 0,1 end;return Y[3](b.person)end
local function ek(a,T)if u.goal==0 or u.goalDone then return end
local v,J=u.goalProgress()if v>=J then
u.goalDone=true
O(a,25)local aO=d('Ğ¦SIAáÔf')..u.goalTitle()..'!'b.log(d('Ğ¦'),aO)if T then T.stopReason=aO end
end
end
function u.epitaphLine()
local C={}if u.goal>0 then C[#C+1]=d('Ğ¦ û')..u.goalTitle()..(u.goalDone and d('ü@áÔ')or d('ü áJdI'))end
if u.s and u.s.ended then C[#C+1]=d(' û')..G(u.def().t)..d('ü@æMBEuù')end
return#C>0 and(table.concat(C,', ')..'.')or nil
end
local function dx(c)local _=b.Jobs and b.Jobs.current;return _ and _.cid==c and _ or nil end
local function bt(c,h)for w,k in ipairs(ar.contacts)do if k.cid==c then k.trust=R((k.trust or 20)+h,0,100)end end end
local da={{'À'}}aq={epidemic={weeks=5,care=-2,econ=-4,ill=25,t={'Ğ­'},x={'õÜeC{c}ÍYö ùSA^jGĞ‘ç&ùBLKUFÆñ àØP[ jğGĞ“ViÇFÑwÆ[ù.'},
e={'Ğ p sYNI=]EÄGÀ^ÚöWáFurİåhADhe.'},o={{{'Ğ‘L[fsDpITD^ ($6)'},function(a)if not ap(a,6)then return false end;a.meds=(a.meds or 0)+1 end},
{{'À^ÚÈÍç&ùC(25WZ)'},function(a,A)if a.energy<30 then b.err=d('øCQNWZ.');return false end;a.energy=a.energy-25;H.gainCraft(a,12,6);bt(A.cid,8);ai(A.cid,10);if b.rollHero(100)<=30 then a.illness=B(a.illness or 0,1)end end},
{{'Ğ–ÖT Z'}}}},harvest={weeks=8,land=true,food=1,t={'ø'},x={'õ DOÉHGĞ¥@eNW TÍsÎ@ÁF@L ÔWX.'},
e={'Ğ•BÆ$1P@UIeFäP àTPriBOBeó'},o={{{'ìDpf3*íB$6'},function(a)if not ap(a,6)then return false end;a.rations=(a.rations or 0)+3 end},{{'ÀLNLN'}}}},
strike={weeks=2,econ=-8,job=true,t={'ìDVT'},x={'Ğ CeB{c}PAÆÿGĞ¢ö*zğGõAÓù DÇŞPeqXÇFËBKÁCÄ.'},
e={'Ûi sKÇqÓ+FAo.'},o={{{'Ğ‘DVÈÃC(+SÍÕ@UÏ)'},function(a,A)local _=dx(A.cid);bt(A.cid,10)if _ then _.shiftsDone=0;if b.rollHero(100)<=60 and(_.raises or 0)<3 then _.basePay=(_.basePay or _.weeklyPay)+3;_.raises=(_.raises or 0)+1;_.weeklyPay=b.Jobs.effectivePay(a,_.basePay,_.craftId);b.err=d('Ğ¥ : +$3  ö.')else b.err=d('Ğ¥oRCDZ.')end end
end},{{'Ğ    (+$8)'},function(a,A)a.cash=a.cash+8;a.energy=B(0,a.energy-15);bt(A.cid,-12)end},{{'÷îQ[ÍçÎ'},function(a)a.stress=R((a.stress or 0)+6,0,100)end}}},building={weeks=10,econ=14,t={'Ğ‘ç DHT'},
x={'õÜeC{c}RòDHMfÔ SFÕÔİFñVÿ spÊNPr.'},e={'õThçFQÇ ó'},
o={{{'À    (+$9, 25 )'},function(a)if a.energy<30 then b.err=d('øCQNWZ.');return false end;a.energy=a.energy-25;a.cash=a.cash+9;H.gainCraft(a,4,3)end},{{'Ğ£'}}}},
fair={weeks=1,econ=4,biz=1.3,price=0.85,t={'Ğ¯'},x={'õÜe {c}*zJBTGşÅSF+VhsFiVùİzQRL.'},
e={'ø+SöÒVå@FBØÁ@SEäêÁÍçó'},o={{{'ÀÚÇIX@A($4)'},function(a,A)if not ap(a,4)then return false end;O(a,18);bt(A.cid,3)end},
{{'õ    (+$7, 18 )'},function(a)if a.energy<22 then b.err=d('øCQNWZ.');return false end;a.energy=a.energy-18;a.cash=a.cash+7;H.gainCraft(a,9,3)end},{{'À '}}}},
flood={weeks=6,clean=-3,econ=-6,t={'À'},x={'õ~BKdIB]GõR&İÊJÜeB{c}*àÊö àAAsi.'},e={'õ~B=FYNIÔôÿó'},
o={{{'øÓÖA*Ì^ (22WZ)'},function(a,A)if a.energy<26 then b.err=d('øCQNWZ.');return false end;a.energy=a.energy-22;bt(A.cid,8);ai(A.cid,12);A.left=B(1,A.left-3)end},{{'÷dÈØAÿ'}}}},
crisis={weeks=20,land=true,econ=-14,t={'ş'},x={'Ğ‘×AsåAñAÆUFK^ë+SöGĞ“N*ÔÍ~HFßÍÒÅBDÇ L+.'},
e={'ÀEhDOÉUCÊThA&CJV×FzLßÆÇI[ù.'},o={da}},boom={weeks=16,land=true,econ=10,t={'Ğ¥eCtU'},x={'ì~rZAsîë~PLÁGıCiÎ*z=öfDJEÏó'},
e={'ÀEDOÉçCOXqÄCJV×ó'},o={da}},war={weeks=44,land=true,econ=-8,food=1,t={'õ'},x={'Ğ£H  äeëÿAeB{c}PÃEAsViZ HÎhYÓGĞ“O&ù*LAÆONGúL+ABçöPDHZpIOFt u@ÚViZ.'},
e={'Ğ•BeFOXèUGĞœoqUÿo*zÊöGşwK+MFD×N ßLÕè]E[ù.'},o={{{'Ğ–ÈKÃğ'},function(a)if H.age(a)<=50 and not(b.Politics and b.Politics.mayorCid>0)then b.Scene.push('draft',{})end end},
{{'Ğ£AyHçùt'},function(a)if H.age(a)>50 then b.err=d('õjWîJfû÷dFXùGĞ‘ÕPdü.')else b.Scene.push('draft',{})end end},{{'÷yOIKAÆÑ„H ($5)'},function(a,A)if not ap(a,5)then return false end;bt(A.cid,6);ai(A.cid,6)end}}},
}M.KINDS=aq
local function a8(A,c)if A.cid==c then return true end
local o=q.Cities()[c or 0]return A.co~=nil and o~=nil and o.country==A.co
end
local function dO(c,am,an)local y=an or 0
for w,A in ipairs(M.list)do
local f=aq[A.k]
if f and f[am]and a8(A,c)then y=y+f[am]end
end
return y
end
function M.illnessRisk(c)return c and dO(c,'ill')or 0 end
function M.foodExtra()local c=q.S(b.hero);return c and N(2,dO(c,'food'))or 0 end
function M.priceMult(o,eT)
local x=1
for w,A in ipairs(M.list)do
if a8(A,o.id or 0)then
local f=aq[A.k]if f.price then x=x*f.price end
if f.food and eT==1 then x=x*1.5 end
end
end
return x
end
function M.bizMult(p)local x=1
for w,A in ipairs(M.list)do if aq[A.k].biz and a8(A,p.cid)then x=x*aq[A.k].biz end end
return x
end
function M.here(c)local C={}for w,A in ipairs(M.list)do if a8(A,c)then C[#C+1]=A end end
return C
end
function M.title(A)return G(aq[A.k].t)end
function M.effect(A)return G(aq[A.k].e)end
local function el(o,S)
local c,bn=o.id or 0,0
local v={care=0,clean=0,safe=0}for w,x in ipairs(u.mods)do
if x.cid==c then
local f=(x.total or 0)==0 and 1 or B(0,x.left)/x.total
for y in pairs(v)do v[y]=v[y]+(x[y]or 0)*f end
bn=bn+(x.econ or 0)*f
end
end
for w,A in ipairs(M.list)do
if a8(A,c)then
local f=aq[A.k]for y in pairs(v)do v[y]=v[y]+(f[y]or 0)end
bn=bn+(f.econ or 0)end
end
for y,z in pairs(v)do if z~=0 then S[y]=R(ab((S[y]or 5)+z),1,10)end end
o.econMod=bn~=0 and ab(bn)or nil
end
function M.spawn(aC,c)
local f=aq[aC]local o=q.Cities()[c]local A={k=aC,cid=not f.land and c or nil,co=f.land and o.country or nil,left=f.weeks}M.list[#M.list+1]=A
if aC=='war'and b.Past then b.Past.warStart(A)end
local e4=not(b.jailed and b.jailed())and(q.S(b.hero)==c or(f.land and q.C(b.hero)==o.country))
local bi=f.land and q.title(q.Countries()[o.country])or q.title(o)b.log(d('÷'),G(f.t)..' Â· '..bi..'.')M.news=G(f.t)..': '..bi
if e4 then M.pending=A;A.seen=c end
Z.refresh()return A
end
local function fi()
local c=q.S(b.hero)local b4=q.Cities()if not c or b4[c].ghost or b.rollHero(100)<=30 then
for w=1,12 do local y=b.rollHero(#b4);if not b4[y].ghost then c=y;break end end
end
if not c then return end
local o=b4[c]local aE={'epidemic','building','fair','fair','harvest'}
if dx(c)and o.class>=2 then aE[#aE+1]='strike'end
local dS=false
for S=1,6 do local dH=q.near(o.cells[1],S);if dH and q.W(dH)~=nil then dS=true end end
if dS then aE[#aE+1]='flood'end
if b.Past and b.Scene.dice(9)==1 and not b.Past.recentWar(o.country,12)then aE={'war'}end
if#aE>1 and b.rollHero(4)==1 then aE[#aE+1]='crisis';aE[#aE+1]='boom'end
for w=1,4 do
local aC=aE[b.rollHero(#aE)]local dh=aC==M.last
for w,A in ipairs(M.list)do if a8(A,c)and(A.k==aC or(aq[aC].land and aq[A.k].land))then dh=true end end
if not dh then M.last=aC;M.spawn(aC,c);return end
end
end
local function c5(a,T)local b3=false
for g=#M.list,1,-1 do
local A=M.list[g]A.left=A.left-1
if A.left<=0 then
table.remove(M.list,g);b3=true
if A.k=='war'and b.Past then b.Past.warEnd(A)end
if a8(A,q.S(b.hero))then b.log(d('÷'),G(aq[A.k].t)..d(':PÁrs.'))end
end
end
for g=#u.mods,1,-1 do
local x=u.mods[g]if(x.total or 0)>0 then
x.left=x.left-1
if x.left%8==0 then b3=true end
if x.left<=0 then table.remove(u.mods,g);b3=true end
end
end
if b3 then Z.refresh()end
if a.alive and(b.elapsed or 0)>=M.next and not M.pending and not b.noEvents then
M.next=(b.elapsed or 0)+18+b.rollHero(24)fi()if M.pending and T then T.stopReason=G(aq[M.pending.k].t)..'.'end
end
ek(a,T)end
function u.pickTown(aB)local i=a6[b.originPick or 1]if not i then return nil end
if i.native and not i.pick then return aB[b.rollHero(#aB)],true end
if i.foreign then
local bD=b.person and b.person.home
for w=1,20 do
local k=aB[b.rollHero(#aB)]
if not bD or q.Cities()[k].country~=(q.Cities()[bD]or{}).country then return k,false end
end
end
return i.pick and i.pick(aB)or nil,i.native
end
function u.begin(a,c)local i=a6[b.originPick or 1]or a6[1]u.origin=b.originPick or 1
if i.foreign and a.home==c then
for ad,o in ipairs(q.Cities())do if not o.ghost and o.country~=q.Cities()[c].country then a.home=ad;break end end
end
if b.Past then b.Past.compose(a,c,i.id)end
if i.go then i.go(a,c)end
if b.Past and b.Past.noDad(i.id)then a.noDad=true end
aa.syncHousing()if#u.mods>0 then Z.refresh()end
local az=H.age(a)local fl=({plain=1,lame=1,face=1,deaf=1,lungs=1,debt=1})[i.id]and a.startCid==a.home
if fl then b.Jobs.begin(a,c,(az<20 and 45 or az<25 and 70 or az<62 and 90 or 45)-(i.id~='plain'and 25 or 0))end
if not b.noStory then u.start(i.story,c)end
end
local function ey(...)return(j.F[4013]or j.cold(4013,function()return j,d,a6,G,b end))(...)end
local function eD(...)return(j.F[4014]or j.cold(4014,function()return d,u,G,b,q,cB end))(...)end
local function ev(...)return(j.F[4015]or j.cold(4015,function()return d,u,G,b,q,ah,R,cB,P,N end))(...)end
local function ew()b.header(d('Ğ¦ '),d('Ğ•ÁPKÇëK+hDO&ù'))for g,Y in ipairs(bY)do
local L=70+(g-1)*61
local v,J=u.goalProgress(g)b.card(8,L,464,57,function()u.goal,u.goalDone=g,false;b.dirty=true;b.screen='fate'end)
if u.goal==g then b.box(11,L+3,458,51)end
b.bold(20,L+7,G(Y[1]),320,20)b.text(20,L+32,G(Y[2]),320,17)b.text(346,L+18,b.num(P(v))..' / '..b.num(J),118,18,true)end
b.bottom(b.go('fate'))end
local function eJ()local A=M.pending
if not A then b.screen=q.S(b.hero)and'place'or'map';return end
local f=aq[A.k]local c=A.cid or A.seen or q.S(b.hero)or 1
local o=q.Cities()[c]b.header(G(f.t),A.co and q.title(q.Countries()[A.co])or q.title(o))local L=b.wrap((G(f.x):gsub('{c}',q.title(o))),92,444,30)+14
b.line(14,L,466,L)L=b.wrap(G(f.e),L+12,444,26)+20
for g,i in ipairs(f.o)do
b.btn(8,L,464,68,G(i[1]),function()local er=j.tx(function()if i[2]and i[2](b.person,{cid=c,left=A.left})==false then return false end
M.pending=nil
if b.Habit then b.Habit.world(A.k,g)end
return true
end)if er then
local W=b.Week and b.Week.lastReport
b.screen=W and not W.seen and'week_report'or(q.S(b.hero)and'place'or'map')end
end)L=L+78
end
end
local function aw()u.s,u.pending,u.goal,u.goalDone,u.mods,u.origin=nil,false,0,false,{},1
M.list,M.pending,M.next,M.news,M.last={},nil,25,nil,nil
end
j.reg('story',{pickTown=u.pickTown,begin=u.begin,city_mod=el,day_step=function(a)if a and a.traits and a.traits.shell then a.stress=R((a.stress or 0)+2,0,100)end
u.check()end,week_end=c5,reset=aw,extra=function()return{o=u.origin,s=u.s,g=u.goal,gd=u.goalDone,m=u.mods,e=M.list,n=M.next,w=M.news,l=M.last,p=M.pending and M.pending.k,ps=M.pending and M.pending.seen}
end,setExtra=function(y)aw()u.origin,u.s,u.goal,u.goalDone=y.o or 1,y.s,y.g or 0,y.gd or false
u.mods,M.list,M.next,M.news,M.last=y.m or{},y.e or{},y.n or(b.elapsed or 0)+25,y.w,y.l
if not a6[u.origin]then u.origin=1 end
if u.s and not bz[u.s.id]then u.s=nil end
for g=#M.list,1,-1 do if not aq[M.list[g].k]then table.remove(M.list,g)end end
for w,A in ipairs(M.list)do if A.k==y.p then M.pending=A;A.seen=y.ps end end
u.pending=(u.s and u.s.pend and not u.s.off)or false
end,deal_cards=function(as)local e=u.s
if e and not e.ended and not e.off then
as[#as+1]={G(u.def().t)..': '..u.aimText(),function()b.screen=e.pend and'story'or'fate'end}end
if u.goal>0 then
local v,J=u.goalProgress()as[#as+1]={d('Ğ¦: ')..u.goalTitle()..' Â· '..(u.goalDone and d('')or(b.num(P(v))..' / '..b.num(J))),b.go('fate')}
else
as[#as+1]={d('Ğ¦SIAÉÄO='),b.go('goals')}end
for w,A in ipairs(M.here(q.S(b.hero)or 0))do
as[#as+1]={G(aq[A.k].t)..d(': ÿÁ ')..A.left..d(' .'),function()b.err=G(aq[A.k].e)end}
end
end,screens={origin=ey,story=eD,fate=ev,goals=ew,world_event=eJ},})
end
do
local b=j.V
local P,N,B,ab,R=j.math.fl,j.math.min,j.math.max,j.math.round,j.math.clamp
local d,ay=b.L,b.roll
local q,Z,ar,H=b.World,b.Civic,b.Know,b.Hero
local K={issues={},view=nil,mon=0,plan=nil,gap=3,recent={},rng=1}
local dW=6
local function X(h)K.rng=(K.rng*16807+11)%100003
return 1+P(K.rng/7)%h
end
local function G(z)return z and d(z[1],z[2])or''end
local function dE(ep)local w,x,L=b.future(ep or 0);return L*12+x end
local dZ={{''},{'Ñ„'},{''},{''},{''},{'ö'},{'ö'},{''},{''},{''},{''},{''}}
local function dD(h)return G(dZ[(h-1)%12+1])..' '..P((h-1)/12)end
local db={{'Ğ£U&PÃ&'},{'Ğ“YÓİO'},{'÷y~]CV'},{'ø '},{'ıeÎhÙDé'},{'ÀOÄWÓ+'}}
local function e8()return G(db[ay((q.C(b.hero)or 1)*13,5,#db)])end
local ec={{{'{l}q{k}WKÇ EO&ù'},{'ş^p {n}@hLN ÅhjGĞ£ ThDeÎWØhÅhAØA.'}},
{{'À~p×@ÚVi EiV'},{'{l}q{k}W&ZAKoëLßAØGĞœ&DåròÅAALÔòKÑ„S.'}},
{{'ĞœáŞÜeB{a} Xå'},{'÷HZA{n} NFU ÕòÊ:P*LÄhORæ&ù îJpI.'}},{{'ø~UCÆö'},{'{k}:P~BàFß{n}@LUIáJpIÕèS&ùG÷yOö ~qK.'}},
{{'Ğ­+ùPLïd'},{'Ğ£ÁÎCÜeB{a} pò&hOFB=A{n}İY~ùq~]EXS&T.'}},{{'ÀLSÁôLÕÜi'},{'Ğ›ÁùBKdIÜeC{a}qSBÜeC{b}GĞ“ViMFñPÁrÿN[P àu.'},1910,1960},
{{'Ğ EEEéOo'},{'{l}fLIK~Ş=öWOFBÉLÕR+SöG÷zAÉñÇRA^RAÅ^.'},1922,1950},
{{'Ğ¢SiP T^İ'},{'{l}:ëLÄhKîPÜeC{a}*zAEØADFKTAAT.'},1950,1970},{{'÷Ô&RÜYV'},{'Ğ¯ËöÒËPSA=ÜejA{a}q{b}GĞDH^*HMÍçCÉuÖtRö.'},1957,1985},
{{'ĞœoWMöÍDCö'},{'õİuiCeB{a}rDZA^öLGĞ‘JL yÚJ ÏFßçEEy+.'},1965,1999},
{{'ĞœP ~]WN'},{'{l}röN Yİ oLNGÀLÄ*p^ŞUAKäZAXUÖHğ.'},1995,2100},
{{'Ğ£HhÕ iV'},{'{k}WyON GĞ“ViÇ û]J]üFBXİÃ ÑwÄrJ.'}},{{'øUEDHC]'},{'Ğ£ÍLÏBKA~ËFXeh{n}PVGøBÉJ jéÍÕİö.'}},
{{'Ğ‘Uù ÔôLÕ {a}'},{'{k}:ëñCÌK]GĞ–MSAXåAYrRÏqÊÇW*EL+.'}},{{'Ğ›TDEäñU'},{'õOAeB{a} Q TSIØCDGĞTAä[RCËÈÁWO.'}},
{{'Àæëàê'},{'Ğ“e {b}:WiSE{n} jHW LDöGĞ›öPSFDePÌİXBAT.'}},{{'Ğ—'},{'{l}:ë{n}èoÔ DJEt]GÀNAeB{a}*HSAÊqySp.'}},
{{'øV SÕ=@e'},{'Ğ˜ULÒÔ Ù&öP DeïÜeB{b}Gúÿö B{n} NFOCö[.'},1900,1975},}local d9={{{'Ğœ&DŞÁP XDË'},{'{l}:*z]RòeGĞ—eÄhÅùè&DBSB[*ÿ.'}},
{{'ÀjUWKZ@EÔO'},{'úòJÚëé=GÀoA{n}rOØFBj surLÙ.'}},{{'ĞœÑÜeB{a} yÿN Ñ„u×'},{'{m} yÿN ÏE{n}-h~rGĞ¢ÅŞCzÕÙF~ríN.'}},
{{'ÀHñí O'},{'Ğ“e {a}:P îÉÉQN@UÏq{n} DG{m}ÜViMFwDRÔ[.'}},{{'Ğ¨YrQ@U'},{'{l}:ë&AÄSZAHCçGĞ£MS*H[ ÿÁqS.'}},
{{'÷K EÎ ùU'},{'úAXÇÒÁö ùUFÅCy~ïöGÀTAeB{a} XÇPQ[.'}},{{'ÛiÍÕRæ×]D'},{'Ğ“e {b}fK+ZÒXFwoZ@eG÷L& yÿJôoÖÁ@çó'}},
{{'Ğ–UÿoPWVN'},{'Ğ“e {a}:PLÄC{n}WVN&ùGøBL^ Cd+&A=AähöNÍ&.'},1900,1965},
{{'øV Ñ„iBKÙù'},{'{l}:*VùPØCçGĞ–ÙAeB{b}@VçÎfDJEßJT.'}},{{'÷éOÿöôoV&V'},{'ı ÑÚE×İ^MN  {n} XSVGúSŞCä[rÿ&V.'}},
{{'ìu Eo'},{'Ğ“e {a}fKC[ALBS*NGĞ¥i NÅN ÁK^.'}},{{'÷Ó+AyUpIKj'},{'{l}q{k}WVBOVzÊöGÀÓŞCò{n}*P ğFÁRÎ.'}},
{{'Ğ‘ - '},{'Ğ“e {b}fùUrAØGøH*zÁè[P OFùUPLïÙ.'}},{{'ÀjÇ&ÍÕ U'},{'Ğ“e {a}rDZÍHVÚE&TGĞ§huFMİ^pôLÕ {n}è[ù.'}},
}local bw={{{'şÁ O DHD'},{'ıLrÜe^ {a}fÁRJÍçCYÓVFt yBL&TGĞ–JyríN.'}},{{'Ğ§dëÉÔRs'},{'Ğ“e {a}rY~Së{n}ôdVGĞœDLÒN*Q BT.'}},
{{'Ğ Bİçù^'},{'Ğ RÁP ÿCyÅJ]CçùGĞ–UBJBØÁFåË*+DM OVi.'}},{{'ÀzO îJ[ Det'},{'Ğ“e {b}fS Ñ„BJBäæ {n}R+SG÷eèÁq~ZP*HDó'}},
{{'Ğ¢BçCSÏ'},{'õÕAÆËPÜe {a}FÉVÕÙ:PRhKSZpI.'}},{{'ı^*L+oA]ö'},{'Ğ“e {b}foŞïë~]hÙùFäï[ëÅG÷Ó+AYQqö[.'}},
{{'À@JrTs&'},{'÷ÜeB{a}PJ*ùGúÆ=JBØOFöq{n}RZÎWV.'}},{{'÷j@o=WÊ'},{'Ğ“A{n}@GĞ–U ÜeB{b}rMÒçELÄ.'}},
{{'úA=rt'},{'ÀDPS {n} ÚFXiCDAÆÃGĞ¢OBj*zÇFVù sÄ.'}},{{'ÀpEEe N'},{'Ğ“e {a}fKJuPÅZ*z=&C öGĞÌQ*HM*L+ÈXNfûıü.'}},
{{'Ğ£òåù'},{'Ğ“e {b}foPS ÔH BNhAJGĞ˜ÿÔİåùEEÁ DU.'}},{{'şXrN JV×'},{'ĞœS&ùBeB{a} spJBXB QGĞ—B[ù {n}@öoèhAA~]EKê&.'}},
{{'÷K Ej^ DH MS'},{'ıØCDzVÜeB{b}*zöWCE~PR+SöG÷d y BDEÊùQ.'}},{{'ı  '},{'Ğ¨Á {n}èoÔGÀHÑ„Ìi yÑŠZPÁPNHFTIyJ PÍ×Ë.'}},
{{'÷ÑŠSWKëK'},{'Ğ–MSIeB{a}WOZ[ B{n}ôdVGõeWK XêÁ@H.'}},{{'Ğ“ViÿhY~ù'},{'şY~ù XJëØä {n}@FKíRÏEÉÄïAJíP+H.'}},
{{'õiPLïİSÁ'},{'õ spCTs]fû÷ßDJFj ~AYüGĞ¥oÒHÔ.'}},{{'Ğ¥Y~Z&ëJu'},{'Ğ“e {b}fYA=ZpIÏEXåQGÀHJE{n}İXN.'},1955,2100},
{{'Ğ“ef[ù*LtU'},{'Ğ—ÁWVNöRCKÖRJD^FÉOI@YqÃI.'}},{{'Ğ“efMCá'},{'õæÆeFØæÎ@UGĞ•AÉzÁRAwAÅFæMÌIOó'}},
}local cp={ec,{},d9,bw}local bV={{{'øÎ ÅAOÅÖÑ„uWèGÀQBO.'},{'À^f2ôF14WZF$5'},120,14,{cash=5}},{{'ÀHJBåWyTGúÊN[ëYdGø+tROê.'},{'Ğ˜Qf3ôF10WZ'},180,10,{cash=4,stress=-4},{'÷yíjBdRàGĞ¥íàJBAVJBU.'},{'÷yËRC=ÙFQEyAÌIe.'}},
{{'Ğ£MSIÆUAÿNF^ OîÈE&ËGıHFôt.'},{'ÀÓQf2ôF6WZ'},120,6,{craft={6,4},satiety=4}},{{'újÒÁö + BSğhtuG÷ÅTFLÄhÑ.'},{'øÅMf2ôF12WZ'},120,12,{satiety=25,trust=2}},
{{'Ğ›öMSğhQ ÿN@LØGĞ YIÕWV.'},{'÷OILØf3ôF8WZ'},180,8,{stress=-14,trust=3}},{{'Ğ +ùAïUôSV*LpÈpé ZùVGÀLPU.'},{'ÀLpQf3ôF8WZF$4'},180,8,{cash=4,craft={15,3}}},
{{'ÀHêöô-~ XPÍYÕGÀAÉÔ=.'},{'şÖB$2'},30,0,{cash=-2,health=4},{'õË TŞôWÜØÁFßDJEÏó'},{'ú=P~GÀHêùBCN.'}},
{{'Ğ˜ÿ*ÁB ğGÀ+ÿWJ[.'},{'÷Of2ôF3WZ'},120,3,{stress=-10,trust=2}},}local function cD(c)local a9
for w,k in ipairs(ar.contacts)do if(not c or k.cid==c)and(not a9 or(k.trust or 0)>(a9.trust or 0))then a9=k end end
return a9
end
local cn={{'health','Ğ·Ğ´Ğ¾Ñ€Ğ¾Ğ²ÑŒĞµ','health'},{'energy','Ğ±Ğ¾Ğ´Ñ€Ğ¾ÑÑ‚ÑŒ','energy'},{'satiety','ÑÑ‹Ñ‚Ğ¾ÑÑ‚ÑŒ','food'},{'stress','Ğ½ĞµÑ€Ğ²Ñ‹','stress'}}local function cs(a,V,c)local C={}local function Q(e)C[#C+1]=e end
if not V then return''end
if V.cash then
local S=B(-(a.cash or 0),V.cash);a.cash=a.cash+S
if S~=0 then Q((S>0 and'+$'or'-$')..math.abs(S))end
end
for w,h in ipairs(cn)do
local f=h[1]if V[f]then
local al=a[f]or 0
local a1=f=='health'and H.healthCap(a)or 100
a[f]=V[f]>0 and B(al,N(a1,al+V[f]))or N(al,B((f=='health'or f=='satiety')and 15 or 0,al+V[f]))
local S=ab(a[f]-al)if S~=0 then Q(d(h[2],h[3])..(S>0 and' +'or' ')..S)end
end
end
if V.rations then a.rations=(a.rations or 0)+V.rations;Q(d('Á +')..V.rations)end
if V.meds then a.meds=(a.meds or 0)+V.meds;Q(d(' +')..V.meds)end
if V.craft then H.gainCraft(a,V.craft[1],V.craft[2]);Q(H.craftName(V.craft[1])..' +'..V.craft[2])end
if V.trust then
local k=cD(c)if k then k.trust=R((k.trust or 0)+V.trust,0,100);Q(k.name..d(':@VLC')..(V.trust>0 and'+'or'')..V.trust)end
end
return#C>0 and' ('..table.concat(C,', ')..')'or''end
local function b6()local o=q.city(b.hero)return dE(o and(o.class>=3 and 0 or o.class==2 and-1 or-4)or-4)end
local function cH(h)for w,a0 in ipairs(K.issues)do if a0.n==h then return a0 end end end
local function cJ(cX,h,e5)local bl=q.Cities()for g=0,30 do
local y=ay(cX+g*7,h,#bl)if not bl[y].ghost and y~=e5 then return y end
end
return q.S(b.hero)or 1
end
local function fb(br,h,em,C)local aE,ak=cp[br],{}local L=P((h-1)/12)for g,v in ipairs(aE)do if L>=(v[3]or 0)and L<=(v[4]or 9999)then ak[#ak+1]=g end end
for _=1,em do
local g=ak[(ay(br*91,17,#ak)+h*3+_*1)%#ak+1]local v=cJ(h*11+br*5+_,3)C[#C+1]={br,'T',g,v,cJ(h*13+br*7+_,9,v),1+ay(h*5+_,br,8)}end
end
local function dk(...)return(j.F[4016]or j.cold(4016,function()return K,b,q,fb,ab end))(...)end
local function ee(...)return(j.F[4017]or j.cold(4017,function()return Z,ar,d,b,q,N end))(...)end
function K.buy(...)return(j.F[4018]or j.cold(4018,function()return bV,j,dW,d,K,b,q,ee,dk,b6,cH,ay end))(...)end
local function ct(...)return(j.F[4019]or j.cold(4019,function()return Z,d,cp,G,b,q,R,ab end))(...)end
local cj={{'town',{'øBáVhÌïBuNGøwÉyLï[.'},{cash=1}},{'town',{'ÀiJ[ T×FSIáJdI-wÆÙùó'},{cash=-2}},
{'town',{'÷Ó+íÄÌBSË*HVfpBÙ&ó'},{satiety=14,stress=-3}},{'town',{'õöRIEiCÄAXGĞ£HŞP ~=VCÙù.'},{energy=-8}},
{'town',{'÷zëàCd OîJFT*àJ öGøCXSÓI~M.'},{stress=-8}},{'town',{'ÀoABÅÚEAEyÙGĞ‘ESVEAzÇ].'},{stress=-5}},
{'town',{'õ L+AyÅòABGõÌIUIzJ[ XN.'},{stress=7}},{'town',{'À~ñïdIOXBÆd:*LUÃAhTÑ„.'},{cash=3,energy=-7}},
{'town',{'Ğ‘H*Á*H~Z@EñhAÁFwÄKZ sê&ó'},{stress=-6}},{'town',{'øBåCKäVòFK^ ÿÁWGşÖsÙ.'},{satiety=8}},
{'town',{'Ğ£ÙÎhTWJÒWjö*ÌöGÀzÓIÈuN.'},{cash=-1,stress=-10}},{'town',{'øÌİXNGÀ~H]D@&RCÄLM.'},{health=-4,satiety=-12}},
{'town',{'Ğ“JíyÿJBeqUGıUABO.'},{cash=-1,stress=-3}},{'city',{'õÒYCÄÿZA&GĞ¥eFwKD.'},{cash=-4,stress=6}},
{'city',{'ìZpI*LTq=AHÎWW Ñ„u×^.'},{stress=-9,energy=-4}},{'city',{'Ğ êòäÎR^L JBAGĞ–JÒWó'},{satiety=10}},
{'small',{'Ğ“e {c}feBsBeGıUCDJEEL.'},{stress=-4}},{'small',{'ÀòÈTËGìQZAT.'},{energy=-9,rations=1}},
{'small',{'Ğ—ÁRİåjADçFwsAIVt.'},{stress=-9,energy=-5}},{'job',{'{w}:     . Ğ£   .'},{stress=-8}},
{'job',{'{w}: - ÑŠ      ûü.'},{satiety=-10,stress=3}},{'job',{'{w}:  ,    .'},{satiety=9,energy=-3}},
{'job',{'{w}:     ÿ .'},{cash=-2}},{'job',{'{w}:      . Ğ£    .'},{stress=-7}},
{'street',{'ø]hDe*DZrN[qJZôö.'},{health=2,energy=10}},{'street',{'ÀHæhYBáZ ^WÁéW ^.'},{rations=1}},
{'street',{'À~ ÔEäÁ ÙUG÷PÿRCáJÓ.'},{health=-4,stress=5}},{'home',{'À~rVùRdIÃíèuNjAA-w^.'},{cash=4}},
{'home',{'ÀHBåGşJEß TDööFAÑwKTJ.'},{cash=-2,stress=-2}},{'home',{'ÀLÃ×VTfHÈLI é=G÷M[ ó'},{energy=9}},
{'friend',{'{f}   . À  .'},{stress=-9,trust=3}},{'friend',{'{f}    - . ş   .'},{stress=5,trust=-3}},
{'friend',{'{f}   : ûı ü.'},{satiety=8,trust=2}},{'friend ill',{'{f} Á       .'},{meds=1}},
{'firm',{'ÀLÄhKËQSIBÔEËZRCqÁF=DÊ.'},{cash=3,stress=-4}},{'firm',{'ş-w=pJëÄÌCÿÁ ~ïÍG÷WZßUZ[.'},{stress=4}},
{'mayor',{'ÀHMSAsAåùE ONGúo*zÁ*HDEKeQ[.'},{energy=-5,stress=2}},{'poor',{'Ğ‘&rXSëDhSÁqsñïPL&h.'},{satiety=15}},
{'rich',{'úÑŠZ[@J&hHDU&GúUIJ&hAUI@Y.'},{cash=-6,stress=3}},{'rich',{'Ài]hJP ÙùEAXå@ñILÄGÀzÇ=èS.'},{stress=-5}},
{'winter old',{'ĞœeRpVJëDCùShÌGĞ–JEEM.'},{stress=-5}},{'winter town',{'ÀÓçïpIÆGÀHæCùUZAÆÓtI@[.'},{health=-3}},
{'spring town',{'Ğ›ÁrÁFÌIe DëLÏqYJ.'},{stress=-8}},{'summer',{'şJpIEtXGúŞÌBsFK^PLïà.'},{stress=-10,energy=-4}},
{'autumn',{'øòzVGõCÑŠ+yÎFäñU.'},{satiety=12}},{'road',{'ÀÔ@SZ qYJGĞ›WyÌ+& B~.'},{satiety=12,stress=-4}},
{'road',{'÷ÁA]@EHGıJCAK-Ôo^.'},{health=-2,energy=-6}},{'road',{'Ğ£@eAD@WPsÎAUjGıyZAØÁ.'},{stress=-6}},
{'prison',{'÷Ó+*ETLCÄZ  BQGÀHòÑ„Lèj.'},{stress=-6}},{'prison',{'øBäCRCäNSWjYÁGĞ•EyòEX.'},{stress=-4}},
{'prison',{'õ TC=dIVùGõàSùBpòtÍé^.'},{satiety=-5,stress=-2}},{'prison',{'úöZA~GĞœpIæÁFEL+F é=.'},{health=-2}},
{'prison',{'÷Ó+ OSÒFwtrêZAYrJó'},{energy=-8}},{'prison',{'øBDUC=pIsÅAÏEZùGúWZ[WEÁBÆeV.'},{stress=4}},
{'prison',{'ÀV*LÌYZWqoZ[GĞ¢ÚEÌIÉKÇ.'},{stress=-5}},{'prison',{'õehJNSP ùqXOXJrU.'},{stress=-7}},
{'modern home',{'õ@^CXöZAiöP~GĞ§& OXJWñH].'},{stress=4}},{'modern home',{'Ğ›Ñ„ sDèÒNqNÁGÀ=^ZpICÇH.'},{stress=-2,energy=-4}},
{'modern home',{'Ğ¥Y~Z&PöRISô-wKæCÆ.'},{energy=-5}},{'modern home',{'÷Ó+Añ ËZA&]GĞ“jRJpIWt.'},{stress=6}},
{'modern home winter',{'Ğ‘QASAFwéßLòXåPèe.'},{stress=-4}},{'modern town',{'ĞyŞÁ -KRÓG÷+öÿ*zÁ*DqÁ.'},{stress=-2}},
{'modern city',{'õİoEKJdIÁTGşuù Ñ„ZBJ@ÓoZP.'},{stress=-9}},{'modern city',{'÷NÑ„ièJ ÁPÌIUGõ~MSALÄCeJp.'},{stress=-3}},
{'tv home',{'õÌIKÑŠÕWXSèQŞ ~]ESOGşzòÅ].'},{stress=-8,energy=-3}},{'tv home',{'ĞœDLôoZÒSiqsLJ[ëBÑ„Z.'},{cash=-2,stress=-6}},
{'net town',{'ş^öLPİuiCspGÀYdBCOVzJ.'},{stress=-5}},{'net home',{'ÀzEpEX*oùB*HhEL~GúÈÉDJ.'},{stress=-3}},
{'old home',{'ÀIZFKíÉäòY ÒÅ.'},{stress=3}},{'old town',{'Ğ›IY&íjBJBCÌGĞœY&WJ.'},{stress=-5}},
{'prison',{'ÀzEpEÕrpfûıLpü.'},{stress=-9}},{'prison',{'Ğ—BDUPöRISGúOÆKJ.'},{energy=-4,stress=-4}},
}local function eW(a)local c,o=q.S(b.hero),q.city(b.hero)local e={}if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then return{prison=true},c end
e[({'winter','spring','summer','autumn'})[P(b.current()%12/3)+1]]=true
if not o or o.ghost then e.road=true;return e,nil end
e.town=true
if b.modernTown(c)then e.modern=true elseif o.class<=2 and b.year<1985 then e.old=true end
if b.year>=1958 and(e.modern or b.year>=1975)then e.tv=true end
if b.year>=1996 then e.net=true end
e[o.class>=3 and'city'or'small']=true
local _=b.Jobs and b.Jobs.current
if _ and _.cid==c and b.weekday()<=5 then e.job=true end
local bu=b.Items
if bu and(bu.lease and(bu.lease.cid==nil or bu.lease.cid==c)or bu.ownedHome[c])then e.home=true elseif not a.tent then e.street=true end
local p=cD(c)if p and(p.trust or 0)>=35 then e.friend=true end
if(a.illness or 0)>0 then e.ill=true end
if b.Biz and b.Biz.hasFirmIn and b.Biz.hasFirmIn(c)then e.firm=true end
if b.Politics and b.Politics.mayorCid==c then e.mayor=true end
if a.cash<5 then e.poor=true elseif a.cash>=400 then e.rich=true end
return e,c
end
function K.happen(a,T,eM)
local fs,c=eW(a)local g=eM
if not g then
local bc={}for f,t in ipairs(cj)do
local ak=not(t[3].cash and t[3].cash<0 and a.cash<-t[3].cash)if(a.illness or 0)>=2 and(t[3].energy or 0)<0 then ak=false end
for U in t[1]:gmatch('%a+')do if not fs[U]then ak=false end end
for w,W in ipairs(K.recent)do if W==f then ak=false end end
if ak then
bc[#bc+1]=f
if t[1]~='town'then bc[#bc+1]=f end
end
end
if#bc==0 then return end
g=bc[X(#bc)]end
local t=cj[g]K.recent[#K.recent+1]=g
if#K.recent>16 then table.remove(K.recent,1)end
local p=cD(c)local _=b.Jobs and b.Jobs.current
local o=q.Cities()[c or 0]local ag=G(t[2]):gsub('{(%a)}',{f=p and p.name or'?',c=o and q.title(o)or'?',w=_ and _.employer or d('Ğ ')})ag=ag..cs(a,t[3],c)b.log(d('÷'),ag)
if T then T.diary=ag end
return ag
end
local function eo(a,T)if not a.alive then return end
local h=dE(0)if h~=K.mon then
if K.mon==0 then K.rng=((b.seed or 1)*31+(a.birthY or 1900)*7+(a.startCid or 1))%99991+7 end
K.mon=h
if not K.plan and not b.noEvents and X(2)==1 then
local dy={'fair','building','fair','flood','epidemic'}local k=X(3)>1 and q.S(b.hero)or cJ(h,21)if q.Cities()[k]and not q.Cities()[k].ghost then K.plan={k=dy[X(#dy)],cid=k,day=(b.elapsed or 0)+12+X(14)}end
end
end
K.gap=K.gap-1
if K.gap<=0 and X(4)==1 then K.gap=3;K.happen(a,T)end
end
local function c5(a,T)local bg,a4=K.plan,b.Events
if not bg or not a4 or not a.alive or(b.elapsed or 0)<bg.day or a4.pending then return end
K.plan=nil
if b.noEvents or q.Cities()[bg.cid].ghost then return end
for w,A in ipairs(a4.list)do if A.k==bg.k and A.cid==bg.cid then return end end
a4.spawn(bg.k,bg.cid)if a4.pending and T then T.stopReason=a4.title(a4.pending)..'.'end
end
local function eA(...)return(j.F[4020]or j.cold(4020,function()return bV,j,d,K,G,b,q,cs,ct,dk,b6,X,cH,dD,e8 end))(...)end
function K.fresh()return q.S(b.hero)~=nil and not cH(b6())end
K.monthName,K.headline=dD,function(a0)return(ct(a0.a[1]))end
K.DAILY,K.POOLS,K.ADS,K.article,K.current=cj,cp,bV,ct,b6
b.Press=K
local function aw()K.issues,K.view,K.mon,K.plan,K.gap,K.recent={},nil,0,nil,3,{}end
K.fx=cs
j.reg('press',{reset=aw,day_step=eo,week_end=c5,extra=function()return{i=K.issues,m=K.mon,p=K.plan,g=K.gap,r=K.recent,s=K.rng}end,
setExtra=function(y)aw()K.issues,K.mon,K.plan,K.gap,K.recent=y.i or{},y.m or 0,y.p,y.g or 3,y.r or{}K.rng=y.s or K.rng
for g=#K.issues,1,-1 do local a0=K.issues[g];if type(a0)~='table'or not a0.a or not bV[a0.ad or 0]then table.remove(K.issues,g)end end
end,screens={press=eA},})
end
do
local b=j.V
local P,N,B,ab,R=j.math.fl,j.math.min,j.math.max,j.math.round,j.math.clamp
local d=b.L
local q,ar,H=b.World,b.Know,b.Hero
local m={q={},defs={},ext={},rng=1,done={},vil={},vnext=20,workDay=-1}b.Scene=m
function m.dice(h)m.rng=(m.rng*16807+13)%100019
return 1+P(m.rng/7)%h
end
local X=m.dice
local function G(z)return z and d(z[1],z[2])or''end
local bw={['Ğ›ĞµĞ²']='Ğ›ÑŒĞ²Ğ°',['ĞŸÑ‘Ñ‚Ñ€']='ĞŸĞµÑ‚Ñ€Ğ°',['ĞŸĞ°Ğ²ĞµĞ»']='ĞŸĞ°Ğ²Ğ»Ğ°',['ĞÑ‚ĞµÑ†']='ĞÑ‚Ñ†Ğ°'}function m.cases(ae,aK)
local h=ae:match('^%S+')or ae
if not b.ru or bw[h]then return bw[h]or h,bw[h]or h end
local e=h:match('^(.*)Ğ°$')if e then
local eR=not(e:match('Ğ³$')or e:match('Ğº$')or e:match('Ñ…$')or e:match('Ğ¶$')or e:match('Ñˆ$')or e:match('Ñ‡$')or e:match('Ñ‰$'))return e..(eR and'Ñ‹'or'Ğ¸'),e..'Ñƒ'
end
e=h:match('^(.*)Ñ$')if e then return e..'Ğ¸',e..'Ñ'end
if aK then return h,h end
e=h:match('^(.*)Ğ¹$')or h:match('^(.*)ÑŒ$')if e then return e..'Ñ',e..'Ñ'end
return h..'Ğ°',h..'Ğ°'end
function m.say(z,v)v=v or{}local o=q.Cities()[v.c or q.S(b.hero)or 0]local eO,ed=m.cases(tostring(v.n or''),v.f)
local function aP(y)y=tostring(y or''):gsub('%%','%%%%');return y end
local e=G(z):gsub('{n}',aP(v.n)):gsub('{g}',aP(eO)):gsub('{v}',aP(ed)):gsub('{c}',o and aP(q.title(o))or'?'):gsub('{m}',aP(v.m)):gsub('{s}',aP(v.s2)):gsub('{%$(%d+)}',function(h)return b.dollars(b.Politics.big(v.c or q.S(b.hero)or 1,tonumber(h)))end)
for w,f in ipairs({'ĞÑ‚ĞµÑ†','ĞœĞ°Ğ¼Ğ°','ĞÑ‚Ñ†Ğ°','ĞœĞ°Ğ¼Ñƒ','ĞœĞ°Ğ¼Ñ‹'})do e=e:gsub('([%a\128-\255,] )'..f..'%f[^%w\128-\255]',function(J)return J..b.lower(f)end)end
e=e:gsub('{([^{}|]*)|([^{}|]*)}',v.f and'%2'or'%1')return(e:gsub('<([^<>|]*)|([^<>|]*)>',b.person and b.person.sex==2 and'%2'or'%1'))
end
local bi,dt,dC,b1,b2,bE={},{},{},nil,nil,nil
function m.add(eq)local ft=bE or m.defs;for f,S in pairs(eq)do ft[f]=S end end
function m.later(eU,ad,fv)dt[ad]=fv;for f,x in eU:gmatch('([^%s:]+)(%S*)')do bi[f]=ad;if x~=''then dC[f]=x end end end
function m.mark(f)local x=bi[f]and(dC[f]or'')if not x or x==':?'then return m.defs[f]end
local o={}for h,z in x:gmatch(':(%w+)=?([%d%-]*)')do o[h]=z==''or tonumber(z)end
return o
end
function m.shut()b1,b2=nil,nil end
setmetatable(m.defs,{__index=function(w,f)
local ad=bi[f]if not ad or not j.shelf then return end
if b2~=ad then
b1,b2=nil,nil
if b.tidy then b.tidy(true)end
local ak,cY=j.shelf(P(ad/100))j.reads=(j.reads or 0)+1
if not ak or type(cY)~='table'then b.lost=tostring(cY);return end
local aV=bE
bE={}local dr,D=pcall(cY[ad%100],dt[ad]())if dr then b1,b2=bE,ad else b.lost=tostring(D)end
bE=aV
if not dr then return end
end
return b1[f]end})function m.names()local aD={};for f in pairs(m.defs)do aD[#aD+1]=f end;for f in pairs(bi)do aD[#aD+1]=f end;table.sort(aD);return aD end
function m.push(f,v)local S=m.mark(f)if not S or(b.noEvents and not S.must)then return false end
if b.jailed and b.jailed()and not S.jail and not S.must then return false end
for w,D in ipairs(m.q)do if D.k==f then return false end end
m.q[#m.q+1]={k=f,a=v or{}}
b.dirty=true
return true
end
function m.fx(a,V,v)local C=b.Press and b.Press.fx(a,V,q.S(b.hero))or''for f,aN in pairs(m.ext)do
if V[f]then local e=aN(a,V[f],v);if e then C=C..' '..e end end
end
return C
end
m.ext.tr=function(w,z,v)for w,k in ipairs(ar.contacts)do
if k.name==v.n then
k.trust=R((k.trust or 14)+z,0,100)return k.name..d(':@VLC')..(z>0 and'+'or'')..z..'.'end
end
end
m.ext.fame=function(w,z)local k=q.S(b.hero);if k and b.Politics then b.Politics.addFame(k,z);return d('Ğ˜Ã]DI')..(z>0 and'+'or'')..z..'.'end end
m.ext.rec=function(a)a.hasRec=true;return d('Ğ•DI^Uêù.')end
function m.options(D)local S=m.defs[D.k]return type(S.o)=='function'and S.o(b.person,D.a)or S.o
end
function m.choose(g)local D,a=m.q[1],b.person
if not D or D.r then return false end
local i=m.options(D)[g]if not i then return false end
local V=i[2]if type(V)=='table'and(V.cash or 0)<0 and a.cash<-V.cash then
b.err=d('øCQN@UÏ:Rß')..b.dollars(-V.cash);return false
end
return j.tx(function()local cg=''if type(V)=='function'then
local W=V(a,D.a)if W==false then return false end
cg=type(W)=='string'and W or''elseif V then cg=m.fx(a,V,D.a)end
local S=m.defs[D.k]local cf=i[3]and m.say(i[3],D.a)or''if b.Odds then b.Odds.xp(1)end
D.r=cf..(cf~=''and cg~=''and'\n'or'')..cg
if D.r==''then D.r=d('Ğ¢qSJ.')end
if not S.quiet then b.log(m.say(S.t,D.a),m.say(i[1],D.a)..(cf~=''and'. '..cf or'.'))end
return true
end)end
function m.close()j.tx(function()table.remove(m.q,1)end)
if m.q[1]then b.screen='scene';return end
local W=b.Week and b.Week.lastReport
b.screen=W and not W.seen and'week_report'or(q.S(b.hero)and'place'or'map')local aN=m.after;m.after=nil;if aN then aN()end
end
local function eB()local D=m.q[1]if not D or not m.defs[D.k]then m.q={};b.screen=q.S(b.hero)and'place'or'map';return end
local S=m.defs[D.k]b.header(m.say(S.t,D.a))local bU=D.a.n and D.a.n~=''and not S.thing and type(D.a.n)=='string'and D.a.f~=nil
local cb=bU and D.a.k and b.Family and b.Family.kids[D.a.k]local function dq(dF)b.card(8,68,116,124)if type(cb)=='table'and cb.n==D.a.n then b.Face.draw(13,74,1.06,b.Face.kid(cb),b.Family.kidAge(cb),dF)else b.Face.who(13,74,1.06,{name=D.a.n,cid=D.a.c,fem=D.a.f and true or false},dF)end
end
if D.r then
local L=bU and B(204,b.wrapAt(D.r,136,76,332,27))+24 or b.wrap(D.r,100,444,30)+24
if bU then dq(1)end
b.btn(8,B(L,300),464,70,d('ı'),m.close)if b.Habit then b.Habit.button(D,B(L,300)+84)end
return
end
local L=bU and B(200,b.wrapAt(m.say(S.x,D.a),136,76,332,27))or b.wrap(m.say(S.x,D.a),92,444,29)
if bU then dq()end
if S.more then local x=S.more[(b.year+#D.k)%#S.more+1];L=b.wrap(m.say(x,D.a),L+8,444,27)end
L=L+20
for g,i in ipairs(m.options(D))do
b.btn(8,L,464,66,m.say(i[1],D.a),function()m.choose(g)end)L=L+75
end
end
local ck={{1,1,'newyear',{'ø '}},{3,1,'thaw',{'À '}},{5,1,'labour',{'ıUIÅê'}},
{6,24,'fires',{'øIáH'}},{9,28,'fair',{'Ğ¯ '}},{11,8,'memory',{'ıUIjÇ'}}}m.later('newyear thaw labour fires fair memory',101,function()return d,m,b,X,P,B end)function m.nextHoliday()local x,S=b.current(),b.day
for w,t in ipairs(ck)do if t[1]>x or(t[1]==x and t[2]>S)then return G(t[4])..', '..string.format('%02d.%02d',t[2],t[1])end end
return G(ck[1][4])..', 01.01'end
local bA={{3,5,{'õÌU&W'},5,26,{cash=4,satiety=10,craft={8,2}},{'Ğ—t Y~=qN SÕ^GşPLWoB=N TöÍe.'}},
{4,4,{'÷à ÌBEÄéP~'},6,34,{cash=9,stress=5},{'Ğ‘ÁÆÔ DUGÛ@LJpIBiqBÌöÍzO.'},12},
{3,4,{'Ğ‘LÁVWéqñëäê'},3,12,{cash=2,satiety=12,mood=4},{'÷éWàğFKËQSAuÎFYùCCN.'}},{5,8,{'Ğ '},4,8,'fish'},
{6,7,{'÷'},6,32,{cash=5,rations=1,mood=3,craft={8,2}},{'õDòEHGú+òK DÚ^FYéEİåAEÅ.'}},{6,8,{'Ğ¯~P@Jt Ì'},4,14,{rations=2,mood=5,satiety=10},{'ÀYÎhÌéq&hHGĞœ++IáZPjrVorÎ.'}},
{6,9,{'Ğ§oÖåAEæ'},5,28,{cash=7,craft={4,2}},{'÷ñÜeèJUğhAUIKÇÎ.'},8},{8,10,{'Ğ£iíTğ'},5,28,{cash=3,rations=3},{'ÀQÇôDöŞHGĞ§Ã=PJöfÁèæßÑŠÃ.'}},
{8,10,{'Ğ“'},3,10,{rations=1,mood=6,stress=-8},{'Ğ¢=FFi=Gú]EzBÄRCòAáZAÏEÌ.'}},{9,11,{'À~DLCÆS&ù'},5,24,{cash=5,satiety=8,craft={9,2}},{'ĞœS&ÜhX LVVqXÚEzM@yåCV.'}},
{12,2,{'ìXVíBÆ'},5,32,{cash=8,health=-1},{'Ğ“*HOÎFÔAßOoËGĞ›N^ë&ÍÔÍLId.'},8},
{11,2,{'ıHBAYIEØO'},4,26,{cash=5,trust=2},{'õ T^@iCJÊöôöGøBÇ^@iCÄPYZp.'}},{12,3,{'À~ÁÎhV'},4,14,'fish'},
{11,3,{'Ğ¨ÖAoÖAj'},3,10,{cash=3,craft={2,2}},{'Ğ—Bé^èNSFB~MWjGĞ¥íMNP H×Wİuù.'}},
{12,2,{'Ğ§DÖÏŞ O'},3,18,{cash=3,fame=1},{'şİuù*LØ@eAÁRJEVBs]M.'}},}m.WORK=bA
function m.workNow(x)local C={}
x=x or b.current()local c=b.World.S(b.hero)local e0=c and b.modernTown(c)for g,U in ipairs(bA)do
if e0 and(U[3][2]=='Cutting river ice'or U[3][2]=='Wood and coal round the yards')then
elseif(U[1]<=U[2]and x>=U[1]and x<=U[2])or(U[1]>U[2]and(x>=U[1]or x<=U[2]))then C[#C+1]=g end
end
return C
end
local d3={'field','load',nil,'seek','field','seek','lathe','load','seek','load','load','load','seek',nil,'field'}function m.playWork(g)local U,a,f=bA[g],b.person,d3[g]if not f or not b.Gigs then return m.doWork(g)end
if m.workDay==b.elapsed or a.energy<U[5]+5 then return m.doWork(g)end
if b.Hands.cur and not b.Hands.cur.stars then b.screen='hands';return false end
if not b.Week.spend(U[4]*60)then return false end
return j.tx(function()m.workDay=b.elapsed
b.Gigs.NAMES.season,b.Gigs.ENDS.season=U[3],function(k,aX,Y)m.doWork(Y.w,aX);return m.workMsg end
return b.Hands.gig(f,{id='season',w=g,lv=1+g%2,back='season_work'})end)end
function m.doWork(g,aX)local U,a=bA[g],b.person
if not aX and m.workDay==b.elapsed then b.err=d('øBÏ~WÕu]hOX QM.');return false end
if not aX and a.energy<U[5]+5 then b.err=d('øCQNÍ~HDGÛMÌ.');return false end
if not aX and not b.Week.spend(U[4]*60)then return false end
return j.tx(function()m.workDay=b.elapsed
a.energy=B(0,a.energy-U[5])
local V,ag=U[6],U[7]if V=='fish'then
local h=aX or X(4)-1
V={rations=h>0 and h or nil,stress=-10,mood=h>0 and 5 or 2}ag=({[0]={'şJEPFHCdGĞ—QEKòE&.'},{'úo ËFß OH.'},
{'Ğ¥QMëqÆKÊDQ[.'},{'÷NIÄïAØÁWEDz^FADz*LÃJPdŞM.'}})[h]end
if aX and aX~=1 and V.cash then local l={};for v,J in pairs(V)do l[v]=J end;l.cash=B(1,ab(V.cash*({0.5,1,1.3,1.7})[aX+1]));V=l end
local e=G(ag)..' '..m.fx(a,V,{})if U[8]and X(100)<=U[8]then e=e..d(' øCyÓIÕŞf')..m.fx(a,{health=-7},{})end
a.satiety=B(0,a.satiety-U[4]*2)m.workMsg=e
return true
end)end
local de={{'õ'},{'Ğ›'},{'ú'},{'Ğ—'}}
local function eI()if not q.S(b.hero)then b.screen='map';return end
local bp=b.Week.minutesLeft()b.header(d('÷Õu= OX'),G(de[b.season]or de[1])..d('ãWy~ß')..B(0,P(bp/60))..d(' '))local L=b.wrap(m.workMsg or d('Ğ P@UIæß=Ç[ëFwÊNÒçEd.'),78,444,25,6)+12
for w,g in ipairs(m.workNow())do
local U=bA[g]b.card(8,L,464,62,function()m.playWork(g)end)b.bold(18,L+7,G(U[3]),440,20)local ap=type(U[6])=='table'and((U[6].cash and' Â· $'..U[6].cash or'')..(U[6].rations and d(' Â· Á +')..U[6].rations or''))or d(' Â· ')
b.text(18,L+34,U[4]..d('ôãÍ~HDI-')..U[5]..ap..(U[8]and d(' Â· ')or''),440,17)L=L+69
end
b.text(16,L+6,d('Ğ‘Ù*O&f')..m.nextHoliday(),448,18)b.bottom(b.go(b.Gigs and'gigs'or'go_walk'))
end
local cr={{{'Ğ§dÍÕ DSé'},{'{n} OONëDYCCdGû÷WyJGĞ£ÁP*àÊ&FBdRCsuZGĞœÉ ~ï ÃLöü.'},
{{{'ÛÖÃLöPÃ'},{energy=-14,craft={7,4},tr=12},{'şr]AdWîòûüGıEûü ÿÁ@J.'}},{{'şÖXVöã $5'},{cash=-5,tr=9},{'À~BÒNÏEêO.'}}},
{'Ğ˜*àÊ&*zEp:W q+N@^G{n} DMr+A^QqÉ=NFËBKDÖdFy WOÍE].'},
{{{'À^IDNM'},{tr=15,mood=15,stress=-10},{'úPÁFJ ~qOrFAÑwÅğ.'}},{{'øCÈt'},{tr=8,rations=2},{'øÔEP@ñADBi=.'}}}},
{{'Ğ‘ZN@Ei'},{'ûĞ¯RAORC{S|S}èiFâ€”ÜViM {n}Gâ€” şöëZN ~o=ùÈNGşh~R~M[İåFXOÒÁü.'},
{{{'ıyÖ$10ëZN'},{cash=-10,tr=14,mood=6},{'{n}*LÌMÊN@UAÊqON PW&ù.'}},{{'Ğ dîQFTğP ÏE+DN'},{tr=9,stress=-6},{'ÀHViZAEtXGĞœiCÄEôTAAKt-w u.'}}},
{'{n} {ñï[|ñïd}GìFOËí TÉADO=Ò=GûúßçFâ€”ÜViM {u|=}Gâ€” ĞrViÖjRCİtü.'},
{{{'õÇIOËËëjÇ'},{tr=12,mood=12,stress=-12},{'Ğ•AZæÖŞF]FT {n} OîÊN.'}},{{'ìpÈOî@ÜN'},{tr=10,fame=8,cash=6},{'øQòÆehDO&ùF p^.'}}}},
{{'À '},{'{n} TöR+Sö XONÍO*pEAÉKN XNGÀJu*zJ[PjfÌBêßNF^WÌÙ.'},
{{{'÷îÈO'},{tr=8,stress=4},{'{n}@YE{YJ|YJ}GûĞ¯ {J|J}GøEpQ-w=ü.'}},{{'ÀpÈOBLÕİui'},{cash=-4,energy=-10,tr=12},{'Ğ¢AsäFCQF~Æ=ê.'}}},
{'ÀzÁ XNGøCXÍOfX ÏELGúÆNFwXù OZPCpBADZ[ XNMFBLIuB+Nr=^M[.'},
{{{'ÀH~Ö{v}ëD×ùö'},{tr=15,mood=14},{'úAòÅ@ÅBE~=VRÓj.'}},{{'À~ÖqLZBÂ· $3'},{cash=-3,tr=12,stress=-6},{'Ğ¢LIpÈÃI^GĞ­wUNrL.'}}}},
{{'Ğ“'},{'Ğ£êZÜHFA{n} îÊN[r DY^GûĞ˜oMGĞ­wPÎGĞ¯qHAËÒçE ïör~ü.'},
{{{'÷ÃI^r DY'},{tr=15,stress=-4},{'À~ DY^ îJÓIEAêCö]GĞ“ViZAEK~FßEe.'}},{{'ìÃAHËöèË'},{tr=9,mood=8},{'Ğ“H*HJPJ*ET.'}}},
{'øöÜHsFTRCEN@[G÷P@ñf{n}F{éå|éO}@EMğGûĞ¢jèárGĞ¯ {äÁ|äà}PÌIeGÀ^ÚMCöPÃü.'},
{{{'Ğ‘Èèá'},{tr=18,fame=14,energy=-25,health=-3},{'ÛSAtLqGĞ“tSFB{n}@CÉ{yLï[|yLïd}.'}},{{'Ğ“NI~qz&Èö'},{tr=13,fame=8,energy=-12},{'ş ÔÅP@^CòÇISVFAt QZE~.'}}}},
{{'şoPô×'},{'Û pòUFB=AYD:PÌIe {c}F^ B^^FAÆT^ ÄCÙùGûø^RCViMFâ€”*HM {n}Gâ€” Ğ—döü.'},
{{{'ÀHYÈAKäÖØhKN'},{tr=12,mood=8},{'øBKNCÄèYæCAw-wZ.'}},{{'ÀoÃAeİOéã $6'},{cash=-6,tr=14},{'{n}RöNÒöFT .'}}},
{'Ğ“e {c}*OïNİÅö@QFBKîÈÏGÛ =NFAYD QPô×ó'},{{{'Ğ£ViÖÆÄDË'},{tr=14,fame=12,mood=12},{'Ğ›öA=~ZAÆT=WqàJG÷[ÒçE{n}FXWD.'}},{{'Ğ£ÊÈyÿ&'},{tr=18,stress=-6},{'úÆToBLIpMŞPdGøByefûĞ¢^FwNèYQü.'}}}},
{{'Ğ“ÅBÆ'},{'{n}RCOVzÊNWWÓ+^@ÇINGĞœ@ØOAODÁÜÅFA&wÉKMFwÁrZGĞ“ÅA&ö.'},
{{{'÷yOIÅAAOSÖKHï'},{tr=10,energy=-10,rations=2,trust=4},{'úBA+EYGøEÙ.'}},{{'ÀpÈspI '},{tr=8,craft={11,2}},{'Ğ“ÅrZAyB+FÃFKCKO.'}}},
{'÷Ó+BÕAÍç&ùG{n}WXMëÁ]Cé]GûıÇIN  {J|J}FKíu*LÄ*zÁGĞ ÌAÉzÁ?ü'},
{{{'ÀAÍç&ùPÃ'},{tr=16,mood=10,stress=-6},{'Ğ“ViZAEÅGıÚViZpIÆÊUó'}},{{'úÃAX {g}Í×ËPU'},{tr=11,energy=-6},{'Ğ‘×íñïdIDFÄhA spfûĞœJü.'}}}},
{{'Ğ‘'},{'{n}*HM*HÃIÄÌËfûúA{s|sà}üGúVPRÚB {Ï|Á}RCSGûĞ›]Fâ€”ÒEViM {n}Gâ€” øCö G÷]ü.'},
{{{'Ğ£ÖELj'},{tr=15,energy=-10,craft={11,1}},{'ÀLØCVEÄEûüGõeCÄEZ]ó'}},{{'ìpÈPLöö Yã $4'},{cash=-4,tr=10},{'Ğ—Bh{n}WMè@PïT.'}}},
{'À~@ñö M spíÅÎAQÎAjfû÷ÀĞ÷Ğ˜Ğ‘Ğ Ğ—Ğ Ğ‘Ğ£şõĞ«GÀĞ Ğ˜Ğ¥ĞıĞ˜ øĞ ÀĞ˜Ğ úşG{n}üGĞ¢AAAA~]h.'},
{{{'ÀzAÆH'},{tr=14,satiety=40,mood=14},{'ĞœUöÒæCE=p×EX ÅğfûÀHü.'}},{{'úNÖp^'},{tr=16,mood=10},{'ÀpEMòPhÙùGĞ¢LIj*ÔPó'}}}},
{{'şOÎCAÁÎ'},{'{n} {YU|Y=} $20 BTjAAÁÜáGûĞ¯ XOöFÃ]CVGĞœÉ@EXü.'},
{{{'ìQÖ$20qsOIY~'},{cash=-20,tr=18},{'şY~BiSB&*jUt:PFBOÁ=.'}},{{'÷NI^FÚBzÔ'},{tr=12,stress=8,health=-4},{'õØÁPdRCpJpFßAÉHïALÁGıò[ù.'}},{{'ø '},{tr=-8},{'õPÓÌUC {g}*HòdqT.'}}},
{'{n}*z]MİuñGûõÓtI[ùRC{J|J}GĞ—ÌIYqñGĞ˜ ÿÁfÒLI+WNB SGĞœÉVLZATF+DN?ü'},
{{{'õÇIUfÑwÊ]'},{cash=28,tr=10},{'{n} {Á|à}W*W].'}},{{'õLÔIuñ'},{tr=18,mood=12,rec=1},{'ûĞ¢ÚB BdrÅGĞ£èUÒLIÃIü.'}}}},
{{'ÀÁëD×ù'},{'ş@UI*ÇIå*Á*z~MİrÕGĞ¥oŞJqÉñï[G{n}İiM ÏEALM[fûıOGş ü.'},
{{{'ÀáHÖÍË'},{energy=-14,tr=12,craft={4,3}},{'Ğ‘Ë*ÁröJqÁ ^GõÔAKSZdIT.'}},{{'÷äMFÚEÁ {n}'},{tr=14,stress=-4},{'Ğ˜DiëAAGşuùBRÁríN.'}}},
{'õ*ÇIdVWrÕBÁôSVW*JGĞ *ÁRCJFBszJGĞ—B]h {g}PPMFT@HQ*.'},
{{{'ú {v}'},{tr=16,mood=16,stress=-10},{'ûĞ—=MFÊNüFâ€”WîJ{|}GĞ˜ ËZ{|}ÍZNGõÒ DeïFXËBJ.'}},{{'şÖİYdã $2'},{cash=-2,tr=12,mood=14},{'÷ÑŠSFÉX~ X =GøBKÕBçCÉXM.'}}}},
{{'ÀÓ+&PJ'},{'{n}İÚê-w{J|J}P iÃG÷zí ^FHP~MP*Ç&ùGûıBAJùŞCÉüFâ€”PÁ {u|=}.'},
{{{'ÛËÖzËã $14'},{cash=-14,tr=18,mood=6},{'ÀLÄCXWzSGÀX^PÌIi Xå é=.'}},{{'÷yOIUAEÓ+'},{energy=-14,tr=13,trust=3,fame=4},{'ıòGĞ‘çC@JÒXFwJVJ[ë.'}}},
{'{n}WyON iÃ:WzTFuFZBAæğGøCQN ~]ESVTG{ú|ú=}WXMëd.'},{{{'õÇIæğ'},{tr=15,mood=18,stress=-14,fame=6},{'õJrZ[ëNCrV]hNñGĞ¢×ùòó'}},{{'ÀHêÈZN'},{tr=10,cash=12,fame=4},{'Ğ—JruFDRCQZFÄÅËrSZAÃ].'}}}},
}m.VIL=cr
local function c2(au)return(b.seed%97+au.cid*5+au.slot)%#cr+1 end
m.vilOf=c2
for g,z in ipairs(cr)do
m.defs['v'..g..'a']={t=z[1],x=z[2],o=z[3]}m.defs['v'..g..'b']={t=z[1],x=z[4],o=z[5]}end
m.later('quarrel peace',102,function()return d,m,X,P end)function m.cold(v)local e=v.key and m.vil[v.key];if e then e.q=b.elapsed or 0 end end
local function fw()local c,ac=q.S(b.hero),b.elapsed or 0
if not c or not b.Social or ac<m.vnext or b.noEvents then return end
local bK=b.Social.townPeople(c)
if#bK==0 then return end
local bd=X(#bK)for g=1,#bK do
local au=bK[(bd+g)%#bK+1]local am=c..':'..au.slot
local e=m.vil[am]or{s=0}local v={n=au.name,f=au.fem,c=c,key=am}local bf
if e.q then bf=ac-e.q>=21 and'peace'or nil;if bf then e.q=nil end
elseif e.s==0 and au.trust>=30 then bf='v'..c2(au)..'a';e.s=1
elseif e.s==1 and au.trust>=60 then bf='v'..c2(au)..'b';e.s=2
elseif e.s>=1 and au.trust>=45 and X(60)==1 then bf='quarrel'end
if bf and m.push(bf,v)then m.vil[am]=e;m.vnext=ac+14+X(14);return end
end
end
local function aw()m.q,m.done,m.vil,m.vnext,m.workDay,m.workMsg={},{},{},20,-1,nil
m.rng=1+(b.seed or 1)%99991
end
j.reg('scenes',{reset=aw,day_step=function(a)m.workMsg=nil
if not q.S(b.hero)or(b.EduLaw and b.EduLaw.prisonDays or 0)>0 then return end
local S,x=b.future(1)for w,t in ipairs(ck)do if t[1]==x and t[2]==S then m.push(t[3],{c=q.S(b.hero)})end end
end,week_end=function(a)if a.alive and(b.EduLaw and b.EduLaw.prisonDays or 0)<=0 then fw()end end,extra=function()return{q=m.q,v=m.vil,n=m.vnext,w=m.workDay,r=m.rng}end,
setExtra=function(y)aw()m.q,m.vil,m.vnext,m.workDay,m.rng=y.q or{},y.v or{},y.n or(b.elapsed or 0)+7,y.w or-1,y.r or m.rng
for g=#m.q,1,-1 do local D=m.q[g];if type(D)~='table'or not m.mark(D.k or'')then table.remove(m.q,g)elseif not D.a then D.a={}end end
end,screens={scene=eB,season_work=eI},})
end
do
local b=j.V
local P,N,B,ab,R,aZ=j.math.fl,j.math.min,j.math.max,j.math.round,j.math.clamp,j.math.abs
local d=b.L
local q,H,m=b.World,b.Hero,b.Scene
local X=m.dice
local function G(z)return d(z[1],z[2])end
local function ac()return b.elapsed or 0 end
local F={}b.Odds=F
local I
local function b0()return{x=0,l=1,k={},f=0,b=nil,p={0,0,0,0,0,0},d={0,0,0,0,0,0},t=-1,bk=0}end
I=b0()function F.get()return I end
local function bk()local a=b.person;if a and a.name then local U=(a.birthY or 0)*400+(a.m or 1)*31+(a.day or 1);if I.w and I.w~=U then I=b0()end;I.w=U end;if not I.b and a and a.stats then I.b={};for f=1,6 do I.b[f]=a.stats[f]or 5 end end;return I.b or{5,5,5,5,5,5}end
function F.s(f)local a=b.person
local h=a and a.stats and a.stats[f]or 5
if not a then return h end
if f~=5 and(a.energy or 50)<20 then h=h-1 end
if f<=3 and((a.illness or 0)>=2 or a.inj)then h=h-2 elseif(a.illness or 0)==1 and f<=2 then h=h-1 end
if f<=2 and(a.satiety or 50)<15 then h=h-1 end
if(f==4 or f==6)and(a.stress or 0)>=80 then h=h-1 end
return R(h,1,10)end
local co={{'fist',1,5,{'Ğ¢Á '},{'êåPÍWZCÆNñ'}},{'pack',1,6,{'õö'},{'æßÃAÿÁ 10İFKÅíÏ'}},
{'glare',1,7,{'Ğ¢Á '},{' ö ÿ: +12'}},{'wind',2,5,{'õeC&'},{']IØOÿNë8Í~HDAç'}},{'hard',2,6,{'Ğ—'},{'YNCØC'}},
{'nine',2,7,{'ı '},{'eCODÁÍDFOÎ Ï'}},{'soft',3,5,{'Ğœ '},{'      : +12'}},
{'pick',3,6,{'ú'},{'Ù&CCKA j^qT×^'}},{'duck',3,7,{'Ğ£Á'},{'uPÍöŞêÁ[ôÿ'}},{'trace',4,5,{'Ğ‘ÕW+V'},{'×rD[èUCÆ10'}},
{'learn',4,6,{'Ğ‘ '},{'tÁBODÔPriBOBD'}},{'law',4,7,{'Ğ—Qé s='},{'ôÿCOÊNqêÁèU'}},
{'charm',5,5,{'ı '},{' ö ÿ: +10'}},{'trade',5,6,{'Ğ¢iV ZT'},{'BDö ÿÁ@[öôD'}},{'name',5,7,{'Ğ“ '},{'Ã]DIODÁPriBOBD'}},
{'eye',6,5,{'Ğ“-'},{'KîíİOqÒ'}},{'sense',6,6,{'Ğ¨ÃCDØ'},{'ÆdRêörAØC'}},{'deft',6,7,{'ø'},{'KOXAQÇëNñIç'}},
}F.PERK=co
function F.has(ad)return I.k[ad]==true end
function F.level()bk();return I.l,I.x,40+I.l*30,I.f end
function F.xp(h)if not b.person or not b.person.alive then return end
bk();I.x=I.x+B(0,ab(h))while I.l<18 and I.x>=40+I.l*30 do
I.x=I.x-(40+I.l*30);I.l=I.l+1;I.f=I.f+1
local e=d('Ğ£ ')..I.l..d('! ĞœæßÄÖVCUfûıSüFûĞ Mü.')b.log(d('ú'),e);F.said=e;I.up=1
end
end
function F.canLearn(l)if I.k[l[1]]then return false,d('Ğ£ .')end
if(b.person.stats[l[2]]or 0)<l[3]then return false,d('ø: ')..b.lower(H.statNames()[l[2]])..' '..l[3]..'.'end
if I.f<1 then return false,d('øN VŞUGĞ˜@ÁRVhHU.')end
return true
end
function F.learn(l)local ak,x=F.canLearn(l);if not ak then b.err=x;return false end
return j.tx(function()I.k[l[1]]=true;I.f=I.f-1;I.up=nil;b.log(d('ú'),d('øVCUf')..G(l[4])..'.');return true end)end
local d0={{'÷'},{'ı'},{'Ğ›'},{'Ğ“'},{'ıByÿÃÊ'},{'Ğ—'}}
function F.nick()local a,a1=b.person,1
for f=2,6 do if a.stats[f]>a.stats[a1]then a1=f end end
local aJ=b.Street and b.Street.get()or{};local d4=b.Ring and b.Ring.get()or{}if(d4.w or 0)>=8 then return d('Ğ‘ù')elseif(aJ.rep or 0)>=50 then return d('Ğ“ ù')elseif(aJ.jobs or 0)>=12 then return d('Ğ¢')end
return G(d0[a1])end
local cn={{''},{'Ä]ÙØD'},{''},{''},{''},{''}}local function bb(an,fj,eX,eS)local h,aQ=an,{}for w,W in ipairs(fj)do
local z,ae=W[1],W[2]if W.k then z,ae=(F.s(W.k)-5)*W.w,cn[W.k]end
z=ab(z);h=h+z
if z~=0 then aQ[#aQ+1]={z,ae,#aQ}end
end
table.sort(aQ,function(v,J)if aZ(v[1])==aZ(J[1])then return v[3]<J[3]end;return aZ(v[1])>aZ(J[1])end)return ab(R(h,eX or 3,eS or 92)),aQ
end
F.calc=bb
function F.why(aQ,h)local o={}for f=1,N(h or 3,#aQ)do o[#o+1]=G(aQ[f][2])..(aQ[f][1]>0 and' +'or' -')..aZ(aQ[f][1])end
return table.concat(o,', ')end
local function ai(c)return b.Politics and b.Politics.getFame(c)or 0 end
F.fame=ai
function F.fameWord(c)local h=ai(c)return h>=50 and d('d ÌIöÇ')or h>=15 and d('EdÜViÇ e')or h>-15 and d('drAÉ=ö')or h>-50 and d('EdÜViÇ@]')or d('d ÌIÇ[')
end
function F.caught(...)return(j.F[4021]or j.cold(4021,function()return H,F,b,q,bb,ai end))(...)end
function F.talk(c,an,c0)local a=b.person;local p=ai(c)
return bb(an,{{k=5,w=5},{k=4,w=1},{p/4,p<0 and{'=WàÊ'}or{'yOWàÊ'}},{F.has('charm')and 10 or 0,{' '}},{(c0 or 0)/3,{''}},{b.Items and b.Items.hasItem(4)and 4 or 0,{'ö'}},
{H.trait(a,'scar')and-4 or 0,{''}},{H.trait(a,'record')and-4 or 0,{''}},},3,95)end
function F.scare(c,an)local a=b.person;local p=ai(c)return bb(an,{{k=1,w=4},{k=5,w=2},{-p/3,p<0 and{'=WàÊ'}or{'dWMö@yå'}},
{(b.Street and b.Street.get().rep or 0)/3,{'ëÙù'}},{H.craftLevel(a,24)/8,{''}},{H.trait(a,'scar')and 6 or 0,{''}},{F.has('glare')and 12 or 0,{'Á '}},},3,95)end
function F.fight(an,e2)
local a=b.person
return bb(an,{{k=1,w=4},{k=3,w=3},{k=2,w=2},{H.craftLevel(a,24)/4,{''}},{a.inj and-15 or 0,{''}},e2},4,94)end
function F.run(an)return bb(an,{{k=3,w=4},{k=2,w=4},{b.Maim and(b.Maim.has(b.person,'blind')and-40 or b.Maim.has(b.person,'leg')and-25)or 0,{''}},{H.trait(b.person,'lame')and-20 or 0,{''}}},5,95)end
function F.sneak(an)return bb(an,{{k=3,w=5},{k=6,w=3},{F.has('soft')and 12 or 0,{' '}},{H.trait(b.person,'lame')and-8 or 0,{''}}},5,95)end
function F.prey()local a=b.person
return ab(R(100-(F.s(5)-5)*9-(F.s(1)-5)*6-(F.s(6)-5)*4-H.craftLevel(a,24)/3-(b.Street and b.Street.get().rep or 0)/2+(H.age(a)>=60 and 20 or 0),20,190)*(F.has('sense')and 0.6 or 1))
end
function F.hit(h)return X(100)<=h end
local dV=3
function F.cap(f)local az=H.age(b.person)local h=N(10,bk()[f]+dV)if f<=3 then h=h-B(0,P((az-42)/8))elseif f==6 then h=h-B(0,P((az-55)/10))end
return B(2,h)end
local function c_(f,al,h)b.log(h>al and d('Ğ ')or d('Ğ“'),H.statNames()[f]..': '..al..' â†’ '..h..'.')end
function F.grow(f,cT)local a=b.person
if not a or not a.stats then return false end
local al=a.stats[f];I.d[f]=ac()if al>=F.cap(f)then I.p[f]=N(I.p[f],60);return false end
I.p[f]=I.p[f]+B(1,ab(cT))if I.p[f]>=100 then I.p[f]=0;a.stats[f]=al+1;c_(f,al,al+1);return true end
return false
end
function F.sink(f,cT)local a=b.person
local al=a.stats[f]I.p[f]=I.p[f]-cT
if I.p[f]<0 then
if al>2 then I.p[f]=70;a.stats[f]=al-1;c_(f,al,al-1);return true end
I.p[f]=0
end
return false
end
function F.step(f)local a=b.person
local az=H.age(a)
local h=(12-a.stats[f])*0.9
if f<=3 then h=h*(az<30 and 1.2 or az<45 and 1 or az<60 and 0.65 or 0.4)end
if(a.illness or 0)>0 or a.inj then h=h*0.4 end
return B(1,ab(h))end
local bX={{{'Ğ“  '},{'Ğ“WJdILØGìBuBX^DM Ã&ù.'},16},
{{'Ğ‘ÏPéÅÜeê'},{'÷yAò^@EáFJCŞÊU.'},18},{{'Ğ¢&qğ'},{'Ğ¢AíPFNÁhİğ.'},14},
{{'ş&AAsê'},{'Ğ˜*BĞPSrÕGĞ¢LIÄ =NFst.'},8},{{'Ğ¢QJÎhÅé'},{'ÛWòñG÷zïAFwJ yLï[.'},8},
{{'øöÈBùj'},{'÷eèoÔPW+ZABH^GıHPÁ ÑwtW+Z Bj.'},8},}function F.train(f)local a=b.person
if I.t==ac()then b.err=d('øBÏ~ QMfODÔPEó');return false end
if a.inj and f<=3 then b.err=d('÷=JBÄMCO.');return false end
if a.energy<bX[f][3]+10 then b.err=d('øNWZGÛMÌ.');return false end
if a.stats[f]>=F.cap(f)then b.err=d('Ğ­wÊ*+SGıJCçEKLQ.');I.d[f]=ac()end
if not b.Week.spend(60)then return false end
return j.tx(function()I.t=ac();a.energy=a.energy-bX[f][3]local h=F.step(f)if f==4 then I.bk=I.bk+1 end
if f<=2 then a.satiety=B(0,a.satiety-5)end
F.xp(3);F.said=G(bX[f][2])..(F.grow(f,h)and' '..H.statNames()[f]..d(' Á!')or'')
return true
end)end
function F.read(h)I.bk=I.bk+(h or 1)end
function F.knows()local a=b.person
local h=B(F.s(4)*10+(F.has('trade')and 15 or 0),F.s(4)*6+N(40,I.bk*2),H.craftLevel(a,9)*2+30,H.craftLevel(a,11)*2+30)return h>=70 and B(5,45-ab((h-70)*0.8))or nil
end
function F.guess(h,cX)local D=F.knows()if not D then return nil end
local bI=h*(100+(b.roll(cX or 1,977,2*D+1)-D-1)/2)/100
local W=bI>=400 and 50 or bI>=80 and 10 or bI>=20 and 5 or 1
return B(1,ab(bI*(100-D/2)/100/W)*W),B(2,ab(bI*(100+D/2)/100/W)*W)
end
function F.birthday(a)local az=a.age or H.age(a);bk()local function aV(f,bd,eK)if az>=bd and(az-bd)%eK==0 then
if ac()-(I.d[f]or 0)<60 and X(2)==1 then b.log(d('Ğ“'),H.statNames()[f]..d('f~ XDZAL+ŞOU.'));return end
if a.stats[f]>2 then local al=a.stats[f];a.stats[f]=al-1;c_(f,al,al-1)end
end
end
aV(1,46,4);aV(2,48,4);aV(3,50,5);aV(6,58,6);aV(4,74,6)end
local function a2(a)if not a.alive or not a.stats then return end
bk()if(a.illness or 0)>=2 then F.sink(1,12);F.sink(2,18)end
for w,D in ipairs(a.ail or{})do if(D.s or 1)>=2 then F.sink(2,6);F.sink(1,4);break end end
if a.satiety<12 then F.sink(1,8)end
for f=1,6 do if a.stats[f]>bk()[f]and ac()-(I.d[f]or 0)>(f<=3 and 70 or 180)then F.sink(f,f<=3 and 5 or 2)end end
end
local eb={{'ÅFêFHFd dö['},{'~HDFÏDØFYC'},{'jğFTÎFéFÌÎh'},
{'CVÇF=NCùUFÁ'},{'j CXîÊöqC=êö'},{'KîA OFUCÙ'}}local function eG(L)local a=b.person
local cL=H.statNames()for f=1,6 do
b.card(8,L,464,70)b.bold(18,L+5,cL[f]..' '..a.stats[f],190,19)b.text(206,L+7,a.stats[f]>=F.cap(f)and d('')or d(' ')..F.cap(f),90,16)b.text(300,L+7,G(bX[f][1]),166,15,true)
b.box(18,L+32,270,12);b.ink(20,L+34,P(266*R(I.p[f],0,100)/100),8)b.text(18,L+48,G(eb[f]),272,14)b.btn(300,L+28,166,39,a.stats[f]>=F.cap(f)and d('À')or'+'..F.step(f)..'%',function()F.train(f)end)L=L+72
end
b.wrap(F.said or d('Ğ P@UF1ôdGĞ¢SEàN X NFYÕhAY~.'),L+2,444,20,2)
end
local function ez(L)local a,cL=b.person,H.statNames()local v,J=b.pager(610,#co,6)for f=v,J do
local l=co[f];local cP=I.k[l[1]]b.card(8,L,464,62,function()F.learn(l)end)if cP then b.box(11,L+3,458,56);b.box(12,L+4,456,54)end
b.bold(20,L+7,(cP and'â— 'or'â—‹ ')..G(l[4]),270,20)
b.text(296,L+9,cP and d('')or cL[l[2]]..' '..a.stats[l[2]]..'/'..l[3],168,16)b.text(20,L+35,G(l[5]),440,16)L=L+66
end
end
local function et(...)return(j.F[4022]or j.cold(4022,function()return d,F,b,ez,eG,P,N end))(...)end
j.reg('odds',{reset=function()I=b0();F.said=nil end,week_end=a2,
extra=function()return I end,setExtra=function(y)I=b0();for f,z in pairs(y or{})do I[f]=z end end,deal_cards=function(as)as[#as+1]={d('Ğ MfHUI')..F.level()..(I.f>0 and d('ãRVCU!')or''),function()F.said=nil;b.open('train',I.f>0 and 2 or 1)end}end,
screens={train=et},})
end
do
local b=j.V
local P,N,B,ab,R=j.math.fl,j.math.min,j.math.max,j.math.round,j.math.clamp
local d=b.L
local q,Z,ar,H,aa,m=b.World,b.Civic,b.Know,b.Hero,b.Items,b.Scene
if not m then return end
local X,bN=m.dice,m.say
local s={p=nil,kids={},kin={},want=false,due=nil,gap=20,gen=1,sel=1,debt=0}b.Family=s
local dX={{'Ğ˜'},{'ÀÁ'},{'Ğ•'},{'Ğ¯'},{'Ğ›'},{'Ğ¢Ñ„'},{'Ğœ'},{'Ğ“'}}local dU={{'õ'},{'ø'},{'÷Ñ„'},{'ş'},{'Ğ—'},{'Ğ'},{'õ'},{'Ğ›'}}
local function G(z)return d(z[1],z[2])end
local function ac()return b.elapsed or 0 end
function s.kidAge(f)return P((ac()-f.b)/365)end
local function b_(y)return b.year-y.by end
local function fq(ae,aK)local e=ae:match('%S+$')or''if b.ru then
local an=e:gsub('Ğ°$','')
if an:match('Ğ¾Ğ²$')or an:match('ĞµĞ²$')or an:match('Ñ‘Ğ²$')or an:match('Ğ¸Ğ½$')then e=aK and an..'Ğ°'or an end
local df=e:match('^(.*)ÑĞºĞ¸Ğ¹$')or e:match('^(.*)ÑĞºĞ°Ñ$')if df then e=df..(aK and'ÑĞºĞ°Ñ'or'ÑĞºĞ¸Ğ¹')end
end
return e
end
s.surname=fq
local function bD()local a=b.person;return a.housing~='none'and a.homeCid==q.S(b.hero)and q.S(b.hero)or nil end
function s.together()return s.p and s.p.st>=2 and s.p.cid==q.S(b.hero)end
local function bP()local C={};for w,f in ipairs(s.kids)do if not f.away then C[#C+1]=f end end;return C end
s.atHome=bP
m.ext.love=function(w,z)if s.p then s.p.love=R(s.p.love+z,0,100);return d('Ğ‘ÙáI')..(z>0 and'+'or'')..z..'.'end end
m.ext.bond=function(w,z,v)local f=s.kids[v.k or 0];if f then f.bond=R(f.bond+z,0,100);return f.n..d('fÙáI')..(z>0 and'+'or'')..z..'.'end end
m.ext.kidcraft=function(w,z,v)local f=s.kids[v.k or 0];if f then f.craft=z end end
m.ext.kidedu=function(w,z,v)local f=s.kids[v.k or 0];if f then f.edu=B(f.edu or 1,z)end end
m.ext.away=function(w,w,v)local f=s.kids[v.k or 0];if f then f.away=true end end
function s.canCourt(au)local a=b.person
return not s.p and au.trust>=45 and H.age(a)>=18 and math.abs(au.age-H.age(a))<=20
end
function s.court(...)return(j.F[4023]or j.cold(4023,function()return j,s,H,d,m,b,R,X,ac,bN end))(...)end
local function dA(ff)local l=s.p
if not l then return end
local h=l.n
s.p,s.due,s.want=nil,nil,false
for w,k in ipairs(ar.contacts)do if k.name==h then k.trust=N(k.trust or 14,25)end end
b.log(d('÷'),h..': '..ff)
end
local function ef(aK,ci,ae)local S,x=b.day,b.current()local f={n=ae,f=aK,b=ac()-ci*365,by=b.year-ci,m=x,d=N(S,28),bond=ci>0 and 35 or 60,done=ci,edu=1}s.kids[#s.kids+1]=f
s.due,s.want=nil,false
b.log(d('÷'),d('õWtCLIÃI')..ae..'.')
return#s.kids
end
local function dG(aK,g)return G((aK and dU or dX)[(g-1)%8+1])end
local function cC(aK,bd)for g=0,7 do
local h,c1=dG(aK,bd+g),false
for w,f in ipairs(s.kids)do c1=c1 or f.n==h end
if not c1 then return h end
end
return dG(aK,bd)
end
s.freeName=cC
local function fA(...)return(j.F[4024]or j.cold(4024,function()return s,ar,d,m,b,q,R end))(...)end
m.later('love_first:must wedding:must quarrel_money quarrel_time partner_ill partner_offer partner_day leaving:must:quiet expecting:must born:must adopt:must:quiet k1 k3 k5 k7 k9 k11 k13 k15 k18 k_letter k_help kin_ill kin_parcel kin_help kin_dead:must kin_house:must:quiet',103,function()return s,aa,d,m,b,ef,R,X,P,cC,dA,B,ac,bN,fA end)function s.cure(h,ej)for w,f in ipairs(s.kin)do if f.n==h then f.sick=X(100)>ej and ac()+20+X(30)or nil end end
end
function s.weekCost()local k=0
for w,f in ipairs(bP())do local v=s.kidAge(f);k=k+(v<7 and 2 or v<16 and 3 or 1)end
return k
end
function s.weekIncome()
local l=s.p
if not l or l.st<2 then return 0 end
local cu=false
for w,f in ipairs(bP())do if s.kidAge(f)<3 then cu=true end end
local fz=Z.meanWeeklyWage(q.Cities()[l.cid])or 20
if b.Kin.s.nan then cu=false end
return cu and 0 or B(1,ab(fz*0.2))end
local d1={1,3,5,7,9,11,13,15,18}
local d2={'quarrel_money','quarrel_time','partner_ill','partner_offer','partner_day'}local function a2(a,T)if not a.alive then return end
local l=s.p
local dl,bo=s.weekCost(),s.weekIncome()a.cash=a.cash+bo
local cR=N(a.cash,dl);a.cash=a.cash-cR
if T then T.family=(T.family or 0)+bo-cR end
if cR<dl then
for w,f in ipairs(bP())do f.bond=B(0,f.bond-3)end
if l then l.love=B(0,l.love-3)end
a.stress=R((a.stress or 0)+6,0,100)if T then T.note=d('ıNRCQZEÆ+qy.')end
end
if l then
local dv=ac()-(l.seen or 0)local dg=l.cid~=q.S(b.hero)if dv>21 or(dg and dv>10)then l.love=B(0,l.love-(dg and 3 or 2))elseif l.st>=2 and l.love<90 then l.love=l.love+1 end
if l.love<=12 and m.push('leaving',{n=l.n:match('^%S+')or l.n,f=l.f,c=l.cid})then return end
if l.st==2 and l.love>=75 and not l.asked and s.together()and m.push('wedding',{n=l.n:match('^%S+')or l.n,f=l.f})then l.asked=ac();return end
if l.asked and ac()-l.asked>120 then l.asked=nil end
end
if s.due and ac()>=s.due and(not l or s.together())then
s.due=nil
if m.push('born',{f=X(2)==1,i=X(8)})then return end
s.due=ac()end
for g,f in ipairs(s.kids)do
local v=s.kidAge(f)for w,ah in ipairs(d1)do
if v>=ah and f.done<ah and not f.away then
f.done=ah
if v<=ah+1 and m.push('k'..ah,{n=f.n,f=f.f,k=g})then return end
end
end
end
if ac()<s.gap then return end
local aj={}if s.together()then for w,e in ipairs(d2)do aj[#aj+1]={e,{n=l.n:match('^%S+')or l.n,f=l.f}}end end
for g,f in ipairs(s.kids)do
if f.away and s.kidAge(f)>=18 then aj[#aj+1]={(f.bond>=60 and a.cash<40)and'k_help'or'k_letter',{n=f.n,f=f.f,k=g}}end
end
for w,f in ipairs(s.kin)do
if not f.sick then
local aV=b_(f)>=62
aj[#aj+1]={aV and X(2)==1 and'kin_ill'or X(2)==1 and'kin_parcel'or'kin_help',{n=f.n,f=f.f,c=a.home}}end
end
if#aj>0 and X(3)==1 then
local D=aj[X(#aj)]if D[1]~=s.last and m.push(D[1],D[2])then s.last=D[1];s.gap=ac()+26+X(24)end
end
end
local function e1(a)local l=s.p
if l and s.want and not s.due and s.together()and l.love>=50 and(l.f and true or false)~=(a.sex==2)then
if B(l.f and b_(l)or 0,a.sex==2 and H.age(a)or 0)<45 and X(4)==1 then
s.due=ac()+250+X(25);s.want=false
m.push('expecting',{n=l.n:match('^%S+')or l.n,f=l.f})end
end
for g=#s.kin,1,-1 do
local f=s.kin[g]local v=b_(f)if(f.sick and ac()>=f.sick)or(v>=70 and X(1000)<=(v-66)*2)then
if not m.push('kin_dead',{n=f.n,f=f.f,c=a.home})then break end
table.remove(s.kin,g)
if#s.kin==0 then
a.noKin=true
m.push('kin_house',{c=a.home})aa.syncHousing()end
break
end
end
end
function s.heirs()local C={}for g,f in ipairs(s.kids)do if s.kidAge(f)>=1 then C[#C+1]=g end end
table.sort(C,function(v,J)return s.kids[v].b<s.kids[J].b end)
return C
end
local d8={{''},{'Á '},{' '}}local function e9(...)return(j.F[4025]or j.cold(4025,function()return j,s,aa,d,b,q,R,P,bD,dA,B,ac end))(...)end
local function eu(...)return(j.F[4026]or j.cold(4026,function()return j,s,d,d8,m,G,b,q,b_,R,X,P,cC,bD,B,N,ac,e9 end))(...)end
local function aw()s.p,s.kids,s.kin,s.want,s.due,s.gap,s.gen,s.sel,s.last,s.adoptDay,s.mon=nil,{},{},false,nil,20,1,1,nil,nil,nil
end
function s.begin(a)
aw()m.rng=1+(b.seed*7+11)%99991
if a.noKin then return end
local az=H.age(a)for g,p in ipairs({true,false})do
local v=az+19+X(14)if v<78 and not(a.noDad and not p)then s.kin[#s.kin+1]={n=p and d('Ğœ')or d('úù'),f=p,by=b.year-v}end
end
end
j.reg('family',{reset=aw,week_end=a2,day_step=function(a)local x=b.current()if s.mon~=x then if s.mon then e1(a)end;s.mon=x end
end,extra=function()return{p=s.p,k=s.kids,o=s.kin,w=s.want,d=s.due,g=s.gap,n=s.gen,l=s.last,a=s.adoptDay,m=s.mon}end,
setExtra=function(y)aw()s.p,s.kids,s.kin,s.want,s.due=y.p,y.k or{},y.o or{},y.w or false,y.d
s.gap,s.gen,s.last,s.adoptDay,s.mon=y.g or(b.elapsed or 0)+20,y.n or 1,y.l,y.a,y.m
if not y.o and b.person and(b.elapsed or 0)>0 then s.begin(b.person)end
end,deal_cards=function(as)local l,h=s.p,#bP()as[#as+1]={d('÷: ')..(l and l.n..(h>0 and d('FN@^f')..h or'')or h>0 and d('N@^f')..h or#s.kin>0 and d('')or d('Kí&Ú')),b.go('family')}
end,screens={family=eu},})
end
do
local b=j.V
local P,N,B,ab,R=j.math.fl,j.math.min,j.math.max,j.math.round,j.math.clamp
local d=b.L
local q,H,aa,ea,m=b.World,b.Hero,b.Items,b.Store,b.Scene
if not m then return end
local X=m.dice
local function G(z)return d(z[1],z[2])end
local E={gap=30,mon=nil,workDay=-1,free=300}b.Home=E
local cq={{'stove',{'ú'},24,{'  +5  ,  '}},{'garden',{'úeq'},16,{'è*EéI2*íR+SöPİàVö'}},
{'furn',{'ĞœSI ZùV'},22,{' ù +20%'}},{'power',{'Ğ­zÃØ'},40,{'  :  +2  '},1900},{'pipes',{'õ~ä~qÊ='},46,{' +2  ö,  -1  '},1885},
}E.UP=cq
local cl,c8,dY=12,6,4
E.MAX_ROOMS=cl
local dc={{'bed',{'÷'},14,{' :  +4  '}},{'kitchen',{'ş'},20,{' :  +5  '}},
{'living',{'Ğ“'},18,{' :  +2  '}},{'books',{'Ğ‘'},28,{'  +1  ö  ö,  '}},
{'work',{'Ğœ'},48,{'L&hsOXé*EÊt tÌ'}},{'nursery',{'ı'},30,{'   +1  ö'}},{'gym',{'÷'},30,{' +1  ö,  -1  '}},
{'office',{'ş'},36,{' +1  ö,  Ñ   '}},{'rent',{'ş^QBZù'},26,{'Zù*QM TöR+SöFEAK]'}},
{'dorm',{'ş'},34,{'NCğ:@~PriBOBçF]ÍD'}},{'shop',{'Ğœ'},70,{'UBKèoFçELÄhÑ;PÍç^ÜeCQÇÍç'},true},
{'plant',{'Ğ¦'},95,{'UBK*H~DØFçELÄhÑ; :RDHUC-2'},true},{'bath',{'Ğ‘'},36,{'LÄ -3 TPL;ÒçELÄhÑ'},true,nil,true},
{'garage',{'Ğ“'},55,{'oRCöFtuPØC;ÒçELÄhÑ'},true,1905,true},}E.ROOMS=dc
local by={}for w,W in ipairs(dc)do by[W[1]]=W end
function E.roomName(f)return f=='empty'and d('ÀDİ^Q')or G(by[f][2])end
function E.total(t)local h=0;for w,p in ipairs(E.rooms(t))do h=h+#p end;return h end
function E.count(t,aC)local h=0;for w,p in ipairs(E.rooms(t))do for w,f in ipairs(p)do if f==aC then h=h+1 end end end;return h end
function E.shape(t)local o={};for f,p in ipairs(E.rooms(t))do o[f]=#p end;return o end
local function fm(...)return(j.F[4027]or j.cold(4027,function()return cl,c8 end))(...)end
function E.rooms(...)return(j.F[4028]or j.cold(4028,function()return b,fm end))(...)end
local bx={rent=0.42,dorm=0.66,shop=0.72,plant=0.8}function E.ownRooms(t)local h=0;for w,p in ipairs(E.rooms(t))do for w,f in ipairs(p)do if not bx[f]then h=h+1 end end end;return h end
function E.roomIncome(...)return(j.F[4029]or j.cold(4029,function()return E,aa,bx,B,ab end))(...)end
local function cU(t,aH)
local a=b.person
if t.cond<4 then b.err=d('÷=JBtu:Wá&C^B&C4.');return false end
if a.cash<aH then b.err=d('ø  ')..b.dollars(aH-a.cash)..'.';return false end
return true
end
function E.setRoom(...)return(j.F[4030]or j.cold(4030,function()return j,E,d,bx,by,b,R,cU end))(...)end
function E.allLet(t,aC)local h=0
for w,p in ipairs(E.rooms(t))do for w,f in ipairs(p)do if not bx[f]then h=h+1 end end end
local aH=h*by[aC][3]return h,aH,function()
if not cU(t,aH)then return false end
return j.tx(function()b.person.cash=b.person.cash-aH
for w,p in ipairs(t.r)do for k,f in ipairs(p)do if not bx[f]then p[k]=aC end end end
return true
end)end
end
function E.canAdd(t,p)local W=E.rooms(t)if not b.Market.hasYard(t)or E.total(t)>=cl then return false end
if p==#W+1 then return p<=dY end
return W[p]~=nil and#W[p]<(p==1 and c8 or#W[p-1])end
function E.addCost(c,p)return B(16,ab((aa.homePrice(q.Cities()[c])or 300)*(p>1 and 0.19 or 0.22)))end
function E.addRoom(t,c,p)local aH=E.addCost(c,p)
if not E.canAdd(t,p)or not cU(t,aH)then return false end
return j.tx(function()b.person.cash=b.person.cash-aH
local W=E.rooms(t)W[p]=W[p]or{}W[p][#W[p]+1]='empty't.f=(t.f or 1)+0.18
t.upkeep=(t.upkeep or 4)+1
b.log(d('ı'),(p>1 and d('øVİ^QB=ñFÏE')or d('ÀzDHíXVF^Q '))..E.total(t)..'.')
if b.Town then b.Town.touch()end
return true
end)end
function E.upName(af,c)if af[1]=='stove'then return b.modernTown(c)and d('Ğ‘QAXU')or d('ø ')end
if af[1]=='garden'and b.modernTown(c)then return d('÷  ù')end
if af[1]=='power'and b.year>=1945 then return d('øV*H~T')end
return G(af[2])end
function E.target()local c=q.S(b.hero)if not c then return nil end
for w,t in ipairs(aa.props(c))do if t==b.estate then return t,c end end
return E.here()
end
function E.here()local a,c=b.person,q.S(b.hero)local t=c and aa.ownedHome[c]if t and not t.tenant and a.housing=='own'then return t,c end
end
function E.has(t,f)return t~=nil and E.count(t,f)>0 end
local function at(t,f)return t and(t.up and t.up[f]or by[f]and E.count(t,f)>0)end
local function dP(a)local a1,bF=4,0
for k,z in pairs(a.crafts or{})do if z>bF then a1,bF=k,z end end
return a1,bF
end
function E.buildKey(f)for g,af in ipairs(cq)do if af[1]==f then return E.build(g)end end end
function E.build(...)return(j.F[4031]or j.cold(4031,function()return j,E,d,cq,b,R,at end))(...)end
function E.evening(...)return(j.F[4032]or j.cold(4032,function()return j,H,E,d,b,X,P,at,dP end))(...)end
m.ext.cond=function(w,z)local t=E.here();if t then t.cond=R(t.cond+z,1,10);return d('ı ')..(z>0 and'+'or'')..z..'.'end end
m.later('leak mice wall lodger orchard guests',104,function()return d,m,b,X end)local function a2(a,T)for w,D in ipairs(aa.allProps())do
local c,t=D[1],D[2]local o=q.Cities()[c]if not t.tenant and t.cond>=3 then
local h=E.roomIncome(t,o)if h>0 then
a.cash=a.cash+h;t.wear=(t.wear or 0)+1
if T then T.earned=T.earned+h end
end
end
if at(t,'garden')and b.current()>=5 and b.current()<=10 and c==q.S(b.hero)then
local aJ=ea.swapActiveTown(c)if(aJ.locker[1]or 0)<12 then aJ.locker[1]=(aJ.locker[1]or 0)+2;aJ.dirty=true end
end
end
local t=E.here()if t then
local dM=E.count(t,'books')
if dM>0 then local k,bF=dP(a);if bF>0 then H.gainCraft(a,k,N(2,dM))end end
if at(t,'gym')then H.heal(a,1)end
if at(t,'office')then H.gainCraft(a,16,1)end
if at(t,'stove')and(b.current()>=11 or b.current()<=3)then H.heal(a,1)end
if at(t,'pipes')then H.heal(a,2)end
if at(t,'nursery')and b.Family then for w,f in ipairs(b.Family.atHome())do f.bond=N(100,f.bond+1)end end
end
if(b.elapsed or 0)<E.gap then return end
local aj={}if t then
aj={'mice','wall'}if t.cond<=7 then aj[#aj+1]='leak';aj[#aj+1]='leak'end
if at(t,'rent')then aj[#aj+1]='lodger'end
if at(t,'garden')and(b.current()==9 or b.current()==8)then aj[#aj+1]='orchard';aj[#aj+1]='orchard'end
end
if a.cash>=600 and q.S(b.hero)then aj[#aj+1]='guests'end
if#aj>0 and X(3)==1 then
local f=aj[X(#aj)]
if f~=E.last and m.push(f,{})then E.last=f;E.gap=(b.elapsed or 0)+35+X(30)end
end
end
function E.monthTax(a)local cA=-1
cA=cA+#aa.allProps()return B(0,ab((a.cash-E.free)*0.015))+B(0,cA)*4
end
local function bm(a,T)
local t=E.here()if t then
if at(t,'stove')and(b.current()>=11 or b.current()<=3)then a.energy=N(100,a.energy+5)end
if at(t,'bed')then a.energy=N(100,a.energy+4)end
if at(t,'kitchen')then a.satiety=N(100,a.satiety+5)end
if at(t,'living')then a.mood=N(100,(a.mood or 60)+2)end
if at(t,'gym')then a.stress=B(0,(a.stress or 0)-1)end
if at(t,'plant')then a.mood=B(0,(a.mood or 60)-2)end
if at(t,'power')then a.mood=N(100,(a.mood or 60)+2)end
if at(t,'pipes')then a.stress=B(0,(a.stress or 0)-1)end
if at(t,'bath')then a.stress=B(0,(a.stress or 0)-3)end
end
local x=b.current()if E.mon~=x then
if E.mon then
local bQ=N(a.cash,E.monthTax(a))if bQ>0 then a.cash=a.cash-bQ;if T then T.tax=(T.tax or 0)+bQ end end
end
E.mon=x
end
end
local function ex()local t,c=E.target()if not t then b.screen=q.S(b.hero)and'housing'or'map';return end
b.House.screen(t,c)end
local function aw()E.gap,E.mon,E.workDay,E.last=30,nil,-1,nil end
j.reg('home',{reset=aw,day_step=bm,week_end=a2,extra=function()local bh={}for c,t in pairs(aa.ownedHome)do if t.up then bh[c]=t.up end end
return{u=bh,g=E.gap,m=E.mon,w=E.workDay,l=E.last}end,setExtra=function(y)aw()for c,bh in pairs(y.u or{})do if aa.ownedHome[c]then aa.ownedHome[c].up=bh end end
E.gap,E.mon,E.workDay,E.last=y.g or(b.elapsed or 0)+30,y.m,y.w or-1,y.l
end,screens={home_up=ex},})
end
do
local b=j.V
local P,N,B,ab,R=j.math.fl,j.math.min,j.math.max,j.math.round,j.math.clamp
local d,ay=b.L,b.roll
local q,Z,ar,H,aa=b.World,b.Civic,b.Know,b.Hero,b.Items
local function G(z)return d(z[1],z[2])end
local aR,dd=6,6
local aF=aR*dd
local r={own={},fix={},cid=nil,d=1,sel=nil,mode=nil}b.Town=r
local a_={}local function ac()return b.elapsed or 0 end
local function bs()a_={};b.dirty=true end
r.touch=bs
local bW={[1]={'Ğ¨'},[2]={'õĞ£Ğ—'},[3]={'Ğ‘ù'},[4]={'Àù'},[5]={'Ğ'},[6]={'õ'},
[7]={'ı'},[8]={'Ğ¢'},[9]={'À'},[10]={'À'},[11]={'À'},[12]={'Ğœ'},[13]={'Ğ—'},[14]={'ĞÑ'},[15]={'÷ù'},[16]={'õ'},[17]={'ú'},[18]={'÷'},
[19]={'Ğœ'},[20]={'ş'},[21]={'Ğ '},[22]={'Ğ '},[23]={'Àö'},hall={'Ğ '},bank={'Ğ‘'},flat={'ş'},bc={'úÑ„'},sq={'÷'},club={'ş'},park={'À'},church={'÷'},
}local cm={{'park',{'À'},-4,5,{' +1'}},{1,{'Ğ¨'},-6,7,{'YBÜe'}},{3,{'Ğ‘ù'},-8,7,{'ù +1'}},{4,{'Ğ£DérÙù'},-6,4,{' +1'}},
{11,{'Àæ=ôD'},-5,5,{' +1'}},{'social',{'÷ùJ]CZÁ'},-6,0,{'OÍ+Î'}},{'homes',{'Ğ– '},24,5,{'VCÊå'}},{21,{'Ğ '},18,4,{'iVrİå'}},
{16,{'õ'},-6,5,{' +1'}},{17,{'ú'},-6,4,{' +1'}},{18,{'÷'},-3,0,{' +1'}},{15,{'Ğ­ù'},-8,5,{'NqD×ğ'},1885},
{22,{'Ğ '},-5,6,{'ù +1'}},{23,{'Àö'},-4,5,{'sXBEà'}},{10,{'À'},-3,3,{'KBÜe'}},{12,{'Ğœ'},-4,4,{'ÃIËB~M'}},
{2,{'Ğ£&ñMN'},-10,8,{'ØPPÜe'}},{'flat',{'Ğœ]éÊÎ@^'},30,6,{'VCÊå'}},{'bc',{'Ğ‘-ù'},40,2,{'uiq'},1925},
{13,{'Ğ—'},34,1,{'OXBA'}},{'sq',{'÷'},-2,3,{'TAAe'}},{9,{'À'},-1,2,{'YACÔ'}},}r.MUN=cm
local a5={}
for w,x in ipairs(cm)do a5[tostring(x[1])]=x end
r.MKEY=a5
function r.effect(c,x)local h=b.Politics.big(c,x[3])return G(x[5])..' Â· '..(h>0 and'+'or'')..b.Purse.short(h)..d('/')end
local bv={free={'À'},wood={'Ğ ÿ'},field={'ú'},ruin={'Ğ '},bld={'Ğ—'},house={'Ğ– '}}
function r.districts(o)return o.ghost and 1 or R(o.class or 1,1,4)end
r.LAND=bv
local function aW(c)local W=r.own[c];if not W then W={};r.own[c]=W end;return W end
local function dI(g)local C,a3={},g-1
local an,k,W=P(a3/aF)*aF,a3%aF%aR,P(a3%aF/aR)
for dp=-1,1 do for dn=-1,1 do
local v,J=k+dn,W+dp
if(dn~=0 or dp~=0)and v>=0 and v<aR and J>=0 and J<dd then C[#C+1]=an+J*aR+v+1 end
end end
return C
end
function r.plan(c)local k=a_[c]local bM=b.Past and P(b.Past.ruinLevel(c)/10)*10 or 0
if k and k.y==b.year and k.z==bM then return k end
local o=q.Cities()[c]local h=r.districts(o)*aF
k={y=b.year,n=h,z=bM,shown={},at={}}a_[c]=k
local aG=aW(c)local cF=b.Works and b.Works.gone[c]or{}local function bq(i,eL,am)local be=eL and aF or h
local e=ay(c*131+am,811,be)
for _=0,be-1 do
local g=(e+_*7-1)%be+1
if be%7==0 then g=(e+_-1)%be+1 end
if not k[g]and not aG[g]then k[g]=i;if i.k then k.at[i.k..':'..i.u]=g end;return g end
end
end
if not o.ghost then
bq({t='hall'},true,1);if not cF['church:1']then bq({t='church'},true,2)end
if o.class>=2 then bq({t='bank'},true,3);if not cF['park:1']then bq({t='park'},true,4)end;bq({t='club'},true,5)end
end
local ei=P(h*(o.class==1 and 0.42 or 0.5))local cS=0
local bp={}for f=1,23 do local Y=o.services and o.services[f]or o.business and o.business[f];if Y then bp[f]=Y.open-(b.Works and not Z.private(f)and select(2,b.Works.gains(c,f))or 0)end end
for af=1,24 do
for f=1,23 do
local Y=o.services and o.services[f]or o.business and o.business[f]local be=f==19 and 24 or f==20 and 12 or 5
if Y and not Y.built and af<=Y.count and af<=be and(af==1 or cS<ei)then
local aI=false
local aJ=cF[f..':'..af]local dJ=not aJ and bp[f]>0
if dJ then bp[f]=bp[f]-1 end
for w,p in ipairs(b.Biz and b.Biz.firms or{})do if p.cid==c and p.acqK==f and p.acqU==af then aI=true end end
if not aI and(af==1 and f<=12 or ay(c*17+f*100+af,816,100)>bM*0.7)then
k.shown[f]=(k.shown[f]or 0)+1
if aJ~='x'then bq({t='obj',k=f,u=af,open=dJ},af==1 and f~=13,f*100+af)end
cS=cS+1
end
end
end
end
local fc=o.d and o.d.poor and o.d.pop and o.d.poor/B(1,o.d.pop)or 0.3
local bh={};for S=1,h/aF do bh[S]=b.Ward and b.Ward.shift(c,S)or 0 end
for g=1,h do
if not k[g]then
local l=ay(c*977+g,812,100)local t=o.class==1 and 46 or 62
if o.ghost then k[g]={t=l<50 and'ruin'or'wood'}
elseif bM>0 and ay(c*29+g,817,100)<=bM*0.8 then k[g]={t='ruin'}elseif l<=t then k[g]={t='house',c=R(10-ay(c*13+g,813,6)-ab(fc*4)+ay(c+g*3,814,3)+bh[P((g-1)/aF)+1],1,10)}elseif l<=t+12 then k[g]={t='wood'}elseif l<=t+24 then k[g]={t='free'}
elseif l<=t+34 then k[g]={t='field'}else k[g]={t='ruin'}end
end
end
for g,i in pairs(aG)do if g<=h then k[g]=i.k=='alt'and{t=i.tt,c=i.cc}or{t='own',o=i}end end
return k
end
local function fn(c,p)if(p.acqK or 0)<=0 then return nil end
local aG,f,ah=aW(c),p.acqK,nil
for g,i in pairs(aG)do if i.f==p.id then if i.k~='firm'then return nil end;ah=g end end
local al=ah and aG[ah]if ah then aG[ah]=nil end
p.acqK=0;a_[c]=nil
local bJ=r.plan(c)p.acqK=f;if ah then aG[ah]=al end
a_[c]=nil
for g=1,bJ.n do local i=bJ[g];if i.t=='obj'and i.k==f and i.u==p.acqU then return g,ah end end
end
function r.settle(...)return(j.F[4033]or j.cold(4033,function()return aa,r,b,q,dI,aW,ay,fn,bs end))(...)end
function r.rank(c,f,af)local h=af
for am,z in pairs(b.Works and b.Works.gone[c]or{})do local v,J=am:match('^(%d+):(%d+)$');if z and tonumber(v)==f and tonumber(J)<af then h=h-1 end end
return h
end
function r.grade(c,f,af)local o=q.Cities()[c]
local dN=b.Works and b.Works.gone[c]and b.Works.gone[c][f..':'..af]if dN then return B(1,7-ay(c*7+f*31+af,821,3)-P((ac()-(tonumber(dN)or 0))/130)),b.year end
local aG=af
if not Z.private(f)then af=r.rank(c,f,af)end
local w,Y,b5=Z.condition(o,f,af)
Y=Y or 5
if not b5 and not Z.private(f)and not o.ghost then
Y=Y-ay(c*7+f*31+af,821,4)+1
if b.Mayor then for w,dB in ipairs(b.Mayor.LINES)do for w,l in ipairs(dB[4]or{})do if l==f then Y=Y-P(B(0,100-b.Mayor.level(c,dB[1]))/40)end end end end
local g=b.Ward and r.plan(c).at[f..':'..aG]
if g then Y=Y+ab(b.Ward.shift(c,b.Ward.of(g))*0.7)end
Y=R(Y,1,10)end
local bm=r.fix[c]and r.fix[c][f..':'..af]if bm and not b5 then Y=N(10,Y+B(0,4-P((ac()-bm)/180)))end
return Y,b5
end
local function c6(Y)return Y>=9 and d('')or Y>=7 and d('')or Y>=5 and d('')or Y>=3 and d('')or d('')
end
r.word=c6
local function bH(c)return b.Politics and b.Politics.mayorCid==c end
function r.fixCost(c,f,Y)return b.Politics.big(c,8+(10-Y)*b.Works.wage(c)*((f==2 or f==3 or f>=14)and 0.8 or 0.5))end
function r.repair(...)return(j.F[4034]or j.cold(4034,function()return j,Z,d,r,b,bH,ac,bs end))(...)end
function r.revenue(c)local h=0
for w,i in pairs(r.own[c]or{})do if i.k=='m'and not i.w then h=h+b.Politics.big(c,a5[i.s][3])end end
return h
end
function r.store(p)for w,i in pairs(r.own[p.cid]or{})do if i.k=='store'and i.f==p.id and not i.w then return true end end
return false
end
local function c7(c)return aa.homePrice(q.Cities()[c])or 400 end
function r.far(c,g)if g>aF then return nil end
local k=r.plan(c)if not k.hall then for _=1,aF do if k[_]and k[_].t=='hall'then k.hall=_;break end end;k.hall=k.hall or 15 end
local v,J=g-1,k.hall-1
return B(math.abs(v%aR-J%aR),math.abs(P(v/aR)-P(J/aR)))end
local d_,d7={60,28,12,4,1.8},{0.7,1,1.7,3,4.5,7}function r.near(c,g)local h=r.far(c,g);return h and d_[R(h,1,5)]or 1 end
function r.land(c,g)return c7(c)*0.045*b.Ward.land(c,g)*r.near(c,g)*(d7[q.Cities()[c].class or 1]or 1)end
function r.address(c,g)return 1+(({[60]=0.6,[28]=0.4,[12]=0.2,[4]=0.1})[r.near(c,g)]or 0)end
function r.landPrice(c,g)local i=r.plan(c)[g]local e=({free=1,field=1.3,wood=1.1,ruin=0.8,house=1})[i.t]return e and B(8,ab(r.land(c,g)*e+(i.t=='house'and c7(c)*b.Ward.land(c,g)*(0.12+0.04*(i.c or 5))or 0)))
end
local ca
function r.firmNear(c,g)local aG=r.own[c]or{}for w,_ in ipairs(dI(g))do
local i=aG[_]if i and i.f and(i.k=='firm'or i.k=='shop'or i.k=='store')then
for h,p in ipairs(b.Biz.firms)do if p.id==i.f and not b.Biz.retail(p)and not p.illegal and p.cond>0 then return p,h end end
end
end
end
ca=r.firmNear
function r.buyLand(...)return(j.F[4035]or j.cold(4035,function()return j,d,r,b,q,aW,bs end))(...)end
local function cE(dw,aU)return b.Works.start(dw,aU or b.Works.offers(dw)[2])end
function r.clearLand(c,g,aU)local i=aW(c)[g]if not i or i.w or i.k=='lot'and not i.b or not({lot=1,rent=1,home=1,store=1,shop=1,block=1})[i.k]then return false end
return cE(b.Works.plan(c,g,'raze',nil,'me'),aU)
end
function r.buildCost(c,ax,p)if ax=='shop'then return b.Biz.upgradeCost(p)elseif ax=='store'then return 220*(p and b.Biz.size(p)or 1)elseif ax:sub(1,2)=='g:'then return b.Block.price(c,ax)elseif ax=='home'then return ab(c7(c)*0.75)else return b.Block.price(c,'rent')end
end
function r.shopsPlanned(p)local h=0
for w,i in pairs(r.own[p.cid]or{})do if i.k=='shop'and i.f==p.id and i.w then h=h+1 end end
return h
end
function r.canBuild(c,g,ax)local i=aW(c)[g]if not i or i.k~='lot'then return false end
if i.b then return false,d('÷=JBODMCDé.')end
local p=(ax=='shop'or ax=='store')and ca(c,g)if(ax=='shop'or ax=='store')and not p then return false,d('Ğ ^RNPÏEs~.')end
if ax=='shop'and b.Plant.total(p)+r.shopsPlanned(p)+(p.b and 1 or 0)>=b.Plant.limit(p)then return false,d('Ğ‘çCKÿUhs~RCKN.')end
return true
end
function r.build(c,g,ax,aU)local ak,x=r.canBuild(c,g,ax)if not ak then return false,x end
return cE(b.Works.plan(c,g,'build',ax,'me'),aU)end
function r.sellLot(c,g)local i=aW(c)[g]if not i or i.w or i.add or(i.k~='lot'and i.k~='rent'and i.k~='block')then return false end
return j.tx(function()local ds=b.Block.value(c,g)b.person.cash=b.person.cash+ds
aW(c)[g]=(i.k=='rent'or i.k=='block')and nil or(not i.b and{k='clear'}or nil)bs()b.err=d('ÀH×EB')..b.dollars(ds)..'.'return true
end)end
function r.askSell(c,g)
local i=aW(c)[g];local h=b.Block.value(c,g)b.confirm(i.k=='lot'and d('ÀHÈDé?')or d('ÀHÈê&?'),d('ÛrMC')..b.dollars(h)..(i.g and d('GõæUE')..b.dollars(i.c or 0)..d('Fsw')..(i.oc or 70)..d('%Fá&C')..(i.q or 8)..'/10'or'')..'.',
function()b.screen='town';local ak=r.sellLot(c,g);if not ak then b.err=b.err or d('÷ .')end end,d('À'))end
function r.canCity(c,g)local i=r.plan(c)[g]if not bH(c)or not(bv[i.t]or i.t=='own'and i.o.k=='clear')then return false end
if i.t=='house'and(i.c or 5)>2 then return false,d('Ğ—ÌIğ@^G÷=JBÏE=EÃ.')end
return true
end
function r.cityBuild(c,g,am,aU)local ak,x=r.canCity(c,g)if not ak or not a5[am]then return false,x end
return cE(b.Works.plan(c,g,'build',am,'city'),aU)end
function r.site(c)r.settle(c)local bJ=r.plan(c)for w,c3 in ipairs({'clear','free','ruin','field','wood','house'})do
for g=1,bJ.n do
local i=bJ[g]if i.t==c3 and(c3~='house'or(i.c or 5)<=2)or c3=='clear'and i.t=='own'and i.o.k=='clear'then return g end
end
end
end
function r.autoBuild(c,am,aU)local g=r.site(c)if not g then return false,d('÷y~]htAÜeCÉáJÓ.')end
return r.cityBuild(c,g,am,aU)end
function r.menu(c,L,fa,ah)
local aL={}for w,x in ipairs(cm)do if not x[6]or b.year>=x[6]then aL[#aL+1]=x end end
local v,J=b.pager(ah,#aL,fa)return aL,v,J
end
function r.ownName(i)if i.k=='m'then return i.mn and b.Alive.monument(i.mn)or G(a5[i.s][2])end
if i.k=='block'or i.k:sub(1,2)=='g:'then return b.Block.name(i)end
local c9={floor={'øDHíÑ'},firm={'õ '},shop={'õ ù'},store={'÷ '},home={'õ '},rent={'ı~Î@^'},lot={'õ '},clear={'À'},raze={'÷'}}
return G(c9[i.k]or c9.clear)end
local function a2(a,T)local bj={}for c,aG in pairs(r.own)do
local o=q.Cities()[c]for g,i in pairs(aG)do
if i.w then
if b.Works.tick(c,i,T)then
i.w,i.mw,i.ct,i.cw,i.st=nil,nil,nil,nil,nil;a_={}local ae=r.ownName(i)
if i.k=='raze'then bj[#bj+1]=function()b.Works.cleared(c,g,i)end
elseif i.k=='shop'then
for w,p in ipairs(b.Biz.firms)do
if p.id==i.f then
local fe=b.Biz.nextWorkshopProduct(p)b.Plant.rooms(p);p.ext=(p.ext or 0)+1;b.Plant.grow(p);p.cond=N(10,(p.cond or 8)+1)
ae=d('ù â„–')..p.level..(p.level<=3 and' ('..fe..')'or'')..d('. ø ')p.lastEvent=d('ú ')..ae..'.'end
end
elseif i.k:sub(1,2)=='g:'or i.k=='rent'then b.Block.made(i)elseif i.k=='home'then
local dL=ab((Z.monthlyRoomRent(o)or 40)*r.address(c,g))aa.addProp(c,{cond=10,upkeep=B(4,ab(dL*0.18)),tenant=false,rentRate=dL,tp=4,f=1})elseif i.k=='m'then
if i.mv then bj[#bj+1]=function()b.Works.moved(c,i)end
elseif i.s=='social'then local v,J=b.Works.social(c,g);b.Politics.changeApproval(c,v-J);ae=ae..d('. Ğ‘ +')..v..d('%FáÇSÎC-')..J..'%'
elseif not i.ci then b.Politics.changeApproval(c,a5[i.s][4])end
local e=tonumber(i.s)if e==1 and o.services and not o.services[1]then ae=ae..d('GúHN[WRVÚE~')end
Z.refresh()end
if not i.ci or c==q.S(b.hero)then b.log(d('÷'),d('Ğ“: ')..ae..'.')end
if T and not i.ci and not T.stopReason then T.stopReason=d('÷HísuUf')..ae..'.'end
end
elseif i.k=='rent'and not i.g and o and not o.ghost then b.Block.grid(c,g)end
end
end
for w,aN in ipairs(bj)do aN()end
if#bj>0 then bs();Z.refresh()end
end
r.week=a2
local function eV(...)return(j.F[4036]or j.cold(4036,function()return bW,d,aF,G,b,q end))(...)end
local function cw(c,g,aA)
local o,i=q.Cities()[c],r.plan(c)[g]local a,bG=b.person,bH(c)local av={}local function Q(cI,aN)if#av<4 then av[#av+1]={cI,aN}end end
local function bT(aN)return function()local ak,x=aN();if x or not ak then b.err=b.err or not ak and(x or d('÷ .'))or nil end end end
local function bL(e_,cv,V)return function()if a.cash<cv then b.err=d('ø ')..b.dollars(cv)..'.';return end
if not b.Week.spend(e_)then return end
j.tx(function()a.cash=a.cash-cv;b.err=V()end)end
end
local function O(h,x)a.stress=B(0,(a.stress or 0)-h);a.mood=N(100,(a.mood or 60)+x)end
local function dj()if bG then Q(d('ÀáHÖXÜeê'),function()r.mode='city';b.page=1 end)end
end
local function cc()if bG then Q(d('Ğ  '),b.go('orders'))end end
local function bO(l)Q(l.town and d('şèÑÅ EKË')or d('ş '),function()b.Owner.go(c,g)end)end
local function bR(v,am)return function()b.Works.tender(b.Works.plan(c,g,v,am,'me'))end end
local function bB(v,am)return' Â· '..d(' ')..b.dollars(b.Works.usual(c,b.Works.plan(c,g,v,am,'me')))end
if i.t=='obj'then
local Y,b5=r.grade(c,i.k,i.u)
local ae=i.k==19 and select(2,Z.shopProfile(o,i.u))or i.k>=15 and i.k<=18 and Z.utility(o,i.k)or i.k==13 and(Z.placeName(13):gsub('Ñ‹$','')..': '..(o.items[i.u]and q.product(o,i.u)or''))or Z.placeName(i.k)local ag=d('ÀáHUE ')..Z.yearBuilt(o,i.k,i.u)..d('Fá&C')..c6(Y)..', '..Y..'/10. '
if not i.open then ag=ag..d('Ğ—.')else
local eQ=o.services and o.services[i.k]or o.business and o.business[i.k]local h=Z.staff(eQ,Z.private(i.k)and i.u or r.rank(c,i.k,i.u))if(h or 0)>0 then ag=ag..d('Ğ ö ')..h..d(' . ')end
if Z.private(i.k)then local e,bQ=Z.company(o,i.k,i.u);ag=ag..d('ú ')..b.dollars(ab(e))..d('PÜ~FJÚ ')..b.dollars(ab(bQ))..'.'end
end
if aA and i.open then
local f=i.k
if f==1 or f==2 then Q(d('Ğ£'),function()b.open('edu_law',1)end)
elseif f==3 or f==22 then Q(d('ş '),b.go('clinic'))elseif f==5 or f==6 or f==14 then Q(d('Ğ‘'),function()b.open('transit',1)end)elseif f==19 or f==21 then Q(d('õ'),b.go('shop'))elseif f==13 then Q(d('Ğ  '),function()b.open('jobs',1)end)
elseif f==20 then Q(d('õ'),function()b.open('jobs',2)end)elseif f==9 then Q(d('úXNIÂ· 30èo'),bL(30,0,function()O(5,5);return d('ÀáÙFäAÙËGøLÄ -5.')end))
elseif f==12 then Q(d('ìAÂ· 1ôF$1'),bL(60,1,function()O(8,8);if a.museumDay~=ac()then a.museumDay=ac();H.gainCraft(a,13,1)end;return d('Ğ¢ . ø -8,  +1.')end))end
end
local l=b.Owner.of(c,g)if l then ag=ag..(l.town and d(' Ğ—ê&CeêFViÖèÑH.')or d(' Ğ¥: ')..l.name..(b.Owner.sells(l)and d('FäêÁ.')or'.'));if aA then bO(l)end end
if b.Works.can(c,g)then cc()end
return ae,ag,av
elseif i.t=='own'then
local l=i.o
local ae=r.ownName(l)if l.w then
local aI=l.py~='c'if l.st then
if aI or bG then Q(d('ø×ÇIÅ'),function()b.Works.tender(b.Works.plan(c,g,'go',nil,aI and'me'or'city'))end)end
return ae,d('À~ pÕW Ê^FOXBDM.'),av
end
if l.cw then
local cG=b.Works.firm(l.cw.f);local a3=cG and(cG.workers>=100 and 20 or cG.workers>=20 and 5)or 1
Q(d('úOÖÿÁf')..a3,bT(function()return b.Works.crew(c,g,a3)end))
if l.cw.n>0 then Q(d('õLÔI ùf')..N(a3,l.cw.n),bT(function()return b.Works.crew(c,g,-N(a3,l.cw.n))end))end
return ae,d('Ğ XöWØFSVf')..l.cw.n..(l.cw.n>0 and d('GúDJÓI+Sf')..l.w or d('GĞ XBDM'))..'.',av
end
return ae,(l.ct and l.ct.n..d(', ö ')..l.ct.p..'. 'or'')..d('úDJÓI+Sf')..l.w..'.'..(l.ct and l.ct.r>0 and d(' Ğ•ÿÁ sQÖ')..b.dollars(l.ct.r)..'.'or'')..(l.ct and l.ct.w and d(' Ğ XBDM:RN@UÏ.')or'')..(l.mv and d(' ÀX^WÌÔ DHCê&ó')or''),av
end
if l.k=='m'then
if l.s=='bc'and aA then Q(d('Ğ‘'),function()b.open('stock',1)end);Q(d('õ'),function()b.open('jobs',2)end)end
if(l.s=='park'or l.s=='sq')and aA then Q(d('ÀÚÇIÂ· 1ô'),bL(60,0,function()O(10,6);return d('Ğ§dÍÕWğGøLÄ -10.')end))end
cc();local U=b.Owner.of(c,g);if aA and U then bO(U)end
return ae,(l.mn and d('Ğ‘HsFùNqYIÆYVó')or d('ÀáHUEe^f')..r.effect(c,a5[l.s])..'.'),av
elseif l.k=='firm'or l.k=='shop'or l.k=='store'then
local p,h
for _,D in ipairs(b.Biz.firms)do if D.id==l.f then p,h=D,_ end end
if not p then return ae,'',av end
Q(d('Ğ£OÇIS^'),function()b.Biz.selIdx=h;b.open('business',1)end)if b.Plant.has(p)and l.k=='firm'then Q(d('Ğ—'),function()b.Plant.open(p)end)end
local eP=not b.Biz.retail(p)and not p.illegal
if l.k=='firm'and aA then Q(d('ìåIKW]'),function()b.confirm(d('ìåISEKW]?'),p.name..d(':PrMC')..b.dollars(b.Biz.liquidationValue(p))..d(' BTFVqD×ğGĞ—ê&Cá×N[PjrW]FSEÉñÔ.'),bT(function()return b.Power.shut(c,g)end),d('Ğ—'))
end)end
if l.k~='firm'and aA then Q(d('÷')..bB('raze'),bR('raze'))end
return l.k=='firm'and p.name or ae,d('ş ')..b.dollars(p.cash)..d(', ù ')..(p.level or 1)..d('FD×A')..p.cond..'/10. '
..(not eP and d('úS@yöPWj^ ê&.')or b.Plant.total(p)>=b.Plant.limit(p)and d('ì~rDHU ùS^.')or d('Ğ¦èæßzDHÖ ê&ö ZAKDÖÆÓ+tŞDó')),av
elseif l.k=='home'then
local aI=b.Works.homeAt(c,g)if not aI then return ae,'',av end
if aA then Q(d('Ğ£'),function()b.estate=aI;b.screen='estate'end);Q(d('ş'),function()b.estate=aI;b.screen='home_up'end);Q(d('Ğ­'),function()b.Block.open(c,g)end);Q(d('÷')..bB('raze'),bR('raze'))end
return b.Market.homeName(aI),d('÷á&C')..aI.cond..'/10. '..(aI.tenant and d('÷×EZùj.')or''),av
elseif l.k=='rent'or l.k=='block'then
if aA then Q(d('Ğ­AAKÿU'),function()b.Block.open(c,g)end);if not l.add then Q(d('À'),function()r.askSell(c,g)end)end;Q(d('÷')..bB('raze'),bR('raze'))end
return ae,d('Ğ–Zù*QÇ ')..b.dollars((function()b.Block.grid(c,g);return b.Block.income(c,l)end)())..d('PR+SöFsw')..(l.oc or 70)..'%.'..(l.add and d(' øñ DHÇ Ñ.')or''),av
elseif l.k=='lot'then
if aA then
if l.b then Q((l.b=='house'and d('÷ÃA^')or l.b=='bld'and d('÷')or l.b=='wood'and d('õ')or d('Ğ '))..bB('raze'),bR('raze'))if l.b=='house'or l.b=='bld'then Q(d('ÀL+SÈKWØÁã ')..b.dollars(b.Block.takeCost(c,l.b)),function()b.Block.take(c,g)end)end
else
local p=ca(c,g)local function J(cI,ax)Q(cI..bB('build',ax),function()local ak,x=r.canBuild(c,g,ax);if ak then bR('build',ax)()else b.err=x end end)end
if p and b.Plant.total(p)+r.shopsPlanned(p)<b.Plant.limit(p)then J(d('Ğ¦'),'shop')end
if p and not r.store(p)then J(d('÷'),'store')end
Q(d('ÀáHM...'),function()b.Block.raise(c,g)end)end
if#av<4 then Q(d('À'),function()r.askSell(c,g)end)end
end
return ae,l.b and(d('øBÁ DMf')..b.lower(l.bk and Z.placeName(l.bk)~=''and Z.placeName(l.bk)or G(bW[l.bk]or bv[l.b]))..d('GÀL+ DHhDéREODM.'))or d('Ğ£DéôDFæßDHMG÷àPØCM@áËWës~.'),av
end
dj();local U=b.Owner.of(c,g);if aA and U then bO(U)end
return ae,d('Ğ—tÜeê.'),av
elseif bW[i.t]then
local f=i.t
local fu=({hall={'ĞœÑFÄiFÊTAAöNÜeê.'},bank={'ş+MqQ.'},club={'÷ğFsFp.'},park={'÷TğFÙqiÃ*EÓÌUGĞ—ÌIKTÊö[RLÄ.'},church={'Ğ¢Fäà]FNPÓ^.'}})[f]
if aA then
if f=='hall'then Q(bG and d('õ ')or d('õ'),b.go('politics'))elseif f=='bank'then Q(d('õ'),function()b.open('bank',1)end)elseif f=='club'then Q(d('õ'),function()b.open('underworld',1)end)
elseif f=='park'then Q(d('ÀÚÇIÂ· 1ô'),bL(60,0,function()O(10,6);return d('Ğ§dÍÕWğGøLÄ -10.')end))else Q(d('ÀÓNIÒoCÂ· 30èo'),bL(30,0,function()O(6,3);return d('÷F=GøLÄ -6.')end))end
end
if f=='park'or f=='church'then cc()end
local U=b.Owner.of(c,g);if aA and U then bO(U)end
return G(bW[f]),G(fu),av
end
local aH=r.landPrice(c,g)local ag=i.t=='house'and(d('÷á&C')..c6(i.c or 5)..', '..(i.c or 5)..'/10. ')or''
if aH then
local b9=r.far(c,g)if b9 and b9<=3 then ag=ag..(b9==1 and d('Ğ ^W OFtWj@eG')or d('ıEOAÊJVf')..b9..'. ')end
ag=ag..(b.Works.razeMan(i)>0 and(d('Ğ dDíéYE')..b.dollars(b.Works.usual(c,b.Works.plan(c,g,'raze',nil,'me')))..'. ')or'')
local p=ca(c,g)if p then ag=ag..d('Ğ ^P s~fÌIæßKDÖù.')end
local l=b.Owner.of(c,g)if l then
local aM=b.Owner.notice(c)[g]ag=ag..(aM and i.t=='house'and d('ÀHêÁ[f')..b.lower(G(aM.h[1]))..d('Fá&C')..aM.cond..d('/10,  ')..aM.rooms..'. '
or b.Owner.sells(l)and d('ÀHêÁ[ B')..b.dollars(b.Owner.price(l))..'. 'or d('øCäêÁ[FßäÖæ]G'))..(l.town and d('Ğ—tÜeê.')or d('Ğ¥: ')..l.name..'.')
if aA then
if aM and i.t=='house'then Q(d('ş Â· ')..b.dollars(aM.price),function()b.confirm(d('ş: ')..G(aM.h[1])..'?',d('÷á&C')..aM.cond..d('/10,  ')..aM.rooms..'.',bT(function()return b.Market.buyHome(c,aM)end),d('ş'))end)end
bO(l)end
elseif aA then
Q(d('ş Â· ')..b.dollars(aH),function()b.confirm(d('şÖDé?'),G(bv[i.t])..'. '..d('Ğ¦ ')..b.dollars(aH)..d(',   ')..b.dollars(a.cash)..'.',bT(function()return r.buyLand(c,g)end),d('ş'))
end)end
if i.t~='house'or(i.c or 5)<=2 then dj()end
if bG and i.t~='free'then cc()end
end
return G(bv[i.t]),ag,av
end
r.describe=cw
function r.nameOf(c,g)return(cw(c,g,false))end
local function dQ()local c=r.cid or q.S(b.hero)
local o=c and q.Cities()[c]if not o then return nil end
return c,o,c==q.S(b.hero)end
function r.show(c,g)r.cid=c;r.mode=nil;r.back=nil
r.settle(c)if g then r.sel=g;r.d=P((g-1)/aF)+1 end
b.screen='town'end
function r.showFirm(p)
r.settle(p.cid)for g,i in pairs(r.own[p.cid]or{})do if i.k=='firm'and i.f==p.id then return r.show(p.cid,g)end end
r.show(p.cid)end
local function eF(...)return(j.F[4037]or j.cold(4037,function()return d,aF,G,r,b,q,R,cw,P,eV,bH,dQ end))(...)end
local function eE(...)return(j.F[4038]or j.cold(4038,function()return Z,d,r,b,q,bH,N,ab,dQ end))(...)end
function r.tags(c)local C,o={},q.Cities()[c]local a=b.person
local cN=#aa.props(c)if cN>0 then C[#C+1]=cN==1 and d(' Á')or d('ÊCZÁf')..cN elseif aa.lease and aa.lease.cid==c then C[#C+1]=d('&NCZÁ')end
if b.Jobs and b.Jobs.current and b.Jobs.current.cid==c then C[#C+1]=d('')end
if b.Politics and b.Politics.mayorCid==c then C[#C+1]=d(' Ñ')end
local bC=0
for w,p in ipairs(b.Biz and b.Biz.firms or{})do if p.cid==c then bC=bC+1;if bC==1 then C[#C+1]=p.name end end end
if bC>1 then C[#C+1]=d('AÿÁ@Sf')..(bC-1)end
local di={}for w,k in ipairs(o.cells)do di[k]=true end
for w,z in ipairs(b.Transit and b.Transit.vehicles or{})do if di[z.hex]then C[#C+1]=b.Transit.name(z)end end
for w,i in pairs(r.own[c]or{})do if i.k=='lot'or i.k=='rent'then C[#C+1]=d('');break end end
local l=b.Family and b.Family.p
if l and l.cid==c then C[#C+1]=l.n end
if a and a.home==c and not a.noKin then C[#C+1]=d('')end
return C
end
local function eg(bm)local h=ac()-bm
return h<=0 and d('')or h<60 and h..d('@G=s')or h<720 and P(h/30)..d('èÌG=s')or P(h/365)..d('ÜG=s')
end
local function eC(...)return(j.F[4039]or j.cold(4039,function()return ar,d,r,b,q,eg end))(...)end
local function aw()r.own,r.fix,r.cid,r.sel,r.d,r.mode={},{},nil,nil,1,nil;a_={}end
j.reg('town',{reset=aw,week_end=a2,year_end=function()a_={}end,extra=function()return{o=r.own,f=r.fix}end,
setExtra=function(y)aw()r.own,r.fix=y.o or{},y.f or{}if(next(r.own)or next(r.fix))and#q.Cities()>0 then Z.refresh()end
end,screens={town=eF,town_sum=eE,spots=eC},})
end

end