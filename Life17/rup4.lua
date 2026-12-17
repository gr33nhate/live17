return{[1]=function(I,ab,b,a,G,S,eI)
return function()local j=ab.firms[ab.selIdx];local f=a.person
if not j or not f then a.screen='business';return end
a.header(b('˛ '),j.name)a.bold(16,74,b('ı  ')..a.dollars(j.cash)..b('     ')..a.dollars(f.cash),448,22)
a.text(16,112,b('ıÊ÷@S'),448,18)a.text(16,206,b('–ó '),448,18)local aL=ab.size(j)>=40 and 100 or ab.size(j)>=10 and 20 or 1
for A,g in ipairs({50*aL,250*aL,1000*aL})do
local d=8+(A-1)*158
a.btn(d,136,148,56,'+'..a.Purse.short(g),eI(function()return ab.transferCash(j,g)end))
a.btn(d,230,148,56,'-'..a.Purse.short(g),eI(function()return ab.transferCash(j,-g)end))end
local dK=G(0,(j.cash or 0)-(j.reserve or ab.start(j.fmt)))a.btn(8,296,464,58,b('ÏOI¡WÒ sdB¬∑ ')..a.dollars(dK),function()
if dK>0 then ab.transferCash(j,-dK)else a.err=b('˜Ò sdB&œEN.')end
end)a.btn(8,362,228,58,b('–ó: ')..a.Purse.short(j.reserve or ab.start(j.fmt))..'  ‚Ä∫',function()local q=j.reserve or ab.start(j.fmt)
local r=ab.start(j.fmt)I.tx(function()j.reserve=q<r and r or q<r*2 and r*2 or q<r*4 and r*4 or q<r*8 and r*8 or S(r/2)end)end)a.btn(244,362,228,58,b('€~ TˆR+Sˆf')..(j.autoDiv and b('')or b('')),function()I.tx(function()j.autoDiv=not j.autoDiv end)
end)if j.cond>0 and not j.conserved then
a.btn(8,440,464,58,b('–óje÷SE(’ O~VqzŸ)'),function()ab.setConserved(j,true)end)end
local ei=ab.liquidationValue(j)a.btn(8,506,464,62,b('¿H»SE¬∑ ')..a.dollars(ei),function()
a.confirm(b('¿H»S?'),j.name..'. '..b('€rMC')..a.dollars(ei)..b('P√C TGıL”IS.'),function()ab.closeAndSellFirm(ab.selIdx);a.screen='business'
end,b('¿'))end)a.bottom(a.go('business'))end
end,
[2]=function(I,b,C,a,J)
return function(h,cR,fZ,fU)local f=a.person
if not f or cR<=0 or f.cash<cR then return false,b('¯CQNWy~Œ@Uœ')end
if(a.elapsed or 0)<(C.selfBanUntil or 0)then
return false,b('˝DN@yHÁŒhsNÎD')end
if C.bookie and C.bookie.cid==h then
return false,b('ı‡S˘RCDMPWÿhui')
end
return I.tx(function()f.cash=f.cash-cR
for e=#C.bets,1,-1 do if C.bets[e].status~='open'then table.remove(C.bets,e)end end
C.betSeq=(C.betSeq or 0)+1
local ap=C.betSeq
local n={id=ap,cid=h,stake=cR,odds10=fZ or 24,matchDay=fU or((a.elapsed or 0)+(6-J(5,a.weekday()))),
status='open',}C.bets[#C.bets+1]=n
return true,n
end)end
end,
[3]=function(I,b,C,a,S)
return function(n,fF)local f=a.person
if not n or n.status~='open'or not f then return false end
return I.tx(function()local cN=fF
if not cN then
local q=a.rollHero(100)
cN=q<=6 and'cancel'or q<=42 and'win'or'loss'end
if cN=='cancel'then
f.cash=f.cash+n.stake
n.status='cancelled'C.lastBetMsg=b('–ú ¡ -  ‚Äî  $'..n.stake..' ˇ¡.')elseif cN=='win'then
local cL=S(n.stake*n.odds10/10.0)f.cash=f.cash+cL
C.betNet4w=(C.betNet4w or 0)+(cL-n.stake)n.status='won'C.lastBetMsg=b('¿˙–ë–ï˝–ê 2:1! ı +$'..cL..' ( +$'..(cL-n.stake)..')!')
else
C.betNet4w=(C.betNet4w or 0)-n.stake
n.status='lost'C.lastBetMsg=b('¿–†˙–ò–ì–†–´–® 0:2! ˜ -$'..n.stake..'  .')end
return true,n.status
end)end
end,
[4]=function(I,b,C,a)
return function(h,cl,fp)
local f=a.person
local a0=fp or 60
if a.Biz and a.Biz.openNew then
local Q,j=a.Biz.openNew(h,6,a0,cl and b('–ë ')or b('¿~KŒhXJQi'),cl)if not Q then return false,j end
C.bookie={cid=h,licensed=cl and true or false,cash=a0,reserved=0,firmId=j.id}
return true
end
local de=(cl and 60 or 15)+a0
if not f or f.cash<de then return false,b('¯ ')..a.dollars(de)end
return I.tx(function()f.cash=f.cash-de
C.bookie={cid=h,licensed=cl and true or false,cash=a0,reserved=0}return true
end)end
end,
[5]=function(I,b,C,a)
return function(cO,f1,h,b6,gp,es)local f=a.person
if not f or b6<=0 then return false end
local c0=0
for K,l in ipairs(C.contracts)do
if l.status=='active'then
c0=c0+1
if cO=='borrower'and l.role=='borrower'then return false,b('˜[JBÒMC&hDŒ@Y.')end
end
end
if c0>=3 then return false,b('¯CÁC¡@⁄VeWO.')end
if cO=='lender'and f.cash<b6 then return false,b('¯CQN@Uœ@PÍAs')end
return I.tx(function()
if cO=='lender'then f.cash=f.cash-b6 else f.cash=f.cash+b6 end
local ap=C.nextCid;C.nextCid=C.nextCid+1
local l={id=ap,role=cO,party=f1,cid=h,principal=b6,interestAcc=0,wkFee=gp,dueDay=(a.elapsed or 0)+7,
partyCash=es~=nil and es or b6,status='active',}C.contracts[#C.contracts+1]=l
return true,l
end)end
end,
[6]=function(I,b,a,G,J)
return function(l,a6)local f=a.person
if not l or l.status~='active'or a6<=0 then return false end
if l.role=='lender'then
a6=J(a6,l.partyCash or a6)if a6<=0 then return false,b('–£@Y&ÌN@Uœ')end
elseif f.cash<a6 then
return false,b('¯CQN@Uœ')end
return I.tx(function()l.late=0
if l.role=='lender'then
l.partyCash=G(0,(l.partyCash or 0)-a6)f.cash=f.cash+a6
else
f.cash=f.cash-a6
end
local ef=J(l.interestAcc or 0,a6)
l.interestAcc=(l.interestAcc or 0)-ef
local f5=a6-ef
l.principal=G(0,l.principal-f5)if l.principal==0 and l.interestAcc==0 then l.status='closed'end
return true,l.principal
end)end
end,
[7]=function(I,aA,b,C,a,u,D,J)
return function(l,cz)local f=a.person;if not l or l.status~='active'then return false end
return I.tx(function()if cz=='forgive'then
l.principal=0;l.interestAcc=0;l.status='closed'aA.addContact(l.party,b(''),l.cid,12)elseif cz=='negotiate'then
l.dueDay=(a.elapsed or 0)+7
local co=J(l.partyCash or 0,D((l.principal+l.interestAcc)*0.35))
if co>0 then C.applyContractPayment(l,co)end
elseif cz=='court'then
if f.cash<10 then a.err=b('˜  $10.')end
if f.cash>=10 then
f.cash=f.cash-10
local ci=J(l.partyCash or 0,l.principal+l.interestAcc)if ci>0 then C.applyContractPayment(l,ci)end
end
elseif cz=='intimidate'then
local ci=J(l.partyCash or 0,l.principal+l.interestAcc)if ci>0 then C.applyContractPayment(l,ci)end
aA.addContact(l.party,b(''),l.cid,-35)local p=u.Cities()[l.cid]local fi=(a.EduLaw and a.EduLaw.arrestChance(p,15))or 35
if a.rollHero(100)<=fi and a.EduLaw then
a.EduLaw.openCase(l.cid,b('€⁄QSDÿ'),45,14,3)end
end
return true
end)end
end,
[8]=function(I,b,C,a,u,D)
return function(gn,gk)local h=C.orgCid>0 and C.orgCid or u.S(a.hero)or 1
local p=u.Cities()[h]local db=gk or#C.orgCitiesInCountry(p and p.country or 1)return I.tx(function()
if C.rank==1 and C.endorsements>=2 then
C.rank=2;C.orgTreasury=120;return true
elseif C.rank==2 then
C.rank=3;C.orgTreasury=C.orgTreasury+250;return true
elseif C.rank==3 then
if db<2 then return false,b('ı DO…~∆i&s˘ ‚ÄîPhO –ì‡BeÍ')end
local gm=gn or db
if gm*2>db then
C.rank=4;C.orgTreasury=C.orgTreasury+600;C.lastVoteWeek=D((a.elapsed or 0)/7)return true
end
return false,b('¯NÕÁoDBY‘V‹eV DOŒ')
end
return false
end)end
end,
[9]=function(I,aU,b,C,a,u,ah,D,G,aw)
return function(ba,dd)local F=C.mission;local f=a.person
if not F or F.stage=='done'or not f then return false end
if ba=='ask_kill'then
return I.tx(function()F.stage='confirm_kill';return true end)
elseif ba=='cancel_kill'then
return I.tx(function()F.stage='conflict';return true end)end
return I.tx(function()local p=u.Cities()[F.cid]local q=dd or a.rollHero(100)local dR=dd and 0 or aU.craftLevel(f,24)if ba=='abort'then
F.stage='done';F.outcome='aborted'if C.rank>0 then C.endorsements=G(0,C.endorsements-1)end
elseif ba=='negotiate'then
if q<=60 then
f.cash=f.cash+D(F.reward*0.5)F.stage='done';F.outcome='negotiated'else
F.outcome='talks_failed'return true,F.outcome
end
elseif ba=='nonlethal'then
if q<=15-D(dR/8)then
f.health=0;f.alive=false;f.deathCause='violence'F.stage='done';F.outcome='hero_died'if a.EduLaw then a.EduLaw.checkDeathBio()end
return true,F.outcome
else
f.cash=f.cash+F.reward
f.health=G(5,f.health-12)
C.endorsements=(C.endorsements or 0)+1
F.stage='done';F.outcome='completed_nonlethal'end
elseif ba=='confirm_kill'and F.stage=='confirm_kill'then
if q<=18-D(dR/8)then
f.health=0;f.alive=false;f.deathCause='violence'F.stage='done';F.outcome='hero_died'
if a.EduLaw then a.EduLaw.checkDeathBio()end
return true,F.outcome
else
C.removeDeadNpc(F.targetNpc)f.cash=f.cash+F.reward
f.stress=ah((f.stress or 0)+25,0,100)C.endorsements=(C.endorsements or 0)+1
F.stage='done';F.outcome='target_killed'
end
else
return false
end
if F.stage=='done'and ba~='abort'and f.alive then
local fj=(a.EduLaw and a.EduLaw.arrestChance(p,ba=='confirm_kill'and 32 or 16))or 30
local fh=dd or aw(F.id*37,(a.elapsed or 0)+707,100)if fh<=G(6,fj-D(dR/5))and a.EduLaw then
a.EduLaw.openCase(F.cid,ba=='confirm_kill'and b('–¢C√U')or b('¯¡'),120,ba=='confirm_kill'and 60 or 21,3)F.outcome=F.outcome..'+arrested'end
end
return true,F.outcome
end)end
end,
[10]=function(I,aA,b,C,a,u,G,J)
return function()local f=a.person;local h=u.S(a.hero);local p=u.city(a.hero)if h and p and p.ghost then h=nil end
a.header(b('˛qKK'))a.tabs({b('˜'),b('–ó'),b('–ì')})
if a.filter==1 then
local b0=a.EduLaw and a.EduLaw.countryLaw(u.C(a.hero))local c5=(a.elapsed or 0)<C.selfBanUntil
a.text(16,210,b('–ò⁄r+&R+Sf')..a.dollars(C.betNet4w)..(c5 and(b(' ¬∑  ˇ¡ ')..(C.selfBanUntil-a.elapsed)..b(' .'))or''),448,18)
local c=240
if C.lastBetMsg then c=a.wrap(C.lastBetMsg,c,444,24,2)+8 end
if h then
if not c5 then
for K,bp in ipairs({5,20})do
a.btn(bp==5 and 8 or 244,c,228,60,b('˜ $')..bp,function()if not a.Week.spend(30)then return end
local Q,n=C.placeBet(h,bp,24)
if not Q then a.err=n else C.settleBet(n)end
end)end
a.text(16,c+66,b('¿y+BQM 2,4› ~^F◊*zLﬁ36  100.'),448,16)c=c+94
end
a.btn(8,c,464,58,b('ıL BThui„ $7F3ÙF9WZ'),function()
if C.lastEveningDay==a.elapsed then a.err=b('¯Bœ~WUB›uiCXOX[.');return end
if f.energy<15 then a.err=b('¯ﬁXÕ 15Õ~HD.');return end
if a.Week.spend(180)then
C.lastEveningDay=a.elapsed
f.cash=f.cash+7;f.energy=f.energy-9
C.lastBetMsg=b('ı  : +$7.')end
end)c=c+66
local fn=C.bookie
if not fn then
a.btn(8,c,464,58,b('˙ÂIÿˆ›ui„ $220'),function()
if not b0 or b0.betRule~=0 then a.Ward.choose(6);return end
a.confirm(b('˙ÂILÀˆ›ui?'),b0 and b0.betRule==0 and b('ı —çhDO…DAOUfuiBN œJ].')or b('ı —çhDO…—çwsu]fTˆR+SˆPÊ∆y‡ .'),function()
local Q,F=C.openBookie(h,b0 and b0.betRule==0,60)if Q then a.open('business',1)else a.err=F end
end,b('˙'))end)else
a.btn(8,c,464,58,b('–£O«Iÿhue'),function()a.open('business',1)end)end
if not c5 then
a.btn(8,c+66,464,54,b('ÏN÷CDA∆28@'),function()I.tx(function()C.selfBanUntil=(a.elapsed or 0)+28 end)end)end
end
elseif a.filter==2 then
local M={}for K,l in ipairs(C.contracts)do if l.status=='active'then M[#M+1]=l end end
local c=208
if#M==0 then c=a.wrap(b('˝Dˆˇ OpÈRNG–ßDŒhs¡RCNWOÿFﬁA‰ˇ»YRw…D◊N.'),c+4,444,24)+8 end
for K,l in ipairs(M)do
a.card(8,c,464,102)a.bold(16,c+6,l.party..' ¬∑ '..(l.role=='lender'and b('YUPj $')or b('ƒ@YŒ $'))..(l.principal+l.interestAcc),444,19)a.text(16,c+30,b(' ˆ +$')..l.wkFee..(l.role=='borrower'and(b('„WHÙL’ ')..G(0,l.dueDay-(a.elapsed or 0))..b(' .'))or''),444,16)
if l.role=='lender'then
a.btn(14,c+52,110,44,b('˝.'),function()C.resolveOverdue(l,'negotiate')end)a.btn(128,c+52,110,44,b('˜ $10'),function()C.resolveOverdue(l,'court')end)a.btn(242,c+52,110,44,b('¿'),function()C.resolveOverdue(l,'forgive')end)
a.btn(356,c+52,110,44,b('–£'),function()C.resolveOverdue(l,'intimidate')end)else
local cG=l.principal+l.interestAcc
a.btn(14,c+52,224,44,b('ı $')..J(20,cG),function()local Q,F=C.applyContractPayment(l,J(20,cG));a.err=not Q and F or nil end)
a.btn(242,c+52,224,44,b('–ó: $')..cG,function()local Q,F=C.applyContractPayment(l,cG);a.err=not Q and F or nil end)end
c=c+110
end
if h and#M<3 then
a.btn(8,c,464,58,b('˝»Tˆ $60r $3PR+Sˆ'),function()
local Q,F=C.createPrivateLoan('lender',b('¿'),h,60,3,23);a.err=not Q and F or nil
end)a.btn(8,c+66,464,58,b('–ó◊«I$50r $4PR+Sˆ'),function()a.confirm(b('ı«IDŒhs¡?'),b('€rMC$50G˛ˆR+Sˆ@Y OD¡Î$4qp N=ÙNÒG–¢A‰HAK ‚Äî BUjAz” Ÿ].'),function()
local Q,F=C.createPrivateLoan('borrower',b('–ß '),h,50,4,200);a.err=not Q and F or nil
end,b('ı'))end)end
else
a.bold(16,210,C.rankTitle(),448,21)if C.rank>0 then a.text(16,238,b('¿iUPKUf')..C.endorsements..b('„ yˇ TB')..a.dollars(C.orgTreasury),448,17)end
local F=C.mission
if F and F.stage~='done'then
local c=a.wrap(b('¿: ')..F.targetNpc..b('. ¿ $')..F.reward..b('G–óÃIÊﬁK”Ij^qKDIKW.'),270,444,24)
if F.stage=='confirm_kill'then
c=a.wrap(b('–≠wyOfSV p’N ‹eB[œÍ.'),c+8,444,24)a.btn(8,c+16,464,64,b('˙ÓQ= XﬂD '),function()C.resolveMission('cancel_kill')end)
a.btn(8,c+90,464,64,b('¿~Ò÷Dÿ'),function()C.resolveMission('confirm_kill')end)else
local k={{b('˙ÓQ='),'abort'},{b('˝⁄ViM='),'negotiate'},{b('˜S»’›H'),'nonlethal'},{b('–£...'),'ask_kill'}}
for A,m in ipairs(k)do
a.btn(8,c+16+(A-1)*68,464,60,m[1],function()C.resolveMission(m[2])local dt=C.mission
if dt and m[2]~='ask_kill'and f.alive then
a.err=({aborted=b('€ XÓJp.'),negotiated=b('˝⁄ViZpFKVoBQP.'),talks_failed=b('–†ViRCƒSG–†CV.'),completed_nonlethal=b('˜S]G¿QBKU.')})[(dt.outcome or''):gsub('%+arrested','')]or a.err
if(dt.outcome or''):find('arrested',1,true)then a.err=b('ıd sLJ:R[UW.')end
end
end)end
end
elseif h then
local aI=7-((a.elapsed or 0)-C.lastMissionDay)a.btn(8,276,464,62,aI>0 and(b('¿iURNFsAL’ ')..aI..b(' .'))or b('ı«Id]CK≈UC¬∑ 4ÙF20WZ'),function()
if aI>0 then return end
if f.energy<25 then a.err=b('¯ﬁXÕ 25Õ~HD.');return end
if a.Week.spend(240)then f.energy=f.energy-20;C.startMission(h)end
end)if C.rank==0 then
a.btn(8,346,464,62,b('ıD÷‹eÀˆ‹≈'),function()
a.confirm(b('ıD÷‹≈?'),b('ıjR”@»K≈UFB HDBDUA‚Äî@YˆG¿Y˘q‘+A—çwjN«:@VLC[^W&M=.'),function()
C.joinOrganization(h)for K,l in ipairs(aA.contacts)do if l.cid==h then l.trust=G(0,(l.trust or 0)-8)end end
end,b('ı'))end)else
local Q,bW=C.canPromote()a.btn(8,346,464,62,b('¿H÷+ˆˇˆ DU'),function()
if not Q then a.err=bW;return end
local fz,fD=C.promoteRank();a.err=not fz and fD or nil
end)if not Q then a.text(16,416,bW,448,17)end
end
end
end
a.bottom(a.go(h and'place'or'deals'))end
end,
[11]=function(I,b,d1,L,a)
return function()a.header(b('˜'))a.text(16,66,b('˜ÙœE[¡= —çB? €LMCDHÀ.'),448,18)local g,n=a.pager(662,#d1,7)for e=g,n do
local k=d1[e]local c=96+(e-g)*80
local bB=(a.originPick or 1)==e
a.card(8,c,464,74,function()a.originPick=e end)if bB then a.box(11,c+3,458,68);a.box(12,c+4,456,66)end
a.bold(20,c+10,(bB and'‚óè 'or'')..L(k.t),440,21)a.text(20,c+42,L(k.d),440,17)end
a.btn(8,722,148,66,b('¯'),a.back)
a.btn(164,722,308,66,b('¯ '),function()I.mods.ui_shell.startLife()end)end
end,
[12]=function(b,ax,L,a,u,b3)
return function()local o,l=ax.s,ax.chapter()if not o or not o.pend or not l then ax.pending=false;a.screen=u.S(a.hero)and'place'or'map';return end
a.header(L(ax.def().t),b(' ')..o.ch..b('  ')..#ax.def())local c=92
if o.ch==1 and a.Past then
local K,bW=a.Past.ruinText(o.home or o.cid)if bW then c=a.wrap(bW,c,444,28)+14 end
end
c=a.wrap(b3(l.x),c,444,30)+24
for e,k in ipairs(l.o)do
a.btn(8,c,464,68,L(k[1]),function()if ax.choose(e)then a.screen=u.S(a.hero)and'place'or'map'end
end)c=c+78
end
if not(o.ch==1 and#l.o==1)and l.done then
a.btn(8,c+10,464,54,b('˙Ê÷Diˆ'),function()o.off=true;ax.pending=false;a.screen=u.S(a.hero)and'place'or'map'end)
elseif o.ch==1 then
a.btn(8,c+10,464,54,b('–ñ÷’WˆN'),function()o.off=true;ax.pending=false;o.pend=false;a.screen=u.S(a.hero)and'place'or'map'end)end
end
end,
[13]=function(b,ax,L,a,u,ad,ah,b3,D,J)
return function()local f=a.person
local o,l=ax.s,ax.chapter()
a.header(b('–òDiq˘S'),ax.originTitle())local c=76
if o and l then
a.bold(16,c,L(ax.def().t),448,22)c=a.wrap(b3(l.x),c+32,444,23,7)+6
if not o.pend then
a.line(14,c,466,c)c=a.wrap(b('˜: ')..ax.aimText(),c+8,444,26)+8
end
if o.off then
a.btn(8,c,464,56,b('ıL”=› Di'),function()o.off=false;if o.pend then ax.pending=true;a.screen='story'end end)c=c+64
elseif not o.ended then
local c4=o.cid and not ad(o.cid)and l.aim and L(l.aim):find('{c}',1,true)
if c4 then
a.btn(8,c,228,56,b('¿Ó»∆T'),function()a.sel=u.cityHex(o.cid);a.center=a.sel;a.layerKey=nil;a.screen='map'end)end
a.btn(c4 and 244 or 8,c,c4 and 228 or 464,56,b('˙Ê÷Diˆ'),function()o.off=true end)
c=c+64
end
end
for K,eH in ipairs(ax.traitLines(f))do
if c<520 then
a.bold(16,c+4,eH[1],448,19)c=a.wrap(eH[2],c+30,444,22)+6
end
end
if ax.goal>0 then
local g,n=ax.goalProgress()a.bold(16,c+8,b('–¶SI&f')..ax.goalTitle()..(ax.goalDone and b('„@·”')or''),448,20)
a.box(16,c+40,330,18)a.ink(18,c+42,D(326*ah(g/n,0,1)),14)a.text(354,c+38,a.num(D(g))..' / '..a.num(n),110,18)c=c+68
end
a.btn(8,J(620,c+6),464,56,b('–¶SA&f')..(a.Goal and a.Goal.chosen()or 0)..b('  3'),a.go('aims'))
a.bottom(a.go('deals'))end
end,
[14]=function(ai,a,u,dA,S)
return function(r)local h=u.S(a.hero)or 1
local g={}local dY=a.Events
local bM=0
if dY then
for K,cF in ipairs(dY.list)do
if bM<2 then g[#g+1]={1,'E',cF.k,cF.cid or 0,cF.co or 0,cF.left};bM=bM+1 end
end
local cM=ai.plan
if cM and cM.day>(a.elapsed or 0)and bM<2 then g[#g+1]={1,'F',cM.k,cM.cid};bM=bM+1 end
end
dA(1,r,3-bM,g)local N=a.Politics
local aI=3
if N then
if N.mayorCid>0 then g[#g+1]={3,'H',1,N.mayorCid,S(N.approval[N.mayorCid]or 55)};aI=aI-1
elseif N.getFame(h)>=40 then g[#g+1]={3,'H',2,h,N.getFame(h)};aI=aI-1
else g[#g+1]={3,'M',h,S(N.approval[h]or(u.Cities()[h].support)or 56)};aI=aI-1 end
end
dA(3,r,aI,g)dA(4,r,2,g)return g
end
end,
[15]=function(aj,aA,b,a,u,J)
return function(g,h,d8)local eE=b('')local eg=a.Jobs and a.Jobs.findRegionalLeads(h,nil)or{}for A=1,J(5,#eg)do
local bx=eg[A]g[#g+1]={2,'J',bx.cid,bx.sample.title,bx.sample.weeklyPay,bx.count,bx.distKm}
aA.record(bx.cid,'jobs',bx.sample.title..' $'..bx.sample.weeklyPay..b('/'),eE,true,d8)end
local b5,H=u.xy(a.hero)local cg,c6
for ap,p in ipairs(u.Cities())do
if not p.ghost and aj.econState(p).id=='decline'then
local d,c=u.xy(p.cells[1]);local y=math.abs(d-b5)+math.abs(c-H)
if not c6 or y<c6 then cg,c6=ap,y end
end
end
if cg then g[#g+1]={2,'D',cg}end
local dP=a.EduLaw and a.EduLaw.findNearestSchools and a.EduLaw.findNearestSchools(1)or{}if dP[1]then aA.record(dP[1].cid,'edu',b('˙Âﬂ&ÒMN ($')..dP[1].crs.fee..')',eE,true,d8)end
end
end,
[16]=function(cw,I,eX,b,ai,a,u,fc,da,dc,dn,aw)
return function()local h,p,f=u.S(a.hero),u.city(a.hero),a.person
if not h or not p or p.ghost then return false,b('–óÃIN›‘T.')end
local r=dc()if dn(r)then ai.view=r;return true end
if f.cash<1 then return false,b('¯ $1.')end
return I.tx(function()f.cash=f.cash-1
local aH={n=r,a=da(r),ad=(aw(7,3,#cw)+r)%#cw+1,c=h}fc(aH.a,h,a.elapsed or 0)ai.issues[#ai.issues+1]=aH
table.sort(ai.issues,function(d,c)return d.n<c.n end)while#ai.issues>eX do table.remove(ai.issues,1)end
ai.view=r
return true
end)end
end,
[17]=function(aj,b,e1,L,a,u,ah,S)
return function(w)local b1=u.Cities()local function bA(ap)return b1[ap]and u.title(b1[ap])or'?'end
local function dq(ap)return u.title(u.Countries()[ap])end
local Y=w[2]if Y=='T'then
local aH=e1[w[1]][w[3]]if not aH then return'?',''end
local cS=b1[w[4]]local an=cS and cS.country or 1
local dy=b1[w[5]]and b1[w[5]].country or an
if dy==an and#u.Countries()>1 then dy=an%#u.Countries()+1 end
local f8={a=bA(w[4]),b=bA(w[5]),m=cS and aj.mayor(cS)or'?',n=tostring(w[6]),l=dq(an),k=dq(dy)}
local function b3(R)return(L(R):gsub('{(%a)}',f8))end
return b3(aH[1]),b3(aH[2])elseif Y=='E'or Y=='F'then
local e=a.Events.KINDS[w[3]]if not e then return'?',''end
local eO=(w[4]or 0)>0 and bA(w[4])or(w[5]or 0)>0 and dq(w[5])or'?'if Y=='E'then return L(e.t)..' ¬∑ '..eO,L(e.e)..b(' ¿HM=R+Sf')..w[6]..'.',(w[4]or 0)>0 and w[4]or nil end
return b('–ñ: ')..L(e.t)..' ¬∑ '..eO,b('¯ÙSVÎ√CÒU:R¡=PÕŸC+SG')..L(e.e),w[4]elseif Y=='J'then
return bA(w[3])..' ¬∑ $'..w[5]..b('/'),w[4]..b('GıœE Tf')..w[6]..b(',   ~')..w[7]..b(' .'),w[3]
elseif Y=='D'then
return bA(w[3])..b('“LN OX'),b('–¶BD«FJV◊C’Ú∆NÒG–óBOXhBC…Q.')elseif Y=='M'then
local p=b1[w[3]]local o=w[4]return b('–ú—ç: ')..(p and aj.mayor(p)or'?'),bA(w[3])..b(':@VÁŒ*zLﬁ')..ah(S(o/10),1,9)..b('  10. ')..(o>=60 and b('˜√÷œEN“≈].')or o>=45 and b('¯BƒOPÊUWK.')or b('–ìe…”FwHMPV.'))
elseif Y=='H'then
local f=a.person
if w[3]==1 then
return b('–ßwVi« E—ç'),f.name..', '..bA(w[4])..b('fKLÌ')..w[5]..b('  100. ')..(w[5]>=55 and b('–†+˘ ·eﬁJM.')or b('–†+˘*QN*pB+VÁŒ.'))
end
return b('–ßSVFEXe‹Vi«'),f.name..b('P¡ÙˇC∆DG')..bA(w[4])..b('fÍˆF…K¡ A—çXÙSVPË—çÂ.')
end
return'?',''end
end,
[18]=function(cw,I,b,ai,L,a,u,ff,d6,da,dc,aE,dn,cK,er)
return function()local h=u.S(a.hero)local r=dc()local aH=dn(ai.view or r)
local bu=a.go(h and'place'or'map')if not aH then
ai.view=nil
a.header(er(),b('€~M OPË=˘'))a.tabCount=nil
a.bold(16,166,cK(r),448,26)local c=210
if h then
c=a.wrap(b('¯BLÿhK‘f')..'¬´'..d6(da(r)[1])..'¬ª.',c,444,26)+10
c=a.wrap(b('ı”AV·AOFOXB È≈FKMÌA=TP=[G˙—äUC&r+hK‘ ]Bz]M@U.'),c,444,26)+16
a.btn(8,c,464,66,b('˛÷^L B$1'),function()local Q,F=ai.buy();a.err=not Q and F or nil;a.filter=1
end)c=c+80
else c=a.wrap(b('ı…eBNRC‰Íˆ.'),c,444,26)+10 end
if#ai.issues>0 then
a.btn(8,c,464,58,b('¿LM»‰R^L'),function()ai.view=ai.issues[#ai.issues].n;a.filter=1 end)end
a.bottom(bu)return
end
a.header(er(),cK(aH.n))a.tabs({b('–ú'),b('–†'),b('¿'),b('ı')})
local c=214
for K,w in ipairs(aH.a)do
if w[1]==a.filter then
local gl,fm,a5=d6(w)a.bold(16,c,gl,448,20)c=a.wrap(fm,c+28,a5 and a5~=h and 310 or 444,23,4)if a5 and a5~=h and u.Cities()[a5]then
a.btn(340,c-48,132,46,b('–ú'),function()a.sel=u.Cities()[a5].cells[1];a.screen='trip'end)
end
c=c+8;a.line(14,c,466,c);c=c+10
end
end
if a.filter==4 then
local aK=cw[aH.ad]a.bold(16,c,b('˙—ä'),448,18)c=a.wrap(L(aK[1]),c+26,444,23)+6
if aH.done then a.text(16,c,b('€ﬂCXŸÔp.'),448,18)elseif aH.n~=r or not h then a.text(16,c,b('˙—äUCDS.'),448,18)
else
a.btn(8,c,464,58,L(aK[2]),function()local f=a.person
if f.energy<aK[4]+5 then a.err=b('¯CQNWZ.');return end
if(aK[5].cash or 0)<0 and f.cash<-aK[5].cash then a.err=b('¯CQN@Uœ.');return end
I.tx(function()
if not a.Week.spend(aK[3])then return false end
f.energy=f.energy-aK[4];aH.done=true
local el=not aK[7]or aE(100)<=60
local aN=el and aK[5]or{cash=(aK[5].cash or 0)<0 and aK[5].cash or nil}local o=(aK[6]and L(el and aK[6]or aK[7])or b('˜.'))..ff(f,aN,h)
a.log(b('˙—ä'),L(aK[1])..' '..o)a.err=o
end)end)end
elseif a.filter==2 and c<230 then a.wrap(b('˜dRw…ˇN ˆ.'),c,444,26)end
local ad
for A,d in ipairs(ai.issues)do if d==aH then ad=A end end
if ad>1 then a.btn(8,704,228,46,'‚Äπ '..cK(ai.issues[ad-1].n),function()ai.view=ai.issues[ad-1].n end)end
if ad<#ai.issues then a.btn(244,704,228,46,cK(ai.issues[ad+1].n)..' ‚Ä∫',function()ai.view=ai.issues[ad+1].n end)elseif aH.n<r and h then a.btn(244,704,228,46,b('˜  ‚Ä∫'),function()ai.view=r end)end
a.bottom(bu)
end
end,
[19]=function(aU,cx,a,u,fo,fE)
return function(h,cB)local f,p=a.person,u.Cities()[h or 0]local bp=a.Street and a.Street.get()or{cop={},heat={},rep=0}local fI=a.Street and a.Street.heat(h)or 0
local j=fE(h)return fo(cB,{{((p and p.d and p.d.safe or 5)-5)*4,{'KÈP‹e'}},
{fI/4,{' ˇ'}},{bp.cop[h or 0]and-18 or 0,{'DÈ ÀU'}},{j<0 and-j/6 or-j/10,j<0 and{'[W‡ '}or{'yOW‡ '}},{-aU.craftLevel(f,24)/8,{''}},{-(bp.jobs or 0)/4>-8 and-(bp.jobs or 0)/4 or-8,{''}},
{cx.has('trace')and-10 or 0,{'’W+V'}},{(aU.trait(f,'scar')and 5 or 0)+(aU.trait(f,'lame')and 4 or 0),{'zN[P]D'}},{k=4,w=-3},{k=6,w=-2},{k=3,w=-2},},2,90)end
end,
[20]=function(b,cx,a,fA,fC,D,J)
return function()local f=a.person;local bk,d,dx,a4=cx.level()a.header(b('–†'),cx.nick()..b('„ﬂHUI')..bk..b(' ¬∑  ')..d..b('  ')..dx)
a.box(16,72,448,14);a.ink(18,74,D(444*J(d,dx)/dx),10)a.wrap(b('˙@ˆ OXFSFÂqG–£HUIXÂ N ~ﬁUG˜y~Œf')..a4..'.',94,444,21,2)
a.tabs({b('–¢'),a4>0 and b('–£: ')..'+'..a4 or b('–£')})if a.filter==1 then fC(208)else fA(208)end
a.bottom(a.back)end
end,
[21]=function(I,ak,aU,b,aV,a,ah,aE,Z,gb)
return function(aP)local f=a.person
if not ak.canCourt(aP)then return false end
if f.cash<4 then a.err=b('¯BLPÿ¡Rﬁ$4.');return false end
if not a.Week.spend(120)then return false end
return I.tx(function()f.cash=f.cash-4
local Q=aE(100)<=20+aP.trust/2+(f.stats[5]or 5)*4-(aU.trait(f,'scar')and 8 or 0)if not Q then
aV.ext.tr(f,-4,{n=aP.name})a.Social.lastLine=gb({'{n}ﬂN=f˚–ú…PjAeG¿DIq·◊N=¸G˝≈B˘SFL“ÊÛ'},{n=aP.name})
f.mood=ah((f.mood or 60)-6,0,100)return true
end
ak.p={n=aP.name,f=aP.fem,cid=aP.cid,by=a.year-aP.age,role=aP.role,craft=aP.craftId,love=35,st=1,seen=Z()}a.log(b('˜'),aP.name..b(':*LÿCÍ&Û'))aV.push('love_first',{n=aP.name:match('^%S+')or aP.name,f=aP.fem,c=aP.cid})
a.screen='scene'return true
end)end
end,
[22]=function(ak,aA,b,aV,a,u,ah)
return function()return{{{'–ì«IhŸ˘h¬∑ $40'},function(f,g)if f.cash<40 then a.err=b('¯ $40.');return false end
ak.p.st=3
for K,l in ipairs(aA.contacts)do if l.cid==u.S(a.hero)then l.trust=ah((l.trust or 14)+6,0,100)end end
return aV.fx(f,{cash=-40,mood=25,stress=-20,fame=10,love=18},g)end,{'–ì&DﬂÔP“SF¡ˇBA¡ÌKZpF”HRAhHu.'}},
{{'–†dpQ=Pÿ¡„ $5'},function(f,g)if f.cash<5 then a.err=b('¯ $5.');return false end
ak.p.st=3
return aV.fx(f,{cash=-5,mood=18,stress=-12,love=14},g)end,{'–ßoV&@ W‰ZF…L+ÚAƒG¿X^rJ y ≈.'}},
{{'–ïˇ¡rÊQ'},{love=-8},{'˚–•eF‚Äî‹ViM {n}G‚Äî –Ø {S|S} »AO¸.'}},}end
end,
[23]=function(I,ak,al,b,a,u,ah,D,cH,fO,G,Z)
return function(f,m)local bc=u.S(a.hero)==m.cid
local bS={}local function bZ(p,bP)bS[#bS+1]={p,bP}end
bZ(b('ıLPÿ¡„ 2ÙF$3'),function()
if not bc then a.err=m.n..b(' ¡P‹eC')..u.title(u.Cities()[m.cid])..'.';return end
if m.day==Z()then a.err=b('˜œ~PﬂC‰SALP√Û');return end
if f.cash<3 then a.err=b('¯ $3.');return end
if not a.Week.spend(120)then return end
I.tx(function()f.cash=f.cash-3;m.day,m.seen=Z(),Z();m.love=ah(m.love+5,0,100);f.mood=ah((f.mood or 60)+8,0,100);f.stress=G(0,(f.stress or 0)-10)end)a.err=b('–• . –ë +5.')
end)bZ(bc and b('¿~H„ $8FOPR+Sˆ')or b('¿pErÍ^„ $8'),function()if(m.gift or-9)>Z()-7 then a.err=b('¿~HﬂCÎ—çR+SÛ');return end
if f.cash<8 then a.err=b('¯ $8.');return end
I.tx(function()f.cash=f.cash-8;m.gift,m.seen=Z(),Z();m.love=ah(m.love+8,0,100)end)a.err=b('–ë +8.')end)if m.st==1 then
bZ(b('–ñ÷√'),function()
if not bc or not cH()then a.err=b('¯ﬁZ¡P ~^‹eÛ');return end
if f.housing=='rent'and al.lease and al.lease.kind=='dorm'then a.err=b('ı yˇMAÿ¡RCKS«.');return end
if m.love<60 then a.err=b('–†]:R∆Ÿ·I60.');return end
I.tx(function()m.st=2;m.love=ah(m.love+6,0,100);a.log(b('˜'),m.n..b('fLI¡P√Û'))end)end)
else
if not bc and cH()then
bZ(b('¿»L»ˆÍ'),function()if m.love<50 then a.err=b('¯∆Ÿ·I50.');return end
if f.cash<15 then a.err=b('¿L’ DM $15.');return end
I.tx(function()f.cash=f.cash-15;m.cid=u.S(a.hero);m.love=m.love-5;m.seen=Z();a.log(b('˜'),b('˜t*LJB‹e ')..u.title(u.Cities()[m.cid])..'.')end)end)end
if(m.f and true or false)~=(f.sex==2)then
bZ(ak.due and b('–ñ¡ ¡')or ak.want and b('–• ¡: ')or b('–•X ¡T:RN'),function()if ak.due then a.err=b('˙DJ‘I+Sf')..G(1,D((ak.due-Z())/7));return end
I.tx(function()ak.want=not ak.want end)end)end
end
bZ(b('–†dDQ='),function()a.confirm(b('–†dDQ=?'),b('ıL”I—çwNRSG˝NA·◊”=WPj.'),function()I.tx(function()fO(b('ODJp.'))end);a.screen='family'end,b('–†dDQ='))
end)return bS
end
end,
[24]=function(I,ak,b,e7,aV,L,a,u,c1,ah,aE,D,fG,cH,G,J,Z,f0)
return function()local f=a.person
a.header(b('˜'),ak.gen>1 and b('KYUC')..ak.gen or nil)local c,m=72,ak.p
if m then
a.card(8,c,88,94);a.Face.who(11,c+5,0.8,{name=m.n,fem=m.f or false,age=c1(m),cid=m.cid},m.love>=70 and 1 or m.love<30 and 2 or nil)
a.bold(106,c+4,m.n..', '..c1(m),360,22)a.text(106,c+34,L(e7[m.st]),360,17)a.text(106,c+60,b('–ëŸ·I')..m.love,130,17);a.box(240,c+64,226,12);a.ink(242,c+66,D(222*ah(m.love,0,100)/100),8)c=c+102
for K,q in ipairs(f0(f,m))do a.btn(8,c,464,48,q[1],q[2]);c=c+54 end
else
c=a.wrap(b('¿ÂrÌNG˛⁄BVLC·N 45F OViCÙSV^rM= ˚¿»∆Í&¸.'),c,444,24)+8
end
a.line(14,c+2,466,c+2);c=c+10
local r=#ak.kids
local f2=G(1,D((570-c)/56))local g,n=a.pager(650,r,J(f2,5))for A=g,n do
local e=ak.kids[A]a.card(8,c,464,50,function()ak.sel=A;a.screen='kid'end)a.Face.draw(12,c+2,0.41,a.Face.kid(e),ak.kidAge(e))a.bold(62,c+13,e.n..', '..ak.kidAge(e),146,20)
a.text(210,c+15,e.away and b('¡ ')or b(''),130,16)a.box(346,c+18,90,12);a.ink(348,c+20,D(86*e.bond/100),8)a.bold(446,c+8,'‚Ä∫',22,28)c=c+56
end
local cI={}for K,e in ipairs(ak.kin)do cI[#cI+1]=e.n..' ('..c1(e)..')'end
if r==0 then c=a.wrap(#cI>0 and b('–†~MSf')..table.concat(cI,', ')..'.'or b('–†~MShCN.'),c,444,22)+4 end
local p=u.city(a.hero)if p and(p.class or 1)>=2 and r<5 and(cH()and(f.housing=='own'or(m and m.st>=2)))then
a.btn(8,J(c,592),464,50,b('ı«I¡Ì*zˆ'),function()if ak.adoptDay and Z()-ak.adoptDay<30 then a.err=b('ı*zˆ V”RCˇCOBË=˘.');return end
local j=aE(2)==1
I.tx(function()ak.adoptDay=Z();aV.push('adopt',{n=fG(j,aE(8)),f=j,m=3+aE(6)})end)
if aV.q[1]then a.screen='scene'end
end)end
a.bottom(a.go('deals'))end
end,
[25]=function(e_,e0)
return function(s)local q,ag=s.r,s.up
for K,e in ipairs({'bath','garage'})do
if ag[e]then
ag[e]=nil
local r,ad=0,nil
for K,j in ipairs(q)do r=r+#j end
for l,R in ipairs(q[1])do if R=='empty'then ad=l end end
if not ad and r<e_ and#q[1]<e0 then ad=#q[1]+1 end
if not ad then for K,dB in ipairs({'living','kitchen','nursery','bed','books','gym','office','rent','dorm'})do for l,R in ipairs(q[1])do if R==dB then ad=ad or l end end end end
if ad then q[1][ad]=e end
end
end
end
end,
[26]=function(a,eB)
return function(s,ae)if s.r then if s.up and(s.up.bath or s.up.garage)then eB(s)end;return s.r end
local bJ=a.Market
ae=ae or s.tp and bJ and bJ.HOMES[s.tp]and bJ.HOMES[s.tp][8][1]or{2,1}local a_,q={},{}for j,r in ipairs(ae)do q[j]={};for l=1,r do q[j][l]='empty';a_[#a_+1]={j,l}end end
local ag=s.up or{}local function bh(Y)for K,eD in ipairs({'empty','living','kitchen','bed'})do
if eD=='bed'and Y=='rent'then return end
for K,f in ipairs(a_)do if q[f[1]][f[2]]==eD then q[f[1]][f[2]]=Y;return end end
end
end
if#a_>1 then q[#q][#q[#q]]='bed';bh('kitchen');if#a_>2 then bh('living')end else q[1][1]='bed'end
for K,e in ipairs({'work','books','nursery','lodger'})do if ag[e]then bh(e=='lodger'and'rent'or e);ag[e]=nil end end
if ag.beds then for K,f in ipairs(a_)do q[f[1]][f[2]]='dorm'end;ag.beds=nil end
if s.mode=='beds'then s.mode='rooms'end
s.r=q
if s.up and(s.up.bath or s.up.garage)then eB(s)end
return q
end
end,
[27]=function(aR,al,ce,G,S)
return function(s,p)if not p or p.ghost then return 0 end
local ag,M=s.up or{},{}
for K,j in ipairs(aR.rooms(s))do for K,e in ipairs(j)do
if ce[e]then
local R=ce[e]if e=='shop'then R=R*(0.6+0.2*(p.class or 1))elseif e=='plant'then R=R*(ag.power and 1.2 or 0.8)else R=R*(ag.furn and 1.2 or 1)end
M[#M+1]=R
end
end end
table.sort(M,function(g,n)return g>n end)
local aY=0
for e,R in ipairs(M)do aY=aY+R*(e>6 and 0.7 or 1)end
if aY==0 then return 0 end
return G(1,S((al.weeklyRoomRent(p)or 6)*aY*(0.5+0.06*s.cond)*(1+(ag.pipes and 0.12 or 0)+(ag.power and 0.08 or 0)+(ag.stove and 0.05 or 0))))end
end,
[28]=function(I,aR,b,ce,e5,a,ah,f7)
return function(s,j,l,Y)local V,y=aR.rooms(s)[j],e5[Y]if not V or not V[l]or not y or V[l]==Y then return false end
if y[7]and not a.Market.hasYard(s)then a.err=b('ı› C—çw…KDHM:RUWÿ@^.');return false end
if y[6]and a.year<y[6]then a.err=b('–≠⁄Eˇ¡RCzJG¿~ÊMCE')..y[6]..b(' .');return false end
if y[5]and j>1 then a.err=b('–≠wÊﬁÁE∆L^ —çÛ');return false end
if ce[Y]and not ce[V[l]]and not s.tenant and s==aR.here()and aR.ownRooms(s)<=1 then a.err=b('–≠wK+›^QFC¡CƒWj.');return false end
if not f7(s,y[3])then return false end
return I.tx(function()
local f=a.person
f.cash=f.cash-y[3];V[l]=Y
f.mood=ah((f.mood or 60)+3,0,100)return true
end)end
end,
[29]=function(I,aR,b,fa,a,ah,di)
return function(A)local aq,f=fa[A],a.person
local s,h=aR.target()
if not s or di(s,aq[1])then return false end
if aq[5]and a.year<aq[5]then a.err=b('–≠⁄Eˇ¡RCzJG¿~ÊMCE')..aq[5]..b(' .');return false end
if s.cond<4 then a.err=b('˜[JBtu:W·&C^B&C4.');return false end
if f.cash<aq[3]then a.err=b('¯  ')..a.dollars(aq[3]-f.cash);return false end
return I.tx(function()f.cash=f.cash-aq[3]s.up=s.up or{};s.up[aq[1]]=1
f.mood=ah((f.mood or 60)+8,0,100)a.log(b('˝'),aR.upName(aq,h)..b(': .'))
return true
end)end
end,
[30]=function(I,aU,aR,b,a,aE,D,di,gi)
return function()local f=a.person
local s=aR.here()if not di(s,'work')then return false end
if aR.workDay==a.elapsed then a.err=b('¯Bœ~PLDWy~URCNfX.');return false end
if f.energy<20 then a.err=b('¯CQNÕ~HD.');return false end
if not a.Week.spend(180)then return false end
return I.tx(function()local l,fR=gi(f)local aW=2+D(fR/12)+aE(2)aR.workDay=a.elapsed
f.energy=f.energy-15;f.cash=f.cash+aW
aU.gainCraft(f,l,1)a.err=aU.craftName(l)..': +$'..aW..b(',  +1')
return true
end)end
end,
[31]=function(al,E,a,u,ep,dC,aw,gd,ca)
return function(h)local an,d5=dC(h),{}local p=u.Cities()[h]if not p or p.ghost then return end
for K,j in ipairs(a.Biz and a.Biz.firms or{})do
if j.cid==h and not j.at and(j.acqK or 0)>0 then
j.at=true
local A,cm=gd(h,j)if A and A~=cm then if cm then an[cm]=nil end;an[A]={k='firm',f=j.id};ca()end
end
end
local av=E.plan(h)local ch=false
local function cT(M,k)for K,bF in ipairs({'free','field','wood','ruin','house'})do
for K,A in ipairs(M)do
if av[A]and av[A].t==bF and not an[A]then an[A]=k;ch=true;av[A]={t='own',o=k};return A end
end
end
end
local a_
local function c2()if not a_ then a_={};local o=aw(h,815,av.n);for U=0,av.n-1 do a_[U+1]=(o+U*5-1)%av.n+1 end end
return a_
end
for K,j in ipairs(a.Biz and a.Biz.firms or{})do
if j.cid==h then
d5[j.id]=true
local ad,cs=nil,0
for A,k in pairs(an)do if k.f==j.id then if k.k=='firm'then ad=A elseif k.k=='shop'and not k.w then cs=cs+1 end end end
local m=not ad and a.Block.want;if m and m[1]==h and an[m[2]]and an[m[2]].k=='lot'and not an[m[2]].b then ad=m[2];an[ad]={k='firm',f=j.id,c=an[ad].c};a.Block.want=nil;ch=true end
if not ad then ad=cT(c2(),{k='firm',f=j.id})end
if ad and not a.Biz.retail(j)and not j.illegal then
while cs<(j.ext or j.level or 1)-(j.ext and 0 or 1)do
local M=ep(ad)for A,k in pairs(an)do if k.f==j.id and k.k=='shop'then for K,U in ipairs(ep(A))do M[#M+1]=U end end end
if not(cT(M,{k='shop',f=j.id})or cT(c2(),{k='shop',f=j.id}))then break end
cs=cs+1
end
end
end
end
local b4,bF=0,#al.props(h)for A,k in pairs(an)do
if k.f and not d5[k.f]then an[A]=nil;ch=true
elseif k.k=='home'and not k.w then
if b4<bF then b4=b4+1 else an[A]=nil;ch=true end
end
end
while b4<bF and cT(c2(),{k='home'})do b4=b4+1 end
if ch then ca()end
end
end,
[32]=function(I,aj,b,E,a,bz,Z,ca)
return function(h,e,aq)local bs=a.Politics
local i,cD=E.grade(h,e,aq)if not bz(h)or cD or i>=9 then return false,b('–†tuRCÔU.')end
local a1=E.fixCost(h,e,i)local K,bq=bs.ensureCityGov(h)if bq<a1 then return false,b('ı Ó…')..a.dollars(bq)..'.'end
return I.tx(function()bs.treasury[h]=bq-a1
E.fix[h]=E.fix[h]or{};E.fix[h][e..':'..aq]=Z()bs.changeApproval(h,2)aj.refresh();ca()a.log(b('–ú—ç'),aj.placeName(e)..b('ftuWS◊F-')..a.dollars(a1)..b(' .'))
return true
end)end
end,
[33]=function(I,b,E,a,u,dC,ca)
return function(h,A)local f,k=a.person,E.plan(h)[A]local aQ=E.landPrice(h,A)if not aQ then return false,b('–≠XﬂDÈRC‰Í¡=.')end
if f.cash<aQ then return false,b('¯  ')..a.dollars(aQ-f.cash)..'.'end
return I.tx(function()f.cash=f.cash-aQ
dC(h)[A]={k='lot',b=k.t~='free'and k.t or nil,c=aQ}ca()a.log(b('–ó'),b('˛UﬂDÈP‹G')..u.title(u.Cities()[h])..', '..a.dollars(aQ)..'.')return true
end)
end
end,
[34]=function(dV,b,a9,L,a,u)
return function(h,av,y)local bt,bT=a.TownArt,{}local d4,fl={},nil
if h==u.S(a.hero)and a.Owner then d4,fl=a.Owner.notice(h)end
for r=1,a9 do
local k=av[(y-1)*a9+r]if k.t=='own'then
local m=k.o
local o=tonumber(m.s)or m.s
local a0=m.w and(m.k=='raze'and b(' ')or b('DHÌ'))..m.w or m.k=='m'and L(dV[o]or{'˝'})or({lot=b(''),firm=b(''),shop=b('˘'),store=b(''),rent=b(''),block=b('¡'),home=b(' ')})[m.k]
if a0 then bt.label(r,a0,m.k~='m'and m.k~='clear')end
else
local e=k.t=='obj'and k.k or k.t
if d4[(y-1)*a9+r]then bt.label(r,b(''),true)elseif bt.named(k,not bT[e])then bT[e]=true;bt.label(r,L(dV[e]))end
end
end
end
end,
[35]=function(b,a9,L,E,a,u,ah,fx,D,fK,bz,dQ)
return function()local h,p,bc=dQ()if not h then a.screen='map';return end
E.settle(h)local r=E.districts(p)
E.d=ah(E.d or 1,1,r)local av=E.plan(h)if not E.sel or D((E.sel-1)/a9)+1~=E.d or not av[E.sel]then E.sel=(E.d-1)*a9+1;for A=(E.d-1)*a9+1,E.d*a9 do if av[A].t=='own'or av[A].t=='hall'then E.sel=A;break end end end
a.header(u.title(p)..': '..b('◊‹eÍ'),(a.Past and a.Past.ruinText(h)and b('¿‘C+f')..a.Past.ruinText(h)or b('¯MC∆Í&CZADÈ'))..(bc and''or b('„P@JFÁEXN')))
local t=D(464/(r+1))for e=1,r do
a.btn(8+(e-1)*t,68,t-4,42,a.Ward.name(h,e),function()E.d=e;E.sel=nil;E.mode=nil end)if e==E.d then a.ink(12+(e-1)*t,103,t-12,4)end
end
a.btn(8+r*t,68,t,42,b('˜'),function()a.Ward.show(h,E.d)end)
a.tabCount,a.tabActions=r,{}for e=1,r do a.tabActions[e]=function()E.d=e;E.sel=nil;E.mode=nil;a.filter=e end end
a.filter=E.d
local bt,bC=a.TownArt,a.oy
a.oy=0
bt.draw(h,E.d,av)bt.pick((E.sel-1)%a9+1)fK(h,av,E.d)a.hit(0,130,480,396,function(d,c)
local e=d and bt.touch(d,c)if e then E.sel=(E.d-1)*a9+e;E.mode=nil end
end,'plan')a.oy=bC
if E.mode=='city'and bz(h)then
local K,bq=a.Politics.ensureCityGov(h)a.bold(16,511,b('–ßwDH? ı Ó…')..a.dollars(bq),448,19)
local M,g,n=E.menu(h,0,6,635)for e=g,n do
local F=M[e]local x=a.Works.plan(h,E.sel,'build',tostring(F[1]),'city')a.btn(8+(e-g)%2*234,532+D((e-g)/2)*34,230,32,L(F[2])..' '..a.Purse.short(a.Works.usual(h,x)),function()local Q,w=E.canCity(h,E.sel)
if Q then a.Works.tender(x)else a.err=w or b('–ó .')end
end)end
a.bottom(a.go('place'));return
end
local dw,dM,cf=fx(h,E.sel,bc)a.bold(16,511,dw,448,21)a.wrap(dM,536,448,21,#cf>2 and 2 or 3)for e,g in ipairs(cf)do
local eJ=#cf>2
local fM=#cf%2==1 and e==#cf
a.btn(8+(e-1)%2*234,(eJ and 584 or 614)+D((e-1)/2)*50,fM and 464 or 230,eJ and 46 or 60,g[1],g[2])end
a.bottom(a.go(E.back or'place'))end
end,
[36]=function(aj,b,E,a,u,bz,J,S,dQ)
return function()local h,p,bc=dQ()if not h then a.screen='map';return end
local y,bs=p.d,a.Politics
a.header(b('˜: ')..u.title(p),bz(h)and b(' ‹e')or b('—ç ')..aj.mayor(p))a.tabs({b('–õˆ'),b('–ó'),b('˝')})local c=212
local function V(g,n)a.text(16,c,g,290,19);a.bold(300,c,tostring(n),168,19,true);c=c+31 end
local function aF(r)r=S(r or 0);local o=tostring(r);while true do local e;o,e=o:gsub('^(%-?%d+)(%d%d%d)','%1 %2');if e==0 then break end end;return o end
if p.ghost or not y then a.wrap(b('–óÃI&w…¡.'),212,444,26);a.bottom(a.go('town'));return end
if a.filter==1 then
V(b('–ñ'),aF(y.pop));V(b('˝'),aF(y.kids));V(b('ı'),aF(y.adults));V(b('˜'),aF(y.old))a.line(16,c,464,c);c=c+8
V(b('–†ˆ'),aF(y.work));V(b('–òˇ '),aF(y.seek));V(b('˜Q‹eqDO'),aF(y.public));V(b('¯BDŒ*+z«'),aF(y.private))
a.line(16,c,464,c);c=c+8
V(b('–ë'),aF(y.poor));V(b('˜+&@·QÈ'),aF(y.middle));V(b('–ë'),aF(y.rich))a.line(16,c,464,c);c=c+8
V(b('–†~Z‘IALEB~'),aF(y.births)..' / '..aF(y.deaths));V(b('ı'),aF(a.Purse.doctors(h)));V(b('¿√UhB~'),aF(y.crimes))
a.text(16,c+2,b('–ú˘ ')..y.care..b('„ÙDXB')..y.clean..b('„rÈ ')..y.safe..b('„@eA')..y.road,448,18)elseif a.filter==2 then
local M={}for e=1,23 do
local i=p.services and p.services[e]or p.business and p.business[e]
if i and i.count>0 then
local by,ek,aY,F=11,1,0,0
for aq=1,J(i.open,5)do local m=E.grade(h,e,aq);aY=aY+m;F=F+1;if m<by then by,ek=m,aq end end
M[#M+1]={k=e,n=i.count,o=i.open,low=by,u=ek,avg=F>0 and S(aY/F)or 0}end
end
local g,n=a.pager(716,#M,8)
for m=g,n do
local w=M[m]a.card(8,c-4,464,58,function()local av=E.plan(h)for A=1,av.n do if av[A].t=='obj'and av[A].k==w.k and av[A].u==w.u then E.show(h,A);return end end
a.err=b('¯B‡…—ç⁄EÍ&RN.')end)
a.bold(18,c+2,aj.placeName(w.k),290,19)a.bold(316,c+2,w.o..(w.n>w.o and b('  ')..w.n or''),120,19,true)a.text(18,c+28,w.avg>0 and(b('·&CW+t ')..w.avg..'/10'..(w.low<5 and b(' ¬∑  ')..w.low..b('FÔU tu')or''))or b(''),440,16)
a.bold(446,c+8,'‚Ä∫',22,26)c=c+62
end
else
local j=bs.flow(h)local bU=a.Purse.short
V(b('–†ˆ'),aF(j.work));V(b('˜ '),a.dollars(j.wage)..b('/'));V(b('ıCsQ B+Sˆ'),bU(j.pay))
V(b('¿'),aF(p.firms));V(b('–òP≈ÌB+Sˆ'),bU(j.sales))for K,e in ipairs({19,20,21,13})do local i=p.business and p.business[e];if i then V('  '..aj.placeName(e)..' ¬∑ '..i.open,bU(i.sales/bs.YEAR))end end
a.line(16,c,464,c);c=c+8
if bz(h)or a.Jobs and a.Jobs.current and a.Jobs.current.cid==h and a.Jobs.current.craftId==16 then
local gg,bq,fg=bs.ensureCityGov(h)local f9,dI,fX=bs.cityBudgetNumbers(h)V(b('˛∆eÍ'),bU(bq));V(b('–ú√ŒRJ⁄'),gg..'%');V(b('˜i B+Sˆ'),bU(f9));V(b('–†d~ B+Sˆ'),bU(dI))
V(b('–ò⁄R+S'),bU(fX));V(b('˙'),fg..'%')a.btn(8,c+4,464,48,b('˙ÀBUAAÀB”'),function()a.Purse.go('flow')end)else a.wrap(b('˛ÔqU+SŒCO~P«“ÁE—çqˇCO.'),c+4,444,24)end
end
a.bottom(a.go('town'))end
end,
[37]=function(aA,b,E,a,u,fd)
return function()a.header(b('–ú '),b('¯MFyﬂNI∆T'))a.tabs({b('–óÃIËU'),b('–ì  ')})local M={}for h,p in ipairs(u.Cities())do
if a.filter==1 then
local dN=E.tags(h)if#dN>0 then M[#M+1]={hex=p.cells[1],cid=h,name=u.title(p),sub=table.concat(dN,', '),key=-#dN}end
elseif aA.seenDay[h]and aA.visited[h]then
M[#M+1]={hex=p.cells[1],cid=h,name=u.title(p),sub=b('K+&hO ')..fd(aA.seenDay[h]),key=-aA.seenDay[h]}
end
end
if a.filter==1 then
for K,R in ipairs(a.Transit and a.Transit.vehicles or{})do
if not u.S(R.hex)then M[#M+1]={hex=R.hex,name=a.Transit.name(R),sub=b('DMP@ef')..u.name(R.hex),key=0}end
end
end
table.sort(M,function(g,n)if g.key==n.key then return g.hex<n.hex end;return g.key<n.key end)
if#M==0 then a.wrap(b('¿ÈB&C&œE œG˝^FOXFs~qoBK«= ÃIj.'),216,444,26)end
local g,n=a.pager(716,#M,6)for e=g,n do
local w=M[e]local c=208+(e-g)*83
local ad=w.hex==a.hero or w.cid and w.cid==u.S(a.hero)a.card(8,c,464,77);a.hit(8,c,ad and 464 or 334,77,function()a.sel,a.center,a.layerKey=w.hex,w.hex,nil;a.screen='map'end)a.bold(18,c+7,w.name,310,21)a.wrap(w.sub,c+34,310,19,2)
if ad then a.text(344,c+26,b(' '),120,18,true)else a.btn(344,c+10,122,56,b('¿'),function()a.sel,a.center,a.layerKey=w.hex,w.hex,nil
if w.cid and u.S(a.hero)then a.open('transit',1)else a.screen='trip'end
end)end
end
a.bottom(a.go('map'))end
end,
[38]=function(ac,c7,cj,df,bn,ar)
return function(o,l,aG,gs)if aG>=3 and gs>=1958 and o%5==0 then bn(0.2,0.24,0.8,0.56,54,8,7);ar(0.84,0.8,12);ar(0.5,0.86,13);return 56
elseif aG>=3 and o%5<=1 or aG==2 and o%6==0 then
bn(0.14,0.2,0.84,0.5,32,4,8);ar(0.3,0.76,13);ar(0.62,0.8,14);ac.car(0.5,0.95,true);return 36
elseif aG>=2 and o%5==2 then
for e=2,0,-1 do cj(0.12+e*0.25,0.22,0.23,0.4,16,10,'v',2)end
ar(0.36,0.84,10);ar(0.74,0.86,11);return 30
elseif o%5==3 then
ar(0.84,0.72,15);cj(0.16,0.2,0.5,0.42,13,11,o%2==0 and'u'or'v',3);c7(0.14,0.72,0.56,0.9,7);return 30
elseif o%5==4 then
cj(0.52,0.5,0.34,0.32,9,9,'u',2);cj(0.14,0.16,0.34,0.34,10,9,'v',1);ar(0.8,0.26,14);ar(0.24,0.78,12);return 28
end
ar(0.18,0.8,13);cj(0.28,0.24,0.5,0.4,12,11,'u',3);df(0.1,0.12,0.92,0.92);return 28
end
end,
[39]=function(ac,N,fs,au)
return function(o)local function cX(a7,cc,cU,cV,r,fw)local p,F={a7,cc,0},{}for e=0,r do local m=e/r;local dT=e%2==0 and 15-(o+e)%3*3 or 5+(o+e)%4*2;for K,t in ipairs({a7+(cU-a7)*m,cc+(cV-cc)*m,dT})do p[#p+1]=t end end
for K,t in ipairs({cU,cV,0,a7,cc,0})do p[#p+1]=t end
au(p)if fw then local g,n,l,y={N(a7,cc,0)},{N(cU,cV,0)},{N(cU,cV,8)},{N(a7,cc,8)};ac.hatch(g[1],g[2],n[1],n[2],l[1],l[2],y[1],y[2],3)end
fs(p)end
for e=0,3 do local d,c=N(0.2+e*0.2,0.84+(e%2)*0.06,0);ac.path({d-4,c,d-1,c-4,d+3,c-3,d+5,c,d-4,c})end
cX(0.2,0.66,0.72,0.66,4);cX(0.72,0.66,0.72,0.2,3,true)au({0.3,0.3,0,0.6,0.5,16});cX(0.2,0.2,0.2,0.62,3);cX(0.2,0.2,0.72,0.2,4)return 24
end
end,
[40]=function(a,c7,fH,G,J,bn,ar,cu)
return function(s)local eA=s and a.Home and a.Home.shape and a.Home.shape(s)or{2}local j,t=#eA,0
for K,r in ipairs(eA)do t=G(t,r)end
local y=0.16+t*0.11
local dk=4+j*9
local a7=0.5-y/2
if s and a.Market and not a.Market.hasYard(s)then bn(0.18,0.2,0.8,0.56,36,4,7);ar(0.4,0.8,12)
return 40 end
ar(0.88,0.78,14);fH(a7,0.24,a7+y,0.62,dk,10);cu(a7,0.24,a7+y,0.62,0,dk,{nl=J(8,t+1),fl=j,wh=5});c7(0.16,0.74,0.6,0.9,7)return dk+14
end
end,
[41]=function(ac,a8,N,a,fk,cD,fu,d9,df,ea,dh,au,G,fW,aw,dE,bn,ar,cu,eM,eP,gr)
return function(h,p,A,k)local o=aw(h*43+A,841,1000)local aG=p.class or 1
if k.t=='obj'then local j=a8[k.k];local s=20;if not k.open then cD()end;if j then s=j(o,a.year,aG,not k.open)end;return s end
if k.t=='own'then
local m=k.o
if m.w and m.k=='raze'then au({0.8,0.26,0,0.8,0.26,50,0.3,0.26,50,0.3,0.26,47,0.83,0.26,47,0.83,0.26,0});au({0.4,0.26,47,0.4,0.26,26});return G(52,dE(o))end
if m.w then return gr()end
if m.k=='m'then local e=tonumber(m.s)or m.s;if e=='homes'or e=='social'then bn(0.12,0.5,0.86,0.74,26,3,8);bn(0.12,0.12,0.86,0.34,34,4,8);return 40 end;return(a8[e]or a8[20])(o,a.year,aG)end
if m.k=='firm'then
for K,j in ipairs(a.Biz.firms)do if j.id==m.f then local e=not a.Biz.retail(j)and 13 or j.fmt==1 and 21 or 19;return a8[e](o,a.year,aG,j.cond<=0 or j.conserved)end end
return eM(o)elseif m.k=='shop'then ac.smoke(0.8,0.3,40,7);fu(0.8,0.3,3,2,0,40);dh(0.1,0.16,0.4,0.84,13,9,'v');cu(0.1,0.16,0.4,0.84,0,13,{nl=2});dh(0.42,0.4,0.72,0.84,13,9,'v');cu(0.42,0.4,0.72,0.84,0,13,{nl=2});return 44
elseif m.k=='store'then dh(0.1,0.16,0.88,0.7,15,10,'u',4);au({0.4,0.7,0,0.4,0.7,11,0.6,0.7,11,0.6,0.7,0,0.4,0.7,11});cu(0.1,0.16,0.88,0.7,0,15,{});ac.car(0.5,0.88,true);return 30
elseif m.k=='block'then local r=#m.g;bn(0.14,0.2,0.84,0.6,r*10+4,r,7,3);if math.abs(m.g[1][1])>=2 and math.abs(m.g[1][1])<=4 then fk(0.2,0.78,0.6,9)end;ac.car(0.5,0.92,true);return r*10+8
elseif m.k=='rent'then bn(0.14,0.2,0.84,0.6,38,4,8,3);ar(0.4,0.86,12);return 42
elseif m.k=='home'then
return fW(a.Works.homeAt(h,A))end
local d,c=N(0.5,0.78,0);ac.path({d,c,d,c-12,d-9,c-12,d-9,c-20,d+9,c-20,d+9,c-12,d,c-12});ac.mark({d-9,c-20,d+9,c-20,d+9,c-12,d-9,c-12})df(0.08,0.08,0.93,0.93)if m.b=='house'then return d9(o,4,aG,a.year)elseif m.b=='wood'then return eP(o)elseif m.b=='ruin'then return dE(o)elseif m.b=='field'then return ea(o)
elseif m.b=='bld'and a8[m.bk]then cD();return a8[m.bk](o,a.year,aG,true)or 20 end
return 20
end
if a8[k.t]then return a8[k.t](o,a.year,aG)end
if k.t=='wood'then return eP(o)elseif k.t=='field'then return ea(o)elseif k.t=='ruin'then return dE(o)elseif k.t=='house'then return d9(o,k.c or 5,aG,a.year)end
return eM(o)end
end,
[42]=function(dU,dW,dX,bf,bH,ac,bY,cy,fB,au,G,J,f_)
return function(h,p,y,av)
ac.begin(0,cy,479,dU,bf,bH,dW,dX)local eF={}for aY=18,-8,-1 do
for A=G(-5,aY-11),J(11,aY+5)do
local U=aY-A
local d,c=dW+(A-U)*bf,dX+(A+U+1)*bH
if d>-bf and d<480+bf and c>cy-bH and c<dU+bH+30 then
ac.at(A,U)if A>=0 and A<bY and U>=0 and U<bY then
local r=(y-1)*bY*bY+U*bY+A+1
eF[U*bY+A+1]=fB(h,p,r,av[r])or 10
au({0.04,0.96,0,0.96,0.96,0,0.96,0.04,0,0.04,0.04,0,0.04,0.96,0})elseif not(ac.lod>1 and(A+U)%2==0)then f_(h,p,y,A,U)end
end
end
end
ac.at(0,0)if not p.ghost then
for e=0,3 do ac.car(0.6+(h*7+e*31)%50/10,({3,1,5,2})[e+1],true)end
for K,g in ipairs({2.96,3.04})do au({g,6,0,g,11,0});au({g,0,0,g,-6,0});au({6,g,0,11,g,0});au({0,g,0,-6,g,0})end
end
return ac.tidy(),eF
end
end,
[43]=function(cY,bf,bH,cy,a,D,G)
return function(r)local d,c=cY.spot(r)local s=cY.cache and cY.cache.tall[r]or 20
a.g:polyline({d-bf+3,c,d,c-bH+3,d+bf-3,c})for m=0,3 do a.g:polyline({d-bf+1+m,c,d,c+bH-1-m,d+bf-1-m,c})end
local b7=G(cy+24,c-s-4)local f,aM={},false
for e=0,16 do
local t=e<=7 and e or D((7.5*7.5-(e-9)*(e-9))^0.5+0.5)if e>7 then t=G(0,t)end
local g,n=d-t,d+t
if aM then g,n=n,g end;aM=not aM
f[#f+1]=g;f[#f+1]=b7-e;f[#f+1]=n;f[#f+1]=b7-e
end
a.cut(d-9,b7-18,19,13);a.g:polyline(f);a.cut(d-2,b7-12,5,5)end
end,
[44]=function(eZ,O,E,a,aS,G,S)
return function(h,A,g,ay,aW)local k=E.plan(h)[A]local cv=O.wage(h)local x={cid=h,i=A,a=g,key=ay,pay=aW,mw=0,mat=0}if g=='raze'or g=='move'then
local aO=O.razeMan(k)if g=='raze'then x.mw,x.mat=aO,O.razeMat(h,aO)else x.mat=S(aO*cv*1.35);x.rmw=aO end
if k.t=='house'and aW=='city'then x.mat=x.mat+O.comp(h,A)end
end
if g=='build'or g=='move'then
local aO
if aW=='city'then aO=eZ[tonumber(ay)or ay]or 20;x.mat=x.mat+O.buildMat(h,aO)if g=='build'then local q=O.razeMan(k);aO=aO+q;if k.t=='house'then x.mat=x.mat+O.comp(h,A)end end
else
local l=E.buildCost(h,ay,E.firmNear(h,A))aO=G(4,S(l*0.52/cv));x.mat=S(l*0.35)end
x.mw=x.mw+aO
end
if g=='floor'then
local n=k.o
if n.add then x.mw=G(1,aS(n.add.mw or 1))else local l=a.Block.floorCost(h,n.g,n);x.mw,x.mat,x.c=G(4,S(l*0.52/cv)),S(l*0.35),l end
end
if g=='go'then x.mw=G(1,aS(k.o.mw or 1));x.mat=0 end
return x
end
end,
[45]=function(eT,O,aS,D,G,J,fY,Z,aw,S)
return function(x)local aB,cv,n={},O.wage(x.cid),D(Z()/14)local o,aL=x.cid*1000+x.i,O.k(x)local dz=O.big(x)or 1
local aO,fT=x.mw/dz,x.mat/dz
for e=1,3 do
local function q(m,r)return aw(o+e*7,n*5+861+m,r)end
local r=e==1 and 1+q(1,3)or e==2 and 4+q(1,3)or 9+q(1,5)
r=J(r,G(e+1,aS(aO/(e==3 and 1.2 or 2))))if x.a=='floor'then r=J(r,G(e,aS(aO/(e==3 and 5 or 7))))end
local eN=G(1,aS(aO/r))local fS=e==1 and 7+q(2,8)or e==2 and 20+q(2,10)or 38+q(2,17)local aQ=S(r*eN*cv*(e==1 and 0.9 or e==3 and 1.15 or 1)*(1+fS/100)+fT)
if aL>1 then aQ=fY(aQ*aL)end
aB[e]={name=eT[e][q(3,5)],n=r,pace=r*dz,men=x.pay=='city'and S(r*G(1,aL/12))or S(r*G(1,aL/2)),weeks=eN,price=aQ,first=aS(aQ*0.4),k=e,late=e==1 and 48+q(4,17)or e==2 and 22+q(4,13)or 5+q(4,8),
scam=e==1 and 1+q(5,2)or e==2 and 1 or 0,early=e==1 and 0 or e==2 and 8+q(6,7)or 32+q(6,16)}end
return aB
end
end,
[46]=function(eR,aj,O,E,u,D,G,S)
return function(h,A,fr)local k=E.plan(h)[A]local p=u.Cities()[h]local e=k.t=='obj'and k.k or k.t=='own'and k.o.k=='m'and(tonumber(k.o.s)or k.o.s)or k.t
if k.t=='house'then return 3+D((k.c or 5)*0.7)end
if e=='park'or e=='sq'then return 5+(p.class or 1)elseif e=='church'then return 14 elseif e=='homes'or e=='flat'or e=='social'then return 9 end
local g=eR[e]if not g then return k.t=='obj'and aj.private(e)and 10 or 0 end
if k.t=='obj'and not k.open then return 1 end
local K,fQ,ed,bj=O.loss(h,e)local aI=bj-fQ+ed-1
if k.t=='own'and bj==0 then aI=ed-1 end
local r=aI>=G(1,bj)and 1 or aI>=1 and G(2,S(g[1]/(aI+1)))or g[1]
return fr and G(1,S(r*0.6))or r
end
end,
[47]=function(I,aj,b,O,E,a,ck,Z,cQ)
return function(h,A)local Q,F=O.can(h,A,'close');if not Q then return false,F end
local k=E.plan(h)[A]if k.t~='obj'then return false end
local ay=ck(k)local b9=(O.gone[h]or{})[ay]if not b9 and not k.open then return false,b('–óÃIA sÂ:RCQN@Uœ.')end
if b9 and E.grade(h,k.k,k.u)<=1 then return false,b('–óÍ&COJZ‘G–¢LIÁE].')end
local r=O.anger(h,A,true)return I.tx(function()if b9 then cQ(h,ay,nil);a.Politics.changeApproval(h,2)else cQ(h,ay,Z());a.Politics.changeApproval(h,-r)end
aj.refresh();E.touch()a.log(b('–ú—ç'),aj.placeName(k.k)..(b9 and b(':WVBXÂ.')or b('fsÂF~yUC-')..r..'%.'))return true
end)end
end,
[48]=function(I,aj,al,b,O,L,E,a,aS,D,ck,G,J,an,aW,bD,cQ)
return function(x,W)local h,A=x.cid,x.i
local k=E.plan(h)[A]local q
local l=an(h)[A]local aT=x.pay=='city'local j=not aT and(x.key=='shop'or x.key=='store')and E.firmNear(h,A)or nil
local b_=0
if x.a=='raze'then
if aT then local Q,F=O.can(h,A,'raze');if not Q then return false,F end;b_=(k.t=='ruin'or k.t=='wood'or k.t=='field')and 0 or O.anger(h,A)end
q={k='raze',to=aT and'clear'or'lot',c=l and l.c or nil,b=l and l.b or nil,bk=l and l.bk or nil}elseif x.a=='build'then
if aT then q={k='m',s=x.key};if k.t=='house'then b_=O.anger(h,A)end else q={k=x.key,f=j and j.id or nil,c=(l and l.c or 0)+O.usual(h,x)}end
elseif x.a=='move'then
local Q,F=O.can(h,A,'move');if not Q then return false,F end
local U=E.site(h)if not U then return false,b('˜y~]htA‹eC…·J‘.')end
q={k='m',s=x.key,mv=A,rw=x.rmw}
A=U
elseif x.a=='floor'then q=l and(l.add or{k='floor',c=x.c})else q=l end
if not q or x.a=='floor'and W.crew then return false end
local b7=aT and'c'or nil
local bg={py=q.py or b7,f=q.f or j and j.id}local a1=W.crew and x.mat or W.first
if bD(bg,h)<a1 then return false,(bg.py=='c'and b('ı Ó…')..a.dollars(bD(bg,h))..b('FÔﬁ')or b('¯ '))..a.dollars(a1)..'.'end
local dj
if W.crew then
local a4
dj,a4=O.hands(h)if aT or not dj or W.crew>a4 then return false,b('˜y~Œ ORN.')end
end
return I.tx(function()aW(bg,h,a1)q.py=bg.py
q.mw=x.mw;q.st=nil
if W.crew then q.cw={f=dj.id,n=W.crew};q.ct=nil;q.w=O.crewWeeks(x.mw,W.crew)
else
local cq=W.price-W.first
q.cw=nil;q.w=W.weeks
q.ct={n=L(W.name),p=W.pace or W.n,r=cq,q=aS(cq/W.weeks),d=W.late,s=W.scam,e=W.early,t=W.weeks}end
if x.a=='raze'then
local ay=ck(k)if ay then cQ(h,ay,'x')end
if not aT and k.t=='own'then
local m=k.o
if m.k=='home'then local s=O.homeAt(h,A);if s then al.removeProp(h,s)end
elseif m.k=='shop'then local w=O.firm(m.f);if w then a.Plant.rooms(w);w.ext=G(0,(w.ext or 1)-1);a.Plant.shrink(w);q.b=nil end end
end
end
if x.a=='floor'then l.add=q else an(h)[A]=q end
if b_>0 then a.Politics.changeApproval(h,-b_)end
if aT and k.t=='obj'and aj.private(k.k)then a.Mayor.susp=J(100,a.Mayor.susp+14)end
E.touch();aj.refresh()local go=q.k=='raze'and b('')or q.mv and b('LU‘f')..a.lower(E.ownName(q))or E.ownName(q)
a.log(aT and b('–ú—ç')or b('˜'),b('¯: ')..go..', '..(q.ct and q.ct.n or b(' '))..b('F+Sf')..q.w..(b_>0 and b('G˙yUC-')..b_..'%'or'')..'.')
E.sel=A;E.d=D((A-1)/36)+1
return true
end)end
end,
[49]=function(b,L,E,a)
return function(x)
if x.a=='sec'then return b('¿zDHT')end
local k=E.plan(x.cid)[x.i]if x.a=='build'then return b('¿·HMf')..(x.pay=='city'and L(E.MKEY[x.key][2])or({shop=b('˘'),store=b(''),home=b(''),rent=b('~Œ@^')})[x.key]or a.Block.label(x.key))end
if x.a=='move'then return b('¿LU√f')..E.nameOf(x.cid,x.i)end
if x.a=='floor'then return b('¯DH÷—ç')end
if x.a=='go'then return b('˝·H÷[Q')end
if k.t=='own'and k.o.k=='lot'and k.o.b and k.o.b~='wood'then return(k.o.b=='house'and b('˜: ')or b('–†dDMf'))..a.lower(L(E.LAND[k.o.b]))end
return(k.t=='own'and k.o.b=='wood'or k.t=='wood')and b('€≈÷Hˇ')or b('˜: ')..E.nameOf(x.cid,x.i)end
end,
[50]=function(b,O,L,E,a,an,bD,eG)
return function()local x=O.job
if not x then a.screen='town';return end
local h=x.cid
local aT=x.pay=='city'
local ew=an(h)[x.i]local fV=bD({py=aT and'c'or nil,f=x.fid or ew and ew.f or(x.key=='shop'or x.key=='store')and(E.firmNear(h,x.i)or{}).id or nil},h)a.header(eG(x),(aT and b(' Ó…')or b('  '))..a.dollars(fV)..b(' ¬∑  ')..a.dollars(O.wage(h))..b('/'))
local function a5(W)if x.a=='sec'then
local Q,F=a.Plant.begin(x,W)if Q then O.job=nil;a.screen='plant'else a.err=F or b('˜ .')end
return
end
local Q,F=O.start(x,W)if Q then O.job=nil;a.screen=x.a=='floor'and'block'or'town';E.cid=h;E.mode=nil else a.err=F or b('˜ .')end
end
local c=74
local cr=(x.a=='raze'or x.a=='build'and E.plan(h)[x.i].t=='house')and aT and O.anger(h,x.i)or 0
local Y=(E.plan(h)[x.i]or{}).t
if Y=='ruin'or Y=='wood'or Y=='field'then cr=0 end
for K,j in ipairs(O.offers(x))do
a.card(8,c,464,130)a.bold(18,c+7,L(j.name),440,20)a.text(18,c+35,b('ˆ ')..j.men..b('„R+SI')..j.weeks..b('„PœE')..a.dollars(j.price),440,19)a.text(18,c+61,b('⁄” Q”f')..j.late..'%'..(j.early>0 and j.weeks>1 and b('„ OCHTf')..j.early..'%'or''),440,17)
a.text(18,c+85,j.scam>0 and b('⁄”*HD')or b('…K~Z'),270,17)a.text(18,c+106,j.scam>0 and b(' : ')..j.scam..'%'or b(' '),270,17)a.btn(266,c+82,198,42,b('–ê ')..a.dollars(j.first),function()
a.confirm(eG(x)..'?',L(j.name)..b(':  ')..a.dollars(j.first)..b('WdF·J]C')..a.dollars(j.price-j.first)..b('ÙDATˆR+Sˆ.')..(cr>0 and b(' ˙ -')..cr..'%.'or''),function()a5(j)end,b('¯'))
end)c=c+136
end
if x.a=='floor'then
a.wrap(b('–óÍ&C¡ —çwt OXNFﬁ[Ò ]:@~RC∆«ˆÙDFDIZ˘VW—ä+NG¿X^PL”=.'),c+6,444,23,4)
elseif not aT then
local j,a4=O.hands(h)a.bold(16,c+4,b('˜ '),448,19)if j then
a.text(16,c+30,j.name..b(':Wy~ﬁ')..a4..b('„ËQLJ ')..a.dollars(x.mat),448,17)local d=8
for K,r in ipairs(a4>=100 and{20,60,100}or a4>=20 and{5,10,20}or{1,3,6})do
if r==1 or r<=a4 then
a.btn(d,c+54,150,50,r..b(' . ¬∑ ')..O.crewWeeks(x.mw,r)..b(' '),function()a5({crew=r})end)d=d+157
end
end
a.wrap(b('–ñJV◊C¡ T y]Fﬁ ˘Î—çA≈AD◊NËUG–õˆhK^ËÊﬁy÷ZAÒ”.'),c+112,444,20,3)
else a.wrap(b('˝ —ç⁄EÔﬁÿ¡@SE —ç^‹eCAy~ŒCOÛ'),c+30,444,21,2)end
else
a.wrap((cr>0 and b('–ìe…+VÁŒf~yUC-')..cr..'%. 'or'')
..(x.a=='move'and b('˜[JBKDH«RVFK^“CCˆAÃ” DHG–ìeRœE…KLN.')or x.key=='social'and(function()local g,n=O.social(h,x.i);return b('˛  ,   +')..g..b('%F·«SŒC‘+AX&” -')..n..'%.'end)()
or b('¯VrVËÊﬁ»TCC+SG–ïA Ó……N@UœFOXBD◊N.')),c+6,444,22,5)end
a.bottom(a.go(x.a=='sec'and'plant'or x.a=='floor'and'block'or'town'))
end
end,
[51]=function(aj,b,O,E,a,u,ck,bz)
return function()local h,A=E.cid or u.S(a.hero),E.sel
if not h or not A or not bz(h)then a.screen='town';return end
local k=E.plan(h)[A]local dw=E.nameOf(h,A)local K,bq,fe=a.Politics.ensureCityGov(h)a.header(dw,b('Ó∆')..a.dollars(bq)..b('„ ~yUC')..fe..'%')
local c=76
local function cn(dp,dJ,bP)a.card(8,c,464,92,bP)a.bold(18,c+8,dp,436,21)a.wrap(dJ,c+37,436,22,2)c=c+100
end
local function dO(bP)return function()local Q,F=bP();if not Q then a.err=F or b('˜ .')end end end
local Q,bW=O.can(h,A,'raze')
if not Q then a.wrap(bW or b('˜ —çﬂD^‹eRœES»…ÊN.'),84,444,25);a.bottom(a.go('town'));return end
local g=O.anger(h,A)local dB=k.t=='ruin'or k.t=='wood'or k.t=='field'local eu=O.plan(h,A,'raze',nil,'city')
local ay=k.t=='obj'and tostring(k.k)or k.t=='own'and k.o.s or k.t
local b9=k.t=='obj'and O.gone[h]and O.gone[h][ck(k)]local dF=k.t=='obj'and aj.private(k.k)if E.MKEY[ay]and not dF then
local em=O.plan(h,A,'move',ay,'city')cn(b('¿LU√A¬∑ ÈYE')..a.dollars(O.usual(h,em)),b('KDH÷VC∆y~^Ë√FK^W√A—ç;Rw…yM='),function()O.tender(em)end)
end
if k.t=='obj'and not dF then
local i=E.grade(h,k.k,k.u)if k.open and i<9 then cn(b('˙tuH»¬∑ ')..a.dollars(E.fixCost(h,k.k,i)),b('·&C')..i..b('/10,    4;  +2%'),dO(function()return E.repair(h,k.k,k.u)end))end
if b9 then cn(b('˙ '),b('·&C')..i..b('/10,  +2%;     '),dO(function()return O.close(h,A)end))elseif k.open then cn(b('ÏÂI¬∑ ~yUC-')..O.anger(h,A,true)..'%',b('ÃQﬁA—çu^MÕˆNFﬁÍ&Cz¡PﬂÈq~BBBOJM='),dO(function()return O.close(h,A)end))end
end
local gf=dB and b('&w…‰')or b('~yUC-')..g..'%'local cg=dF and b('; oÕN JVQ=FËÊN jNM')or k.t=='obj'and g>=5 and b('; jUP‹eCN')or k.t=='house'and b(';P ˘UP~« XDŒCZ˘j')or''
cn(b('˜√A¬∑ ÈYE')..a.dollars(O.usual(h,eu)),gf..cg,function()O.tender(eu)end)a.wrap(b('–†ŒhKÈ:W[JBKDH÷jUFK^W]MG˙y~=ﬂDÈËÊﬁsDH÷tﬂ~].'),c+6,444,23,3)
a.bottom(a.go('town'))end
end,
[52]=function(eS,as,a,u,d2,c8,G,J,aw,S)
return function(h)local p=u.Cities()[h]if not p or p.ghost then return{}end
local n,aB=c8(14),{}local cC={}local eC=false
for K,l in ipairs(p.cells)do for y=1,6 do local r=u.near(l,y);if r and u.W(r)~=nil then eC=true end end end
for K,o in ipairs(eS)do
if a.year>=o[4]and a.year<=o[5]+22 and(o[2]~='boat'or eC)then cC[#cC+1]=o end
end
local r=3+J(3,p.class)local ct={}for e=1,r do
local o=cC[aw(h*71+e,n+91,#cC)]if o and not ct[o[1]]then
ct[o[1]]=true
local bd=a.year<=o[5]and aw(h*73+e,n+92,3)==1 and(o[2]~='car'or p.class>=2)
local bO=bd and 10 or 1+aw(h*79+e,n+93,8)local ez=bd and 10 or J(9,bO+aw(h*83+e,n+94,3)-1)local cm=a.year>o[5]and 0.8 or 1
local aQ=G(4,S(o[6]*(bd and 1 or(0.16+0.065*ez))*cm*(88+aw(h*89+e,n+95,27))/100))local ay=h..':'..n..':'..o[1]
if not as.sold[ay]then aB[#aB+1]={s=o,new=bd,cond=bO,said=ez,price=aQ,key=ay,who=d2[aw(h+e*7,n+96,#d2)]}end
end
end
return aB
end
end,
[53]=function(I,b,as,L,bK,a,D,G,Z)
return function(k)
local f=a.person
if f.cash<k.price then return false,b('¯  ')..a.dollars(k.price-f.cash)..'.'end
return I.tx(function()f.cash=f.cash-k.price
as.sold[k.key]=Z()local cW=1
for K,R in ipairs(bK.vehicles)do cW=G(cW,R.id+1)end
bK.vehicles[#bK.vehicles+1]={id=cW,kind=k.s[2],hex=a.hero,cond=k.cond,fuel=k.s[2]=='car'and D(k.s[10]/(k.new and 1 or 3))or 0,m=k.s[1]}bK.activeVid=cW;bK.syncHere()a.log(b('¿'),L(k.s[3])..', '..a.dollars(k.price)..'.')
if k.said>k.cond then a.err=b('˝^BƒZ‘:W·&C…')..k.said..b(',  ')..k.cond..'/10.'end
return true
end)end
end,
[54]=function(a,u,D)
return function(d,c,o)
local ao,bC=u.Art,a.oy
c=c+bC;a.oy=0
local ap,e=o[1],o[2]local function bG(at,q)ao.stroke({at-q,c,at-D(q*0.7),c-D(q*0.7),at,c-q,at+D(q*0.7),c-D(q*0.7),at+q,c,at+D(q*0.7),c+D(q*0.7),at,c+q,at-D(q*0.7),c+D(q*0.7),at-q,c});ao.ink(at-1,c-1,3,3)end
if ap==1 or ap==9 then
bG(d+12,10);bG(d+46,10)ao.stroke({d+12,c,d+22,c-16,d+40,c-16,d+28,c,d+12,c,d+22,c-16,d+20,c-20,d+26,c-20,d+22,c-16,d+28,c,d+40,c-16,d+46,c,d+39,c-22,d+45,c-24})if ap==9 then ao.ink(d+24,c-12,14,9);ao.ink(d+18,c-22,18,4)end
elseif e=='cart'then
bG(d+14,9);bG(d+46,9)ao.stroke({d+4,c-10,d+58,c-10,d+62,c-22,d+2,c-22,d+4,c-10,d+4,c-16,d+60,c-16})if ap==4 then ao.stroke({d+4,c-22,d+6,c-38,d+20,c-43,d+44,c-43,d+58,c-38,d+60,c-22,d+44,c-22,d+44,c-43,d+20,c-43,d+20,c-22})elseif ap==3 then ao.stroke({d+4,c-22,d+8,c-36,d+30,c-38,d+34,c-30,d+14,c-22})end
ao.stroke({d+60,c-14,d+74,c-12})elseif e=='boat'then
ao.stroke({d+2,c-8,d+70,c-8,d+60,c+4,d+12,c+4,d+2,c-8,d+12,c-4,d+66,c-4})if ap==16 then ao.stroke({d+34,c-8,d+34,c-44,d+60,c-12,d+34,c-12,d+34,c-40,d+14,c-12,d+34,c-12})elseif ap==17 then ao.stroke({d+24,c-8,d+28,c-20,d+46,c-20,d+50,c-8,d+37,c-8,d+37,c-20})end
ao.stroke({d-2,c+8,d+8,c+6,d+18,c+8,d+28,c+6,d+38,c+8,d+48,c+6,d+58,c+8,d+70,c+6})elseif ap==8 or ap==14 then
bG(d+14,8);bG(d+58,8)ao.stroke({d+2,c-5,d+2,c-30,d+42,c-30,d+42,c-5,d+2,c-5,d+2,c-22,d+42,c-22,d+42,c-14,d+2,c-14})ao.stroke({d+44,c-5,d+44,c-28,d+58,c-28,d+63,c-16,d+72,c-14,d+72,c-5,d+44,c-5});ao.stroke({d+48,c-17,d+48,c-24,d+56,c-24,d+59,c-17,d+48,c-17})
else
local by=ap==13 or ap==10 or ap==12
bG(d+15,8);bG(d+56,8)ao.stroke({d+2,c-4,d+2,c-15,d+14,c-18,d+20,c-(by and 29 or 33),d+(by and 42 or 46),c-(by and 29 or 33),d+(by and 52 or 48),c-18,d+70,c-14,d+72,c-4,d+2,c-4,d+2,c-10,d+72,c-10})ao.stroke({d+19,c-18,d+23,c-27,d+32,c-27,d+32,c-18,d+19,c-18});ao.stroke({d+35,c-18,d+35,c-27,d+42,c-27,d+46,c-18,d+35,c-18})
end
a.oy=bC
end
end,
[55]=function(I,b,as,L,a,u,fq,D,Z)
return function()local h,f=u.S(a.hero),a.person
local p=h and u.Cities()[h]if not p or p.ghost then a.screen='map';return end
a.header(b('–†]“OK'),b('˛¡ ')..a.dollars(f.cash)..b('„ y—äUËUˆ= OP@C+S'))
local M=as.vehicles(h)if#M==0 then a.wrap(b('˜dRw&œE…‰Í¡GÏMCL’*≈R+S.'),84,444,26)end
local g,n=a.pager(632,#M,4)for e=g,n do
local k=M[e]
local o,c=k.s,70+(e-g)*138
local cJ=k.new or as.sharp(f)or as.seen[k.key]a.card(8,c,464,132)fq(20,c+56,o)a.bold(108,c+8,L(o[3]),240,20)a.bold(352,c+8,a.dollars(k.price),112,20,true)a.text(108,c+34,k.new and b(', 10/10')or cJ and(b('‰ÒUf')..k.cond..'/10')or(b('EV oB')..k.said..'/10'),250,17)
a.text(108,c+56,L(o[13])..(k.new and''or' ¬∑ '..L(k.who)),356,16)a.text(18,c+80,b(' +')..o[11]..b(' ')..(o[10]>0 and b(' ¬∑  ')..o[10]or''),216,16)a.text(18,c+102,b('d*”f')..D(5/o[8]+0.5)..b('›*E‘'),216,16)
if not cJ then
a.btn(236,c+80,112,46,b('˙ $3'),function()if f.cash<3 then a.err=b('¯ $3.');return end
I.tx(function()f.cash=f.cash-3;as.seen[k.key]=Z()end)a.err=k.cond<k.said and b('–ú&rTJ‹YV:ÎSC')..k.cond..'/10.'or b('–ú&›ÔfoRC¡.')
end)end
a.btn(352,c+80,112,46,b('˛'),function()a.confirm(b('˛: ')..L(o[3])..'?',b('–¶ ')..a.dollars(k.price)..b('F·&C')..(cJ and k.cond or k.said)..'/10'..(cJ and''or b('WEV ['))..b('. –£  ')..a.dollars(f.cash)..'.',function()
local Q,F=as.buyVehicle(k);if Q then a.open('transit',2)else a.err=F end
end,b('˛'))end)end
a.bottom(a.go('transit'))end
end,
[56]=function(cZ,al,as,u,c8,G,J,aw,S)
return function(h)local p=u.Cities()[h]local cB=p and not p.ghost and al.homePrice(p)if not cB then return{}end
local n,aB,ct=c8(28),{},{}for e=1,3+J(3,p.class)do
local cb=aw(h*61+e,n+71,#cZ)local eK=aw(h*71+e,n+74,#cZ[cb][8])local s=cZ[cb]if p.class>=s[6]and not ct[cb]then
ct[cb]=true
local bO=1+aw(h*67+e,n+72,9)local ay='h'..h..':'..n..':'..cb
if not as.sold[ay]then
local dD=0
for K,m in ipairs(s[8][eK])do dD=dD+m end
aB[#aB+1]={tp=cb,h=s,shape=s[8][eK],rooms=dD,cond=bO,key=ay,price=G(20,S(cB*s[2]*(0.34+0.07*bO)*(90+aw(h+e,n+73,21))/100))}end
end
end
table.sort(aB,function(d,c)return d.price<c.price end)
return aB
end
end,
[57]=function(I,aj,al,b,as,L,a,u,G,Z,S)
return function(h,k)local f,p=a.person,u.Cities()[h]if f.cash<k.price then return false,b('¯  ')..a.dollars(k.price-f.cash)..'.'end
return I.tx(function()f.cash=f.cash-k.price
local ex=S((aj.monthlyRoomRent(p)or 40)*k.h[2])
local ag={}for e in pairs(k.h[5])do ag[e]=1 end
local bd={cond=k.cond,upkeep=G(4,S(ex*0.18)),tenant=false,rentRate=ex,tp=k.tp,f=k.h[2],up=ag}a.Home.rooms(bd,k.shape)for A,s in pairs(a.Owner.notice(h))do if s~=true and s.key==k.key then bd.at=A end end
a.estate=al.addProp(h,bd)if bd.at then a.Town.own[h]=a.Town.own[h]or{};a.Town.own[h][bd.at]={k='home'};a.Town.touch()end
as.sold[k.key]=Z()a.log(b('˝'),L(k.h[1])..', '..u.title(p)..b('fÀUEB')..a.dollars(k.price)..'.')
return true
end)end
end,
[58]=function(b,as,L,a,u,dm)
return function()local h,f=u.S(a.hero),a.person
local p=h and u.Cities()[h]if not p or p.ghost then a.screen='map';return end
a.header(b('–ñZ¡Î‰Í'),u.title(p)..b(' ¬∑ ¡ ')..a.dollars(f.cash)..b('„RVCTh=˘'))
local M=as.homes(h)if#M==0 then a.wrap(b('˜dRœE…‰ÍˆGÏMCL’Ë=˘.'),84,444,26)end
local g,n=a.pager(632,#M,4)for e=g,n do
local k=M[e]local c=70+(e-g)*138
a.card(8,c,464,132)
dm(14,c+84,k.shape,k.h[4])a.bold(104,c+8,L(k.h[1]),250,20)a.bold(356,c+8,a.dollars(k.price),108,20,true)a.text(104,c+34,b(' ')..k.rooms..(#k.shape>1 and b(', —ç ')..#k.shape or'')..b('„W·G')..k.cond..'/10'..(k.h[4]and b(' ¬∑ ')or''),356,17)
a.text(104,c+56,L(k.h[7]),356,16)local d={}for K,aq in ipairs(a.Home and a.Home.UP or{})do if k.h[5][aq[1]]then d[#d+1]=a.lower(a.Home.upName(aq,h))end end
for K,aq in ipairs(a.Home and a.Home.ROOMS or{})do if k.h[5][aq[1]]then d[#d+1]=a.lower(L(aq[2]))end end
a.text(18,c+94,#d>0 and b('C√f')..table.concat(d,', ')or k.cond<4 and b('ÔUÕÁhtu')or'',326,16)
a.btn(352,c+80,112,46,b('˛'),function()a.confirm(b('˛: ')..L(k.h[1])..'?',b('–¶ ')..a.dollars(k.price)..b('F·&C')..k.cond..b('/10. –£  ')..a.dollars(f.cash)..'.',function()
local Q,F=as.buyHome(h,k);if Q then a.screen='estate'else a.err=F end
end,b('˛'))end)end
a.bottom(a.go('housing'))end
end,
[59]=function(I,al,b,as,e9,a,u,dm,G,S)
return function()local s,h=a.Home.target()if not s then a.screen=u.S(a.hero)and'housing'or'map';return end
local f,p=a.person,u.Cities()[h]
local ag=s.up or{}local ej=s==al.ownedHome[h]and f.housing=='own'a.header(as.homeName(s),u.title(p)..b('„W·&C')..s.cond..'/10 ¬∑ '..e9(s.cond))a.card(8,72,464,96)dm(14,160,a.Home.shape(s),as.hasYard(s))
a.text(116,82,b('˜~L&C$')..G(1,S(s.upkeep/4))..b('PR+Sˆ'),348,18)a.text(116,108,b('¿H»ÊﬁB')..a.dollars(al.homeValue(h,s)),348,18)a.bold(116,134,s.tenant and(s.cond>=3 and b('˝ $')..al.rentIncome(s,p)..b('PR+Sˆ')or b('–ñZ˘VRN:RU tu'))or ej and b('–ó  ¡')or b('¿'),348,19)
a.bold(16,182,b('˛ pKN='),448,19)local function du(c,bB,dp,dJ,bP)a.card(8,c,464,58,bP)if bB then a.box(11,c+3,458,52);a.box(12,c+4,456,50)end
a.bold(20,c+6,(bB and'‚óè 'or'')..dp,440,19)a.text(20,c+32,dJ,440,16)end
du(210,ej,b('–ñ  '),b(' : +75 ,  -8  '),function()if a.Home.ownRooms(s)==0 then a.err=b('ıC^QWÍŒFj^ IœG˙y~MCXÕ ~Ô.');return end
I.tx(function()al.moveInto(h,s)end)end)du(274,s.tenant and s.mode==nil,b('˜ˆ '),'$'..al.rentIncome(s,p,'family')..b('PR+SˆF]WKŒ'),function()if s.cond<3 then a.err=b('˜[JBtufXÕ 3/10.');return end
I.tx(function()s.tenant,s.mode=true,nil;al.syncHousing()end)if f.housing=='none'then a.err=b('˜Í]G–¢LIjWj^RUﬂYf˚–ìC¸.')end
end)local c9=a.Home.roomIncome(s,p)du(338,s.tenant and s.mode~=nil,b('˜Íˆ*E^Qj'),c9>0 and('$'..c9..b('PR+SˆF^QrWÍf')..a.Home.count(s,'rent')+a.Home.count(s,'dorm')+a.Home.count(s,'shop')+a.Home.count(s,'plant'))or b('[JBX+MCK —çw^Q'),function()
if s.cond<3 then a.err=b('˜[JBtufXÕ 3/10.');return end
local function bB()I.tx(function()s.tenant,s.mode=true,'rooms';al.syncHousing()end)end
if c9>0 then bB()else
local r,aQ,a5=a.Home.allLet(s,'rent')
a.confirm(b('¿L+S»C^QrWÍ?'),b('˛: ')..r..b(', ˘ ')..a.dollars(aQ)..b('G¿E~]hËÊﬁU«I ˚˛^Q¸.'),function()if a5()then bB()end end,b('¿L+SQ'))
end
end)a.btn(8,408,228,56,b('–† $')..al.repairCost(h,s)..' (+1)',function()local l=al.repairCost(h,s)if s.cond>=10 then a.err=b('ı¡P XŸ^W·&.');return end
if f.cash<l then a.err=b('¯CQN@Uœ.');return end
I.tx(function()f.cash=f.cash-l;s.cond=s.cond+1;s.wear=0 end)end)a.btn(244,408,228,56,b('˛')..': '..a.Home.total(s),a.go('home_up'))if not ag.furn then a.btn(8,470,464,52,b('–ú  ˘ ¬∑ $22 ( +20%)'),function()a.Home.buildKey('furn')end)
else a.text(16,484,b('–ú  ˘ :  +20%.'),448,18)end
a.btn(8,530,464,52,b('¿H»B')..a.dollars(al.homeValue(h,s)),function()local R=al.homeValue(h,s)a.confirm(b('¿?'),as.homeName(s)..b('G€rMC')..a.dollars(R)..b('GıL”ISÀRS.'),function()
I.tx(function()f.cash=f.cash+R;al.removeProp(h,s);a.estate=nil;a.log(b('˝'),as.homeName(s)..', '..u.title(p)..b(':*H◊EB')..a.dollars(R)..'.')end)a.open('housing',2)end,b('¿'))end)a.wrap(b('–óBTCZ¡WÒ*LÿEL” $4RJ⁄BË=˘G¿QBOD¡WW·&tFXUtF~hAN^.'),594,444,22,4)
a.bottom(function()a.open('housing',2)end)end
end,
[60]=function(aa,z,bE,_)
return function(d,t,p,i,o,dv)z({d+9,i-27,d+7,i-31,d+10,i-34,d+8,i-38})_(d+6,i-25,9,4);aa(d+2,i-20,17,20);_(d+6,i-12,9,7);z({d+4,i-16,d+17,i-16})if dv and t>50 then aa(d+21,i-33,13,33);z({d+21,i-22,d+34,i-22});_(d+23,i-19,2,6);d,t=d+14,t-14 end
local m=d+24
if t>44 then z({m,i,m,i-13,m-2,i-13,d+t-3,i-13,d+t-3,i-14,m-2,i-14,m-2,i-13});z({d+t-6,i-13,d+t-6,i});bE(m+7,i-17,2);aa(m+13,i-19,4,5)end
local c=p+15
for e=0,2 do aa(d+t-8-e*7,c-6-e%2*2,4,6+e%2*2)end
z({d+t-26,c,d+t-2,c,d+t-2,c+1,d+t-26,c+1})
end
end,
[61]=function(a,D,aa,J,z,cp,f3,bS,b8)
return function(d,t,p,i,o)if t>60 then
if a.year>=1955 then aa(d+t-17,i-20,15,12);aa(d+t-15,i-18,9,8);z({d+t-10,i-20,d+t-14,i-28,d+t-10,i-20,d+t-5,i-27})else aa(d+t-16,i-20,14,12);bS(d+t-14,i-18,10,8,2)end
z({d+t-15,i-8,d+t-15,i,d+t-15,i-8,d+t-4,i-8,d+t-4,i})
end
cp(d+16,i-2,true)local n=J(t-8,42)aa(d+2,i-14,5,12);aa(d+n-2,i-14,5,12);aa(d+7,i-9,n-9,6);b8(d+8,i-19,n-11,9,5);aa(d+7,i-20,n-9,12)z({d+4,i-2,d+4,i});z({d+n,i-2,d+n,i})f3(d+D(t/2)-10,p+8,20,13)end
end,
[62]=function(D,aa,G,z,cp)
return function(d,t,p,i,o)
local n=t>52 and t-22 or t-4
if t>52 then cp(d+t-11,i-1,true);aa(d+t-17,i-10,12,9);z({d+t-18,i-10,d+t-18,i-22,d+t-15,i-22,d+t-15,i-10})end
local r=G(3,D((i-p-10)/13))for e=0,r-1 do
local c=i-2-e*13
local f,aM,m={},false,d+4
while m<d+n-2 do
local s=7+(m*7+e*5+o)%4
if(m+e)%11~=0 then for U=0,1 do local g,w=c,c-s;if aM then g,w=w,g end;aM=not aM;f[#f+1]=m+U;f[#f+1]=g;f[#f+1]=m+U;f[#f+1]=w end end
m=m+3
end
z(f);z({d+2,c+1,d+n,c+1})end
z({d+2,i,d+2,i-r*13,d+n,i-r*13,d+n,i,d+n-1,i,d+n-1,i-r*13})end
end,
[63]=function(aa,J,z,_)
return function(d,t,p,i,o)
local n=J(t-4,48)_(d+8,i-22,10,5);z({d+13,i-22,d+13,i-27,d+9,i-27,d+17,i-27});aa(d+n-16,i-23,11,6)_(d+2,i-17,n,3);_(d+5,i-14,3,14);_(d+n-4,i-14,3,14);z({d+8,i-5,d+n-4,i-5})local c=p+10
z({d+6,c,d+20,c+4,d+20,c+9,d+18,c+7,d+16,c+8,d+14,c+6,d+12,c+7,d+10,c+5,d+8,c+5,d+6,c})
_(d+25,c,8,4);z({d+28,c+4,d+28,c+14,d+29,c+14,d+29,c+4});z({d+38,c,d+38,c+8,d+36,c+13,d+40,c+13,d+39,c+8,d+39,c})end
end,
[64]=function(aD,D,aa,J,z,_)
return function(d,t,p,i,o)local n=J(t-16,36)for e=0,5 do local m=d+3+e*n/5;z({m,i-4,m,i-20})end
z({d+2,i-20,d+3+n,i-20,d+3+n,i,d+3+n,i-4,d+2,i-4,d+2,i,d+2,i-20});_(d+5,i-9,n-4,4)
aa(d+t-9,i-7,7,7);aa(d+t-8,i-14,6,6);aD(d+t-14,i-3,3)local l=d+D(n/2)z({l,p,l,p+8,l-12,p+10,l-12,p+15,l-14,p+18,l-10,p+18,l-12,p+15,l-12,p+10,l,p+8,l,p+17,l-2,p+20,l+2,p+20,l,p+17,l,p+8,l+12,p+10,l+12,p+15,l+10,p+18,l+14,p+18,l+12,p+15})
end
end,
[65]=function(aD,D,aa,J,z,cp,_)
return function(d,t,p,i,o)z({d+9,i-25,d+9,p});z({d+11,i-25,d+11,p})for e=0,2 do aD(d+6+e*4,i-24-e%2*2,2)end
_(d+5,i-11,9,6);aa(d+2,i-21,16,21)for e=0,2 do local m=d+22+e*7;z({m,i-32,m+3,i-36,m,i-40,m+3,i-44,m,i-48})end
local n=J(t-24,44)local m=d+t-n
cp(m+n-12,i-23,true)_(m+D(n/2),i-23,n-D(n/2),3);_(m,i-11,n,3)z({m+n-2,i-20,m+n-2,i});z({m+D(n/2)+1,i-20,m+D(n/2)+1,i-11});z({m+2,i-8,m+2,i})
if t>52 then aa(m+5,i-18,9,7);z({m+5,i-15,m+14,i-15});z({m+9,i-18,m+6,i-25,m+9,i-18,m+9,i-27,m+9,i-18,m+13,i-25})end
end
end,
[66]=function(aD,D,aa,aJ,J,z,bE,_)
return function(d,t,p,i,o)local n=J(t-4,66)local g=d+2
aD(g+D(n*0.22),i-5,5);aD(g+D(n*0.78),i-5,5)z({g+n*0.34,i-17,g+n*0.4,i-25,g+n*0.68,i-25,g+n*0.76,i-17});z({g+n*0.54,i-25,g+n*0.54,i-8})
_(g+n-3,i-14,3,3);z({g+n*0.46,i-13,g+n*0.5,i-13})z({g,i-7,g,i-15,g+4,i-17,g+n*0.3,i-18,g+n*0.38,i-27,g+n*0.7,i-27,g+n*0.8,i-18,g+n,i-16,g+n,i-7,g,i-7})aJ({g,i-7,g,i-16,g+n*0.3,i-18,g+n*0.38,i-27,g+n*0.7,i-27,g+n*0.8,i-18,g+n,i-16,g+n,i-7})
bE(d+8,p+11,6);bE(d+8,p+11,3)local c=p+16
for e=0,2 do aa(d+t-9-e*8,c-8,6,8)end
z({d+t-28,c,d+t-2,c,d+t-2,c+1,d+t-28,c+1})end
end,
[67]=function(a,D,aa,aJ,J,z,bE,b8,_)
return function(d,t,c,s,cP,bO)local aX=34
local g,n=d-9,d+t+9
local bw=J(D(t/2)-4,34)if bO>=3 and a.Home.lit then local f={};for m=0,3 do local at,bb,q=d+t-18+m*8,c-aX-14-m*5,2+m;for e=0,5 do f[#f+1]=at-q*math.cos(e*1.05);f[#f+1]=bb-q*math.sin(e*1.05)end end;z(f)end
aa(d+t-27,c-aX-10,12,4);b8(d+t-21,c-aX-6,5,22,2);aa(d+t-25,c-aX-6,8,24)bE(d+D(t/2),c-15,6);z({d+D(t/2)-6,c-15,d+D(t/2)+6,c-15,d+D(t/2),c-15,d+D(t/2),c-21,d+D(t/2),c-9});aJ({d+D(t/2)-7,c-22,d+D(t/2)+7,c-22,d+D(t/2)+7,c-8,d+D(t/2)-7,c-8})
for e=0,4 do
local be=c-3-e*7
local bk,ey=g+bw*(c-be)/aX,n-bw*(c-be)/aX
local f,m={bk,be},bk+(e%2)*5
while m<ey-4 do f[#f+1]=m;f[#f+1]=be;f[#f+1]=m;f[#f+1]=be-4;f[#f+1]=m;f[#f+1]=be;m=m+9 end
f[#f+1]=ey;f[#f+1]=be
z(f)end
_(g-2,c-2,n-g+5,3)z({g,c,g+bw,c-aX,n-bw,c-aX,n,c});z({g+bw,c-aX-1,n-bw,c-aX-1})
aJ({g,c,g+bw,c-aX,n-bw,c-aX,n,c})end
end,
[68]=function(P,eU,aR,ac,a,D,fL,dr,aJ,J,z,ga,b8,_,ar)
return function(s,h,eb,bu)local q,bX,T,af,aC,dS=dr(s)local ag=s.up or{}local dv=a.modernTown(h)and a.year>=1950
ac.begin(0,84,479,424,1,0,0,P)ac.at(0,0)local cP=D((s.rentRate or 7)*13+(s.tp or 0)*7)
if eb then eb(q,T,af,aC)end
for j=#q,1,-1 do
local am=P-(j-1)*af
local X=am-af
for l,e in ipairs(q[j])do
local d=aC+(l-1)*T
local o=cP+j*5+l*3
if ag.power then if e~='nursery'and e~='shop'and e~='books'then fL(d+D(T/2)+(e=='living'and 24 or e=='office'and 22 or 0),X+4,3)end end
if s.cond<5 then local m=d+8+o*7%(T-24);z({m,X+4,m+5,X+12,m+1,X+18,m+7,X+27,m+4,X+34});z({m+5,X+12,m+11,X+15})end
eU[e](d+5,T-9,X+4,am-5,o,dv)if ag.stove and e~='kitchen'and e~='plant'and a.modernTown(h)and T>70 then b8(d+T-17,am-14,11,8,2);z({d+T-17,am-14,d+T-6,am-14,d+T-6,am-6,d+T-17,am-6,d+T-17,am-14})end
local f={}for m=0,D((T-8)/7)do local g=d+4+m*7;for K,R in ipairs({g,am-4,g+3,am-1,g+3,am-4})do f[#f+1]=R end end
z(f)if bu then bu(d,X,T,af,j,l)end
_(d-(l==1 and 2 or 1),X,l==1 and 5 or 3,af)if l==#q[j]then _(d+T-2,X,5,af)end
_(d-2,am-1,T+5,3)
if j==#q or l>#q[j+1]then _(d-2,X-1,T+5,4)end
aJ({d,X,d+T,X,d+T,am,d,am})end
local bl=q[j+1]and#q[j+1]or 0
if j<#q and#q[j]>bl then
local g,n=aC+bl*T+4,aC+#q[j]*T
local f={}for m=0,D((n-g)/8)do local R=g+m*8;for K,t in ipairs({R,X-2,R,X-13,J(n,R+8),X-13,R,X-13,R,X-11,J(n,R+8),X-11,R,X-11,R,X-2})do f[#f+1]=t end end
z(f)end
end
local gj=P-#q*af
if dS then
aR.lit=true
ga(aC,#q[#q]*T,gj,0,cP,s.cond)if ag.garden then for e=0,11 do local d=70+e*31;z({d,P+14,d,P+9,d-4,P+6,d,P+9,d+4,P+6,d,P+9,d,P+5})end;z({60,P+15,420,P+15})end
if ag.garden then ar(60,0,46);ar(24,0,58)else ar(30,0,60);ar(54,0,40,true)end
ar(452,0,64,true);ar(430,0,44,true)if ag.power then z({400,P,400,P-150,402,P-150,402,P,402,P-142,390,P-142,413,P-142});z({413,P-142,440,P-132,479,P-136})end
z({30,128,36,120,46,121,52,114,64,116,70,122,80,122,84,128,30,128});z({396,108,401,104,406,108,411,104,416,108});z({424,118,428,115,432,118,436,115,440,118})else
local c=P-af
for ec=0,4 do
local i=P-ec*af
for e=0,9 do
local d=8+e*47
if i-af>60 then
if(e*3+ec+cP)%4==0 then b8(d+12,i-af+14,24,af-34,3)end
z({d+24,i-20,d+24,i-af+14,d+24,i-af+26,d+12,i-af+26,d+36,i-af+26});z({d+12,i-af+14,d+36,i-af+14,d+36,i-20,d+12,i-20,d+12,i-af+14});z({d+9,i-19,d+39,i-19})end
end
z({2,i,477,i});z({2,i-3,477,i-3})
end
z({2,P,2,84});z({477,P,477,84})end
z({0,P+1,479,P+1});z({0,P+2,479,P+2})ac.hatch(0,P+4,479,P+4,470,P+18,-9,P+18,9)return ac.tidy(16)end
end,
[69]=function(a,D,G,J)
return function(d,c,ae,dS)local bC=a.oy
c=c+bC;a.oy=0
local bX=0
for K,r in ipairs(ae)do bX=G(bX,r)end
local T,bL=J(20,D(80/bX)),J(18,D(46/#ae))if not dS then
a.box(d+8,c-62,68,62);for q=0,3 do for l=0,3 do if not(q==1 and l<#ae+bX-1)then a.box(d+15+l*15,c-56+q*15,8,9)else a.ink(d+15+l*15,c-56+q*15,8,9)end end end
a.oy=bC;return
end
local aC=d+42-D(bX*T/2)
for j,r in ipairs(ae)do
a.box(aC,c-j*bL,r*T,bL+1)for l=1,r do if j==1 and l==1 then a.ink(aC+D(T/2)-3,c-bL+5,6,bL-5)else a.ink(aC+(l-1)*T+D(T/2)-3,c-j*bL+5,6,G(4,bL-10))end end
local bl=ae[j+1]or 0
if r>bl then
local g,n,be=aC+bl*T-3,aC+r*T+3,c-j*bL
local f,aM={},false
for e=0,bl==0 and 12 or 2 do local bk,q=g+e,n-e;if bk>q then break end;if aM then bk,q=q,bk end;aM=not aM;f[#f+1]=bk;f[#f+1]=be-e;f[#f+1]=q;f[#f+1]=be-e end
if a.g.polyline then a.g:polyline(f)end
end
end
a.line(d,c,d+84,c)a.oy=bC
end
end,
[70]=function(ab,cd,N,e8,a,ah)
return function(j)if j.r then return j.r end
local r,q=ah(j.level or 1,1,5),{{}}if j.fmt==9 then q={{'bread1','ware1','show'},{'wear1','shoes1','office'}}
elseif ab.retail(j)then
local bh=e8[j.prof or 1]if bh=='tech'and a.year<1925 or j.fmt==1 and bh=='furn'then bh='ware'end
q[1][1]=bh.. 1
for K,y in ipairs(cd)do if#q[1]<r and y[1]~=bh and y[7]==1 then q[1][#q[1]+1]=y[1].. 1 end end
else for e=1,r do q[1][e]=({'a','b','c','a','b'})[e].. 1 end end
j.r=q
if not ab.retail(j)then j.ext=j.ext or r-1 end
N.sync(j)return q
end
end,
[71]=function(ab,aZ,N,a,u,aS,G,J,S,bo)
return function(j)local q=N.rooms(j)local p=u.Cities()[j.cid]local aG=p and p.class or 1
if j.st and j.st.y==a.year and j.st.cl==aG then return j.st end
local y,dZ=ab.FORMATS[j.fmt],N.gears(j)local o={y=a.year,cl=aG,slots=0,cap=0,dem=0,val=0,n=0,kinds=0,wear=0,total=0}
local bT,c3={},{}for K,V in ipairs(q)do for K,w in ipairs(V)do
local e,i=bo(w)o.total=o.total+1
if N.works(e)then
local m,b2=dZ[i]or dZ[1],aZ[e]o.n=o.n+1
bT[e]=(bT[e]or 0)+1
if bT[e]==1 then o.kinds=o.kinds+1 end
local a0=y[5]*y[6]*m[2]o.slots=o.slots+G(1,aS(y[5]*m[1]))
o.cap=o.cap+a0
local bF=a0*m[4]*G(0.35,1-0.09*(o.n-1))*(bT[e]>1 and(b2 and 0.6 or 0.9)or 1)if b2 then bF=bF*b2[6]*(aG<b2[7]and 0.5 or 1)end
o.dem=o.dem+bF
o.val=o.val+a0*(m[3]+(b2 and b2[5]or 0))o.wear=o.wear+m[5]else c3[e]=(c3[e]or 0)+1 end
end end
local function g(e,F)return J(c3[e]or 0,F)end
o.val=S(o.val/G(1,o.cap))+(ab.retail(j)and 0 or(o.kinds-1))+g('lab',2)o.dem=o.dem*(1+0.08*g('show',2)+0.05*g('dock',1))o.work=1+0.06*g('canteen',1)o.calm=1-0.33*g('canteen',1)o.wear=o.wear/G(1,o.n)*(g('fix',1)>0 and 0.5 or 1)
o.raw=1-0.05*g('store',2)o.del=g('dock',1)>0 and 0.5 or 1
o.power=g('power',1)>0
o.order=2*g('office',2)o.teams=ab.retail(j)and aS(o.n/3)or o.n
o.keep=G(0,o.total-1)*G(1,S(y[11]*0.25))j.st=o
return o
end
end,
[72]=function(ao,aZ,b,N,a,dI,bo)
return function(j,g,l,e)local V=N.rooms(j)[g]if not V or not V[l]or not(N.works(e)or ao[e])then return false end
local eL=bo(V[l])if eL==e then return false end
if aZ[e]and aZ[e][8]and a.year<aZ[e][8]then a.err=b('–¢⁄Eˇ¡RC‰ÍˆG¿~ÊMCE')..aZ[e][8]..b(' .');return false end
if N.works(eL)and not N.works(e)and N.stats(j).n<=1 then a.err=b('–≠wK+C√FCSEsOQ N.');return false end
return dI(j,N.roomCost(j,e),function()V[l]=N.works(e)and e.. 1 or e end)
end
end,
[73]=function(I,ab,b,N,L,a,c_,aS,bD)
return function(x,W)local j=c_.firm(x.fid)if not j or not j.b and not N.canAdd(j,x.fl)then return false end
local a1=W.crew and x.mat or W.first
if bD(j)<a1 then return false,b('¯ ')..a.dollars(a1)..'.'end
if W.crew and W.crew>(j.workers or 0)-c_.away(j)then return false,b('˜y~Œ ORN.')end
return I.tx(function()ab.payFrom(j,a1)
local k={k='shop',f=j.id,fl=x.fl,mw=x.mw}if W.crew then k.cw={f=j.id,n=W.crew};k.w=c_.crewWeeks(x.mw,W.crew)else local cq=W.price-W.first;k.w=W.weeks;k.ct={n=L(W.name),p=W.pace or W.n,r=cq,q=aS(cq/W.weeks),d=W.late,s=W.scam,e=W.early,t=W.weeks}end
j.b=k
a.log(b('˜'),j.name..b(':RQBzDHTF+Sf')..k.w..'.')return true
end)end
end,
[74]=function(ab,cd,eV,N,e6,f6,bo)
return function(j)local q=N.rooms(j)if N.total(j)>=N.limit(j)then return false end
local bj={}for K,V in ipairs(q)do for K,w in ipairs(V)do bj[bo(w)]=true end end
local e=not bj.a and'a'or not bj.b and'b'or not bj.c and'c'or'a'
if ab.retail(j)then e='bread';for K,y in ipairs(cd)do if not bj[y[1]]and y[7]==1 then e=y[1];break end end end
for g=1,eV do if g==#q+1 or q[g]and#q[g]<(g==1 and e6 or#q[g-1])then f6(j,g,e.. 1);return true end end
end
end,
[75]=function(D,aa,aJ,G,J,z,bE,S,_)
return function(j,d,t,c,f4)if f4 then
local r=G(1,S(t/45))
local o=t/r
local s=d+t-20
_(s,c-60,11,60);_(s-2,c-62,15,3)if j.cond>0 and not j.conserved then for e=0,2 do bE(s+10+e*9,c-66-e*5,4+e)end end
aJ({s-2,c-62,s+13,c-62,s+13,c,s-2,c})for e=0,r-1 do
local g=d+e*o
z({g,c,g,c-22,g+o,c,g,c});for m=1,3 do z({g+3,c-3-m*4,g+o*(1-(3+m*4)/22)-3,c-3-m*4})end
z({g+1,c-22,g+1,c});aJ({g,c,g,c-22,g+o,c})end
_(d-4,c-2,t+8,4)else
local n=J(t+6,150)local g=d+D((t-n)/2)aa(g,c-30,n,20);aa(g+2,c-28,n-4,16);z({g+10,c-10,g+10,c-4});z({g+n-10,c-10,g+n-10,c-4})_(d-5,c-4,t+10,5);z({d-2,c-7,d+t+2,c-7})
end
end
end,
[76]=function(P,ab,aZ,ac,eY,d_,bJ,e3,O,aD,D,aa,dr,aJ,z,bS,dG,_,bo,gh)
return function(j)local q,bX,T,af,aC=dr(j)local dH=ab.retail(j)ac.begin(0,84,479,424,1,0,0,P)ac.at(0,0)for g=#q,1,-1 do
local am=P-(g-1)*af
local X=am-af
for l,w in ipairs(q[g])do
local d,e,r=aC+(l-1)*T,bo(w)local o=j.id*3+g*5+l*3
local v,t,p,i=d+5,T-9,X+4,am-5
if j.cond<5 then local m=d+8+o*7%(T-24);z({m,X+4,m+5,X+12,m+1,X+18,m+7,X+27})end
if d_[e]then
local ee=eY[j.prof or 1][d_[e]]if r==1 then bJ[1][j.prof or 1](v,t,p,i)elseif r==4 then bJ[4](v,t,p,i,j.prof,ee)else bJ[r](v,t,p,i,j.prof)end
if af>60 then dG(v+t-(r==4 and 30 or 44),r==4 and 14 or 44,p+18,ee,r==4 and 0 or 3,0)end
elseif aZ[e]then
O[r](v,t,p,i,aZ[e][3])if r<3 then if af>58 then dG(v,t,p+14,aZ[e][3],9,o);end;dG(v,t,p+(af>58 and 29 or 14),aZ[e][3],9,o+2)end
else e3[e](v,t,p,i,o)end
if not dH then z({d+4,am-4,d+T-4,am-4})else local f={};for m=0,D((T-8)/8)do local R=d+4+m*8;for K,dT in ipairs({R,am-4,R,am-1,R,am-4})do f[#f+1]=dT end end;z(f)end
_(d-(l==1 and 2 or 1),X,l==1 and 5 or 3,af)if l==#q[g]then _(d+T-2,X,5,af)end
_(d-2,am-1,T+5,3)if g==#q or l>#q[g+1]then _(d-2,X-1,T+5,4)end
aJ({d,X,d+T,X,d+T,am,d,am})end
local bl=q[g+1]and#q[g+1]or 0
if g<#q and#q[g]>bl then local f,n=aC+bl*T+4,aC+#q[g]*T;z({f,X-9,n,X-9,n,X-2});z({f,X-5,n,X-5})end
end
gh(j,aC,#q[#q]*T,P-#q*af,not dH)if j.b then
local r=j.b.fl
local d=aC+#(q[r]or{})*T+6
local c=P-(r-1)*af
if d+46<478 then z({d,c,d,c-56});z({d+40,c,d+40,c-56});for e=1,3 do z({d-3,c-e*17,d+43,c-e*17})end;z({d,c,d+40,c-17,d,c-34,d+40,c-51});_(d+8,c-22,16,4)end
end
z({14,P,14,P-62,24,P-66,24,P-62})ac.tree(466,0,52)if aC>70 then if dH then ac.tree(44,0,46,true)else local i=P;aD(28,i-4,4);aD(58,i-4,4);aa(38,i-26,28,18);bS(39,i-25,26,16,6);z({20,i-5,20,i-14,25,i-22,37,i-22,37,i-5,20,i-5})end end
z({0,P+1,479,P+1});z({0,P+2,479,P+2})ac.hatch(0,P+4,479,P+4,470,P+18,-9,P+18,9)return ac.tidy(16)end
end,
[77]=function(ao,ab,cd,eW,b,N,e4,L,a,u,D,bD,S,gc,bo)
return function()local j=gc()if not j then a.screen='business';return end
local V=N.rooms(j)[N.f]local w=V and V[N.c]if not w then a.screen='plant';return end
local Y,i=bo(w)local bu=a.go('plant')if N.mode=='gear'and N.works(Y)then
a.header(b('˙'),N.name(j,Y))local c=78
for r,m in ipairs(N.gears(j))do
local fN=a.year<m[7]a.card(8,c,464,116)a.bold(18,c+8,N.gearName(j,r),440,20)local aB=S((m[2]-1)*100)local p={}if aB~=0 then p[#p+1]=b(' ')..(aB>0 and'+'or'')..aB..'%'end
if m[1]<1 then p[#p+1]=b('ˆPÿCU')end
if m[3]>0 then p[#p+1]=b('˘ +$')..m[3]end
if m[4]>1 then p[#p+1]=b(' +')..S((m[4]-1)*100)..'%'end
if m[5]>1 and#p<3 then p[#p+1]=b(' ')end
a.wrap(#p>0 and a.upper(table.concat(p,', '))..'.'or b('˝¡EA‰DG–õ^Q=Rt.'),c+34,440,18,2)if r==i then a.text(18,c+84,b('˜ '),440,18)elseif fN then a.text(18,c+84,b('¿  ')..m[7]..b(' '),440,18)
else a.btn(264,c+70,200,42,b('˛ ¬∑ ')..a.dollars(N.gearCost(j,r)),function()if N.setGear(j,N.f,N.c,r)then a.screen='plant'end end)end
c=c+124
end
a.wrap(b('˜HCyiV&C¡Î^G¿Q«  T@SFK^ ›ST.'),c+4,444,21,2)
a.bottom(bu);return
end
a.header(b('–ßwÃIN?'),b('TBAS¡f')..a.dollars(bD(j)))local M={}if ab.retail(j)then for K,y in ipairs(cd)do M[#M+1]={y[1],y[8]and a.year<y[8]and b(' ')..y[8]..b(' ')or(u.Cities()[j.cid].class or 1)<y[7]and b('eËJ')or y[5]>0 and b('eC∆$')..y[5]or b('L” T@U')}end
else for K,e in ipairs({'a','b','c'})do M[#M+1]={e,b('˘')}end end
for K,e in ipairs(ab.retail(j)and e4 or eW)do M[#M+1]={e,L(ao[e][3])}end
for U,y in ipairs(M)do
local d,c=8+(U-1)%2*234,76+D((U-1)/2)*67
a.card(d,c,230,61,function()if y[1]==Y or N.setRoom(j,N.f,N.c,y[1])then a.screen='plant'end end)
a.bold(d+10,c+7,N.name(j,y[1]),212,18)a.text(d+10,c+34,(y[1]==Y and b('')or a.dollars(N.roomCost(j,y[1])))..' ¬∑ '..y[2],212,16)end
a.bottom(bu)end
end,
[78]=function(D,G,J,z)
return function(f,ge,co,bi)
local ds,dl=1e9,-1e9
for e=2,#f,2 do ds=J(ds,f[e]);dl=G(dl,f[e])end
local au,aM,d7={},false,0
local function aB()if#au>=4 then z(au)end;au={}end
for c=D(ds)+1,D(dl),ge do
local br,r={},#f
for e=1,r,2 do
local g,n,l,y=f[e],f[e+1],f[e+2]or f[1],f[e+3]or f[2]
if(n<=c)~=(y<=c)then br[#br+1]=g+(l-g)*(c-n)/(y-n)end
end
table.sort(br)if#br~=d7 then aB()end
d7=#br
for e=1,#br-1,2 do
local g,n=br[e],br[e+1]if co then g=g+(n-g)*(1-co)*(1+(c*7%5-2)*0.12);if bi then n=n-(n-g)*bi end end
if n-g>=1 then
if aM then g,n=n,g end;aM=not aM
if#br>2 then z({g,c,n,c})else local F=#au;au[F+1],au[F+2],au[F+3],au[F+4]=g,c,n,c end
end
end
end
aB()end
end,
[79]=function(aD,eh,G,J,z,ae)
return function(d,i,s,k)k=k or{}local e=s/100
local function v(g)return d+g*e end
local function B(n)return i-n*e end
local y,bN=k.face or 1,k.coat or 1
local cA=k.arms or{15,46,-15,46}local function ev(dL,b5,H,Y)local en,eo=(dL+b5)/2+(b5>=dL and 3 or-3),(74+H)/2-5
aD(v(b5),B(H),G(1,3.4*e),2);eh(v(en),B(eo),3.8*e,v(b5),B(H),3*e,Y);eh(v(dL),B(73),4.8*e,v(en),B(eo),4*e,Y)end
if k.hold then k.hold(v,B,e)end
ev(9*y,cA[1]*y,cA[2],bN)local H=89
if k.hat=='cap'then ae({v(-8),B(H+3),v(-7),B(H+9),v(0),B(H+11),v(7),B(H+9),v(8),B(H+4),v(8+5*y),B(H+3),v(-8+5*J(0,y)),B(H+3)},1)elseif k.hat=='bowler'then ae({v(-12),B(H+3),v(12),B(H+3),v(12),B(H+5),v(7),B(H+5),v(6),B(H+11),v(-6),B(H+11),v(-7),B(H+5),v(-12),B(H+5)},1)
elseif k.hat=='top'then ae({v(-12),B(H+3),v(12),B(H+3),v(12),B(H+5),v(7),B(H+5),v(7),B(H+18),v(-7),B(H+18),v(-7),B(H+5),v(-12),B(H+5)},1)elseif k.hat=='helm'then ae({v(-9),B(H+2),v(9),B(H+2),v(8),B(H+8),v(1),B(H+12),v(0),B(H+16),v(-1),B(H+12),v(-8),B(H+8)},3)
elseif k.hat=='scarf'then ae({v(-8),B(H-8),v(-9),B(H+4),v(0),B(H+10),v(9),B(H+4),v(8),B(H-8),v(5),B(H-2),v(5),B(H+3),v(-5),B(H+3),v(-5),B(H-2)},4)elseif k.fem then ae({v(-9),B(H-6),v(-9),B(H+5),v(-3),B(H+10),v(4),B(H+10),v(9),B(H+5),v(9),B(H-6),v(6),B(H-2),v(5),B(H+4),v(-5),B(H+4),v(-6),B(H-2)},1)
else ae({v(-8),B(H),v(-7),B(H+7),v(0),B(H+10),v(7),B(H+7),v(8),B(H),v(5),B(H+4),v(-5),B(H+4)},1)end
if k.back then aD(v(0),B(H),7.4*e,1)else
if s>=60 then z({v(2*y-3),B(H),v(2*y-1),B(H)});z({v(2*y+2),B(H),v(2*y+4),B(H)});z({v(2*y),B(H-4),v(2*y+3),B(H-4)})end
aD(v(0),B(H),7.4*e,2,8*e)end
if bN~=2 and s>=56 and not k.back then ae({v(-3),B(80),v(3),B(80),v(1),B(66),v(0),B(64)},2)end
if k.belt then ae({v(-9),B(53),v(9),B(53),v(9),B(50),v(-9),B(50)},bN==1 and 2 or 1)end
if k.fem then ae({v(-9),B(78),v(9),B(78),v(8),B(60),v(15),B(16),v(-15),B(16),v(-8),B(60)},bN)
else ae({v(-10),B(78),v(10),B(78),v(11),B(60),v(11),B(44),v(-11),B(44),v(-11),B(60)},bN)end
local fP=k.legs or(bN==1 and 4 or 1)local bp=k.step and 7 or 0
for o=-1,1,2 do local aN=o*(5+bp)ae({v(aN-3),B(3),v(aN+3+4*G(0,y)),B(3),v(aN+3+4*G(0,y)),B(0),v(aN-3-4*G(0,-y)),B(0),v(aN-3-4*G(0,-y)),B(3)},1)
ae({v(o*5-4.4),B(k.fem and 17 or 45),v(o*5+4.4),B(k.fem and 17 or 45),v(aN+3.4),B(3),v(aN-3.4),B(3)},k.fem and 2 or fP)end
ev(-9*y,cA[3]*y,cA[4],bN)end
end,
[80]=function(ac,bg,aJ,z,ae)
return function(d,i,o,aL)local t,y,s,q=o,o*0.6,o*(aL and 0.9 or 0.45),o*0.42
ae({d-t*0.24,i-s*0.2-1,d-t*0.24,i,d-t*0.08,i,d-t*0.08,i-s*(aL and 0.35 or 0.7),d-t*0.24,i-s*(aL and 0.35 or 0.7)},1)
for j=0,aL and 2 or 0 do for e=0,1 do local g,n=d-t*0.5+t*(0.12+e*0.5),i-s*(aL and 0.42+j*0.2 or 0.75);if not(j==0 and e==0 and not aL)then bg(g,n,t*0.16,o*0.13)end end end
bg(d+t*0.2,i-s-q-o*0.16,o*0.1,q*0.7)local g,n,l=d-t*0.56,d+t*0.5,i-s
ae({g,l,g+y*0.35,l-q,n+y*0.1,l-q,n,l},4)
ac.hatch(n,l,n+y*0.5,l-3,n+y*0.5,i-3,n,i,3);z({n,i,n+y*0.5,i-4,n+y*0.5,l-4,n+y*0.1,l-q});aJ({n,i,n+y*0.5,i-4,n+y*0.5,l-4,n+y*0.1,l-q,n,l})bg(d-t*0.5,l,t,s)end
end,
[81]=function(b,e2,a,d3,aD,bv,aJ,z,et,ae,bm)
return function(bV,gq)local d,c=240,190
e2.show('seal'..bV,60,92,420,290,function()if bV==0 then
for w=-1,1,2 do local g=d+w*40
for e=0,4 do z({g-24,c-46+e*20+w*3,g+24,c-46+e*20+w*3})end
local bQ,eq=d+w*9,d+w*78
ae({eq,c-72+w*4,bQ+w*4,c-72-w*4,bQ-4,c-50,bQ+5,c-30,bQ-5,c-8,bQ+6,c+14,bQ-4,c+36,bQ+3,c+66,eq,c+70+w*4},w>0 and 3 or 2)
end
return
end
for m=0,5 do z({d-19,c-8+m,d-6,c+8+m,d+22,c-22+m})end
aJ({d-20,c-8,d-6,c+14,d+23,c-22,d+22,c-16});aJ({d-20,c-9,d-5,c+6,d-6,c+14})aD(d,c-2,33,2);aD(d,c-2,37,1)if bV==3 then aD(d,c-2,43,2)end
if bV>=2 then for w=-1,1,2 do for e=0,8 do
local g=et*(0.42-e*0.12);local at,bb=d+w*bv(g)*60,c-2+bm(g)*60
local aq,R=-bm(g)*w,-bv(g)*-1
local a2,a3=w*(bv(g)*0.55+bm(g)*0.85),bm(g)*0.55-bv(g)*0.85
ae({at,bb,at+a2*9-a3*5,bb+a3*9+a2*5,at+a2*21,bb+a3*21,at+a2*9+a3*5,bb+a3*9-a2*5},w*(aq+R)>0 and 1 or 3,1)
a2,a3=w*(-bv(g)*0.5+bm(g)*0.8),-bm(g)*0.5-bv(g)*0.8
ae({at,bb,at+a2*7-a3*4,bb+a3*7+a2*4,at+a2*15,bb+a3*15,at+a2*7+a3*4,bb+a3*7-a2*4},1,1)end end end
for w=-1,1,2 do ae({d+w*4,c+36,d+w*26,c+30,d+w*40,c+84,d+w*27,c+78,d+w*20,c+90},w>0 and 4 or 2)end
if bV==3 then for e=0,35 do local g=e*et/18;local q,o=e%2==0 and 92 or 100,e%2==0 and 112 or 106;if bm(g)<0.75 then z({d+bv(g)*q,c+bm(g)*q*0.9,d+bv(g)*o,c+bm(g)*o*0.9})end end end
end)a.bold(10,296-a.oy,gq or b(d3[bV+1][1],d3[bV+1][2]),460,30,true)
end
end,
[82]=function(u,aE,fy,J)
return function(bi,Y)local bc=u.Cities()[bi]local M={}for h,p in ipairs(u.Cities())do
if h~=bi and not p.ghost and p.country==bc.country then
local Q=Y=='work'and(p.now or 0)>0 or Y=='study'and p.services and p.services[2]and p.services[2].open>0
or Y=='fair'and p.class>=2 or Y=='audit'or Y=='aid'if Q then M[#M+1]={h,fy(bi,h)-p.class*(Y=='fair'and 14 or 3)+aE(16)}end
end
end
if#M==0 then return nil end
table.sort(M,function(g,n)return g[2]<n[2]end)return M[aE(J(3,#M))][1]
end
end,
[83]=function(bI,a8,b,L,bK,az,a,u,D,fJ,Z)
return function(h,Y,cE,fv,dg)local bi=u.S(a.hero)local s=fJ(bi,h)az.cur={c=h,h=bi,k=Y,s=Z(),e=Z()+cE+D(s/20),p=0,n=5+D(cE/2),d=-1,u={},f=dg,m=fv}local U=bI.current
if U and not dg then U.leaveUntil=az.cur.e+4 end
az.quiet=true
local Q=bK.ride(s,'ride',u.Cities()[h].cells[1])az.quiet=nil
if not Q then az.cur=nil;return false end
az.cur.e=Z()+cE
if U and not dg then U.leaveUntil=az.cur.e+4 end
a.Items.syncHousing()a.log(b('˛^◊HT'),u.title(u.Cities()[h])..', '..L(a8[Y][1])..b(', : ')..cE..'.')
return true
end
end,
[84]=function(eQ,I,aj,bI,aA,b,d0,aV,L,az,a,fb,aE,G,Z)
return function(A)local l,g,f=az.cur,eQ[A],a.person
if not l or not az.away()or l.u[A]then return false end
if Z()>l.e then a.err=b('˜HPSFKB^.');return false end
if f.energy<g[3]+4 then a.err=b('¯CQNÕ~HDG¿LUÛ');return false end
if g[6]=='gift'and f.cash<4 then a.err=b('¯ $4.');return false end
if not fb.spend(g[2]*60)then return false end
return I.tx(function()l.u[A]=1
f.energy=G(0,f.energy-g[3])local Q=g[5]==0 or aE(12)<=(f.stats[g[5]]or 5)+2
local aN,dM,bR=Q and g[6]or g[8],Q and g[7]or g[9],Q and g[4]or 0
local o=L(dM)local ft=bI.current and bI.current.craftId or 11
if aN=='pal'then
local r=aj.mayor({originId=l.c*31+A*7+Z()})aA.addContact(r,L(d0[aE(#d0)]),l.c,14)o=o..b(' ¯Vh[^f')..r..'.'elseif aN=='bribe'then
local r=8+aE(10);f.cash=f.cash+r;f.mood=G(0,(f.mood or 60)-8);o=o..' +$'..r..'.'if aE(100)<=25 and a.EduLaw then a.EduLaw.openCase(l.c,b('ı«ÌA‰Ò'),90,14,3);o=o..b(' ı .')end
elseif aN=='gift'then f.cash=f.cash-4;l.g=1
elseif aN then
local w={}for e,R in pairs(aN)do if e=='p'then bR=R elseif e=='craft'then w.craft={ft,R}else w[e]=R end end
o=o..' '..aV.fx(f,w,{})end
if bR~=0 then l.p=G(0,l.p+bR);if bR>0 then l.d=Z()end end
az.msg=o..(bR~=0 and b(' ˝: ')..(bR>0 and'+'or'')..bR..'.'or'')
return true
end)end
end,
[85]=function(aU,bI,aA,b,aV,az,a,ah,J,Z,S)
return function()local l,U,f=az.cur,bI.current,a.person
local i=az.grade()az.cur,az.msg=nil,nil
az.count=az.count+1
local o=''
if l.g then
for K,e in ipairs(aA.contacts)do if e.cid==l.h then e.trust=ah((e.trust or 20)+3,0,100)end end
if a.Family and a.Family.p then a.Family.p.love=J(100,(a.Family.p.love or 50)+6)end
f.mood=ah((f.mood or 60)+4,0,100)o=b(' –ì·o˘j yOVJp.')
end
if l.f then
for K,j in ipairs(a.Biz.firms)do if j.id==l.f then
local F=({1,1.12,1.25,1.4})[i]if F>1 then j.deal={m=F,w=8};o=o..b(' –ó:  +')..S((F-1)*100)..b('%Î‘tI+S.')end
end end
elseif U then
local aW=S(U.weeklyPay*({0,0.1,0.25,0.45})[i])if aW>0 then f.cash=f.cash+aW;o=o..b(' ¿ $')..aW..'.'end
local ag=({0,1,3,6})[i]+(l.k=='study'and i>1 and 3 or 0)if ag>0 then aU.gainCraft(f,U.craftId or 3,ag);o=o..' '..aU.craftName(U.craftId or 3)..' +'..ag..'.'end
if i==4 or i==3 and l.k=='study'then
f.hasRec=true
if(U.raises or 0)<6 then U.basePay=(U.basePay or U.weeklyPay)+(i==4 and 3 or 2);U.raises=(U.raises or 0)+1;U.weeklyPay=bI.effectivePay(f,U.basePay,U.craftId or 3);o=o..b(' –ñJV◊CLI$')..U.weeklyPay..b('PR+Sˆ.')end
elseif i==1 then f.stress=J(100,(f.stress or 0)+10);az.next=Z()+90 end
U.leaveUntil=0
end
a.log(b('˛^◊HT'),({b('ıLÔpIAÙt.'),b('˜—ä’ZFTPÛ'),b('˝SES].'),b('˜—ä’ZA√ˇÛ')})[i])
aV.push('trip_end',{c=l.c,g=i,m=o})end
end}