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
if not a or bg<=0 or a.cash<bg then return false,d('ùV@*OB]ÃÆKf')end
if(b.elapsed or 0)<(e.selfBanUntil or 0)then
return false,d('şNOwE]&ÆpO^B*Ç')end
if e.bookie and e.bookie.cid==f then
return false,d('ö~ÎzøÈB*oAB]ëHr')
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
local F,ad=b.Biz.openNew(f,6,a4,aT and d('Ğ‘ ')or d('t&Æ H*JZH'),aT)if not F then return false,ad end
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
if aM=='borrower'and g.role=='borrower'then return false,d('÷=á~APUÌCrUÊNÆw.')end
end
end
if bl>=3 then return false,d('ùVÃ&VÁwS]EBI.')end
if aM=='lender'and a.cash<aK then return false,d('ùV@*OKfKË[äpÜ')end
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
ah=H(ah,g.partyCash or ah)if ah<=0 then return false,d('Ğ£wUMDOKf')end
elseif a.cash<ah then
return false,d('ùV@*OKf')end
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
if a.cash<10 then b.err=d('÷ÎÆBÃ $10.')end
if a.cash>=10 then
a.cash=a.cash-10
local aS=H(g.partyCash or 0,g.principal+g.interestAcc)if aS>0 then e.applyContractPayment(g,aS)end
end
elseif a2=='intimidate'then
local aS=H(g.partyCash or 0,g.principal+g.interestAcc)if aS>0 then e.applyContractPayment(g,aS)end
Z.addContact(g.party,d(''),g.cid,-35)local j=m.Cities()[g.cid]local cz=(b.EduLaw and b.EduLaw.arrestChance(j,15))or 35
if b.rollHero(100)<=cz and b.EduLaw then
b.EduLaw.openCase(g.cid,d('ìiíÌ&N]'),45,14,3)end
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
e.NEED={2,5,9}function e.canPromote()local bG=e.NEED[e.rank]if not bG then return false,d('ìÏBUDO.')end
if e.endorsements<bG then return false,d('ùTËfÆRÅßUs')..bG..d(',  ')..e.endorsements end
return true
end
function e.promoteRank(bR,dn)local f=e.orgCid>0 and e.orgCid or m.S(b.hero)or 1
local j=m.Cities()[f]local bs=dn or#e.orgCitiesInCountry(j and j.country or 1)return x.tx(function()
if e.rank==1 and e.endorsements>=2 then
e.rank=2;e.orgTreasury=120;return true
elseif e.rank==2 then
e.rank=3;e.orgTreasury=e.orgTreasury+250;return true
elseif e.rank==3 then
if bs<2 then return false,d('öBIÚQ=QíUZø â€”ËÔ Ğ“~@ÍE[')end
local dr=bR or bs
if dr*2>bs then
e.rank=4;e.orgTreasury=e.orgTreasury+600;e.lastVoteWeek=P((b.elapsed or 0)/7)return true
end
return false,d('ùOd&N@ÍXÍEÕBIÆ')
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
b.EduLaw.openCase(k.cid,ak=='confirm_kill'and d('Ğ¢YCrNzU')or d('ùÁ'),120,ak=='confirm_kill'and 60 or 21,3)k.outcome=k.outcome..'+arrested'end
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
al=d('ıeHÒéJBç:AyLJLwJ $6èw.')else
al=d('Ğ§NÆwŞEf:DT $')..bw..d(',KfDO.')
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
local u,aL=e.runUnionVote(bf,p-bf)local al=aL=='kept'and d('÷õRPAy ~]BIÆ.')or d('÷õËIKÅSS ~Gıyj~CrUÙ.')
b.log(d('÷õ'),al)if G then G.stopReason=al end
end
end
end
local function cS()local a=b.person;local f=m.S(b.hero);local j=m.city(b.hero)if f and j and j.ghost then f=nil end
b.header(d('ıLR&'))b.tabs({d('÷'),d('Ğ—'),d('Ğ“')})
if b.filter==1 then
local aF=b.EduLaw and b.EduLaw.countryLaw(m.C(b.hero))local bq=(b.elapsed or 0)<e.selfBanUntil
b.text(16,210,d('Ğ˜HReUDe&s')..b.dollars(e.betNet4w)..(bq and(d('qpO ÿÁ ')..(e.selfBanUntil-b.elapsed)..d(' .'))or''),448,18)
local h=240
if e.lastBetMsg then h=b.wrap(e.lastBetMsg,h,444,24,2)+8 end
if f then
if not bq then
for u,aW in ipairs({5,20})do
b.btn(aW==5 and 8 or 244,h,228,60,d('÷ $')..aW,function()if not b.Week.spend(30)then return end
local F,s=e.placeBet(f,aW,24)
if not F then b.err=s else e.settleBet(s)end
end)end
b.text(16,h+66,d('t[C~o 2,4èQTWéPT 36L 100.'),448,16)h=h+94
end
b.btn(8,h,464,58,d('öPp MëHÒq $7W3ÊW9B'),function()
if e.lastEveningDay==b.elapsed then b.err=d('ãBSñB=AëHrİIÃ*=.');return end
if a.energy<15 then b.err=d('ùT Öd 15dEN.');return end
if b.Week.spend(180)then
e.lastEveningDay=b.elapsed
a.cash=a.cash+7;a.energy=a.energy-9
e.lastBetMsg=d('ö  : +$7.')end
end)h=h+66
local cD=e.bookie
if not cD then
b.btn(8,h,464,58,d('úÒFB]õëHÅq $220'),function()
if not aF or aF.betRule~=0 then b.Ward.choose(6);return end
b.confirm(d('úÒFdPÙõëHÅ?'),aF and aF.betRule==0 and d('öàHBIÚB*ÇÔrfsYHIdO zí&T.')or d('öàHBIVÑHÈZYTsMõDeõAi=Q~@.'),function()
local F,k=e.openBookie(f,aF and aF.betRule==0,60)if F then b.open('business',1)else b.err=k end
end,d('ú'))end)else
b.btn(8,h,464,58,d('Ğ£IFB]ëHE'),function()b.open('business',1)end)end
if not bq then
b.btn(8,h+66,464,54,d('ÄOÓBB*Ç^ 28KÚ'),function()x.tx(function()e.selfBanUntil=(b.elapsed or 0)+28 end)end)end
end
elseif b.filter==2 then
local ae={}for u,g in ipairs(e.contracts)do if g.status=='active'then ae[#ae+1]=g end end
local h=208
if#ae==0 then h=b.wrap(d('şNõÿÔDOGĞ§NÆpÁDVrOBI],ğLŞÿFwDHÈB*O.'),h+4,444,24)+8 end
for u,g in ipairs(ae)do
b.card(8,h,464,102)b.bold(16,h+6,g.party..' Â· '..(g.role=='lender'and d('  $')or d('ïwÆ $'))..(g.principal+g.interestAcc),444,19)b.text(16,h+30,d(' õ +$')..g.wkFee..(g.role=='borrower'and(d('qBEÊPå ')..A(0,g.dueDay-(b.elapsed or 0))..d(' .'))or''),444,16)
if g.role=='lender'then
b.btn(14,h+52,110,44,d('ş.'),function()e.resolveOverdue(g,'negotiate')end)b.btn(128,h+52,110,44,d('÷ $10'),function()e.resolveOverdue(g,'court')end)b.btn(242,h+52,110,44,d('ÀENÓ'),function()e.resolveOverdue(g,'forgive')end)
b.btn(356,h+52,110,44,d('Ğ£'),function()e.resolveOverdue(g,'intimidate')end)else
local ba=g.principal+g.interestAcc
b.btn(14,h+52,224,44,d('ö $')..H(20,ba),function()local F,k=e.applyContractPayment(g,H(20,ba));b.err=not F and k or nil end)
b.btn(242,h+52,224,44,d('ÄÒFs$')..ba,function()local F,k=e.applyContractPayment(g,ba);b.err=not F and k or nil end)end
h=h+110
end
if f and#ae<3 then
b.btn(8,h,464,58,d('şFCMõ $60R $3ADeõ'),function()
local F,k=e.createPrivateLoan('lender',d('À'),f,60,3,23);b.err=not F and k or nil
end)b.btn(8,h+66,464,58,d('ÄñF $50R $4ADeõ'),function()b.confirm(d('öFÊNÆpÁ?'),d('ìRoV$50GıõDeõwÔNÁ^ $4LB@OhÊOPFGĞ¢+ŞEÇR â€”pKfíçé JT.'),function()
local F,k=e.createPrivateLoan('borrower',d('Ğ§ '),f,50,4,200);b.err=not F and k or nil
end,d('ö'))end)end
else
b.bold(16,210,e.rankTitle(),448,21)if e.rank>0 then b.text(16,238,d('tÅßUËÚTs')..e.endorsements..d(' Â· ÿ  ')..b.dollars(e.orgTreasury),448,17)end
local k=e.mission
if k and k.stage~='done'then
local h=b.wrap(d('tÅßUs')..k.targetNpc..d('. À $')..k.reward..d('GĞ—Îu iTRÛFBiLRyFRB.'),270,444,24)
if k.stage=='confirm_kill'then
h=b.wrap(d('Ğ­HÈI×isßXLßOLÍE[^[.'),h+8,444,24)b.btn(8,h+16,464,64,d('úMZFhİjN@'),function()e.resolveMission('cancel_kill')end)
b.btn(8,h+90,464,64,d('tPÓjN]'),function()e.resolveMission('confirm_kill')end)else
local D={{d('úMZFh'),'abort'},{d('şS]+Fh'),'negotiate'},{d('÷Î~FdåèE'),'nonlethal'},{d('Ğ£...'),'ask_kill'}}
for z,bL in ipairs(D)do
b.btn(8,h+16+(z-1)*68,464,60,bL[1],function()e.resolveMission(bL[2])local bE=e.mission
if bE and bL[2]~='ask_kill'and a.alive then
b.err=({aborted=d('ìİMZJu.'),negotiated=d('şS]+Ju,RX=C~A.'),talks_failed=d('ôS]ÈËÏGĞ ÌBT@.'),completed_nonlethal=d('÷Î~TGÀ~*Rß=.')})[(bE.outcome or''):gsub('%+arrested','')]or b.err
if(bE.outcome or''):find('arrested',1,true)then b.err=d('öypPJ:^=fB.')end
end
end)end
end
elseif f then
local ag=7-((b.elapsed or 0)-e.lastMissionDay)b.btn(8,276,464,62,ag>0 and(d('tÅßUDOWZ×ÊPå ')..ag..d(' .'))or d('öFQyTRÅßUVÂ· 4ÊW20B'),function()
if ag>0 then return end
if a.energy<25 then b.err=d('ùT Öd 25dEN.');return end
if b.Week.spend(240)then a.energy=a.energy-20;e.startMission(f)end
end)if e.rank==0 then
b.btn(8,346,464,62,d('öNÓAÍEÙõ Å'),function()
b.confirm(d('öNÓA Å?'),d('ö^ÛK@FRÅßUWB EØBU â€”wõGtJøLBeàHpO:wPV=YBUoh.'),function()
e.joinOrganization(f)for u,g in ipairs(Z.contacts)do if g.cid==f then g.trust=A(0,(g.trust or 0)-8)end end
end,d('ö'))end)else
local F,a0=e.canPromote()b.btn(8,346,464,62,d('ÀEÓBeõÿõBf'),function()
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
G.stopReason=d('úyTRÅßUVrO JTS rÏU!')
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
ab[#ab+1]={d('÷Ğ úĞ§ùúsúyTRÅßU'),function()b.open('underworld',3)end}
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
local aq={{id='plain',story='letter',t={'ú '},d={'Ğ TÍE,ÈTSKf,DMÇ *'}},{id='village',story='road',native=true,pick=cm,t={'Ğ“ '},
d={'ùd&Uø,DÔÃ,A MÜV$6'},go=function(a)a.cash,a.bagType,a.rations,a.edu,a.familyTier,a.meds=6,0,4,1,1,0
E.gainCraft(a,8,14);a.housing,a.homeCid='relatives',a.home
end},{id='ruins',story='rebuild',native=true,pick=db,t={'òEA Å='},
d={'tVejøzQwGĞ­HAw'},go=function(a,f)a.cash,a.rations,a.noKin=16,3,true
av(f,{clean=-7,care=-7,safe=-5,econ=-40,left=260,total=260,ruin=1})if b.Past then b.Past.makeRuin(f);V.economy()end
Y.ownedHome[f]={cond=2,upkeep=4,tenant=false,rentRate=20}E.gainCraft(a,4,8)end},{id='lame',story='own_way',pick=bN,t={'Ğ‘íÍEWEÜğí'},d={'şf æF,ğ M KÁh ÅÚ'},
go=function(a)a.cash=110;a.traits.lame=true;Y.bag[15]=1;a.stats[6]=H(10,a.stats[6]+1)end},{id='face',story='own_way',pick=bN,t={'Ğ‘íÍE,QÃÁTVJø'},d={'ãAyQ@õh,AëHÅDV'},
go=function(a)a.cash=95;a.traits.scar=true;a.stats[2]=H(10,a.stats[2]+1)end},{id='lungs',story='own_way',pick=c3,t={'÷ Á'},d={'öIAJjFLp]YSKÜ'},
go=function(a)a.cash=58;a.traits.lungs=true;a.meds=2;a.health=78;a.chronic=1 end},{id='deaf',story='own_way',native=true,t={'Ğ“'},d={'Ğ ÇÉNIL ×=AÅ'},go=function(a,f)a.cash=40;a.traits.deaf=true;E.gainCraft(a,7,26)
L('ĞœĞ°ÑÑ‚ĞµÑ€ ĞĞºĞ¸Ğ¼','Master Akim',d('yÿW=O êN'),f,48)end},{id='debt',story='debt',native=true,t={'÷ '},d={'úÌøQØw,LL $180wí'},
go=function(a,f)a.cash=24;a.familyTier=1
b.EduLaw.loans[1]={id=1,country=m.Cities()[f].country,principal=180,rate=0.12,accruedInt=0,weeklyPay=5,nextDueDay=14,stage=0,kind='family'}end},{id='prison',story='second',t={'À õ'},
d={'÷]Ã[W$11LpuWYHÅõAA'},go=function(a,f)a.cash,a.traits.record,a.noKin,a.housing,a.homeCid=11,true,true,'none',0
a.stats[1]=H(10,a.stats[1]+1);a.tent=true;a.rations=3
L('Ğ“Ñ€Ğ¸ÑˆĞ° Ğ¡Ğ¸Ğ¿Ğ»Ñ‹Ğ¹','Hoarse Gregory',d('ÎJAN'),f,40)
end},{id='heir',story='house',t={'ùyeN]'},d={'Ğ§ÍELwWYHÒA-] ÅO'},go=function(a,f)a.cash,a.noKin=20,true
Y.ownedHome[f]={cond=1,upkeep=6,tenant=false,rentRate=30}
end},{id='refugee',story='stranger',foreign=true,t={'Ğ‘ø'},d={'Ğ§BI=,D EÆ,D =Y'},go=function(a)a.cash,a.traits.foreign,a.noKin,a.housing,a.homeCid=9,true,true,'none',0
a.tent,a.rations=true,4;a.stats[2]=H(10,a.stats[2]+1)end},{id='orphan',story='sibling',t={'÷E*LÿOBNÅ'},d={'öyÔäJAéõVTS O^Z'},go=function(a)a.cash,a.noKin,a.familyTier,a.housing,a.homeCid=19,true,1,'none',0 end},
{id='soldier',story='comrade',t={'÷[RzAÆ'},d={'öÿWYLÊCui'},go=function(a,f)a.cash,a.bagType,a.rations,a.chronic,a.stress,a.health=22,3,5,1,38,80
a.stats[1],a.stats[2]=H(10,a.stats[1]+1),H(10,a.stats[2]+1);a.tent=true;a.traits.shell=true
end},{id='sailor',story='shore',t={'Ğœ^dP'},d={'÷TBJW ÖÓR zËİïJ'},
go=function(a,f)a.cash,a.noKin,a.housing,a.homeCid,a.bagType=46,true,'none',0,2
E.gainCraft(a,6,16);E.gainCraft(a,4,8)L('Ğ‘Ğ¾Ñ†Ğ¼Ğ°Ğ½ Ğ ÑĞ±Ğ¾Ğ¹','Pockmarked Boatswain',d('AÏSB='),f,42)end},{id='outcast',story='will',native=true,pick=bN,t={'Ğ›ÁÆ^eN@'},
d={'Ğ‘í*BWZÒ*KP,QëNõ'},go=function(a)a.cash,a.familyTier,a.noKin,a.outcast,a.edu=14,3,true,true,A(3,a.edu or 1);a.housing,a.homeCid='none',0;a.stats[5]=H(10,a.stats[5]+1)end},
{id='artist',story='canvas',t={'Ğ¥ÕUdå E'},d={'ú=j[= M×=,L *jèeHI'},go=function(a)a.cash,a.familyTier,a.rations=12,1,1;a.stats[6]=H(10,a.stats[6]+2);a.mood=60;E.gainCraft(a,5,18)end},
{id='exile',story='exile',foreign=true,t={'÷'},d={'öyË~JpB*FõGúáFhRCUø'},go=function(a)a.cash,a.traits.foreign,a.traits.record,a.noKin,a.housing,a.homeCid=30,true,true,true,'none',0
a.edu=A(3,a.edu or 1);E.gainCraft(a,15,20);a.rations=3
end},{id='farmer',story='land',native=true,pick=cm,t={'ÄXf= '},d={'ş,RzWYE@L $140dÙ'},go=function(a,f)
a.cash,a.rations,a.familyTier,a.noKin=18,6,1,true
E.gainCraft(a,8,24)Y.ownedHome[f]={cond=5,upkeep=4,tenant=false,rentRate=15,up={garden=1}}b.EduLaw.loans[1]={id=1,country=m.Cities()[f].country,principal=140,rate=0.12,accruedInt=0,weeklyPay=4,nextDueDay=21,stage=0,kind='family'}
end},}i.ORIGINS=aq
function i.originTitle(z)return v(aq[z or i.origin].t)end
local bX={lame={{'Ğ¥'},{'Ğ¨ARHIÔZ êzWÅÉfÏ^ 4èGtiíõ EFWILBáÔÃ*.'}},
scar={{'ú  ø'},{'öëHÒdPÈÖT,RMDORS[B*GtiíOëNõ.'}},lungs={{'÷ Á'},{'Ğ—ÕEÈËV90WÃzUÊÿGtiíõÊNÍEWÁXC&HLèÒ.'}},
deaf={{'Ğ“'},{'ôS]ÒBJõÉefÚ,AëHÒdP rêGtiíOBÖ] I ( 1930 .).'}},shell={{'ı'},{'ùPïÔN MKfBçWêASA ×ÚGtiíõ õ,İLLH+,wó*wëø.'}},
record={{'÷'},{'Ğ¥VP^ÔÃ,RMÈ^PÁV26De&B*.'}},foreign={{'Ğ§'},{'şPVINÁÉefÚCPïV26De&ÔÃ.'}},
}function i.traitLines(a)local B={}for u,o in ipairs({'lame','scar','lungs','deaf','shell','record','foreign'})do
if a.traits and a.traits[o]then B[#B+1]={v(bX[o][1]),v(bX[o][2])}end
end
return B
end
function i.trustGain(a,p)if a.traits and((a.traits.deaf and not Y.hasItem(16))or(a.traits.foreign and(a.weeksExp or 0)<26))then return A(1,P(p*0.6))end
return p
end
local function S(f)return m.S(b.hero)==f end
local function R(a,p)if a.cash<p then b.err=d('ùV@*OKf:DT ')..b.dollars(p);return false end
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
local am={{{'ş'}}}local aR={letter={t={'÷*IÔM'},{x={'ôIİøÇ ÿ,Ë^JÔÙ:ÈÇ ÷@LÍE[ {c}K@øF O^ZpñKfLÈAPÛGĞ‘ÜíRêÌ~,ğRuA=.'},o={{{'÷ÑŠåÓéBá'}}},aim={'şFwÍE[ {c}'},
start=function(c,f)c.cid=an(f,2)end,done=function(a,c)return S(c.cid)end},{x={'÷@QMZhB*+YAÉR XYF:QKPoÉfÙõCMõGÀEÁÔÙ,BLwS iáGûúÌøA^ H[ByüWâ€”BMZQ.'},
o={{{'öF $30 â€”AÁWHjÈS æF'},function(a)a.cash=a.cash+30 end},{{'ÀENÓw'},function(a,c)L('Ğ¡Ğ°Ğ²Ğ²Ğ°','Savva',d(''),c.cid,62);a.hasRec=true;w(a,10);c.n=1 end},{{'tEÓ^Ó ræ'},function(a,c)L('Ğ¡Ğ°Ğ²Ğ²Ğ°','Savva',d(''),c.cid,45);E.gainCraft(a,9,10);E.gainCraft(a,8,6);c.n=2 end}},
aim={'ÀEÓ ÿÁK@ÉhøB] óõ'},done=function(a,c)return b.elapsed-c.day>=60 end},{x={'À+XCuiLÍE[ {c}G÷@COèÅÆçd@ç:CMñÔ+~u,^ËæVÌPBHoLA Ñ„çJGöëPVzKf.'},o={{{'÷IUFCui'},function(a,c)a.cash=a.cash+(c.n==1 and 70 or c.n==2 and 45 or 12);w(a,15)end}}}},
road={t={'şEíLKPU'},{x={'Ğ‘MÍ]+:İõ[jåõQÔGöKPÚDODAIá,D ~ÇB zÃWwdJÏSÍE[ {c}KfC×GãwELCPõDeõDT Öd $25.'},
o=am,aim={'÷YÓ $25sIÃ*^ Ñ„PWS,RÆpIÃH'},start=function(c,f)c.home=f;c.cid=an(f,1,function(j)return j.class>=2 end)end,done=function(a)return a.cash>=25 end},{x={'şfBIÆGößEèAéÁBe:KPñ r~ëFëXÎø,DV@*O $20LÔÃä ÅGûĞ£e â€”RÁüWâ€”BMZQ.'},o={{{'ú[F $20^ëXÎø'},function(a,c)if not R(a,20)then return false end
av(c.home,{clean=3,care=1,left=1,total=0});V.refresh();N(c.home,20);a.energy=A(5,a.energy-20);c.n=1;w(a,10)ci(d('ıø'),'Ğ”ĞµÑ€ĞµĞ²Ğ½Ñ Ğ¿Ğ¾Ğ»ÑƒÑ‡Ğ¸Ğ»Ğ° Ñ‡Ğ¸ÑÑ‚ÑƒÑ Ğ²Ğ¾Ğ´Ñƒ.','The village has clean water now.')end},{{'Ğ‘PKfL F'}}},
aim={'şIFhwÍE[ {c}'},done=function(a,c)return S(c.cid)end},{x={'òE {c}GĞ¢I@Æ ],ËæÇ,DHDVÕE@OhGĞ—ÎuDV=õWßËLİÙ[GĞœTB*FèjST,ğ^áFéÁhBj~RèÒÏ.'},o=am,aim={'÷ñF ó&ÁLİIÃ*FÊOrDeJ'},done=function(a,c)return Y.lease~=nil and ap(a,c,4)end},
{x={'Ğ˜KPUéXCuiGĞ‘MŞoÈé~FKfWéF^CIUGöUÊ ÅYéTsûĞœXBI@õWM àHBÎ~()î'},
o={{{'t@F iXèB'},function(a,c)L('Ğ—ĞµĞ¼Ğ»ÑĞº Ğ¢Ğ¸Ñ…Ğ¾Ğ½','Tikhon from home',d(' '),c.cid,58);w(a,12)end},{{'t~Fwi $15'},function(a,c)if not R(a,15)then return false end;N(c.home,15);w(a,18)end}}}},
rebuild={t={'tñFÍE'},{x={'tX=jJø zo ÇGıXøpÆ,AIj,ğõÍ+Q Ñ„= â€”jAyGĞ›õğõAR@~LBi^Aw:QBHoW=o,BHF iT.'},
o={{{'ôIFp@ANBAç'},function(a,c)a.energy=A(5,a.energy-25);N(c.home,8)end}},start=function(c,f)c.home=f;c.cid=f end,aim={'úIÃ*F Îu 3DeJLJRäUFB]ww 4/10'},
done=function(a,c)local T=bJ(c.home);return ap(a,c,3)or(T and T.cond>=4)end},{x={'ãCXÿBIJu õGşf @o^QTKX,LBwè+MGtHAVZiáJLRPÛJuèA.'},
o={{{'ıXøLË]ÉI ($15B])'},function(a,c)if not R(a,15)then return false end;av(c.home,{clean=4,econ=6,left=1,total=0});V.refresh();N(c.home,15)end},{{'Ğ‘&UøA YV($15B])'},function(a,c)if not R(a,15)then return false end;av(c.home,{care=4,econ=6,left=1,total=0});V.refresh();N(c.home,15)end},
{{'ùTw ($5B])'},function(a,c)if not R(a,5)then return false end;av(c.home,{safe=4,econ=6,left=1,total=0});V.refresh();N(c.home,12);a.stress=M(a.stress+8,0,100)end}},aim={'ÀEÓ ÎuRS['},done=function(a,c)return b.elapsed-c.day>=150 and S(c.home)end},
{x={'ãjİÒ~u ~MGùB~RiÿW ~MB øfUYLAJï ÖTGöy AÔsûòE^Õë-HANGĞœRÏhpAyî'},
o={{{'÷~ÓhLÍHÓhèËÃI'},function(a,c)N(c.home,35);a.hasRec=true end},{{'úMZFhs@oB]SwÜ'},function(a)w(a,20)end}}}},own_way={t={'À-'},
{x={'ìéïJ:B=á~ADe,RHAyGö íOVYQÑŠzU:AÍEV{c}ÉNILBÿBjçKPQÿõ Ì&GĞ˜DÆ ÅÇLÍXï.'},
o={{{'ÄUF r'}}},aim={'şFwÍE[ {c}'},start=function(c,f)c.cid=an(f,1,function(j)return j.class>=2 or(j.now or 0)>0 end)end,done=function(a,c)return S(c.cid)end},{x={'ö ÌJ TGùHDVzOLÈİ]o ~G÷*EØ öIRM@ORÇsûĞ§S Öß? Ğ æX,AÿWYHIQzoKf,LJ õÎWëHÒ iTé×?ü'},o={{{'Ğ æX:jÓhjÉNE'},function(a)E.gainCraft(a,7,14);E.gainCraft(a,11,10)end},
{{'öÿ ($10pÉP)'},function(a)if not R(a,10)then return false end
local C=a.traits.lame and 15 or a.traits.deaf and 16 or a.traits.lungs and 17 or 4
Y.bag[C]=1
ci(d('Ğ'),'Ğ’Ğ°Ğ¼ ÑĞ´ĞµĞ»Ğ°Ğ»Ğ¸: '..Y.def(C)[2]..'.','They made you: '..Y.def(C)[3]..'.')
end},{{'Ğ›õ'},function(a,c)L('Ğ’ĞµÑ€Ğ° Ğ¸Ğ· Ğ°Ñ€Ñ‚ĞµĞ»Ğ¸','Vera of the workshop',d('ØEØ'),c.cid,64);a.hasRec=true;w(a,10)end}},aim={'úIÃ*F 12De&^ õÃÔÃÌ'},done=function(a,c)return ap(a,c,12)end},
{x={'ãjJøAyQØTCf O ÏN=ø×GĞ£ÈS * V[,LQBi+^Ay *WHË =OİOGûöyAJGı?ü'},
o={{{'Ğ yMZFAÁÊNTLRi'},function(a)local g=m.S(b.hero)or a.startCid;L('Ğ£Ñ‡ĞµĞ½Ğ¸Ğº ĞœĞ¸ÑˆĞºĞ°','Misha the pupil',d('@jßU'),g,60);N(g,12);w(a,20)end},{{'şF r ÌJ'},function(a)w(a,10)end}}}},
debt={t={'úø '},{x={'úÌøQØ Ñ„çJõ,Kõ L $180wíGıeH Ğ›ZDVXÊX,QŞHBä*OGûÀFw~EADeõWâ€”BMZQWâ€”LÉBAçKêRÅóhî'},
o=am,aim={'÷UÓww $90 (~M ûĞ‘ü)'},start=function(c,f)c.cid=f end,done=function()return a9()<=90 end},{x={'Ğ›ZéÁBGûtX=GĞ£@õGĞ•FBpÒFQØ&TVZAP:İå×Êi[LÈBI@FWHAÛ+î'},o={{{'úå×Êi[ (+B[)'},function(a,c)for u,aC in ipairs(b.EduLaw.loans)do if aC.kind=='family'then aC.principal,aC.accruedInt=0,0 end end
if b.rollHero(100)<=40 then b.EduLaw.openCase(c.cid,d('ÀE]èIÎTS'),70,14,3);b.err=d('ãAZzAyQØTCÅ&Gã=fB.')else b.err=d('şpÒGĞ§HdXAÊi[Ú,ËDV=J.')end
end},{{'úMZFhLC~Ó MC~×J'},function(a)w(a,5);a.hasRec=true end}},aim={'ÄÒFwRTFõ'},done=function()return a9()<=0 end},{x={'Ğ›ZAPÛÔÙGãQÃEÌRPİøsûÄñÈ^ MGã zMN@ÉfYGú()RÁüGĞœfÇdJË.'},o={{{'÷IUFÔÙ'},function(a,c)w(a,30);L('Ğ›Ğ°Ğ·Ğ°Ñ€ÑŒ','Lazar',d(' '),c.cid,60)end}}}},
comrade={t={'Àui H@+ÿ'},{x={'öR~AÿM zoCuiGĞrİ[ SAReõõğsûĞ•JÊH,İåBGtÌÈAPüGãëPVSE {c}LDjJø,DwÜ.'},
o={{{'ú'}},{{'÷=á~ŞßF'},function(a,c)c.n=1;a.stress=M(a.stress+8,0,100)end}},start=function(c,f)c.cid=an(f,2)end,aim={'şFwÍE[ {c}'},done=function(a,c)return S(c.cid)end},
{x={'ĞrRMZR*&GşPİÒ~ fÿ=BÉY^ ÅMLBIAÁRñ~RAÏ ÚJGÄ Á õYCOhÉ&äB ~Zç ĞrGÀİÈSDVXK@Í[.'},
o={{{'ú[FCuiLÔMZFCI'},function(a,c)L('ĞœĞ°Ñ€Ñ„Ğ°, Ğ²Ğ´Ğ¾Ğ²Ğ° ĞĞ½Ğ´Ñ€ĞµÑ','Martha, Andrew\'s widow',d('Á '),c.cid,58);w(a,12);c.n=2 end},{{'÷MZFWHQR E'},function(a,c)L('ĞœĞ°Ñ€Ñ„Ğ°, Ğ²Ğ´Ğ¾Ğ²Ğ° ĞĞ½Ğ´Ñ€ĞµÑ','Martha, Andrew\'s widow',d('Á '),c.cid,48);a.stress=M(a.stress+6,0,100)end},
{{'úØÓCuiL $15'},function(a,c)if not R(a,15)then return false end;L('ĞœĞ°Ñ€Ñ„Ğ°, Ğ²Ğ´Ğ¾Ğ²Ğ° ĞĞ½Ğ´Ñ€ĞµÑ','Martha, Andrew\'s widow',d('Á '),c.cid,52);w(a,6)end}},aim={'öPÛFhèÉT óU:İIÃ*F 8De&'},done=function(a,c)return ap(a,c,8)end},
{x={'ùõËAPïÈŞÛJuİ ×ÆGĞ£ERMsMI@L JHAëõ JÚÙGĞœ&äCOWH rB*F ÌWHBEo iN,LBI@OWJ JËBC^ iN.'},
o={{{'ãF AÁWHRUÌ'},function(a)a.traits.shell=nil;a.chronic=0;w(a,25)end},{{'t~FÍH@&õq $8'},function(a)if not R(a,8)then return false end;a.traits.shell=nil;w(a,22);a.hasRec=true end}}}},
shore={t={'Ğ‘'},{x={'Ğ—DVMáOh,LİàHS HUGĞ‘øÜÍ]+sûöÁ,éJGĞ¢Pjäu Ó *WÎwÈKíOhüGıHIË[~ÔÁL rğzÇ.'},
o=am,start=function(c,f)c.cid=an(f,2)end,aim={'÷ñF ó&ÁLİIÃ*F 4DeJ'},done=function(a,c)return Y.lease~=nil and ap(a,c,4)end},{x={'Ğ‘øÜéÁğ]F,CÛÿõBiX:AÍEV{c}BHoA ûĞ§MüGùVIIJ! Ğ•ÁRØJ^éYLLÿ ÌWH =OÉÛ.'},o={{{'tFRirF'}},{{'ùVPeÓ'},function(a)a.stress=M(a.stress+5,0,100)end}},aim={'şFwÍE[ {c}'},done=function(a,c)return S(c.cid)end},
{x={'ûĞ§MüBHo @WL E=GĞ¥Ce~íO:APÛF ÁA rLJRØÓ^[j^PTLİÒFAÈBHXõGûö rFGì ÁBoî'},
o={{{'ö r:AFwõLİNÓ'},function(a)a.cash=a.cash+65;w(a,10)end},{{'ı^PT:BHX@ ûĞ§Mü'},function(a,c)L('Ğ‘Ğ¾Ñ†Ğ¼Ğ°Ğ½ Ğ ÑĞ±Ğ¾Ğ¹','Pockmarked Boatswain',d('YBHX] ûĞ§Mü'),c.cid,72);N(c.cid,25);a.cash=a.cash+20;w(a,20)end}}}},
will={t={'ÄÒ*KP'},{x={'úÌøBMZàHéÍN,ÈRïÍXGĞ¢PjAyëNõ,A*ULDOèõáG÷*ÒK]røÇBÛAA MÜBÁHB zÃsûì ÿÁjoLWiX<ÊX|Í>î'},o=am,start=function(c,f)c.cid=f end,aim={'ÄIÃ*FBis10De&B*'},done=function(a,c)return ap(a,c,10)end},
{x={'ş]røÇ ÁjAÏŞÖTGúÌødfLDYSÈRMOGûúÈREoGùèrXjQ=RPÛèAE*î'},
o={{{'À'},function(a,c)c.n=1;w(a,6)end},{{'ãFCui'},function(a,c)c.n=2 end},{{'ùéÖÓ'},function(a,c)c.n=3;a.stress=M(a.stress+10,0,100)end}},aim={'ÀEÓ ÿÁK@Éhø'},done=function(a,c)return b.elapsed-c.day>=60 end},
{x={'ù*+Bñ LŞÁQÇGÄÿUCPJpKfwëøGşjÖoÍERd&UøWAëPsûĞ¯AÎ ÌjŞÖTGĞ¢KP<|>BÛGÀENGĞ¯DVL=ßî'},
o={{{'öF $150LRUF'},function(a)a.cash=a.cash+150;w(a,10)end},{{'ú[FKf^d&Uø'},function(a,c)av(c.cid,{care=3,left=1,total=0});V.refresh();N(c.cid,35);a.hasRec=true;w(a,22)end}}}},
canvas={t={'ı'},{x={'ì^JBõ ÖHLQÛ M×ÛGĞ•ÁpIèeHpwA $12W ÌPÍ]WHQ=AoAÍEV{c}AÍNTLÍNCPeÈpiMõ.'},
o={{{'Ğ£ÎF Á ÿÁÔ'}}},start=function(c,f)c.cid=an(f,2,function(j)return j.class>=2 end)end,aim={'şFwÍE[ {c}'},done=function(a,c)return S(c.cid)end},{x={'Ğ¥MÍNTDV=~LU HIGú=Ce~íO +Aÿ:pM^ROWæHjo +@ULJB M×Û,ğp $30.'},o={{{'ÀFRO'},function(a,c)a.cash=a.cash+28;a.energy=A(5,a.energy-20);N(c.cid,8);c.n=1 end},
{{'Ğ£ÓKO +@F'},function(a,c)E.gainCraft(a,13,15);a.hasRec=true;c.n=2;w(a,8)end},{{'ìÙÓ M×Ûq $30'},function(a,c)if not R(a,30)then return false end;c.n=3;w(a,18)end}},
aim={'ÀEÓRS[LDVEÓ ÇF'},done=function(a,c)return b.elapsed-c.day>=150 end},{x={'öHI M×=é~BÜ,RjEGìQHJèKP,RirJLRñJWHd&ÏÈBI@OWÖE JàHG÷HJÆÉé~ÊXMB ÅOY.'},o={{{'ÀE[FÉõ'},function(a)a.cash=a.cash+120;N(m.S(b.hero)or a.startCid,20);w(a,10)end},
{{'tæÓAÉNTd&Uø'},function(a)N(m.S(b.hero)or a.startCid,35);w(a,28)end}}}},exile={t={'Ğ§ ø'},{x={'ÄQÛB*FõËRäJÊi[LÊõ IUøGtCUøDTÔ@FhjéØ@Gú @O,ğèUKPoİÒH.'},o={{{'Ğ '}},{{'Ğ yFhBQYA SLU'},function(a)w(a,6)end}},start=function(c,f)c.cid=f end,
aim={'úIÃ*F 12De&dåğïKABÎ'},done=function(a,c)return ap(a,c,12)end},{x={'À+ØİXóCEGûùyŞh^á*FWHËÔMJuGĞ¢[wiGĞ^ íOŞo^á*F,RßDOGĞ¢[QØOu^î'},o={{{'À '},function(a,c)c.n=1;N(c.cid,25);a.traits.record=nil;E.gainCraft(a,15,8)end},
{{'tFÔMU'},function(a,c)c.n=2;a.traits.record=nil;a.cash=a.cash+25;a.mood=A(0,a.mood-25)end},{{'Ğœ'},function(a,c)c.n=3;a.stress=M(a.stress+8,0,100)end}},aim={'ÀEÓ Îu ÿÁRS['},done=function(a,c)return b.elapsed-c.day>=150 end},
{x={'öCUøËéJRéïGıUípÒ*,^ÈBHoÊGû÷ouWâ€”Í]+éØGâ€” úáFhd&ÏÈ^ÕGùËéÖoGĞ¢dåAyBÙTî'},
o={{{'úØFhsÌPàHw'},function(a,c)a.traits.foreign,a.traits.record=nil,nil;a.home=c.cid;L('ĞŸÑ€Ğ¸ÑÑ‚Ğ°Ğ² Ğ“Ğ°Ğ½Ñ','Officer Hans',d('IOA Ü'),c.cid,60);w(a,22)end},{{'ÀEÓAwi'},function(a)a.traits.record=nil;a.cash=a.cash+40;w(a,10)end}}}},
land={t={'Ğ—'},{x={'Ğ‘é~dÜB PÃs$140,L=ßRVÁB HSGıE@Bi+ *WHÊ*~GşeÍ]+sûĞ—õÈŞ[õGãÈBHî'},
o=am,start=function(c,f)c.home=f;c.cid=an(f,1,function(j)return j.class>=2 end)end,aim={'÷UÓww $70 (~M ûĞ‘ü)'},done=function()return a9()<=70 end},{x={'À+ÊXAÊNBíGĞ§PåRzRÁwEí,LQp~oBIG÷eBHjpÃIL iásæJjNoËWNA.'},o={{{'ÀE[FRXp $60'},function(a,c)a.cash=a.cash+60;c.n=1;N(c.home,-8)end},
{{'÷IFBeL HS@FhAN'},function(a,c)c.n=2;a.energy=A(5,a.energy-15);N(c.home,20);a.cash=a.cash+25 end},{{'ú'},function(a,c)c.n=3;w(a,6)end}},aim={'ÄÒFwRTFõ'},done=function()return a9()<=0 end},
{x={'Ğ‘ÜB PÃËBJGöæTL JËÏ H VEÆ WHLéKeGãÉêBHoBeÇÉ&äMsûĞÉf^o?ü'},
o={{{'Ğ£'},function(a,c)L('Ğ¡Ğ°ÑˆĞºĞ° Ñ Ğ¼ĞµĞ¶Ğ¸','Sasha from next door',d('@jßU'),c.home,60);E.gainCraft(a,8,10);w(a,22)end},{{'úÒF Ì&BBeç'},function(a,c)av(c.home,{econ=8,care=1,left=1,total=0});V.refresh();N(c.home,30);a.hasRec=true end}}}},
legacy={t={'Ğ˜^KP'},{x={'ö ÿBH~AÁQØXu MdX:QÇWIÁMWOIAèOÙGãCP]BIUøAÏLLÍ EÎU,K&ÏCHGtÖêWOI [~WY[Ë ÁŞÕo.'},
o={{{'ÄFCPïKf'},function(a)w(a,8)end},{{'Ğ£IF OIQIT'},function(a,c)c.n=1 end}},start=function(c,f)c.cid=f end,aim={'öØF^ğ:İIÃ*F 10De&'},done=function(a,c)return ap(a,c,10)end},
{x={'ãjJøAyQØTB*+GûúT JøGĞ˜RÖMGĞ¯AÏ EoõwfQØh,AÁBIhİ[FüGú EOhA MÜÚLBi+B^ÎÕ.'},
o={{{'ö '},function(a)a.cash=a.cash+22 end},{{'tEÓÔMZFQŞX'},function(a)w(a,16);a.hasRec=true end}},aim={'ÀEÓRS[B] óõ'},done=function(a,c)return b.elapsed-c.day>=150 end},
{x={'Ğ¢JM^KPRÚ~GĞœNPBI@OWMYLËrZF^ğ]:CrÚ,AÏLJQGĞœØ @o^K@.'},
o={{{'ú '},function(a,c)N(c.cid,12);w(a,25)end},{{'Ğ¢&YB]Á'},function(a)w(a,14);E.gainCraft(a,16,6)end},{{'úØÓB*Åõ'},function(a)w(a,18)end}}}},second={t={'öHEÔ'},
{x={'öE*pÒJupBTGö MÜV$11LBIMGãIÌ&BMZ^ŞÿUsûÀPïÉhø rOAÁüGĞ“+,BëHÒËBÎJWVÁÊPåwE.'},
o={{{'ıÛF LR×LMFÔÃ'}}},start=function(c,f)c.cid=f end,aim={'úIÃ*F 4DeJ'},done=function(a,c)return ap(a,c,4)end},{x={'Ğ“+éÁğõBBÁYGûtzoDeõ,Rä $30GĞ¢ V=WëÉVÿÁL×üGúÈBi+A ~Z.'},o={{{'öFBÁHL $30'},function(a,c)a.cash=a.cash+30;c.n=1
if b.rollHero(100)<=40 then b.EduLaw.openCase(c.cid,d('Ğ¥IÚUVIÎTS'),60,21,3);b.err=d('Ğ§PåK@KñéJBQYGã=fB.')end
end},{{'ú'},function(a)a.stress=M(a.stress+10,0,100)end},{{'t@F SèB^ÔÃ'},function(a,c)local g=L('Ğ“Ñ€Ğ¸ÑˆĞ° Ğ¡Ğ¸Ğ¿Ğ»Ñ‹Ğ¹','Hoarse Gregory',d('IÃ*OÊNT'),c.cid,70);g.role=d('IÃ*OÊNT');a.energy=A(5,a.energy-15);c.n=2 end}},
aim={'ãIF 26De&ÊNTSB*'},done=function(a)return(a.weeksExp or 0)>=26 end},{x={'öjIAË[JğõdÜGöÈLWræXLB*GĞ“IÑ„QBEVÃ&ÏDOGĞ§TUKêÈRñÍXï:KÈSàHQÆAHU.'},o={{{'÷XÓdÜLË×^jJø'},function(a,c)a.traits.record=nil;w(a,c.n==2 and 30 or 20);a.hasRec=true end}}}},
house={t={'şK]õET ÁÇ'},{x={'Ğ¢ÁÙËÈAÎJDÔGú=QØ~AwsÒŞ~,ApVINÁdPÁZ,BeB*B*Ç,w MY QwHo.'},
o=am,start=function(c,f)c.home=f;c.cid=f end,aim={'täUFww 4/10 (ĞœæH â†’ Ğ–&Á)'},done=function(a,c)local T=bJ(c.home);return not T or T.cond>=4 end},{x={'tRXø^~u êNMBCuÜçGĞ¢ÁMAõ óCP@~uBè-H,RÆQTd]GĞ×@KÁpD $35GãëP* æFQIÆ r.'},o={{{'ÀE[FCuÜ'},function(a)a.cash=a.cash+35 end},
{{'ãFR r'},function(a,c)c.n=1;w(a,8)end}},aim={'şNww 8/10'},done=function(a,c)local T=bJ(c.home);return not T or T.cond>=8 end},{x={'şBHoCi,Q=BOhGãèÒ&øB*+AwETC&HKPo A ÅMGúÍ]+WHQ[^BE O,LŞoRÎFApzCFÉÛ.'},o={{{'tØÓÊU'},function(a,c)w(a,25);if c.n==1 then L('Ğ“Ğ¾ÑĞ¿Ğ¾Ğ´Ğ¸Ğ½ Ğ.','Mr N.',d('ÅAÏ ÁÇ'),c.home,75);a.cash=a.cash+60 else L('Ğ“Ğ¾ÑĞ¿Ğ¾Ğ´Ğ¸Ğ½ Ğ.','Mr N.',d('ÅAÏ ÁÇ'),c.home,45)end end}}}},
stranger={t={'Ğ§ '},{x={'ìCPJ IUøBQUjXGĞ—ÎuL=VÕE@õhLL=ViáGĞ¥MğzÇp~AÏLBQY,LRIF ÁDV@×XBX.'},
o=am,start=function(c,f)c.cid=f end,aim={'÷ñF ó&ÁL^×ÔÃ'},done=function(a)return Y.lease~=nil and b.Jobs and b.Jobs.current~=nil end},{x={'ã ÒËjJ EÛõ rGĞ–fÿ=B rÁYBä*OÉXLDViOBä*FsÅÇKEGìdJ õÉhø^Z.'},o={{{'ú[F $10LRMZFWÎğz'},function(a,c)if not R(a,10)then return false end;L('ĞœĞ°Ñ€Ğ¸Ñ Ñ Ñ€Ñ‹Ğ½ĞºĞ°','Maria from the market',d(''),c.cid,66);w(a,12)end},
{{'tMZFwE'},function(a,c)L('ĞœĞ°Ñ€Ğ¸Ñ Ñ Ñ€Ñ‹Ğ½ĞºĞ°','Maria from the market',d(''),c.cid,35)end},{{'ÀE×Éi'},function(a)a.mood=A(0,a.mood-10)end}},aim={'úIÃ*F 26De&'},done=function(a)return(a.weeksExp or 0)>=26 end},
{x={'Ğ§TUŞÁA Ñ„çJõAWåQÇ,LŞÛCyGÄKPõBeMBE~WYHÒÊy,DVZO øf*GìİOJL H&YRHRñJWHİOJÈKÜ.'},
o={{{'úØFh'},function(a)a.traits.foreign=nil;w(a,25)end}}}},sibling={t={'÷'},{x={'öyÔJRÔÆë+ÕIWY[AdXBGúÈÁQØ~uRX=İÒÇBÉ&UøGÀ+õÇ  IUhAÍEV{c}.'},o=am,start=function(c,f)c.cid=an(f,2);c.cid2=an(c.cid,3)end,aim={'şFw @s{c}'},done=function(a,c)return S(c.cid)end},
{x={'Ğ@+ MáOÍX]:Ë[@FÈRXêTGãBHVÈSQNÊLBHMKwRHM.'},o={{{'ş $10'},function(a,c)if not R(a,10)then return false end;c.cid=c.cid2 end},
{{'ôIF K~pKf'},function(a,c)a.energy=A(5,a.energy-35);E.gainCraft(a,11,4);c.cid=c.cid2 end},{{'Ğ yMZFŞİÒÙ'},function(a,c)c.cid=c.cid2
if(a.stats[5]or 5)<6 then a.stress=M(a.stress+12,0,100);b.err=d('ú iáwSGtHAÁ êİÒ MÑ„.')end
end}},aim={'Ğr æFsSE {c}'},done=function(a,c)return S(c.cid)end},{x={'şPİÒ~ fÿ=BAçdEçGì iáRMZJİÒÙGú=j~Aë=,wS r~ ÿMçLËÚ~AHÅõRXÛÉ&Uø.'},o={{{'úØFh ÕBÈ'},function(a,c)L('Ğ¡ĞµÑÑ‚Ñ€Ğ° ĞĞ¸Ğ½Ğ°','Sister Nina',d('@BNI'),c.cid,90);w(a,35)
a.noKin=nil;a.home=c.cid;Y.syncHousing()b.err=d('Ğ£BNÒ æFë=*KAysó&ÁAàHÍEVÌPdæ~T.')end},{{'ÀFKÅKÅ'},function(a,c)L('Ğ¡ĞµÑÑ‚Ñ€Ğ° ĞĞ¸Ğ½Ğ°','Sister Nina',d('@BNI'),c.cid,85);w(a,25);a.cash=a.cash+25 end}}}},
}local function aH(X)local c=i.s or{}local j=m.Cities()[c.cid or 0]return(v(X):gsub('{c}',j and m.title(j)or'?'):gsub('{n}',tostring(c.n or'')):gsub('<([^<>|]*)|([^<>|]*)>',b.person and b.person.sex==2 and'%2'or'%1'))end
function i.def()return i.s and aR[i.s.id]end
function i.chapter()local Q=i.def();return Q and Q[i.s.ch]end
function i.whyTown(f,aJ)local B=''for u,k in ipairs(i.mods)do
if k.cid==f and(k[aJ]or 0)~=0 then
B=B..(k[aJ]<0 and d(' òE ÿÁÈQIhİde.')or d(' tiXL HWHBÎ~JË.'))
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
b.log(v(i.def().t),d('Ğ˜H+pYß=.'))
end
return true
end)end
function i.aimText()local c,g=i.s,i.chapter()if not c or not g then return nil end
if c.ended then return d('Ğ˜H+pYß=.')end
if c.pend then return d('Ğ–ÁAÏS rÏU')end
return aH(g.aim)
end
local function cX()local p=0;for u,g in ipairs(Z.contacts)do if(g.trust or 0)>=55 then p=p+1 end end;return p end
local a1={{{'÷ '},{' ÖEÏBHUW8/10'},function()local s=0;for u,y in ipairs(Y.allProps())do s=A(s,y[2].cond)end;return s,8 end},
{{'$2000  '},{'=JÆç'},function(a)return A(0,a.cash),2000 end},{{'şXjUPoO'},{'I@UV4L 4'},function(a)return a.edu or 1,4 end},{{'ĞœNPB]SK~'},{'õÃVræX 75/100'},function(a)local s=0;for u,X in pairs(a.crafts or{})do s=A(s,X)end;return s,75 end},
{{'ĞœÑÍE['},{'eÓ^ËÃI'},function()return b.Politics and b.Politics.mayorCid>0 and 1 or 0,1 end},{{'ÀÌEKÅ'},{'ÕPİ 55'},function()return cX(),5 end},
{{'Ğ£ '},{'@FA 12RzU'},function()return#Z.visitedCityIds(),12 end},{{'Ğ—'},{']ÁKXB r øç'},function()local s=0;for u,ad in ipairs(b.Biz and b.Biz.firms or{})do if not ad.illegal then s=A(s,ad.level or 1)end end;return s,3 end},
{{'Ğ—XVÅÇ'},{'10 ÅÆK^ + å'},function()return b.Hands and b.Hands.three or 0,10 end},{{'Ğ¢háwE'},{'5000èA rLËå['},function()return b.Runs and b.Runs.km or 0,5000 end},
}i.GOALS=a1
function i.goalTitle()local as=a1[i.goal];return as and v(as[1])or nil end
function i.goalProgress(z)local as=a1[z or i.goal];if not as then return 0,1 end;return as[3](b.person)end
local function cG(a,G)if i.goal==0 or i.goalDone then return end
local r,s=i.goalProgress()if r>=s then
i.goalDone=true
w(a,25)local al=d('Ğ¦& óUwNÛ*s')..i.goalTitle()..'!'b.log(d('Ğ¦'),al)if G then G.stopReason=al end
end
end
function i.epitaphLine()
local B={}if i.goal>0 then B[#B+1]=d('Ğ¦ û')..i.goalTitle()..(i.goalDone and d('üwNÛ*')or d('üQØ~uÉH'))end
if i.s and i.s.ended then B[#B+1]=d(' û')..v(i.def().t)..d('üwó*wëø')end
return#B>0 and(table.concat(B,', ')..'.')or nil
end
local function b6(f)local I=b.Jobs and b.Jobs.current;return I and I.cid==f and I or nil end
local function aO(f,p)for u,g in ipairs(Z.contacts)do if g.cid==f then g.trust=M((g.trust or 20)+p,0,100)end end end
local bV={{'À'}}O={epidemic={weeks=5,care=-2,econ=-4,ill=25,t={'Ğ­'},x={'öÍEV{c}dzõ øçwÜçGĞ‘&UøCPÚ=,^KP ~]AhpÇGò]WÑH^Éhø.'},
e={'Ğ pÃzF^TSËÏGtiíõBHF,BRèÒÏLÊNÍE.'},o={{{'Ğ‘Ph:pNu zMN] ($6)'},function(a)if not R(a,6)then return false end;a.meds=(a.meds or 0)+1 end},
{{'tiíFAd&UøV(25B)'},function(a,l)if a.energy<30 then b.err=d('ùV@*OB.');return false end;a.energy=a.energy-25;E.gainCraft(a,12,6);aO(l.cid,8);N(l.cid,10);if b.rollHero(100)<=30 then a.illness=A(a.illness or 0,1)end end},
{{'Ğ–Ó M óJ'}}}},harvest={weeks=8,land=true,food=1,t={'ù'},x={'öBIÚÈEGĞ¥zwEOB MdZÆKÁ,AKPñ rBY.'},
e={'Ğ•[^ $1AKfwEê,ŞA ~MARHIÔZwEê.'},o={{{'ÄNus3CMp $6'},function(a)if not R(a,6)then return false end;a.rations=(a.rations or 0)+3 end},{{'ÀPOPF'}}}},
strike={weeks=2,econ=-8,job=true,t={'ÄyHM'},x={'ôÃäVSE[ {c}ËJ^CXÿGĞ¢rõéÇGöBóøBHjAELBiWÙ[RÁÌË.'},
e={'ìÃpñLBe,L Ö.'},o={{{'Ğ‘yH@FANV(edåKf)'},function(a,l)local I=b6(l.cid);aO(l.cid,10)if I then I.shiftsDone=0;if b.rollHero(100)<=60 and(I.raises or 0)<3 then I.basePay=(I.basePay or I.weeklyPay)+3;I.raises=(I.raises or 0)+1;I.weeklyPay=b.Jobs.effectivePay(a,I.basePay,I.craftId);b.err=d('Ğ¥ : +$3  õ.')else b.err=d('Ğ¥  .')end end
end},{{'Ğ    (+$8)'},function(a,l)a.cash=a.cash+8;a.energy=A(0,a.energy-15);aO(l.cid,-12)end},{{'÷MZFhd&Æ'},function(a)a.stress=M((a.stress or 0)+6,0,100)end}}},building={weeks=10,econ=14,t={'Ğ‘&BEM'},
x={'öÍEV{c}^áJBEÓsÛ r&,Aå Ç,APÃÿp@OAR.'},e={'öMd&Ï,C~ Ï.'},
o={{{'À    (+$9, 25 )'},function(a)if a.energy<30 then b.err=d('ùV@*OB.');return false end;a.energy=a.energy-25;a.cash=a.cash+9;E.gainCraft(a,4,3)end},{{'Ğ£'}}}},
fair={weeks=1,econ=4,biz=1.3,price=0.85,t={'Ğ¯'},x={'öÍE {c}é~ ÜMGıÅ&WeïpWHSøè+á^PÃ.'},
e={'ùeõ H@ÒKÏzWB]ÁKXŞ[Ád&Ï.'},o={{{'tFİK ($4)'},function(a,l)if not R(a,4)then return false end;w(a,18);aO(l.cid,3)end},
{{'ö    (+$7, 18 )'},function(a)if a.energy<22 then b.err=d('ùV@*OB.');return false end;a.energy=a.energy-18;a.cash=a.cash+7;E.gainCraft(a,9,3)end},{{'ÀE×Éi'}}}},
flood={weeks=6,clean=-3,econ=-6,t={'À'},x={'ö[Rñ~upğGöDUè@*~ÍE[ {c}C~@õ ~ÇLpÃÒ.'},e={'ö[ =WÃzFdÊÿ.'},
o={{{'ùÓÉÇBCæY (22B)'},function(a,l)if a.energy<26 then b.err=d('ùV@*OB.');return false end;a.energy=a.energy-22;aO(l.cid,8);N(l.cid,12);l.left=A(1,l.left-3)end},{{'÷yFB]Aÿ'}}}},
crisis={weeks=20,land=true,econ=-14,t={'ı'},x={'Ğ‘ÇpÒJKP^Kf,RH^DeõGĞ“OCdE,ğjd Å[BHQPe.'},
e={'tABIVfÏAMLDVX@,éPT^CFÉhø.'},o={bV}},boom={weeks=16,land=true,econ=10,t={'Ğ¥EAr='},x={'Ä]RäJpM^ÍAPÁGşêAÆé=õ:B*X zß.'},
e={'tBIVÃ&VIÃLËVX@.'},o={bV}},war={weeks=44,land=true,econ=-8,food=1,t={'ö'},x={'Ğ£EL rEHE^CXÿÍE[ {c}AæHÉÇpS]+ EÆÍXGĞ“IUøCPJ^ÔOGúPepB&õËNEJuÔÏWßQwS]+.'},
e={'Ğ•[wEêWIÃÉfÏGĞœäL fÿé@õGıHReo,B*O TÊPåÉTSÉhø.'},o={{{'Ğ–[FRNÇ'},function(a)if E.age(a)<=50 and not(b.Politics and b.Politics.mayorCid>0)then b.Scene.push('draft',{})end end},
{{'Ğ£×wE]&ø'},function(a)if E.age(a)>50 then b.err=d('öBMZJsû÷yÃ,QÌøGĞ‘åAyî')else b.Scene.push('draft',{})end end},{{'÷IFRÇ^ Ñ„E ($5)'},function(a,l)if not R(a,5)then return false end;aO(l.cid,6);N(l.cid,6)end}}},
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
if aw(l,m.S(b.hero))then b.log(d('÷'),v(O[l.k].t)..d(':AÁRZ.'))end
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
local function cP()b.header(d('÷'))b.text(16,66,d('÷ÊS^Áhà* ó? ìPoBEÙ.'),448,18)local r,s=b.pager(662,#aq,7)for o=r,s do
local D=aq[o]local h=96+(o-r)*80
local cd=(b.originPick or 1)==o
b.card(8,h,464,74,function()b.originPick=o end)if cd then b.box(11,h+3,458,68);b.box(12,h+4,456,66)end
b.bold(20,h+10,(cd and'â— 'or'')..v(D.t),440,21)b.text(20,h+42,v(D.d),440,17)end
b.btn(8,722,148,66,d('ù'),b.back)
b.btn(164,722,308,66,d('ãáF ó'),function()x.mods.ui_shell.startLife()end)end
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
b.btn(8,h+10,464,54,d('úXÓLH+õ'),function()c.off=true;i.pending=false;b.screen=m.S(b.hero)and'place'or'map'end)
elseif c.ch==1 then
b.btn(8,h+10,464,54,d('Ğ–ÓdåBõO'),function()c.off=true;i.pending=false;c.pend=false;b.screen=m.S(b.hero)and'place'or'map'end)end
end
local function cN()local a=b.person
local c,g=i.s,i.chapter()
b.header(d('Ğ˜H+L ø&'),i.originTitle())local h=76
if c and g then
b.bold(16,h,v(i.def().t),448,22)h=b.wrap(aH(g.x),h+32,444,23,7)+6
if not c.pend then
b.line(14,h,466,h)h=b.wrap(d('÷: ')..i.aimText(),h+8,444,26)+8
end
if c.off then
b.btn(8,h,464,56,d('öPÛFhèLH+'),function()c.off=false;if c.pend then i.pending=true;b.screen='story'end end)h=h+64
elseif not c.ended then
local bo=c.cid and not S(c.cid)and g.aim and v(g.aim):find('{c}',1,true)
if bo then
b.btn(8,h,228,56,d('tMZF^ MÌ'),function()b.sel=m.cityHex(c.cid);b.center=b.sel;b.layerKey=nil;b.screen='map'end)end
b.btn(bo and 244 or 8,h,bo and 228 or 464,56,d('úXÓLH+õ'),function()c.off=true end)
h=h+64
end
end
for u,cl in ipairs(i.traitLines(a))do
if h<520 then
b.bold(16,h+4,cl[1],448,19)h=b.wrap(cl[2],h+30,444,22)+6
end
end
if i.goal>0 then
local r,s=i.goalProgress()b.bold(16,h+8,d('Ğ¦& óUs')..i.goalTitle()..(i.goalDone and d('qwNÛ*')or''),448,20)
b.box(16,h+40,330,18)b.ink(18,h+42,P(326*M(r/s,0,1)),14)b.text(354,h+38,b.num(P(r))..' / '..b.num(s),110,18)h=h+68
end
b.btn(8,H(620,h+6),464,56,i.goal>0 and d('÷ ø')or d('ìIF ø& óU'),b.go('goals'))
b.bottom(b.go('deals'))end
local function cO()b.header(d('Ğ¦ '),d('Ğ•ÁAñ^ReÚBIUø'))for z,as in ipairs(a1)do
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
local r,s=i.goalProgress()ab[#ab+1]={d('Ğ¦: ')..i.goalTitle()..' Â· '..(i.goalDone and d('ÕNÛ*')or(b.num(P(r))..' / '..b.num(s))),b.go('fate')}
else
ab[#ab+1]={d('Ğ¦& óUÈËI='),b.go('goals')}end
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
local bW={{'Ğ£fUANU'},{'òXèI'},{'÷]ÃTBX]'},{'ù '},{'şEÆ JH'},{'ÀIïBe'}}
local function ce()return v(bW[aD((m.C(b.hero)or 1)*13,5,#bW)])end
local cw={{{'{l}L {k}BQ IUø'},{'ıç {n}KÚÉPO Åß íçGĞ£ MÕBHEÆB] ÅßLB] .'}},
{{'twS]Q HSz'},{'{l}L {k}BUJRJÆ^ PTL ]GĞœUNÒRJ ÅÇLCP*JRÑ„J.'}},
{{'ĞœNjÍE[ {a}İÒ'},{'÷EJ {n} OWf rZJK@:ACPïÔğUøQMZJu ç.'}},{{'ã]ÚU^ õ'},{'{k}:A[j~,ğ {n}KPfQØJudåÉ&UøG÷IõQÎLR.'}},
{{'Ğ­eøAPÛ~u'},{'Ğ£ÁÆLÍE[ {a}LMJKrU IW^J {n}ëXøLQTSİÏ&UM.'}},{{'ÀPÁÊPåÍÒ'},{'Ğ›ÁäøRñ~uAÍEV{a}LB~AÍEV{b}Gò]+,BPAÁRÿOhA ~Õ.'},1910,1960},
{{'ôwXwQI'},{'{l}sÌPRSj=õBIWDVPåDeõG÷*+ÇÈAPD HDKÅS.'},1922,1950},
{{'Ğ¢zA MÕè'},{'{l}:^CPïRMAÍEV{a}éJBB]çB&ç,RMçLdMç.'},1950,1970},{{'÷U^ÍX]'},{'Ğ¯Ùõ HÙAÎJ^ÍE[ç {a}L {b}GĞNETŞod&ÏDV]UF ğõ.'},1957,1985},
{{'ĞœÆBä*õdNrVõÎ'},{'öëHVSE[ {a}RØJëõPGĞ‘íPQÃ= S,ğ H&YwQ[.'},1965,1999},
{{'ĞœAQTBO'},{'{l}RõáO YèLPOGÀPïCuijßUÇREJİUFjEÇ.'},1995,2100},
{{'Ğ£Edå rYÕ'},{'{k}BIO zGò] ûTÜ&TüWİèrFàHËR@~.'}},{{'ãÎTB*EBT'},{'Ğ£dPíRñJ XÙWYHE {n}AYGãKVzpidåèõá.'}},
{{'Ğ‘føLÊPå {a}'},{'{k}:^BPÈYTGĞ–oJİÒJ YRğzLABRQPe.'}},{{'Ğ›MN]ŞPT'},{'öIäÍE[ {a} zá MÏ&A]VNrGĞÌM+ŞhÈBÙFAÁBI.'}},
{{'t^B~['},{'òE {b}:BSrX {n} EB PFõGĞ›õÎËJ,BHEËÚë*L M.'}},{{'Ğ—'},{'{l}:^ {n}ÉÛB*X ÌTGÀOÍE[ {a}ŞJK@LQÎJu.'}},
{{'ù@ êz=wEí'},{'Ğ˜fP Û JUõABHEÛÍE[ {b}Gúÿõp {n} OWIÃäBõh.'},1900,1975},}local cv={{{'ĞœUNjÁAİØÙ'},{'{l}:éäT^@J ÕEGĞ—ÕEï ÅÚøÉUNIAÎ~AhCXÿ.'}},
{{'À~fB+wjI'},{'ú[J^X^Q=GÀ+ñJ {n}RI]WBpYRPJ.'}},{{'ĞœÑÍE[ {a}QÿO Ñ„*'},{'{m}QÿO S {n}-ÍRGĞ¢ÅjêéåJ,ARMDO.'}},
{{'ÀEPMAÔÏ'},{'òE {a}:A MÚDV@*OKfL {n}B&G{m}Í]+WHB&^h.'}},{{'Ğ¨YRáKf'},{'{l}:^jßUÇËÎJJAEVÃ&ÏGĞ£oŞh ÿÁLÉ.'}},
{{'÷Q zÆ ø='},{'úU Ö Áõ øf,KÅB]ÃÛõGÀM+ÍE[ {a} ÖËFh.'}},{{'ìÃÒdåÈó[TN'},{'òE {b}:Re HWHÊUwEG÷PUQÿÊUF Áw&Ï.'}},
{{'Ğ–fÿÆABO'},{'òE {a}:APïV{n}BOUøGãCP] VZ[U^JŞdõOdU.'},1900,1965},
{{'ù@ Ñ„ÜRJø'},{'{l}:CSøA]VÃ&ÏGĞ–JÇÍE[ {b}w]&Æ:B*XBTL[zM.'}},{{'÷IÿõÊTUY'},{'şàHSB[ëoOL {n}İÎXGúÎjêŞhRiÿUY.'}},
{{'ÄYQ ×Ú'},{'òE {a}:RzKh×AßIÈ&CFGĞ¥ rOÅO ÁH.'}},{{'÷eQfJuR~ç'},{'{l}L {k}BT@ÔS@+@õGtjêBIJ {n}C×A Ç,BÁDßÆ.'}},
{{'Ğ‘L-ZdU'},{'òE {b}søfRñJA]GãEéÁÉFhAÔWøfAPÛJ.'}},{{'ÀUdåLU'},{'òE {a}RØdE]SAUMGĞ§QWroëçÊPå {n}Éhø.'}},
}local cs={{{'ıÁLIB*EH'},{'şPñRÍEÕ {a}sYÁ^Id&VSXWßQBPUMGĞ–XRMDO.'}},{{'Ğ§y^dÚL^Z'},{'òE {a}RiXÎ^ {n}ÊyGĞœNP rOC~p M.'}},
{{'Ğ Bë&ø'},{'Ğ ^ÁA ÿQÅá&TVY&øGĞ–=j=~B]ÁWÒÙCeHoÔS].'}},{{'À+IQMZhBHEê'},{'òE {b}:d~ Ñ„ICí~ŞÖó {n}De&G÷HEÉÁL ÖAŞNÚ.'}},
{{'Ğ¢@d&VÌz'},{'öåJ^ ÜÙAÍE {a},ÈwåJ:AÈRJJu ó.'}},{{'şCPeÛJğõ'},{'òE {b}sÖjÛ^QTjJø,ŞÛh^KÅSG÷e iáLjõh.'}},
{{'tíKRMZU'},{'÷ÍE[ {a}ËC×øGú=^@~AI,BõL {n}È+JÆBX.'}},{{'÷ÜKJ=B@'},{'Ğ“J {n}KÚGĞ–ULÍE[ {b}RU H&YCPï.'}},
{{'úU^Rz'},{'ÀNAÎ {n}QÚWYHÒBHJ^ÉNGĞ¢I@ *é*,Qøpäï.'}},{{'Àui XBE O'},{'òE {a}:R*&AÅäé=UA õGĞrŞoCP[FİOsûşî'}},
{{'Ğ£IJèÒ&ø'},{'òE {b}sÖËÏjEp íHLjGĞ˜ÿèÒ&øQ ÁBf.'}},{{'ıRáO X@'},{'Ğœ&UøÍE[ {a}p~ë*A *GÄÉhø {n}KõóÉÏLDQTSQ[U.'}},
{{'÷QBiB*E oz'},{'ş]B*+YÍE[ {b}éõBRÍADeõG÷yQÃpBHK@øF.'}},{{'ş  '},{'Ğ¨Á {n}ÉÛGÀEÑ„æQÑŠUAÁAOEWÌMBI ÏAdÙ.'}},
{{'÷ÑŠB^B'},{'Ğ–o&ÍE[ {a}BIhp {n}ÊyGöHEBİ[ÁKE.'}},{{'ò]ÿëXÎø'},{'ıXÎøİá^AE {n}KÚ,RMLÈSÈËÛJÉ&äMBAeE.'}},
{{'öAPÛëÏÁ'},{'öpBMZTsû÷TB*XW*QUwüGĞ¥ EÛ.'}},{{'Ğ¥X&U^dYÚ'},{'òE {b}sS^äJu SİÒ@FGÀEX {n}ëO.'},1955,2100},
{{'òEYshøCPf'},{'Ğ—ÁBOõÈB+FB^á&N],DVIFAwLwæFB.'}},{{'òEYsoVSN'},{'öi=wEí,AiÆKfGĞ•JÈéÁD HDKÅSWXouÔÏ.'}},
}local bk={cw,{},cv,cs}local aP={{{'ùÆ ÅÇÔÅÓ Ñ„SBÉYGÀ~*BI.'},{'tis2ÊW14BW$5'},120,14,{cash=5}},{{'ÀE~ ÒBMGú@Oh^ëyGãeÏ^I[.'},{'Ğ˜MFs3ÊW10B'},180,10,{cash=4,stress=-4},{'÷MBÜAy^~GĞ¥MC~M~LB@~Kf.'},{'÷ÙÈ^JWZHQÃJAuÍE.'}},
{{'Ğ£o&^CfLÿOWYÔMZFŞÉUÙGşE,BÊ.'},{'tFs2ÊW6B'},120,6,{craft={6,4},satiety=4}},{{'ú[ Áõ epÉÇ riG÷*ÅM,CPïà*.'},{'ãÅÓs2ÊW12B'},120,12,{satiety=25,trust=2}},
{{'Ğ›õo&Ç ÌLÿOKP]GĞ &dåBX.'},{'÷IFKP]s3ÊW8B'},180,8,{stress=-14,trust=3}},{{'Ğ [øDfÊXCPFB ó&øGtPAf.'},{'ÀPFs3ÊW8BW$4'},180,8,{cash=4,craft={15,3}}},
{{'ÀE[õÊÕ-]İAdzÚGt×DV=.'},{'ıÓp $2'},30,0,{cash=-2,health=4},{'öÙ MjÊB ]Á,ğB*X zß.'},{'ú=A[GÀE[øjêDO.'}},
{{'Ğ˜ÿCÁIA ÇGÀeÿB[h.'},{'÷IFs2ÊW3B'},120,3,{stress=-10,trust=2}},}local function bz(f)local ax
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
local g=bz(f)if g then g.trust=M((g.trust or 0)+K.trust,0,100);aE(g.name..d(':wPV')..(K.trust>0 and'+'or'')..K.trust)end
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
local bQ=b.EduLaw and b.EduLaw.findNearestSchools and b.EduLaw.findNearestSchools(1)or{}if bQ[1]then Z.record(bQ[1].cid,'edu',d('úÒjUPoO ($')..bQ[1].crs.fee..')',cj,true,b2)end
end
function n.buy()local f,j,a=m.S(b.hero),m.city(b.hero),b.person
if not f or not j or j.ghost then return false,d('Ğ—ÎuDO ÇM.')end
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
local a_=(y[4]or 0)>0 and au(y[4])or(y[5]or 0)>0 and bC(y[5])or'?'if U=='E'then return v(o.t)..' Â· '..a_,v(o.e)..d(' ÀEJhDe&s')..y[6]..'.',(y[4]or 0)>0 and y[4]or nil end
return d('Ğ–: ')..v(o.t)..' Â· '..a_,d('ãÊX^ÉNVPf:^ÁhAdJDeJG')..v(o.e),y[4]elseif U=='J'then
return au(y[3])..' Â· $'..y[5]..d('/'),y[4]..d('GöSAMs')..y[6]..d(',   ~')..y[7]..d(' .'),y[3]
elseif U=='D'then
return au(y[3])..d(' POÔÃ'),d('Ğ¦BHWX@VrZJ^ÊOPFGÄÔÃH [ ÏDVF.')elseif U=='M'then
local j=ac[y[3]]local c=y[4]return d('ĞœÑ: ')..(j and V.mayor(j)or'?'),au(y[3])..d(':w]&ÆéPT ')..M(ao(c/10),1,9)..d('  10. ')..(c>=60 and d('÷NÓ SdO ÅT.')or c>=45 and d('ãËÃIAifB.')or d('òEVWHdEoË.'))
elseif U=='H'then
local a=b.person
if y[3]==1 then
return d('Ğ§HÍ]QÉÑr'),a.name..', '..au(y[4])..d(':RPM ')..y[5]..d('  100. ')..(y[5]>=55 and d('Ğ [øQHET @J.')or d('Ğ [øCá*OCuÜDe]&Æ.'))
end
return d('Ğ§X,QëHEÍ]'),a.name..d('AÁÊÿ^jØG')..au(y[4])..d('sí[õ,ÈRÁ JàHÊXAÉÑÒ.')
end
return'?',''end
local bj={{'town',{'ã iH]dzÛ~ iOGùHÈQPÛh.'},{cash=1}},{'town',{'t@h MÜWXQØ~u Î-H^jJø.'},{cash=-2}},
{'town',{'÷eMËÚ~ *rÙCEY:L~ JU.'},{satiety=14,stress=-3}},{'town',{'öõğAK]rËJëGĞ£EjAQ=YïVJø.'},{energy=-8}},
{'town',{'÷*+^ ~VyÔM@WMC~@ õSGùVÖÌXujÖÓ.'},{stress=-8}},{'town',{'À+ñJpKÅSSLèrYQñJGĞ‘XÈXYLéT.'},{stress=-5}},
{'town',{'öQPeQÅíJDpÊHGöuKfé@hİO.'},{stress=7}},{'town',{'tPÛ~uÔÃ*^Êy:CPfNÊ MÑ„.'},{cash=3,energy=-7}},
{'town',{'Ğ‘EäCÁŞ]wKPLjÁWHËUp[U.'},{stress=-6}},{'town',{'ã ÒREÃ@JB,RH ÿÁBGıÓpJ.'},{satiety=8}},
{'town',{'Ğ£JÆÉMBI BõCæõGÀ+XuKF iO.'},{cash=-1,stress=-10}},{'town',{'ùæëOGtETNKÚUÈËPo.'},{health=-4,satiety=-12}},
{'town',{'Ğ“[MQÿ~wELKfGşfA~BI.'},{cash=-1,stress=-3}},{'city',{'ö HË*ÿJdÜUGĞ¥EWHRH.'},{cash=-4,stress=6}},
{'city',{'ÄJuACPML^JèEÏÆBB Ñ„*T.'},{stress=-9,energy=-4}},{'city',{'ô[@JŞÆğP =~LBGĞ–= *B.'},{satiety=10}},
{'small',{'òE {c}sYE@pñ~wEGşêUAØXwAßI.'},{stress=-4}},{'small',{'t@JëF MHÙGÄ~×J MHY.'},{energy=-9,rations=1}},
{'small',{'Ğ—Á^èÒçBH&YWHpJ zAr.'},{stress=-9,energy=-5}},{'job',{'{w}:     . Ğ£   .'},{stress=-8}},
{'job',{'{w}: - ÑŠ      ûü.'},{satiety=-10,stress=3}},{'job',{'{w}:  ,    .'},{satiety=9,energy=-3}},
{'job',{'{w}:     ÿ .'},{cash=-2}},{'job',{'{w}:      . Ğ£    .'},{stress=-7}},
{'street',{'ùTBHECNRrFhL^JÊõ.'},{health=2,energy=10}},{'street',{'ÀEÖó iáQØ ÕBÁHB zÃ.'},{rations=1}},
{'street',{'tjEŞÁ JfG÷AÿÈQØXu.'},{health=-4,stress=5}},{'home',{'tRXø^~u êNMB iOçLÊ-H Ã.'},{cash=4}},
{'home',{'ÀEÌ~èÒGıX HTA MNõõ,LàHjM@X.'},{cash=-2,stress=-2}},{'home',{'ÀPØTMsE@F ÌPjQ=G÷oh Ï.'},{energy=9}},
{'friend',{'{f}   . À  .'},{stress=-9,trust=3}},{'friend',{'{f}    - . ı   .'},{stress=5,trust=-3}},
{'friend',{'{f}   : ûş ü.'},{satiety=8,trust=2}},{'friend ill',{'{f} Á       .'},{meds=1}},
{'firm',{'ÀPïRÙÌ&pjE ÙDVLjÁ,^N@.'},{cash=3,stress=-4}},{'firm',{'ıH-H^^ËæVÿÁQÛdG÷B&TLUh.'},{stress=4}},
{'mayor',{'ÀEoJpñJèÒ&øBÔOGúéÁŞHRÕE@Fh.'},{energy=-5,stress=2}},{'poor',{'Ğ‘XURir^CHëÏÁLpPÛAßIU z.'},{satiety=15}},
{'rich',{'úÑŠhK&U ENfUGúfK&ULQfAwí.'},{cash=-6,stress=3}},{'rich',{'tTj=A JøLİÒKPCPïGÀ+=ÉX.'},{stress=-5}},
{'winter old',{'ĞœE^+@^BÌVø zGĞ–YdX HÓ.'},{stress=-5}},{'winter town',{'tY&ÛJu^jGÀEÖóQøUJ^ALKh×.'},{health=-3}},
{'spring town',{'Ğ›ÁRÁ,AuÍEBH^dPL iá.'},{stress=-8}},{'summer',{'ıJuw ÌTGúÎjÚ~ëZ,RHAPÛ~.'},{stress=-10,energy=-4}},
{'autumn',{'ãIJ +ÃGöBÑŠeÆ,ŞPT.'},{satiety=12}},{'road',{'täKJ zL iáGĞ›BæeUpÍ.'},{satiety=12,stress=-4}},
{'road',{'÷ÁJğwèEGş&VJR-×T.'},{health=-2,energy=-6}},{'road',{'Ğ£wEBHKBËrZÆçL=çGşJB]Á.'},{stress=-6}},
{'prison',{'÷eR MPËzL z ÜGÀEIJ Ñ„PÉ.'},{stress=-6}},{'prison',{'ãŞAÈŞOBiÁGĞ•SQ[JwİÃ.'},{stress=-4}},
{'prison',{'ö MÏ^~uCSøGö~Î&øLMJAdXY.'},{satiety=-5,stress=-2}},{'prison',{'úõäJAGĞœJuwÁ,RQPeWQ=.'},{health=-2}},
{'prison',{'÷e I *WH R[+JjSR[&Ï.'},{energy=-8}},{'prison',{'ãBf^JupÅÇCrÚS ó&øGúBhBBÁ*^BEY].'},{stress=4}},
{'prison',{'t@CPæJBLLUhGĞ¢YS ÎuÈRñ.'},{stress=-5}},{'prison',{'öEpOA øLİIÃ*Rf.'},{stress=-7}},
{'modern home',{'öwİõäJÍõAGĞ§UÔÃ*BPET.'},{stress=4}},{'modern home',{'Ğ›Ñ„pNÉ rFLÊOÁGt=YçJuACÌE.'},{stress=-2,energy=-4}},
{'modern home',{'Ğ¥X&UAõğ ÎÊH-HRÖê^ .'},{energy=-5}},{'modern home',{'÷eBP ÙJCUTGĞ“^áJuAB.'},{stress=6}},
{'modern home winter',{'Ğ‘*r rJ *WHQTKPJİÒA iE.'},{stress=-4}},{'modern town',{'ĞHjÁL-ğG÷eõÿéÁCNL Á.'},{stress=-2}},
{'modern city',{'ö ÇTR@~uCÁMGıÚø Ñ„&ÜpwäUA.'},{stress=-9}},{'modern city',{'÷HÑ„Éí ÁAuKfGöoJAPïVÕE@Ju.'},{stress=-3}},
{'tv home',{'öuRÑŠåBirÉjQTS ÌzIGı+áJKÅT.'},{stress=-8,energy=-3}},{'tv home',{'ĞœNPÊU ÌzLpPh^K@ Ñ„&Ü.'},{cash=-2,stress=-6}},
{'net town',{'ıõPAëHVZGtyAVIS@+@J.'},{stress=-5}},{'net home',{'À+XCuiİéøBŞuÃQCP]ÎGúáFÈB*J.'},{stress=-3}},
{'old home',{'ÀKç~,RMÈŞ=JÍL Å.'},{stress=3}},{'old town',{'Ğ› iXUMBÜ =~AVrGĞœXUB.'},{stress=-5}},
{'prison',{'À+XCuidåRsûşPóuî'},{stress=-9}},{'prison',{'ÄBÌTAõğCJGúI=R@~.'},{energy=-4,stress=-4}},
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
b.header(ce(),d('ìÖoÔAÉhø'))b.tabCount=nil
b.bold(16,166,aU(p),448,26)local h=210
if f then
h=b.wrap(d('ãCP]RXs')..'Â«'..a3(b0(p)[1])..'Â».',h,444,26)+10
h=b.wrap(d('öÛ+ğ]NÉIWIÃ*AQÅ,RJ×MLAhMAhä=GúÑŠzUAUReÚRXLT[éToKf.'),h,444,26)+16
b.btn(8,h,464,66,d('ıÓğPp $1'),function()local F,k=n.buy();b.err=not F and k or nil;b.filter=1
end)h=h+80
else h=b.wrap(d('öVSE[ íOÈŞ[õ.'),h,444,26)+10 end
if#n.issues>0 then
b.btn(8,h,464,58,d('ÀPä*FŞğP'),function()n.view=n.issues[#n.issues].n;b.filter=1 end)end
b.bottom(bZ)return
end
b.header(ce(),aU(J.n))b.tabs({d('Ğœ'),d('Ğ '),d('tJ×M'),d('ö')})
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
if J.done then b.text(16,h,d('ìjêİJÛJu.'),448,18)elseif J.n~=p or not f then b.text(16,h,d('úÑŠzUVØrX.'),448,18)
else
b.btn(8,h,464,58,v(_[2]),function()local a=b.person
if a.energy<_[4]+5 then b.err=d('ùV@*OB.');return end
if(_[5].cash or 0)<0 and a.cash<-_[5].cash then b.err=d('ùV@*OKf.');return end
x.tx(function()
if not b.Week.spend(_[3])then return false end
a.energy=a.energy-_[4];J.done=true
local ca=not _[7]or aA(100)<=60
local K=ca and _[5]or{cash=(_[5].cash or 0)<0 and _[5].cash or nil}local c=(_[6]and v(ca and _[6]or _[7])or d('÷.'))..bn(a,K,f)
b.log(d('úÑŠ'),v(_[1])..' '..c)b.err=c
end)end)end
elseif b.filter==2 and h<230 then b.wrap(d('÷yDHÈLÿO õÎ.'),h,444,26)end
local S
for z,q in ipairs(n.issues)do if q==J then S=z end end
if S>1 then b.btn(8,704,228,46,'â€¹ '..aU(n.issues[S-1].n),function()n.view=n.issues[S-1].n end)end
if S<#n.issues then b.btn(244,704,228,46,aU(n.issues[S+1].n)..' â€º',function()n.view=n.issues[S+1].n end)elseif J.n<p and f then b.btn(244,704,228,46,d('÷óğP â€º'),function()n.view=p end)end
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
