return function()
local m=L17
do
local b=m.V
local T,Q,C,ae,V=m.math.fl,m.math.min,m.math.max,m.math.round,m.math.clamp
local f,cw,cJ,aB=b.L,b.esc,b.unesc,b.roll
local u,ac,aA,K=b.World,b.Civic,b.Know,b.Hero
local eO={[0]='ĞĞµĞ·Ğ°Ğ²Ğ¸ÑĞ¸Ğ¼Ñ‹Ğ¹','Ğ ÑĞ´Ğ¾Ğ²Ğ¾Ğ¹ ÑƒÑ‡Ğ°ÑÑ‚Ğ½Ğ¸Ğº','Ğ“Ğ»Ğ°Ğ²Ğ° Ğ³Ñ€ÑƒĞ¿Ğ¿Ñ‹','Ğ“Ğ»Ğ°Ğ²Ğ° Ğ³Ğ¾Ñ€Ğ¾Ğ´Ğ°','Ğ“Ğ»Ğ°Ğ²Ğ° ÑÑ‚Ñ€Ğ°Ğ½Ñ‹'}
local eN={}local s={nextCid=1,bets={},bookie=nil,betNet4w=0,selfBanUntil=0,contracts={},rank=0,orgCid=0,endorsements=0,orgTreasury=0,lastVoteWeek=0,lastMissionDay=-99,lastEveningDay=-1,
deadNpcs={},mission=nil,}function s.rankTitle()return(b.ru and eO or eN)[s.rank or 0]end
function s.placeBet(...)return(m.F[4002]or m.cold(4002,function()return m,f,s,b,Q end))(...)end
function s.settleBet(...)return(m.F[4003]or m.cold(4003,function()return m,f,s,b,ae end))(...)end
function s.openBookie(...)return(m.F[4004]or m.cold(4004,function()return m,f,s,b end))(...)end
function s.createPrivateLoan(...)return(m.F[4005]or m.cold(4005,function()return m,f,s,b end))(...)end
function s.accrueContractWeek(h)if not h or h.status~='active'or h.principal<=0 then return 0 end
h.interestAcc=(h.interestAcc or 0)+(h.wkFee or 0)
return h.principal+h.interestAcc
end
function s.applyContractPayment(...)return(m.F[4006]or m.cold(4006,function()return m,f,b,C,Q end))(...)end
function s.resolveOverdue(...)return(m.F[4007]or m.cold(4007,function()return m,aA,f,s,b,u,T,Q end))(...)end
function s.orgCitiesInCountry(d0)local aU={}for e,h in ipairs(u.Cities())do
if not h.ghost and h.country==d0 and h.class>=2 then aU[#aU+1]=e end
end
if#aU==0 then
for e,h in ipairs(u.Cities())do if not h.ghost and h.country==d0 then aU[#aU+1]=e end end
end
return aU
end
function s.joinOrganization(e)if s.rank>0 then return false end
return m.tx(function()s.rank=1;s.orgCid=e;s.endorsements=0
return true
end)end
s.NEED={2,5,9}function s.canPromote()local dk=s.NEED[s.rank]if not dk then return false,f('ÛCDUAN.')end
if s.endorsements<dk then return false,f('øÜÄKUÏrÅUf')..dk..f('FÃI')..s.endorsements end
return true
end
function s.promoteRank(...)return(m.F[4008]or m.cold(4008,function()return m,f,s,b,u,T end))(...)end
function s.runUnionVote(gr,gq)if s.rank<4 then return false end
return m.tx(function()if gr>=gq then
return true,'kept'else
s.orgTreasury=0
s.rank=3
return true,'transferred'end
end)end
function s.removeDeadNpc(dn)
s.deadNpcs[dn]=true;if b.Owner then b.Owner.bury(dn)end
for j=#aA.contacts,1,-1 do
if aA.contacts[j].name==dn then table.remove(aA.contacts,j)end
end
end
function s.startMission(e)if s.mission and s.mission.stage~='done'then return false end
s.lastMissionDay=b.elapsed or 0
local aD=ac.mayor({originId=e*19+3})if s.deadNpcs[aD]then aD=aD..' II'end
return m.tx(function()s.mission={id=(b.txSeq or 0)+1,cid=e,targetNpc=aD,reward=55+s.rank*15,stage='conflict',outcome='',
}return true,s.mission
end)end
function s.resolveMission(...)return(m.F[4009]or m.cold(4009,function()return m,K,f,s,b,u,V,T,C,aB end))(...)end
local function gg(a,X)
for y,A in ipairs(s.bets)do
if A.status=='open'and(b.elapsed or 0)>=A.matchDay then s.settleBet(A)end
end
s.betNet4w=T((s.betNet4w or 0)*0.75)for y,h in ipairs(s.contracts)do
if h.status=='active'then
s.accrueContractWeek(h)if h.role=='lender'then
h.partyCash=(h.partyCash or 0)+6+b.rollHero(10)local ay=Q(h.partyCash,12,h.principal+h.interestAcc)if ay>0 and b.rollHero(100)<=75 then
s.applyContractPayment(h,ay)if X then X.earned=(X.earned or 0)+ay end
end
elseif(b.elapsed or 0)>=h.dueDay then
local c5=Q(h.principal+h.interestAcc,C(10,T((h.principal+h.interestAcc)*0.25)))h.dueDay=(b.elapsed or 0)+7
if a.cash>=c5 then s.applyContractPayment(h,c5)else
h.late=(h.late or 0)+1
a.stress=V((a.stress or 0)+10,0,100)local a2
if h.late>=3 and b.rollHero(100)<=60 then
a.health=C(5,a.health-18);h.interestAcc=h.interestAcc+6
a2=f('ş+Mj*zAi:Pd ZAAyZA$6ß@X.')else
a2=f('Ğ§DÏ@X*HHU:RÜ$')..c5..f('FUÎRN.')
end
b.log(f('ı'),a2)if X then X.stopReason=a2 end
end
end
end
end
for c=#s.contracts,1,-1 do if s.contracts[c].status~='active'then table.remove(s.contracts,c)end end
if s.rank>=2 and a.alive then
local bM=s.rank==2 and 12 or s.rank==3 and 30 or 70
a.cash=a.cash+bM;s.orgTreasury=s.orgTreasury+bM
if X then X.earned=(X.earned or 0)+bM end
local ey=T((b.elapsed or 0)/7)if s.rank==4 and ey-(s.lastVoteWeek or 0)>=(m.cfg.mafiaTermWeeks or 13)then
s.lastVoteWeek=ey
local k=u.Cities()[s.orgCid]
local g=C(2,#s.orgCitiesInCountry(k and k.country or 1))local cF=0
for y=1,g do if b.rollHero(100)<=52+Q(20,s.endorsements)then cF=cF+1 end end
local y,f7=s.runUnionVote(cF,g-cF)local a2=f7=='kept'and f('÷örñZPdİàØhDOÏ.')or f('÷öPJ@ÅÚEàGşdBBt&Ë.')
b.log(f('÷ö'),a2)if X then X.stopReason=a2 end
end
end
end
local function ft(...)return(m.F[4010]or m.cold(4010,function()return m,aA,f,s,b,u,C,Q end))(...)end
function s.pack()local bs,bI,c3={},{},{}for y,A in ipairs(s.bets)do
bs[#bs+1]=table.concat({A.id,A.cid,A.stake,A.odds10,A.matchDay,A.status},':')end
for y,h in ipairs(s.contracts)do
bI[#bI+1]=table.concat({h.id,h.role,cw(h.party),h.cid,h.principal,h.interestAcc,h.wkFee,h.dueDay,h.partyCash,h.status},':')end
for c in pairs(s.deadNpcs)do c3[#c3+1]=cw(c)end
local B=s.mission
local fT=B and table.concat({B.id,B.cid,cw(B.targetNpc),B.reward,B.stage,cw(B.outcome or'')},':')or''return table.concat({s.nextCid,s.rank,s.orgCid,s.endorsements,s.orgTreasury,s.betNet4w,s.selfBanUntil
},':')..'|'..table.concat(bs,',')..'|'..table.concat(bI,',')..'|'..table.concat(c3,',')..'|'..fT
end
function s.unpack(a3)s.bets,s.contracts,s.deadNpcs,s.mission={},{},{},nil
s.bookie,s.lastVoteWeek,s.lastMissionDay,s.lastEveningDay,s.lastBetMsg,s.betSeq=nil,0,-99,-1,nil,0
s.nextCid,s.rank,s.orgCid,s.endorsements,s.orgTreasury,s.betNet4w,s.selfBanUntil=1,0,0,0,0,0,0
if not a3 or a3==''then return end
local d7,e_,e7,fd,di=a3:match('^([^|]*)|([^|]*)|([^|]*)|([^|]*)|(.*)$')if d7 then
local p={}for i in(d7..':'):gmatch('([^:]*):')do p[#p+1]=tonumber(i)or 0 end
s.nextCid,s.rank,s.orgCid,s.endorsements,s.orgTreasury,s.betNet4w,s.selfBanUntil=p[1],p[2],p[3],p[4],p[5],p[6],p[7]end
for ch in(e_ or''):gmatch('[^,]+')do
local aj,e,aX,fY,fN,gh=ch:match('^(%d+):(%d+):(%d+):(%d+):(%d+):([^:]+)$')
if aj then s.bets[#s.bets+1]={id=tonumber(aj),cid=tonumber(e),stake=tonumber(aX),odds10=tonumber(fY),matchDay=tonumber(fN),status=gh}end
end
for ch in(e7 or''):gmatch('[^,]+')do
local a={};for i in(ch..':'):gmatch('([^:]*):')do a[#a+1]=i end
if#a>=10 then
s.contracts[#s.contracts+1]={id=tonumber(a[1]),role=a[2],party=cJ(a[3]),cid=tonumber(a[4]),principal=tonumber(a[5]),interestAcc=tonumber(a[6]),wkFee=tonumber(a[7]),dueDay=tonumber(a[8]),partyCash=tonumber(a[9]),status=a[10],}end
end
for ch in(fd or''):gmatch('[^,]+')do s.deadNpcs[cJ(ch)]=true end
if di and di~=''then
local a={};for i in(di..':'):gmatch('([^:]*):')do a[#a+1]=i end
if#a>=6 then
s.mission={id=tonumber(a[1]),cid=tonumber(a[2]),targetNpc=cJ(a[3]),reward=tonumber(a[4]),stage=a[5],outcome=cJ(a[6])}
end
end
end
b.Under=s
m.reg('underworld',{placeBet=s.placeBet,settleBet=s.settleBet,createPrivateLoan=s.createPrivateLoan,accrueContractWeek=s.accrueContractWeek,applyContractPayment=s.applyContractPayment,promoteRank=s.promoteRank,
runUnionVote=s.runUnionVote,startMission=s.startMission,resolveMission=s.resolveMission,morning=function(a,X)if s.mission and s.mission.stage~='done'and X then
X.stopReason=f('úd]CKÅUCN Ù]EU!')
end
end,week_end=gg,extra=function()local ec={}for y,h in ipairs(s.contracts)do if(h.late or 0)~=0 then ec[h.id]=h.late end end
return{b=s.bookie,v=s.lastVoteWeek,m=s.lastMissionDay,e=s.lastEveningDay,s=s.betSeq,late=ec}
end,setExtra=function(i)s.bookie,s.lastVoteWeek,s.lastMissionDay=i.b,i.v or 0,i.m or-99
s.lastEveningDay,s.betSeq=i.e or-1,i.s or 0
for y,h in ipairs(s.contracts)do h.late=i.late and i.late[h.id]or 0 end
end,pack=s.pack,unpack=s.unpack,
deal_cards=function(aJ)for y,h in ipairs(s.contracts)do
if h.status=='active'then
aJ[#aJ+1]={f('ı #')..h.id..': $'..(h.principal+h.interestAcc),function()b.open('underworld',2)end}break
end
end
if s.mission and s.mission.stage~='done'then
aJ[#aJ+1]={f('÷Ğ úĞ§øúfúd]CKÅU'),function()b.open('underworld',3)end}end
end,screens={underworld=ft},})
end
do
local b=m.V
local T,bf,Q,C,ae,V=m.math.fl,m.math.abs,m.math.min,m.math.max,m.math.round,m.math.clamp
local f=b.L
local u,ac,aA,K,af=b.World,b.Civic,b.Know,b.Hero,b.Items
local z={origin=1,s=nil,pending=false,
goal=0,goalDone=false,mods={},}local R={list={},pending=nil,next=25,news=nil}b.Story,b.Events=z,R
local az
local function H(v)return v and f(v[1],v[2])or''end
local function dF(k)return(k.d and(k.d.care+k.d.clean+k.d.safe)or 10)+(k.class or 1)*6+(k.now or 0)*2 end
local function cE(aP,gc)local br,bs
for y,aj in ipairs(aP)do
local d=gc(u.Cities()[aj],aj)if d and(not bs or d>bs)then br,bs=aj,d end
end
return br
end
local function ev(aP)return cE(aP,function(k)return k.class==1 and 100-dF(k)-(k.now or 0)*10 or nil end)end
local function dv(aP)return cE(aP,function(k)return dF(k)end)end
local function f4(aP)return cE(aP,function(k)return k.class>=2 and 100-dF(k)or nil end)end
local function fO(aP)return cE(aP,function(k)return(k.now or 0)*10-(k.d and k.d.clean or 5)end)end
local function a8(e,fX,en)local h=u.Cities()[e]local gz,gA=u.xy(h.cells[1])local D={}for aj,k in ipairs(u.Cities())do
if aj~=e and not k.ghost and(not k.roadNet or k.roadNet==h.roadNet)and(not en or en(k))then
local cK,cL=u.xy(k.cells[1])D[#D+1]={aj,bf(gz-cK)+bf(gA-cL)}
end
end
table.sort(D,function(p,A)if p[2]==A[2]then return p[1]<A[1]end;return p[2]<A[2]end)local F=D[Q(fX or 1,#D)]return F and F[1]or e
end
local function bp(e,B)B.cid=e;z.mods[#z.mods+1]=B;return B end
local function ax(dw,c6,f8,e,dB)local h=aA.addContact(f(dw,c6),f8,e,0);h.trust=dB;return h end
local function cc(gj,dw,c6)b.log(gj,f(dw,c6))end
local bo={{id='plain',story='letter',t={'ú '},d={'Ğ ~]heFt]EUÎF&TğÒ'}},{id='village',story='road',native=true,pick=ev,t={'Ğ“ '},
d={'øAæ&ùFAOYF TÉ$6'},go=function(a)a.cash,a.bagType,a.rations,a.edu,a.familyTier,a.meds=6,0,4,1,1,0
K.gainCraft(a,8,14);a.housing,a.homeCid='relatives',a.home
end},{id='ruins',story='rebuild',native=true,pick=f4,t={'Ğ“eP Å='},
d={'ÀÓC+ŞùSS ~o@^GĞ­wÊ@^'},go=function(a,e)a.cash,a.rations,a.noKin=16,3,true
bp(e,{clean=-7,care=-7,safe=-5,econ=-40,left=260,total=260,ruin=1})if b.Past then b.Past.makeRuin(e);ac.economy()end
af.ownedHome[e]={cond=2,upkeep=4,tenant=false,rentRate=20}K.gainCraft(a,4,8)end},{id='lame',story='own_way',pick=dv,t={'Ğ‘ÚQheFHRÚ'},d={'ıUAÃFÜTh@Á[ÒÅ'},
go=function(a)a.cash=110;a.traits.lame=true;af.bag[15]=1;a.stats[6]=Q(10,a.stats[6]+1)end},{id='face',story='own_way',pick=dv,t={'Ğ‘ÚQheFyçÁ]CÙù'},d={'øBd ÚÊö[FßujRCVÔ'},
go=function(a)a.cash=95;a.traits.scar=true;a.stats[2]=Q(10,a.stats[2]+1)end},{id='lungs',story='own_way',pick=fO,t={'÷ Á'},d={'õOPSMŞÈ s~ÚE'},
go=function(a)a.cash=58;a.traits.lungs=true;a.meds=2;a.health=78;a.chronic=1 end},{id='deaf',story='own_way',native=true,t={'Ğ“'},d={'Ğ ADLBAoBØÅ'},go=function(a,e)a.cash=40;a.traits.deaf=true;K.gainCraft(a,7,26)
ax('ĞœĞ°ÑÑ‚ĞµÑ€ ĞĞºĞ¸Ğ¼','Master Akim',f('dVÿF=N Ã'),e,48)end},{id='debt',story='debt',native=true,t={'÷tÏ@X'},d={'úù áZ@^Fq$180@X'},
go=function(a,e)a.cash=24;a.familyTier=1
b.EduLaw.loans[1]={id=1,country=u.Cities()[e].country,principal=180,rate=0.12,accruedInt=0,weeklyPay=5,nextDueDay=14,stage=0,kind='family'}end},{id='prison',story='second',t={'À ö'},
d={'÷y~F$11qspFYjöPCÇ'},go=function(a,e)a.cash,a.traits.record,a.noKin,a.housing,a.homeCid=11,true,true,'none',0
a.stats[1]=Q(10,a.stats[1]+1);a.tent=true;a.rations=3
ax('Ğ“Ñ€Ğ¸ÑˆĞ° Ğ¡Ğ¸Ğ¿Ğ»Ñ‹Ğ¹','Hoarse Gregory',f('SAÃ'),e,40)
end},{id='heir',story='house',t={'ød+DØ'},d={'Ğ§heq^FYjPY-Y ÅN'},go=function(a,e)a.cash,a.noKin=20,true
af.ownedHome[e]={cond=1,upkeep=6,tenant=false,rentRate=30}
end},{id='refugee',story='stranger',foreign=true,t={'Ğ‘ù'},d={'Ğ§ DO=FAHÏFA=^'},go=function(a)a.cash,a.traits.foreign,a.noKin,a.housing,a.homeCid=9,true,true,'none',0
a.tent,a.rations=true,4;a.stats[2]=Q(10,a.stats[2]+1)end},{id='orphan',story='sibling',t={'÷HBÿNWÃÅ'},d={'õd OZA*zöC]ENRs'},go=function(a)a.cash,a.noKin,a.familyTier,a.housing,a.homeCid=19,true,1,'none',0 end},
{id='soldier',story='comrade',t={'÷XQrCØÏ'},d={'õÿêFuqCp'},go=function(a,e)a.cash,a.bagType,a.rations,a.chronic,a.stress,a.health=22,3,5,1,38,80
a.stats[1],a.stats[2]=Q(10,a.stats[1]+1),Q(10,a.stats[2]+1);a.tent=true;a.traits.shell=true
end},{id='sailor',story='shore',t={'ĞœjëLÎ'},d={'÷ÜpJFB~ÖEtCÄ YÄÙ'},
go=function(a,e)a.cash,a.noKin,a.housing,a.homeCid,a.bagType=46,true,'none',0,2
K.gainCraft(a,6,16);K.gainCraft(a,4,8)ax('Ğ‘Ğ¾Ñ†Ğ¼Ğ°Ğ½ Ğ ÑĞ±Ğ¾Ğ¹','Pockmarked Boatswain',f('PÎE='),e,42)end},{id='outcast',story='will',native=true,pick=dv,t={'Ğ›ÁÏRd+DÊ'},
d={'Ğ‘ÚQWtFså@ñF~oßáö'},go=function(a)a.cash,a.familyTier,a.noKin,a.outcast,a.edu=14,3,true,true,C(3,a.edu or 1);a.housing,a.homeCid='none',0;a.stats[5]=Q(10,a.stats[5]+1)end},
{id='artist',story='canvas',t={'Ğ¥ç&ÍÕİH'},d={'úÆè= T=FABß+MO'},go=function(a)a.cash,a.familyTier,a.rations=12,1,1;a.stats[6]=Q(10,a.stats[6]+2);a.mood=60;K.gainCraft(a,5,18)end},
{id='exile',story='exile',foreign=true,t={'÷'},d={'õdPòBDQöGúQ[*EÇ&ùi'},go=function(a)a.cash,a.traits.foreign,a.traits.record,a.noKin,a.housing,a.homeCid=30,true,true,true,'none',0
a.edu=C(3,a.edu or 1);K.gainCraft(a,15,20);a.rations=3
end},{id='farmer',story='land',native=true,pick=ev,t={'Ğ—JçU= t'},d={'ı^FKFeBA$140Í×Ë'},go=function(a,e)
a.cash,a.rations,a.familyTier,a.noKin=18,6,1,true
K.gainCraft(a,8,24)af.ownedHome[e]={cond=5,upkeep=4,tenant=false,rentRate=15,up={garden=1}}b.EduLaw.loans[1]={id=1,country=u.Cities()[e].country,principal=140,rate=0.12,accruedInt=0,weeklyPay=4,nextDueDay=21,stage=0,kind='family'}
end},}z.ORIGINS=bo
function z.originTitle(j)return H(bo[j or z.origin].t)end
local co={lame={{'Ğ¥'},{'Ğ¨PrjBOBSFÅéUCÆ4ßGÀ^ÚöÒHDFOKq OY.'}},
scar={{'úÚAÆÙù'},{'õßujÍLÔRY]FKíNr~BDGÀ^ÚNßáö.'}},lungs={{'÷ Á'},{'Ğ—eCÉÄC90FXÕAÿGÀ^ÚöôDheFÁCJwAå.'}},
deaf={{'Ğ“'},{'Ğ VjWÙöé+UFßujÍLÔ GÀ^ÚNWVhO ( 1930İ.).'}},shell={{'ş'},{'øLÄ ODÔ T@UIiFCÎEÒoGÀ^Úö öFYqDjFçM@Euù.'}},
record={{'÷'},{'Ğ¥CLÔëOYFKíÉ=LÁC26R+SID.'}},foreign={{'Ğ§'},{'ıVLCODÁé+UCLÄC26R+SIOY.'}},
}z.TRAITS=co
function z.traitLines(a)local D={}for y,c in ipairs({'blind','arm','leg','eye','lame','scar','lungs','deaf','shell','record','foreign'})do
if a.traits and a.traits[c]and co[c]then D[#D+1]={H(co[c][1]),H(co[c][2])}end
end
return D
end
function z.trustGain(a,g)if a.traits and((a.traits.deaf and not af.hasItem(16))or(a.traits.foreign and(a.weeksExp or 0)<26))then return C(1,T(g*0.6))end
return g
end
local function an(e)return u.S(b.hero)==e end
local function ay(a,g)
if a.cash<g then b.err=f('øCQN@UÎ:RÜ')..b.dollars(g);return false end
a.cash=a.cash-g;return true
end
local function dq(e)return af.ownedHome[e]end
local function be(a,d,gv)return(a.weeksExp or 0)-(d.wk or 0)>=gv end
local function U(a,g)a.stress=V((a.stress or 0)-g,0,100);a.mood=V((a.mood or 60)+g,0,100)end
local function ao(e,g)if b.Politics then b.Politics.addFame(e,g)end end
local function cx()local bA=0
for y,aR in ipairs(b.EduLaw and b.EduLaw.loans or{})do if aR.kind=='family'then bA=bA+aR.principal+aR.accruedInt end end
return bA
end
local a7={{{'ı'}}}local bZ={letter={t={'÷O OpT'},{x={'Ğ O YùVğhÿFÄRAOpË:Rğh÷BİeB{c}@ÊùÈNRs s@UÎqÉñïGĞ‘BKSSFÜKpI=.'},o={{{'÷ÑŠÕÖA'}}},aim={'ıÈEeB{c}'},
start=function(d,e)d.cid=a8(e,2)end,done=function(a,d)return an(d.cid)end},{x={'÷BîJ[ Dz^PéCEêYfu@LMéJUËö*TöGÀHÁ OpËFSqXEXJGûúùPRdÒÚBdüFâ€”WîJ u.'},
o={{{'õÇI$30 â€”PÁFwRÎEÃ'},function(a)a.cash=a.cash+30 end},{{'ÀHDÖX'},function(a,d)ax('Ğ¡Ğ°Ğ²Ğ²Ğ°','Savva',f(''),d.cid,62);a.hasRec=true;U(a,10);d.n=1 end},{{'ÀäÖ=ÖtÌ'},function(a,d)ax('Ğ¡Ğ°Ğ²Ğ²Ğ°','Savva',f(''),d.cid,45);K.gainCraft(a,9,10);K.gainCraft(a,8,6);d.n=2 end}},
aim={'ÀHÖÿÁ@B[ùBØhö'},done=function(a,d)return b.elapsed-d.day>=60 end},{x={'ÀzEpEİeB{c}G÷BNßÅÏAi:*T OZdFÆÄÌCLIDMqÊBÑ„iZGõßuñCQ@U.'},o={{{'÷OÖp'},function(a,d)a.cash=a.cash+(d.n==1 and 70 or d.n==2 and 45 or 12);U(a,15)end}}}},
road={t={'ıeB@L&'},{x={'Ğ‘íVjMfYöBÕö ~o OGõ@LÉNRAOFAàA ^FBEÙÎEeB{c}@UIÔGøBeqLöR+SöRÜYÍ $25.'},
o=a7,aim={'÷Ö$25fOYBÆÑ„LF~FKÔÏhsOYê'},start=function(d,e)d.home=e;d.cid=a8(e,1,function(k)return k.class>=2 end)end,done=function(a)return a.cash>=25 end},{x={'ıUAyOÏGõHßPi*zÁWÓ+:@L ZBÈX~ùFÉQN $20qO ÅGûĞ£+Iâ€”rÁüFâ€”WîJ u.'},o={{{'úÈ$20ëX~ù'},function(a,d)if not ay(a,20)then return false end
bp(d.home,{clean=3,care=1,left=1,total=0});ac.refresh();ao(d.home,20);a.energy=C(5,a.energy-20);d.n=1;U(a,10)cc(f('şù'),'Ğ”ĞµÑ€ĞµĞ²Ğ½Ñ Ğ¿Ğ¾Ğ»ÑƒÑ‡Ğ¸Ğ»Ğ° Ñ‡Ğ¸ÑÑ‚ÑƒÑ Ğ²Ğ¾Ğ´Ñƒ.','The village has clean water now.')end},{{'Ğ‘LIUAAQ'}}},
aim={'ıyO[@EeB{c}'},done=function(a,d)return an(d.cid)end},{x={'Ğ“e {c}GĞ¢OÊÏhuFÄÌğF&wÉeÊN[GĞ—ÌIÉ=öFPqYËèGĞœçÜDÈtŞ~]FÜ=ÈzÁ[WŞBKßå.'},o=a7,aim={'÷ÇIZÁqYOYÈNC+S'},done=function(a,d)return af.lease~=nil and be(a,d,4)end},
{x={'Ğ˜@LAzEpGĞ‘íäMRCpÈUÎFBzÈÆO&Gõ&ôhÅ*zp]fûĞœX~COÊöFTÒ ÑwSJ()ü.'},
o={{{'ÀÈX~ßW'},function(a,d)ax('Ğ—ĞµĞ¼Ğ»ÑĞº Ğ¢Ğ¸Ñ…Ğ¾Ğ½','Tikhon from home',f('zJW+^'),d.cid,58);U(a,12)end},{{'ÀÓÈ^h$15'},function(a,d)if not ay(a,15)then return false end;ao(d.home,15);U(a,18)end}}}},
rebuild={t={'À~ÇIe'},{x={'ÀXVoBÙù Mß^GşX~ù dÏFOŞJF]öİjM ~o Ñ„=Iâ€”ŞPdGĞ›öA]öPrJqYÇëÊ@^fu DMF=MFDÇIç].'},
o={{{'Ğ OIsJPÃCEt'},function(a,d)a.energy=C(5,a.energy-25);ao(d.home,8)end}},start=function(d,e)d.home=e;d.cid=e end,aim={'úOYÈÌI3R+SAZAKoÖØ@^@E4/10'},
done=function(a,d)local q=dq(d.home);return be(a,d,3)or(q and q.cond>=4)end},{x={'øBÿAyJpIöGıUÎ QMë~ÜSFAKÇ@EzTGÀY^PCiXòAKñïpIPi.'},
o={{{'şX~ùqÄØéjB($15WØ)'},function(a,d)if not ay(a,15)then return false end;bp(d.home,{clean=4,econ=6,left=1,total=0});ac.refresh();ao(d.home,15)end},{{'Ğ‘æ&ùB XC($15WØ)'},function(a,d)if not ay(a,15)then return false end;bp(d.home,{care=4,econ=6,left=1,total=0});ac.refresh();ao(d.home,15)end},
{{'ø]@j ($5WØ)'},function(a,d)if not ay(a,5)then return false end;bp(d.home,{safe=4,econ=6,left=1,total=0});ac.refresh();ao(d.home,12);a.stress=V(a.stress+8,0,100)end}},aim={'ÀHÖÌIK~'},done=function(a,d)return b.elapsed-d.day>=150 and an(d.home)end},
{x={'øB YådIàTGøCàrÿFBàí ùU&^qjÙÄ o^Gõd VÔP OfûĞ“eRE^-wÃGĞœrt[ Bdü.'},
o={{{'÷ÚdM[qYVM[ßPO'},function(a,d)ao(d.home,35);a.hasRec=true end},{{'úîQ[fQMWØÎE^'},function(a)U(a,20)end}}}},own_way={t={'À-'},
{x={'Û*zÄÙ:W=JBÇR+FK^PdGõİNCSCyÑŠU:PİeC{c}éDLBAÿCŞALQ yÿö SGĞ˜RÏ ÅAAXV.'},
o={{{'ìKÖÌ'}}},aim={'ıÈEeB{c}'},start=function(d,e)d.cid=a8(e,1,function(k)return k.class>=2 or(k.now or 0)>0 end)end,done=function(a,d)return an(d.cid)end},{x={'õ SA]GøwÉJNqÉY~MİàG÷HDBõLBKîÊNrğfûĞ§ÎE? Ğ tÌFÿFYO yÎM@UFZAöFßYjéçÜz?ü'},o={{{'Ğ tÌfM[ŞéDH'},function(a)K.gainCraft(a,7,14);K.gainCraft(a,11,10)end},
{{'õÿI($10 BQLJ)'},function(a)if not ay(a,10)then return false end
local aj=a.traits.lame and 15 or a.traits.deaf and 16 or a.traits.lungs and 17 or 4
af.bag[aj]=1
cc(f('Ğ'),'Ğ’Ğ°Ğ¼ ÑĞ´ĞµĞ»Ğ°Ğ»Ğ¸: '..af.def(aj)[2]..'.','They made you: '..af.def(aj)[3]..'.')
end},{{'Ğ›ö'},function(a,d)ax('Ğ’ĞµÑ€Ğ° Ğ¸Ğ· Ğ°Ñ€Ñ‚ĞµĞ»Ğ¸','Vera of the workshop',f(''),d.cid,64);a.hasRec=true;U(a,10)end}},aim={'úOYÈ12R+SIÆöhOY'},done=function(a,d)return be(a,d,12)end},
{x={'øBÙùCd á×VZ*UIN Ã=ùQGĞ£RÎEBC+FAuWYMëdÒFwÄ =NCYNGûõdPÙGş?ü'},
o={{{'Ğ dîÈÁôÃÜAK'},function(a)local h=u.S(b.hero)or a.startCid;ax('Ğ£Ñ‡ĞµĞ½Ğ¸Ğº ĞœĞ¸ÑˆĞºĞ°','Misha the pupil',f(' '),h,60);ao(h,12);U(a,20)end},{{'ıÈÌ S'},function(a)U(a,10)end}}}},
debt={t={'úùVğ@X'},{x={'úù áZ Ñ„iZöFö q$180@XGş+Mj Ğ›sIÉhSVFu*HDEMNGûÀÇIXàHPR+SöFâ€”WîJ uFâ€”qWPiAèCKÅ[ü.'},
o=a7,aim={'÷&ÖX@E$90 (àíûĞ‘×ü)'},start=function(d,e)d.cid=e end,done=function()return cx()<=90 end},{x={'Ğ›sIzÁWiGûÀXV=GĞ£ÊöGĞ•DIKy såIáJ]CBLfYÕAt~×qÉOQFwÔzü.'},o={{{'úÕAt~× (pWè)'},function(a,d)for y,aR in ipairs(b.EduLaw.loans)do if aR.kind=='family'then aR.principal,aR.accruedInt=0,0 end end
if b.rollHero(100)<=40 then b.EduLaw.openCase(d.cid,f('ÀHØßOUÚ'),70,14,3);b.err=f('øBØJCd á×VZ*QÅGø=UW.')else b.err=f('ıX såGĞ§wEôt~×FÄRCJ.')end
end},{{'úîQ[qQÖT*QZ'},function(a)U(a,5);a.hasRec=true end}},aim={'ìåIXr]Dö'},done=function()return cx()<=0 end},{x={'Ğ›sIñï OpËGøByeCKL YùfûĞ—×RCÆTGøBTDBJU^Gú()rÁüGĞœJUğÍAÄ.'},o={{{'÷OÖOpË'},function(a,d)U(a,30);ax('Ğ›Ğ°Ğ·Ğ°Ñ€ÑŒ','Lazar',f('h+Mj'),d.cid,60)end}}}},
comrade={t={'ÀpEVzÿ'},{x={'õràCÿíM*pGĞhYJ ÎEr+ööRfûĞ•AFYÕAiGÀCÉñüGøBuñCe {c}qAÙùFA^.'},
o={{{'ú'}},{{'÷=JBäÃ'},function(a,d)d.n=1;a.stress=V(a.stress+8,0,100)end}},start=function(d,e)d.cid=a8(e,2)end,aim={'ıÈEeB{c}'},done=function(a,d)return an(d.cid)end},
{x={'ĞÌrîJrJuGıñIYåBUÿoBéëÅTqOPÁrBEÊhoSGĞ—BÁ ö*N[éJWİàiAĞGÀpt YRÎEÉEB~.'},
o={{{'úÈpEAOîÈO'},function(a,d)ax('ĞœĞ°Ñ€Ñ„Ğ°, Ğ²Ğ´Ğ¾Ğ²Ğ° ĞĞ½Ğ´Ñ€ĞµÑ','Martha, Andrew\'s widow',f('Á '),d.cid,58);U(a,12);d.n=2 end},{{'÷îQFwurİHt'},function(a,d)ax('ĞœĞ°Ñ€Ñ„Ğ°, Ğ²Ğ´Ğ¾Ğ²Ğ° ĞĞ½Ğ´Ñ€ĞµÑ','Martha, Andrew\'s widow',f('Á '),d.cid,48);a.stress=V(a.stress+6,0,100)end},
{{'úDÖpEA$15'},function(a,d)if not ay(a,15)then return false end;ax('ĞœĞ°Ñ€Ñ„Ğ°, Ğ²Ğ´Ğ¾Ğ²Ğ° ĞĞ½Ğ´Ñ€ĞµÑ','Martha, Andrew\'s widow',f('Á '),d.cid,52);U(a,6)end}},aim={'õLÔ[ßé]h&fYOYÈ8R+S'},done=function(a,d)return be(a,d,8)end},
{x={'øöPPLÄCÉäïpIYÒoGĞ£HrTfTOÊhAÙDêPßÓö oËGĞœJ*NFwZ DÈtFwDHMéáFAOÊNFAAÄW*Këá.'},
o={{{'øpÈtPÁFwKM'},function(a)a.traits.shell=nil;a.chronic=0;U(a,25)end},{{'ÀÓÈYVJöã $8'},function(a)if not ay(a,8)then return false end;a.traits.shell=nil;U(a,22);a.hasRec=true end}}}},
shore={t={'Ğ‘'},{x={'Ğ—tRCTN[FAY ÑÚEMGĞ‘ù×İVjMfûõÁFzÙGĞ¢LIpIÖiFC^RCN[üGşujBÄJBOÁqÌRğ.'},
o=a7,start=function(d,e)d.cid=a8(e,2)end,aim={'÷ÇIZÁqYOYÈ4R+S'},done=function(a,d)return af.lease~=nil and be(a,d,4)end},{x={'Ğ‘ù×*oÁRVáFïÿöWX:PİeC{c} DMPBûĞ§TüGøCOyJ! Ğ•ÁrDZAÆzXqÿÔÒFw=Néo.'},o={{{'ÀÈKYN'}},{{'øCL+M'},function(a)a.stress=V(a.stress+5,0,100)end}},aim={'ıÈEeB{c}'},done=function(a,d)return an(d.cid)end},
{x={'ûĞ§Tü DM ÊFqH=GĞ¥o*+àN:PLÔIÁP  ZAKDÖ=ÎBRL]hAYåIRhDXVöGûõi QGÛ ÁWMü.'},
o={{{'õ :PÇIXöqYDM'},function(a)a.cash=a.cash+65;U(a,10)end},{{'şRL]fDXV ûĞ§Tü'},function(a,d)ax('Ğ‘Ğ¾Ñ†Ğ¼Ğ°Ğ½ Ğ ÑĞ±Ğ¾Ğ¹','Pockmarked Boatswain',f('ê DXVhûĞ§Tü'),d.cid,72);ao(d.cid,25);a.cash=a.cash+20;U(a,20)end}}}},
will={t={'ìå@ñ'},{x={'úùWîJ ÑwAáFÉKÄİXÓGĞ¢LIPdßáöFÓM&CANßöG÷å@jùğWïPiP T×WÁêW ^fûÛ ÿÁŞMCFX~<hSV|İÓK>ü.'},o=a7,start=function(d,e)d.cid=e end,aim={'ìOYÈi^f10R+SID'},done=function(a,d)return be(a,d,10)end},
{x={'ıjùğhÁŞP*H~]GúùÍXUq&ÚEÉKTNGûúRCKäMGøEÌE êÆKñïßPeiü.'},
o={{{'À'},function(a,d)d.n=1;U(a,6)end},{{'øpÈp'},function(a,d)d.n=2 end},{{'øCz~M'},function(a,d)d.n=3;a.stress=V(a.stress+10,0,100)end}},aim={'ÀHÖÿÁ@B[ù'},done=function(a,d)return b.elapsed-d.day>=60 end},
{x={'øYzW qäÁ ğGìÿ&CLpòBUIEuùGı^Ş~MİerÍæ&ùFBißuñfûĞ¯PSÒŞ*H~]GĞ¢@LJ<|>WoGÀHDGĞ¯RCS =ü.'},
o={{{'õÇI$150qKM'},function(a)a.cash=a.cash+150;U(a,10)end},{{'úÈUAÆæ&ù'},function(a,d)bp(d.cid,{care=3,left=1,total=0});ac.refresh();ao(d.cid,35);a.hasRec=true;U(a,22)end}}}},
canvas={t={'ş'},{x={'ÛRpòYö XDVq~ï ToGĞ•Á sJß+Mj BXP $12FBLIVjÇFwuBpMPİeC{c}Pİá]hAáAL+RhiXTö.'},
o={{{'Ğ£ Á ÿÁ '}}},start=function(d,e)d.cid=a8(e,2,function(k)return k.class>=2 end)end,aim={'ıÈEeB{c}'},done=function(a,d)return an(d.cid)end},{x={'Ğ¥íá]RCJBUAOGúÆ+àNÒAÿfsîëKNFÃEMS pV& ZAi ToFÜB$30.'},o={{{'ÀpÈKN'},function(a,d)a.cash=a.cash+28;a.energy=C(5,a.energy-20);ao(d.cid,8);d.n=1 end},
{{'Ğ£ÖNhpVQ'},function(a,d)K.gainCraft(a,13,15);a.hasRec=true;d.n=2;U(a,8)end},{{'ÛËÖToã $30'},function(a,d)if not ay(a,30)then return false end;d.n=3;U(a,18)end}},
aim={'ÀHÖK~BAÉHÖğD'},done=function(a,d)return b.elapsed-d.day>=150 end},{x={'õO ToBzBiFK ÔHGÛ YA@ñFKYSAAKÙFwæCÉOÊNFeEAÑG÷XÏh*pJôSVí ÅN.'},o={{{'ÀHÈö'},function(a)a.cash=a.cash+120;ao(u.S(b.hero)or a.startCid,20);U(a,10)end},
{{'ÀVÌÖéÃ]hæ&ù'},function(a)ao(u.S(b.hero)or a.startCid,35);U(a,28)end}}}},exile={t={'Ğ§ ù'},{x={'Ğ—B~ï DQöPrZAt~×qöİO&ùGÀEÇ&ùiRÜOpQ[Ş*zDÊGú ÊNFÜ&@LM Yå.'},o={{{'Ğ dpQ['}},{{'Ğ dpQ[W P ÎEU'},function(a)U(a,6)end}},start=function(d,e)d.cid=e end,
aim={'úOYÈ12R+SIÕRV@SPW'},done=function(a,d)return be(a,d,12)end},{x={'ÀzD YçZ*HGûød*H[RQQFwÄ OTpGĞ¢ÚB^GĞRBNBäMRQQFKtRNGĞ¢ÚBá×NÌI=Vtü.'},o={{{'ÀpÈO'},function(a,d)d.n=1;ao(d.cid,25);a.traits.record=nil;K.gainCraft(a,15,8)end},
{{'À~pÈOT&'},function(a,d)d.n=2;a.traits.record=nil;a.cash=a.cash+25;a.mood=C(0,a.mood-25)end},{{'Ğœ'},function(a,d)d.n=3;a.stress=V(a.stress+8,0,100)end}},aim={'ÀHÖÌIÿÁr~'},done=function(a,d)return b.elapsed-d.day>=150 end},
{x={'õ*Ç&ùP*zAEzÄGş&BsåFÆhDMôGû÷MÌFâ€”İVjM*zDGâ€” úQ[ÍæCÉ=GøEÄ*z~MGĞ¢ÔÍÕPdWË]ü.'},
o={{{'úDQ[fLIÑw^'},function(a,d)a.traits.foreign,a.traits.record=nil,nil;a.home=d.cid;ax('ĞŸÑ€Ğ¸ÑÑ‚Ğ°Ğ² Ğ“Ğ°Ğ½Ñ','Officer Hans',f('ONP Q'),d.cid,60);U(a,22)end},{{'ÀHÖ@^'},function(a)a.traits.record=nil;a.cash=a.cash+40;U(a,10)end}}}},
land={t={'Ğ—'},{x={'Ğ‘×*pJÍWİL^f$140F=CKCÁWÒjVGşeBYMÒFwMJGı+İVjZfûĞ—töRCäèöGøBhDÇü.'},
o=a7,start=function(d,e)d.home=e;d.cid=a8(e,1,function(k)return k.class>=2 end)end,aim={'÷&ÖX@E$70 (àíûĞ‘×ü)'},done=function()return cx()<=70 end},{x={'ÀzJôSVPôDWKGĞ§LÕrCKÁ@eFAu sQMWOG÷Ó+ADÇŞ sjBAXQfÌADMCÄFDÇPó'},o={{{'ÀHÈKÓ B$60'},function(a,d)a.cash=a.cash+60;d.n=1;ao(d.home,-8)end},
{{'÷yOIÓ+hAjVQ[PÃ'},function(a,d)d.n=2;a.energy=C(5,a.energy-15);ao(d.home,20);a.cash=a.cash+25 end},{{'ú'},function(a,d)d.n=3;U(a,6)end}},aim={'ìåIXr]Dö'},done=function()return cx()<=0 end},
{x={'Ğ‘WİL^PWçÙGõÌ]h tAÄSÒY CHÏhFwAA+GøBCDMWÓ+ğhJTfûĞéURM?ü'},
o={{{'Ğ£'},function(a,d)ax('Ğ¡Ğ°ÑˆĞºĞ° Ñ Ğ¼ĞµĞ¶Ğ¸','Sasha from next door',f(' '),d.home,60);K.gainCraft(a,8,10);U(a,22)end},{{'úåISIWÓ+'},function(a,d)bp(d.home,{econ=8,care=1,left=1,total=0});ac.refresh();ao(d.home,30);a.hasRec=true end}}}},
legacy={t={'Ğ˜ëñ'},{x={'õ ÿCDXBÁ áJÓITÍfğFOÁTFNOIßNËGøBLØhDO&ùCÊCq~ HUFJCDGÀçFNOIJFÚBÄ Á*HXMó'},
o={{{'ìpÈLÄ@U'},function(a)U(a,8)end},{{'Ğ£OINOIyO]'},function(a,d)d.n=1 end}},start=function(d,e)d.cid=e end,aim={'õDÈÆ]fYOYÈ10R+S'},done=function(a,d)return be(a,d,10)end},
{x={'øBÙùCd á×VZ DzGûúÜÙùGĞ˜r~TGĞ¯Pt HMSö@XU áJ[FÁWyJ[ YQüGú HN[P TÉAYMWR.'},
o={{{'õ '},function(a)a.cash=a.cash+22 end},{{'ÀäÖOîÈEä^'},function(a)U(a,16);a.hasRec=true end}},aim={'ÀHÖK~BØhö'},done=function(a,d)return b.elapsed-d.day>=150 end},
{x={'Ğ¢ÙíÆñAKSGĞœDLWOÊNFTCPÕÈÆV:*FÊCZAyGĞœÃBQMëÊ.'},
o={{{'ú '},function(a,d)ao(d.cid,12);U(a,25)end},{{'Ğ¢æEØÁ'},function(a)U(a,14);K.gainCraft(a,16,6)end},{{'úDÖDÅö'},function(a)U(a,18)end}}}},second={t={'õehO'},
{x={'õeBsåpIB]Gõ TÉ$11qOTGøOSIîJëäÿ&fûÀLÄh[ù NPÁüGĞ“zFßYjPWSFCÁôLÕ@e.'},
o={{{'şÔItqKApÈOY'}}},start=function(d,e)d.cid=e end,aim={'úOYÈ4R+S'},done=function(a,d)return be(a,d,4)end},{x={'Ğ“zBzÁRöWEÁ^GûÀXMR+SöFKI$30GĞ¢ C=Fß^éÉÿÁ üGúRCYMPİàs.'},o={{{'õÇIÁêq$30'},function(a,d)a.cash=a.cash+30;d.n=1
if b.rollHero(100)<=40 then b.EduLaw.openCase(d.cid,f('Ğ¥OUCOUÚ'),60,21,3);b.err=f('Ğ§LÕ@B*zA y^Gø=UW.')end
end},{{'ú'},function(a)a.stress=V(a.stress+10,0,100)end},{{'ÀÈÎEWCÆOY'},function(a,d)local h=ax('Ğ“Ñ€Ğ¸ÑˆĞ° Ğ¡Ğ¸Ğ¿Ğ»Ñ‹Ğ¹','Hoarse Gregory',f('OYNôÃ]'),d.cid,70);h.role=f('OYNôÃ]');a.energy=C(5,a.energy-15);d.n=2 end}},
aim={'øOI26R+SIÃ]ED'},done=function(a)return(a.weeksExp or 0)>=26 end},{x={'õŞOCiPòVöÍGõRhFtÌEADGĞ“OÑ„ EHCæCNGĞ§oV&@CÉKİXV:@RÎEÑwyÏPj&.'},o={{{'÷çÖqÄAÆÙù'},function(a,d)a.traits.record=nil;U(a,d.n==2 and 30 or 20);a.hasRec=true end}}}},
house={t={'ı^@ØöH]hÁğ'},{x={'Ğ¢ÁËPRCSAAOGúÆáZBi@^fåBäpàF JCODÁÍLÁsFÓ+ADÇ DğFETh u@áM.'},
o=a7,start=function(d,e)d.home=e;d.cid=e end,aim={'ÀoÖ^@E4/10 (ĞœÃEâ†’ Ğ–ZÁ)'},done=function(a,d)local q=dq(d.home);return not q or q.cond>=4 end},{x={'À~rVùRdIÃí*piGĞ¢Áíö ILpJdIßt-FKp×Ï ~]hØGĞÊ@Á B& $35GøBuñ ÃIyOÏhÌ.'},o={{{'ÀHÈp'},function(a)a.cash=a.cash+35 end},
{{'øpÈEÌ'},function(a,d)d.n=1;U(a,8)end}},aim={'ıVÃA^@E8/10'},done=function(a,d)local q=dq(d.home);return not q or q.cond>=8 end},{x={'ı^ DM*FêÆNÇ[GøBåùCDzP@e^*JwLM P ÅTGúİVjMFwKJëe NFAäMrNI JCÇIoÔ.'},o={{{'ÀáÖ&'},function(a,d)U(a,25);if d.n==1 then ax('Ğ“Ğ¾ÑĞ¿Ğ¾Ğ´Ğ¸Ğ½ Ğ.','Mr N.',f('ÅPhÁğ'),d.home,75);a.cash=a.cash+60 else ax('Ğ“Ğ¾ÑĞ¿Ğ¾Ğ´Ğ¸Ğ½ Ğ.','Mr N.',f('ÅPhÁğ'),d.home,45)end end}}}},
stranger={t={'Ğ§ '},{x={'Û*LAO&ùW ~&Ş^GĞ—ÌI=CeÊö[q=CXQGĞ¥í]AspJBÊCW FAKOÇIÁRCQZEV.'},
o=a7,start=function(d,e)d.cid=e end,aim={'÷ÇIZÁq=AOY'},done=function(a)return af.lease~=nil and b.Jobs and b.Jobs.current~=nil end},{x={'øBåCÄŞòHïö GĞ–UÿoB Á^WMNéSIAÉçNWÓMQfÅAHQGÛÍAöé[ùRs.'},o={{{'úÈ$10qKîQFC]Î'},function(a,d)if not ay(a,10)then return false end;ax('ĞœĞ°Ñ€Ğ¸Ñ Ñ Ñ€Ñ‹Ğ½ĞºĞ°','Maria from the market',f(''),d.cid,66);U(a,12)end},
{{'ÀîÈe'},function(a,d)ax('ĞœĞ°Ñ€Ğ¸Ñ Ñ Ñ€Ñ‹Ğ½ĞºĞ°','Maria from the market',f(''),d.cid,35)end},{{'À '},function(a)a.mood=C(0,a.mood-10)end}},aim={'úOYÈ26R+S'},done=function(a)return(a.weeksExp or 0)>=26 end},
{x={'Ğ§oV&*HÁP Ñ„iZöPFÕ ğFAäï*dKGĞ—BñöWÓ+íäZFYjhdFÉiN ùUGÛ YNZAAæEK^rÙFwYNZAÉ.'},
o={{{'ú'},function(a)a.traits.foreign=nil;U(a,25)end}}}},sibling={t={'÷'},{x={'õd OSAEOÏßjOFÚBiÍEtGúRÁ áJdIKVoBYåAéS&ùGÀzöğh OM[PİeC{c}.'},o=a7,start=function(d,e)d.cid=a8(e,2);d.cid2=a8(d.cid,3)end,aim={'ıÈEÊf{c}'},done=function(a,d)return an(d.cid)end},
{x={'ĞÊz TNİXV:PèÈÉKçUGøBDXCRÎEáhhADíS@EKXT.'},o={{{'ı $10'},function(a,d)if not ay(a,10)then return false end;d.cid=d.cid2 end},
{{'Ğ yOIt@SBBU'},function(a,d)a.energy=C(5,a.energy-35);K.gainCraft(a,11,4);d.cid=d.cid2 end},{{'Ğ dîÈEYåË'},function(a,d)d.cid=d.cid2
if(a.stats[5]or 5)<6 then a.stress=V(a.stress+12,0,100);b.err=f('úéXJ@XGÀY^PÁ CYå TÑ„.')end
end}},aim={'ĞÌ Ãfe {c}'},done=function(a,d)return an(d.cid)end},{x={'ıñIYåBUÿoBPAHGÛéXBKîòYåËGúÆBß^QFXEtSBÿTAAÄÌBjörVoéS&ù.'},o={{{'úDQ[ ^WR'},function(a,d)ax('Ğ¡ĞµÑÑ‚Ñ€Ğ° ĞĞ¸Ğ½Ğ°','Sister Nina',f('ÊBÃO'),d.cid,90);U(a,35)
a.noKin=nil;a.home=d.cid;af.syncHousing()b.err=f('Ğ£WÃå ÃI^QBPdfZÁP Ñ^İeCLIÌQ]ó')end},{{'ÀpÈÅ@Å'},function(a,d)ax('Ğ¡ĞµÑÑ‚Ñ€Ğ° ĞĞ¸Ğ½Ğ°','Sister Nina',f('ÊBÃO'),d.cid,85);U(a,25);a.cash=a.cash+25 end}}}},
}local function c8(v)local d=z.s or{}local k=u.Cities()[d.cid or 0]return(H(v):gsub('{c}',k and u.title(k)or'?'):gsub('{n}',tostring(d.n or'')):gsub('<([^<>|]*)|([^<>|]*)>',b.person and b.person.sex==2 and'%2'or'%1'))end
function z.def()return z.s and bZ[z.s.id]end
function z.chapter()local M=z.def();return M and M[z.s.ch]end
function z.whyTown(e,at)local D=''for y,B in ipairs(z.mods)do
if B.cid==e and(B[at]or 0)~=0 then
D=D..(B[at]<0 and f(' Ğ“e ÿÁRCOZ[ YÍ+.')or f(' À^ÚEAFwSòÄ.'))
end
end
for y,E in ipairs(R.here(e))do
if(az[E.k][at]or 0)~=0 then D=D..' '..H(az[E.k].t)..'.'end
end
return D
end
function z.start(aj,e)if not bZ[aj]then z.s=nil;return end
z.s={id=aj,ch=1,day=b.elapsed or 0,wk=0,pend=true}
if bZ[aj][1].start then bZ[aj][1].start(z.s,e)end
z.pending=true
end
function z.check()local d,a=z.s,b.person
if b.jailed and b.jailed()then return false end
if not d or d.ended or d.off or d.pend or not a or not a.alive then return false end
local h=z.chapter()
if not h or not h.done or not h.done(a,d)then return false end
d.ch=d.ch+1;d.pend=true;z.pending=true
b.dirty=true
return true
end
function z.choose(c)local d,a,h=z.s,b.person,z.chapter()if not d or not d.pend or not h then z.pending=false;return end
local l=h.o[c]
return m.tx(function()if l[2]and l[2](a,d)==false then return false end
d.pend=false;z.pending=false
d.day,d.wk=b.elapsed or 0,a.weeksExp or 0
b.log(H(z.def().t),H(l[1])..'.')if not h.done then
d.ended=true
b.log(H(z.def().t),f('Ğ˜Dj suU.'))
end
return true
end)end
function z.aimText()local d,h=z.s,z.chapter()if not d or not h then return nil end
if d.ended then return f('Ğ˜Dj suU.')end
if d.pend then return f('Ğ–ÁPÎEU')end
return c8(h.aim)
end
local function fB()local g=0;for y,h in ipairs(aA.contacts)do if(h.trust or 0)>=55 then g=g+1 end end;return g end
local cn={{{'÷ '},{' etWá&F8/10'},function()local A=0;for y,F in ipairs(af.allProps())do A=C(A,F[2].cond)end;return A,8 end},
{{'$2000  '},{''},function(a)return C(0,a.cash),2000 end},{{'ı^Ş&ñMN'},{'yOV&C4  4'},function(a)return a.edu or 1,4 end},{{'ĞœDLWØÎES'},{'öCtÌE75/100'},function(a)local A=0;for y,v in pairs(a.crafts or{})do A=C(A,v)end;return A,75 end},
{{'ĞœÑİeè'},{'K+ÖÆÄO'},function()return b.Politics and b.Politics.mayorCid>0 and 1 or 0,1 end},{{'ÀÇLEÅ'},{'VLCY 55'},function()return fB(),5 end},
{{'Ğ£ '},{'KÈ 12rSU'},function()return#aA.visitedCityIds(),12 end},{{'Ğ—'},{'ØÁ@SEÒt ùi'},function()local A=0;for y,t in ipairs(b.Biz and b.Biz.firms or{})do if not t.illegal then A=C(A,t.level or 1)end end;return A,3 end},
{{'Ğ—XYCÅğ'},{'10ÒÅÏ@SëAÕ'},function()return b.Hands and b.Hands.three or 0,10 end},{{'Ğ¢[Be'},{'5000ßP qÄÕè'},function()return b.Runs and b.Runs.km or 0,5000 end},
}z.GOALS=cn
function z.goalTitle()local _=cn[z.goal];return _ and H(_[1])or nil end
function z.goalProgress(j)local _=cn[j or z.goal];if not _ then return 0,1 end;return _[3](b.person)end
local function e3(a,X)if z.goal==0 or z.goalDone then return end
local p,A=z.goalProgress()if p>=A then
z.goalDone=true
U(a,25)local a2=f('Ğ¦SIAáÔf')..z.goalTitle()..'!'b.log(f('Ğ¦'),a2)if X then X.stopReason=a2 end
end
end
function z.epitaphLine()
local D={}if z.goal>0 then D[#D+1]=f('Ğ¦ û')..z.goalTitle()..(z.goalDone and f('ü@áÔ')or f('ü áJdI'))end
for y,_ in ipairs(b.Goal and b.Goal.gifts()or{})do D[#D+1]=f('ù û')..H(_.t)..f('ü@áÔ')end
if z.s and z.s.ended then D[#D+1]=f(' û')..H(z.def().t)..f('ü@çMBEuù')end
return#D>0 and(table.concat(D,', ')..'.')or nil
end
local function ea(e)local Z=b.Jobs and b.Jobs.current;return Z and Z.cid==e and Z or nil end
local function bT(e,g)for y,h in ipairs(aA.contacts)do if h.cid==e then h.trust=V((h.trust or 20)+g,0,100)end end end
local dN={{'À'}}az={epidemic={weeks=5,care=-2,econ=-4,ill=25,t={'Ğ­'},x={'õİeC{c}ÍXö ùSA^iGĞ‘æ&ùBLKUFÆñ àØP[ iğGĞ“VjÇFÑwÆ[ù.'},
e={'Ğ p sXNI=]EÄGÀ^ÚöWáFurßåhADhe.'},o={{{'Ğ‘L[fsDpITD^ ($6)'},function(a)if not ay(a,6)then return false end;a.meds=(a.meds or 0)+1 end},
{{'À^ÚÈÍæ&ùC(25WZ)'},function(a,E)if a.energy<30 then b.err=f('øCQNWZ.');return false end;a.energy=a.energy-25;K.gainCraft(a,12,6);bT(E.cid,8);ao(E.cid,10);if b.rollHero(100)<=30 then a.illness=C(a.illness or 0,1)end end},
{{'Ğ–ÖT Z'}}}},harvest={weeks=8,land=true,food=1,t={'ø'},x={'õ DOÉHGĞ¥@eNW TÍsÏ@ÁF@L ÔWY.'},
e={'Ğ•BÆ$1P@UIeFäP àTPrjBOBeó'},o={{{'ìDpf3*íB$6'},function(a)if not ay(a,6)then return false end;a.rations=(a.rations or 0)+3 end},{{'ÀLNLN'}}}},
strike={weeks=2,econ=-8,job=true,t={'ìDVT'},x={'Ğ CeB{c}PAÆÿGĞ¢ö*zğGõAÓù DÇŞPeqYÇFËBKÁCÄ.'},
e={'Ûj sKÇqÓ+FAo.'},o={{{'Ğ‘DVÈÃC(+SÍÕ@UÎ)'},function(a,E)local Z=ea(E.cid);bT(E.cid,10)if Z then Z.shiftsDone=0;if b.rollHero(100)<=60 and(Z.raises or 0)<3 then Z.basePay=(Z.basePay or Z.weeklyPay)+3;Z.raises=(Z.raises or 0)+1;Z.weeklyPay=b.Jobs.effectivePay(a,Z.basePay,Z.craftId);b.err=f('Ğ¥ : +$3  ö.')else b.err=f('Ğ¥oRCDZ.')end end
end},{{'Ğ    (+$8)'},function(a,E)a.cash=a.cash+8;a.energy=C(0,a.energy-15);bT(E.cid,-12)end},{{'÷îQ[ÍæÏ'},function(a)a.stress=V((a.stress or 0)+6,0,100)end}}},building={weeks=10,econ=14,t={'Ğ‘æ DHT'},
x={'õİeC{c}RòDHMfÔ SFÕÔßFñVÿ spÊNPr.'},e={'õThæFQÇ ó'},
o={{{'À    (+$9, 25 )'},function(a)if a.energy<30 then b.err=f('øCQNWZ.');return false end;a.energy=a.energy-25;a.cash=a.cash+9;K.gainCraft(a,4,3)end},{{'Ğ£'}}}},
fair={weeks=1,econ=4,biz=1.3,price=0.85,t={'Ğ¯'},x={'õİe {c}*zJBTGşÅSF+VhsFjVùßzQRL.'},
e={'ø+SöÒVå@FBØÁ@SEäèÁÍæó'},o={{{'ÀÚÇIY@A($4)'},function(a,E)if not ay(a,4)then return false end;U(a,18);bT(E.cid,3)end},
{{'õ    (+$7, 18 )'},function(a)if a.energy<22 then b.err=f('øCQNWZ.');return false end;a.energy=a.energy-18;a.cash=a.cash+7;K.gainCraft(a,9,3)end},{{'À '}}}},
flood={weeks=6,clean=-3,econ=-6,t={'À'},x={'õ~BKdIB]GõR&ßÊJİeB{c}*àÊö àAAsj.'},e={'õ~B=FXNIÔôÿó'},
o={{{'øÓÖA*Ì^ (22WZ)'},function(a,E)if a.energy<26 then b.err=f('øCQNWZ.');return false end;a.energy=a.energy-22;bT(E.cid,8);ao(E.cid,12);E.left=C(1,E.left-3)end},{{'÷dÈØAÿ'}}}},
crisis={weeks=20,land=true,econ=-14,t={'ş'},x={'Ğ‘×AsåAñAÆUFK^ë+SöGĞ“N*ÔÍ~HFÜÍÒÅBDÇ L+.'},
e={'ÀEhDOÉUCÊThA&CJV×FzLÜÆÇI[ù.'},o={dN}},boom={weeks=16,land=true,econ=10,t={'Ğ¥eCtU'},x={'ì~rZAsîë~PLÁGıCjÏ*z=öfDJEÎó'},
e={'ÀEDOÉæCOYqÄCJV×ó'},o={dN}},war={weeks=44,land=true,econ=-8,food=1,t={'õ'},x={'Ğ£H  äeëÿAeB{c}PÃEAsVjZ HÏhXÓGĞ“O&ù*LAÆONGúL+ABæöPDHZpIOFt u@ÚVjZ.'},
e={'Ğ•BeFOYéUGĞœoqUÿo*zÊöGşwK+MFD×N ÜLÕé]E[ù.'},o={{{'Ğ–ÈKÃğ'},function(a)if K.age(a)<=50 and not(b.Politics and b.Politics.mayorCid>0)then b.Scene.push('draft',{})end end},
{{'Ğ£AyHæùt'},function(a)if K.age(a)>50 then b.err=f('õiWîJfû÷dFYùGĞ‘ÕPdü.')else b.Scene.push('draft',{})end end},{{'÷yOIKAÆÑ„H ($5)'},function(a,E)if not ay(a,5)then return false end;bT(E.cid,6);ao(E.cid,6)end}}},
}R.KINDS=az
local function bq(E,e)if E.cid==e then return true end
local k=u.Cities()[e or 0]return E.co~=nil and k~=nil and k.country==E.co
end
local function es(e,at,aw)local i=aw or 0
for y,E in ipairs(R.list)do
local c=az[E.k]
if c and c[at]and bq(E,e)then i=i+c[at]end
end
return i
end
function R.illnessRisk(e)return e and es(e,'ill')or 0 end
function R.foodExtra()local e=u.S(b.hero);return e and Q(2,es(e,'food'))or 0 end
function R.priceMult(k,fH)
local B=1
for y,E in ipairs(R.list)do
if bq(E,k.id or 0)then
local c=az[E.k]if c.price then B=B*c.price end
if c.food and fH==1 then B=B*1.5 end
end
end
return B
end
function R.bizMult(t)local B=1
for y,E in ipairs(R.list)do if az[E.k].biz and bq(E,t.cid)then B=B*az[E.k].biz end end
return B
end
function R.here(e)local D={}for y,E in ipairs(R.list)do if bq(E,e)then D[#D+1]=E end end
return D
end
function R.title(E)return H(az[E.k].t)end
function R.effect(E)return H(az[E.k].e)end
local function e4(k,M)
local e,bK=k.id or 0,0
local p={care=0,clean=0,safe=0}for y,B in ipairs(z.mods)do
if B.cid==e then
local c=(B.total or 0)==0 and 1 or C(0,B.left)/B.total
for i in pairs(p)do p[i]=p[i]+(B[i]or 0)*c end
bK=bK+(B.econ or 0)*c
end
end
for y,E in ipairs(R.list)do
if bq(E,e)then
local c=az[E.k]for i in pairs(p)do p[i]=p[i]+(c[i]or 0)end
bK=bK+(c.econ or 0)end
end
for i,v in pairs(p)do if v~=0 then M[i]=V(ae((M[i]or 5)+v),1,10)end end
k.econMod=bK~=0 and ae(bK)or nil
end
function R.spawn(aQ,e)
local c=az[aQ]local k=u.Cities()[e]local E={k=aQ,cid=not c.land and e or nil,co=c.land and k.country or nil,left=c.weeks}R.list[#R.list+1]=E
if aQ=='war'and b.Past then b.Past.warStart(E)end
local fV=not(b.jailed and b.jailed())and(u.S(b.hero)==e or(c.land and u.C(b.hero)==k.country))
local bD=c.land and u.title(u.Countries()[k.country])or u.title(k)b.log(f('÷'),H(c.t)..' Â· '..bD..'.')R.news=H(c.t)..': '..bD
if fV then R.pending=E;E.seen=e end
ac.refresh()return E
end
local function f9()
local e=u.S(b.hero)local cu=u.Cities()if not e or cu[e].ghost or b.rollHero(100)<=30 then
for y=1,12 do local i=b.rollHero(#cu);if not cu[i].ghost then e=i;break end end
end
if not e then return end
local k=cu[e]local aS={'epidemic','building','fair','fair','harvest'}
if ea(e)and k.class>=2 then aS[#aS+1]='strike'end
local ex=false
for M=1,6 do local ek=u.near(k.cells[1],M);if ek and u.W(ek)~=nil then ex=true end end
if ex then aS[#aS+1]='flood'end
if b.Past and b.Scene.dice(9)==1 and not b.Past.recentWar(k.country,12)then aS={'war'}end
if#aS>1 and b.rollHero(4)==1 then aS[#aS+1]='crisis';aS[#aS+1]='boom'end
for y=1,4 do
local aQ=aS[b.rollHero(#aS)]local dW=aQ==R.last
for y,E in ipairs(R.list)do if bq(E,e)and(E.k==aQ or(az[aQ].land and az[E.k].land))then dW=true end end
if not dW then R.last=aQ;R.spawn(aQ,e);return end
end
end
local function dG(a,X)local ct=false
for j=#R.list,1,-1 do
local E=R.list[j]E.left=E.left-1
if E.left<=0 then
table.remove(R.list,j);ct=true
if E.k=='war'and b.Past then b.Past.warEnd(E)end
if bq(E,u.S(b.hero))then b.log(f('÷'),H(az[E.k].t)..f(':PÁrs.'))end
end
end
for j=#z.mods,1,-1 do
local B=z.mods[j]if(B.total or 0)>0 then
B.left=B.left-1
if B.left%8==0 then ct=true end
if B.left<=0 then table.remove(z.mods,j);ct=true end
end
end
if ct then ac.refresh()end
if a.alive and(b.elapsed or 0)>=R.next and not R.pending and not b.noEvents then
R.next=(b.elapsed or 0)+18+b.rollHero(24)f9()if R.pending and X then X.stopReason=H(az[R.pending.k].t)..'.'end
end
e3(a,X)end
function z.pickTown(aP)local l=bo[b.originPick or 1]if not l then return nil end
if l.native and not l.pick then return aP[b.rollHero(#aP)],true end
if l.foreign then
local b3=b.person and b.person.home
for y=1,20 do
local h=aP[b.rollHero(#aP)]
if not b3 or u.Cities()[h].country~=(u.Cities()[b3]or{}).country then return h,false end
end
end
return l.pick and l.pick(aP)or nil,l.native
end
function z.begin(a,e)local l=bo[b.originPick or 1]or bo[1]z.origin=b.originPick or 1
if l.foreign and a.home==e then
for aj,k in ipairs(u.Cities())do if not k.ghost and k.country~=u.Cities()[e].country then a.home=aj;break end end
end
if b.Past then b.Past.compose(a,e,l.id)end
if l.go then l.go(a,e)end
if b.Past and b.Past.noDad(l.id)then a.noDad=true end
af.syncHousing()if#z.mods>0 then ac.refresh()end
local aN=K.age(a)local gd=({plain=1,lame=1,face=1,deaf=1,lungs=1,debt=1})[l.id]and a.startCid==a.home
if gd then b.Jobs.begin(a,e,(aN<20 and 45 or aN<25 and 70 or aN<62 and 90 or 45)-(l.id~='plain'and 25 or 0))end
if not b.noStory then z.start(l.story,e)end
end
local function fj(...)return(m.F[4011]or m.cold(4011,function()return m,f,bo,H,b end))(...)end
local function fo(...)return(m.F[4012]or m.cold(4012,function()return f,z,H,b,u,c8 end))(...)end
local function fg(...)return(m.F[4013]or m.cold(4013,function()return f,z,H,b,u,an,V,c8,T,Q end))(...)end
local function fh()b.header(f('Ğ¦ '),f('Ğ•ÁPKÇëK+hDO&ù'))for j,_ in ipairs(cn)do
local n=70+(j-1)*61
local p,A=z.goalProgress(j)b.card(8,n,464,57,function()z.goal,z.goalDone=j,false;b.dirty=true;b.screen='fate'end)
if z.goal==j then b.box(11,n+3,458,51)end
b.bold(20,n+7,H(_[1]),320,20)b.text(20,n+32,H(_[2]),320,17)b.text(346,n+18,b.num(T(p))..' / '..b.num(A),118,18,true)end
b.bottom(b.go('fate'))end
local function fv()local E=R.pending
if not E then b.screen=u.S(b.hero)and'place'or'map';return end
local c=az[E.k]local e=E.cid or E.seen or u.S(b.hero)or 1
local k=u.Cities()[e]b.header(H(c.t),E.co and u.title(u.Countries()[E.co])or u.title(k))local n=b.wrap((H(c.x):gsub('{c}',u.title(k))),92,444,30)+14
b.line(14,n,466,n)n=b.wrap(H(c.e),n+12,444,26)+20
for j,l in ipairs(c.o)do
b.btn(8,n,464,68,H(l[1]),function()local fc=m.tx(function()if l[2]and l[2](b.person,{cid=e,left=E.left})==false then return false end
R.pending=nil
if b.Habit then b.Habit.world(E.k,j)end
return true
end)if fc then
local O=b.Week and b.Week.lastReport
b.screen=O and not O.seen and'week_report'or(u.S(b.hero)and'place'or'map')end
end)n=n+78
end
end
local function aF()z.s,z.pending,z.goal,z.goalDone,z.mods,z.origin=nil,false,0,false,{},1
R.list,R.pending,R.next,R.news,R.last={},nil,25,nil,nil
end
m.reg('story',{pickTown=z.pickTown,begin=z.begin,city_mod=e4,day_step=function(a)if a and a.traits and a.traits.shell then a.stress=V((a.stress or 0)+2,0,100)end
z.check()end,week_end=dG,reset=aF,extra=function()return{o=z.origin,s=z.s,g=z.goal,gd=z.goalDone,m=z.mods,e=R.list,n=R.next,w=R.news,l=R.last,p=R.pending and R.pending.k,ps=R.pending and R.pending.seen}
end,setExtra=function(i)aF()z.origin,z.s,z.goal,z.goalDone=i.o or 1,i.s,i.g or 0,i.gd or false
z.mods,R.list,R.next,R.news,R.last=i.m or{},i.e or{},i.n or(b.elapsed or 0)+25,i.w,i.l
if not bo[z.origin]then z.origin=1 end
if z.s and not bZ[z.s.id]then z.s=nil end
for j=#R.list,1,-1 do if not az[R.list[j].k]then table.remove(R.list,j)end end
for y,E in ipairs(R.list)do if E.k==i.p then R.pending=E;E.seen=i.ps end end
z.pending=(z.s and z.s.pend and not z.s.off)or false
end,deal_cards=function(aJ)local d=z.s
if d and not d.ended and not d.off then
aJ[#aJ+1]={H(z.def().t)..': '..z.aimText(),function()b.screen=d.pend and'story'or'fate'end}end
if z.goal>0 and not z.goalDone then
local p,A=z.goalProgress()
aJ[#aJ+1]={f('Ğ¦: ')..z.goalTitle()..' Â· '..b.num(T(p))..' / '..b.num(A),b.go('fate')}end
for y,E in ipairs(R.here(u.S(b.hero)or 0))do
aJ[#aJ+1]={H(az[E.k].t)..f(': ÿÁ ')..E.left..f(' .'),function()b.err=H(az[E.k].e)end}
end
end,screens={origin=fj,story=fo,fate=fg,goals=fh,world_event=fv},})
end
do
local b=m.V
local T,Q,C,ae,V=m.math.fl,m.math.min,m.math.max,m.math.round,m.math.clamp
local f,aB=b.L,b.roll
local u,ac,aA,K=b.World,b.Civic,b.Know,b.Hero
local P={issues={},view=nil,mon=0,plan=nil,gap=3,recent={},rng=1}
local eC=6
local function ab(g)P.rng=(P.rng*16807+11)%100003
return 1+T(P.rng/7)%g
end
local function H(v)return v and f(v[1],v[2])or''end
local function eh(fa)local y,B,n=b.future(fa or 0);return n*12+B end
local eG={{''},{'Ñ„'},{''},{''},{''},{'ö'},{'ö'},{''},{''},{''},{''},{''}}
local function eg(g)return H(eG[(g-1)%12+1])..' '..T((g-1)/12)end
local dO={{'Ğ£U&PÃ&'},{'Ğ“XÓßO'},{'÷y~]CV'},{'ø '},{'ıeÏhÙDê'},{'ÀOÄWÓ+'}}
local function f_()return H(dO[aB((u.C(b.hero)or 1)*13,5,#dO)])end
local eU={{{'{l}q{k}WKÇ EO&ù'},{'ş^p {n}@hLN ÅhiGĞ£ ThDeÏWØhÅhAØA.'}},
{{'À~p×@ÚVj EjV'},{'{l}q{k}W&ZAKoëLÜAØGĞœ&DåròÅAALÔòKÑ„S.'}},
{{'ĞœáŞİeB{a} Yå'},{'÷HZA{n} NFU ÕòÊ:P*LÄhORç&ù îJpI.'}},{{'ø~UCÆö'},{'{k}:P~BàFÜ{n}@LUIáJpIÕéS&ùG÷yOö ~qK.'}},
{{'Ğ­+ùPLïd'},{'Ğ£ÁÏCİeB{a} pò&hOFB=A{n}ßX~ùq~]EYS&T.'}},{{'ÀLSÁôLÕİj'},{'Ğ›ÁùBKdIİeC{a}qSBİeC{b}GĞ“VjMFñPÁrÿN[P àu.'},1910,1960},
{{'Ğ EEEêOo'},{'{l}fLIK~Ş=öWOFBÉLÕR+SöG÷zAÉñÇRA^RAÅ^.'},1922,1950},
{{'Ğ¢SjP T^ß'},{'{l}:ëLÄhKîPİeC{a}*zAEØADFKTAAT.'},1950,1970},{{'÷Ô&RİXV'},{'Ğ¯ËöÒËPSA=İeiA{a}q{b}GĞDH^*HMÍæCÉuÖtRö.'},1957,1985},
{{'ĞœoWMöÍDCö'},{'õßujCeB{a}rDZA^öLGĞ‘JL yÚJ ÎFÜæEEy+.'},1965,1999},
{{'ĞœP ~]WN'},{'{l}röN Xß oLNGÀLÄ*p^ŞUAKäZAYUÖHğ.'},1995,2100},
{{'Ğ£HhÕ jV'},{'{k}WyON GĞ“VjÇ û]J]üFBYßÃ ÑwÄrJ.'}},{{'øUEDHC]'},{'Ğ£ÍLÎBKA~ËFYeh{n}PVGøBÉJ iêÍÕßö.'}},
{{'Ğ‘Uù ÔôLÕ {a}'},{'{k}:ëñCÌK]GĞ–MSAYåAXrRÎqÊÇW*EL+.'}},{{'Ğ›TDEäñU'},{'õOAeB{a} Q TSIØCDGĞTAä[RCËÈÁWO.'}},
{{'Àçëàè'},{'Ğ“e {b}:WjSE{n} iHW LDöGĞ›öPSFDePÌßYBAT.'}},{{'Ğ—'},{'{l}:ë{n}éoÔ DJEt]GÀNAeB{a}*HSAÊqySp.'}},
{{'øV SÕ=@e'},{'Ğ˜ULÒÔ Ù&öP DeïİeB{b}Gúÿö B{n} NFOCö[.'},1900,1975},}local eR={{{'Ğœ&DŞÁP YDË'},{'{l}:*z]RòeGĞ—eÄhÅùé&DBSB[*ÿ.'}},
{{'ÀiUWKZ@EÔO'},{'úòJÚëê=GÀoA{n}rOØFBi surLÙ.'}},{{'ĞœÑİeB{a} yÿN Ñ„u×'},{'{m} yÿN ÎE{n}-h~rGĞ¢ÅŞCzÕÙF~ríN.'}},
{{'ÀHñí O'},{'Ğ“e {a}:P îÉÉQN@UÎq{n} DG{m}İVjMFwDRÔ[.'}},{{'Ğ¨XrQ@U'},{'{l}:ë&AÄSZAHCæGĞ£MS*H[ ÿÁqS.'}},
{{'÷K EÏ ùU'},{'úAYÇÒÁö ùUFÅCy~ïöGÀTAeB{a} YÇPQ[.'}},{{'ÛjÍÕRç×]D'},{'Ğ“e {b}fK+ZÒYFwoZ@eG÷L& yÿJôoÖÁ@æó'}},
{{'Ğ–UÿoPWVN'},{'Ğ“e {a}:PLÄC{n}WVN&ùGøBL^ Cd+&A=AähöNÍ&.'},1900,1965},
{{'øV Ñ„jBKÙù'},{'{l}:*VùPØCæGĞ–ÙAeB{b}@VæÏfDJEÜJT.'}},{{'÷êOÿöôoV&V'},{'ı ÑÚE×ß^MN  {n} YSVGúSŞCä[rÿ&V.'}},
{{'ìu Eo'},{'Ğ“e {a}fKC[ALBS*NGĞ¥j NÅN ÁK^.'}},{{'÷Ó+AyUpIKi'},{'{l}q{k}WVBOVzÊöGÀÓŞCò{n}*P ğFÁRÏ.'}},
{{'Ğ‘ - '},{'Ğ“e {b}fùUrAØGøH*zÁé[P OFùUPLïÙ.'}},{{'ÀiÇ&ÍÕ U'},{'Ğ“e {a}rDZÍHVÚE&TGĞ§huFMß^pôLÕ {n}é[ù.'}},
}local bW={{{'şÁ O DHD'},{'ıLrİe^ {a}fÁRJÍæCXÓVFt yBL&TGĞ–JyríN.'}},{{'Ğ§dëÉÔRs'},{'Ğ“e {a}rX~Së{n}ôdVGĞœDLÒN*Q BT.'}},
{{'Ğ Bßæù^'},{'Ğ RÁP ÿCyÅJ]CæùGĞ–UBJBØÁFåË*+DM OVj.'}},{{'ÀzO îJ[ Det'},{'Ğ“e {b}fS Ñ„BJBäç {n}R+SG÷eéÁq~ZP*HDó'}},
{{'Ğ¢BæCSÎ'},{'õÕAÆËPİe {a}FÉVÕÙ:PRhKSZpI.'}},{{'ı^*L+oA]ö'},{'Ğ“e {b}foŞïë~]hÙùFäï[ëÅG÷Ó+AXQqö[.'}},
{{'À@JrTs&'},{'÷İeB{a}PJ*ùGúÆ=JBØOFöq{n}RZÏWV.'}},{{'÷i@o=WÊ'},{'Ğ“A{n}@GĞ–U İeB{b}rMÒæELÄ.'}},
{{'úA=rt'},{'ÀDPS {n} ÚFYjCDAÆÃGĞ¢OBi*zÇFVù sÄ.'}},{{'ÀpEEe N'},{'Ğ“e {a}fKJuPÅZ*z=&C öGĞÌQ*HM*L+ÈYNfûıü.'}},
{{'Ğ£òåù'},{'Ğ“e {b}foPS ÔH BNhAJGĞ˜ÿÔßåùEEÁ DU.'}},{{'şYrN JV×'},{'ĞœS&ùBeB{a} spJBYB QGĞ—B[ù {n}@öoéhAA~]EKè&.'}},
{{'÷K Ei^ DH MS'},{'ıØCDzVİeB{b}*zöWCE~PR+SöG÷d y BDEÊùQ.'}},{{'ı  '},{'Ğ¨Á {n}éoÔGÀHÑ„Ìj yÑŠZPÁPNHFTIyJ PÍ×Ë.'}},
{{'÷ÑŠSWKëK'},{'Ğ–MSIeB{a}WOZ[ B{n}ôdVGõeWK YèÁ@H.'}},{{'Ğ“VjÿhX~ù'},{'şX~ù YJëØä {n}@FKíRÎEÉÄïAJíP+H.'}},
{{'õjPLïßSÁ'},{'õ spCTs]fû÷ÜDJFi ~AXüGĞ¥oÒHÔ.'}},{{'Ğ¥X~Z&ëJu'},{'Ğ“e {b}fXA=ZpIÎEYåQGÀHJE{n}ßYN.'},1955,2100},
{{'Ğ“ef[ù*LtU'},{'Ğ—ÁWVNöRCKÖRJD^FÉOI@XqÃI.'}},{{'Ğ“efMCá'},{'õçÆeFØçÏ@UGĞ•AÉzÁRAwAÅFçMÌIOó'}},
}local cU={eU,{},eR,bW}local ck={{{'øÏ ÅAOÅÖÑ„uWéGÀQBO.'},{'À^f2ôF14WZF$5'},120,14,{cash=5}},{{'ÀHJBåWyTGúÊN[ëXdGø+tROè.'},{'Ğ˜Qf3ôF10WZ'},180,10,{cash=4,stress=-4},{'÷yíiBdRàGĞ¥íàJBAVJBU.'},{'÷yËRC=ÙFQEyAÌIe.'}},
{{'Ğ£MSIÆUAÿNF^ OîÈE&ËGıHFôt.'},{'ÀÓQf2ôF6WZ'},120,6,{craft={6,4},satiety=4}},{{'úiÒÁö + BSğhtuG÷ÅTFLÄhÑ.'},{'øÅMf2ôF12WZ'},120,12,{satiety=25,trust=2}},
{{'Ğ›öMSğhQ ÿN@LØGĞ XIÕWV.'},{'÷OILØf3ôF8WZ'},180,8,{stress=-14,trust=3}},{{'Ğ +ùAïUôSV*LpÈpê ZùVGÀLPU.'},{'ÀLpQf3ôF8WZF$4'},180,8,{cash=4,craft={15,3}}},
{{'ÀHèöô-~ YPÍXÕGÀAÉÔ=.'},{'şÖB$2'},30,0,{cash=-2,health=4},{'õË TŞôWİØÁFÜDJEÎó'},{'ú=P~GÀHèùBCN.'}},
{{'Ğ˜ÿ*ÁB ğGÀ+ÿWJ[.'},{'÷Of2ôF3WZ'},120,3,{stress=-10,trust=2}},}local function db(e)local br
for y,h in ipairs(aA.contacts)do if(not e or h.cid==e)and(not br or(h.trust or 0)>(br.trust or 0))then br=h end end
return br
end
local cS={{'health','Ğ·Ğ´Ğ¾Ñ€Ğ¾Ğ²ÑŒĞµ','health'},{'energy','Ğ±Ğ¾Ğ´Ñ€Ğ¾ÑÑ‚ÑŒ','energy'},{'satiety','ÑÑ‹Ñ‚Ğ¾ÑÑ‚ÑŒ','food'},{'stress','Ğ½ĞµÑ€Ğ²Ñ‹','stress'}}local function cX(a,Y,e)local D={}local function W(d)D[#D+1]=d end
if not Y then return''end
if Y.cash then
local M=C(-(a.cash or 0),Y.cash);a.cash=a.cash+M
if M~=0 then W((M>0 and'+$'or'-$')..math.abs(M))end
end
for y,g in ipairs(cS)do
local c=g[1]if Y[c]then
local as=a[c]or 0
local bj=c=='health'and K.healthCap(a)or 100
a[c]=Y[c]>0 and C(as,Q(bj,as+Y[c]))or Q(as,C((c=='health'or c=='satiety')and 15 or 0,as+Y[c]))
local M=ae(a[c]-as)if M~=0 then W(f(g[2],g[3])..(M>0 and' +'or' ')..M)end
end
end
if Y.rations then a.rations=(a.rations or 0)+Y.rations;W(f('Á +')..Y.rations)end
if Y.meds then a.meds=(a.meds or 0)+Y.meds;W(f(' +')..Y.meds)end
if Y.craft then K.gainCraft(a,Y.craft[1],Y.craft[2]);W(K.craftName(Y.craft[1])..' +'..Y.craft[2])end
if Y.trust then
local h=db(e)if h then h.trust=V((h.trust or 0)+Y.trust,0,100);W(h.name..f(':@VLC')..(Y.trust>0 and'+'or'')..Y.trust)end
end
return#D>0 and' ('..table.concat(D,', ')..')'or''end
local function cv()local k=u.city(b.hero)return eh(k and(k.class>=3 and 0 or k.class==2 and-1 or-4)or-4)end
local function df(g)for y,bi in ipairs(P.issues)do if bi.n==g then return bi end end end
local function dh(dx,g,fW)local bI=u.Cities()for j=0,30 do
local i=aB(dx+j*7,g,#bI)if not bI[i].ghost and i~=fW then return i end
end
return u.S(b.hero)or 1
end
local function f2(bQ,g,e6,D)local aS,ar=cU[bQ],{}local n=T((g-1)/12)for j,p in ipairs(aS)do if n>=(p[3]or 0)and n<=(p[4]or 9999)then ar[#ar+1]=j end end
for Z=1,e6 do
local j=ar[(aB(bQ*91,17,#ar)+g*3+Z*1)%#ar+1]local p=dh(g*11+bQ*5+Z,3)D[#D+1]={bQ,'T',j,p,dh(g*13+bQ*7+Z,9,p),1+aB(g*5+Z,bQ,8)}end
end
local function dZ(...)return(m.F[4014]or m.cold(4014,function()return P,b,u,f2,ae end))(...)end
local function eW(...)return(m.F[4015]or m.cold(4015,function()return ac,aA,f,b,u,Q end))(...)end
function P.buy(...)return(m.F[4016]or m.cold(4016,function()return ck,m,eC,f,P,b,u,eW,dZ,cv,df,aB end))(...)end
local function cY(...)return(m.F[4017]or m.cold(4017,function()return ac,f,cU,H,b,u,V,ae end))(...)end
local cO={{'town',{'øBáVhÌïBuNGøwÉyLï[.'},{cash=1}},{'town',{'ÀjJ[ T×FSIáJdI-wÆÙùó'},{cash=-2}},
{'town',{'÷Ó+íÄÌBSË*HVfpBÙ&ó'},{satiety=14,stress=-3}},{'town',{'õöRIEjCÄAYGĞ£HŞP ~=VCÙù.'},{energy=-8}},
{'town',{'÷zëàCd OîJFT*àJ öGøCYSÓI~M.'},{stress=-8}},{'town',{'ÀoABÅÚEAEyÙGĞ‘ESVEAzÇ].'},{stress=-5}},
{'town',{'õ L+AyÅòABGõÌIUIzJ[ YN.'},{stress=7}},{'town',{'À~ñïdIOYBÆd:*LUÃAhTÑ„.'},{cash=3,energy=-7}},
{'town',{'Ğ‘H*Á*H~Z@EñhAÁFwÄKZ sè&ó'},{stress=-6}},{'town',{'øBåCKäVòFK^ ÿÁWGşÖsÙ.'},{satiety=8}},
{'town',{'Ğ£ÙÏhTWJÒWiö*ÌöGÀzÓIÈuN.'},{cash=-1,stress=-10}},{'town',{'øÌßYNGÀ~H]D@&RCÄLM.'},{health=-4,satiety=-12}},
{'town',{'Ğ“JíyÿJBeqUGıUABO.'},{cash=-1,stress=-3}},{'city',{'õÒXCÄÿZA&GĞ¥eFwKD.'},{cash=-4,stress=6}},
{'city',{'ìZpI*LTq=AHÏWW Ñ„u×^.'},{stress=-9,energy=-4}},{'city',{'Ğ èòäÏR^L JBAGĞ–JÒWó'},{satiety=10}},
{'small',{'Ğ“e {c}feBsBeGıUCDJEEL.'},{stress=-4}},{'small',{'ÀòÈTËGìQZAT.'},{energy=-9,rations=1}},
{'small',{'Ğ—ÁRßåiADæFwsAIVt.'},{stress=-9,energy=-5}},{'job',{'{w}:     . Ğ£   .'},{stress=-8}},
{'job',{'{w}: - ÑŠ      ûü.'},{satiety=-10,stress=3}},{'job',{'{w}:  ,    .'},{satiety=9,energy=-3}},
{'job',{'{w}:     ÿ .'},{cash=-2}},{'job',{'{w}:      . Ğ£    .'},{stress=-7}},
{'street',{'ø]hDe*DZrN[qJZôö.'},{health=2,energy=10}},{'street',{'ÀHçhXBáZ ^WÁêW ^.'},{rations=1}},
{'street',{'À~ ÔEäÁ ÙUG÷PÿRCáJÓ.'},{health=-4,stress=5}},{'home',{'À~rVùRdIÃíéuNiAA-w^.'},{cash=4}},
{'home',{'ÀHBåGşJEÜ TDööFAÑwKTJ.'},{cash=-2,stress=-2}},{'home',{'ÀLÃ×VTfHÈLI ê=G÷M[ ó'},{energy=9}},
{'friend',{'{f}   . À  .'},{stress=-9,trust=3}},{'friend',{'{f}    - . ş   .'},{stress=5,trust=-3}},
{'friend',{'{f}   : ûı ü.'},{satiety=8,trust=2}},{'friend ill',{'{f} Á       .'},{meds=1}},
{'firm',{'ÀLÄhKËQSIBÔEËZRCqÁF=DÊ.'},{cash=3,stress=-4}},{'firm',{'ş-w=pJëÄÌCÿÁ ~ïÍG÷WZÜUZ[.'},{stress=4}},
{'mayor',{'ÀHMSAsAåùE ONGúo*zÁ*HDEKeQ[.'},{energy=-5,stress=2}},{'poor',{'Ğ‘&rYSëDhSÁqsñïPL&h.'},{satiety=15}},
{'rich',{'úÑŠZ[@J&hHDU&GúUIJ&hAUI@X.'},{cash=-6,stress=3}},{'rich',{'Àj]hJP ÙùEAYå@ñILÄGÀzÇ=éS.'},{stress=-5}},
{'winter old',{'ĞœeRpVJëDCùShÌGĞ–JEEM.'},{stress=-5}},{'winter town',{'ÀÓæïpIÆGÀHçCùUZAÆÓtI@[.'},{health=-3}},
{'spring town',{'Ğ›ÁrÁFÌIe DëLÎqXJ.'},{stress=-8}},{'summer',{'şJpIEtYGúŞÌBsFK^PLïà.'},{stress=-10,energy=-4}},
{'autumn',{'øòzVGõCÑŠ+yÏFäñU.'},{satiety=12}},{'road',{'ÀÔ@SZ qXJGĞ›WyÌ+& B~.'},{satiety=12,stress=-4}},
{'road',{'÷ÁA]@EHGıJCAK-Ôo^.'},{health=-2,energy=-6}},{'road',{'Ğ£@eAD@WPsÏAUiGıyZAØÁ.'},{stress=-6}},
{'prison',{'÷Ó+*ETLCÄZ  BQGÀHòÑ„Léi.'},{stress=-6}},{'prison',{'øBäCRCäNSWiXÁGĞ•EyòEY.'},{stress=-4}},
{'prison',{'õ TC=dIVùGõàSùBpòtÍê^.'},{satiety=-5,stress=-2}},{'prison',{'úöZA~GĞœpIçÁFEL+F ê=.'},{health=-2}},
{'prison',{'÷Ó+ OSÒFwtrèZAXrJó'},{energy=-8}},{'prison',{'øBDUC=pIsÅAÎEZùGúWZ[WEÁBÆeV.'},{stress=4}},
{'prison',{'ÀV*LÌXZWqoZ[GĞ¢ÚEÌIÉKÇ.'},{stress=-5}},{'prison',{'õehJNSP ùqYOYJrU.'},{stress=-7}},
{'modern home',{'õ@^CYöZAjöP~GĞ§& OYJWñH].'},{stress=4}},{'modern home',{'Ğ›Ñ„ sDéÒNqNÁGÀ=^ZpICÇH.'},{stress=-2,energy=-4}},
{'modern home',{'Ğ¥X~Z&PöRISô-wKçCÆ.'},{energy=-5}},{'modern home',{'÷Ó+Añ ËZA&]GĞ“iRJpIWt.'},{stress=6}},
{'modern home winter',{'Ğ‘QASAFwêÜLòYåPée.'},{stress=-4}},{'modern town',{'ĞyŞÁ -KRÓG÷+öÿ*zÁ*DqÁ.'},{stress=-2}},
{'modern city',{'õßoEKJdIÁTGşuù Ñ„ZBJ@ÓoZP.'},{stress=-9}},{'modern city',{'÷NÑ„jéJ ÁPÌIUGõ~MSALÄCeJp.'},{stress=-3}},
{'tv home',{'õÌIKÑŠÕWYSéQŞ ~]ESOGşzòÅ].'},{stress=-8,energy=-3}},{'tv home',{'ĞœDLôoZÒSjqsLJ[ëBÑ„Z.'},{cash=-2,stress=-6}},
{'net town',{'ş^öLPßujCspGÀXdBCOVzJ.'},{stress=-5}},{'net home',{'ÀzEpEY*oùB*HhEL~GúÈÉDJ.'},{stress=-3}},
{'old home',{'ÀIZFKíÉäòX ÒÅ.'},{stress=3}},{'old town',{'Ğ›IX&íiBJBCÌGĞœX&WJ.'},{stress=-5}},
{'prison',{'ÀzEpEÕrpfûıLpü.'},{stress=-9}},{'prison',{'Ğ—BDUPöRISGúOÆKJ.'},{energy=-4,stress=-4}},
}local function fK(a)local e,k=u.S(b.hero),u.city(b.hero)local d={}if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then return{prison=true},e end
d[({'winter','spring','summer','autumn'})[T(b.current()%12/3)+1]]=true
if not k or k.ghost then d.road=true;return d,nil end
d.town=true
if b.modernTown(e)then d.modern=true elseif k.class<=2 and b.year<1985 then d.old=true end
if b.year>=1958 and(d.modern or b.year>=1975)then d.tv=true end
if b.year>=1996 then d.net=true end
d[k.class>=3 and'city'or'small']=true
local Z=b.Jobs and b.Jobs.current
if Z and Z.cid==e and b.weekday()<=5 then d.job=true end
local bU=b.Items
if bU and(bU.lease and(bU.lease.cid==nil or bU.lease.cid==e)or bU.ownedHome[e])then d.home=true elseif not a.tent then d.street=true end
local t=db(e)if t and(t.trust or 0)>=35 then d.friend=true end
if(a.illness or 0)>0 then d.ill=true end
if b.Biz and b.Biz.hasFirmIn and b.Biz.hasFirmIn(e)then d.firm=true end
if b.Politics and b.Politics.mayorCid==e then d.mayor=true end
if a.cash<5 then d.poor=true elseif a.cash>=400 then d.rich=true end
return d,e
end
function P.happen(a,X,fA)
local gk,e=fK(a)local j=fA
if not j then
local bv={}for c,q in ipairs(cO)do
local ar=not(q[3].cash and q[3].cash<0 and a.cash<-q[3].cash)if(a.illness or 0)>=2 and(q[3].energy or 0)<0 then ar=false end
for J in q[1]:gmatch('%a+')do if not gk[J]then ar=false end end
for y,O in ipairs(P.recent)do if O==c then ar=false end end
if ar then
bv[#bv+1]=c
if q[1]~='town'then bv[#bv+1]=c end
end
end
if#bv==0 then return end
j=bv[ab(#bv)]end
local q=cO[j]P.recent[#P.recent+1]=j
if#P.recent>16 then table.remove(P.recent,1)end
local t=db(e)local Z=b.Jobs and b.Jobs.current
local k=u.Cities()[e or 0]local am=H(q[2]):gsub('{(%a)}',{f=t and t.name or'?',c=k and u.title(k)or'?',w=Z and Z.employer or f('Ğ ')})am=am..cX(a,q[3],e)b.log(f('÷'),am)
if X then X.diary=am end
return am
end
local function e9(a,X)if not a.alive then return end
local g=eh(0)if g~=P.mon then
if P.mon==0 then P.rng=((b.seed or 1)*31+(a.birthY or 1900)*7+(a.startCid or 1))%99991+7 end
P.mon=g
if not P.plan and not b.noEvents and ab(2)==1 then
local eb={'fair','building','fair','flood','epidemic'}local h=ab(3)>1 and u.S(b.hero)or dh(g,21)if u.Cities()[h]and not u.Cities()[h].ghost then P.plan={k=eb[ab(#eb)],cid=h,day=(b.elapsed or 0)+12+ab(14)}end
end
end
P.gap=P.gap-1
if P.gap<=0 and ab(4)==1 then P.gap=3;P.happen(a,X)end
end
local function dG(a,X)local bz,bl=P.plan,b.Events
if not bz or not bl or not a.alive or(b.elapsed or 0)<bz.day or bl.pending then return end
P.plan=nil
if b.noEvents or u.Cities()[bz.cid].ghost then return end
for y,E in ipairs(bl.list)do if E.k==bz.k and E.cid==bz.cid then return end end
bl.spawn(bz.k,bz.cid)if bl.pending and X then X.stopReason=bl.title(bl.pending)..'.'end
end
local function fl(...)return(m.F[4018]or m.cold(4018,function()return ck,m,f,P,H,b,u,cX,cY,dZ,cv,ab,df,eg,f_ end))(...)end
function P.fresh()return u.S(b.hero)~=nil and not df(cv())end
P.monthName,P.headline=eg,function(bi)return(cY(bi.a[1]))end
P.DAILY,P.POOLS,P.ADS,P.article,P.current=cO,cU,ck,cY,cv
b.Press=P
local function aF()P.issues,P.view,P.mon,P.plan,P.gap,P.recent={},nil,0,nil,3,{}end
P.fx=cX
m.reg('press',{reset=aF,day_step=e9,week_end=dG,extra=function()return{i=P.issues,m=P.mon,p=P.plan,g=P.gap,r=P.recent,s=P.rng}end,
setExtra=function(i)aF()P.issues,P.mon,P.plan,P.gap,P.recent=i.i or{},i.m or 0,i.p,i.g or 3,i.r or{}P.rng=i.s or P.rng
for j=#P.issues,1,-1 do local bi=P.issues[j];if type(bi)~='table'or not bi.a or not ck[bi.ad or 0]then table.remove(P.issues,j)end end
end,screens={press=fl},})
end
do
local b=m.V
local T,Q,C,ae,V=m.math.fl,m.math.min,m.math.max,m.math.round,m.math.clamp
local f=b.L
local u,aA,K=b.World,b.Know,b.Hero
local r={q={},defs={},ext={},rng=1,done={},vil={},vnext=20,workDay=-1}b.Scene=r
function r.dice(g)r.rng=(r.rng*16807+13)%100019
return 1+T(r.rng/7)%g
end
local ab=r.dice
local function H(v)return v and f(v[1],v[2])or''end
local bW={['Ğ›ĞµĞ²']='Ğ›ÑŒĞ²Ğ°',['ĞŸÑ‘Ñ‚Ñ€']='ĞŸĞµÑ‚Ñ€Ğ°',['ĞŸĞ°Ğ²ĞµĞ»']='ĞŸĞ°Ğ²Ğ»Ğ°',['ĞÑ‚ĞµÑ†']='ĞÑ‚Ñ†Ğ°'}function r.cases(ak,aY)
local g=ak:match('^%S+')or ak
if not b.ru or bW[g]then return bW[g]or g,bW[g]or g end
local d=g:match('^(.*)Ğ°$')if d then
local fF=not(d:match('Ğ³$')or d:match('Ğº$')or d:match('Ñ…$')or d:match('Ğ¶$')or d:match('Ñˆ$')or d:match('Ñ‡$')or d:match('Ñ‰$'))return d..(fF and'Ñ‹'or'Ğ¸'),d..'Ñƒ'
end
d=g:match('^(.*)Ñ$')if d then return d..'Ğ¸',d..'Ñ'end
if aY then return g,g end
d=g:match('^(.*)Ğ¹$')or g:match('^(.*)ÑŒ$')if d then return d..'Ñ',d..'Ñ'end
return g..'Ğ°',g..'Ğ°'end
function r.say(v,p)p=p or{}local k=u.Cities()[p.c or u.S(b.hero)or 0]local fC,eV=r.cases(tostring(p.n or''),p.f)
local function a3(i)i=tostring(i or''):gsub('%%','%%%%');return i end
local d=H(v):gsub('{n}',a3(p.n)):gsub('{g}',a3(fC)):gsub('{v}',a3(eV)):gsub('{c}',k and a3(u.title(k))or'?'):gsub('{m}',a3(p.m)):gsub('{s}',a3(p.s2)):gsub('{%$(%d+)}',function(g)return b.dollars(b.Politics.big(p.c or u.S(b.hero)or 1,tonumber(g)))end)
for y,c in ipairs({'ĞÑ‚ĞµÑ†','ĞœĞ°Ğ¼Ğ°','ĞÑ‚Ñ†Ğ°','ĞœĞ°Ğ¼Ñƒ','ĞœĞ°Ğ¼Ñ‹'})do d=d:gsub('([%a\128-\255,] )'..c..'%f[^%w\128-\255]',function(A)return A..b.lower(c)end)end
d=d:gsub('{([^{}|]*)|([^{}|]*)}',p.f and'%2'or'%1')return(d:gsub('<([^<>|]*)|([^<>|]*)>',b.person and b.person.sex==2 and'%2'or'%1'))
end
local bD,d6,ef,cr,cs,b4={},{},{},nil,nil,nil
function r.add(fb)local gm=b4 or r.defs;for c,M in pairs(fb)do gm[c]=M end end
function r.later(fI,aj,go)d6[aj]=go;for c,B in fI:gmatch('([^%s:]+)(%S*)')do bD[c]=aj;if B~=''then ef[c]=B end end end
function r.mark(c)local B=bD[c]and(ef[c]or'')if not B or B==':?'then return r.defs[c]end
local k={}for g,v in B:gmatch(':(%w+)=?([%d%-]*)')do k[g]=v==''or tonumber(v)end
return k
end
function r.shut()cr,cs=nil,nil end
setmetatable(r.defs,{__index=function(y,c)
local aj=bD[c]if not aj or not m.shelf then return end
if cs~=aj then
cr,cs=nil,nil
if b.tidy then b.tidy(true)end
local ar,dy=m.shelf(T(aj/100))m.reads=(m.reads or 0)+1
if not ar or type(dy)~='table'then b.lost=tostring(dy);return end
local ba=b4
b4={}local d4,F=pcall(dy[aj%100],d6[aj]())if d4 then cr,cs=b4,aj else b.lost=tostring(F)end
b4=ba
if not d4 then return end
end
return cr[c]end})function r.names()local aR={};for c in pairs(r.defs)do aR[#aR+1]=c end;for c in pairs(bD)do aR[#aR+1]=c end;table.sort(aR);return aR end
function r.push(c,p)local M=r.mark(c)if not M or(b.noEvents and not M.must)then return false end
if b.jailed and b.jailed()and not M.jail and not M.must then return false end
for y,F in ipairs(r.q)do if F.k==c then return false end end
r.q[#r.q+1]={k=c,a=p or{}}
b.dirty=true
return true
end
function r.fx(a,Y,p)local D=b.Press and b.Press.fx(a,Y,u.S(b.hero))or''for c,a0 in pairs(r.ext)do
if Y[c]then local d=a0(a,Y[c],p);if d then D=D..' '..d end end
end
return D
end
r.ext.tr=function(y,v,p)for y,h in ipairs(aA.contacts)do
if h.name==p.n then
h.trust=V((h.trust or 14)+v,0,100)return h.name..f(':@VLC')..(v>0 and'+'or'')..v..'.'end
end
end
r.ext.fame=function(y,v)local h=u.S(b.hero);if h and b.Politics then b.Politics.addFame(h,v);return f('Ğ˜Ã]DI')..(v>0 and'+'or'')..v..'.'end end
r.ext.rec=function(a)a.hasRec=true;return f('Ğ•DI^Uèù.')end
function r.options(F)local M=r.defs[F.k]return type(M.o)=='function'and M.o(b.person,F.a)or M.o
end
function r.choose(j)local F,a=r.q[1],b.person
if not F or F.r then return false end
local l=r.options(F)[j]if not l then return false end
local Y=l[2]if type(Y)=='table'and(Y.cash or 0)<0 and a.cash<-Y.cash then
b.err=f('øCQN@UÎ:RÜ')..b.dollars(-Y.cash);return false
end
return m.tx(function()local cH=''if type(Y)=='function'then
local O=Y(a,F.a)if O==false then return false end
cH=type(O)=='string'and O or''elseif Y then cH=r.fx(a,Y,F.a)end
local M=r.defs[F.k]local cG=l[3]and r.say(l[3],F.a)or''if b.Odds then b.Odds.xp(1)end
F.r=cG..(cG~=''and cH~=''and'\n'or'')..cH
if F.r==''then F.r=f('Ğ¢qSJ.')end
if not M.quiet then b.log(r.say(M.t,F.a),r.say(l[1],F.a)..(cG~=''and'. '..cG or'.'))end
return true
end)end
function r.close()m.tx(function()table.remove(r.q,1)end)
if r.q[1]then b.screen='scene';return end
local O=b.Week and b.Week.lastReport
b.screen=O and not O.seen and'week_report'or(u.S(b.hero)and'place'or'map')local a0=r.after;r.after=nil;if a0 then a0()end
end
local function fm()local F=r.q[1]if not F or not r.defs[F.k]then r.q={};b.screen=u.S(b.hero)and'place'or'map';return end
local M=r.defs[F.k]b.header(r.say(M.t,F.a))local cj=F.a.n and F.a.n~=''and not M.thing and type(F.a.n)=='string'and F.a.f~=nil
local cB=cj and F.a.k and b.Family and b.Family.kids[F.a.k]local function d3(ei)b.card(8,68,116,124)if type(cB)=='table'and cB.n==F.a.n then b.Face.draw(13,74,1.06,b.Face.kid(cB),b.Family.kidAge(cB),ei)else b.Face.who(13,74,1.06,{name=F.a.n,cid=F.a.c,fem=F.a.f and true or false},ei)end
end
if F.r then
local n=cj and C(204,b.wrapAt(F.r,136,76,332,27))+24 or b.wrap(F.r,100,444,30)+24
if cj then d3(1)end
b.btn(8,C(n,300),464,70,f('ı'),r.close)if b.Habit then b.Habit.button(F,C(n,300)+84)end
return
end
local n=cj and C(200,b.wrapAt(r.say(M.x,F.a),136,76,332,27))or b.wrap(r.say(M.x,F.a),92,444,29)
if cj then d3()end
if M.more then local B=M.more[(b.year+#F.k)%#M.more+1];n=b.wrap(r.say(B,F.a),n+8,444,27)end
n=n+20
for j,l in ipairs(r.options(F))do
b.btn(8,n,464,66,r.say(l[1],F.a),function()r.choose(j)end)n=n+75
end
end
local cP={{1,1,'newyear',{'ø '}},{3,1,'thaw',{'À '}},{5,1,'labour',{'ıUIÅè'}},
{6,24,'fires',{'øIáH'}},{9,28,'fair',{'Ğ¯ '}},{11,8,'memory',{'ıUIiÇ'}}}r.later('newyear thaw labour fires fair memory',101,function()return f,r,b,ab,T,C end)function r.nextHoliday()local B,M=b.current(),b.day
for y,q in ipairs(cP)do if q[1]>B or(q[1]==B and q[2]>M)then return H(q[4])..', '..string.format('%02d.%02d',q[2],q[1])end end
return H(cP[1][4])..', 01.01'end
local b_={{3,5,{'õÌU&W'},5,26,{cash=4,satiety=10,craft={8,2}},{'Ğ—t X~=qN SÕ^GşPLWoB=N TöÍe.'}},
{4,4,{'÷à ÌBEÄêP~'},6,34,{cash=9,stress=5},{'Ğ‘ÁÆÔ DUGÛ@LJpIBjqBÌöÍzO.'},12},
{3,4,{'Ğ‘LÁVWêqñëäè'},3,12,{cash=2,satiety=12,mood=4},{'÷êWàğFKËQSAuÏFXùCCN.'}},{5,8,{'Ğ '},4,8,'fish'},
{6,7,{'÷'},6,32,{cash=5,rations=1,mood=3,craft={8,2}},{'õDòEHGú+òK DÚ^FXêEßåAEÅ.'}},{6,8,{'Ğ¯~P@Jt Ì'},4,14,{rations=2,mood=5,satiety=10},{'ÀXÏhÌêq&hHGĞœ++IáZPirVorÏ.'}},
{6,9,{'Ğ§oÖåAEç'},5,28,{cash=7,craft={4,2}},{'÷ñİeéJUğhAUIKÇÏ.'},8},{8,10,{'Ğ£jíTğ'},5,28,{cash=3,rations=3},{'ÀQÇôDöŞHGĞ§Ã=PJöfÁéçÜÑŠÃ.'}},
{8,10,{'Ğ“'},3,10,{rations=1,mood=6,stress=-8},{'Ğ¢=FFj=Gú]EzBÄRCòAáZAÎEÌ.'}},{9,11,{'À~DLCÆS&ù'},5,24,{cash=5,satiety=8,craft={9,2}},{'ĞœS&İhY LVVqYÚEzM@yåCV.'}},
{12,2,{'ìYVíBÆ'},5,32,{cash=8,health=-1},{'Ğ“*HOÏFÔAÜOoËGĞ›N^ë&ÍÔÍLId.'},8},
{11,2,{'ıHBAXIEØO'},4,26,{cash=5,trust=2},{'õ T^@jCJÊöôöGøBÇ^@jCÄPXZp.'}},{12,3,{'À~ÁÏhV'},4,14,'fish'},
{11,3,{'Ğ¨ÖAoÖAi'},3,10,{cash=3,craft={2,2}},{'Ğ—Bê^éNSFB~MWiGĞ¥íMNP H×Wßuù.'}},
{12,2,{'Ğ§DÖÎŞ O'},3,18,{cash=3,fame=1},{'şßuù*LØ@eAÁRJEVBs]M.'}},}r.WORK=b_
function r.workNow(B)local D={}
B=B or b.current()local e=b.World.S(b.hero)local fQ=e and b.modernTown(e)for j,J in ipairs(b_)do
if fQ and(J[3][2]=='Cutting river ice'or J[3][2]=='Wood and coal round the yards')then
elseif(J[1]<=J[2]and B>=J[1]and B<=J[2])or(J[1]>J[2]and(B>=J[1]or B<=J[2]))then D[#D+1]=j end
end
return D
end
local eL={'field','load',nil,'seek','field','seek','lathe','load','seek','load','load','load','seek',nil,'field'}function r.playWork(j)local J,a,c=b_[j],b.person,eL[j]if not c or not b.Gigs then return r.doWork(j)end
if r.workDay==b.elapsed or a.energy<J[5]+5 then return r.doWork(j)end
if b.Hands.cur and not b.Hands.cur.stars then b.screen='hands';return false end
if not b.Week.spend(J[4]*60)then return false end
return m.tx(function()r.workDay=b.elapsed
b.Gigs.NAMES.season,b.Gigs.ENDS.season=J[3],function(h,bd,_)r.doWork(_.w,bd);return r.workMsg end
return b.Hands.gig(c,{id='season',w=j,lv=1+j%2,back='season_work'})end)end
function r.doWork(j,bd)local J,a=b_[j],b.person
if not bd and r.workDay==b.elapsed then b.err=f('øBÎ~WÕu]hOY QM.');return false end
if not bd and a.energy<J[5]+5 then b.err=f('øCQNÍ~HDGÛMÌ.');return false end
if not bd and not b.Week.spend(J[4]*60)then return false end
return m.tx(function()r.workDay=b.elapsed
a.energy=C(0,a.energy-J[5])
local Y,am=J[6],J[7]if Y=='fish'then
local g=bd or ab(4)-1
Y={rations=g>0 and g or nil,stress=-10,mood=g>0 and 5 or 2}am=({[0]={'şJEPFHCdGĞ—QEKòE&.'},{'úo ËFÜ OH.'},
{'Ğ¥QMëqÆKÊDQ[.'},{'÷NIÄïAØÁWEDz^FADz*LÃJPdŞM.'}})[g]end
if bd and bd~=1 and Y.cash then local o={};for p,A in pairs(Y)do o[p]=A end;o.cash=C(1,ae(Y.cash*({0.5,1,1.3,1.7})[bd+1]));Y=o end
local d=H(am)..' '..r.fx(a,Y,{})if J[8]and ab(100)<=J[8]then d=d..f(' øCyÓIÕŞf')..r.fx(a,{health=-7},{})end
a.satiety=C(0,a.satiety-J[4]*2)r.workMsg=d
return true
end)end
local dR={{'õ'},{'Ğ›'},{'ú'},{'Ğ—'}}
local function fu()if not u.S(b.hero)then b.screen='map';return end
local bN=b.Week.minutesLeft()b.header(f('÷Õu= OY'),H(dR[b.season]or dR[1])..f('ãWy~Ü')..C(0,T(bN/60))..f(' '))local n=b.wrap(r.workMsg or f('Ğ P@UIçÜ=Ç[ëFwÊNÒæEd.'),78,444,25,6)+12
for y,j in ipairs(r.workNow())do
local J=b_[j]b.card(8,n,464,62,function()r.playWork(j)end)b.bold(18,n+7,H(J[3]),440,20)local ay=type(J[6])=='table'and((J[6].cash and' Â· $'..J[6].cash or'')..(J[6].rations and f(' Â· Á +')..J[6].rations or''))or f(' Â· ')
b.text(18,n+34,J[4]..f('ôãÍ~HDI-')..J[5]..ay..(J[8]and f(' Â· ')or''),440,17)n=n+69
end
b.text(16,n+6,f('Ğ‘Ù*O&f')..r.nextHoliday(),448,18)b.bottom(b.go(b.Gigs and'gigs'or'go_walk'))
end
local cW={{{'Ğ§dÍÕ DSê'},{'{n} OONëDXCCdGû÷WyJGĞ£ÁP*àÊ&FBdRCsuZGĞœÉ ~ï ÃLöü.'},
{{{'ÛÖÃLöPÃ'},{energy=-14,craft={7,4},tr=12},{'şr]AdWîòûüGıEûü ÿÁ@J.'}},{{'şÖYVöã $5'},{cash=-5,tr=9},{'À~BÒNÎEèO.'}}},
{'Ğ˜*àÊ&*zEp:W q+N@^G{n} DMr+A^QqÉ=NFËBKDÖdFy WOÍE].'},
{{{'À^IDNM'},{tr=15,mood=15,stress=-10},{'úPÁFJ ~qOrFAÑwÅğ.'}},{{'øCÈt'},{tr=8,rations=2},{'øÔEP@ñADBj=.'}}}},
{{'Ğ‘ZN@Ej'},{'ûĞ¯RAORC{S|S}éjFâ€”İVjM {n}Gâ€” şöëZN ~o=ùÈNGşh~R~M[ßåFYOÒÁü.'},
{{{'ıyÖ$10ëZN'},{cash=-10,tr=14,mood=6},{'{n}*LÌMÊN@UAÊqON PW&ù.'}},{{'Ğ dîQFTğP ÎE+DN'},{tr=9,stress=-6},{'ÀHVjZAEtYGĞœjCÄEôTAAKt-w u.'}}},
{'{n} {ñï[|ñïd}GìFOËí TÉADO=Ò=GûúÜæFâ€”İVjM {u|=}Gâ€” ĞrVjÖiRCßtü.'},
{{{'õÇIOËËëiÇ'},{tr=12,mood=12,stress=-12},{'Ğ•AZçÖŞF]FT {n} OîÊN.'}},{{'ìpÈOî@İN'},{tr=10,fame=8,cash=6},{'øQòÆehDO&ùF p^.'}}}},
{{'À '},{'{n} TöR+Sö YONÍO*pEAÉKN YNGÀJu*zJ[PifÌBèÜNF^WÌÙ.'},
{{{'÷îÈO'},{tr=8,stress=4},{'{n}@XE{XJ|XJ}GûĞ¯ {J|J}GøEpQ-w=ü.'}},{{'ÀpÈOBLÕßuj'},{cash=-4,energy=-10,tr=12},{'Ğ¢AsäFCQF~Æ=è.'}}},
{'ÀzÁ YNGøCYÍOfY ÎELGúÆNFwYù OZPCpBADZ[ YNMFBLIuB+Nr=^M[.'},
{{{'ÀH~Ö{v}ëD×ùö'},{tr=15,mood=14},{'úAòÅ@ÅBE~=VRÓi.'}},{{'À~ÖqLZBÂ· $3'},{cash=-3,tr=12,stress=-6},{'Ğ¢LIpÈÃI^GĞ­wUNrL.'}}}},
{{'Ğ“'},{'Ğ£èZİHFA{n} îÊN[r DX^GûĞ˜oMGĞ­wPÏGĞ¯qHAËÒæE ïör~ü.'},
{{{'÷ÃI^r DX'},{tr=15,stress=-4},{'À~ DX^ îJÓIEAèCö]GĞ“VjZAEK~FÜEe.'}},{{'ìÃAHËöéË'},{tr=9,mood=8},{'Ğ“H*HJPJ*ET.'}}},
{'øöİHsFTRCEN@[G÷P@ñf{n}F{êå|êO}@EMğGûĞ¢iéárGĞ¯ {äÁ|äà}PÌIeGÀ^ÚMCöPÃü.'},
{{{'Ğ‘Èéá'},{tr=18,fame=14,energy=-25,health=-3},{'ÛSAtLqGĞ“tSFB{n}@CÉ{yLï[|yLïd}.'}},{{'Ğ“NI~qz&Èö'},{tr=13,fame=8,energy=-12},{'ş ÔÅP@^CòÇISVFAt QZE~.'}}}},
{{'şoPô×'},{'Û pòUFB=AXD:PÌIe {c}F^ B^^FAÆT^ ÄCÙùGûø^RCVjMFâ€”*HM {n}Gâ€” Ğ—döü.'},
{{{'ÀHXÈAKäÖØhKN'},{tr=12,mood=8},{'øBKNCÄéXçCAw-wZ.'}},{{'ÀoÃAeßOêã $6'},{cash=-6,tr=14},{'{n}RöNÒöFT .'}}},
{'Ğ“e {c}*OïNßÅö@QFBKîÈÎGÛ =NFAXD QPô×ó'},{{{'Ğ£VjÖÆÄDË'},{tr=14,fame=12,mood=12},{'Ğ›öA=~ZAÆT=WqàJG÷[ÒæE{n}FYWD.'}},{{'Ğ£ÊÈyÿ&'},{tr=18,stress=-6},{'úÆToBLIpMŞPdGøByefûĞ¢^FwNéXQü.'}}}},
{{'Ğ“ÅBÆ'},{'{n}RCOVzÊNWWÓ+^@ÇINGĞœ@ØOAODÁİÅFA&wÉKMFwÁrZGĞ“ÅA&ö.'},
{{{'÷yOIÅAAOSÖKHï'},{tr=10,energy=-10,rations=2,trust=4},{'úBA+EXGøEÙ.'}},{{'ÀpÈspI '},{tr=8,craft={11,2}},{'Ğ“ÅrZAyB+FÃFKCKO.'}}},
{'÷Ó+BÕAÍæ&ùG{n}WYMëÁ]Cê]GûıÇIN  {J|J}FKíu*LÄ*zÁGĞ ÌAÉzÁ?ü'},
{{{'ÀAÍæ&ùPÃ'},{tr=16,mood=10,stress=-6},{'Ğ“VjZAEÅGıÚVjZpIÆÊUó'}},{{'úÃAY {g}Í×ËPU'},{tr=11,energy=-6},{'Ğ‘×íñïdIDFÄhA spfûĞœJü.'}}}},
{{'Ğ‘'},{'{n}*HM*HÃIÄÌËfûúA{s|sà}üGúVPRÚB {Î|Á}RCSGûĞ›]Fâ€”ÒEVjM {n}Gâ€” øCö G÷]ü.'},
{{{'Ğ£ÖELi'},{tr=15,energy=-10,craft={11,1}},{'ÀLØCVEÄEûüGõeCÄEZ]ó'}},{{'ìpÈPLöö Xã $4'},{cash=-4,tr=10},{'Ğ—Bh{n}WMé@PïT.'}}},
{'À~@ñö M spíÅÏAQÏAifû÷ÀĞ÷Ğ˜Ğ‘Ğ Ğ—Ğ Ğ‘Ğ£şõĞ«GÀĞ Ğ˜Ğ¥ĞıĞ˜ øĞ ÀĞ˜Ğ úşG{n}üGĞ¢AAAA~]h.'},
{{{'ÀzAÆH'},{tr=14,satiety=40,mood=14},{'ĞœUöÒçCE=p×EY ÅğfûÀHü.'}},{{'úNÖp^'},{tr=16,mood=10},{'ÀpEMòPhÙùGĞ¢LIi*ÔPó'}}}},
{{'şOÏCAÁÏ'},{'{n} {XU|X=} $20 BTiAAÁİáGûĞ¯ YOöFÃ]CVGĞœÉ@EYü.'},
{{{'ìQÖ$20qsOIX~'},{cash=-20,tr=18},{'şX~BjSB&*iUt:PFBOÁ=.'}},{{'÷NI^FÚBzÔ'},{tr=12,stress=8,health=-4},{'õØÁPdRCpJpFÜAÉHïALÁGıò[ù.'}},{{'ø '},{tr=-8},{'õPÓÌUC {g}*HòdqT.'}}},
{'{n}*z]MßuñGûõÓtI[ùRC{J|J}GĞ—ÌIXqñGĞ˜ ÿÁfÒLI+WNB SGĞœÉVLZATF+DN?ü'},
{{{'õÇIUfÑwÊ]'},{cash=28,tr=10},{'{n} {Á|à}W*W].'}},{{'õLÔIuñ'},{tr=18,mood=12,rec=1},{'ûĞ¢ÚB BdrÅGĞ£éUÒLIÃIü.'}}}},
{{'ÀÁëD×ù'},{'ş@UI*ÇIå*Á*z~MßrÕGĞ¥oŞJqÉñï[G{n}ßjM ÎEALM[fûıOGş ü.'},
{{{'ÀáHÖÍË'},{energy=-14,tr=12,craft={4,3}},{'Ğ‘Ë*ÁröJqÁ ^GõÔAKSZdIT.'}},{{'÷äMFÚEÁ {n}'},{tr=14,stress=-4},{'Ğ˜DjëAAGşuùBRÁríN.'}}},
{'õ*ÇIdVWrÕBÁôSVW*JGĞ *ÁRCJFBszJGĞ—B]h {g}PPMFT@HQ*.'},
{{{'ú {v}'},{tr=16,mood=16,stress=-10},{'ûĞ—=MFÊNüFâ€”WîJ{|}GĞ˜ ËZ{|}ÍZNGõÒ DeïFYËBJ.'}},{{'şÖßXdã $2'},{cash=-2,tr=12,mood=14},{'÷ÑŠSFÉY~ Y =GøBKÕBæCÉYM.'}}}},
{{'ÀÓ+&PJ'},{'{n}ßÚè-w{J|J}P jÃG÷zí ^FHP~MP*Ç&ùGûıBAJùŞCÉüFâ€”PÁ {u|=}.'},
{{{'ÛËÖzËã $14'},{cash=-14,tr=18,mood=6},{'ÀLÄCYWzSGÀY^PÌIj Yå ê=.'}},{{'÷yOIUAEÓ+'},{energy=-14,tr=13,trust=3,fame=4},{'ıòGĞ‘æC@JÒYFwJVJ[ë.'}}},
{'{n}WyON jÃ:WzTFuFZBAçğGøCQN ~]ESVTG{ú|ú=}WYMëd.'},{{{'õÇIçğ'},{tr=15,mood=18,stress=-14,fame=6},{'õJrZ[ëNCrV]hNñGĞ¢×ùòó'}},{{'ÀHèÈZN'},{tr=10,cash=12,fame=4},{'Ğ—JruFDRCQZFÄÅËrSZAÃ].'}}}},
}r.VIL=cW
local function dD(aD)return(b.seed%97+aD.cid*5+aD.slot)%#cW+1 end
r.vilOf=dD
for j,v in ipairs(cW)do
r.defs['v'..j..'a']={t=v[1],x=v[2],o=v[3]}r.defs['v'..j..'b']={t=v[1],x=v[4],o=v[5]}end
r.later('quarrel peace',102,function()return f,r,ab,T end)function r.cold(p)local d=p.key and r.vil[p.key];if d then d.q=b.elapsed or 0 end end
local function gp()local e,ah=u.S(b.hero),b.elapsed or 0
if not e or not b.Social or ah<r.vnext or b.noEvents then return end
local b9=b.Social.townPeople(e)
if#b9==0 then return end
local bw=ab(#b9)for j=1,#b9 do
local aD=b9[(bw+j)%#b9+1]local at=e..':'..aD.slot
local d=r.vil[at]or{s=0}local p={n=aD.name,f=aD.fem,c=e,key=at}local by
if d.q then by=ah-d.q>=21 and'peace'or nil;if by then d.q=nil end
elseif d.s==0 and aD.trust>=30 then by='v'..dD(aD)..'a';d.s=1
elseif d.s==1 and aD.trust>=60 then by='v'..dD(aD)..'b';d.s=2
elseif d.s>=1 and aD.trust>=45 and ab(60)==1 then by='quarrel'end
if by and r.push(by,p)then r.vil[at]=d;r.vnext=ah+14+ab(14);return end
end
end
local function aF()r.q,r.done,r.vil,r.vnext,r.workDay,r.workMsg={},{},{},20,-1,nil
r.rng=1+(b.seed or 1)%99991
end
m.reg('scenes',{reset=aF,day_step=function(a)r.workMsg=nil
if not u.S(b.hero)or(b.EduLaw and b.EduLaw.prisonDays or 0)>0 then return end
local M,B=b.future(1)for y,q in ipairs(cP)do if q[1]==B and q[2]==M then r.push(q[3],{c=u.S(b.hero)})end end
end,week_end=function(a)if a.alive and(b.EduLaw and b.EduLaw.prisonDays or 0)<=0 then gp()end end,extra=function()return{q=r.q,v=r.vil,n=r.vnext,w=r.workDay,r=r.rng}end,
setExtra=function(i)aF()r.q,r.vil,r.vnext,r.workDay,r.rng=i.q or{},i.v or{},i.n or(b.elapsed or 0)+7,i.w or-1,i.r or r.rng
for j=#r.q,1,-1 do local F=r.q[j];if type(F)~='table'or not r.mark(F.k or'')then table.remove(r.q,j)elseif not F.a then F.a={}end end
end,screens={scene=fm,season_work=fu},})
end
do
local b=m.V
local T,Q,C,ae,V,bf=m.math.fl,m.math.min,m.math.max,m.math.round,m.math.clamp,m.math.abs
local f=b.L
local u,K,r=b.World,b.Hero,b.Scene
local ab=r.dice
local function H(v)return f(v[1],v[2])end
local function ah()return b.elapsed or 0 end
local I={}b.Odds=I
local N
local function cq()return{x=0,l=1,k={},f=0,b=nil,p={0,0,0,0,0,0},d={0,0,0,0,0,0},t=-1,bk=0}end
N=cq()function I.get()return N end
local function bG()local a=b.person;if a and a.name then local J=(a.birthY or 0)*400+(a.m or 1)*31+(a.day or 1);if N.w and N.w~=J then N=cq()end;N.w=J end;if not N.b and a and a.stats then N.b={};for c=1,6 do N.b[c]=a.stats[c]or 5 end end;return N.b or{5,5,5,5,5,5}end
function I.s(c)local a=b.person
local g=a and a.stats and a.stats[c]or 5
if not a then return g end
if c~=5 and(a.energy or 50)<20 then g=g-1 end
if c<=3 and((a.illness or 0)>=2 or a.inj)then g=g-2 elseif(a.illness or 0)==1 and c<=2 then g=g-1 end
if c<=2 and(a.satiety or 50)<15 then g=g-1 end
if(c==4 or c==6)and(a.stress or 0)>=80 then g=g-1 end
return V(g,1,10)end
local cT={{'fist',1,5,{'Ğ¢Á '},{'èåPÍWZCÆNñ'}},{'pack',1,6,{'õö'},{'çÜÃAÿÁ 10ßFKÅíÎ'}},
{'glare',1,7,{'Ğ¢Á '},{' ö ÿ: +12'}},{'wind',2,5,{'õeC&'},{']IØOÿNë8Í~HDAæ'}},{'hard',2,6,{'Ğ—'},{'XNCØC'}},
{'nine',2,7,{'ı '},{'eCODÁÍDFOÏ Î'}},{'soft',3,5,{'Ğœ '},{'      : +12'}},
{'pick',3,6,{'ú'},{'Ù&CCKA i^qT×^'}},{'duck',3,7,{'Ğ£Á'},{'uPÍöŞèÁ[ôÿ'}},{'trace',4,5,{'Ğ‘ÕW+V'},{'×rD[éUCÆ10'}},
{'learn',4,6,{'Ğ‘ '},{'tÁBODÔPrjBOBD'}},{'law',4,7,{'Ğ—Qê s='},{'ôÿCOÊNqèÁéU'}},
{'charm',5,5,{'ı '},{' ö ÿ: +10'}},{'trade',5,6,{'Ğ¢jV ZT'},{'BDö ÿÁ@[öôD'}},{'name',5,7,{'Ğ“ '},{'Ã]DIODÁPrjBOBD'}},
{'eye',6,5,{'Ğ“-'},{'KîíßOqÒ'}},{'sense',6,6,{'Ğ¨ÃCDØ'},{'ÆdRèörAØC'}},{'deft',6,7,{'ø'},{'KOYAQÇëNñIæ'}},
}I.PERK=cT
function I.has(aj)return N.k[aj]==true end
function I.level()bG();return N.l,N.x,40+N.l*30,N.f end
function I.xp(g)if not b.person or not b.person.alive then return end
bG();N.x=N.x+C(0,ae(g))while N.l<18 and N.x>=40+N.l*30 do
N.x=N.x-(40+N.l*30);N.l=N.l+1;N.f=N.f+1
local d=f('Ğ£ ')..N.l..f('! ĞœçÜÄÖVCUfûıSüFûĞ Mü.')b.log(f('ú'),d);I.said=d;N.up=1
end
end
function I.canLearn(o)if N.k[o[1]]then return false,f('Ğ£ .')end
if(b.person.stats[o[2]]or 0)<o[3]then return false,f('ø: ')..b.lower(K.statNames()[o[2]])..' '..o[3]..'.'end
if N.f<1 then return false,f('øN VŞUGĞ˜@ÁRVhHU.')end
return true
end
function I.learn(o)local ar,B=I.canLearn(o);if not ar then b.err=B;return false end
return m.tx(function()N.k[o[1]]=true;N.f=N.f-1;N.up=nil;b.log(f('ú'),f('øVCUf')..H(o[4])..'.');return true end)end
local eI={{'÷'},{'ı'},{'Ğ›'},{'Ğ“'},{'ıByÿÃÊ'},{'Ğ—'}}
function I.nick()local a,bj=b.person,1
for c=2,6 do if a.stats[c]>a.stats[bj]then bj=c end end
local aX=b.Street and b.Street.get()or{};local eM=b.Ring and b.Ring.get()or{}if(eM.w or 0)>=8 then return f('Ğ‘ù')elseif(aX.rep or 0)>=50 then return f('Ğ“ ù')elseif(aX.jobs or 0)>=12 then return f('Ğ¢')end
return H(eI[bj])end
local cS={{''},{'Ä]ÙØD'},{''},{''},{''},{''}}local function bt(aw,ga,fL,fG)local g,a5=aw,{}for y,O in ipairs(ga)do
local v,ak=O[1],O[2]if O.k then v,ak=(I.s(O.k)-5)*O.w,cS[O.k]end
v=ae(v);g=g+v
if v~=0 then a5[#a5+1]={v,ak,#a5}end
end
table.sort(a5,function(p,A)if bf(p[1])==bf(A[1])then return p[3]<A[3]end;return bf(p[1])>bf(A[1])end)return ae(V(g,fL or 3,fG or 92)),a5
end
I.calc=bt
function I.why(a5,g)local k={}for c=1,Q(g or 3,#a5)do k[#k+1]=H(a5[c][2])..(a5[c][1]>0 and' +'or' -')..bf(a5[c][1])end
return table.concat(k,', ')end
local function ao(e)return b.Politics and b.Politics.getFame(e)or 0 end
I.fame=ao
function I.fameWord(e)local g=ao(e)return g>=50 and f('d ÌIöÇ')or g>=15 and f('EdİVjÇ e')or g>-15 and f('drAÉ=ö')or g>-50 and f('EdİVjÇ@]')or f('d ÌIÇ[')
end
function I.caught(...)return(m.F[4019]or m.cold(4019,function()return K,I,b,u,bt,ao end))(...)end
function I.talk(e,aw,dB)local a=b.person;local t=ao(e)
return bt(aw,{{k=5,w=5},{k=4,w=1},{t/4,t<0 and{'=WàÊ'}or{'yOWàÊ'}},{I.has('charm')and 10 or 0,{' '}},{(dB or 0)/3,{''}},{b.Items and b.Items.hasItem(4)and 4 or 0,{'ö'}},
{K.trait(a,'scar')and-4 or 0,{''}},{K.trait(a,'record')and-4 or 0,{''}},},3,95)end
function I.scare(e,aw)local a=b.person;local t=ao(e)return bt(aw,{{k=1,w=4},{k=5,w=2},{-t/3,t<0 and{'=WàÊ'}or{'dWMö@yå'}},
{(b.Street and b.Street.get().rep or 0)/3,{'ëÙù'}},{K.craftLevel(a,24)/8,{''}},{K.trait(a,'scar')and 6 or 0,{''}},{I.has('glare')and 12 or 0,{'Á '}},},3,95)end
function I.fight(aw,fS)
local a=b.person
return bt(aw,{{k=1,w=4},{k=3,w=3},{k=2,w=2},{K.craftLevel(a,24)/4,{''}},{a.inj and-15 or 0,{''}},fS},4,94)end
function I.run(aw)return bt(aw,{{k=3,w=4},{k=2,w=4},{b.Maim and(b.Maim.has(b.person,'blind')and-40 or b.Maim.has(b.person,'leg')and-25)or 0,{''}},{K.trait(b.person,'lame')and-20 or 0,{''}}},5,95)end
function I.sneak(aw)return bt(aw,{{k=3,w=5},{k=6,w=3},{I.has('soft')and 12 or 0,{' '}},{K.trait(b.person,'lame')and-8 or 0,{''}}},5,95)end
function I.prey()local a=b.person
return ae(V(100-(I.s(5)-5)*9-(I.s(1)-5)*6-(I.s(6)-5)*4-K.craftLevel(a,24)/3-(b.Street and b.Street.get().rep or 0)/2+(K.age(a)>=60 and 20 or 0),20,190)*(I.has('sense')and 0.6 or 1))
end
function I.hit(g)return ab(100)<=g end
local eB=3
function I.cap(c)local aN=K.age(b.person)local g=Q(10,bG()[c]+eB)if c<=3 then g=g-C(0,T((aN-42)/8))elseif c==6 then g=g-C(0,T((aN-55)/10))end
return C(2,g)end
local function dz(c,as,g)b.log(g>as and f('Ğ ')or f('Ğ“'),K.statNames()[c]..': '..as..' â†’ '..g..'.')end
function I.grow(c,dt)local a=b.person
if not a or not a.stats then return false end
local as=a.stats[c];N.d[c]=ah()if as>=I.cap(c)then N.p[c]=Q(N.p[c],60);return false end
N.p[c]=N.p[c]+C(1,ae(dt))if N.p[c]>=100 then N.p[c]=0;a.stats[c]=as+1;dz(c,as,as+1);return true end
return false
end
function I.sink(c,dt)local a=b.person
local as=a.stats[c]N.p[c]=N.p[c]-dt
if N.p[c]<0 then
if as>2 then N.p[c]=70;a.stats[c]=as-1;dz(c,as,as-1);return true end
N.p[c]=0
end
return false
end
function I.step(c)local a=b.person
local aN=K.age(a)
local g=(12-a.stats[c])*0.9
if c<=3 then g=g*(aN<30 and 1.2 or aN<45 and 1 or aN<60 and 0.65 or 0.4)end
if(a.illness or 0)>0 or a.inj then g=g*0.4 end
return C(1,ae(g))end
local cm={{{'Ğ“  '},{'Ğ“WJdILØGìBuBY^DM Ã&ù.'},16},
{{'Ğ‘ÎPêÅİeè'},{'÷yAò^@EáFJCŞÊU.'},18},{{'Ğ¢&qğ'},{'Ğ¢AíPFNÁhßğ.'},14},
{{'ş&AAsè'},{'Ğ˜*BĞPSrÕGĞ¢LIÄ =NFst.'},8},{{'Ğ¢QJÏhÅê'},{'ÛWòñG÷zïAFwJ yLï[.'},8},
{{'øöÈBùi'},{'÷eéoÔPW+ZABH^GıHPÁ ÑwtW+Z Bi.'},8},}function I.train(c)local a=b.person
if N.t==ah()then b.err=f('øBÎ~ QMfODÔPEó');return false end
if a.inj and c<=3 then b.err=f('÷=JBÄMCO.');return false end
if a.energy<cm[c][3]+10 then b.err=f('øNWZGÛMÌ.');return false end
if a.stats[c]>=I.cap(c)then b.err=f('Ğ­wÊ*+SGıJCæEKLQ.');N.d[c]=ah()end
if not b.Week.spend(60)then return false end
return m.tx(function()N.t=ah();a.energy=a.energy-cm[c][3]local g=I.step(c)if c==4 then N.bk=N.bk+1 end
if c<=2 then a.satiety=C(0,a.satiety-5)end
I.xp(3);I.said=H(cm[c][2])..(I.grow(c,g)and' '..K.statNames()[c]..f(' Á!')or'')
return true
end)end
function I.read(g)N.bk=N.bk+(g or 1)end
function I.knows()local a=b.person
local g=C(I.s(4)*10+(I.has('trade')and 15 or 0),I.s(4)*6+Q(40,N.bk*2),K.craftLevel(a,9)*2+30,K.craftLevel(a,11)*2+30)return g>=70 and C(5,45-ae((g-70)*0.8))or nil
end
function I.guess(g,dx)local F=I.knows()if not F then return nil end
local b8=g*(100+(b.roll(dx or 1,977,2*F+1)-F-1)/2)/100
local O=b8>=400 and 50 or b8>=80 and 10 or b8>=20 and 5 or 1
return C(1,ae(b8*(100-F/2)/100/O)*O),C(2,ae(b8*(100+F/2)/100/O)*O)
end
function I.birthday(a)local aN=a.age or K.age(a);bG()local function ba(c,bw,fx)if aN>=bw and(aN-bw)%fx==0 then
if ah()-(N.d[c]or 0)<60 and ab(2)==1 then b.log(f('Ğ“'),K.statNames()[c]..f('f~ YDZAL+ŞOU.'));return end
if a.stats[c]>2 then local as=a.stats[c];a.stats[c]=as-1;dz(c,as,as-1)end
end
end
ba(1,46,4);ba(2,48,4);ba(3,50,5);ba(6,58,6);ba(4,74,6)end
local function bk(a)if not a.alive or not a.stats then return end
bG()if(a.illness or 0)>=2 then I.sink(1,12);I.sink(2,18)end
for y,F in ipairs(a.ail or{})do if(F.s or 1)>=2 then I.sink(2,6);I.sink(1,4);break end end
if a.satiety<12 then I.sink(1,8)end
for c=1,6 do if a.stats[c]>bG()[c]and ah()-(N.d[c]or 0)>(c<=3 and 70 or 180)then I.sink(c,c<=3 and 5 or 2)end end
end
local eT={{'ÅFèFHFd dö['},{'~HDFÎDØFXC'},{'iğFTÏFêFÌÏh'},
{'CVÇF=NCùUFÁ'},{'i CYîÊöqC=èö'},{'KîA OFUCÙ'}}local function fs(n)local a=b.person
local dj=K.statNames()for c=1,6 do
b.card(8,n,464,70)b.bold(18,n+5,dj[c]..' '..a.stats[c],190,19)b.text(206,n+7,a.stats[c]>=I.cap(c)and f('')or f(' ')..I.cap(c),90,16)b.text(300,n+7,H(cm[c][1]),166,15,true)
b.box(18,n+32,270,12);b.ink(20,n+34,T(266*V(N.p[c],0,100)/100),8)b.text(18,n+48,H(eT[c]),272,14)b.btn(300,n+28,166,39,a.stats[c]>=I.cap(c)and f('À')or'+'..I.step(c)..'%',function()I.train(c)end)n=n+72
end
b.wrap(I.said or f('Ğ P@UF1ôdGĞ¢SEàN Y NFXÕhAX~.'),n+2,444,20,2)
end
local function fk(n)local a,dj=b.person,K.statNames()local p,A=b.pager(610,#cT,6)for c=p,A do
local o=cT[c];local dp=N.k[o[1]]b.card(8,n,464,62,function()I.learn(o)end)if dp then b.box(11,n+3,458,56);b.box(12,n+4,456,54)end
b.bold(20,n+7,(dp and'â— 'or'â—‹ ')..H(o[4]),270,20)
b.text(296,n+9,dp and f('')or dj[o[2]]..' '..a.stats[o[2]]..'/'..o[3],168,16)b.text(20,n+35,H(o[5]),440,16)n=n+66
end
end
local function fe(...)return(m.F[4020]or m.cold(4020,function()return f,I,b,fk,fs,T,Q end))(...)end
m.reg('odds',{reset=function()N=cq();I.said=nil end,week_end=bk,
extra=function()return N end,setExtra=function(i)N=cq();for c,v in pairs(i or{})do N[c]=v end end,deal_cards=function(aJ)aJ[#aJ+1]={f('Ğ MfHUI')..I.level()..(N.f>0 and f('ãRVCU!')or''),function()I.said=nil;b.open('train',N.f>0 and 2 or 1)end}end,
screens={train=fe},})
end
do
local b=m.V
local T,Q,C,ae,V=m.math.fl,m.math.min,m.math.max,m.math.round,m.math.clamp
local f=b.L
local u,ac,aA,K,af,r=b.World,b.Civic,b.Know,b.Hero,b.Items,b.Scene
if not r then return end
local ab,cc=r.dice,r.say
local x={p=nil,kids={},kin={},want=false,due=nil,gap=20,gen=1,sel=1,debt=0}b.Family=x
local eE={{'Ğ˜'},{'ÀÁ'},{'Ğ•'},{'Ğ¯'},{'Ğ›'},{'Ğ¢Ñ„'},{'Ğœ'},{'Ğ“'}}local eA={{'õ'},{'ø'},{'÷Ñ„'},{'ş'},{'Ğ—'},{'Ğ'},{'õ'},{'Ğ›'}}
local function H(v)return f(v[1],v[2])end
local function ah()return b.elapsed or 0 end
function x.kidAge(c)return T((ah()-c.b)/365)end
local function cp(i)return b.year-i.by end
local function gi(ak,aY)local d=ak:match('%S+$')or''if b.ru then
local aw=d:gsub('Ğ°$','')
if aw:match('Ğ¾Ğ²$')or aw:match('ĞµĞ²$')or aw:match('Ñ‘Ğ²$')or aw:match('Ğ¸Ğ½$')then d=aY and aw..'Ğ°'or aw end
local dT=d:match('^(.*)ÑĞºĞ¸Ğ¹$')or d:match('^(.*)ÑĞºĞ°Ñ$')if dT then d=dT..(aY and'ÑĞºĞ°Ñ'or'ÑĞºĞ¸Ğ¹')end
end
return d
end
x.surname=gi
local function b3()local a=b.person;return a.housing~='none'and a.homeCid==u.S(b.hero)and u.S(b.hero)or nil end
function x.together()return x.p and x.p.st>=2 and x.p.cid==u.S(b.hero)end
local function ce()local D={};for y,c in ipairs(x.kids)do if not c.away then D[#D+1]=c end end;return D end
x.atHome=ce
r.ext.love=function(y,v)if x.p then x.p.love=V(x.p.love+v,0,100);return f('Ğ‘ÙáI')..(v>0 and'+'or'')..v..'.'end end
r.ext.bond=function(y,v,p)local c=x.kids[p.k or 0];if c then c.bond=V(c.bond+v,0,100);return c.n..f('fÙáI')..(v>0 and'+'or'')..v..'.'end end
r.ext.kidcraft=function(y,v,p)local c=x.kids[p.k or 0];if c then c.craft=v end end
r.ext.kidedu=function(y,v,p)local c=x.kids[p.k or 0];if c then c.edu=C(c.edu or 1,v)end end
r.ext.away=function(y,y,p)local c=x.kids[p.k or 0];if c then c.away=true end end
function x.canCourt(aD)local a=b.person
return not x.p and aD.trust>=45 and K.age(a)>=18 and math.abs(aD.age-K.age(a))<=20
end
function x.court(...)return(m.F[4021]or m.cold(4021,function()return m,x,K,f,r,b,V,ab,ah,cc end))(...)end
local function ed(f6)local o=x.p
if not o then return end
local g=o.n
x.p,x.due,x.want=nil,nil,false
for y,h in ipairs(aA.contacts)do if h.name==g then h.trust=Q(h.trust or 14,25)end end
b.log(f('÷'),g..': '..f6)
end
local function eX(aY,cM,ak)local M,B=b.day,b.current()local c={n=ak,f=aY,b=ah()-cM*365,by=b.year-cM,m=B,d=Q(M,28),bond=cM>0 and 35 or 60,done=cM,edu=1}x.kids[#x.kids+1]=c
x.due,x.want=nil,false
b.log(f('÷'),f('õWtCLIÃI')..ak..'.')
return#x.kids
end
local function ej(aY,j)return H((aY and eA or eE)[(j-1)%8+1])end
local function da(aY,bw)for j=0,7 do
local g,dC=ej(aY,bw+j),false
for y,c in ipairs(x.kids)do dC=dC or c.n==g end
if not dC then return g end
end
return ej(aY,bw)
end
x.freeName=da
local function gu(...)return(m.F[4022]or m.cold(4022,function()return x,aA,f,r,b,u,V end))(...)end
r.later('love_first:must wedding:must quarrel_money quarrel_time partner_ill partner_offer partner_day leaving:must:quiet expecting:must born:must adopt:must:quiet k1 k3 k5 k7 k9 k11 k13 k15 k18 k_letter k_help kin_ill kin_parcel kin_help kin_dead:must kin_house:must:quiet',103,function()return x,af,f,r,b,eX,V,ab,T,da,ed,C,ah,cc,gu end)function x.cure(g,e2)for y,c in ipairs(x.kin)do if c.n==g then c.sick=ab(100)>e2 and ah()+20+ab(30)or nil end end
end
function x.weekCost()local h=0
for y,c in ipairs(ce())do local p=x.kidAge(c);h=h+(p<7 and 2 or p<16 and 3 or 1)end
return h
end
function x.weekIncome()
local o=x.p
if not o or o.st<2 then return 0 end
local cZ=false
for y,c in ipairs(ce())do if x.kidAge(c)<3 then cZ=true end end
local gs=ac.meanWeeklyWage(u.Cities()[o.cid])or 20
if b.Kin.s.nan then cZ=false end
return cZ and 0 or C(1,ae(gs*0.2))end
local eJ={1,3,5,7,9,11,13,15,18}
local eK={'quarrel_money','quarrel_time','partner_ill','partner_offer','partner_day'}local function bk(a,X)if not a.alive then return end
local o=x.p
local d_,bM=x.weekCost(),x.weekIncome()a.cash=a.cash+bM
local dr=Q(a.cash,d_);a.cash=a.cash-dr
if X then X.family=(X.family or 0)+bM-dr end
if dr<d_ then
for y,c in ipairs(ce())do c.bond=C(0,c.bond-3)end
if o then o.love=C(0,o.love-3)end
a.stress=V((a.stress or 0)+6,0,100)if X then X.note=f('ıNRCQZEÆ+qy.')end
end
if o then
local d8=ah()-(o.seen or 0)local dU=o.cid~=u.S(b.hero)if d8>21 or(dU and d8>10)then o.love=C(0,o.love-(dU and 3 or 2))elseif o.st>=2 and o.love<90 then o.love=o.love+1 end
if o.love<=12 and r.push('leaving',{n=o.n:match('^%S+')or o.n,f=o.f,c=o.cid})then return end
if o.st==2 and o.love>=75 and not o.asked and x.together()and r.push('wedding',{n=o.n:match('^%S+')or o.n,f=o.f})then o.asked=ah();return end
if o.asked and ah()-o.asked>120 then o.asked=nil end
end
if x.due and ah()>=x.due and(not o or x.together())then
x.due=nil
if r.push('born',{f=ab(2)==1,i=ab(8)})then return end
x.due=ah()end
for j,c in ipairs(x.kids)do
local p=x.kidAge(c)for y,an in ipairs(eJ)do
if p>=an and c.done<an and not c.away then
c.done=an
if p<=an+1 and r.push('k'..an,{n=c.n,f=c.f,k=j})then return end
end
end
end
if ah()<x.gap then return end
local aq={}if x.together()then for y,d in ipairs(eK)do aq[#aq+1]={d,{n=o.n:match('^%S+')or o.n,f=o.f}}end end
for j,c in ipairs(x.kids)do
if c.away and x.kidAge(c)>=18 then aq[#aq+1]={(c.bond>=60 and a.cash<40)and'k_help'or'k_letter',{n=c.n,f=c.f,k=j}}end
end
for y,c in ipairs(x.kin)do
if not c.sick then
local ba=cp(c)>=62
aq[#aq+1]={ba and ab(2)==1 and'kin_ill'or ab(2)==1 and'kin_parcel'or'kin_help',{n=c.n,f=c.f,c=a.home}}end
end
if#aq>0 and ab(3)==1 then
local F=aq[ab(#aq)]if F[1]~=x.last and r.push(F[1],F[2])then x.last=F[1];x.gap=ah()+26+ab(24)end
end
end
local function fR(a)local o=x.p
if o and x.want and not x.due and x.together()and o.love>=50 and(o.f and true or false)~=(a.sex==2)then
if C(o.f and cp(o)or 0,a.sex==2 and K.age(a)or 0)<45 and ab(4)==1 then
x.due=ah()+250+ab(25);x.want=false
r.push('expecting',{n=o.n:match('^%S+')or o.n,f=o.f})end
end
for j=#x.kin,1,-1 do
local c=x.kin[j]local p=cp(c)if(c.sick and ah()>=c.sick)or(p>=70 and ab(1000)<=(p-66)*2)then
if not r.push('kin_dead',{n=c.n,f=c.f,c=a.home})then break end
table.remove(x.kin,j)
if#x.kin==0 then
a.noKin=true
r.push('kin_house',{c=a.home})af.syncHousing()end
break
end
end
end
function x.heirs()local D={}for j,c in ipairs(x.kids)do if x.kidAge(c)>=1 then D[#D+1]=j end end
table.sort(D,function(p,A)return x.kids[p].b<x.kids[A].b end)
return D
end
local eQ={{''},{'Á '},{' '}}local function f0(...)return(m.F[4023]or m.cold(4023,function()return m,x,af,f,b,u,V,T,b3,ed,C,ah end))(...)end
local function ff(...)return(m.F[4024]or m.cold(4024,function()return m,x,f,eQ,r,H,b,u,cp,V,ab,T,da,b3,C,Q,ah,f0 end))(...)end
local function aF()x.p,x.kids,x.kin,x.want,x.due,x.gap,x.gen,x.sel,x.last,x.adoptDay,x.mon=nil,{},{},false,nil,20,1,1,nil,nil,nil
end
function x.begin(a)
aF()r.rng=1+(b.seed*7+11)%99991
if a.noKin then return end
local aN=K.age(a)for j,t in ipairs({true,false})do
local p=aN+19+ab(14)if p<78 and not(a.noDad and not t)then x.kin[#x.kin+1]={n=t and f('Ğœ')or f('úù'),f=t,by=b.year-p}end
end
end
m.reg('family',{reset=aF,week_end=bk,day_step=function(a)local B=b.current()if x.mon~=B then if x.mon then fR(a)end;x.mon=B end
end,extra=function()return{p=x.p,k=x.kids,o=x.kin,w=x.want,d=x.due,g=x.gap,n=x.gen,l=x.last,a=x.adoptDay,m=x.mon}end,
setExtra=function(i)aF()x.p,x.kids,x.kin,x.want,x.due=i.p,i.k or{},i.o or{},i.w or false,i.d
x.gap,x.gen,x.last,x.adoptDay,x.mon=i.g or(b.elapsed or 0)+20,i.n or 1,i.l,i.a,i.m
if not i.o and b.person and(b.elapsed or 0)>0 then x.begin(b.person)end
end,deal_cards=function(aJ)local o,g=x.p,#ce()aJ[#aJ+1]={f('÷: ')..(o and o.n..(g>0 and f('FN@^f')..g or'')or g>0 and f('N@^f')..g or#x.kin>0 and f('')or f('Kí&Ú')),b.go('family')}
end,screens={family=ff},})
end
do
local b=m.V
local T,Q,C,ae,V=m.math.fl,m.math.min,m.math.max,m.math.round,m.math.clamp
local f=b.L
local u,K,af,eS,r=b.World,b.Hero,b.Items,b.Store,b.Scene
if not r then return end
local ab=r.dice
local function H(v)return f(v[1],v[2])end
local G={gap=30,mon=nil,workDay=-1,free=300}b.Home=G
local cV={{'stove',{'ú'},24,{'  +5  ,  '}},{'garden',{'úeq'},16,{'é*EêI2*íR+SöPßàVö'}},
{'furn',{'ĞœSI ZùV'},22,{' ù +20%'}},{'power',{'Ğ­zÃØ'},40,{'  :  +2  '},1900},{'pipes',{'õ~ä~qÊ='},46,{' +2  ö,  -1  '},1885},
}G.UP=cV
local cQ,dM,eF=12,6,4
G.MAX_ROOMS=cQ
local dP={{'bed',{'÷'},14,{' :  +4  '}},{'kitchen',{'ş'},20,{' :  +5  '}},
{'living',{'Ğ“'},18,{' :  +2  '}},{'books',{'Ğ‘'},28,{'  +1  ö  ö,  '}},
{'work',{'Ğœ'},48,{'L&hsOYê*EÊt tÌ'}},{'nursery',{'ı'},30,{'   +1  ö'}},{'gym',{'÷'},30,{' +1  ö,  -1  '}},
{'office',{'ş'},36,{' +1  ö,  Ñ   '}},{'rent',{'ş^QBZù'},26,{'Zù*QM TöR+SöFEAK]'}},
{'dorm',{'ş'},34,{'NCğ:@~PrjBOBæF]ÍD'}},{'shop',{'Ğœ'},70,{'UBKéoFæELÄhÑ;PÍæ^İeCQÇÍæ'},true},
{'plant',{'Ğ¦'},95,{'UBK*H~DØFæELÄhÑ; :RDHUC-2'},true},{'bath',{'Ğ‘'},36,{'LÄ -3 TPL;ÒæELÄhÑ'},true,nil,true},
{'garage',{'Ğ“'},55,{'oRCöFtuPØC;ÒæELÄhÑ'},true,1905,true},}G.ROOMS=dP
local bY={}for y,O in ipairs(dP)do bY[O[1]]=O end
function G.roomName(c)return c=='empty'and f('ÀDß^Q')or H(bY[c][2])end
function G.total(q)local g=0;for y,t in ipairs(G.rooms(q))do g=g+#t end;return g end
function G.count(q,aQ)local g=0;for y,t in ipairs(G.rooms(q))do for y,c in ipairs(t)do if c==aQ then g=g+1 end end end;return g end
function G.shape(q)local k={};for c,t in ipairs(G.rooms(q))do k[c]=#t end;return k end
local function ge(...)return(m.F[4025]or m.cold(4025,function()return cQ,dM end))(...)end
function G.rooms(...)return(m.F[4026]or m.cold(4026,function()return b,ge end))(...)end
local bX={rent=0.42,dorm=0.66,shop=0.72,plant=0.8}function G.ownRooms(q)local g=0;for y,t in ipairs(G.rooms(q))do for y,c in ipairs(t)do if not bX[c]then g=g+1 end end end;return g end
function G.roomIncome(...)return(m.F[4027]or m.cold(4027,function()return G,af,bX,C,ae end))(...)end
local function du(q,aV)
local a=b.person
if q.cond<4 then b.err=f('÷=JBtu:Wá&C^B&C4.');return false end
if a.cash<aV then b.err=f('ø  ')..b.dollars(aV-a.cash)..'.';return false end
return true
end
function G.setRoom(...)return(m.F[4028]or m.cold(4028,function()return m,G,f,bX,bY,b,V,du end))(...)end
function G.allLet(q,aQ)local g=0
for y,t in ipairs(G.rooms(q))do for y,c in ipairs(t)do if not bX[c]then g=g+1 end end end
local aV=g*bY[aQ][3]return g,aV,function()
if not du(q,aV)then return false end
return m.tx(function()b.person.cash=b.person.cash-aV
for y,t in ipairs(q.r)do for h,c in ipairs(t)do if not bX[c]then t[h]=aQ end end end
return true
end)end
end
function G.canAdd(q,t)local O=G.rooms(q)if not b.Market.hasYard(q)or G.total(q)>=cQ then return false end
if t==#O+1 then return t<=eF end
return O[t]~=nil and#O[t]<(t==1 and dM or#O[t-1])end
function G.addCost(e,t)return C(16,ae((af.homePrice(u.Cities()[e])or 300)*(t>1 and 0.19 or 0.22)))end
function G.addRoom(q,e,t)local aV=G.addCost(e,t)
if not G.canAdd(q,t)or not du(q,aV)then return false end
return m.tx(function()b.person.cash=b.person.cash-aV
local O=G.rooms(q)O[t]=O[t]or{}O[t][#O[t]+1]='empty'q.f=(q.f or 1)+0.18
q.upkeep=(q.upkeep or 4)+1
b.log(f('ı'),(t>1 and f('øVß^QB=ñFÎE')or f('ÀzDHíYVF^Q '))..G.total(q)..'.')
if b.Town then b.Town.touch()end
return true
end)end
function G.upName(S,e)if S[1]=='stove'then return b.modernTown(e)and f('Ğ‘QAYU')or f('ø ')end
if S[1]=='garden'and b.modernTown(e)then return f('÷  ù')end
if S[1]=='power'and b.year>=1945 then return f('øV*H~T')end
return H(S[2])end
function G.target()local e=u.S(b.hero)if not e then return nil end
for y,q in ipairs(af.props(e))do if q==b.estate then return q,e end end
return G.here()
end
function G.here()local a,e=b.person,u.S(b.hero)local q=e and af.ownedHome[e]if q and not q.tenant and a.housing=='own'then return q,e end
end
function G.has(q,c)return q~=nil and G.count(q,c)>0 end
local function aC(q,c)return q and(q.up and q.up[c]or bY[c]and G.count(q,c)>0)end
local function et(a)local bj,b5=4,0
for h,v in pairs(a.crafts or{})do if v>b5 then bj,b5=h,v end end
return bj,b5
end
function G.buildKey(c)for j,S in ipairs(cV)do if S[1]==c then return G.build(j)end end end
function G.build(...)return(m.F[4029]or m.cold(4029,function()return m,G,f,cV,b,V,aC end))(...)end
function G.evening(...)return(m.F[4030]or m.cold(4030,function()return m,K,G,f,b,ab,T,aC,et end))(...)end
r.ext.cond=function(y,v)local q=G.here();if q then q.cond=V(q.cond+v,1,10);return f('ı ')..(v>0 and'+'or'')..v..'.'end end
r.later('leak mice wall lodger orchard guests',104,function()return f,r,b,ab end)local function bk(a,X)for y,F in ipairs(af.allProps())do
local e,q=F[1],F[2]local k=u.Cities()[e]if not q.tenant and q.cond>=3 then
local g=G.roomIncome(q,k)if g>0 then
a.cash=a.cash+g;q.wear=(q.wear or 0)+1
if X then X.earned=X.earned+g end
end
end
if aC(q,'garden')and b.current()>=5 and b.current()<=10 and e==u.S(b.hero)then
local aX=eS.swapActiveTown(e)if(aX.locker[1]or 0)<12 then aX.locker[1]=(aX.locker[1]or 0)+2;aX.dirty=true end
end
end
local q=G.here()if q then
local eq=G.count(q,'books')
if eq>0 then local h,b5=et(a);if b5>0 then K.gainCraft(a,h,Q(2,eq))end end
if aC(q,'gym')then K.heal(a,1)end
if aC(q,'office')then K.gainCraft(a,16,1)end
if aC(q,'stove')and(b.current()>=11 or b.current()<=3)then K.heal(a,1)end
if aC(q,'pipes')then K.heal(a,2)end
if aC(q,'nursery')and b.Family then for y,c in ipairs(b.Family.atHome())do c.bond=Q(100,c.bond+1)end end
end
if(b.elapsed or 0)<G.gap then return end
local aq={}if q then
aq={'mice','wall'}if q.cond<=7 then aq[#aq+1]='leak';aq[#aq+1]='leak'end
if aC(q,'rent')then aq[#aq+1]='lodger'end
if aC(q,'garden')and(b.current()==9 or b.current()==8)then aq[#aq+1]='orchard';aq[#aq+1]='orchard'end
end
if a.cash>=600 and u.S(b.hero)then aq[#aq+1]='guests'end
if#aq>0 and ab(3)==1 then
local c=aq[ab(#aq)]
if c~=G.last and r.push(c,{})then G.last=c;G.gap=(b.elapsed or 0)+35+ab(30)end
end
end
function G.monthTax(a)local c7=-1
c7=c7+#af.allProps()return C(0,ae((a.cash-G.free)*0.015))+C(0,c7)*4
end
local function bJ(a,X)
local q=G.here()if q then
if aC(q,'stove')and(b.current()>=11 or b.current()<=3)then a.energy=Q(100,a.energy+5)end
if aC(q,'bed')then a.energy=Q(100,a.energy+4)end
if aC(q,'kitchen')then a.satiety=Q(100,a.satiety+5)end
if aC(q,'living')then a.mood=Q(100,(a.mood or 60)+2)end
if aC(q,'gym')then a.stress=C(0,(a.stress or 0)-1)end
if aC(q,'plant')then a.mood=C(0,(a.mood or 60)-2)end
if aC(q,'power')then a.mood=Q(100,(a.mood or 60)+2)end
if aC(q,'pipes')then a.stress=C(0,(a.stress or 0)-1)end
if aC(q,'bath')then a.stress=C(0,(a.stress or 0)-3)end
end
local B=b.current()if G.mon~=B then
if G.mon then
local cf=Q(a.cash,G.monthTax(a))if cf>0 then a.cash=a.cash-cf;if X then X.tax=(X.tax or 0)+cf end end
end
G.mon=B
end
end
local function fi()local q,e=G.target()if not q then b.screen=u.S(b.hero)and'housing'or'map';return end
b.House.screen(q,e)end
local function aF()G.gap,G.mon,G.workDay,G.last=30,nil,-1,nil end
m.reg('home',{reset=aF,day_step=bJ,week_end=bk,extra=function()local bB={}for e,q in pairs(af.ownedHome)do if q.up then bB[e]=q.up end end
return{u=bB,g=G.gap,m=G.mon,w=G.workDay,l=G.last}end,setExtra=function(i)aF()for e,bB in pairs(i.u or{})do if af.ownedHome[e]then af.ownedHome[e].up=bB end end
G.gap,G.mon,G.workDay,G.last=i.g or(b.elapsed or 0)+30,i.m,i.w or-1,i.l
end,screens={home_up=fi},})
end
do
local b=m.V
local T,Q,C,ae,V=m.math.fl,m.math.min,m.math.max,m.math.round,m.math.clamp
local f,aB=b.L,b.roll
local u,ac,aA,K,af=b.World,b.Civic,b.Know,b.Hero,b.Items
local function H(v)return f(v[1],v[2])end
local a6,dQ=6,6
local aT=a6*dQ
local w={own={},fix={},cid=nil,d=1,sel=nil,mode=nil}b.Town=w
local bg={}local function ah()return b.elapsed or 0 end
local function bS()bg={};b.dirty=true end
w.touch=bS
local cl={[1]={'Ğ¨'},[2]={'õĞ£Ğ—'},[3]={'Ğ‘ù'},[4]={'Àù'},[5]={'Ğ'},[6]={'õ'},
[7]={'ı'},[8]={'Ğ¢'},[9]={'À'},[10]={'À'},[11]={'À'},[12]={'Ğœ'},[13]={'Ğ—'},[14]={'ĞÑ'},[15]={'÷ù'},[16]={'õ'},[17]={'ú'},[18]={'÷'},
[19]={'Ğœ'},[20]={'ş'},[21]={'Ğ '},[22]={'Ğ '},[23]={'Àö'},hall={'Ğ '},bank={'Ğ‘'},flat={'ş'},bc={'úÑ„'},sq={'÷'},club={'ş'},park={'À'},church={'÷'},
}local cR={{'park',{'À'},-4,5,{' +1'}},{1,{'Ğ¨'},-6,7,{'XBİe'}},{3,{'Ğ‘ù'},-8,7,{'ù +1'}},{4,{'Ğ£DêrÙù'},-6,4,{' +1'}},
{11,{'Àç=ôD'},-5,5,{' +1'}},{'social',{'÷ùJ]CZÁ'},-6,0,{'OÍ+Ï'}},{'homes',{'Ğ– '},24,5,{'VCÊå'}},{21,{'Ğ '},18,4,{'jVrßå'}},
{16,{'õ'},-6,5,{' +1'}},{17,{'ú'},-6,4,{' +1'}},{18,{'÷'},-3,0,{' +1'}},{15,{'Ğ­ù'},-8,5,{'NqD×ğ'},1885},
{22,{'Ğ '},-5,6,{'ù +1'}},{23,{'Àö'},-4,5,{'sYBEà'}},{10,{'À'},-3,3,{'KBİe'}},{12,{'Ğœ'},-4,4,{'ÃIËB~M'}},
{2,{'Ğ£&ñMN'},-10,8,{'ØPPİe'}},{'flat',{'Ğœ]êÊÏ@^'},30,6,{'VCÊå'}},{'bc',{'Ğ‘-ù'},40,2,{'ujq'},1925},
{13,{'Ğ—'},34,1,{'OYBA'}},{'sq',{'÷'},-2,3,{'TAAe'}},{9,{'À'},-1,2,{'XACÔ'}},}w.MUN=cR
local bn={}
for y,B in ipairs(cR)do bn[tostring(B[1])]=B end
w.MKEY=bn
function w.effect(e,B)local g=b.Politics.big(e,B[3])return H(B[5])..' Â· '..(g>0 and'+'or'')..b.Purse.short(g)..f('/')end
local bV={free={'À'},wood={'Ğ ÿ'},field={'ú'},ruin={'Ğ '},bld={'Ğ—'},house={'Ğ– '}}
function w.districts(k)return k.ghost and 1 or V(k.class or 1,1,4)end
w.LAND=bV
local function bc(e)local O=w.own[e];if not O then O={};w.own[e]=O end;return O end
local function el(j)local D,av={},j-1
local aw,h,O=T(av/aT)*aT,av%aT%a6,T(av%aT/a6)
for d2=-1,1 do for bu=-1,1 do
local p,A=h+bu,O+d2
if(bu~=0 or d2~=0)and p>=0 and p<a6 and A>=0 and A<dQ then D[#D+1]=aw+A*a6+p+1 end
end end
return D
end
function w.plan(e)local h=bg[e]local cb=b.Past and T(b.Past.ruinLevel(e)/10)*10 or 0
if h and h.y==b.year and h.z==cb then return h end
local k=u.Cities()[e]local g=w.districts(k)*aT
h={y=b.year,n=g,z=cb,shown={},at={}}bg[e]=h
local aK=bc(e)local dd=b.Works and b.Works.gone[e]or{}local function bP(l,c9,at)local bx=c9 and aT or g
local d=aB(e*131+at,811,bx)
for Z=0,bx-1 do
local j=(d+Z*7-1)%bx+1
if bx%7==0 then j=(d+Z-1)%bx+1 end
if not h[j]and not aK[j]then h[j]=l;if l.k then h.at[l.k..':'..l.u]=j end;return j end
end
end
if not k.ghost then
bP({t='hall'},true,1);if not dd['church:1']then bP({t='church'},true,2)end
if k.class>=2 then bP({t='bank'},true,3);if not dd['park:1']then bP({t='park'},true,4)end;bP({t='club'},true,5)end
end
local e1=T(g*(k.class==1 and 0.42 or 0.5))local ds=0
local bN={}for c=1,23 do local _=k.services and k.services[c]or k.business and k.business[c];if _ then bN[c]=_.open-(b.Works and not ac.private(c)and select(2,b.Works.gains(e,c))or 0)end end
for S=1,24 do
for c=1,23 do
local _=k.services and k.services[c]or k.business and k.business[c]local bx=c==19 and 24 or c==20 and 12 or 5
if _ and not _.built and S<=_.count and S<=bx and(S==1 or ds<e1)then
local aW=false
local aX=dd[c..':'..S]local em=not aX and bN[c]>0
if em then bN[c]=bN[c]-1 end
for y,t in ipairs(b.Biz and b.Biz.firms or{})do if t.cid==e and t.acqK==c and t.acqU==S then aW=true end end
if not aW and(S==1 and c<=12 or aB(e*17+c*100+S,816,100)>cb*0.7)then
h.shown[c]=(h.shown[c]or 0)+1
if aX~='x'then bP({t='obj',k=c,u=S,open=em},S==1 and c~=13,c*100+S)end
ds=ds+1
end
end
end
end
local f3=k.d and k.d.poor and k.d.pop and k.d.poor/C(1,k.d.pop)or 0.3
local bB={};for M=1,g/aT do bB[M]=b.Ward and b.Ward.shift(e,M)or 0 end
for j=1,g do
if not h[j]then
local o=aB(e*977+j,812,100)local q=k.class==1 and 46 or 62
if k.ghost then h[j]={t=o<50 and'ruin'or'wood'}
elseif cb>0 and aB(e*29+j,817,100)<=cb*0.8 then h[j]={t='ruin'}elseif o<=q then h[j]={t='house',c=V(10-aB(e*13+j,813,6)-ae(f3*4)+aB(e+j*3,814,3)+bB[T((j-1)/aT)+1],1,10)}elseif o<=q+12 then h[j]={t='wood'}elseif o<=q+24 then h[j]={t='free'}
elseif o<=q+34 then h[j]={t='field'}else h[j]={t='ruin'}end
end
end
for j,l in pairs(aK)do if j<=g then h[j]=l.k=='alt'and{t=l.tt,c=l.cc}or{t='own',o=l}end end
return h
end
local function gf(e,t)if(t.acqK or 0)<=0 then return nil end
local aK,c,an=bc(e),t.acqK,nil
for j,l in pairs(aK)do if l.f==t.id then if l.k~='firm'then return nil end;an=j end end
local as=an and aK[an]if an then aK[an]=nil end
t.acqK=0;bg[e]=nil
local bb=w.plan(e)t.acqK=c;if an then aK[an]=as end
bg[e]=nil
for j=1,bb.n do local l=bb[j];if l.t=='obj'and l.k==c and l.u==t.acqU then return j,an end end
end
function w.settle(...)return(m.F[4031]or m.cold(4031,function()return af,w,b,u,el,bc,aB,gf,bS end))(...)end
function w.rank(e,c,S)local g=S
for at,v in pairs(b.Works and b.Works.gone[e]or{})do local p,A=at:match('^(%d+):(%d+)$');if v and tonumber(p)==c and tonumber(A)<S then g=g-1 end end
return g
end
function w.grade(e,c,S)local k=u.Cities()[e]
local bR=b.Works and b.Works.gone[e]and b.Works.gone[e][c..':'..S]if bR then return C(1,7-aB(e*7+c*31+S,821,3)-T((ah()-(tonumber(bR)or 0))/130)),b.year end
local aK=S
if not ac.private(c)then S=w.rank(e,c,S)end
local y,_,bH=ac.condition(k,c,S)
_=_ or 5
if not bH and not ac.private(c)and not k.ghost then
_=_-aB(e*7+c*31+S,821,4)+1
if b.Mayor then for y,ee in ipairs(b.Mayor.LINES)do for y,o in ipairs(ee[4]or{})do if o==c then _=_-T(C(0,100-b.Mayor.level(e,ee[1]))/40)end end end end
local j=b.Ward and w.plan(e).at[c..':'..aK]
if j then _=_+ae(b.Ward.shift(e,b.Ward.of(j))*0.7)end
_=V(_,1,10)end
local bJ=w.fix[e]and w.fix[e][c..':'..S]if bJ and not bH then _=Q(10,_+C(0,4-T((ah()-bJ)/180)))end
return _,bH
end
local function dH(_)return _>=9 and f('')or _>=7 and f('')or _>=5 and f('')or _>=3 and f('')or f('')
end
w.word=dH
local function b7(e)return b.Politics and b.Politics.mayorCid==e end
function w.fixCost(e,c,_)return b.Politics.big(e,8+(10-_)*b.Works.wage(e)*((c==2 or c==3 or c>=14)and 0.8 or 0.5))end
function w.repair(...)return(m.F[4032]or m.cold(4032,function()return m,ac,f,w,b,b7,ah,bS end))(...)end
function w.revenue(e)local g=0
for y,l in pairs(w.own[e]or{})do if l.k=='m'and not l.w then g=g+b.Politics.big(e,bn[l.s][3])end end
return g
end
function w.store(t)for y,l in pairs(w.own[t.cid]or{})do if l.k=='store'and l.f==t.id and not l.w then return true end end
return false
end
local function dI(e)return af.homePrice(u.Cities()[e])or 400 end
function w.far(e,j)if j>aT then return nil end
local h=w.plan(e)if not h.hall then for Z=1,aT do if h[Z]and h[Z].t=='hall'then h.hall=Z;break end end;h.hall=h.hall or 15 end
local p,A=j-1,h.hall-1
return C(math.abs(p%a6-A%a6),math.abs(T(p/a6)-T(A/a6)))end
local eH,eP={60,28,12,4,1.8},{0.7,1,1.7,3,4.5,7}function w.near(e,j)local g=w.far(e,j);return g and eH[V(g,1,5)]or 1 end
function w.land(e,j)return dI(e)*0.045*b.Ward.land(e,j)*w.near(e,j)*(eP[u.Cities()[e].class or 1]or 1)end
function w.address(e,j)return 1+(({[60]=0.6,[28]=0.4,[12]=0.2,[4]=0.1})[w.near(e,j)]or 0)end
function w.landPrice(e,j)local l=w.plan(e)[j]local d=({free=1,field=1.3,wood=1.1,ruin=0.8,house=1})[l.t]return d and C(8,ae(w.land(e,j)*d+(l.t=='house'and dI(e)*b.Ward.land(e,j)*(0.12+0.04*(l.c or 5))or 0)))
end
local cA
function w.firmNear(e,j)local aK=w.own[e]or{}for y,Z in ipairs(el(j))do
local l=aK[Z]if l and l.f and(l.k=='firm'or l.k=='shop'or l.k=='store')then
for g,t in ipairs(b.Biz.firms)do if t.id==l.f and not b.Biz.retail(t)and not t.illegal and t.cond>0 then return t,g end end
end
end
end
cA=w.firmNear
function w.buyLand(...)return(m.F[4033]or m.cold(4033,function()return m,f,w,b,u,bc,bS end))(...)end
local function dc(d9,a9)return b.Works.start(d9,a9 or b.Works.offers(d9)[2])end
function w.clearLand(e,j,a9)local l=bc(e)[j]if not l or l.w or l.k=='lot'and not l.b or not({lot=1,rent=1,home=1,store=1,shop=1,block=1})[l.k]then return false end
return dc(b.Works.plan(e,j,'raze',nil,'me'),a9)
end
function w.buildCost(e,aH,t)if aH=='shop'then return b.Biz.upgradeCost(t)elseif aH=='store'then return 220*(t and b.Biz.size(t)or 1)elseif aH:sub(1,2)=='g:'then return b.Block.price(e,aH)elseif aH=='home'then return ae(dI(e)*0.75)else return b.Block.price(e,'rent')end
end
function w.shopsPlanned(t)local g=0
for y,l in pairs(w.own[t.cid]or{})do if l.k=='shop'and l.f==t.id and l.w then g=g+1 end end
return g
end
function w.canBuild(e,j,aH)local l=bc(e)[j]if not l or l.k~='lot'then return false end
if l.b then return false,f('÷=JBODMCDê.')end
local t=(aH=='shop'or aH=='store')and cA(e,j)if(aH=='shop'or aH=='store')and not t then return false,f('Ğ ^RNPÎEs~.')end
if aH=='shop'and b.Plant.total(t)+w.shopsPlanned(t)+(t.b and 1 or 0)>=b.Plant.limit(t)then return false,f('Ğ‘æCKÿUhs~RCKN.')end
return true
end
function w.build(e,j,aH,a9)local ar,B=w.canBuild(e,j,aH)if not ar then return false,B end
return dc(b.Works.plan(e,j,'build',aH,'me'),a9)end
function w.sellLot(e,j)local l=bc(e)[j]if not l or l.w or l.add or(l.k~='lot'and l.k~='rent'and l.k~='block')then return false end
return m.tx(function()local d5=b.Block.value(e,j)b.person.cash=b.person.cash+d5
bc(e)[j]=(l.k=='rent'or l.k=='block')and nil or(not l.b and{k='clear'}or nil)bS()b.err=f('ÀH×EB')..b.dollars(d5)..'.'return true
end)end
function w.askSell(e,j)
local l=bc(e)[j];local g=b.Block.value(e,j)b.confirm(l.k=='lot'and f('ÀHÈDê?')or f('ÀHÈè&?'),f('ÛrMC')..b.dollars(g)..(l.g and f('GõçUE')..b.dollars(l.c or 0)..f('Fsw')..(l.oc or 70)..f('%Fá&C')..(l.q or 8)..'/10'or'')..'.',
function()b.screen='town';local ar=w.sellLot(e,j);if not ar then b.err=b.err or f('÷ .')end end,f('À'))end
function w.canCity(e,j)local l=w.plan(e)[j]if not b7(e)or not(bV[l.t]or l.t=='own'and l.o.k=='clear')then return false end
if l.t=='house'and(l.c or 5)>2 then return false,f('Ğ—ÌIğ@^G÷=JBÎE=EÃ.')end
return true
end
function w.cityBuild(e,j,at,a9)local ar,B=w.canCity(e,j)if not ar or not bn[at]then return false,B end
return dc(b.Works.plan(e,j,'build',at,'city'),a9)end
function w.site(e)w.settle(e)local bb=w.plan(e)for y,dE in ipairs({'clear','free','ruin','field','wood','house'})do
for j=1,bb.n do
local l=bb[j]if l.t==dE and(dE~='house'or(l.c or 5)<=2)or dE=='clear'and l.t=='own'and l.o.k=='clear'then return j end
end
end
end
function w.autoBuild(e,at,a9)local j=w.site(e)if not j then return false,f('÷y~]htAİeCÉáJÓ.')end
return w.cityBuild(e,j,at,a9)end
function w.menu(e,n,f1,an)
local aU={}for y,B in ipairs(cR)do if not B[6]or b.year>=B[6]then aU[#aU+1]=B end end
local p,A=b.pager(an,#aU,f1)return aU,p,A
end
function w.ownName(l)if l.k=='m'then return l.mn and b.Alive.monument(l.mn)or H(bn[l.s][2])end
if l.k=='block'or l.k:sub(1,2)=='g:'then return b.Block.name(l)end
local aZ={floor={'øDHíÑ'},firm={'õ '},shop={'õ ù'},store={'÷ '},home={'õ '},rent={'ı~Ï@^'},lot={'õ '},clear={'À'},raze={'÷'}}
return H(aZ[l.k]or aZ.clear)end
local function bk(a,X)local bF={}for e,aK in pairs(w.own)do
local k=u.Cities()[e]for j,l in pairs(aK)do
if l.w then
if b.Works.tick(e,l,X)then
l.w,l.mw,l.ct,l.cw,l.st=nil,nil,nil,nil,nil;bg={}local ak=w.ownName(l)
if l.k=='raze'then bF[#bF+1]=function()b.Works.cleared(e,j,l)end
elseif l.k=='shop'then
for y,t in ipairs(b.Biz.firms)do
if t.id==l.f then
local f5=b.Biz.nextWorkshopProduct(t)b.Plant.rooms(t);t.ext=(t.ext or 0)+1;b.Plant.grow(t);t.cond=Q(10,(t.cond or 8)+1)
ak=f('ù â„–')..t.level..(t.level<=3 and' ('..f5..')'or'')..f('. ø ')t.lastEvent=f('ú ')..ak..'.'end
end
elseif l.k:sub(1,2)=='g:'or l.k=='rent'then b.Block.made(l)elseif l.k=='home'then
local ep=ae((ac.monthlyRoomRent(k)or 40)*w.address(e,j))af.addProp(e,{cond=10,upkeep=C(4,ae(ep*0.18)),tenant=false,rentRate=ep,tp=4,f=1})elseif l.k=='m'then
if l.mv then bF[#bF+1]=function()b.Works.moved(e,l)end
elseif l.s=='social'then local p,A=b.Works.social(e,j);b.Politics.changeApproval(e,p-A);ak=ak..f('. Ğ‘ +')..p..f('%FáÇSÏC-')..A..'%'
elseif not l.ci then b.Politics.changeApproval(e,bn[l.s][4])end
local d=tonumber(l.s)if d==1 and k.services and not k.services[1]then ak=ak..f('GúHN[WRVÚE~')end
ac.refresh()end
if not l.ci or e==u.S(b.hero)then b.log(f('÷'),f('Ğ“: ')..ak..'.')end
if X and not l.ci and not X.stopReason then X.stopReason=f('÷HísuUf')..ak..'.'end
end
elseif l.k=='rent'and not l.g and k and not k.ghost then b.Block.grid(e,j)end
end
end
for y,a0 in ipairs(bF)do a0()end
if#bF>0 then bS();ac.refresh()end
end
w.week=bk
local function fJ(...)return(m.F[4034]or m.cold(4034,function()return cl,f,aT,H,b,u end))(...)end
local function c2(e,j,aO)
local k,l=u.Cities()[e],w.plan(e)[j]local a,b6=b.person,b7(e)local aE={}local function W(dg,a0)if#aE<4 then aE[#aE+1]={dg,a0}end end
local function ci(a0)return function()local ar,B=a0();if B or not ar then b.err=b.err or not ar and(B or f('÷ .'))or nil end end end
local function ca(fP,c0,Y)return function()if a.cash<c0 then b.err=f('ø ')..b.dollars(c0)..'.';return end
if not b.Week.spend(fP)then return end
m.tx(function()a.cash=a.cash-c0;b.err=Y()end)end
end
local function U(g,B)a.stress=C(0,(a.stress or 0)-g);a.mood=Q(100,(a.mood or 60)+B)end
local function dY()if b6 then W(f('ÀáHÖYİeè'),function()w.mode='city';b.page=1 end)end
end
local function cD()if b6 then W(f('Ğ  '),b.go('orders'))end end
local function cd(o)W(o.town and f('şéÑÅ EKË')or f('ş '),function()b.Owner.go(e,j)end)end
local function cg(p,at)return function()b.Works.tender(b.Works.plan(e,j,p,at,'me'))end end
local function b0(p,at)return' Â· '..f(' ')..b.dollars(b.Works.usual(e,b.Works.plan(e,j,p,at,'me')))end
if l.t=='obj'then
local _,bH=w.grade(e,l.k,l.u)
local ak=l.k==19 and select(2,ac.shopProfile(k,l.u))or l.k>=15 and l.k<=18 and ac.utility(k,l.k)or l.k==13 and(ac.placeName(13):gsub('Ñ‹$','')..': '..(k.items[l.u]and u.product(k,l.u)or''))or ac.placeName(l.k)local am=f('ÀáHUE ')..ac.yearBuilt(k,l.k,l.u)..f('Fá&C')..dH(_)..', '.._..'/10. '
if not l.open then am=am..f('Ğ—.')else
local fE=k.services and k.services[l.k]or k.business and k.business[l.k]local g=ac.staff(fE,ac.private(l.k)and l.u or w.rank(e,l.k,l.u))if(g or 0)>0 then am=am..f('Ğ ö ')..g..f(' . ')end
if ac.private(l.k)then local d,cf=ac.company(k,l.k,l.u);am=am..f('ú ')..b.dollars(ae(d))..f('Pİ~FJÚ ')..b.dollars(ae(cf))..'.'end
end
if aO and l.open then
local c=l.k
if c==1 or c==2 then W(f('Ğ£'),function()b.open('edu_law',1)end)
elseif c==3 or c==22 then W(f('ş '),b.go('clinic'))elseif c==5 or c==6 or c==14 then W(f('Ğ‘'),function()b.open('transit',1)end)elseif c==19 or c==21 then W(f('õ'),b.go('shop'))elseif c==13 then W(f('Ğ  '),function()b.open('jobs',1)end)
elseif c==20 then W(f('õ'),function()b.open('jobs',2)end)elseif c==9 then W(f('úYNIÂ· 30éo'),ca(30,0,function()U(5,5);return f('ÀáÙFäAÙËGøLÄ -5.')end))
elseif c==12 then W(f('ìAÂ· 1ôF$1'),ca(60,1,function()U(8,8);if a.museumDay~=ah()then a.museumDay=ah();K.gainCraft(a,13,1)end;return f('Ğ¢ . ø -8,  +1.')end))end
end
local o=b.Owner.of(e,j)if o then am=am..(o.town and f(' Ğ—è&CeèFVjÖéÑH.')or f(' Ğ¥: ')..o.name..(b.Owner.sells(o)and f('FäèÁ.')or'.'));if aO then cd(o)end end
if b.Works.can(e,j)then cD()end
return ak,am,aE
elseif l.t=='own'then
local o=l.o
local ak=w.ownName(o)if o.w then
local aW=o.py~='c'if o.st then
if aW or b6 then W(f('ø×ÇIÅ'),function()b.Works.tender(b.Works.plan(e,j,'go',nil,aW and'me'or'city'))end)end
return ak,f('À~ pÕW Ê^FOYBDM.'),aE
end
if o.cw then
local de=b.Works.firm(o.cw.f);local av=de and(de.workers>=100 and 20 or de.workers>=20 and 5)or 1
W(f('úOÖÿÁf')..av,ci(function()return b.Works.crew(e,j,av)end))
if o.cw.n>0 then W(f('õLÔI ùf')..Q(av,o.cw.n),ci(function()return b.Works.crew(e,j,-Q(av,o.cw.n))end))end
return ak,f('Ğ YöWØFSVf')..o.cw.n..(o.cw.n>0 and f('GúDJÓI+Sf')..o.w or f('GĞ YBDM'))..'.',aE
end
return ak,(o.ct and o.ct.n..f(', ö ')..o.ct.p..'. 'or'')..f('úDJÓI+Sf')..o.w..'.'..(o.ct and o.ct.r>0 and f(' Ğ•ÿÁ sQÖ')..b.dollars(o.ct.r)..'.'or'')..(o.ct and o.ct.w and f(' Ğ YBDM:RN@UÎ.')or'')..(o.mv and f(' ÀY^WÌÔ DHCè&ó')or''),aE
end
if o.k=='m'then
if o.s=='bc'and aO then W(f('Ğ‘'),function()b.open('stock',1)end);W(f('õ'),function()b.open('jobs',2)end)end
if(o.s=='park'or o.s=='sq')and aO then W(f('ÀÚÇIÂ· 1ô'),ca(60,0,function()U(10,6);return f('Ğ§dÍÕWğGøLÄ -10.')end))end
cD();local J=b.Owner.of(e,j);if aO and J then cd(J)end
return ak,(o.mn and f('Ğ‘HsFùNqXIÆXVó')or f('ÀáHUEe^f')..w.effect(e,bn[o.s])..'.'),aE
elseif o.k=='firm'or o.k=='shop'or o.k=='store'then
local t,g
for Z,F in ipairs(b.Biz.firms)do if F.id==o.f then t,g=F,Z end end
if not t then return ak,'',aE end
W(f('Ğ£OÇIS^'),function()b.Biz.selIdx=g;b.open('business',1)end)if b.Plant.has(t)and o.k=='firm'then W(f('Ğ—'),function()b.Plant.open(t)end)end
local fD=not b.Biz.retail(t)and not t.illegal
if o.k=='firm'and aO then W(f('ìåIKW]'),function()b.confirm(f('ìåISEKW]?'),t.name..f(':PrMC')..b.dollars(b.Biz.liquidationValue(t))..f(' BTFVqD×ğGĞ—è&Cá×N[PirW]FSEÉñÔ.'),ci(function()return b.Power.shut(e,j)end),f('Ğ—'))
end)end
if o.k~='firm'and aO then W(f('÷')..b0('raze'),cg('raze'))end
return o.k=='firm'and t.name or ak,f('ş ')..b.dollars(t.cash)..f(', ù ')..(t.level or 1)..f('FD×A')..t.cond..'/10. '
..(not fD and f('úS@yöPWi^ è&.')or b.Plant.total(t)>=b.Plant.limit(t)and f('ì~rDHU ùS^.')or f('Ğ¦éçÜzDHÖ è&ö ZAKDÖÆÓ+tŞDó')),aE
elseif o.k=='home'then
local aW=b.Works.homeAt(e,j)if not aW then return ak,'',aE end
if aO then W(f('Ğ£'),function()b.estate=aW;b.screen='estate'end);W(f('ş'),function()b.estate=aW;b.screen='home_up'end);W(f('Ğ­'),function()b.Block.open(e,j)end);W(f('÷')..b0('raze'),cg('raze'))end
return b.Market.homeName(aW),f('÷á&C')..aW.cond..'/10. '..(aW.tenant and f('÷×EZùi.')or''),aE
elseif o.k=='rent'or o.k=='block'then
if aO then W(f('Ğ­AAKÿU'),function()b.Block.open(e,j)end);if not o.add then W(f('À'),function()w.askSell(e,j)end)end;W(f('÷')..b0('raze'),cg('raze'))end
return ak,f('Ğ–Zù*QÇ ')..b.dollars((function()b.Block.grid(e,j);return b.Block.income(e,o)end)())..f('PR+SöFsw')..(o.oc or 70)..'%.'..(o.add and f(' øñ DHÇ Ñ.')or''),aE
elseif o.k=='lot'then
if aO then
if o.b then W((o.b=='house'and f('÷ÃA^')or o.b=='bld'and f('÷')or o.b=='wood'and f('õ')or f('Ğ '))..b0('raze'),cg('raze'))if o.b=='house'or o.b=='bld'then W(f('ÀL+SÈKWØÁã ')..b.dollars(b.Block.takeCost(e,o.b)),function()b.Block.take(e,j)end)end
else
local t=cA(e,j)local function A(dg,aH)W(dg..b0('build',aH),function()local ar,B=w.canBuild(e,j,aH);if ar then cg('build',aH)()else b.err=B end end)end
if t and b.Plant.total(t)+w.shopsPlanned(t)<b.Plant.limit(t)then A(f('Ğ¦'),'shop')end
if t and not w.store(t)then A(f('÷'),'store')end
W(f('ÀáHM...'),function()b.Block.raise(e,j)end)end
if#aE<4 then W(f('À'),function()w.askSell(e,j)end)end
end
return ak,o.b and(f('øBÁ DMf')..b.lower(o.bk and ac.placeName(o.bk)~=''and ac.placeName(o.bk)or H(cl[o.bk]or bV[o.b]))..f('GÀL+ DHhDêREODM.'))or f('Ğ£DêôDFçÜDHMG÷àPØCM@áËWës~.'),aE
end
dY();local J=b.Owner.of(e,j);if aO and J then cd(J)end
return ak,f('Ğ—tİeè.'),aE
elseif cl[l.t]then
local c=l.t
local gn=({hall={'ĞœÑFÄjFÊTAAöNİeè.'},bank={'ş+MqQ.'},club={'÷ğFsFp.'},park={'÷TğFÙqjÃ*EÓÌUGĞ—ÌIKTÊö[RLÄ.'},church={'Ğ¢Fäà]FNPÓ^.'}})[c]
if aO then
if c=='hall'then W(b6 and f('õ ')or f('õ'),b.go('politics'))elseif c=='bank'then W(f('õ'),function()b.open('bank',1)end)elseif c=='club'then W(f('õ'),function()b.open('underworld',1)end)
elseif c=='park'then W(f('ÀÚÇIÂ· 1ô'),ca(60,0,function()U(10,6);return f('Ğ§dÍÕWğGøLÄ -10.')end))else W(f('ÀÓNIÒoCÂ· 30éo'),ca(30,0,function()U(6,3);return f('÷F=GøLÄ -6.')end))end
end
if c=='park'or c=='church'then cD()end
local J=b.Owner.of(e,j);if aO and J then cd(J)end
return H(cl[c]),H(gn),aE
end
local aV=w.landPrice(e,j)local am=l.t=='house'and(f('÷á&C')..dH(l.c or 5)..', '..(l.c or 5)..'/10. ')or''
if aV then
local cy=w.far(e,j)if cy and cy<=3 then am=am..(cy==1 and f('Ğ ^W OFtWi@eG')or f('ıEOAÊJVf')..cy..'. ')end
am=am..(b.Works.razeMan(l)>0 and(f('Ğ dDíêXE')..b.dollars(b.Works.usual(e,b.Works.plan(e,j,'raze',nil,'me')))..'. ')or'')
local t=cA(e,j)if t then am=am..f('Ğ ^P s~fÌIçÜKDÖù.')end
local o=b.Owner.of(e,j)if o then
local a_=b.Owner.notice(e)[j]am=am..(a_ and l.t=='house'and f('ÀHèÁ[f')..b.lower(H(a_.h[1]))..f('Fá&C')..a_.cond..f('/10,  ')..a_.rooms..'. '
or b.Owner.sells(o)and f('ÀHèÁ[ B')..b.dollars(b.Owner.price(o))..'. 'or f('øCäèÁ[FÜäÖç]G'))..(o.town and f('Ğ—tİeè.')or f('Ğ¥: ')..o.name..'.')
if aO then
if a_ and l.t=='house'then W(f('ş Â· ')..b.dollars(a_.price),function()b.confirm(f('ş: ')..H(a_.h[1])..'?',f('÷á&C')..a_.cond..f('/10,  ')..a_.rooms..'.',ci(function()return b.Market.buyHome(e,a_)end),f('ş'))end)end
cd(o)end
elseif aO then
W(f('ş Â· ')..b.dollars(aV),function()b.confirm(f('şÖDê?'),H(bV[l.t])..'. '..f('Ğ¦ ')..b.dollars(aV)..f(',   ')..b.dollars(a.cash)..'.',ci(function()return w.buyLand(e,j)end),f('ş'))
end)end
if l.t~='house'or(l.c or 5)<=2 then dY()end
if b6 and l.t~='free'then cD()end
end
return H(bV[l.t]),am,aE
end
w.describe=c2
function w.nameOf(e,j)return(c2(e,j,false))end
local function eu()local e=w.cid or u.S(b.hero)
local k=e and u.Cities()[e]if not k then return nil end
return e,k,e==u.S(b.hero)end
function w.show(e,j)w.cid=e;w.mode=nil;w.back=nil
w.settle(e)if j then w.sel=j;w.d=T((j-1)/aT)+1 end
b.screen='town'end
function w.showFirm(t)
w.settle(t.cid)for j,l in pairs(w.own[t.cid]or{})do if l.k=='firm'and l.f==t.id then return w.show(t.cid,j)end end
w.show(t.cid)end
local function fr(...)return(m.F[4035]or m.cold(4035,function()return f,aT,H,w,b,u,V,c2,T,fJ,b7,eu end))(...)end
local function fp(...)return(m.F[4036]or m.cold(4036,function()return ac,f,w,b,u,b7,Q,ae,eu end))(...)end
function w.tags(e)local D,k={},u.Cities()[e]local a=b.person
local dm=#af.props(e)if dm>0 then D[#D+1]=dm==1 and f(' Á')or f('ÊCZÁf')..dm elseif af.lease and af.lease.cid==e then D[#D+1]=f('&NCZÁ')end
if b.Jobs and b.Jobs.current and b.Jobs.current.cid==e then D[#D+1]=f('')end
if b.Politics and b.Politics.mayorCid==e then D[#D+1]=f(' Ñ')end
local b1=0
for y,t in ipairs(b.Biz and b.Biz.firms or{})do if t.cid==e then b1=b1+1;if b1==1 then D[#D+1]=t.name end end end
if b1>1 then D[#D+1]=f('AÿÁ@Sf')..(b1-1)end
local dX={}for y,h in ipairs(k.cells)do dX[h]=true end
for y,v in ipairs(b.Transit and b.Transit.vehicles or{})do if dX[v.hex]then D[#D+1]=b.Transit.name(v)end end
for y,l in pairs(w.own[e]or{})do if l.k=='lot'or l.k=='rent'then D[#D+1]=f('');break end end
local o=b.Family and b.Family.p
if o and o.cid==e then D[#D+1]=o.n end
if a and a.home==e and not a.noKin then D[#D+1]=f('')end
return D
end
local function eY(bJ)local g=ah()-bJ
return g<=0 and f('')or g<60 and g..f('@G=s')or g<720 and T(g/30)..f('éÌG=s')or T(g/365)..f('İG=s')
end
local function fn(...)return(m.F[4037]or m.cold(4037,function()return aA,f,w,b,u,eY end))(...)end
local function aF()w.own,w.fix,w.cid,w.sel,w.d,w.mode={},{},nil,nil,1,nil;bg={}end
m.reg('town',{reset=aF,week_end=bk,year_end=function()bg={}end,extra=function()return{o=w.own,f=w.fix}end,
setExtra=function(i)aF()w.own,w.fix=i.o or{},i.f or{}if(next(w.own)or next(w.fix))and#u.Cities()>0 then ac.refresh()end
end,screens={town=fr,town_sum=fp,spots=fn},})
end
do
local b=m.V
local L=b.Iso
local T,Q,C,ae,V=m.math.fl,m.math.min,m.math.max,m.math.round,m.math.clamp
local aB=b.roll
local u=b.World
local au,bL,b2,a1,aM,ag,al,c1,ap=L.walls,L.flat,L.gable,L.hip,L.round,L.tree,L.line,L.cover,L.P
local aZ=6
local bm,bE,dK,dS,cN,dL=40,30,240,130,526,165
local aI={tall={},cache=nil}b.TownArt=aI
local function bh(S,v,J,M,q,O,eZ,dl)b2(S,v,S+J,v+M,q,O,eZ);au(S,v,S+J,v+M,0,q,{nl=dl or 2,wh=4})end
local function aG(aa,a4,ad,aL,q,fz,dl,J)bL(aa,a4,ad,aL,q);au(aa,a4,ad,aL,0,q,{nl=dl,fl=fz,w=J or 2})end
local function e5(aa,aL,ad,ez,dJ,g)local k={}for c=0,g-1 do
local S=aa+(ad-aa)*(c+0.5)/g
local i,n=ap(S,aL,0)for o=0,2 do local p,A=n-ez,n-dJ;if o%2==1 then p,A=A,p end;k[#k+1]=i-1+o;k[#k+1]=p;k[#k+1]=i-1+o;k[#k+1]=A end
if c<g-1 then local cK,cL=ap(aa+(ad-aa)*(c+1.5)/g,aL,0);k[#k+1]=i+1;k[#k+1]=n-dJ;k[#k+1]=cK-1;k[#k+1]=cL-dJ;k[#k+1]=cK-1;k[#k+1]=cL-ez end
end
L.path(k)end
local function dA(aa,a4,ad,aL,q,O,g)b2(aa,a4,ad,aL,q,O,'v',3)e5(aa+0.02,aL,ad-0.02,1,q-1,g)au(aa,a4,ad,aL,0,q,{})al({aa-0.04,aL+0.05,0,ad+0.04,aL+0.05,0,ad+0.04,a4,0})end
local function cz(aa,a4,ad,aL)local k={}
local function er(p,A,h,M,g)for c=0,g do local o=c/g;local S,v=p+(h-p)*o,A+(M-A)*o;for y,av in ipairs({3,5,0,3})do k[#k+1]=S;k[#k+1]=v;k[#k+1]=av end end end
er(aa,aL,ad,aL,7);er(ad,aL,ad,a4,7)al(k)end
local function c_(aa,a4,ad,aL,g)local k={}for c=0,g do local S=aa+(ad-aa)*c/g;local p,A=a4,aL;if c%2==1 then p,A=A,p end;for y,J in ipairs({S,p,0,S,A,0})do k[#k+1]=J end end
al(k)end
local function eo(v)local k={}for c=0,10 do local S=c/10;for y,J in ipairs({S,v-0.03,0,S,v+0.07,0,S,v+0.04,0,Q(1,S+0.1),v+0.04,0,Q(1,S+0.1),v,0,S,v,0,S,v-0.03,0})do k[#k+1]=J end end
al(k)end
local function bC(aa,ad,v,q,gw)bL(aa,v-0.05,ad,v+0.05,q,0);au(aa,v-0.05,ad,v+0.05,1,q,{nl=gw,wh=3,dark=2})end
local function dV(aa,ad,v,av)local k={}for c=0,6 do local S=aa+(ad-aa)*c/6;for y,J in ipairs(c%2==0 and{S,v,av,S,v+0.1,av-4}or{S,v+0.1,av-4,S,v,av})do k[#k+1]=J end end
for y,J in ipairs({ad,v+0.1,av-4,aa,v+0.1,av-4,aa,v,av,ad,v,av})do k[#k+1]=J end
al(k);c1({aa,v,av,ad,v,av,ad,v+0.1,av-4,aa,v+0.1,av-4})
end
local function c4(S,v,q)local i,n=ap(S,v,0)local k={}for o=0,3 do local p,A=n+o*0.6,n+o*0.6-q;if o%2==1 then p,A=A,p end;k[#k+1]=i+o;k[#k+1]=p;k[#k+1]=i+o;k[#k+1]=A end
L.path(k)end
local function bH()local p,A={ap(0.1,0.9,4)},{ap(0.9,0.9,20)}for o=0,1 do L.path({p[1],p[2]-o,A[1],A[2]-o});local h,M={ap(0.1,0.9,22)},{ap(0.9,0.9,2)};L.path({h[1],h[2]-o,M[1],M[2]-o})end
end
local ai={}ai[1]=function(d)ag(0.86,0.86,13);ag(0.62,0.92,12)L.flag(0.5,0.4,24,14);a1(0.14,0.2,0.86,0.58,17,8);c4(0.5,0.58,7);au(0.14,0.2,0.86,0.58,0,17,{nl=7,fl=2,wh=4});return 40
end
ai[2]=function()L.flag(0.42,0.42,40,10);aM(0.42,0.42,9,9,20,29,'dome')
dA(0.3,0.5,0.56,0.8,15,7,4)aG(0.1,0.16,0.88,0.6,18,2,8);ag(0.85,0.85,13);ag(0.1,0.9,12);return 46
end
ai[3]=function()L.redcross(0.42,0.34,46,13)aG(0.52,0.54,0.88,0.84,13,1,3);aG(0.14,0.16,0.74,0.54,36,4,6);L.car(0.3,0.8,true);ag(0.12,0.78,11);return 56
end
ai[22]=function()L.redcross(0.4,0.4,30,11);aG(0.16,0.2,0.7,0.62,21,2,5);ag(0.84,0.7,15);ag(0.8,0.88,12);ag(0.4,0.86,10);return 40 end
ai[23]=function()bh(0.12,0.18,0.6,0.36,15,10,'u',5);ag(0.84,0.36,15);ag(0.86,0.66,14);al({0.3,0.74,0,0.36,0.74,9,0.42,0.74,0,0.36,0.74,9,0.6,0.74,9,0.54,0.74,0,0.6,0.74,9,0.66,0.74,0});cz(0.08,0.1,0.94,0.92);return 34 end
ai[4]=function()L.car(0.5,0.88,true);L.flag(0.36,0.36,24,13)bL(0.16,0.18,0.76,0.66,22);c4(0.46,0.66,8)au(0.16,0.18,0.76,0.66,18,22,{dark=1});au(0.16,0.18,0.76,0.66,0,18,{nl=5,fl=2,wh=4});return 38
end
ai[5]=function()bL(0.14,0.56,0.86,0.8,11,0);bC(0.2,0.5,0.7,7,5);bC(0.55,0.85,0.7,7,5)
al({0.16,0.8,0,0.16,0.8,11});al({0.5,0.8,0,0.5,0.8,11});al({0.84,0.8,0,0.84,0.8,11})aG(0.14,0.16,0.6,0.4,14,1,5,3);ag(0.8,0.28,14);return 24
end
ai[6]=function()bC(0.02,0.3,0.84,9,4);bC(0.34,0.62,0.84,9,4);bC(0.66,0.9,0.84,10,2);eo(0.84)
local i,n=ap(0.5,0.56,33)a1(0.4,0.36,0.6,0.56,40,12);L.path({i-6,n-6,i-2,n-5,i-2,n,i-6,n-1,i-6,n-6,i-4,n-3,i-3,n-4});au(0.4,0.36,0.6,0.56,14,40,{})a1(0.08,0.28,0.92,0.58,14,8);au(0.08,0.28,0.92,0.58,0,14,{nl=9,wh=6});return 58
end
ai[7]=function()bC(0.3,0.62,0.8,8,0);bC(0.64,0.86,0.8,12,1);eo(0.8);bh(0.12,0.14,0.34,0.46,13,8,'v',1);bh(0.5,0.14,0.34,0.46,13,8,'v',1);return 28 end
ai[8]=function()for c=2,0,-1 do aG(0.12+c*0.26,0.7,0.34+c*0.26,0.84,8+(c%2)*8,1+c%2,0)end
al({0.2,0.6,0,0.2,0.6,34,0.8,0.6,34,0.8,0.6,0,0.8,0.6,37,0.2,0.6,37,0.2,0.6,34,0.3,0.6,37,0.4,0.6,34,0.5,0.6,37,0.6,0.6,34,0.7,0.6,37,0.8,0.6,34});al({0.55,0.6,34,0.55,0.6,18})
bh(0.1,0.14,0.76,0.34,12,8,'u',0);return 40
end
ai[9]=function(d)for c=0,5 do local p=c*1.05+0.5;if math.sin(p)+math.cos(p)>0 then ag(0.5+0.38*math.cos(p),0.5+0.38*math.sin(p),8)end end
if d%2==0 then
local i,n=ap(0.5,0.5,34);L.path({i,n-13,i-2,n-11,i-2,n-8,i+2,n-8,i+2,n-11,i,n-13,i,n-8,i-4,n-5,i+6,n-9,i-4,n-5,i-2,n,i+2,n,i+3,n-7});aM(0.5,0.5,3,3,8,34)
else aM(0.5,0.5,4,1,8,44)end
aG(0.4,0.4,0.6,0.6,8,1,0);L.disc(0.5,0.5,17);L.disc(0.5,0.5,24)for c=0,5 do local p=c*1.05+0.5;if math.sin(p)+math.cos(p)<=0 then ag(0.5+0.38*math.cos(p),0.5+0.38*math.sin(p),8)end end
return 46
end
ai[10]=function()
local i,n=ap(0.44,0.68,13);L.path({i-7,n-4,i+5,n+3,i+5,n-5,i-7,n-12,i-7,n-4,i-7,n-12,i-1,n-3,i+5,n-5})a1(0.16,0.22,0.74,0.66,20,9);au(0.16,0.22,0.74,0.66,0,20,{nl=5,wh=5});ag(0.86,0.56,14);ag(0.6,0.88,11);return 36
end
ai[20]=function(d,gB)local q=gB>=1950 and 52 or 34;aG(0.24,0.22,0.68,0.64,q,T(q/7),5);aG(0.16,0.2,0.86,0.8,8,1,7);return q+6 end
ai[11]=function()a1(0.66,0.24,0.84,0.42,42,9);au(0.66,0.24,0.84,0.42,0,42,{nl=1,fl=5})bL(0.12,0.26,0.64,0.68,17);for c=0,2 do local aa,ad=0.16+c*0.16,0.27+c*0.16;al({aa,0.68,0,aa,0.68,11,ad,0.68,11,ad,0.68,0,aa,0.68,4,ad,0.68,4,ad,0.68,8,aa,0.68,8})end
au(0.12,0.26,0.64,0.68,0,17,{});L.car(0.46,0.88,true);return 54
end
ai[12]=function()dA(0.2,0.14,0.8,0.7,19,12,6);ag(0.12,0.88,11);ag(0.9,0.82,12);return 38 end
ai[13]=function(d,y,y,bR)if not bR then L.smoke(0.2,0.2,60,8);L.smoke(0.4,0.2,50,7)end
aM(0.86,0.72,6,6,0,12,'dome')for c=3,0,-1 do
local aa,ad=0.08+c*0.17,0.25+c*0.17
al({aa,0.84,14,aa,0.84,23,ad,0.84,14,ad,0.38,14,aa,0.38,23,aa,0.84,23})local p,A={ap(aa,0.84,23)},{ap(aa,0.38,23)};local h,M={ap(ad,0.38,14)},{ap(ad,0.84,14)}L.hatch(p[1],p[2],A[1],A[2],h[1],h[2],M[1],M[2],4);c1({aa,0.84,14,aa,0.84,23,aa,0.38,23,ad,0.38,14,ad,0.84,14})
end
au(0.08,0.38,0.76,0.84,0,14,{nl=8,wh=6});aM(0.2,0.2,4,3,0,60);aM(0.4,0.2,4,3,0,50);cz(0.04,0.04,0.96,0.95);return 62
end
ai[14]=function()local i,n=ap(0.56,0.7,0)L.path({i-20,n-12,i-22,n-20,i-18,n-19,i-13,n-12,i+12,n+3,i+16,n+7,i+10,n+7,i-18,n-9,i-20,n-12})
L.path({i-2,n-5,i+12,n-15,i+17,n-14,i+6,n-1});L.path({i-5,n-2,i-16,n+8,i-11,n+9,i+4,n+3,i-6,n-2,i-15,n+8})L.mark({i-22,n-20,i-18,n-19,i-13,n-12,i+16,n+7,i+10,n+7,i-18,n-9});L.mark({i-2,n-5,i+12,n-15,i+17,n-14,i+6,n-1});L.mark({i-5,n-2,i-16,n+8,i-11,n+9,i+4,n+3})
al({0,0.56,0,1,0.56,0,1,0.9,0,0,0.9,0,0,0.56,0});for c=0,4 do al({0.05+c*0.2,0.73,0,0.15+c*0.2,0.73,0})end
bh(0.14,0.1,0.42,0.34,10,10,'v',0);aM(0.78,0.26,3,3,0,22);return 30
end
ai[15]=function(y,y,y,bR)if not bR then L.smoke(0.74,0.6,38,9)end
aM(0.74,0.64,14,9,0,36);aM(0.3,0.72,14,9,0,34)aG(0.16,0.14,0.7,0.4,20,2,6);aM(0.84,0.2,3,2,0,54);return 56
end
ai[16]=function()aM(0.48,0.48,11,13,26,40,'cone')al({0.34,0.6,0,0.42,0.56,26,0.6,0.6,0,0.56,0.52,26,0.64,0.4,0,0.6,0.6,0,0.5,0.58,13,0.34,0.6,0,0.58,0.56,13});aM(0.48,0.48,3,3,0,26)
bh(0.1,0.16,0.26,0.24,8,6,'u',1);ag(0.84,0.82,12);ag(0.14,0.82,13);return 68
end
ai[17]=function()for y,h in ipairs({{0.7,0.7},{0.3,0.72},{0.7,0.3}})do local i,n=ap(h[1],h[2],5);L.path({i-13,n,i+13,n,i,n-8,i,n+8});aM(h[1],h[2],15,15,0,5)end;bh(0.14,0.14,0.26,0.26,9,6,'u',2);return 20 end
ai[18]=function(d)for y,h in ipairs({{0.66,0.66,18},{0.3,0.56,14},{0.6,0.26,12}})do
local i,n=ap(h[1],h[2],0);local O=h[3]local k={i-O,n,i-O*0.6,n-O*0.5,i-O*0.3,n-O*0.45,i,n-O*0.8,i+O*0.3,n-O*0.55,i+O*0.7,n-O*0.4,i+O,n,i-O,n}L.path(k);for c=0,4 do local p=i-O*0.6+c*O*0.3;L.path({p,n-2-c%3*2,p+4,n-4-c%2*2,p+3,n-1})end
L.mark(k)end
return 18
end
ai[19]=function(d)local q=d%3==0 and 24 or 15
dV(0.18,0.68,0.64,11)if q>20 then bL(0.16,0.22,0.7,0.64,q)else a1(0.16,0.22,0.7,0.64,q,8)end
if q>20 then au(0.16,0.22,0.7,0.64,12,q,{nl=5,wh=5})end
au(0.16,0.22,0.7,0.64,0,Q(q,12),{nl=3,w=5,wh=4});if q<=20 then au(0.16,0.22,0.7,0.64,12,q,{})end
ag(0.86,0.5,12);ag(0.5,0.9,10);return q+10
end
ai[21]=function()for y,h in ipairs({{0.56,0.58},{0.12,0.58},{0.56,0.14},{0.12,0.14}})do b2(h[1],h[2],h[1]+0.32,h[2]+0.24,8,6,'u',2);al({h[1],h[2]+0.24,0,h[1],h[2]+0.24,8});al({h[1]+0.32,h[2]+0.24,0,h[1]+0.32,h[2]+0.24,8});aG(h[1]+0.03,h[2]+0.05,h[1]+0.29,h[2]+0.2,4,1,0)end
return 22
end
ai.hall=function(d)L.flag(0.46,0.5,70,12);a1(0.37,0.42,0.57,0.62,46,24,2)local i,n=ap(0.47,0.62,38);L.path({i-3,n-3,i+3,n,i+3,n+5,i-3,n+2,i-3,n-3,i,n+1,i+1,n-2})au(0.37,0.42,0.57,0.62,10,46,{});a1(0.1,0.2,0.88,0.6,20,9)au(0.1,0.2,0.88,0.6,0,20,{nl=8,fl=2,wh=5});ag(0.14,0.86,11);ag(0.86,0.84,12);return 82
end
ai.flat=function(d)aG(0.18,0.22,0.82,0.54,60,9,7);ag(0.3,0.8,12);ag(0.7,0.82,13);L.car(0.5,0.94,d%2==0);return 62 end
ai.bc=function(d)aG(0.3,0.24,0.66,0.58,76,12,6,3);aG(0.16,0.18,0.86,0.76,9,1,8);al({0.48,0.4,76,0.48,0.4,92});L.car(0.5,0.94,d%2==0);return 92 end
ai.sq=function()for c=0,3 do local p=0.8+c*1.57;ag(0.5+0.36*math.cos(p),0.5+0.36*math.sin(p),12)end;L.disc(0.5,0.5,9);L.disc(0.5,0.5,19);return 24 end
ai.bank=function()dA(0.22,0.2,0.78,0.72,22,10,5);L.car(0.5,0.92,true);return 40 end
ai.club=function(d)local p,A={ap(0.2,0.62,22)},{ap(0.66,0.62,22)}L.path({p[1],p[2],A[1],A[2],A[1],A[2]-9,p[1],p[2]-9,p[1],p[2],p[1]+3,p[2]-3,p[1]+6,p[2]-4,A[1]-5,A[2]-7,A[1]-3,A[2]-3});L.mark({p[1],p[2],A[1],A[2],A[1],A[2]-9,p[1],p[2]-9})
aG(0.14,0.2,0.74,0.64,18,1,0);c4(0.42,0.64,9);ag(0.88,0.7,13);return 34
end
ai.church=function(d)ag(0.86,0.86,14);ag(0.9,0.5,13)if d%2==0 then L.cross(0.3,0.66,56,11);aM(0.3,0.66,8,8,34,46,'dome')else L.cross(0.3,0.66,66,10);a1(0.2,0.56,0.4,0.76,38,28,2)end
au(0.2,0.56,0.4,0.76,0,38,{nl=1,fl=3,wh=6});b2(0.34,0.2,0.7,0.72,17,14,'v',3);au(0.34,0.2,0.7,0.72,0,17,{nl=1,wh=8});return 74
end
ai.park=function(d)for y,h in ipairs({{0.88,0.88,16},{0.6,0.9,15},{0.9,0.56,17},{0.26,0.9,14}})do ag(h[1],h[2],h[3])end
local i,n=ap(0.52,0.56,0);L.path({i-6,n-2,i-1,n-2,i+4,n,i+9,n});L.path({i-10,n+2,i-4,n+3})L.disc(0.52,0.56,15,true);L.disc(0.52,0.56,18)for y,h in ipairs({{0.88,0.2,17},{0.14,0.6,17},{0.5,0.16,16},{0.18,0.24,18}})do ag(h[1],h[2],h[3])end
return 26
end
local function fw(...)return(m.F[4038]or m.cold(4038,function()return L,c_,bh,cz,aG,ag end))(...)end
local function gx(d,gl)
local aU={{0.78,0.82},{0.46,0.88},{0.9,0.48},{0.2,0.74},{0.6,0.54},{0.36,0.48},{0.8,0.2},{0.14,0.36},{0.5,0.18}}for c,h in ipairs(aU)do if not(gl and(c+d)%2==0 or L.lod>0 and c%3==2)then ag(h[1],h[2],15+(d*7+c*5)%7,(d+c*3)%5<3)end end
return 26
end
local function fy(d)local q=d%3
if q==0 then c_(0.1,0.1,0.9,0.9,9)elseif q==1 then local k={};for c=0,9 do local v=0.1+c*0.09;local p,A=0.1,0.9;if c%2==1 then p,A=A,p end;for y,J in ipairs({p,v,0,A,v,0})do k[#k+1]=J end end;al(k)else for c=0,2 do for o=0,2 do if(c+o)%2==0 then aM(0.22+c*0.28,0.22+o*0.28,4,4,0,3,'dome')end end end end
return 10
end
local function gb(...)return(m.F[4039]or m.cold(4039,function()return L,ap,c1,al end))(...)end
local function ew(d)for c=0,3 do local i,n=ap(0.25+(c*37+d*13)%50/100,0.25+(c*23+d*29)%55/100,0);L.path({i-4,n-4,i-1,n,i-1,n-6,i,n,i+3,n-5})end;return 6 end
local function gt(d)for c=0,2 do local i,n=ap(0.3+c*0.2,0.7-c*0.22+(d+c)%3*0.1,0);L.path({i-12,n,i-7,n-2,i-2,n,i+3,n-2,i+8,n})end;return 2 end
local function gy()al({0.76,0.3,0,0.76,0.3,58,0.2,0.3,58,0.2,0.3,55,0.79,0.3,55,0.79,0.3,0});al({0.3,0.3,55,0.3,0.3,34})
au(0.2,0.26,0.68,0.66,0,16,{nl=4,fl=1,wh=6})for c=0,4 do al({0.2+c*0.12,0.66,16,0.2+c*0.12,0.66,30})end
al({0.2,0.66,23,0.68,0.66,23,0.68,0.26,23});al({0.2,0.66,30,0.68,0.66,30,0.68,0.26,30})local i,n=ap(0.46,0.86,0);L.path({i-9,n,i-3,n-5,i+3,n-5,i+9,n,i-9,n});return 60
end
local function fU(...)return(m.F[4040]or m.cold(4040,function()return b,c_,a1,C,Q,aG,ag,au end))(...)end
aI.KIND=ai
local function fq(...)return(m.F[4041]or m.cold(4041,function()return L,ai,ap,b,dV,bH,aM,fw,cz,fy,b2,al,C,fU,aB,gb,aG,ag,au,ew,gx,gy end))(...)end
local function fZ(e,k,M,j,Z)local d=aB(e*53+M*400+(j+9)*20+Z+9,843,1000)if M==3 and Z-j>=6 or M~=3 and(k.class or 1)<=2 and k.river and Z-j>=8 then return gt(d)end
if d%3==0 then ew(d)end
end
local eD={[3]=1,[6]=1,hall=1}local function e0(...)return(m.F[4042]or m.cold(4042,function()return cN,dK,dL,bm,bE,L,aZ,dS,fq,al,C,Q,fZ end))(...)end
function aI.draw(e,M,bb)local h=aI.cache
if not h or h.plan~=bb or h.d~=M or h.cid~=e then
local k=u.Cities()[e]
local D,cI
aI.cache=nil
for fM=0,3 do L.lod=fM;D,cI=e0(e,k,M,bb);if#D<=800 then break end;D=nil;L.out={};b.tidy(true)end
L.lod=0
h={plan=bb,d=M,cid=e,out=D,tall=cI}aI.cache=h
end
L.show(h.out)return h
end
function aI.spot(g)local j,Z=(g-1)%aZ,T((g-1)/aZ);return dK+(j-Z)*bm,dL+(j+Z+1)*bE end
function aI.touch(i,n)local cI=aI.cache and aI.cache.tall or{}for bA=2*aZ-2,0,-1 do
for j=C(0,bA-aZ+1),Q(aZ-1,bA)do
local g=(bA-j)*aZ+j+1
local e8,d1=aI.spot(g)local bu=math.abs(i-e8)if bu<=bm and n<=d1+bE*(1-bu/bm)and n>=d1-C((cI[g]or 0)*(bu<bm*0.62 and 1 or 0),bE*(1-bu/bm))then return g end
end
end
end
function aI.pick(...)return(m.F[4043]or m.cold(4043,function()return aI,bm,bE,dS,b,T,C end))(...)end
function aI.label(g,d,aK)
local i,n=aI.spot(g)local J=15+T(utf8.len(d)*9.6)local cC,bO=V(i-T(J/2),2,478-J),n+bE-15
if bO+20>cN then bO=cN-20 end
b.cut(cC,bO,J,19);b.box(cC,bO,J,19)if aK then b.ink(cC,bO,4,19)end
b.text(cC+(aK and 5 or 2),bO,d,J-(aK and 6 or 4),16,true)end
function aI.named(l,c9)return eD[l.t=='obj'and l.k or l.t]and c9 end
m.reg('townart',{reset=function()aI.cache=nil end})
end

end