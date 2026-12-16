local x=L17
do
local b=x.V
local P,H,A,ao,M=x.math.fl,x.math.min,x.math.max,x.math.round,x.math.clamp
local d,a8,bh,aD=b.L,b.esc,b.unesc,b.roll
local m,V,Z,E=b.World,b.Civic,b.Know,b.Hero
local cu={[0]='Независимый','Рядовой участник','Глава группы','Глава города','Глава страны'}
local ct={[0]='Independent','Member','Group Boss','City Boss','Country Boss'}local e={nextCid=1,bets={},bookie=nil,betNet4w=0,selfBanUntil=0,contracts={},rank=0,orgCid=0,endorsements=0,orgTreasury=0,lastVoteWeek=0,lastMissionDay=-99,lastEveningDay=-1,
deadNpcs={},mission=nil,}function e.rankTitle()return(b.ru and cu or ct)[e.rank or 0]end
function e.placeBet(f,bf,c9,c1)local a=b.person
if not a or bf<=0 or a.cash<bf then return false,d(false,'Not enough cash')end
if(b.elapsed or 0)<(e.selfBanUntil or 0)then
return false,d(false,'Voluntary self-exclusion active')end
if e.bookie and e.bookie.cid==f then
return false,d(false,'Bookmaker cannot bet in own shop')
end
return x.tx(function()a.cash=a.cash-bf
for o=#e.bets,1,-1 do if e.bets[o].status~='open'then table.remove(e.bets,o)end end
e.betSeq=(e.betSeq or 0)+1
local C=e.betSeq
local t={id=C,cid=f,stake=bf,odds10=c9 or 24,matchDay=c1 or((b.elapsed or 0)+(6-H(5,b.weekday()))),
status='open',}e.bets[#e.bets+1]=t
return true,t
end)end
function e.settleBet(t,cW)local a=b.person
if not t or t.status~='open'or not a then return false end
return x.tx(function()local aL=cW
if not aL then
local ai=b.rollHero(100)
aL=ai<=6 and'cancel'or ai<=42 and'win'or'loss'end
if aL=='cancel'then
a.cash=a.cash+t.stake
t.status='cancelled'e.lastBetMsg=d(false,'Match rained out — $'..t.stake..' stake refunded.')elseif aL=='win'then
local bJ=ao(t.stake*t.odds10/10.0)a.cash=a.cash+bJ
e.betNet4w=(e.betNet4w or 0)+(bJ-t.stake)t.status='won'e.lastBetMsg=d(false,'WIN 2:1! Payout +$'..bJ..'!')
else
e.betNet4w=(e.betNet4w or 0)-t.stake
t.status='lost'e.lastBetMsg=d(false,'LOSS 0:2! Lost stake -$'..t.stake..'.')end
return true,t.status
end)end
function e.openBookie(f,aT,cF)
local a=b.person
local a4=cF or 60
if b.Biz and b.Biz.openNew then
local F,ad=b.Biz.openNew(f,6,a4,aT and d(false,'Licensed Bookie')or d(false,'Shadow Bookie'),aT)if not F then return false,ad end
e.bookie={cid=f,licensed=aT and true or false,cash=a4,reserved=0,firmId=ad.id}
return true
end
local bx=(aT and 60 or 15)+a4
if not a or a.cash<bx then return false,d(false,'Need ')..b.dollars(bx)end
return x.tx(function()a.cash=a.cash-bx
e.bookie={cid=f,licensed=aT and true or false,cash=a4,reserved=0}return true
end)end
function e.createPrivateLoan(aM,da,f,aK,dv,cg)local a=b.person
if not a or aK<=0 then return false end
local bk=0
for u,g in ipairs(e.contracts)do
if g.status=='active'then
bk=bk+1
if aM=='borrower'and g.role=='borrower'then return false,d(false,'Repay your current private debt first.')end
end
end
if bk>=3 then return false,d(false,'No more than three contracts at once.')end
if aM=='lender'and a.cash<aK then return false,d(false,'Not enough cash to lend')end
return x.tx(function()
if aM=='lender'then a.cash=a.cash-aK else a.cash=a.cash+aK end
local C=e.nextCid;e.nextCid=e.nextCid+1
local g={id=C,role=aM,party=da,cid=f,principal=aK,interestAcc=0,wkFee=dv,dueDay=(b.elapsed or 0)+7,
partyCash=cg~=nil and cg or aK,status='active',}e.contracts[#e.contracts+1]=g
return true,g
end)end
function e.accrueContractWeek(g)if not g or g.status~='active'or g.principal<=0 then return 0 end
g.interestAcc=(g.interestAcc or 0)+(g.wkFee or 0)
return g.principal+g.interestAcc
end
function e.applyContractPayment(g,ah)local a=b.person
if not g or g.status~='active'or ah<=0 then return false end
if g.role=='lender'then
ah=H(ah,g.partyCash or ah)if ah<=0 then return false,d(false,'Debtor has $0')end
elseif a.cash<ah then
return false,d(false,'Not enough cash')end
return x.tx(function()g.late=0
if g.role=='lender'then
g.partyCash=A(0,(g.partyCash or 0)-ah)a.cash=a.cash+ah
else
a.cash=a.cash-ah
end
local b5=H(g.interestAcc or 0,ah)
g.interestAcc=(g.interestAcc or 0)-b5
local dc=ah-b5
g.principal=A(0,g.principal-dc)if g.principal==0 and g.interestAcc==0 then g.status='closed'end
return true,g.principal
end)end
function e.resolveOverdue(g,a2)local a=b.person;if not g or g.status~='active'then return false end
return x.tx(function()if a2=='forgive'then
g.principal=0;g.interestAcc=0;g.status='closed'Z.addContact(g.party,d(false,'debtor'),g.cid,12)elseif a2=='negotiate'then
g.dueDay=(b.elapsed or 0)+7
local cf=H(g.partyCash or 0,P((g.principal+g.interestAcc)*0.35))
if cf>0 then e.applyContractPayment(g,cf)end
elseif a2=='court'then
if a.cash<10 then b.err=d(false,'The court fee is $10.')end
if a.cash>=10 then
a.cash=a.cash-10
local aS=H(g.partyCash or 0,g.principal+g.interestAcc)if aS>0 then e.applyContractPayment(g,aS)end
end
elseif a2=='intimidate'then
local aS=H(g.partyCash or 0,g.principal+g.interestAcc)if aS>0 then e.applyContractPayment(g,aS)end
Z.addContact(g.party,d(false,'debtor'),g.cid,-35)local j=m.Cities()[g.cid]local cz=(b.EduLaw and b.EduLaw.arrestChance(j,15))or 35
if b.rollHero(100)<=cz and b.EduLaw then
b.EduLaw.openCase(g.cid,d(false,'Extortion'),45,14,3)end
end
return true
end)end
function e.orgCitiesInCountry(b1)local ae={}for f,g in ipairs(m.Cities())do
if not g.ghost and g.country==b1 and g.class>=2 then ae[#ae+1]=f end
end
if#ae==0 then
for f,g in ipairs(m.Cities())do if not g.ghost and g.country==b1 then ae[#ae+1]=f end end
end
return ae
end
function e.joinOrganization(f)if e.rank>0 then return false end
return x.tx(function()e.rank=1;e.orgCid=f;e.endorsements=0
return true
end)end
e.NEED={2,5,9}function e.canPromote()local bF=e.NEED[e.rank]if not bF then return false,d(false,'No higher rank.')end
if e.endorsements<bF then return false,d(false,'Missions needed: ')..bF..d(false,', done ')..e.endorsements end
return true
end
function e.promoteRank(bR,dn)local f=e.orgCid>0 and e.orgCid or m.S(b.hero)or 1
local j=m.Cities()[f]local br=dn or#e.orgCitiesInCountry(j and j.country or 1)return x.tx(function()
if e.rank==1 and e.endorsements>=2 then
e.rank=2;e.orgTreasury=120;return true
elseif e.rank==2 then
e.rank=3;e.orgTreasury=e.orgTreasury+250;return true
elseif e.rank==3 then
if br<2 then return false,d(false,'Single-city org: max rank is City Boss')end
local dr=bR or br
if dr*2>br then
e.rank=4;e.orgTreasury=e.orgTreasury+600;e.lastVoteWeek=P((b.elapsed or 0)/7)return true
end
return false,d(false,'Need majority of active city organizations')
end
return false
end)end
function e.runUnionVote(bR,ds)if e.rank<4 then return false end
return x.tx(function()if bR>=ds then
return true,'kept'else
e.orgTreasury=0
e.rank=3
return true,'transferred'end
end)end
function e.removeDeadNpc(bG)
e.deadNpcs[bG]=true;if b.Owner then b.Owner.bury(bG)end
for z=#Z.contacts,1,-1 do
if Z.contacts[z].name==bG then table.remove(Z.contacts,z)end
end
end
function e.startMission(f)if e.mission and e.mission.stage~='done'then return false end
e.lastMissionDay=b.elapsed or 0
local bb=V.mayor({originId=f*19+3})if e.deadNpcs[bb]then bb=bb..' II'end
return x.tx(function()e.mission={id=(b.txSeq or 0)+1,cid=f,targetNpc=bb,reward=55+e.rank*15,stage='conflict',outcome='',
}return true,e.mission
end)end
function e.resolveMission(ak,bs)local k=e.mission;local a=b.person
if not k or k.stage=='done'or not a then return false end
if ak=='ask_kill'then
return x.tx(function()k.stage='confirm_kill';return true end)
elseif ak=='cancel_kill'then
return x.tx(function()k.stage='conflict';return true end)end
return x.tx(function()local j=m.Cities()[k.cid]local ai=bs or b.rollHero(100)local bS=bs and 0 or E.craftLevel(a,24)if ak=='abort'then
k.stage='done';k.outcome='aborted'if e.rank>0 then e.endorsements=A(0,e.endorsements-1)end
elseif ak=='negotiate'then
if ai<=60 then
a.cash=a.cash+P(k.reward*0.5)k.stage='done';k.outcome='negotiated'else
k.outcome='talks_failed'return true,k.outcome
end
elseif ak=='nonlethal'then
if ai<=15-P(bS/8)then
a.health=0;a.alive=false;a.deathCause='violence'k.stage='done';k.outcome='hero_died'if b.EduLaw then b.EduLaw.checkDeathBio()end
return true,k.outcome
else
a.cash=a.cash+k.reward
a.health=A(5,a.health-12)
e.endorsements=(e.endorsements or 0)+1
k.stage='done';k.outcome='completed_nonlethal'end
elseif ak=='confirm_kill'and k.stage=='confirm_kill'then
if ai<=18-P(bS/8)then
a.health=0;a.alive=false;a.deathCause='violence'k.stage='done';k.outcome='hero_died'
if b.EduLaw then b.EduLaw.checkDeathBio()end
return true,k.outcome
else
e.removeDeadNpc(k.targetNpc)a.cash=a.cash+k.reward
a.stress=M((a.stress or 0)+25,0,100)e.endorsements=(e.endorsements or 0)+1
k.stage='done';k.outcome='target_killed'
end
else
return false
end
if k.stage=='done'and ak~='abort'and a.alive then
local cA=(b.EduLaw and b.EduLaw.arrestChance(j,ak=='confirm_kill'and 32 or 16))or 30
local cy=bs or aD(k.id*37,(b.elapsed or 0)+707,100)if cy<=A(6,cA-P(bS/5))and b.EduLaw then
b.EduLaw.openCase(k.cid,ak=='confirm_kill'and d(false,'Violent felony')or d(false,'Assault & raid'),120,ak=='confirm_kill'and 60 or 21,3)k.outcome=k.outcome..'+arrested'end
end
return true,k.outcome
end)end
local function di(a,G)
for u,t in ipairs(e.bets)do
if t.status=='open'and(b.elapsed or 0)>=t.matchDay then e.settleBet(t)end
end
e.betNet4w=P((e.betNet4w or 0)*0.75)for u,g in ipairs(e.contracts)do
if g.status=='active'then
e.accrueContractWeek(g)if g.role=='lender'then
g.partyCash=(g.partyCash or 0)+6+b.rollHero(10)local R=H(g.partyCash,12,g.principal+g.interestAcc)if R>0 and b.rollHero(100)<=75 then
e.applyContractPayment(g,R)if G then G.earned=(G.earned or 0)+R end
end
elseif(b.elapsed or 0)>=g.dueDay then
local bv=H(g.principal+g.interestAcc,A(10,P((g.principal+g.interestAcc)*0.25)))g.dueDay=(b.elapsed or 0)+7
if a.cash>=bv then e.applyContractPayment(g,bv)else
g.late=(g.late or 0)+1
a.stress=M((a.stress or 0)+10,0,100)local al
if g.late>=3 and b.rollHero(100)<=60 then
a.health=A(5,a.health-18);g.interestAcc=g.interestAcc+6
al=d(false,'The lenders came in person: you were beaten and $6 was added.')else
al=d(false,'Private debt is overdue: $')..bv..d(false,' due, no money.')
end
b.log(d(false,'Debt'),al)if G then G.stopReason=al end
end
end
end
end
for o=#e.contracts,1,-1 do if e.contracts[o].status~='active'then table.remove(e.contracts,o)end end
if e.rank>=2 and a.alive then
local bz=e.rank==2 and 12 or e.rank==3 and 30 or 70
a.cash=a.cash+bz;e.orgTreasury=e.orgTreasury+bz
if G then G.earned=(G.earned or 0)+bz end
local co=P((b.elapsed or 0)/7)if e.rank==4 and co-(e.lastVoteWeek or 0)>=(x.cfg.mafiaTermWeeks or 13)then
e.lastVoteWeek=co
local j=m.Cities()[e.orgCid]
local p=A(2,#e.orgCitiesInCountry(j and j.country or 1))local be=0
for u=1,p do if b.rollHero(100)<=52+H(20,e.endorsements)then be=be+1 end end
local u,aL=e.runUnionVote(be,p-be)local al=aL=='kept'and d(false,'The union confirmed you as country boss.')or d(false,'The union chose another boss. The treasury went to the successor.')
b.log(d(false,'Union'),al)if G then G.stopReason=al end
end
end
end
local function cS()local a=b.person;local f=m.S(b.hero);local j=m.city(b.hero)if f and j and j.ghost then f=nil end
b.header(d(false,'Club and underworld'))b.tabs({d(false,'Betting'),d(false,'Loans'),d(false,'Syndicate')})
if b.filter==1 then
local aF=b.EduLaw and b.EduLaw.countryLaw(m.C(b.hero))local bp=(b.elapsed or 0)<e.selfBanUntil
b.text(16,210,d(false,'Recent weeks: ')..b.dollars(e.betNet4w)..(bp and(d(false,' · ban ')..(e.selfBanUntil-b.elapsed)..d(false,' d'))or''),448,18)
local h=240
if e.lastBetMsg then h=b.wrap(e.lastBetMsg,h,444,24,2)+8 end
if f then
if not bp then
for u,aW in ipairs({5,20})do
b.btn(aW==5 and 8 or 244,h,228,60,d(false,'Bet $')..aW,function()if not b.Week.spend(30)then return end
local F,t=e.placeBet(f,aW,24)
if not F then b.err=t else e.settleBet(t)end
end)end
b.text(16,h+66,d(false,'A win pays 2.4 to 1, the odds are about 36 in 100.'),448,16)h=h+94
end
b.btn(8,h,464,58,d(false,'Evening at the counter · $7, 3 h, 9 energy'),function()
if e.lastEveningDay==b.elapsed then b.err=d(false,'You already worked there today.');return end
if a.energy<15 then b.err=d(false,'You need at least 15 energy.');return end
if b.Week.spend(180)then
e.lastEveningDay=b.elapsed
a.cash=a.cash+7;a.energy=a.energy-9
e.lastBetMsg=d(false,'Evening at the counter: +$7.')end
end)h=h+66
local cD=e.bookie
if not cD then
b.btn(8,h,464,58,d(false,'Open your own office · $220'),function()
if not aF or aF.betRule~=0 then b.Ward.choose(6);return end
b.confirm(d(false,'Open a bookmaker office?'),aF and aF.betRule==0 and d(false,'Betting is legal in this country.')or d(false,'This is illegal here: a raid is possible every week.'),function()
local F,k=e.openBookie(f,aF and aF.betRule==0,60)if F then b.open('business',1)else b.err=k end
end,d(false,'Open'))end)else
b.btn(8,h,464,58,d(false,'Manage your office'),function()b.open('business',1)end)end
if not bp then
b.btn(8,h+66,464,54,d(false,'Ban myself from betting for 28 days'),function()x.tx(function()e.selfBanUntil=(b.elapsed or 0)+28 end)end)end
end
elseif b.filter==2 then
local ae={}for u,g in ipairs(e.contracts)do if g.status=='active'then ae[#ae+1]=g end end
local h=208
if#ae==0 then h=b.wrap(d(false,'No active contracts. Private loans ask for no papers, and nobody forgives them.'),h+4,444,24)+8 end
for u,g in ipairs(ae)do
b.card(8,h,464,102)b.bold(16,h+6,g.party..' · '..(g.role=='lender'and d(false,'owes you $')or d(false,'you owe $'))..(g.principal+g.interestAcc),444,19)b.text(16,h+30,d(false,'per week +$')..g.wkFee..(g.role=='borrower'and(d(false,' · due in ')..A(0,g.dueDay-(b.elapsed or 0))..d(false,' d'))or''),444,16)
if g.role=='lender'then
b.btn(14,h+52,110,44,d(false,'Talk'),function()e.resolveOverdue(g,'negotiate')end)b.btn(128,h+52,110,44,d(false,'Court $10'),function()e.resolveOverdue(g,'court')end)b.btn(242,h+52,110,44,d(false,'Forgive'),function()e.resolveOverdue(g,'forgive')end)
b.btn(356,h+52,110,44,d(false,'Threaten'),function()e.resolveOverdue(g,'intimidate')end)else
local ba=g.principal+g.interestAcc
b.btn(14,h+52,224,44,d(false,'Pay $')..H(20,ba),function()local F,k=e.applyContractPayment(g,H(20,ba));b.err=not F and k or nil end)
b.btn(242,h+52,224,44,d(false,'Pay off: $')..ba,function()local F,k=e.applyContractPayment(g,ba);b.err=not F and k or nil end)end
h=h+110
end
if f and#ae<3 then
b.btn(8,h,464,58,d(false,'Lend the baker $60 for $3 a week'),function()
local F,k=e.createPrivateLoan('lender',d(false,'Baker'),f,60,3,23);b.err=not F and k or nil
end)b.btn(8,h+66,464,58,d(false,'Borrow $50 for $4 a week'),function()b.confirm(d(false,'Take a private loan?'),d(false,'You get $50. The debt grows $4 a week and a quarter is collected weekly. After three misses they come in person.'),function()
local F,k=e.createPrivateLoan('borrower',d(false,'Private lender'),f,50,4,200);b.err=not F and k or nil
end,d(false,'Take it'))end)end
else
b.bold(16,210,e.rankTitle(),448,21)if e.rank>0 then b.text(16,238,d(false,'Missions done: ')..e.endorsements..d(false,' · treasury ')..b.dollars(e.orgTreasury),448,17)end
local k=e.mission
if k and k.stage~='done'then
local h=b.wrap(d(false,'Mission: ')..k.targetNpc..d(false,'. Pay $')..k.reward..d(false,'. You may die here yourself or end up in court.'),270,444,24)
if k.stage=='confirm_kill'then
h=b.wrap(d(false,'This cannot be undone: the person is gone for good.'),h+8,444,24)b.btn(8,h+16,464,64,d(false,'Step back'),function()e.resolveMission('cancel_kill')end)
b.btn(8,h+90,464,64,d(false,'Confirm the killing'),function()e.resolveMission('confirm_kill')end)else
local D={{d(false,'Refuse'),'abort'},{d(false,'Negotiate'),'negotiate'},{d(false,'Do it without blood'),'nonlethal'},{d(false,'Kill...'),'ask_kill'}}
for z,bL in ipairs(D)do
b.btn(8,h+16+(z-1)*68,464,60,bL[1],function()e.resolveMission(bL[2])local bD=e.mission
if bD and bL[2]~='ask_kill'and a.alive then
b.err=({aborted=d(false,'You refused.'),negotiated=d(false,'Settled: half the pay is yours.'),talks_failed=d(false,'Talks failed. Decide again.'),completed_nonlethal=d(false,'Done. You were paid.')})[(bD.outcome or''):gsub('%+arrested','')]or b.err
if(bD.outcome or''):find('arrested',1,true)then b.err=d(false,'You were detained: a trial is set.')end
end
end)end
end
elseif f then
local ag=7-((b.elapsed or 0)-e.lastMissionDay)b.btn(8,276,464,62,ag>0 and(d(false,'No missions, come back in ')..ag..d(false,' d'))or d(false,'Take a dangerous mission · 4 h, 20 energy'),function()
if ag>0 then return end
if a.energy<25 then b.err=d(false,'You need at least 25 energy.');return end
if b.Week.spend(240)then a.energy=a.energy-20;e.startMission(f)end
end)if e.rank==0 then
b.btn(8,346,464,62,d(false,'Join the city group'),function()
b.confirm(d(false,'Join the group?'),d(false,'You will get missions and later a share. Police and neighbours will notice: friends trust you less.'),function()
e.joinOrganization(f)for u,g in ipairs(Z.contacts)do if g.cid==f then g.trust=A(0,(g.trust or 0)-8)end end
end,d(false,'Join'))end)else
local F,a0=e.canPromote()b.btn(8,346,464,62,d(false,'Ask for the next rank'),function()
if not F then b.err=a0;return end
local bu,cU=e.promoteRank();b.err=not bu and cU or nil
end)if not F then b.text(16,416,a0,448,17)end
end
end
end
b.bottom(b.go(f and'place'or'deals'))end
function e.pack()local ay,ac,bt={},{},{}for u,t in ipairs(e.bets)do
ay[#ay+1]=table.concat({t.id,t.cid,t.stake,t.odds10,t.matchDay,t.status},':')end
for u,g in ipairs(e.contracts)do
ac[#ac+1]=table.concat({g.id,g.role,a8(g.party),g.cid,g.principal,g.interestAcc,g.wkFee,g.dueDay,g.partyCash,g.status},':')end
for o in pairs(e.deadNpcs)do bt[#bt+1]=a8(o)end
local k=e.mission
local c4=k and table.concat({k.id,k.cid,a8(k.targetNpc),k.reward,k.stage,a8(k.outcome or'')},':')or''return table.concat({e.nextCid,e.rank,e.orgCid,e.endorsements,e.orgTreasury,e.betNet4w,e.selfBanUntil
},':')..'|'..table.concat(ay,',')..'|'..table.concat(ac,',')..'|'..table.concat(bt,',')..'|'..c4
end
function e.unpack(bM)e.bets,e.contracts,e.deadNpcs,e.mission={},{},{},nil
e.bookie,e.lastVoteWeek,e.lastMissionDay,e.lastEveningDay,e.lastBetMsg,e.betSeq=nil,0,-99,-1,nil,0
e.nextCid,e.rank,e.orgCid,e.endorsements,e.orgTreasury,e.betNet4w,e.selfBanUntil=1,0,0,0,0,0,0
if not bM or bM==''then return end
local b4,cE,cJ,cM,bE=bM:match('^([^|]*)|([^|]*)|([^|]*)|([^|]*)|(.*)$')if b4 then
local r={}for q in(b4..':'):gmatch('([^:]*):')do r[#r+1]=tonumber(q)or 0 end
e.nextCid,e.rank,e.orgCid,e.endorsements,e.orgTreasury,e.betNet4w,e.selfBanUntil=r[1],r[2],r[3],r[4],r[5],r[6],r[7]end
for aY in(cE or''):gmatch('[^,]+')do
local C,f,aW,c8,c2,dj=aY:match('^(%d+):(%d+):(%d+):(%d+):(%d+):([^:]+)$')
if C then e.bets[#e.bets+1]={id=tonumber(C),cid=tonumber(f),stake=tonumber(aW),odds10=tonumber(c8),matchDay=tonumber(c2),status=dj}end
end
for aY in(cJ or''):gmatch('[^,]+')do
local a={};for q in(aY..':'):gmatch('([^:]*):')do a[#a+1]=q end
if#a>=10 then
e.contracts[#e.contracts+1]={id=tonumber(a[1]),role=a[2],party=bh(a[3]),cid=tonumber(a[4]),principal=tonumber(a[5]),interestAcc=tonumber(a[6]),wkFee=tonumber(a[7]),dueDay=tonumber(a[8]),partyCash=tonumber(a[9]),status=a[10],}end
end
for aY in(cM or''):gmatch('[^,]+')do e.deadNpcs[bh(aY)]=true end
if bE and bE~=''then
local a={};for q in(bE..':'):gmatch('([^:]*):')do a[#a+1]=q end
if#a>=6 then
e.mission={id=tonumber(a[1]),cid=tonumber(a[2]),targetNpc=bh(a[3]),reward=tonumber(a[4]),stage=a[5],outcome=bh(a[6])}
end
end
end
b.Under=e
x.reg('underworld',{placeBet=e.placeBet,settleBet=e.settleBet,createPrivateLoan=e.createPrivateLoan,accrueContractWeek=e.accrueContractWeek,applyContractPayment=e.applyContractPayment,promoteRank=e.promoteRank,
runUnionVote=e.runUnionVote,startMission=e.startMission,resolveMission=e.resolveMission,morning=function(a,G)if e.mission and e.mission.stage~='done'and G then
G.stopReason=d(false,'Dangerous mission requires your decision!')
end
end,week_end=di,extra=function()local b8={}for u,g in ipairs(e.contracts)do b8[g.id]=g.late end
return{b=e.bookie,v=e.lastVoteWeek,m=e.lastMissionDay,e=e.lastEveningDay,s=e.betSeq,late=b8}end,setExtra=function(q)
e.bookie,e.lastVoteWeek,e.lastMissionDay=q.b,q.v or 0,q.m or-99
e.lastEveningDay,e.betSeq=q.e or-1,q.s or 0
for u,g in ipairs(e.contracts)do g.late=q.late and q.late[g.id]or 0 end
end,pack=e.pack,unpack=e.unpack,deal_cards=function(ab)
for u,g in ipairs(e.contracts)do
if g.status=='active'then
ab[#ab+1]={d(false,'Contract #')..g.id..': $'..(g.principal+g.interestAcc),function()b.open('underworld',2)end}break
end
end
if e.mission and e.mission.stage~='done'then
ab[#ab+1]={d(false,'URGENT: Dangerous mission'),function()b.open('underworld',3)end}
end
end,screens={underworld=cS},})
end
do
local b=x.V
local P,bY,H,A,ao,M=x.math.fl,x.math.abs,x.math.min,x.math.max,x.math.round,x.math.clamp
local d=b.L
local m,V,Z,E,Y=b.World,b.Civic,b.Know,b.Hero,b.Items
local i={origin=1,s=nil,pending=false,
goal=0,goalDone=false,mods={},}local s={list={},pending=nil,next=25,news=nil}b.Story,b.Events=i,s
local O
local function v(X)return X and d(X[1],X[2])or''end
local function bT(j)return(j.d and(j.d.care+j.d.clean+j.d.safe)or 10)+(j.class or 1)*6+(j.now or 0)*2 end
local function bd(aa,dg)local ax,ay
for u,C in ipairs(aa)do
local c=dg(m.Cities()[C],C)if c and(not ay or c>ay)then ax,ay=C,c end
end
return ax
end
local function cm(aa)return bd(aa,function(j)return j.class==1 and 100-bT(j)-(j.now or 0)*10 or nil end)end
local function bN(aa)return bd(aa,function(j)return bT(j)end)end
local function db(aa)return bd(aa,function(j)return j.class>=2 and 100-bT(j)or nil end)end
local function c3(aa)return bd(aa,function(j)return(j.now or 0)*10-(j.d and j.d.clean or 5)end)end
local function an(f,c7,ch)local g=m.Cities()[f]local dw,dy=m.xy(g.cells[1])local B={}for C,j in ipairs(m.Cities())do
if C~=f and not j.ghost and(not j.roadNet or j.roadNet==g.roadNet)and(not ch or ch(j))then
local dx,dz=m.xy(j.cells[1])B[#B+1]={C,bY(dw-dx)+bY(dy-dz)}
end
end
table.sort(B,function(r,t)if r[2]==t[2]then return r[1]<t[1]end;return r[2]<t[2]end)local y=B[H(c7 or 1,#B)]return y and y[1]or f
end
local function av(f,k)k.cid=f;i.mods[#i.mods+1]=k;return k end
local function L(bO,bw,aM,f,dp)local g=Z.addContact(d(bO,bw),aM,f,0);g.trust=dp;return g end
local function ci(dk,bO,bw)b.log(dk,d(bO,bw))end
local aq={{id='plain',story='letter',t={false,'An ordinary life'},d={false,'Home town, a little money, no secrets'}},{id='village',story='road',native=true,pick=cm,t={false,'A forgotten village'},
d={false,'No clinic, no work, $6 in your pocket'},go=function(a)a.cash,a.bagType,a.rations,a.edu,a.familyTier,a.meds=6,0,4,1,1,0
E.gainCraft(a,8,14);a.housing,a.homeCid='relatives',a.home
end},{id='ruins',story='rebuild',native=true,pick=db,t={false,'A town in ruins'},
d={false,'One house survived the disaster: yours'},go=function(a,f)a.cash,a.rations,a.noKin=16,3,true
av(f,{clean=-7,care=-7,safe=-5,econ=-40,left=260,total=260,ruin=1})if b.Past then b.Past.makeRuin(f);V.economy()end
Y.ownedHome[f]={cond=2,upkeep=4,tenant=false,rentRate=20}E.gainCraft(a,4,8)end},{id='lame',story='own_way',pick=bN,t={false,'Rich town, a lame leg'},d={false,'You have money, but every step is harder'},
go=function(a)a.cash=110;a.traits.lame=true;Y.bag[15]=1;a.stats[6]=H(10,a.stats[6]+1)end},{id='face',story='own_way',pick=bN,t={false,'Rich town, a burned face'},d={false,'People stare and offices do not call back'},
go=function(a)a.cash=95;a.traits.scar=true;a.stats[2]=H(10,a.stats[2]+1)end},{id='lungs',story='own_way',pick=c3,t={false,'Weak lungs'},d={false,'The doctor tells you to leave the factory smoke'},
go=function(a)a.cash=58;a.traits.lungs=true;a.meds=2;a.health=78;a.chronic=1 end},{id='deaf',story='own_way',native=true,t={false,'Deafness'},d={false,"A craftsman's hands and silence around"},go=function(a,f)a.cash=40;a.traits.deaf=true;E.gainCraft(a,7,26)
L('Мастер Аким','Master Akim',d(false,'watchmaker, knows signs'),f,48)end},{id='debt',story='debt',native=true,t={false,'A family debt'},d={false,'Your father left a name and a $180 debt'},
go=function(a,f)a.cash=24;a.familyTier=1
b.EduLaw.loans[1]={id=1,country=m.Cities()[f].country,principal=180,rate=0.12,accruedInt=0,weeklyPay=5,nextDueDay=14,stage=0,kind='family'}end},{id='prison',story='second',t={false,'After prison'},
d={false,'Freedom, $11 and a record everyone sees'},go=function(a,f)a.cash,a.traits.record,a.noKin,a.housing,a.homeCid=11,true,true,'none',0
a.stats[1]=H(10,a.stats[1]+1);a.tent=true;a.rations=3
L('Гриша Сиплый','Hoarse Gregory',d(false,'former cellmate'),f,40)
end},{id='heir',story='house',t={false,'The inheritance'},d={false,'A strange town and a house about to collapse'},go=function(a,f)a.cash,a.noKin=20,true
Y.ownedHome[f]={cond=1,upkeep=6,tenant=false,rentRate=30}
end},{id='refugee',story='stranger',foreign=true,t={false,'A refugee'},d={false,'A foreign country, no family, no friends'},go=function(a)a.cash,a.traits.foreign,a.noKin,a.housing,a.homeCid=9,true,true,'none',0
a.tent,a.rations=true,4;a.stats[2]=H(10,a.stats[2]+1)end},{id='orphan',story='sibling',t={false,'An orphan seeks a sister'},d={false,'You were parted in an orphanage long ago'},go=function(a)a.cash,a.noKin,a.familyTier,a.housing,a.homeCid=19,true,1,'none',0 end},
{id='soldier',story='comrade',t={false,'A soldier after the war'},d={false,'A kitbag, shell shock and a letter not yours'},go=function(a,f)a.cash,a.bagType,a.rations,a.chronic,a.stress,a.health=22,3,5,1,38,80
a.stats[1],a.stats[2]=H(10,a.stats[1]+1),H(10,a.stats[2]+1);a.tent=true;a.traits.shell=true
end},{id='sailor',story='shore',t={false,'A sailor ashore'},d={false,'The ship was scrapped and land feels strange'},
go=function(a,f)a.cash,a.noKin,a.housing,a.homeCid,a.bagType=46,true,'none',0,2
E.gainCraft(a,6,16);E.gainCraft(a,4,8)L('Боцман Рябой','Pockmarked Boatswain',d(false,'from your ship'),f,42)end},{id='outcast',story='will',native=true,pick=bN,t={false,'The disinherited'},
d={false,'A rich family, a shut door, one good suit'},go=function(a)a.cash,a.familyTier,a.noKin,a.outcast,a.edu=14,3,true,true,A(3,a.edu or 1);a.housing,a.homeCid='none',0;a.stats[5]=H(10,a.stats[5]+1)end},
{id='artist',story='canvas',t={false,'A penniless artist'},d={false,'One good painting, and a creditor has it'},go=function(a)a.cash,a.familyTier,a.rations=12,1,1;a.stats[6]=H(10,a.stats[6]+2);a.mood=60;E.gainCraft(a,5,18)end},
{id='exile',story='exile',foreign=true,t={false,'An exile'},d={false,'Deported for an article. Report on Fridays'},go=function(a)a.cash,a.traits.foreign,a.traits.record,a.noKin,a.housing,a.homeCid=30,true,true,true,'none',0
a.edu=A(3,a.edu or 1);E.gainCraft(a,15,20);a.rations=3
end},{id='farmer',story='land',native=true,pick=cm,t={false,'Mortgaged land'},d={false,'A house, a field, a cow and $140 owed'},go=function(a,f)
a.cash,a.rations,a.familyTier,a.noKin=18,6,1,true
E.gainCraft(a,8,24)Y.ownedHome[f]={cond=5,upkeep=4,tenant=false,rentRate=15,up={garden=1}}b.EduLaw.loans[1]={id=1,country=m.Cities()[f].country,principal=140,rate=0.12,accruedInt=0,weeklyPay=4,nextDueDay=21,stage=0,kind='family'}
end},}i.ORIGINS=aq
function i.originTitle(z)return v(aq[z or i.origin].t)end
local bX={lame={{false,'Limp'},{false,'Steps cost half as much again, carry 4 kg less. A cane, transport and desk work help.'}},
scar={{false,'Facial burns'},{false,'Offices and shops hesitate until you have half a year of work. A suit, skill and friends help.'}},lungs={{false,'Weak lungs'},{false,'Health capped at 90, more illness. A clean town, a warm coat and a roof help.'}},
deaf={{false,'Deafness'},{false,'Talks bring people closer more slowly. A hearing aid helps (from 1930).'}},shell={{false,'Shell shock'},{false,'Stress grows a little every day. People, rest and a story lived to its end help.'}},
record={{false,'Criminal record'},{false,'Hiring is harder until you have 26 weeks of work.'}},foreign={{false,'Foreigner'},{false,'Trust grows more slowly for the first 26 weeks of work.'}},
}function i.traitLines(a)local B={}for u,o in ipairs({'lame','scar','lungs','deaf','shell','record','foreign'})do
if a.traits and a.traits[o]then B[#B+1]={v(bX[o][1]),v(bX[o][2])}end
end
return B
end
function i.trustGain(a,p)if a.traits and((a.traits.deaf and not Y.hasItem(16))or(a.traits.foreign and(a.weeksExp or 0)<26))then return A(1,P(p*0.6))end
return p
end
local function S(f)return m.S(b.hero)==f end
local function R(a,p)if a.cash<p then b.err=d(false,'Not enough money: ')..b.dollars(p);return false end
a.cash=a.cash-p;return true
end
local function bI(f)return Y.ownedHome[f]end
local function ap(a,c,du)return(a.weeksExp or 0)-(c.wk or 0)>=du end
local function w(a,p)a.stress=M((a.stress or 0)-p,0,100);a.mood=M((a.mood or 60)+p,0,100)end
local function N(f,p)if b.Politics then b.Politics.addFame(f,p)end end
local function a9()
local bP=0
for u,aC in ipairs(b.EduLaw and b.EduLaw.loans or{})do if aC.kind=='family'then bP=bP+aC.principal+aC.accruedInt end end
return bP
end
local am={{{false,'Go on'}}}local aR={letter={t={false,'An old promissory note'},{x={false,
"In your father's drawer you found a note: a man called Savva from {c} borrowed money twenty years ago and never returned it. The paper is yellow, but the signature is clear."},o={{{false,'Visit him one day'}}},aim={false,'Travel to {c}'},
start=function(c,f)c.cid=an(f,2)end,done=function(a,c)return S(c.cid)end},{x={false,'Savva is an old man with flour up to his elbows: he runs a tiny bakery. He read the note, sat down and was silent for a long time. "Your father saved us," he said.'},
o={{{false,'Take $30, all he has'},function(a)a.cash=a.cash+30 end},{{false,'Forgive the debt'},function(a,c)L('Савва','Savva',d(false,'baker'),c.cid,62);a.hasRec=true;w(a,10);c.n=1 end},{{false,'Ask to be taught a trade'},function(a,c)L('Савва','Savva',d(false,'baker'),c.cid,45);E.gainCraft(a,9,10);E.gainCraft(a,8,6);c.n=2 end}},
aim={false,'Live your own life for two more months'},done=function(a,c)return b.elapsed-c.day>=60 end},{x={false,
'A letter from {c}. Savva writes in large letters: the bakery has grown, and your family name is on the sign now. There is money in the envelope.'},o={{{false,'Keep the letter'},function(a,c)a.cash=a.cash+(c.n==1 and 70 or c.n==2 and 45 or 12);w(a,15)end}}}},
road={t={false,'The road out'},{x={false,'Your grandmother says people leave this place only once. There is no doctor and no shop here, and {c} is a day away. You need at least $25 for the road and the first week.'},
o=am,aim={false,'Save $25: farm work or odd jobs'},start=function(c,f)c.home=f;c.cid=an(f,1,function(j)return j.class>=2 end)end,done=function(a)return a.cash>=25 end},{x={false,
'You have the money. In the evening a neighbour came: the village wants to dig a well, and $20 and hands are missing. "If you go, we will understand," he said.'},o={{{false,'Give $20 for the well'},function(a,c)if not R(a,20)then return false end
av(c.home,{clean=3,care=1,left=1,total=0});V.refresh();N(c.home,20);a.energy=A(5,a.energy-20);c.n=1;w(a,10)ci(d(false,'Well'),'Деревня получила чистую воду.','The village has clean water now.')end},{{false,'Keep the money and go'}}},
aim={false,'Reach {c}'},done=function(a,c)return S(c.cid)end},{x={false,
'{c}. Noise, shop signs, nobody says hello. No one knows whose child you are. You can become anyone, but first you need a corner under a roof.'},o=am,aim={false,'Rent a place and work four weeks'},done=function(a,c)return Y.lease~=nil and ap(a,c,4)end},
{x={false,'A letter from the village. Grandmother asks you not for money but for a visit. Below, in another hand: "The young ones ask how you did it."'},
o={{{false,'Invite the young ones'},function(a,c)L('Земляк Тихон','Tikhon from home',d(false,'followed you'),c.cid,58);w(a,12)end},{{false,'Send $15 home'},function(a,c)if not R(a,15)then return false end;N(c.home,15);w(a,18)end}}}},
rebuild={t={false,'Raise the town'},{x={false,'Half the streets are rubble. The wells are filled in, the doctor has gone, and at night one lamp burns: yours. People sleep in cellars and look at your house. If it stands, others can.'},
o={{{false,'Clear rubble with everyone'},function(a,c)a.energy=A(5,a.energy-25);N(c.home,8)end}},start=function(c,f)c.home=f;c.cid=f end,aim={false,'Work here for 3 weeks or repair your house to 4/10'},
done=function(a,c)local T=bI(c.home);return ap(a,c,3)or(T and T.cond>=4)end},{x={false,'People gathered in the square. There is money for one thing only, and they argue until they shout. Then everyone falls silent and turns to you.'},
o={{{false,'Wells and rubbish ($15 of yours)'},function(a,c)if not R(a,15)then return false end;av(c.home,{clean=4,econ=6,left=1,total=0});V.refresh();N(c.home,15)end},{{false,'A clinic in the school ($15 of yours)'},function(a,c)if not R(a,15)then return false end;av(c.home,{care=4,econ=6,left=1,total=0});V.refresh();N(c.home,15)end},
{{false,'A night watch ($5 of yours)'},function(a,c)if not R(a,5)then return false end;av(c.home,{safe=4,econ=6,left=1,total=0});V.refresh();N(c.home,12);a.stress=M(a.stress+8,0,100)end}},aim={false,'Live here for half a year'},done=function(a,c)return b.elapsed-c.day>=150 and S(c.home)end},
{x={false,'A shop opened on the corner. Not an aid store, but a real shop with prices and a grumpy owner. They call you to the town hall: "Someone has to lead. We will sign for you."'},
o={{{false,'Agree and prepare for the election'},function(a,c)N(c.home,35);a.hasRec=true end},{{false,'Refuse: your own house is enough'},function(a)w(a,20)end}}}},own_way={t={false,'Your own way'},
{x={false,'You are used to it: people see the ailment first and you second. A small notice in the paper: in {c} craftsmen and clerks with injuries run a workshop together. They need hands and heads.'},
o={{{false,'Remember the address'}}},aim={false,'Travel to {c}'},start=function(c,f)c.cid=an(f,1,function(j)return j.class>=2 or(j.now or 0)>0 end)end,done=function(a,c)return S(c.cid)end},{x={false,
'The workshop is noisy. Nobody pities you or looks away. Vera, the elder, shows the shelves: "What do you want? A craft, a thing that makes the day easier, or people you can come to?"'},o={{{false,'A craft: learn from the masters'},function(a)E.gainCraft(a,7,14);E.gainCraft(a,11,10)end},
{{false,'A thing ($10 for materials)'},function(a)if not R(a,10)then return false end
local C=a.traits.lame and 15 or a.traits.deaf and 16 or a.traits.lungs and 17 or 4
Y.bag[C]=1
ci(d(false,'Workshop'),'Вам сделали: '..Y.def(C)[2]..'.','They made you: '..Y.def(C)[3]..'.')
end},{{false,'People'},function(a,c)L('Вера из артели','Vera of the workshop',d(false,'elder'),c.cid,64);a.hasRec=true;w(a,10)end}},aim={false,'Work 12 weeks at any job'},done=function(a,c)return ap(a,c,12)end},
{x={false,'A boy of about sixteen stopped you in the street. He has the same trouble and looks at you as if you knew the answer. "They hired you. How?"'},
o={{{false,'Tell him honestly and help'},function(a)local g=m.S(b.hero)or a.startCid;L('Ученик Мишка','Misha the pupil',d(false,'your pupil'),g,60);N(g,12);w(a,20)end},{{false,'Give him the address'},function(a)w(a,10)end}}}},
debt={t={false,"Father's debt"},{x={false,'Your father left you a name, a hat with a hole and a $180 debt. Lazar the creditor is not cruel, he simply counts. "Five dollars a week," he said, "and we might even become friends."'},
o=am,aim={false,'Bring the debt down to $90 (Bank tab)'},start=function(c,f)c.cid=f end,done=function()return a9()<=90 end},{x={false,
'Lazar came himself. "Half. I respect that. There is a way to close the rest in one evening: carry a suitcase and do not ask what is in it."'},o={{{false,'Carry the suitcase (risk of court)'},function(a,c)for u,aC in ipairs(b.EduLaw.loans)do if aC.kind=='family'then aC.principal,aC.accruedInt=0,0 end end
if b.rollHero(100)<=40 then b.EduLaw.openCase(c.cid,d(false,'Carrying stolen goods'),70,14,3);b.err=d(false,'A patrol stopped you at the station. A trial is set.')else b.err=d(false,'The debt is closed. You never learned what was inside.')end
end},{{false,'Refuse and keep paying'},function(a)w(a,5);a.hasRec=true end}},aim={false,'Pay the debt off'},done=function()return a9()<=0 end},{x={false,
"Lazar returned the paper. On the back, in your father's hand: \"Not for cards. For medicine for the little one. They will understand.\" The little one was you."},o={{{false,'Keep the paper'},function(a,c)w(a,30);L('Лазарь','Lazar',d(false,'former creditor'),c.cid,60)end}}}},
comrade={t={false,"A comrade's letter"},{x={false,'There is a letter in the lining of your kitbag. Andrew gave it to you on the last night: "If anything happens, take it yourself. Do not trust the post." The envelope says {c}, with no street or house.'},
o={{{false,'Deliver it'}},{{false,'Read it first'},function(a,c)c.n=1;a.stress=M(a.stress+8,0,100)end}},start=function(c,f)c.cid=an(f,2)end,aim={false,'Travel to {c}'},done=function(a,c)return S(c.cid)end},
{x={false,'The postman knew the address. A woman with flour on her hands opened the door and understood everything from your coat. A boy with Andrew\'s eyes hides behind her. There had been no letters for two years.'},
o={{{false,'Give the letter and tell the truth'},function(a,c)L('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(false,'bakes bread'),c.cid,58);w(a,12);c.n=2 end},{{false,'Say he died a hero'},function(a,c)L('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(false,'bakes bread'),c.cid,48);a.stress=M(a.stress+6,0,100)end},
{{false,'Leave the letter and $15'},function(a,c)if not R(a,15)then return false end;L('Марфа, вдова Андрея','Martha, Andrew\'s widow',d(false,'bakes bread'),c.cid,52);w(a,6)end}},aim={false,'Return to peaceful life: work 8 weeks'},done=function(a,c)return ap(a,c,8)end},
{x={false,'For the first time the silence did not wake you. In the morning there is a parcel: a loaf and a lined page. The boy writes that he will build bridges one day and asks whether you and his father were ever on a bridge.'},
o={{{false,'Write all you remember'},function(a)a.traits.shell=nil;a.chronic=0;w(a,25)end},{{false,'Send a drawing set · $8'},function(a)if not R(a,8)then return false end;a.traits.shell=nil;w(a,22);a.hasRec=true end}}}},
shore={t={false,'The shore'},{x={false,'The ground does not sway, and that makes you sick. "That is it, we have arrived," says the boatswain. "Now learn to live where the house stands still." The office gave you your pay and the address of a doss-house.'},
o=am,start=function(c,f)c.cid=an(f,2)end,aim={false,'Rent a place and work 4 weeks'},done=function(a,c)return Y.lease~=nil and ap(a,c,4)end},{x={false,
'The boatswain brought news that smells of tar: your "Seagull" is in {c}. They did not scrap her! She is laid up, and they want people who know the engine.'},o={{{false,'Go and see'}},{{false,'Let it lie'},function(a)a.stress=M(a.stress+5,0,100)end}},aim={false,'Travel to {c}'},done=function(a,c)return S(c.cid)end},
{x={false,'The "Seagull" is rusty, strange and dear. The owner offers: send her to sea again or moor her at the quay for good and open a canteen. "You decide. You can hear her."'},
o={{{false,'To sea: take a share and let go'},function(a)a.cash=a.cash+65;w(a,10)end},{{false,'To the quay: the Seagull canteen'},function(a,c)L('Боцман Рябой','Pockmarked Boatswain',d(false,'cook at the Seagull'),c.cid,72);N(c.cid,25);a.cash=a.cash+20;w(a,20)end}}}},
will={t={false,'The shut door'},{x={false,
'Your father said it in front of guests, without raising his voice. Now you have a suit, good manners and no key. The old butler put bread in your pocket: "You will surprise them yet."'},o=am,start=function(c,f)c.cid=f end,aim={false,'Earn your own way: work 10 weeks'},done=function(a,c)return ap(a,c,10)end},
{x={false,'The butler waits at your gate. Your father is ill and lets nobody in. "He will not ask. But he has turned his chair to face the gates."'},
o={{{false,'Come'},function(a,c)c.n=1;w(a,6)end},{{false,'Write a letter'},function(a,c)c.n=2 end},{{false,'Stay away'},function(a,c)c.n=3;a.stress=M(a.stress+10,0,100)end}},aim={false,'Live two more months'},done=function(a,c)return b.elapsed-c.day>=60 end},
{x={false,'The notary took off his hat and wiped his glasses. The will was rewritten a day before the end. The house goes to the town as a hospital, and for you there is an envelope: "I saw you at the mill gate. You held your back straight. Forgive me. I did not know how else."'},
o={{{false,'Take the $150 and remember'},function(a)a.cash=a.cash+150;w(a,10)end},{{false,'Give the money to the hospital'},function(a,c)av(c.cid,{care=3,left=1,total=0});V.refresh();N(c.cid,35);a.hasRec=true;w(a,22)end}}}},
canvas={t={false,'The painting'},{x={false,'You have painted a hundred canvases and one picture. A creditor took it for a $12 debt. Now they say it hangs in a drawing room in {c}, and guests fall silent before it.'},
o={{{false,'See it once more'}}},start=function(c,f)c.cid=an(f,2,function(j)return j.class>=2 end)end,aim={false,'Travel to {c}'},done=function(a,c)return S(c.cid)end},{x={false,
'The lady of the house did not know the author. She offers three things: a portrait commission, a post as a drawing teacher, or the picture itself, but for $30.'},o={{{false,'Paint the portrait'},function(a,c)a.cash=a.cash+28;a.energy=A(5,a.energy-20);N(c.cid,8);c.n=1 end},
{{false,'Teach children to draw'},function(a,c)E.gainCraft(a,13,15);a.hasRec=true;c.n=2;w(a,8)end},{{false,'Buy the picture back · $30'},function(a,c)if not R(a,30)then return false end;c.n=3;w(a,18)end}},
aim={false,'Live half a year without giving up the brush'},done=function(a,c)return b.elapsed-c.day>=150 end},{x={false,
'The second picture came by itself, towards dawn. You stepped back to the door, looked and realised that you no longer ask whether it is good. A museum in the capital sent a man with a tape measure.'},o={{{false,'Sell it to the museum'},function(a)a.cash=a.cash+120;N(m.S(b.hero)or a.startCid,20);w(a,10)end},
{{false,'Hang it in the local hospital'},function(a)N(m.S(b.hero)or a.startCid,35);w(a,28)end}}}},exile={t={false,'Fridays abroad'},{x={false,
'One article earned you a suitcase and a foreign border. On Fridays you sign the book at the officer\'s desk. He yawns but keeps the book open.'},o={{{false,'Sign'}},{{false,'Sign and misspell his name'},function(a)w(a,6)end}},start=function(c,f)c.cid=f end,
aim={false,'Work 12 weeks'},done=function(a,c)return ap(a,c,12)end},{x={false,
'The officer put down his pen. "They ask us to print that you repent. Then you may go home. And our paper asks you to write why not. Then you stay for good."'},o={{{false,'Write the truth'},function(a,c)c.n=1;N(c.cid,25);a.traits.record=nil;E.gainCraft(a,15,8)end},
{{false,'Sign the repentance'},function(a,c)c.n=2;a.traits.record=nil;a.cash=a.cash+25;a.mood=A(0,a.mood-25)end},{{false,'Keep silent'},function(a,c)c.n=3;a.stress=M(a.stress+8,0,100)end}},aim={false,'Live here for half a year more'},done=function(a,c)return b.elapsed-c.day>=150 end},
{x={false,'On Friday you came out of habit. The book is shut and there is tea on top of it. "Sit down," says the officer. "No more signing. But do come. It is dull here without you."'},
o={{{false,'Stay: this is home now'},function(a,c)a.traits.foreign,a.traits.record=nil,nil;a.home=c.cid;L('Пристав Ганс','Officer Hans',d(false,'plays chess'),c.cid,60);w(a,22)end},{{false,'Ask for a visa home'},function(a)a.traits.record=nil;a.cash=a.cash+40;w(a,10)end}}}},
land={t={false,'The land'},{x={false,'The bank sent a paper with a seal: $140, or the field goes to auction. The cow looks as if she has read it. Grandfather used to say: "You do not sell land. You stand on it."'},
o=am,start=function(c,f)c.home=f;c.cid=an(f,1,function(j)return j.class>=2 end)end,aim={false,'Bring the debt down to $70 (Bank tab)'},done=function()return a9()<=70 end},{x={false,
'A man in clean boots came. A road will run through the field, and he will pay at once. The neighbours stand silently at the fence: if you give in, everyone will.'},o={{{false,'Sell a strip for $60'},function(a,c)a.cash=a.cash+60;c.n=1;N(c.home,-8)end},
{{false,'Bargain together with the neighbours'},function(a,c)c.n=2;a.energy=A(5,a.energy-15);N(c.home,20);a.cash=a.cash+25 end},{{false,'Refuse'},function(a,c)c.n=3;w(a,6)end}},aim={false,'Pay the debt off'},done=function()return a9()<=0 end},
{x={false,'You burned the sealed paper in the stove. In spring the same even row came up as in Grandfather\'s time. A neighbour\'s boy stands at the edge: "Will you teach me?"'},
o={{{false,'Teach him'},function(a,c)L('Сашка с межи','Sasha from next door',d(false,'your pupil'),c.home,60);E.gainCraft(a,8,10);w(a,22)end},{{false,'Start a cooperative'},function(a,c)av(c.home,{econ=8,care=1,left=1,total=0});V.refresh();N(c.home,30);a.hasRec=true end}}}},
legacy={t={false,'The name on the door'},{x={false,'The desk drawer is as it was: glasses, a comb, a squared notebook. Your name and year of birth are on the first page, and the rest is blank. It seems the notebook was waiting for you to go on.'},
o={{{false,'Write down the first day'},function(a)w(a,8)end},{{false,'Put the notebook back'},function(a,c)c.n=1 end}},start=function(c,f)c.cid=f end,aim={false,'Stand on your own feet: work 10 weeks'},done=function(a,c)return ap(a,c,10)end},
{x={false,'An old man stopped you in the street. "The same face. The same walk. I still owe your parent, I always meant to pay." He digs in his pocket and looks at you with hope.'},
o={{{false,'Take the money'},function(a)a.cash=a.cash+22 end},{{false,'Ask for a story instead'},function(a)w(a,16);a.hasRec=true end}},aim={false,'Live your own life for half a year'},done=function(a,c)return b.elapsed-c.day>=150 end},
{x={false,'The plate on the door has faded. The engraver asks which name to cut into the new one: the old, yours or both. There is room for two.'},
o={{{false,'Both names'},function(a,c)N(c.cid,12);w(a,25)end},{{false,'Only mine'},function(a)w(a,14);E.gainCraft(a,16,6)end},{{false,'Keep the old one'},function(a)w(a,18)end}}}},second={t={false,'A second time'},
{x={false,'The gate closed behind you. You have $11 and a paper. The guard said: "The first month decides everything." Gregory, your cellmate, is already waiting across the road.'},
o={{{false,'Nod to him and look for work'}}},start=function(c,f)c.cid=f end,aim={false,'Work 4 weeks'},done=function(a,c)return ap(a,c,4)end},{x={false,
'Gregory came at night with a parcel. "Keep it for a week, you get $30. You know I have no one else." He does not look you in the eye.'},o={{{false,'Take the parcel and $30'},function(a,c)a.cash=a.cash+30;c.n=1
if b.rollHero(100)<=40 then b.EduLaw.openCase(c.cid,d(false,'Keeping stolen goods'),60,21,3);b.err=d(false,'Two days later the police searched your place. A trial is set.')end
end},{{false,'Refuse'},function(a)a.stress=M(a.stress+10,0,100)end},{{false,'Offer him a job with you'},function(a,c)local g=L('Гриша Сиплый','Hoarse Gregory',d(false,'works honestly'),c.cid,70);g.role=d(false,'works honestly');a.energy=A(5,a.energy-15);c.n=2 end}},
aim={false,'Reach 26 weeks of honest work'},done=function(a)return(a.weeksExp or 0)>=26 end},{x={false,
'The office gave you a new paper with your name, trade and service. The line about prison is gone. The clerk did not even look up: for him it is an ordinary Tuesday.'},o={{{false,'Fold the paper and walk out'},function(a,c)a.traits.record=nil;w(a,c.n==2 and 30 or 20);a.hasRec=true end}}}},
house={t={false,"A distant aunt's house"},{x={false,'You never met this aunt. She left you a house: the roof sags, a birch grows in the hall, and the neighbours bet on which winter will finish it.'},
o=am,start=function(c,f)c.home=f;c.cid=f end,aim={false,'Repair the house to 4/10 (Place → Housing)'},done=function(a,c)local T=bI(c.home);return not T or T.cond>=4 end},{x={false,
'Under a floorboard you found a tin of letters. All her life your aunt wrote to someone who signed with one letter. A dealer offers $35. The envelopes have a return address.'},o={{{false,'Sell the letters'},function(a)a.cash=a.cash+35 end},
{{false,'Write to the address'},function(a,c)c.n=1;w(a,8)end}},aim={false,'Bring the house to 8/10'},done=function(a,c)local T=bI(c.home);return not T or T.cond>=8 end},{x={false,
'The house stands straight and the windows are lit. An old man in a travelling coat waits on the porch, hat in hand. He says he is forty years late and asks to sit in the hall for five minutes.'},o={{{false,'Put the kettle on'},function(a,c)w(a,25);if c.n==1 then L('Господин Н.','Mr N.',d(false,"your aunt's friend"),c.home,75);a.cash=a.cash+60 else L('Господин Н.','Mr N.',d(false,"your aunt's friend"),c.home,45)end end}}}},
stranger={t={false,'A foreign tongue'},{x={false,'You crossed the border with a single bundle. Here people greet and stay silent differently. The hostel keeper wrote your name with a mistake and you lacked the words to correct it.'},
o=am,start=function(c,f)c.cid=f end,aim={false,'Rent a place and find a job'},done=function(a)return Y.lease~=nil and b.Jobs and b.Jobs.current~=nil end},{x={false,
'At the market you heard your own language. A woman with a child is counting coins and cannot finish: her hands shake. A month ago you were her.'},o={{{false,'Give $10 and show her the hostel'},function(a,c)if not R(a,10)then return false end;L('Мария с рынка','Maria from the market',d(false,'from home'),c.cid,66);w(a,12)end},
{{false,'Show her the way'},function(a,c)L('Мария с рынка','Maria from the market',d(false,'from home'),c.cid,35)end},{{false,'Walk past'},function(a)a.mood=A(0,a.mood-10)end}},aim={false,'Work 26 weeks'},done=function(a)return(a.weeksExp or 0)>=26 end},
{x={false,'The clerk read your name aloud without a mistake and handed you a passport. Outside a neighbour asked the time and did not notice your accent. You answered, and only then realised you had not had to think.'},
o={{{false,'Stay'},function(a)a.traits.foreign=nil;w(a,25)end}}}},sibling={t={false,'The sister'},{x={false,
'They led you down different corridors when you were seven. All that is left of her is half a postcard with a windmill. The orphanage archive is in {c}.'},o=am,start=function(c,f)c.cid=an(f,2);c.cid2=an(c.cid,3)end,aim={false,'Reach the archive: {c}'},done=function(a,c)return S(c.cid)end},
{x={false,'The archivist shakes his head: he is not allowed to. There is cold tea on his desk and a pile of files up to the ceiling.'},o={{{false,'Give him $10'},function(a,c)if not R(a,10)then return false end;c.cid=c.cid2 end},
{{false,'Sort his files for a day'},function(a,c)a.energy=A(5,a.energy-35);E.gainCraft(a,11,4);c.cid=c.cid2 end},{{false,'Tell him about the postcard'},function(a,c)c.cid=c.cid2
if(a.stats[5]or 5)<6 then a.stress=M(a.stress+12,0,100);b.err=d(false,'He was silent for a long time. Then he opened the cabinet.')end
end}},aim={false,'You have the address: {c}'},done=function(a,c)return S(c.cid)end},{x={false,
'A woman with your eyebrows opened the door. You silently showed the postcard. She went inside, rattled drawers for a long time and brought out the other half of the windmill.'},o={{{false,'Stay near her'},function(a,c)L('Сестра Нина','Sister Nina',d(false,'your sister'),c.cid,90);w(a,35)
a.noKin=nil;a.home=c.cid;Y.syncHousing()b.err=d(false,'Your sister has a room for you: housing in this town is free now.')end},{{false,'Write to each other'},function(a,c)L('Сестра Нина','Sister Nina',d(false,'your sister'),c.cid,85);w(a,25);a.cash=a.cash+25 end}}}},
}local function aH(X)local c=i.s or{}local j=m.Cities()[c.cid or 0]return(v(X):gsub('{c}',j and m.title(j)or'?'):gsub('{n}',tostring(c.n or'')):gsub('<([^<>|]*)|([^<>|]*)>',b.person and b.person.sex==2 and'%2'or'%1'))end
function i.def()return i.s and aR[i.s.id]end
function i.chapter()local Q=i.def();return Q and Q[i.s.ch]end
function i.whyTown(f,aJ)local B=''for u,k in ipairs(i.mods)do
if k.cid==f and(k[aJ]or 0)~=0 then
B=B..(k[aJ]<0 and d(false,' The town has not recovered from the disaster yet.')or d(false,' What you did helped too.'))
end
end
for u,l in ipairs(s.here(f))do
if(O[l.k][aJ]or 0)~=0 then B=B..' '..v(O[l.k].t)..'.'end
end
return B
end
function i.start(C,f)if not aR[C]then i.s=nil;return end
i.s={id=C,ch=1,day=b.elapsed or 0,wk=0,pend=true}
if aR[C][1].start then aR[C][1].start(i.s,f)end
i.pending=true
end
function i.check()local c,a=i.s,b.person
if b.jailed and b.jailed()then return false end
if not c or c.ended or c.off or c.pend or not a or not a.alive then return false end
local g=i.chapter()
if not g or not g.done or not g.done(a,c)then return false end
c.ch=c.ch+1;c.pend=true;i.pending=true
b.dirty=true
return true
end
function i.choose(o)local c,a,g=i.s,b.person,i.chapter()if not c or not c.pend or not g then i.pending=false;return end
local D=g.o[o]
return x.tx(function()if D[2]and D[2](a,c)==false then return false end
c.pend=false;i.pending=false
c.day,c.wk=b.elapsed or 0,a.weeksExp or 0
b.log(v(i.def().t),v(D[1])..'.')if not g.done then
c.ended=true
b.log(v(i.def().t),d(false,'The story is over.'))
end
return true
end)end
function i.aimText()local c,g=i.s,i.chapter()if not c or not g then return nil end
if c.ended then return d(false,'The story is over.')end
if c.pend then return d(false,'Waits for your decision')end
return aH(g.aim)
end
local function cX()local p=0;for u,g in ipairs(Z.contacts)do if(g.trust or 0)>=55 then p=p+1 end end;return p end
local a1={{{false,'A house of my own'},{false,'in good repair, 8/10'},function()local t=0;for u,y in ipairs(Y.allProps())do t=A(t,y[2].cond)end;return t,8 end},
{{false,'$2000 to my name'},{false,'in cash'},function(a)return A(0,a.cash),2000 end},{{false,'A university degree'},{false,'education 4 of 4'},function(a)return a.edu or 1,4 end},{{false,'Master of a trade'},{false,'any craft at 75/100'},function(a)local t=0;for u,X in pairs(a.crafts or{})do t=A(t,X)end;return t,75 end},
{{false,'Mayor of a town'},{false,'win an election'},function()return b.Politics and b.Politics.mayorCid>0 and 1 or 0,1 end},{{false,'Five friends'},{false,'trust 55 or more'},function()return cX(),5 end},
{{false,'See the world'},{false,'visit 12 settlements'},function()return#Z.visitedCityIds(),12 end},{{false,'A factory'},{false,'a business with three shops'},function()local t=0;for u,ad in ipairs(b.Biz and b.Biz.firms or{})do if not ad.illegal then t=A(t,ad.level or 1)end end;return t,3 end},
{{false,'Golden hands'},{false,'10 hard tasks with three stars'},function()return b.Hands and b.Hands.three or 0,10 end},{{false,'A thousand roads'},{false,'5000 km on runs and calls'},function()return b.Runs and b.Runs.km or 0,5000 end},
}i.GOALS=a1
function i.goalTitle()local as=a1[i.goal];return as and v(as[1])or nil end
function i.goalProgress(z)local as=a1[z or i.goal];if not as then return 0,1 end;return as[3](b.person)end
local function cG(a,G)if i.goal==0 or i.goalDone then return end
local r,t=i.goalProgress()if r>=t then
i.goalDone=true
w(a,25)local al=d(false,'Life goal reached: ')..i.goalTitle()..'!'b.log(d(false,'Goal'),al)if G then G.stopReason=al end
end
end
function i.epitaphLine()
local B={}if i.goal>0 then B[#B+1]=d(false,'Goal "')..i.goalTitle()..(i.goalDone and d(false,'" reached')or d(false,'" remained a dream'))end
if i.s and i.s.ended then B[#B+1]=d(false,'story "')..v(i.def().t)..d(false,'" lived to the end')end
return#B>0 and(table.concat(B,', ')..'.')or nil
end
local function b6(f)local I=b.Jobs and b.Jobs.current;return I and I.cid==f and I or nil end
local function aO(f,p)for u,g in ipairs(Z.contacts)do if g.cid==f then g.trust=M((g.trust or 20)+p,0,100)end end end
local bV={{false,'I see'}}O={epidemic={weeks=5,care=-2,econ=-4,ill=25,t={false,'Epidemic'},x={false,'Whole houses are ill in {c}. The hospital is full and shops are locked. They say it will last a month.'},
e={false,'Much higher risk of illness. Food, sleep under a roof and a cleaner town help.'},o={{{false,'Take care: buy medicine ($6)'},function(a)if not R(a,6)then return false end;a.meds=(a.meds or 0)+1 end},
{{false,'Help at the hospital (25 energy)'},function(a,l)if a.energy<30 then b.err=d(false,'Not enough energy.');return false end;a.energy=a.energy-25;E.gainCraft(a,12,6);aO(l.cid,8);N(l.cid,10);if b.rollHero(100)<=30 then a.illness=A(a.illness or 0,1)end end},
{{false,'Carry on as usual'}}}},harvest={weeks=8,land=true,food=1,t={false,'Crop failure'},x={false,'The harvest has failed. Bread gets dearer every market day and villages slaughter their cattle.'},
e={false,'Food costs $1 more a day, shop rations cost half as much again.'},o={{{false,'Stock up: 3 rations for $6'},function(a)if not R(a,6)then return false end;a.rations=(a.rations or 0)+3 end},{{false,'Bear with it'}}}},
strike={weeks=2,econ=-8,job=true,t={false,'Strike'},x={false,'The workers of {c} are in the square demanding a raise. Your colleagues stand at the gate and watch which way you go.'},
e={false,'Both neighbours and the boss will remember your choice.'},o={{{false,'Join the strike (a week unpaid)'},function(a,l)local I=b6(l.cid);aO(l.cid,10)if I then I.shiftsDone=0;if b.rollHero(100)<=60 and(I.raises or 0)<3 then I.basePay=(I.basePay or I.weeklyPay)+3;I.raises=(I.raises or 0)+1;I.weeklyPay=b.Jobs.effectivePay(a,I.basePay,I.craftId);b.err=d(false,'The boss gave in: +$3 a week.')else b.err=d(false,'The boss did not give in.')end end
end},{{false,'Work for two (+$8)'},function(a,l)a.cash=a.cash+8;a.energy=A(0,a.energy-15);aO(l.cid,-12)end},{{false,'Call in sick'},function(a)a.stress=M((a.stress or 0)+6,0,100)end}}},building={weeks=10,econ=14,t={false,'Big construction'},
x={false,'Building has begun in {c}: rails, bricks, and a recruiter who signs up everyone.'},e={false,'More jobs and better pay.'},
o={{{false,'Work there for a day (+$9, 25 energy)'},function(a)if a.energy<30 then b.err=d(false,'Not enough energy.');return false end;a.energy=a.energy-25;a.cash=a.cash+9;E.gainCraft(a,4,3)end},{{false,'Good to know'}}}},
fair={weeks=1,econ=4,biz=1.3,price=0.85,t={false,'The fair'},x={false,'The fair has come to {c}: a carousel, the smell of honey, traders shouting over each other.'},
e={false,'For a week goods are cheaper and your business sells more.'},o={{{false,'Enjoy yourself ($4)'},function(a,l)if not R(a,4)then return false end;w(a,18);aO(l.cid,3)end},
{{false,'Mind a stall (+$7, 18 energy)'},function(a)if a.energy<22 then b.err=d(false,'Not enough energy.');return false end;a.energy=a.energy-18;a.cash=a.cash+7;E.gainCraft(a,9,3)end},{{false,'Walk past'}}}},
flood={weeks=6,clean=-3,econ=-6,t={false,'Flood'},x={false,'The water rose overnight. Benches and fences float through the lower quarters of {c}.'},e={false,'The water is dirty, so illness will spread.'},
o={{{false,'Carry sandbags (22 energy)'},function(a,l)if a.energy<26 then b.err=d(false,'Not enough energy.');return false end;a.energy=a.energy-22;aO(l.cid,8);N(l.cid,12);l.left=A(1,l.left-3)end},{{false,'Save your own things'}}}},
crisis={weeks=20,land=true,econ=-14,t={false,'Economic crisis'},x={false,'The banks closed for a day, then for a week. The papers sound cheerful, but there are queues at the labour offices.'},
e={false,'Fewer jobs and lower pay across the country for about five months.'},o={bV}},boom={weeks=16,land=true,econ=10,t={false,'Good times'},x={false,'The factories have orders for a year ahead. Even the grumblers admit that life is easier.'},
e={false,'More work and better pay across the country.'},o={bV}},war={weeks=44,land=true,econ=-8,food=1,t={false,'War'},x={false,'In the morning the loudspeakers in the square of {c} spoke in an even voice instead of playing music. The border was crossed at dawn. Queues for salt formed before he finished.'},
e={false,'Food is dearer and work scarcer. People are called up. Who wins will be clear in many months.'},o={{{false,'Wait for the papers'},function(a)if E.age(a)<=50 and not(b.Politics and b.Politics.mayorCid>0)then b.Scene.push('draft',{})end end},
{{false,'Volunteer'},function(a)if E.age(a)>50 then b.err=d(false,'They said: "Thank you, but no."')else b.Scene.push('draft',{})end end},{{false,'Send parcels to the front ($5)'},function(a,l)if not R(a,5)then return false end;aO(l.cid,6);N(l.cid,6)end}}},
}s.KINDS=O
local function aw(l,f)if l.cid==f then return true end
local j=m.Cities()[f or 0]return l.co~=nil and j~=nil and j.country==l.co
end
local function ck(f,aJ,cB)local q=cB or 0
for u,l in ipairs(s.list)do
local o=O[l.k]
if o and o[aJ]and aw(l,f)then q=q+o[aJ]end
end
return q
end
function s.illnessRisk(f)return f and ck(f,'ill')or 0 end
function s.foodExtra()local f=m.S(b.hero);return f and H(2,ck(f,'food'))or 0 end
function s.priceMult(j,c_)
local k=1
for u,l in ipairs(s.list)do
if aw(l,j.id or 0)then
local o=O[l.k]if o.price then k=k*o.price end
if o.food and c_==1 then k=k*1.5 end
end
end
return k
end
function s.bizMult(ad)local k=1
for u,l in ipairs(s.list)do if O[l.k].biz and aw(l,ad.cid)then k=k*O[l.k].biz end end
return k
end
function s.here(f)local B={}for u,l in ipairs(s.list)do if aw(l,f)then B[#B+1]=l end end
return B
end
function s.title(l)return v(O[l.k].t)end
function s.effect(l)return v(O[l.k].e)end
local function cH(j,Q)
local f,aG=j.id or 0,0
local r={care=0,clean=0,safe=0}for u,k in ipairs(i.mods)do
if k.cid==f then
local o=(k.total or 0)==0 and 1 or A(0,k.left)/k.total
for q in pairs(r)do r[q]=r[q]+(k[q]or 0)*o end
aG=aG+(k.econ or 0)*o
end
end
for u,l in ipairs(s.list)do
if aw(l,f)then
local o=O[l.k]for q in pairs(r)do r[q]=r[q]+(o[q]or 0)end
aG=aG+(o.econ or 0)end
end
for q,X in pairs(r)do if X~=0 then Q[q]=M(ao((Q[q]or 5)+X),1,10)end end
j.econMod=aG~=0 and ao(aG)or nil
end
function s.spawn(U,f)
local o=O[U]local j=m.Cities()[f]local l={k=U,cid=not o.land and f or nil,co=o.land and j.country or nil,left=o.weeks}s.list[#s.list+1]=l
if U=='war'and b.Past then b.Past.warStart(l)end
local c5=not(b.jailed and b.jailed())and(m.S(b.hero)==f or(o.land and m.C(b.hero)==j.country))
local a_=o.land and m.title(m.Countries()[j.country])or m.title(j)b.log(d(false,'Event'),v(o.t)..' · '..a_..'.')s.news=v(o.t)..': '..a_
if c5 then s.pending=l;l.seen=f end
V.refresh()return l
end
local function de()
local f=m.S(b.hero)local a6=m.Cities()if not f or a6[f].ghost or b.rollHero(100)<=30 then
for u=1,12 do local q=b.rollHero(#a6);if not a6[q].ghost then f=q;break end end
end
if not f then return end
local j=a6[f]local W={'epidemic','building','fair','fair','harvest'}
if b6(f)and j.class>=2 then W[#W+1]='strike';W[#W+1]='strike'end
local cn=false
for Q=1,6 do local cc=m.near(j.cells[1],Q);if cc and m.W(cc)~=nil then cn=true end end
if cn then W[#W+1]='flood'end
if b.Past and b.Scene.dice(9)==1 and not b.Past.recentWar(j.country,12)then W={'war'}end
if#W>1 and b.rollHero(4)==1 then W[#W+1]='crisis';W[#W+1]='boom'end
for u=1,4 do
local U=W[b.rollHero(#W)]local b_=U==s.last
for u,l in ipairs(s.list)do if aw(l,f)and(l.k==U or(O[U].land and O[l.k].land))then b_=true end end
if not b_ then s.last=U;s.spawn(U,f);return end
end
end
local function bU(a,G)local a5=false
for z=#s.list,1,-1 do
local l=s.list[z]l.left=l.left-1
if l.left<=0 then
table.remove(s.list,z);a5=true
if l.k=='war'and b.Past then b.Past.warEnd(l)end
if aw(l,m.S(b.hero))then b.log(d(false,'Event'),v(O[l.k].t)..d(false,': it is over.'))end
end
end
for z=#i.mods,1,-1 do
local k=i.mods[z]if(k.total or 0)>0 then
k.left=k.left-1
if k.left%8==0 then a5=true end
if k.left<=0 then table.remove(i.mods,z);a5=true end
end
end
if a5 then V.refresh()end
if a.alive and(b.elapsed or 0)>=s.next and not s.pending and not b.noEvents then
s.next=(b.elapsed or 0)+18+b.rollHero(24)de()if s.pending and G then G.stopReason=v(O[s.pending.k].t)..'.'end
end
cG(a,G)end
function i.pickTown(aa)local D=aq[b.originPick or 1]if not D then return nil end
if D.native and not D.pick then return aa[b.rollHero(#aa)],true end
if D.foreign then
local b3=b.person and b.person.home
for u=1,20 do
local g=aa[b.rollHero(#aa)]
if not b3 or m.Cities()[g].country~=(m.Cities()[b3]or{}).country then return g,false end
end
end
return D.pick and D.pick(aa)or nil,D.native
end
function i.begin(a,f)local D=aq[b.originPick or 1]or aq[1]i.origin=b.originPick or 1
if D.foreign and a.home==f then
for C,j in ipairs(m.Cities())do if not j.ghost and j.country~=m.Cities()[f].country then a.home=C;break end end
end
if b.Past then b.Past.compose(a,f,D.id)end
if D.go then D.go(a,f)end
if b.Past and b.Past.noDad(D.id)then a.noDad=true end
Y.syncHousing()if#i.mods>0 then V.refresh()end
local bl=E.age(a)local dh=({plain=1,lame=1,face=1,deaf=1,lungs=1,debt=1})[D.id]and a.startCid==a.home
if dh then b.Jobs.begin(a,f,(bl<20 and 45 or bl<25 and 70 or bl<62 and 90 or 45)-(D.id~='plain'and 25 or 0))end
if not b.noStory then i.start(D.story,f)end
end
local function cP()b.header(d(false,'Fate'))b.text(16,66,d(false,'How does this life begin? Tap a line.'),448,18)local r,t=b.pager(662,#aq,7)for o=r,t do
local D=aq[o]local h=96+(o-r)*80
local cd=(b.originPick or 1)==o
b.card(8,h,464,74,function()b.originPick=o end)if cd then b.box(11,h+3,458,68);b.box(12,h+4,456,66)end
b.bold(20,h+10,(cd and'● 'or'')..v(D.t),440,21)b.text(20,h+42,v(D.d),440,17)end
b.btn(8,722,148,66,d(false,'Back'),b.back)
b.btn(164,722,308,66,d(false,'Start this life'),function()x.mods.ui_shell.startLife()end)end
local function cR()local c,g=i.s,i.chapter()if not c or not c.pend or not g then i.pending=false;b.screen=m.S(b.hero)and'place'or'map';return end
b.header(v(i.def().t),d(false,'chapter ')..c.ch..d(false,' of ')..#i.def())local h=92
if c.ch==1 and b.Past then
local u,a0=b.Past.ruinText(c.home or c.cid)if a0 then h=b.wrap(a0,h,444,28)+14 end
end
h=b.wrap(aH(g.x),h,444,30)+24
for o,D in ipairs(g.o)do
b.btn(8,h,464,68,v(D[1]),function()if i.choose(o)then b.screen=m.S(b.hero)and'place'or'map'end
end)h=h+78
end
if not(c.ch==1 and#g.o==1)and g.done then
b.btn(8,h+10,464,54,d(false,'Put the story aside'),function()c.off=true;i.pending=false;b.screen=m.S(b.hero)and'place'or'map'end)
elseif c.ch==1 then
b.btn(8,h+10,464,54,d(false,'Live without a story'),function()c.off=true;i.pending=false;c.pend=false;b.screen=m.S(b.hero)and'place'or'map'end)end
end
local function cN()local a=b.person
local c,g=i.s,i.chapter()
b.header(d(false,'Story and goal'),i.originTitle())local h=76
if c and g then
b.bold(16,h,v(i.def().t),448,22)h=b.wrap(aH(g.x),h+32,444,23,7)+6
if not c.pend then
b.line(14,h,466,h)h=b.wrap(d(false,'Now: ')..i.aimText(),h+8,444,26)+8
end
if c.off then
b.btn(8,h,464,56,d(false,'Return to the story'),function()c.off=false;if c.pend then i.pending=true;b.screen='story'end end)h=h+64
elseif not c.ended then
local bn=c.cid and not S(c.cid)and g.aim and v(g.aim):find('{c}',1,true)
if bn then
b.btn(8,h,228,56,d(false,'Show on the map'),function()b.sel=m.cityHex(c.cid);b.center=b.sel;b.layerKey=nil;b.screen='map'end)end
b.btn(bn and 244 or 8,h,bn and 228 or 464,56,d(false,'Put it aside'),function()c.off=true end)
h=h+64
end
end
for u,cl in ipairs(i.traitLines(a))do
if h<520 then
b.bold(16,h+4,cl[1],448,19)h=b.wrap(cl[2],h+30,444,22)+6
end
end
if i.goal>0 then
local r,t=i.goalProgress()b.bold(16,h+8,d(false,'Life goal: ')..i.goalTitle()..(i.goalDone and d(false,' · reached')or''),448,20)
b.box(16,h+40,330,18)b.ink(18,h+42,P(326*M(r/t,0,1)),14)b.text(354,h+38,b.num(P(r))..' / '..b.num(t),110,18)h=h+68
end
b.btn(8,H(620,h+6),464,56,i.goal>0 and d(false,'Change the goal')or d(false,'Choose a life goal'),b.go('goals'))
b.bottom(b.go('deals'))end
local function cO()b.header(d(false,'Life goal'),d(false,'It is remembered at the end'))for z,as in ipairs(a1)do
local h=70+(z-1)*61
local r,t=i.goalProgress(z)b.card(8,h,464,57,function()i.goal,i.goalDone=z,false;b.dirty=true;b.screen='fate'end)
if i.goal==z then b.box(11,h+3,458,51)end
b.bold(20,h+7,v(as[1]),320,20)b.text(20,h+32,v(as[2]),320,17)b.text(346,h+18,b.num(P(r))..' / '..b.num(t),118,18,true)end
b.bottom(b.go('fate'))end
local function cT()local l=s.pending
if not l then b.screen=m.S(b.hero)and'place'or'map';return end
local o=O[l.k]local f=l.cid or l.seen or m.S(b.hero)or 1
local j=m.Cities()[f]b.header(v(o.t),l.co and m.title(m.Countries()[l.co])or m.title(j))local h=b.wrap((v(o.x):gsub('{c}',m.title(j))),92,444,30)+14
b.line(14,h,466,h)h=b.wrap(v(o.e),h+12,444,26)+20
for u,D in ipairs(o.o)do
b.btn(8,h,464,68,v(D[1]),function()local bu=x.tx(function()if D[2]and D[2](b.person,{cid=f,left=l.left})==false then return false end
s.pending=nil
return true
end)if bu then
local ai=b.Week and b.Week.lastReport
b.screen=ai and not ai.seen and'week_report'or(m.S(b.hero)and'place'or'map')
end
end)h=h+78
end
end
local function aV()i.s,i.pending,i.goal,i.goalDone,i.mods,i.origin=nil,false,0,false,{},1
s.list,s.pending,s.next,s.news,s.last={},nil,25,nil,nil
end
x.reg('story',{pickTown=i.pickTown,
begin=i.begin,city_mod=cH,day_step=function(a)if a and a.traits and a.traits.shell then a.stress=M((a.stress or 0)+2,0,100)end
i.check()end,week_end=bU,reset=aV,extra=function()return{o=i.origin,s=i.s,g=i.goal,gd=i.goalDone,m=i.mods,e=s.list,n=s.next,w=s.news,l=s.last,p=s.pending and s.pending.k,ps=s.pending and s.pending.seen}
end,setExtra=function(q)aV()i.origin,i.s,i.goal,i.goalDone=q.o or 1,q.s,q.g or 0,q.gd or false
i.mods,s.list,s.next,s.news,s.last=q.m or{},q.e or{},q.n or(b.elapsed or 0)+25,q.w,q.l
if not aq[i.origin]then i.origin=1 end
if i.s and not aR[i.s.id]then i.s=nil end
for z=#s.list,1,-1 do if not O[s.list[z].k]then table.remove(s.list,z)end end
for u,l in ipairs(s.list)do if l.k==q.p then s.pending=l;l.seen=q.ps end end
i.pending=(i.s and i.s.pend and not i.s.off)or false
end,deal_cards=function(ab)local c=i.s
if c and not c.ended and not c.off then
ab[#ab+1]={v(i.def().t)..': '..i.aimText(),function()b.screen=c.pend and'story'or'fate'end}end
if i.goal>0 then
local r,t=i.goalProgress()ab[#ab+1]={d(false,'Goal: ')..i.goalTitle()..' · '..(i.goalDone and d(false,'reached')or(b.num(P(r))..' / '..b.num(t))),b.go('fate')}
else
ab[#ab+1]={d(false,'No life goal chosen'),b.go('goals')}end
for u,l in ipairs(s.here(m.S(b.hero)or 0))do
ab[#ab+1]={v(O[l.k].t)..d(false,': ')..l.left..d(false,' wk left'),function()b.err=v(O[l.k].e)end}
end
end,screens={origin=cP,story=cR,fate=cN,goals=cO,world_event=cT},})
end
do
local b=x.V
local P,H,A,ao,M=x.math.fl,x.math.min,x.math.max,x.math.round,x.math.clamp
local d,aD=b.L,b.roll
local m,V,Z,E=b.World,b.Civic,b.Know,b.Hero
local n={issues={},view=nil,mon=0,plan=nil,gap=3,recent={},rng=1}
local cp=6
local function aA(p)n.rng=(n.rng*16807+11)%100003
return 1+P(n.rng/7)%p
end
local function v(X)return X and d(X[1],X[2])or''end
local function cb(cL)local u,k,h=b.future(cL or 0);return h*12+k end
local cq={{false,'January'},{false,'February'},{false,'March'},{false,'April'},{false,'May'},{false,'June'},{false,'July'},{false,'August'},{false,'September'},{false,'October'},{false,'November'},{false,'December'}}
local function aU(p)return v(cq[(p-1)%12+1])..' '..P((p-1)/12)end
local bW={{false,'Morning Herald'},{false,'Voice of the Land'},{false,'Free Word'},{false,'New Times'},{false,'Road Gazette'},{false,'Honest Neighbour'}}
local function ce()return v(bW[aD((m.C(b.hero)or 1)*13,5,#bW)])end
local cw={{{false,'{l} and {k} argue over the border'},{false,'A commission has been pacing out a stream for {n} days. Each side has its own stream and its own paces.'}},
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
{{false,'New railway'},{false,'Engineers are laying a line towards {b}. They promise {n} years, the workers laugh.'},1900,1975},}local cv={{{false,'Minister resigns'},{false,'{l}: health was given as the reason. The whole square saw how rosy the minister looked.'}},
{{false,'Parliament argued till dawn'},{false,'They debated a window tax, passed {n} amendments and lost the bill itself.'}},{{false,'Mayor of {a} promises a fountain'},{false,'{m} has promised it for {n} years. The pipes have arrived, the water has not.'}},
{{false,'Town hall audited'},{false,'{a}: money and {n} chairs are missing from the treasury. {m} says the chairs will turn up.'}},{{false,'Money for schools'},{false,'{l}: three times more for textbooks. Teachers ask for firewood as well.'}},
{{false,'Row over bread prices'},{false,'Some want a fixed price, some a free one. The bakers of {a} want some sleep.'}},{{false,'Elections without surprises'},{false,'{b}: the one who mended the road won. The rival had promised to mend it for longer.'}},
{{false,'Women on the council'},{false,'{a}: {n} women councillors for the first time. They found the missing bathhouse budget at once.'},1900,1965},
{{false,'New police uniform'},{false,'{l}: twice as many buttons. Crooks in {b} are pleased: they hear them coming.'}},{{false,'Officials to be cut'},{false,'A committee of {n} departments was set up for it. The departments already want assistants.'}},
{{false,'The quiet law'},{false,'{a}: no singing after ten at night. The choir rehearses in a whisper.'}},{{false,'Ambassadors exchanged'},{false,'{l} and {k} are talking again. The ambassadors have played {n} games of draughts, all square.'}},
{{false,'Bathhouse riot'},{false,'{b}: the price doubled. People came to wash in the town hall and the price came back down.'}},{{false,'Nameless monument'},{false,'{a} put up a bronze horseman. A commission will decide who he is in {n} months.'}},
}local cs={{{false,'Goat elected elder'},{false,'A village near {a}: the goat beat both rivals. No complaints so far.'}},{{false,'Tower clock runs backwards'},{false,'{a} is {n} hours younger. The clockmaker wants to be paid for each of them.'}},
{{false,'Fish with a ring'},{false,'An angler found a wedding ring in a pike. His wife knew it as her own. A talk awaits him.'}},{{false,'Ghost was the watchman'},{false,'{b}: a white figure scared people for {n} weeks. The watchman was cold and wore a sheet.'}},
{{false,'Pumpkin bigger than a cart'},{false,'It was bound for the fair in {a} but never arrived: hedgehogs moved in.'}},{{false,'House moved overnight'},{false,'{b}: the owner fell asleep in one street and woke in another. Neighbours smile and say nothing.'}},
{{false,'Parrot testifies'},{false,'The court of {a} heard the bird. It named the thief, the judge and {n} rude words.'}},{{false,'The longest wedding'},{false,'It lasted {n} days. The groom from {b} remembers only the first.'}},
{{false,'Lights over the field'},{false,'A shepherd saw {n} lights standing still. The grass is flat there and the sheep are thoughtful.'}},{{false,'Letter took forty years'},{false,'{a}: the postman delivered a love letter. The addressee asks to send the answer: "Yes".'}},
{{false,'Porch stolen'},{false,'{b}: the owner stepped out for the paper and fell. Wanted: a porch with three steps.'}},{{false,'Cat on the payroll'},{false,'A mill in {a} hired a cat. {n} dozen mice in a month and never late.'}},
{{false,'Who is the oldest?'},{false,'Two old men of {b} add a year each week. Both are now over a hundred and twenty.'}},{{false,'A rain of frogs'},{false,'It lasted {n} minutes. The professor blamed the wind, the chemist filled a jar.'}},
{{false,'Ate a boot on a bet'},{false,'A man from {a} did it in {n} hours. He gives the other boot away.'}},{{false,'The talking well'},{false,'The well answered questions for {n} days, until a boy with a bucket was taken out of it.'}},
{{false,'Thief returns purse'},{false,'The note said: "I felt ashamed, there are only debts in it." The owner is touched.'}},{{false,'Fridge on the balcony'},{false,'{b}: the pigeons learned to open it. {n} cutlets are missing.'},1955,2100},
{{false,'Horoscope: a month of change'},{false,'The stars say: do not argue with the boss, do not borrow, finish your soup.'}},{{false,'Horoscope: expect guests'},{false,'A journey is possible, so is money. If neither comes, go to bed early.'}},
}local bj={cw,{},cv,cs}local aP={{{false,'Hands wanted to unload flour. Paid at once.'},{false,'Help: 2 h, 14 energy, $5'},120,14,{cash=5}},{{false,'Lost: a ginger dog. Answers to sausage. Reward.'},{false,'Search: 3 h, 10 energy'},180,10,{cash=4,stress=-4},{false,'The dog found you. The owner wept and pressed money on you.'},{false,'No dog, but you walked the whole town.'}},
{{false,'A retired teacher seeks someone to tell about mechanics. Free, with tea.'},{false,'Listen: 2 h, 6 energy'},120,6,{craft={6,4},satiety=4}},{{false,'Hot food for firewood. Old lady, ground floor.'},{false,'Chop: 2 h, 12 energy'},120,12,{satiety=25,trust=2}},
{{false,'Amateur theatre needs a tree. No lines.'},{false,'Play the tree: 3 h, 8 energy'},180,8,{stress=-14,trust=3}},{{false,'The editors need a list of tenants copied. Handwriting matters.'},{false,'Copy: 3 h, 8 energy, $4'},180,8,{cash=4,craft={15,3}}},
{{false,'Miracle water against all ills. Hardly cloudy.'},{false,'Buy for $2'},30,0,{cash=-2,health=4},{false,'Tastes like tea with a nail, but you feel better.'},{false,'Plain water. The seller is gone.'}},
{{false,'Draughts partner wanted. The last one gave up.'},{false,'Play: 2 h, 3 energy'},120,3,{stress=-10,trust=2}},}local function by(f)local ax
for u,g in ipairs(Z.contacts)do if(not f or g.cid==f)and(not ax or(g.trust or 0)>(ax.trust or 0))then ax=g end end
return ax
end
local cr={{'health','здоровье','health'},{'energy','бодрость','energy'},{'satiety','сытость','food'},{'stress','нервы','stress'}}local function bm(a,K,f)local B={}local function aE(c)B[#B+1]=c end
if not K then return''end
if K.cash then
local Q=A(-(a.cash or 0),K.cash);a.cash=a.cash+Q
if Q~=0 then aE((Q>0 and'+$'or'-$')..math.abs(Q))end
end
for u,p in ipairs(cr)do
local o=p[1]if K[o]then
local aZ=a[o]or 0
local dm=o=='health'and E.healthCap(a)or 100
a[o]=K[o]>0 and A(aZ,H(dm,aZ+K[o]))or H(aZ,A((o=='health'or o=='satiety')and 15 or 0,aZ+K[o]))
local Q=ao(a[o]-aZ)if Q~=0 then aE(d(p[2],p[3])..(Q>0 and' +'or' ')..Q)end
end
end
if K.rations then a.rations=(a.rations or 0)+K.rations;aE(d(false,'ration +')..K.rations)end
if K.meds then a.meds=(a.meds or 0)+K.meds;aE(d(false,'medicine +')..K.meds)end
if K.craft then E.gainCraft(a,K.craft[1],K.craft[2]);aE(E.craftName(K.craft[1])..' +'..K.craft[2])end
if K.trust then
local g=by(f)if g then g.trust=M((g.trust or 0)+K.trust,0,100);aE(g.name..d(false,': trust ')..(K.trust>0 and'+'or'')..K.trust)end
end
return#B>0 and' ('..table.concat(B,', ')..')'or''end
local function a7()local j=m.city(b.hero)return cb(j and(j.class>=3 and 0 or j.class==2 and-1 or-4)or-4)end
local function bA(p)for u,J in ipairs(n.issues)do if J.n==p then return J end end end
local function bC(df,p,c6)local ac=m.Cities()for z=0,30 do
local q=aD(df+z*7,p,#ac)if not ac[q].ghost and q~=c6 then return q end
end
return m.S(b.hero)or 1
end
local function bK(aN,p,cI,B)local W,F=bj[aN],{}local h=P((p-1)/12)for z,r in ipairs(W)do if h>=(r[3]or 0)and h<=(r[4]or 9999)then F[#F+1]=z end end
for I=1,cI do
local z=F[(aD(aN*91,17,#F)+p*3+I*1)%#F+1]local r=bC(p*11+aN*5+I,3)B[#B+1]={aN,'T',z,r,bC(p*13+aN*7+I,9,r),1+aD(p*5+I,aN,8)}end
end
local function b0(p)local f=m.S(b.hero)or 1
local r={}local aj=b.Events
local az=0
if aj then
for u,l in ipairs(aj.list)do
if az<2 then r[#r+1]={1,'E',l.k,l.cid or 0,l.co or 0,l.left};az=az+1 end
end
local af=n.plan
if af and af.day>(b.elapsed or 0)and az<2 then r[#r+1]={1,'F',af.k,af.cid};az=az+1 end
end
bK(1,p,3-az,r)local ar=b.Politics
local ag=3
if ar then
if ar.mayorCid>0 then r[#r+1]={3,'H',1,ar.mayorCid,ao(ar.approval[ar.mayorCid]or 55)};ag=ag-1
elseif ar.getFame(f)>=40 then r[#r+1]={3,'H',2,f,ar.getFame(f)};ag=ag-1
else r[#r+1]={3,'M',f,ao(ar.approval[f]or(m.Cities()[f].support)or 56)};ag=ag-1 end
end
bK(3,p,ag,r)bK(4,p,2,r)return r
end
local function cx(r,f,b2)local cj=d(false,'newspaper')local b9=b.Jobs and b.Jobs.findRegionalLeads(f,nil)or{}for z=1,H(5,#b9)do
local at=b9[z]r[#r+1]={2,'J',at.cid,at.sample.title,at.sample.weeklyPay,at.count,at.distKm}
Z.record(at.cid,'jobs',at.sample.title..' $'..at.sample.weeklyPay..d(false,'/wk'),cj,true,b2)end
local cY,cZ=m.xy(b.hero)local bo,bq
for C,j in ipairs(m.Cities())do
if not j.ghost and V.econState(j).id=='decline'then
local q,h=m.xy(j.cells[1]);local Q=math.abs(q-cY)+math.abs(h-cZ)
if not bq or Q<bq then bo,bq=C,Q end
end
end
if bo then r[#r+1]={2,'D',bo}end
local bQ=b.EduLaw and b.EduLaw.findNearestSchools and b.EduLaw.findNearestSchools(1)or{}if bQ[1]then Z.record(bQ[1].cid,'edu',d(false,'University open ($')..bQ[1].crs.fee..')',cj,true,b2)end
end
function n.buy()local f,j,a=m.S(b.hero),m.city(b.hero),b.person
if not f or not j or j.ghost then return false,d(false,'There is no stand here.')end
local p=a7()if bA(p)then n.view=p;return true end
if a.cash<1 then return false,d(false,'You need $1.')end
return x.tx(function()a.cash=a.cash-1
local J={n=p,a=b0(p),ad=(aD(7,3,#aP)+p)%#aP+1,c=f}cx(J.a,f,b.elapsed or 0)n.issues[#n.issues+1]=J
table.sort(n.issues,function(q,h)return q.n<h.n end)while#n.issues>cp do table.remove(n.issues,1)end
n.view=p
return true
end)end
local function a3(y)local ac=m.Cities()local function au(C)return ac[C]and m.title(ac[C])or'?'end
local function bB(C)return m.title(m.Countries()[C])end
local U=y[2]if U=='T'then
local J=bj[y[1]][y[3]]if not J then return'?',''end
local bg=ac[y[4]]local bc=bg and bg.country or 1
local bH=ac[y[5]]and ac[y[5]].country or bc
if bH==bc and#m.Countries()>1 then bH=bc%#m.Countries()+1 end
local dd={a=au(y[4]),b=au(y[5]),m=bg and V.mayor(bg)or'?',n=tostring(y[6]),l=bB(bc),k=bB(bH)}
local function aH(X)return(v(X):gsub('{(%a)}',dd))end
return aH(J[1]),aH(J[2])elseif U=='E'or U=='F'then
local o=b.Events.KINDS[y[3]]if not o then return'?',''end
local a_=(y[4]or 0)>0 and au(y[4])or(y[5]or 0)>0 and bB(y[5])or'?'if U=='E'then return v(o.t)..' · '..a_,v(o.e)..d(false,' Weeks to go: ')..y[6]..'.',(y[4]or 0)>0 and y[4]or nil end
return d(false,'Expected: ')..v(o.t)..' · '..a_,d(false,'Our man on the spot is sure it starts within weeks. ')..v(o.e),y[4]elseif U=='J'then
return au(y[3])..' · $'..y[5]..d(false,'/wk'),y[4]..d(false,'. Openings: ')..y[6]..d(false,', about ')..y[7]..d(false,' km away.'),y[3]
elseif U=='D'then
return au(y[3])..d(false,' is losing jobs'),d(false,'Workshops are idle and pay is down by a quarter. Do not go there for work.')elseif U=='M'then
local j=ac[y[3]]local c=y[4]return d(false,'Mayor: ')..(j and V.mayor(j)or'?'),au(y[3])..d(false,': about ')..M(ao(c/10),1,9)..d(false,' in 10 are satisfied. ')..(c>=60 and d(false,'Hard to unseat.')or c>=45 and d(false,'An election could go either way.')or d(false,'People are waiting for a challenger.'))
elseif U=='H'then
local a=b.person
if y[3]==1 then
return d(false,'What they say of the mayor'),a.name..', '..au(y[4])..d(false,': support ')..y[5]..d(false,' of 100. ')..(y[5]>=55 and d(false,'The editors offer careful praise.')or d(false,'The editors print angry letters.'))
end
return d(false,'The person everyone talks about'),a.name..d(false,' is on everyone\'s lips. ')..au(y[4])..d(false,': will this be the next candidate for mayor?')
end
return'?',''end
local bi={{'town',{false,'A coin shone on the pavement. Nobody turned round.'},{cash=1}},{'town',{false,'A pocket tore and the change stayed somewhere in the street.'},{cash=-2}},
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
}local function c0(a)local f,j=m.S(b.hero),m.city(b.hero)local c={}if b.EduLaw and(b.EduLaw.prisonDays or 0)>0 then return{prison=true},f end
c[({'winter','spring','summer','autumn'})[P(b.current()%12/3)+1]]=true
if not j or j.ghost then c.road=true;return c,nil end
c.town=true
if b.modernTown(f)then c.modern=true elseif j.class<=2 and b.year<1985 then c.old=true end
if b.year>=1958 and(c.modern or b.year>=1975)then c.tv=true end
if b.year>=1996 then c.net=true end
c[j.class>=3 and'city'or'small']=true
local I=b.Jobs and b.Jobs.current
if I and I.cid==f and b.weekday()<=5 then c.job=true end
local aQ=b.Items
if aQ and(aQ.lease and(aQ.lease.cid==nil or aQ.lease.cid==f)or aQ.ownedHome[f])then c.home=true elseif not a.tent then c.street=true end
local ad=by(f)if ad and(ad.trust or 0)>=35 then c.friend=true end
if(a.illness or 0)>0 then c.ill=true end
if b.Biz and b.Biz.hasFirmIn and b.Biz.hasFirmIn(f)then c.firm=true end
if b.Politics and b.Politics.mayorCid==f then c.mayor=true end
if a.cash<5 then c.poor=true elseif a.cash>=400 then c.rich=true end
return c,f
end
function n.happen(a,G,cV)
local dl,f=c0(a)local z=cV
if not z then
local aB={}for o,T in ipairs(bi)do
local F=not(T[3].cash and T[3].cash<0 and a.cash<-T[3].cash)if(a.illness or 0)>=2 and(T[3].energy or 0)<0 then F=false end
for dt in T[1]:gmatch('%a+')do if not dl[dt]then F=false end end
for u,ai in ipairs(n.recent)do if ai==o then F=false end end
if F then
aB[#aB+1]=o
if T[1]~='town'then aB[#aB+1]=o end
end
end
if#aB==0 then return end
z=aB[aA(#aB)]end
local T=bi[z]n.recent[#n.recent+1]=z
if#n.recent>16 then table.remove(n.recent,1)end
local ad=by(f)local I=b.Jobs and b.Jobs.current
local j=m.Cities()[f or 0]local aX=v(T[2]):gsub('{(%a)}',{f=ad and ad.name or'?',c=j and m.title(j)or'?',w=I and I.employer or d(false,'Work')})aX=aX..bm(a,T[3],f)b.log(d(false,'Incident'),aX)
if G then G.diary=aX end
return aX
end
local function cK(a,G)if not a.alive then return end
local p=cb(0)if p~=n.mon then
if n.mon==0 then n.rng=((b.seed or 1)*31+(a.birthY or 1900)*7+(a.startCid or 1))%99991+7 end
n.mon=p
if not n.plan and not b.noEvents and aA(2)==1 then
local b7={'fair','building','fair','flood','epidemic'}local g=aA(3)>1 and m.S(b.hero)or bC(p,21)if m.Cities()[g]and not m.Cities()[g].ghost then n.plan={k=b7[aA(#b7)],cid=g,day=(b.elapsed or 0)+12+aA(14)}end
end
end
n.gap=n.gap-1
if n.gap<=0 and aA(4)==1 then n.gap=3;n.happen(a,G)end
end
local function bU(a,G)local af,aj=n.plan,b.Events
if not af or not aj or not a.alive or(b.elapsed or 0)<af.day or aj.pending then return end
n.plan=nil
if b.noEvents or m.Cities()[af.cid].ghost then return end
for u,l in ipairs(aj.list)do if l.k==af.k and l.cid==af.cid then return end end
aj.spawn(af.k,af.cid)if aj.pending and G then G.stopReason=aj.title(aj.pending)..'.'end
end
local function cQ()local f=m.S(b.hero)local p=a7()local J=bA(n.view or p)
local bZ=b.go(f and'place'or'map')if not J then
n.view=nil
b.header(ce(),d(false,'Comes out once a month'))b.tabCount=nil
b.bold(16,166,aU(p),448,26)local h=210
if f then
h=b.wrap(d(false,'On the front page: ')..'«'..a3(b0(p)[1])..'».',h,444,26)+10
h=b.wrap(d(false,'Inside: world news, jobs nearby, politics and oddities. The small ad on the last page sometimes pays.'),h,444,26)+16
b.btn(8,h,464,66,d(false,'Buy this issue for $1'),function()local F,k=n.buy();b.err=not F and k or nil;b.filter=1
end)h=h+80
else h=b.wrap(d(false,'No papers are sold out here.'),h,444,26)+10 end
if#n.issues>0 then
b.btn(8,h,464,58,d(false,'Reread the last issue'),function()n.view=n.issues[#n.issues].n;b.filter=1 end)end
b.bottom(bZ)return
end
b.header(ce(),aU(J.n))b.tabs({d(false,'World'),d(false,'Jobs'),d(false,'Politics'),d(false,'Oddities')})
local h=214
for u,y in ipairs(J.a)do
if y[1]==b.filter then
local dq,cC,aI=a3(y)b.bold(16,h,dq,448,20)h=b.wrap(cC,h+28,aI and aI~=f and 310 or 444,23,4)if aI and aI~=f and m.Cities()[aI]then
b.btn(340,h-48,132,46,d(false,'Route'),function()b.sel=m.Cities()[aI].cells[1];b.screen='trip'end)
end
h=h+8;b.line(14,h,466,h);h=h+10
end
end
if b.filter==4 then
local _=aP[J.ad]b.bold(16,h,d(false,'Small ad'),448,18)h=b.wrap(v(_[1]),h+26,444,23)+6
if J.done then b.text(16,h,d(false,'You have already answered.'),448,18)elseif J.n~=p or not f then b.text(16,h,d(false,'This ad is out of date.'),448,18)
else
b.btn(8,h,464,58,v(_[2]),function()local a=b.person
if a.energy<_[4]+5 then b.err=d(false,'Not enough energy.');return end
if(_[5].cash or 0)<0 and a.cash<-_[5].cash then b.err=d(false,'Not enough money.');return end
x.tx(function()
if not b.Week.spend(_[3])then return false end
a.energy=a.energy-_[4];J.done=true
local ca=not _[7]or aA(100)<=60
local K=ca and _[5]or{cash=(_[5].cash or 0)<0 and _[5].cash or nil}local c=(_[6]and v(ca and _[6]or _[7])or d(false,'Done.'))..bm(a,K,f)
b.log(d(false,'Small ad'),v(_[1])..' '..c)b.err=c
end)end)end
elseif b.filter==2 and h<230 then b.wrap(d(false,'Nobody is hiring now.'),h,444,26)end
local S
for z,q in ipairs(n.issues)do if q==J then S=z end end
if S>1 then b.btn(8,704,228,46,'‹ '..aU(n.issues[S-1].n),function()n.view=n.issues[S-1].n end)end
if S<#n.issues then b.btn(244,704,228,46,aU(n.issues[S+1].n)..' ›',function()n.view=n.issues[S+1].n end)elseif J.n<p and f then b.btn(244,704,228,46,d(false,'New issue ›'),function()n.view=p end)end
b.bottom(bZ)
end
function n.fresh()return m.S(b.hero)~=nil and not bA(a7())end
n.monthName,n.headline=aU,function(J)return(a3(J.a[1]))end
n.DAILY,n.POOLS,n.ADS,n.article,n.current=bi,bj,aP,a3,a7
b.Press=n
local function aV()n.issues,n.view,n.mon,n.plan,n.gap,n.recent={},nil,0,nil,3,{}end
n.fx=bm
x.reg('press',{reset=aV,day_step=cK,week_end=bU,extra=function()return{i=n.issues,m=n.mon,p=n.plan,g=n.gap,r=n.recent,s=n.rng}end,
setExtra=function(q)aV()n.issues,n.mon,n.plan,n.gap,n.recent=q.i or{},q.m or 0,q.p,q.g or 3,q.r or{}n.rng=q.s or n.rng
for z=#n.issues,1,-1 do local J=n.issues[z];if type(J)~='table'or not J.a or not aP[J.ad or 0]then table.remove(n.issues,z)end end
end,screens={press=cQ},})
end
