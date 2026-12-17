return{[1]=function(H,ab,b,a,G,R,eJ)
return function()local j=ab.firms[ab.selIdx];local f=a.person
if not j or not f then a.screen='business';return end
a.header(b('˛ '),j.name)a.bold(16,74,b('ı  ')..a.dollars(j.cash)..b('     ')..a.dollars(f.cash),448,22)
a.text(16,112,b('ıÁ÷@S'),448,18)a.text(16,206,b('–ó '),448,18)local aM=ab.size(j)>=40 and 100 or ab.size(j)>=10 and 20 or 1
for A,h in ipairs({50*aM,250*aM,1000*aM})do
local d=8+(A-1)*158
a.btn(d,136,148,56,'+'..a.Purse.short(h),eJ(function()return ab.transferCash(j,h)end))
a.btn(d,230,148,56,'-'..a.Purse.short(h),eJ(function()return ab.transferCash(j,-h)end))end
local dL=G(0,(j.cash or 0)-(j.reserve or ab.start(j.fmt)))a.btn(8,296,464,58,b('ÏOI¡WÔ sdB¬∑ ')..a.dollars(dL),function()
if dL>0 then ab.transferCash(j,-dL)else a.err=b('˜Ô sdB&ŒEN.')end
end)a.btn(8,362,228,58,b('–ó: ')..a.Purse.short(j.reserve or ab.start(j.fmt))..'  ‚Ä∫',function()local q=j.reserve or ab.start(j.fmt)
local r=ab.start(j.fmt)H.tx(function()j.reserve=q<r and r or q<r*2 and r*2 or q<r*4 and r*4 or q<r*8 and r*8 or R(r/2)end)end)a.btn(244,362,228,58,b('›~ TˆR+Sˆf')..(j.autoDiv and b('')or b('')),function()H.tx(function()j.autoDiv=not j.autoDiv end)
end)if j.cond>0 and not j.conserved then
a.btn(8,440,464,58,b('–óie÷SE(’ O~Vqz€)'),function()ab.setConserved(j,true)end)end
local ej=ab.liquidationValue(j)a.btn(8,506,464,62,b('¿H«SE¬∑ ')..a.dollars(ej),function()
a.confirm(b('¿H«S?'),j.name..'. '..b('›rMC')..a.dollars(ej)..b('P√C TGıL”IS.'),function()ab.closeAndSellFirm(ab.selIdx);a.screen='business'
end,b('¿'))end)a.bottom(a.go('business'))end
end,
[2]=function(H,b,C,a,J)
return function(g,cR,fZ,fU)local f=a.person
if not f or cR<=0 or f.cash<cR then return false,b('¯CQNWy~œ@UŒ')end
if(a.elapsed or 0)<(C.selfBanUntil or 0)then
return false,b('˝DN@yHÊœhsNÎD')end
if C.bookie and C.bookie.cid==g then
return false,b('ıÿS˘RCDMPW◊huj')
end
return H.tx(function()f.cash=f.cash-cR
for e=#C.bets,1,-1 do if C.bets[e].status~='open'then table.remove(C.bets,e)end end
C.betSeq=(C.betSeq or 0)+1
local ap=C.betSeq
local n={id=ap,cid=g,stake=cR,odds10=fZ or 24,matchDay=fU or((a.elapsed or 0)+(6-J(5,a.weekday()))),
status='open',}C.bets[#C.bets+1]=n
return true,n
end)end
end,
[3]=function(H,b,C,a,R)
return function(n,fF)local f=a.person
if not n or n.status~='open'or not f then return false end
return H.tx(function()local cN=fF
if not cN then
local q=a.rollHero(100)
cN=q<=6 and'cancel'or q<=42 and'win'or'loss'end
if cN=='cancel'then
f.cash=f.cash+n.stake
n.status='cancelled'C.lastBetMsg=b('–ú ¡ -  ‚Äî  $'..n.stake..' ˇ¡.')elseif cN=='win'then
local cL=R(n.stake*n.odds10/10.0)f.cash=f.cash+cL
C.betNet4w=(C.betNet4w or 0)+(cL-n.stake)n.status='won'C.lastBetMsg=b('¿˙–ë–ï˝–ê 2:1! ı +$'..cL..' ( +$'..(cL-n.stake)..')!')
else
C.betNet4w=(C.betNet4w or 0)-n.stake
n.status='lost'C.lastBetMsg=b('¿–†˙–ò–ì–†–´–® 0:2! ˜ -$'..n.stake..'  .')end
return true,n.status
end)end
end,
[4]=function(H,b,C,a)
return function(g,cl,fq)
local f=a.person
local a4=fq or 60
if a.Biz and a.Biz.openNew then
local Q,j=a.Biz.openNew(g,6,a4,cl and b('–ë ')or b('¿~KœhYJQj'),cl)if not Q then return false,j end
C.bookie={cid=g,licensed=cl and true or false,cash=a4,reserved=0,firmId=j.id}
return true
end
local df=(cl and 60 or 15)+a4
if not f or f.cash<df then return false,b('¯ ')..a.dollars(df)end
return H.tx(function()f.cash=f.cash-df
C.bookie={cid=g,licensed=cl and true or false,cash=a4,reserved=0}return true
end)end
end,
[5]=function(H,b,C,a)
return function(cO,f1,g,b6,gp,et)local f=a.person
if not f or b6<=0 then return false end
local c0=0
for K,l in ipairs(C.contracts)do
if l.status=='active'then
c0=c0+1
if cO=='borrower'and l.role=='borrower'then return false,b('˜[JBÔMC&hDœ@X.')end
end
end
if c0>=3 then return false,b('¯CÊC¡@‹VeWO.')end
if cO=='lender'and f.cash<b6 then return false,b('¯CQN@UŒ@PÂAs')end
return H.tx(function()
if cO=='lender'then f.cash=f.cash-b6 else f.cash=f.cash+b6 end
local ap=C.nextCid;C.nextCid=C.nextCid+1
local l={id=ap,role=cO,party=f1,cid=g,principal=b6,interestAcc=0,wkFee=gp,dueDay=(a.elapsed or 0)+7,
partyCash=et~=nil and et or b6,status='active',}C.contracts[#C.contracts+1]=l
return true,l
end)end
end,
[6]=function(H,b,a,G,J)
return function(l,a8)local f=a.person
if not l or l.status~='active'or a8<=0 then return false end
if l.role=='lender'then
a8=J(a8,l.partyCash or a8)if a8<=0 then return false,b('–£@X&ÌN@UŒ')end
elseif f.cash<a8 then
return false,b('¯CQN@UŒ')end
return H.tx(function()l.late=0
if l.role=='lender'then
l.partyCash=G(0,(l.partyCash or 0)-a8)f.cash=f.cash+a8
else
f.cash=f.cash-a8
end
local eg=J(l.interestAcc or 0,a8)
l.interestAcc=(l.interestAcc or 0)-eg
local f5=a8-eg
l.principal=G(0,l.principal-f5)if l.principal==0 and l.interestAcc==0 then l.status='closed'end
return true,l.principal
end)end
end,
[7]=function(H,aA,b,C,a,u,D,J)
return function(l,cz)local f=a.person;if not l or l.status~='active'then return false end
return H.tx(function()if cz=='forgive'then
l.principal=0;l.interestAcc=0;l.status='closed'aA.addContact(l.party,b(''),l.cid,12)elseif cz=='negotiate'then
l.dueDay=(a.elapsed or 0)+7
local co=J(l.partyCash or 0,D((l.principal+l.interestAcc)*0.35))
if co>0 then C.applyContractPayment(l,co)end
elseif cz=='court'then
if f.cash<10 then a.err=b('˜  $10.')end
if f.cash>=10 then
f.cash=f.cash-10
local ci=J(l.partyCash or 0,l.principal+l.interestAcc)if ci>0 then C.applyContractPayment(l,ci)end
end
elseif cz=='intimidate'then
local ci=J(l.partyCash or 0,l.principal+l.interestAcc)if ci>0 then C.applyContractPayment(l,ci)end
aA.addContact(l.party,b(''),l.cid,-35)local p=u.Cities()[l.cid]local fj=(a.EduLaw and a.EduLaw.arrestChance(p,15))or 35
if a.rollHero(100)<=fj and a.EduLaw then
a.EduLaw.openCase(l.cid,b('›‹QSD◊'),45,14,3)end
end
return true
end)end
end,
[8]=function(H,b,C,a,u,D)
return function(gn,gk)local g=C.orgCid>0 and C.orgCid or u.S(a.hero)or 1
local p=u.Cities()[g]local db=gk or#C.orgCitiesInCountry(p and p.country or 1)return H.tx(function()
if C.rank==1 and C.endorsements>=2 then
C.rank=2;C.orgTreasury=120;return true
elseif C.rank==2 then
C.rank=3;C.orgTreasury=C.orgTreasury+250;return true
elseif C.rank==3 then
if db<2 then return false,b('ı DO…~∆j&s˘ ‚ÄîPhO –ìÿBeÂ')end
local gm=gn or db
if gm*2>db then
C.rank=4;C.orgTreasury=C.orgTreasury+600;C.lastVoteWeek=D((a.elapsed or 0)/7)return true
end
return false,b('¯NÕÊoDBX‘VﬁeV DOœ')
end
return false
end)end
end,
[9]=function(H,aX,b,C,a,u,ah,D,G,ax)
return function(bb,dd)local F=C.mission;local f=a.person
if not F or F.stage=='done'or not f then return false end
if bb=='ask_kill'then
return H.tx(function()F.stage='confirm_kill';return true end)
elseif bb=='cancel_kill'then
return H.tx(function()F.stage='conflict';return true end)end
return H.tx(function()local p=u.Cities()[F.cid]local q=dd or a.rollHero(100)local dS=dd and 0 or aX.craftLevel(f,24)if bb=='abort'then
F.stage='done';F.outcome='aborted'if C.rank>0 then C.endorsements=G(0,C.endorsements-1)end
elseif bb=='negotiate'then
if q<=60 then
f.cash=f.cash+D(F.reward*0.5)F.stage='done';F.outcome='negotiated'else
F.outcome='talks_failed'return true,F.outcome
end
elseif bb=='nonlethal'then
if q<=15-D(dS/8)then
f.health=0;f.alive=false;f.deathCause='violence'F.stage='done';F.outcome='hero_died'if a.EduLaw then a.EduLaw.checkDeathBio()end
return true,F.outcome
else
f.cash=f.cash+F.reward
f.health=G(5,f.health-12)
C.endorsements=(C.endorsements or 0)+1
F.stage='done';F.outcome='completed_nonlethal'end
elseif bb=='confirm_kill'and F.stage=='confirm_kill'then
if q<=18-D(dS/8)then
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
if F.stage=='done'and bb~='abort'and f.alive then
local fk=(a.EduLaw and a.EduLaw.arrestChance(p,bb=='confirm_kill'and 32 or 16))or 30
local fi=dd or ax(F.id*37,(a.elapsed or 0)+707,100)if fi<=G(6,fk-D(dS/5))and a.EduLaw then
a.EduLaw.openCase(F.cid,bb=='confirm_kill'and b('–¢C√U')or b('¯¡'),120,bb=='confirm_kill'and 60 or 21,3)F.outcome=F.outcome..'+arrested'end
end
return true,F.outcome
end)end
end,
[10]=function(H,aA,b,C,a,u,G,J)
return function()local f=a.person;local g=u.S(a.hero);local p=u.city(a.hero)if g and p and p.ghost then g=nil end
a.header(b('˛qKK'))a.tabs({b('˜'),b('–ó'),b('–ì')})
if a.filter==1 then
local b0=a.EduLaw and a.EduLaw.countryLaw(u.C(a.hero))local c5=(a.elapsed or 0)<C.selfBanUntil
a.text(16,210,b('–ò‹r+&R+Sf')..a.dollars(C.betNet4w)..(c5 and(b(' ¬∑  ˇ¡ ')..(C.selfBanUntil-a.elapsed)..b(' .'))or''),448,18)
local c=240
if C.lastBetMsg then c=a.wrap(C.lastBetMsg,c,444,24,2)+8 end
if g then
if not c5 then
for K,bq in ipairs({5,20})do
a.btn(bq==5 and 8 or 244,c,228,60,b('˜ $')..bq,function()if not a.Week.spend(30)then return end
local Q,n=C.placeBet(g,bq,24)
if not Q then a.err=n else C.settleBet(n)end
end)end
a.text(16,c+66,b('¿y+BQM 2,4ﬂ ~^FË*zLŸ36  100.'),448,16)c=c+94
end
a.btn(8,c,464,58,b('ıL BThuj· $7F3ÙF9WZ'),function()
if C.lastEveningDay==a.elapsed then a.err=b('¯BŒ~WUBﬂujCYOY[.');return end
if f.energy<15 then a.err=b('¯ŸYÕ 15Õ~HD.');return end
if a.Week.spend(180)then
C.lastEveningDay=a.elapsed
f.cash=f.cash+7;f.energy=f.energy-9
C.lastBetMsg=b('ı  : +$7.')end
end)c=c+66
local fo=C.bookie
if not fo then
a.btn(8,c,464,58,b('˙‰I◊ˆﬂuj· $220'),function()
if not b0 or b0.betRule~=0 then a.Ward.choose(6);return end
a.confirm(b('˙‰ILÀˆﬂuj?'),b0 and b0.betRule==0 and b('ı —çhDO…DAOUfujBN ŒJ].')or b('ı —çhDO…—çwsu]fTˆR+SˆPÁ∆yÿ .'),function()
local Q,F=C.openBookie(g,b0 and b0.betRule==0,60)if Q then a.open('business',1)else a.err=F end
end,b('˙'))end)else
a.btn(8,c,464,58,b('–£O»I◊hue'),function()a.open('business',1)end)end
if not c5 then
a.btn(8,c+66,464,54,b('ÏN÷CDA∆28@'),function()H.tx(function()C.selfBanUntil=(a.elapsed or 0)+28 end)end)end
end
elseif a.filter==2 then
local M={}for K,l in ipairs(C.contracts)do if l.status=='active'then M[#M+1]=l end end
local c=208
if#M==0 then c=a.wrap(b('˝Dˆˇ OpÍRNG–ßDœhs¡RCNWO◊FŸA„ˇ«XRw…DËN.'),c+4,444,24)+8 end
for K,l in ipairs(M)do
a.card(8,c,464,102)a.bold(16,c+6,l.party..' ¬∑ '..(l.role=='lender'and b('XUPi $')or b('ƒ@Xœ $'))..(l.principal+l.interestAcc),444,19)a.text(16,c+30,b(' ˆ +$')..l.wkFee..(l.role=='borrower'and(b('·WHÙL’ ')..G(0,l.dueDay-(a.elapsed or 0))..b(' .'))or''),444,16)
if l.role=='lender'then
a.btn(14,c+52,110,44,b('˝.'),function()C.resolveOverdue(l,'negotiate')end)a.btn(128,c+52,110,44,b('˜ $10'),function()C.resolveOverdue(l,'court')end)a.btn(242,c+52,110,44,b('¿'),function()C.resolveOverdue(l,'forgive')end)
a.btn(356,c+52,110,44,b('–£'),function()C.resolveOverdue(l,'intimidate')end)else
local cG=l.principal+l.interestAcc
a.btn(14,c+52,224,44,b('ı $')..J(20,cG),function()local Q,F=C.applyContractPayment(l,J(20,cG));a.err=not Q and F or nil end)
a.btn(242,c+52,224,44,b('–ó: $')..cG,function()local Q,F=C.applyContractPayment(l,cG);a.err=not Q and F or nil end)end
c=c+110
end
if g and#M<3 then
a.btn(8,c,464,58,b('˝«Tˆ $60r $3PR+Sˆ'),function()
local Q,F=C.createPrivateLoan('lender',b('¿'),g,60,3,23);a.err=not Q and F or nil
end)a.btn(8,c+66,464,58,b('–óË»I$50r $4PR+Sˆ'),function()a.confirm(b('ı»IDœhs¡?'),b('›rMC$50G˛ˆR+Sˆ@X OD¡Î$4qp N=ÙNÔG–¢A„HAK ‚Äî BUiAzÚ €].'),function()
local Q,F=C.createPrivateLoan('borrower',b('–ß '),g,50,4,200);a.err=not Q and F or nil
end,b('ı'))end)end
else
a.bold(16,210,C.rankTitle(),448,21)if C.rank>0 then a.text(16,238,b('¿jUPKUf')..C.endorsements..b('· yˇ TB')..a.dollars(C.orgTreasury),448,17)end
local F=C.mission
if F and F.stage~='done'then
local c=a.wrap(b('¿: ')..F.targetNpc..b('. ¿ $')..F.reward..b('G–óÃIÁŸK”Ii^qKDIKW.'),270,444,24)
if F.stage=='confirm_kill'then
c=a.wrap(b('–≠wyOfSV p’N ﬁeB[ŒÂ.'),c+8,444,24)a.btn(8,c+16,464,64,b('˙ÓQ= Y⁄D '),function()C.resolveMission('cancel_kill')end)
a.btn(8,c+90,464,64,b('¿~Ô÷D◊'),function()C.resolveMission('confirm_kill')end)else
local k={{b('˙ÓQ='),'abort'},{b('˝‹VjM='),'negotiate'},{b('˜S«’ﬂH'),'nonlethal'},{b('–£...'),'ask_kill'}}
for A,m in ipairs(k)do
a.btn(8,c+16+(A-1)*68,464,60,m[1],function()C.resolveMission(m[2])local du=C.mission
if du and m[2]~='ask_kill'and f.alive then
a.err=({aborted=b('› YÓJp.'),negotiated=b('˝‹VjZpFKVoBQP.'),talks_failed=b('–†VjRCƒSG–†CV.'),completed_nonlethal=b('˜S]G¿QBKU.')})[(du.outcome or''):gsub('%+arrested','')]or a.err
if(du.outcome or''):find('arrested',1,true)then a.err=b('ıd sLJ:R[UW.')end
end
end)end
end
elseif g then
local aJ=7-((a.elapsed or 0)-C.lastMissionDay)a.btn(8,276,464,62,aJ>0 and(b('¿jURNFsAL’ ')..aJ..b(' .'))or b('ı»Id]CK≈UC¬∑ 4ÙF20WZ'),function()
if aJ>0 then return end
if f.energy<25 then a.err=b('¯ŸYÕ 25Õ~HD.');return end
if a.Week.spend(240)then f.energy=f.energy-20;C.startMission(g)end
end)if C.rank==0 then
a.btn(8,346,464,62,b('ıD÷ﬁeÀˆﬁ≈'),function()
a.confirm(b('ıD÷ﬁ≈?'),b('ıiR”@«K≈UFB HDBDUA‚Äî@XˆG¿X˘q‘+A—çwiN»:@VLC[^W&M=.'),function()
C.joinOrganization(g)for K,l in ipairs(aA.contacts)do if l.cid==g then l.trust=G(0,(l.trust or 0)-8)end end
end,b('ı'))end)else
local Q,bW=C.canPromote()a.btn(8,346,464,62,b('¿H÷+ˆˇˆ DU'),function()
if not Q then a.err=bW;return end
local fz,fD=C.promoteRank();a.err=not fz and fD or nil
end)if not Q then a.text(16,416,bW,448,17)end
end
end
end
a.bottom(a.go(g and'place'or'deals'))end
end,
[11]=function(H,b,d2,L,a)
return function()a.header(b('˜'))a.text(16,66,b('˜ÙŒE[¡= —çB? ›LMCDHÀ.'),448,18)local h,n=a.pager(662,#d2,7)for e=h,n do
local k=d2[e]local c=96+(e-h)*80
local bC=(a.originPick or 1)==e
a.card(8,c,464,74,function()a.originPick=e end)if bC then a.box(11,c+3,458,68);a.box(12,c+4,456,66)end
a.bold(20,c+10,(bC and'‚óè 'or'')..L(k.t),440,21)a.text(20,c+42,L(k.d),440,17)end
a.btn(8,722,148,66,b('¯'),a.back)
a.btn(164,722,308,66,b('¯ '),function()H.mods.ui_shell.startLife()end)end
end,
[12]=function(b,ay,L,a,u,b3)
return function()local o,l=ay.s,ay.chapter()if not o or not o.pend or not l then ay.pending=false;a.screen=u.S(a.hero)and'place'or'map';return end
a.header(L(ay.def().t),b(' ')..o.ch..b('  ')..#ay.def())local c=92
if o.ch==1 and a.Past then
local K,bW=a.Past.ruinText(o.home or o.cid)if bW then c=a.wrap(bW,c,444,28)+14 end
end
c=a.wrap(b3(l.x),c,444,30)+24
for e,k in ipairs(l.o)do
a.btn(8,c,464,68,L(k[1]),function()if ay.choose(e)then a.screen=u.S(a.hero)and'place'or'map'end
end)c=c+78
end
if not(o.ch==1 and#l.o==1)and l.done then
a.btn(8,c+10,464,54,b('˙Á÷Djˆ'),function()o.off=true;ay.pending=false;a.screen=u.S(a.hero)and'place'or'map'end)
elseif o.ch==1 then
a.btn(8,c+10,464,54,b('–ñ÷’WˆN'),function()o.off=true;ay.pending=false;o.pend=false;a.screen=u.S(a.hero)and'place'or'map'end)end
end
end,
[13]=function(b,ay,L,a,u,ad,ah,b3,D,J)
return function()local f=a.person
local o,l=ay.s,ay.chapter()
a.header(b('–òDjq˘S'),ay.originTitle())local c=76
if o and l then
a.bold(16,c,L(ay.def().t),448,22)c=a.wrap(b3(l.x),c+32,444,23,7)+6
if not o.pend then
a.line(14,c,466,c)c=a.wrap(b('˜: ')..ay.aimText(),c+8,444,26)+8
end
if o.off then
a.btn(8,c,464,56,b('ıL”=ﬂ Dj'),function()o.off=false;if o.pend then ay.pending=true;a.screen='story'end end)c=c+64
elseif not o.ended then
local c4=o.cid and not ad(o.cid)and l.aim and L(l.aim):find('{c}',1,true)
if c4 then
a.btn(8,c,228,56,b('¿Ó«∆T'),function()a.sel=u.cityHex(o.cid);a.center=a.sel;a.layerKey=nil;a.screen='map'end)end
a.btn(c4 and 244 or 8,c,c4 and 228 or 464,56,b('˙Á÷Djˆ'),function()o.off=true end)
c=c+64
end
end
for K,eI in ipairs(ay.traitLines(f))do
if c<520 then
a.bold(16,c+4,eI[1],448,19)c=a.wrap(eI[2],c+30,444,22)+6
end
end
if ay.goal>0 then
local h,n=ay.goalProgress()a.bold(16,c+8,b('–¶SI&f')..ay.goalTitle()..(ay.goalDone and b('·@‡”')or''),448,20)
a.box(16,c+40,330,18)a.ink(18,c+42,D(326*ah(h/n,0,1)),14)a.text(354,c+38,a.num(D(h))..' / '..a.num(n),110,18)c=c+68
end
a.btn(8,J(620,c+6),464,56,b('–¶SA&f')..(a.Goal and a.Goal.chosen()or 0)..b('  3'),a.go('aims'))
a.bottom(a.go('deals'))end
end,
[14]=function(ai,a,u,dB,R)
return function(r)local g=u.S(a.hero)or 1
local h={}local dZ=a.Events
local bM=0
if dZ then
for K,cF in ipairs(dZ.list)do
if bM<2 then h[#h+1]={1,'E',cF.k,cF.cid or 0,cF.co or 0,cF.left};bM=bM+1 end
end
local cM=ai.plan
if cM and cM.day>(a.elapsed or 0)and bM<2 then h[#h+1]={1,'F',cM.k,cM.cid};bM=bM+1 end
end
dB(1,r,3-bM,h)local N=a.Politics
local aJ=3
if N then
if N.mayorCid>0 then h[#h+1]={3,'H',1,N.mayorCid,R(N.approval[N.mayorCid]or 55)};aJ=aJ-1
elseif N.getFame(g)>=40 then h[#h+1]={3,'H',2,g,N.getFame(g)};aJ=aJ-1
else h[#h+1]={3,'M',g,R(N.approval[g]or(u.Cities()[g].support)or 56)};aJ=aJ-1 end
end
dB(3,r,aJ,h)dB(4,r,2,h)return h
end
end,
[15]=function(aj,aA,b,a,u,J)
return function(h,g,d9)local eF=b('')local eh=a.Jobs and a.Jobs.findRegionalLeads(g,nil)or{}for A=1,J(5,#eh)do
local by=eh[A]h[#h+1]={2,'J',by.cid,by.sample.title,by.sample.weeklyPay,by.count,by.distKm}
aA.record(by.cid,'jobs',by.sample.title..' $'..by.sample.weeklyPay..b('/'),eF,true,d9)end
local b5,I=u.xy(a.hero)local cg,c6
for ap,p in ipairs(u.Cities())do
if not p.ghost and aj.econState(p).id=='decline'then
local d,c=u.xy(p.cells[1]);local y=math.abs(d-b5)+math.abs(c-I)
if not c6 or y<c6 then cg,c6=ap,y end
end
end
if cg then h[#h+1]={2,'D',cg}end
local dQ=a.EduLaw and a.EduLaw.findNearestSchools and a.EduLaw.findNearestSchools(1)or{}if dQ[1]then aA.record(dQ[1].cid,'edu',b('˙‰⁄&ÔMN ($')..dQ[1].crs.fee..')',eF,true,d9)end
end
end,
[16]=function(cw,H,eY,b,ai,a,u,fd,da,dc,dp,ax)
return function()local g,p,f=u.S(a.hero),u.city(a.hero),a.person
if not g or not p or p.ghost then return false,b('–óÃINﬂ‘T.')end
local r=dc()if dp(r)then ai.view=r;return true end
if f.cash<1 then return false,b('¯ $1.')end
return H.tx(function()f.cash=f.cash-1
local aI={n=r,a=da(r),ad=(ax(7,3,#cw)+r)%#cw+1,c=g}fd(aI.a,g,a.elapsed or 0)ai.issues[#ai.issues+1]=aI
table.sort(ai.issues,function(d,c)return d.n<c.n end)while#ai.issues>eY do table.remove(ai.issues,1)end
ai.view=r
return true
end)end
end,
[17]=function(aj,b,e2,L,a,u,ah,R)
return function(w)local b1=u.Cities()local function bB(ap)return b1[ap]and u.title(b1[ap])or'?'end
local function dr(ap)return u.title(u.Countries()[ap])end
local Y=w[2]if Y=='T'then
local aI=e2[w[1]][w[3]]if not aI then return'?',''end
local cS=b1[w[4]]local an=cS and cS.country or 1
local dz=b1[w[5]]and b1[w[5]].country or an
if dz==an and#u.Countries()>1 then dz=an%#u.Countries()+1 end
local f8={a=bB(w[4]),b=bB(w[5]),m=cS and aj.mayor(cS)or'?',n=tostring(w[6]),l=dr(an),k=dr(dz)}
local function b3(S)return(L(S):gsub('{(%a)}',f8))end
return b3(aI[1]),b3(aI[2])elseif Y=='E'or Y=='F'then
local e=a.Events.KINDS[w[3]]if not e then return'?',''end
local eP=(w[4]or 0)>0 and bB(w[4])or(w[5]or 0)>0 and dr(w[5])or'?'if Y=='E'then return L(e.t)..' ¬∑ '..eP,L(e.e)..b(' ¿HM=R+Sf')..w[6]..'.',(w[4]or 0)>0 and w[4]or nil end
return b('–ñ: ')..L(e.t)..' ¬∑ '..eP,b('¯ÙSVÎ√CÔU:R¡=PÕ€C+SG')..L(e.e),w[4]elseif Y=='J'then
return bB(w[3])..' ¬∑ $'..w[5]..b('/'),w[4]..b('GıŒE Tf')..w[6]..b(',   ~')..w[7]..b(' .'),w[3]
elseif Y=='D'then
return bB(w[3])..b('“LN OY'),b('–¶BD»FJVËC’Ò∆NÔG–óBOYhBC…Q.')elseif Y=='M'then
local p=b1[w[3]]local o=w[4]return b('–ú—ç: ')..(p and aj.mayor(p)or'?'),bB(w[3])..b(':@VÊœ*zLŸ')..ah(R(o/10),1,9)..b('  10. ')..(o>=60 and b('˜√÷ŒEN“≈].')or o>=45 and b('¯BƒOPÁUWK.')or b('–ìe…ÚFwHMPV.'))
elseif Y=='H'then
local f=a.person
if w[3]==1 then
return b('–ßwVj» E—ç'),f.name..', '..bB(w[4])..b('fKLÌ')..w[5]..b('  100. ')..(w[5]>=55 and b('–†+˘ ‡eŸJM.')or b('–†+˘*QN*pB+VÊœ.'))
end
return b('–ßSVFEYeﬁVj»'),f.name..b('P¡ÙˇC∆DG')..bB(w[4])..b('fÂˆF…K¡ A—çYÙSVPÈ—ç‰.')
end
return'?',''end
end,
[18]=function(cw,H,b,ai,L,a,u,fg,d7,da,dc,aE,dp,cK,es)
return function()local g=u.S(a.hero)local r=dc()local aI=dp(ai.view or r)
local bv=a.go(g and'place'or'map')if not aI then
ai.view=nil
a.header(es(),b('›~M OPÈ=˘'))a.tabCount=nil
a.bold(16,166,cK(r),448,26)local c=210
if g then
c=a.wrap(b('¯BL◊hK‘f')..'¬´'..d7(da(r)[1])..'¬ª.',c,444,26)+10
c=a.wrap(b('ı”AV‡AOFOYB Í≈FKMÌA=TP=[G˙—äUC&r+hK‘ ]Bz]M@U.'),c,444,26)+16
a.btn(8,c,464,66,b('˛÷^L B$1'),function()local Q,F=ai.buy();a.err=not Q and F or nil;a.filter=1
end)c=c+80
else c=a.wrap(b('ı…eBNRC„Âˆ.'),c,444,26)+10 end
if#ai.issues>0 then
a.btn(8,c,464,58,b('¿LM«„R^L'),function()ai.view=ai.issues[#ai.issues].n;a.filter=1 end)end
a.bottom(bv)return
end
a.header(es(),cK(aI.n))a.tabs({b('–ú'),b('–†'),b('¿'),b('ı')})
local c=214
for K,w in ipairs(aI.a)do
if w[1]==a.filter then
local gl,fn,aY=d7(w)a.bold(16,c,gl,448,20)c=a.wrap(fn,c+28,aY and aY~=g and 310 or 444,23,4)if aY and aY~=g and u.Cities()[aY]then
a.btn(340,c-48,132,46,b('–ú'),function()a.sel=u.Cities()[aY].cells[1];a.screen='trip'end)
end
c=c+8;a.line(14,c,466,c);c=c+10
end
end
if a.filter==4 then
local aL=cw[aI.ad]a.bold(16,c,b('˙—ä'),448,18)c=a.wrap(L(aL[1]),c+26,444,23)+6
if aI.done then a.text(16,c,b('›⁄CY€”p.'),448,18)elseif aI.n~=r or not g then a.text(16,c,b('˙—äUCDS.'),448,18)
else
a.btn(8,c,464,58,L(aL[2]),function()local f=a.person
if f.energy<aL[4]+5 then a.err=b('¯CQNWZ.');return end
if(aL[5].cash or 0)<0 and f.cash<-aL[5].cash then a.err=b('¯CQN@UŒ.');return end
H.tx(function()
if not a.Week.spend(aL[3])then return false end
f.energy=f.energy-aL[4];aI.done=true
local em=not aL[7]or aE(100)<=60
local aO=em and aL[5]or{cash=(aL[5].cash or 0)<0 and aL[5].cash or nil}local o=(aL[6]and L(em and aL[6]or aL[7])or b('˜.'))..fg(f,aO,g)
a.log(b('˙—ä'),L(aL[1])..' '..o)a.err=o
end)end)end
elseif a.filter==2 and c<230 then a.wrap(b('˜dRw…ˇN ˆ.'),c,444,26)end
local ad
for A,d in ipairs(ai.issues)do if d==aI then ad=A end end
if ad>1 then a.btn(8,704,228,46,'‚Äπ '..cK(ai.issues[ad-1].n),function()ai.view=ai.issues[ad-1].n end)end
if ad<#ai.issues then a.btn(244,704,228,46,cK(ai.issues[ad+1].n)..' ‚Ä∫',function()ai.view=ai.issues[ad+1].n end)elseif aI.n<r and g then a.btn(244,704,228,46,b('˜  ‚Ä∫'),function()ai.view=r end)end
a.bottom(bv)
end
end,
[19]=function(aX,cx,a,u,fp,fE)
return function(g,cB)local f,p=a.person,u.Cities()[g or 0]local bq=a.Street and a.Street.get()or{cop={},heat={},rep=0}local fI=a.Street and a.Street.heat(g)or 0
local j=fE(g)return fp(cB,{{((p and p.d and p.d.safe or 5)-5)*4,{'KÍPﬁe'}},
{fI/4,{' ˇ'}},{bq.cop[g or 0]and-18 or 0,{'DÍ ÀU'}},{j<0 and-j/6 or-j/10,j<0 and{'[Wÿ '}or{'yOWÿ '}},{-aX.craftLevel(f,24)/8,{''}},{-(bq.jobs or 0)/4>-8 and-(bq.jobs or 0)/4 or-8,{''}},
{cx.has('trace')and-10 or 0,{'’W+V'}},{(aX.trait(f,'scar')and 5 or 0)+(aX.trait(f,'lame')and 4 or 0),{'zN[P]D'}},{k=4,w=-3},{k=6,w=-2},{k=3,w=-2},},2,90)end
end,
[20]=function(b,cx,a,fA,fC,D,J)
return function()local f=a.person;local bl,d,dy,a7=cx.level()a.header(b('–†'),cx.nick()..b('·⁄HUI')..bl..b(' ¬∑  ')..d..b('  ')..dy)
a.box(16,72,448,14);a.ink(18,74,D(444*J(d,dy)/dy),10)a.wrap(b('˙@ˆ OYFSF‰qG–£HUIY‰ N ~ŸUG˜y~œf')..a7..'.',94,444,21,2)
a.tabs({b('–¢'),a7>0 and b('–£: ')..'+'..a7 or b('–£')})if a.filter==1 then fC(208)else fA(208)end
a.bottom(a.back)end
end,
[21]=function(H,ak,aX,b,aZ,a,ah,aE,Z,gb)
return function(aQ)local f=a.person
if not ak.canCourt(aQ)then return false end
if f.cash<4 then a.err=b('¯BLP◊¡RŸ$4.');return false end
if not a.Week.spend(120)then return false end
return H.tx(function()f.cash=f.cash-4
local Q=aE(100)<=20+aQ.trust/2+(f.stats[5]or 5)*4-(aX.trait(f,'scar')and 8 or 0)if not Q then
aZ.ext.tr(f,-4,{n=aQ.name})a.Social.lastLine=gb({'{n}⁄N=f˚–ú…PiAeG¿DIq‡ËN=¸G˝≈B˘SFL“ÁÛ'},{n=aQ.name})
f.mood=ah((f.mood or 60)-6,0,100)return true
end
ak.p={n=aQ.name,f=aQ.fem,cid=aQ.cid,by=a.year-aQ.age,role=aQ.role,craft=aQ.craftId,love=35,st=1,seen=Z()}a.log(b('˜'),aQ.name..b(':*L◊CÂ&Û'))aZ.push('love_first',{n=aQ.name:match('^%S+')or aQ.name,f=aQ.fem,c=aQ.cid})
a.screen='scene'return true
end)end
end,
[22]=function(ak,aA,b,aZ,a,u,ah)
return function()return{{{'–ì»Ih€˘h¬∑ $40'},function(f,h)if f.cash<40 then a.err=b('¯ $40.');return false end
ak.p.st=3
for K,l in ipairs(aA.contacts)do if l.cid==u.S(a.hero)then l.trust=ah((l.trust or 14)+6,0,100)end end
return aZ.fx(f,{cash=-40,mood=25,stress=-20,fame=10,love=18},h)end,{'–ì&D⁄”P“SF¡ˇBA¡ÌKZpFÚHRAhHu.'}},
{{'–†dpQ=P◊¡· $5'},function(f,h)if f.cash<5 then a.err=b('¯ $5.');return false end
ak.p.st=3
return aZ.fx(f,{cash=-5,mood=18,stress=-12,love=14},h)end,{'–ßoV&@ W„ZF…L+ÒAƒG¿Y^rJ y ≈.'}},
{{'–ïˇ¡rÁQ'},{love=-8},{'˚–•eF‚ÄîﬁVjM {n}G‚Äî –Ø {S|S} «AO¸.'}},}end
end,
[23]=function(H,ak,al,b,a,u,ah,D,cH,fO,G,Z)
return function(f,m)local bd=u.S(a.hero)==m.cid
local bS={}local function bZ(p,bP)bS[#bS+1]={p,bP}end
bZ(b('ıLP◊¡· 2ÙF$3'),function()
if not bd then a.err=m.n..b(' ¡PﬁeC')..u.title(u.Cities()[m.cid])..'.';return end
if m.day==Z()then a.err=b('˜Œ~P⁄C„SALP√Û');return end
if f.cash<3 then a.err=b('¯ $3.');return end
if not a.Week.spend(120)then return end
H.tx(function()f.cash=f.cash-3;m.day,m.seen=Z(),Z();m.love=ah(m.love+5,0,100);f.mood=ah((f.mood or 60)+8,0,100);f.stress=G(0,(f.stress or 0)-10)end)a.err=b('–• . –ë +5.')
end)bZ(bd and b('¿~H· $8FOPR+Sˆ')or b('¿pErÂ^· $8'),function()if(m.gift or-9)>Z()-7 then a.err=b('¿~H⁄CÎ—çR+SÛ');return end
if f.cash<8 then a.err=b('¯ $8.');return end
H.tx(function()f.cash=f.cash-8;m.gift,m.seen=Z(),Z();m.love=ah(m.love+8,0,100)end)a.err=b('–ë +8.')end)if m.st==1 then
bZ(b('–ñ÷√'),function()
if not bd or not cH()then a.err=b('¯ŸZ¡P ~^ﬁeÛ');return end
if f.housing=='rent'and al.lease and al.lease.kind=='dorm'then a.err=b('ı yˇMA◊¡RCKS».');return end
if m.love<60 then a.err=b('–†]:R∆€‡I60.');return end
H.tx(function()m.st=2;m.love=ah(m.love+6,0,100);a.log(b('˜'),m.n..b('fLI¡P√Û'))end)end)
else
if not bd and cH()then
bZ(b('¿«L«ˆÂ'),function()if m.love<50 then a.err=b('¯∆€‡I50.');return end
if f.cash<15 then a.err=b('¿L’ DM $15.');return end
H.tx(function()f.cash=f.cash-15;m.cid=u.S(a.hero);m.love=m.love-5;m.seen=Z();a.log(b('˜'),b('˜t*LJBﬁe ')..u.title(u.Cities()[m.cid])..'.')end)end)end
if(m.f and true or false)~=(f.sex==2)then
bZ(ak.due and b('–ñ¡ ¡')or ak.want and b('–• ¡: ')or b('–•Y ¡T:RN'),function()if ak.due then a.err=b('˙DJ‘I+Sf')..G(1,D((ak.due-Z())/7));return end
H.tx(function()ak.want=not ak.want end)end)end
end
bZ(b('–†dDQ='),function()a.confirm(b('–†dDQ=?'),b('ıL”I—çwNRSG˝NA‡”=WPi.'),function()H.tx(function()fO(b('ODJp.'))end);a.screen='family'end,b('–†dDQ='))
end)return bS
end
end,
[24]=function(H,ak,b,e8,aZ,L,a,u,c1,ah,aE,D,fG,cH,G,J,Z,f0)
return function()local f=a.person
a.header(b('˜'),ak.gen>1 and b('KXUC')..ak.gen or nil)local c,m=72,ak.p
if m then
a.card(8,c,88,94);a.Face.who(11,c+5,0.8,{name=m.n,fem=m.f or false,age=c1(m),cid=m.cid},m.love>=70 and 1 or m.love<30 and 2 or nil)
a.bold(106,c+4,m.n..', '..c1(m),360,22)a.text(106,c+34,L(e8[m.st]),360,17)a.text(106,c+60,b('–ë€‡I')..m.love,130,17);a.box(240,c+64,226,12);a.ink(242,c+66,D(222*ah(m.love,0,100)/100),8)c=c+102
for K,q in ipairs(f0(f,m))do a.btn(8,c,464,48,q[1],q[2]);c=c+54 end
else
c=a.wrap(b('¿‰rÌNG˛‹BVLC‡N 45F OVjCÙSV^rM= ˚¿«∆Â&¸.'),c,444,24)+8
end
a.line(14,c+2,466,c+2);c=c+10
local r=#ak.kids
local f2=G(1,D((570-c)/56))local h,n=a.pager(650,r,J(f2,5))for A=h,n do
local e=ak.kids[A]a.card(8,c,464,50,function()ak.sel=A;a.screen='kid'end)a.Face.draw(12,c+2,0.41,a.Face.kid(e),ak.kidAge(e))a.bold(62,c+13,e.n..', '..ak.kidAge(e),146,20)
a.text(210,c+15,e.away and b('¡ ')or b(''),130,16)a.box(346,c+18,90,12);a.ink(348,c+20,D(86*e.bond/100),8)a.bold(446,c+8,'‚Ä∫',22,28)c=c+56
end
local cI={}for K,e in ipairs(ak.kin)do cI[#cI+1]=e.n..' ('..c1(e)..')'end
if r==0 then c=a.wrap(#cI>0 and b('–†~MSf')..table.concat(cI,', ')..'.'or b('–†~MShCN.'),c,444,22)+4 end
local p=u.city(a.hero)if p and(p.class or 1)>=2 and r<5 and(cH()and(f.housing=='own'or(m and m.st>=2)))then
a.btn(8,J(c,592),464,50,b('ı»I¡Ì*zˆ'),function()if ak.adoptDay and Z()-ak.adoptDay<30 then a.err=b('ı*zˆ VÚRCˇCOBÈ=˘.');return end
local j=aE(2)==1
H.tx(function()ak.adoptDay=Z();aZ.push('adopt',{n=fG(j,aE(8)),f=j,m=3+aE(6)})end)
if aZ.q[1]then a.screen='scene'end
end)end
a.bottom(a.go('deals'))end
end,
[25]=function(e0,e1)
return function(s)local q,ag=s.r,s.up
for K,e in ipairs({'bath','garage'})do
if ag[e]then
ag[e]=nil
local r,ad=0,nil
for K,j in ipairs(q)do r=r+#j end
for l,S in ipairs(q[1])do if S=='empty'then ad=l end end
if not ad and r<e0 and#q[1]<e1 then ad=#q[1]+1 end
if not ad then for K,dC in ipairs({'living','kitchen','nursery','bed','books','gym','office','rent','dorm'})do for l,S in ipairs(q[1])do if S==dC then ad=ad or l end end end end
if ad then q[1][ad]=e end
end
end
end
end,
[26]=function(a,eC)
return function(s,ae)if s.r then if s.up and(s.up.bath or s.up.garage)then eC(s)end;return s.r end
local bJ=a.Market
ae=ae or s.tp and bJ and bJ.HOMES[s.tp]and bJ.HOMES[s.tp][8][1]or{2,1}local a3,q={},{}for j,r in ipairs(ae)do q[j]={};for l=1,r do q[j][l]='empty';a3[#a3+1]={j,l}end end
local ag=s.up or{}local function bj(Y)for K,eE in ipairs({'empty','living','kitchen','bed'})do
if eE=='bed'and Y=='rent'then return end
for K,f in ipairs(a3)do if q[f[1]][f[2]]==eE then q[f[1]][f[2]]=Y;return end end
end
end
if#a3>1 then q[#q][#q[#q]]='bed';bj('kitchen');if#a3>2 then bj('living')end else q[1][1]='bed'end
for K,e in ipairs({'work','books','nursery','lodger'})do if ag[e]then bj(e=='lodger'and'rent'or e);ag[e]=nil end end
if ag.beds then for K,f in ipairs(a3)do q[f[1]][f[2]]='dorm'end;ag.beds=nil end
if s.mode=='beds'then s.mode='rooms'end
s.r=q
if s.up and(s.up.bath or s.up.garage)then eC(s)end
return q
end
end,
[27]=function(aS,al,ce,G,R)
return function(s,p)if not p or p.ghost then return 0 end
local ag,M=s.up or{},{}
for K,j in ipairs(aS.rooms(s))do for K,e in ipairs(j)do
if ce[e]then
local S=ce[e]if e=='shop'then S=S*(0.6+0.2*(p.class or 1))elseif e=='plant'then S=S*(ag.power and 1.2 or 0.8)else S=S*(ag.furn and 1.2 or 1)end
M[#M+1]=S
end
end end
table.sort(M,function(h,n)return h>n end)
local a1=0
for e,S in ipairs(M)do a1=a1+S*(e>6 and 0.7 or 1)end
if a1==0 then return 0 end
return G(1,R((al.weeklyRoomRent(p)or 6)*a1*(0.5+0.06*s.cond)*(1+(ag.pipes and 0.12 or 0)+(ag.power and 0.08 or 0)+(ag.stove and 0.05 or 0))))end
end,
[28]=function(H,aS,b,ce,e6,a,ah,f7)
return function(s,j,l,Y)local V,y=aS.rooms(s)[j],e6[Y]if not V or not V[l]or not y or V[l]==Y then return false end
if y[7]and not a.Market.hasYard(s)then a.err=b('ıﬂ C—çw…KDHM:RUW◊@^.');return false end
if y[6]and a.year<y[6]then a.err=b('–≠‹Eˇ¡RCzJG¿~ÁMCE')..y[6]..b(' .');return false end
if y[5]and j>1 then a.err=b('–≠wÁŸÊE∆L^ —çÛ');return false end
if ce[Y]and not ce[V[l]]and not s.tenant and s==aS.here()and aS.ownRooms(s)<=1 then a.err=b('–≠wK+ﬂ^QFC¡CƒWi.');return false end
if not f7(s,y[3])then return false end
return H.tx(function()
local f=a.person
f.cash=f.cash-y[3];V[l]=Y
f.mood=ah((f.mood or 60)+3,0,100)return true
end)end
end,
[29]=function(H,aS,b,fb,a,ah,dj)
return function(A)local aq,f=fb[A],a.person
local s,g=aS.target()
if not s or dj(s,aq[1])then return false end
if aq[5]and a.year<aq[5]then a.err=b('–≠‹Eˇ¡RCzJG¿~ÁMCE')..aq[5]..b(' .');return false end
if s.cond<4 then a.err=b('˜[JBtu:W‡&C^B&C4.');return false end
if f.cash<aq[3]then a.err=b('¯  ')..a.dollars(aq[3]-f.cash);return false end
return H.tx(function()f.cash=f.cash-aq[3]s.up=s.up or{};s.up[aq[1]]=1
f.mood=ah((f.mood or 60)+8,0,100)a.log(b('˝'),aS.upName(aq,g)..b(': .'))
return true
end)end
end,
[30]=function(H,aX,aS,b,a,aE,D,dj,gi)
return function()local f=a.person
local s=aS.here()if not dj(s,'work')then return false end
if aS.workDay==a.elapsed then a.err=b('¯BŒ~PLDWy~URCNfY.');return false end
if f.energy<20 then a.err=b('¯CQNÕ~HD.');return false end
if not a.Week.spend(180)then return false end
return H.tx(function()local l,fR=gi(f)local a_=2+D(fR/12)+aE(2)aS.workDay=a.elapsed
f.energy=f.energy-15;f.cash=f.cash+a_
aX.gainCraft(f,l,1)a.err=aX.craftName(l)..': +$'..a_..b(',  +1')
return true
end)end
end,
[31]=function(al,E,a,u,eq,dD,ax,gd,ca)
return function(g)local an,d6=dD(g),{}local p=u.Cities()[g]if not p or p.ghost then return end
for K,j in ipairs(a.Biz and a.Biz.firms or{})do
if j.cid==g and not j.at and(j.acqK or 0)>0 then
j.at=true
local A,cm=gd(g,j)if A and A~=cm then if cm then an[cm]=nil end;an[A]={k='firm',f=j.id};ca()end
end
end
local aw=E.plan(g)local ch=false
local function cT(M,k)for K,bG in ipairs({'free','field','wood','ruin','house'})do
for K,A in ipairs(M)do
if aw[A]and aw[A].t==bG and not an[A]then an[A]=k;ch=true;aw[A]={t='own',o=k};return A end
end
end
end
local a3
local function c2()if not a3 then a3={};local o=ax(g,815,aw.n);for U=0,aw.n-1 do a3[U+1]=(o+U*5-1)%aw.n+1 end end
return a3
end
for K,j in ipairs(a.Biz and a.Biz.firms or{})do
if j.cid==g then
d6[j.id]=true
local ad,cs=nil,0
for A,k in pairs(an)do if k.f==j.id then if k.k=='firm'then ad=A elseif k.k=='shop'and not k.w then cs=cs+1 end end end
local m=not ad and a.Block.want;if m and m[1]==g and an[m[2]]and an[m[2]].k=='lot'and not an[m[2]].b then ad=m[2];an[ad]={k='firm',f=j.id,c=an[ad].c};a.Block.want=nil;ch=true end
if not ad then ad=cT(c2(),{k='firm',f=j.id})end
if ad and not a.Biz.retail(j)and not j.illegal then
while cs<(j.ext or j.level or 1)-(j.ext and 0 or 1)do
local M=eq(ad)for A,k in pairs(an)do if k.f==j.id and k.k=='shop'then for K,U in ipairs(eq(A))do M[#M+1]=U end end end
if not(cT(M,{k='shop',f=j.id})or cT(c2(),{k='shop',f=j.id}))then break end
cs=cs+1
end
end
end
end
local b4,bG=0,#al.props(g)for A,k in pairs(an)do
if k.f and not d6[k.f]then an[A]=nil;ch=true
elseif k.k=='home'and not k.w then
if b4<bG then b4=b4+1 else an[A]=nil;ch=true end
end
end
while b4<bG and cT(c2(),{k='home'})do b4=b4+1 end
if ch then ca()end
end
end,
[32]=function(H,aj,b,E,a,bA,Z,ca)
return function(g,e,aq)local bt=a.Politics
local i,cD=E.grade(g,e,aq)if not bA(g)or cD or i>=9 then return false,b('–†tuRC”U.')end
local aH=E.fixCost(g,e,i)local K,br=bt.ensureCityGov(g)if br<aH then return false,b('ı Ó…')..a.dollars(br)..'.'end
return H.tx(function()bt.treasury[g]=br-aH
E.fix[g]=E.fix[g]or{};E.fix[g][e..':'..aq]=Z()bt.changeApproval(g,2)aj.refresh();ca()a.log(b('–ú—ç'),aj.placeName(e)..b('ftuWSËF-')..a.dollars(aH)..b(' .'))
return true
end)end
end,
[33]=function(H,b,E,a,u,dD,ca)
return function(g,A)local f,k=a.person,E.plan(g)[A]local aR=E.landPrice(g,A)if not aR then return false,b('–≠Y⁄DÍRC„Â¡=.')end
if f.cash<aR then return false,b('¯  ')..a.dollars(aR-f.cash)..'.'end
return H.tx(function()f.cash=f.cash-aR
dD(g)[A]={k='lot',b=k.t~='free'and k.t or nil,c=aR}ca()a.log(b('–ó'),b('˛U⁄DÍPﬁG')..u.title(u.Cities()[g])..', '..a.dollars(aR)..'.')return true
end)
end
end,
[34]=function(dW,b,ba,L,a,u)
return function(g,aw,y)local bu,bT=a.TownArt,{}local d5,fm={},nil
if g==u.S(a.hero)and a.Owner then d5,fm=a.Owner.notice(g)end
for r=1,ba do
local k=aw[(y-1)*ba+r]if k.t=='own'then
local m=k.o
local o=tonumber(m.s)or m.s
local a4=m.w and(m.k=='raze'and b(' ')or b('DHÌ'))..m.w or m.k=='m'and L(dW[o]or{'˝'})or({lot=b(''),firm=b(''),shop=b('˘'),store=b(''),rent=b(''),block=b('¡'),home=b(' ')})[m.k]
if a4 then bu.label(r,a4,m.k~='m'and m.k~='clear')end
else
local e=k.t=='obj'and k.k or k.t
if d5[(y-1)*ba+r]then bu.label(r,b(''),true)elseif bu.named(k,not bT[e])then bT[e]=true;bu.label(r,L(dW[e]))end
end
end
end
end,
[35]=function(b,ba,L,E,a,u,ah,fy,D,fK,bA,dR)
return function()local g,p,bd=dR()if not g then a.screen='map';return end
E.settle(g)local r=E.districts(p)
E.d=ah(E.d or 1,1,r)local aw=E.plan(g)if not E.sel or D((E.sel-1)/ba)+1~=E.d or not aw[E.sel]then E.sel=(E.d-1)*ba+1;for A=(E.d-1)*ba+1,E.d*ba do if aw[A].t=='own'or aw[A].t=='hall'then E.sel=A;break end end end
a.header(u.title(p)..': '..b('ÿﬁeÂ'),(a.Past and a.Past.ruinText(g)and b('¿‘C+f')..a.Past.ruinText(g)or b('¯MC∆Â&CZADÍ'))..(bd and''or b('·P@JFÊEYN')))
local t=D(464/(r+1))for e=1,r do
a.btn(8+(e-1)*t,68,t-4,42,a.Ward.name(g,e),function()E.d=e;E.sel=nil;E.mode=nil end)if e==E.d then a.ink(12+(e-1)*t,103,t-12,4)end
end
a.btn(8+r*t,68,t,42,b('˜'),function()a.Ward.show(g,E.d)end)
a.tabCount,a.tabActions=r,{}for e=1,r do a.tabActions[e]=function()E.d=e;E.sel=nil;E.mode=nil;a.filter=e end end
a.filter=E.d
local bu,bD=a.TownArt,a.oy
a.oy=0
bu.draw(g,E.d,aw)bu.pick((E.sel-1)%ba+1)fK(g,aw,E.d)a.hit(0,130,480,396,function(d,c)
local e=d and bu.touch(d,c)if e then E.sel=(E.d-1)*ba+e;E.mode=nil end
end,'plan')a.oy=bD
if E.mode=='city'and bA(g)then
local K,br=a.Politics.ensureCityGov(g)a.bold(16,511,b('–ßwDH? ı Ó…')..a.dollars(br),448,19)
local M,h,n=E.menu(g,0,6,635)for e=h,n do
local F=M[e]local x=a.Works.plan(g,E.sel,'build',tostring(F[1]),'city')a.btn(8+(e-h)%2*234,532+D((e-h)/2)*34,230,32,L(F[2])..' '..a.Purse.short(a.Works.usual(g,x)),function()local Q,w=E.canCity(g,E.sel)
if Q then a.Works.tender(x)else a.err=w or b('–ó .')end
end)end
a.bottom(a.go('place'));return
end
local dx,dN,cf=fy(g,E.sel,bd)a.bold(16,511,dx,448,21)a.wrap(dN,536,448,21,#cf>2 and 2 or 3)for e,h in ipairs(cf)do
local eK=#cf>2
local fM=#cf%2==1 and e==#cf
a.btn(8+(e-1)%2*234,(eK and 584 or 614)+D((e-1)/2)*50,fM and 464 or 230,eK and 46 or 60,h[1],h[2])end
a.bottom(a.go(E.back or'place'))end
end,
[36]=function(aj,b,E,a,u,bA,J,R,dR)
return function()local g,p,bd=dR()if not g then a.screen='map';return end
local y,bt=p.d,a.Politics
a.header(b('˜: ')..u.title(p),bA(g)and b(' ﬁe')or b('—ç ')..aj.mayor(p))a.tabs({b('–õˆ'),b('–ó'),b('˝')})local c=212
local function V(h,n)a.text(16,c,h,290,19);a.bold(300,c,tostring(n),168,19,true);c=c+31 end
local function aF(r)r=R(r or 0);local o=tostring(r);while true do local e;o,e=o:gsub('^(%-?%d+)(%d%d%d)','%1 %2');if e==0 then break end end;return o end
if p.ghost or not y then a.wrap(b('–óÃI&w…¡.'),212,444,26);a.bottom(a.go('town'));return end
if a.filter==1 then
V(b('–ñ'),aF(y.pop));V(b('˝'),aF(y.kids));V(b('ı'),aF(y.adults));V(b('˜'),aF(y.old))a.line(16,c,464,c);c=c+8
V(b('–†ˆ'),aF(y.work));V(b('–òˇ '),aF(y.seek));V(b('˜QﬁeqDO'),aF(y.public));V(b('¯BDœ*+z»'),aF(y.private))
a.line(16,c,464,c);c=c+8
V(b('–ë'),aF(y.poor));V(b('˜+&@‡QÍ'),aF(y.middle));V(b('–ë'),aF(y.rich))a.line(16,c,464,c);c=c+8
V(b('–†~Z‘IALEB~'),aF(y.births)..' / '..aF(y.deaths));V(b('ı'),aF(a.Purse.doctors(g)));V(b('¿√UhB~'),aF(y.crimes))
a.text(16,c+2,b('–ú˘ ')..y.care..b('·ÙDYB')..y.clean..b('·rÍ ')..y.safe..b('·@eA')..y.road,448,18)elseif a.filter==2 then
local M={}for e=1,23 do
local i=p.services and p.services[e]or p.business and p.business[e]
if i and i.count>0 then
local bz,el,a1,F=11,1,0,0
for aq=1,J(i.open,5)do local m=E.grade(g,e,aq);a1=a1+m;F=F+1;if m<bz then bz,el=m,aq end end
M[#M+1]={k=e,n=i.count,o=i.open,low=bz,u=el,avg=F>0 and R(a1/F)or 0}end
end
local h,n=a.pager(716,#M,8)
for m=h,n do
local w=M[m]a.card(8,c-4,464,58,function()local aw=E.plan(g)for A=1,aw.n do if aw[A].t=='obj'and aw[A].k==w.k and aw[A].u==w.u then E.show(g,A);return end end
a.err=b('¯Bÿ…—ç‹EÂ&RN.')end)
a.bold(18,c+2,aj.placeName(w.k),290,19)a.bold(316,c+2,w.o..(w.n>w.o and b('  ')..w.n or''),120,19,true)a.text(18,c+28,w.avg>0 and(b('‡&CW+t ')..w.avg..'/10'..(w.low<5 and b(' ¬∑  ')..w.low..b('F”U tu')or''))or b(''),440,16)
a.bold(446,c+8,'‚Ä∫',22,26)c=c+62
end
else
local j=bt.flow(g)local bU=a.Purse.short
V(b('–†ˆ'),aF(j.work));V(b('˜ '),a.dollars(j.wage)..b('/'));V(b('ıCsQ B+Sˆ'),bU(j.pay))
V(b('¿'),aF(p.firms));V(b('–òP≈ÌB+Sˆ'),bU(j.sales))for K,e in ipairs({19,20,21,13})do local i=p.business and p.business[e];if i then V('  '..aj.placeName(e)..' ¬∑ '..i.open,bU(i.sales/bt.YEAR))end end
a.line(16,c,464,c);c=c+8
if bA(g)or a.Jobs and a.Jobs.current and a.Jobs.current.cid==g and a.Jobs.current.craftId==16 then
local gg,br,fh=bt.ensureCityGov(g)local f9,dJ,fX=bt.cityBudgetNumbers(g)V(b('˛∆eÂ'),bU(br));V(b('–ú√œRJ‹'),gg..'%');V(b('˜j B+Sˆ'),bU(f9));V(b('–†d~ B+Sˆ'),bU(dJ))
V(b('–ò‹R+S'),bU(fX));V(b('˙'),fh..'%')a.btn(8,c+4,464,48,b('˙ÀBUAAÀBÚ'),function()a.Purse.go('flow')end)else a.wrap(b('˛”qU+SœCO~P»“ÊE—çqˇCO.'),c+4,444,24)end
end
a.bottom(a.go('town'))end
end,
[37]=function(aA,b,E,a,u,fe)
return function()a.header(b('–ú '),b('¯MFy⁄NI∆T'))a.tabs({b('–óÃIÈU'),b('–ì  ')})local M={}for g,p in ipairs(u.Cities())do
if a.filter==1 then
local dO=E.tags(g)if#dO>0 then M[#M+1]={hex=p.cells[1],cid=g,name=u.title(p),sub=table.concat(dO,', '),key=-#dO}end
elseif aA.seenDay[g]and aA.visited[g]then
M[#M+1]={hex=p.cells[1],cid=g,name=u.title(p),sub=b('K+&hO ')..fe(aA.seenDay[g]),key=-aA.seenDay[g]}
end
end
if a.filter==1 then
for K,S in ipairs(a.Transit and a.Transit.vehicles or{})do
if not u.S(S.hex)then M[#M+1]={hex=S.hex,name=a.Transit.name(S),sub=b('DMP@ef')..u.name(S.hex),key=0}end
end
end
table.sort(M,function(h,n)if h.key==n.key then return h.hex<n.hex end;return h.key<n.key end)
if#M==0 then a.wrap(b('¿ÍB&C&ŒE ŒG˝^FOYFs~qoBK»= ÃIi.'),216,444,26)end
local h,n=a.pager(716,#M,6)for e=h,n do
local w=M[e]local c=208+(e-h)*83
local ad=w.hex==a.hero or w.cid and w.cid==u.S(a.hero)a.card(8,c,464,77);a.hit(8,c,ad and 464 or 334,77,function()a.sel,a.center,a.layerKey=w.hex,w.hex,nil;a.screen='map'end)a.bold(18,c+7,w.name,310,21)a.wrap(w.sub,c+34,310,19,2)
if ad then a.text(344,c+26,b(' '),120,18,true)else a.btn(344,c+10,122,56,b('¿'),function()a.sel,a.center,a.layerKey=w.hex,w.hex,nil
if w.cid and u.S(a.hero)then a.open('transit',1)else a.screen='trip'end
end)end
end
a.bottom(a.go('map'))end
end,
[38]=function(ac,c7,cj,dg,bo,as)
return function(o,l,aG,gs)if aG>=3 and gs>=1958 and o%5==0 then bo(0.2,0.24,0.8,0.56,54,8,7);as(0.84,0.8,12);as(0.5,0.86,13);return 56
elseif aG>=3 and o%5<=1 or aG==2 and o%6==0 then
bo(0.14,0.2,0.84,0.5,32,4,8);as(0.3,0.76,13);as(0.62,0.8,14);ac.car(0.5,0.95,true);return 36
elseif aG>=2 and o%5==2 then
for e=2,0,-1 do cj(0.12+e*0.25,0.22,0.23,0.4,16,10,'v',2)end
as(0.36,0.84,10);as(0.74,0.86,11);return 30
elseif o%5==3 then
as(0.84,0.72,15);cj(0.16,0.2,0.5,0.42,13,11,o%2==0 and'u'or'v',3);c7(0.14,0.72,0.56,0.9,7);return 30
elseif o%5==4 then
cj(0.52,0.5,0.34,0.32,9,9,'u',2);cj(0.14,0.16,0.34,0.34,10,9,'v',1);as(0.8,0.26,14);as(0.24,0.78,12);return 28
end
as(0.18,0.8,13);cj(0.28,0.24,0.5,0.4,12,11,'u',3);dg(0.1,0.12,0.92,0.92);return 28
end
end,
[39]=function(ac,N,ft,av)
return function(o)local function cX(a9,cc,cU,cV,r,fx)local p,F={a9,cc,0},{}for e=0,r do local m=e/r;local dU=e%2==0 and 15-(o+e)%3*3 or 5+(o+e)%4*2;for K,t in ipairs({a9+(cU-a9)*m,cc+(cV-cc)*m,dU})do p[#p+1]=t end end
for K,t in ipairs({cU,cV,0,a9,cc,0})do p[#p+1]=t end
av(p)if fx then local h,n,l,y={N(a9,cc,0)},{N(cU,cV,0)},{N(cU,cV,8)},{N(a9,cc,8)};ac.hatch(h[1],h[2],n[1],n[2],l[1],l[2],y[1],y[2],3)end
ft(p)end
for e=0,3 do local d,c=N(0.2+e*0.2,0.84+(e%2)*0.06,0);ac.path({d-4,c,d-1,c-4,d+3,c-3,d+5,c,d-4,c})end
cX(0.2,0.66,0.72,0.66,4);cX(0.72,0.66,0.72,0.2,3,true)av({0.3,0.3,0,0.6,0.5,16});cX(0.2,0.2,0.2,0.62,3);cX(0.2,0.2,0.72,0.2,4)return 24
end
end,
[40]=function(a,c7,fH,G,J,bo,as,cu)
return function(s)local eB=s and a.Home and a.Home.shape and a.Home.shape(s)or{2}local j,t=#eB,0
for K,r in ipairs(eB)do t=G(t,r)end
local y=0.16+t*0.11
local dl=4+j*9
local a9=0.5-y/2
if s and a.Market and not a.Market.hasYard(s)then bo(0.18,0.2,0.8,0.56,36,4,7);as(0.4,0.8,12)
return 40 end
as(0.88,0.78,14);fH(a9,0.24,a9+y,0.62,dl,10);cu(a9,0.24,a9+y,0.62,0,dl,{nl=J(8,t+1),fl=j,wh=5});c7(0.16,0.74,0.6,0.9,7)return dl+14
end
end,
[41]=function(ac,aT,N,a,fl,cD,fv,ea,dg,eb,di,av,G,fW,ax,dF,bo,as,cu,eN,eQ,gr)
return function(g,p,A,k)local o=ax(g*43+A,841,1000)local aG=p.class or 1
if k.t=='obj'then local j=aT[k.k];local s=20;if not k.open then cD()end;if j then s=j(o,a.year,aG,not k.open)end;return s end
if k.t=='own'then
local m=k.o
if m.w and m.k=='raze'then av({0.8,0.26,0,0.8,0.26,50,0.3,0.26,50,0.3,0.26,47,0.83,0.26,47,0.83,0.26,0});av({0.4,0.26,47,0.4,0.26,26});return G(52,dF(o))end
if m.w then return gr()end
if m.k=='m'then local e=tonumber(m.s)or m.s;if e=='homes'or e=='social'then bo(0.12,0.5,0.86,0.74,26,3,8);bo(0.12,0.12,0.86,0.34,34,4,8);return 40 end;return(aT[e]or aT[20])(o,a.year,aG)end
if m.k=='firm'then
for K,j in ipairs(a.Biz.firms)do if j.id==m.f then local e=not a.Biz.retail(j)and 13 or j.fmt==1 and 21 or 19;return aT[e](o,a.year,aG,j.cond<=0 or j.conserved)end end
return eN(o)elseif m.k=='shop'then ac.smoke(0.8,0.3,40,7);fv(0.8,0.3,3,2,0,40);di(0.1,0.16,0.4,0.84,13,9,'v');cu(0.1,0.16,0.4,0.84,0,13,{nl=2});di(0.42,0.4,0.72,0.84,13,9,'v');cu(0.42,0.4,0.72,0.84,0,13,{nl=2});return 44
elseif m.k=='store'then di(0.1,0.16,0.88,0.7,15,10,'u',4);av({0.4,0.7,0,0.4,0.7,11,0.6,0.7,11,0.6,0.7,0,0.4,0.7,11});cu(0.1,0.16,0.88,0.7,0,15,{});ac.car(0.5,0.88,true);return 30
elseif m.k=='block'then local r=#m.g;bo(0.14,0.2,0.84,0.6,r*10+4,r,7,3);if math.abs(m.g[1][1])>=2 and math.abs(m.g[1][1])<=4 then fl(0.2,0.78,0.6,9)end;ac.car(0.5,0.92,true);return r*10+8
elseif m.k=='rent'then bo(0.14,0.2,0.84,0.6,38,4,8,3);as(0.4,0.86,12);return 42
elseif m.k=='home'then
return fW(a.Works.homeAt(g,A))end
local d,c=N(0.5,0.78,0);ac.path({d,c,d,c-12,d-9,c-12,d-9,c-20,d+9,c-20,d+9,c-12,d,c-12});ac.mark({d-9,c-20,d+9,c-20,d+9,c-12,d-9,c-12})dg(0.08,0.08,0.93,0.93)if m.b=='house'then return ea(o,4,aG,a.year)elseif m.b=='wood'then return eQ(o)elseif m.b=='ruin'then return dF(o)elseif m.b=='field'then return eb(o)
elseif m.b=='bld'and aT[m.bk]then cD();return aT[m.bk](o,a.year,aG,true)or 20 end
return 20
end
if aT[k.t]then return aT[k.t](o,a.year,aG)end
if k.t=='wood'then return eQ(o)elseif k.t=='field'then return eb(o)elseif k.t=='ruin'then return dF(o)elseif k.t=='house'then return ea(o,k.c or 5,aG,a.year)end
return eN(o)end
end,
[42]=function(dV,dX,dY,bg,bI,ac,bY,cy,fB,av,G,J,f_)
return function(g,p,y,aw)
ac.begin(0,cy,479,dV,bg,bI,dX,dY)local eG={}for a1=18,-8,-1 do
for A=G(-5,a1-11),J(11,a1+5)do
local U=a1-A
local d,c=dX+(A-U)*bg,dY+(A+U+1)*bI
if d>-bg and d<480+bg and c>cy-bI and c<dV+bI+30 then
ac.at(A,U)if A>=0 and A<bY and U>=0 and U<bY then
local r=(y-1)*bY*bY+U*bY+A+1
eG[U*bY+A+1]=fB(g,p,r,aw[r])or 10
av({0.04,0.96,0,0.96,0.96,0,0.96,0.04,0,0.04,0.04,0,0.04,0.96,0})elseif not(ac.lod>1 and(A+U)%2==0)then f_(g,p,y,A,U)end
end
end
end
ac.at(0,0)if not p.ghost then
for e=0,3 do ac.car(0.6+(g*7+e*31)%50/10,({3,1,5,2})[e+1],true)end
for K,h in ipairs({2.96,3.04})do av({h,6,0,h,11,0});av({h,0,0,h,-6,0});av({6,h,0,11,h,0});av({0,h,0,-6,h,0})end
end
return ac.tidy(),eG
end
end,
[43]=function(cY,bg,bI,cy,a,D,G)
return function(r)local d,c=cY.spot(r)local s=cY.cache and cY.cache.tall[r]or 20
a.g:polyline({d-bg+3,c,d,c-bI+3,d+bg-3,c})for m=0,3 do a.g:polyline({d-bg+1+m,c,d,c+bI-1-m,d+bg-1-m,c})end
local b7=G(cy+24,c-s-4)local f,aN={},false
for e=0,16 do
local t=e<=7 and e or D((7.5*7.5-(e-9)*(e-9))^0.5+0.5)if e>7 then t=G(0,t)end
local h,n=d-t,d+t
if aN then h,n=n,h end;aN=not aN
f[#f+1]=h;f[#f+1]=b7-e;f[#f+1]=n;f[#f+1]=b7-e
end
a.cut(d-9,b7-18,19,13);a.g:polyline(f);a.cut(d-2,b7-12,5,5)end
end,
[44]=function(e_,O,E,a,aU,G,R)
return function(g,A,h,az,a_)local k=E.plan(g)[A]local cv=O.wage(g)local x={cid=g,i=A,a=h,key=az,pay=a_,mw=0,mat=0}if h=='raze'or h=='move'then
local aP=O.razeMan(k)if h=='raze'then x.mw,x.mat=aP,O.razeMat(g,aP)else x.mat=R(aP*cv*1.35);x.rmw=aP end
if k.t=='house'and a_=='city'then x.mat=x.mat+O.comp(g,A)end
end
if h=='build'or h=='move'then
local aP
if a_=='city'then aP=e_[tonumber(az)or az]or 20;x.mat=x.mat+O.buildMat(g,aP)if h=='build'then local q=O.razeMan(k);aP=aP+q;if k.t=='house'then x.mat=x.mat+O.comp(g,A)end end
else
local l=E.buildCost(g,az,E.firmNear(g,A))aP=G(4,R(l*0.52/cv));x.mat=R(l*0.35)end
x.mw=x.mw+aP
end
if h=='floor'then
local n=k.o
if n.add then x.mw=G(1,aU(n.add.mw or 1))else local l=a.Block.floorCost(g,n.g,n);x.mw,x.mat,x.c=G(4,R(l*0.52/cv)),R(l*0.35),l end
end
if h=='go'then x.mw=G(1,aU(k.o.mw or 1));x.mat=0 end
return x
end
end,
[45]=function(eU,O,aU,D,G,J,fY,Z,ax,R)
return function(x)local aB,cv,n={},O.wage(x.cid),D(Z()/14)local o,aM=x.cid*1000+x.i,O.k(x)local dA=O.big(x)or 1
local aP,fT=x.mw/dA,x.mat/dA
for e=1,3 do
local function q(m,r)return ax(o+e*7,n*5+861+m,r)end
local r=e==1 and 1+q(1,3)or e==2 and 4+q(1,3)or 9+q(1,5)
r=J(r,G(e+1,aU(aP/(e==3 and 1.2 or 2))))if x.a=='floor'then r=J(r,G(e,aU(aP/(e==3 and 5 or 7))))end
local eO=G(1,aU(aP/r))local fS=e==1 and 7+q(2,8)or e==2 and 20+q(2,10)or 38+q(2,17)local aR=R(r*eO*cv*(e==1 and 0.9 or e==3 and 1.15 or 1)*(1+fS/100)+fT)
if aM>1 then aR=fY(aR*aM)end
aB[e]={name=eU[e][q(3,5)],n=r,pace=r*dA,men=x.pay=='city'and R(r*G(1,aM/12))or R(r*G(1,aM/2)),weeks=eO,price=aR,first=aU(aR*0.4),k=e,late=e==1 and 48+q(4,17)or e==2 and 22+q(4,13)or 5+q(4,8),
scam=e==1 and 1+q(5,2)or e==2 and 1 or 0,early=e==1 and 0 or e==2 and 8+q(6,7)or 32+q(6,16)}end
return aB
end
end,
[46]=function(eS,aj,O,E,u,D,G,R)
return function(g,A,fs)local k=E.plan(g)[A]local p=u.Cities()[g]local e=k.t=='obj'and k.k or k.t=='own'and k.o.k=='m'and(tonumber(k.o.s)or k.o.s)or k.t
if k.t=='house'then return 3+D((k.c or 5)*0.7)end
if e=='park'or e=='sq'then return 5+(p.class or 1)elseif e=='church'then return 14 elseif e=='homes'or e=='flat'or e=='social'then return 9 end
local h=eS[e]if not h then return k.t=='obj'and aj.private(e)and 10 or 0 end
if k.t=='obj'and not k.open then return 1 end
local K,fQ,ee,bk=O.loss(g,e)local aJ=bk-fQ+ee-1
if k.t=='own'and bk==0 then aJ=ee-1 end
local r=aJ>=G(1,bk)and 1 or aJ>=1 and G(2,R(h[1]/(aJ+1)))or h[1]
return fs and G(1,R(r*0.6))or r
end
end,
[47]=function(H,aj,b,O,E,a,ck,Z,cQ)
return function(g,A)local Q,F=O.can(g,A,'close');if not Q then return false,F end
local k=E.plan(g)[A]if k.t~='obj'then return false end
local az=ck(k)local b9=(O.gone[g]or{})[az]if not b9 and not k.open then return false,b('–óÃIA s‰:RCQN@UŒ.')end
if b9 and E.grade(g,k.k,k.u)<=1 then return false,b('–óÂ&COJZ‘G–¢LIÊE].')end
local r=O.anger(g,A,true)return H.tx(function()if b9 then cQ(g,az,nil);a.Politics.changeApproval(g,2)else cQ(g,az,Z());a.Politics.changeApproval(g,-r)end
aj.refresh();E.touch()a.log(b('–ú—ç'),aj.placeName(k.k)..(b9 and b(':WVBY‰.')or b('fs‰F~yUC-')..r..'%.'))return true
end)end
end,
[48]=function(H,aj,al,b,O,L,E,a,aU,D,ck,G,J,an,a_,bE,cQ)
return function(x,W)local g,A=x.cid,x.i
local k=E.plan(g)[A]local q
local l=an(g)[A]local aV=x.pay=='city'local j=not aV and(x.key=='shop'or x.key=='store')and E.firmNear(g,A)or nil
local b_=0
if x.a=='raze'then
if aV then local Q,F=O.can(g,A,'raze');if not Q then return false,F end;b_=(k.t=='ruin'or k.t=='wood'or k.t=='field')and 0 or O.anger(g,A)end
q={k='raze',to=aV and'clear'or'lot',c=l and l.c or nil,b=l and l.b or nil,bk=l and l.bk or nil}elseif x.a=='build'then
if aV then q={k='m',s=x.key};if k.t=='house'then b_=O.anger(g,A)end else q={k=x.key,f=j and j.id or nil,c=(l and l.c or 0)+O.usual(g,x)}end
elseif x.a=='move'then
local Q,F=O.can(g,A,'move');if not Q then return false,F end
local U=E.site(g)if not U then return false,b('˜y~]htAﬁeC…‡J‘.')end
q={k='m',s=x.key,mv=A,rw=x.rmw}
A=U
elseif x.a=='floor'then q=l and(l.add or{k='floor',c=x.c})else q=l end
if not q or x.a=='floor'and W.crew then return false end
local b7=aV and'c'or nil
local bi={py=q.py or b7,f=q.f or j and j.id}local aH=W.crew and x.mat or W.first
if bE(bi,g)<aH then return false,(bi.py=='c'and b('ı Ó…')..a.dollars(bE(bi,g))..b('F”Ÿ')or b('¯ '))..a.dollars(aH)..'.'end
local dk
if W.crew then
local a7
dk,a7=O.hands(g)if aV or not dk or W.crew>a7 then return false,b('˜y~œ ORN.')end
end
return H.tx(function()a_(bi,g,aH)q.py=bi.py
q.mw=x.mw;q.st=nil
if W.crew then q.cw={f=dk.id,n=W.crew};q.ct=nil;q.w=O.crewWeeks(x.mw,W.crew)
else
local cq=W.price-W.first
q.cw=nil;q.w=W.weeks
q.ct={n=L(W.name),p=W.pace or W.n,r=cq,q=aU(cq/W.weeks),d=W.late,s=W.scam,e=W.early,t=W.weeks}end
if x.a=='raze'then
local az=ck(k)if az then cQ(g,az,'x')end
if not aV and k.t=='own'then
local m=k.o
if m.k=='home'then local s=O.homeAt(g,A);if s then al.removeProp(g,s)end
elseif m.k=='shop'then local w=O.firm(m.f);if w then a.Plant.rooms(w);w.ext=G(0,(w.ext or 1)-1);a.Plant.shrink(w);q.b=nil end end
end
end
if x.a=='floor'then l.add=q else an(g)[A]=q end
if b_>0 then a.Politics.changeApproval(g,-b_)end
if aV and k.t=='obj'and aj.private(k.k)then a.Mayor.susp=J(100,a.Mayor.susp+14)end
E.touch();aj.refresh()local go=q.k=='raze'and b('')or q.mv and b('LU‘f')..a.lower(E.ownName(q))or E.ownName(q)
a.log(aV and b('–ú—ç')or b('˜'),b('¯: ')..go..', '..(q.ct and q.ct.n or b(' '))..b('F+Sf')..q.w..(b_>0 and b('G˙yUC-')..b_..'%'or'')..'.')
E.sel=A;E.d=D((A-1)/36)+1
return true
end)end
end,
[49]=function(b,L,E,a)
return function(x)
if x.a=='sec'then return b('¿zDHT')end
local k=E.plan(x.cid)[x.i]if x.a=='build'then return b('¿‡HMf')..(x.pay=='city'and L(E.MKEY[x.key][2])or({shop=b('˘'),store=b(''),home=b(''),rent=b('~œ@^')})[x.key]or a.Block.label(x.key))end
if x.a=='move'then return b('¿LU√f')..E.nameOf(x.cid,x.i)end
if x.a=='floor'then return b('¯DH÷—ç')end
if x.a=='go'then return b('˝‡H÷[Q')end
if k.t=='own'and k.o.k=='lot'and k.o.b and k.o.b~='wood'then return(k.o.b=='house'and b('˜: ')or b('–†dDMf'))..a.lower(L(E.LAND[k.o.b]))end
return(k.t=='own'and k.o.b=='wood'or k.t=='wood')and b('›≈÷Hˇ')or b('˜: ')..E.nameOf(x.cid,x.i)end
end,
[50]=function(b,O,L,E,a,an,bE,eH)
return function()local x=O.job
if not x then a.screen='town';return end
local g=x.cid
local aV=x.pay=='city'
local ex=an(g)[x.i]local fV=bE({py=aV and'c'or nil,f=x.fid or ex and ex.f or(x.key=='shop'or x.key=='store')and(E.firmNear(g,x.i)or{}).id or nil},g)a.header(eH(x),(aV and b(' Ó…')or b('  '))..a.dollars(fV)..b(' ¬∑  ')..a.dollars(O.wage(g))..b('/'))
local function aY(W)if x.a=='sec'then
local Q,F=a.Plant.begin(x,W)if Q then O.job=nil;a.screen='plant'else a.err=F or b('˜ .')end
return
end
local Q,F=O.start(x,W)if Q then O.job=nil;a.screen=x.a=='floor'and'block'or'town';E.cid=g;E.mode=nil else a.err=F or b('˜ .')end
end
local c=74
local cr=(x.a=='raze'or x.a=='build'and E.plan(g)[x.i].t=='house')and aV and O.anger(g,x.i)or 0
local Y=(E.plan(g)[x.i]or{}).t
if Y=='ruin'or Y=='wood'or Y=='field'then cr=0 end
for K,j in ipairs(O.offers(x))do
a.card(8,c,464,130)a.bold(18,c+7,L(j.name),440,20)a.text(18,c+35,b('ˆ ')..j.men..b('·R+SI')..j.weeks..b('·PŒE')..a.dollars(j.price),440,19)a.text(18,c+61,b('‹Ú Q”f')..j.late..'%'..(j.early>0 and j.weeks>1 and b('· OCHTf')..j.early..'%'or''),440,17)
a.text(18,c+85,j.scam>0 and b('‹Ú*HD')or b('…K~Z'),270,17)a.text(18,c+106,j.scam>0 and b(' : ')..j.scam..'%'or b(' '),270,17)a.btn(266,c+82,198,42,b('–ê ')..a.dollars(j.first),function()
a.confirm(eH(x)..'?',L(j.name)..b(':  ')..a.dollars(j.first)..b('WdF‡J]C')..a.dollars(j.price-j.first)..b('ÙDATˆR+Sˆ.')..(cr>0 and b(' ˙ -')..cr..'%.'or''),function()aY(j)end,b('¯'))
end)c=c+136
end
if x.a=='floor'then
a.wrap(b('–óÂ&C¡ —çwt OYNFŸ[Ô ]:@~RC∆»ˆÙDFDIZ˘VW—ä+NG¿Y^PL”=.'),c+6,444,23,4)
elseif not aV then
local j,a7=O.hands(g)a.bold(16,c+4,b('˜ '),448,19)if j then
a.text(16,c+30,j.name..b(':Wy~Ÿ')..a7..b('·ÈQLJ ')..a.dollars(x.mat),448,17)local d=8
for K,r in ipairs(a7>=100 and{20,60,100}or a7>=20 and{5,10,20}or{1,3,6})do
if r==1 or r<=a7 then
a.btn(d,c+54,150,50,r..b(' . ¬∑ ')..O.crewWeeks(x.mw,r)..b(' '),function()aY({crew=r})end)d=d+157
end
end
a.wrap(b('–ñJVËC¡ T y]FŸ ˘Î—çA≈ADËNÈUG–õˆhK^ÈÁŸy÷ZAÔ”.'),c+112,444,20,3)
else a.wrap(b('˝ —ç‹E”Ÿ◊¡@SE —ç^ﬁeCAy~œCOÛ'),c+30,444,21,2)end
else
a.wrap((cr>0 and b('–ìe…+VÊœf~yUC-')..cr..'%. 'or'')
..(x.a=='move'and b('˜[JBKDH»RVFK^“CCˆAÃÚ DHG–ìeRŒE…KLN.')or x.key=='social'and(function()local h,n=O.social(g,x.i);return b('˛  ,   +')..h..b('%F‡»SœC‘+AY&Ú -')..n..'%.'end)()
or b('¯VrVÈÁŸ«TCC+SG–ïA Ó……N@UŒFOYBDËN.')),c+6,444,22,5)end
a.bottom(a.go(x.a=='sec'and'plant'or x.a=='floor'and'block'or'town'))
end
end,
[51]=function(aj,b,O,E,a,u,ck,bA)
return function()local g,A=E.cid or u.S(a.hero),E.sel
if not g or not A or not bA(g)then a.screen='town';return end
local k=E.plan(g)[A]local dx=E.nameOf(g,A)local K,br,ff=a.Politics.ensureCityGov(g)a.header(dx,b('Ó∆')..a.dollars(br)..b('· ~yUC')..ff..'%')
local c=76
local function cn(dq,dK,bP)a.card(8,c,464,92,bP)a.bold(18,c+8,dq,436,21)a.wrap(dK,c+37,436,22,2)c=c+100
end
local function dP(bP)return function()local Q,F=bP();if not Q then a.err=F or b('˜ .')end end end
local Q,bW=O.can(g,A,'raze')
if not Q then a.wrap(bW or b('˜ —ç⁄D^ﬁeRŒES«…ÁN.'),84,444,25);a.bottom(a.go('town'));return end
local h=O.anger(g,A)local dC=k.t=='ruin'or k.t=='wood'or k.t=='field'local ev=O.plan(g,A,'raze',nil,'city')
local az=k.t=='obj'and tostring(k.k)or k.t=='own'and k.o.s or k.t
local b9=k.t=='obj'and O.gone[g]and O.gone[g][ck(k)]local dG=k.t=='obj'and aj.private(k.k)if E.MKEY[az]and not dG then
local en=O.plan(g,A,'move',az,'city')cn(b('¿LU√A¬∑ ÍXE')..a.dollars(O.usual(g,en)),b('KDH÷VC∆y~^È√FK^W√A—ç;Rw…yM='),function()O.tender(en)end)
end
if k.t=='obj'and not dG then
local i=E.grade(g,k.k,k.u)if k.open and i<9 then cn(b('˙tuH«¬∑ ')..a.dollars(E.fixCost(g,k.k,i)),b('‡&C')..i..b('/10,    4;  +2%'),dP(function()return E.repair(g,k.k,k.u)end))end
if b9 then cn(b('˙ '),b('‡&C')..i..b('/10,  +2%;     '),dP(function()return O.close(g,A)end))elseif k.open then cn(b('Ï‰I¬∑ ~yUC-')..O.anger(g,A,true)..'%',b('ÃQŸA—çu^MÕˆNFŸÂ&Cz¡P⁄Íq~BBBOJM='),dP(function()return O.close(g,A)end))end
end
local gf=dC and b('&w…„')or b('~yUC-')..h..'%'local cg=dG and b('; oÕN JVQ=FÈÁN iNM')or k.t=='obj'and h>=5 and b('; iUPﬁeCN')or k.t=='house'and b(';P ˘UP~» YDœCZ˘i')or''
cn(b('˜√A¬∑ ÍXE')..a.dollars(O.usual(g,ev)),gf..cg,function()O.tender(ev)end)a.wrap(b('–†œhKÍ:W[JBKDH÷iUFK^W]MG˙y~=⁄DÍÈÁŸsDH÷t⁄~].'),c+6,444,23,3)
a.bottom(a.go('town'))end
end,
[52]=function(eT,at,a,u,d3,c8,G,J,ax,R)
return function(g)local p=u.Cities()[g]if not p or p.ghost then return{}end
local n,aB=c8(14),{}local cC={}local eD=false
for K,l in ipairs(p.cells)do for y=1,6 do local r=u.near(l,y);if r and u.W(r)~=nil then eD=true end end end
for K,o in ipairs(eT)do
if a.year>=o[4]and a.year<=o[5]+22 and(o[2]~='boat'or eD)then cC[#cC+1]=o end
end
local r=3+J(3,p.class)local ct={}for e=1,r do
local o=cC[ax(g*71+e,n+91,#cC)]if o and not ct[o[1]]then
ct[o[1]]=true
local be=a.year<=o[5]and ax(g*73+e,n+92,3)==1 and(o[2]~='car'or p.class>=2)
local bO=be and 10 or 1+ax(g*79+e,n+93,8)local eA=be and 10 or J(9,bO+ax(g*83+e,n+94,3)-1)local cm=a.year>o[5]and 0.8 or 1
local aR=G(4,R(o[6]*(be and 1 or(0.16+0.065*eA))*cm*(88+ax(g*89+e,n+95,27))/100))local az=g..':'..n..':'..o[1]
if not at.sold[az]then aB[#aB+1]={s=o,new=be,cond=bO,said=eA,price=aR,key=az,who=d3[ax(g+e*7,n+96,#d3)]}end
end
end
return aB
end
end,
[53]=function(H,b,at,L,bK,a,D,G,Z)
return function(k)
local f=a.person
if f.cash<k.price then return false,b('¯  ')..a.dollars(k.price-f.cash)..'.'end
return H.tx(function()f.cash=f.cash-k.price
at.sold[k.key]=Z()local cW=1
for K,S in ipairs(bK.vehicles)do cW=G(cW,S.id+1)end
bK.vehicles[#bK.vehicles+1]={id=cW,kind=k.s[2],hex=a.hero,cond=k.cond,fuel=k.s[2]=='car'and D(k.s[10]/(k.new and 1 or 3))or 0,m=k.s[1]}bK.activeVid=cW;bK.syncHere()a.log(b('¿'),L(k.s[3])..', '..a.dollars(k.price)..'.')
if k.said>k.cond then a.err=b('˝^BƒZ‘:W‡&C…')..k.said..b(',  ')..k.cond..'/10.'end
return true
end)end
end,
[54]=function(a,u,D)
return function(d,c,o)
local ao,bD=u.Art,a.oy
c=c+bD;a.oy=0
local ap,e=o[1],o[2]local function bH(au,q)ao.stroke({au-q,c,au-D(q*0.7),c-D(q*0.7),au,c-q,au+D(q*0.7),c-D(q*0.7),au+q,c,au+D(q*0.7),c+D(q*0.7),au,c+q,au-D(q*0.7),c+D(q*0.7),au-q,c});ao.ink(au-1,c-1,3,3)end
if ap==1 or ap==9 then
bH(d+12,10);bH(d+46,10)ao.stroke({d+12,c,d+22,c-16,d+40,c-16,d+28,c,d+12,c,d+22,c-16,d+20,c-20,d+26,c-20,d+22,c-16,d+28,c,d+40,c-16,d+46,c,d+39,c-22,d+45,c-24})if ap==9 then ao.ink(d+24,c-12,14,9);ao.ink(d+18,c-22,18,4)end
elseif e=='cart'then
bH(d+14,9);bH(d+46,9)ao.stroke({d+4,c-10,d+58,c-10,d+62,c-22,d+2,c-22,d+4,c-10,d+4,c-16,d+60,c-16})if ap==4 then ao.stroke({d+4,c-22,d+6,c-38,d+20,c-43,d+44,c-43,d+58,c-38,d+60,c-22,d+44,c-22,d+44,c-43,d+20,c-43,d+20,c-22})elseif ap==3 then ao.stroke({d+4,c-22,d+8,c-36,d+30,c-38,d+34,c-30,d+14,c-22})end
ao.stroke({d+60,c-14,d+74,c-12})elseif e=='boat'then
ao.stroke({d+2,c-8,d+70,c-8,d+60,c+4,d+12,c+4,d+2,c-8,d+12,c-4,d+66,c-4})if ap==16 then ao.stroke({d+34,c-8,d+34,c-44,d+60,c-12,d+34,c-12,d+34,c-40,d+14,c-12,d+34,c-12})elseif ap==17 then ao.stroke({d+24,c-8,d+28,c-20,d+46,c-20,d+50,c-8,d+37,c-8,d+37,c-20})end
ao.stroke({d-2,c+8,d+8,c+6,d+18,c+8,d+28,c+6,d+38,c+8,d+48,c+6,d+58,c+8,d+70,c+6})elseif ap==8 or ap==14 then
bH(d+14,8);bH(d+58,8)ao.stroke({d+2,c-5,d+2,c-30,d+42,c-30,d+42,c-5,d+2,c-5,d+2,c-22,d+42,c-22,d+42,c-14,d+2,c-14})ao.stroke({d+44,c-5,d+44,c-28,d+58,c-28,d+63,c-16,d+72,c-14,d+72,c-5,d+44,c-5});ao.stroke({d+48,c-17,d+48,c-24,d+56,c-24,d+59,c-17,d+48,c-17})
else
local bz=ap==13 or ap==10 or ap==12
bH(d+15,8);bH(d+56,8)ao.stroke({d+2,c-4,d+2,c-15,d+14,c-18,d+20,c-(bz and 29 or 33),d+(bz and 42 or 46),c-(bz and 29 or 33),d+(bz and 52 or 48),c-18,d+70,c-14,d+72,c-4,d+2,c-4,d+2,c-10,d+72,c-10})ao.stroke({d+19,c-18,d+23,c-27,d+32,c-27,d+32,c-18,d+19,c-18});ao.stroke({d+35,c-18,d+35,c-27,d+42,c-27,d+46,c-18,d+35,c-18})
end
a.oy=bD
end
end,
[55]=function(H,b,at,L,a,u,fr,D,Z)
return function()local g,f=u.S(a.hero),a.person
local p=g and u.Cities()[g]if not p or p.ghost then a.screen='map';return end
a.header(b('–†]“OK'),b('˛¡ ')..a.dollars(f.cash)..b('· y—äUÈUˆ= OP@C+S'))
local M=at.vehicles(g)if#M==0 then a.wrap(b('˜dRw&ŒE…„Â¡GÏMCL’*≈R+S.'),84,444,26)end
local h,n=a.pager(632,#M,4)for e=h,n do
local k=M[e]
local o,c=k.s,70+(e-h)*138
local cJ=k.new or at.sharp(f)or at.seen[k.key]a.card(8,c,464,132)fr(20,c+56,o)a.bold(108,c+8,L(o[3]),240,20)a.bold(352,c+8,a.dollars(k.price),112,20,true)a.text(108,c+34,k.new and b(', 10/10')or cJ and(b('„ÔUf')..k.cond..'/10')or(b('EV oB')..k.said..'/10'),250,17)
a.text(108,c+56,L(o[13])..(k.new and''or' ¬∑ '..L(k.who)),356,16)a.text(18,c+80,b(' +')..o[11]..b(' ')..(o[10]>0 and b(' ¬∑  ')..o[10]or''),216,16)a.text(18,c+102,b('d*Úf')..D(5/o[8]+0.5)..b('ﬂ*E‘'),216,16)
if not cJ then
a.btn(236,c+80,112,46,b('˙ $3'),function()if f.cash<3 then a.err=b('¯ $3.');return end
H.tx(function()f.cash=f.cash-3;at.seen[k.key]=Z()end)a.err=k.cond<k.said and b('–ú&rTJﬁXV:ÎSC')..k.cond..'/10.'or b('–ú&ﬂ”foRC¡.')
end)end
a.btn(352,c+80,112,46,b('˛'),function()a.confirm(b('˛: ')..L(o[3])..'?',b('–¶ ')..a.dollars(k.price)..b('F‡&C')..(cJ and k.cond or k.said)..'/10'..(cJ and''or b('WEV ['))..b('. –£  ')..a.dollars(f.cash)..'.',function()
local Q,F=at.buyVehicle(k);if Q then a.open('transit',2)else a.err=F end
end,b('˛'))end)end
a.bottom(a.go('transit'))end
end,
[56]=function(cZ,al,at,u,c8,G,J,ax,R)
return function(g)local p=u.Cities()[g]local cB=p and not p.ghost and al.homePrice(p)if not cB then return{}end
local n,aB,ct=c8(28),{},{}for e=1,3+J(3,p.class)do
local cb=ax(g*61+e,n+71,#cZ)local eL=ax(g*71+e,n+74,#cZ[cb][8])local s=cZ[cb]if p.class>=s[6]and not ct[cb]then
ct[cb]=true
local bO=1+ax(g*67+e,n+72,9)local az='h'..g..':'..n..':'..cb
if not at.sold[az]then
local dE=0
for K,m in ipairs(s[8][eL])do dE=dE+m end
aB[#aB+1]={tp=cb,h=s,shape=s[8][eL],rooms=dE,cond=bO,key=az,price=G(20,R(cB*s[2]*(0.34+0.07*bO)*(90+ax(g+e,n+73,21))/100))}end
end
end
table.sort(aB,function(d,c)return d.price<c.price end)
return aB
end
end,
[57]=function(H,aj,al,b,at,L,a,u,G,Z,R)
return function(g,k)local f,p=a.person,u.Cities()[g]if f.cash<k.price then return false,b('¯  ')..a.dollars(k.price-f.cash)..'.'end
return H.tx(function()f.cash=f.cash-k.price
local ey=R((aj.monthlyRoomRent(p)or 40)*k.h[2])
local ag={}for e in pairs(k.h[5])do ag[e]=1 end
local be={cond=k.cond,upkeep=G(4,R(ey*0.18)),tenant=false,rentRate=ey,tp=k.tp,f=k.h[2],up=ag}a.Home.rooms(be,k.shape)for A,s in pairs(a.Owner.notice(g))do if s~=true and s.key==k.key then be.at=A end end
a.estate=al.addProp(g,be)if be.at then a.Town.own[g]=a.Town.own[g]or{};a.Town.own[g][be.at]={k='home'};a.Town.touch()end
at.sold[k.key]=Z()a.log(b('˝'),L(k.h[1])..', '..u.title(p)..b('fÀUEB')..a.dollars(k.price)..'.')
return true
end)end
end,
[58]=function(b,at,L,a,u,dn)
return function()local g,f=u.S(a.hero),a.person
local p=g and u.Cities()[g]if not p or p.ghost then a.screen='map';return end
a.header(b('–ñZ¡Î„Â'),u.title(p)..b(' ¬∑ ¡ ')..a.dollars(f.cash)..b('·RVCTh=˘'))
local M=at.homes(g)if#M==0 then a.wrap(b('˜dRŒE…„ÂˆGÏMCL’È=˘.'),84,444,26)end
local h,n=a.pager(632,#M,4)for e=h,n do
local k=M[e]local c=70+(e-h)*138
a.card(8,c,464,132)
dn(14,c+84,k.shape,k.h[4])a.bold(104,c+8,L(k.h[1]),250,20)a.bold(356,c+8,a.dollars(k.price),108,20,true)a.text(104,c+34,b(' ')..k.rooms..(#k.shape>1 and b(', —ç ')..#k.shape or'')..b('·W‡G')..k.cond..'/10'..(k.h[4]and b(' ¬∑ ')or''),356,17)
a.text(104,c+56,L(k.h[7]),356,16)local d={}for K,aq in ipairs(a.Home and a.Home.UP or{})do if k.h[5][aq[1]]then d[#d+1]=a.lower(a.Home.upName(aq,g))end end
for K,aq in ipairs(a.Home and a.Home.ROOMS or{})do if k.h[5][aq[1]]then d[#d+1]=a.lower(L(aq[2]))end end
a.text(18,c+94,#d>0 and b('C√f')..table.concat(d,', ')or k.cond<4 and b('”UÕÊhtu')or'',326,16)
a.btn(352,c+80,112,46,b('˛'),function()a.confirm(b('˛: ')..L(k.h[1])..'?',b('–¶ ')..a.dollars(k.price)..b('F‡&C')..k.cond..b('/10. –£  ')..a.dollars(f.cash)..'.',function()
local Q,F=at.buyHome(g,k);if Q then a.screen='estate'else a.err=F end
end,b('˛'))end)end
a.bottom(a.go('housing'))end
end,
[59]=function(H,al,b,at,fa,a,u,dn,G,R)
return function()local s,g=a.Home.target()if not s then a.screen=u.S(a.hero)and'housing'or'map';return end
local f,p=a.person,u.Cities()[g]
local ag=s.up or{}local ek=s==al.ownedHome[g]and f.housing=='own'a.header(at.homeName(s),u.title(p)..b('·W‡&C')..s.cond..'/10 ¬∑ '..fa(s.cond))a.card(8,72,464,96)dn(14,160,a.Home.shape(s),at.hasYard(s))
a.text(116,82,b('˜~L&C$')..G(1,R(s.upkeep/4))..b('PR+Sˆ'),348,18)a.text(116,108,b('¿H«ÁŸB')..a.dollars(al.homeValue(g,s)),348,18)a.bold(116,134,s.tenant and(s.cond>=3 and b('˝ $')..al.rentIncome(s,p)..b('PR+Sˆ')or b('–ñZ˘VRN:RU tu'))or ek and b('–ó  ¡')or b('¿'),348,19)
a.bold(16,182,b('˛ pKN='),448,19)local function dv(c,bC,dq,dK,bP)a.card(8,c,464,58,bP)if bC then a.box(11,c+3,458,52);a.box(12,c+4,456,50)end
a.bold(20,c+6,(bC and'‚óè 'or'')..dq,440,19)a.text(20,c+32,dK,440,16)end
dv(210,ek,b('–ñ  '),b(' : +75 ,  -8  '),function()if a.Home.ownRooms(s)==0 then a.err=b('ıC^QWÂœFi^ IŒG˙y~MCYÕ ~”.');return end
H.tx(function()al.moveInto(g,s)end)end)dv(274,s.tenant and s.mode==nil,b('˜ˆ '),'$'..al.rentIncome(s,p,'family')..b('PR+SˆF]WKœ'),function()if s.cond<3 then a.err=b('˜[JBtufYÕ 3/10.');return end
H.tx(function()s.tenant,s.mode=true,nil;al.syncHousing()end)if f.housing=='none'then a.err=b('˜Â]G–¢LIiWi^RU⁄Xf˚–ìC¸.')end
end)local c9=a.Home.roomIncome(s,p)dv(338,s.tenant and s.mode~=nil,b('˜Âˆ*E^Qi'),c9>0 and('$'..c9..b('PR+SˆF^QrWÂf')..a.Home.count(s,'rent')+a.Home.count(s,'dorm')+a.Home.count(s,'shop')+a.Home.count(s,'plant'))or b('[JBY+MCK —çw^Q'),function()
if s.cond<3 then a.err=b('˜[JBtufYÕ 3/10.');return end
local function bC()H.tx(function()s.tenant,s.mode=true,'rooms';al.syncHousing()end)end
if c9>0 then bC()else
local r,aR,aY=a.Home.allLet(s,'rent')
a.confirm(b('¿L+S«C^QrWÂ?'),b('˛: ')..r..b(', ˘ ')..a.dollars(aR)..b('G¿E~]hÈÁŸU»I ˚˛^Q¸.'),function()if aY()then bC()end end,b('¿L+SQ'))
end
end)a.btn(8,408,228,56,b('–† $')..al.repairCost(g,s)..' (+1)',function()local l=al.repairCost(g,s)if s.cond>=10 then a.err=b('ı¡P Y€^W‡&.');return end
if f.cash<l then a.err=b('¯CQN@UŒ.');return end
H.tx(function()f.cash=f.cash-l;s.cond=s.cond+1;s.wear=0 end)end)a.btn(244,408,228,56,b('˛')..': '..a.Home.total(s),a.go('home_up'))if not ag.furn then a.btn(8,470,464,52,b('–ú  ˘ ¬∑ $22 ( +20%)'),function()a.Home.buildKey('furn')end)
else a.text(16,484,b('–ú  ˘ :  +20%.'),448,18)end
a.btn(8,530,464,52,b('¿H«B')..a.dollars(al.homeValue(g,s)),function()local S=al.homeValue(g,s)a.confirm(b('¿?'),at.homeName(s)..b('G›rMC')..a.dollars(S)..b('GıL”ISÀRS.'),function()
H.tx(function()f.cash=f.cash+S;al.removeProp(g,s);a.estate=nil;a.log(b('˝'),at.homeName(s)..', '..u.title(p)..b(':*HÂŸB')..a.dollars(S)..'.')end)a.open('housing',2)end,b('¿'))end)a.wrap(b('–óBTCZ¡WÔ*L◊ELÚ $4RJ‹BÈ=˘G¿QBOD¡WW‡&tFYUtF~hAN^.'),594,444,22,4)
a.bottom(function()a.open('housing',2)end)end
end,
[60]=function(aa,z,bF,_)
return function(d,t,p,i,o,dw)z({d+9,i-27,d+7,i-31,d+10,i-34,d+8,i-38})_(d+6,i-25,9,4);aa(d+2,i-20,17,20);_(d+6,i-12,9,7);z({d+4,i-16,d+17,i-16})if dw and t>50 then aa(d+21,i-33,13,33);z({d+21,i-22,d+34,i-22});_(d+23,i-19,2,6);d,t=d+14,t-14 end
local m=d+24
if t>44 then z({m,i,m,i-13,m-2,i-13,d+t-3,i-13,d+t-3,i-14,m-2,i-14,m-2,i-13});z({d+t-6,i-13,d+t-6,i});bF(m+7,i-17,2);aa(m+13,i-19,4,5)end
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
local f,aN,m={},false,d+4
while m<d+n-2 do
local s=7+(m*7+e*5+o)%4
if(m+e)%11~=0 then for U=0,1 do local h,w=c,c-s;if aN then h,w=w,h end;aN=not aN;f[#f+1]=m+U;f[#f+1]=h;f[#f+1]=m+U;f[#f+1]=w end end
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
[66]=function(aD,D,aa,aK,J,z,bF,_)
return function(d,t,p,i,o)local n=J(t-4,66)local h=d+2
aD(h+D(n*0.22),i-5,5);aD(h+D(n*0.78),i-5,5)z({h+n*0.34,i-17,h+n*0.4,i-25,h+n*0.68,i-25,h+n*0.76,i-17});z({h+n*0.54,i-25,h+n*0.54,i-8})
_(h+n-3,i-14,3,3);z({h+n*0.46,i-13,h+n*0.5,i-13})z({h,i-7,h,i-15,h+4,i-17,h+n*0.3,i-18,h+n*0.38,i-27,h+n*0.7,i-27,h+n*0.8,i-18,h+n,i-16,h+n,i-7,h,i-7})aK({h,i-7,h,i-16,h+n*0.3,i-18,h+n*0.38,i-27,h+n*0.7,i-27,h+n*0.8,i-18,h+n,i-16,h+n,i-7})
bF(d+8,p+11,6);bF(d+8,p+11,3)local c=p+16
for e=0,2 do aa(d+t-9-e*8,c-8,6,8)end
z({d+t-28,c,d+t-2,c,d+t-2,c+1,d+t-28,c+1})end
end,
[67]=function(a,D,aa,aK,J,z,bF,b8,_)
return function(d,t,c,s,cP,bO)local a0=34
local h,n=d-9,d+t+9
local bx=J(D(t/2)-4,34)if bO>=3 and a.Home.lit then local f={};for m=0,3 do local au,bc,q=d+t-18+m*8,c-a0-14-m*5,2+m;for e=0,5 do f[#f+1]=au-q*math.cos(e*1.05);f[#f+1]=bc-q*math.sin(e*1.05)end end;z(f)end
aa(d+t-27,c-a0-10,12,4);b8(d+t-21,c-a0-6,5,22,2);aa(d+t-25,c-a0-6,8,24)bF(d+D(t/2),c-15,6);z({d+D(t/2)-6,c-15,d+D(t/2)+6,c-15,d+D(t/2),c-15,d+D(t/2),c-21,d+D(t/2),c-9});aK({d+D(t/2)-7,c-22,d+D(t/2)+7,c-22,d+D(t/2)+7,c-8,d+D(t/2)-7,c-8})
for e=0,4 do
local bf=c-3-e*7
local bl,ez=h+bx*(c-bf)/a0,n-bx*(c-bf)/a0
local f,m={bl,bf},bl+(e%2)*5
while m<ez-4 do f[#f+1]=m;f[#f+1]=bf;f[#f+1]=m;f[#f+1]=bf-4;f[#f+1]=m;f[#f+1]=bf;m=m+9 end
f[#f+1]=ez;f[#f+1]=bf
z(f)end
_(h-2,c-2,n-h+5,3)z({h,c,h+bx,c-a0,n-bx,c-a0,n,c});z({h+bx,c-a0-1,n-bx,c-a0-1})
aK({h,c,h+bx,c-a0,n-bx,c-a0,n,c})end
end,
[68]=function(P,eV,aS,ac,a,D,fL,ds,aK,J,z,ga,b8,_,as)
return function(s,g,ec,bv)local q,bX,T,af,aC,dT=ds(s)local ag=s.up or{}local dw=a.modernTown(g)and a.year>=1950
ac.begin(0,84,479,424,1,0,0,P)ac.at(0,0)local cP=D((s.rentRate or 7)*13+(s.tp or 0)*7)
if ec then ec(q,T,af,aC)end
for j=#q,1,-1 do
local am=P-(j-1)*af
local X=am-af
for l,e in ipairs(q[j])do
local d=aC+(l-1)*T
local o=cP+j*5+l*3
if ag.power then if e~='nursery'and e~='shop'and e~='books'then fL(d+D(T/2)+(e=='living'and 24 or e=='office'and 22 or 0),X+4,3)end end
if s.cond<5 then local m=d+8+o*7%(T-24);z({m,X+4,m+5,X+12,m+1,X+18,m+7,X+27,m+4,X+34});z({m+5,X+12,m+11,X+15})end
eV[e](d+5,T-9,X+4,am-5,o,dw)if ag.stove and e~='kitchen'and e~='plant'and a.modernTown(g)and T>70 then b8(d+T-17,am-14,11,8,2);z({d+T-17,am-14,d+T-6,am-14,d+T-6,am-6,d+T-17,am-6,d+T-17,am-14})end
local f={}for m=0,D((T-8)/7)do local h=d+4+m*7;for K,S in ipairs({h,am-4,h+3,am-1,h+3,am-4})do f[#f+1]=S end end
z(f)if bv then bv(d,X,T,af,j,l)end
_(d-(l==1 and 2 or 1),X,l==1 and 5 or 3,af)if l==#q[j]then _(d+T-2,X,5,af)end
_(d-2,am-1,T+5,3)
if j==#q or l>#q[j+1]then _(d-2,X-1,T+5,4)end
aK({d,X,d+T,X,d+T,am,d,am})end
local bm=q[j+1]and#q[j+1]or 0
if j<#q and#q[j]>bm then
local h,n=aC+bm*T+4,aC+#q[j]*T
local f={}for m=0,D((n-h)/8)do local S=h+m*8;for K,t in ipairs({S,X-2,S,X-13,J(n,S+8),X-13,S,X-13,S,X-11,J(n,S+8),X-11,S,X-11,S,X-2})do f[#f+1]=t end end
z(f)end
end
local gj=P-#q*af
if dT then
aS.lit=true
ga(aC,#q[#q]*T,gj,0,cP,s.cond)if ag.garden then for e=0,11 do local d=70+e*31;z({d,P+14,d,P+9,d-4,P+6,d,P+9,d+4,P+6,d,P+9,d,P+5})end;z({60,P+15,420,P+15})end
if ag.garden then as(60,0,46);as(24,0,58)else as(30,0,60);as(54,0,40,true)end
as(452,0,64,true);as(430,0,44,true)if ag.power then z({400,P,400,P-150,402,P-150,402,P,402,P-142,390,P-142,413,P-142});z({413,P-142,440,P-132,479,P-136})end
z({30,128,36,120,46,121,52,114,64,116,70,122,80,122,84,128,30,128});z({396,108,401,104,406,108,411,104,416,108});z({424,118,428,115,432,118,436,115,440,118})else
local c=P-af
for ed=0,4 do
local i=P-ed*af
for e=0,9 do
local d=8+e*47
if i-af>60 then
if(e*3+ed+cP)%4==0 then b8(d+12,i-af+14,24,af-34,3)end
z({d+24,i-20,d+24,i-af+14,d+24,i-af+26,d+12,i-af+26,d+36,i-af+26});z({d+12,i-af+14,d+36,i-af+14,d+36,i-20,d+12,i-20,d+12,i-af+14});z({d+9,i-19,d+39,i-19})end
end
z({2,i,477,i});z({2,i-3,477,i-3})
end
z({2,P,2,84});z({477,P,477,84})end
z({0,P+1,479,P+1});z({0,P+2,479,P+2})ac.hatch(0,P+4,479,P+4,470,P+18,-9,P+18,9)return ac.tidy(16)end
end,
[69]=function(a,D,G,J)
return function(d,c,ae,dT)local bD=a.oy
c=c+bD;a.oy=0
local bX=0
for K,r in ipairs(ae)do bX=G(bX,r)end
local T,bL=J(20,D(80/bX)),J(18,D(46/#ae))if not dT then
a.box(d+8,c-62,68,62);for q=0,3 do for l=0,3 do if not(q==1 and l<#ae+bX-1)then a.box(d+15+l*15,c-56+q*15,8,9)else a.ink(d+15+l*15,c-56+q*15,8,9)end end end
a.oy=bD;return
end
local aC=d+42-D(bX*T/2)
for j,r in ipairs(ae)do
a.box(aC,c-j*bL,r*T,bL+1)for l=1,r do if j==1 and l==1 then a.ink(aC+D(T/2)-3,c-bL+5,6,bL-5)else a.ink(aC+(l-1)*T+D(T/2)-3,c-j*bL+5,6,G(4,bL-10))end end
local bm=ae[j+1]or 0
if r>bm then
local h,n,bf=aC+bm*T-3,aC+r*T+3,c-j*bL
local f,aN={},false
for e=0,bm==0 and 12 or 2 do local bl,q=h+e,n-e;if bl>q then break end;if aN then bl,q=q,bl end;aN=not aN;f[#f+1]=bl;f[#f+1]=bf-e;f[#f+1]=q;f[#f+1]=bf-e end
if a.g.polyline then a.g:polyline(f)end
end
end
a.line(d,c,d+84,c)a.oy=bD
end
end,
[70]=function(ab,cd,N,e9,a,ah)
return function(j)if j.r then return j.r end
local r,q=ah(j.level or 1,1,5),{{}}if j.fmt==9 then q={{'bread1','ware1','show'},{'wear1','shoes1','office'}}
elseif ab.retail(j)then
local bj=e9[j.prof or 1]if bj=='tech'and a.year<1925 or j.fmt==1 and bj=='furn'then bj='ware'end
q[1][1]=bj.. 1
for K,y in ipairs(cd)do if#q[1]<r and y[1]~=bj and y[7]==1 then q[1][#q[1]+1]=y[1].. 1 end end
else for e=1,r do q[1][e]=({'a','b','c','a','b'})[e].. 1 end end
j.r=q
if not ab.retail(j)then j.ext=j.ext or r-1 end
N.sync(j)return q
end
end,
[71]=function(ab,a2,N,a,u,aU,G,J,R,bp)
return function(j)local q=N.rooms(j)local p=u.Cities()[j.cid]local aG=p and p.class or 1
if j.st and j.st.y==a.year and j.st.cl==aG then return j.st end
local y,d_=ab.FORMATS[j.fmt],N.gears(j)local o={y=a.year,cl=aG,slots=0,cap=0,dem=0,val=0,n=0,kinds=0,wear=0,total=0}
local bT,c3={},{}for K,V in ipairs(q)do for K,w in ipairs(V)do
local e,i=bp(w)o.total=o.total+1
if N.works(e)then
local m,b2=d_[i]or d_[1],a2[e]o.n=o.n+1
bT[e]=(bT[e]or 0)+1
if bT[e]==1 then o.kinds=o.kinds+1 end
local a4=y[5]*y[6]*m[2]o.slots=o.slots+G(1,aU(y[5]*m[1]))
o.cap=o.cap+a4
local bG=a4*m[4]*G(0.35,1-0.09*(o.n-1))*(bT[e]>1 and(b2 and 0.6 or 0.9)or 1)if b2 then bG=bG*b2[6]*(aG<b2[7]and 0.5 or 1)end
o.dem=o.dem+bG
o.val=o.val+a4*(m[3]+(b2 and b2[5]or 0))o.wear=o.wear+m[5]else c3[e]=(c3[e]or 0)+1 end
end end
local function h(e,F)return J(c3[e]or 0,F)end
o.val=R(o.val/G(1,o.cap))+(ab.retail(j)and 0 or(o.kinds-1))+h('lab',2)o.dem=o.dem*(1+0.08*h('show',2)+0.05*h('dock',1))o.work=1+0.06*h('canteen',1)o.calm=1-0.33*h('canteen',1)o.wear=o.wear/G(1,o.n)*(h('fix',1)>0 and 0.5 or 1)
o.raw=1-0.05*h('store',2)o.del=h('dock',1)>0 and 0.5 or 1
o.power=h('power',1)>0
o.order=2*h('office',2)o.teams=ab.retail(j)and aU(o.n/3)or o.n
o.keep=G(0,o.total-1)*G(1,R(y[11]*0.25))j.st=o
return o
end
end,
[72]=function(ao,a2,b,N,a,dJ,bp)
return function(j,h,l,e)local V=N.rooms(j)[h]if not V or not V[l]or not(N.works(e)or ao[e])then return false end
local eM=bp(V[l])if eM==e then return false end
if a2[e]and a2[e][8]and a.year<a2[e][8]then a.err=b('–¢‹Eˇ¡RC„ÂˆG¿~ÁMCE')..a2[e][8]..b(' .');return false end
if N.works(eM)and not N.works(e)and N.stats(j).n<=1 then a.err=b('–≠wK+C√FCSEsOQ N.');return false end
return dJ(j,N.roomCost(j,e),function()V[l]=N.works(e)and e.. 1 or e end)
end
end,
[73]=function(H,ab,b,N,L,a,c_,aU,bE)
return function(x,W)local j=c_.firm(x.fid)if not j or not j.b and not N.canAdd(j,x.fl)then return false end
local aH=W.crew and x.mat or W.first
if bE(j)<aH then return false,b('¯ ')..a.dollars(aH)..'.'end
if W.crew and W.crew>(j.workers or 0)-c_.away(j)then return false,b('˜y~œ ORN.')end
return H.tx(function()ab.payFrom(j,aH)
local k={k='shop',f=j.id,fl=x.fl,mw=x.mw}if W.crew then k.cw={f=j.id,n=W.crew};k.w=c_.crewWeeks(x.mw,W.crew)else local cq=W.price-W.first;k.w=W.weeks;k.ct={n=L(W.name),p=W.pace or W.n,r=cq,q=aU(cq/W.weeks),d=W.late,s=W.scam,e=W.early,t=W.weeks}end
j.b=k
a.log(b('˜'),j.name..b(':RQBzDHTF+Sf')..k.w..'.')return true
end)end
end,
[74]=function(ab,cd,eW,N,e7,f6,bp)
return function(j)local q=N.rooms(j)if N.total(j)>=N.limit(j)then return false end
local bk={}for K,V in ipairs(q)do for K,w in ipairs(V)do bk[bp(w)]=true end end
local e=not bk.a and'a'or not bk.b and'b'or not bk.c and'c'or'a'
if ab.retail(j)then e='bread';for K,y in ipairs(cd)do if not bk[y[1]]and y[7]==1 then e=y[1];break end end end
for h=1,eW do if h==#q+1 or q[h]and#q[h]<(h==1 and e7 or#q[h-1])then f6(j,h,e.. 1);return true end end
end
end,
[75]=function(D,aa,aK,G,J,z,bF,R,_)
return function(j,d,t,c,f4)if f4 then
local r=G(1,R(t/45))
local o=t/r
local s=d+t-20
_(s,c-60,11,60);_(s-2,c-62,15,3)if j.cond>0 and not j.conserved then for e=0,2 do bF(s+10+e*9,c-66-e*5,4+e)end end
aK({s-2,c-62,s+13,c-62,s+13,c,s-2,c})for e=0,r-1 do
local h=d+e*o
z({h,c,h,c-22,h+o,c,h,c});for m=1,3 do z({h+3,c-3-m*4,h+o*(1-(3+m*4)/22)-3,c-3-m*4})end
z({h+1,c-22,h+1,c});aK({h,c,h,c-22,h+o,c})end
_(d-4,c-2,t+8,4)else
local n=J(t+6,150)local h=d+D((t-n)/2)aa(h,c-30,n,20);aa(h+2,c-28,n-4,16);z({h+10,c-10,h+10,c-4});z({h+n-10,c-10,h+n-10,c-4})_(d-5,c-4,t+10,5);z({d-2,c-7,d+t+2,c-7})
end
end
end,
[76]=function(P,ab,a2,ac,eZ,d0,bJ,e4,O,aD,D,aa,ds,aK,z,bS,dH,_,bp,gh)
return function(j)local q,bX,T,af,aC=ds(j)local dI=ab.retail(j)ac.begin(0,84,479,424,1,0,0,P)ac.at(0,0)for h=#q,1,-1 do
local am=P-(h-1)*af
local X=am-af
for l,w in ipairs(q[h])do
local d,e,r=aC+(l-1)*T,bp(w)local o=j.id*3+h*5+l*3
local v,t,p,i=d+5,T-9,X+4,am-5
if j.cond<5 then local m=d+8+o*7%(T-24);z({m,X+4,m+5,X+12,m+1,X+18,m+7,X+27})end
if d0[e]then
local ef=eZ[j.prof or 1][d0[e]]if r==1 then bJ[1][j.prof or 1](v,t,p,i)elseif r==4 then bJ[4](v,t,p,i,j.prof,ef)else bJ[r](v,t,p,i,j.prof)end
if af>60 then dH(v+t-(r==4 and 30 or 44),r==4 and 14 or 44,p+18,ef,r==4 and 0 or 3,0)end
elseif a2[e]then
O[r](v,t,p,i,a2[e][3])if r<3 then if af>58 then dH(v,t,p+14,a2[e][3],9,o);end;dH(v,t,p+(af>58 and 29 or 14),a2[e][3],9,o+2)end
else e4[e](v,t,p,i,o)end
if not dI then z({d+4,am-4,d+T-4,am-4})else local f={};for m=0,D((T-8)/8)do local S=d+4+m*8;for K,dU in ipairs({S,am-4,S,am-1,S,am-4})do f[#f+1]=dU end end;z(f)end
_(d-(l==1 and 2 or 1),X,l==1 and 5 or 3,af)if l==#q[h]then _(d+T-2,X,5,af)end
_(d-2,am-1,T+5,3)if h==#q or l>#q[h+1]then _(d-2,X-1,T+5,4)end
aK({d,X,d+T,X,d+T,am,d,am})end
local bm=q[h+1]and#q[h+1]or 0
if h<#q and#q[h]>bm then local f,n=aC+bm*T+4,aC+#q[h]*T;z({f,X-9,n,X-9,n,X-2});z({f,X-5,n,X-5})end
end
gh(j,aC,#q[#q]*T,P-#q*af,not dI)if j.b then
local r=j.b.fl
local d=aC+#(q[r]or{})*T+6
local c=P-(r-1)*af
if d+46<478 then z({d,c,d,c-56});z({d+40,c,d+40,c-56});for e=1,3 do z({d-3,c-e*17,d+43,c-e*17})end;z({d,c,d+40,c-17,d,c-34,d+40,c-51});_(d+8,c-22,16,4)end
end
z({14,P,14,P-62,24,P-66,24,P-62})ac.tree(466,0,52)if aC>70 then if dI then ac.tree(44,0,46,true)else local i=P;aD(28,i-4,4);aD(58,i-4,4);aa(38,i-26,28,18);bS(39,i-25,26,16,6);z({20,i-5,20,i-14,25,i-22,37,i-22,37,i-5,20,i-5})end end
z({0,P+1,479,P+1});z({0,P+2,479,P+2})ac.hatch(0,P+4,479,P+4,470,P+18,-9,P+18,9)return ac.tidy(16)end
end,
[77]=function(ao,ab,cd,eX,b,N,e5,L,a,u,D,bE,R,gc,bp)
return function()local j=gc()if not j then a.screen='business';return end
local V=N.rooms(j)[N.f]local w=V and V[N.c]if not w then a.screen='plant';return end
local Y,i=bp(w)local bv=a.go('plant')if N.mode=='gear'and N.works(Y)then
a.header(b('˙'),N.name(j,Y))local c=78
for r,m in ipairs(N.gears(j))do
local fN=a.year<m[7]a.card(8,c,464,116)a.bold(18,c+8,N.gearName(j,r),440,20)local aB=R((m[2]-1)*100)local p={}if aB~=0 then p[#p+1]=b(' ')..(aB>0 and'+'or'')..aB..'%'end
if m[1]<1 then p[#p+1]=b('ˆP◊CU')end
if m[3]>0 then p[#p+1]=b('˘ +$')..m[3]end
if m[4]>1 then p[#p+1]=b(' +')..R((m[4]-1)*100)..'%'end
if m[5]>1 and#p<3 then p[#p+1]=b(' ')end
a.wrap(#p>0 and a.upper(table.concat(p,', '))..'.'or b('˝¡EA„DG–õ^Q=Rt.'),c+34,440,18,2)if r==i then a.text(18,c+84,b('˜ '),440,18)elseif fN then a.text(18,c+84,b('¿  ')..m[7]..b(' '),440,18)
else a.btn(264,c+70,200,42,b('˛ ¬∑ ')..a.dollars(N.gearCost(j,r)),function()if N.setGear(j,N.f,N.c,r)then a.screen='plant'end end)end
c=c+124
end
a.wrap(b('˜HCyjV&C¡Î^G¿Q»  T@SFK^ ﬂST.'),c+4,444,21,2)
a.bottom(bv);return
end
a.header(b('–ßwÃIN?'),b('TBAS¡f')..a.dollars(bE(j)))local M={}if ab.retail(j)then for K,y in ipairs(cd)do M[#M+1]={y[1],y[8]and a.year<y[8]and b(' ')..y[8]..b(' ')or(u.Cities()[j.cid].class or 1)<y[7]and b('eÈJ')or y[5]>0 and b('eC∆$')..y[5]or b('LÚ T@U')}end
else for K,e in ipairs({'a','b','c'})do M[#M+1]={e,b('˘')}end end
for K,e in ipairs(ab.retail(j)and e5 or eX)do M[#M+1]={e,L(ao[e][3])}end
for U,y in ipairs(M)do
local d,c=8+(U-1)%2*234,76+D((U-1)/2)*67
a.card(d,c,230,61,function()if y[1]==Y or N.setRoom(j,N.f,N.c,y[1])then a.screen='plant'end end)
a.bold(d+10,c+7,N.name(j,y[1]),212,18)a.text(d+10,c+34,(y[1]==Y and b('')or a.dollars(N.roomCost(j,y[1])))..' ¬∑ '..y[2],212,16)end
a.bottom(bv)end
end,
[78]=function(D,G,J,z)
return function(f,ge,co,aW)
local dt,dm=1e9,-1e9
for e=2,#f,2 do dt=J(dt,f[e]);dm=G(dm,f[e])end
local av,aN,d8={},false,0
local function aB()if#av>=4 then z(av)end;av={}end
for c=D(dt)+1,D(dm),ge do
local bs,r={},#f
for e=1,r,2 do
local h,n,l,y=f[e],f[e+1],f[e+2]or f[1],f[e+3]or f[2]
if(n<=c)~=(y<=c)then bs[#bs+1]=h+(l-h)*(c-n)/(y-n)end
end
table.sort(bs)if#bs~=d8 then aB()end
d8=#bs
for e=1,#bs-1,2 do
local h,n=bs[e],bs[e+1]if co then h=h+(n-h)*(1-co)*(1+(c*7%5-2)*0.12);if aW then n=n-(n-h)*aW end end
if n-h>=1 then
if aN then h,n=n,h end;aN=not aN
if#bs>2 then z({h,c,n,c})else local F=#av;av[F+1],av[F+2],av[F+3],av[F+4]=h,c,n,c end
end
end
end
aB()end
end,
[79]=function(aD,ei,G,J,z,ae)
return function(d,i,s,k)k=k or{}local e=s/100
local function v(h)return d+h*e end
local function B(n)return i-n*e end
local y,bN=k.face or 1,k.coat or 1
local cA=k.arms or{15,46,-15,46}local function ew(dM,b5,I,Y)local eo,ep=(dM+b5)/2+(b5>=dM and 3 or-3),(74+I)/2-5
aD(v(b5),B(I),G(1,3.4*e),2);ei(v(eo),B(ep),3.8*e,v(b5),B(I),3*e,Y);ei(v(dM),B(73),4.8*e,v(eo),B(ep),4*e,Y)end
if k.hold then k.hold(v,B,e)end
ew(9*y,cA[1]*y,cA[2],bN)local I=89
if k.hat=='cap'then ae({v(-8),B(I+3),v(-7),B(I+9),v(0),B(I+11),v(7),B(I+9),v(8),B(I+4),v(8+5*y),B(I+3),v(-8+5*J(0,y)),B(I+3)},1)elseif k.hat=='bowler'then ae({v(-12),B(I+3),v(12),B(I+3),v(12),B(I+5),v(7),B(I+5),v(6),B(I+11),v(-6),B(I+11),v(-7),B(I+5),v(-12),B(I+5)},1)
elseif k.hat=='top'then ae({v(-12),B(I+3),v(12),B(I+3),v(12),B(I+5),v(7),B(I+5),v(7),B(I+18),v(-7),B(I+18),v(-7),B(I+5),v(-12),B(I+5)},1)elseif k.hat=='helm'then ae({v(-9),B(I+2),v(9),B(I+2),v(8),B(I+8),v(1),B(I+12),v(0),B(I+16),v(-1),B(I+12),v(-8),B(I+8)},3)
elseif k.hat=='scarf'then ae({v(-8),B(I-8),v(-9),B(I+4),v(0),B(I+10),v(9),B(I+4),v(8),B(I-8),v(5),B(I-2),v(5),B(I+3),v(-5),B(I+3),v(-5),B(I-2)},4)elseif k.fem then ae({v(-9),B(I-6),v(-9),B(I+5),v(-3),B(I+10),v(4),B(I+10),v(9),B(I+5),v(9),B(I-6),v(6),B(I-2),v(5),B(I+4),v(-5),B(I+4),v(-6),B(I-2)},1)
else ae({v(-8),B(I),v(-7),B(I+7),v(0),B(I+10),v(7),B(I+7),v(8),B(I),v(5),B(I+4),v(-5),B(I+4)},1)end
if k.back then aD(v(0),B(I),7.4*e,1)else
if s>=60 then z({v(2*y-3),B(I),v(2*y-1),B(I)});z({v(2*y+2),B(I),v(2*y+4),B(I)});z({v(2*y),B(I-4),v(2*y+3),B(I-4)})end
aD(v(0),B(I),7.4*e,2,8*e)end
if bN~=2 and s>=56 and not k.back then ae({v(-3),B(80),v(3),B(80),v(1),B(66),v(0),B(64)},2)end
if k.belt then ae({v(-9),B(53),v(9),B(53),v(9),B(50),v(-9),B(50)},bN==1 and 2 or 1)end
if k.fem then ae({v(-9),B(78),v(9),B(78),v(8),B(60),v(15),B(16),v(-15),B(16),v(-8),B(60)},bN)
else ae({v(-10),B(78),v(10),B(78),v(11),B(60),v(11),B(44),v(-11),B(44),v(-11),B(60)},bN)end
local fP=k.legs or(bN==1 and 4 or 1)local bq=k.step and 7 or 0
for o=-1,1,2 do local aO=o*(5+bq)ae({v(aO-3),B(3),v(aO+3+4*G(0,y)),B(3),v(aO+3+4*G(0,y)),B(0),v(aO-3-4*G(0,-y)),B(0),v(aO-3-4*G(0,-y)),B(3)},1)
ae({v(o*5-4.4),B(k.fem and 17 or 45),v(o*5+4.4),B(k.fem and 17 or 45),v(aO+3.4),B(3),v(aO-3.4),B(3)},k.fem and 2 or fP)end
ew(-9*y,cA[3]*y,cA[4],bN)end
end,
[80]=function(ac,bi,aK,z,ae)
return function(d,i,o,aM)local t,y,s,q=o,o*0.6,o*(aM and 0.9 or 0.45),o*0.42
ae({d-t*0.24,i-s*0.2-1,d-t*0.24,i,d-t*0.08,i,d-t*0.08,i-s*(aM and 0.35 or 0.7),d-t*0.24,i-s*(aM and 0.35 or 0.7)},1)
for j=0,aM and 2 or 0 do for e=0,1 do local h,n=d-t*0.5+t*(0.12+e*0.5),i-s*(aM and 0.42+j*0.2 or 0.75);if not(j==0 and e==0 and not aM)then bi(h,n,t*0.16,o*0.13)end end end
bi(d+t*0.2,i-s-q-o*0.16,o*0.1,q*0.7)local h,n,l=d-t*0.56,d+t*0.5,i-s
ae({h,l,h+y*0.35,l-q,n+y*0.1,l-q,n,l},4)
ac.hatch(n,l,n+y*0.5,l-3,n+y*0.5,i-3,n,i,3);z({n,i,n+y*0.5,i-4,n+y*0.5,l-4,n+y*0.1,l-q});aK({n,i,n+y*0.5,i-4,n+y*0.5,l-4,n+y*0.1,l-q,n,l})bi(d-t*0.5,l,t,s)end
end,
[81]=function(b,e3,a,d4,aD,bw,aK,z,eu,ae,bn)
return function(bV,gq)local d,c=240,190
e3.show('seal'..bV,60,92,420,290,function()if bV==0 then
for w=-1,1,2 do local h=d+w*40
for e=0,4 do z({h-24,c-46+e*20+w*3,h+24,c-46+e*20+w*3})end
local bQ,er=d+w*9,d+w*78
ae({er,c-72+w*4,bQ+w*4,c-72-w*4,bQ-4,c-50,bQ+5,c-30,bQ-5,c-8,bQ+6,c+14,bQ-4,c+36,bQ+3,c+66,er,c+70+w*4},w>0 and 3 or 2)
end
return
end
for m=0,5 do z({d-19,c-8+m,d-6,c+8+m,d+22,c-22+m})end
aK({d-20,c-8,d-6,c+14,d+23,c-22,d+22,c-16});aK({d-20,c-9,d-5,c+6,d-6,c+14})aD(d,c-2,33,2);aD(d,c-2,37,1)if bV==3 then aD(d,c-2,43,2)end
if bV>=2 then for w=-1,1,2 do for e=0,8 do
local h=eu*(0.42-e*0.12);local au,bc=d+w*bw(h)*60,c-2+bn(h)*60
local aq,S=-bn(h)*w,-bw(h)*-1
local a5,a6=w*(bw(h)*0.55+bn(h)*0.85),bn(h)*0.55-bw(h)*0.85
ae({au,bc,au+a5*9-a6*5,bc+a6*9+a5*5,au+a5*21,bc+a6*21,au+a5*9+a6*5,bc+a6*9-a5*5},w*(aq+S)>0 and 1 or 3,1)
a5,a6=w*(-bw(h)*0.5+bn(h)*0.8),-bn(h)*0.5-bw(h)*0.8
ae({au,bc,au+a5*7-a6*4,bc+a6*7+a5*4,au+a5*15,bc+a6*15,au+a5*7+a6*4,bc+a6*7-a5*4},1,1)end end end
for w=-1,1,2 do ae({d+w*4,c+36,d+w*26,c+30,d+w*40,c+84,d+w*27,c+78,d+w*20,c+90},w>0 and 4 or 2)end
if bV==3 then for e=0,35 do local h=e*eu/18;local q,o=e%2==0 and 92 or 100,e%2==0 and 112 or 106;if bn(h)<0.75 then z({d+bw(h)*q,c+bn(h)*q*0.9,d+bw(h)*o,c+bn(h)*o*0.9})end end end
end)a.bold(10,296-a.oy,gq or b(d4[bV+1][1],d4[bV+1][2]),460,30,true)
end
end,
[82]=function(u,aE,de,J)
return function(aW,Y)local bd=u.Cities()[aW]local M={}for g,p in ipairs(u.Cities())do
if g~=aW and not p.ghost and p.country==bd.country then
local Q=Y=='work'and(p.now or 0)>0 or Y=='study'and p.services and p.services[2]and p.services[2].open>0
or Y=='fair'and p.class>=2 or Y=='audit'or Y=='aid'if Q then M[#M+1]={g,de(aW,g)-p.class*(Y=='fair'and 14 or 3)+aE(16)}end
end
end
if#M==0 then return nil end
table.sort(M,function(h,n)return h[2]<n[2]end)return M[aE(J(3,#M))][1]
end
end,
[83]=function(bh,aT,b,L,bK,ar,a,u,D,fJ,Z)
return function(g,Y,cE,fw,dh)local aW=u.S(a.hero)local s=fJ(aW,g)ar.cur={c=g,h=aW,k=Y,s=Z(),e=Z()+cE+D(s/20),p=0,n=5+D(cE/2),d=-1,u={},f=dh,m=fw}local U=bh.current
if U and not dh then U.leaveUntil=ar.cur.e+4 end
ar.quiet=true
local Q=bK.ride(s,'ride',u.Cities()[g].cells[1])ar.quiet=nil
if not Q then ar.cur=nil;return false end
ar.cur.e=Z()+cE
if U and not dh then U.leaveUntil=ar.cur.e+4 end
a.Items.syncHousing()a.log(b('˛^ËHT'),u.title(u.Cities()[g])..', '..L(aT[Y][1])..b(', : ')..cE..'.')
return true
end
end,
[84]=function(eR,H,aj,bh,aA,b,d1,aZ,L,ar,a,fc,aE,G,Z)
return function(A)local l,h,f=ar.cur,eR[A],a.person
if not l or not ar.away()or l.u[A]then return false end
if Z()>l.e then a.err=b('˜HPSFKB^.');return false end
if f.energy<h[3]+4 then a.err=b('¯CQNÕ~HDG¿LUÛ');return false end
if h[6]=='gift'and f.cash<4 then a.err=b('¯ $4.');return false end
if not fc.spend(h[2]*60)then return false end
return H.tx(function()l.u[A]=1
f.energy=G(0,f.energy-h[3])local Q=h[5]==0 or aE(12)<=(f.stats[h[5]]or 5)+2
local aO,dN,bR=Q and h[6]or h[8],Q and h[7]or h[9],Q and h[4]or 0
local o=L(dN)local fu=bh.current and bh.current.craftId or 11
if aO=='pal'then
local r=aj.mayor({originId=l.c*31+A*7+Z()})aA.addContact(r,L(d1[aE(#d1)]),l.c,14)o=o..b(' ¯Vh[^f')..r..'.'elseif aO=='bribe'then
local r=8+aE(10);f.cash=f.cash+r;f.mood=G(0,(f.mood or 60)-8);o=o..' +$'..r..'.'if aE(100)<=25 and a.EduLaw then a.EduLaw.openCase(l.c,b('ı»ÌA„Ô'),90,14,3);o=o..b(' ı .')end
elseif aO=='gift'then f.cash=f.cash-4;l.g=1
elseif aO then
local w={}for e,S in pairs(aO)do if e=='p'then bR=S elseif e=='craft'then w.craft={fu,S}else w[e]=S end end
o=o..' '..aZ.fx(f,w,{})end
if bR~=0 then l.p=G(0,l.p+bR);if bR>0 then l.d=Z()end end
ar.msg=o..(bR~=0 and b(' ˝: ')..(bR>0 and'+'or'')..bR..'.'or'')
return true
end)end
end,
[85]=function(aX,bh,aA,b,aZ,ar,a,ah,J,Z,R)
return function()local l,U,f=ar.cur,bh.current,a.person
local i=ar.grade()ar.cur,ar.msg=nil,nil
ar.count=ar.count+1
local o=''
if l.g then
for K,e in ipairs(aA.contacts)do if e.cid==l.h then e.trust=ah((e.trust or 20)+3,0,100)end end
if a.Family and a.Family.p then a.Family.p.love=J(100,(a.Family.p.love or 50)+6)end
f.mood=ah((f.mood or 60)+4,0,100)o=b(' –ì‡o˘i yOVJp.')
end
if l.f then
for K,j in ipairs(a.Biz.firms)do if j.id==l.f then
local F=({1,1.12,1.25,1.4})[i]if F>1 then j.deal={m=F,w=8};o=o..b(' –ó:  +')..R((F-1)*100)..b('%Î‘tI+S.')end
end end
elseif U then
local a_=R(U.weeklyPay*({0,0.1,0.25,0.45})[i])if a_>0 then f.cash=f.cash+a_;o=o..b(' ¿ $')..a_..'.'end
local ag=({0,1,3,6})[i]+(l.k=='study'and i>1 and 3 or 0)if ag>0 then aX.gainCraft(f,U.craftId or 3,ag);o=o..' '..aX.craftName(U.craftId or 3)..' +'..ag..'.'end
if i==4 or i==3 and l.k=='study'then
f.hasRec=true
if(U.raises or 0)<6 then U.basePay=(U.basePay or U.weeklyPay)+(i==4 and 3 or 2);U.raises=(U.raises or 0)+1;U.weeklyPay=bh.effectivePay(f,U.basePay,U.craftId or 3);o=o..b(' –ñJVËCLI$')..U.weeklyPay..b('PR+Sˆ.')end
elseif i==1 then f.stress=J(100,(f.stress or 0)+10);ar.next=Z()+90 end
U.leaveUntil=0
end
a.log(b('˛^ËHT'),({b('ıL”pIAÙt.'),b('˜—ä’ZFTPÛ'),b('˝SES].'),b('˜—ä’ZA√ˇÛ')})[i])
aZ.push('trip_end',{c=l.c,g=i,m=o})end
end,
[86]=function(H,bh,aT,b,ar,a,u,de,aY,G,R)
return function(j)local aW,f=u.S(a.hero),a.person
if ar.cur then a.err=b('›⁄Cr’Û');return false end
if not aW or aW~=j.cid then a.err=b('˙O˘ QÎÿCSfK’CÂ.');return false end
if j.deal then a.err=b('ÏÓW*HPDAˇ¡RCƒKU.');return false end
local g=ar.place(aW,'fair')if not g then a.err=b('›D◊r€‡AN:RUﬁerÊCPhDOÛ');return false end
local aH=14+R(de(aW,g)*1.2)+4*aT.fair[3]
a.confirm(b('¿V’AVÎƒDÀ?'),u.title(u.Cities()[g])..b(', : ')..aT.fair[3]..b('G–ëZNFDUq‡&˘f')..a.dollars(aH)..b('G–ßt⁄ÂC—ä’MFtÕÊCsÓVÎ‘tI+S.'),function()
if f.cash+G(0,j.cash)<aH then a.err=b('¯ ')..a.dollars(aH)..'.';return end
bh.guardLeaveTown(u.Cities()[g].cells[1],function()H.tx(function()a.Biz.payFrom(j,aH);if aY(g,'fair',aT.fair[3],0,j.id)then a.screen='mission'end;return true end)end)
end,b('–ï'))end
end}