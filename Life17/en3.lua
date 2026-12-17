return function()
local i=L17
do
local b=i.V
local O,M,B,ac,Q=i.math.fl,i.math.min,i.math.max,i.math.round,i.math.clamp
local d,b7,ch,ax=b.L,b.esc,b.unesc,b.roll
local p,X,ap,F=b.World,b.Civic,b.Know,b.Hero
local d8={[0]='Независимый','Рядовой участник','Глава группы','Глава города','Глава страны'}
local d7={[0]='Independent','Member','Group Boss','City Boss','Country Boss'}local n={nextCid=1,bets={},bookie=nil,betNet4w=0,selfBanUntil=0,contracts={},rank=0,orgCid=0,endorsements=0,orgTreasury=0,lastVoteWeek=0,lastMissionDay=-99,lastEveningDay=-1,
deadNpcs={},mission=nil,}function n.rankTitle()return(b.ru and d8 or d7)[n.rank or 0]end
function n.placeBet(...)return(i.F[3074]or i.cold(3074,function()return i,d,n,b,M end))(...)end
function n.settleBet(...)return(i.F[3075]or i.cold(3075,function()return i,d,n,b,ac end))(...)end
function n.openBookie(...)return(i.F[4001]or i.cold(4001,function()return i,d,n,b end))(...)end
function n.createPrivateLoan(...)return(i.F[4002]or i.cold(4002,function()return i,d,n,b end))(...)end
function n.accrueContractWeek(k)if not k or k.status~='active'or k.principal<=0 then return 0 end
k.interestAcc=(k.interestAcc or 0)+(k.wkFee or 0)
return k.principal+k.interestAcc
end
function n.applyContractPayment(...)return(i.F[4003]or i.cold(4003,function()return i,d,b,B,M end))(...)end
function n.resolveOverdue(...)return(i.F[4004]or i.cold(4004,function()return i,ap,d,n,b,p,O,M end))(...)end
function n.orgCitiesInCountry(dm)local aK={}for c,k in ipairs(p.Cities())do
if not k.ghost and k.country==dm and k.class>=2 then aK[#aK+1]=c end
end
if#aK==0 then
for c,k in ipairs(p.Cities())do if not k.ghost and k.country==dm then aK[#aK+1]=c end end
end
return aK
end
function n.joinOrganization(c)if n.rank>0 then return false end
return i.tx(function()n.rank=1;n.orgCid=c;n.endorsements=0
return true
end)end
n.NEED={2,5,9}function n.canPromote()local cK=n.NEED[n.rank]if not cK then return false,d(false,'No higher rank.')end
if n.endorsements<cK then return false,d(false,'Missions needed: ')..cK..d(false,', done ')..n.endorsements end
return true
end
function n.promoteRank(...)return(i.F[4005]or i.cold(4005,function()return i,d,n,b,p,O end))(...)end
function n.runUnionVote(fB,fA)if n.rank<4 then return false end
return i.tx(function()if fB>=fA then
return true,'kept'else
n.orgTreasury=0
n.rank=3
return true,'transferred'end
end)end
function n.removeDeadNpc(cM)
n.deadNpcs[cM]=true;if b.Owner then b.Owner.bury(cM)end
for h=#ap.contacts,1,-1 do
if ap.contacts[h].name==cM then table.remove(ap.contacts,h)end
end
end
function n.startMission(c)if n.mission and n.mission.stage~='done'then return false end
n.lastMissionDay=b.elapsed or 0
local au=X.mayor({originId=c*19+3})if n.deadNpcs[au]then au=au..' II'end
return i.tx(function()n.mission={id=(b.txSeq or 0)+1,cid=c,targetNpc=au,reward=55+n.rank*15,stage='conflict',outcome='',
}return true,n.mission
end)end
function n.resolveMission(...)return(i.F[4006]or i.cold(4006,function()return i,F,d,n,b,p,Q,O,B,ax end))(...)end
local function fs(a,T)
for w,K in ipairs(n.bets)do
if K.status=='open'and(b.elapsed or 0)>=K.matchDay then n.settleBet(K)end
end
n.betNet4w=O((n.betNet4w or 0)*0.75)for w,k in ipairs(n.contracts)do
if k.status=='active'then
n.accrueContractWeek(k)if k.role=='lender'then
k.partyCash=(k.partyCash or 0)+6+b.rollHero(10)local aq=M(k.partyCash,12,k.principal+k.interestAcc)if aq>0 and b.rollHero(100)<=75 then
n.applyContractPayment(k,aq)if T then T.earned=(T.earned or 0)+aq end
end
elseif(b.elapsed or 0)>=k.dueDay then
local cx=M(k.principal+k.interestAcc,B(10,O((k.principal+k.interestAcc)*0.25)))k.dueDay=(b.elapsed or 0)+7
if a.cash>=cx then n.applyContractPayment(k,cx)else
k.late=(k.late or 0)+1
a.stress=Q((a.stress or 0)+10,0,100)local aN
if k.late>=3 and b.rollHero(100)<=60 then
a.health=B(5,a.health-18);k.interestAcc=k.interestAcc+6
aN=d(false,'The lenders came in person: you were beaten and $6 was added.')else
aN=d(false,'Private debt is overdue: $')..cx..d(false,' due, no money.')
end
b.log(d(false,'Debt'),aN)if T then T.stopReason=aN end
end
end
end
end
for f=#n.contracts,1,-1 do if n.contracts[f].status~='active'then table.remove(n.contracts,f)end end
if n.rank>=2 and a.alive then
local bp=n.rank==2 and 12 or n.rank==3 and 30 or 70
a.cash=a.cash+bp;n.orgTreasury=n.orgTreasury+bp
if T then T.earned=(T.earned or 0)+bp end
local dV=O((b.elapsed or 0)/7)if n.rank==4 and dV-(n.lastVoteWeek or 0)>=(i.cfg.mafiaTermWeeks or 13)then
n.lastVoteWeek=dV
local o=p.Cities()[n.orgCid]
local g=B(2,#n.orgCitiesInCountry(o and o.country or 1))local ce=0
for w=1,g do if b.rollHero(100)<=52+M(20,n.endorsements)then ce=ce+1 end end
local w,fk=n.runUnionVote(ce,g-ce)local aN=fk=='kept'and d(false,'The union confirmed you as country boss.')or d(false,'The union chose another boss. The treasury went to the successor.')
b.log(d(false,'Union'),aN)if T then T.stopReason=aN end
end
end
end
local function eL(...)return(i.F[4007]or i.cold(4007,function()return i,ap,d,n,b,p,B,M end))(...)end
function n.pack()local ba,bl,cw={},{},{}for w,K in ipairs(n.bets)do
ba[#ba+1]=table.concat({K.id,K.cid,K.stake,K.odds10,K.matchDay,K.status},':')end
for w,k in ipairs(n.contracts)do
bl[#bl+1]=table.concat({k.id,k.role,b7(k.party),k.cid,k.principal,k.interestAcc,k.wkFee,k.dueDay,k.partyCash,k.status},':')end
for f in pairs(n.deadNpcs)do cw[#cw+1]=b7(f)end
local x=n.mission
local e7=x and table.concat({x.id,x.cid,b7(x.targetNpc),x.reward,x.stage,b7(x.outcome or'')},':')or''return table.concat({n.nextCid,n.rank,n.orgCid,n.endorsements,n.orgTreasury,n.betNet4w,n.selfBanUntil
},':')..'|'..table.concat(ba,',')..'|'..table.concat(bl,',')..'|'..table.concat(cw,',')..'|'..e7
end
function n.unpack(aP)n.bets,n.contracts,n.deadNpcs,n.mission={},{},{},nil
n.bookie,n.lastVoteWeek,n.lastMissionDay,n.lastEveningDay,n.lastBetMsg,n.betSeq=nil,0,-99,-1,nil,0
n.nextCid,n.rank,n.orgCid,n.endorsements,n.orgTreasury,n.betNet4w,n.selfBanUntil=1,0,0,0,0,0,0
if not aP or aP==''then return end
local dv,ej,ep,eu,cI=aP:match('^([^|]*)|([^|]*)|([^|]*)|([^|]*)|(.*)$')if dv then
local v={}for y in(dv..':'):gmatch('([^:]*):')do v[#v+1]=tonumber(y)or 0 end
n.nextCid,n.rank,n.orgCid,n.endorsements,n.orgTreasury,n.betNet4w,n.selfBanUntil=v[1],v[2],v[3],v[4],v[5],v[6],v[7]end
for bS in(ej or''):gmatch('[^,]+')do
local ad,c,aH,fb,e1,ft=bS:match('^(%d+):(%d+):(%d+):(%d+):(%d+):([^:]+)$')
if ad then n.bets[#n.bets+1]={id=tonumber(ad),cid=tonumber(c),stake=tonumber(aH),odds10=tonumber(fb),matchDay=tonumber(e1),status=ft}end
end
for bS in(ep or''):gmatch('[^,]+')do
local a={};for y in(bS..':'):gmatch('([^:]*):')do a[#a+1]=y end
if#a>=10 then
n.contracts[#n.contracts+1]={id=tonumber(a[1]),role=a[2],party=ch(a[3]),cid=tonumber(a[4]),principal=tonumber(a[5]),interestAcc=tonumber(a[6]),wkFee=tonumber(a[7]),dueDay=tonumber(a[8]),partyCash=tonumber(a[9]),status=a[10],}end
end
for bS in(eu or''):gmatch('[^,]+')do n.deadNpcs[ch(bS)]=true end
if cI and cI~=''then
local a={};for y in(cI..':'):gmatch('([^:]*):')do a[#a+1]=y end
if#a>=6 then
n.mission={id=tonumber(a[1]),cid=tonumber(a[2]),targetNpc=ch(a[3]),reward=tonumber(a[4]),stage=a[5],outcome=ch(a[6])}
end
end
end
b.Under=n
i.reg('underworld',{placeBet=n.placeBet,settleBet=n.settleBet,createPrivateLoan=n.createPrivateLoan,accrueContractWeek=n.accrueContractWeek,applyContractPayment=n.applyContractPayment,promoteRank=n.promoteRank,
runUnionVote=n.runUnionVote,startMission=n.startMission,resolveMission=n.resolveMission,morning=function(a,T)if n.mission and n.mission.stage~='done'and T then
T.stopReason=d(false,'Dangerous mission requires your decision!')
end
end,week_end=fs,extra=function()local dA={}for w,k in ipairs(n.contracts)do dA[k.id]=k.late end
return{b=n.bookie,v=n.lastVoteWeek,m=n.lastMissionDay,e=n.lastEveningDay,s=n.betSeq,late=dA}end,setExtra=function(y)
n.bookie,n.lastVoteWeek,n.lastMissionDay=y.b,y.v or 0,y.m or-99
n.lastEveningDay,n.betSeq=y.e or-1,y.s or 0
for w,k in ipairs(n.contracts)do k.late=y.late and y.late[k.id]or 0 end
end,pack=n.pack,unpack=n.unpack,deal_cards=function(as)
for w,k in ipairs(n.contracts)do
if k.status=='active'then
as[#as+1]={d(false,'Contract #')..k.id..': $'..(k.principal+k.interestAcc),function()b.open('underworld',2)end}break
end
end
if n.mission and n.mission.stage~='done'then
as[#as+1]={d(false,'URGENT: Dangerous mission'),function()b.open('underworld',3)end}
end
end,screens={underworld=eL},})
end
do
local b=i.V
local O,aZ,M,B,ac,Q=i.math.fl,i.math.abs,i.math.min,i.math.max,i.math.round,i.math.clamp
local d=b.L
local p,X,ap,F,_=b.World,b.Civic,b.Know,b.Hero,b.Items
local u={origin=1,s=nil,pending=false,
goal=0,goalDone=false,mods={},}local L={list={},pending=nil,next=25,news=nil}b.Story,b.Events=u,L
local ar
local function E(z)return z and d(z[1],z[2])or''end
local function c2(o)return(o.d and(o.d.care+o.d.clean+o.d.safe)or 10)+(o.class or 1)*6+(o.now or 0)*2 end
local function cd(aA,fo)local a9,ba
for w,ad in ipairs(aA)do
local e=fo(p.Cities()[ad],ad)if e and(not ba or e>ba)then a9,ba=ad,e end
end
return a9
end
local function dT(aA)return cd(aA,function(o)return o.class==1 and 100-c2(o)-(o.now or 0)*10 or nil end)end
local function cT(aA)return cd(aA,function(o)return c2(o)end)end
local function fh(aA)return cd(aA,function(o)return o.class>=2 and 100-c2(o)or nil end)end
local function e2(aA)return cd(aA,function(o)return(o.now or 0)*10-(o.d and o.d.clean or 5)end)end
local function aT(c,fa,dL)local k=p.Cities()[c]local fF,fH=p.xy(k.cells[1])local C={}for ad,o in ipairs(p.Cities())do
if ad~=c and not o.ghost and(not o.roadNet or o.roadNet==k.roadNet)and(not dL or dL(o))then
local fG,fI=p.xy(o.cells[1])C[#C+1]={ad,aZ(fF-fG)+aZ(fH-fI)}
end
end
table.sort(C,function(v,K)if v[2]==K[2]then return v[1]<K[1]end;return v[2]<K[2]end)local D=C[M(fa or 1,#C)]return D and D[1]or c
end
local function a7(c,x)x.cid=c;u.mods[#u.mods+1]=x;return x end
local function ao(cU,cy,fl,c,cZ)local k=ap.addContact(d(cU,cy),fl,c,0);k.trust=cZ;return k end
local function bN(fu,cU,cy)b.log(fu,d(cU,cy))end
local a6={{id='plain',story='letter',t={false,'An ordinary life'},d={false,'Home town, a little money, no secrets'}},{id='village',story='road',native=true,pick=dT,t={false,'A forgotten village'},
d={false,'No clinic, no work, $6 in your pocket'},go=function(a)a.cash,a.bagType,a.rations,a.edu,a.familyTier,a.meds=6,0,4,1,1,0
F.gainCraft(a,8,14);a.housing,a.homeCid='relatives',a.home
end},{id='ruins',story='rebuild',native=true,pick=fh,t={false,'A town in ruins'},
d={false,'One house survived the disaster: yours'},go=function(a,c)a.cash,a.rations,a.noKin=16,3,true
a7(c,{clean=-7,care=-7,safe=-5,econ=-40,left=260,total=260,ruin=1})if b.Past then b.Past.makeRuin(c);X.economy()end
_.ownedHome[c]={cond=2,upkeep=4,tenant=false,rentRate=20}F.gainCraft(a,4,8)end},{id='lame',story='own_way',pick=cT,t={false,'Rich town, a lame leg'},d={false,'You have money, but every step is harder'},
go=function(a)a.cash=110;a.traits.lame=true;_.bag[15]=1;a.stats[6]=M(10,a.stats[6]+1)end},{id='face',story='own_way',pick=cT,t={false,'Rich town, a burned face'},d={false,'People stare and offices do not call back'},
go=function(a)a.cash=95;a.traits.scar=true;a.stats[2]=M(10,a.stats[2]+1)end},{id='lungs',story='own_way',pick=e2,t={false,'Weak lungs'},d={false,'The doctor tells you to leave the factory smoke'},
go=function(a)a.cash=58;a.traits.lungs=true;a.meds=2;a.health=78;a.chronic=1 end},{id='deaf',story='own_way',native=true,t={false,'Deafness'},d={false,"A craftsman's hands and silence around"},go=function(a,c)a.cash=40;a.traits.deaf=true;F.gainCraft(a,7,26)
ao('Мастер Аким','Master Akim',d(false,'watchmaker, knows signs'),c,48)end},{id='debt',story='debt',native=true,t={false,'A family debt'},d={false,'Your father left a name and a $180 debt'},
go=function(a,c)a.cash=24;a.familyTier=1
b.EduLaw.loans[1]={id=1,country=p.Cities()[c].country,principal=180,rate=0.12,accruedInt=0,weeklyPay=5,nextDueDay=14,stage=0,kind='family'}end},{id='prison',story='second',t={false,'After prison'},
d={false,'Freedom, $11 and a record everyone sees'},go=function(a,c)a.cash,a.traits.record,a.noKin,a.housing,a.homeCid=11,true,true,'none',0
a.stats[1]=M(10,a.stats[1]+1);a.tent=true;a.rations=3
ao('Гриша Сиплый','Hoarse Gregory',d(false,'former cellmate'),c,40)
end},{id='heir',story='house',t={false,'The inheritance'},d={false,'A strange town and a house about to collapse'},go=function(a,c)a.cash,a.noKin=20,true
_.ownedHome[c]={cond=1,upkeep=6,tenant=false,rentRate=30}
end},{id='refugee',story='stranger',foreign=true,t={false,'A refugee'},d={false,'A foreign country, no family, no friends'},go=function(a)a.cash,a.traits.foreign,a.noKin,a.housing,a.homeCid=9,true,true,'none',0
a.tent,a.rations=true,4;a.stats[2]=M(10,a.stats[2]+1)end},{id='orphan',story='sibling',t={false,'An orphan seeks a sister'},d={false,'You were parted in an orphanage long ago'},go=function(a)a.cash,a.noKin,a.familyTier,a.housing,a.homeCid=19,true,1,'none',0 end},
{id='soldier',story='comrade',t={false,'A soldier after the war'},d={false,'A kitbag, shell shock and a letter not yours'},go=function(a,c)a.cash,a.bagType,a.rations,a.chronic,a.stress,a.health=22,3,5,1,38,80
a.stats[1],a.stats[2]=M(10,a.stats[1]+1),M(10,a.stats[2]+1);a.tent=true;a.traits.shell=true
end},{id='sailor',story='shore',t={false,'A sailor ashore'},d={false,'The ship was scrapped and land feels strange'},
go=function(a,c)a.cash,a.noKin,a.housing,a.homeCid,a.bagType=46,true,'none',0,2
F.gainCraft(a,6,16);F.gainCraft(a,4,8)ao('Боцман Рябой','Pockmarked Boatswain',d(false,'from your ship'),c,42)end},{id='outcast',story='will',native=true,pick=cT,t={false,'The disinherited'},
d={false,'A rich family, a shut door, one good suit'},go=function(a)a.cash,a.familyTier,a.noKin,a.outcast,a.edu=14,3,true,true,B(3,a.edu or 1);a.housing,a.homeCid='none',0;a.stats[5]=M(10,a.stats[5]+1)end},
{id='artist',story='canvas',t={false,'A penniless artist'},d={false,'One good painting, and a creditor has it'},go=function(a)a.cash,a.familyTier,a.rations=12,1,1;a.stats[6]=M(10,a.stats[6]+2);a.mood=60;F.gainCraft(a,5,18)end},
{id='exile',story='exile',foreign=true,t={false,'An exile'},d={false,'Deported for an article. Report on Fridays'},go=function(a)a.cash,a.traits.foreign,a.traits.record,a.noKin,a.housing,a.homeCid=30,true,true,true,'none',0
a.edu=B(3,a.edu or 1);F.gainCraft(a,15,20);a.rations=3
end},{id='farmer',story='land',native=true,pick=dT,t={false,'Mortgaged land'},d={false,'A house, a field, a cow and $140 owed'},go=function(a,c)
a.cash,a.rations,a.familyTier,a.noKin=18,6,1,true
F.gainCraft(a,8,24)_.ownedHome[c]={cond=5,upkeep=4,tenant=false,rentRate=15,up={garden=1}}b.EduLaw.loans[1]={id=1,country=p.Cities()[c].country,principal=140,rate=0.12,accruedInt=0,weeklyPay=4,nextDueDay=21,stage=0,kind='family'}
end},}u.ORIGINS=a6
function u.originTitle(h)return E(a6[h or u.origin].t)end
local bZ={lame={{false,'Limp'},{false,'Steps cost half as much again, carry 4 kg less. A cane, transport and desk work help.'}},
scar={{false,'Facial burns'},{false,'Offices and shops hesitate until you have half a year of work. A suit, skill and friends help.'}},lungs={{false,'Weak lungs'},{false,'Health capped at 90, more illness. A clean town, a warm coat and a roof help.'}},
deaf={{false,'Deafness'},{false,'Talks bring people closer more slowly. A hearing aid helps (from 1930).'}},shell={{false,'Shell shock'},{false,'Stress grows a little every day. People, rest and a story lived to its end help.'}},
record={{false,'Criminal record'},{false,'Hiring is harder until you have 26 weeks of work.'}},foreign={{false,'Foreigner'},{false,'Trust grows more slowly for the first 26 weeks of work.'}},
}u.TRAITS=bZ
function u.traitLines(a)local C={}for w,f in ipairs({'blind','arm','leg','eye','lame','scar','lungs','deaf','shell','record','foreign'})do
if a.traits and a.traits[f]and bZ[f]then C[#C+1]={E(bZ[f][1]),E(bZ[f][2])}end
end
return C
end
function u.trustGain(a,g)if a.traits and((a.traits.deaf and not _.hasItem(16))or(a.traits.foreign and(a.weeksExp or 0)<26))then return B(1,O(g*0.6))end
return g
end
local function ah(c)return p.S(b.hero)==c end
local function aq(a,g)
if a.cash<g then b.err=d(false,'Not enough money: ')..b.dollars(g);return false end
a.cash=a.cash-g;return true
end
local function cO(c)return _.ownedHome[c]end
local function aY(a,e,fE)return(a.weeksExp or 0)-(e.wk or 0)>=fE end
local function P(a,g)a.stress=Q((a.stress or 0)-g,0,100);a.mood=Q((a.mood or 60)+g,0,100)end
local function ai(c,g)if b.Politics then b.Politics.addFame(c,g)end end
local function b8()local cX=0
for w,aC in ipairs(b.EduLaw and b.EduLaw.loans or{})do if aC.kind=='family'then cX=cX+aC.principal+aC.accruedInt end end
return cX
end
local aS={{{false,'Go on'}}}local bA={letter={t={false,'An old promissory note'},{x={false,
"In your father's drawer you found a note: a man called Savva from {c} borrowed money twenty years ago and never returned it. The paper is yellow, but the signature is clear."},o={{{false,'Visit him one day'}}},aim={false,'Travel to {c}'},
start=function(e,c)e.cid=aT(c,2)end,done=function(a,e)return ah(e.cid)end},{x={false,'Savva is an old man with flour up to his elbows: he runs a tiny bakery. He read the note, sat down and was silent for a long time. "Your father saved us," he said.'},
o={{{false,'Take $30, all he has'},function(a)a.cash=a.cash+30 end},{{false,'Forgive the debt'},function(a,e)ao('Савва','Savva',d(false,'baker'),e.cid,62);a.hasRec=true;P(a,10);e.n=1 end},{{false,'Ask to be taught a trade'},function(a,e)ao('Савва','Savva',d(false,'baker'),e.cid,45);F.gainCraft(a,9,10);F.gainCraft(a,8,6);e.n=2 end}},
aim={false,'Live your own life for two more months'},done=function(a,e)return b.elapsed-e.day>=60 end},{x={false,
'A letter from {c}. Savva writes in large letters: the bakery has grown, and your family name is on the sign now. There is money in the envelope.'},o={{{false,'Keep the letter'},function(a,e)a.cash=a.cash+(e.n==1 and 70 or e.n==2 and 45 or 12);P(a,15)end}}}},
road={t={false,'The road out'},{x={false,'Your grandmother says people leave this place only once. There is no doctor and no shop here, and {c} is a day away. You need at least $25 for the road and the first week.'},
o=aS,aim={false,'Save $25: farm work or odd jobs'},start=function(e,c)e.home=c;e.cid=aT(c,1,function(o)return o.class>=2 end)end,done=function(a)return a.cash>=25 end},{x={false,
'You have the money. In the evening a neighbour came: the village wants to dig a well, and $20 and hands are missing. "If you go, we will understand," he said.'},o={{{false,'Give $20 for the well'},function(a,e)if not aq(a,20)then return false end
a7(e.home,{clean=3,care=1,left=1,total=0});X.refresh();ai(e.home,20);a.energy=B(5,a.energy-20);e.n=1;P(a,10)bN(d(false,'Well'),'Деревня получила чистую воду.','The village has clean water now.')end},{{false,'Keep the money and go'}}},
aim={false,'Reach {c}'},done=function(a,e)return ah(e.cid)end},{x={false,
'{c}. Noise, shop signs, nobody says hello. No one knows whose child you are. You can become anyone, but first you need a corner under a roof.'},o=aS,aim={false,'Rent a place and work four weeks'},done=function(a,e)return _.lease~=nil and aY(a,e,4)end},
{x={false,'A letter from the village. Grandmother asks you not for money but for a visit. Below, in another hand: "The young ones ask how you did it."'},
o={{{false,'Invite the young ones'},function(a,e)ao('Земляк Тихон','Tikhon from home',d(false,'followed you'),e.cid,58);P(a,12)end},{{false,'Send $15 home'},function(a,e)if not aq(a,15)then return false end;ai(e.home,15);P(a,18)end}}}},
rebuild={t={false,'Raise the town'},{x={false,'Half the streets are rubble. The wells are filled in, the doctor has gone, and at night one lamp burns: yours. People sleep in cellars and look at your house. If it stands, others can.'},
o={{{false,'Clear rubble with everyone'},function(a,e)a.energy=B(5,a.energy-25);ai(e.home,8)end}},start=function(e,c)e.home=c;e.cid=c end,aim={false,'Work here for 3 weeks or repair your house to 4/10'},
done=function(a,e)local t=cO(e.home);return aY(a,e,3)or(t and t.cond>=4)end},{x={false,'People gathered in the square. There is money for one thing only, and they argue until they shout. Then everyone falls silent and turns to you.'},
o={{{false,'Wells and rubbish ($15 of yours)'},function(a,e)if not aq(a,15)then return false end;a7(e.home,{clean=4,econ=6,left=1,total=0});X.refresh();ai(e.home,15)end},{{false,'A clinic in the school ($15 of yours)'},function(a,e)if not aq(a,15)then return false end;a7(e.home,{care=4,econ=6,left=1,total=0});X.refresh();ai(e.home,15)end},
{{false,'A night watch ($5 of yours)'},function(a,e)if not aq(a,5)then return false end;a7(e.home,{safe=4,econ=6,left=1,total=0});X.refresh();ai(e.home,12);a.stress=Q(a.stress+8,0,100)end}},aim={false,'Live here for half a year'},done=function(a,e)return b.elapsed-e.day>=150 and ah(e.home)end},
{x={false,'A shop opened on the corner. Not an aid store, but a real shop with prices and a grumpy owner. They call you to the town hall: "Someone has to lead. We will sign for you."'},
o={{{false,'Agree and prepare for the election'},function(a,e)ai(e.home,35);a.hasRec=true end},{{false,'Refuse: your own house is enough'},function(a)P(a,20)end}}}},own_way={t={false,'Your own way'},
{x={false,'You are used to it: people see the ailment first and you second. A small notice in the paper: in {c} craftsmen and clerks with injuries run a workshop together. They need hands and heads.'},
o={{{false,'Remember the address'}}},aim={false,'Travel to {c}'},start=function(e,c)e.cid=aT(c,1,function(o)return o.class>=2 or(o.now or 0)>0 end)end,done=function(a,e)return ah(e.cid)end},{x={false,
'The workshop is noisy. Nobody pities you or looks away. Vera, the elder, shows the shelves: "What do you want? A craft, a thing that makes the day easier, or people you can come to?"'},o={{{false,'A craft: learn from the masters'},function(a)F.gainCraft(a,7,14);F.gainCraft(a,11,10)end},
{{false,'A thing ($10 for materials)'},function(a)if not aq(a,10)then return false end
local ad=a.traits.lame and 15 or a.traits.deaf and 16 or a.traits.lungs and 17 or 4
_.bag[ad]=1
bN(d(false,'Workshop'),'Вам сделали: '.._.def(ad)[2]..'.','They made you: '.._.def(ad)[3]..'.')
end},{{false,'People'},function(a,e)ao('Вера из артели','Vera of the workshop',d(false,'elder'),e.cid,64);a.hasRec=true;P(a,10)end}},aim={false,'Work 12 weeks at any job'},done=function(a,e)return aY(a,e,12)end},
{x={false,'A boy of about sixteen stopped you in the street. He has the same trouble and looks at you as if you knew the answer. "They hired you. How?"'},
o={{{false,'Tell him honestly and help'},function(a)local k=p.S(b.hero)or a.startCid;ao('Ученик Мишка','Misha the pupil',d(false,'your pupil'),k,60);ai(k,12);P(a,20)end},{{false,'Give him the address'},function(a)P(a,10)end}}}},
debt={t={false,"Father's debt"},{x={false,'Your father left you a name, a hat with a hole and a $180 debt. Lazar the creditor is not cruel, he simply counts. "Five dollars a week," he said, "and we might even become friends."'},
o=aS,aim={false,'Bring the debt down to $90 (Bank tab)'},start=function(e,c)e.cid=c end,done=function()return b8()<=90 end},{x={false,
'Lazar came himself. "Half. I respect that. There is a way to close the rest in one evening: carry a suitcase and do not ask what is in it."'},o={{{false,'Carry the suitcase (risk of court)'},function(a,e)for w,aC in ipairs(b.EduLaw.loans)do if aC.kind=='family'then aC.principal,aC.accruedInt=0,0 end end
if b.rollHero(100)<=40 then b.EduLaw.openCase(e.cid,d(false,'Carrying stolen goods'),70,14,3);b.err=d(false,'A patrol stopped you at the station. A trial is set.')else b.err=d(false,'The debt is closed. You never learned what was inside.')end
end},{{false,'Refuse and keep paying'},function(a)P(a,5);a.hasRec=true end}},aim={false,'Pay the debt off'},done=function()return b8()<=0 end},{x={false,
"Lazar returned the paper. On the back, in your father's hand: \"Not for cards. For medicine for the little one. They will understand.\" The little one was you."},o={{{false,'Keep the paper'},function(a,e)P(a,30);ao('Лазарь','Lazar',d(false,'former creditor'),e.cid,60)end}}}},
comrade={t={false,"A comrade's letter"},{x={false,'There is a letter in the lining of your kitbag. Andrew gave it to you on the last night: "If anything happens, take it yourself. Do not trust the post." The envelope says {c}, with no street or house.'},
o={{{false,'Deliver it'}},{{false,'Read it first'},function(a,e)e.n=1;a.stress=Q(a.stress+8,0,100)end}},start=function(e,c)e.cid=aT(c,2)end,aim={false,'Travel to {c}'},done=function(a,e)return ah(e.cid)end},
{x={false,'The postman knew the address. A woman with flour on her hands opened the door and understood everything from your coat. A boy with Andrew\'s eyes hides behind her. There had been no letters for two years.'},
o={{{false,'Give the letter and tell the truth'},function(a,e)ao('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(false,'bakes bread'),e.cid,58);P(a,12);e.n=2 end},{{false,'Say he died a hero'},function(a,e)ao('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(false,'bakes bread'),e.cid,48);a.stress=Q(a.stress+6,0,100)end},
{{false,'Leave the letter and $15'},function(a,e)if not aq(a,15)then return false end;ao('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(false,'bakes bread'),e.cid,52);P(a,6)end}},aim={false,'Return to peaceful life: work 8 weeks'},done=function(a,e)return aY(a,e,8)end},
{x={false,'For the first time the silence did not wake you. In the morning there is a parcel: a loaf and a lined page. The boy writes that he will build bridges one day and asks whether you and his father were ever on a bridge.'},
o={{{false,'Write all you remember'},function(a)a.traits.shell=nil;a.chronic=0;P(a,25)end},{{false,'Send a drawing set · $8'},function(a)if not aq(a,8)then return false end;a.traits.shell=nil;P(a,22);a.hasRec=true end}}}},
shore={t={false,'The shore'},{x={false,'The ground does not sway, and that makes you sick. "That is it, we have arrived," says the boatswain. "Now learn to live where the house stands still." The office gave you your pay and the address of a doss-house.'},
o=aS,start=function(e,c)e.cid=aT(c,2)end,aim={false,'Rent a place and work 4 weeks'},done=function(a,e)return _.lease~=nil and aY(a,e,4)end},{x={false,
'The boatswain brought news that smells of tar: your "Seagull" is in {c}. They did not scrap her! She is laid up, and they want people who know the engine.'},o={{{false,'Go and see'}},{{false,'Let it lie'},function(a)a.stress=Q(a.stress+5,0,100)end}},aim={false,'Travel to {c}'},done=function(a,e)return ah(e.cid)end},
{x={false,'The "Seagull" is rusty, strange and dear. The owner offers: send her to sea again or moor her at the quay for good and open a canteen. "You decide. You can hear her."'},
o={{{false,'To sea: take a share and let go'},function(a)a.cash=a.cash+65;P(a,10)end},{{false,'To the quay: the Seagull canteen'},function(a,e)ao('Боцман Рябой','Pockmarked Boatswain',d(false,'cook at the Seagull'),e.cid,72);ai(e.cid,25);a.cash=a.cash+20;P(a,20)end}}}},
will={t={false,'The shut door'},{x={false,
'Your father said it in front of guests, without raising his voice. Now you have a suit, good manners and no key. The old butler put bread in your pocket: "You will surprise them yet."'},o=aS,start=function(e,c)e.cid=c end,aim={false,'Earn your own way: work 10 weeks'},done=function(a,e)return aY(a,e,10)end},
{x={false,'The butler waits at your gate. Your father is ill and lets nobody in. "He will not ask. But he has turned his chair to face the gates."'},
o={{{false,'Come'},function(a,e)e.n=1;P(a,6)end},{{false,'Write a letter'},function(a,e)e.n=2 end},{{false,'Stay away'},function(a,e)e.n=3;a.stress=Q(a.stress+10,0,100)end}},aim={false,'Live two more months'},done=function(a,e)return b.elapsed-e.day>=60 end},
{x={false,'The notary took off his hat and wiped his glasses. The will was rewritten a day before the end. The house goes to the town as a hospital, and for you there is an envelope: "I saw you at the mill gate. You held your back straight. Forgive me. I did not know how else."'},
o={{{false,'Take the $150 and remember'},function(a)a.cash=a.cash+150;P(a,10)end},{{false,'Give the money to the hospital'},function(a,e)a7(e.cid,{care=3,left=1,total=0});X.refresh();ai(e.cid,35);a.hasRec=true;P(a,22)end}}}},
canvas={t={false,'The painting'},{x={false,'You have painted a hundred canvases and one picture. A creditor took it for a $12 debt. Now they say it hangs in a drawing room in {c}, and guests fall silent before it.'},
o={{{false,'See it once more'}}},start=function(e,c)e.cid=aT(c,2,function(o)return o.class>=2 end)end,aim={false,'Travel to {c}'},done=function(a,e)return ah(e.cid)end},{x={false,
'The lady of the house did not know the author. She offers three things: a portrait commission, a post as a drawing teacher, or the picture itself, but for $30.'},o={{{false,'Paint the portrait'},function(a,e)a.cash=a.cash+28;a.energy=B(5,a.energy-20);ai(e.cid,8);e.n=1 end},
{{false,'Teach children to draw'},function(a,e)F.gainCraft(a,13,15);a.hasRec=true;e.n=2;P(a,8)end},{{false,'Buy the picture back · $30'},function(a,e)if not aq(a,30)then return false end;e.n=3;P(a,18)end}},
aim={false,'Live half a year without giving up the brush'},done=function(a,e)return b.elapsed-e.day>=150 end},{x={false,
'The second picture came by itself, towards dawn. You stepped back to the door, looked and realised that you no longer ask whether it is good. A museum in the capital sent a man with a tape measure.'},o={{{false,'Sell it to the museum'},function(a)a.cash=a.cash+120;ai(p.S(b.hero)or a.startCid,20);P(a,10)end},
{{false,'Hang it in the local hospital'},function(a)ai(p.S(b.hero)or a.startCid,35);P(a,28)end}}}},exile={t={false,'Fridays abroad'},{x={false,
'One article earned you a suitcase and a foreign border. On Fridays you sign the book at the officer\'s desk. He yawns but keeps the book open.'},o={{{false,'Sign'}},{{false,'Sign and misspell his name'},function(a)P(a,6)end}},start=function(e,c)e.cid=c end,
aim={false,'Work 12 weeks'},done=function(a,e)return aY(a,e,12)end},{x={false,
'The officer put down his pen. "They ask us to print that you repent. Then you may go home. And our paper asks you to write why not. Then you stay for good."'},o={{{false,'Write the truth'},function(a,e)e.n=1;ai(e.cid,25);a.traits.record=nil;F.gainCraft(a,15,8)end},
{{false,'Sign the repentance'},function(a,e)e.n=2;a.traits.record=nil;a.cash=a.cash+25;a.mood=B(0,a.mood-25)end},{{false,'Keep silent'},function(a,e)e.n=3;a.stress=Q(a.stress+8,0,100)end}},aim={false,'Live here for half a year more'},done=function(a,e)return b.elapsed-e.day>=150 end},
{x={false,'On Friday you came out of habit. The book is shut and there is tea on top of it. "Sit down," says the officer. "No more signing. But do come. It is dull here without you."'},
o={{{false,'Stay: this is home now'},function(a,e)a.traits.foreign,a.traits.record=nil,nil;a.home=e.cid;ao('Пристав Ганс','Officer Hans',d(false,'plays chess'),e.cid,60);P(a,22)end},{{false,'Ask for a visa home'},function(a)a.traits.record=nil;a.cash=a.cash+40;P(a,10)end}}}},
land={t={false,'The land'},{x={false,'The bank sent a paper with a seal: $140, or the field goes to auction. The cow looks as if she has read it. Grandfather used to say: "You do not sell land. You stand on it."'},
o=aS,start=function(e,c)e.home=c;e.cid=aT(c,1,function(o)return o.class>=2 end)end,aim={false,'Bring the debt down to $70 (Bank tab)'},done=function()return b8()<=70 end},{x={false,
'A man in clean boots came. A road will run through the field, and he will pay at once. The neighbours stand silently at the fence: if you give in, everyone will.'},o={{{false,'Sell a strip for $60'},function(a,e)a.cash=a.cash+60;e.n=1;ai(e.home,-8)end},
{{false,'Bargain together with the neighbours'},function(a,e)e.n=2;a.energy=B(5,a.energy-15);ai(e.home,20);a.cash=a.cash+25 end},{{false,'Refuse'},function(a,e)e.n=3;P(a,6)end}},aim={false,'Pay the debt off'},done=function()return b8()<=0 end},
{x={false,'You burned the sealed paper in the stove. In spring the same even row came up as in Grandfather\'s time. A neighbour\'s boy stands at the edge: "Will you teach me?"'},
o={{{false,'Teach him'},function(a,e)ao('Сашка с межи','Sasha from next door',d(false,'your pupil'),e.home,60);F.gainCraft(a,8,10);P(a,22)end},{{false,'Start a cooperative'},function(a,e)a7(e.home,{econ=8,care=1,left=1,total=0});X.refresh();ai(e.home,30);a.hasRec=true end}}}},
legacy={t={false,'The name on the door'},{x={false,'The desk drawer is as it was: glasses, a comb, a squared notebook. Your name and year of birth are on the first page, and the rest is blank. It seems the notebook was waiting for you to go on.'},
o={{{false,'Write down the first day'},function(a)P(a,8)end},{{false,'Put the notebook back'},function(a,e)e.n=1 end}},start=function(e,c)e.cid=c end,aim={false,'Stand on your own feet: work 10 weeks'},done=function(a,e)return aY(a,e,10)end},
{x={false,'An old man stopped you in the street. "The same face. The same walk. I still owe your parent, I always meant to pay." He digs in his pocket and looks at you with hope.'},
o={{{false,'Take the money'},function(a)a.cash=a.cash+22 end},{{false,'Ask for a story instead'},function(a)P(a,16);a.hasRec=true end}},aim={false,'Live your own life for half a year'},done=function(a,e)return b.elapsed-e.day>=150 end},
{x={false,'The plate on the door has faded. The engraver asks which name to cut into the new one: the old, yours or both. There is room for two.'},
o={{{false,'Both names'},function(a,e)ai(e.cid,12);P(a,25)end},{{false,'Only mine'},function(a)P(a,14);F.gainCraft(a,16,6)end},{{false,'Keep the old one'},function(a)P(a,18)end}}}},second={t={false,'A second time'},
{x={false,'The gate closed behind you. You have $11 and a paper. The guard said: "The first month decides everything." Gregory, your cellmate, is already waiting across the road.'},
o={{{false,'Nod to him and look for work'}}},start=function(e,c)e.cid=c end,aim={false,'Work 4 weeks'},done=function(a,e)return aY(a,e,4)end},{x={false,
'Gregory came at night with a parcel. "Keep it for a week, you get $30. You know I have no one else." He does not look you in the eye.'},o={{{false,'Take the parcel and $30'},function(a,e)a.cash=a.cash+30;e.n=1
if b.rollHero(100)<=40 then b.EduLaw.openCase(e.cid,d(false,'Keeping stolen goods'),60,21,3);b.err=d(false,'Two days later the police searched your place. A trial is set.')end
end},{{false,'Refuse'},function(a)a.stress=Q(a.stress+10,0,100)end},{{false,'Offer him a job with you'},function(a,e)local k=ao('Гриша Сиплый','Hoarse Gregory',d(false,'works honestly'),e.cid,70);k.role=d(false,'works honestly');a.energy=B(5,a.energy-15);e.n=2 end}},
aim={false,'Reach 26 weeks of honest work'},done=function(a)return(a.weeksExp or 0)>=26 end},{x={false,
'The office gave you a new paper with your name, trade and service. The line about prison is gone. The clerk did not even look up: for him it is an ordinary Tuesday.'},o={{{false,'Fold the paper and walk out'},function(a,e)a.traits.record=nil;P(a,e.n==2 and 30 or 20);a.hasRec=true end}}}},
house={t={false,"A distant aunt's house"},{x={false,'You never met this aunt. She left you a house: the roof sags, a birch grows in the hall, and the neighbours bet on which winter will finish it.'},
o=aS,start=function(e,c)e.home=c;e.cid=c end,aim={false,'Repair the house to 4/10 (Place → Housing)'},done=function(a,e)local t=cO(e.home);return not t or t.cond>=4 end},{x={false,
'Under a floorboard you found a tin of letters. All her life your aunt wrote to someone who signed with one letter. A dealer offers $35. The envelopes have a return address.'},o={{{false,'Sell the letters'},function(a)a.cash=a.cash+35 end},
{{false,'Write to the address'},function(a,e)e.n=1;P(a,8)end}},aim={false,'Bring the house to 8/10'},done=function(a,e)local t=cO(e.home);return not t or t.cond>=8 end},{x={false,
'The house stands straight and the windows are lit. An old man in a travelling coat waits on the porch, hat in hand. He says he is forty years late and asks to sit in the hall for five minutes.'},o={{{false,'Put the kettle on'},function(a,e)P(a,25);if e.n==1 then ao('Господин Н.','Mr N.',d(false,"your aunt's friend"),e.home,75);a.cash=a.cash+60 else ao('Господин Н.','Mr N.',d(false,"your aunt's friend"),e.home,45)end end}}}},
stranger={t={false,'A foreign tongue'},{x={false,'You crossed the border with a single bundle. Here people greet and stay silent differently. The hostel keeper wrote your name with a mistake and you lacked the words to correct it.'},
o=aS,start=function(e,c)e.cid=c end,aim={false,'Rent a place and find a job'},done=function(a)return _.lease~=nil and b.Jobs and b.Jobs.current~=nil end},{x={false,
'At the market you heard your own language. A woman with a child is counting coins and cannot finish: her hands shake. A month ago you were her.'},o={{{false,'Give $10 and show her the hostel'},function(a,e)if not aq(a,10)then return false end;ao('Мария с рынка','Maria from the market',d(false,'from home'),e.cid,66);P(a,12)end},
{{false,'Show her the way'},function(a,e)ao('Мария с рынка','Maria from the market',d(false,'from home'),e.cid,35)end},{{false,'Walk past'},function(a)a.mood=B(0,a.mood-10)end}},aim={false,'Work 26 weeks'},done=function(a)return(a.weeksExp or 0)>=26 end},
{x={false,'The clerk read your name aloud without a mistake and handed you a passport. Outside a neighbour asked the time and did not notice your accent. You answered, and only then realised you had not had to think.'},
o={{{false,'Stay'},function(a)a.traits.foreign=nil;P(a,25)end}}}},sibling={t={false,'The sister'},{x={false,
'They led you down different corridors when you were seven. All that is left of her is half a postcard with a windmill. The orphanage archive is in {c}.'},o=aS,start=function(e,c)e.cid=aT(c,2);e.cid2=aT(e.cid,3)end,aim={false,'Reach the archive: {c}'},done=function(a,e)return ah(e.cid)end},
{x={false,'The archivist shakes his head: he is not allowed to. There is cold tea on his desk and a pile of files up to the ceiling.'},o={{{false,'Give him $10'},function(a,e)if not aq(a,10)then return false end;e.cid=e.cid2 end},
{{false,'Sort his files for a day'},function(a,e)a.energy=B(5,a.energy-35);F.gainCraft(a,11,4);e.cid=e.cid2 end},{{false,'Tell him about the postcard'},function(a,e)e.cid=e.cid2
if(a.stats[5]or 5)<6 then a.stress=Q(a.stress+12,0,100);b.err=d(false,'He was silent for a long time. Then he opened the cabinet.')end
end}},aim={false,'You have the address: {c}'},done=function(a,e)return ah(e.cid)end},{x={false,
'A woman with your eyebrows opened the door. You silently showed the postcard. She went inside, rattled drawers for a long time and brought out the other half of the windmill.'},o={{{false,'Stay near her'},function(a,e)ao('Сестра Нина','Sister Nina',d(false,'your sister'),e.cid,90);P(a,35)
a.noKin=nil;a.home=e.cid;_.syncHousing()b.err=d(false,'Your sister has a room for you: housing in this town is free now.')end},{{false,'Write to each other'},function(a,e)ao('Сестра Нина','Sister Nina',d(false,'your sister'),e.cid,85);P(a,25);a.cash=a.cash+25 end}}}},
}local function cA(z)local e=u.s or{}local o=p.Cities()[e.cid or 0]return(E(z):gsub('{c}',o and p.title(o)or'?'):gsub('{n}',tostring(e.n or'')):gsub('<([^<>|]*)|([^<>|]*)>',b.person and b.person.sex==2 and'%2'or'%1'))end
function u.def()return u.s and bA[u.s.id]end
function u.chapter()local S=u.def();return S and S[u.s.ch]end
function u.whyTown(c,al)local C=''for w,x in ipairs(u.mods)do
if x.cid==c and(x[al]or 0)~=0 then
C=C..(x[al]<0 and d(false,' The town has not recovered from the disaster yet.')or d(false,' What you did helped too.'))
end
end
for w,A in ipairs(L.here(c))do
if(ar[A.k][al]or 0)~=0 then C=C..' '..E(ar[A.k].t)..'.'end
end
return C
end
function u.start(ad,c)if not bA[ad]then u.s=nil;return end
u.s={id=ad,ch=1,day=b.elapsed or 0,wk=0,pend=true}
if bA[ad][1].start then bA[ad][1].start(u.s,c)end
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
local j=k.o[f]
return i.tx(function()if j[2]and j[2](a,e)==false then return false end
e.pend=false;u.pending=false
e.day,e.wk=b.elapsed or 0,a.weeksExp or 0
b.log(E(u.def().t),E(j[1])..'.')if not k.done then
e.ended=true
b.log(E(u.def().t),d(false,'The story is over.'))
end
return true
end)end
function u.aimText()local e,k=u.s,u.chapter()if not e or not k then return nil end
if e.ended then return d(false,'The story is over.')end
if e.pend then return d(false,'Waits for your decision')end
return cA(k.aim)
end
local function eR()local g=0;for w,k in ipairs(ap.contacts)do if(k.trust or 0)>=55 then g=g+1 end end;return g end
local bY={{{false,'A house of my own'},{false,'in good repair, 8/10'},function()local K=0;for w,D in ipairs(_.allProps())do K=B(K,D[2].cond)end;return K,8 end},
{{false,'$2000 to my name'},{false,'in cash'},function(a)return B(0,a.cash),2000 end},{{false,'A university degree'},{false,'education 4 of 4'},function(a)return a.edu or 1,4 end},{{false,'Master of a trade'},{false,'any craft at 75/100'},function(a)local K=0;for w,z in pairs(a.crafts or{})do K=B(K,z)end;return K,75 end},
{{false,'Mayor of a town'},{false,'win an election'},function()return b.Politics and b.Politics.mayorCid>0 and 1 or 0,1 end},{{false,'Five friends'},{false,'trust 55 or more'},function()return eR(),5 end},
{{false,'See the world'},{false,'visit 12 settlements'},function()return#ap.visitedCityIds(),12 end},{{false,'A factory'},{false,'a business with three shops'},function()local K=0;for w,s in ipairs(b.Biz and b.Biz.firms or{})do if not s.illegal then K=B(K,s.level or 1)end end;return K,3 end},
{{false,'Golden hands'},{false,'10 hard tasks with three stars'},function()return b.Hands and b.Hands.three or 0,10 end},{{false,'A thousand roads'},{false,'5000 km on runs and calls'},function()return b.Runs and b.Runs.km or 0,5000 end},
}u.GOALS=bY
function u.goalTitle()local Y=bY[u.goal];return Y and E(Y[1])or nil end
function u.goalProgress(h)local Y=bY[h or u.goal];if not Y then return 0,1 end;return Y[3](b.person)end
local function em(a,T)if u.goal==0 or u.goalDone then return end
local v,K=u.goalProgress()if v>=K then
u.goalDone=true
P(a,25)local aN=d(false,'Life goal reached: ')..u.goalTitle()..'!'b.log(d(false,'Goal'),aN)if T then T.stopReason=aN end
end
end
function u.epitaphLine()
local C={}if u.goal>0 then C[#C+1]=d(false,'Goal "')..u.goalTitle()..(u.goalDone and d(false,'" reached')or d(false,'" remained a dream'))end
if u.s and u.s.ended then C[#C+1]=d(false,'story "')..E(u.def().t)..d(false,'" lived to the end')end
return#C>0 and(table.concat(C,', ')..'.')or nil
end
local function dy(c)local aa=b.Jobs and b.Jobs.current;return aa and aa.cid==c and aa or nil end
local function bu(c,g)for w,k in ipairs(ap.contacts)do if k.cid==c then k.trust=Q((k.trust or 20)+g,0,100)end end end
local c9={{false,'I see'}}ar={epidemic={weeks=5,care=-2,econ=-4,ill=25,t={false,'Epidemic'},x={false,'Whole houses are ill in {c}. The hospital is full and shops are locked. They say it will last a month.'},
e={false,'Much higher risk of illness. Food, sleep under a roof and a cleaner town help.'},o={{{false,'Take care: buy medicine ($6)'},function(a)if not aq(a,6)then return false end;a.meds=(a.meds or 0)+1 end},
{{false,'Help at the hospital (25 energy)'},function(a,A)if a.energy<30 then b.err=d(false,'Not enough energy.');return false end;a.energy=a.energy-25;F.gainCraft(a,12,6);bu(A.cid,8);ai(A.cid,10);if b.rollHero(100)<=30 then a.illness=B(a.illness or 0,1)end end},
{{false,'Carry on as usual'}}}},harvest={weeks=8,land=true,food=1,t={false,'Crop failure'},x={false,'The harvest has failed. Bread gets dearer every market day and villages slaughter their cattle.'},
e={false,'Food costs $1 more a day, shop rations cost half as much again.'},o={{{false,'Stock up: 3 rations for $6'},function(a)if not aq(a,6)then return false end;a.rations=(a.rations or 0)+3 end},{{false,'Bear with it'}}}},
strike={weeks=2,econ=-8,job=true,t={false,'Strike'},x={false,'The workers of {c} are in the square demanding a raise. Your colleagues stand at the gate and watch which way you go.'},
e={false,'Both neighbours and the boss will remember your choice.'},o={{{false,'Join the strike (a week unpaid)'},function(a,A)local aa=dy(A.cid);bu(A.cid,10)if aa then aa.shiftsDone=0;if b.rollHero(100)<=60 and(aa.raises or 0)<3 then aa.basePay=(aa.basePay or aa.weeklyPay)+3;aa.raises=(aa.raises or 0)+1;aa.weeklyPay=b.Jobs.effectivePay(a,aa.basePay,aa.craftId);b.err=d(false,'The boss gave in: +$3 a week.')else b.err=d(false,'The boss did not give in.')end end
end},{{false,'Work for two (+$8)'},function(a,A)a.cash=a.cash+8;a.energy=B(0,a.energy-15);bu(A.cid,-12)end},{{false,'Call in sick'},function(a)a.stress=Q((a.stress or 0)+6,0,100)end}}},building={weeks=10,econ=14,t={false,'Big construction'},
x={false,'Building has begun in {c}: rails, bricks, and a recruiter who signs up everyone.'},e={false,'More jobs and better pay.'},
o={{{false,'Work there for a day (+$9, 25 energy)'},function(a)if a.energy<30 then b.err=d(false,'Not enough energy.');return false end;a.energy=a.energy-25;a.cash=a.cash+9;F.gainCraft(a,4,3)end},{{false,'Good to know'}}}},
fair={weeks=1,econ=4,biz=1.3,price=0.85,t={false,'The fair'},x={false,'The fair has come to {c}: a carousel, the smell of honey, traders shouting over each other.'},
e={false,'For a week goods are cheaper and your business sells more.'},o={{{false,'Enjoy yourself ($4)'},function(a,A)if not aq(a,4)then return false end;P(a,18);bu(A.cid,3)end},
{{false,'Mind a stall (+$7, 18 energy)'},function(a)if a.energy<22 then b.err=d(false,'Not enough energy.');return false end;a.energy=a.energy-18;a.cash=a.cash+7;F.gainCraft(a,9,3)end},{{false,'Walk past'}}}},
flood={weeks=6,clean=-3,econ=-6,t={false,'Flood'},x={false,'The water rose overnight. Benches and fences float through the lower quarters of {c}.'},e={false,'The water is dirty, so illness will spread.'},
o={{{false,'Carry sandbags (22 energy)'},function(a,A)if a.energy<26 then b.err=d(false,'Not enough energy.');return false end;a.energy=a.energy-22;bu(A.cid,8);ai(A.cid,12);A.left=B(1,A.left-3)end},{{false,'Save your own things'}}}},
crisis={weeks=20,land=true,econ=-14,t={false,'Economic crisis'},x={false,'The banks closed for a day, then for a week. The papers sound cheerful, but there are queues at the labour offices.'},
e={false,'Fewer jobs and lower pay across the country for about five months.'},o={c9}},boom={weeks=16,land=true,econ=10,t={false,'Good times'},x={false,'The factories have orders for a year ahead. Even the grumblers admit that life is easier.'},
e={false,'More work and better pay across the country.'},o={c9}},war={weeks=44,land=true,econ=-8,food=1,t={false,'War'},x={false,'In the morning the loudspeakers in the square of {c} spoke in an even voice instead of playing music. The border was crossed at dawn. Queues for salt formed before he finished.'},
e={false,'Food is dearer and work scarcer. People are called up. Who wins will be clear in many months.'},o={{{false,'Wait for the papers'},function(a)if F.age(a)<=50 and not(b.Politics and b.Politics.mayorCid>0)then b.Scene.push('draft',{})end end},
{{false,'Volunteer'},function(a)if F.age(a)>50 then b.err=d(false,'They said: "Thank you, but no."')else b.Scene.push('draft',{})end end},{{false,'Send parcels to the front ($5)'},function(a,A)if not aq(a,5)then return false end;bu(A.cid,6);ai(A.cid,6)end}}},
}L.KINDS=ar
local function a8(A,c)if A.cid==c then return true end
local o=p.Cities()[c or 0]return A.co~=nil and o~=nil and o.country==A.co
end
local function dP(c,al,an)local y=an or 0
for w,A in ipairs(L.list)do
local f=ar[A.k]
if f and f[al]and a8(A,c)then y=y+f[al]end
end
return y
end
function L.illnessRisk(c)return c and dP(c,'ill')or 0 end
function L.foodExtra()local c=p.S(b.hero);return c and M(2,dP(c,'food'))or 0 end
function L.priceMult(o,eX)
local x=1
for w,A in ipairs(L.list)do
if a8(A,o.id or 0)then
local f=ar[A.k]if f.price then x=x*f.price end
if f.food and eX==1 then x=x*1.5 end
end
end
return x
end
function L.bizMult(s)local x=1
for w,A in ipairs(L.list)do if ar[A.k].biz and a8(A,s.cid)then x=x*ar[A.k].biz end end
return x
end
function L.here(c)local C={}for w,A in ipairs(L.list)do if a8(A,c)then C[#C+1]=A end end
return C
end
function L.title(A)return E(ar[A.k].t)end
function L.effect(A)return E(ar[A.k].e)end
local function en(o,S)
local c,bn=o.id or 0,0
local v={care=0,clean=0,safe=0}for w,x in ipairs(u.mods)do
if x.cid==c then
local f=(x.total or 0)==0 and 1 or B(0,x.left)/x.total
for y in pairs(v)do v[y]=v[y]+(x[y]or 0)*f end
bn=bn+(x.econ or 0)*f
end
end
for w,A in ipairs(L.list)do
if a8(A,c)then
local f=ar[A.k]for y in pairs(v)do v[y]=v[y]+(f[y]or 0)end
bn=bn+(f.econ or 0)end
end
for y,z in pairs(v)do if z~=0 then S[y]=Q(ac((S[y]or 5)+z),1,10)end end
o.econMod=bn~=0 and ac(bn)or nil
end
function L.spawn(aB,c)
local f=ar[aB]local o=p.Cities()[c]local A={k=aB,cid=not f.land and c or nil,co=f.land and o.country or nil,left=f.weeks}L.list[#L.list+1]=A
if aB=='war'and b.Past then b.Past.warStart(A)end
local e8=not(b.jailed and b.jailed())and(p.S(b.hero)==c or(f.land and p.C(b.hero)==o.country))
local bi=f.land and p.title(p.Countries()[o.country])or p.title(o)b.log(d(false,'Event'),E(f.t)..' · '..bi..'.')L.news=E(f.t)..': '..bi
if e8 then L.pending=A;A.seen=c end
X.refresh()return A
end
local function fm()
local c=p.S(b.hero)local b4=p.Cities()if not c or b4[c].ghost or b.rollHero(100)<=30 then
for w=1,12 do local y=b.rollHero(#b4);if not b4[y].ghost then c=y;break end end
end
if not c then return end
local o=b4[c]local aD={'epidemic','building','fair','fair','harvest'}
if dy(c)and o.class>=2 then aD[#aD+1]='strike'end
local dU=false
for S=1,6 do local dI=p.near(o.cells[1],S);if dI and p.W(dI)~=nil then dU=true end end
if dU then aD[#aD+1]='flood'end
if b.Past and b.Scene.dice(9)==1 and not b.Past.recentWar(o.country,12)then aD={'war'}end
if#aD>1 and b.rollHero(4)==1 then aD[#aD+1]='crisis';aD[#aD+1]='boom'end
for w=1,4 do
local aB=aD[b.rollHero(#aD)]local dh=aB==L.last
for w,A in ipairs(L.list)do if a8(A,c)and(A.k==aB or(ar[aB].land and ar[A.k].land))then dh=true end end
if not dh then L.last=aB;L.spawn(aB,c);return end
end
end
local function c3(a,T)local b3=false
for h=#L.list,1,-1 do
local A=L.list[h]A.left=A.left-1
if A.left<=0 then
table.remove(L.list,h);b3=true
if A.k=='war'and b.Past then b.Past.warEnd(A)end
if a8(A,p.S(b.hero))then b.log(d(false,'Event'),E(ar[A.k].t)..d(false,': it is over.'))end
end
end
for h=#u.mods,1,-1 do
local x=u.mods[h]if(x.total or 0)>0 then
x.left=x.left-1
if x.left%8==0 then b3=true end
if x.left<=0 then table.remove(u.mods,h);b3=true end
end
end
if b3 then X.refresh()end
if a.alive and(b.elapsed or 0)>=L.next and not L.pending and not b.noEvents then
L.next=(b.elapsed or 0)+18+b.rollHero(24)fm()if L.pending and T then T.stopReason=E(ar[L.pending.k].t)..'.'end
end
em(a,T)end
function u.pickTown(aA)local j=a6[b.originPick or 1]if not j then return nil end
if j.native and not j.pick then return aA[b.rollHero(#aA)],true end
if j.foreign then
local bo=b.person and b.person.home
for w=1,20 do
local k=aA[b.rollHero(#aA)]
if not bo or p.Cities()[k].country~=(p.Cities()[bo]or{}).country then return k,false end
end
end
return j.pick and j.pick(aA)or nil,j.native
end
function u.begin(a,c)local j=a6[b.originPick or 1]or a6[1]u.origin=b.originPick or 1
if j.foreign and a.home==c then
for ad,o in ipairs(p.Cities())do if not o.ghost and o.country~=p.Cities()[c].country then a.home=ad;break end end
end
if b.Past then b.Past.compose(a,c,j.id)end
if j.go then j.go(a,c)end
if b.Past and b.Past.noDad(j.id)then a.noDad=true end
_.syncHousing()if#u.mods>0 then X.refresh()end
local ay=F.age(a)local fp=({plain=1,lame=1,face=1,deaf=1,lungs=1,debt=1})[j.id]and a.startCid==a.home
if fp then b.Jobs.begin(a,c,(ay<20 and 45 or ay<25 and 70 or ay<62 and 90 or 45)-(j.id~='plain'and 25 or 0))end
if not b.noStory then u.start(j.story,c)end
end
local function eC(...)return(i.F[4008]or i.cold(4008,function()return i,d,a6,E,b end))(...)end
local function eH(...)return(i.F[4009]or i.cold(4009,function()return d,u,E,b,p,cA end))(...)end
local function ex(...)return(i.F[4010]or i.cold(4010,function()return d,u,E,b,p,ah,Q,cA,O,M end))(...)end
local function ey(...)return(i.F[4011]or i.cold(4011,function()return bY,d,u,E,b,O end))(...)end
local function eN()local A=L.pending
if not A then b.screen=p.S(b.hero)and'place'or'map';return end
local f=ar[A.k]local c=A.cid or A.seen or p.S(b.hero)or 1
local o=p.Cities()[c]b.header(E(f.t),A.co and p.title(p.Countries()[A.co])or p.title(o))local N=b.wrap((E(f.x):gsub('{c}',p.title(o))),92,444,30)+14
b.line(14,N,466,N)N=b.wrap(E(f.e),N+12,444,26)+20
for h,j in ipairs(f.o)do
b.btn(8,N,464,68,E(j[1]),function()local et=i.tx(function()if j[2]and j[2](b.person,{cid=c,left=A.left})==false then return false end
L.pending=nil
if b.Habit then b.Habit.world(A.k,h)end
return true
end)if et then
local Z=b.Week and b.Week.lastReport
b.screen=Z and not Z.seen and'week_report'or(p.S(b.hero)and'place'or'map')end
end)N=N+78
end
end
local function aw()u.s,u.pending,u.goal,u.goalDone,u.mods,u.origin=nil,false,0,false,{},1
L.list,L.pending,L.next,L.news,L.last={},nil,25,nil,nil
end
i.reg('story',{pickTown=u.pickTown,begin=u.begin,city_mod=en,day_step=function(a)if a and a.traits and a.traits.shell then a.stress=Q((a.stress or 0)+2,0,100)end
u.check()end,week_end=c3,reset=aw,extra=function()return{o=u.origin,s=u.s,g=u.goal,gd=u.goalDone,m=u.mods,e=L.list,n=L.next,w=L.news,l=L.last,p=L.pending and L.pending.k,ps=L.pending and L.pending.seen}
end,setExtra=function(y)aw()u.origin,u.s,u.goal,u.goalDone=y.o or 1,y.s,y.g or 0,y.gd or false
u.mods,L.list,L.next,L.news,L.last=y.m or{},y.e or{},y.n or(b.elapsed or 0)+25,y.w,y.l
if not a6[u.origin]then u.origin=1 end
if u.s and not bA[u.s.id]then u.s=nil end
for h=#L.list,1,-1 do if not ar[L.list[h].k]then table.remove(L.list,h)end end
for w,A in ipairs(L.list)do if A.k==y.p then L.pending=A;A.seen=y.ps end end
u.pending=(u.s and u.s.pend and not u.s.off)or false
end,deal_cards=function(as)local e=u.s
if e and not e.ended and not e.off then
as[#as+1]={E(u.def().t)..': '..u.aimText(),function()b.screen=e.pend and'story'or'fate'end}end
if u.goal>0 then
local v,K=u.goalProgress()as[#as+1]={d(false,'Goal: ')..u.goalTitle()..' · '..(u.goalDone and d(false,'reached')or(b.num(O(v))..' / '..b.num(K))),b.go('fate')}
else
as[#as+1]={d(false,'No life goal chosen'),b.go('goals')}end
for w,A in ipairs(L.here(p.S(b.hero)or 0))do
as[#as+1]={E(ar[A.k].t)..d(false,': ')..A.left..d(false,' wk left'),function()b.err=E(ar[A.k].e)end}
end
end,screens={origin=eC,story=eH,fate=ex,goals=ey,world_event=eN},})
end
do
local b=i.V
local O,M,B,ac,Q=i.math.fl,i.math.min,i.math.max,i.math.round,i.math.clamp
local d,ax=b.L,b.roll
local p,X,ap,F=b.World,b.Civic,b.Know,b.Hero
local J={issues={},view=nil,mon=0,plan=nil,gap=3,recent={},rng=1}
local dY=6
local function W(g)J.rng=(J.rng*16807+11)%100003
return 1+O(J.rng/7)%g
end
local function E(z)return z and d(z[1],z[2])or''end
local function dF(er)local w,x,N=b.future(er or 0);return N*12+x end
local d0={{false,'January'},{false,'February'},{false,'March'},{false,'April'},{false,'May'},{false,'June'},{false,'July'},{false,'August'},{false,'September'},{false,'October'},{false,'November'},{false,'December'}}
local function dE(g)return E(d0[(g-1)%12+1])..' '..O((g-1)/12)end
local da={{false,'Morning Herald'},{false,'Voice of the Land'},{false,'Free Word'},{false,'New Times'},{false,'Road Gazette'},{false,'Honest Neighbour'}}
local function fc()return E(da[ax((p.C(b.hero)or 1)*13,5,#da)])end
local ee={{{false,'{l} and {k} argue over the border'},{false,'A commission has been pacing out a stream for {n} days. Each side has its own stream and its own paces.'}},
{{false,'Trade treaty signed'},{false,'{l} and {k} cut duties on grain and nails. The ministers shook hands and swapped briefcases by mistake.'}},
{{false,'Bridge at {a} opened'},{false,'It took {n} years to build. The ribbon was cut twice: the first scissors were blunt.'}},{{false,'Floods in the south'},{false,'{k}: the water is gone, but {n} villages have lost their mills. Clothes and dishes are being collected.'}},
{{false,'Expedition returns'},{false,'Scholars from {a} sought an ancient temple and found {n} wells and a hermit.'}},{{false,'Flight over the mountains'},{false,'A pilot took off at {a} and landed at {b}. She says that from above it all fits in a palm.'},1910,1960},
{{false,'Radio reaches the outskirts'},{false,'{l}: the weather is now known at once and not a week later. The old trust neither.'},1922,1950},
{{false,'A television in every club'},{false,'{l}: for the first show in {a} people brought chairs, pillows and grandmothers.'},1950,1970},{{false,'A satellite overhead'},{false,'A bright dot was seen over {a} and {b}. The astronomer asks people to stop calling at night.'},1957,1985},
{{false,'Machines count faster than people'},{false,'An office in {a} installed a computer. The accountant beat it, but only until lunch.'},1965,1999},
{{false,'The world in one network'},{false,'{l} connects schools to the internet. The first message from pupils asked to cancel lessons.'},1995,2100},
{{false,'A harvest without records'},{false,'{k} brings in the grain. They call it "all right", which is high praise from a farmer.'}},{{false,'Old ship found'},{false,'A boat {n} centuries old was raised near the shore. A lock without a key lay in it.'}},
{{false,'Refugees pass through {a}'},{false,'{k}: trouble in the north. Locals opened the school as a shelter and take turns cooking soup.'}},{{false,'A medicine is proven'},{false,'Doctors in {a} cure coughs twice as fast. Chemists ask people not to buy it all at once.'}},
{{false,'Warehouse fire'},{false,'{b}: {n} wool barns burned down. Everyone got out, the watchman carried the cat and the cash box.'}},{{false,'Eclipse'},{false,'{l}: dark for {n} minutes. The roosters of {a} crowed twice and took offence.'}},
{{false,'New railway'},{false,'Engineers are laying a line towards {b}. They promise {n} years, the workers laugh.'},1900,1975},}local eb={{{false,'Minister resigns'},{false,'{l}: health was given as the reason. The whole square saw how rosy the minister looked.'}},
{{false,'Parliament argued till dawn'},{false,'They debated a window tax, passed {n} amendments and lost the bill itself.'}},{{false,'Mayor of {a} promises a fountain'},{false,'{m} has promised it for {n} years. The pipes have arrived, the water has not.'}},
{{false,'Town hall audited'},{false,'{a}: money and {n} chairs are missing from the treasury. {m} says the chairs will turn up.'}},{{false,'Money for schools'},{false,'{l}: three times more for textbooks. Teachers ask for firewood as well.'}},
{{false,'Row over bread prices'},{false,'Some want a fixed price, some a free one. The bakers of {a} want some sleep.'}},{{false,'Elections without surprises'},{false,'{b}: the one who mended the road won. The rival had promised to mend it for longer.'}},
{{false,'Women on the council'},{false,'{a}: {n} women councillors for the first time. They found the missing bathhouse budget at once.'},1900,1965},
{{false,'New police uniform'},{false,'{l}: twice as many buttons. Crooks in {b} are pleased: they hear them coming.'}},{{false,'Officials to be cut'},{false,'A committee of {n} departments was set up for it. The departments already want assistants.'}},
{{false,'The quiet law'},{false,'{a}: no singing after ten at night. The choir rehearses in a whisper.'}},{{false,'Ambassadors exchanged'},{false,'{l} and {k} are talking again. The ambassadors have played {n} games of draughts, all square.'}},
{{false,'Bathhouse riot'},{false,'{b}: the price doubled. People came to wash in the town hall and the price came back down.'}},{{false,'Nameless monument'},{false,'{a} put up a bronze horseman. A commission will decide who he is in {n} months.'}},
}local bx={{{false,'Goat elected elder'},{false,'A village near {a}: the goat beat both rivals. No complaints so far.'}},{{false,'Tower clock runs backwards'},{false,'{a} is {n} hours younger. The clockmaker wants to be paid for each of them.'}},
{{false,'Fish with a ring'},{false,'An angler found a wedding ring in a pike. His wife knew it as her own. A talk awaits him.'}},{{false,'Ghost was the watchman'},{false,'{b}: a white figure scared people for {n} weeks. The watchman was cold and wore a sheet.'}},
{{false,'Pumpkin bigger than a cart'},{false,'It was bound for the fair in {a} but never arrived: hedgehogs moved in.'}},{{false,'House moved overnight'},{false,'{b}: the owner fell asleep in one street and woke in another. Neighbours smile and say nothing.'}},
{{false,'Parrot testifies'},{false,'The court of {a} heard the bird. It named the thief, the judge and {n} rude words.'}},{{false,'The longest wedding'},{false,'It lasted {n} days. The groom from {b} remembers only the first.'}},
{{false,'Lights over the field'},{false,'A shepherd saw {n} lights standing still. The grass is flat there and the sheep are thoughtful.'}},{{false,'Letter took forty years'},{false,'{a}: the postman delivered a love letter. The addressee asks to send the answer: "Yes".'}},
{{false,'Porch stolen'},{false,'{b}: the owner stepped out for the paper and fell. Wanted: a porch with three steps.'}},{{false,'Cat on the payroll'},{false,'A mill in {a} hired a cat. {n} dozen mice in a month and never late.'}},
{{false,'Who is the oldest?'},{false,'Two old men of {b} add a year each week. Both are now over a hundred and twenty.'}},{{false,'A rain of frogs'},{false,'It lasted {n} minutes. The professor blamed the wind, the chemist filled a jar.'}},
{{false,'Ate a boot on a bet'},{false,'A man from {a} did it in {n} hours. He gives the other boot away.'}},{{false,'The talking well'},{false,'The well answered questions for {n} days, until a boy with a bucket was taken out of it.'}},
{{false,'Thief returns purse'},{false,'The note said: "I felt ashamed, there are only debts in it." The owner is touched.'}},{{false,'Fridge on the balcony'},{false,'{b}: the pigeons learned to open it. {n} cutlets are missing.'},1955,2100},
{{false,'Horoscope: a month of change'},{false,'The stars say: do not argue with the boss, do not borrow, finish your soup.'}},{{false,'Horoscope: expect guests'},{false,'A journey is possible, so is money. If neither comes, go to bed early.'}},
}local cp={ee,{},eb,bx}local bV={{{false,'Hands wanted to unload flour. Paid at once.'},{false,'Help: 2 h, 14 energy, $5'},120,14,{cash=5}},{{false,'Lost: a ginger dog. Answers to sausage. Reward.'},{false,'Search: 3 h, 10 energy'},180,10,{cash=4,stress=-4},{false,'The dog found you. The owner wept and pressed money on you.'},{false,'No dog, but you walked the whole town.'}},
{{false,'A retired teacher seeks someone to tell about mechanics. Free, with tea.'},{false,'Listen: 2 h, 6 energy'},120,6,{craft={6,4},satiety=4}},{{false,'Hot food for firewood. Old lady, ground floor.'},{false,'Chop: 2 h, 12 energy'},120,12,{satiety=25,trust=2}},
{{false,'Amateur theatre needs a tree. No lines.'},{false,'Play the tree: 3 h, 8 energy'},180,8,{stress=-14,trust=3}},{{false,'The editors need a list of tenants copied. Handwriting matters.'},{false,'Copy: 3 h, 8 energy, $4'},180,8,{cash=4,craft={15,3}}},
{{false,'Miracle water against all ills. Hardly cloudy.'},{false,'Buy for $2'},30,0,{cash=-2,health=4},{false,'Tastes like tea with a nail, but you feel better.'},{false,'Plain water. The seller is gone.'}},
{{false,'Draughts partner wanted. The last one gave up.'},{false,'Play: 2 h, 3 energy'},120,3,{stress=-10,trust=2}},}local function cB(c)local a9
for w,k in ipairs(ap.contacts)do if(not c or k.cid==c)and(not a9 or(k.trust or 0)>(a9.trust or 0))then a9=k end end
return a9
end
local cn={{'health','здоровье','health'},{'energy','бодрость','energy'},{'satiety','сытость','food'},{'stress','нервы','stress'}}local function cs(a,V,c)local C={}local function R(e)C[#C+1]=e end
if not V then return''end
if V.cash then
local S=B(-(a.cash or 0),V.cash);a.cash=a.cash+S
if S~=0 then R((S>0 and'+$'or'-$')..math.abs(S))end
end
for w,g in ipairs(cn)do
local f=g[1]if V[f]then
local ak=a[f]or 0
local a1=f=='health'and F.healthCap(a)or 100
a[f]=V[f]>0 and B(ak,M(a1,ak+V[f]))or M(ak,B((f=='health'or f=='satiety')and 15 or 0,ak+V[f]))
local S=ac(a[f]-ak)if S~=0 then R(d(g[2],g[3])..(S>0 and' +'or' ')..S)end
end
end
if V.rations then a.rations=(a.rations or 0)+V.rations;R(d(false,'ration +')..V.rations)end
if V.meds then a.meds=(a.meds or 0)+V.meds;R(d(false,'medicine +')..V.meds)end
if V.craft then F.gainCraft(a,V.craft[1],V.craft[2]);R(F.craftName(V.craft[1])..' +'..V.craft[2])end
if V.trust then
local k=cB(c)if k then k.trust=Q((k.trust or 0)+V.trust,0,100);R(k.name..d(false,': trust ')..(V.trust>0 and'+'or'')..V.trust)end
end
return#C>0 and' ('..table.concat(C,', ')..')'or''end
local function b6()local o=p.city(b.hero)return dF(o and(o.class>=3 and 0 or o.class==2 and-1 or-4)or-4)end
local function cF(g)for w,a0 in ipairs(J.issues)do if a0.n==g then return a0 end end end
local function cH(cV,g,e9)local bl=p.Cities()for h=0,30 do
local y=ax(cV+h*7,g,#bl)if not bl[y].ghost and y~=e9 then return y end
end
return p.S(b.hero)or 1
end
local function ff(bs,g,eo,C)local aD,am=cp[bs],{}local N=O((g-1)/12)for h,v in ipairs(aD)do if N>=(v[3]or 0)and N<=(v[4]or 9999)then am[#am+1]=h end end
for aa=1,eo do
local h=am[(ax(bs*91,17,#am)+g*3+aa*1)%#am+1]local v=cH(g*11+bs*5+aa,3)C[#C+1]={bs,'T',h,v,cH(g*13+bs*7+aa,9,v),1+ax(g*5+aa,bs,8)}end
end
local function dk(...)return(i.F[4012]or i.cold(4012,function()return J,b,p,ff,ac end))(...)end
local function eg(...)return(i.F[4013]or i.cold(4013,function()return X,ap,d,b,p,M end))(...)end
function J.buy(...)return(i.F[4014]or i.cold(4014,function()return bV,i,dY,d,J,b,p,eg,dk,b6,cF,ax end))(...)end
local function ct(...)return(i.F[4015]or i.cold(4015,function()return X,d,cp,E,b,p,Q,ac end))(...)end
local cj={{'town',{false,'A coin shone on the pavement. Nobody turned round.'},{cash=1}},{'town',{false,'A pocket tore and the change stayed somewhere in the street.'},{cash=-2}},
{'town',{false,'A neighbour brought a plate of pies: she had baked too many.'},{satiety=14,stress=-3}},{'town',{false,'Cats howled all night. In the morning everyone had the same face.'},{energy=-8}},
{'town',{false,'An old man on a bench told of his days as a ship\'s boy. Hard to leave.'},{stress=-8}},{'town',{false,'Mistaken for someone else and hugged hard. Awkward and nice.'},{stress=-5}},
{'town',{false,'Scolded in a queue for nothing. The right reply took all day to find.'},{stress=7}},{'town',{false,'An hour\'s work turned up: moving someone\'s wardrobe.'},{cash=3,energy=-7}},
{'town',{false,'A stray dog walked you to the door and left, as if on duty.'},{stress=-6}},{'town',{false,'Tasted the cheese at the market, then more cheese. Forgot to buy.'},{satiety=8}},
{'town',{false,'A street musician played that very song. He earned a coin.'},{cash=-1,stress=-10}},{'town',{false,'A bad cutlet. The diary would not survive the details.'},{health=-4,satiety=-12}},
{'town',{false,'A fortune teller promised a journey and money. She took the money at once.'},{cash=-1,stress=-3}},{'city',{false,'A wallet was lifted in the crowd. Luckily half empty.'},{cash=-4,stress=6}},
{'city',{false,'Got lost in the lanes and found a tiny garden with a fountain.'},{stress=-9,energy=-4}},{'city',{false,'They gave out a trial magazine and soup. The magazine was so-so.'},{satiety=10}},
{'small',{false,'{c}: a cow took the road. Traffic stopped till evening.'},{stress=-4}},{'small',{false,'Asked to dig potatoes. Paid in potatoes.'},{energy=-9,rations=1}},
{'small',{false,'So many stars over the roofs that bedtime was forgotten.'},{stress=-9,energy=-5}},{'job',{false,'{w}: sudden praise from the boss in front of everyone. Ears burned till lunch.'},{stress=-8}},
{'job',{false,'{w}: someone ate your lunch and left a note saying "thanks".'},{satiety=-10,stress=3}},{'job',{false,'{w}: you helped a newcomer, who repaid you with a pie.'},{satiety=9,energy=-3}},
{'job',{false,'{w}: a broken tool was paid for from the common box.'},{cash=-2}},{'job',{false,'{w}: laughed all day at one joke. By morning it was no longer funny.'},{stress=-7}},
{'street',{false,'A night watchman let you in to warm up and poured some tea.'},{health=2,energy=10}},{'street',{false,'A passer-by quietly left a parcel of bread.'},{rations=1}},
{'street',{false,'A downpour before dawn. Nothing is dry.'},{health=-4,stress=5}},{'home',{false,'A tin under the floorboard held coins and somebody\'s tooth.'},{cash=4}},
{'home',{false,'The roof leaked straight into a pot. It was oddly calming.'},{cash=-2,stress=-2}},{'home',{false,'Furniture moved: the bed is by the window now. Sleep is better.'},{energy=9}},
{'friend',{false,'{f} drops in for no reason. You sat till dark.'},{stress=-9,trust=3}},{'friend',{false,'You and {f} argued over nothing. By evening both were right.'},{stress=5,trust=-3}},
{'friend',{false,'{f} brings a jar of jam: "Nowhere to put it."'},{satiety=8,trust=2}},{'friend ill',{false,'{f} hears you are ill and leaves medicine at the door.'},{meds=1}},
{'firm',{false,'The first customer bought without looking and left whistling.'},{cash=3,stress=-4}},{'firm',{false,'Someone added a letter to your sign. The meaning changed a lot.'},{stress=4}},
{'mayor',{false,'Petitioners filled the porch from dawn. One came just to say hello.'},{energy=-5,stress=2}},{'poor',{false,'The baker looked at the empty purse and wrapped up yesterday\'s bread.'},{satiety=15}},
{'rich',{false,'A distant relative appeared. Very distant and deep in debt.'},{cash=-6,stress=3}},{'rich',{false,'The tailor knew your face and opened the door. A pleasant trifle.'},{stress=-5}},
{'winter old',{false,'Frost drew a whole forest on the glass. A pity to light the stove.'},{stress=-5}},{'winter town',{false,'Slipped by the well. Passers-by gave it eight out of ten.'},{health=-3}},
{'spring town',{false,'The ice broke and the whole town stood silent on the bank.'},{stress=-8}},{'summer',{false,'Swam till dark. A goat took the clothes and later returned them.'},{stress=-10,energy=-4}},
{'autumn',{false,'Gathered mushrooms. All edible, as tested.'},{satiety=12}},{'road',{false,'A fellow traveller shared bread and silence. The best talk of the year.'},{satiety=12,stress=-4}},
{'road',{false,'A foot rubbed raw. The rest was walked like a duck.'},{health=-2,energy=-6}},{'road',{false,'An oak by the road was carved with names. Yours is there now.'},{stress=-6}},
{'prison',{false,'A cellmate made chessmen of bread. The queen was lost to the mice.'},{stress=-6}},{'prison',{false,'A plane crossed the sky at exercise time. It was discussed until lights out.'},{stress=-4}},
{'prison',{false,'A button turned up in the porridge. The whole block looked for its owner.'},{satiety=-5,stress=-2}},{'prison',{false,'The water was cut off. Everyone washed with rain, in turn, at the window.'},{health=-2}},
{'prison',{false,'A cellmate snored so loudly he was given a far corner as a present.'},{energy=-8}},{'prison',{false,'The notches of a former tenant were on the wall. He lost count at forty.'},{stress=4}},
{'prison',{false,'The cook oversalted the soup and apologised. Nobody here remembers such a thing.'},{stress=-5}},{'prison',{false,'A sparrow flew into the workshop and did half a shift.'},{stress=-7}},
{'modern home',{false,'The hot water was cut off in the house. The kettle worked overtime.'},{stress=4}},{'modern home',{false,'The lift stuck between the third and fourth floors. All five got acquainted.'},{stress=-2,energy=-4}},
{'modern home',{false,'The fridge hummed something like an anthem all night.'},{energy=-5}},{'modern home',{false,'The neighbours upstairs bought a piano. Scales began at seven.'},{stress=6}},
{'modern home winter',{false,'The radiators were so hot that the window stayed open in the frost.'},{stress=-4}},{'modern town',{false,'The bus left right under your nose. The next one came empty and warm.'},{stress=-2}},
{'modern city',{false,'The film tore at the cinema. The audience made up the ending aloud.'},{stress=-9}},{'modern city',{false,'The traffic light blinked yellow all day. Drivers greeted each other for once.'},{stress=-3}},
{'tv home',{false,'The whole block watched the match on one TV. They shouted in unison.'},{stress=-8,energy=-3}},{'tv home',{false,'The repairman came for the TV and stayed for two films.'},{cash=-2,stress=-6}},
{'net town',{false,'The office computer froze. For half an hour everyone talked.'},{stress=-5}},{'net home',{false,'An e-mail came from a prince asking for a transfer. It went unanswered.'},{stress=-3}},
{'old home',{false,'The stove smoked until a pigeon was chased out of the chimney.'},{stress=3}},{'old town',{false,'The milkman\'s horse knew every address. The milkman slept.'},{stress=-5}},
{'prison',{false,'An unsigned letter came: "Hold on."'},{stress=-9}},{'prison',{false,'They sang behind the wall all night. The guards joined in.'},{energy=-4,stress=-4}},
}local function e_(a)local c,o=p.S(b.hero),p.city(b.hero)local e={}if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then return{prison=true},c end
e[({'winter','spring','summer','autumn'})[O(b.current()%12/3)+1]]=true
if not o or o.ghost then e.road=true;return e,nil end
e.town=true
if b.modernTown(c)then e.modern=true elseif o.class<=2 and b.year<1985 then e.old=true end
if b.year>=1958 and(e.modern or b.year>=1975)then e.tv=true end
if b.year>=1996 then e.net=true end
e[o.class>=3 and'city'or'small']=true
local aa=b.Jobs and b.Jobs.current
if aa and aa.cid==c and b.weekday()<=5 then e.job=true end
local bv=b.Items
if bv and(bv.lease and(bv.lease.cid==nil or bv.lease.cid==c)or bv.ownedHome[c])then e.home=true elseif not a.tent then e.street=true end
local s=cB(c)if s and(s.trust or 0)>=35 then e.friend=true end
if(a.illness or 0)>0 then e.ill=true end
if b.Biz and b.Biz.hasFirmIn and b.Biz.hasFirmIn(c)then e.firm=true end
if b.Politics and b.Politics.mayorCid==c then e.mayor=true end
if a.cash<5 then e.poor=true elseif a.cash>=400 then e.rich=true end
return e,c
end
function J.happen(a,T,eQ)
local fv,c=e_(a)local h=eQ
if not h then
local bc={}for f,t in ipairs(cj)do
local am=not(t[3].cash and t[3].cash<0 and a.cash<-t[3].cash)if(a.illness or 0)>=2 and(t[3].energy or 0)<0 then am=false end
for U in t[1]:gmatch('%a+')do if not fv[U]then am=false end end
for w,Z in ipairs(J.recent)do if Z==f then am=false end end
if am then
bc[#bc+1]=f
if t[1]~='town'then bc[#bc+1]=f end
end
end
if#bc==0 then return end
h=bc[W(#bc)]end
local t=cj[h]J.recent[#J.recent+1]=h
if#J.recent>16 then table.remove(J.recent,1)end
local s=cB(c)local aa=b.Jobs and b.Jobs.current
local o=p.Cities()[c or 0]local ag=E(t[2]):gsub('{(%a)}',{f=s and s.name or'?',c=o and p.title(o)or'?',w=aa and aa.employer or d(false,'Work')})ag=ag..cs(a,t[3],c)b.log(d(false,'Incident'),ag)
if T then T.diary=ag end
return ag
end
local function eq(a,T)if not a.alive then return end
local g=dF(0)if g~=J.mon then
if J.mon==0 then J.rng=((b.seed or 1)*31+(a.birthY or 1900)*7+(a.startCid or 1))%99991+7 end
J.mon=g
if not J.plan and not b.noEvents and W(2)==1 then
local dz={'fair','building','fair','flood','epidemic'}local k=W(3)>1 and p.S(b.hero)or cH(g,21)if p.Cities()[k]and not p.Cities()[k].ghost then J.plan={k=dz[W(#dz)],cid=k,day=(b.elapsed or 0)+12+W(14)}end
end
end
J.gap=J.gap-1
if J.gap<=0 and W(4)==1 then J.gap=3;J.happen(a,T)end
end
local function c3(a,T)local bg,a4=J.plan,b.Events
if not bg or not a4 or not a.alive or(b.elapsed or 0)<bg.day or a4.pending then return end
J.plan=nil
if b.noEvents or p.Cities()[bg.cid].ghost then return end
for w,A in ipairs(a4.list)do if A.k==bg.k and A.cid==bg.cid then return end end
a4.spawn(bg.k,bg.cid)if a4.pending and T then T.stopReason=a4.title(a4.pending)..'.'end
end
local function eE(...)return(i.F[4016]or i.cold(4016,function()return bV,i,d,J,E,b,p,cs,ct,dk,b6,W,cF,dE,fc end))(...)end
function J.fresh()return p.S(b.hero)~=nil and not cF(b6())end
J.monthName,J.headline=dE,function(a0)return(ct(a0.a[1]))end
J.DAILY,J.POOLS,J.ADS,J.article,J.current=cj,cp,bV,ct,b6
b.Press=J
local function aw()J.issues,J.view,J.mon,J.plan,J.gap,J.recent={},nil,0,nil,3,{}end
J.fx=cs
i.reg('press',{reset=aw,day_step=eq,week_end=c3,extra=function()return{i=J.issues,m=J.mon,p=J.plan,g=J.gap,r=J.recent,s=J.rng}end,
setExtra=function(y)aw()J.issues,J.mon,J.plan,J.gap,J.recent=y.i or{},y.m or 0,y.p,y.g or 3,y.r or{}J.rng=y.s or J.rng
for h=#J.issues,1,-1 do local a0=J.issues[h];if type(a0)~='table'or not a0.a or not bV[a0.ad or 0]then table.remove(J.issues,h)end end
end,screens={press=eE},})
end
do
local b=i.V
local O,M,B,ac,Q=i.math.fl,i.math.min,i.math.max,i.math.round,i.math.clamp
local d=b.L
local p,ap,F=b.World,b.Know,b.Hero
local m={q={},defs={},ext={},rng=1,done={},vil={},vnext=20,workDay=-1}b.Scene=m
function m.dice(g)m.rng=(m.rng*16807+13)%100019
return 1+O(m.rng/7)%g
end
local W=m.dice
local function E(z)return z and d(z[1],z[2])or''end
local bx={['Лев']='Льва',['Пётр']='Петра',['Павел']='Павла',['Отец']='Отца'}function m.cases(ae,aJ)
local g=ae:match('^%S+')or ae
if not b.ru or bx[g]then return bx[g]or g,bx[g]or g end
local e=g:match('^(.*)а$')if e then
local eV=not(e:match('г$')or e:match('к$')or e:match('х$')or e:match('ж$')or e:match('ш$')or e:match('ч$')or e:match('щ$'))return e..(eV and'ы'or'и'),e..'у'
end
e=g:match('^(.*)я$')if e then return e..'и',e..'ю'end
if aJ then return g,g end
e=g:match('^(.*)й$')or g:match('^(.*)ь$')if e then return e..'я',e..'я'end
return g..'а',g..'а'end
function m.say(z,v)v=v or{}local o=p.Cities()[v.c or p.S(b.hero)or 0]local eS,ef=m.cases(tostring(v.n or''),v.f)
local function aP(y)y=tostring(y or''):gsub('%%','%%%%');return y end
local e=E(z):gsub('{n}',aP(v.n)):gsub('{g}',aP(eS)):gsub('{v}',aP(ef)):gsub('{c}',o and aP(p.title(o))or'?'):gsub('{m}',aP(v.m)):gsub('{s}',aP(v.s2)):gsub('{%$(%d+)}',function(g)return b.dollars(b.Politics.big(v.c or p.S(b.hero)or 1,tonumber(g)))end)
for w,f in ipairs({'Отец','Мама','Отца','Маму','Мамы'})do e=e:gsub('([%a\128-\255,] )'..f..'%f[^%w\128-\255]',function(K)return K..b.lower(f)end)end
e=e:gsub('{([^{}|]*)|([^{}|]*)}',v.f and'%2'or'%1')return(e:gsub('<([^<>|]*)|([^<>|]*)>',b.person and b.person.sex==2 and'%2'or'%1'))
end
local bi,du,dD,b1,b2,bE={},{},{},nil,nil,nil
function m.add(es)local fw=bE or m.defs;for f,S in pairs(es)do fw[f]=S end end
function m.later(eY,ad,fy)du[ad]=fy;for f,x in eY:gmatch('([^%s:]+)(%S*)')do bi[f]=ad;if x~=''then dD[f]=x end end end
function m.mark(f)local x=bi[f]and(dD[f]or'')if not x or x==':?'then return m.defs[f]end
local o={}for g,z in x:gmatch(':(%w+)=?([%d%-]*)')do o[g]=z==''or tonumber(z)end
return o
end
function m.shut()b1,b2=nil,nil end
setmetatable(m.defs,{__index=function(w,f)
local ad=bi[f]if not ad or not i.shelf then return end
if b2~=ad then
b1,b2=nil,nil
if b.tidy then b.tidy(true)end
local am,cW=i.shelf(O(ad/100))i.reads=(i.reads or 0)+1
if not am or type(cW)~='table'then b.lost=tostring(cW);return end
local aV=bE
bE={}local dr,D=pcall(cW[ad%100],du[ad]())if dr then b1,b2=bE,ad else b.lost=tostring(D)end
bE=aV
if not dr then return end
end
return b1[f]end})function m.names()local aC={};for f in pairs(m.defs)do aC[#aC+1]=f end;for f in pairs(bi)do aC[#aC+1]=f end;table.sort(aC);return aC end
function m.push(f,v)local S=m.mark(f)if not S or(b.noEvents and not S.must)then return false end
if b.jailed and b.jailed()and not S.jail and not S.must then return false end
for w,D in ipairs(m.q)do if D.k==f then return false end end
m.q[#m.q+1]={k=f,a=v or{}}
b.dirty=true
return true
end
function m.fx(a,V,v)local C=b.Press and b.Press.fx(a,V,p.S(b.hero))or''for f,aM in pairs(m.ext)do
if V[f]then local e=aM(a,V[f],v);if e then C=C..' '..e end end
end
return C
end
m.ext.tr=function(w,z,v)for w,k in ipairs(ap.contacts)do
if k.name==v.n then
k.trust=Q((k.trust or 14)+z,0,100)return k.name..d(false,': trust ')..(z>0 and'+'or'')..z..'.'end
end
end
m.ext.fame=function(w,z)local k=p.S(b.hero);if k and b.Politics then b.Politics.addFame(k,z);return d(false,'Fame ')..(z>0 and'+'or'')..z..'.'end end
m.ext.rec=function(a)a.hasRec=true;return d(false,'You have a recommendation.')end
function m.options(D)local S=m.defs[D.k]return type(S.o)=='function'and S.o(b.person,D.a)or S.o
end
function m.choose(h)local D,a=m.q[1],b.person
if not D or D.r then return false end
local j=m.options(D)[h]if not j then return false end
local V=j[2]if type(V)=='table'and(V.cash or 0)<0 and a.cash<-V.cash then
b.err=d(false,'Not enough money: ')..b.dollars(-V.cash);return false
end
return i.tx(function()local cg=''if type(V)=='function'then
local Z=V(a,D.a)if Z==false then return false end
cg=type(Z)=='string'and Z or''elseif V then cg=m.fx(a,V,D.a)end
local S=m.defs[D.k]local cf=j[3]and m.say(j[3],D.a)or''if b.Odds then b.Odds.xp(1)end
D.r=cf..(cf~=''and cg~=''and'\n'or'')..cg
if D.r==''then D.r=d(false,'So it was done.')end
if not S.quiet then b.log(m.say(S.t,D.a),m.say(j[1],D.a)..(cf~=''and'. '..cf or'.'))end
return true
end)end
function m.close()i.tx(function()table.remove(m.q,1)end)
if m.q[1]then b.screen='scene';return end
local Z=b.Week and b.Week.lastReport
b.screen=Z and not Z.seen and'week_report'or(p.S(b.hero)and'place'or'map')local aM=m.after;m.after=nil;if aM then aM()end
end
local function eF()local D=m.q[1]if not D or not m.defs[D.k]then m.q={};b.screen=p.S(b.hero)and'place'or'map';return end
local S=m.defs[D.k]b.header(m.say(S.t,D.a))local bU=D.a.n and D.a.n~=''and not S.thing and type(D.a.n)=='string'and D.a.f~=nil
local cb=bU and D.a.k and b.Family and b.Family.kids[D.a.k]local function dq(dG)b.card(8,68,116,124)if type(cb)=='table'and cb.n==D.a.n then b.Face.draw(13,74,1.06,b.Face.kid(cb),b.Family.kidAge(cb),dG)else b.Face.who(13,74,1.06,{name=D.a.n,cid=D.a.c,fem=D.a.f and true or false},dG)end
end
if D.r then
local N=bU and B(204,b.wrapAt(D.r,136,76,332,27))+24 or b.wrap(D.r,100,444,30)+24
if bU then dq(1)end
b.btn(8,B(N,300),464,70,d(false,'Go on'),m.close)if b.Habit then b.Habit.button(D,B(N,300)+84)end
return
end
local N=bU and B(200,b.wrapAt(m.say(S.x,D.a),136,76,332,27))or b.wrap(m.say(S.x,D.a),92,444,29)
if bU then dq()end
if S.more then local x=S.more[(b.year+#D.k)%#S.more+1];N=b.wrap(m.say(x,D.a),N+8,444,27)end
N=N+20
for h,j in ipairs(m.options(D))do
b.btn(8,N,464,66,m.say(j[1],D.a),function()m.choose(h)end)N=N+75
end
end
local ck={{1,1,'newyear',{false,'New Year'}},{3,1,'thaw',{false,'Farewell to winter'}},{5,1,'labour',{false,'Labour Day'}},
{6,24,'fires',{false,'Night of bonfires'}},{9,28,'fair',{false,'Harvest fair'}},{11,8,'memory',{false,'Remembrance Day'}}}m.later('newyear thaw labour fires fair memory',101,function()return d,m,b,W,O,B end)function m.nextHoliday()local x,S=b.current(),b.day
for w,t in ipairs(ck)do if t[1]>x or(t[1]==x and t[2]>S)then return E(t[4])..', '..string.format('%02d.%02d',t[2],t[1])end end
return E(ck[1][4])..', 01.01'end
local bB={{3,5,{false,'Spring sowing'},5,26,{cash=4,satiety=10,craft={8,2}},{false,'The soil is cold and smells of iron. By evening your back knows every furrow.'}},
{4,4,{false,'Log driving on high water'},6,34,{cash=9,stress=5},{false,'The logs come like a wall. You held on to your pole and to the foreman\'s song.'},12},
{3,4,{false,'Birch sap and willow to sell'},3,12,{cash=2,satiety=12,mood=4},{false,'The sap is sweet, the buyers are sleepy and the sun is warm already.'}},{5,8,{false,'Fishing'},4,8,'fish'},
{6,7,{false,'Haymaking'},6,32,{cash=5,rations=1,mood=3,craft={8,2}},{false,'You started before the dew dried. Lunch was under a haystack, with one jug of milk for all.'}},{6,8,{false,'Berries in the far wood'},4,14,{rations=2,mood=5,satiety=10},{false,'A full basket and a blue mouth. The bear left you half of the clearing.'}},
{6,9,{false,'Mend roofs before the rains'},5,28,{cash=7,craft={4,2}},{false,'From above the town is small and makes perfect sense.'},8},{8,10,{false,'Potato harvest'},5,28,{cash=3,rations=3},{false,'You are paid partly in potatoes. An honest currency: you can eat it.'}},
{8,10,{false,'Mushrooms'},3,10,{rations=1,mood=6,stress=-8},{false,'Silence, moss, a basket. There was one you did not recognise, so it stayed in the wood.'}},{9,11,{false,'Helping at the mill'},5,24,{cash=5,satiety=8,craft={9,2}},{false,'The miller is deaf from the stones and so he shouts kind words.'}},
{12,2,{false,'Cutting river ice'},5,32,{cash=8,health=-1},{false,'The blocks are clear, with a blade of grass inside. In summer they will keep the butter cold.'},8},
{11,2,{false,'Wood and coal round the yards'},4,26,{cash=5,trust=2},{false,'Every yard offers tea. At the ninth you begged for mercy.'}},{12,3,{false,'Ice fishing'},4,14,'fish'},
{11,3,{false,'Sewing and mending by lamplight'},3,10,{cash=3,craft={2,2}},{false,'There is a blizzard outside and the needle moves by itself. The landlady reads a novel aloud from the end.'}},
{12,2,{false,'Clear snow at the town hall'},3,18,{cash=3,fame=1},{false,'By the end of the first path it was snowing over again.'}},}m.WORK=bB
function m.workNow(x)local C={}
x=x or b.current()local c=b.World.S(b.hero)local e4=c and b.modernTown(c)for h,U in ipairs(bB)do
if e4 and(U[3][2]=='Cutting river ice'or U[3][2]=='Wood and coal round the yards')then
elseif(U[1]<=U[2]and x>=U[1]and x<=U[2])or(U[1]>U[2]and(x>=U[1]or x<=U[2]))then C[#C+1]=h end
end
return C
end
local d5={'field','load',nil,'seek','field','seek','lathe','load','seek','load','load','load','seek',nil,'field'}function m.playWork(h)local U,a,f=bB[h],b.person,d5[h]if not f or not b.Gigs then return m.doWork(h)end
if m.workDay==b.elapsed or a.energy<U[5]+5 then return m.doWork(h)end
if b.Hands.cur and not b.Hands.cur.stars then b.screen='hands';return false end
if not b.Week.spend(U[4]*60)then return false end
return i.tx(function()m.workDay=b.elapsed
b.Gigs.NAMES.season,b.Gigs.ENDS.season=U[3],function(k,aX,Y)m.doWork(Y.w,aX);return m.workMsg end
return b.Hands.gig(f,{id='season',w=h,lv=1+h%2,back='season_work'})end)end
function m.doWork(h,aX)local U,a=bB[h],b.person
if not aX and m.workDay==b.elapsed then b.err=d(false,'Enough seasonal work for today.');return false end
if not aX and a.energy<U[5]+5 then b.err=d(false,'Not enough energy. Get some sleep.');return false end
if not aX and not b.Week.spend(U[4]*60)then return false end
return i.tx(function()m.workDay=b.elapsed
a.energy=B(0,a.energy-U[5])
local V,ag=U[6],U[7]if V=='fish'then
local g=aX or W(4)-1
V={rations=g>0 and g or nil,stress=-10,mood=g>0 and 5 or 2}ag=({[0]={false,'They were biting for everyone but you. At least you thought about life.'},{false,'One perch, but with character.'},
{false,'Enough for soup and for boasting.'},{false,'You and an old man hauled in the net, and he stopped teaching you.'}})[g]end
if aX and aX~=1 and V.cash then local l={};for v,K in pairs(V)do l[v]=K end;l.cash=B(1,ac(V.cash*({0.5,1,1.3,1.7})[aX+1]));V=l end
local e=E(ag)..' '..m.fx(a,V,{})if U[8]and W(100)<=U[8]then e=e..d(false,' You got hurt: ')..m.fx(a,{health=-7},{})end
a.satiety=B(0,a.satiety-U[4]*2)m.workMsg=e
return true
end)end
local dd={{false,'Spring'},{false,'Summer'},{false,'Autumn'},{false,'Winter'}}
local function eM()if not p.S(b.hero)then b.screen='map';return end
local bq=b.Week.minutesLeft()b.header(d(false,'Seasonal work'),E(dd[b.season]or dd[1])..d(false,' · free ')..B(0,O(bq/60))..d(false,' h'))local N=b.wrap(m.workMsg or d(false,'Once a day you can take work that exists only now.'),78,444,25,6)+12
for w,h in ipairs(m.workNow())do
local U=bB[h]b.card(8,N,464,62,function()m.playWork(h)end)b.bold(18,N+7,E(U[3]),440,20)local aq=type(U[6])=='table'and((U[6].cash and' · $'..U[6].cash or'')..(U[6].rations and d(false,' · rations +')..U[6].rations or''))or d(false,' · a catch')
b.text(18,N+34,U[4]..d(false,' h · energy -')..U[5]..aq..(U[8]and d(false,' · risky')or''),440,17)N=N+69
end
b.text(16,N+6,d(false,'Next holiday: ')..m.nextHoliday(),448,18)b.bottom(b.go(b.Gigs and'gigs'or'go_walk'))
end
local cr={{{false,'A clock without hands'},{false,'{n} has a stranger\'s clock in pieces on the table. "My son was building it. He went to sea and never finished. I need just one gear."'},
{{{false,'Make the gear together'},{energy=-14,craft={7,4},tr=12},{false,'By midnight the clock said "tick". "Tock" is still far off.'}},{{false,'Buy one · $5'},{cash=-5,tr=9},{false,'It fitted at the third tap.'}}},
{false,'A letter came from the sea: the son is alive and coming home. {n} stands in the middle of the room, wondering where to put the clock so it is seen at once.'},
{{{false,'Help to welcome him'},{tr=15,mood=15,stress=-10},{false,'He walked in, heard the ticking and knew at once whose hands had done it.'}},{{false,'Leave the family alone'},{tr=8,rations=2},{false,'In the morning there was a basket at your door.'}}}},
{{false,'A ticket to the sea'},{false,'"I have never seen the sea," says {n}. "I have been saving for a ticket for eleven years. Every year some roof leaks."'},
{{{false,'Add $10 for the ticket'},{cash=-10,tr=14,mood=6},{false,'{n} counts the money twice and puts it in the sugar bowl.'}},{{false,'Tell how you imagine it'},{tr=9,stress=-6},{false,'You talked until dark. The sea came out with gulls and, for some reason, apple trees.'}}},
{false,'{n} is back, with a tan, a shell in the pocket and a strange silence. "It is big," {he|she} says. "But there is nobody to talk to."'},
{{{false,'Take the shell'},{tr=12,mood=12,stress=-12},{false,'Put it to your ear and you can hear {n} telling the story.'}},{{false,'Write the story for the paper'},{tr=10,fame=8,cash=6},{false,'It was printed on page two, with a drawing.'}}}},
{{false,'Letters to a brother'},{false,'Every week {n} writes to a brother and never hears back. The postman told you that the address is gone: the house was pulled down.'},
{{{false,'Tell the truth'},{tr=8,stress=4},{false,'{n} was silent for a long time. "I knew. But one has to write."'}},{{false,'Trace the brother through an office'},{cash=-4,energy=-10,tr=12},{false,'Three requests, two stamps, one hope.'}}},
{false,'An answer came, not from the brother but from his daughter. Her father kept every letter and was ashamed to reply. Now she is coming to meet the family.'},
{{{false,'Walk {n} to the station'},{tr=15,mood=14},{false,'They knew each other by their noses.'}},{{false,'Give paper and ink · $3'},{cash=-3,tr=12,stress=-6},{false,'Now there is someone to write to. It changes the handwriting.'}}}},
{{false,'Thunder'},{false,'There was a clap of thunder and {n} is under the table. "Sorry. It is from the war. I only bake in clear weather."'},
{{{false,'Sit under the table too'},{tr=15,stress=-4},{false,'It was dry and even cosy there. You talked about the weather, but only the good kind.'}},{{false,'Play loud music'},{tr=9,mood=8},{false,'The thunder lost to a waltz on points.'}}},
{false,'The worst storm in ten years. A knock: {n}, wet to the skin. "The bridge is going. I walked the whole town in this. Help me get people out."'},
{{{false,'Run to the bridge'},{tr=18,fame=14,energy=-25,health=-3},{false,'You led out seven people and a goat. It thundered and {n} did not even look round.'}},{{false,'Heat water and take people in'},{tr=13,fame=8,energy=-12},{false,'By morning nine people slept in the house, and there were enough blankets.'}}}},
{{false,'Paintings in the closet'},{false,'You were looking for a broom and found canvases: all of {c}, house by house, with living faces. "Do not tell anyone," {n} asks. "They will laugh."'},
{{{false,'Keep quiet and ask for a portrait'},{tr=12,mood=8},{false,'In the portrait you are younger and seem to have decided something.'}},{{false,'Bring good paints · $6'},{cash=-6,tr=14},{false,'{n} smells the tube as if it were bread.'}}},
{false,'{c} has an anniversary and nothing to show. You know whose canvases are in the closet.'},{{{false,'Talk {him|her} into a show'},{tr=14,fame=12,mood=12},{false,'People found themselves in the paintings and cried. Only {n} laughed, out of joy.'}},{{false,'Keep the promise'},{tr=18,stress=-6},{false,'One painting hangs at your place now. On the back: "To one who can keep silent."'}}}},
{{false,'The pear tree on the border'},{false,'{n} has not spoken to the neighbour for nine years. A pear tree grows between the yards, and nobody remembers who planted it. The pears rot.'},
{{{false,'Pick the pears and share them'},{tr=10,energy=-10,rations=2,trust=4},{false,'Both took a bucket in silence. But they took it.'}},{{false,'Search the archive'},{tr=8,craft={11,2}},{false,'Both grandfathers planted it, together, after a fire.'}}},
{false,'The neighbour was taken to hospital. {n} looks at the dark window. "For nine years I waited for him to come first. What if he never does?"'},
{{{false,'Go to the hospital together'},{tr=16,mood=10,stress=-6},{false,'They talked about the pear tree and agreed on jam.'}},{{false,'Carry a jar of jam from {n}'},{tr=11,energy=-6},{false,'The jar came back empty and washed, with a note: "Not enough."'}}}},
{{false,'Letters'},{false,'{n} asks you to read a sign: "I forgot my glasses." You have never seen any glasses. "All right," {n} says quietly. "I cannot read. I am ashamed."'},
{{{false,'Teach in the evenings'},{tr=15,energy=-10,craft={11,1}},{false,'The first word was "bread". The second was a rude one.'}},{{false,'Pay for evening school · $4'},{cash=-4,tr=10},{false,'{n} sits at a desk between two grandchildren.'}}},
{false,'There is a note under your door in large letters: "THANK YU FOR THE LETERS. COME FOR PYE. {n}." Three mistakes and not a single blot.'},
{{{false,'Come for the pie'},{tr=14,satiety=40,mood=14},{false,'The menu was handwritten too: "Pye".'}},{{false,'Answer with a letter'},{tr=16,mood=10},{false,'The whole street heard it read aloud. Now everyone writes to you.'}}}},
{{false,'Red and black'},{false,'{n} owes $20 at cards and is expecting visitors. "I will win it back, honestly. I just need until Saturday."'},
{{{false,'Pay the $20 and take the cards'},{cash=-20,tr=18},{false,'The cards burned with a blue flame. They must have been marked.'}},{{false,'Be there when they come'},{tr=12,stress=8,health=-4},{false,'They were not afraid of the two of you, but did no real harm. They gave a month.'}},{{false,'Stay out of it'},{tr=-8},{false,'On Sunday {n} had no watch and no smile.'}}},
{false,'{n} brings an envelope. "Eight months without a game. Here is what I owe, and more. And I keep the books at the workshop now. They trust me with the till, can you believe it?"'},
{{{false,'Take the money: it matters'},{cash=28,tr=10},{false,'{n} left with a straight back.'}},{{false,'Give it back'},{tr=18,mood=12,rec=1},{false,'"Then I will vouch for you. I have a name now."'}}}},
{{false,'The dog at the station'},{false,'Every day at five a ginger dog meets the train. Its owner left and never came back. {n} feeds it and grumbles: "Fool. Like me."'},
{{{false,'Build a kennel'},{energy=-14,tr=12,craft={4,3}},{false,'The dog sniffed the kennel and lay down beside it. A cat moved in.'}},{{false,'Ask who {n} is waiting for'},{tr=14,stress=-4},{false,'It is a story for three cups of tea. It has no ending yet.'}}},
{false,'At five a man with a stick got off the train. The ginger dog did not bark, it screamed. You see {n}\'s shoulders shaking.'},
{{{false,'Hug {n}'},{tr=16,mood=16,stress=-10},{false,'"So it does happen," {he|she} said, and bought a ticket. To the place {he|she} had been waiting for.'}},{{false,'Buy the dog a sausage · $2'},{cash=-2,tr=12,mood=14},{false,'It ate without leaving its owner. It does not look at trains any more.'}}}},
{{false,'The last waltz'},{false,'{n} once played in an orchestra. The violin is at the pawnshop and the term ends on Friday. "My fingers are not what they were," {he|she} lies.'},
{{{false,'Buy the violin back · $14'},{cash=-14,tr=18,mood=6},{false,'The first notes squeaked. Then the whole yard opened its windows.'}},{{false,'Collect from the neighbours'},{energy=-14,tr=13,trust=3,fame=4},{false,'Everyone gave. The one who used to complain about the noise gave most.'}}},
{false,'{n} is putting a band together: violin, accordion, saw and spoons. One person is missing. {He|She} looks at you.'},{{{false,'Take the spoons'},{tr=15,mood=18,stress=-14,fame=6},{false,'The waltz came out in four and a half. Everyone danced.'}},{{false,'Sell the tickets'},{tr=10,cash=12,fame=4},{false,'A full house, not enough chairs, and the takings shared fairly.'}}}},
}m.VIL=cr
local function c0(au)return(b.seed%97+au.cid*5+au.slot)%#cr+1 end
m.vilOf=c0
for h,z in ipairs(cr)do
m.defs['v'..h..'a']={t=z[1],x=z[2],o=z[3]}m.defs['v'..h..'b']={t=z[1],x=z[4],o=z[5]}end
m.later('quarrel peace',102,function()return d,m,W,O end)function m.cold(v)local e=v.key and m.vil[v.key];if e then e.q=b.elapsed or 0 end end
local function fz()local c,ab=p.S(b.hero),b.elapsed or 0
if not c or not b.Social or ab<m.vnext or b.noEvents then return end
local bK=b.Social.townPeople(c)
if#bK==0 then return end
local bd=W(#bK)for h=1,#bK do
local au=bK[(bd+h)%#bK+1]local al=c..':'..au.slot
local e=m.vil[al]or{s=0}local v={n=au.name,f=au.fem,c=c,key=al}local bf
if e.q then bf=ab-e.q>=21 and'peace'or nil;if bf then e.q=nil end
elseif e.s==0 and au.trust>=30 then bf='v'..c0(au)..'a';e.s=1
elseif e.s==1 and au.trust>=60 then bf='v'..c0(au)..'b';e.s=2
elseif e.s>=1 and au.trust>=45 and W(60)==1 then bf='quarrel'end
if bf and m.push(bf,v)then m.vil[al]=e;m.vnext=ab+14+W(14);return end
end
end
local function aw()m.q,m.done,m.vil,m.vnext,m.workDay,m.workMsg={},{},{},20,-1,nil
m.rng=1+(b.seed or 1)%99991
end
i.reg('scenes',{reset=aw,day_step=function(a)m.workMsg=nil
if not p.S(b.hero)or(b.EduLaw and b.EduLaw.prisonDays or 0)>0 then return end
local S,x=b.future(1)for w,t in ipairs(ck)do if t[1]==x and t[2]==S then m.push(t[3],{c=p.S(b.hero)})end end
end,week_end=function(a)if a.alive and(b.EduLaw and b.EduLaw.prisonDays or 0)<=0 then fz()end end,extra=function()return{q=m.q,v=m.vil,n=m.vnext,w=m.workDay,r=m.rng}end,
setExtra=function(y)aw()m.q,m.vil,m.vnext,m.workDay,m.rng=y.q or{},y.v or{},y.n or(b.elapsed or 0)+7,y.w or-1,y.r or m.rng
for h=#m.q,1,-1 do local D=m.q[h];if type(D)~='table'or not m.mark(D.k or'')then table.remove(m.q,h)elseif not D.a then D.a={}end end
end,screens={scene=eF,season_work=eM},})
end
do
local b=i.V
local O,M,B,ac,Q,aZ=i.math.fl,i.math.min,i.math.max,i.math.round,i.math.clamp,i.math.abs
local d=b.L
local p,F,m=b.World,b.Hero,b.Scene
local W=m.dice
local function E(z)return d(z[1],z[2])end
local function ab()return b.elapsed or 0 end
local G={}b.Odds=G
local I
local function b0()return{x=0,l=1,k={},f=0,b=nil,p={0,0,0,0,0,0},d={0,0,0,0,0,0},t=-1,bk=0}end
I=b0()function G.get()return I end
local function bk()local a=b.person;if a and a.name then local U=(a.birthY or 0)*400+(a.m or 1)*31+(a.day or 1);if I.w and I.w~=U then I=b0()end;I.w=U end;if not I.b and a and a.stats then I.b={};for f=1,6 do I.b[f]=a.stats[f]or 5 end end;return I.b or{5,5,5,5,5,5}end
function G.s(f)local a=b.person
local g=a and a.stats and a.stats[f]or 5
if not a then return g end
if f~=5 and(a.energy or 50)<20 then g=g-1 end
if f<=3 and((a.illness or 0)>=2 or a.inj)then g=g-2 elseif(a.illness or 0)==1 and f<=2 then g=g-1 end
if f<=2 and(a.satiety or 50)<15 then g=g-1 end
if(f==4 or f==6)and(a.stress or 0)>=80 then g=g-1 end
return Q(g,1,10)end
local co={{'fist',1,5,{false,'Heavy hand'},{false,'blows in fights are a quarter stronger'}},{'pack',1,6,{false,'Pack mule'},{false,'you carry 10 kg more, loading is easier'}},
{'glare',1,7,{false,'Heavy stare'},{false,'threats work more often: +12'}},{'wind',2,5,{false,'Second wind'},{false,'a night gives 8 more energy'}},{'hard',2,6,{false,'Hardened'},{false,'you fall ill half as often'}},
{'nine',2,7,{false,'Nine lives'},{false,'health returns faster, wounds are lighter'}},{'soft',3,5,{false,'Soft step'},{false,'less noise in houses and shops: +12'}},
{'pick',3,6,{false,'Lockpick'},{false,'two more tries at a lock or a pocket'}},{'duck',3,7,{false,'Slippery'},{false,'dodging in a fight works more often'}},{'trace',4,5,{false,'No traces'},{false,'the chance to be caught is 10 lower'}},
{'learn',4,6,{false,'Quick mind'},{false,'crafts grow half as fast again'}},{'law',4,7,{false,'Knows the law'},{false,'the court acquits more often and gives less'}},
{'charm',5,5,{false,'Life of the party'},{false,'persuading works more often: +10'}},{'trade',5,6,{false,'A nose for trade'},{false,'owners yield another tenth'}},{'name',5,7,{false,'A loud name'},{false,'fame grows half as fast again'}},
{'eye',6,5,{false,'Sharp eye'},{false,'hints in thefts and fights are truer'}},{'sense',6,6,{false,'Sixth sense'},{false,'you are attacked nearly half as often'}},{'deft',6,7,{false,'Resourceful'},{false,'odd jobs pay a quarter more'}},
}G.PERK=co
function G.has(ad)return I.k[ad]==true end
function G.level()bk();return I.l,I.x,40+I.l*30,I.f end
function G.xp(g)if not b.person or not b.person.alive then return end
bk();I.x=I.x+B(0,ac(g))while I.l<18 and I.x>=40+I.l*30 do
I.x=I.x-(40+I.l*30);I.l=I.l+1;I.f=I.f+1
local e=d(false,'Level ')..I.l..d(false,'! You may learn a new skill: Affairs, Development.')b.log(d(false,'Experience'),e);G.said=e;I.up=1
end
end
function G.canLearn(l)if I.k[l[1]]then return false,d(false,'Already learned.')end
if(b.person.stats[l[2]]or 0)<l[3]then return false,d(false,'Needed: ')..b.lower(F.statNames()[l[2]])..' '..l[3]..'.'end
if I.f<1 then return false,d(false,'No skill points. A new level gives one.')end
return true
end
function G.learn(l)local am,x=G.canLearn(l);if not am then b.err=x;return false end
return i.tx(function()I.k[l[1]]=true;I.f=I.f-1;I.up=nil;b.log(d(false,'Experience'),d(false,'A new skill: ')..E(l[4])..'.');return true end)end
local d2={{false,'The strong one'},{false,'The tireless one'},{false,'The nimble one'},{false,'The brain'},{false,'The charmer'},{false,'The watchful one'}}
function G.nick()local a,a1=b.person,1
for f=2,6 do if a.stats[f]>a.stats[a1]then a1=f end end
local aH=b.Street and b.Street.get()or{};local d6=b.Ring and b.Ring.get()or{}if(d6.w or 0)>=8 then return d(false,'The fighter')elseif(aH.rep or 0)>=50 then return d(false,'Terror of the streets')elseif(aH.jobs or 0)>=12 then return d(false,'The shadow')end
return E(d2[a1])end
local cn={{false,'strength'},{false,'endurance'},{false,'dexterity'},{false,'wits'},{false,'charm'},{false,'perception'}}local function bb(an,fn,e0,eW)local g,aQ=an,{}for w,Z in ipairs(fn)do
local z,ae=Z[1],Z[2]if Z.k then z,ae=(G.s(Z.k)-5)*Z.w,cn[Z.k]end
z=ac(z);g=g+z
if z~=0 then aQ[#aQ+1]={z,ae,#aQ}end
end
table.sort(aQ,function(v,K)if aZ(v[1])==aZ(K[1])then return v[3]<K[3]end;return aZ(v[1])>aZ(K[1])end)return ac(Q(g,e0 or 3,eW or 92)),aQ
end
G.calc=bb
function G.why(aQ,g)local o={}for f=1,M(g or 3,#aQ)do o[#o+1]=E(aQ[f][2])..(aQ[f][1]>0 and' +'or' -')..aZ(aQ[f][1])end
return table.concat(o,', ')end
local function ai(c)return b.Politics and b.Politics.getFame(c)or 0 end
G.fame=ai
function G.fameWord(c)local g=ai(c)return g>=50 and d(false,'you are loved here')or g>=15 and d(false,'people speak well of you')or g>-15 and d(false,'hardly anybody knows you')or g>-50 and d(false,'people speak ill of you')or d(false,'you are feared here')
end
function G.caught(...)return(i.F[4017]or i.cold(4017,function()return F,G,b,p,bb,ai end))(...)end
function G.talk(c,an,cZ)local a=b.person;local s=ai(c)
return bb(an,{{k=5,w=5},{k=4,w=1},{s/4,s<0 and{false,'a bad name'}or{false,'a good name'}},{G.has('charm')and 10 or 0,{false,'life of the party'}},{(cZ or 0)/3,{false,'trust'}},{b.Items and b.Items.hasItem(4)and 4 or 0,{false,'a suit'}},
{F.trait(a,'scar')and-4 or 0,{false,'the scar'}},{F.trait(a,'record')and-4 or 0,{false,'a record'}},},3,95)end
function G.scare(c,an)local a=b.person;local s=ai(c)return bb(an,{{k=1,w=4},{k=5,w=2},{-s/3,s<0 and{false,'a bad name'}or{false,'they think you are kind'}},
{(b.Street and b.Street.get().rep or 0)/3,{false,'a street name'}},{F.craftLevel(a,24)/8,{false,'drill'}},{F.trait(a,'scar')and 6 or 0,{false,'the scar'}},{G.has('glare')and 12 or 0,{false,'a heavy stare'}},},3,95)end
function G.fight(an,e6)
local a=b.person
return bb(an,{{k=1,w=4},{k=3,w=3},{k=2,w=2},{F.craftLevel(a,24)/4,{false,'drill'}},{a.inj and-15 or 0,{false,'an injury'}},e6},4,94)end
function G.run(an)return bb(an,{{k=3,w=4},{k=2,w=4},{b.Maim and(b.Maim.has(b.person,'blind')and-40 or b.Maim.has(b.person,'leg')and-25)or 0,{false,'a lasting injury'}},{F.trait(b.person,'lame')and-20 or 0,{false,'a limp'}}},5,95)end
function G.sneak(an)return bb(an,{{k=3,w=5},{k=6,w=3},{G.has('soft')and 12 or 0,{false,'a soft step'}},{F.trait(b.person,'lame')and-8 or 0,{false,'a limp'}}},5,95)end
function G.prey()local a=b.person
return ac(Q(100-(G.s(5)-5)*9-(G.s(1)-5)*6-(G.s(6)-5)*4-F.craftLevel(a,24)/3-(b.Street and b.Street.get().rep or 0)/2+(F.age(a)>=60 and 20 or 0),20,190)*(G.has('sense')and 0.6 or 1))
end
function G.hit(g)return W(100)<=g end
local dX=3
function G.cap(f)local ay=F.age(b.person)local g=M(10,bk()[f]+dX)if f<=3 then g=g-B(0,O((ay-42)/8))elseif f==6 then g=g-B(0,O((ay-55)/10))end
return B(2,g)end
local function cY(f,ak,g)b.log(g>ak and d(false,'Growth')or d(false,'The years'),F.statNames()[f]..': '..ak..' → '..g..'.')end
function G.grow(f,cR)local a=b.person
if not a or not a.stats then return false end
local ak=a.stats[f];I.d[f]=ab()if ak>=G.cap(f)then I.p[f]=M(I.p[f],60);return false end
I.p[f]=I.p[f]+B(1,ac(cR))if I.p[f]>=100 then I.p[f]=0;a.stats[f]=ak+1;cY(f,ak,ak+1);return true end
return false
end
function G.sink(f,cR)local a=b.person
local ak=a.stats[f]I.p[f]=I.p[f]-cR
if I.p[f]<0 then
if ak>2 then I.p[f]=70;a.stats[f]=ak-1;cY(f,ak,ak-1);return true end
I.p[f]=0
end
return false
end
function G.step(f)local a=b.person
local ay=F.age(a)
local g=(12-a.stats[f])*0.9
if f<=3 then g=g*(ay<30 and 1.2 or ay<45 and 1 or ay<60 and 0.65 or 0.4)end
if(a.illness or 0)>0 or a.inj then g=g*0.4 end
return B(1,ac(g))end
local bX={{{false,'Weights and sacks'},{false,'The weight gave in first. Tomorrow it will take revenge on the stairs.'},16},
{{false,'A run round the town'},{false,'The dogs ran beside you to the bridge, and further out of respect.'},18},{{false,'The bar and juggling'},{false,'Three balls in the air, the fourth with the cat.'},14},
{{false,'Books and problems'},{false,'A train left point A. Now you know why.'},8},{{false,'The drama circle'},{false,'You played a door. It creaked so well that the hall turned round.'},8},
{{false,'Watching birds'},{false,'For forty minutes you watched a thrush. All that time the thrush watched you.'},8},}function G.train(f)local a=b.person
if I.t==ab()then b.err=d(false,'Enough for today: one grows while asleep.');return false end
if a.inj and f<=3 then b.err=d(false,'Heal the injury first.');return false end
if a.energy<bX[f][3]+10 then b.err=d(false,'No strength. Get some sleep.');return false end
if a.stats[f]>=G.cap(f)then b.err=d(false,'This is your ceiling. From here one only keeps in shape.');I.d[f]=ab()end
if not b.Week.spend(60)then return false end
return i.tx(function()I.t=ab();a.energy=a.energy-bX[f][3]local g=G.step(f)if f==4 then I.bk=I.bk+1 end
if f<=2 then a.satiety=B(0,a.satiety-5)end
G.xp(3);G.said=E(bX[f][2])..(G.grow(f,g)and' '..F.statNames()[f]..d(false,' is up!')or'')
return true
end)end
function G.read(g)I.bk=I.bk+(g or 1)end
function G.knows()local a=b.person
local g=B(G.s(4)*10+(G.has('trade')and 15 or 0),G.s(4)*6+M(40,I.bk*2),F.craftLevel(a,9)*2+30,F.craftLevel(a,11)*2+30)return g>=70 and B(5,45-ac((g-70)*0.8))or nil
end
function G.guess(g,cV)local D=G.knows()if not D then return nil end
local bI=g*(100+(b.roll(cV or 1,977,2*D+1)-D-1)/2)/100
local Z=bI>=400 and 50 or bI>=80 and 10 or bI>=20 and 5 or 1
return B(1,ac(bI*(100-D/2)/100/Z)*Z),B(2,ac(bI*(100+D/2)/100/Z)*Z)
end
function G.birthday(a)local ay=a.age or F.age(a);bk()local function aV(f,bd,eO)if ay>=bd and(ay-bd)%eO==0 then
if ab()-(I.d[f]or 0)<60 and W(2)==1 then b.log(d(false,'The years'),F.statNames()[f]..d(false,': the years gave way to exercise.'));return end
if a.stats[f]>2 then local ak=a.stats[f];a.stats[f]=ak-1;cY(f,ak,ak-1)end
end
end
aV(1,46,4);aV(2,48,4);aV(3,50,5);aV(6,58,6);aV(4,74,6)end
local function a2(a)if not a.alive or not a.stats then return end
bk()if(a.illness or 0)>=2 then G.sink(1,12);G.sink(2,18)end
for w,D in ipairs(a.ail or{})do if(D.s or 1)>=2 then G.sink(2,6);G.sink(1,4);break end end
if a.satiety<12 then G.sink(1,8)end
for f=1,6 do if a.stats[f]>bk()[f]and ab()-(I.d[f]or 0)>(f<=3 and 70 or 180)then G.sink(f,f<=3 and 5 or 2)end end
end
local ed={{false,'loads, blows, threats'},{false,'energy, escape, long fights'},{false,'locks, pockets, boxing, silence'},
{false,'caught less, you know prices, study'},{false,'fewer refusals and attacks'},{false,'hints in games, fewer traces'}}local function eK(N)local a=b.person
local cJ=F.statNames()for f=1,6 do
b.card(8,N,464,70)b.bold(18,N+5,cJ[f]..' '..a.stats[f],190,19)b.text(206,N+7,a.stats[f]>=G.cap(f)and d(false,'the ceiling')or d(false,'ceiling ')..G.cap(f),90,16)b.text(300,N+7,E(bX[f][1]),166,15,true)
b.box(18,N+32,270,12);b.ink(20,N+34,O(266*Q(I.p[f],0,100)/100),8)b.text(18,N+48,E(ed[f]),272,14)b.btn(300,N+28,166,39,a.stats[f]>=G.cap(f)and d(false,'Keep fit')or'+'..G.step(f)..'%',function()G.train(f)end)N=N+72
end
b.wrap(G.said or d(false,'Once a day, 1 hour. The body weakens with age, illness and hunger.'),N+2,444,20,2)
end
local function eD(N)local a,cJ=b.person,F.statNames()local v,K=b.pager(610,#co,6)for f=v,K do
local l=co[f];local cN=I.k[l[1]]b.card(8,N,464,62,function()G.learn(l)end)if cN then b.box(11,N+3,458,56);b.box(12,N+4,456,54)end
b.bold(20,N+7,(cN and'● 'or'○ ')..E(l[4]),270,20)
b.text(296,N+9,cN and d(false,'learned')or cJ[l[2]]..' '..a.stats[l[2]]..'/'..l[3],168,16)b.text(20,N+35,E(l[5]),440,16)N=N+66
end
end
local function ev(...)return(i.F[4018]or i.cold(4018,function()return d,G,b,eD,eK,O,M end))(...)end
i.reg('odds',{reset=function()I=b0();G.said=nil end,week_end=a2,
extra=function()return I end,setExtra=function(y)I=b0();for f,z in pairs(y or{})do I[f]=z end end,deal_cards=function(as)as[#as+1]={d(false,'Development: level ')..G.level()..(I.f>0 and d(false,' · a new skill!')or''),function()G.said=nil;b.open('train',I.f>0 and 2 or 1)end}end,
screens={train=ev},})
end
do
local b=i.V
local O,M,B,ac,Q=i.math.fl,i.math.min,i.math.max,i.math.round,i.math.clamp
local d=b.L
local p,X,ap,F,_,m=b.World,b.Civic,b.Know,b.Hero,b.Items,b.Scene
if not m then return end
local W,bN=m.dice,m.say
local q={p=nil,kids={},kin={},want=false,due=nil,gap=20,gen=1,sel=1,debt=0}b.Family=q
local dZ={{false,'Arthur'},{false,'Peter'},{false,'Evan'},{false,'Jacob'},{false,'Leo'},{false,'Timothy'},{false,'Matthew'},{false,'Glen'}}local dW={{false,'Vera'},{false,'Nina'},{false,'Sophia'},{false,'Clara'},{false,'Zoe'},{false,'Agatha'},{false,'Barbara'},{false,'Lydia'}}
local function E(z)return d(z[1],z[2])end
local function ab()return b.elapsed or 0 end
function q.kidAge(f)return O((ab()-f.b)/365)end
local function b_(y)return b.year-y.by end
local function dQ(ae,aJ)local e=ae:match('%S+$')or''if b.ru then
local an=e:gsub('а$','')
if an:match('ов$')or an:match('ев$')or an:match('ёв$')or an:match('ин$')then e=aJ and an..'а'or an end
local de=e:match('^(.*)ский$')or e:match('^(.*)ская$')if de then e=de..(aJ and'ская'or'ский')end
end
return e
end
q.surname=dQ
local function bo()local a=b.person;return a.housing~='none'and a.homeCid==p.S(b.hero)and p.S(b.hero)or nil end
function q.together()return q.p and q.p.st>=2 and q.p.cid==p.S(b.hero)end
local function bP()local C={};for w,f in ipairs(q.kids)do if not f.away then C[#C+1]=f end end;return C end
q.atHome=bP
m.ext.love=function(w,z)if q.p then q.p.love=Q(q.p.love+z,0,100);return d(false,'Closeness ')..(z>0 and'+'or'')..z..'.'end end
m.ext.bond=function(w,z,v)local f=q.kids[v.k or 0];if f then f.bond=Q(f.bond+z,0,100);return f.n..d(false,': closeness ')..(z>0 and'+'or'')..z..'.'end end
m.ext.kidcraft=function(w,z,v)local f=q.kids[v.k or 0];if f then f.craft=z end end
m.ext.kidedu=function(w,z,v)local f=q.kids[v.k or 0];if f then f.edu=B(f.edu or 1,z)end end
m.ext.away=function(w,w,v)local f=q.kids[v.k or 0];if f then f.away=true end end
function q.canCourt(au)local a=b.person
return not q.p and au.trust>=45 and F.age(a)>=18 and math.abs(au.age-F.age(a))<=20
end
function q.court(...)return(i.F[4019]or i.cold(4019,function()return i,q,F,d,m,b,Q,W,ab,bN end))(...)end
local function dB(fj)local l=q.p
if not l then return end
local g=l.n
q.p,q.due,q.want=nil,nil,false
for w,k in ipairs(ap.contacts)do if k.name==g then k.trust=M(k.trust or 14,25)end end
b.log(d(false,'Family'),g..': '..fj)
end
local function eh(aJ,ci,ae)local S,x=b.day,b.current()local f={n=ae,f=aJ,b=ab()-ci*365,by=b.year-ci,m=x,d=M(S,28),bond=ci>0 and 35 or 60,done=ci,edu=1}q.kids[#q.kids+1]=f
q.due,q.want=nil,false
b.log(d(false,'Family'),d(false,'The family now has ')..ae..'.')
return#q.kids
end
local function dH(aJ,h)return E((aJ and dW or dZ)[(h-1)%8+1])end
local function ds(aJ,bd)for h=0,7 do
local g,c_=dH(aJ,bd+h),false
for w,f in ipairs(q.kids)do c_=c_ or f.n==g end
if not c_ then return g end
end
return dH(aJ,bd)
end
local function fD(...)return(i.F[4020]or i.cold(4020,function()return q,ap,d,m,b,p,Q end))(...)end
m.later('love_first:must wedding:must quarrel_money quarrel_time partner_ill partner_offer partner_day leaving:must:quiet expecting:must born:must adopt:must:quiet k1 k3 k5 k7 k9 k11 k13 k15 k18 k_letter k_help kin_ill kin_parcel kin_help kin_dead:must kin_house:must:quiet',103,function()return q,_,d,m,b,eh,Q,W,O,ds,dB,B,ab,bN,fD end)function q.cure(g,el)for w,f in ipairs(q.kin)do if f.n==g then f.sick=W(100)>el and ab()+20+W(30)or nil end end
end
function q.weekCost()local k=0
for w,f in ipairs(bP())do local v=q.kidAge(f);k=k+(v<7 and 2 or v<16 and 3 or 1)end
return k
end
function q.weekIncome()
local l=q.p
if not l or l.st<2 then return 0 end
local dg=false
for w,f in ipairs(bP())do if q.kidAge(f)<3 then dg=true end end
local fC=X.meanWeeklyWage(p.Cities()[l.cid])or 20
return dg and 0 or B(1,ac(fC*0.2))end
local d3={1,3,5,7,9,11,13,15,18}
local d4={'quarrel_money','quarrel_time','partner_ill','partner_offer','partner_day'}local function a2(a,T)if not a.alive then return end
local l=q.p
local dl,bp=q.weekCost(),q.weekIncome()a.cash=a.cash+bp
local cP=M(a.cash,dl);a.cash=a.cash-cP
if T then T.family=(T.family or 0)+bp-cP end
if cP<dl then
for w,f in ipairs(bP())do f.bond=B(0,f.bond-3)end
if l then l.love=B(0,l.love-3)end
a.stress=Q((a.stress or 0)+6,0,100)if T then T.note=d(false,'There was not enough for the children\'s food and shoes.')end
end
if l then
local dw=ab()-(l.seen or 0)local df=l.cid~=p.S(b.hero)if dw>21 or(df and dw>10)then l.love=B(0,l.love-(df and 3 or 2))elseif l.st>=2 and l.love<90 then l.love=l.love+1 end
if l.love<=12 and m.push('leaving',{n=l.n:match('^%S+')or l.n,f=l.f,c=l.cid})then return end
if l.st==2 and l.love>=75 and not l.asked and q.together()and m.push('wedding',{n=l.n:match('^%S+')or l.n,f=l.f})then l.asked=ab();return end
if l.asked and ab()-l.asked>120 then l.asked=nil end
end
if q.due and ab()>=q.due and(not l or q.together())then
q.due=nil
if m.push('born',{f=W(2)==1,i=W(8)})then return end
q.due=ab()end
for h,f in ipairs(q.kids)do
local v=q.kidAge(f)for w,ah in ipairs(d3)do
if v>=ah and f.done<ah and not f.away then
f.done=ah
if v<=ah+1 and m.push('k'..ah,{n=f.n,f=f.f,k=h})then return end
end
end
end
if ab()<q.gap then return end
local aj={}if q.together()then for w,e in ipairs(d4)do aj[#aj+1]={e,{n=l.n:match('^%S+')or l.n,f=l.f}}end end
for h,f in ipairs(q.kids)do
if f.away and q.kidAge(f)>=18 then aj[#aj+1]={(f.bond>=60 and a.cash<40)and'k_help'or'k_letter',{n=f.n,f=f.f,k=h}}end
end
for w,f in ipairs(q.kin)do
if not f.sick then
local aV=b_(f)>=62
aj[#aj+1]={aV and W(2)==1 and'kin_ill'or W(2)==1 and'kin_parcel'or'kin_help',{n=f.n,f=f.f,c=a.home}}end
end
if#aj>0 and W(3)==1 then
local D=aj[W(#aj)]if D[1]~=q.last and m.push(D[1],D[2])then q.last=D[1];q.gap=ab()+26+W(24)end
end
end
local function e5(a)local l=q.p
if l and q.want and not q.due and q.together()and l.love>=50 and(l.f and true or false)~=(a.sex==2)then
if B(l.f and b_(l)or 0,a.sex==2 and F.age(a)or 0)<45 and W(4)==1 then
q.due=ab()+250+W(25);q.want=false
m.push('expecting',{n=l.n:match('^%S+')or l.n,f=l.f})end
end
for h=#q.kin,1,-1 do
local f=q.kin[h]local v=b_(f)if(f.sick and ab()>=f.sick)or(v>=70 and W(1000)<=(v-66)*2)then
if not m.push('kin_dead',{n=f.n,f=f.f,c=a.home})then break end
table.remove(q.kin,h)
if#q.kin==0 then
a.noKin=true
m.push('kin_house',{c=a.home})_.syncHousing()end
break
end
end
end
function q.heirs()local C={}for h,f in ipairs(q.kids)do if q.kidAge(f)>=1 then C[#C+1]=h end end
table.sort(C,function(v,K)return q.kids[v].b<q.kids[K].b end)
return C
end
function q.continueAs(...)return(i.F[4021]or i.cold(4021,function()return i,q,_,ap,d,m,b,p,Q,W,O,B,ab,dQ end))(...)end
local ea={{false,'dating'},{false,'living together'},{false,'married'}}local function fd(...)return(i.F[4022]or i.cold(4022,function()return i,q,_,d,b,p,Q,O,bo,dB,B,ab end))(...)end
local function ew(...)return(i.F[4023]or i.cold(4023,function()return i,q,d,ea,m,E,b,p,b_,Q,W,O,ds,bo,B,M,ab,fd end))(...)end
local c6={{false,'taught at home'},{false,'goes to school'},{false,'college'},{false,'university'}}local function eB(...)return(i.F[4024]or i.cold(4024,function()return i,c6,q,F,d,E,b,Q,O,bo,B,M,ab end))(...)end
local function ez(...)return(i.F[4025]or i.cold(4025,function()return c6,q,F,d,E,b end))(...)end
local function aw()q.p,q.kids,q.kin,q.want,q.due,q.gap,q.gen,q.sel,q.last,q.adoptDay,q.mon=nil,{},{},false,nil,20,1,1,nil,nil,nil
end
function q.begin(a)aw()m.rng=1+(b.seed*7+11)%99991
if a.noKin then return end
local ay=F.age(a)for h,s in ipairs({true,false})do
local v=ay+19+W(14)if v<78 and not(a.noDad and not s)then q.kin[#q.kin+1]={n=s and d(false,'Mother')or d(false,'Father'),f=s,by=b.year-v}end
end
end
i.reg('family',{reset=aw,week_end=a2,day_step=function(a)local x=b.current()if q.mon~=x then if q.mon then e5(a)end;q.mon=x end
end,extra=function()return{p=q.p,k=q.kids,o=q.kin,w=q.want,d=q.due,g=q.gap,n=q.gen,l=q.last,a=q.adoptDay,m=q.mon}end,
setExtra=function(y)aw()q.p,q.kids,q.kin,q.want,q.due=y.p,y.k or{},y.o or{},y.w or false,y.d
q.gap,q.gen,q.last,q.adoptDay,q.mon=y.g or(b.elapsed or 0)+20,y.n or 1,y.l,y.a,y.m
if not y.o and b.person and(b.elapsed or 0)>0 then q.begin(b.person)end
end,deal_cards=function(as)local l,g=q.p,#bP()as[#as+1]={d(false,'Family: ')..(l and l.n..(g>0 and d(false,', children at home: ')..g or'')or g>0 and d(false,'children at home: ')..g or#q.kin>0 and d(false,'parents')or d(false,'nobody yet')),b.go('family')}
end,screens={family=ew,kid=eB,heir=ez},})
end
do
local b=i.V
local O,M,B,ac,Q=i.math.fl,i.math.min,i.math.max,i.math.round,i.math.clamp
local d=b.L
local p,F,_,ec,m=b.World,b.Hero,b.Items,b.Store,b.Scene
if not m then return end
local W=m.dice
local function E(z)return d(z[1],z[2])end
local H={gap=30,mon=nil,workDay=-1,free=300}b.Home=H
local cq={{'stove',{false,'Heating'},24,{false,'in winter energy +5 a night, better health'}},{'garden',{false,'Garden and orchard'},16,{false,'May to October: 2 rations a week to the store'}},
{'furn',{false,'Furniture for tenants'},22,{false,'tenants pay 20% more'}},{'power',{false,'Electricity'},40,{false,'light in the evenings: mood +2 a day'},1900},{'pipes',{false,'Running water and bathroom'},46,{false,'health +2 a week, stress -1 a day'},1885},
}H.UP=cq
local cl,c7,d_=12,6,4
H.MAX_ROOMS=cl
local db={{'bed',{false,'Bedroom'},14,{false,'one is enough: energy +4 a night'}},{'kitchen',{false,'Kitchen'},20,{false,'one is enough: food +5 a day'}},
{'living',{false,'Living room'},18,{false,'one is enough: mood +2 a day'}},{'books',{false,'Library'},28,{false,'main craft +1 a week for each, up to two'}},
{'work',{false,'Workshop'},48,{false,'evening earnings from your craft'}},{'nursery',{false,'Nursery'},30,{false,'closeness with the children +1 a week'}},{'gym',{false,'Gym'},30,{false,'health +1 a week, stress -1 a day'}},
{'office',{false,'Office'},36,{false,'management +1 a week, useful for a mayor or an owner'}},{'rent',{false,'Room to let'},26,{false,'a lodger pays every week, quiet and calm'}},
{'dorm',{false,'Bunk beds'},34,{false,'four bunks: one and a half times the income, faster wear'}},{'shop',{false,'Shop'},70,{false,'let as a shop, ground floor only; a big town pays more'},true},
{'plant',{false,'Production'},95,{false,'let for production, ground floor only; noise: mood -2'},true},{'bath',{false,'Bathhouse'},36,{false,'stress -3 every evening; ground floor only'},true,nil,true},
{'garage',{false,'Garage'},55,{false,'vehicles do not rust, repairs are half price; ground floor only'},true,1905,true},}H.ROOMS=db
local bz={}for w,Z in ipairs(db)do bz[Z[1]]=Z end
function H.roomName(f)return f=='empty'and d(false,'Empty room')or E(bz[f][2])end
function H.total(t)local g=0;for w,s in ipairs(H.rooms(t))do g=g+#s end;return g end
function H.count(t,aB)local g=0;for w,s in ipairs(H.rooms(t))do for w,f in ipairs(s)do if f==aB then g=g+1 end end end;return g end
function H.shape(t)local o={};for f,s in ipairs(H.rooms(t))do o[f]=#s end;return o end
local function fq(...)return(i.F[4026]or i.cold(4026,function()return cl,c7 end))(...)end
function H.rooms(...)return(i.F[4027]or i.cold(4027,function()return b,fq end))(...)end
local by={rent=0.42,dorm=0.66,shop=0.72,plant=0.8}function H.ownRooms(t)local g=0;for w,s in ipairs(H.rooms(t))do for w,f in ipairs(s)do if not by[f]then g=g+1 end end end;return g end
function H.roomIncome(...)return(i.F[4028]or i.cold(4028,function()return H,_,by,B,ac end))(...)end
local function cS(t,aO)
local a=b.person
if t.cond<4 then b.err=d(false,'Repair first: the house is below 4.');return false end
if a.cash<aO then b.err=d(false,'You are short of ')..b.dollars(aO-a.cash)..'.';return false end
return true
end
function H.setRoom(...)return(i.F[4029]or i.cold(4029,function()return i,H,d,by,bz,b,Q,cS end))(...)end
function H.allLet(t,aB)local g=0
for w,s in ipairs(H.rooms(t))do for w,f in ipairs(s)do if not by[f]then g=g+1 end end end
local aO=g*bz[aB][3]return g,aO,function()
if not cS(t,aO)then return false end
return i.tx(function()b.person.cash=b.person.cash-aO
for w,s in ipairs(t.r)do for k,f in ipairs(s)do if not by[f]then s[k]=aB end end end
return true
end)end
end
function H.canAdd(t,s)local Z=H.rooms(t)if not b.Market.hasYard(t)or H.total(t)>=cl then return false end
if s==#Z+1 then return s<=d_ end
return Z[s]~=nil and#Z[s]<(s==1 and c7 or#Z[s-1])end
function H.addCost(c,s)return B(16,ac((_.homePrice(p.Cities()[c])or 300)*(s>1 and 0.19 or 0.22)))end
function H.addRoom(...)return(i.F[4030]or i.cold(4030,function()return i,H,d,b,cS end))(...)end
function H.upName(af,c)if af[1]=='stove'then return b.modernTown(c)and d(false,'Radiators')or d(false,'A new stove')end
if af[1]=='garden'and b.modernTown(c)then return d(false,'Garden and greenhouse')end
if af[1]=='power'and b.year>=1945 then return d(false,'New wiring')end
return E(af[2])end
function H.target()local c=p.S(b.hero)if not c then return nil end
for w,t in ipairs(_.props(c))do if t==b.estate then return t,c end end
return H.here()
end
function H.here()local a,c=b.person,p.S(b.hero)local t=c and _.ownedHome[c]if t and not t.tenant and a.housing=='own'then return t,c end
end
function H.has(t,f)return t~=nil and H.count(t,f)>0 end
local function at(t,f)return t and(t.up and t.up[f]or bz[f]and H.count(t,f)>0)end
local function dR(a)local a1,bF=4,0
for k,z in pairs(a.crafts or{})do if z>bF then a1,bF=k,z end end
return a1,bF
end
function H.buildKey(f)for h,af in ipairs(cq)do if af[1]==f then return H.build(h)end end end
function H.build(...)return(i.F[4031]or i.cold(4031,function()return i,H,d,cq,b,Q,at end))(...)end
function H.evening(...)return(i.F[4032]or i.cold(4032,function()return i,F,H,d,b,W,O,at,dR end))(...)end
m.ext.cond=function(w,z)local t=H.here();if t then t.cond=Q(t.cond+z,1,10);return d(false,'House ')..(z>0 and'+'or'')..z..'.'end end
m.later('leak mice wall lodger orchard guests',104,function()return d,m,b,W end)local function a2(a,T)for w,D in ipairs(_.allProps())do
local c,t=D[1],D[2]local o=p.Cities()[c]if not t.tenant and t.cond>=3 then
local g=H.roomIncome(t,o)if g>0 then
a.cash=a.cash+g;t.wear=(t.wear or 0)+1
if T then T.earned=T.earned+g end
end
end
if at(t,'garden')and b.current()>=5 and b.current()<=10 and c==p.S(b.hero)then
local aH=ec.swapActiveTown(c)if(aH.locker[1]or 0)<12 then aH.locker[1]=(aH.locker[1]or 0)+2;aH.dirty=true end
end
end
local t=H.here()if t then
local dN=H.count(t,'books')
if dN>0 then local k,bF=dR(a);if bF>0 then F.gainCraft(a,k,M(2,dN))end end
if at(t,'gym')then F.heal(a,1)end
if at(t,'office')then F.gainCraft(a,16,1)end
if at(t,'stove')and(b.current()>=11 or b.current()<=3)then F.heal(a,1)end
if at(t,'pipes')then F.heal(a,2)end
if at(t,'nursery')and b.Family then for w,f in ipairs(b.Family.atHome())do f.bond=M(100,f.bond+1)end end
end
if(b.elapsed or 0)<H.gap then return end
local aj={}if t then
aj={'mice','wall'}if t.cond<=7 then aj[#aj+1]='leak';aj[#aj+1]='leak'end
if at(t,'rent')then aj[#aj+1]='lodger'end
if at(t,'garden')and(b.current()==9 or b.current()==8)then aj[#aj+1]='orchard';aj[#aj+1]='orchard'end
end
if a.cash>=600 and p.S(b.hero)then aj[#aj+1]='guests'end
if#aj>0 and W(3)==1 then
local f=aj[W(#aj)]
if f~=H.last and m.push(f,{})then H.last=f;H.gap=(b.elapsed or 0)+35+W(30)end
end
end
function H.monthTax(a)local cz=-1
cz=cz+#_.allProps()return B(0,ac((a.cash-H.free)*0.015))+B(0,cz)*4
end
local function bm(a,T)
local t=H.here()if t then
if at(t,'stove')and(b.current()>=11 or b.current()<=3)then a.energy=M(100,a.energy+5)end
if at(t,'bed')then a.energy=M(100,a.energy+4)end
if at(t,'kitchen')then a.satiety=M(100,a.satiety+5)end
if at(t,'living')then a.mood=M(100,(a.mood or 60)+2)end
if at(t,'gym')then a.stress=B(0,(a.stress or 0)-1)end
if at(t,'plant')then a.mood=B(0,(a.mood or 60)-2)end
if at(t,'power')then a.mood=M(100,(a.mood or 60)+2)end
if at(t,'pipes')then a.stress=B(0,(a.stress or 0)-1)end
if at(t,'bath')then a.stress=B(0,(a.stress or 0)-3)end
end
local x=b.current()if H.mon~=x then
if H.mon then
local bQ=M(a.cash,H.monthTax(a))if bQ>0 then a.cash=a.cash-bQ;if T then T.tax=(T.tax or 0)+bQ end end
end
H.mon=x
end
end
local function eA()local t,c=H.target()if not t then b.screen=p.S(b.hero)and'housing'or'map';return end
b.House.screen(t,c)end
local function aw()H.gap,H.mon,H.workDay,H.last=30,nil,-1,nil end
i.reg('home',{reset=aw,day_step=bm,week_end=a2,extra=function()local bh={}for c,t in pairs(_.ownedHome)do if t.up then bh[c]=t.up end end
return{u=bh,g=H.gap,m=H.mon,w=H.workDay,l=H.last}end,setExtra=function(y)aw()for c,bh in pairs(y.u or{})do if _.ownedHome[c]then _.ownedHome[c].up=bh end end
H.gap,H.mon,H.workDay,H.last=y.g or(b.elapsed or 0)+30,y.m,y.w or-1,y.l
end,screens={home_up=eA},})
end
do
local b=i.V
local O,M,B,ac,Q=i.math.fl,i.math.min,i.math.max,i.math.round,i.math.clamp
local d,ax=b.L,b.roll
local p,X,ap,F,_=b.World,b.Civic,b.Know,b.Hero,b.Items
local function E(z)return d(z[1],z[2])end
local aR,dc=6,6
local aE=aR*dc
local r={own={},fix={},cid=nil,d=1,sel=nil,mode=nil}b.Town=r
local a_={}local function ab()return b.elapsed or 0 end
local function bt()a_={};b.dirty=true end
r.touch=bt
local bW={[1]={false,'School'},[2]={false,'University'},[3]={false,'Hospital'},[4]={false,'Police'},[5]={false,'Coaches'},[6]={false,'Station'},
[7]={false,'Depot'},[8]={false,'Freight'},[9]={false,'Landmark'},[10]={false,'Post'},[11]={false,'Fire st.'},[12]={false,'Museum'},[13]={false,'Plant'},[14]={false,'Airfield'},[15]={false,'Power'},[16]={false,'Water'},[17]={false,'Sewage'},[18]={false,'Waste'},
[19]={false,'Shop'},[20]={false,'Office'},[21]={false,'Market'},[22]={false,'Maternity'},[23]={false,'Care home'},hall={false,'Town Hall'},bank={false,'Bank'},flat={false,'Flats'},bc={false,'Offices'},sq={false,'Square'},club={false,'Club'},park={false,'Park'},church={false,'Church'},
}local cm={{'park',{false,'Park'},-4,5,{false,'cleanliness +1'}},{1,{false,'School'},-6,7,{false,'a school'}},{3,{false,'Hospital'},-8,7,{false,'health care +1'}},{4,{false,'Police station'},-6,4,{false,'safety +1'}},
{11,{false,'Fire station'},-5,5,{false,'safety +1'}},{'social',{false,'Social housing'},-6,0,{false,'the poor are glad'}},{'homes',{false,'Housing'},24,5,{false,'new flats'}},{21,{false,'Market hall'},18,4,{false,'trade under a roof'}},
{16,{false,'Water works'},-6,5,{false,'cleanliness +1'}},{17,{false,'Sewage works'},-6,4,{false,'cleanliness +1'}},{18,{false,'Landfill'},-3,0,{false,'cleanliness +1'}},{15,{false,'Power station'},-8,5,{false,'light and machines'},1885},
{22,{false,'Maternity home'},-5,6,{false,'health care +1'}},{23,{false,'Care home'},-4,5,{false,'care for the weak'}},{10,{false,'Post office'},-3,3,{false,'a post office'}},{12,{false,'Museum'},-4,4,{false,'a place to go'}},
{2,{false,'University'},-10,8,{false,'a university'}},{'flat',{false,'Block of flats'},30,6,{false,'new flats'}},{'bc',{false,'Business centre'},40,2,{false,'offices and an exchange'},1925},
{13,{false,'Plant'},34,1,{false,'jobs and smoke'}},{'sq',{false,'Square'},-2,3,{false,'benches and sparrows'}},{9,{false,'Monument'},-1,2,{false,'the pigeons are waiting'}},}r.MUN=cm
local a5={}
for w,x in ipairs(cm)do a5[tostring(x[1])]=x end
r.MKEY=a5
function r.effect(c,x)local g=b.Politics.big(c,x[3])return E(x[5])..' · '..(g>0 and'+'or'')..b.Purse.short(g)..d(false,'/wk')end
local bw={free={false,'Waste ground'},wood={false,'Grove'},field={false,'Allotments'},ruin={false,'Ruins'},bld={false,'Building'},house={false,'Dwelling house'}}
function r.districts(o)return o.ghost and 1 or Q(o.class or 1,1,4)end
r.LAND=bw
local function aW(c)local Z=r.own[c];if not Z then Z={};r.own[c]=Z end;return Z end
local function dJ(h)local C,a3={},h-1
local an,k,Z=O(a3/aE)*aE,a3%aE%aR,O(a3%aE/aR)
for dp=-1,1 do for dn=-1,1 do
local v,K=k+dn,Z+dp
if(dn~=0 or dp~=0)and v>=0 and v<aR and K>=0 and K<dc then C[#C+1]=an+K*aR+v+1 end
end end
return C
end
function r.plan(c)local k=a_[c]local bM=b.Past and O(b.Past.ruinLevel(c)/10)*10 or 0
if k and k.y==b.year and k.z==bM then return k end
local o=p.Cities()[c]local g=r.districts(o)*aE
k={y=b.year,n=g,z=bM,shown={},at={}}a_[c]=k
local aF=aW(c)local cD=b.Works and b.Works.gone[c]or{}local function br(j,eP,al)local be=eP and aE or g
local e=ax(c*131+al,811,be)
for aa=0,be-1 do
local h=(e+aa*7-1)%be+1
if be%7==0 then h=(e+aa-1)%be+1 end
if not k[h]and not aF[h]then k[h]=j;if j.k then k.at[j.k..':'..j.u]=h end;return h end
end
end
if not o.ghost then
br({t='hall'},true,1);if not cD['church:1']then br({t='church'},true,2)end
if o.class>=2 then br({t='bank'},true,3);if not cD['park:1']then br({t='park'},true,4)end;br({t='club'},true,5)end
end
local ek=O(g*(o.class==1 and 0.42 or 0.5))local cQ=0
local bq={}for f=1,23 do local Y=o.services and o.services[f]or o.business and o.business[f];if Y then bq[f]=Y.open-(b.Works and not X.private(f)and select(2,b.Works.gains(c,f))or 0)end end
for af=1,24 do
for f=1,23 do
local Y=o.services and o.services[f]or o.business and o.business[f]local be=f==19 and 24 or f==20 and 12 or 5
if Y and not Y.built and af<=Y.count and af<=be and(af==1 or cQ<ek)then
local aG=false
local aH=cD[f..':'..af]local dK=not aH and bq[f]>0
if dK then bq[f]=bq[f]-1 end
for w,s in ipairs(b.Biz and b.Biz.firms or{})do if s.cid==c and s.acqK==f and s.acqU==af then aG=true end end
if not aG and(af==1 and f<=12 or ax(c*17+f*100+af,816,100)>bM*0.7)then
k.shown[f]=(k.shown[f]or 0)+1
if aH~='x'then br({t='obj',k=f,u=af,open=dK},af==1 and f~=13,f*100+af)end
cQ=cQ+1
end
end
end
end
local fg=o.d and o.d.poor and o.d.pop and o.d.poor/B(1,o.d.pop)or 0.3
local bh={};for S=1,g/aE do bh[S]=b.Ward and b.Ward.shift(c,S)or 0 end
for h=1,g do
if not k[h]then
local l=ax(c*977+h,812,100)local t=o.class==1 and 46 or 62
if o.ghost then k[h]={t=l<50 and'ruin'or'wood'}
elseif bM>0 and ax(c*29+h,817,100)<=bM*0.8 then k[h]={t='ruin'}elseif l<=t then k[h]={t='house',c=Q(10-ax(c*13+h,813,6)-ac(fg*4)+ax(c+h*3,814,3)+bh[O((h-1)/aE)+1],1,10)}elseif l<=t+12 then k[h]={t='wood'}elseif l<=t+24 then k[h]={t='free'}
elseif l<=t+34 then k[h]={t='field'}else k[h]={t='ruin'}end
end
end
for h,j in pairs(aF)do if h<=g then k[h]=j.k=='alt'and{t=j.tt,c=j.cc}or{t='own',o=j}end end
return k
end
local function fr(c,s)if(s.acqK or 0)<=0 then return nil end
local aF,f,ah=aW(c),s.acqK,nil
for h,j in pairs(aF)do if j.f==s.id then if j.k~='firm'then return nil end;ah=h end end
local ak=ah and aF[ah]if ah then aF[ah]=nil end
s.acqK=0;a_[c]=nil
local bJ=r.plan(c)s.acqK=f;if ah then aF[ah]=ak end
a_[c]=nil
for h=1,bJ.n do local j=bJ[h];if j.t=='obj'and j.k==f and j.u==s.acqU then return h,ah end end
end
function r.settle(...)return(i.F[4033]or i.cold(4033,function()return _,r,b,p,dJ,aW,ax,fr,bt end))(...)end
function r.rank(c,f,af)local g=af
for al,z in pairs(b.Works and b.Works.gone[c]or{})do local v,K=al:match('^(%d+):(%d+)$');if z and tonumber(v)==f and tonumber(K)<af then g=g-1 end end
return g
end
function r.grade(c,f,af)local o=p.Cities()[c]
local dO=b.Works and b.Works.gone[c]and b.Works.gone[c][f..':'..af]if dO then return B(1,7-ax(c*7+f*31+af,821,3)-O((ab()-(tonumber(dO)or 0))/130)),b.year end
local aF=af
if not X.private(f)then af=r.rank(c,f,af)end
local w,Y,b5=X.condition(o,f,af)
Y=Y or 5
if not b5 and not X.private(f)and not o.ghost then
Y=Y-ax(c*7+f*31+af,821,4)+1
if b.Mayor then for w,dC in ipairs(b.Mayor.LINES)do for w,l in ipairs(dC[4]or{})do if l==f then Y=Y-O(B(0,100-b.Mayor.level(c,dC[1]))/40)end end end end
local h=b.Ward and r.plan(c).at[f..':'..aF]
if h then Y=Y+ac(b.Ward.shift(c,b.Ward.of(h))*0.7)end
Y=Q(Y,1,10)end
local bm=r.fix[c]and r.fix[c][f..':'..af]if bm and not b5 then Y=M(10,Y+B(0,4-O((ab()-bm)/180)))end
return Y,b5
end
local function c4(Y)return Y>=9 and d(false,'excellent')or Y>=7 and d(false,'good')or Y>=5 and d(false,'fair')or Y>=3 and d(false,'poor')or d(false,'dangerous')
end
r.word=c4
local function bH(c)return b.Politics and b.Politics.mayorCid==c end
function r.fixCost(c,f,Y)return b.Politics.big(c,8+(10-Y)*b.Works.wage(c)*((f==2 or f==3 or f>=14)and 0.8 or 0.5))end
function r.repair(...)return(i.F[4034]or i.cold(4034,function()return i,X,d,r,b,bH,ab,bt end))(...)end
function r.revenue(c)local g=0
for w,j in pairs(r.own[c]or{})do if j.k=='m'and not j.w then g=g+b.Politics.big(c,a5[j.s][3])end end
return g
end
function r.store(s)for w,j in pairs(r.own[s.cid]or{})do if j.k=='store'and j.f==s.id and not j.w then return true end end
return false
end
local function c5(c)return _.homePrice(p.Cities()[c])or 400 end
function r.far(c,h)if h>aE then return nil end
local k=r.plan(c)if not k.hall then for aa=1,aE do if k[aa]and k[aa].t=='hall'then k.hall=aa;break end end;k.hall=k.hall or 15 end
local v,K=h-1,k.hall-1
return B(math.abs(v%aR-K%aR),math.abs(O(v/aR)-O(K/aR)))end
local d1,d9={60,28,12,4,1.8},{0.7,1,1.7,3,4.5,7}function r.near(c,h)local g=r.far(c,h);return g and d1[Q(g,1,5)]or 1 end
function r.land(c,h)return c5(c)*0.045*b.Ward.land(c,h)*r.near(c,h)*(d9[p.Cities()[c].class or 1]or 1)end
function r.address(c,h)return 1+(({[60]=0.6,[28]=0.4,[12]=0.2,[4]=0.1})[r.near(c,h)]or 0)end
function r.landPrice(c,h)local j=r.plan(c)[h]local e=({free=1,field=1.3,wood=1.1,ruin=0.8,house=1})[j.t]return e and B(8,ac(r.land(c,h)*e+(j.t=='house'and c5(c)*b.Ward.land(c,h)*(0.12+0.04*(j.c or 5))or 0)))
end
local ca
function r.firmNear(c,h)local aF=r.own[c]or{}for w,aa in ipairs(dJ(h))do
local j=aF[aa]if j and j.f and(j.k=='firm'or j.k=='shop'or j.k=='store')then
for g,s in ipairs(b.Biz.firms)do if s.id==j.f and not b.Biz.retail(s)and not s.illegal and s.cond>0 then return s,g end end
end
end
end
ca=r.firmNear
function r.buyLand(...)return(i.F[4035]or i.cold(4035,function()return i,d,r,b,p,aW,bt end))(...)end
local function cC(dx,aU)return b.Works.start(dx,aU or b.Works.offers(dx)[2])end
function r.clearLand(c,h,aU)local j=aW(c)[h]if not j or j.w or j.k=='lot'and not j.b or not({lot=1,rent=1,home=1,store=1,shop=1,block=1})[j.k]then return false end
return cC(b.Works.plan(c,h,'raze',nil,'me'),aU)
end
function r.buildCost(c,aI,s)if aI=='shop'then return b.Biz.upgradeCost(s)elseif aI=='store'then return 220*(s and b.Biz.size(s)or 1)elseif aI:sub(1,2)=='g:'then return b.Block.price(c,aI)elseif aI=='home'then return ac(c5(c)*0.75)else return b.Block.price(c,'rent')end
end
function r.shopsPlanned(s)local g=0
for w,j in pairs(r.own[s.cid]or{})do if j.k=='shop'and j.f==s.id and j.w then g=g+1 end end
return g
end
function r.canBuild(...)return(i.F[4036]or i.cold(4036,function()return d,r,b,ca,aW end))(...)end
function r.build(c,h,aI,aU)local am,x=r.canBuild(c,h,aI)if not am then return false,x end
return cC(b.Works.plan(c,h,'build',aI,'me'),aU)end
function r.sellLot(c,h)local j=aW(c)[h]if not j or j.w or j.add or(j.k~='lot'and j.k~='rent'and j.k~='block')then return false end
return i.tx(function()local dt=b.Block.value(c,h)b.person.cash=b.person.cash+dt
aW(c)[h]=(j.k=='rent'or j.k=='block')and nil or(not j.b and{k='clear'}or nil)bt()b.err=d(false,'Sold for ')..b.dollars(dt)..'.'return true
end)end
function r.askSell(...)return(i.F[4037]or i.cold(4037,function()return d,r,b,aW end))(...)end
function r.canCity(c,h)local j=r.plan(c)[h]if not bH(c)or not(bw[j.t]or j.t=='own'and j.o.k=='clear')then return false end
if j.t=='house'and(j.c or 5)>2 then return false,d(false,'A sound house stands here. Pull it down first.')end
return true
end
function r.cityBuild(c,h,al,aU)local am,x=r.canCity(c,h)if not am or not a5[al]then return false,x end
return cC(b.Works.plan(c,h,'build',al,'city'),aU)end
function r.site(c)r.settle(c)local bJ=r.plan(c)for w,c1 in ipairs({'clear','free','ruin','field','wood','house'})do
for h=1,bJ.n do
local j=bJ[h]if j.t==c1 and(c1~='house'or(j.c or 5)<=2)or c1=='clear'and j.t=='own'and j.o.k=='clear'then return h end
end
end
end
function r.autoBuild(c,al,aU)local h=r.site(c)if not h then return false,d(false,'There is no free land left in the town.')end
return r.cityBuild(c,h,al,aU)end
function r.menu(c,N,fe,ah)
local aK={}for w,x in ipairs(cm)do if not x[6]or b.year>=x[6]then aK[#aK+1]=x end end
local v,K=b.pager(ah,#aK,fe)return aK,v,K
end
function r.ownName(j)if j.k=='m'then return j.mn and b.Alive.monument(j.mn)or E(a5[j.s][2])end
if j.k=='block'or j.k:sub(1,2)=='g:'then return b.Block.name(j)end
local c8={floor={false,'A new floor'},firm={false,'Your business'},shop={false,'Your workshop'},store={false,'Plant warehouse'},home={false,'Your house'},rent={false,'Tenement'},lot={false,'Your plot'},clear={false,'Waste ground'},raze={false,'Demolition'}}
return E(c8[j.k]or c8.clear)end
local function a2(a,T)local bj={}for c,aF in pairs(r.own)do
local o=p.Cities()[c]for h,j in pairs(aF)do
if j.w then
if b.Works.tick(c,j,T)then
j.w,j.mw,j.ct,j.cw,j.st=nil,nil,nil,nil,nil;a_={}local ae=r.ownName(j)
if j.k=='raze'then bj[#bj+1]=function()b.Works.cleared(c,h,j)end
elseif j.k=='shop'then
for w,s in ipairs(b.Biz.firms)do
if s.id==j.f then
local fi=b.Biz.nextWorkshopProduct(s)b.Plant.rooms(s);s.ext=(s.ext or 0)+1;b.Plant.grow(s);s.cond=M(10,(s.cond or 8)+1)
ae=d(false,'workshop #')..s.level..(s.level<=3 and' ('..fi..')'or'')..d(false,'. It needs workers')s.lastEvent=d(false,'Opened ')..ae..'.'end
end
elseif j.k:sub(1,2)=='g:'or j.k=='rent'then b.Block.made(j)elseif j.k=='home'then
local dM=ac((X.monthlyRoomRent(o)or 40)*r.address(c,h))_.addProp(c,{cond=10,upkeep=B(4,ac(dM*0.18)),tenant=false,rentRate=dM,tp=4,f=1})elseif j.k=='m'then
if j.mv then bj[#bj+1]=function()b.Works.moved(c,j)end
elseif j.s=='social'then local v,K=b.Works.social(c,h);b.Politics.changeApproval(c,v-K);ae=ae..d(false,'. The poor +')..v..d(false,'%, the well-off -')..K..'%'
elseif not j.ci then b.Politics.changeApproval(c,a5[j.s][4])end
local e=tonumber(j.s)if e==1 and o.services and not o.services[1]then ae=ae..d(false,'. It opens with the new year')end
X.refresh()end
if not j.ci or c==p.S(b.hero)then b.log(d(false,'Building'),d(false,'Finished: ')..ae..'.')end
if T and not j.ci and not T.stopReason then T.stopReason=d(false,'Building finished: ')..ae..'.'end
end
elseif j.k=='rent'and not j.g and o and not o.ghost then b.Block.grid(c,h)end
end
end
for w,aM in ipairs(bj)do aM()end
if#bj>0 then bt();X.refresh()end
end
r.week=a2
local function eZ(...)return(i.F[4038]or i.cold(4038,function()return bW,d,aE,E,b,p end))(...)end
local function cv(c,h,az)
local o,j=p.Cities()[c],r.plan(c)[h]local a,bG=b.person,bH(c)local av={}local function R(cG,aM)if#av<4 then av[#av+1]={cG,aM}end end
local function bT(aM)return function()local am,x=aM();if x or not am then b.err=b.err or not am and(x or d(false,'Not now.'))or nil end end end
local function bL(e3,cu,V)return function()if a.cash<cu then b.err=d(false,'You need ')..b.dollars(cu)..'.';return end
if not b.Week.spend(e3)then return end
i.tx(function()a.cash=a.cash-cu;b.err=V()end)end
end
local function P(g,x)a.stress=B(0,(a.stress or 0)-g);a.mood=M(100,(a.mood or 60)+x)end
local function dj()if bG then R(d(false,'Build for the town'),function()r.mode='city';b.page=1 end)end
end
local function cc()if bG then R(d(false,'Decide its fate'),b.go('orders'))end end
local function bO(l)R(l.town and d(false,'Ask the mayor to sell')or d(false,'See the owner'),function()b.Owner.go(c,h)end)end
local function bR(v,al)return function()b.Works.tender(b.Works.plan(c,h,v,al,'me'))end end
local function bC(v,al)return' · '..d(false,'about ')..b.dollars(b.Works.usual(c,b.Works.plan(c,h,v,al,'me')))end
if j.t=='obj'then
local Y,b5=r.grade(c,j.k,j.u)
local ae=j.k==19 and select(2,X.shopProfile(o,j.u))or j.k>=15 and j.k<=18 and X.utility(o,j.k)or j.k==13 and(X.placeName(13):gsub('ы$','')..': '..(o.items[j.u]and p.product(o,j.u)or''))or X.placeName(j.k)local ag=d(false,'Built in ')..X.yearBuilt(o,j.k,j.u)..d(false,', condition ')..c4(Y)..', '..Y..'/10. '
if not j.open then ag=ag..d(false,'Closed.')else
local eU=o.services and o.services[j.k]or o.business and o.business[j.k]local g=X.staff(eU,X.private(j.k)and j.u or r.rank(c,j.k,j.u))if(g or 0)>0 then ag=ag..d(false,'Staff ')..g..d(false,'. ')end
if X.private(j.k)then local e,bQ=X.company(o,j.k,j.u);ag=ag..d(false,'Turnover ')..b.dollars(ac(e))..d(false,' a year, tax ')..b.dollars(ac(bQ))..'.'end
end
if az and j.open then
local f=j.k
if f==1 or f==2 then R(d(false,'Study'),function()b.open('edu_law',1)end)
elseif f==3 or f==22 then R(d(false,'See a doctor'),b.go('clinic'))elseif f==5 or f==6 or f==14 then R(d(false,'Tickets'),function()b.open('transit',1)end)elseif f==19 or f==21 then R(d(false,'Go in'),b.go('shop'))elseif f==13 then R(d(false,'Jobs here'),function()b.open('jobs',1)end)
elseif f==20 then R(d(false,'Vacancies'),function()b.open('jobs',2)end)elseif f==9 then R(d(false,'Have a look · 30 min'),bL(30,0,function()P(5,5);return d(false,'You stood and read the plaque. Stress -5.')end))
elseif f==12 then R(d(false,'Visit · 1 h, $1'),bL(60,1,function()P(8,8);if a.museumDay~=ab()then a.museumDay=ab();F.gainCraft(a,13,1)end;return d(false,'Quiet halls. Stress -8, knowledge +1.')end))end
end
local l=b.Owner.of(c,h)if l then ag=ag..(l.town and d(false,' Town property: talk to the mayor.')or d(false,' Owner: ')..l.name..(b.Owner.sells(l)and d(false,', sells.')or'.'));if az then bO(l)end end
if b.Works.can(c,h)then cc()end
return ae,ag,av
elseif j.t=='own'then
local l=j.o
local ae=r.ownName(l)if l.w then
local aG=l.py~='c'if l.st then
if aG or bG then R(d(false,'Hire somebody else'),function()b.Works.tender(b.Works.plan(c,h,'go',nil,aG and'me'or'city'))end)end
return ae,d(false,'The contractor vanished with the advance, the work has stopped.'),av
end
if l.cw then
local cE=b.Works.firm(l.cw.f);local a3=cE and(cE.workers>=100 and 20 or cE.workers>=20 and 5)or 1
R(d(false,'Send more: ')..a3,bT(function()return b.Works.crew(c,h,a3)end))
if l.cw.n>0 then R(d(false,'Recall: ')..M(a3,l.cw.n),bT(function()return b.Works.crew(c,h,-M(a3,l.cw.n))end))end
return ae,d(false,'Your own people at work: ')..l.cw.n..(l.cw.n>0 and d(false,'. Weeks left: ')..l.w or d(false,'. The work has stopped'))..'.',av
end
return ae,(l.ct and l.ct.n..d(false,', people ')..l.ct.p..'. 'or'')..d(false,'Weeks left: ')..l.w..'.'..(l.ct and l.ct.r>0 and d(false,' Still to pay ')..b.dollars(l.ct.r)..'.'or'')..(l.ct and l.ct.w and d(false,' Stopped: no money.')or'')..(l.mv and d(false,' Then the old building goes.')or''),av
end
if l.k=='m'then
if l.s=='bc'and az then R(d(false,'The exchange'),function()b.open('stock',1)end);R(d(false,'Vacancies'),function()b.open('jobs',2)end)end
if(l.s=='park'or l.s=='sq')and az then R(d(false,'Take a walk · 1 h'),bL(60,0,function()P(10,6);return d(false,'An hour without hurry. Stress -10.')end))end
cc();local U=b.Owner.of(c,h);if az and U then bO(U)end
return ae,(l.mn and d(false,'Bronze, flowers and a pigeon on the head.')or d(false,'Built by the town: ')..r.effect(c,a5[l.s])..'.'),av
elseif l.k=='firm'or l.k=='shop'or l.k=='store'then
local s,g
for aa,D in ipairs(b.Biz.firms)do if D.id==l.f then s,g=D,aa end end
if not s then return ae,'',av end
R(d(false,'Run the business'),function()b.Biz.selIdx=g;b.open('business',1)end)if b.Plant.has(s)and l.k=='firm'then R(d(false,'The building'),function()b.Plant.open(s)end)end
local eT=not b.Biz.retail(s)and not s.illegal
if l.k=='firm'and az then R(d(false,'Close and clear'),function()b.confirm(d(false,'Close it to pull it down?'),s.name..d(false,': you will get ')..b.dollars(b.Biz.liquidationValue(s))..d(false,' for the cash, stock and gear. The walls stay yours to pull down, the business is gone for good.'),bT(function()return b.Power.shut(c,h)end),d(false,'Close'))
end)end
if l.k~='firm'and az then R(d(false,'Pull down')..bC('raze'),bR('raze'))end
return l.k=='firm'and s.name or ae,d(false,'Cash ')..b.dollars(s.cash)..d(false,', workshops ')..(s.level or 1)..d(false,', gear ')..s.cond..'/10. '
..(not eT and d(false,'Departments are added inside the building.')or b.Plant.total(s)>=b.Plant.limit(s)and d(false,'The plant is complete.')or d(false,'A workshop can be added to the building or put on a neighbouring plot.')),av
elseif l.k=='home'then
local aG=b.Works.homeAt(c,h)if not aG then return ae,'',av end
if az then R(d(false,'Manage'),function()b.estate=aG;b.screen='estate'end);R(d(false,'Rooms'),function()b.estate=aG;b.screen='home_up'end);R(d(false,'Floors'),function()b.Block.open(c,h)end);R(d(false,'Pull down')..bC('raze'),bR('raze'))end
return b.Market.homeName(aG),d(false,'Condition ')..aG.cond..'/10. '..(aG.tenant and d(false,'Let to tenants.')or''),av
elseif l.k=='rent'or l.k=='block'then
if az then R(d(false,'Floors and rooms'),function()b.Block.open(c,h)end);if not l.add then R(d(false,'Sell'),function()r.askSell(c,h)end)end;R(d(false,'Pull down')..bC('raze'),bR('raze'))end
return ae,d(false,'Tenants pay ')..b.dollars((function()b.Block.grid(c,h);return b.Block.income(c,l)end)())..d(false,' a week, let: ')..(l.oc or 70)..'%.'..(l.add and d(false,' A floor is being built above.')or''),av
elseif l.k=='lot'then
if az then
if l.b then R((l.b=='house'and d(false,'Pull down')or l.b=='bld'and d(false,'Pull down')or l.b=='wood'and d(false,'Fell it')or d(false,'Clear'))..bC('raze'),bR('raze'))if l.b=='house'or l.b=='bld'then R(d(false,'Convert it · ')..b.dollars(b.Block.takeCost(c,l.b)),function()b.Block.take(c,h)end)end
else
local s=ca(c,h)local function K(cG,aI)R(cG..bC('build',aI),function()local am,x=r.canBuild(c,h,aI);if am then bR('build',aI)()else b.err=x end end)end
if s and b.Plant.total(s)+r.shopsPlanned(s)<b.Plant.limit(s)then K(d(false,'Workshop'),'shop')end
if s and not r.store(s)then K(d(false,'Warehouse'),'store')end
R(d(false,'Build...'),function()b.Block.raise(c,h)end)end
if#av<4 then R(d(false,'Sell'),function()r.askSell(c,h)end)end
end
return ae,l.b and(d(false,'On it: ')..b.lower(l.bk and X.placeName(l.bk)~=''and X.placeName(l.bk)or E(bW[l.bk]or bw[l.b]))..d(false,'. It must be cleared before building.'))or d(false,'The plot is clear and ready. A warehouse halves the cost of deliveries to the plant.'),av
end
dj();local U=b.Owner.of(c,h);if az and U then bO(U)end
return ae,d(false,'Town land.'),av
elseif bW[j.t]then
local f=j.t
local fx=({hall={false,'The mayor, elections, vacancies and the budget.'},bank={false,'Loans and payments.'},club={false,'Bets, loans, risk.'},park={false,'Benches, lime trees and a band on Sundays. A good place to calm down.'},church={false,'Quiet, cool and smelling of wax.'}})[f]
if az then
if f=='hall'then R(bG and d(false,'To your office')or d(false,'Go in'),b.go('politics'))elseif f=='bank'then R(d(false,'Go in'),function()b.open('bank',1)end)elseif f=='club'then R(d(false,'Go in'),function()b.open('underworld',1)end)
elseif f=='park'then R(d(false,'Take a walk · 1 h'),bL(60,0,function()P(10,6);return d(false,'An hour without hurry. Stress -10.')end))else R(d(false,'Sit in silence · 30 min'),bL(30,0,function()P(6,3);return d(false,'Candles and silence. Stress -6.')end))end
end
if f=='park'or f=='church'then cc()end
local U=b.Owner.of(c,h);if az and U then bO(U)end
return E(bW[f]),E(fx),av
end
local aO=r.landPrice(c,h)local ag=j.t=='house'and(d(false,'Condition ')..c4(j.c or 5)..', '..(j.c or 5)..'/10. ')or''
if aO then
local b9=r.far(c,h)if b9 and b9<=3 then ag=ag..(b9==1 and d(false,'Next to the Town Hall, the dearest land. ')or d(false,'Blocks to the Town Hall: ')..b9..'. ')end
ag=ag..(b.Works.razeMan(j)>0 and(d(false,'Clearing about ')..b.dollars(b.Works.usual(c,b.Works.plan(c,h,'raze',nil,'me')))..'. ')or'')
local s=ca(c,h)if s then ag=ag..d(false,'Your plant is next door: a workshop fits here.')end
local l=b.Owner.of(c,h)if l then
local aL=b.Owner.notice(c)[h]ag=ag..(aL and j.t=='house'and d(false,'For sale: ')..b.lower(E(aL.h[1]))..d(false,', condition ')..aL.cond..d(false,'/10, rooms ')..aL.rooms..'. '
or b.Owner.sells(l)and d(false,'For sale for ')..b.dollars(b.Owner.price(l))..'. 'or d(false,'Not for sale, but you may ask. '))..(l.town and d(false,'Town land.')or d(false,'Owner: ')..l.name..'.')
if az then
if aL and j.t=='house'then R(d(false,'Buy · ')..b.dollars(aL.price),function()b.confirm(d(false,'Buy: ')..E(aL.h[1])..'?',d(false,'Condition ')..aL.cond..d(false,'/10, rooms ')..aL.rooms..'.',bT(function()return b.Market.buyHome(c,aL)end),d(false,'Buy'))end)end
bO(l)end
elseif az then
R(d(false,'Buy · ')..b.dollars(aO),function()b.confirm(d(false,'Buy the plot?'),E(bw[j.t])..'. '..d(false,'Price ')..b.dollars(aO)..d(false,', you have ')..b.dollars(a.cash)..'.',bT(function()return r.buyLand(c,h)end),d(false,'Buy'))
end)end
if j.t~='house'or(j.c or 5)<=2 then dj()end
if bG and j.t~='free'then cc()end
end
return E(bw[j.t]),ag,av
end
r.describe=cv
function r.nameOf(c,h)return(cv(c,h,false))end
local function dS()local c=r.cid or p.S(b.hero)
local o=c and p.Cities()[c]if not o then return nil end
return c,o,c==p.S(b.hero)end
function r.show(c,h)r.cid=c;r.mode=nil;r.back=nil
r.settle(c)if h then r.sel=h;r.d=O((h-1)/aE)+1 end
b.screen='town'end
function r.showFirm(s)
r.settle(s.cid)for h,j in pairs(r.own[s.cid]or{})do if j.k=='firm'and j.f==s.id then return r.show(s.cid,h)end end
r.show(s.cid)end
local function eJ(...)return(i.F[4039]or i.cold(4039,function()return d,aE,E,r,b,p,Q,cv,O,eZ,bH,dS end))(...)end
local function eI(...)return(i.F[4040]or i.cold(4040,function()return X,d,r,b,p,bH,M,ac,dS end))(...)end
function r.tags(c)local C,o={},p.Cities()[c]local a=b.person
local cL=#_.props(c)if cL>0 then C[#C+1]=cL==1 and d(false,'your home')or d(false,'your homes: ')..cL elseif _.lease and _.lease.cid==c then C[#C+1]=d(false,'rented room')end
if b.Jobs and b.Jobs.current and b.Jobs.current.cid==c then C[#C+1]=d(false,'job')end
if b.Politics and b.Politics.mayorCid==c then C[#C+1]=d(false,'you are the mayor')end
local bD=0
for w,s in ipairs(b.Biz and b.Biz.firms or{})do if s.cid==c then bD=bD+1;if bD==1 then C[#C+1]=s.name end end end
if bD>1 then C[#C+1]=d(false,'more firms: ')..(bD-1)end
local di={}for w,k in ipairs(o.cells)do di[k]=true end
for w,z in ipairs(b.Transit and b.Transit.vehicles or{})do if di[z.hex]then C[#C+1]=b.Transit.name(z)end end
for w,j in pairs(r.own[c]or{})do if j.k=='lot'or j.k=='rent'then C[#C+1]=d(false,'land');break end end
local l=b.Family and b.Family.p
if l and l.cid==c then C[#C+1]=l.n end
if a and a.home==c and not a.noKin then C[#C+1]=d(false,'family')end
return C
end
local function ei(bm)local g=ab()-bm
return g<=0 and d(false,'today')or g<60 and g..d(false,' days ago')or g<720 and O(g/30)..d(false,' months ago')or O(g/365)..d(false,' years ago')
end
local function eG(...)return(i.F[4041]or i.cold(4041,function()return ap,d,r,b,p,ei end))(...)end
local function aw()r.own,r.fix,r.cid,r.sel,r.d,r.mode={},{},nil,nil,1,nil;a_={}end
i.reg('town',{reset=aw,week_end=a2,year_end=function()a_={}end,extra=function()return{o=r.own,f=r.fix}end,
setExtra=function(y)aw()r.own,r.fix=y.o or{},y.f or{}if(next(r.own)or next(r.fix))and#p.Cities()>0 then X.refresh()end
end,screens={town=eJ,town_sum=eI,spots=eG},})
end

end