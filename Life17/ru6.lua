local x=L17
do
local b=x.V
local P,H,A,ao,M=x.math.fl,x.math.min,x.math.max,x.math.round,x.math.clamp
local d,a8,bi,aD=b.L,b.esc,b.unesc,b.roll
local m,V,Z,E=b.World,b.Civic,b.Know,b.Hero
local cu={[0]='ĞĞµĞ·Ğ°Ğ²Ğ¸ÑĞ¸Ğ¼Ñ‹Ğ¹','Ğ ÑĞ´Ğ¾Ğ²Ğ¾Ğ¹ ÑƒÑ‡Ğ°ÑÑ‚Ğ½Ğ¸Ğº','Ğ“Ğ»Ğ°Ğ²Ğ° Ğ³Ñ€ÑƒĞ¿Ğ¿Ñ‹','Ğ“Ğ»Ğ°Ğ²Ğ° Ğ³Ğ¾Ñ€Ğ¾Ğ´Ğ°','Ğ“Ğ»Ğ°Ğ²Ğ° ÑÑ‚Ñ€Ğ°Ğ½Ñ‹'}
local ct={}local e={nextCid=1,bets={},bookie=nil,betNet4w=0,selfBanUntil=0,contracts={},rank=0,orgCid=0,endorsements=0,orgTreasury=0,lastVoteWeek=0,lastMissionDay=-99,lastEveningDay=-1,
deadNpcs={},mission=nil,}function e.rankTitle()return(b.ru and cu or ct)[e.rank or 0]end
function e.placeBet(f,bg,c9,c1)local a=b.person
if not a or bg<=0 or a.cash<bg then return false,d('ùCPÍuYÄ =')end
if(b.elapsed or 0)<(e.selfBanUntil or 0)then
return false,d('şDÍuFÛÄ~oÍ[Dä')end
if e.bookie and e.bookie.cid==f then
return false,d('öÌÅø fDKÃÏ~yp')
end
return x.tx(function()a.cash=a.cash-bg
for o=#e.bets,1,-1 do if e.bets[o].status~='open'then table.remove(e.bets,o)end end
e.betSeq=(e.betSeq or 0)+1
local C=e.betSeq
local s={id=C,cid=f,stake=bg,odds10=c9 or 24,matchDay=c1 or((b.elapsed or 0)+(6-H(5,b.weekday()))),
status='open',}e.bets[#e.bets+1]=s
return true,s
end)end
function e.settleBet(s,cW)local a=b.person
if not s or s.status~='open'or not a then return false end
return x.tx(function()local aL=cW
if not aL then
local ai=b.rollHero(100)
aL=ai<=6 and'cancel'or ai<=42 and'win'or'loss'end
if aL=='cancel'then
a.cash=a.cash+s.stake
s.status='cancelled'e.lastBetMsg=d('Ğœ Á -  â€”  $'..s.stake..' ÿÁ.')elseif aL=='win'then
local bd=ao(s.stake*s.odds10/10.0)a.cash=a.cash+bd
e.betNet4w=(e.betNet4w or 0)+(bd-s.stake)s.status='won'e.lastBetMsg=d('ÀúĞ‘Ğ•şĞ 2:1! ö +$'..bd..' ( +$'..(bd-s.stake)..')!')
else
e.betNet4w=(e.betNet4w or 0)-s.stake
s.status='lost'e.lastBetMsg=d('ÀĞ úĞ˜Ğ“Ğ Ğ«Ğ¨ 0:2! ÷ -$'..s.stake..'  .')end
return true,s.status
end)end
function e.openBookie(f,aT,cF)
local a=b.person
local a4=cF or 60
if b.Biz and b.Biz.openNew then
local F,ad=b.Biz.openNew(f,6,a4,aT and d('Ğ‘NT^T')or d('ÀYMÄ~@LPp'),aT)if not F then return false,ad end
e.bookie={cid=f,licensed=aT and true or false,cash=a4,reserved=0,firmId=ad.id}
return true
end
local by=(aT and 60 or 15)+a4
if not a or a.cash<by then return false,d('ù ')..b.dollars(by)end
return x.tx(function()a.cash=a.cash-by
e.bookie={cid=f,licensed=aT and true or false,cash=a4,reserved=0}return true
end)end
function e.createPrivateLoan(aM,da,f,aK,dv,cg)local a=b.person
if not a or aK<=0 then return false end
local bl=0
for u,g in ipairs(e.contracts)do
if g.status=='active'then
bl=bl+1
if aM=='borrower'and g.role=='borrower'then return false,d('÷XLBóOCæO~èDÄ~W.')end
end
end
if bl>=3 then return false,d('ùCÛCÁ Z]ÃJ.')end
if aM=='lender'and a.cash<aK then return false,d('ùCPÍ= RÎAo')end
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
ah=H(ah,g.partyCash or ah)if ah<=0 then return false,d('Ğ£ WOñ=K=')end
elseif a.cash<ah then
return false,d('ùCPÍ=')end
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
g.principal=0;g.interestAcc=0;g.status='closed'Z.addContact(g.party,d(''),g.cid,12)elseif a2=='negotiate'then
g.dueDay=(b.elapsed or 0)+7
local cf=H(g.partyCash or 0,P((g.principal+g.interestAcc)*0.35))
if cf>0 then e.applyContractPayment(g,cf)end
elseif a2=='court'then
if a.cash<10 then b.err=d('÷  $10.')end
if a.cash>=10 then
a.cash=a.cash-10
local aS=H(g.partyCash or 0,g.principal+g.interestAcc)if aS>0 then e.applyContractPayment(g,aS)end
end
elseif a2=='intimidate'then
local aS=H(g.partyCash or 0,g.principal+g.interestAcc)if aS>0 then e.applyContractPayment(g,aS)end
Z.addContact(g.party,d(''),g.cid,-35)local j=m.Cities()[g.cid]local cz=(b.EduLaw and b.EduLaw.arrestChance(j,15))or 35
if b.rollHero(100)<=cz and b.EduLaw then
b.EduLaw.openCase(g.cid,d('öPQDÏ'),45,14,3)end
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
e.NEED={2,5,9}function e.canPromote()local bG=e.NEED[e.rank]if not bG then return false,d('öCDeAV.')end
if e.endorsements<bG then return false,d('ùîÒÖM=Ä MÉO&')..bG..d('GzI')..e.endorsements end
return true
end
function e.promoteRank(bR,dn)local f=e.orgCid>0 and e.orgCid or m.S(b.hero)or 1
local j=m.Cities()[f]local bs=dn or#e.orgCitiesInCountry(j and j.country or 1)return x.tx(function()
if e.rank==1 and e.endorsements>=2 then
e.rank=2;e.orgTreasury=120;return true
elseif e.rank==2 then
e.rank=3;e.orgTreasury=e.orgTreasury+250;return true
elseif e.rank==3 then
if bs<2 then return false,d('ö DJfY[pOoø^â€”R~J Ğ“ÌB]Î')end
local dr=bR or bs
if dr*2>bs then
e.rank=4;e.orgTreasury=e.orgTreasury+600;e.lastVoteWeek=P((b.elapsed or 0)/7)return true
end
return false,d('ùÍÛDBWÙZ êZ DJÄ')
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
function e.removeDeadNpc(bH)
e.deadNpcs[bH]=true;if b.Owner then b.Owner.bury(bH)end
for z=#Z.contacts,1,-1 do
if Z.contacts[z].name==bH then table.remove(Z.contacts,z)end
end
end
function e.startMission(f)if e.mission and e.mission.stage~='done'then return false end
e.lastMissionDay=b.elapsed or 0
local bb=V.mayor({originId=f*19+3})if e.deadNpcs[bb]then bb=bb..' II'end
return x.tx(function()e.mission={id=(b.txSeq or 0)+1,cid=f,targetNpc=bb,reward=55+e.rank*15,stage='conflict',outcome='',
}return true,e.mission
end)end
function e.resolveMission(ak,bt)local k=e.mission;local a=b.person
if not k or k.stage=='done'or not a then return false end
if ak=='ask_kill'then
return x.tx(function()k.stage='confirm_kill';return true end)
elseif ak=='cancel_kill'then
return x.tx(function()k.stage='conflict';return true end)end
return x.tx(function()local j=m.Cities()[k.cid]local ai=bt or b.rollHero(100)local bS=bt and 0 or E.craftLevel(a,24)if ak=='abort'then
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
local cy=bt or aD(k.id*37,(b.elapsed or 0)+707,100)if cy<=A(6,cA-P(bS/5))and b.EduLaw then
b.EduLaw.openCase(k.cid,ak=='confirm_kill'and d('Ğ¢yCzO')or d('ùÁ'),120,ak=='confirm_kill'and 60 or 21,3)k.outcome=k.outcome..'+arrested'end
end
return true,k.outcome
end)end
local function di(a,G)
for u,s in ipairs(e.bets)do
if s.status=='open'and(b.elapsed or 0)>=s.matchDay then e.settleBet(s)end
end
e.betNet4w=P((e.betNet4w or 0)*0.75)for u,g in ipairs(e.contracts)do
if g.status=='active'then
e.accrueContractWeek(g)if g.role=='lender'then
g.partyCash=(g.partyCash or 0)+6+b.rollHero(10)local R=H(g.partyCash,12,g.principal+g.interestAcc)if R>0 and b.rollHero(100)<=75 then
e.applyContractPayment(g,R)if G then G.earned=(G.earned or 0)+R end
end
elseif(b.elapsed or 0)>=g.dueDay then
local bw=H(g.principal+g.interestAcc,A(10,P((g.principal+g.interestAcc)*0.25)))g.dueDay=(b.elapsed or 0)+7
if a.cash>=bw then e.applyContractPayment(g,bw)else
g.late=(g.late or 0)+1
a.stress=M((a.stress or 0)+10,0,100)local al
if g.late>=3 and b.rollHero(100)<=60 then
a.health=A(5,a.health-18);g.interestAcc=g.interestAcc+6
al=d('ısSpdìôÓ:Rr*AAu*A$6 tW.')else
al=d('Ğ§DÄ~W ËFe&ÕÒ$')..bw..d(',  .')
end
b.log(d('ş'),al)if G then G.stopReason=al end
end
end
end
end
for o=#e.contracts,1,-1 do if e.contracts[o].status~='active'then table.remove(e.contracts,o)end end
if e.rank>=2 and a.alive then
local bA=e.rank==2 and 12 or e.rank==3 and 30 or 70
a.cash=a.cash+bA;e.orgTreasury=e.orgTreasury+bA
if G then G.earned=(G.earned or 0)+bA end
local co=P((b.elapsed or 0)/7)if e.rank==4 and co-(e.lastVoteWeek or 0)>=(x.cfg.mafiaTermWeeks or 13)then
e.lastVoteWeek=co
local j=m.Cities()[e.orgCid]
local p=A(2,#e.orgCitiesInCountry(j and j.country or 1))local bf=0
for u=1,p do if b.rollHero(100)<=52+H(20,e.endorsements)then bf=bf+1 end end
local u,aL=e.runUnionVote(bf,p-bf)local al=aL=='kept'and d('÷õ Mó*RrÌÏ~DJÄ.')or d('÷õRJ ÉEÌHıBBæwOç.')
b.log(d('÷õ'),al)if G then G.stopReason=al end
end
end
end
local function cS()local a=b.person;local f=m.S(b.hero);local j=m.city(b.hero)if f and j and j.ghost then f=nil end
b.header(d('ı  '))b.tabs({d('÷'),d('Ğ—'),d('Ğ“')})
if b.filter==1 then
local aF=b.EduLaw and b.EduLaw.countryLaw(m.C(b.hero))local bq=(b.elapsed or 0)<e.selfBanUntil
b.text(16,210,d('Ğ˜å MsO =Å&')..b.dollars(e.betNet4w)..(bq and(d(' joÍÿÁ ')..(e.selfBanUntil-b.elapsed)..d(' .'))or''),448,18)
local h=240
if e.lastBetMsg then h=b.wrap(e.lastBetMsg,h,444,24,2)+8 end
if f then
if not bq then
for u,aW in ipairs({5,20})do
b.btn(aW==5 and 8 or 244,h,228,60,d('÷ $')..aW,function()if not b.Week.spend(30)then return end
local F,s=e.placeBet(f,aW,24)
if not F then b.err=s else e.settleBet(s)end
end)end
b.text(16,h+66,d('ÀusBPK2,4 tYUGrìNÒ36  100.'),448,16)h=h+94
end
b.btn(8,h,464,58,d('öN BT~ypdj$7G3 G9ã*'),function()
if e.lastEveningDay==b.elapsed then b.err=d('ùBàY^[ÃypC@J@X.');return end
if a.energy<15 then b.err=d('ùîÒ@^d15 YFD.');return end
if b.Week.spend(180)then
e.lastEveningDay=b.elapsed
a.cash=a.cash+7;a.energy=a.energy-9
e.lastBetMsg=d('ö  : +$7.')end
end)h=h+66
local cD=e.bookie
if not cD then
b.btn(8,h,464,58,d('úÜIÏõ ypqj$220'),function()
if not aF or aF.betRule~=0 then b.Ward.choose(6);return end
b.confirm(d('úÜINçõ yp?'),aF and aF.betRule==0 and d('ö Ñå~DJfDAJæe&ypBÍàLU.')or d('ö Ñå~DJfÑÈ=oyU&Tõ =ÅõR[uÌh.'),function()
local F,k=e.openBookie(f,aF and aF.betRule==0,60)if F then b.open('business',1)else b.err=k end
end,d('ú'))end)else
b.btn(8,h,464,58,d('Ğ£JÚIÏ~y]'),function()b.open('business',1)end)end
if not bq then
b.btn(8,h+66,464,54,d('ØVŞCDA[28 ='),function()x.tx(function()e.selfBanUntil=(b.elapsed or 0)+28 end)end)end
end
elseif b.filter==2 then
local ae={}for u,g in ipairs(e.contracts)do if g.status=='active'then ae[#ae+1]=g end end
local h=208
if#ae==0 then h=b.wrap(d('şDõÿ JÆtVHĞ§DÄ~oÁ fæÍJÏGÒAËÿÇW OÈfDV.'),h+4,444,24)+8 end
for u,g in ipairs(ae)do
b.card(8,h,464,102)b.bold(16,h+6,g.party..' Â· '..(g.role=='lender'and d('WeRÓ $')or d('  $'))..(g.principal+g.interestAcc),444,19)b.text(16,h+30,d(' õ +$')..g.wkFee..(g.role=='borrower'and(d(' jFtN× ')..A(0,g.dueDay-(b.elapsed or 0))..d(' .'))or''),444,16)
if g.role=='lender'then
b.btn(14,h+52,110,44,d('ş.'),function()e.resolveOverdue(g,'negotiate')end)b.btn(128,h+52,110,44,d('÷ $10'),function()e.resolveOverdue(g,'court')end)b.btn(242,h+52,110,44,d('À'),function()e.resolveOverdue(g,'forgive')end)
b.btn(356,h+52,110,44,d('Ğ£'),function()e.resolveOverdue(g,'intimidate')end)else
local ba=g.principal+g.interestAcc
b.btn(14,h+52,224,44,d('ö $')..H(20,ba),function()local F,k=e.applyContractPayment(g,H(20,ba));b.err=not F and k or nil end)
b.btn(242,h+52,224,44,d('Ğ—: $')..ba,function()local F,k=e.applyContractPayment(g,ba);b.err=not F and k or nil end)end
h=h+110
end
if f and#ae<3 then
b.btn(8,h,464,58,d('şÇTõ $60 M $3é=Åõ'),function()
local F,k=e.createPrivateLoan('lender',d('À'),f,60,3,23);b.err=not F and k or nil
end)b.btn(8,h+66,464,58,d('ØÚI$50 M $4é=Åõ'),function()b.confirm(d('öÚIèDÄ~oÁ?'),d('ödMSC$50Hıõ =Åõ W JDÁK[$4 AÆhVïVóHĞ¢AËFAM â€” BeÓAìKÔU.'),function()
local F,k=e.createPrivateLoan('borrower',d('Ğ§DX^T'),f,50,4,200);b.err=not F and k or nil
end,d('ö'))end)end
else
b.bold(16,210,e.rankTitle(),448,21)if e.rank>0 then b.text(16,238,d('ÀpORM=U&')..e.endorsements..d(' juÿ^TB')..b.dollars(e.orgTreasury),448,17)end
local k=e.mission
if k and k.stage~='done'then
local h=b.wrap(d('À: ')..k.targetNpc..d('. À $')..k.reward..d('HĞ—ÊIÒMÕIÓ+qAMDIMã.'),270,444,24)
if k.stage=='confirm_kill'then
h=b.wrap(d('Ğ­È=uJ&QZtÆ×=K êBXàÎ.'),h+8,444,24)b.btn(8,h+16,464,64,d('úTPïKDh'),function()e.resolveMission('cancel_kill')end)
b.btn(8,h+90,464,64,d('ÀYóŞDÏ'),function()e.resolveMission('confirm_kill')end)else
local D={{d('ú'),'abort'},{d('şZpSá'),'negotiate'},{d('÷ÅÇ× F'),'nonlethal'},{d('Ğ£...'),'ask_kill'}}
for z,bL in ipairs(D)do
b.btn(8,h+16+(z-1)*68,464,60,bL[1],function()e.resolveMission(bL[2])local bE=e.mission
if bE and bL[2]~='ask_kill'and a.alive then
b.err=({aborted=d('öd@TLÆ.'),negotiated=d('şZp*ÆGMZ[PR.'),talks_failed=d('ßZp fÖQHĞ CUh.'),completed_nonlethal=d('÷ÅUHÀPBMX.')})[(bE.outcome or''):gsub('%+arrested','')]or b.err
if(bE.outcome or''):find('arrested',1,true)then b.err=d('öroNL&XXeã.')end
end
end)end
end
elseif f then
local ag=7-((b.elapsed or 0)-e.lastMissionDay)b.btn(8,276,464,62,ag>0 and(d('ÀpO~VGoAN× ')..ag..d(' .'))or d('öÚIUCMÉOCj4 G20ã*'),function()
if ag>0 then return end
if a.energy<25 then b.err=d('ùîÒ@^d25 YFD.');return end
if b.Week.spend(240)then a.energy=a.energy-20;e.startMission(f)end
end)if e.rank==0 then
b.btn(8,346,464,62,d('öDŞÃêçõ É'),function()
b.confirm(d('öDŞÃÉ?'),d('öÓ XÕKÎÇMÉOGBrFDBDeAâ€” WõHÀWø^AÙsAÑÈoVÚ&ZNCX+ãOSá.'),function()
e.joinOrganization(f)for u,g in ipairs(Z.contacts)do if g.cid==f then g.trust=A(0,(g.trust or 0)-8)end end
end,d('ö'))end)else
local F,a0=e.canPromote()b.btn(8,346,464,62,d('ÀFŞsõÿõ De'),function()
if not F then b.err=a0;return end
local bv,cU=e.promoteRank();b.err=not bv and cU or nil
end)if not F then b.text(16,416,a0,448,17)end
end
end
end
b.bottom(b.go(f and'place'or'deals'))end
function e.pack()local ay,ac,bu={},{},{}for u,s in ipairs(e.bets)do
ay[#ay+1]=table.concat({s.id,s.cid,s.stake,s.odds10,s.matchDay,s.status},':')end
for u,g in ipairs(e.contracts)do
ac[#ac+1]=table.concat({g.id,g.role,a8(g.party),g.cid,g.principal,g.interestAcc,g.wkFee,g.dueDay,g.partyCash,g.status},':')end
for o in pairs(e.deadNpcs)do bu[#bu+1]=a8(o)end
local k=e.mission
local c4=k and table.concat({k.id,k.cid,a8(k.targetNpc),k.reward,k.stage,a8(k.outcome or'')},':')or''return table.concat({e.nextCid,e.rank,e.orgCid,e.endorsements,e.orgTreasury,e.betNet4w,e.selfBanUntil
},':')..'|'..table.concat(ay,',')..'|'..table.concat(ac,',')..'|'..table.concat(bu,',')..'|'..c4
end
function e.unpack(bM)e.bets,e.contracts,e.deadNpcs,e.mission={},{},{},nil
e.bookie,e.lastVoteWeek,e.lastMissionDay,e.lastEveningDay,e.lastBetMsg,e.betSeq=nil,0,-99,-1,nil,0
e.nextCid,e.rank,e.orgCid,e.endorsements,e.orgTreasury,e.betNet4w,e.selfBanUntil=1,0,0,0,0,0,0
if not bM or bM==''then return end
local b4,cE,cJ,cM,bF=bM:match('^([^|]*)|([^|]*)|([^|]*)|([^|]*)|(.*)$')if b4 then
local r={}for q in(b4..':'):gmatch('([^:]*):')do r[#r+1]=tonumber(q)or 0 end
e.nextCid,e.rank,e.orgCid,e.endorsements,e.orgTreasury,e.betNet4w,e.selfBanUntil=r[1],r[2],r[3],r[4],r[5],r[6],r[7]end
for aY in(cE or''):gmatch('[^,]+')do
local C,f,aW,c8,c2,dj=aY:match('^(%d+):(%d+):(%d+):(%d+):(%d+):([^:]+)$')
if C then e.bets[#e.bets+1]={id=tonumber(C),cid=tonumber(f),stake=tonumber(aW),odds10=tonumber(c8),matchDay=tonumber(c2),status=dj}end
end
for aY in(cJ or''):gmatch('[^,]+')do
local a={};for q in(aY..':'):gmatch('([^:]*):')do a[#a+1]=q end
if#a>=10 then
e.contracts[#e.contracts+1]={id=tonumber(a[1]),role=a[2],party=bi(a[3]),cid=tonumber(a[4]),principal=tonumber(a[5]),interestAcc=tonumber(a[6]),wkFee=tonumber(a[7]),dueDay=tonumber(a[8]),partyCash=tonumber(a[9]),status=a[10],}end
end
for aY in(cM or''):gmatch('[^,]+')do e.deadNpcs[bi(aY)]=true end
if bF and bF~=''then
local a={};for q in(bF..':'):gmatch('([^:]*):')do a[#a+1]=q end
if#a>=6 then
e.mission={id=tonumber(a[1]),cid=tonumber(a[2]),targetNpc=bi(a[3]),reward=tonumber(a[4]),stage=a[5],outcome=bi(a[6])}
end
end
end
b.Under=e
x.reg('underworld',{placeBet=e.placeBet,settleBet=e.settleBet,createPrivateLoan=e.createPrivateLoan,accrueContractWeek=e.accrueContractWeek,applyContractPayment=e.applyContractPayment,promoteRank=e.promoteRank,
runUnionVote=e.runUnionVote,startMission=e.startMission,resolveMission=e.resolveMission,morning=function(a,G)if e.mission and e.mission.stage~='done'and G then
G.stopReason=d('úUCMÉOCæÍÔUEæO!')
end
end,week_end=di,extra=function()local b8={}for u,g in ipairs(e.contracts)do b8[g.id]=g.late end
return{b=e.bookie,v=e.lastVoteWeek,m=e.lastMissionDay,e=e.lastEveningDay,s=e.betSeq,late=b8}end,setExtra=function(q)
e.bookie,e.lastVoteWeek,e.lastMissionDay=q.b,q.v or 0,q.m or-99
e.lastEveningDay,e.betSeq=q.e or-1,q.s or 0
for u,g in ipairs(e.contracts)do g.late=q.late and q.late[g.id]or 0 end
end,pack=e.pack,unpack=e.unpack,deal_cards=function(ab)
for u,g in ipairs(e.contracts)do
if g.status=='active'then
ab[#ab+1]={d('ş #')..g.id..': $'..(g.principal+g.interestAcc),function()b.open('underworld',2)end}break
end
end
if e.mission and e.mission.stage~='done'then
ab[#ab+1]={d('÷Ğ úĞ§ùú&úUCMÉO'),function()b.open('underworld',3)end}
end
end,screens={underworld=cS},})
end
do
local b=x.V
local P,bY,H,A,ao,M=x.math.fl,x.math.abs,x.math.min,x.math.max,x.math.round,x.math.clamp
local d=b.L
local m,V,Z,E,Y=b.World,b.Civic,b.Know,b.Hero,b.Items
local i={origin=1,s=nil,pending=false,
goal=0,goalDone=false,mods={},}local t={list={},pending=nil,next=25,news=nil}b.Story,b.Events=i,t
local O
local function v(X)return X and d(X[1],X[2])or''end
local function bT(j)return(j.d and(j.d.care+j.d.clean+j.d.safe)or 10)+(j.class or 1)*6+(j.now or 0)*2 end
local function be(aa,dg)local ax,ay
for u,C in ipairs(aa)do
local c=dg(m.Cities()[C],C)if c and(not ay or c>ay)then ax,ay=C,c end
end
return ax
end
local function cm(aa)return be(aa,function(j)return j.class==1 and 100-bT(j)-(j.now or 0)*10 or nil end)end
local function bN(aa)return be(aa,function(j)return bT(j)end)end
local function db(aa)return be(aa,function(j)return j.class>=2 and 100-bT(j)or nil end)end
local function c3(aa)return be(aa,function(j)return(j.now or 0)*10-(j.d and j.d.clean or 5)end)end
local function an(f,c7,ch)local g=m.Cities()[f]local dw,dy=m.xy(g.cells[1])local B={}for C,j in ipairs(m.Cities())do
if C~=f and not j.ghost and(not j.roadNet or j.roadNet==g.roadNet)and(not ch or ch(j))then
local dx,dz=m.xy(j.cells[1])B[#B+1]={C,bY(dw-dx)+bY(dy-dz)}
end
end
table.sort(B,function(r,s)if r[2]==s[2]then return r[1]<s[1]end;return r[2]<s[2]end)local y=B[H(c7 or 1,#B)]return y and y[1]or f
end
local function av(f,k)k.cid=f;i.mods[#i.mods+1]=k;return k end
local function L(bO,bx,aM,f,dp)local g=Z.addContact(d(bO,bx),aM,f,0);g.trust=dp;return g end
local function ci(dk,bO,bx)b.log(dk,d(bO,bx))end
local aq={{id='plain',story='letter',t={'ú '},d={'Ğ YU~êG=UE=GOTä ë'}},{id='village',story='road',native=true,pick=cm,t={'Ğ“ '},
d={'ùAÛOøGAJ@GÃTf$6'},go=function(a)a.cash,a.bagType,a.rations,a.edu,a.familyTier,a.meds=6,0,4,1,1,0
E.gainCraft(a,8,14);a.housing,a.homeCid='relatives',a.home
end},{id='ruins',story='rebuild',native=true,pick=db,t={'Ğ“êéÉX'},
d={'ÀÙCsdøQQ Yí+HĞ­Èh +'},go=function(a,f)a.cash,a.rations,a.noKin=16,3,true
av(f,{clean=-7,care=-7,safe=-5,econ=-40,left=260,total=260,ruin=1})if b.Past then b.Past.makeRuin(f);V.economy()end
Y.ownedHome[f]={cond=2,upkeep=4,tenant=false,rentRate=20}E.gainCraft(a,4,8)end},{id='lame',story='own_way',pick=bN,t={'Ğ‘P~êGF^U'},d={'şeAzGÒT~ ÎÁïÉ='},
go=function(a)a.cash=110;a.traits.lame=true;Y.bag[15]=1;a.stats[6]=H(10,a.stats[6]+1)end},{id='face',story='own_way',pick=bN,t={'Ğ‘P~êGuÁUCÔø'},d={'ùBhrhõáGÃypqfZ'},
go=function(a)a.cash=95;a.traits.scar=true;a.stats[2]=H(10,a.stats[2]+1)end},{id='lungs',story='own_way',pick=c3,t={'÷ Á'},d={'öJRQKÇ oYyE'},
go=function(a)a.cash=58;a.traits.lungs=true;a.meds=2;a.health=78;a.chronic=1 end},{id='deaf',story='own_way',native=true,t={'Ğ“'},d={'Ğ ADNBA[ÏÉ'},go=function(a,f)a.cash=40;a.traits.deaf=true;E.gainCraft(a,7,26)
L('ĞœĞ°ÑÑ‚ĞµÑ€ ĞĞºĞ¸Ğ¼','Master Akim',d('èZÿGXÍz'),f,48)end},{id='debt',story='debt',native=true,t={'÷wÄ~W'},d={'úø İ* +G^A$180 W'},
go=function(a,f)a.cash=24;a.familyTier=1
b.EduLaw.loans[1]={id=1,country=m.Cities()[f].country,principal=180,rate=0.12,accruedInt=0,weeklyPay=5,nextDueDay=14,stage=0,kind='family'}end},{id='prison',story='second',t={'À õ'},
d={'÷uYG$11 AoÆG@põRCÚ'},go=function(a,f)a.cash,a.traits.record,a.noKin,a.housing,a.homeCid=11,true,true,'none',0
a.stats[1]=H(10,a.stats[1]+1);a.tent=true;a.rations=3
L('Ğ“Ñ€Ğ¸ÑˆĞ° Ğ¡Ğ¸Ğ¿Ğ»Ñ‹Ğ¹','Hoarse Gregory',d('ÅAz'),f,40)
end},{id='heir',story='house',t={'ù'},d={'Ğ§î~ê A+G@pR@-ÏKÉV'},go=function(a,f)a.cash,a.noKin=20,true
Y.ownedHome[f]={cond=1,upkeep=6,tenant=false,rentRate=30}
end},{id='refugee',story='stranger',foreign=true,t={'Ğ‘ø'},d={'Ğ§î^DJXGAFÄGAX+'},go=function(a)a.cash,a.traits.foreign,a.noKin,a.housing,a.homeCid=9,true,true,'none',0
a.tent,a.rations=true,4;a.stats[2]=H(10,a.stats[2]+1)end},{id='orphan',story='sibling',t={'÷FBÿÍzÉ'},d={'örJ*AÃìõCUEÍXo'},go=function(a)a.cash,a.noKin,a.familyTier,a.housing,a.homeCid=19,true,1,'none',0 end},
{id='soldier',story='comrade',t={'÷WÎKMCÏÄ'},d={'öÿGy^AîCÆ'},go=function(a,f)a.cash,a.bagType,a.rations,a.chronic,a.stress,a.health=22,3,5,1,38,80
a.stats[1],a.stats[2]=H(10,a.stats[1]+1),H(10,a.stats[2]+1);a.tent=true;a.traits.shell=true
end},{id='sailor',story='shore',t={'Ğœpt[Nà'},d={'÷ÒÆLGBYŞEwCd@ÖÔ'},
go=function(a,f)a.cash,a.noKin,a.housing,a.homeCid,a.bagType=46,true,'none',0,2
E.gainCraft(a,6,16);E.gainCraft(a,4,8)L('Ğ‘Ğ¾Ñ†Ğ¼Ğ°Ğ½ Ğ ÑĞ±Ğ¾Ğ¹','Pockmarked Boatswain',d('RàEX'),f,42)end},{id='outcast',story='will',native=true,pick=bN,t={'Ğ›ÁÄ~XsDh'},
d={'Ğ‘P^wGoÜë^óGYíyDõ'},go=function(a)a.cash,a.familyTier,a.noKin,a.outcast,a.edu=14,3,true,true,A(3,a.edu or 1);a.housing,a.homeCid='none',0;a.stats[5]=H(10,a.stats[5]+1)end},
{id='artist',story='canvas',t={'Ğ¥Ot× F'},d={'ú[ÎX^TXGABqsSJ'},go=function(a)a.cash,a.familyTier,a.rations=12,1,1;a.stats[6]=H(10,a.stats[6]+2);a.mood=60;E.gainCraft(a,5,18)end},
{id='exile',story='exile',foreign=true,t={'÷'},d={'öRLABDPõHúPïEÚOøÓ'},go=function(a)a.cash,a.traits.foreign,a.traits.record,a.noKin,a.housing,a.homeCid=30,true,true,true,'none',0
a.edu=A(3,a.edu or 1);E.gainCraft(a,15,20);a.rations=3
end},{id='farmer',story='land',native=true,pick=cm,t={'Ğ—LeX^w'},d={'ş+GMG]BA$140 ç'},go=function(a,f)
a.cash,a.rations,a.familyTier,a.noKin=18,6,1,true
E.gainCraft(a,8,24)Y.ownedHome[f]={cond=5,upkeep=4,tenant=false,rentRate=15,up={garden=1}}b.EduLaw.loans[1]={id=1,country=m.Cities()[f].country,principal=140,rate=0.12,accruedInt=0,weeklyPay=4,nextDueDay=21,stage=0,kind='family'}
end},}i.ORIGINS=aq
function i.originTitle(z)return v(aq[z or i.origin].t)end
local bX={lame={{'Ğ¥'},{'Ğ¨éMpBJBQGÉ eC[4 HÀ+õKFDGJMKAè^J@.'}},
scar={{'úA[Ôø'},{'ö ypdNK=@UGMñ=KMYBDHÀ+ÍyDõ.'}},lungs={{'÷ Á'},{'Ğ—]CfÖC90GW×AèÿHÀ+õKD~êGÁCLÈAÜ.'}},
deaf={{'Ğ“'},{'ßZpdÔõKse=GÃypdNKæHÀ+ÍZ~JK(r1930 .).'}},shell={{'ı'},{'ùNdJDKT~eIÓGîCàEÃ=HÀ+õKõG@ ADiGS^Eyø.'}},
record={{'÷'},{'Ğ¥îCNK[J@GMñfXNÁC26 =ÅID.'}},foreign={{'Ğ§'},{'şZNCJDÁKse=CòÖC26 =ÅIJ@.'}},
}function i.traitLines(a)local B={}for u,o in ipairs({'lame','scar','lungs','deaf','shell','record','foreign'})do
if a.traits and a.traits[o]then B[#B+1]={v(bX[o][1]),v(bX[o][2])}end
end
return B
end
function i.trustGain(a,p)if a.traits and((a.traits.deaf and not Y.hasItem(16))or(a.traits.foreign and(a.weeksExp or 0)<26))then return A(1,P(p*0.6))end
return p
end
local function S(f)return m.S(b.hero)==f end
local function R(a,p)if a.cash<p then b.err=d('ùCPÍ=&ÕÒ')..b.dollars(p);return false end
a.cash=a.cash-p;return true
end
local function bJ(f)return Y.ownedHome[f]end
local function ap(a,c,du)return(a.weeksExp or 0)-(c.wk or 0)>=du end
local function w(a,p)a.stress=M((a.stress or 0)-p,0,100);a.mood=M((a.mood or 60)+p,0,100)end
local function N(f,p)if b.Politics then b.Politics.addFame(f,p)end end
local function a9()
local bP=0
for u,aC in ipairs(b.EduLaw and b.EduLaw.loans or{})do if aC.kind=='family'then bP=bP+aC.principal+aC.accruedInt end end
return bP
end
local am={{{'ş'}}}local aR={letter={t={'÷ëJ^JÆT'},{x={'ßJ^@øZä~ÿGdXôJÆç&=ä~÷B êB{c} høÇÍXo o = AfóÕHĞ‘BMQQGÒMÆIX.'},o={{{'÷ÑŠ×ŞAè'}}},aim={'şÇEêB{c}'},
start=function(c,f)c.cid=an(f,2)end,done=function(a,c)return S(c.cid)end},{x={'÷BTLïDi+éCE@&íNKLeçõ TõHÀFÁ JÆçGQ AWEWLHûúøR XråBüGâ€”ãTL .'},
o={{{'öÚI$30 â€”RÁGÈq=Ez'},function(a)a.cash=a.cash+30 end},{{'ÀFDŞW'},function(a,c)L('Ğ¡Ğ°Ğ²Ğ²Ğ°','Savva',d(''),c.cid,62);a.hasRec=true;w(a,10);c.n=1 end},{{'ÀËŞXŞwÊ'},function(a,c)L('Ğ¡Ğ°Ğ²Ğ²Ğ°','Savva',d(''),c.cid,45);E.gainCraft(a,9,10);E.gainCraft(a,8,6);c.n=2 end}},
aim={'ÀFŞÿÁ BÊøBÏ~õ'},done=function(a,c)return b.elapsed-c.day>=60 end},{x={'ÀiEÆE êB{c}H÷BÍÉÄAh&T^J*G[ÖÊCòIDKAhBÑ„Ó*Hö yóCKe.'},o={{{'÷JOIÆ'},function(a,c)a.cash=a.cash+(c.n==1 and 70 or c.n==2 and 45 or 12);w(a,15)end}}}},
road={t={'ş]B NO'},{x={'Ğ‘ñZpS&@õB×õKYíJHö Nf=KAJèGAÌAr+GBEÔàEêB{c} eIHùB]qAòõ =Åõ ÕÒ@^d$25.'},
o=am,aim={'÷yŞ$25&J@B[Ñ„NGYGMÄ~oJ@'},start=function(c,f)c.home=f;c.cid=an(f,1,function(j)return j.class>=2 end)end,done=function(a)return a.cash>=25 end},{x={'şeAuJÄHöF RÓ ìÁãÙs&N^æ*ByÇWYøGfPÍ$20 AJ ÉHûĞ£sIâ€” MÁüGâ€”ãTL .'},o={{{'úÇ$20 [WYø'},function(a,c)if not R(a,20)then return false end
av(c.home,{clean=3,care=1,left=1,total=0});V.refresh();N(c.home,20);a.energy=A(5,a.energy-20);c.n=1;w(a,10)ci(d('ıø'),'Ğ”ĞµÑ€ĞµĞ²Ğ½Ñ Ğ¿Ğ¾Ğ»ÑƒÑ‡Ğ¸Ğ»Ğ° Ñ‡Ğ¸ÑÑ‚ÑƒÑ Ğ²Ğ¾Ğ´Ñƒ.','The village has clean water now.')end},{{'Ğ‘NIeAAP'}}},
aim={'şuJïEêB{c}'},done=function(a,c)return S(c.cid)end},{x={'Ğ“ê {c}HĞ¢JhÄ~ÏGÖÊäGOÈf]hVáHĞ—ÊIfXõGRdA@çÎHĞœÒDÇw YUGÒXÇìÁïrBM Ü.'},o=am,aim={'÷ÚI*Á A@J@ÇVC=Å'},done=function(a,c)return Y.lease~=nil and ap(a,c,4)end},
{x={'Ğ˜ NAìEÆHĞ‘ñËKfìÇ=GBìÇ[JOHöOqî~Éy~ìÆU&ûĞœWYCJhõGTtdÑÈÅL()ğ'},
o={{{'ÀÇWY t'},function(a,c)L('Ğ—ĞµĞ¼Ğ»ÑĞº Ğ¢Ğ¸Ñ…Ğ¾Ğ½','Tikhon from home',d('ìLãs+'),c.cid,58);w(a,12)end},{{'ÀÙÇ+~$15'},function(a,c)if not R(a,15)then return false end;N(c.home,15);w(a,18)end}}}},
rebuild={t={'ÀYÚIê'},{x={'ÀWZ[Ôø Kä+HıWYødoÄGJ LGUõ iKYíÑ„XIâ€” RHĞ›õAUõKÃML A@K[h +&íDSGXSGDÚIU.'},
o={{{'ßJIoLRzCEw'},function(a,c)a.energy=A(5,a.energy-25);N(c.home,8)end}},start=function(c,f)c.home=f;c.cid=f end,aim={'úJ@ÇÊI3 =ÅA*AMOIÏ~+ E4/10'},
done=function(a,c)local T=bJ(c.home);return ap(a,c,3)or(T and T.cond>=4)end},{x={'ùBÿAuJÆIõHş= PK[YÒÅGAMKEiTHÀ@+RCoWLAAMóÕÆIRÓ.'},
o={{{'ıWYødAÖÏ pB($15ãÏ)'},function(a,c)if not R(a,15)then return false end;av(c.home,{clean=4,econ=6,left=1,total=0});V.refresh();N(c.home,15)end},{{'Ğ‘ÛOøBÃWC($15ãÏ)'},function(a,c)if not R(a,15)then return false end;av(c.home,{care=4,econ=6,left=1,total=0});V.refresh();N(c.home,15)end},
{{'ùU~p ($5ãÏ)'},function(a,c)if not R(a,5)then return false end;av(c.home,{safe=4,econ=6,left=1,total=0});V.refresh();N(c.home,12);a.stress=M(a.stress+8,0,100)end}},aim={'ÀFŞÊIMY'},done=function(a,c)return b.elapsed-c.day>=150 and S(c.home)end},
{x={'ùBq@ÜÌIÌTHùCÌ MÿGBÌñrøeO+ ApÔÖ UHörZKÃJ&ûĞ“ê XE+-ÈzHĞœdMwïBhğ'},
o={{{'÷ÌSïA@ZSïRJ'},function(a,c)N(c.home,35);a.hasRec=true end},{{'úTPá&PKÏàE+'},function(a)w(a,20)end}}}},own_way={t={'À-'},
{x={'ödìÖÔ&XLBK=GM+RHö VCQyCuÑŠO:éêC{c} DNBAîÿCrANKuÿõ QHĞ˜ ÕdÉAAWZ.'},
o={{{'ØMOIÊ'}}},aim={'şÇEêB{c}'},start=function(c,f)c.cid=an(f,1,function(j)return j.class>=2 or(j.now or 0)>0 end)end,done=function(a,c)return S(c.cid)end},{x={'ö QAUHùÈfLÍAf@YKÌH÷ëFDBöNBMThÍMä&ûĞ§àE? Ğ wÊGÿG@J^uàKeG*AõGt@p Òì?ü'},o={{{'Ğ wÊ&SïqDF'},function(a)E.gainCraft(a,7,14);E.gainCraft(a,11,10)end},
{{'öÿI($10 BPNL)'},function(a)if not R(a,10)then return false end
local C=a.traits.lame and 15 or a.traits.deaf and 16 or a.traits.lungs and 17 or 4
Y.bag[C]=1
ci(d('Ğ'),'Ğ’Ğ°Ğ¼ ÑĞ´ĞµĞ»Ğ°Ğ»Ğ¸: '..Y.def(C)[2]..'.','They made you: '..Y.def(C)[3]..'.')
end},{{'Ğ›õ'},function(a,c)L('Ğ’ĞµÑ€Ğ° Ğ¸Ğ· Ğ°Ñ€Ñ‚ĞµĞ»Ğ¸','Vera of the workshop',d(''),c.cid,64);a.hasRec=true;w(a,10)end}},aim={'úJ@Ç12 =ÅI[õ~J@'},done=function(a,c)return ap(a,c,12)end},
{x={'ùBÔøChrİU* eIÍzXøPHĞ£ =EBCsGAã@iK[hrëGÈdXVC@VHûöRÔHı?ü'},
o={{{'ßTÇÁ zÒAM'},function(a)local g=m.S(b.hero)or a.startCid;L('Ğ£Ñ‡ĞµĞ½Ğ¸Ğº ĞœĞ¸ÑˆĞºĞ°','Misha the pupil',d(' '),g,60);N(g,12);w(a,20)end},{{'şÇærQ'},function(a)w(a,10)end}}}},
debt={t={'úøZä~W'},{x={'úø İ* Ñ„Ó*õGõ qA$180 WHısSp Ğ›oIf~QZGíËDESVHûÀÚIWÌFé=ÅõGâ€”ãTL Gâ€” AdRÓAÎCMÉáğ'},
o=am,aim={'÷OŞW E$90 (ÌñûĞ‘ü)'},start=function(c,f)c.cid=f end,done=function()return a9()<=90 end},{x={'Ğ›oIìÁãÓHûÀWZXHĞ£hõHĞ•DIMu oÜIİLUCBN&@×AwYíAfJPGÈÕiğ'},o={{{'ú×AwYí(itÎ)'},function(a,c)for u,aC in ipairs(b.EduLaw.loans)do if aC.kind=='family'then aC.principal,aC.accruedInt=0,0 end end
if b.rollHero(100)<=40 then b.EduLaw.openCase(c.cid,d('ÀFÏ JU'),70,14,3);b.err=d('ùBÏLChrİU* PÉHùXeã.')else b.err=d('şW oÜHĞ§ÈEÃwY=GdfL.')end
end},{{'úTPïAPŞTtP*'},function(a)w(a,5);a.hasRec=true end}},aim={'ØÜIW MUDõ'},done=function()return a9()<=0 end},{x={'Ğ›oIóÕ JÆçHùBu]CMNt@ø&ûØ f[THùBTDBLe+Hú() MÁüHĞœLeä ôÖ.'},o={{{'÷JOIJÆç'},function(a,c)w(a,30);L('Ğ›Ğ°Ğ·Ğ°Ñ€ÑŒ','Lazar',d('~sSp'),c.cid,60)end}}}},
comrade={t={'ÀÆEZiÿ'},{x={'ö MÌCÿñKÆHĞæ~@L àEÃMsõõ U&ûĞ•ôåG@×AÓHÀCfóüHùByóCê {c} AAÔøGA+.'},
o={{{'ú'}},{{'÷XLBËz'},function(a,c)c.n=1;a.stress=M(a.stress+8,0,100)end}},start=function(c,f)c.cid=an(f,2)end,aim={'şÇEêB{c}'},done=function(a,c)return S(c.cid)end},
{x={'ĞærMTL MLHşóI@ÜBeÿ[ry~[ÉT AJRÁ MBEh~QHĞ—BÁ õy~VïLtrÌoAĞæHÀÆw K=EfEBY.'},
o={{{'úÇÆEAJTÇJ'},function(a,c)L('ĞœĞ°Ñ€Ñ„Ğ°, Ğ²Ğ´Ğ¾Ğ²Ğ° ĞĞ½Ğ´Ñ€ĞµÑ','Martha, Andrew\'s widow',d('Á '),c.cid,58);w(a,12);c.n=2 end},{{'÷TPGÈíM Fw'},function(a,c)L('ĞœĞ°Ñ€Ñ„Ğ°, Ğ²Ğ´Ğ¾Ğ²Ğ° ĞĞ½Ğ´Ñ€ĞµÑ','Martha, Andrew\'s widow',d('Á '),c.cid,48);a.stress=M(a.stress+6,0,100)end},
{{'úDŞÆEA$15'},function(a,c)if not R(a,15)then return false end;L('ĞœĞ°Ñ€Ñ„Ğ°, Ğ²Ğ´Ğ¾Ğ²Ğ° ĞĞ½Ğ´Ñ€ĞµÑ','Martha, Andrew\'s widow',d('Á '),c.cid,52);w(a,6)end}},aim={'öNÕïtU~O&@J@Ç8 =Å'},done=function(a,c)return ap(a,c,8)end},
{x={'ùõRRòÖCfËÕÆIKÄHĞ£F MT&TJh~AÔDéyõ Ô=çHĞœLtVGÈæ* DÇwGÈDFKİGAJhVGôôdrM~[İ.'},
o={{{'ùÆÇwRÁGÈMO'},function(a)a.traits.shell=nil;a.chronic=0;w(a,25)end},{{'ÀÙÇ@ZLõ j$8'},function(a)if not R(a,8)then return false end;a.traits.shell=nil;w(a,22);a.hasRec=true end}}}},
shore={t={'Ğ‘'},{x={'Ğ—w^fTèVáGAKÑåEåOHĞ‘øíZpS&ûöÁGìÔHĞ¢òIÆIŞÓGC+ fVáüHıpBÖLBJÁKAærUä.'},
o=am,start=function(c,f)c.cid=an(f,2)end,aim={'÷ÚI*Á A@J@Ç4 =Å'},done=function(a,c)return Y.lease~=nil and ap(a,c,4)end},{x={'Ğ‘øíìÁrUÏDGÕÿõãW:éêC{c} DKhBûĞ§TüHùCJuJÔ! Ğ•Á MD*A[ìW AÿKGÈXÍÕ.'},o={{{'ÀÇM@V'}},{{'ùCNsS'},function(a)a.stress=M(a.stress+5,0,100)end}},aim={'şÇEêB{c}'},done=function(a,c)return S(c.cid)end},
{x={'ûĞ§Tü DKhGî^AFXHĞ¥ísÌV:RNÕIÁéær*AMDŞXàBqXNU~A@ÜIÃ=~DWZõHûöÓ æPHödÁãSğ'},
o={{{'ö æ:RÚIWõ A@DS'},function(a)a.cash=a.cash+65;w(a,10)end},{{'ı XNU&DWZ^ûĞ§Tü'},function(a,c)L('Ğ‘Ğ¾Ñ†Ğ¼Ğ°Ğ½ Ğ ÑĞ±Ğ¾Ğ¹','Pockmarked Boatswain',d('ytDWZ~ûĞ§Tü'),c.cid,72);N(c.cid,25);a.cash=a.cash+20;w(a,20)end}}}},
will={t={'ØÜë^ó'},{x={'úøãTL ÑÈAİGfMÖ^WÙHĞ¢òIRryDõGÏSOCA=KõèH÷ëÜ~pøä~ÕRÓéTãÁåtr+&ûödÿÁ SCGWY<~QZ|^ÙM>ğ'},o=am,start=function(c,f)c.cid=f end,aim={'ØJ@ÇÓ+&10 =ÅID'},done=function(a,c)return ap(a,c,10)end},
{x={'şpøä~ÁKR~ËYUHúø We AOyEfMTVHûúífMËSHùEÊEq[MóÕ R]Óğ'},
o={{{'À'},function(a,c)c.n=1;w(a,6)end},{{'ùÆÇÆ'},function(a,c)c.n=2 end},{{'ùCìYS'},function(a,c)c.n=3;a.stress=M(a.stress+10,0,100)end}},aim={'ÀFŞÿÁ BÊø'},done=function(a,c)return b.elapsed-c.day>=60 end},
{x={'ù@ir qAËÁ äHØÿOCòÆLABeIEyøHş+ YKêqM ÛOøGBh yó&ûĞ¯RÅ ^qËYUHĞ¢dNL<|>ãÕHÀFDHĞ¯ fQ Xğ'},
o={{{'öÚI$150 AMO'},function(a)a.cash=a.cash+150;w(a,10)end},{{'úÇeA[ÛOø'},function(a,c)av(c.cid,{care=3,left=1,total=0});V.refresh();N(c.cid,35);a.hasRec=true;w(a,22)end}}}},
canvas={t={'ı'},{x={'ödXÆLA@õ WDZ AYqTÕHĞ•Á oJ sSp BWé$12GBòIZpÚGÈ[ÆKÃêC{c}éİU~AİAòs =~oWTõ.'},
o={{{'Ğ£ Á ÿÁ '}}},start=function(c,f)c.cid=an(f,2,function(j)return j.class>=2 end)end,aim={'şÇEêB{c}'},done=function(a,c)return S(c.cid)end},{x={'Ğ¥ñİU~fLBeAåJHú[sÌÍAÿ&oT [MVGzESQ^iZO^*AÓqTÕGÒB$30.'},o={{{'ÀÆÇMV'},function(a,c)a.cash=a.cash+28;a.energy=A(5,a.energy-20);N(c.cid,8);c.n=1 end},
{{'Ğ£ŞV~iZP'},function(a,c)E.gainCraft(a,13,15);a.hasRec=true;c.n=2;w(a,8)end},{{'öçŞTqj$30'},function(a,c)if not R(a,30)then return false end;c.n=3;w(a,18)end}},
aim={'ÀFŞMYBAfFŞäD'},done=function(a,c)return b.elapsed-c.day>=150 end},{x={'öåJ^T[ìBÓGM FHöd@ôtóGM@QAAMÔGÈÛCfJhVG]EôÑåH÷WÄ~~ìL QZñrÉVy.'},o={{{'ÀFÇõ'},function(a)a.cash=a.cash+120;N(m.S(b.hero)or a.startCid,20);w(a,10)end},
{{'ÀZÊŞÃzU~ÛOø'},function(a)N(m.S(b.hero)or a.startCid,35);w(a,28)end}}}},exile={t={'Ğ§îCÚOø'},{x={'Ğ—BYqDPõRdM*AwYíAîõ JOøHÀEÚOøÓ ÕÒJÆPïqìDhHúíhVGÒOqNK@Üå.'},o={{{'ßÆPá'}},{{'ßÆPïryéàEO'},function(a)w(a,6)end}},start=function(c,f)c.cid=f end,
aim={'úJ@Ç12 =ÅI× UÖ ÅRã'},done=function(a,c)return ap(a,c,12)end},{x={'ÀiDÃ@* FHûùrËáKXPPGÈdJTÆHĞ¢B+HĞ XBVBËKXPPGMwqVHĞ¢BİVÊIXZwğ'},o={{{'ÀÆÇJ'},function(a,c)c.n=1;N(c.cid,25);a.traits.record=nil;E.gainCraft(a,15,8)end},
{{'ÀYÆÇJTO'},function(a,c)c.n=2;a.traits.record=nil;a.cash=a.cash+25;a.mood=A(0,a.mood-25)end},{{'Ğœ'},function(a,c)c.n=3;a.stress=M(a.stress+8,0,100)end}},aim={'ÀFŞÊIÿÁ MY'},done=function(a,c)return b.elapsed-c.day>=150 end},
{x={'ö ÚOøRdìôEìÖHıOBoÜëG[=~DKèHû÷SÊGâ€” ZiKìDHâ€” úPïÛCfXHùEdìYSHĞ¢K×RrçUğ'},
o={{{'úDPá&òIÑÈ+'},function(a,c)a.traits.foreign,a.traits.record=nil,nil;a.home=c.cid;L('ĞŸÑ€Ğ¸ÑÑ‚Ğ°Ğ² Ğ“Ğ°Ğ½Ñ','Officer Hans',d('JÍÃP'),c.cid,60);w(a,22)end},{{'ÀFŞq+'},function(a)a.traits.record=nil;a.cash=a.cash+40;w(a,10)end}}}},
land={t={'Ğ—'},{x={'Ğ‘tìL qrN+&$140GXCMCÁKrpZHı]B@iKëGÈSLHşs Zp*&ûĞ—wõ fËÎõHùB=~DÚğ'},
o=am,start=function(c,f)c.home=f;c.cid=an(f,1,function(j)return j.class>=2 end)end,aim={'÷OŞW E$70 (ÌñûĞ‘ü)'},done=function()return a9()<=70 end},{x={'ÀiL QZéDãMHĞ§N× MCMÁK]GAíoPKJH÷ÙsADKqopBAWP&ÊôDSCÖGDK.'},o={{{'ÀFÇMÙqB$60'},function(a,c)a.cash=a.cash+60;c.n=1;N(c.home,-8)end},
{{'÷uJIÙs~ApZPáRz'},function(a,c)c.n=2;a.energy=A(5,a.energy-15);N(c.home,20);a.cash=a.cash+25 end},{{'ú'},function(a,c)c.n=3;w(a,6)end}},aim={'ØÜIW MUDõ'},done=function()return a9()<=0 end},
{x={'Ğ‘qrN+RdÔHöÊU~ wôÖQ åKCFÄ~GÈAAsHùBCDKÙsä~LT&ûĞ e^XS?ü'},
o={{{'Ğ£'},function(a,c)L('Ğ¡Ğ°ÑˆĞºĞ° Ñ Ğ¼ĞµĞ¶Ğ¸','Sasha from next door',d(' '),c.home,60);E.gainCraft(a,8,10);w(a,22)end},{{'úÜIQIrÙs'},function(a,c)av(c.home,{econ=8,care=1,left=1,total=0});V.refresh();N(c.home,30);a.hasRec=true end}}}},
legacy={t={'Ğ˜^[ó'},{x={'ö ÿCDWBÁ İLÙITt&äGJÁTGVJIÃVçHùBòÏ~DJOøChC^AY FOGLCDHÀGVJILGyBdÁ ËWS.'},
o={{{'ØÆÇòÖ~e'},function(a)w(a,8)end},{{'Ğ£JIVJIuJU'},function(a,c)c.n=1 end}},start=function(c,f)c.cid=f end,aim={'öDÇ[U&@J@Ç10 =Å'},done=function(a,c)return ap(a,c,10)end},
{x={'ùBÔøChrİU* DiHûúÒÔøHĞ˜ MYTHĞ¯RwqFSQõ We İLáGÁãuJï@PüHúíFVáéTfA@iKrX.'},
o={{{'ö '},function(a)a.cash=a.cash+22 end},{{'ÀËŞJTÇEË+'},function(a)w(a,16);a.hasRec=true end}},aim={'ÀFŞMYBÏ~õ'},done=function(a,c)return b.elapsed-c.day>=150 end},
{x={'Ğ¢Ôñ[óAMQHĞœDNãJhVGTyCR×Ç[UÏ&æ=GhC*AuHĞœzBPK[h.'},
o={{{'ú '},function(a,c)N(c.cid,12);w(a,25)end},{{'Ğ¢ÛEÏÁ'},function(a)w(a,14);E.gainCraft(a,16,6)end},{{'úDŞDÉõ'},function(a)w(a,18)end}}}},second={t={'ö]~J'},
{x={'ö]BoÜÆIBUHö Tf$11 AJTHùJQITL [ËÿO&ûÀNÖ~Êø æÍÁüHĞ“iGr@pRdÅGîCÁKN× ].'},
o={{{'ıÕIwqAMAÆÇJ@'}}},start=function(c,f)c.cid=f end,aim={'úJ@Ç4 =Å'},done=function(a,c)return ap(a,c,4)end},{x={'Ğ“iBìÁ UõãEÁ+HûÀWK=ÅõGMI$30HĞ¢dCXGt+qfÿÁ üHúíf@iKÃÌo.'},o={{{'öÚIÁåtA$30'},function(a,c)a.cash=a.cash+30;c.n=1
if b.rollHero(100)<=40 then b.EduLaw.openCase(c.cid,d('Ğ¥J=OCJU'),60,21,3);b.err=d('Ğ§N× B^ìôru+HùXeã.')end
end},{{'ú'},function(a)a.stress=M(a.stress+10,0,100)end},{{'ÀÇàEtC[J@'},function(a,c)local g=L('Ğ“Ñ€Ğ¸ÑˆĞ° Ğ¡Ğ¸Ğ¿Ğ»Ñ‹Ğ¹','Hoarse Gregory',d('J@ÍzU'),c.cid,70);g.role=d('J@ÍzU');a.energy=A(5,a.energy-15);c.n=2 end}},
aim={'ùJI26 =ÅIzUED'},done=function(a)return(a.weeksExp or 0)>=26 end},{x={'ö JChRLAUõ Hö =~GwÊEADHĞ“JÑ„dEFCÛCVHĞ§UOtÎCfM WZ&^=EÑÈuÄRpO.'},o={{{'÷ŞqAÖA[Ôø'},function(a,c)a.traits.record=nil;w(a,c.n==2 and 30 or 20);a.hasRec=true end}}}},
house={t={'ş+ ÏõFU~Áä'},{x={'Ğ¢ÁçRdfÅAAJHú[İ*Bh +&ÜBËÆÌGÃLCJDÁKNÁoGÙsADKDäGETy~díİS.'},
o=am,start=function(c,f)c.home=f;c.cid=f end,aim={'ÀOI+ E4/10 (ĞœzEâ†’ Ğ–*Á)'},done=function(a,c)local T=bJ(c.home);return not T or T.cond>=4 end},{x={'ÀY MZø~XÌIzñrÆÓHĞ¢Áñõ IòÆLIrw-åGMÆÄ YU~ÏHĞh ÎÁKBO $35HùByóë zIuJÄ~Ê.'},o={{{'ÀFÇÆ'},function(a)a.cash=a.cash+35 end},
{{'ùÆÇEÊ'},function(a,c)c.n=1;w(a,8)end}},aim={'şZzA+ E8/10'},done=function(a,c)local T=bJ(c.home);return not T or T.cond>=8 end},{x={'ş+ DKG[VÚáHùBÜøCDié]U LÈNKéÉTHúíZpSGÈML []tVGAËKMVIÃLCÚIÕ.'},o={{{'ÀİŞèO'},function(a,c)w(a,25);if c.n==1 then L('Ğ“Ğ¾ÑĞ¿Ğ¾Ğ´Ğ¸Ğ½ Ğ.','Mr N.',d('ÉR~Áä'),c.home,75);a.cash=a.cash+60 else L('Ğ“Ğ¾ÑĞ¿Ğ¾Ğ´Ğ¸Ğ½ Ğ.','Mr N.',d('ÉR~Áä'),c.home,45)end end}}}},
stranger={t={'Ğ§ '},{x={'ödòôJOøqrYO +HĞ—ÊIXC]hõïAXCWPHĞ¥ñUAoÆLBhC^ryGAMJÚIÁ fP*EZ.'},
o=am,start=function(c,f)c.cid=f end,aim={'÷ÚI*Á AXAJ@'},done=function(a)return Y.lease~=nil and b.Jobs and b.Jobs.current~=nil end},{x={'ùBÜCdLAFÕõ æHĞ–eÿ[ræÁ+ãSÍQIAfÍÙSP&ÉAFPHödôõ Êø Xo.'},o={{{'úÇ$10 AMTPGCUà'},function(a,c)if not R(a,10)then return false end;L('ĞœĞ°Ñ€Ğ¸Ñ Ñ Ñ€Ñ‹Ğ½ĞºĞ°','Maria from the market',d(''),c.cid,66);w(a,12)end},
{{'ÀTÇ]'},function(a,c)L('ĞœĞ°Ñ€Ğ¸Ñ Ñ Ñ€Ñ‹Ğ½ĞºĞ°','Maria from the market',d(''),c.cid,35)end},{{'À '},function(a)a.mood=A(0,a.mood-10)end}},aim={'úJ@Ç26 =Å'},done=function(a)return(a.weeksExp or 0)>=26 end},
{x={'Ğ§UOtËÁRqÑ„Ó*õRG× äGAËÕ MHĞ—BóõãÙsñË*G@p~èGfoVÃøeëHöd@V*AAÛEM+ MÔGÈ@V*Af.'},
o={{{'ú'},function(a)a.traits.foreign=nil;w(a,25)end}}}},sibling={t={'÷'},{x={'örJQAEJÄ yiJGyBh EwHúK=Á İLIMZ[@ÜArQOøHÀiõä~ÃJOáéêC{c}.'},o=am,start=function(c,f)c.cid=an(f,2);c.cid2=an(c.cid,3)end,aim={'şÇEh&{c}'},done=function(a,c)return S(c.cid)end},
{x={'ĞhirTèÍWZ:RÎÇfMUHùBDWCq=Eİ~è~ADñÅ EMWT.'},o={{{'ş $10'},function(a,c)if not R(a,10)then return false end;c.cid=c.cid2 end},
{{'ßuJIwqÅBBe'},function(a,c)a.energy=A(5,a.energy-35);E.gainCraft(a,11,4);c.cid=c.cid2 end},{{'ßTÇE@Üç'},function(a,c)c.cid=c.cid2
if(a.stats[5]or 5)<6 then a.stress=M(a.stress+12,0,100);b.err=d('úíWL WHÀ@+RÁ C@Ü TÑ„.')end
end}},aim={'Ğærz&ê {c}'},done=function(a,c)return S(c.cid)end},{x={'şóI@ÜBeÿ[RAFHödWBMTLA@ÜçHú[BÃ+PGWEwQBÿTAAÖ=Bpõ MZqQOø.'},o={{{'úDPï+ r='},function(a,c)L('Ğ¡ĞµÑÑ‚Ñ€Ğ° ĞĞ¸Ğ½Ğ°','Sister Nina',d('hBzJ'),c.cid,90);w(a,35)
a.noKin=nil;a.home=c.cid;Y.syncHousing()b.err=d('Ğ£ãzdzI+PBR&*ÁéÑ+ êCòIÊPU.')end},{{'ÀÆÇÉ É'},function(a,c)L('Ğ¡ĞµÑÑ‚Ñ€Ğ° ĞĞ¸Ğ½Ğ°','Sister Nina',d('hBzJ'),c.cid,85);w(a,25);a.cash=a.cash+25 end}}}},
}local function aH(X)local c=i.s or{}local j=m.Cities()[c.cid or 0]return(v(X):gsub('{c}',j and m.title(j)or'?'):gsub('{n}',tostring(c.n or'')):gsub('<([^<>|]*)|([^<>|]*)>',b.person and b.person.sex==2 and'%2'or'%1'))end
function i.def()return i.s and aR[i.s.id]end
function i.chapter()local Q=i.def();return Q and Q[i.s.ch]end
function i.whyTown(f,aJ)local B=''for u,k in ipairs(i.mods)do
if k.cid==f and(k[aJ]or 0)~=0 then
B=B..(k[aJ]<0 and d(' Ğ“ê ÿÁ fJ*ïKs.')or d(' À+EAåGÈÅLAÖ.'))
end
end
for u,l in ipairs(t.here(f))do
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
b.log(v(i.def().t),d('Ğ˜Di^oyX.'))
end
return true
end)end
function i.aimText()local c,g=i.s,i.chapter()if not c or not g then return nil end
if c.ended then return d('Ğ˜Di^oyX.')end
if c.pend then return d('Ğ–ÁKhàEæO')end
return aH(g.aim)
end
local function cX()local p=0;for u,g in ipairs(Z.contacts)do if(g.trust or 0)>=55 then p=p+1 end end;return p end
local a1={{{'÷ '},{'Ã]wãİOG8/10'},function()local s=0;for u,y in ipairs(Y.allProps())do s=A(s,y[2].cond)end;return s,8 end},
{{'$2000  '},{''},function(a)return A(0,a.cash),2000 end},{{'ş+ OóSV'},{'uJZOC4  4'},function(a)return a.edu or 1,4 end},{{'ĞœDNãÏàEÅ'},{'õCwÊE75/100'},function(a)local s=0;for u,X in pairs(a.crafts or{})do s=A(s,X)end;return s,75 end},
{{'ĞœÑ '},{'MsŞ[ÖJ'},function()return b.Politics and b.Politics.mayorCid>0 and 1 or 0,1 end},{{'ÀÚNEÉ'},{'ZNCK55'},function()return cX(),5 end},
{{'Ğ£ '},{'MÇÃ12 MQO'},function()return#Z.visitedCityIds(),12 end},{{'Ğ—'},{'ÏÁ ÅErw^øÓ'},function()local s=0;for u,ad in ipairs(b.Biz and b.Biz.firms or{})do if not ad.illegal then s=A(s,ad.level or 1)end end;return s,3 end},
{{'Ğ—W@CÉä'},{'10 ÉÄ Å [A×'},function()return b.Hands and b.Hands.three or 0,10 end},{{'Ğ¢áB]'},{'5000 éæ AÖ×Î'},function()return b.Runs and b.Runs.km or 0,5000 end},
}i.GOALS=a1
function i.goalTitle()local as=a1[i.goal];return as and v(as[1])or nil end
function i.goalProgress(z)local as=a1[z or i.goal];if not as then return 0,1 end;return as[3](b.person)end
local function cG(a,G)if i.goal==0 or i.goalDone then return end
local r,s=i.goalProgress()if r>=s then
i.goalDone=true
w(a,25)local al=d('Ğ¦QIAİÕë&')..i.goalTitle()..'!'b.log(d('Ğ¦'),al)if G then G.stopReason=al end
end
end
function i.epitaphLine()
local B={}if i.goal>0 then B[#B+1]=d('Ğ¦ û')..i.goalTitle()..(i.goalDone and d('ü İÕë')or d('ü İLIå'))end
if i.s and i.s.ended then B[#B+1]=d(' û')..v(i.def().t)..d('ü SBEyø')end
return#B>0 and(table.concat(B,', ')..'.')or nil
end
local function b6(f)local I=b.Jobs and b.Jobs.current;return I and I.cid==f and I or nil end
local function aO(f,p)for u,g in ipairs(Z.contacts)do if g.cid==f then g.trust=M((g.trust or 20)+p,0,100)end end end
local bV={{'À'}}O={epidemic={weeks=5,care=-2,econ=-4,ill=25,t={'Ğ­'},x={'ö êC{c} WõKøQA+ÓHĞ‘ÛOøBòM=XG[ó ÌÏRÆKoäHĞ“ZpÚGÑÈ[Êø.'},
e={'Ğ ÆtoWVIXUEÖHÀ+õKİGíM Ü~AD~ê.'},o={{{'Ğ‘Ná&oDÆITD+ ($6)'},function(a)if not R(a,6)then return false end;a.meds=(a.meds or 0)+1 end},
{{'À+ÇÃÛOøC(25ã*)'},function(a,l)if a.energy<30 then b.err=d('ùCPÍ*.');return false end;a.energy=a.energy-25;E.gainCraft(a,12,6);aO(l.cid,8);N(l.cid,10);if b.rollHero(100)<=30 then a.illness=A(a.illness or 0,1)end end},
{{'Ğ–ŞTt*'}}}},harvest={weeks=8,land=true,food=1,t={'ù'},x={'ö DJf=FHĞ¥ ]ÍrT oÄ ÁGÃN æK@.'},
e={'Ğ•B[$1éeI]GËéÌTéMpBJB].'},o={{{'ØDÆ&3 ñB$6'},function(a)if not R(a,6)then return false end;a.rations=(a.rations or 0)+3 end},{{'ÀNVNV'}}}},
strike={weeks=2,econ=-8,job=true,t={'ØDZT'},x={'ßCêB{c}Rô[ÿHĞ¢æõKìäHöAÙîødDKR]KA@ÚGçBMÁCÖ.'},
e={'öp oMKAÙsGA.'},o={{{'Ğ‘DZÇzC(=Å^× =)'},function(a,l)local I=b6(l.cid);aO(l.cid,10)if I then I.shiftsDone=0;if b.rollHero(100)<=60 and(I.raises or 0)<3 then I.basePay=(I.basePay or I.weeklyPay)+3;I.raises=(I.raises or 0)+1;I.weeklyPay=b.Jobs.effectivePay(a,I.basePay,I.craftId);b.err=d('Ğ¥ : +$3  õ.')else b.err=d('Ğ¥ífD*.')end end
end},{{'Ğ    (+$8)'},function(a,l)a.cash=a.cash+8;a.energy=A(0,a.energy-15);aO(l.cid,-12)end},{{'÷TPïÛÄ'},function(a)a.stress=M((a.stress or 0)+6,0,100)end}}},building={weeks=10,econ=14,t={'Ğ‘Û^DFT'},
x={'ö êC{c} XLADFS&ÕKQG×KäGóZÿtoÆhÍ M.'},e={'öT~ÛGPK.'},
o={{{'À    (+$9, 25 )'},function(a)if a.energy<30 then b.err=d('ùCPÍ*.');return false end;a.energy=a.energy-25;a.cash=a.cash+9;E.gainCraft(a,4,3)end},{{'Ğ£'}}}},
fair={weeks=1,econ=4,biz=1.3,price=0.85,t={'Ğ¯'},x={'ö ê {c} ìLBTHıÉQGsZ~oGpZødièKXò.'},
e={'ùsQõ ZdGBÏÁ ÅEËÎÁKÛ.'},o={{{'ÀÚIKA($4)'},function(a,l)if not R(a,4)then return false end;w(a,18);aO(l.cid,3)end},
{{'ö    (+$7, 18 )'},function(a)if a.energy<22 then b.err=d('ùCPÍ*.');return false end;a.energy=a.energy-18;a.cash=a.cash+7;E.gainCraft(a,9,3)end},{{'À '}}}},
flood={weeks=6,clean=-3,econ=-6,t={'À'},x={'öYBMÌIBUHö OO hL êB{c} ÌhõKÌAAop.'},e={'öYBXGWVIKèÿ.'},
o={{{'ùÙŞArÊ+ (22ã*)'},function(a,l)if a.energy<26 then b.err=d('ùCPÍ*.');return false end;a.energy=a.energy-22;aO(l.cid,8);N(l.cid,12);l.left=A(1,l.left-3)end},{{'÷ÇÏAÿ'}}}},
crisis={weeks=20,land=true,econ=-14,t={'ı'},x={'Ğ‘AoÜôóA[eGM+ [=ÅõHĞ“VdKYFGÒq ÉBDKNs.'},
e={'ÀE~DJfeChT~AOCLZGìNÒ[ÚIÊø.'},o={bV}},boom={weeks=16,land=true,econ=10,t={'Ğ¥]CwX'},x={'ØYdM*AoTd[YRòÁHşCpdìXõ&DLEà.'},
e={'ÀEDJfÛCJ@dAÖCLZ.'},o={bV}},war={weeks=44,land=true,econ=-8,food=1,t={'ö'},x={'Ğ£F  æË]Ã[ÿAêB{c}RzEAoZp* FÄ~WÙHĞ“JOøqòô[JVHúNsABÛõRDF*ÆIJGw íZp*.'},
e={'Ğ•B]GJ@deHĞœîíAeÿíìhõHıÈMsSGD=KÒN× UEÊø.'},o={{{'Ğ–ÇMzä'},function(a)if E.age(a)<=50 and not(b.Politics and b.Politics.mayorCid>0)then b.Scene.push('draft',{})end end},
{{'Ğ£AuFÛøw'},function(a)if E.age(a)>50 then b.err=d('öÓãTL&û÷G@øHĞ‘×Rğ')else b.Scene.push('draft',{})end end},{{'÷uJIMA[Ñ„FK($5)'},function(a,l)if not R(a,5)then return false end;aO(l.cid,6);N(l.cid,6)end}}},
}t.KINDS=O
local function aw(l,f)if l.cid==f then return true end
local j=m.Cities()[f or 0]return l.co~=nil and j~=nil and j.country==l.co
end
local function ck(f,aJ,cB)local q=cB or 0
for u,l in ipairs(t.list)do
local o=O[l.k]
if o and o[aJ]and aw(l,f)then q=q+o[aJ]end
end
return q
end
function t.illnessRisk(f)return f and ck(f,'ill')or 0 end
function t.foodExtra()local f=m.S(b.hero);return f and H(2,ck(f,'food'))or 0 end
function t.priceMult(j,c_)
local k=1
for u,l in ipairs(t.list)do
if aw(l,j.id or 0)then
local o=O[l.k]if o.price then k=k*o.price end
if o.food and c_==1 then k=k*1.5 end
end
end
return k
end
function t.bizMult(ad)local k=1
for u,l in ipairs(t.list)do if O[l.k].biz and aw(l,ad.cid)then k=k*O[l.k].biz end end
return k
end
function t.here(f)local B={}for u,l in ipairs(t.list)do if aw(l,f)then B[#B+1]=l end end
return B
end
function t.title(l)return v(O[l.k].t)end
function t.effect(l)return v(O[l.k].e)end
local function cH(j,Q)
local f,aG=j.id or 0,0
local r={care=0,clean=0,safe=0}for u,k in ipairs(i.mods)do
if k.cid==f then
local o=(k.total or 0)==0 and 1 or A(0,k.left)/k.total
for q in pairs(r)do r[q]=r[q]+(k[q]or 0)*o end
aG=aG+(k.econ or 0)*o
end
end
for u,l in ipairs(t.list)do
if aw(l,f)then
local o=O[l.k]for q in pairs(r)do r[q]=r[q]+(o[q]or 0)end
aG=aG+(o.econ or 0)end
end
for q,X in pairs(r)do if X~=0 then Q[q]=M(ao((Q[q]or 5)+X),1,10)end end
j.econMod=aG~=0 and ao(aG)or nil
end
function t.spawn(U,f)
local o=O[U]local j=m.Cities()[f]local l={k=U,cid=not o.land and f or nil,co=o.land and j.country or nil,left=o.weeks}t.list[#t.list+1]=l
if U=='war'and b.Past then b.Past.warStart(l)end
local c5=not(b.jailed and b.jailed())and(m.S(b.hero)==f or(o.land and m.C(b.hero)==j.country))
local a_=o.land and m.title(m.Countries()[j.country])or m.title(j)b.log(d('÷'),v(o.t)..' Â· '..a_..'.')t.news=v(o.t)..': '..a_
if c5 then t.pending=l;l.seen=f end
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
local U=W[b.rollHero(#W)]local b_=U==t.last
for u,l in ipairs(t.list)do if aw(l,f)and(l.k==U or(O[U].land and O[l.k].land))then b_=true end end
if not b_ then t.last=U;t.spawn(U,f);return end
end
end
local function bU(a,G)local a5=false
for z=#t.list,1,-1 do
local l=t.list[z]l.left=l.left-1
if l.left<=0 then
table.remove(t.list,z);a5=true
if l.k=='war'and b.Past then b.Past.warEnd(l)end
if aw(l,m.S(b.hero))then b.log(d('÷'),v(O[l.k].t)..d(': Á .'))end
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
if a.alive and(b.elapsed or 0)>=t.next and not t.pending and not b.noEvents then
t.next=(b.elapsed or 0)+18+b.rollHero(24)de()if t.pending and G then G.stopReason=v(O[t.pending.k].t)..'.'end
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
local bm=E.age(a)local dh=({plain=1,lame=1,face=1,deaf=1,lungs=1,debt=1})[D.id]and a.startCid==a.home
if dh then b.Jobs.begin(a,f,(bm<20 and 45 or bm<25 and 70 or bm<62 and 90 or 45)-(D.id~='plain'and 25 or 0))end
if not b.noStory then i.start(D.story,f)end
end
local function cP()b.header(d('÷'))b.text(16,66,d('÷ àEXÁïÑB? öNSCDFç.'),448,18)local r,s=b.pager(662,#aq,7)for o=r,s do
local D=aq[o]local h=96+(o-r)*80
local cd=(b.originPick or 1)==o
b.card(8,h,464,74,function()b.originPick=o end)if cd then b.box(11,h+3,458,68);b.box(12,h+4,456,66)end
b.bold(20,h+10,(cd and'â— 'or'')..v(D.t),440,21)b.text(20,h+42,v(D.d),440,17)end
b.btn(8,722,148,66,d('ù'),b.back)
b.btn(164,722,308,66,d('ù '),function()x.mods.ui_shell.startLife()end)end
local function cR()local c,g=i.s,i.chapter()if not c or not c.pend or not g then i.pending=false;b.screen=m.S(b.hero)and'place'or'map';return end
b.header(v(i.def().t),d(' ')..c.ch..d('  ')..#i.def())local h=92
if c.ch==1 and b.Past then
local u,a0=b.Past.ruinText(c.home or c.cid)if a0 then h=b.wrap(a0,h,444,28)+14 end
end
h=b.wrap(aH(g.x),h,444,30)+24
for o,D in ipairs(g.o)do
b.btn(8,h,464,68,v(D[1]),function()if i.choose(o)then b.screen=m.S(b.hero)and'place'or'map'end
end)h=h+78
end
if not(c.ch==1 and#g.o==1)and g.done then
b.btn(8,h+10,464,54,d('úŞDiõ'),function()c.off=true;i.pending=false;b.screen=m.S(b.hero)and'place'or'map'end)
elseif c.ch==1 then
b.btn(8,h+10,464,54,d('Ğ–Ş×ãõV'),function()c.off=true;i.pending=false;c.pend=false;b.screen=m.S(b.hero)and'place'or'map'end)end
end
local function cN()local a=b.person
local c,g=i.s,i.chapter()
b.header(d('Ğ˜Di^AøQ'),i.originTitle())local h=76
if c and g then
b.bold(16,h,v(i.def().t),448,22)h=b.wrap(aH(g.x),h+32,444,23,7)+6
if not c.pend then
b.line(14,h,466,h)h=b.wrap(d('÷: ')..i.aimText(),h+8,444,26)+8
end
if c.off then
b.btn(8,h,464,56,d('öNÕïtDi'),function()c.off=false;if c.pend then i.pending=true;b.screen='story'end end)h=h+64
elseif not c.ended then
local bo=c.cid and not S(c.cid)and g.aim and v(g.aim):find('{c}',1,true)
if bo then
b.btn(8,h,228,56,d('ÀTÇ[T'),function()b.sel=m.cityHex(c.cid);b.center=b.sel;b.layerKey=nil;b.screen='map'end)end
b.btn(bo and 244 or 8,h,bo and 228 or 464,56,d('úŞDiõ'),function()c.off=true end)
h=h+64
end
end
for u,cl in ipairs(i.traitLines(a))do
if h<520 then
b.bold(16,h+4,cl[1],448,19)h=b.wrap(cl[2],h+30,444,22)+6
end
end
if i.goal>0 then
local r,s=i.goalProgress()b.bold(16,h+8,d('Ğ¦QIO&')..i.goalTitle()..(i.goalDone and d(' jİÕë')or''),448,20)
b.box(16,h+40,330,18)b.ink(18,h+42,P(326*M(r/s,0,1)),14)b.text(354,h+38,b.num(P(r))..' / '..b.num(s),110,18)h=h+68
end
b.btn(8,H(620,h+6),464,56,i.goal>0 and d('÷ ø')or d('öJIøQIO'),b.go('goals'))
b.bottom(b.go('deals'))end
local function cO()b.header(d('Ğ¦ '),d('Ğ•ÁRMK[Ms=~DJOø'))for z,as in ipairs(a1)do
local h=70+(z-1)*61
local r,s=i.goalProgress(z)b.card(8,h,464,57,function()i.goal,i.goalDone=z,false;b.dirty=true;b.screen='fate'end)
if i.goal==z then b.box(11,h+3,458,51)end
b.bold(20,h+7,v(as[1]),320,20)b.text(20,h+32,v(as[2]),320,17)b.text(346,h+18,b.num(P(r))..' / '..b.num(s),118,18,true)end
b.bottom(b.go('fate'))end
local function cT()local l=t.pending
if not l then b.screen=m.S(b.hero)and'place'or'map';return end
local o=O[l.k]local f=l.cid or l.seen or m.S(b.hero)or 1
local j=m.Cities()[f]b.header(v(o.t),l.co and m.title(m.Countries()[l.co])or m.title(j))local h=b.wrap((v(o.x):gsub('{c}',m.title(j))),92,444,30)+14
b.line(14,h,466,h)h=b.wrap(v(o.e),h+12,444,26)+20
for u,D in ipairs(o.o)do
b.btn(8,h,464,68,v(D[1]),function()local bv=x.tx(function()if D[2]and D[2](b.person,{cid=f,left=l.left})==false then return false end
t.pending=nil
return true
end)if bv then
local ai=b.Week and b.Week.lastReport
b.screen=ai and not ai.seen and'week_report'or(m.S(b.hero)and'place'or'map')
end
end)h=h+78
end
end
local function aV()i.s,i.pending,i.goal,i.goalDone,i.mods,i.origin=nil,false,0,false,{},1
t.list,t.pending,t.next,t.news,t.last={},nil,25,nil,nil
end
x.reg('story',{pickTown=i.pickTown,
begin=i.begin,city_mod=cH,day_step=function(a)if a and a.traits and a.traits.shell then a.stress=M((a.stress or 0)+2,0,100)end
i.check()end,week_end=bU,reset=aV,extra=function()return{o=i.origin,s=i.s,g=i.goal,gd=i.goalDone,m=i.mods,e=t.list,n=t.next,w=t.news,l=t.last,p=t.pending and t.pending.k,ps=t.pending and t.pending.seen}
end,setExtra=function(q)aV()i.origin,i.s,i.goal,i.goalDone=q.o or 1,q.s,q.g or 0,q.gd or false
i.mods,t.list,t.next,t.news,t.last=q.m or{},q.e or{},q.n or(b.elapsed or 0)+25,q.w,q.l
if not aq[i.origin]then i.origin=1 end
if i.s and not aR[i.s.id]then i.s=nil end
for z=#t.list,1,-1 do if not O[t.list[z].k]then table.remove(t.list,z)end end
for u,l in ipairs(t.list)do if l.k==q.p then t.pending=l;l.seen=q.ps end end
i.pending=(i.s and i.s.pend and not i.s.off)or false
end,deal_cards=function(ab)local c=i.s
if c and not c.ended and not c.off then
ab[#ab+1]={v(i.def().t)..': '..i.aimText(),function()b.screen=c.pend and'story'or'fate'end}end
if i.goal>0 then
local r,s=i.goalProgress()ab[#ab+1]={d('Ğ¦: ')..i.goalTitle()..' Â· '..(i.goalDone and d('İÕë')or(b.num(P(r))..' / '..b.num(s))),b.go('fate')}
else
ab[#ab+1]={d('Ğ¦QIAfÖJX'),b.go('goals')}end
for u,l in ipairs(t.here(m.S(b.hero)or 0))do
ab[#ab+1]={v(O[l.k].t)..d(': ÿÁ ')..l.left..d(' .'),function()b.err=v(O[l.k].e)end}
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
local cq={{''},{'Ñ„'},{''},{''},{''},{'õ'},{'õ'},{''},{''},{''},{''},{''}}
local function aU(p)return v(cq[(p-1)%12+1])..' '..P((p-1)/12)end
local bW={{'Ğ£eORzO'},{'Ğ“ '},{'÷uYUCZ'},{'ù '},{'ş]Ä~ÔD'},{'ÀJÖ~Ùs'}}
local function ce()return v(bW[aD((m.C(b.hero)or 1)*13,5,#bW)])end
local cw={{{'{l} A{k}ãMKEJOø'},{'ı+Æ^{n} =~NÍÉ~ÓHĞ£ T~D]dÏ~É~AÏA.'}},
{{'ÀYÆíZp EpZ'},{'{l} A{k}ãO*AMÔd[NÒAÏHĞœODdMLAÉAAòLAMÑ„Q.'}},
{{'Ğœİ qêB{a} @Ü'},{'÷F*A{n} VGeq×LAh:éòÖ~J UOødTLÆI.'}},{{'ùY=OC[õ'},{'{k}:RYBÌGÒ{n} NeIİLÆI× QOøH÷uJõKYqAM.'}},
{{'Ğ­søRNÕÌ'},{'Ğ£ÁÄC êB{a} ÆLAæO~JGBXô{n} WYøÃAYUE@QOT.'}},{{'ÀNQÁKN× p'},{'Ğ›ÁøBMÌIÃêC{a} AQBÃêC{b}HĞ“ZpSGóRÁ MÿVáéÌ.'},1910,1960},
{{'ßEEEJ'},{'{l}&òIMYqXõKJGBfN× =ÅõH÷ëiAfóKA+qAÉ+.'},1922,1950},
{{'Ğ¢QpéT+ '},{'{l}&[òÖ~MTéêC{a} ìôEÏADGMTAAT.'},1950,1970},{{'÷OtX WZ'},{'Ğ¯çõ åçRÅAX ]ÎA{a} A{b}HĞDFU ËKÛCfÏOIwqUõ.'},1957,1985},
{{'ĞœdSõKDæCõ'},{'ö ypCêB{a} MD*A+õNHĞ‘LN uL àGÒÛEEus.'},1965,1999},
{{'ĞœéYU~V'},{'{l} MõèÍWdtNVHÀNÖ Æ+ OAMË*A@OIFä.'},1995,2100},
{{'Ğ£F~× æpZ'},{'{k}ãuJÍHĞ“ZpKûULUüGBKzíÑÈÖ^ML.'}},{{'ùeEDFCU'},{'Ğ£ NàBMôYçG@]~{n}RZHùBfL ot× õè.'}},
{{'Ğ‘eødKN× {a}'},{'{k}&[óC=MyUHĞ–SQA@ÜôWqM Uà AhK ENs.'}},{{'Ğ›TDEËóU'},{'öJAêB{a} èKTQIÏCDæHĞTAËáKfçÇÁãJ.'}},
{{'À [ÌÎ'},{'Ğ“ê {b}&pQE{n} ÓFÃrNDõHĞ›õRQGD]R=r@BAT.'}},{{'Ğ—'},{'{l}&[{n} ÕdDLEwUHÀVAêB{a} ËQAhdAuÅÆ.'}},
{{'ùZ^Q×X^]'},{'Ğ˜eNdÕKÔOõéD]qêB{b}HúÿõKB{n} VGJCõá.'},1900,1975},}local cv={{{'ĞœOD Áé@Dç'},{'{l}&ìU~XLA]HĞ—]Ö~É=ø ODBÅBïÿ.'}},
{{'ÀÌeKM* EJ'},{'úîLAL [XHÀiô{n} MJÏGBÓ oyíMNÔ.'}},{{'ĞœÑ êB{a} uÿÍÑ„ë'},{'{m} uÿÍàE{n}-~Y MHĞ¢ÉdîCì×ÔGYdMñV.'}},
{{'ÀFóñÃJ'},{'Ğ“ê {a}:éTffPÍ= A{n} DH{m} ZpSGÈD^Xá.'}},{{'Ğ¨WdMèKe'},{'{l}&[OAÖÅ*AFCÛHĞ£SQ^ËáKÿÁ AQ.'}},
{{'÷M EÄ øX'},{'úA@KÁõ øeGÉCuYÕõHÀTAêB{a} @KÖPá.'}},{{'öpd× =ÎUD'},{'Ğ“ê {b}&Ms* @GÈO ]H÷òOtuÿL OIÁ Û.'}},
{{'Ğ–eÿÄRãZV'},{'Ğ“ê {a}:RòÖC{n}ãZVOøHùBò+ CosOAXôË~õÍO.'},1900,1965},
{{'ùZ^Ñ„pBMÔø'},{'{l}&ZøRÏCÛHĞ–ÔAêB{b} ZÛÄ&DLEÒLT.'}},{{'÷JÿõKUOZ'},{'ş^ÑåEÎí+SÍ {n} @ÅZHúÅdîCËáKMÿOZ.'}},
{{'ØyíE='},{'Ğ“ê {a}&MCÊÚANBQ^VHĞ¥p æVÉÍÁM+.'}},{{'÷ÙsAueÆIMÌ'},{'{l} A{k}ãUBJZihõHÀÙdîCJô{n} éäGÁKOÄ.'}},
{{'Ğ‘ - '},{'Ğ“ê {b}&øeqMôÏHùF ìÁ áéJGøeRNÕÔ.'}},{{'ÀÓÚOt× O'},{'Ğ“ê {a} MD* FZEOTHĞ§~GæK+Æ^N× {n} Êø.'}},
}local cs={{{'ıÁ JíDFD'},{'şN^M ê+ {a}&yÁ XJ ÛCWÙZGw uBòOTHĞ–Lu MñV.'}},{{'Ğ§d[fKXo'},{'Ğ“ê {a} MWYQ [{n} èZHĞœDN æÍPqBT.'}},
{{'Ğ BrÛø+'},{'Ğ tXÁéÿCuÉLUCÛøHĞ–[LBÏÁGÜqsDKJZp.'}},{{'ÀiJtTLïD]w'},{'Ğ“ê {b}&Q^Ñ„BLBË {n} =ÅH÷] Á AY*éËD=.'}},
{{'Ğ¢BÛCQà'},{'ö×ô[çéê {a}GfZ×Ô:é=~MQ*ÆI.'}},{{'ş+ òsÕôUõ'},{'Ğ“ê {b}&íÕ [YU~ÔøGËÕï[ÉH÷ÙsAWèKAõá.'}},
{{'À~L MToO'},{'÷ êB{a}RL øHú[XLBÏJGõ A{n} =*ÄãZ.'}},{{'÷Ó^ÔX^h'},{'Ğ“ô{n} =HĞ–O  êB{b} MOKÛEòÖ.'}},
{{'úAX Mw'},{'ÀDRÅ {n} =G@pCDô[zHĞ¢JBÓ ìÚGZødoÖ.'}},{{'ÀÆEE]tV'},{'Ğ“ê {a}&MLRÉ* ìXOCÃõHĞÊKËKòsÇ@V&ûşğ'}},
{{'Ğ£JôÜø'},{'Ğ“ê {b}&RQ F BV~ALHĞ˜ÿKÜøEEÁ De.'}},{{'ıKMèÍLZ'},{'ĞœQOøBêB{a} oÆLB@BÃPHĞ—BÊø {n} õí~AAYUEMÎO.'}},
{{'÷M EÓ+ DF SQ'},{'şÏCDiZ êB{b} ìõKCEYé=ÅõH÷èru BDEhøP.'}},{{'ş  '},{'Ğ¨Á {n} ÕHÀFÑ„Êp uÑŠORÁRVFGTIuJ éç.'}},
{{'÷ÑŠQãM [M'},{'Ğ–SQIêB{a}ãJ*ïB{n} èZHö]~M @ÎÁKÎF.'}},{{'Ğ“Zpÿ~WYø'},{'ıWYø @L [ÏËd{n} =GMñ =EfÖÕôLñRsF.'}},
{{'öpRNÕ yQÁ'},{'ö oÆCToU&û÷ÒDLGÓ YAWüHĞ¥íFÕ.'}},{{'Ğ¥WY*Ot[Ly='},{'Ğ“ê {b}&WAX*ÆIàE@ÜPHÀFLE{n} @V.'},1955,2100},
{{'Ğ“]y&Êø òwe'},{'Ğ—ÁdZVõKfMŞrXLD+GfJIÃW AzI.'}},{{'Ğ“]y&SCİ'},{'ö[]GÏdeHĞ•ôfìÁKAÈAÉGSÊIJ.'}},
}local bk={cw,{},cv,cs}local aP={{{'ùîdÉAJÉŞÑ„íryHÀPBJ.'},{'À+&2 G14ã*G$5'},120,14,{cash=5}},{{'ÀFLBÜ^uTHúhVï[WHùswqXJÎ.'},{'Ğ˜P&3 G10ã*'},180,10,{cash=4,stress=-4},{'÷uñÓBhrXÌHĞ¥ñÌLBAZLBe.'},{'÷uqfXÔGPEuôÊIê.'}},
{{'Ğ£SQI[eAÿVG+qJTÇEOçHşFGrèw.'},{'ÀÙP&2 G6ã*'},120,6,{craft={6,4},satiety=4}},{{'úÎ Áõ sqBQä~wH÷ëÉTGòÖ~Ñë.'},{'ùÉS&2 G12ã*'},120,12,{satiety=25,trust=2}},
{{'Ğ›õSQä~P ÿÍNÏHĞ WI×ãZ.'},{'÷JINÏ&3 G8ã*'},180,8,{stress=-14,trust=3}},{{'Ğ søAÕe QZtòÆÇÆt*øZHÀNRe.'},{'ÀNÆP&3 G8ã*G$4'},180,8,{cash=4,craft={15,3}}},
{{'ÀFÎõ -YqK W×=HÀAfX.'},{'ıŞB$2'},30,0,{cash=-2,health=4},{'öçrTtqè^rÏÁGÒDLEà.'},{'úXRYHÀFÎøBîCV.'}},
{{'Ğ˜ÿqÁBÃäHÀsÿ~Lá.'},{'÷J&2 G3ã*'},120,3,{stress=-10,trust=2}},}local function bz(f)local ax
for u,g in ipairs(Z.contacts)do if(not f or g.cid==f)and(not ax or(g.trust or 0)>(ax.trust or 0))then ax=g end end
return ax
end
local cr={{'health','Ğ·Ğ´Ğ¾Ñ€Ğ¾Ğ²ÑŒĞµ','health'},{'energy','Ğ±Ğ¾Ğ´Ñ€Ğ¾ÑÑ‚ÑŒ','energy'},{'satiety','ÑÑ‹Ñ‚Ğ¾ÑÑ‚ÑŒ','food'},{'stress','Ğ½ĞµÑ€Ğ²Ñ‹','stress'}}local function bn(a,K,f)local B={}local function aE(c)B[#B+1]=c end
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
if K.rations then a.rations=(a.rations or 0)+K.rations;aE(d('Á +')..K.rations)end
if K.meds then a.meds=(a.meds or 0)+K.meds;aE(d(' +')..K.meds)end
if K.craft then E.gainCraft(a,K.craft[1],K.craft[2]);aE(E.craftName(K.craft[1])..' +'..K.craft[2])end
if K.trust then
local g=bz(f)if g then g.trust=M((g.trust or 0)+K.trust,0,100);aE(g.name..d('&ZNC')..(K.trust>0 and'+'or'')..K.trust)end
end
return#B>0 and' ('..table.concat(B,', ')..')'or''end
local function a7()local j=m.city(b.hero)return cb(j and(j.class>=3 and 0 or j.class==2 and-1 or-4)or-4)end
local function bB(p)for u,J in ipairs(n.issues)do if J.n==p then return J end end end
local function bD(df,p,c6)local ac=m.Cities()for z=0,30 do
local q=aD(df+z*7,p,#ac)if not ac[q].ghost and q~=c6 then return q end
end
return m.S(b.hero)or 1
end
local function bK(aN,p,cI,B)local W,F=bk[aN],{}local h=P((p-1)/12)for z,r in ipairs(W)do if h>=(r[3]or 0)and h<=(r[4]or 9999)then F[#F+1]=z end end
for I=1,cI do
local z=F[(aD(aN*91,17,#F)+p*3+I*1)%#F+1]local r=bD(p*11+aN*5+I,3)B[#B+1]={aN,'T',z,r,bD(p*13+aN*7+I,9,r),1+aD(p*5+I,aN,8)}end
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
local function cx(r,f,b2)local cj=d('')local b9=b.Jobs and b.Jobs.findRegionalLeads(f,nil)or{}for z=1,H(5,#b9)do
local at=b9[z]r[#r+1]={2,'J',at.cid,at.sample.title,at.sample.weeklyPay,at.count,at.distKm}
Z.record(at.cid,'jobs',at.sample.title..' $'..at.sample.weeklyPay..d('/'),cj,true,b2)end
local cY,cZ=m.xy(b.hero)local bp,br
for C,j in ipairs(m.Cities())do
if not j.ghost and V.econState(j).id=='decline'then
local q,h=m.xy(j.cells[1]);local Q=math.abs(q-cY)+math.abs(h-cZ)
if not br or Q<br then bp,br=C,Q end
end
end
if bp then r[#r+1]={2,'D',bp}end
local bQ=b.EduLaw and b.EduLaw.findNearestSchools and b.EduLaw.findNearestSchools(1)or{}if bQ[1]then Z.record(bQ[1].cid,'edu',d('úÜKOóSÍ($')..bQ[1].crs.fee..')',cj,true,b2)end
end
function n.buy()local f,j,a=m.S(b.hero),m.city(b.hero),b.person
if not f or not j or j.ghost then return false,d('Ğ—ÊI=KäÙT.')end
local p=a7()if bB(p)then n.view=p;return true end
if a.cash<1 then return false,d('ù $1.')end
return x.tx(function()a.cash=a.cash-1
local J={n=p,a=b0(p),ad=(aD(7,3,#aP)+p)%#aP+1,c=f}cx(J.a,f,b.elapsed or 0)n.issues[#n.issues+1]=J
table.sort(n.issues,function(q,h)return q.n<h.n end)while#n.issues>cp do table.remove(n.issues,1)end
n.view=p
return true
end)end
local function a3(y)local ac=m.Cities()local function au(C)return ac[C]and m.title(ac[C])or'?'end
local function bC(C)return m.title(m.Countries()[C])end
local U=y[2]if U=='T'then
local J=bk[y[1]][y[3]]if not J then return'?',''end
local bh=ac[y[4]]local bc=bh and bh.country or 1
local bI=ac[y[5]]and ac[y[5]].country or bc
if bI==bc and#m.Countries()>1 then bI=bc%#m.Countries()+1 end
local dd={a=au(y[4]),b=au(y[5]),m=bh and V.mayor(bh)or'?',n=tostring(y[6]),l=bC(bc),k=bC(bI)}
local function aH(X)return(v(X):gsub('{(%a)}',dd))end
return aH(J[1]),aH(J[2])elseif U=='E'or U=='F'then
local o=b.Events.KINDS[y[3]]if not o then return'?',''end
local a_=(y[4]or 0)>0 and au(y[4])or(y[5]or 0)>0 and bC(y[5])or'?'if U=='E'then return v(o.t)..' Â· '..a_,v(o.e)..d(' ÀFSï=Å&')..y[6]..'.',(y[4]or 0)>0 and y[4]or nil end
return d('Ğ–: ')..v(o.t)..' Â· '..a_,d('ù QZt[zCóe&XÁáéÔC=ÅH')..v(o.e),y[4]elseif U=='J'then
return au(y[3])..' Â· $'..y[5]..d('/'),y[4]..d('HöàEhT&')..y[6]..d(',   ~')..y[7]..d(' .'),y[3]
elseif U=='D'then
return au(y[3])..d(' NÍJ@'),d('Ğ¦BDÚGLZC×LA[VóHĞ—BJ@~BCfP.')elseif U=='M'then
local j=ac[y[3]]local c=y[4]return d('ĞœÑ: ')..(j and V.mayor(j)or'?'),au(y[3])..d('&ZÛdìNÒ')..M(ao(c/10),1,9)..d('  10. ')..(c>=60 and d('÷zŞàEÍÉU.')or c>=45 and d('ùBÖJReãM.')or d('Ğ“]fGÈFKÖZ.'))
elseif U=='H'then
local a=b.person
if y[3]==1 then
return d('Ğ§ÈZpKEÑæ'),a.name..', '..au(y[4])..d('&MNñ')..y[5]..d('  100. ')..(y[5]>=55 and d('Ğ sø^İ]ÒLS.')or d('Ğ sø^PÍÆB=ZÛÄ.'))
end
return d('Ğ§QZGE@] ZpÚ'),a.name..d('RÁ èÿC[DH')..au(y[4])..d('&ÎõGfMÁKôÑåKQZéÑÜ.')
end
return'?',''end
local bj={{'town',{'ùBİZ~ÊÕBVHùÈfuNÕá.'},{cash=1}},{'town',{'ÀpLïTGQIİLI-È[Ôø.'},{cash=-2}},
{'town',{'÷ÙsñÖ=BëQqFZ&ÆBÔO.'},{satiety=14,stress=-3}},{'town',{'öõ UIEpCÖô@HĞ£F R YXZCÔø.'},{energy=-8}},
{'town',{'÷ëit[ÌCèrJTLGTtÌL õHùC@QÙIYS.'},{stress=-8}},{'town',{'ÀiôBÉEAæEuÔHĞ‘EQZEAìÚU.'},{stress=-5}},
{'town',{'ö NsAuÉLAABåHöÊIeIìLï@V.'},{stress=7}},{'town',{'ÀYóÕÌIJ@B[è&ò=DAî~TÑ„.'},{cash=3,energy=-7}},
{'town',{'Ğ‘F~ÁrËY* Eó~AÁGÈÖMO oÎO.'},{stress=-6}},{'town',{'ùBÜCMËZLAGM+ ÿÁãHıŞoÔ.'},{satiety=8}},
{'town',{'Ğ£ÔÄ~TKJ qÓõ ÊõHÀiÙIÇV.'},{cash=-1,stress=-10}},{'town',{'ùÊ^@VHÀYFUD~=OtfÖNS.'},{health=-4,satiety=-12}},
{'town',{'Ğ“LñuÿLB]qAeHşeABJ.'},{cash=-1,stress=-3}},{'city',{'ö WCÖëÿ*AOHĞ¥]GÈMD.'},{cash=-4,stress=6}},
{'city',{'Ø*ÆIÃòT AXôFÄ~ rÑ„ëU.'},{stress=-9,energy=-4}},{'city',{'ßÎLAËÄ~UN LBAHĞ–L ët.'},{satiety=10}},
{'small',{'Ğ“ê {c}&]BoB]HşOCDLEEJ.'},{stress=-4}},{'small',{'ÀLAyÇTåçHØP*ATåy.'},{energy=-9,rations=1}},
{'small',{'Ğ—Á X ÜÓADÛyGÈoôIZw.'},{stress=-9,energy=-5}},{'job',{'{w}:     . Ğ£   .'},{stress=-8}},
{'job',{'{w}: - ÑŠ      ûü.'},{satiety=-10,stress=3}},{'job',{'{w}:  ,    .'},{satiety=9,energy=-3}},
{'job',{'{w}:     ÿ .'},{cash=-2}},{'job',{'{w}:      . Ğ£    .'},{stress=-7}},
{'street',{'ùU~D] D* MVïAL* èõ.'},{health=2,energy=10}},{'street',{'ÀF~WBİ* +ãÁåtr+.'},{rations=1}},
{'street',{'ÀY EËÁ ÔeH÷Rÿ~fİLÙ.'},{health=-4,stress=5}},{'home',{'ÀY MZø~XÌIzñrVÓAA-È+.'},{cash=4}},
{'home',{'ÀFBÜHıLEåÒÃTDõõGAÑÈMTL.'},{cash=-2,stress=-2}},{'home',{'ÀNzUT&FÇòIqXH÷Sï.'},{energy=9}},
{'friend',{'{f}   . À  .'},{stress=-9,trust=3}},{'friend',{'{f}    - . ı   .'},{stress=5,trust=-3}},
{'friend',{'{f}   : ûş ü.'},{satiety=8,trust=2}},{'friend ill',{'{f} Á       .'},{meds=1}},
{'firm',{'ÀNÖ~MçPQIBEç* f^AÁGXDh.'},{cash=3,stress=-4}},{'firm',{'ıå-ÈXÆL [ÖÊCÿÁ YqH÷ã*ÒOá.'},{stress=4}},
{'mayor',{'ÀFSQAoôÜøErJVHúíìÁ ËDEM]Pá.'},{energy=-5,stress=2}},{'poor',{'Ğ‘OtM@Q [D~yQÁtAoóÕRJO~.'},{satiety=15}},
{'rich',{'úÑŠ*ïLO~FDeOHúeILO~AeIÃW.'},{cash=-6,stress=3}},{'rich',{'ÀpU~LéÔøEA@Ü óIòÖHÀiÚX^Q.'},{stress=-5}},
{'winter old',{'Ğœ] XiZL [DCøQ~ÊHĞ–LEEåS.'},{stress=-5}},{'winter town',{'ÀÙÛÕÆI[HÀFCøOô[ÏwI ÊÚ.'},{health=-3}},
{'spring town',{'Ğ›Á MÁGÊIê D [NàqAWL.'},{stress=-8}},{'summer',{'ıLÆIEwUHúq=ByoGM+RNÕÌ.'},{stress=-10,energy=-4}},
{'autumn',{'ùJôiZHöCÑŠsuÄGËóU.'},{satiety=12}},{'road',{'ÀtÅ*  AWLHĞ›~uÊsOtBY.'},{satiety=12,stress=-4}},
{'road',{'÷ÁôUqEFHşLCôM-U.'},{health=-2,energy=-6}},{'road',{'Ğ£ ]AD ãRæoÄAXHşu*AÏÁ.'},{stress=-6}},
{'prison',{'÷Ùs ETNCÖ*  BPHÀFJôÑ„N^Ó.'},{stress=-6}},{'prison',{'ùBËCÃ=CËVQãÓWÁHĞ•EuîLAE@.'},{stress=-4}},
{'prison',{'ö TCXÌIZøHöÌÅøBÆLAw +.'},{satiety=-5,stress=-2}},{'prison',{'úõ*AYHĞœÆIÁGENsGqX.'},{health=-2}},
{'prison',{'÷Ùs JQ ëGÈwqMÎ*AW ML.'},{energy=-8}},{'prison',{'ùBDeCXÆIoÉAæ=E*øHúã*ïEÁB[]Z.'},{stress=4}},
{'prison',{'ÀZ òÊW*ã AOáHĞ¢yEÊIfMÚ.'},{stress=-5}},{'prison',{'ö]~LVQéø A@J@L Me.'},{stress=-7}},
{'modern home',{'ö +C@õ*ApõRYHĞ§OtJ@LãóFU.'},{stress=4}},{'modern home',{'Ğ›Ñ„KoD qV AVÁHÀX+*ÆICÚF.'},{stress=-2,energy=-4}},
{'modern home',{'Ğ¥WY*ORõ UIÅ å-ÈMC[.'},{energy=-5}},{'modern home',{'÷ÙsAóqç*AOUHĞ“ÓdXLÆIÃw.'},{stress=6}},
{'modern home winter',{'Ğ‘PæAQAëGÈÒNLA@Üé].'},{stress=-4}},{'modern town',{'ĞurÁ -M UH÷sõÿ~ìÁ D AÁ.'},{stress=-2}},
{'modern city',{'ö äÒMLIÁTHı=ø Ñ„*BL ÙOR.'},{stress=-9}},{'modern city',{'÷VÑ„p L ÁRÊIeHöYSQAòÖC]LÆ.'},{stress=-3}},
{'tv home',{'öÊIMÑŠ×ã@Q P qYUEQJHıiLAÉU.'},{stress=-8,energy=-3}},{'tv home',{'ĞœDN O Qp AoNLï[BÑ„*.'},{cash=-2,stress=-6}},
{'net town',{'ı+õNéypCoÆHÀWèBCJZiL.'},{stress=-5}},{'net home',{'ÀiEÆEKìøBrË~EòYHúÇfDL.'},{stress=-3}},
{'old home',{'ÀI*GMñfËLAW^ É.'},{stress=3}},{'old town',{'Ğ›IWOñÓBLBCÊHĞœWOtL.'},{stress=-5}},
{'prison',{'ÀiEÆE× MÆ&ûşNÆğ'},{stress=-9}},{'prison',{'Ğ—BDURõ UIQHúJ[ML.'},{energy=-4,stress=-4}},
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
local ad=bz(f)if ad and(ad.trust or 0)>=35 then c.friend=true end
if(a.illness or 0)>0 then c.ill=true end
if b.Biz and b.Biz.hasFirmIn and b.Biz.hasFirmIn(f)then c.firm=true end
if b.Politics and b.Politics.mayorCid==f then c.mayor=true end
if a.cash<5 then c.poor=true elseif a.cash>=400 then c.rich=true end
return c,f
end
function n.happen(a,G,cV)
local dl,f=c0(a)local z=cV
if not z then
local aB={}for o,T in ipairs(bj)do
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
local T=bj[z]n.recent[#n.recent+1]=z
if#n.recent>16 then table.remove(n.recent,1)end
local ad=bz(f)local I=b.Jobs and b.Jobs.current
local j=m.Cities()[f or 0]local aX=v(T[2]):gsub('{(%a)}',{f=ad and ad.name or'?',c=j and m.title(j)or'?',w=I and I.employer or d('Ğ ')})aX=aX..bn(a,T[3],f)b.log(d('÷'),aX)
if G then G.diary=aX end
return aX
end
local function cK(a,G)if not a.alive then return end
local p=cb(0)if p~=n.mon then
if n.mon==0 then n.rng=((b.seed or 1)*31+(a.birthY or 1900)*7+(a.startCid or 1))%99991+7 end
n.mon=p
if not n.plan and not b.noEvents and aA(2)==1 then
local b7={'fair','building','fair','flood','epidemic'}local g=aA(3)>1 and m.S(b.hero)or bD(p,21)if m.Cities()[g]and not m.Cities()[g].ghost then n.plan={k=b7[aA(#b7)],cid=g,day=(b.elapsed or 0)+12+aA(14)}end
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
local function cQ()local f=m.S(b.hero)local p=a7()local J=bB(n.view or p)
local bZ=b.go(f and'place'or'map')if not J then
n.view=nil
b.header(ce(),d('öYKJéÊø'))b.tabCount=nil
b.bold(16,166,aU(p),448,26)local h=210
if f then
h=b.wrap(d('ùBòÏ~MÙ&')..'Â«'..a3(b0(p)[1])..'Â».',h,444,26)+10
h=b.wrap(d('öÕAUÏDAJGJ@BÃÉGMSñAáTRáXHúÑŠOCOqMs=~MÙdUBìUKe.'),h,444,26)+16
b.btn(8,h,464,66,d('ıŞUN B$1'),function()local F,k=n.buy();b.err=not F and k or nil;b.filter=1
end)h=h+80
else h=b.wrap(d('öfêBÍfËÎõ.'),h,444,26)+10 end
if#n.issues>0 then
b.btn(8,h,464,58,d('ÀNSÇË~UN'),function()n.view=n.issues[#n.issues].n;b.filter=1 end)end
b.bottom(bZ)return
end
b.header(ce(),aU(J.n))b.tabs({d('Ğœ'),d('Ğ '),d('À'),d('ö')})
local h=214
for u,y in ipairs(J.a)do
if y[1]==b.filter then
local dq,cC,aI=a3(y)b.bold(16,h,dq,448,20)h=b.wrap(cC,h+28,aI and aI~=f and 310 or 444,23,4)if aI and aI~=f and m.Cities()[aI]then
b.btn(340,h-48,132,46,d('Ğœ'),function()b.sel=m.Cities()[aI].cells[1];b.screen='trip'end)
end
h=h+8;b.line(14,h,466,h);h=h+10
end
end
if b.filter==4 then
local _=aP[J.ad]b.bold(16,h,d('úÑŠ'),448,18)h=b.wrap(v(_[1]),h+26,444,23)+6
if J.done then b.text(16,h,d('ödîC@ÔÕÆ.'),448,18)elseif J.n~=p or not f then b.text(16,h,d('úÑŠOCDQ.'),448,18)
else
b.btn(8,h,464,58,v(_[2]),function()local a=b.person
if a.energy<_[4]+5 then b.err=d('ùCPÍ*.');return end
if(_[5].cash or 0)<0 and a.cash<-_[5].cash then b.err=d('ùCPÍ=.');return end
x.tx(function()
if not b.Week.spend(_[3])then return false end
a.energy=a.energy-_[4];J.done=true
local ca=not _[7]or aA(100)<=60
local K=ca and _[5]or{cash=(_[5].cash or 0)<0 and _[5].cash or nil}local c=(_[6]and v(ca and _[6]or _[7])or d('÷.'))..bn(a,K,f)
b.log(d('úÑŠ'),v(_[1])..' '..c)b.err=c
end)end)end
elseif b.filter==2 and h<230 then b.wrap(d('÷èrOÈfÿÍõ.'),h,444,26)end
local S
for z,q in ipairs(n.issues)do if q==J then S=z end end
if S>1 then b.btn(8,704,228,46,'â€¹ '..aU(n.issues[S-1].n),function()n.view=n.issues[S-1].n end)end
if S<#n.issues then b.btn(244,704,228,46,aU(n.issues[S+1].n)..' â€º',function()n.view=n.issues[S+1].n end)elseif J.n<p and f then b.btn(244,704,228,46,d('÷  â€º'),function()n.view=p end)end
b.bottom(bZ)
end
function n.fresh()return m.S(b.hero)~=nil and not bB(a7())end
n.monthName,n.headline=aU,function(J)return(a3(J.a[1]))end
n.DAILY,n.POOLS,n.ADS,n.article,n.current=bj,bk,aP,a3,a7
b.Press=n
local function aV()n.issues,n.view,n.mon,n.plan,n.gap,n.recent={},nil,0,nil,3,{}end
n.fx=bn
x.reg('press',{reset=aV,day_step=cK,week_end=bU,extra=function()return{i=n.issues,m=n.mon,p=n.plan,g=n.gap,r=n.recent,s=n.rng}end,
setExtra=function(q)aV()n.issues,n.mon,n.plan,n.gap,n.recent=q.i or{},q.m or 0,q.p,q.g or 3,q.r or{}n.rng=q.s or n.rng
for z=#n.issues,1,-1 do local J=n.issues[z];if type(J)~='table'or not J.a or not aP[J.ad or 0]then table.remove(n.issues,z)end end
end,screens={press=cQ},})
end
