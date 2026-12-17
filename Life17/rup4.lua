return{[1]=function(H,b,a)
return function(aC,cm,fp)local f=a.person
local ae,ek,gt=a.EduLaw.finance(aC)
if aC<3000 or not ae or f.cash<ae then
a.err=b('¯  ')..a.dollars(aC-f.cash)..'.'..(aC>=3000 and(ae and b(' ı›+MRﬂÿ ')..a.dollars(ae)..b('.')or' '..ek)or'');return
end
a.confirm(b('˛÷›+M?'),cm..'. '..b('˜ ')..a.money(ae)..b('F◊@D ')..a.money(ek)..b('r 8%P‹~FQ¡ ')..a.dollars(gt)..b('PR+SˆG¿”CN¡*HHÕ◊*HÍD@S.'),function()
H.tx(function()local Q,F=a.EduLaw.buyOnCredit(aC,fp)if Q then a.filter=1;a.navFilter=true;a.screen='business'else a.err=F;return false end
return true
end)end,b('ı'))end
end,
[2]=function(Y,b,a)
return function()local j=Y.firms[Y.selIdx]
if not j then a.screen='business';return end
a.header(b('–£ˆˇ'),j.name)local c=a.wrap(b('˜j sÀNW¡rÙpEOq+¡@SFKÌdRNP‹eÛ'),74,444,24)+8
local f6={'—Å—ã—Ä—å—ë –Ω–∞ 8% –¥–æ—Ä–æ–∂–µ, –¥–æ 2 —Ü–µ—Ö–æ–≤','—Å—ã—Ä—å—ë –Ω–∞ 4% –¥–µ—à–µ–≤–ª–µ, –¥–æ 3 —Ü–µ—Ö–æ–≤ –∏–ª–∏ 9 –æ—Ç–¥–µ–ª–æ–≤, –∞–≤–∞—Ä–∏–π –≤–¥–≤–æ–µ –º–µ–Ω—å—à–µ','—Å—ã—Ä—å—ë –Ω–∞ 15% –¥–µ—à–µ–≤–ª–µ, –ø—Ä–æ–¥–∞–∂–∏ +22%, –∞–≤–∞—Ä–∏–π –≤—á–µ—Ç–≤–µ—Ä–æ –º–µ–Ω—å—à–µ'}local f5={'raw +8% dearer, up to 2 shops','raw -4%, up to 3 shops, half the accidents','raw -15%, sales +22%, a quarter of the accidents'}
for z,l in ipairs(Y.listManagerCandidates(j.cid,j))do
local ce=j.hasManager and j.mgrTier==l.tier
a.card(8,c,464,112)a.bold(16,c+8,l.name,320,20)a.text(16,c+36,l.role..' ¬∑ $'..l.salary..b('/'),320,17)a.wrap((a.ru and f6 or f5)[z],c+62,444,20,2)
if ce then a.text(340,c+16,b(''),120,18,true)else a.btn(340,c+8,124,46,b('¯'),function()Y.hireManager(j,l);a.screen='business'end)end
c=c+120
end
if j.hasManager then
a.btn(8,c+4,464,58,b('–£Y÷Oˆˇœ'),function()Y.hireManager(j,nil);a.screen='business'end)
end
a.bottom(a.go('business'))end
end,
[3]=function(H,Y,b,a,G,U,eJ)
return function()local j=Y.firms[Y.selIdx];local f=a.person
if not j or not f then a.screen='business';return end
a.header(b('˛ '),j.name)a.bold(16,74,b('ı  ')..a.dollars(j.cash)..b('     ')..a.dollars(f.cash),448,22)
a.text(16,112,b('ıÊ÷@S'),448,18)a.text(16,206,b('–ó '),448,18)local aL=Y.size(j)>=40 and 100 or Y.size(j)>=10 and 20 or 1
for z,g in ipairs({50*aL,250*aL,1000*aL})do
local d=8+(z-1)*158
a.btn(d,136,148,56,'+'..a.Purse.short(g),eJ(function()return Y.transferCash(j,g)end))
a.btn(d,230,148,56,'-'..a.Purse.short(g),eJ(function()return Y.transferCash(j,-g)end))end
local dK=G(0,(j.cash or 0)-(j.reserve or Y.start(j.fmt)))a.btn(8,296,464,58,b('ÏOI¡WÒ sdB¬∑ ')..a.dollars(dK),function()
if dK>0 then Y.transferCash(j,-dK)else a.err=b('˜Ò sdB&œEN.')end
end)a.btn(8,362,228,58,b('–ó: ')..a.Purse.short(j.reserve or Y.start(j.fmt))..'  ‚Ä∫',function()local q=j.reserve or Y.start(j.fmt)
local r=Y.start(j.fmt)H.tx(function()j.reserve=q<r and r or q<r*2 and r*2 or q<r*4 and r*4 or q<r*8 and r*8 or U(r/2)end)end)a.btn(244,362,228,58,b('€~ TˆR+Sˆf')..(j.autoDiv and b('')or b('')),function()H.tx(function()j.autoDiv=not j.autoDiv end)
end)if j.cond>0 and not j.conserved then
a.btn(8,440,464,58,b('–óje÷SE(’ O~VqzŸ)'),function()Y.setConserved(j,true)end)end
local ei=Y.liquidationValue(j)a.btn(8,506,464,62,b('¿H»SE¬∑ ')..a.dollars(ei),function()
a.confirm(b('¿H»S?'),j.name..'. '..b('€rMC')..a.dollars(ei)..b('P√C TGıL‘IS.'),function()Y.closeAndSellFirm(Y.selIdx);a.screen='business'
end,b('¿'))end)a.bottom(a.go('business'))end
end,
[4]=function(H,b,C,a,J)
return function(h,cT,f0,fW)local f=a.person
if not f or cT<=0 or f.cash<cT then return false,b('¯CQNWy~Œ@Uœ')end
if(a.elapsed or 0)<(C.selfBanUntil or 0)then
return false,b('˝DN@yHÁŒhsNÎD')end
if C.bookie and C.bookie.cid==h then
return false,b('ı‡S˘RCDMPWÿhui')
end
return H.tx(function()f.cash=f.cash-cT
for e=#C.bets,1,-1 do if C.bets[e].status~='open'then table.remove(C.bets,e)end end
C.betSeq=(C.betSeq or 0)+1
local ap=C.betSeq
local n={id=ap,cid=h,stake=cT,odds10=f0 or 24,matchDay=fW or((a.elapsed or 0)+(6-J(5,a.weekday()))),
status='open',}C.bets[#C.bets+1]=n
return true,n
end)end
end,
[5]=function(H,b,C,a,U)
return function(n,fH)local f=a.person
if not n or n.status~='open'or not f then return false end
return H.tx(function()local cP=fH
if not cP then
local q=a.rollHero(100)
cP=q<=6 and'cancel'or q<=42 and'win'or'loss'end
if cP=='cancel'then
f.cash=f.cash+n.stake
n.status='cancelled'C.lastBetMsg=b('–ú ¡ -  ‚Äî  $'..n.stake..' ˇ¡.')elseif cP=='win'then
local cN=U(n.stake*n.odds10/10.0)f.cash=f.cash+cN
C.betNet4w=(C.betNet4w or 0)+(cN-n.stake)n.status='won'C.lastBetMsg=b('¿˙–ë–ï˝–ê 2:1! ı +$'..cN..' ( +$'..(cN-n.stake)..')!')
else
C.betNet4w=(C.betNet4w or 0)-n.stake
n.status='lost'C.lastBetMsg=b('¿–†˙–ò–ì–†–´–® 0:2! ˜ -$'..n.stake..'  .')end
return true,n.status
end)end
end,
[6]=function(H,b,C,a)
return function(h,cl,fr)
local f=a.person
local aZ=fr or 60
if a.Biz and a.Biz.openNew then
local Q,j=a.Biz.openNew(h,6,aZ,cl and b('–ë ')or b('¿~KŒhXJQi'),cl)if not Q then return false,j end
C.bookie={cid=h,licensed=cl and true or false,cash=aZ,reserved=0,firmId=j.id}
return true
end
local df=(cl and 60 or 15)+aZ
if not f or f.cash<df then return false,b('¯ ')..a.dollars(df)end
return H.tx(function()f.cash=f.cash-df
C.bookie={cid=h,licensed=cl and true or false,cash=aZ,reserved=0}return true
end)end
end,
[7]=function(H,b,C,a)
return function(cQ,f3,h,b5,gu,et)local f=a.person
if not f or b5<=0 then return false end
local ce=0
for L,l in ipairs(C.contracts)do
if l.status=='active'then
ce=ce+1
if cQ=='borrower'and l.role=='borrower'then return false,b('˜=JBÒMC&hDŒ@Y.')end
end
end
if ce>=3 then return false,b('¯CÁC¡@⁄VeWO.')end
if cQ=='lender'and f.cash<b5 then return false,b('¯CQN@Uœ@PÍAs')end
return H.tx(function()
if cQ=='lender'then f.cash=f.cash-b5 else f.cash=f.cash+b5 end
local ap=C.nextCid;C.nextCid=C.nextCid+1
local l={id=ap,role=cQ,party=f3,cid=h,principal=b5,interestAcc=0,wkFee=gu,dueDay=(a.elapsed or 0)+7,
partyCash=et~=nil and et or b5,status='active',}C.contracts[#C.contracts+1]=l
return true,l
end)end
end,
[8]=function(H,b,a,G,J)
return function(l,a3)local f=a.person
if not l or l.status~='active'or a3<=0 then return false end
if l.role=='lender'then
a3=J(a3,l.partyCash or a3)if a3<=0 then return false,b('–£@Y&ÌN@Uœ')end
elseif f.cash<a3 then
return false,b('¯CQN@Uœ')end
return H.tx(function()l.late=0
if l.role=='lender'then
l.partyCash=G(0,(l.partyCash or 0)-a3)f.cash=f.cash+a3
else
f.cash=f.cash-a3
end
local ef=J(l.interestAcc or 0,a3)
l.interestAcc=(l.interestAcc or 0)-ef
local f9=a3-ef
l.principal=G(0,l.principal-f9)if l.principal==0 and l.interestAcc==0 then l.status='closed'end
return true,l.principal
end)end
end,
[9]=function(H,aF,b,C,a,u,D,J)
return function(l,cB)local f=a.person;if not l or l.status~='active'then return false end
return H.tx(function()if cB=='forgive'then
l.principal=0;l.interestAcc=0;l.status='closed'aF.addContact(l.party,b(''),l.cid,12)elseif cB=='negotiate'then
l.dueDay=(a.elapsed or 0)+7
local cp=J(l.partyCash or 0,D((l.principal+l.interestAcc)*0.35))
if cp>0 then C.applyContractPayment(l,cp)end
elseif cB=='court'then
if f.cash<10 then a.err=b('˜  $10.')end
if f.cash>=10 then
f.cash=f.cash-10
local ci=J(l.partyCash or 0,l.principal+l.interestAcc)if ci>0 then C.applyContractPayment(l,ci)end
end
elseif cB=='intimidate'then
local ci=J(l.partyCash or 0,l.principal+l.interestAcc)if ci>0 then C.applyContractPayment(l,ci)end
aF.addContact(l.party,b(''),l.cid,-35)local p=u.Cities()[l.cid]local fj=(a.EduLaw and a.EduLaw.arrestChance(p,15))or 35
if a.rollHero(100)<=fj and a.EduLaw then
a.EduLaw.openCase(l.cid,b('€⁄QSDÿ'),45,14,3)end
end
return true
end)end
end,
[10]=function(H,b,C,a,u,D)
return function(gr,go)local h=C.orgCid>0 and C.orgCid or u.S(a.hero)or 1
local p=u.Cities()[h]local dc=go or#C.orgCitiesInCountry(p and p.country or 1)return H.tx(function()
if C.rank==1 and C.endorsements>=2 then
C.rank=2;C.orgTreasury=120;return true
elseif C.rank==2 then
C.rank=3;C.orgTreasury=C.orgTreasury+250;return true
elseif C.rank==3 then
if dc<2 then return false,b('ı DO…~∆i&s˘ ‚ÄîPhO –ì‡BeÍ')end
local gq=gr or dc
if gq*2>dc then
C.rank=4;C.orgTreasury=C.orgTreasury+600;C.lastVoteWeek=D((a.elapsed or 0)/7)return true
end
return false,b('¯NÕÁoDBY”V‹eV DOŒ')
end
return false
end)end
end,
[11]=function(H,a5,b,C,a,u,am,D,G,ax)
return function(a9,de)local F=C.mission;local f=a.person
if not F or F.stage=='done'or not f then return false end
if a9=='ask_kill'then
return H.tx(function()F.stage='confirm_kill';return true end)
elseif a9=='cancel_kill'then
return H.tx(function()F.stage='conflict';return true end)end
return H.tx(function()local p=u.Cities()[F.cid]local q=de or a.rollHero(100)local dR=de and 0 or a5.craftLevel(f,24)if a9=='abort'then
F.stage='done';F.outcome='aborted'if C.rank>0 then C.endorsements=G(0,C.endorsements-1)end
elseif a9=='negotiate'then
if q<=60 then
f.cash=f.cash+D(F.reward*0.5)F.stage='done';F.outcome='negotiated'else
F.outcome='talks_failed'return true,F.outcome
end
elseif a9=='nonlethal'then
if q<=15-D(dR/8)then
f.health=0;f.alive=false;f.deathCause='violence'F.stage='done';F.outcome='hero_died'if a.EduLaw then a.EduLaw.checkDeathBio()end
return true,F.outcome
else
f.cash=f.cash+F.reward
f.health=G(5,f.health-12)
C.endorsements=(C.endorsements or 0)+1
F.stage='done';F.outcome='completed_nonlethal'end
elseif a9=='confirm_kill'and F.stage=='confirm_kill'then
if q<=18-D(dR/8)then
f.health=0;f.alive=false;f.deathCause='violence'F.stage='done';F.outcome='hero_died'
if a.EduLaw then a.EduLaw.checkDeathBio()end
return true,F.outcome
else
C.removeDeadNpc(F.targetNpc)f.cash=f.cash+F.reward
f.stress=am((f.stress or 0)+25,0,100)C.endorsements=(C.endorsements or 0)+1
F.stage='done';F.outcome='target_killed'
end
else
return false
end
if F.stage=='done'and a9~='abort'and f.alive then
local fk=(a.EduLaw and a.EduLaw.arrestChance(p,a9=='confirm_kill'and 32 or 16))or 30
local fi=de or ax(F.id*37,(a.elapsed or 0)+707,100)if fi<=G(6,fk-D(dR/5))and a.EduLaw then
a.EduLaw.openCase(F.cid,a9=='confirm_kill'and b('–¢C√U')or b('¯¡'),120,a9=='confirm_kill'and 60 or 21,3)F.outcome=F.outcome..'+arrested'end
end
return true,F.outcome
end)end
end,
[12]=function(H,aF,b,C,a,u,G,J)
return function()local f=a.person;local h=u.S(a.hero);local p=u.city(a.hero)if h and p and p.ghost then h=nil end
a.header(b('˛qKK'))a.tabs({b('˜'),b('–ó'),b('–ì')})
if a.filter==1 then
local b_=a.EduLaw and a.EduLaw.countryLaw(u.C(a.hero))local c6=(a.elapsed or 0)<C.selfBanUntil
a.text(16,210,b('–ò⁄r+&R+Sf')..a.dollars(C.betNet4w)..(c6 and(b(' ¬∑  ˇ¡ ')..(C.selfBanUntil-a.elapsed)..b(' .'))or''),448,18)
local c=240
if C.lastBetMsg then c=a.wrap(C.lastBetMsg,c,444,24,2)+8 end
if h then
if not c6 then
for L,bo in ipairs({5,20})do
a.btn(bo==5 and 8 or 244,c,228,60,b('˜ $')..bo,function()if not a.Week.spend(30)then return end
local Q,n=C.placeBet(h,bo,24)
if not Q then a.err=n else C.settleBet(n)end
end)end
a.text(16,c+66,b('¿y+BQM 2,4› ~^F◊*zLﬂ36  100.'),448,16)c=c+94
end
a.btn(8,c,464,58,b('ıL BThui„ $7F3ÙF9WZ'),function()
if C.lastEveningDay==a.elapsed then a.err=b('¯Bœ~WUB›uiCXOX=.');return end
if f.energy<15 then a.err=b('¯ﬂXÕ 15Õ~HD.');return end
if a.Week.spend(180)then
C.lastEveningDay=a.elapsed
f.cash=f.cash+7;f.energy=f.energy-9
C.lastBetMsg=b('ı  : +$7.')end
end)c=c+66
local fo=C.bookie
if not fo then
a.btn(8,c,464,58,b('˙ÂIÿˆ›ui„ $220'),function()
if not b_ or b_.betRule~=0 then a.Ward.choose(6);return end
a.confirm(b('˙ÂILÀˆ›ui?'),b_ and b_.betRule==0 and b('ı —çhDO…DAOUfuiBN œJ].')or b('ı —çhDO…—çwsu]fTˆR+SˆPÊ∆y‡ .'),function()
local Q,F=C.openBookie(h,b_ and b_.betRule==0,60)if Q then a.open('business',1)else a.err=F end
end,b('˙'))end)else
a.btn(8,c,464,58,b('–£O«Iÿhue'),function()a.open('business',1)end)end
if not c6 then
a.btn(8,c+66,464,54,b('ÏN÷CDA∆28@'),function()H.tx(function()C.selfBanUntil=(a.elapsed or 0)+28 end)end)end
end
elseif a.filter==2 then
local M={}for L,l in ipairs(C.contracts)do if l.status=='active'then M[#M+1]=l end end
local c=208
if#M==0 then c=a.wrap(b('˝Dˆˇ OpÈRNG–ßDŒhs¡RCNWOÿFﬂA‰ˇ»YRw…D◊N.'),c+4,444,24)+8 end
for L,l in ipairs(M)do
a.card(8,c,464,102)a.bold(16,c+6,l.party..' ¬∑ '..(l.role=='lender'and b('YUPj $')or b('ƒ@YŒ $'))..(l.principal+l.interestAcc),444,19)a.text(16,c+30,b(' ˆ +$')..l.wkFee..(l.role=='borrower'and(b('„WHÙL’ ')..G(0,l.dueDay-(a.elapsed or 0))..b(' .'))or''),444,16)
if l.role=='lender'then
a.btn(14,c+52,110,44,b('˝.'),function()C.resolveOverdue(l,'negotiate')end)a.btn(128,c+52,110,44,b('˜ $10'),function()C.resolveOverdue(l,'court')end)a.btn(242,c+52,110,44,b('¿'),function()C.resolveOverdue(l,'forgive')end)
a.btn(356,c+52,110,44,b('–£'),function()C.resolveOverdue(l,'intimidate')end)else
local cI=l.principal+l.interestAcc
a.btn(14,c+52,224,44,b('ı $')..J(20,cI),function()local Q,F=C.applyContractPayment(l,J(20,cI));a.err=not Q and F or nil end)
a.btn(242,c+52,224,44,b('–ó: $')..cI,function()local Q,F=C.applyContractPayment(l,cI);a.err=not Q and F or nil end)end
c=c+110
end
if h and#M<3 then
a.btn(8,c,464,58,b('˝»Tˆ $60r $3PR+Sˆ'),function()
local Q,F=C.createPrivateLoan('lender',b('¿'),h,60,3,23);a.err=not Q and F or nil
end)a.btn(8,c+66,464,58,b('–ó◊«I$50r $4PR+Sˆ'),function()a.confirm(b('ı«IDŒhs¡?'),b('€rMC$50G˛ˆR+Sˆ@Y OD¡Î$4qp N[ÙNÒG–¢A‰HAK ‚Äî BUjAz‘ Ÿ].'),function()
local Q,F=C.createPrivateLoan('borrower',b('–ß '),h,50,4,200);a.err=not Q and F or nil
end,b('ı'))end)end
else
a.bold(16,210,C.rankTitle(),448,21)if C.rank>0 then a.text(16,238,b('¿iUPKUf')..C.endorsements..b('„ yˇ TB')..a.dollars(C.orgTreasury),448,17)end
local F=C.mission
if F and F.stage~='done'then
local c=a.wrap(b('¿: ')..F.targetNpc..b('. ¿ $')..F.reward..b('G–óÃIÊﬂK‘Ij^qKDIKW.'),270,444,24)
if F.stage=='confirm_kill'then
c=a.wrap(b('–≠wyOfSV p’N ‹eB=œÍ.'),c+8,444,24)a.btn(8,c+16,464,64,b('˙ÓQ[ XﬁD '),function()C.resolveMission('cancel_kill')end)
a.btn(8,c+90,464,64,b('¿~Ò÷Dÿ'),function()C.resolveMission('confirm_kill')end)else
local k={{b('˙ÓQ['),'abort'},{b('˝⁄ViM['),'negotiate'},{b('˜S»’›H'),'nonlethal'},{b('–£...'),'ask_kill'}}
for z,m in ipairs(k)do
a.btn(8,c+16+(z-1)*68,464,60,m[1],function()C.resolveMission(m[2])local du=C.mission
if du and m[2]~='ask_kill'and f.alive then
a.err=({aborted=b('€ XÓJp.'),negotiated=b('˝⁄ViZpFKVoBQP.'),talks_failed=b('–†ViRCƒSG–†CV.'),completed_nonlethal=b('˜S]G¿QBKU.')})[(du.outcome or''):gsub('%+arrested','')]or a.err
if(du.outcome or''):find('arrested',1,true)then a.err=b('ıd sLJ:R=UW.')end
end
end)end
end
elseif h then
local aI=7-((a.elapsed or 0)-C.lastMissionDay)a.btn(8,276,464,62,aI>0 and(b('¿iURNFsAL’ ')..aI..b(' .'))or b('ı«Id]CK≈UC¬∑ 4ÙF20WZ'),function()
if aI>0 then return end
if f.energy<25 then a.err=b('¯ﬂXÕ 25Õ~HD.');return end
if a.Week.spend(240)then f.energy=f.energy-20;C.startMission(h)end
end)if C.rank==0 then
a.btn(8,346,464,62,b('ıD÷‹eÀˆ‹≈'),function()
a.confirm(b('ıD÷‹≈?'),b('ıjR‘@»K≈UFB HDBDUA‚Äî@YˆG¿Y˘q”+A—çwjN«:@VLC=^W&M[.'),function()
C.joinOrganization(h)for L,l in ipairs(aF.contacts)do if l.cid==h then l.trust=G(0,(l.trust or 0)-8)end end
end,b('ı'))end)else
local Q,bV=C.canPromote()a.btn(8,346,464,62,b('¿H÷+ˆˇˆ DU'),function()
if not Q then a.err=bV;return end
local fB,fF=C.promoteRank();a.err=not fB and fF or nil
end)if not Q then a.text(16,416,bV,448,17)end
end
end
end
a.bottom(a.go(h and'place'or'deals'))end
end,
[13]=function(H,b,d1,K,a)
return function()a.header(b('˜'))a.text(16,66,b('˜ÙœE=¡[ —çB? €LMCDHÀ.'),448,18)local g,n=a.pager(662,#d1,7)for e=g,n do
local k=d1[e]local c=96+(e-g)*80
local bA=(a.originPick or 1)==e
a.card(8,c,464,74,function()a.originPick=e end)if bA then a.box(11,c+3,458,68);a.box(12,c+4,456,66)end
a.bold(20,c+10,(bA and'‚óè 'or'')..K(k.t),440,21)a.text(20,c+42,K(k.d),440,17)end
a.btn(8,722,148,66,b('¯'),a.back)
a.btn(164,722,308,66,b('¯ '),function()H.mods.ui_shell.startLife()end)end
end,
[14]=function(b,at,K,a,u,b2)
return function()local o,l=at.s,at.chapter()if not o or not o.pend or not l then at.pending=false;a.screen=u.S(a.hero)and'place'or'map';return end
a.header(K(at.def().t),b(' ')..o.ch..b('  ')..#at.def())local c=92
if o.ch==1 and a.Past then
local L,bV=a.Past.ruinText(o.home or o.cid)if bV then c=a.wrap(bV,c,444,28)+14 end
end
c=a.wrap(b2(l.x),c,444,30)+24
for e,k in ipairs(l.o)do
a.btn(8,c,464,68,K(k[1]),function()if at.choose(e)then a.screen=u.S(a.hero)and'place'or'map'end
end)c=c+78
end
if not(o.ch==1 and#l.o==1)and l.done then
a.btn(8,c+10,464,54,b('˙Ê÷Diˆ'),function()o.off=true;at.pending=false;a.screen=u.S(a.hero)and'place'or'map'end)
elseif o.ch==1 then
a.btn(8,c+10,464,54,b('–ñ÷’WˆN'),function()o.off=true;at.pending=false;o.pend=false;a.screen=u.S(a.hero)and'place'or'map'end)end
end
end,
[15]=function(b,at,K,a,u,ac,am,b2,D,J)
return function()local f=a.person
local o,l=at.s,at.chapter()
a.header(b('–òDiq˘S'),at.originTitle())local c=76
if o and l then
a.bold(16,c,K(at.def().t),448,22)c=a.wrap(b2(l.x),c+32,444,23,7)+6
if not o.pend then
a.line(14,c,466,c)c=a.wrap(b('˜: ')..at.aimText(),c+8,444,26)+8
end
if o.off then
a.btn(8,c,464,56,b('ıL‘[› Di'),function()o.off=false;if o.pend then at.pending=true;a.screen='story'end end)c=c+64
elseif not o.ended then
local c5=o.cid and not ac(o.cid)and l.aim and K(l.aim):find('{c}',1,true)
if c5 then
a.btn(8,c,228,56,b('¿Ó»∆T'),function()a.sel=u.cityHex(o.cid);a.center=a.sel;a.layerKey=nil;a.screen='map'end)end
a.btn(c5 and 244 or 8,c,c5 and 228 or 464,56,b('˙Ê÷Diˆ'),function()o.off=true end)
c=c+64
end
end
for L,eI in ipairs(at.traitLines(f))do
if c<520 then
a.bold(16,c+4,eI[1],448,19)c=a.wrap(eI[2],c+30,444,22)+6
end
end
if at.goal>0 then
local g,n=at.goalProgress()a.bold(16,c+8,b('–¶SI&f')..at.goalTitle()..(at.goalDone and b('„@·‘')or''),448,20)
a.box(16,c+40,330,18)a.ink(18,c+42,D(326*am(g/n,0,1)),14)a.text(354,c+38,a.num(D(g))..' / '..a.num(n),110,18)c=c+68
end
a.btn(8,J(620,c+6),464,56,at.goal>0 and b('˜U÷˘S')or b('€OI˘SI&'),a.go('goals'))
a.bottom(a.go('deals'))end
end,
[16]=function(ah,a,u,dA,U)
return function(r)local h=u.S(a.hero)or 1
local g={}local dY=a.Events
local bL=0
if dY then
for L,cH in ipairs(dY.list)do
if bL<2 then g[#g+1]={1,'E',cH.k,cH.cid or 0,cH.co or 0,cH.left};bL=bL+1 end
end
local cO=ah.plan
if cO and cO.day>(a.elapsed or 0)and bL<2 then g[#g+1]={1,'F',cO.k,cO.cid};bL=bL+1 end
end
dA(1,r,3-bL,g)local N=a.Politics
local aI=3
if N then
if N.mayorCid>0 then g[#g+1]={3,'H',1,N.mayorCid,U(N.approval[N.mayorCid]or 55)};aI=aI-1
elseif N.getFame(h)>=40 then g[#g+1]={3,'H',2,h,N.getFame(h)};aI=aI-1
else g[#g+1]={3,'M',h,U(N.approval[h]or(u.Cities()[h].support)or 56)};aI=aI-1 end
end
dA(3,r,aI,g)dA(4,r,2,g)return g
end
end,
[17]=function(ai,aF,b,a,u,J)
return function(g,h,d8)local eF=b('')local eg=a.Jobs and a.Jobs.findRegionalLeads(h,nil)or{}for z=1,J(5,#eg)do
local bw=eg[z]g[#g+1]={2,'J',bw.cid,bw.sample.title,bw.sample.weeklyPay,bw.count,bw.distKm}
aF.record(bw.cid,'jobs',bw.sample.title..' $'..bw.sample.weeklyPay..b('/'),eF,true,d8)end
local b4,I=u.xy(a.hero)local cg,c7
for ap,p in ipairs(u.Cities())do
if not p.ghost and ai.econState(p).id=='decline'then
local d,c=u.xy(p.cells[1]);local y=math.abs(d-b4)+math.abs(c-I)
if not c7 or y<c7 then cg,c7=ap,y end
end
end
if cg then g[#g+1]={2,'D',cg}end
local dP=a.EduLaw and a.EduLaw.findNearestSchools and a.EduLaw.findNearestSchools(1)or{}if dP[1]then aF.record(dP[1].cid,'edu',b('˙Âﬁ&ÒMN ($')..dP[1].crs.fee..')',eF,true,d8)end
end
end,
[18]=function(cx,H,eY,b,ah,a,u,fd,db,dd,dp,ax)
return function()local h,p,f=u.S(a.hero),u.city(a.hero),a.person
if not h or not p or p.ghost then return false,b('–óÃIN›”T.')end
local r=dd()if dp(r)then ah.view=r;return true end
if f.cash<1 then return false,b('¯ $1.')end
return H.tx(function()f.cash=f.cash-1
local aH={n=r,a=db(r),ad=(ax(7,3,#cx)+r)%#cx+1,c=h}fd(aH.a,h,a.elapsed or 0)ah.issues[#ah.issues+1]=aH
table.sort(ah.issues,function(d,c)return d.n<c.n end)while#ah.issues>eY do table.remove(ah.issues,1)end
ah.view=r
return true
end)end
end,
[19]=function(ai,b,e2,K,a,u,am,U)
return function(w)local b0=u.Cities()local function bz(ap)return b0[ap]and u.title(b0[ap])or'?'end
local function dr(ap)return u.title(u.Countries()[ap])end
local X=w[2]if X=='T'then
local aH=e2[w[1]][w[3]]if not aH then return'?',''end
local cU=b0[w[4]]local ae=cU and cU.country or 1
local dy=b0[w[5]]and b0[w[5]].country or ae
if dy==ae and#u.Countries()>1 then dy=ae%#u.Countries()+1 end
local gc={a=bz(w[4]),b=bz(w[5]),m=cU and ai.mayor(cU)or'?',n=tostring(w[6]),l=dr(ae),k=dr(dy)}
local function b2(R)return(K(R):gsub('{(%a)}',gc))end
return b2(aH[1]),b2(aH[2])elseif X=='E'or X=='F'then
local e=a.Events.KINDS[w[3]]if not e then return'?',''end
local eP=(w[4]or 0)>0 and bz(w[4])or(w[5]or 0)>0 and dr(w[5])or'?'if X=='E'then return K(e.t)..' ¬∑ '..eP,K(e.e)..b(' ¿HM[R+Sf')..w[6]..'.',(w[4]or 0)>0 and w[4]or nil end
return b('–ñ: ')..K(e.t)..' ¬∑ '..eP,b('¯ÙSVÎ√CÒU:R¡[PÕŸC+SG')..K(e.e),w[4]elseif X=='J'then
return bz(w[3])..' ¬∑ $'..w[5]..b('/'),w[4]..b('GıœE Tf')..w[6]..b(',   ~')..w[7]..b(' .'),w[3]
elseif X=='D'then
return bz(w[3])..b('“LN OX'),b('–¶BD«FJV◊C’Ú∆NÒG–óBOXhBC…Q.')elseif X=='M'then
local p=b0[w[3]]local o=w[4]return b('–ú—ç: ')..(p and ai.mayor(p)or'?'),bz(w[3])..b(':@VÁŒ*zLﬂ')..am(U(o/10),1,9)..b('  10. ')..(o>=60 and b('˜√÷œEN“≈].')or o>=45 and b('¯BƒOPÊUWK.')or b('–ìe…‘FwHMPV.'))
elseif X=='H'then
local f=a.person
if w[3]==1 then
return b('–ßwVi« E—ç'),f.name..', '..bz(w[4])..b('fKLÌ')..w[5]..b('  100. ')..(w[5]>=55 and b('–†+˘ ·eﬂJM.')or b('–†+˘*QN*pB+VÁŒ.'))
end
return b('–ßSVFEXe‹Vi«'),f.name..b('P¡ÙˇC∆DG')..bz(w[4])..b('fÍˆF…K¡ A—çXÙSVPË—çÂ.')
end
return'?',''end
end,
[20]=function(cx,H,b,ah,K,a,u,fg,d6,db,dd,aD,dp,cM,es)
return function()local h=u.S(a.hero)local r=dd()local aH=dp(ah.view or r)
local bt=a.go(h and'place'or'map')if not aH then
ah.view=nil
a.header(es(),b('€~M OPË[˘'))a.tabCount=nil
a.bold(16,166,cM(r),448,26)local c=210
if h then
c=a.wrap(b('¯BLÿhK”f')..'¬´'..d6(db(r)[1])..'¬ª.',c,444,26)+10
c=a.wrap(b('ı‘AV·AOFOXB È≈FKMÌA[TP[=G˙—äUC&r+hK” ]Bz]M@U.'),c,444,26)+16
a.btn(8,c,464,66,b('˛÷^L B$1'),function()local Q,F=ah.buy();a.err=not Q and F or nil;a.filter=1
end)c=c+80
else c=a.wrap(b('ı…eBNRC‰Íˆ.'),c,444,26)+10 end
if#ah.issues>0 then
a.btn(8,c,464,58,b('¿LM»‰R^L'),function()ah.view=ah.issues[#ah.issues].n;a.filter=1 end)end
a.bottom(bt)return
end
a.header(es(),cM(aH.n))a.tabs({b('–ú'),b('–†'),b('¿'),b('ı')})
local c=214
for L,w in ipairs(aH.a)do
if w[1]==a.filter then
local gp,fn,a2=d6(w)a.bold(16,c,gp,448,20)c=a.wrap(fn,c+28,a2 and a2~=h and 310 or 444,23,4)if a2 and a2~=h and u.Cities()[a2]then
a.btn(340,c-48,132,46,b('–ú'),function()a.sel=u.Cities()[a2].cells[1];a.screen='trip'end)
end
c=c+8;a.line(14,c,466,c);c=c+10
end
end
if a.filter==4 then
local aK=cx[aH.ad]a.bold(16,c,b('˙—ä'),448,18)c=a.wrap(K(aK[1]),c+26,444,23)+6
if aH.done then a.text(16,c,b('€ﬁCXŸÔp.'),448,18)elseif aH.n~=r or not h then a.text(16,c,b('˙—äUCDS.'),448,18)
else
a.btn(8,c,464,58,K(aK[2]),function()local f=a.person
if f.energy<aK[4]+5 then a.err=b('¯CQNWZ.');return end
if(aK[5].cash or 0)<0 and f.cash<-aK[5].cash then a.err=b('¯CQN@Uœ.');return end
H.tx(function()
if not a.Week.spend(aK[3])then return false end
f.energy=f.energy-aK[4];aH.done=true
local em=not aK[7]or aD(100)<=60
local aN=em and aK[5]or{cash=(aK[5].cash or 0)<0 and aK[5].cash or nil}local o=(aK[6]and K(em and aK[6]or aK[7])or b('˜.'))..fg(f,aN,h)
a.log(b('˙—ä'),K(aK[1])..' '..o)a.err=o
end)end)end
elseif a.filter==2 and c<230 then a.wrap(b('˜dRw…ˇN ˆ.'),c,444,26)end
local ac
for z,d in ipairs(ah.issues)do if d==aH then ac=z end end
if ac>1 then a.btn(8,704,228,46,'‚Äπ '..cM(ah.issues[ac-1].n),function()ah.view=ah.issues[ac-1].n end)end
if ac<#ah.issues then a.btn(244,704,228,46,cM(ah.issues[ac+1].n)..' ‚Ä∫',function()ah.view=ah.issues[ac+1].n end)elseif aH.n<r and h then a.btn(244,704,228,46,b('˜  ‚Ä∫'),function()ah.view=r end)end
a.bottom(bt)
end
end,
[21]=function(a5,cz,a,u,fq,fG)
return function(h,cD)local f,p=a.person,u.Cities()[h or 0]local bo=a.Street and a.Street.get()or{cop={},heat={},rep=0}local fK=a.Street and a.Street.heat(h)or 0
local j=fG(h)return fq(cD,{{((p and p.d and p.d.safe or 5)-5)*4,{'KÈP‹e'}},
{fK/4,{' ˇ'}},{bo.cop[h or 0]and-18 or 0,{'DÈ ÀU'}},{j<0 and-j/6 or-j/10,j<0 and{'=W‡ '}or{'yOW‡ '}},{-a5.craftLevel(f,24)/8,{''}},{-(bo.jobs or 0)/4>-8 and-(bo.jobs or 0)/4 or-8,{''}},
{cz.has('trace')and-10 or 0,{'’W+V'}},{(a5.trait(f,'scar')and 5 or 0)+(a5.trait(f,'lame')and 4 or 0),{'zN=P]D'}},{k=4,w=-3},{k=6,w=-2},{k=3,w=-2},},2,90)end
end,
[22]=function(b,cz,a,fC,fE,D,J)
return function()local f=a.person;local bj,d,dx,a1=cz.level()a.header(b('–†'),cz.nick()..b('„ﬁHUI')..bj..b(' ¬∑  ')..d..b('  ')..dx)
a.box(16,72,448,14);a.ink(18,74,D(444*J(d,dx)/dx),10)a.wrap(b('˙@ˆ OXFSFÂqG–£HUIXÂ N ~ﬂUG˜y~Œf')..a1..'.',94,444,21,2)
a.tabs({b('–¢'),a1>0 and b('–£: ')..'+'..a1 or b('–£')})if a.filter==1 then fE(208)else fC(208)end
a.bottom(a.back)end
end,
[23]=function(H,aj,a5,b,a8,a,am,aD,_,gf)
return function(aP)local f=a.person
if not aj.canCourt(aP)then return false end
if f.cash<4 then a.err=b('¯BLPÿ¡Rﬂ$4.');return false end
if not a.Week.spend(120)then return false end
return H.tx(function()f.cash=f.cash-4
local Q=aD(100)<=20+aP.trust/2+(f.stats[5]or 5)*4-(a5.trait(f,'scar')and 8 or 0)if not Q then
a8.ext.tr(f,-4,{n=aP.name})a.Social.lastLine=gf({'{n}ﬁN[f˚–ú…PjAeG¿DIq·◊N[¸G˝≈B˘SFL“ÊÛ'},{n=aP.name})
f.mood=am((f.mood or 60)-6,0,100)return true
end
aj.p={n=aP.name,f=aP.fem,cid=aP.cid,by=a.year-aP.age,role=aP.role,craft=aP.craftId,love=35,st=1,seen=_()}a.log(b('˜'),aP.name..b(':*LÿCÍ&Û'))a8.push('love_first',{n=aP.name:match('^%S+')or aP.name,f=aP.fem,c=aP.cid})
a.screen='scene'return true
end)end
end,
[24]=function(aj,aF,b,a8,a,u,am)
return function()return{{{'–ì«IhŸ˘h¬∑ $40'},function(f,g)if f.cash<40 then a.err=b('¯ $40.');return false end
aj.p.st=3
for L,l in ipairs(aF.contacts)do if l.cid==u.S(a.hero)then l.trust=am((l.trust or 14)+6,0,100)end end
return a8.fx(f,{cash=-40,mood=25,stress=-20,fame=10,love=18},g)end,{'–ì&DﬁÔP“SF¡ˇBA¡ÌKZpF‘HRAhHu.'}},
{{'–†dpQ[Pÿ¡„ $5'},function(f,g)if f.cash<5 then a.err=b('¯ $5.');return false end
aj.p.st=3
return a8.fx(f,{cash=-5,mood=18,stress=-12,love=14},g)end,{'–ßoV&@ W‰ZF…L+ÚAƒG¿X^rJ y ≈.'}},
{{'–ïˇ¡rÊQ'},{love=-8},{'˚–•eF‚Äî‹ViM {n}G‚Äî –Ø {S|S} »AO¸.'}},}end
end,
[25]=function(H,aj,ak,b,a,u,am,D,cJ,fQ,G,_)
return function(f,m)local bb=u.S(a.hero)==m.cid
local bR={}local function bY(p,bO)bR[#bR+1]={p,bO}end
bY(b('ıLPÿ¡„ 2ÙF$3'),function()
if not bb then a.err=m.n..b(' ¡P‹eC')..u.title(u.Cities()[m.cid])..'.';return end
if m.day==_()then a.err=b('˜œ~PﬁC‰SALP√Û');return end
if f.cash<3 then a.err=b('¯ $3.');return end
if not a.Week.spend(120)then return end
H.tx(function()f.cash=f.cash-3;m.day,m.seen=_(),_();m.love=am(m.love+5,0,100);f.mood=am((f.mood or 60)+8,0,100);f.stress=G(0,(f.stress or 0)-10)end)a.err=b('–• . –ë +5.')
end)bY(bb and b('¿~H„ $8FOPR+Sˆ')or b('¿pErÍ^„ $8'),function()if(m.gift or-9)>_()-7 then a.err=b('¿~HﬁCÎ—çR+SÛ');return end
if f.cash<8 then a.err=b('¯ $8.');return end
H.tx(function()f.cash=f.cash-8;m.gift,m.seen=_(),_();m.love=am(m.love+8,0,100)end)a.err=b('–ë +8.')end)if m.st==1 then
bY(b('–ñ÷√'),function()
if not bb or not cJ()then a.err=b('¯ﬂZ¡P ~^‹eÛ');return end
if f.housing=='rent'and ak.lease and ak.lease.kind=='dorm'then a.err=b('ı yˇMAÿ¡RCKS«.');return end
if m.love<60 then a.err=b('–†]:R∆Ÿ·I60.');return end
H.tx(function()m.st=2;m.love=am(m.love+6,0,100);a.log(b('˜'),m.n..b('fLI¡P√Û'))end)end)
else
if not bb and cJ()then
bY(b('¿»L»ˆÍ'),function()if m.love<50 then a.err=b('¯∆Ÿ·I50.');return end
if f.cash<15 then a.err=b('¿L’ DM $15.');return end
H.tx(function()f.cash=f.cash-15;m.cid=u.S(a.hero);m.love=m.love-5;m.seen=_();a.log(b('˜'),b('˜t*LJB‹e ')..u.title(u.Cities()[m.cid])..'.')end)end)end
if(m.f and true or false)~=(f.sex==2)then
bY(aj.due and b('–ñ¡ ¡')or aj.want and b('–• ¡: ')or b('–•X ¡T:RN'),function()if aj.due then a.err=b('˙DJ”I+Sf')..G(1,D((aj.due-_())/7));return end
H.tx(function()aj.want=not aj.want end)end)end
end
bY(b('–†dDQ['),function()a.confirm(b('–†dDQ[?'),b('ıL‘I—çwNRSG˝NA·◊‘[WPj.'),function()H.tx(function()fQ(b('ODJp.'))end);a.screen='family'end,b('–†dDQ['))
end)return bR
end
end,
[26]=function(H,aj,b,e8,a8,K,a,u,c2,am,aD,D,fI,cJ,G,J,_,f2)
return function()local f=a.person
a.header(b('˜'),aj.gen>1 and b('KYUC')..aj.gen or nil)local c,m=72,aj.p
if m then
a.card(8,c,88,94);a.Face.who(11,c+5,0.8,{name=m.n,fem=m.f or false,age=c2(m),cid=m.cid},m.love>=70 and 1 or m.love<30 and 2 or nil)
a.bold(106,c+4,m.n..', '..c2(m),360,22)a.text(106,c+34,K(e8[m.st]),360,17)a.text(106,c+60,b('–ëŸ·I')..m.love,130,17);a.box(240,c+64,226,12);a.ink(242,c+66,D(222*am(m.love,0,100)/100),8)c=c+102
for L,q in ipairs(f2(f,m))do a.btn(8,c,464,48,q[1],q[2]);c=c+54 end
else
c=a.wrap(b('¿ÂrÌNG˛⁄BVLC·N 45F OViCÙSV^rM[ ˚¿»∆Í&¸.'),c,444,24)+8
end
a.line(14,c+2,466,c+2);c=c+10
local r=#aj.kids
local f4=G(1,D((570-c)/56))local g,n=a.pager(650,r,J(f4,5))for z=g,n do
local e=aj.kids[z]a.card(8,c,464,50,function()aj.sel=z;a.screen='kid'end)a.Face.draw(12,c+2,0.41,a.Face.kid(e),aj.kidAge(e))a.bold(62,c+13,e.n..', '..aj.kidAge(e),146,20)
a.text(210,c+15,e.away and b('¡ ')or b(''),130,16)a.box(346,c+18,90,12);a.ink(348,c+20,D(86*e.bond/100),8)a.bold(446,c+8,'‚Ä∫',22,28)c=c+56
end
local cK={}for L,e in ipairs(aj.kin)do cK[#cK+1]=e.n..' ('..c2(e)..')'end
if r==0 then c=a.wrap(#cK>0 and b('–†~MSf')..table.concat(cK,', ')..'.'or b('–†~MShCN.'),c,444,22)+4 end
local p=u.city(a.hero)if p and(p.class or 1)>=2 and r<5 and(cJ()and(f.housing=='own'or(m and m.st>=2)))then
a.btn(8,J(c,592),464,50,b('ı«I¡Ì*zˆ'),function()if aj.adoptDay and _()-aj.adoptDay<30 then a.err=b('ı*zˆ V‘RCˇCOBË[˘.');return end
local j=aD(2)==1
H.tx(function()aj.adoptDay=_();a8.push('adopt',{n=fI(j,aD(8)),f=j,m=3+aD(6)})end)
if a8.q[1]then a.screen='scene'end
end)end
a.bottom(a.go('deals'))end
end,
[27]=function(e0,e1)
return function(s)local q,an=s.r,s.up
for L,e in ipairs({'bath','garage'})do
if an[e]then
an[e]=nil
local r,ac=0,nil
for L,j in ipairs(q)do r=r+#j end
for l,R in ipairs(q[1])do if R=='empty'then ac=l end end
if not ac and r<e0 and#q[1]<e1 then ac=#q[1]+1 end
if not ac then for L,dB in ipairs({'living','kitchen','nursery','bed','books','gym','office','rent','dorm'})do for l,R in ipairs(q[1])do if R==dB then ac=ac or l end end end end
if ac then q[1][ac]=e end
end
end
end
end,
[28]=function(a,eC)
return function(s,ad)if s.r then if s.up and(s.up.bath or s.up.garage)then eC(s)end;return s.r end
local bI=a.Market
ad=ad or s.tp and bI and bI.HOMES[s.tp]and bI.HOMES[s.tp][8][1]or{2,1}local aY,q={},{}for j,r in ipairs(ad)do q[j]={};for l=1,r do q[j][l]='empty';aY[#aY+1]={j,l}end end
local an=s.up or{}local function bg(X)for L,eE in ipairs({'empty','living','kitchen','bed'})do
if eE=='bed'and X=='rent'then return end
for L,f in ipairs(aY)do if q[f[1]][f[2]]==eE then q[f[1]][f[2]]=X;return end end
end
end
if#aY>1 then q[#q][#q[#q]]='bed';bg('kitchen');if#aY>2 then bg('living')end else q[1][1]='bed'end
for L,e in ipairs({'work','books','nursery','lodger'})do if an[e]then bg(e=='lodger'and'rent'or e);an[e]=nil end end
if an.beds then for L,f in ipairs(aY)do q[f[1]][f[2]]='dorm'end;an.beds=nil end
if s.mode=='beds'then s.mode='rooms'end
s.r=q
if s.up and(s.up.bath or s.up.garage)then eC(s)end
return q
end
end,
[29]=function(aR,ak,cd,G,U)
return function(s,p)if not p or p.ghost then return 0 end
local an,M=s.up or{},{}
for L,j in ipairs(aR.rooms(s))do for L,e in ipairs(j)do
if cd[e]then
local R=cd[e]if e=='shop'then R=R*(0.6+0.2*(p.class or 1))elseif e=='plant'then R=R*(an.power and 1.2 or 0.8)else R=R*(an.furn and 1.2 or 1)end
M[#M+1]=R
end
end end
table.sort(M,function(g,n)return g>n end)
local aV=0
for e,R in ipairs(M)do aV=aV+R*(e>6 and 0.7 or 1)end
if aV==0 then return 0 end
return G(1,U((ak.weeklyRoomRent(p)or 6)*aV*(0.5+0.06*s.cond)*(1+(an.pipes and 0.12 or 0)+(an.power and 0.08 or 0)+(an.stove and 0.05 or 0))))end
end,
[30]=function(H,aR,b,cd,e6,a,am,gb)
return function(s,j,l,X)local T,y=aR.rooms(s)[j],e6[X]if not T or not T[l]or not y or T[l]==X then return false end
if y[7]and not a.Market.hasYard(s)then a.err=b('ı› C—çw…KDHM:RUWÿ@^.');return false end
if y[6]and a.year<y[6]then a.err=b('–≠⁄Eˇ¡RCzJG¿~ÊMCE')..y[6]..b(' .');return false end
if y[5]and j>1 then a.err=b('–≠wÊﬂÁE∆L^ —çÛ');return false end
if cd[X]and not cd[T[l]]and not s.tenant and s==aR.here()and aR.ownRooms(s)<=1 then a.err=b('–≠wK+›^QFC¡CƒWj.');return false end
if not gb(s,y[3])then return false end
return H.tx(function()
local f=a.person
f.cash=f.cash-y[3];T[l]=X
f.mood=am((f.mood or 60)+3,0,100)return true
end)end
end,
[31]=function(H,aR,b,fb,a,am,dj)
return function(z)local aq,f=fb[z],a.person
local s,h=aR.target()
if not s or dj(s,aq[1])then return false end
if aq[5]and a.year<aq[5]then a.err=b('–≠⁄Eˇ¡RCzJG¿~ÊMCE')..aq[5]..b(' .');return false end
if s.cond<4 then a.err=b('˜=JBtu:W·&C^B&C4.');return false end
if f.cash<aq[3]then a.err=b('¯  ')..a.dollars(aq[3]-f.cash);return false end
return H.tx(function()f.cash=f.cash-aq[3]s.up=s.up or{};s.up[aq[1]]=1
f.mood=am((f.mood or 60)+8,0,100)a.log(b('˝'),aR.upName(aq,h)..b(': .'))
return true
end)end
end,
[32]=function(H,a5,aR,b,a,aD,D,dj,gm)
return function()local f=a.person
local s=aR.here()if not dj(s,'work')then return false end
if aR.workDay==a.elapsed then a.err=b('¯Bœ~PLDWy~URCNfX.');return false end
if f.energy<20 then a.err=b('¯CQNÕ~HD.');return false end
if not a.Week.spend(180)then return false end
return H.tx(function()local l,fT=gm(f)local bC=2+D(fT/12)+aD(2)aR.workDay=a.elapsed
f.energy=f.energy-15;f.cash=f.cash+bC
a5.gainCraft(f,l,1)a.err=a5.craftName(l)..': +$'..bC..b(',  +1')
return true
end)end
end,
[33]=function(ak,E,a,u,eq,dC,ax,gh,b9)
return function(h)local ae,d5=dC(h),{}local p=u.Cities()[h]if not p or p.ghost then return end
for L,j in ipairs(a.Biz and a.Biz.firms or{})do
if j.cid==h and not j.at and(j.acqK or 0)>0 then
j.at=true
local z,cn=gh(h,j)if z and z~=cn then if cn then ae[cn]=nil end;ae[z]={k='firm',f=j.id};b9()end
end
end
local aw=E.plan(h)local ch=false
local function cV(M,k)for L,bF in ipairs({'free','field','wood','ruin','house'})do
for L,z in ipairs(M)do
if aw[z]and aw[z].t==bF and not ae[z]then ae[z]=k;ch=true;aw[z]={t='own',o=k};return z end
end
end
end
local aY
local function c3()if not aY then aY={};local o=ax(h,815,aw.n);for ag=0,aw.n-1 do aY[ag+1]=(o+ag*5-1)%aw.n+1 end end
return aY
end
for L,j in ipairs(a.Biz and a.Biz.firms or{})do
if j.cid==h then
d5[j.id]=true
local ac,ct=nil,0
for z,k in pairs(ae)do if k.f==j.id then if k.k=='firm'then ac=z elseif k.k=='shop'and not k.w then ct=ct+1 end end end
local m=not ac and a.Block.want;if m and m[1]==h and ae[m[2]]and ae[m[2]].k=='lot'and not ae[m[2]].b then ac=m[2];ae[ac]={k='firm',f=j.id,c=ae[ac].c};a.Block.want=nil;ch=true end
if not ac then ac=cV(c3(),{k='firm',f=j.id})end
if ac and not a.Biz.retail(j)and not j.illegal then
while ct<(j.ext or j.level or 1)-(j.ext and 0 or 1)do
local M=eq(ac)for z,k in pairs(ae)do if k.f==j.id and k.k=='shop'then for L,ag in ipairs(eq(z))do M[#M+1]=ag end end end
if not(cV(M,{k='shop',f=j.id})or cV(c3(),{k='shop',f=j.id}))then break end
ct=ct+1
end
end
end
end
local b3,bF=0,#ak.props(h)for z,k in pairs(ae)do
if k.f and not d5[k.f]then ae[z]=nil;ch=true
elseif k.k=='home'and not k.w then
if b3<bF then b3=b3+1 else ae[z]=nil;ch=true end
end
end
while b3<bF and cV(c3(),{k='home'})do b3=b3+1 end
if ch then b9()end
end
end,
[34]=function(H,ai,b,E,a,by,_,b9)
return function(h,e,aq)local br=a.Politics
local i,cF=E.grade(h,e,aq)if not by(h)or cF or i>=9 then return false,b('–†tuRCÔU.')end
local aC=E.fixCost(h,e,i)local L,bp=br.ensureCityGov(h)if bp<aC then return false,b('ı Ó…')..a.dollars(bp)..'.'end
return H.tx(function()br.treasury[h]=bp-aC
E.fix[h]=E.fix[h]or{};E.fix[h][e..':'..aq]=_()br.changeApproval(h,2)ai.refresh();b9()a.log(b('–ú—ç'),ai.placeName(e)..b('ftuWS◊F-')..a.dollars(aC)..b(' .'))
return true
end)end
end,
[35]=function(H,b,E,a,u,dC,b9)
return function(h,z)local f,k=a.person,E.plan(h)[z]local aQ=E.landPrice(h,z)if not aQ then return false,b('–≠XﬁDÈRC‰Í¡[.')end
if f.cash<aQ then return false,b('¯  ')..a.dollars(aQ-f.cash)..'.'end
return H.tx(function()f.cash=f.cash-aQ
dC(h)[z]={k='lot',b=k.t~='free'and k.t or nil,c=aQ}b9()a.log(b('–ó'),b('˛UﬁDÈP‹G')..u.title(u.Cities()[h])..', '..a.dollars(aQ)..'.')return true
end)
end
end,
[36]=function(dV,b,a7,K,a,u)
return function(h,aw,y)local bs,bS=a.TownArt,{}local d4,fm={},nil
if h==u.S(a.hero)and a.Owner then d4,fm=a.Owner.notice(h)end
for r=1,a7 do
local k=aw[(y-1)*a7+r]if k.t=='own'then
local m=k.o
local o=tonumber(m.s)or m.s
local aZ=m.w and(m.k=='raze'and b(' ')or b('DHÌ'))..m.w or m.k=='m'and K(dV[o]or{'˝'})or({lot=b(''),firm=b(''),shop=b('˘'),store=b(''),rent=b(''),block=b('¡'),home=b(' ')})[m.k]
if aZ then bs.label(r,aZ,m.k~='m'and m.k~='clear')end
else
local e=k.t=='obj'and k.k or k.t
if d4[(y-1)*a7+r]then bs.label(r,b(''),true)elseif bs.named(k,not bS[e])then bS[e]=true;bs.label(r,K(dV[e]))end
end
end
end
end,
[37]=function(b,a7,K,E,a,u,am,fz,D,fM,by,dQ)
return function()local h,p,bb=dQ()if not h then a.screen='map';return end
E.settle(h)local r=E.districts(p)
E.d=am(E.d or 1,1,r)local aw=E.plan(h)if not E.sel or D((E.sel-1)/a7)+1~=E.d or not aw[E.sel]then E.sel=(E.d-1)*a7+1;for z=(E.d-1)*a7+1,E.d*a7 do if aw[z].t=='own'or aw[z].t=='hall'then E.sel=z;break end end end
a.header(u.title(p)..': '..b('◊‹eÍ'),(a.Past and a.Past.ruinText(h)and b('¿”C+f')..a.Past.ruinText(h)or b('¯MC∆Í&CZADÈ'))..(bb and''or b('„P@JFÁEXN')))
local t=D(464/(r+1))for e=1,r do
a.btn(8+(e-1)*t,68,t-4,42,a.Ward.name(h,e),function()E.d=e;E.sel=nil;E.mode=nil end)if e==E.d then a.ink(12+(e-1)*t,103,t-12,4)end
end
a.btn(8+r*t,68,t,42,b('˜'),function()a.Ward.show(h,E.d)end)
a.tabCount,a.tabActions=r,{}for e=1,r do a.tabActions[e]=function()E.d=e;E.sel=nil;E.mode=nil;a.filter=e end end
a.filter=E.d
local bs,bB=a.TownArt,a.oy
a.oy=0
bs.draw(h,E.d,aw)bs.pick((E.sel-1)%a7+1)fM(h,aw,E.d)a.hit(0,130,480,396,function(d,c)
local e=d and bs.touch(d,c)if e then E.sel=(E.d-1)*a7+e;E.mode=nil end
end,'plan')a.oy=bB
if E.mode=='city'and by(h)then
local L,bp=a.Politics.ensureCityGov(h)a.bold(16,511,b('–ßwDH? ı Ó…')..a.dollars(bp),448,19)
local M,g,n=E.menu(h,0,6,635)for e=g,n do
local F=M[e]local x=a.Works.plan(h,E.sel,'build',tostring(F[1]),'city')a.btn(8+(e-g)%2*234,532+D((e-g)/2)*34,230,32,K(F[2])..' '..a.Purse.short(a.Works.usual(h,x)),function()local Q,w=E.canCity(h,E.sel)
if Q then a.Works.tender(x)else a.err=w or b('–ó .')end
end)end
a.bottom(a.go('place'));return
end
local cm,dM,cf=fz(h,E.sel,bb)a.bold(16,511,cm,448,21)a.wrap(dM,536,448,21,#cf>2 and 2 or 3)for e,g in ipairs(cf)do
local eK=#cf>2
local fO=#cf%2==1 and e==#cf
a.btn(8+(e-1)%2*234,(eK and 584 or 614)+D((e-1)/2)*50,fO and 464 or 230,eK and 46 or 60,g[1],g[2])end
a.bottom(a.go(E.back or'place'))end
end,
[38]=function(ai,b,E,a,u,by,J,U,dQ)
return function()local h,p,bb=dQ()if not h then a.screen='map';return end
local y,br=p.d,a.Politics
a.header(b('˜: ')..u.title(p),by(h)and b(' ‹e')or b('—ç ')..ai.mayor(p))a.tabs({b('–õˆ'),b('–ó'),b('˝')})local c=212
local function T(g,n)a.text(16,c,g,290,19);a.bold(300,c,tostring(n),168,19,true);c=c+31 end
local function aE(r)r=U(r or 0);local o=tostring(r);while true do local e;o,e=o:gsub('^(%-?%d+)(%d%d%d)','%1 %2');if e==0 then break end end;return o end
if p.ghost or not y then a.wrap(b('–óÃI&w…¡.'),212,444,26);a.bottom(a.go('town'));return end
if a.filter==1 then
T(b('–ñ'),aE(y.pop));T(b('˝'),aE(y.kids));T(b('ı'),aE(y.adults));T(b('˜'),aE(y.old))a.line(16,c,464,c);c=c+8
T(b('–†ˆ'),aE(y.work));T(b('–òˇ '),aE(y.seek));T(b('˜Q‹eqDO'),aE(y.public));T(b('¯BDŒ*+z«'),aE(y.private))
a.line(16,c,464,c);c=c+8
T(b('–ë'),aE(y.poor));T(b('˜+&@·QÈ'),aE(y.middle));T(b('–ë'),aE(y.rich))a.line(16,c,464,c);c=c+8
T(b('–†~Z”IALEB~'),aE(y.births)..' / '..aE(y.deaths));T(b('ı'),aE(a.Purse.doctors(h)));T(b('¿√UhB~'),aE(y.crimes))
a.text(16,c+2,b('–ú˘ ')..y.care..b('„ÙDXB')..y.clean..b('„rÈ ')..y.safe..b('„@eA')..y.road,448,18)elseif a.filter==2 then
local M={}for e=1,23 do
local i=p.services and p.services[e]or p.business and p.business[e]
if i and i.count>0 then
local bx,el,aV,F=11,1,0,0
for aq=1,J(i.open,5)do local m=E.grade(h,e,aq);aV=aV+m;F=F+1;if m<bx then bx,el=m,aq end end
M[#M+1]={k=e,n=i.count,o=i.open,low=bx,u=el,avg=F>0 and U(aV/F)or 0}end
end
local g,n=a.pager(716,#M,8)
for m=g,n do
local w=M[m]a.card(8,c-4,464,58,function()local aw=E.plan(h)for z=1,aw.n do if aw[z].t=='obj'and aw[z].k==w.k and aw[z].u==w.u then E.show(h,z);return end end
a.err=b('¯B‡…—ç⁄EÍ&RN.')end)
a.bold(18,c+2,ai.placeName(w.k),290,19)a.bold(316,c+2,w.o..(w.n>w.o and b('  ')..w.n or''),120,19,true)a.text(18,c+28,w.avg>0 and(b('·&CW+t ')..w.avg..'/10'..(w.low<5 and b(' ¬∑  ')..w.low..b('FÔU tu')or''))or b(''),440,16)
a.bold(446,c+8,'‚Ä∫',22,26)c=c+62
end
else
local j=br.flow(h)local bT=a.Purse.short
T(b('–†ˆ'),aE(j.work));T(b('˜ '),a.dollars(j.wage)..b('/'));T(b('ıCsQ B+Sˆ'),bT(j.pay))
T(b('¿'),aE(p.firms));T(b('–òP≈ÌB+Sˆ'),bT(j.sales))for L,e in ipairs({19,20,21,13})do local i=p.business and p.business[e];if i then T('  '..ai.placeName(e)..' ¬∑ '..i.open,bT(i.sales/br.YEAR))end end
a.line(16,c,464,c);c=c+8
if by(h)or a.Jobs and a.Jobs.current and a.Jobs.current.cid==h and a.Jobs.current.craftId==16 then
local gk,bp,fh=br.ensureCityGov(h)local gd,dI,fZ=br.cityBudgetNumbers(h)T(b('˛∆eÍ'),bT(bp));T(b('–ú√ŒRJ⁄'),gk..'%');T(b('˜i B+Sˆ'),bT(gd));T(b('–†d~ B+Sˆ'),bT(dI))
T(b('–ò⁄R+S'),bT(fZ));T(b('˙'),fh..'%')a.btn(8,c+4,464,48,b('˙ÀBUAAÀB‘'),function()a.Purse.go('flow')end)else a.wrap(b('˛ÔqU+SŒCO~P«“ÁE—çqˇCO.'),c+4,444,24)end
end
a.bottom(a.go('town'))end
end,
[39]=function(aF,b,E,a,u,fe)
return function()a.header(b('–ú '),b('¯MFyﬁNI∆T'))a.tabs({b('–óÃIËU'),b('–ì  ')})local M={}for h,p in ipairs(u.Cities())do
if a.filter==1 then
local dN=E.tags(h)if#dN>0 then M[#M+1]={hex=p.cells[1],cid=h,name=u.title(p),sub=table.concat(dN,', '),key=-#dN}end
elseif aF.seenDay[h]and aF.visited[h]then
M[#M+1]={hex=p.cells[1],cid=h,name=u.title(p),sub=b('K+&hO ')..fe(aF.seenDay[h]),key=-aF.seenDay[h]}
end
end
if a.filter==1 then
for L,R in ipairs(a.Transit and a.Transit.vehicles or{})do
if not u.S(R.hex)then M[#M+1]={hex=R.hex,name=a.Transit.name(R),sub=b('DMP@ef')..u.name(R.hex),key=0}end
end
end
table.sort(M,function(g,n)if g.key==n.key then return g.hex<n.hex end;return g.key<n.key end)
if#M==0 then a.wrap(b('¿ÈB&C&œE œG˝^FOXFs~qoBK«[ ÃIj.'),216,444,26)end
local g,n=a.pager(716,#M,6)for e=g,n do
local w=M[e]local c=208+(e-g)*83
local ac=w.hex==a.hero or w.cid and w.cid==u.S(a.hero)a.card(8,c,464,77);a.hit(8,c,ac and 464 or 334,77,function()a.sel,a.center,a.layerKey=w.hex,w.hex,nil;a.screen='map'end)a.bold(18,c+7,w.name,310,21)a.wrap(w.sub,c+34,310,19,2)
if ac then a.text(344,c+26,b(' '),120,18,true)else a.btn(344,c+10,122,56,b('¿'),function()a.sel,a.center,a.layerKey=w.hex,w.hex,nil
if w.cid and u.S(a.hero)then a.open('transit',1)else a.screen='trip'end
end)end
end
a.bottom(a.go('map'))end
end,
[40]=function(ab,c8,cj,dg,bm,ar)
return function(o,l,aG,gx)if aG>=3 and gx>=1958 and o%5==0 then bm(0.2,0.24,0.8,0.56,54,8,7);ar(0.84,0.8,12);ar(0.5,0.86,13);return 56
elseif aG>=3 and o%5<=1 or aG==2 and o%6==0 then
bm(0.14,0.2,0.84,0.5,32,4,8);ar(0.3,0.76,13);ar(0.62,0.8,14);ab.car(0.5,0.95,true);return 36
elseif aG>=2 and o%5==2 then
for e=2,0,-1 do cj(0.12+e*0.25,0.22,0.23,0.4,16,10,'v',2)end
ar(0.36,0.84,10);ar(0.74,0.86,11);return 30
elseif o%5==3 then
ar(0.84,0.72,15);cj(0.16,0.2,0.5,0.42,13,11,o%2==0 and'u'or'v',3);c8(0.14,0.72,0.56,0.9,7);return 30
elseif o%5==4 then
cj(0.52,0.5,0.34,0.32,9,9,'u',2);cj(0.14,0.16,0.34,0.34,10,9,'v',1);ar(0.8,0.26,14);ar(0.24,0.78,12);return 28
end
ar(0.18,0.8,13);cj(0.28,0.24,0.5,0.4,12,11,'u',3);dg(0.1,0.12,0.92,0.92);return 28
end
end,
[41]=function(ab,N,fu,av)
return function(o)local function cZ(a4,cb,cW,cX,r,fy)local p,F={a4,cb,0},{}for e=0,r do local m=e/r;local dT=e%2==0 and 15-(o+e)%3*3 or 5+(o+e)%4*2;for L,t in ipairs({a4+(cW-a4)*m,cb+(cX-cb)*m,dT})do p[#p+1]=t end end
for L,t in ipairs({cW,cX,0,a4,cb,0})do p[#p+1]=t end
av(p)if fy then local g,n,l,y={N(a4,cb,0)},{N(cW,cX,0)},{N(cW,cX,8)},{N(a4,cb,8)};ab.hatch(g[1],g[2],n[1],n[2],l[1],l[2],y[1],y[2],3)end
fu(p)end
for e=0,3 do local d,c=N(0.2+e*0.2,0.84+(e%2)*0.06,0);ab.path({d-4,c,d-1,c-4,d+3,c-3,d+5,c,d-4,c})end
cZ(0.2,0.66,0.72,0.66,4);cZ(0.72,0.66,0.72,0.2,3,true)av({0.3,0.3,0,0.6,0.5,16});cZ(0.2,0.2,0.2,0.62,3);cZ(0.2,0.2,0.72,0.2,4)return 24
end
end,
[42]=function(a,c8,fJ,G,J,bm,ar,cv)
return function(s)local eB=s and a.Home and a.Home.shape and a.Home.shape(s)or{2}local j,t=#eB,0
for L,r in ipairs(eB)do t=G(t,r)end
local y=0.16+t*0.11
local dl=4+j*9
local a4=0.5-y/2
if s and a.Market and not a.Market.hasYard(s)then bm(0.18,0.2,0.8,0.56,36,4,7);ar(0.4,0.8,12)
return 40 end
ar(0.88,0.78,14);fJ(a4,0.24,a4+y,0.62,dl,10);cv(a4,0.24,a4+y,0.62,0,dl,{nl=J(8,t+1),fl=j,wh=5});c8(0.16,0.74,0.6,0.9,7)return dl+14
end
end,
[43]=function(ab,a6,N,a,fl,cF,fw,d9,dg,ea,di,av,G,fY,ax,dE,bm,ar,cv,eN,eQ,gw)
return function(h,p,z,k)local o=ax(h*43+z,841,1000)local aG=p.class or 1
if k.t=='obj'then local j=a6[k.k];local s=20;if not k.open then cF()end;if j then s=j(o,a.year,aG,not k.open)end;return s end
if k.t=='own'then
local m=k.o
if m.w and m.k=='raze'then av({0.8,0.26,0,0.8,0.26,50,0.3,0.26,50,0.3,0.26,47,0.83,0.26,47,0.83,0.26,0});av({0.4,0.26,47,0.4,0.26,26});return G(52,dE(o))end
if m.w then return gw()end
if m.k=='m'then local e=tonumber(m.s)or m.s;if e=='homes'or e=='social'then bm(0.12,0.5,0.86,0.74,26,3,8);bm(0.12,0.12,0.86,0.34,34,4,8);return 40 end;return(a6[e]or a6[20])(o,a.year,aG)end
if m.k=='firm'then
for L,j in ipairs(a.Biz.firms)do if j.id==m.f then local e=not a.Biz.retail(j)and 13 or j.fmt==1 and 21 or 19;return a6[e](o,a.year,aG,j.cond<=0 or j.conserved)end end
return eN(o)elseif m.k=='shop'then ab.smoke(0.8,0.3,40,7);fw(0.8,0.3,3,2,0,40);di(0.1,0.16,0.4,0.84,13,9,'v');cv(0.1,0.16,0.4,0.84,0,13,{nl=2});di(0.42,0.4,0.72,0.84,13,9,'v');cv(0.42,0.4,0.72,0.84,0,13,{nl=2});return 44
elseif m.k=='store'then di(0.1,0.16,0.88,0.7,15,10,'u',4);av({0.4,0.7,0,0.4,0.7,11,0.6,0.7,11,0.6,0.7,0,0.4,0.7,11});cv(0.1,0.16,0.88,0.7,0,15,{});ab.car(0.5,0.88,true);return 30
elseif m.k=='block'then local r=#m.g;bm(0.14,0.2,0.84,0.6,r*10+4,r,7,3);if math.abs(m.g[1][1])>=2 and math.abs(m.g[1][1])<=4 then fl(0.2,0.78,0.6,9)end;ab.car(0.5,0.92,true);return r*10+8
elseif m.k=='rent'then bm(0.14,0.2,0.84,0.6,38,4,8,3);ar(0.4,0.86,12);return 42
elseif m.k=='home'then
return fY(a.Works.homeAt(h,z))end
local d,c=N(0.5,0.78,0);ab.path({d,c,d,c-12,d-9,c-12,d-9,c-20,d+9,c-20,d+9,c-12,d,c-12});ab.mark({d-9,c-20,d+9,c-20,d+9,c-12,d-9,c-12})dg(0.08,0.08,0.93,0.93)if m.b=='house'then return d9(o,4,aG,a.year)elseif m.b=='wood'then return eQ(o)elseif m.b=='ruin'then return dE(o)elseif m.b=='field'then return ea(o)
elseif m.b=='bld'and a6[m.bk]then cF();return a6[m.bk](o,a.year,aG,true)or 20 end
return 20
end
if a6[k.t]then return a6[k.t](o,a.year,aG)end
if k.t=='wood'then return eQ(o)elseif k.t=='field'then return ea(o)elseif k.t=='ruin'then return dE(o)elseif k.t=='house'then return d9(o,k.c or 5,aG,a.year)end
return eN(o)end
end,
[44]=function(dU,dW,dX,be,bH,ab,bX,cA,fD,av,G,J,f1)
return function(h,p,y,aw)
ab.begin(0,cA,479,dU,be,bH,dW,dX)local eG={}for aV=18,-8,-1 do
for z=G(-5,aV-11),J(11,aV+5)do
local ag=aV-z
local d,c=dW+(z-ag)*be,dX+(z+ag+1)*bH
if d>-be and d<480+be and c>cA-bH and c<dU+bH+30 then
ab.at(z,ag)if z>=0 and z<bX and ag>=0 and ag<bX then
local r=(y-1)*bX*bX+ag*bX+z+1
eG[ag*bX+z+1]=fD(h,p,r,aw[r])or 10
av({0.04,0.96,0,0.96,0.96,0,0.96,0.04,0,0.04,0.04,0,0.04,0.96,0})elseif not(ab.lod>1 and(z+ag)%2==0)then f1(h,p,y,z,ag)end
end
end
end
ab.at(0,0)if not p.ghost then
for e=0,3 do ab.car(0.6+(h*7+e*31)%50/10,({3,1,5,2})[e+1],true)end
for L,g in ipairs({2.96,3.04})do av({g,6,0,g,11,0});av({g,0,0,g,-6,0});av({6,g,0,11,g,0});av({0,g,0,-6,g,0})end
end
return ab.tidy(),eG
end
end,
[45]=function(c_,be,bH,cA,a,D,G)
return function(r)local d,c=c_.spot(r)local s=c_.cache and c_.cache.tall[r]or 20
a.g:polyline({d-be+3,c,d,c-bH+3,d+be-3,c})for m=0,3 do a.g:polyline({d-be+1+m,c,d,c+bH-1-m,d+be-1-m,c})end
local b6=G(cA+24,c-s-4)local f,aM={},false
for e=0,16 do
local t=e<=7 and e or D((7.5*7.5-(e-9)*(e-9))^0.5+0.5)if e>7 then t=G(0,t)end
local g,n=d-t,d+t
if aM then g,n=n,g end;aM=not aM
f[#f+1]=g;f[#f+1]=b6-e;f[#f+1]=n;f[#f+1]=b6-e
end
a.cut(d-9,b6-18,19,13);a.g:polyline(f);a.cut(d-2,b6-12,5,5)end
end,
[46]=function(e_,O,E,a,aS,G,U)
return function(h,z,g,ay,bC)local k=E.plan(h)[z]local cw=O.wage(h)local x={cid=h,i=z,a=g,key=ay,pay=bC,mw=0,mat=0}if g=='raze'or g=='move'then
local aO=O.razeMan(k)if g=='raze'then x.mw,x.mat=aO,O.razeMat(h,aO)else x.mat=U(aO*cw*1.35);x.rmw=aO end
if k.t=='house'and bC=='city'then x.mat=x.mat+O.comp(h,z)end
end
if g=='build'or g=='move'then
local aO
if bC=='city'then aO=e_[tonumber(ay)or ay]or 20;x.mat=x.mat+O.buildMat(h,aO)if g=='build'then local q=O.razeMan(k);aO=aO+q;if k.t=='house'then x.mat=x.mat+O.comp(h,z)end end
else
local l=E.buildCost(h,ay,E.firmNear(h,z))aO=G(4,U(l*0.52/cw));x.mat=U(l*0.35)end
x.mw=x.mw+aO
end
if g=='floor'then
local n=k.o
if n.add then x.mw=G(1,aS(n.add.mw or 1))else local l=a.Block.floorCost(h,n.g,n);x.mw,x.mat,x.c=G(4,U(l*0.52/cw)),U(l*0.35),l end
end
if g=='go'then x.mw=G(1,aS(k.o.mw or 1));x.mat=0 end
return x
end
end,
[47]=function(eU,O,aS,D,G,J,f_,_,ax,U)
return function(x)local az,cw,n={},O.wage(x.cid),D(_()/14)local o,aL=x.cid*1000+x.i,O.k(x)local dz=O.big(x)or 1
local aO,fV=x.mw/dz,x.mat/dz
for e=1,3 do
local function q(m,r)return ax(o+e*7,n*5+861+m,r)end
local r=e==1 and 1+q(1,3)or e==2 and 4+q(1,3)or 9+q(1,5)
r=J(r,G(e+1,aS(aO/(e==3 and 1.2 or 2))))if x.a=='floor'then r=J(r,G(e,aS(aO/(e==3 and 5 or 7))))end
local eO=G(1,aS(aO/r))local fU=e==1 and 7+q(2,8)or e==2 and 20+q(2,10)or 38+q(2,17)local aQ=U(r*eO*cw*(e==1 and 0.9 or e==3 and 1.15 or 1)*(1+fU/100)+fV)
if aL>1 then aQ=f_(aQ*aL)end
az[e]={name=eU[e][q(3,5)],n=r,pace=r*dz,men=x.pay=='city'and U(r*G(1,aL/12))or U(r*G(1,aL/2)),weeks=eO,price=aQ,first=aS(aQ*0.4),k=e,late=e==1 and 48+q(4,17)or e==2 and 22+q(4,13)or 5+q(4,8),
scam=e==1 and 1+q(5,2)or e==2 and 1 or 0,early=e==1 and 0 or e==2 and 8+q(6,7)or 32+q(6,16)}end
return az
end
end,
[48]=function(eS,ai,O,E,u,D,G,U)
return function(h,z,ft)local k=E.plan(h)[z]local p=u.Cities()[h]local e=k.t=='obj'and k.k or k.t=='own'and k.o.k=='m'and(tonumber(k.o.s)or k.o.s)or k.t
if k.t=='house'then return 3+D((k.c or 5)*0.7)end
if e=='park'or e=='sq'then return 5+(p.class or 1)elseif e=='church'then return 14 elseif e=='homes'or e=='flat'or e=='social'then return 9 end
local g=eS[e]if not g then return k.t=='obj'and ai.private(e)and 10 or 0 end
if k.t=='obj'and not k.open then return 1 end
local L,fS,ed,bi=O.loss(h,e)local aI=bi-fS+ed-1
if k.t=='own'and bi==0 then aI=ed-1 end
local r=aI>=G(1,bi)and 1 or aI>=1 and G(2,U(g[1]/(aI+1)))or g[1]
return ft and G(1,U(r*0.6))or r
end
end,
[49]=function(H,ai,b,O,E,a,ck,_,cS)
return function(h,z)local Q,F=O.can(h,z,'close');if not Q then return false,F end
local k=E.plan(h)[z]if k.t~='obj'then return false end
local ay=ck(k)local b8=(O.gone[h]or{})[ay]if not b8 and not k.open then return false,b('–óÃIA sÂ:RCQN@Uœ.')end
if b8 and E.grade(h,k.k,k.u)<=1 then return false,b('–óÍ&COJZ”G–¢LIÁE].')end
local r=O.anger(h,z,true)return H.tx(function()if b8 then cS(h,ay,nil);a.Politics.changeApproval(h,2)else cS(h,ay,_());a.Politics.changeApproval(h,-r)end
ai.refresh();E.touch()a.log(b('–ú—ç'),ai.placeName(k.k)..(b8 and b(':WVBXÂ.')or b('fsÂF~yUC-')..r..'%.'))return true
end)end
end,
[50]=function(H,ai,ak,b,O,K,E,a,aS,D,ck,G,J,ae,bC,bD,cS)
return function(x,V)local h,z=x.cid,x.i
local k=E.plan(h)[z]local q
local l=ae(h)[z]local aT=x.pay=='city'local j=not aT and(x.key=='shop'or x.key=='store')and E.firmNear(h,z)or nil
local bZ=0
if x.a=='raze'then
if aT then local Q,F=O.can(h,z,'raze');if not Q then return false,F end;bZ=(k.t=='ruin'or k.t=='wood'or k.t=='field')and 0 or O.anger(h,z)end
q={k='raze',to=aT and'clear'or'lot',c=l and l.c or nil,b=l and l.b or nil,bk=l and l.bk or nil}elseif x.a=='build'then
if aT then q={k='m',s=x.key};if k.t=='house'then bZ=O.anger(h,z)end else q={k=x.key,f=j and j.id or nil,c=(l and l.c or 0)+O.usual(h,x)}end
elseif x.a=='move'then
local Q,F=O.can(h,z,'move');if not Q then return false,F end
local ag=E.site(h)if not ag then return false,b('˜y~]htA‹eC…·J”.')end
q={k='m',s=x.key,mv=z,rw=x.rmw}
z=ag
elseif x.a=='floor'then q=l and(l.add or{k='floor',c=x.c})else q=l end
if not q or x.a=='floor'and V.crew then return false end
local b6=aT and'c'or nil
local bf={py=q.py or b6,f=q.f or j and j.id}local aC=V.crew and x.mat or V.first
if bD(bf,h)<aC then return false,(bf.py=='c'and b('ı Ó…')..a.dollars(bD(bf,h))..b('FÔﬂ')or b('¯ '))..a.dollars(aC)..'.'end
local dk
if V.crew then
local a1
dk,a1=O.hands(h)if aT or not dk or V.crew>a1 then return false,b('˜y~Œ ORN.')end
end
return H.tx(function()bC(bf,h,aC)q.py=bf.py
q.mw=x.mw;q.st=nil
if V.crew then q.cw={f=dk.id,n=V.crew};q.ct=nil;q.w=O.crewWeeks(x.mw,V.crew)
else
local cr=V.price-V.first
q.cw=nil;q.w=V.weeks
q.ct={n=K(V.name),p=V.pace or V.n,r=cr,q=aS(cr/V.weeks),d=V.late,s=V.scam,e=V.early,t=V.weeks}end
if x.a=='raze'then
local ay=ck(k)if ay then cS(h,ay,'x')end
if not aT and k.t=='own'then
local m=k.o
if m.k=='home'then local s=O.homeAt(h,z);if s then ak.removeProp(h,s)end
elseif m.k=='shop'then local w=O.firm(m.f);if w then a.Plant.rooms(w);w.ext=G(0,(w.ext or 1)-1);a.Plant.shrink(w);q.b=nil end end
end
end
if x.a=='floor'then l.add=q else ae(h)[z]=q end
if bZ>0 then a.Politics.changeApproval(h,-bZ)end
if aT and k.t=='obj'and ai.private(k.k)then a.Mayor.susp=J(100,a.Mayor.susp+14)end
E.touch();ai.refresh()local gs=q.k=='raze'and b('')or q.mv and b('LU”f')..a.lower(E.ownName(q))or E.ownName(q)
a.log(aT and b('–ú—ç')or b('˜'),b('¯: ')..gs..', '..(q.ct and q.ct.n or b(' '))..b('F+Sf')..q.w..(bZ>0 and b('G˙yUC-')..bZ..'%'or'')..'.')
E.sel=z;E.d=D((z-1)/36)+1
return true
end)end
end,
[51]=function(b,K,E,a)
return function(x)
if x.a=='sec'then return b('¿zDHT')end
local k=E.plan(x.cid)[x.i]if x.a=='build'then return b('¿·HMf')..(x.pay=='city'and K(E.MKEY[x.key][2])or({shop=b('˘'),store=b(''),home=b(''),rent=b('~Œ@^')})[x.key]or a.Block.label(x.key))end
if x.a=='move'then return b('¿LU√f')..E.nameOf(x.cid,x.i)end
if x.a=='floor'then return b('¯DH÷—ç')end
if x.a=='go'then return b('˝·H÷=Q')end
if k.t=='own'and k.o.k=='lot'and k.o.b and k.o.b~='wood'then return(k.o.b=='house'and b('˜: ')or b('–†dDMf'))..a.lower(K(E.LAND[k.o.b]))end
return(k.t=='own'and k.o.b=='wood'or k.t=='wood')and b('€≈÷Hˇ')or b('˜: ')..E.nameOf(x.cid,x.i)end
end,
[52]=function(b,O,K,E,a,ae,bD,eH)
return function()local x=O.job
if not x then a.screen='town';return end
local h=x.cid
local aT=x.pay=='city'
local ex=ae(h)[x.i]local fX=bD({py=aT and'c'or nil,f=x.fid or ex and ex.f or(x.key=='shop'or x.key=='store')and(E.firmNear(h,x.i)or{}).id or nil},h)a.header(eH(x),(aT and b(' Ó…')or b('  '))..a.dollars(fX)..b(' ¬∑  ')..a.dollars(O.wage(h))..b('/'))
local function a2(V)if x.a=='sec'then
local Q,F=a.Plant.begin(x,V)if Q then O.job=nil;a.screen='plant'else a.err=F or b('˜ .')end
return
end
local Q,F=O.start(x,V)if Q then O.job=nil;a.screen=x.a=='floor'and'block'or'town';E.cid=h;E.mode=nil else a.err=F or b('˜ .')end
end
local c=74
local cs=(x.a=='raze'or x.a=='build'and E.plan(h)[x.i].t=='house')and aT and O.anger(h,x.i)or 0
local X=(E.plan(h)[x.i]or{}).t
if X=='ruin'or X=='wood'or X=='field'then cs=0 end
for L,j in ipairs(O.offers(x))do
a.card(8,c,464,130)a.bold(18,c+7,K(j.name),440,20)a.text(18,c+35,b('ˆ ')..j.men..b('„R+SI')..j.weeks..b('„PœE')..a.dollars(j.price),440,19)a.text(18,c+61,b('⁄‘ Q‘f')..j.late..'%'..(j.early>0 and j.weeks>1 and b('„ OCHTf')..j.early..'%'or''),440,17)
a.text(18,c+85,j.scam>0 and b('⁄‘*HD')or b('…K~Z'),270,17)a.text(18,c+106,j.scam>0 and b(' : ')..j.scam..'%'or b(' '),270,17)a.btn(266,c+82,198,42,b('–ê ')..a.dollars(j.first),function()
a.confirm(eH(x)..'?',K(j.name)..b(':  ')..a.dollars(j.first)..b('WdF·J]C')..a.dollars(j.price-j.first)..b('ÙDATˆR+Sˆ.')..(cs>0 and b(' ˙ -')..cs..'%.'or''),function()a2(j)end,b('¯'))
end)c=c+136
end
if x.a=='floor'then
a.wrap(b('–óÍ&C¡ —çwt OXNFﬂ=Ò ]:@~RC∆«ˆÙDFDIZ˘VW—ä+NG¿X^PL‘[.'),c+6,444,23,4)
elseif not aT then
local j,a1=O.hands(h)a.bold(16,c+4,b('˜ '),448,19)if j then
a.text(16,c+30,j.name..b(':Wy~ﬂ')..a1..b('„ËQLJ ')..a.dollars(x.mat),448,17)local d=8
for L,r in ipairs(a1>=100 and{20,60,100}or a1>=20 and{5,10,20}or{1,3,6})do
if r==1 or r<=a1 then
a.btn(d,c+54,150,50,r..b(' . ¬∑ ')..O.crewWeeks(x.mw,r)..b(' '),function()a2({crew=r})end)d=d+157
end
end
a.wrap(b('–ñJV◊C¡ T y]Fﬂ ˘Î—çA≈AD◊NËUG–õˆhK^ËÊﬂy÷ZAÒ‘.'),c+112,444,20,3)
else a.wrap(b('˝ —ç⁄EÔﬂÿ¡@SE —ç^‹eCAy~ŒCOÛ'),c+30,444,21,2)end
else
a.wrap((cs>0 and b('–ìe…+VÁŒf~yUC-')..cs..'%. 'or'')
..(x.a=='move'and b('˜=JBKDH«RVFK^“CCˆAÃ‘ DHG–ìeRœE…KLN.')or x.key=='social'and(function()local g,n=O.social(h,x.i);return b('˛  ,   +')..g..b('%F·«SŒC”+AX&‘ -')..n..'%.'end)()
or b('¯VrVËÊﬂ»TCC+SG–ïA Ó……N@UœFOXBD◊N.')),c+6,444,22,5)end
a.bottom(a.go(x.a=='sec'and'plant'or x.a=='floor'and'block'or'town'))
end
end,
[53]=function(ai,b,O,E,a,u,ck,by)
return function()local h,z=E.cid or u.S(a.hero),E.sel
if not h or not z or not by(h)then a.screen='town';return end
local k=E.plan(h)[z]local cm=E.nameOf(h,z)local L,bp,ff=a.Politics.ensureCityGov(h)a.header(cm,b('Ó∆')..a.dollars(bp)..b('„ ~yUC')..ff..'%')
local c=76
local function co(dq,dJ,bO)a.card(8,c,464,92,bO)a.bold(18,c+8,dq,436,21)a.wrap(dJ,c+37,436,22,2)c=c+100
end
local function dO(bO)return function()local Q,F=bO();if not Q then a.err=F or b('˜ .')end end end
local Q,bV=O.can(h,z,'raze')
if not Q then a.wrap(bV or b('˜ —çﬁD^‹eRœES»…ÊN.'),84,444,25);a.bottom(a.go('town'));return end
local g=O.anger(h,z)local dB=k.t=='ruin'or k.t=='wood'or k.t=='field'local ev=O.plan(h,z,'raze',nil,'city')
local ay=k.t=='obj'and tostring(k.k)or k.t=='own'and k.o.s or k.t
local b8=k.t=='obj'and O.gone[h]and O.gone[h][ck(k)]local dF=k.t=='obj'and ai.private(k.k)if E.MKEY[ay]and not dF then
local en=O.plan(h,z,'move',ay,'city')co(b('¿LU√A¬∑ ÈYE')..a.dollars(O.usual(h,en)),b('KDH÷VC∆y~^Ë√FK^W√A—ç;Rw…yM['),function()O.tender(en)end)
end
if k.t=='obj'and not dF then
local i=E.grade(h,k.k,k.u)if k.open and i<9 then co(b('˙tuH»¬∑ ')..a.dollars(E.fixCost(h,k.k,i)),b('·&C')..i..b('/10,    4;  +2%'),dO(function()return E.repair(h,k.k,k.u)end))end
if b8 then co(b('˙ '),b('·&C')..i..b('/10,  +2%;     '),dO(function()return O.close(h,z)end))elseif k.open then co(b('ÏÂI¬∑ ~yUC-')..O.anger(h,z,true)..'%',b('ÃQﬂA—çu^MÕˆNFﬂÍ&Cz¡PﬁÈq~BBBOJM['),dO(function()return O.close(h,z)end))end
end
local gj=dB and b('&w…‰')or b('~yUC-')..g..'%'local cg=dF and b('; oÕN JVQ[FËÊN jNM')or k.t=='obj'and g>=5 and b('; jUP‹eCN')or k.t=='house'and b(';P ˘UP~« XDŒCZ˘j')or''
co(b('˜√A¬∑ ÈYE')..a.dollars(O.usual(h,ev)),gj..cg,function()O.tender(ev)end)a.wrap(b('–†ŒhKÈ:W=JBKDH÷jUFK^W]MG˙y~[ﬁDÈËÊﬂsDH÷tﬁ~].'),c+6,444,23,3)
a.bottom(a.go('town'))end
end,
[54]=function(eT,as,a,u,d2,c9,G,J,ax,U)
return function(h)local p=u.Cities()[h]if not p or p.ghost then return{}end
local n,az=c9(14),{}local cE={}local eD=false
for L,l in ipairs(p.cells)do for y=1,6 do local r=u.near(l,y);if r and u.W(r)~=nil then eD=true end end end
for L,o in ipairs(eT)do
if a.year>=o[4]and a.year<=o[5]+22 and(o[2]~='boat'or eD)then cE[#cE+1]=o end
end
local r=3+J(3,p.class)local cu={}for e=1,r do
local o=cE[ax(h*71+e,n+91,#cE)]if o and not cu[o[1]]then
cu[o[1]]=true
local bc=a.year<=o[5]and ax(h*73+e,n+92,3)==1 and(o[2]~='car'or p.class>=2)
local bN=bc and 10 or 1+ax(h*79+e,n+93,8)local eA=bc and 10 or J(9,bN+ax(h*83+e,n+94,3)-1)local cn=a.year>o[5]and 0.8 or 1
local aQ=G(4,U(o[6]*(bc and 1 or(0.16+0.065*eA))*cn*(88+ax(h*89+e,n+95,27))/100))local ay=h..':'..n..':'..o[1]
if not as.sold[ay]then az[#az+1]={s=o,new=bc,cond=bN,said=eA,price=aQ,key=ay,who=d2[ax(h+e*7,n+96,#d2)]}end
end
end
return az
end
end,
[55]=function(H,b,as,K,bJ,a,D,G,_)
return function(k)
local f=a.person
if f.cash<k.price then return false,b('¯  ')..a.dollars(k.price-f.cash)..'.'end
return H.tx(function()f.cash=f.cash-k.price
as.sold[k.key]=_()local cY=1
for L,R in ipairs(bJ.vehicles)do cY=G(cY,R.id+1)end
bJ.vehicles[#bJ.vehicles+1]={id=cY,kind=k.s[2],hex=a.hero,cond=k.cond,fuel=k.s[2]=='car'and D(k.s[10]/(k.new and 1 or 3))or 0,m=k.s[1]}bJ.activeVid=cY;bJ.syncHere()a.log(b('¿'),K(k.s[3])..', '..a.dollars(k.price)..'.')
if k.said>k.cond then a.err=b('˝^BƒZ”:W·&C…')..k.said..b(',  ')..k.cond..'/10.'end
return true
end)end
end,
[56]=function(a,u,D)
return function(d,c,o)
local ao,bB=u.Art,a.oy
c=c+bB;a.oy=0
local ap,e=o[1],o[2]local function bG(au,q)ao.stroke({au-q,c,au-D(q*0.7),c-D(q*0.7),au,c-q,au+D(q*0.7),c-D(q*0.7),au+q,c,au+D(q*0.7),c+D(q*0.7),au,c+q,au-D(q*0.7),c+D(q*0.7),au-q,c});ao.ink(au-1,c-1,3,3)end
if ap==1 or ap==9 then
bG(d+12,10);bG(d+46,10)ao.stroke({d+12,c,d+22,c-16,d+40,c-16,d+28,c,d+12,c,d+22,c-16,d+20,c-20,d+26,c-20,d+22,c-16,d+28,c,d+40,c-16,d+46,c,d+39,c-22,d+45,c-24})if ap==9 then ao.ink(d+24,c-12,14,9);ao.ink(d+18,c-22,18,4)end
elseif e=='cart'then
bG(d+14,9);bG(d+46,9)ao.stroke({d+4,c-10,d+58,c-10,d+62,c-22,d+2,c-22,d+4,c-10,d+4,c-16,d+60,c-16})if ap==4 then ao.stroke({d+4,c-22,d+6,c-38,d+20,c-43,d+44,c-43,d+58,c-38,d+60,c-22,d+44,c-22,d+44,c-43,d+20,c-43,d+20,c-22})elseif ap==3 then ao.stroke({d+4,c-22,d+8,c-36,d+30,c-38,d+34,c-30,d+14,c-22})end
ao.stroke({d+60,c-14,d+74,c-12})elseif e=='boat'then
ao.stroke({d+2,c-8,d+70,c-8,d+60,c+4,d+12,c+4,d+2,c-8,d+12,c-4,d+66,c-4})if ap==16 then ao.stroke({d+34,c-8,d+34,c-44,d+60,c-12,d+34,c-12,d+34,c-40,d+14,c-12,d+34,c-12})elseif ap==17 then ao.stroke({d+24,c-8,d+28,c-20,d+46,c-20,d+50,c-8,d+37,c-8,d+37,c-20})end
ao.stroke({d-2,c+8,d+8,c+6,d+18,c+8,d+28,c+6,d+38,c+8,d+48,c+6,d+58,c+8,d+70,c+6})elseif ap==8 or ap==14 then
bG(d+14,8);bG(d+58,8)ao.stroke({d+2,c-5,d+2,c-30,d+42,c-30,d+42,c-5,d+2,c-5,d+2,c-22,d+42,c-22,d+42,c-14,d+2,c-14})ao.stroke({d+44,c-5,d+44,c-28,d+58,c-28,d+63,c-16,d+72,c-14,d+72,c-5,d+44,c-5});ao.stroke({d+48,c-17,d+48,c-24,d+56,c-24,d+59,c-17,d+48,c-17})
else
local bx=ap==13 or ap==10 or ap==12
bG(d+15,8);bG(d+56,8)ao.stroke({d+2,c-4,d+2,c-15,d+14,c-18,d+20,c-(bx and 29 or 33),d+(bx and 42 or 46),c-(bx and 29 or 33),d+(bx and 52 or 48),c-18,d+70,c-14,d+72,c-4,d+2,c-4,d+2,c-10,d+72,c-10})ao.stroke({d+19,c-18,d+23,c-27,d+32,c-27,d+32,c-18,d+19,c-18});ao.stroke({d+35,c-18,d+35,c-27,d+42,c-27,d+46,c-18,d+35,c-18})
end
a.oy=bB
end
end,
[57]=function(H,b,as,K,a,u,fs,D,_)
return function()local h,f=u.S(a.hero),a.person
local p=h and u.Cities()[h]if not p or p.ghost then a.screen='map';return end
a.header(b('–†]“OK'),b('˛¡ ')..a.dollars(f.cash)..b('„ y—äUËUˆ[ OP@C+S'))
local M=as.vehicles(h)if#M==0 then a.wrap(b('˜dRw&œE…‰Í¡GÏMCL’*≈R+S.'),84,444,26)end
local g,n=a.pager(632,#M,4)for e=g,n do
local k=M[e]
local o,c=k.s,70+(e-g)*138
local cL=k.new or as.sharp(f)or as.seen[k.key]a.card(8,c,464,132)fs(20,c+56,o)a.bold(108,c+8,K(o[3]),240,20)a.bold(352,c+8,a.dollars(k.price),112,20,true)a.text(108,c+34,k.new and b(', 10/10')or cL and(b('‰ÒUf')..k.cond..'/10')or(b('EV oB')..k.said..'/10'),250,17)
a.text(108,c+56,K(o[13])..(k.new and''or' ¬∑ '..K(k.who)),356,16)a.text(18,c+80,b(' +')..o[11]..b(' ')..(o[10]>0 and b(' ¬∑  ')..o[10]or''),216,16)a.text(18,c+102,b('d*‘f')..D(5/o[8]+0.5)..b('›*E”'),216,16)
if not cL then
a.btn(236,c+80,112,46,b('˙ $3'),function()if f.cash<3 then a.err=b('¯ $3.');return end
H.tx(function()f.cash=f.cash-3;as.seen[k.key]=_()end)a.err=k.cond<k.said and b('–ú&rTJ‹YV:ÎSC')..k.cond..'/10.'or b('–ú&›ÔfoRC¡.')
end)end
a.btn(352,c+80,112,46,b('˛'),function()a.confirm(b('˛: ')..K(o[3])..'?',b('–¶ ')..a.dollars(k.price)..b('F·&C')..(cL and k.cond or k.said)..'/10'..(cL and''or b('WEV ='))..b('. –£  ')..a.dollars(f.cash)..'.',function()
local Q,F=as.buyVehicle(k);if Q then a.open('transit',2)else a.err=F end
end,b('˛'))end)end
a.bottom(a.go('transit'))end
end,
[58]=function(c0,ak,as,u,c9,G,J,ax,U)
return function(h)local p=u.Cities()[h]local cD=p and not p.ghost and ak.homePrice(p)if not cD then return{}end
local n,az,cu=c9(28),{},{}for e=1,3+J(3,p.class)do
local ca=ax(h*61+e,n+71,#c0)local eL=ax(h*71+e,n+74,#c0[ca][8])local s=c0[ca]if p.class>=s[6]and not cu[ca]then
cu[ca]=true
local bN=1+ax(h*67+e,n+72,9)local ay='h'..h..':'..n..':'..ca
if not as.sold[ay]then
local dD=0
for L,m in ipairs(s[8][eL])do dD=dD+m end
az[#az+1]={tp=ca,h=s,shape=s[8][eL],rooms=dD,cond=bN,key=ay,price=G(20,U(cD*s[2]*(0.34+0.07*bN)*(90+ax(h+e,n+73,21))/100))}end
end
end
table.sort(az,function(d,c)return d.price<c.price end)
return az
end
end,
[59]=function(H,ai,ak,b,as,K,a,u,G,_,U)
return function(h,k)local f,p=a.person,u.Cities()[h]if f.cash<k.price then return false,b('¯  ')..a.dollars(k.price-f.cash)..'.'end
return H.tx(function()f.cash=f.cash-k.price
local ey=U((ai.monthlyRoomRent(p)or 40)*k.h[2])
local an={}for e in pairs(k.h[5])do an[e]=1 end
local bc={cond=k.cond,upkeep=G(4,U(ey*0.18)),tenant=false,rentRate=ey,tp=k.tp,f=k.h[2],up=an}a.Home.rooms(bc,k.shape)for z,s in pairs(a.Owner.notice(h))do if s~=true and s.key==k.key then bc.at=z end end
a.estate=ak.addProp(h,bc)if bc.at then a.Town.own[h]=a.Town.own[h]or{};a.Town.own[h][bc.at]={k='home'};a.Town.touch()end
as.sold[k.key]=_()a.log(b('˝'),K(k.h[1])..', '..u.title(p)..b('fÀUEB')..a.dollars(k.price)..'.')
return true
end)end
end,
[60]=function(b,as,K,a,u,dn)
return function()local h,f=u.S(a.hero),a.person
local p=h and u.Cities()[h]if not p or p.ghost then a.screen='map';return end
a.header(b('–ñZ¡Î‰Í'),u.title(p)..b(' ¬∑ ¡ ')..a.dollars(f.cash)..b('„RVCTh[˘'))
local M=as.homes(h)if#M==0 then a.wrap(b('˜dRœE…‰ÍˆGÏMCL’Ë[˘.'),84,444,26)end
local g,n=a.pager(632,#M,4)for e=g,n do
local k=M[e]local c=70+(e-g)*138
a.card(8,c,464,132)
dn(14,c+84,k.shape,k.h[4])a.bold(104,c+8,K(k.h[1]),250,20)a.bold(356,c+8,a.dollars(k.price),108,20,true)a.text(104,c+34,b(' ')..k.rooms..(#k.shape>1 and b(', —ç ')..#k.shape or'')..b('„W·G')..k.cond..'/10'..(k.h[4]and b(' ¬∑ ')or''),356,17)
a.text(104,c+56,K(k.h[7]),356,16)local d={}for L,aq in ipairs(a.Home and a.Home.UP or{})do if k.h[5][aq[1]]then d[#d+1]=a.lower(a.Home.upName(aq,h))end end
for L,aq in ipairs(a.Home and a.Home.ROOMS or{})do if k.h[5][aq[1]]then d[#d+1]=a.lower(K(aq[2]))end end
a.text(18,c+94,#d>0 and b('C√f')..table.concat(d,', ')or k.cond<4 and b('ÔUÕÁhtu')or'',326,16)
a.btn(352,c+80,112,46,b('˛'),function()a.confirm(b('˛: ')..K(k.h[1])..'?',b('–¶ ')..a.dollars(k.price)..b('F·&C')..k.cond..b('/10. –£  ')..a.dollars(f.cash)..'.',function()
local Q,F=as.buyHome(h,k);if Q then a.screen='estate'else a.err=F end
end,b('˛'))end)end
a.bottom(a.go('housing'))end
end,
[61]=function(H,ak,b,as,fa,a,u,dn,G,U)
return function()local s,h=a.Home.target()if not s then a.screen=u.S(a.hero)and'housing'or'map';return end
local f,p=a.person,u.Cities()[h]
local an=s.up or{}local ej=s==ak.ownedHome[h]and f.housing=='own'a.header(as.homeName(s),u.title(p)..b('„W·&C')..s.cond..'/10 ¬∑ '..fa(s.cond))a.card(8,72,464,96)dn(14,160,a.Home.shape(s),as.hasYard(s))
a.text(116,82,b('˜~L&C$')..G(1,U(s.upkeep/4))..b('PR+Sˆ'),348,18)a.text(116,108,b('¿H»ÊﬂB')..a.dollars(ak.homeValue(h,s)),348,18)a.bold(116,134,s.tenant and(s.cond>=3 and b('˝ $')..ak.rentIncome(s,p)..b('PR+Sˆ')or b('–ñZ˘VRN:RU tu'))or ej and b('–ó  ¡')or b('¿'),348,19)
a.bold(16,182,b('˛ pKN['),448,19)local function dv(c,bA,dq,dJ,bO)a.card(8,c,464,58,bO)if bA then a.box(11,c+3,458,52);a.box(12,c+4,456,50)end
a.bold(20,c+6,(bA and'‚óè 'or'')..dq,440,19)a.text(20,c+32,dJ,440,16)end
dv(210,ej,b('–ñ  '),b(' : +75 ,  -8  '),function()if a.Home.ownRooms(s)==0 then a.err=b('ıC^QWÍŒFj^ IœG˙y~MCXÕ ~Ô.');return end
H.tx(function()ak.moveInto(h,s)end)end)dv(274,s.tenant and s.mode==nil,b('˜ˆ '),'$'..ak.rentIncome(s,p,'family')..b('PR+SˆF]WKŒ'),function()if s.cond<3 then a.err=b('˜=JBtufXÕ 3/10.');return end
H.tx(function()s.tenant,s.mode=true,nil;ak.syncHousing()end)if f.housing=='none'then a.err=b('˜Í]G–¢LIjWj^RUﬁYf˚–ìC¸.')end
end)local da=a.Home.roomIncome(s,p)dv(338,s.tenant and s.mode~=nil,b('˜Íˆ*E^Qj'),da>0 and('$'..da..b('PR+SˆF^QrWÍf')..a.Home.count(s,'rent')+a.Home.count(s,'dorm')+a.Home.count(s,'shop')+a.Home.count(s,'plant'))or b('=JBX+MCK —çw^Q'),function()
if s.cond<3 then a.err=b('˜=JBtufXÕ 3/10.');return end
local function bA()H.tx(function()s.tenant,s.mode=true,'rooms';ak.syncHousing()end)end
if da>0 then bA()else
local r,aQ,a2=a.Home.allLet(s,'rent')
a.confirm(b('¿L+S»C^QrWÍ?'),b('˛: ')..r..b(', ˘ ')..a.dollars(aQ)..b('G¿E~]hËÊﬂU«I ˚˛^Q¸.'),function()if a2()then bA()end end,b('¿L+SQ'))
end
end)a.btn(8,408,228,56,b('–† $')..ak.repairCost(h,s)..' (+1)',function()local l=ak.repairCost(h,s)if s.cond>=10 then a.err=b('ı¡P XŸ^W·&.');return end
if f.cash<l then a.err=b('¯CQN@Uœ.');return end
H.tx(function()f.cash=f.cash-l;s.cond=s.cond+1;s.wear=0 end)end)a.btn(244,408,228,56,b('˛')..': '..a.Home.total(s),a.go('home_up'))if not an.furn then a.btn(8,470,464,52,b('–ú  ˘ ¬∑ $22 ( +20%)'),function()a.Home.buildKey('furn')end)
else a.text(16,484,b('–ú  ˘ :  +20%.'),448,18)end
a.btn(8,530,464,52,b('¿H»B')..a.dollars(ak.homeValue(h,s)),function()local R=ak.homeValue(h,s)a.confirm(b('¿?'),as.homeName(s)..b('G€rMC')..a.dollars(R)..b('GıL‘ISÀRS.'),function()
H.tx(function()f.cash=f.cash+R;ak.removeProp(h,s);a.estate=nil;a.log(b('˝'),as.homeName(s)..', '..u.title(p)..b(':*H◊EB')..a.dollars(R)..'.')end)a.open('housing',2)end,b('¿'))end)a.wrap(b('–óBTCZ¡WÒ*LÿEL‘ $4RJ⁄BË[˘G¿QBOD¡WW·&tFXUtF~hAN^.'),594,444,22,4)
a.bottom(function()a.open('housing',2)end)end
end,
[62]=function(aa,A,bE,Z)
return function(d,t,p,i,o,dw)A({d+9,i-27,d+7,i-31,d+10,i-34,d+8,i-38})Z(d+6,i-25,9,4);aa(d+2,i-20,17,20);Z(d+6,i-12,9,7);A({d+4,i-16,d+17,i-16})if dw and t>50 then aa(d+21,i-33,13,33);A({d+21,i-22,d+34,i-22});Z(d+23,i-19,2,6);d,t=d+14,t-14 end
local m=d+24
if t>44 then A({m,i,m,i-13,m-2,i-13,d+t-3,i-13,d+t-3,i-14,m-2,i-14,m-2,i-13});A({d+t-6,i-13,d+t-6,i});bE(m+7,i-17,2);aa(m+13,i-19,4,5)end
local c=p+15
for e=0,2 do aa(d+t-8-e*7,c-6-e%2*2,4,6+e%2*2)end
A({d+t-26,c,d+t-2,c,d+t-2,c+1,d+t-26,c+1})
end
end,
[63]=function(a,D,aa,J,A,cq,f7,bR,b7)
return function(d,t,p,i,o)if t>60 then
if a.year>=1955 then aa(d+t-17,i-20,15,12);aa(d+t-15,i-18,9,8);A({d+t-10,i-20,d+t-14,i-28,d+t-10,i-20,d+t-5,i-27})else aa(d+t-16,i-20,14,12);bR(d+t-14,i-18,10,8,2)end
A({d+t-15,i-8,d+t-15,i,d+t-15,i-8,d+t-4,i-8,d+t-4,i})
end
cq(d+16,i-2,true)local n=J(t-8,42)aa(d+2,i-14,5,12);aa(d+n-2,i-14,5,12);aa(d+7,i-9,n-9,6);b7(d+8,i-19,n-11,9,5);aa(d+7,i-20,n-9,12)A({d+4,i-2,d+4,i});A({d+n,i-2,d+n,i})f7(d+D(t/2)-10,p+8,20,13)end
end,
[64]=function(D,aa,G,A,cq)
return function(d,t,p,i,o)
local n=t>52 and t-22 or t-4
if t>52 then cq(d+t-11,i-1,true);aa(d+t-17,i-10,12,9);A({d+t-18,i-10,d+t-18,i-22,d+t-15,i-22,d+t-15,i-10})end
local r=G(3,D((i-p-10)/13))for e=0,r-1 do
local c=i-2-e*13
local f,aM,m={},false,d+4
while m<d+n-2 do
local s=7+(m*7+e*5+o)%4
if(m+e)%11~=0 then for ag=0,1 do local g,w=c,c-s;if aM then g,w=w,g end;aM=not aM;f[#f+1]=m+ag;f[#f+1]=g;f[#f+1]=m+ag;f[#f+1]=w end end
m=m+3
end
A(f);A({d+2,c+1,d+n,c+1})end
A({d+2,i,d+2,i-r*13,d+n,i-r*13,d+n,i,d+n-1,i,d+n-1,i-r*13})end
end,
[65]=function(aa,J,A,Z)
return function(d,t,p,i,o)
local n=J(t-4,48)Z(d+8,i-22,10,5);A({d+13,i-22,d+13,i-27,d+9,i-27,d+17,i-27});aa(d+n-16,i-23,11,6)Z(d+2,i-17,n,3);Z(d+5,i-14,3,14);Z(d+n-4,i-14,3,14);A({d+8,i-5,d+n-4,i-5})local c=p+10
A({d+6,c,d+20,c+4,d+20,c+9,d+18,c+7,d+16,c+8,d+14,c+6,d+12,c+7,d+10,c+5,d+8,c+5,d+6,c})
Z(d+25,c,8,4);A({d+28,c+4,d+28,c+14,d+29,c+14,d+29,c+4});A({d+38,c,d+38,c+8,d+36,c+13,d+40,c+13,d+39,c+8,d+39,c})end
end,
[66]=function(aB,D,aa,J,A,Z)
return function(d,t,p,i,o)local n=J(t-16,36)for e=0,5 do local m=d+3+e*n/5;A({m,i-4,m,i-20})end
A({d+2,i-20,d+3+n,i-20,d+3+n,i,d+3+n,i-4,d+2,i-4,d+2,i,d+2,i-20});Z(d+5,i-9,n-4,4)
aa(d+t-9,i-7,7,7);aa(d+t-8,i-14,6,6);aB(d+t-14,i-3,3)local l=d+D(n/2)A({l,p,l,p+8,l-12,p+10,l-12,p+15,l-14,p+18,l-10,p+18,l-12,p+15,l-12,p+10,l,p+8,l,p+17,l-2,p+20,l+2,p+20,l,p+17,l,p+8,l+12,p+10,l+12,p+15,l+10,p+18,l+14,p+18,l+12,p+15})
end
end,
[67]=function(aB,D,aa,J,A,cq,Z)
return function(d,t,p,i,o)A({d+9,i-25,d+9,p});A({d+11,i-25,d+11,p})for e=0,2 do aB(d+6+e*4,i-24-e%2*2,2)end
Z(d+5,i-11,9,6);aa(d+2,i-21,16,21)for e=0,2 do local m=d+22+e*7;A({m,i-32,m+3,i-36,m,i-40,m+3,i-44,m,i-48})end
local n=J(t-24,44)local m=d+t-n
cq(m+n-12,i-23,true)Z(m+D(n/2),i-23,n-D(n/2),3);Z(m,i-11,n,3)A({m+n-2,i-20,m+n-2,i});A({m+D(n/2)+1,i-20,m+D(n/2)+1,i-11});A({m+2,i-8,m+2,i})
if t>52 then aa(m+5,i-18,9,7);A({m+5,i-15,m+14,i-15});A({m+9,i-18,m+6,i-25,m+9,i-18,m+9,i-27,m+9,i-18,m+13,i-25})end
end
end,
[68]=function(aB,D,aa,aJ,J,A,bE,Z)
return function(d,t,p,i,o)local n=J(t-4,66)local g=d+2
aB(g+D(n*0.22),i-5,5);aB(g+D(n*0.78),i-5,5)A({g+n*0.34,i-17,g+n*0.4,i-25,g+n*0.68,i-25,g+n*0.76,i-17});A({g+n*0.54,i-25,g+n*0.54,i-8})
Z(g+n-3,i-14,3,3);A({g+n*0.46,i-13,g+n*0.5,i-13})A({g,i-7,g,i-15,g+4,i-17,g+n*0.3,i-18,g+n*0.38,i-27,g+n*0.7,i-27,g+n*0.8,i-18,g+n,i-16,g+n,i-7,g,i-7})aJ({g,i-7,g,i-16,g+n*0.3,i-18,g+n*0.38,i-27,g+n*0.7,i-27,g+n*0.8,i-18,g+n,i-16,g+n,i-7})
bE(d+8,p+11,6);bE(d+8,p+11,3)local c=p+16
for e=0,2 do aa(d+t-9-e*8,c-8,6,8)end
A({d+t-28,c,d+t-2,c,d+t-2,c+1,d+t-28,c+1})end
end,
[69]=function(a,D,aa,aJ,J,A,bE,b7,Z)
return function(d,t,c,s,cR,bN)local aU=34
local g,n=d-9,d+t+9
local bv=J(D(t/2)-4,34)if bN>=3 and a.Home.lit then local f={};for m=0,3 do local au,ba,q=d+t-18+m*8,c-aU-14-m*5,2+m;for e=0,5 do f[#f+1]=au-q*math.cos(e*1.05);f[#f+1]=ba-q*math.sin(e*1.05)end end;A(f)end
aa(d+t-27,c-aU-10,12,4);b7(d+t-21,c-aU-6,5,22,2);aa(d+t-25,c-aU-6,8,24)bE(d+D(t/2),c-15,6);A({d+D(t/2)-6,c-15,d+D(t/2)+6,c-15,d+D(t/2),c-15,d+D(t/2),c-21,d+D(t/2),c-9});aJ({d+D(t/2)-7,c-22,d+D(t/2)+7,c-22,d+D(t/2)+7,c-8,d+D(t/2)-7,c-8})
for e=0,4 do
local bd=c-3-e*7
local bj,ez=g+bv*(c-bd)/aU,n-bv*(c-bd)/aU
local f,m={bj,bd},bj+(e%2)*5
while m<ez-4 do f[#f+1]=m;f[#f+1]=bd;f[#f+1]=m;f[#f+1]=bd-4;f[#f+1]=m;f[#f+1]=bd;m=m+9 end
f[#f+1]=ez;f[#f+1]=bd
A(f)end
Z(g-2,c-2,n-g+5,3)A({g,c,g+bv,c-aU,n-bv,c-aU,n,c});A({g+bv,c-aU-1,n-bv,c-aU-1})
aJ({g,c,g+bv,c-aU,n-bv,c-aU,n,c})end
end,
[70]=function(P,eV,aR,ab,a,D,fN,ds,aJ,J,A,ge,b7,Z,ar)
return function(s,h,eb,bt)local q,bW,S,af,aA,dS=ds(s)local an=s.up or{}local dw=a.modernTown(h)and a.year>=1950
ab.begin(0,84,479,424,1,0,0,P)ab.at(0,0)local cR=D((s.rentRate or 7)*13+(s.tp or 0)*7)
if eb then eb(q,S,af,aA)end
for j=#q,1,-1 do
local al=P-(j-1)*af
local W=al-af
for l,e in ipairs(q[j])do
local d=aA+(l-1)*S
local o=cR+j*5+l*3
if an.power then if e~='nursery'and e~='shop'and e~='books'then fN(d+D(S/2)+(e=='living'and 24 or e=='office'and 22 or 0),W+4,3)end end
if s.cond<5 then local m=d+8+o*7%(S-24);A({m,W+4,m+5,W+12,m+1,W+18,m+7,W+27,m+4,W+34});A({m+5,W+12,m+11,W+15})end
eV[e](d+5,S-9,W+4,al-5,o,dw)if an.stove and e~='kitchen'and e~='plant'and a.modernTown(h)and S>70 then b7(d+S-17,al-14,11,8,2);A({d+S-17,al-14,d+S-6,al-14,d+S-6,al-6,d+S-17,al-6,d+S-17,al-14})end
local f={}for m=0,D((S-8)/7)do local g=d+4+m*7;for L,R in ipairs({g,al-4,g+3,al-1,g+3,al-4})do f[#f+1]=R end end
A(f)if bt then bt(d,W,S,af,j,l)end
Z(d-(l==1 and 2 or 1),W,l==1 and 5 or 3,af)if l==#q[j]then Z(d+S-2,W,5,af)end
Z(d-2,al-1,S+5,3)
if j==#q or l>#q[j+1]then Z(d-2,W-1,S+5,4)end
aJ({d,W,d+S,W,d+S,al,d,al})end
local bk=q[j+1]and#q[j+1]or 0
if j<#q and#q[j]>bk then
local g,n=aA+bk*S+4,aA+#q[j]*S
local f={}for m=0,D((n-g)/8)do local R=g+m*8;for L,t in ipairs({R,W-2,R,W-13,J(n,R+8),W-13,R,W-13,R,W-11,J(n,R+8),W-11,R,W-11,R,W-2})do f[#f+1]=t end end
A(f)end
end
local gn=P-#q*af
if dS then
aR.lit=true
ge(aA,#q[#q]*S,gn,0,cR,s.cond)if an.garden then for e=0,11 do local d=70+e*31;A({d,P+14,d,P+9,d-4,P+6,d,P+9,d+4,P+6,d,P+9,d,P+5})end;A({60,P+15,420,P+15})end
if an.garden then ar(60,0,46);ar(24,0,58)else ar(30,0,60);ar(54,0,40,true)end
ar(452,0,64,true);ar(430,0,44,true)if an.power then A({400,P,400,P-150,402,P-150,402,P,402,P-142,390,P-142,413,P-142});A({413,P-142,440,P-132,479,P-136})end
A({30,128,36,120,46,121,52,114,64,116,70,122,80,122,84,128,30,128});A({396,108,401,104,406,108,411,104,416,108});A({424,118,428,115,432,118,436,115,440,118})else
local c=P-af
for ec=0,4 do
local i=P-ec*af
for e=0,9 do
local d=8+e*47
if i-af>60 then
if(e*3+ec+cR)%4==0 then b7(d+12,i-af+14,24,af-34,3)end
A({d+24,i-20,d+24,i-af+14,d+24,i-af+26,d+12,i-af+26,d+36,i-af+26});A({d+12,i-af+14,d+36,i-af+14,d+36,i-20,d+12,i-20,d+12,i-af+14});A({d+9,i-19,d+39,i-19})end
end
A({2,i,477,i});A({2,i-3,477,i-3})
end
A({2,P,2,84});A({477,P,477,84})end
A({0,P+1,479,P+1});A({0,P+2,479,P+2})ab.hatch(0,P+4,479,P+4,470,P+18,-9,P+18,9)return ab.tidy(16)end
end,
[71]=function(a,D,G,J)
return function(d,c,ad,dS)local bB=a.oy
c=c+bB;a.oy=0
local bW=0
for L,r in ipairs(ad)do bW=G(bW,r)end
local S,bK=J(20,D(80/bW)),J(18,D(46/#ad))if not dS then
a.box(d+8,c-62,68,62);for q=0,3 do for l=0,3 do if not(q==1 and l<#ad+bW-1)then a.box(d+15+l*15,c-56+q*15,8,9)else a.ink(d+15+l*15,c-56+q*15,8,9)end end end
a.oy=bB;return
end
local aA=d+42-D(bW*S/2)
for j,r in ipairs(ad)do
a.box(aA,c-j*bK,r*S,bK+1)for l=1,r do if j==1 and l==1 then a.ink(aA+D(S/2)-3,c-bK+5,6,bK-5)else a.ink(aA+(l-1)*S+D(S/2)-3,c-j*bK+5,6,G(4,bK-10))end end
local bk=ad[j+1]or 0
if r>bk then
local g,n,bd=aA+bk*S-3,aA+r*S+3,c-j*bK
local f,aM={},false
for e=0,bk==0 and 12 or 2 do local bj,q=g+e,n-e;if bj>q then break end;if aM then bj,q=q,bj end;aM=not aM;f[#f+1]=bj;f[#f+1]=bd-e;f[#f+1]=q;f[#f+1]=bd-e end
if a.g.polyline then a.g:polyline(f)end
end
end
a.line(d,c,d+84,c)a.oy=bB
end
end,
[72]=function(Y,cc,N,e9,a,am)
return function(j)if j.r then return j.r end
local r,q=am(j.level or 1,1,5),{{}}if j.fmt==9 then q={{'bread1','ware1','show'},{'wear1','shoes1','office'}}
elseif Y.retail(j)then
local bg=e9[j.prof or 1]if bg=='tech'and a.year<1925 or j.fmt==1 and bg=='furn'then bg='ware'end
q[1][1]=bg.. 1
for L,y in ipairs(cc)do if#q[1]<r and y[1]~=bg and y[7]==1 then q[1][#q[1]+1]=y[1].. 1 end end
else for e=1,r do q[1][e]=({'a','b','c','a','b'})[e].. 1 end end
j.r=q
if not Y.retail(j)then j.ext=j.ext or r-1 end
N.sync(j)return q
end
end,
[73]=function(Y,aW,N,a,u,aS,G,J,U,bn)
return function(j)local q=N.rooms(j)local p=u.Cities()[j.cid]local aG=p and p.class or 1
if j.st and j.st.y==a.year and j.st.cl==aG then return j.st end
local y,dZ=Y.FORMATS[j.fmt],N.gears(j)local o={y=a.year,cl=aG,slots=0,cap=0,dem=0,val=0,n=0,kinds=0,wear=0,total=0}
local bS,c4={},{}for L,T in ipairs(q)do for L,w in ipairs(T)do
local e,i=bn(w)o.total=o.total+1
if N.works(e)then
local m,b1=dZ[i]or dZ[1],aW[e]o.n=o.n+1
bS[e]=(bS[e]or 0)+1
if bS[e]==1 then o.kinds=o.kinds+1 end
local aZ=y[5]*y[6]*m[2]o.slots=o.slots+G(1,aS(y[5]*m[1]))
o.cap=o.cap+aZ
local bF=aZ*m[4]*G(0.35,1-0.09*(o.n-1))*(bS[e]>1 and(b1 and 0.6 or 0.9)or 1)if b1 then bF=bF*b1[6]*(aG<b1[7]and 0.5 or 1)end
o.dem=o.dem+bF
o.val=o.val+aZ*(m[3]+(b1 and b1[5]or 0))o.wear=o.wear+m[5]else c4[e]=(c4[e]or 0)+1 end
end end
local function g(e,F)return J(c4[e]or 0,F)end
o.val=U(o.val/G(1,o.cap))+(Y.retail(j)and 0 or(o.kinds-1))+g('lab',2)o.dem=o.dem*(1+0.08*g('show',2)+0.05*g('dock',1))o.work=1+0.06*g('canteen',1)o.calm=1-0.33*g('canteen',1)o.wear=o.wear/G(1,o.n)*(g('fix',1)>0 and 0.5 or 1)
o.raw=1-0.05*g('store',2)o.del=g('dock',1)>0 and 0.5 or 1
o.power=g('power',1)>0
o.order=2*g('office',2)o.teams=Y.retail(j)and aS(o.n/3)or o.n
o.keep=G(0,o.total-1)*G(1,U(y[11]*0.25))j.st=o
return o
end
end,
[74]=function(ao,aW,b,N,a,dI,bn)
return function(j,g,l,e)local T=N.rooms(j)[g]if not T or not T[l]or not(N.works(e)or ao[e])then return false end
local eM=bn(T[l])if eM==e then return false end
if aW[e]and aW[e][8]and a.year<aW[e][8]then a.err=b('–¢⁄Eˇ¡RC‰ÍˆG¿~ÊMCE')..aW[e][8]..b(' .');return false end
if N.works(eM)and not N.works(e)and N.stats(j).n<=1 then a.err=b('–≠wK+C√FCSEsOQ N.');return false end
return dI(j,N.roomCost(j,e),function()T[l]=N.works(e)and e.. 1 or e end)
end
end,
[75]=function(H,Y,b,N,K,a,c1,aS,bD)
return function(x,V)local j=c1.firm(x.fid)if not j or not j.b and not N.canAdd(j,x.fl)then return false end
local aC=V.crew and x.mat or V.first
if bD(j)<aC then return false,b('¯ ')..a.dollars(aC)..'.'end
if V.crew and V.crew>(j.workers or 0)-c1.away(j)then return false,b('˜y~Œ ORN.')end
return H.tx(function()Y.payFrom(j,aC)
local k={k='shop',f=j.id,fl=x.fl,mw=x.mw}if V.crew then k.cw={f=j.id,n=V.crew};k.w=c1.crewWeeks(x.mw,V.crew)else local cr=V.price-V.first;k.w=V.weeks;k.ct={n=K(V.name),p=V.pace or V.n,r=cr,q=aS(cr/V.weeks),d=V.late,s=V.scam,e=V.early,t=V.weeks}end
j.b=k
a.log(b('˜'),j.name..b(':RQBzDHTF+Sf')..k.w..'.')return true
end)end
end,
[76]=function(Y,cc,eW,N,e7,ga,bn)
return function(j)local q=N.rooms(j)if N.total(j)>=N.limit(j)then return false end
local bi={}for L,T in ipairs(q)do for L,w in ipairs(T)do bi[bn(w)]=true end end
local e=not bi.a and'a'or not bi.b and'b'or not bi.c and'c'or'a'
if Y.retail(j)then e='bread';for L,y in ipairs(cc)do if not bi[y[1]]and y[7]==1 then e=y[1];break end end end
for g=1,eW do if g==#q+1 or q[g]and#q[g]<(g==1 and e7 or#q[g-1])then ga(j,g,e.. 1);return true end end
end
end,
[77]=function(D,aa,aJ,G,J,A,bE,U,Z)
return function(j,d,t,c,f8)if f8 then
local r=G(1,U(t/45))
local o=t/r
local s=d+t-20
Z(s,c-60,11,60);Z(s-2,c-62,15,3)if j.cond>0 and not j.conserved then for e=0,2 do bE(s+10+e*9,c-66-e*5,4+e)end end
aJ({s-2,c-62,s+13,c-62,s+13,c,s-2,c})for e=0,r-1 do
local g=d+e*o
A({g,c,g,c-22,g+o,c,g,c});for m=1,3 do A({g+3,c-3-m*4,g+o*(1-(3+m*4)/22)-3,c-3-m*4})end
A({g+1,c-22,g+1,c});aJ({g,c,g,c-22,g+o,c})end
Z(d-4,c-2,t+8,4)else
local n=J(t+6,150)local g=d+D((t-n)/2)aa(g,c-30,n,20);aa(g+2,c-28,n-4,16);A({g+10,c-10,g+10,c-4});A({g+n-10,c-10,g+n-10,c-4})Z(d-5,c-4,t+10,5);A({d-2,c-7,d+t+2,c-7})
end
end
end,
[78]=function(P,Y,aW,ab,eZ,d_,bI,e4,O,aB,D,aa,ds,aJ,A,bR,dG,Z,bn,gl)
return function(j)local q,bW,S,af,aA=ds(j)local dH=Y.retail(j)ab.begin(0,84,479,424,1,0,0,P)ab.at(0,0)for g=#q,1,-1 do
local al=P-(g-1)*af
local W=al-af
for l,w in ipairs(q[g])do
local d,e,r=aA+(l-1)*S,bn(w)local o=j.id*3+g*5+l*3
local v,t,p,i=d+5,S-9,W+4,al-5
if j.cond<5 then local m=d+8+o*7%(S-24);A({m,W+4,m+5,W+12,m+1,W+18,m+7,W+27})end
if d_[e]then
local ee=eZ[j.prof or 1][d_[e]]if r==1 then bI[1][j.prof or 1](v,t,p,i)elseif r==4 then bI[4](v,t,p,i,j.prof,ee)else bI[r](v,t,p,i,j.prof)end
if af>60 then dG(v+t-(r==4 and 30 or 44),r==4 and 14 or 44,p+18,ee,r==4 and 0 or 3,0)end
elseif aW[e]then
O[r](v,t,p,i,aW[e][3])if r<3 then if af>58 then dG(v,t,p+14,aW[e][3],9,o);end;dG(v,t,p+(af>58 and 29 or 14),aW[e][3],9,o+2)end
else e4[e](v,t,p,i,o)end
if not dH then A({d+4,al-4,d+S-4,al-4})else local f={};for m=0,D((S-8)/8)do local R=d+4+m*8;for L,dT in ipairs({R,al-4,R,al-1,R,al-4})do f[#f+1]=dT end end;A(f)end
Z(d-(l==1 and 2 or 1),W,l==1 and 5 or 3,af)if l==#q[g]then Z(d+S-2,W,5,af)end
Z(d-2,al-1,S+5,3)if g==#q or l>#q[g+1]then Z(d-2,W-1,S+5,4)end
aJ({d,W,d+S,W,d+S,al,d,al})end
local bk=q[g+1]and#q[g+1]or 0
if g<#q and#q[g]>bk then local f,n=aA+bk*S+4,aA+#q[g]*S;A({f,W-9,n,W-9,n,W-2});A({f,W-5,n,W-5})end
end
gl(j,aA,#q[#q]*S,P-#q*af,not dH)if j.b then
local r=j.b.fl
local d=aA+#(q[r]or{})*S+6
local c=P-(r-1)*af
if d+46<478 then A({d,c,d,c-56});A({d+40,c,d+40,c-56});for e=1,3 do A({d-3,c-e*17,d+43,c-e*17})end;A({d,c,d+40,c-17,d,c-34,d+40,c-51});Z(d+8,c-22,16,4)end
end
A({14,P,14,P-62,24,P-66,24,P-62})ab.tree(466,0,52)if aA>70 then if dH then ab.tree(44,0,46,true)else local i=P;aB(28,i-4,4);aB(58,i-4,4);aa(38,i-26,28,18);bR(39,i-25,26,16,6);A({20,i-5,20,i-14,25,i-22,37,i-22,37,i-5,20,i-5})end end
A({0,P+1,479,P+1});A({0,P+2,479,P+2})ab.hatch(0,P+4,479,P+4,470,P+18,-9,P+18,9)return ab.tidy(16)end
end,
[79]=function(ao,Y,cc,eX,b,N,e5,K,a,u,D,bD,U,gg,bn)
return function()local j=gg()if not j then a.screen='business';return end
local T=N.rooms(j)[N.f]local w=T and T[N.c]if not w then a.screen='plant';return end
local X,i=bn(w)local bt=a.go('plant')if N.mode=='gear'and N.works(X)then
a.header(b('˙'),N.name(j,X))local c=78
for r,m in ipairs(N.gears(j))do
local fP=a.year<m[7]a.card(8,c,464,116)a.bold(18,c+8,N.gearName(j,r),440,20)local az=U((m[2]-1)*100)local p={}if az~=0 then p[#p+1]=b(' ')..(az>0 and'+'or'')..az..'%'end
if m[1]<1 then p[#p+1]=b('ˆPÿCU')end
if m[3]>0 then p[#p+1]=b('˘ +$')..m[3]end
if m[4]>1 then p[#p+1]=b(' +')..U((m[4]-1)*100)..'%'end
if m[5]>1 and#p<3 then p[#p+1]=b(' ')end
a.wrap(#p>0 and a.upper(table.concat(p,', '))..'.'or b('˝¡EA‰DG–õ^Q[Rt.'),c+34,440,18,2)if r==i then a.text(18,c+84,b('˜ '),440,18)elseif fP then a.text(18,c+84,b('¿  ')..m[7]..b(' '),440,18)
else a.btn(264,c+70,200,42,b('˛ ¬∑ ')..a.dollars(N.gearCost(j,r)),function()if N.setGear(j,N.f,N.c,r)then a.screen='plant'end end)end
c=c+124
end
a.wrap(b('˜HCyiV&C¡Î^G¿Q«  T@SFK^ ›ST.'),c+4,444,21,2)
a.bottom(bt);return
end
a.header(b('–ßwÃIN?'),b('TBAS¡f')..a.dollars(bD(j)))local M={}if Y.retail(j)then for L,y in ipairs(cc)do M[#M+1]={y[1],y[8]and a.year<y[8]and b(' ')..y[8]..b(' ')or(u.Cities()[j.cid].class or 1)<y[7]and b('eËJ')or y[5]>0 and b('eC∆$')..y[5]or b('L‘ T@U')}end
else for L,e in ipairs({'a','b','c'})do M[#M+1]={e,b('˘')}end end
for L,e in ipairs(Y.retail(j)and e5 or eX)do M[#M+1]={e,K(ao[e][3])}end
for ag,y in ipairs(M)do
local d,c=8+(ag-1)%2*234,76+D((ag-1)/2)*67
a.card(d,c,230,61,function()if y[1]==X or N.setRoom(j,N.f,N.c,y[1])then a.screen='plant'end end)
a.bold(d+10,c+7,N.name(j,y[1]),212,18)a.text(d+10,c+34,(y[1]==X and b('')or a.dollars(N.roomCost(j,y[1])))..' ¬∑ '..y[2],212,16)end
a.bottom(bt)end
end,
[80]=function(D,G,J,A)
return function(f,gi,cp,bh)
local dt,dm=1e9,-1e9
for e=2,#f,2 do dt=J(dt,f[e]);dm=G(dm,f[e])end
local av,aM,d7={},false,0
local function az()if#av>=4 then A(av)end;av={}end
for c=D(dt)+1,D(dm),gi do
local bq,r={},#f
for e=1,r,2 do
local g,n,l,y=f[e],f[e+1],f[e+2]or f[1],f[e+3]or f[2]
if(n<=c)~=(y<=c)then bq[#bq+1]=g+(l-g)*(c-n)/(y-n)end
end
table.sort(bq)if#bq~=d7 then az()end
d7=#bq
for e=1,#bq-1,2 do
local g,n=bq[e],bq[e+1]if cp then g=g+(n-g)*(1-cp)*(1+(c*7%5-2)*0.12);if bh then n=n-(n-g)*bh end end
if n-g>=1 then
if aM then g,n=n,g end;aM=not aM
if#bq>2 then A({g,c,n,c})else local F=#av;av[F+1],av[F+2],av[F+3],av[F+4]=g,c,n,c end
end
end
end
az()end
end,
[81]=function(aB,eh,G,J,A,ad)
return function(d,i,s,k)k=k or{}local e=s/100
local function v(g)return d+g*e end
local function B(n)return i-n*e end
local y,bM=k.face or 1,k.coat or 1
local cC=k.arms or{15,46,-15,46}local function ew(dL,b4,I,X)local eo,ep=(dL+b4)/2+(b4>=dL and 3 or-3),(74+I)/2-5
aB(v(b4),B(I),G(1,3.4*e),2);eh(v(eo),B(ep),3.8*e,v(b4),B(I),3*e,X);eh(v(dL),B(73),4.8*e,v(eo),B(ep),4*e,X)end
if k.hold then k.hold(v,B,e)end
ew(9*y,cC[1]*y,cC[2],bM)local I=89
if k.hat=='cap'then ad({v(-8),B(I+3),v(-7),B(I+9),v(0),B(I+11),v(7),B(I+9),v(8),B(I+4),v(8+5*y),B(I+3),v(-8+5*J(0,y)),B(I+3)},1)elseif k.hat=='bowler'then ad({v(-12),B(I+3),v(12),B(I+3),v(12),B(I+5),v(7),B(I+5),v(6),B(I+11),v(-6),B(I+11),v(-7),B(I+5),v(-12),B(I+5)},1)
elseif k.hat=='top'then ad({v(-12),B(I+3),v(12),B(I+3),v(12),B(I+5),v(7),B(I+5),v(7),B(I+18),v(-7),B(I+18),v(-7),B(I+5),v(-12),B(I+5)},1)elseif k.hat=='helm'then ad({v(-9),B(I+2),v(9),B(I+2),v(8),B(I+8),v(1),B(I+12),v(0),B(I+16),v(-1),B(I+12),v(-8),B(I+8)},3)
elseif k.hat=='scarf'then ad({v(-8),B(I-8),v(-9),B(I+4),v(0),B(I+10),v(9),B(I+4),v(8),B(I-8),v(5),B(I-2),v(5),B(I+3),v(-5),B(I+3),v(-5),B(I-2)},4)elseif k.fem then ad({v(-9),B(I-6),v(-9),B(I+5),v(-3),B(I+10),v(4),B(I+10),v(9),B(I+5),v(9),B(I-6),v(6),B(I-2),v(5),B(I+4),v(-5),B(I+4),v(-6),B(I-2)},1)
else ad({v(-8),B(I),v(-7),B(I+7),v(0),B(I+10),v(7),B(I+7),v(8),B(I),v(5),B(I+4),v(-5),B(I+4)},1)end
if k.back then aB(v(0),B(I),7.4*e,1)else
if s>=60 then A({v(2*y-3),B(I),v(2*y-1),B(I)});A({v(2*y+2),B(I),v(2*y+4),B(I)});A({v(2*y),B(I-4),v(2*y+3),B(I-4)})end
aB(v(0),B(I),7.4*e,2,8*e)end
if bM~=2 and s>=56 and not k.back then ad({v(-3),B(80),v(3),B(80),v(1),B(66),v(0),B(64)},2)end
if k.belt then ad({v(-9),B(53),v(9),B(53),v(9),B(50),v(-9),B(50)},bM==1 and 2 or 1)end
if k.fem then ad({v(-9),B(78),v(9),B(78),v(8),B(60),v(15),B(16),v(-15),B(16),v(-8),B(60)},bM)
else ad({v(-10),B(78),v(10),B(78),v(11),B(60),v(11),B(44),v(-11),B(44),v(-11),B(60)},bM)end
local fR=k.legs or(bM==1 and 4 or 1)local bo=k.step and 7 or 0
for o=-1,1,2 do local aN=o*(5+bo)ad({v(aN-3),B(3),v(aN+3+4*G(0,y)),B(3),v(aN+3+4*G(0,y)),B(0),v(aN-3-4*G(0,-y)),B(0),v(aN-3-4*G(0,-y)),B(3)},1)
ad({v(o*5-4.4),B(k.fem and 17 or 45),v(o*5+4.4),B(k.fem and 17 or 45),v(aN+3.4),B(3),v(aN-3.4),B(3)},k.fem and 2 or fR)end
ew(-9*y,cC[3]*y,cC[4],bM)end
end,
[82]=function(ab,bf,aJ,A,ad)
return function(d,i,o,aL)local t,y,s,q=o,o*0.6,o*(aL and 0.9 or 0.45),o*0.42
ad({d-t*0.24,i-s*0.2-1,d-t*0.24,i,d-t*0.08,i,d-t*0.08,i-s*(aL and 0.35 or 0.7),d-t*0.24,i-s*(aL and 0.35 or 0.7)},1)
for j=0,aL and 2 or 0 do for e=0,1 do local g,n=d-t*0.5+t*(0.12+e*0.5),i-s*(aL and 0.42+j*0.2 or 0.75);if not(j==0 and e==0 and not aL)then bf(g,n,t*0.16,o*0.13)end end end
bf(d+t*0.2,i-s-q-o*0.16,o*0.1,q*0.7)local g,n,l=d-t*0.56,d+t*0.5,i-s
ad({g,l,g+y*0.35,l-q,n+y*0.1,l-q,n,l},4)
ab.hatch(n,l,n+y*0.5,l-3,n+y*0.5,i-3,n,i,3);A({n,i,n+y*0.5,i-4,n+y*0.5,l-4,n+y*0.1,l-q});aJ({n,i,n+y*0.5,i-4,n+y*0.5,l-4,n+y*0.1,l-q,n,l})bf(d-t*0.5,l,t,s)end
end,
[83]=function(b,e3,a,d3,aB,bu,aJ,A,eu,ad,bl)
return function(bU,gv)local d,c=240,190
e3.show('seal'..bU,60,92,420,290,function()if bU==0 then
for w=-1,1,2 do local g=d+w*40
for e=0,4 do A({g-24,c-46+e*20+w*3,g+24,c-46+e*20+w*3})end
local bP,er=d+w*9,d+w*78
ad({er,c-72+w*4,bP+w*4,c-72-w*4,bP-4,c-50,bP+5,c-30,bP-5,c-8,bP+6,c+14,bP-4,c+36,bP+3,c+66,er,c+70+w*4},w>0 and 3 or 2)
end
return
end
for m=0,5 do A({d-19,c-8+m,d-6,c+8+m,d+22,c-22+m})end
aJ({d-20,c-8,d-6,c+14,d+23,c-22,d+22,c-16});aJ({d-20,c-9,d-5,c+6,d-6,c+14})aB(d,c-2,33,2);aB(d,c-2,37,1)if bU==3 then aB(d,c-2,43,2)end
if bU>=2 then for w=-1,1,2 do for e=0,8 do
local g=eu*(0.42-e*0.12);local au,ba=d+w*bu(g)*60,c-2+bl(g)*60
local aq,R=-bl(g)*w,-bu(g)*-1
local a_,a0=w*(bu(g)*0.55+bl(g)*0.85),bl(g)*0.55-bu(g)*0.85
ad({au,ba,au+a_*9-a0*5,ba+a0*9+a_*5,au+a_*21,ba+a0*21,au+a_*9+a0*5,ba+a0*9-a_*5},w*(aq+R)>0 and 1 or 3,1)
a_,a0=w*(-bu(g)*0.5+bl(g)*0.8),-bl(g)*0.5-bu(g)*0.8
ad({au,ba,au+a_*7-a0*4,ba+a0*7+a_*4,au+a_*15,ba+a0*15,au+a_*7+a0*4,ba+a0*7-a_*4},1,1)end end end
for w=-1,1,2 do ad({d+w*4,c+36,d+w*26,c+30,d+w*40,c+84,d+w*27,c+78,d+w*20,c+90},w>0 and 4 or 2)end
if bU==3 then for e=0,35 do local g=e*eu/18;local q,o=e%2==0 and 92 or 100,e%2==0 and 112 or 106;if bl(g)<0.75 then A({d+bu(g)*q,c+bl(g)*q*0.9,d+bu(g)*o,c+bl(g)*o*0.9})end end end
end)a.bold(10,296-a.oy,gv or b(d3[bU+1][1],d3[bU+1][2]),460,30,true)
end
end,
[84]=function(u,aD,fA,J)
return function(bh,X)local bb=u.Cities()[bh]local M={}for h,p in ipairs(u.Cities())do
if h~=bh and not p.ghost and p.country==bb.country then
local Q=X=='work'and(p.now or 0)>0 or X=='study'and p.services and p.services[2]and p.services[2].open>0
or X=='fair'and p.class>=2 or X=='audit'or X=='aid'if Q then M[#M+1]={h,fA(bh,h)-p.class*(X=='fair'and 14 or 3)+aD(16)}end
end
end
if#M==0 then return nil end
table.sort(M,function(g,n)return g[2]<n[2]end)return M[aD(J(3,#M))][1]
end
end,
[85]=function(cy,a6,b,K,bJ,aX,a,u,D,fL,_)
return function(h,X,cG,fx,dh)local bh=u.S(a.hero)local s=fL(bh,h)aX.cur={c=h,h=bh,k=X,s=_(),e=_()+cG+D(s/20),p=0,n=5+D(cG/2),d=-1,u={},f=dh,m=fx}local ag=cy.current
if ag and not dh then ag.leaveUntil=aX.cur.e+4 end
aX.quiet=true
local Q=bJ.ride(s,'ride',u.Cities()[h].cells[1])aX.quiet=nil
if not Q then aX.cur=nil;return false end
aX.cur.e=_()+cG
if ag and not dh then ag.leaveUntil=aX.cur.e+4 end
a.Items.syncHousing()a.log(b('˛^◊HT'),u.title(u.Cities()[h])..', '..K(a6[X][1])..b(', : ')..cG..'.')
return true
end
end,
[86]=function(eR,H,ai,cy,aF,b,d0,a8,K,aX,a,fc,aD,G,_)
return function(z)local l,g,f=aX.cur,eR[z],a.person
if not l or not aX.away()or l.u[z]then return false end
if _()>l.e then a.err=b('˜HPSFKB^.');return false end
if f.energy<g[3]+4 then a.err=b('¯CQNÕ~HDG¿LUÛ');return false end
if g[6]=='gift'and f.cash<4 then a.err=b('¯ $4.');return false end
if not fc.spend(g[2]*60)then return false end
return H.tx(function()l.u[z]=1
f.energy=G(0,f.energy-g[3])local Q=g[5]==0 or aD(12)<=(f.stats[g[5]]or 5)+2
local aN,dM,bQ=Q and g[6]or g[8],Q and g[7]or g[9],Q and g[4]or 0
local o=K(dM)local fv=cy.current and cy.current.craftId or 11
if aN=='pal'then
local r=ai.mayor({originId=l.c*31+z*7+_()})aF.addContact(r,K(d0[aD(#d0)]),l.c,14)o=o..b(' ¯Vh=^f')..r..'.'elseif aN=='bribe'then
local r=8+aD(10);f.cash=f.cash+r;f.mood=G(0,(f.mood or 60)-8);o=o..' +$'..r..'.'if aD(100)<=25 and a.EduLaw then a.EduLaw.openCase(l.c,b('ı«ÌA‰Ò'),90,14,3);o=o..b(' ı .')end
elseif aN=='gift'then f.cash=f.cash-4;l.g=1
elseif aN then
local w={}for e,R in pairs(aN)do if e=='p'then bQ=R elseif e=='craft'then w.craft={fv,R}else w[e]=R end end
o=o..' '..a8.fx(f,w,{})end
if bQ~=0 then l.p=G(0,l.p+bQ);if bQ>0 then l.d=_()end end
aX.msg=o..(bQ~=0 and b(' ˝: ')..(bQ>0 and'+'or'')..bQ..'.'or'')
return true
end)end
end}