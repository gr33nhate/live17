return{[1]=function(V,b,a)
return function()local h=V.firms[V.selIdx]
if not h then a.screen='business';return end
a.header(b('–£ˆˇ'),h.name)local c=a.wrap(b('˜j qÀ ¡‘ rEN‹=¡MRFKËfW ÂeÙ'),74,444,24)+8
local fI={'—Å—ã—Ä—å—ë –Ω–∞ 8% –¥–æ—Ä–æ–∂–µ, –¥–æ 2 —Ü–µ—Ö–æ–≤','—Å—ã—Ä—å—ë –Ω–∞ 4% –¥–µ—à–µ–≤–ª–µ, –¥–æ 3 —Ü–µ—Ö–æ–≤ –∏–ª–∏ 9 –æ—Ç–¥–µ–ª–æ–≤, –∞–≤–∞—Ä–∏–π –≤–¥–≤–æ–µ –º–µ–Ω—å—à–µ','—Å—ã—Ä—å—ë –Ω–∞ 15% –¥–µ—à–µ–≤–ª–µ, –ø—Ä–æ–¥–∞–∂–∏ +22%, –∞–≤–∞—Ä–∏–π –≤—á–µ—Ç–≤–µ—Ä–æ –º–µ–Ω—å—à–µ'}local fH={'raw +8% dearer, up to 2 shops','raw -4%, up to 3 shops, half the accidents','raw -15%, sales +22%, a quarter of the accidents'}
for w,m in ipairs(V.listManagerCandidates(h.cid,h))do
local b1=h.hasManager and h.mgrTier==m.tier
a.card(8,c,464,112)a.bold(16,c+8,m.name,320,20)a.text(16,c+36,m.role..' ¬∑ $'..m.salary..b('/'),320,17)a.wrap((a.ru and fI or fH)[w],c+62,444,20,2)
if b1 then a.text(340,c+16,b(''),120,18,true)else a.btn(340,c+8,124,46,b('¯'),function()V.hireManager(h,m);a.screen='business'end)end
c=c+120
end
if h.hasManager then
a.btn(8,c+4,464,58,b('–£YﬂNˆˇŒ'),function()V.hireManager(h,nil);a.screen='business'end)
end
a.bottom(a.go('business'))end
end,
[2]=function(F,V,b,a,D,R,ek)
return function()local h=V.firms[V.selIdx];local f=a.person
if not h or not f then a.screen='business';return end
a.header(b('˛ '),h.name)a.bold(16,74,b('ı  ')..a.dollars(h.cash)..b('     ')..a.dollars(f.cash),448,22)
a.text(16,112,b('ıﬂzR'),448,18)a.text(16,206,b('–ó '),448,18)local bi=V.size(h)>=40 and 100 or V.size(h)>=10 and 20 or 1
for w,j in ipairs({50*bi,250*bi,1000*bi})do
local d=8+(w-1)*158
a.btn(d,136,148,56,'+'..a.Purse.short(j),ek(function()return V.transferCash(h,j)end))
a.btn(d,230,148,56,'-'..a.Purse.short(j),ek(function()return V.transferCash(h,-j)end))end
local dr=D(0,(h.cash or 0)-(h.reserve or V.start(h.fmt)))a.btn(8,296,464,58,b('‰NI¡^Í qfB›')..a.dollars(dr),function()
if dr>0 then V.transferCash(h,-dr)else a.err=b('˜Í qfBOŒEV.')end
end)a.btn(8,362,228,58,b('–ó: ')..a.Purse.short(h.reserve or V.start(h.fmt))..'  ‚Ä∫',function()local q=h.reserve or V.start(h.fmt)
local r=V.start(h.fmt)F.tx(function()h.reserve=q<r and r or q<r*2 and r*2 or q<r*4 and r*4 or q<r*8 and r*8 or R(r/2)end)end)a.btn(244,362,228,58,b('ıX SˆW=Rˆ]')..(h.autoDiv and b('')or b('')),function()F.tx(function()h.autoDiv=not h.autoDiv end)
end)if h.cond>0 and not h.conserved then
a.btn(8,440,464,58,b('–ójeﬂRE(’ NXU‹hÓ“)'),function()V.setConserved(h,true)end)end
local dY=V.liquidationValue(h)a.btn(8,506,464,62,b('¿H»RE›')..a.dollars(dY),function()
a.confirm(b('¿H»R?'),h.name..'. '..b('ıiKTC')..a.dollars(dY)..b('P∆C SÔLƒIR.'),function()V.closeAndSellFirm(V.selIdx);a.screen='business'
end,b('¿'))end)a.bottom(a.go('business'))end
end,
[3]=function(F,b,y,a,H)
return function(g,cB,fC,fw)local f=a.person
if not f or cB<=0 or f.cash<cB then return false,b('¯CQ wXÕz@Œ')end
if(a.elapsed or 0)<(y.selfBanUntil or 0)then
return false,b('˝D wH„Õ*q oDÁ')end
if y.bookie and y.bookie.cid==g then
return false,b('ı◊R˘WCDM^œ*√p')
end
return F.tx(function()f.cash=f.cash-cB
for e=#y.bets,1,-1 do if y.bets[e].status~='open'then table.remove(y.bets,e)end end
y.betSeq=(y.betSeq or 0)+1
local am=y.betSeq
local n={id=am,cid=g,stake=cB,odds10=fC or 24,matchDay=fw or((a.elapsed or 0)+(6-H(5,a.weekday()))),
status='open',}y.bets[#y.bets+1]=n
return true,n
end)end
end,
[4]=function(F,b,y,a,R)
return function(n,fg)local f=a.person
if not n or n.status~='open'or not f then return false end
return F.tx(function()local cw=fg
if not cw then
local q=a.rollHero(100)
cw=q<=6 and'cancel'or q<=42 and'win'or'loss'end
if cw=='cancel'then
f.cash=f.cash+n.stake
n.status='cancelled'y.lastBetMsg=b('–ú ¡ -  ‚Äî  $'..n.stake..' ˇ¡.')elseif cw=='win'then
local cu=R(n.stake*n.odds10/10.0)f.cash=f.cash+cu
y.betNet4w=(y.betNet4w or 0)+(cu-n.stake)n.status='won'y.lastBetMsg=b('¿˙–ë–ï˝–ê 2:1! ı +$'..cu..' ( +$'..(cu-n.stake)..')!')
else
y.betNet4w=(y.betNet4w or 0)-n.stake
n.status='lost'y.lastBetMsg=b('¿–†˙–ò–ì–†–´–® 0:2! ˜ -$'..n.stake..'  .')end
return true,n.status
end)end
end,
[5]=function(F,b,y,a)
return function(g,b9,e1)
local f=a.person
local aQ=e1 or 60
if a.Biz and a.Biz.openNew then
local U,h=a.Biz.openNew(g,6,aQ,b9 and b('–ëLS[S')or b('¿XKÕ*&JQp'),b9)if not U then return false,h end
y.bookie={cid=g,licensed=b9 and true or false,cash=aQ,reserved=0,firmId=h.id}
return true
end
local cZ=(b9 and 60 or 15)+aQ
if not f or f.cash<cZ then return false,b('¯ ')..a.dollars(cZ)end
return F.tx(function()f.cash=f.cash-cZ
y.bookie={cid=g,licensed=b9 and true or false,cash=aQ,reserved=0}return true
end)end
end,
[6]=function(F,b,y,a)
return function(cx,fF,g,bR,f3,d5)local f=a.person
if not f or bR<=0 then return false end
local b1=0
for G,m in ipairs(y.contracts)do
if m.status=='active'then
b1=b1+1
if cx=='borrower'and m.role=='borrower'then return false,b('˜+JBÍOCO*DÕ*Y.')end
end
end
if b1>=3 then return false,b('¯C„C¡zUe^N.')end
if cx=='lender'and f.cash<bR then return false,b('¯CQ @ŒzPﬁAq')end
return F.tx(function()
if cx=='lender'then f.cash=f.cash-bR else f.cash=f.cash+bR end
local am=y.nextCid;y.nextCid=y.nextCid+1
local m={id=am,role=cx,party=fF,cid=g,principal=bR,interestAcc=0,wkFee=f3,dueDay=(a.elapsed or 0)+7,
partyCash=d5~=nil and d5 or bR,status='active',}y.contracts[#y.contracts+1]=m
return true,m
end)end
end,
[7]=function(F,b,a,D,H)
return function(m,aX)local f=a.person
if not m or m.status~='active'or aX<=0 then return false end
if m.role=='lender'then
aX=H(aX,m.partyCash or aX)if aX<=0 then return false,b('–£zYOË @Œ')end
elseif f.cash<aX then
return false,b('¯CQ @Œ')end
return F.tx(function()m.late=0
if m.role=='lender'then
m.partyCash=D(0,(m.partyCash or 0)-aX)f.cash=f.cash+aX
else
f.cash=f.cash-aX
end
local dW=H(m.interestAcc or 0,aX)
m.interestAcc=(m.interestAcc or 0)-dW
local fL=aX-dW
m.principal=D(0,m.principal-fL)if m.principal==0 and m.interestAcc==0 then m.status='closed'end
return true,m.principal
end)end
end,
[8]=function(F,av,b,y,a,u,x,H)
return function(m,cm)local f=a.person;if not m or m.status~='active'then return false end
return F.tx(function()if cm=='forgive'then
m.principal=0;m.interestAcc=0;m.status='closed'av.addContact(m.party,b(''),m.cid,12)elseif cm=='negotiate'then
m.dueDay=(a.elapsed or 0)+7
local d4=H(m.partyCash or 0,x((m.principal+m.interestAcc)*0.35))
if d4>0 then y.applyContractPayment(m,d4)end
elseif cm=='court'then
if f.cash<10 then a.err=b('˜  $10.')end
if f.cash>=10 then
f.cash=f.cash-10
local b6=H(m.partyCash or 0,m.principal+m.interestAcc)if b6>0 then y.applyContractPayment(m,b6)end
end
elseif cm=='intimidate'then
local b6=H(m.partyCash or 0,m.principal+m.interestAcc)if b6>0 then y.applyContractPayment(m,b6)end
av.addContact(m.party,b(''),m.cid,-35)local o=u.Cities()[m.cid]local eU=(a.EduLaw and a.EduLaw.arrestChance(o,15))or 35
if a.rollHero(100)<=eU and a.EduLaw then
a.EduLaw.openCase(m.cid,b('ıQRDœ'),45,14,3)end
end
return true
end)end
end,
[9]=function(F,b,y,a,u,x)
return function(f1,fZ)local g=y.orgCid>0 and y.orgCid or u.S(a.hero)or 1
local o=u.Cities()[g]local cW=fZ or#y.orgCitiesInCountry(o and o.country or 1)return F.tx(function()
if y.rank==1 and y.endorsements>=2 then
y.rank=2;y.orgTreasury=120;return true
elseif y.rank==2 then
y.rank=3;y.orgTreasury=y.orgTreasury+250;return true
elseif y.rank==3 then
if cW<2 then return false,b('ı DN≈XopOq˘[‚ÄîP*N –ì◊Beﬁ')end
local f0=f1 or cW
if f0*2>cW then
y.rank=4;y.orgTreasury=y.orgTreasury+600;y.lastVoteWeek=x((a.elapsed or 0)/7)return true
end
return false,b('¯ „DBYŸU eU DNÕ')
end
return false
end)end
end,
[10]=function(F,aA,b,y,a,u,_,x,D,ar)
return function(a0,cY)local B=y.mission;local f=a.person
if not B or B.stage=='done'or not f then return false end
if a0=='ask_kill'then
return F.tx(function()B.stage='confirm_kill';return true end)
elseif a0=='cancel_kill'then
return F.tx(function()B.stage='conflict';return true end)end
return F.tx(function()local o=u.Cities()[B.cid]local q=cY or a.rollHero(100)local dw=cY and 0 or aA.craftLevel(f,24)if a0=='abort'then
B.stage='done';B.outcome='aborted'if y.rank>0 then y.endorsements=D(0,y.endorsements-1)end
elseif a0=='negotiate'then
if q<=60 then
f.cash=f.cash+x(B.reward*0.5)B.stage='done';B.outcome='negotiated'else
B.outcome='talks_failed'return true,B.outcome
end
elseif a0=='nonlethal'then
if q<=15-x(dw/8)then
f.health=0;f.alive=false;f.deathCause='violence'B.stage='done';B.outcome='hero_died'if a.EduLaw then a.EduLaw.checkDeathBio()end
return true,B.outcome
else
f.cash=f.cash+B.reward
f.health=D(5,f.health-12)
y.endorsements=(y.endorsements or 0)+1
B.stage='done';B.outcome='completed_nonlethal'end
elseif a0=='confirm_kill'and B.stage=='confirm_kill'then
if q<=18-x(dw/8)then
f.health=0;f.alive=false;f.deathCause='violence'B.stage='done';B.outcome='hero_died'
if a.EduLaw then a.EduLaw.checkDeathBio()end
return true,B.outcome
else
y.removeDeadNpc(B.targetNpc)f.cash=f.cash+B.reward
f.stress=_((f.stress or 0)+25,0,100)y.endorsements=(y.endorsements or 0)+1
B.stage='done';B.outcome='target_killed'
end
else
return false
end
if B.stage=='done'and a0~='abort'and f.alive then
local eV=(a.EduLaw and a.EduLaw.arrestChance(o,a0=='confirm_kill'and 32 or 16))or 30
local eT=cY or ar(B.id*37,(a.elapsed or 0)+707,100)if eT<=D(6,eV-x(dw/5))and a.EduLaw then
a.EduLaw.openCase(B.cid,a0=='confirm_kill'and b('–¢√C∆O')or b('¯¡'),120,a0=='confirm_kill'and 60 or 21,3)B.outcome=B.outcome..'+arrested'end
end
return true,B.outcome
end)end
end,
[11]=function(F,av,b,y,a,u,D,H)
return function()local f=a.person;local g=u.S(a.hero);local o=u.city(a.hero)if g and o and o.ghost then g=nil end
a.header(b('˛‹KK'))a.tabs({b('˜'),b('–ó'),b('–ì')})
if a.filter==1 then
local bM=a.EduLaw and a.EduLaw.countryLaw(u.C(a.hero))local cQ=(a.elapsed or 0)<y.selfBanUntil
a.text(16,210,b('–ò€‘=OW=R]')..a.dollars(y.betNet4w)..(cQ and(b(' ›q ˇ¡ ')..(y.selfBanUntil-a.elapsed)..b(' .'))or''),448,18)
local c=240
if y.lastBetMsg then c=a.wrap(y.lastBetMsg,c,444,24,2)+8 end
if g then
if not cQ then
for G,bG in ipairs({5,20})do
a.btn(bG==5 and 8 or 244,c,228,60,b('˜ $')..bG,function()if not a.Week.spend(30)then return end
local U,n=y.placeBet(g,bG,24)
if not U then a.err=n else y.settleBet(n)end
end)end
a.text(16,c+66,b('¿w=BQM2,4 ÌXZFÒuhLÿ36  100.'),448,16)c=c+94
end
a.btn(8,c,464,58,b('ıL BS*√pi›$7F3 F9^~'),function()
if y.lastEveningDay==a.elapsed then a.err=b('¯BŒX^@BÂ√pC&N&+.');return end
if f.energy<15 then a.err=b('¯Ïÿ&[i15 XHD.');return end
if a.Week.spend(180)then
y.lastEveningDay=a.elapsed
f.cash=f.cash+7;f.energy=f.energy-9
y.lastBetMsg=b('ı  : +$7.')end
end)c=c+66
local e_=y.bookie
if not e_ then
a.btn(8,c,464,58,b('˙ÊIœˆ √p ›$220'),function()
if not bM or bM.betRule~=0 then a.Ward.choose(6);return end
a.confirm(b('˙ÊILÀˆ √p?'),bM and bM.betRule==0 and b('ı —ç€*DN≈DAN@]√pB ŒJd.')or b('ı —ç€*DN≈—çtq√d]SˆW=RˆPow◊….'),function()
local U,B=y.openBookie(g,bM and bM.betRule==0,60)if U then a.open('business',1)else a.err=B end
end,b('˙'))end)else
a.btn(8,c,464,58,b('–£N⁄Iœ*√e'),function()a.open('business',1)end)end
if not cQ then
a.btn(8,c+66,464,54,b('‰VﬂCDAo28z'),function()F.tx(function()y.selfBanUntil=(a.elapsed or 0)+28 end)end)end
end
elseif a.filter==2 then
local M={}for G,m in ipairs(y.contracts)do if m.status=='active'then M[#M+1]=m end end
local c=208
if#M==0 then c=a.wrap(b('˝Dˆˇ NrWVG–ßDÕ*q¡WC NœFÿA”ˇ»Y Ot≈DÒV.'),c+4,444,24)+8 end
for G,m in ipairs(M)do
a.card(8,c,464,102)a.bold(16,c+6,m.party..' ¬∑ '..(m.role=='lender'and b('Y@Pj $')or b('  $'))..(m.principal+m.interestAcc),444,19)a.text(16,c+30,b(' ˆ +$')..m.wkFee..(m.role=='borrower'and(b(' ¬∑^HÌL’ ')..D(0,m.dueDay-(a.elapsed or 0))..b(' .'))or''),444,16)
if m.role=='lender'then
a.btn(14,c+52,110,44,b('˝.'),function()y.resolveOverdue(m,'negotiate')end)a.btn(128,c+52,110,44,b('˜ $10'),function()y.resolveOverdue(m,'court')end)a.btn(242,c+52,110,44,b('¿'),function()y.resolveOverdue(m,'forgive')end)
a.btn(356,c+52,110,44,b('–£'),function()y.resolveOverdue(m,'intimidate')end)else
local cr=m.principal+m.interestAcc
a.btn(14,c+52,224,44,b('ı $')..H(20,cr),function()local U,B=y.applyContractPayment(m,H(20,cr));a.err=not U and B or nil end)
a.btn(242,c+52,224,44,b('–ó: $')..cr,function()local U,B=y.applyContractPayment(m,cr);a.err=not U and B or nil end)end
c=c+110
end
if g and#M<3 then
a.btn(8,c,464,58,b('˝»Sˆ $60‘ $3PW=Rˆ'),function()
local U,B=y.createPrivateLoan('lender',b('¿'),g,60,3,23);a.err=not U and B or nil
end)a.btn(8,c+66,464,58,b('‰⁄I$50‘ $4PW=Rˆ'),function()a.confirm(b('ı⁄IDÕ*q¡?'),b('ıiKTC$50G˛ˆW=RˆzY ND¡Mo$4‹r…V[VÍG–¢A”HAK ‚Äî B@jAhM“d.'),function()
local U,B=y.createPrivateLoan('borrower',b('–ßD+[S'),g,50,4,200);a.err=not U and B or nil
end,b('ı'))end)end
else
a.bold(16,210,y.rankTitle(),448,21)if y.rank>0 then a.text(16,238,b('¿pOPK@]')..y.endorsements..b(' ›wˇ[SB')..a.dollars(y.orgTreasury),448,17)end
local B=y.mission
if B and B.stage~='done'then
local c=a.wrap(b('¿: ')..B.targetNpc..b('. ¿ $')..B.reward..b('G–óyIÿKƒIjZ‹KDIK^.'),270,444,24)
if B.stage=='confirm_kill'then
c=a.wrap(b('–≠twN]RUÌr’  eB+Œﬁ.'),c+8,444,24)a.btn(8,c+16,464,64,b('˙ÎQ[MD…'),function()y.resolveMission('cancel_kill')end)
a.btn(8,c+90,464,64,b('¿XÍﬂDœ'),function()y.resolveMission('confirm_kill')end)else
local l={{b('˙ÎQÃ'),'abort'},{b('˝UpTÃ'),'negotiate'},{b('˜R»’ H'),'nonlethal'},{b('–£...'),'ask_kill'}}
for w,i in ipairs(l)do
a.btn(8,c+16+(w-1)*68,464,60,i[1],function()y.resolveMission(i[2])local c9=y.mission
if c9 and i[2]~='ask_kill'and f.alive then
a.err=({aborted=b('ıi&ÎJr.'),negotiated=b('˝Up~rFKUoQP.'),talks_failed=b('–†UpWC÷RG–†CU.'),completed_nonlethal=b('˜RdG¿QBK@.')})[(c9.outcome or''):gsub('%+arrested','')]or a.err
if(c9.outcome or''):find('arrested',1,true)then a.err=b('ıf qLJ:W+@^.')end
end
end)end
end
elseif g then
local az=7-((a.elapsed or 0)-y.lastMissionDay)a.btn(8,276,464,62,az>0 and(b('¿pOWVFqAL’ ')..az..b(' .'))or b('ı⁄IfdCK«OC›4 F20^~'),function()
if az>0 then return end
if f.energy<25 then a.err=b('¯Ïÿ&[i25 XHD.');return end
if a.Week.spend(240)then f.energy=f.energy-20;y.startMission(g)end
end)if y.rank==0 then
a.btn(8,346,464,62,b('ıDﬂÂeÀˆ «'),function()
a.confirm(b('ıDﬂÂ«?'),b('ıjWƒMﬁ»K«OFB HDBD@A‚ÄîzYˆG¿Y˘[AŸ=A—çtjV⁄]ULC+Z^OTÃ.'),function()
y.joinOrganization(g)for G,m in ipairs(av.contacts)do if m.cid==g then m.trust=D(0,(m.trust or 0)-8)end end
end,b('ı'))end)else
local U,bH=y.canPromote()a.btn(8,346,464,62,b('¿Hﬂ=ˆˇˆ D@'),function()
if not U then a.err=bH;return end
local e9,fd=y.promoteRank();a.err=not e9 and fd or nil
end)if not U then a.text(16,416,bH,448,17)end
end
end
end
a.bottom(a.go(g and'place'or'deals'))end
end,
[12]=function(F,b,dG,I,a)
return function()a.header(b('˜'))a.text(16,66,b('˜ ŒE+¡[—çB? ıLTCDHÀ.'),448,18)local j,n=a.pager(662,#dG,7)for e=j,n do
local l=dG[e]local c=96+(e-j)*80
local bq=(a.originPick or 1)==e
a.card(8,c,464,74,function()a.originPick=e end)if bq then a.box(11,c+3,458,68);a.box(12,c+4,456,66)end
a.bold(20,c+10,(bq and'‚óè 'or'')..I(l.t),440,21)a.text(20,c+42,I(l.d),440,17)end
a.btn(8,722,148,66,b('¯'),a.back)
a.btn(164,722,308,66,b('¯ '),function()F.mods.ui_shell.startLife()end)end
end,
[13]=function(b,ap,I,a,u,bP)
return function()local p,m=ap.s,ap.chapter()if not p or not p.pend or not m then ap.pending=false;a.screen=u.S(a.hero)and'place'or'map';return end
a.header(I(ap.def().t),b(' ')..p.ch..b('  ')..#ap.def())local c=92
if p.ch==1 and a.Past then
local G,bH=a.Past.ruinText(p.home or p.cid)if bH then c=a.wrap(bH,c,444,28)+14 end
end
c=a.wrap(bP(m.x),c,444,30)+24
for e,l in ipairs(m.o)do
a.btn(8,c,464,68,I(l[1]),function()if ap.choose(e)then a.screen=u.S(a.hero)and'place'or'map'end
end)c=c+78
end
if not(p.ch==1 and#m.o==1)and m.done then
a.btn(8,c+10,464,54,b('˙ﬂDhˆ'),function()p.off=true;ap.pending=false;a.screen=u.S(a.hero)and'place'or'map'end)
elseif p.ch==1 then
a.btn(8,c+10,464,54,b('–ñﬂ’^ˆV'),function()p.off=true;ap.pending=false;p.pend=false;a.screen=u.S(a.hero)and'place'or'map'end)end
end
end,
[14]=function(b,ap,I,a,u,W,_,bP,x,H)
return function()local f=a.person
local p,m=ap.s,ap.chapter()
a.header(b('–òDh[A˘R'),ap.originTitle())local c=76
if p and m then
a.bold(16,c,I(ap.def().t),448,22)c=a.wrap(bP(m.x),c+32,444,23,7)+6
if not p.pend then
a.line(14,c,466,c)c=a.wrap(b('˜: ')..ap.aimText(),c+8,444,26)+8
end
if p.off then
a.btn(8,c,464,56,b('ıLƒ[ÌDh'),function()p.off=false;if p.pend then ap.pending=true;a.screen='story'end end)c=c+64
elseif not p.ended then
local cP=p.cid and not W(p.cid)and m.aim and I(m.aim):find('{c}',1,true)
if cP then
a.btn(8,c,228,56,b('¿Î»oS'),function()a.sel=u.cityHex(p.cid);a.center=a.sel;a.layerKey=nil;a.screen='map'end)end
a.btn(cP and 244 or 8,c,cP and 228 or 464,56,b('˙ﬂDhˆ'),function()p.off=true end)
c=c+64
end
end
for G,ej in ipairs(ap.traitLines(f))do
if c<520 then
a.bold(16,c+4,ej[1],448,19)c=a.wrap(ej[2],c+30,444,22)+6
end
end
if ap.goal>0 then
local j,n=ap.goalProgress()a.bold(16,c+8,b('–¶RIO]')..ap.goalTitle()..(ap.goalDone and b(' ¬∑z‡ƒ·')or''),448,20)
a.box(16,c+40,330,18)a.ink(18,c+42,x(326*_(j/n,0,1)),14)a.text(354,c+38,a.num(x(j))..' / '..a.num(n),110,18)c=c+68
end
a.btn(8,H(620,c+6),464,56,ap.goal>0 and b('˜ ˘')or b('ıNI˘RIO'),a.go('goals'))
a.bottom(a.go('deals'))end
end,
[15]=function(ae,a,u,dg,R)
return function(r)local g=u.S(a.hero)or 1
local j={}local dD=a.Events
local bA=0
if dD then
for G,cq in ipairs(dD.list)do
if bA<2 then j[#j+1]={1,'E',cq.k,cq.cid or 0,cq.co or 0,cq.left};bA=bA+1 end
end
local cv=ae.plan
if cv and cv.day>(a.elapsed or 0)and bA<2 then j[#j+1]={1,'F',cv.k,cv.cid};bA=bA+1 end
end
dg(1,r,3-bA,j)local J=a.Politics
local az=3
if J then
if J.mayorCid>0 then j[#j+1]={3,'H',1,J.mayorCid,R(J.approval[J.mayorCid]or 55)};az=az-1
elseif J.getFame(g)>=40 then j[#j+1]={3,'H',2,g,J.getFame(g)};az=az-1
else j[#j+1]={3,'M',g,R(J.approval[g]or(u.Cities()[g].support)or 56)};az=az-1 end
end
dg(3,r,az,j)dg(4,r,2,j)return j
end
end,
[16]=function(al,av,b,a,u,H)
return function(j,g,dN)local ef=b('')local dX=a.Jobs and a.Jobs.findRegionalLeads(g,nil)or{}for w=1,H(5,#dX)do
local bm=dX[w]j[#j+1]={2,'J',bm.cid,bm.sample.title,bm.sample.weeklyPay,bm.count,bm.distKm}
av.record(bm.cid,'jobs',bm.sample.title..' $'..bm.sample.weeklyPay..b('/'),ef,true,dN)end
local fm,fn=u.xy(a.hero)local b3,cR
for am,o in ipairs(u.Cities())do
if not o.ghost and al.econState(o).id=='decline'then
local d,c=u.xy(o.cells[1]);local E=math.abs(d-fm)+math.abs(c-fn)
if not cR or E<cR then b3,cR=am,E end
end
end
if b3 then j[#j+1]={2,'D',b3}end
local du=a.EduLaw and a.EduLaw.findNearestSchools and a.EduLaw.findNearestSchools(1)or{}if du[1]then av.record(du[1].cid,'edu',b('˙ÊMOÍT ($')..du[1].crs.fee..')',ef,true,dN)end
end
end,
[17]=function(cj,F,eA,b,ae,a,u,eO,cV,cX,c5,ar)
return function()local g,o,f=u.S(a.hero),u.city(a.hero),a.person
if not g or not o or o.ghost then return false,b('–óyI ÁŸS.')end
local r=cX()if c5(r)then ae.view=r;return true end
if f.cash<1 then return false,b('¯ $1.')end
return F.tx(function()f.cash=f.cash-1
local ay={n=r,a=cV(r),ad=(ar(7,3,#cj)+r)%#cj+1,c=g}eO(ay.a,g,a.elapsed or 0)ae.issues[#ae.issues+1]=ay
table.sort(ae.issues,function(d,c)return d.n<c.n end)while#ae.issues>eA do table.remove(ae.issues,1)end
ae.view=r
return true
end)end
end,
[18]=function(al,b,eF,I,a,u,_,R)
return function(C)local bN=u.Cities()local function bp(am)return bN[am]and u.title(bN[am])or'?'end
local function c7(am)return u.title(u.Countries()[am])end
local ag=C[2]if ag=='T'then
local ay=eF[C[1]][C[3]]if not ay then return'?',''end
local cC=bN[C[4]]local ai=cC and cC.country or 1
local de=bN[C[5]]and bN[C[5]].country or ai
if de==ai and#u.Countries()>1 then de=ai%#u.Countries()+1 end
local fO={a=bp(C[4]),b=bp(C[5]),m=cC and al.mayor(cC)or'?',n=tostring(C[6]),l=c7(ai),k=c7(de)}
local function bP(Q)return(I(Q):gsub('{(%a)}',fO))end
return bP(ay[1]),bP(ay[2])elseif ag=='E'or ag=='F'then
local e=a.Events.KINDS[C[3]]if not e then return'?',''end
local eq=(C[4]or 0)>0 and bp(C[4])or(C[5]or 0)>0 and c7(C[5])or'?'if ag=='E'then return I(e.t)..' ¬∑ '..eq,I(e.e)..b(' ¿HTÃW=R]')..C[6]..'.',(C[4]or 0)>0 and C[4]or nil end
return b('–ñ: ')..I(e.t)..' ¬∑ '..eq,b('¯ RUWB∆CÍ@:W¡ÃP “C=RG')..I(e.e),C[4]elseif ag=='J'then
return bp(C[3])..' ¬∑ $'..C[5]..b('/'),C[4]..b('ÔŒE…S]')..C[6]..b(',   ~')..C[7]..b(' .'),C[3]
elseif ag=='D'then
return bp(C[3])..b(' L N&'),b('–¶BD⁄FJUÒC’ÛoVÍG–óBN&*BC≈Q.')elseif ag=='M'then
local o=bN[C[3]]local p=C[4]return b('–ú—ç: ')..(o and al.mayor(o)or'?'),bp(C[3])..b(']U„ihLÿ').._(R(p/10),1,9)..b('  10. ')..(p>=60 and b('˜∆ﬂŒE «d.')or p>=45 and b('¯B÷NP@^K.')or b('–ìe≈FtHM÷U.'))
elseif ag=='H'then
local f=a.person
if C[3]==1 then
return b('–ßtUpME—ç'),f.name..', '..bp(C[4])..b(']KLË')..C[5]..b('  100. ')..(C[5]>=55 and b('–†=˘[‡eÿJT.')or b('–†=˘[Q rB=U„Õ.'))
end
return b('–ßRUFE&e Up⁄'),f.name..b('P¡ ˇCoDG')..bp(C[4])..b(']ﬁˆF≈K¡MÚ—ç€MRUP —çÊ.')
end
return'?',''end
end,
[19]=function(cj,F,b,ae,I,a,u,eR,dL,cV,cX,aS,c5,ct,d3)
return function()local g=u.S(a.hero)local r=cX()local ay=c5(ae.view or r)
local bh=a.go(g and'place'or'map')if not ay then
ae.view=nil
a.header(d3(),b('ıXMNP y˘'))a.tabCount=nil
a.bold(16,166,ct(r),448,26)local c=210
if g then
c=a.wrap(b('¯BLœ*KŸ]')..'¬´'..dL(cV(r)[1])..'¬ª.',c,444,26)+10
c=a.wrap(b('ıƒAU‡ANFN&BÂ«FKTËAÃSPÃ+G˙—äOCO‘=*KŸidBhdM@.'),c,444,26)+16
a.btn(8,c,464,66,b('˛ﬂZL B$1'),function()local U,B=ae.buy();a.err=not U and B or nil;a.filter=1
end)c=c+80
else c=a.wrap(b('ı≈eB ≈”ﬁˆ.'),c,444,26)+10 end
if#ae.issues>0 then
a.btn(8,c,464,58,b('¿LT»”WZL'),function()ae.view=ae.issues[#ae.issues].n;a.filter=1 end)end
a.bottom(bh)return
end
a.header(d3(),ct(ay.n))a.tabs({b('–ú'),b('–†'),b('¿'),b('ı')})
local c=214
for G,C in ipairs(ay.a)do
if C[1]==a.filter then
local f_,eZ,aV=dL(C)a.bold(16,c,f_,448,20)c=a.wrap(eZ,c+28,aV and aV~=g and 310 or 444,23,4)if aV and aV~=g and u.Cities()[aV]then
a.btn(340,c-48,132,46,b('–ú'),function()a.sel=u.Cities()[aV].cells[1];a.screen='trip'end)
end
c=c+8;a.line(14,c,466,c);c=c+10
end
end
if a.filter==4 then
local aB=cj[ay.ad]a.bold(16,c,b('˙—ä'),448,18)c=a.wrap(I(aB[1]),c+26,444,23)+6
if ay.done then a.text(16,c,b('ıiÏC&“ƒr.'),448,18)elseif ay.n~=r or not g then a.text(16,c,b('˙—äOCDR.'),448,18)
else
a.btn(8,c,464,58,I(aB[2]),function()local f=a.person
if f.energy<aB[4]+5 then a.err=b('¯CQ ~.');return end
if(aB[5].cash or 0)<0 and f.cash<-aB[5].cash then a.err=b('¯CQ @Œ.');return end
F.tx(function()
if not a.Week.spend(aB[3])then return false end
f.energy=f.energy-aB[4];ay.done=true
local d0=not aB[7]or aS(100)<=60
local fi=d0 and aB[5]or{cash=(aB[5].cash or 0)<0 and aB[5].cash or nil}local p=(aB[6]and I(d0 and aB[6]or aB[7])or b('˜.'))..eR(f,fi,g)
a.log(b('˙—ä'),I(aB[1])..' '..p)a.err=p
end)end)end
elseif a.filter==2 and c<230 then a.wrap(b('˜f Ot≈ˇ ˆ.'),c,444,26)end
local W
for w,d in ipairs(ae.issues)do if d==ay then W=w end end
if W>1 then a.btn(8,704,228,46,'‚Äπ '..ct(ae.issues[W-1].n),function()ae.view=ae.issues[W-1].n end)end
if W<#ae.issues then a.btn(244,704,228,46,ct(ae.issues[W+1].n)..' ‚Ä∫',function()ae.view=ae.issues[W+1].n end)elseif ay.n<r and g then a.btn(244,704,228,46,b('˜  ‚Ä∫'),function()ae.view=r end)end
a.bottom(bh)
end
end,
[20]=function(aA,ck,a,u,e0,fe)
return function(g,cn)local f,o=a.person,u.Cities()[g or 0]local bG=a.Street and a.Street.get()or{cop={},heat={},rep=0}local fl=a.Street and a.Street.heat(g)or 0
local h=fe(g)return e0(cn,{{((o and o.d and o.d.safe or 5)-5)*4,{'KP e'}},
{fl/4,{' ˇ'}},{bG.cop[g or 0]and-18 or 0,{'DÌÀ@'}},{h<0 and-h/6 or-h/10,h<0 and{'+^◊…'}or{'wN^◊…'}},{-aA.craftLevel(f,24)/8,{''}},{-(bG.jobs or 0)/4>-8 and-(bG.jobs or 0)/4 or-8,{''}},
{ck.has('trace')and-10 or 0,{'’^=U'}},{(aA.trait(f,'scar')and 5 or 0)+(aA.trait(f,'lame')and 4 or 0),{'hV+PdD'}},{k=4,w=-3},{k=6,w=-2},{k=3,w=-2},},2,90)end
end,
[21]=function(b,ck,a,fa,fc,x,H)
return function()local f=a.person;local a7,d,dd,aU=ck.level()a.header(b('–†'),ck.nick()..b(' ›H@I')..a7..b(' ¬∑  ')..d..b('  ')..dd)
a.box(16,72,448,14);a.ink(18,74,x(444*H(d,dd)/dd),10)a.wrap(b('˙MﬁˆMN&FRÁFiAG–£H@I&Ê… XÿOG˜wXÕ]')..aU..'.',94,444,21,2)
a.tabs({b('–¢'),aU>0 and b('–£: ')..'+'..aU or b('–£')})if a.filter==1 then fc(208)else fa(208)end
a.bottom(a.back)end
end,
[22]=function(F,N,aA,b,a_,a,_,aS,Y,fR)
return function(aD)local f=a.person
if not N.canCourt(aD)then return false end
if f.cash<4 then a.err=b('¯BLPœ¡WÏÿ$4.');return false end
if not a.Week.spend(120)then return false end
return F.tx(function()f.cash=f.cash-4
local U=aS(100)<=20+aD.trust/2+(f.stats[5]or 5)*4-(aA.trait(f,'scar')and 8 or 0)if not U then
a_.ext.tr(f,-4,{n=aD.name})a.Social.lastLine=fR({'{n} VÃ]˚–ú≈PjAeG¿DI·‹‡ÒVÃ¸G˝«B˘RFL €Ù'},{n=aD.name})
f.mood=_((f.mood or 60)-6,0,100)return true
end
N.p={n=aD.name,f=aD.fem,cid=aD.cid,by=a.year-aD.age,role=aD.role,craft=aD.craftId,love=35,st=1,seen=Y()}a.log(b('˜'),aD.name..b(']LœCﬁOÙ'))a_.push('love_first',{n=aD.name:match('^%S+')or aD.name,f=aD.fem,c=aD.cid})
a.screen='scene'return true
end)end
end,
[23]=function(N,av,b,a_,a,u,_)
return function()return{{{'–ì⁄I*“˘*›$40'},function(f,j)if f.cash<40 then a.err=b('¯ $40.');return false end
N.p.st=3
for G,m in ipairs(av.contacts)do if m.cid==u.S(a.hero)then m.trust=_((m.trust or 14)+6,0,100)end end
return a_.fx(f,{cash=-40,mood=25,stress=-20,fame=10,love=18},j)end,{'–ìOD ƒP ·RF¡ˇBA¡ËK~rFHWÚÏ*HÈ.'}},
{{'–†frQÃPœ¡ ›$5'},function(f,j)if f.cash<5 then a.err=b('¯ $5.');return false end
N.p.st=3
return a_.fx(f,{cash=-5,mood=18,stress=-12,love=14},j)end,{'–ßUOz…^”~F≈L=ÛÚ÷G¿&Z‘J w «Á.'}},
{{'–ïˇ¡ '},{love=-8},{'˚–•eF‚Äî UhM{n}G‚Äî –Ø {R|R} »AN¸.'}},}end
end,
[24]=function(F,N,Z,av,b,a_,a,u,_,aS,x,D,Y,eg)
return function(w)local af,e=a.person,N.kids[w]if not af or af.alive or not e then return false end
return F.tx(function()local cA=D(0,16*365+4-(Y()-e.b))local et=x(cA/365)if cA>0 then
local T=a.year
local E,B,c=a.future(cA)
a.day=E;a.date(B);a.year=c;a.elapsed=Y()+cA
for aN=T+1,c do F.emit('year_end',aN)end
end
local dJ=N.kidAge(e)local p={}for ad=1,6 do p[ad]=_(x(((af.stats or{})[ad]or 5)/2+2.5)+aS(3)-2,2,9)end
local dM={}if e.craft then dM[e.craft]=e.lv or 14 end
local f={name=e.n..' '..eg(af.name,e.f),sex=e.f and 2 or 1,age=dJ,m=e.m or 7,day=e.d or 1,birthY=e.by,stats=p,home=af.homeCid and af.homeCid>0 and af.homeCid or af.home,startCid=u.S(a.hero)or af.home,familyTier=af.cash>=400 and 3 or af.cash>=80 and 2 or 1,
edu=e.edu or 1,cash=D(6,x(af.cash*0.8)),chronic=0,housing='none',homeCid=0,health=94,energy=85,satiety=75,mood=50,stress=20,happy=60,illness=0,sleepDebt=0,rations=2,meds=0,bagType=D(1,af.bagType or 1),tent=af.tent,skills={work=10,nav=10,drive=0,count=p[4]*4},crafts=dM,travel=0,alive=true,
weeksExp=0,hasRec=e.bond>=60,rentDebt=0,traits={},noKin=true,look=a.Face.kid(e),}local bk,ff,eX,dO=Z.ownedHome,Z.flats,Z.bag,a.Under and a.Under.deadNpcs
for G,r in ipairs({'edu_law','politics','underworld','jobs_career','items_housing','time_week'})do
local B=F.mods[r]if B then
if B.reset then B.reset()elseif B.unpack then B.unpack(nil)end
if B.setExtra then B.setExtra({})end
a.Scene.shut();F.coldDrop()end
end
Z.ownedHome,Z.flats,Z.bag=bk,ff,eX
if dO then a.Under.deadNpcs=dO end
for G,m in ipairs(av.contacts)do m.trust=D(12,x((m.trust or 14)*0.5))end
local bC,i={},N.p
if i and a.year-i.by<80 then bC[1]={n=i.n,f=i.f,by=i.by};f.noKin=false;f.home=i.cid end
for ad,l in ipairs(N.kids)do
if ad~=w then local m=av.addContact(l.n..' '..eg(af.name,l.f),l.f and b('')or b(''),f.home,0);m.trust=_(40+x(l.bond/3),40,80)end
end
local fj=N.gen+1
N.p,N.kids,N.kin,N.due,N.want,N.gap,N.gen=nil,{},bC,nil,false,Y()+30,fj
a_.q={}a.person=f
local W=f.home
if u.Cities()[W]and not u.Cities()[W].ghost then a.hero=u.cityHex(W)end
f.start=a.hero;f.startCid=u.S(a.hero)or W
a.sel,a.center=a.hero,a.hero
a.hour,a.minute,a.layerKey=8,0,nil
u.updateRoutes()Z.syncHousing()if a.Past then
a.Past.before={{e.by,b('–†XTR]')..af.name..b('G˝VDE”EÂ—çZ CZÙ')},{a.year,b('¯f=Dœ]')..a.dollars(f.cash)..b('F~¡‹RBs.')}}
a.Past.life,a.Past.seen,a.Past.freed={},{},nil
a.Past.add(b('¯JEj‡⁄Rd*AKCHTR]')..af.name..'.',true)end
if a.Politics and a.Politics.addFame then a.Politics.addFame(f.startCid,6)end
a.log(b('¯UCKYO'),f.name..b(', ')..dJ..b(' G–ñI”YVÃ.')..(et>0 and b(' ¿HEV]')..et..'.'or''))if a.Dream then a.Dream.heir()end
if a.Mogul then a.Mogul.heir()end
if a.Pal then a.Pal.heir(af.name)end
if a.Clan then a.Clan.heir(af)end
for G,e in ipairs({'Temper','Secret','Fork','Opus','Dare','Heist'})do if a[e]then a[e].heir(af)end end
if a.Story then a.Story.goal,a.Story.goalDone=0,false;if not a.noStory then a.Story.start('legacy',f.startCid)end end
a.nav,a.err={},nil
a.screen=a.Story and a.Story.pending and'story'or'place'return true
end)end
end,
[25]=function(F,N,Z,b,a,u,_,x,bQ,fs,D,Y)
return function(f,i)local bj=u.S(a.hero)==i.cid
local bD={}local function bK(o,a5)bD[#bD+1]={o,a5}end
bK(b('ıLPœ¡ ›2 F$3'),function()if not bj then a.err=i.n..b(' ¡MÂeC')..u.title(u.Cities()[i.cid])..'.';return end
if i.day==Y()then a.err=b('˜ŒXPiÏC”RALP∆Ù');return end
if f.cash<3 then a.err=b('¯ $3.');return end
if not a.Week.spend(120)then return end
F.tx(function()f.cash=f.cash-3;i.day,i.seen=Y(),Y();i.love=_(i.love+5,0,100);f.mood=_((f.mood or 60)+8,0,100);f.stress=D(0,(f.stress or 0)-10)end)
a.err=b('–• . –ë +5.')end)bK(bj and b('¿XHÌ›$8FNPW=Rˆ')or b('¿rE‘ﬁZ ›$8'),function()if(i.gift or-9)>Y()-7 then a.err=b('¿XHÌÏCÓWB—ç€W=RÙ');return end
if f.cash<8 then a.err=b('¯ $8.');return end
F.tx(function()f.cash=f.cash-8;i.gift,i.seen=Y(),Y();i.love=_(i.love+8,0,100)end)a.err=b('–ë +8.')end)if i.st==1 then
bK(b('–ñﬂ∆'),function()
if not bj or not bQ()then a.err=b('¯Ïÿ~¡P XZ eÙ');return end
if f.housing=='rent'and Z.lease and Z.lease.kind=='dorm'then a.err=b('ı wˇTAœ¡WCKR⁄.');return end
if i.love<60 then a.err=b('–†d:WÏo“‡I60.');return end
F.tx(function()i.st=2;i.love=_(i.love+6,0,100);a.log(b('˜'),i.n..b(']LI¡P∆Ù'))end)end)
else
if not bj and bQ()then
bK(b('¿»L»ˆﬁ'),function()if i.love<50 then a.err=b('¯Ïo“‡I50.');return end
if f.cash<15 then a.err=b('¿L’ DM$15.');return end
F.tx(function()f.cash=f.cash-15;i.cid=u.S(a.hero);i.love=i.love-5;i.seen=Y();a.log(b('˜'),b('˜s[LJBÂe ')..u.title(u.Cities()[i.cid])..'.')end)end)end
if(i.f and true or false)~=(f.sex==2)then
bK(N.due and b('–ñ¡ ¡')or N.want and b('–•& ¡S]ﬁ')or b('–•& ¡S:WV'),function()if N.due then a.err=b('˙DJŸI=R]')..D(1,x((N.due-Y())/7));return end
F.tx(function()N.want=not N.want end)end)end
end
bK(b('–†fDQÃ'),function()a.confirm(b('–†fDQÃ?'),b('ıLƒI—çt RG˝VA‡ƒÃ^Pj.'),function()F.tx(function()fs(b('NDJr.'))end);a.screen='family'end,b('–†fDQÃ'))
end)return bD
end
end,
[26]=function(F,N,b,eK,a_,I,a,u,cM,_,aS,x,fh,bQ,D,H,Y,fE)
return function()local f=a.person
a.header(b('˜'),N.gen>1 and b('KYOC')..N.gen or nil)local c,i=72,N.p
if i then
a.card(8,c,88,94);a.Face.who(11,c+5,0.8,{name=i.n,fem=i.f or false,age=cM(i),cid=i.cid},i.love>=70 and 1 or i.love<30 and 2 or nil)
a.bold(106,c+4,i.n..', '..cM(i),360,22)a.text(106,c+34,I(eK[i.st]),360,17)a.text(106,c+60,b('–ë“‡I')..i.love,130,17);a.box(240,c+64,226,12);a.ink(242,c+66,x(222*_(i.love,0,100)/100),8)c=c+102
for G,q in ipairs(fE(f,i))do a.btn(8,c,464,48,q[1],q[2]);c=c+54 end
else
c=a.wrap(b('¿iKËVG˛BULC‡ 45FÂNUpC RUZ‘T[˚¿»oﬁO¸.'),c,444,24)+8
end
a.line(14,c+2,466,c+2);c=c+10
local r=#N.kids
local fG=D(1,x((570-c)/56))local j,n=a.pager(650,r,H(fG,5))for w=j,n do
local e=N.kids[w]a.card(8,c,464,50,function()N.sel=w;a.screen='kid'end)a.Face.draw(12,c+2,0.41,a.Face.kid(e),N.kidAge(e))a.bold(62,c+13,e.n..', '..N.kidAge(e),146,20)
a.text(210,c+15,e.away and b('¡M&Rd')or b(''),130,16)a.box(346,c+18,90,12);a.ink(348,c+20,x(86*e.bond/100),8)a.bold(446,c+8,'‚Ä∫',22,28)c=c+56
end
local bC={}for G,e in ipairs(N.kin)do bC[#bC+1]=e.n..' ('..cM(e)..')'end
if r==0 then c=a.wrap(#bC>0 and b('–†XTR]')..table.concat(bC,', ')..'.'or b('–†XTR*ÏCV.'),c,444,22)+4 end
local o=u.city(a.hero)if o and(o.class or 1)>=2 and r<5 and(bQ()and(f.housing=='own'or(i and i.st>=2)))then
a.btn(8,H(c,592),464,50,b('ı⁄I¡Ëuhˆ·'),function()if N.adoptDay and Y()-N.adoptDay<30 then a.err=b('ıuhˆMUM≈ˇCNBÂy˘.');return end
local h=aS(2)==1
F.tx(function()N.adoptDay=Y();a_.push('adopt',{n=fh(h,aS(8)),f=h,m=3+aS(6)})end)
if a_.q[1]then a.screen='scene'end
end)end
a.bottom(a.go('deals'))end
end,
[27]=function(F,cJ,N,aA,b,I,a,_,x,bQ,D,H,Y)
return function()local f,e=a.person,N.kids[N.sel]
if not e then a.screen='family';return end
local j=N.kidAge(e)a.header(e.n..', '..j,(e.f and b('H~fI')or b(' '))..string.format('%02d.%02d.%d',e.d or 1,e.m or 1,e.by))a.card(8,68,116,128);a.Face.draw(12,74,1.08,a.Face.kid(e),j,e.bond>=60 and 1 or e.bond<25 and 2 or nil)
a.text(136,74,b('–ë“‡I')..e.bond..'/100',330,18);a.box(136,100,330,12);a.ink(138,102,x(326*_(e.bond,0,100)/100),8)local c=a.wrapAt((j<7 and b('¿Ë¡ O]SF∆O˘FU.')or b('–£¡: ')..I(cJ[e.edu or 1])..'.')
..(e.craft and' '..b('–¢ zR]')..aA.craftName(e.craft)..'.'or'')..b(' –ïÚ…BIq√TÃFÿ”Yﬂ« B—ç€ERUS.'),136,124,330,24)+16
c=D(c,212)if e.away then
a.btn(8,c,464,62,b('¯r»rE›30 '),function()if(e.day or-9)>Y()-7 then a.err=b('¿rEÏCu.');return end
if not a.Week.spend(30)then return end
F.tx(function()e.day=Y();e.bond=_(e.bond+4,0,100)end)
a.err=b('–ë +4.')end)else
local function er(fx,dQ,a5)return function()if not bQ()then a.err=b('˝VAZFB÷PzeÙ');return end
if e.day==Y()then a.err=b('¯BŒX[QT:^»KN.');return end
if f.energy<dQ+5 then a.err=b('¯CQ XHD.');return end
if not a.Week.spend(fx)then return end
F.tx(function()e.day=Y();f.energy=f.energy-dQ;a5()end)end
end
a.btn(8,c,464,62,j<10 and b('–ò ¬∑ 1 ')or b('¿⁄IAKUpﬂ›1 '),er(60,4,function()e.bond=_(e.bond+4,0,100);f.stress=D(0,(f.stress or 0)-8);f.mood=_((f.mood or 60)+6,0,100);a.err=b('–ë +4,  -8.')end))
if j>=8 then
a.btn(8,c+70,464,62,b('–£ﬂœs sy ›2 '),er(120,10,function()local bV,ca=8,0
for m,Q in pairs(f.crafts or{})do if Q>ca then bV,ca=m,Q end end
if e.craft~=bV then e.craft,e.lv=bV,0 end
e.lv=H(D(5,x(ca*0.7)),(e.lv or 0)+1);e.bond=_(e.bond+2,0,100)
a.err=aA.craftName(bV)..': '..e.lv..'/100'end))end
end
a.bottom(a.go('family'))end
end,
[28]=function(cJ,N,aA,b,I,a)
return function()local f=a.person
if not f or f.alive then a.screen='place';return end
a.header(b('˛t”YT'))local c=a.wrap(b('˝ZFREAˇA‡ƒÃ^sF@AB÷VZ‘e €G˝YFYdDIA∆EoN&CM∆CuH*ˆG–ïÚ¡dÌJF”MXFKËsWCrKO[16.'),92,444,26)+14
for r,w in ipairs(N.heirs())do
if r<=5 then
local e=N.kids[w]a.card(8,c,464,70,function()N.continueAs(w)end)a.bold(20,c+9,e.n..', '..N.kidAge(e),400,22)a.text(20,c+40,I(cJ[e.edu or 1])..(e.craft and' ¬∑ '..aA.craftName(e.craft)or'')..b(' ›“‡I')..e.bond,410,17)
a.bold(446,c+18,'‚Ä∫',22,28)c=c+78
end
end
a.btn(8,706,464,58,b('¯'),a.go('bio_end'))end
end,
[29]=function(eD,eE)
return function(s)local q,aj=s.r,s.up
for G,e in ipairs({'bath','garage'})do
if aj[e]then
aj[e]=nil
local r,W=0,nil
for G,h in ipairs(q)do r=r+#h end
for m,Q in ipairs(q[1])do if Q=='empty'then W=m end end
if not W and r<eD and#q[1]<eE then W=#q[1]+1 end
if not W then for G,dh in ipairs({'living','kitchen','nursery','bed','books','gym','office','rent','dorm'})do for m,Q in ipairs(q[1])do if Q==dh then W=W or m end end end end
if W then q[1][W]=e end
end
end
end
end,
[30]=function(a,ec)
return function(s,a9)if s.r then if s.up and(s.up.bath or s.up.garage)then ec(s)end;return s.r end
local by=a.Market
a9=a9 or s.tp and by and by.HOMES[s.tp]and by.HOMES[s.tp][8][1]or{2,1}local aP,q={},{}for h,r in ipairs(a9)do q[h]={};for m=1,r do q[h][m]='empty';aP[#aP+1]={h,m}end end
local aj=s.up or{}local function a4(ag)for G,ee in ipairs({'empty','living','kitchen','bed'})do
if ee=='bed'and ag=='rent'then return end
for G,f in ipairs(aP)do if q[f[1]][f[2]]==ee then q[f[1]][f[2]]=ag;return end end
end
end
if#aP>1 then q[#q][#q[#q]]='bed';a4('kitchen');if#aP>2 then a4('living')end else q[1][1]='bed'end
for G,e in ipairs({'work','books','nursery','lodger'})do if aj[e]then a4(e=='lodger'and'rent'or e);aj[e]=nil end end
if aj.beds then for G,f in ipairs(aP)do q[f[1]][f[2]]='dorm'end;aj.beds=nil end
if s.mode=='beds'then s.mode='rooms'end
s.r=q
if s.up and(s.up.bath or s.up.garage)then ec(s)end
return q
end
end,
[31]=function(aG,Z,b_,D,R)
return function(s,o)if not o or o.ghost then return 0 end
local aj,M=s.up or{},{}
for G,h in ipairs(aG.rooms(s))do for G,e in ipairs(h)do
if b_[e]then
local Q=b_[e]if e=='shop'then Q=Q*(0.6+0.2*(o.class or 1))elseif e=='plant'then Q=Q*(aj.power and 1.2 or 0.8)else Q=Q*(aj.furn and 1.2 or 1)end
M[#M+1]=Q
end
end end
table.sort(M,function(j,n)return j>n end)
local aM=0
for e,Q in ipairs(M)do aM=aM+Q*(e>6 and 0.7 or 1)end
if aM==0 then return 0 end
return D(1,R((Z.weeklyRoomRent(o)or 6)*aM*(0.5+0.06*s.cond)*(1+(aj.pipes and 0.12 or 0)+(aj.power and 0.08 or 0)+(aj.stove and 0.05 or 0))))end
end,
[32]=function(F,aG,b,b_,eI,a,_,fN)
return function(s,h,m,ag)local P,E=aG.rooms(s)[h],eI[ag]if not P or not P[m]or not E or P[m]==ag then return false end
if E[7]and not a.Market.hasYard(s)then a.err=b('ı …C—çt≈KDHT:WÏ@^œ*Z.');return false end
if E[6]and a.year<E[6]then a.err=b('–≠€Eˇ¡WChJG¿XTCE')..E[6]..b(' .');return false end
if E[5]and h>1 then a.err=b('–≠tÿ„EoLZ —ç·Ù');return false end
if b_[ag]and not b_[P[m]]and not s.tenant and s==aG.here()and aG.ownRooms(s)<=1 then a.err=b('–≠tK=[ZQFC¡C÷^j.');return false end
if not fN(s,E[3])then return false end
return F.tx(function()
local f=a.person
f.cash=f.cash-E[3];P[m]=ag
f.mood=_((f.mood or 60)+3,0,100)return true
end)end
end,
[33]=function(F,aG,b,eN,a,_,c1)
return function(w)local as,f=eN[w],a.person
local s,g=aG.target()
if not s or c1(s,as[1])then return false end
if as[5]and a.year<as[5]then a.err=b('–≠€Eˇ¡WChJG¿XTCE')..as[5]..b(' .');return false end
if s.cond<4 then a.err=b('˜+JBsÈ:^‡OCZBOC4.');return false end
if f.cash<as[3]then a.err=b('¯CQ ')..a.dollars(as[3]-f.cash);return false end
return F.tx(function()f.cash=f.cash-as[3]s.up=s.up or{};s.up[as[1]]=1
f.mood=_((f.mood or 60)+8,0,100)a.log(b('˝'),aG.upName(as,g)..b(': .'))
return true
end)end
end,
[34]=function(F,aA,aG,b,a,aS,x,c1,fX)
return function()local f=a.person
local s=aG.here()if not c1(s,'work')then return false end
if aG.workDay==a.elapsed then a.err=b('¯BŒXPLD^wX@WCV]&.');return false end
if f.energy<20 then a.err=b('¯CQ XHD.');return false end
if not a.Week.spend(180)then return false end
return F.tx(function()local m,ca=fX(f)local bs=2+x(ca/12)+aS(2)aG.workDay=a.elapsed
f.energy=f.energy-15;f.cash=f.cash+bs
aA.gainCraft(f,m,1)a.err=aA.craftName(m)..': +$'..bs..b(',  +1')
return true
end)end
end,
[35]=function(Z,z,a,u,d2,di,ar,fT,bW)
return function(g)local ai,dK=di(g),{}local o=u.Cities()[g]if not o or o.ghost then return end
for G,h in ipairs(a.Biz and a.Biz.firms or{})do
if h.cid==g and not h.at and(h.acqK or 0)>0 then
h.at=true
local w,af=fT(g,h)if w and w~=af then if af then ai[af]=nil end;ai[w]={k='firm',f=h.id};bW()end
end
end
local aq=z.plan(g)local b5=false
local function cD(M,l)for G,bv in ipairs({'free','field','wood','ruin','house'})do
for G,w in ipairs(M)do
if aq[w]and aq[w].t==bv and not ai[w]then ai[w]=l;b5=true;aq[w]={t='own',o=l};return w end
end
end
end
local aP
local function cN()if not aP then aP={};local p=ar(g,815,aq.n);for ad=0,aq.n-1 do aP[ad+1]=(p+ad*5-1)%aq.n+1 end end
return aP
end
for G,h in ipairs(a.Biz and a.Biz.firms or{})do
if h.cid==g then
dK[h.id]=true
local W,cf=nil,0
for w,l in pairs(ai)do if l.f==h.id then if l.k=='firm'then W=w elseif l.k=='shop'and not l.w then cf=cf+1 end end end
local i=not W and a.Block.want;if i and i[1]==g and ai[i[2]]and ai[i[2]].k=='lot'and not ai[i[2]].b then W=i[2];ai[W]={k='firm',f=h.id,c=ai[W].c};a.Block.want=nil;b5=true end
if not W then W=cD(cN(),{k='firm',f=h.id})end
if W and not a.Biz.retail(h)and not h.illegal then
while cf<(h.ext or h.level or 1)-(h.ext and 0 or 1)do
local M=d2(W)for w,l in pairs(ai)do if l.f==h.id and l.k=='shop'then for G,ad in ipairs(d2(w))do M[#M+1]=ad end end end
if not(cD(M,{k='shop',f=h.id})or cD(cN(),{k='shop',f=h.id}))then break end
cf=cf+1
end
end
end
end
local bk,bv=0,#Z.props(g)for w,l in pairs(ai)do
if l.f and not dK[l.f]then ai[w]=nil;b5=true
elseif l.k=='home'and not l.w then
if bk<bv then bk=bk+1 else ai[w]=nil;b5=true end
end
end
while bk<bv and cD(cN(),{k='home'})do bk=bk+1 end
if b5 then bW()end
end
end,
[36]=function(F,al,b,z,a,bo,Y,bW)
return function(g,e,as)local be=a.Politics
local k,cp=z.grade(g,e,as)if not bo(g)or cp or k>=9 then return false,b('–†sÈM≈ƒ@.')end
local aR=z.fixCost(g,e,k)local G,bc=be.ensureCityGov(g)if bc<aR then return false,b('ı Î≈')..a.dollars(bc)..'.'end
return F.tx(function()be.treasury[g]=bc-aR
z.fix[g]=z.fix[g]or{};z.fix[g][e..':'..as]=Y()be.changeApproval(g,2)al.refresh();bW()a.log(b('–ú—ç'),al.placeName(e)..b(']sÈMRÒF-')..a.dollars(aR)..b(' .'))
return true
end)end
end,
[37]=function(F,b,z,a,u,di,bW)
return function(g,w)local f,l=a.person,z.plan(g)[w]local aF=z.landPrice(g,w)if not aF then return false,b('–≠€MDWC”ﬁ¡Ã.')end
if f.cash<aF then return false,b('¯CQ ')..a.dollars(aF-f.cash)..'.'end
return F.tx(function()f.cash=f.cash-aF
di(g)[w]={k='lot',b=l.t~='free'and l.t or nil,c=aF}bW()a.log(b('–ó'),b('˛@ DP G')..u.title(u.Cities()[g])..', '..a.dollars(aF)..'.')return true
end)
end
end,
[38]=function(dA,b,aZ,I,a,u)
return function(g,aq,E)local bg,bE=a.TownArt,{}local dI,eY={},nil
if g==u.S(a.hero)and a.Owner then dI,eY=a.Owner.notice(g)end
for r=1,aZ do
local l=aq[(E-1)*aZ+r]if l.t=='own'then
local i=l.o
local p=tonumber(i.s)or i.s
local aQ=i.w and(i.k=='raze'and b(' ')or b('DHË'))..i.w or i.k=='m'and I(dA[p]or{'˝'})or({lot=b(''),firm=b(''),shop=b('˘'),store=b(''),rent=b(''),block=b('¡'),home=b(' ')})[i.k]
if aQ then bg.label(r,aQ,i.k~='m'and i.k~='clear')end
else
local e=l.t=='obj'and l.k or l.t
if dI[(E-1)*aZ+r]then bg.label(r,b(''),true)elseif bg.named(l,not bE[e])then bE[e]=true;bg.label(r,I(dA[e]))end
end
end
end
end,
[39]=function(b,aZ,I,z,a,u,_,e8,x,fo,bo,dv)
return function()local g,o,bj=dv()if not g then a.screen='map';return end
z.settle(g)local r=z.districts(o)
z.d=_(z.d or 1,1,r)local aq=z.plan(g)if not z.sel or x((z.sel-1)/aZ)+1~=z.d or not aq[z.sel]then z.sel=(z.d-1)*aZ+1;for w=(z.d-1)*aZ+1,z.d*aZ do if aq[w].t=='own'or aq[w].t=='hall'then z.sel=w;break end end end
a.header(u.title(o)..': '..b('◊ eﬁ'),(a.Past and a.Past.ruinText(g)and b('¿ŸC=]')..a.Past.ruinText(g)or b('¯TCoﬁOC~AD'))..(bj and''or b(' ¬∑PiJ√F„E&V')))
local t=x(464/(r+1))for e=1,r do
a.btn(8+(e-1)*t,68,t-4,42,a.Ward.name(g,e),function()z.d=e;z.sel=nil;z.mode=nil end)if e==z.d then a.ink(12+(e-1)*t,103,t-12,4)end
end
a.btn(8+r*t,68,t,42,b('˜'),function()a.Ward.show(g,z.d)end)
a.tabCount,a.tabActions=r,{}for e=1,r do a.tabActions[e]=function()z.d=e;z.sel=nil;z.mode=nil;a.filter=e end end
a.filter=z.d
local bg,br=a.TownArt,a.oy
a.oy=0
bg.draw(g,z.d,aq)bg.pick((z.sel-1)%aZ+1)fo(g,aq,z.d)a.hit(0,130,480,396,function(d,c)
local e=d and bg.touch(d,c)if e then z.sel=(z.d-1)*aZ+e;z.mode=nil end
end,'plan')a.oy=br
if z.mode=='city'and bo(g)then
local G,bc=a.Politics.ensureCityGov(g)a.bold(16,511,b('–ßtDH? ı Î≈')..a.dollars(bc),448,19)
local M,j,n=z.menu(g,0,6,635)for e=j,n do
local B=M[e]local v=a.Works.plan(g,z.sel,'build',tostring(B[1]),'city')a.btn(8+(e-j)%2*234,532+x((e-j)/2)*34,230,32,I(B[2])..' '..a.Purse.short(a.Works.usual(g,v)),function()local U,C=z.canCity(g,z.sel)
if U then a.Works.tender(v)else a.err=C or b('–ó .')end
end)end
a.bottom(a.go('place'));return
end
local dc,fW,b2=e8(g,z.sel,bj)a.bold(16,511,dc,448,21)a.wrap(fW,536,448,21,#b2>2 and 2 or 3)for e,j in ipairs(b2)do
local el=#b2>2
local fq=#b2%2==1 and e==#b2
a.btn(8+(e-1)%2*234,(el and 584 or 614)+x((e-1)/2)*50,fq and 464 or 230,el and 46 or 60,j[1],j[2])end
a.bottom(a.go(z.back or'place'))end
end,
[40]=function(al,b,z,a,u,bo,H,R,dv)
return function()local g,o,bj=dv()if not g then a.screen='map';return end
local E,be=o.d,a.Politics
a.header(b('˜: ')..u.title(o),bo(g)and b(' ')or b('—ç ')..al.mayor(o))a.tabs({b('–õˆ'),b('–ó'),b('˝')})local c=212
local function P(j,n)a.text(16,c,j,290,19);a.bold(300,c,tostring(n),168,19,true);c=c+31 end
local function aw(r)r=R(r or 0);local p=tostring(r);while true do local e;p,e=p:gsub('^(%-?%d+)(%d%d%d)','%1 %2');if e==0 then break end end;return p end
if o.ghost or not E then a.wrap(b('–óyIOt≈¡.'),212,444,26);a.bottom(a.go('town'));return end
if a.filter==1 then
P(b('–ñ'),aw(E.pop));P(b('˝'),aw(E.kids));P(b('ı'),aw(E.adults));P(b('˜'),aw(E.old))a.line(16,c,464,c);c=c+8
P(b('–†ˆ'),aw(E.work));P(b('–òˇ '),aw(E.seek));P(b('˜ÏMe‹DN'),aw(E.public));P(b('¯BDÕu=h⁄'),aw(E.private))
a.line(16,c,464,c);c=c+8
P(b('–ë'),aw(E.poor));P(b('˜=O*‡Q'),aw(E.middle));P(b('–ë'),aw(E.rich))a.line(16,c,464,c);c=c+8
P(b('–†X~ŸIALEBX'),aw(E.births)..' / '..aw(E.deaths));P(b('ı'),aw(a.Purse.doctors(g)));P(b('¿∆O*BX'),aw(E.crimes))
a.text(16,c+2,b('–ú˘ ')..E.care..b(' ›D&B')..E.clean..b(' ¬∑  ')..E.safe..b(' ¬∑zeA')..E.road,448,18)elseif a.filter==2 then
local M={}for e=1,23 do
local k=o.services and o.services[e]or o.business and o.business[e]
if k and k.count>0 then
local bn,d_,aM,B=11,1,0,0
for as=1,H(k.open,5)do local i=z.grade(g,e,as);aM=aM+i;B=B+1;if i<bn then bn,d_=i,as end end
M[#M+1]={k=e,n=k.count,o=k.open,low=bn,u=d_,avg=B>0 and R(aM/B)or 0}end
end
local j,n=a.pager(716,#M,8)
for i=j,n do
local C=M[i]a.card(8,c-4,464,58,function()local aq=z.plan(g)for w=1,aq.n do if aq[w].t=='obj'and aq[w].k==C.k and aq[w].u==C.u then z.show(g,w);return end end
a.err=b('¯B◊≈—ç€EﬁOWV.')end)
a.bold(18,c+2,al.placeName(C.k),290,19)a.bold(316,c+2,C.o..(C.n>C.o and b('  ')..C.n or''),120,19,true)a.text(18,c+28,C.avg>0 and(b('‡OC^=s ')..C.avg..'/10'..(C.low<5 and b(' ¬∑  ')..C.low..b('Fƒ@ sÈ')or''))or b(''),440,16)
a.bold(446,c+8,'‚Ä∫',22,26)c=c+62
end
else
local h=be.flow(g)local bF=a.Purse.short
P(b('–†ˆ'),aw(h.work));P(b('˜=[qQ'),a.dollars(h.wage)..b('/'));P(b('ıCqQiB=Rˆ'),bF(h.pay))
P(b('¿'),aw(o.firms));P(b('–òP«ËB=Rˆ'),bF(h.sales))for G,e in ipairs({19,20,21,13})do local k=o.business and o.business[e];if k then P('  '..al.placeName(e)..' ¬∑ '..k.open,bF(k.sales/be.YEAR))end end
a.line(16,c,464,c);c=c+8
if bo(g)or a.Jobs and a.Jobs.current and a.Jobs.current.cid==g and a.Jobs.current.craftId==16 then
local fV,bc,eS=be.ensureCityGov(g)local fP,dp,fA=be.cityBudgetNumbers(g)P(b('˛oeﬁ'),bF(bc));P(b('–ú∆ÕWJ'),fV..'%');P(b('˜piB=Rˆ'),bF(fP));P(b('–†fXiB=Rˆ'),bF(dp))
P(b('–ò€W=R'),bF(fA));P(b('˙'),eS..'%')a.btn(8,c+4,464,48,b('˙ÀB@AAÀB'),function()a.Purse.go('flow')end)else a.wrap(b('˛ƒ‹@=RÕCNXPM„E—ç‹ÏˇCN.'),c+4,444,24)end
end
a.bottom(a.go('town'))end
end,
[41]=function(av,b,z,a,u,eP)
return function()a.header(b('–ú '),b('¯TFwiVIoS'))a.tabs({b('–ó  '),b('–ì  ')})local M={}for g,o in ipairs(u.Cities())do
if a.filter==1 then
local ds=z.tags(g)if#ds>0 then M[#M+1]={hex=o.cells[1],cid=g,name=u.title(o),sub=table.concat(ds,', '),key=-#ds}end
elseif av.seenDay[g]and av.visited[g]then
M[#M+1]={hex=o.cells[1],cid=g,name=u.title(o),sub=b('K=O*N ')..eP(av.seenDay[g]),key=-av.seenDay[g]}
end
end
if a.filter==1 then
for G,Q in ipairs(a.Transit and a.Transit.vehicles or{})do
if not u.S(Q.hex)then M[#M+1]={hex=Q.hex,name=a.Transit.name(Q),sub=b('DMze]')..u.name(Q.hex),key=0}end
end
end
table.sort(M,function(j,n)if j.key==n.key then return j.hex<n.hex end;return j.key<n.key end)
if#M==0 then a.wrap(b('¿ËOCOŒE…ŒG˝ZFN&FqX‹oK⁄[yIj.'),216,444,26)end
local j,n=a.pager(716,#M,6)for e=j,n do
local C=M[e]local c=208+(e-j)*83
local W=C.hex==a.hero or C.cid and C.cid==u.S(a.hero)a.card(8,c,464,77);a.hit(8,c,W and 464 or 334,77,function()a.sel,a.center,a.layerKey=C.hex,C.hex,nil;a.screen='map'end)a.bold(18,c+7,C.name,310,21)a.wrap(C.sub,c+34,310,19,2)
if W then a.text(344,c+26,b(' '),120,18,true)else a.btn(344,c+10,122,56,b('¿'),function()a.sel,a.center,a.layerKey=C.hex,C.hex,nil
if C.cid and u.S(a.hero)then a.open('transit',1)else a.screen='trip'end
end)end
end
a.bottom(a.go('map'))end
end,
[42]=function(ab,cS,b7,c_,ba,an)
return function(p,m,ax,f5)if ax>=3 and f5>=1958 and p%5==0 then ba(0.2,0.24,0.8,0.56,54,8,7);an(0.84,0.8,12);an(0.5,0.86,13);return 56
elseif ax>=3 and p%5<=1 or ax==2 and p%6==0 then
ba(0.14,0.2,0.84,0.5,32,4,8);an(0.3,0.76,13);an(0.62,0.8,14);ab.car(0.5,0.95,true);return 36
elseif ax>=2 and p%5==2 then
for e=2,0,-1 do b7(0.12+e*0.25,0.22,0.23,0.4,16,10,'v',2)end
an(0.36,0.84,10);an(0.74,0.86,11);return 30
elseif p%5==3 then
an(0.84,0.72,15);b7(0.16,0.2,0.5,0.42,13,11,p%2==0 and'u'or'v',3);cS(0.14,0.72,0.56,0.9,7);return 30
elseif p%5==4 then
b7(0.52,0.5,0.34,0.32,9,9,'u',2);b7(0.14,0.16,0.34,0.34,10,9,'v',1);an(0.8,0.26,14);an(0.24,0.78,12);return 28
end
an(0.18,0.8,13);b7(0.28,0.24,0.5,0.4,12,11,'u',3);c_(0.1,0.12,0.92,0.92);return 28
end
end,
[43]=function(ab,J,e4,aK)
return function(p)local function cH(aY,bY,cE,cF,r,e7)local o,B={aY,bY,0},{}for e=0,r do local i=e/r;local dy=e%2==0 and 15-(p+e)%3*3 or 5+(p+e)%4*2;for G,t in ipairs({aY+(cE-aY)*i,bY+(cF-bY)*i,dy})do o[#o+1]=t end end
for G,t in ipairs({cE,cF,0,aY,bY,0})do o[#o+1]=t end
aK(o)if e7 then local j,n,m,E={J(aY,bY,0)},{J(cE,cF,0)},{J(cE,cF,8)},{J(aY,bY,8)};ab.hatch(j[1],j[2],n[1],n[2],m[1],m[2],E[1],E[2],3)end
e4(o)end
for e=0,3 do local d,c=J(0.2+e*0.2,0.84+(e%2)*0.06,0);ab.path({d-4,c,d-1,c-4,d+3,c-3,d+5,c,d-4,c})end
cH(0.2,0.66,0.72,0.66,4);cH(0.72,0.66,0.72,0.2,3,true)aK({0.3,0.3,0,0.6,0.5,16});cH(0.2,0.2,0.2,0.62,3);cH(0.2,0.2,0.72,0.2,4)return 24
end
end,
[44]=function(a,cS,fk,D,H,ba,an,ch)
return function(s)local eb=s and a.Home and a.Home.shape and a.Home.shape(s)or{2}local h,t=#eb,0
for G,r in ipairs(eb)do t=D(t,r)end
local E=0.16+t*0.11
local c3=4+h*9
local aY=0.5-E/2
if s and a.Market and not a.Market.hasYard(s)then ba(0.18,0.2,0.8,0.56,36,4,7);an(0.4,0.8,12)
return 40 end
an(0.88,0.78,14);fk(aY,0.24,aY+E,0.62,c3,10);ch(aY,0.24,aY+E,0.62,0,c3,{nl=H(8,t+1),fl=h,wh=5});cS(0.16,0.74,0.6,0.9,7)return c3+14
end
end,
[45]=function(ab,bd,J,a,eW,cp,e6,dP,c_,dR,c0,aK,D,fz,ar,dk,ba,an,ch,eo,es,f4)
return function(g,o,w,l)local p=ar(g*43+w,841,1000)local ax=o.class or 1
if l.t=='obj'then local h=bd[l.k];local s=20;if not l.open then cp()end;if h then s=h(p,a.year,ax,not l.open)end;return s end
if l.t=='own'then
local i=l.o
if i.w and i.k=='raze'then aK({0.8,0.26,0,0.8,0.26,50,0.3,0.26,50,0.3,0.26,47,0.83,0.26,47,0.83,0.26,0});aK({0.4,0.26,47,0.4,0.26,26});return D(52,dk(p))end
if i.w then return f4()end
if i.k=='m'then local e=tonumber(i.s)or i.s;if e=='homes'or e=='social'then ba(0.12,0.5,0.86,0.74,26,3,8);ba(0.12,0.12,0.86,0.34,34,4,8);return 40 end;return(bd[e]or bd[20])(p,a.year,ax)end
if i.k=='firm'then
for G,h in ipairs(a.Biz.firms)do if h.id==i.f then local e=not a.Biz.retail(h)and 13 or h.fmt==1 and 21 or 19;return bd[e](p,a.year,ax,h.cond<=0 or h.conserved)end end
return eo(p)elseif i.k=='shop'then ab.smoke(0.8,0.3,40,7);e6(0.8,0.3,3,2,0,40);c0(0.1,0.16,0.4,0.84,13,9,'v');ch(0.1,0.16,0.4,0.84,0,13,{nl=2});c0(0.42,0.4,0.72,0.84,13,9,'v');ch(0.42,0.4,0.72,0.84,0,13,{nl=2});return 44
elseif i.k=='store'then c0(0.1,0.16,0.88,0.7,15,10,'u',4);aK({0.4,0.7,0,0.4,0.7,11,0.6,0.7,11,0.6,0.7,0,0.4,0.7,11});ch(0.1,0.16,0.88,0.7,0,15,{});ab.car(0.5,0.88,true);return 30
elseif i.k=='block'then local r=#i.g;ba(0.14,0.2,0.84,0.6,r*10+4,r,7,3);if math.abs(i.g[1][1])>=2 and math.abs(i.g[1][1])<=4 then eW(0.2,0.78,0.6,9)end;ab.car(0.5,0.92,true);return r*10+8
elseif i.k=='rent'then ba(0.14,0.2,0.84,0.6,38,4,8,3);an(0.4,0.86,12);return 42
elseif i.k=='home'then
return fz(a.Works.homeAt(g,w))end
local d,c=J(0.5,0.78,0);ab.path({d,c,d,c-12,d-9,c-12,d-9,c-20,d+9,c-20,d+9,c-12,d,c-12});ab.mark({d-9,c-20,d+9,c-20,d+9,c-12,d-9,c-12})c_(0.08,0.08,0.93,0.93)if i.b=='house'then return dP(p,4,ax,a.year)elseif i.b=='wood'then return es(p)elseif i.b=='ruin'then return dk(p)elseif i.b=='field'then return dR(p)
elseif i.b=='bld'and bd[i.bk]then cp();return bd[i.bk](p,a.year,ax,true)or 20 end
return 20
end
if bd[l.t]then return bd[l.t](p,a.year,ax)end
if l.t=='wood'then return es(p)elseif l.t=='field'then return dR(p)elseif l.t=='ruin'then return dk(p)elseif l.t=='house'then return dP(p,l.c or 5,ax,a.year)end
return eo(p)end
end,
[46]=function(dz,dB,dC,a2,bx,ab,bJ,cl,fb,aK,D,H,fD)
return function(g,o,E,aq)
ab.begin(0,cl,479,dz,a2,bx,dB,dC)local eh={}for aM=18,-8,-1 do
for w=D(-5,aM-11),H(11,aM+5)do
local ad=aM-w
local d,c=dB+(w-ad)*a2,dC+(w+ad+1)*bx
if d>-a2 and d<480+a2 and c>cl-bx and c<dz+bx+30 then
ab.at(w,ad)if w>=0 and w<bJ and ad>=0 and ad<bJ then
local r=(E-1)*bJ*bJ+ad*bJ+w+1
eh[ad*bJ+w+1]=fb(g,o,r,aq[r])or 10
aK({0.04,0.96,0,0.96,0.96,0,0.96,0.04,0,0.04,0.04,0,0.04,0.96,0})elseif not(ab.lod>1 and(w+ad)%2==0)then fD(g,o,E,w,ad)end
end
end
end
ab.at(0,0)if not o.ghost then
for e=0,3 do ab.car(0.6+(g*7+e*31)%50/10,({3,1,5,2})[e+1],true)end
for G,j in ipairs({2.96,3.04})do aK({j,6,0,j,11,0});aK({j,0,0,j,-6,0});aK({6,j,0,11,j,0});aK({0,j,0,-6,j,0})end
end
return ab.tidy(),eh
end
end,
[47]=function(cI,a2,bx,cl,a,x,D)
return function(r)local d,c=cI.spot(r)local s=cI.cache and cI.cache.tall[r]or 20
a.g:polyline({d-a2+3,c,d,c-bx+3,d+a2-3,c})for i=0,3 do a.g:polyline({d-a2+1+i,c,d,c+bx-1-i,d+a2-1-i,c})end
local bS=D(cl+24,c-s-4)local f,aT={},false
for e=0,16 do
local t=e<=7 and e or x((7.5*7.5-(e-9)*(e-9))^0.5+0.5)if e>7 then t=D(0,t)end
local j,n=d-t,d+t
if aT then j,n=n,j end;aT=not aT
f[#f+1]=j;f[#f+1]=bS-e;f[#f+1]=n;f[#f+1]=bS-e
end
a.cut(d-9,bS-18,19,13);a.g:polyline(f);a.cut(d-2,bS-12,5,5)end
end,
[48]=function(eC,K,z,a,aH,D,R)
return function(g,w,j,at,bs)local l=z.plan(g)[w]local ci=K.wage(g)local v={cid=g,i=w,a=j,key=at,pay=bs,mw=0,mat=0}if j=='raze'or j=='move'then
local aC=K.razeMan(l)if j=='raze'then v.mw,v.mat=aC,K.razeMat(g,aC)else v.mat=R(aC*ci*1.35);v.rmw=aC end
if l.t=='house'and bs=='city'then v.mat=v.mat+K.comp(g,w)end
end
if j=='build'or j=='move'then
local aC
if bs=='city'then aC=eC[tonumber(at)or at]or 20;v.mat=v.mat+K.buildMat(g,aC)if j=='build'then local q=K.razeMan(l);aC=aC+q;if l.t=='house'then v.mat=v.mat+K.comp(g,w)end end
else
local m=z.buildCost(g,at,z.firmNear(g,w))aC=D(4,R(m*0.52/ci));v.mat=R(m*0.35)end
v.mw=v.mw+aC
end
if j=='floor'then
local n=l.o
if n.add then v.mw=D(1,aH(n.add.mw or 1))else local m=a.Block.floorCost(g,n.g,n);v.mw,v.mat,v.c=D(4,R(m*0.52/ci)),R(m*0.35),m end
end
if j=='go'then v.mw=D(1,aH(l.o.mw or 1));v.mat=0 end
return v
end
end,
[49]=function(ew,K,aH,x,D,H,fB,Y,ar,R)
return function(v)local aE,ci,n={},K.wage(v.cid),x(Y()/14)local p,bi=v.cid*1000+v.i,K.k(v)local df=K.big(v)or 1
local aC,fv=v.mw/df,v.mat/df
for e=1,3 do
local function q(i,r)return ar(p+e*7,n*5+861+i,r)end
local r=e==1 and 1+q(1,3)or e==2 and 4+q(1,3)or 9+q(1,5)
r=H(r,D(e+1,aH(aC/(e==3 and 1.2 or 2))))if v.a=='floor'then r=H(r,D(e,aH(aC/(e==3 and 5 or 7))))end
local ep=D(1,aH(aC/r))local fu=e==1 and 7+q(2,8)or e==2 and 20+q(2,10)or 38+q(2,17)local aF=R(r*ep*ci*(e==1 and 0.9 or e==3 and 1.15 or 1)*(1+fu/100)+fv)
if bi>1 then aF=fB(aF*bi)end
aE[e]={name=ew[e][q(3,5)],n=r,pace=r*df,men=v.pay=='city'and R(r*D(1,bi/12))or R(r*D(1,bi/2)),weeks=ep,price=aF,first=aH(aF*0.4),k=e,late=e==1 and 48+q(4,17)or e==2 and 22+q(4,13)or 5+q(4,8),
scam=e==1 and 1+q(5,2)or e==2 and 1 or 0,early=e==1 and 0 or e==2 and 8+q(6,7)or 32+q(6,16)}end
return aE
end
end,
[50]=function(eu,al,K,z,u,x,D,R)
return function(g,w,e3)local l=z.plan(g)[w]local o=u.Cities()[g]local e=l.t=='obj'and l.k or l.t=='own'and l.o.k=='m'and(tonumber(l.o.s)or l.o.s)or l.t
if l.t=='house'then return 3+x((l.c or 5)*0.7)end
if e=='park'or e=='sq'then return 5+(o.class or 1)elseif e=='church'then return 14 elseif e=='homes'or e=='flat'or e=='social'then return 9 end
local j=eu[e]if not j then return l.t=='obj'and al.private(e)and 10 or 0 end
if l.t=='obj'and not l.open then return 1 end
local G,ft,dU,a6=K.loss(g,e)local az=a6-ft+dU-1
if l.t=='own'and a6==0 then az=dU-1 end
local r=az>=D(1,a6)and 1 or az>=1 and D(2,R(j[1]/(az+1)))or j[1]
return e3 and D(1,R(r*0.6))or r
end
end,
[51]=function(F,al,b,K,z,a,b8,Y,cz)
return function(g,w)local U,B=K.can(g,w,'close');if not U then return false,B end
local l=z.plan(g)[w]if l.t~='obj'then return false end
local at=b8(l)local bU=(K.gone[g]or{})[at]if not bU and not l.open then return false,b('–óyIA·ÌqÊ€:WCQ @Œ.')end
if bU and z.grade(g,l.k,l.u)<=1 then return false,b('–óﬁOCNJ~ŸG–¢LI„Ed.')end
local r=K.anger(g,w,true)return F.tx(function()if bU then cz(g,at,nil);a.Politics.changeApproval(g,2)else cz(g,at,Y());a.Politics.changeApproval(g,-r)end
al.refresh();z.touch()a.log(b('–ú—ç'),al.placeName(l.k)..(bU and b(':^UB&Ê€.')or b(']qÊ€FXwOC-')..r..'%.'))return true
end)end
end,
[52]=function(F,al,Z,b,K,I,z,a,aH,x,b8,D,H,ai,bs,bt,cz)
return function(v,S)local g,w=v.cid,v.i
local l=z.plan(g)[w]local q
local m=ai(g)[w]local aI=v.pay=='city'local h=not aI and(v.key=='shop'or v.key=='store')and z.firmNear(g,w)or nil
local bL=0
if v.a=='raze'then
if aI then local U,B=K.can(g,w,'raze');if not U then return false,B end;bL=(l.t=='ruin'or l.t=='wood'or l.t=='field')and 0 or K.anger(g,w)end
q={k='raze',to=aI and'clear'or'lot',c=m and m.c or nil,b=m and m.b or nil,bk=m and m.bk or nil}elseif v.a=='build'then
if aI then q={k='m',s=v.key};if l.t=='house'then bL=K.anger(g,w)end else q={k=v.key,f=h and h.id or nil,c=(m and m.c or 0)+K.usual(g,v)}end
elseif v.a=='move'then
local U,B=K.can(g,w,'move');if not U then return false,B end
local ad=z.site(g)if not ad then return false,b('˜wXd*sÚÂeC≈‡JŸ.')end
q={k='m',s=v.key,mv=w,rw=v.rmw}
w=ad
elseif v.a=='floor'then q=m and(m.add or{k='floor',c=v.c})else q=m end
if not q or v.a=='floor'and S.crew then return false end
local bS=aI and'c'or nil
local b4={py=q.py or bS,f=q.f or h and h.id}local aR=S.crew and v.mat or S.first
if bt(b4,g)<aR then return false,(b4.py=='c'and b('ı Î≈')..a.dollars(bt(b4,g))..b('Fƒÿ')or b('¯ '))..a.dollars(aR)..'.'end
local c2
if S.crew then
local aU
c2,aU=K.hands(g)if aI or not c2 or S.crew>aU then return false,b('˜wXÕ NWV.')end
end
return F.tx(function()bs(b4,g,aR)q.py=b4.py
q.mw=v.mw;q.st=nil
if S.crew then q.cw={f=c2.id,n=S.crew};q.ct=nil;q.w=K.crewWeeks(v.mw,S.crew)
else
local cd=S.price-S.first
q.cw=nil;q.w=S.weeks
q.ct={n=I(S.name),p=S.pace or S.n,r=cd,q=aH(cd/S.weeks),d=S.late,s=S.scam,e=S.early,t=S.weeks}end
if v.a=='raze'then
local at=b8(l)if at then cz(g,at,'x')end
if not aI and l.t=='own'then
local i=l.o
if i.k=='home'then local s=K.homeAt(g,w);if s then Z.removeProp(g,s)end
elseif i.k=='shop'then local C=K.firm(i.f);if C then a.Plant.rooms(C);C.ext=D(0,(C.ext or 1)-1);a.Plant.shrink(C);q.b=nil end end
end
end
if v.a=='floor'then m.add=q else ai(g)[w]=q end
if bL>0 then a.Politics.changeApproval(g,-bL)end
if aI and l.t=='obj'and al.private(l.k)then a.Mayor.susp=H(100,a.Mayor.susp+14)end
z.touch();al.refresh()local f2=q.k=='raze'and b('')or q.mv and b('L@Ÿ]')..a.lower(z.ownName(q))or z.ownName(q)
a.log(aI and b('–ú—ç')or b('˜'),b('¯: ')..f2..', '..(q.ct and q.ct.n or b(' '))..b('F=R]')..q.w..(bL>0 and b('G˙wOC-')..bL..'%'or'')..'.')
z.sel=w;z.d=x((w-1)/36)+1
return true
end)end
end,
[53]=function(b,I,z,a)
return function(v)
if v.a=='sec'then return b('¿hDHS')end
local l=z.plan(v.cid)[v.i]if v.a=='build'then return b('¿‡HT]')..(v.pay=='city'and I(z.MKEY[v.key][2])or({shop=b('˘'),store=b(''),home=b(''),rent=b('XÕ*Z')})[v.key]or a.Block.label(v.key))end
if v.a=='move'then return b('¿L@∆]')..z.nameOf(v.cid,v.i)end
if v.a=='floor'then return b('¯DHﬂ—ç·')end
if v.a=='go'then return b('˝‡Hﬂ+Q')end
if l.t=='own'and l.o.k=='lot'and l.o.b and l.o.b~='wood'then return(l.o.b=='house'and b('˜: ')or b('–†fDT]'))..a.lower(I(z.LAND[l.o.b]))end
return(l.t=='own'and l.o.b=='wood'or l.t=='wood')and b('ı«ﬂHˇ')or b('˜: ')..z.nameOf(v.cid,v.i)end
end,
[54]=function(b,K,I,z,a,ai,bt,ei)
return function()local v=K.job
if not v then a.screen='town';return end
local g=v.cid
local aI=v.pay=='city'
local d7=ai(g)[v.i]local fy=bt({py=aI and'c'or nil,f=v.fid or d7 and d7.f or(v.key=='shop'or v.key=='store')and(z.firmNear(g,v.i)or{}).id or nil},g)a.header(ei(v),(aI and b('ÂÎ≈')or b('  '))..a.dollars(fy)..b(' ¬∑  ')..a.dollars(K.wage(g))..b('/'))
local function aV(S)if v.a=='sec'then
local U,B=a.Plant.begin(v,S)if U then K.job=nil;a.screen='plant'else a.err=B or b('˜ .')end
return
end
local U,B=K.start(v,S)if U then K.job=nil;a.screen=v.a=='floor'and'block'or'town';z.cid=g;z.mode=nil else a.err=B or b('˜ .')end
end
local c=74
local ce=(v.a=='raze'or v.a=='build'and z.plan(g)[v.i].t=='house')and aI and K.anger(g,v.i)or 0
local ag=(z.plan(g)[v.i]or{}).t
if ag=='ruin'or ag=='wood'or ag=='field'then ce=0 end
for G,h in ipairs(K.offers(v))do
a.card(8,c,464,130)a.bold(18,c+7,I(h.name),440,20)a.text(18,c+35,b('ˆ ')..h.men..b(' ¬∑W=RI')..h.weeks..b(' ¬∑  ')..a.dollars(h.price),440,19)a.text(18,c+61,b('MQƒ]')..h.late..'%'..(h.early>0 and h.weeks>1 and b(' ›NCHS]')..h.early..'%'or''),440,17)
a.text(18,c+85,h.scam>0 and b('M”D')or b('≈KX~'),270,17)a.text(18,c+106,h.scam>0 and b(' : ')..h.scam..'%'or b(' '),270,17)a.btn(266,c+82,198,42,b('–ê ')..a.dollars(h.first),function()
a.confirm(ei(v)..'?',I(h.name)..b(':  ')..a.dollars(h.first)..b('^fF‡JdC')..a.dollars(h.price-h.first)..b(' DASˆW=Rˆ.')..(ce>0 and b(' ˙ -')..ce..'%.'or''),function()aV(h)end,b('¯'))
end)c=c+136
end
if v.a=='floor'then
a.wrap(b('–óﬁOC¡ —çts[N&VFÿ+Í d]X OCo⁄ˆ DFDI~˘U^—ä=VG¿&ZPLƒÃ.'),c+6,444,23,4)
elseif not aI then
local h,aU=K.hands(g)a.bold(16,c+4,b('˜ '),448,19)if h then
a.text(16,c+30,h.name..b(':^wXÿ')..aU..b(' ›QLJi')..a.dollars(v.mat),448,17)local d=8
for G,r in ipairs(aU>=100 and{20,60,100}or aU>=20 and{5,10,20}or{1,3,6})do
if r==1 or r<=aU then
a.btn(d,c+54,150,50,r..b(' . ¬∑ ')..K.crewWeeks(v.mw,r)..b(' '),function()aV({crew=r})end)d=d+157
end
end
a.wrap(b('–ñJUÒC¡MSÌwdFÿÂ˘WB—çA«ADÒ @G–õˆ*KZ ÿwﬂ~AÍƒ.'),c+112,444,20,3)
else a.wrap(b('˝[—ç€Eƒÿœ¡zREÂ—çZ eCAwXÕCNÙ'),c+30,444,21,2)end
else
a.wrap((ce>0 and b('–ìe≈=U„Õ]XwOC-')..ce..'%. 'or'')
..(v.a=='move'and b('˜+JBKDHMUFKZ CCˆAyMDHG–ìe OŒE≈KLV.')or v.key=='social'and(function()local j,n=K.social(g,v.i);return b('˛  ,   +')..j..b('%F‡⁄RÕCŸ=A&OM-')..n..'%.'end)()
or b('¯U‘U ÿ»SCC=RG–ïÚÂÎ≈≈ @ŒFN&BDÒV.')),c+6,444,22,5)end
a.bottom(a.go(v.a=='sec'and'plant'or v.a=='floor'and'block'or'town'))
end
end,
[55]=function(al,b,K,z,a,u,b8,bo)
return function()local g,w=z.cid or u.S(a.hero),z.sel
if not g or not w or not bo(g)then a.screen='town';return end
local l=z.plan(g)[w]local dc=z.nameOf(g,w)local G,bc,eQ=a.Politics.ensureCityGov(g)a.header(dc,b('Îo')..a.dollars(bc)..b(' ›XwOC')..eQ..'%')
local c=76
local function cb(c6,dq,a5)a.card(8,c,464,92,a5)a.bold(18,c+8,c6,436,21)a.wrap(dq,c+37,436,22,2)c=c+100
end
local function dt(a5)return function()local U,B=a5();if not U then a.err=B or b('˜ .')end end end
local U,bH=K.can(g,w,'raze')
if not U then a.wrap(bH or b('˜ —ç DZ e OŒER»≈V.'),84,444,25);a.bottom(a.go('town'));return end
local j=K.anger(g,w)local dh=l.t=='ruin'or l.t=='wood'or l.t=='field'local d6=K.plan(g,w,'raze',nil,'city')
local at=l.t=='obj'and tostring(l.k)or l.t=='own'and l.o.s or l.t
local bU=l.t=='obj'and K.gone[g]and K.gone[g][b8(l)]local dl=l.t=='obj'and al.private(l.k)if z.MKEY[at]and not dl then
local d1=K.plan(g,w,'move',at,'city')cb(b('¿L@∆A›YE')..a.dollars(K.usual(g,d1)),b('KDHﬂUCowXZ ∆FKZ^∆A—ç€; Ot≈wTÃ'),function()K.tender(d1)end)
end
if l.t=='obj'and not dl then
local k=z.grade(g,l.k,l.u)if l.open and k<9 then cb(b('˙sÈH»›')..a.dollars(z.fixCost(g,l.k,k)),b('‡OC')..k..b('/10,    4;  +2%'),dt(function()return z.repair(g,l.k,l.u)end))end
if bU then cb(b('˙ '),b('‡OC')..k..b('/10,  +2%;     '),dt(function()return K.close(g,w)end))elseif l.open then cb(b('‰ÊI›XwOC-')..K.anger(g,w,true)..'%',b('yQÿA—ç√ZMˆVFÿﬁOCh¡MÂ‹XBBBNJTÃ'),dt(function()return K.close(g,w)end))end
end
local fU=dh and b('Ot≈”')or b('XwOC-')..j..'%'local b3=dl and b(';   JUQÃF[ jVT')or l.t=='obj'and j>=5 and b('; j@P eCV')or l.t=='house'and b(';P ˘@PXM&DÕC~˘j')or''
cb(b('˜∆A›YE')..a.dollars(K.usual(g,d6)),fU..b3,function()K.tender(d6)end)a.wrap(b('–†Õ*K:^+JBKDHﬂj@FKZ^dTG˙wX[DÌÿqDHﬂs Xd.'),c+6,444,23,3)
a.bottom(a.go('town'))end
end,
[56]=function(ev,ao,a,u,dH,cT,D,H,ar,R)
return function(g)local o=u.Cities()[g]if not o or o.ghost then return{}end
local n,aE=cT(14),{}local co={}local ed=false
for G,m in ipairs(o.cells)do for E=1,6 do local r=u.near(m,E);if r and u.W(r)~=nil then ed=true end end end
for G,p in ipairs(ev)do
if a.year>=p[4]and a.year<=p[5]+22 and(p[2]~='boat'or ed)then co[#co+1]=p end
end
local r=3+H(3,o.class)local cg={}for e=1,r do
local p=co[ar(g*71+e,n+91,#co)]if p and not cg[p[1]]then
cg[p[1]]=true
local a1=a.year<=p[5]and ar(g*73+e,n+92,3)==1 and(p[2]~='car'or o.class>=2)
local bB=a1 and 10 or 1+ar(g*79+e,n+93,8)local ea=a1 and 10 or H(9,bB+ar(g*83+e,n+94,3)-1)local af=a.year>p[5]and 0.8 or 1
local aF=D(4,R(p[6]*(a1 and 1 or(0.16+0.065*ea))*af*(88+ar(g*89+e,n+95,27))/100))local at=g..':'..n..':'..p[1]
if not ao.sold[at]then aE[#aE+1]={s=p,new=a1,cond=bB,said=ea,price=aF,key=at,who=dH[ar(g+e*7,n+96,#dH)]}end
end
end
return aE
end
end,
[57]=function(F,b,ao,I,b0,a,x,D,Y)
return function(l)
local f=a.person
if f.cash<l.price then return false,b('¯CQ ')..a.dollars(l.price-f.cash)..'.'end
return F.tx(function()f.cash=f.cash-l.price
ao.sold[l.key]=Y()local cG=1
for G,Q in ipairs(b0.vehicles)do cG=D(cG,Q.id+1)end
b0.vehicles[#b0.vehicles+1]={id=cG,kind=l.s[2],hex=a.hero,cond=l.cond,fuel=l.s[2]=='car'and x(l.s[10]/(l.new and 1 or 3))or 0,m=l.s[1]}b0.activeVid=cG;b0.syncHere()a.log(b('¿'),I(l.s[3])..', '..a.dollars(l.price)..'.')
if l.said>l.cond then a.err=b('˝ZB÷OŸ:^‡OC≈')..l.said..b(',  ')..l.cond..'/10.'end
return true
end)end
end,
[58]=function(a,u,x)
return function(d,c,p)
local ak,br=u.Art,a.oy
c=c+br;a.oy=0
local am,e=p[1],p[2]local function bw(aJ,q)ak.stroke({aJ-q,c,aJ-x(q*0.7),c-x(q*0.7),aJ,c-q,aJ+x(q*0.7),c-x(q*0.7),aJ+q,c,aJ+x(q*0.7),c+x(q*0.7),aJ,c+q,aJ-x(q*0.7),c+x(q*0.7),aJ-q,c});ak.ink(aJ-1,c-1,3,3)end
if am==1 or am==9 then
bw(d+12,10);bw(d+46,10)ak.stroke({d+12,c,d+22,c-16,d+40,c-16,d+28,c,d+12,c,d+22,c-16,d+20,c-20,d+26,c-20,d+22,c-16,d+28,c,d+40,c-16,d+46,c,d+39,c-22,d+45,c-24})if am==9 then ak.ink(d+24,c-12,14,9);ak.ink(d+18,c-22,18,4)end
elseif e=='cart'then
bw(d+14,9);bw(d+46,9)ak.stroke({d+4,c-10,d+58,c-10,d+62,c-22,d+2,c-22,d+4,c-10,d+4,c-16,d+60,c-16})if am==4 then ak.stroke({d+4,c-22,d+6,c-38,d+20,c-43,d+44,c-43,d+58,c-38,d+60,c-22,d+44,c-22,d+44,c-43,d+20,c-43,d+20,c-22})elseif am==3 then ak.stroke({d+4,c-22,d+8,c-36,d+30,c-38,d+34,c-30,d+14,c-22})end
ak.stroke({d+60,c-14,d+74,c-12})elseif e=='boat'then
ak.stroke({d+2,c-8,d+70,c-8,d+60,c+4,d+12,c+4,d+2,c-8,d+12,c-4,d+66,c-4})if am==16 then ak.stroke({d+34,c-8,d+34,c-44,d+60,c-12,d+34,c-12,d+34,c-40,d+14,c-12,d+34,c-12})elseif am==17 then ak.stroke({d+24,c-8,d+28,c-20,d+46,c-20,d+50,c-8,d+37,c-8,d+37,c-20})end
ak.stroke({d-2,c+8,d+8,c+6,d+18,c+8,d+28,c+6,d+38,c+8,d+48,c+6,d+58,c+8,d+70,c+6})elseif am==8 or am==14 then
bw(d+14,8);bw(d+58,8)ak.stroke({d+2,c-5,d+2,c-30,d+42,c-30,d+42,c-5,d+2,c-5,d+2,c-22,d+42,c-22,d+42,c-14,d+2,c-14})ak.stroke({d+44,c-5,d+44,c-28,d+58,c-28,d+63,c-16,d+72,c-14,d+72,c-5,d+44,c-5});ak.stroke({d+48,c-17,d+48,c-24,d+56,c-24,d+59,c-17,d+48,c-17})
else
local bn=am==13 or am==10 or am==12
bw(d+15,8);bw(d+56,8)ak.stroke({d+2,c-4,d+2,c-15,d+14,c-18,d+20,c-(bn and 29 or 33),d+(bn and 42 or 46),c-(bn and 29 or 33),d+(bn and 52 or 48),c-18,d+70,c-14,d+72,c-4,d+2,c-4,d+2,c-10,d+72,c-10})ak.stroke({d+19,c-18,d+23,c-27,d+32,c-27,d+32,c-18,d+19,c-18});ak.stroke({d+35,c-18,d+35,c-27,d+42,c-27,d+46,c-18,d+35,c-18})
end
a.oy=br
end
end,
[59]=function(F,b,ao,I,a,u,e2,x,Y)
return function()local g,f=u.S(a.hero),a.person
local o=g and u.Cities()[g]if not o or o.ghost then a.screen='map';return end
a.header(b('–†dÌNK·'),b('˛¡ ')..a.dollars(f.cash)..b(' ›w—äO[@ˆ[NPzC=R'))
local M=ao.vehicles(g)if#M==0 then a.wrap(b('˜f OtOŒE≈”ﬁ¡G‰OCL’u«W=R.'),84,444,26)end
local j,n=a.pager(632,#M,4)for e=j,n do
local l=M[e]
local p,c=l.s,70+(e-j)*138
local cs=l.new or ao.sharp(f)or ao.seen[l.key]a.card(8,c,464,132)e2(20,c+56,p)a.bold(108,c+8,I(p[3]),240,20)a.bold(352,c+8,a.dollars(l.price),112,20,true)a.text(108,c+34,l.new and b(', 10/10')or cs and(b('”Í@]')..l.cond..'/10')or(b('EU o')..l.said..'/10'),250,17)
a.text(108,c+56,I(p[13])..(l.new and''or' ¬∑ '..I(l.who)),356,16)a.text(18,c+80,b(' +')..p[11]..b(' ')..(p[10]>0 and b(' ¬∑  ')..p[10]or''),216,16)a.text(18,c+102,b(' : ')..x(5/p[8]+0.5)..b('   '),216,16)
if not cs then
a.btn(236,c+80,112,46,b('˙ $3'),function()if f.cash<3 then a.err=b('¯ $3.');return end
F.tx(function()f.cash=f.cash-3;ao.seen[l.key]=Y()end)a.err=l.cond<l.said and b('–úO‘SJ YU:WBRC')..l.cond..'/10.'or b('–úOÌÁƒ]WC¡.')
end)end
a.btn(352,c+80,112,46,b('˛'),function()a.confirm(b('˛: ')..I(p[3])..'?',b('–¶ ')..a.dollars(l.price)..b('F‡OC')..(cs and l.cond or l.said)..'/10'..(cs and''or b('^EU +'))..b('. –£  ')..a.dollars(f.cash)..'.',function()
local U,B=ao.buyVehicle(l);if U then a.open('transit',2)else a.err=B end
end,b('˛'))end)end
a.bottom(a.go('transit'))end
end,
[60]=function(cK,Z,ao,u,cT,D,H,ar,R)
return function(g)local o=u.Cities()[g]local cn=o and not o.ghost and Z.homePrice(o)if not cn then return{}end
local n,aE,cg=cT(28),{},{}for e=1,3+H(3,o.class)do
local bX=ar(g*61+e,n+71,#cK)local em=ar(g*71+e,n+74,#cK[bX][8])local s=cK[bX]if o.class>=s[6]and not cg[bX]then
cg[bX]=true
local bB=1+ar(g*67+e,n+72,9)local at='h'..g..':'..n..':'..bX
if not ao.sold[at]then
local dj=0
for G,i in ipairs(s[8][em])do dj=dj+i end
aE[#aE+1]={tp=bX,h=s,shape=s[8][em],rooms=dj,cond=bB,key=at,price=D(20,R(cn*s[2]*(0.34+0.07*bB)*(90+ar(g+e,n+73,21))/100))}end
end
end
table.sort(aE,function(d,c)return d.price<c.price end)
return aE
end
end,
[61]=function(F,al,Z,b,ao,I,a,u,D,Y,R)
return function(g,l)local f,o=a.person,u.Cities()[g]if f.cash<l.price then return false,b('¯CQ ')..a.dollars(l.price-f.cash)..'.'end
return F.tx(function()f.cash=f.cash-l.price
local d8=R((al.monthlyRoomRent(o)or 40)*l.h[2])
local aj={}for e in pairs(l.h[5])do aj[e]=1 end
local a1={cond=l.cond,upkeep=D(4,R(d8*0.18)),tenant=false,rentRate=d8,tp=l.tp,f=l.h[2],up=aj}a.Home.rooms(a1,l.shape)for w,s in pairs(a.Owner.notice(g))do if s~=true and s.key==l.key then a1.at=w end end
a.estate=Z.addProp(g,a1)if a1.at then a.Town.own[g]=a.Town.own[g]or{};a.Town.own[g][a1.at]={k='home'};a.Town.touch()end
ao.sold[l.key]=Y()a.log(b('˝'),I(l.h[1])..', '..u.title(o)..b(']À@EB')..a.dollars(l.price)..'.')
return true
end)end
end,
[62]=function(b,ao,I,a,u,c4)
return function()local g,f=u.S(a.hero),a.person
local o=g and u.Cities()[g]if not o or o.ghost then a.screen='map';return end
a.header(b('–ñ~¡WB”ﬁ'),u.title(o)..b(' ›√R¡Ì')..a.dollars(f.cash)..b(' ¬∑WUCS*y˘'))
local M=ao.homes(g)if#M==0 then a.wrap(b('˜f OŒE≈”ﬁˆG‰OCL’ y˘.'),84,444,26)end
local j,n=a.pager(632,#M,4)for e=j,n do
local l=M[e]local c=70+(e-j)*138
a.card(8,c,464,132)
c4(14,c+84,l.shape,l.h[4])a.bold(104,c+8,I(l.h[1]),250,20)a.bold(356,c+8,a.dollars(l.price),108,20,true)a.text(104,c+34,b(' ')..l.rooms..(#l.shape>1 and b(', —ç ')..#l.shape or'')..b(' ¬∑^‡G')..l.cond..'/10'..(l.h[4]and b(' ¬∑ ')or''),356,17)
a.text(104,c+56,I(l.h[7]),356,16)local d={}for G,as in ipairs(a.Home and a.Home.UP or{})do if l.h[5][as[1]]then d[#d+1]=a.lower(a.Home.upName(as,g))end end
for G,as in ipairs(a.Home and a.Home.ROOMS or{})do if l.h[5][as[1]]then d[#d+1]=a.lower(I(as[2]))end end
a.text(18,c+94,#d>0 and b('ÏC∆]')..table.concat(d,', ')or l.cond<4 and b('ƒ@ „*sÈ')or'',326,16)
a.btn(352,c+80,112,46,b('˛'),function()a.confirm(b('˛: ')..I(l.h[1])..'?',b('–¶ ')..a.dollars(l.price)..b('F‡OC')..l.cond..b('/10. –£  ')..a.dollars(f.cash)..'.',function()
local U,B=ao.buyHome(g,l);if U then a.screen='estate'else a.err=B end
end,b('˛'))end)end
a.bottom(a.go('housing'))end
end,
[63]=function(F,Z,b,ao,eM,a,u,c4,D,R)
return function()local s,g=a.Home.target()if not s then a.screen=u.S(a.hero)and'housing'or'map';return end
local f,o=a.person,u.Cities()[g]
local aj=s.up or{}local dZ=s==Z.ownedHome[g]and f.housing=='own'a.header(ao.homeName(s),u.title(o)..b(' ¬∑^‡OC')..s.cond..'/10 ¬∑ '..eM(s.cond))a.card(8,72,464,96)c4(14,160,a.Home.shape(s),ao.hasYard(s))
a.text(116,82,b('˜XLOC$')..D(1,R(s.upkeep/4))..b('PW=Rˆ'),348,18)a.text(116,108,b('¿H»ÿB')..a.dollars(Z.homeValue(g,s)),348,18)a.bold(116,134,s.tenant and(s.cond>=3 and b('˝ $')..Z.rentIncome(s,o)..b('PW=Rˆ')or b('–ñ~˘UWV:WÏ@ sÈ'))or dZ and b('–ó  ¡')or b('¿'),348,19)
a.bold(16,182,b('˛ÌrKVÃ'),448,19)local function da(c,bq,c6,dq,a5)a.card(8,c,464,58,a5)if bq then a.box(11,c+3,458,52);a.box(12,c+4,456,50)end
a.bold(20,c+6,(bq and'‚óè 'or'')..c6,440,19)a.text(20,c+32,dq,440,16)end
da(210,dZ,b('–ñ  '),b(' : +75 ,  -8  '),function()if a.Home.ownRooms(s)==0 then a.err=b('ıCZQ^ﬁÕFjZ IŒG˙wXTC&[iXƒ.');return end
F.tx(function()Z.moveInto(g,s)end)end)da(274,s.tenant and s.mode==nil,b('˜ˆ '),'$'..Z.rentIncome(s,o,'family')..b('PW=RˆFd^K√Õ'),function()if s.cond<3 then a.err=b('˜+JBsÈ]&[i3/10.');return end
F.tx(function()s.tenant,s.mode=true,nil;Z.syncHousing()end)if f.housing=='none'then a.err=b('˜ﬁdG–¢LIj^jZWÏ@ Y]˚–ìC¸.')end
end)local cU=a.Home.roomIncome(s,o)da(338,s.tenant and s.mode~=nil,b('˜ﬁˆuEZQj'),cU>0 and('$'..cU..b('PW=RˆFZ+MK^ﬁ]')..a.Home.count(s,'rent')+a.Home.count(s,'dorm')+a.Home.count(s,'shop')+a.Home.count(s,'plant'))or b('+JB&=TCK —çtZQ'),function()
if s.cond<3 then a.err=b('˜+JBsÈ]&[i3/10.');return end
local function bq()F.tx(function()s.tenant,s.mode=true,'rooms';Z.syncHousing()end)end
if cU>0 then bq()else
local r,aF,aV=a.Home.allLet(s,'rent')
a.confirm(b('¿L=R»CZQiK^ﬁ?'),b('˛: ')..r..b(', ˘ ')..a.dollars(aF)..b('G¿EXd* ÿ@⁄IÂ˚˛ZQ¸.'),function()if aV()then bq()end end,b('¿L=RQ'))
end
end)a.btn(8,408,228,56,b('–† $')..Z.repairCost(g,s)..' (+1)',function()local m=Z.repairCost(g,s)if s.cond>=10 then a.err=b('ı¡P &“Z^‡O.');return end
if f.cash<m then a.err=b('¯CQ @Œ.');return end
F.tx(function()f.cash=f.cash-m;s.cond=s.cond+1;s.wear=0 end)end)a.btn(244,408,228,56,b('˛')..': '..a.Home.total(s),a.go('home_up'))if not aj.furn then a.btn(8,470,464,52,b('–ú  ˘ ¬∑ $22 ( +20%)'),function()a.Home.buildKey('furn')end)
else a.text(16,484,b('–ú  ˘ :  +20%.'),448,18)end
a.btn(8,530,464,52,b('¿H»B')..a.dollars(Z.homeValue(g,s)),function()local Q=Z.homeValue(g,s)a.confirm(b('¿?'),ao.homeName(s)..b('ÔiKTC')..a.dollars(Q)..b('ÔLƒIRÀWR.'),function()
F.tx(function()f.cash=f.cash+Q;Z.removeProp(g,s);a.estate=nil;a.log(b('˝'),ao.homeName(s)..', '..u.title(o)..b(']”ﬁÿB')..a.dollars(Q)..'.')end)a.open('housing',2)end,b('¿'))end)a.wrap(b('–óBSC~¡^ÍuLœELM$4WJBÂy˘G¿QBND¡M^‡OsF&OsFX*AVZ.'),594,444,22,4)
a.bottom(function()a.open('housing',2)end)end
end,
[64]=function(aa,A,bu,X)
return function(d,t,o,k,p,db)A({d+9,k-27,d+7,k-31,d+10,k-34,d+8,k-38})X(d+6,k-25,9,4);aa(d+2,k-20,17,20);X(d+6,k-12,9,7);A({d+4,k-16,d+17,k-16})if db and t>50 then aa(d+21,k-33,13,33);A({d+21,k-22,d+34,k-22});X(d+23,k-19,2,6);d,t=d+14,t-14 end
local i=d+24
if t>44 then A({i,k,i,k-13,i-2,k-13,d+t-3,k-13,d+t-3,k-14,i-2,k-14,i-2,k-13});A({d+t-6,k-13,d+t-6,k});bu(i+7,k-17,2);aa(i+13,k-19,4,5)end
local c=o+15
for e=0,2 do aa(d+t-8-e*7,c-6-e%2*2,4,6+e%2*2)end
A({d+t-26,c,d+t-2,c,d+t-2,c+1,d+t-26,c+1})
end
end,
[65]=function(a,x,aa,H,A,cc,fJ,bD,bT)
return function(d,t,o,k,p)if t>60 then
if a.year>=1955 then aa(d+t-17,k-20,15,12);aa(d+t-15,k-18,9,8);A({d+t-10,k-20,d+t-14,k-28,d+t-10,k-20,d+t-5,k-27})else aa(d+t-16,k-20,14,12);bD(d+t-14,k-18,10,8,2)end
A({d+t-15,k-8,d+t-15,k,d+t-15,k-8,d+t-4,k-8,d+t-4,k})
end
cc(d+16,k-2,true)local n=H(t-8,42)aa(d+2,k-14,5,12);aa(d+n-2,k-14,5,12);aa(d+7,k-9,n-9,6);bT(d+8,k-19,n-11,9,5);aa(d+7,k-20,n-9,12)A({d+4,k-2,d+4,k});A({d+n,k-2,d+n,k})fJ(d+x(t/2)-10,o+8,20,13)end
end,
[66]=function(x,aa,D,A,cc)
return function(d,t,o,k,p)
local n=t>52 and t-22 or t-4
if t>52 then cc(d+t-11,k-1,true);aa(d+t-17,k-10,12,9);A({d+t-18,k-10,d+t-18,k-22,d+t-15,k-22,d+t-15,k-10})end
local r=D(3,x((k-o-10)/13))for e=0,r-1 do
local c=k-2-e*13
local f,aT,i={},false,d+4
while i<d+n-2 do
local s=7+(i*7+e*5+p)%4
if(i+e)%11~=0 then for ad=0,1 do local j,C=c,c-s;if aT then j,C=C,j end;aT=not aT;f[#f+1]=i+ad;f[#f+1]=j;f[#f+1]=i+ad;f[#f+1]=C end end
i=i+3
end
A(f);A({d+2,c+1,d+n,c+1})end
A({d+2,k,d+2,k-r*13,d+n,k-r*13,d+n,k,d+n-1,k,d+n-1,k-r*13})end
end,
[67]=function(aa,H,A,X)
return function(d,t,o,k,p)
local n=H(t-4,48)X(d+8,k-22,10,5);A({d+13,k-22,d+13,k-27,d+9,k-27,d+17,k-27});aa(d+n-16,k-23,11,6)X(d+2,k-17,n,3);X(d+5,k-14,3,14);X(d+n-4,k-14,3,14);A({d+8,k-5,d+n-4,k-5})local c=o+10
A({d+6,c,d+20,c+4,d+20,c+9,d+18,c+7,d+16,c+8,d+14,c+6,d+12,c+7,d+10,c+5,d+8,c+5,d+6,c})
X(d+25,c,8,4);A({d+28,c+4,d+28,c+14,d+29,c+14,d+29,c+4});A({d+38,c,d+38,c+8,d+36,c+13,d+40,c+13,d+39,c+8,d+39,c})end
end,
[68]=function(a3,x,aa,H,A,X)
return function(d,t,o,k,p)local n=H(t-16,36)for e=0,5 do local i=d+3+e*n/5;A({i,k-4,i,k-20})end
A({d+2,k-20,d+3+n,k-20,d+3+n,k,d+3+n,k-4,d+2,k-4,d+2,k,d+2,k-20});X(d+5,k-9,n-4,4)
aa(d+t-9,k-7,7,7);aa(d+t-8,k-14,6,6);a3(d+t-14,k-3,3)local m=d+x(n/2)A({m,o,m,o+8,m-12,o+10,m-12,o+15,m-14,o+18,m-10,o+18,m-12,o+15,m-12,o+10,m,o+8,m,o+17,m-2,o+20,m+2,o+20,m,o+17,m,o+8,m+12,o+10,m+12,o+15,m+10,o+18,m+14,o+18,m+12,o+15})
end
end,
[69]=function(a3,x,aa,H,A,cc,X)
return function(d,t,o,k,p)A({d+9,k-25,d+9,o});A({d+11,k-25,d+11,o})for e=0,2 do a3(d+6+e*4,k-24-e%2*2,2)end
X(d+5,k-11,9,6);aa(d+2,k-21,16,21)for e=0,2 do local i=d+22+e*7;A({i,k-32,i+3,k-36,i,k-40,i+3,k-44,i,k-48})end
local n=H(t-24,44)local i=d+t-n
cc(i+n-12,k-23,true)X(i+x(n/2),k-23,n-x(n/2),3);X(i,k-11,n,3)A({i+n-2,k-20,i+n-2,k});A({i+x(n/2)+1,k-20,i+x(n/2)+1,k-11});A({i+2,k-8,i+2,k})
if t>52 then aa(i+5,k-18,9,7);A({i+5,k-15,i+14,k-15});A({i+9,k-18,i+6,k-25,i+9,k-18,i+9,k-27,i+9,k-18,i+13,k-25})end
end
end,
[70]=function(a3,x,aa,aW,H,A,bu,X)
return function(d,t,o,k,p)local n=H(t-4,66)local j=d+2
a3(j+x(n*0.22),k-5,5);a3(j+x(n*0.78),k-5,5)A({j+n*0.34,k-17,j+n*0.4,k-25,j+n*0.68,k-25,j+n*0.76,k-17});A({j+n*0.54,k-25,j+n*0.54,k-8})
X(j+n-3,k-14,3,3);A({j+n*0.46,k-13,j+n*0.5,k-13})A({j,k-7,j,k-15,j+4,k-17,j+n*0.3,k-18,j+n*0.38,k-27,j+n*0.7,k-27,j+n*0.8,k-18,j+n,k-16,j+n,k-7,j,k-7})aW({j,k-7,j,k-16,j+n*0.3,k-18,j+n*0.38,k-27,j+n*0.7,k-27,j+n*0.8,k-18,j+n,k-16,j+n,k-7})
bu(d+8,o+11,6);bu(d+8,o+11,3)local c=o+16
for e=0,2 do aa(d+t-9-e*8,c-8,6,8)end
A({d+t-28,c,d+t-2,c,d+t-2,c+1,d+t-28,c+1})end
end,
[71]=function(a,x,aa,aW,H,A,bu,bT,X)
return function(d,t,c,s,cy,bB)local aL=34
local j,n=d-9,d+t+9
local bl=H(x(t/2)-4,34)if bB>=3 and a.Home.lit then local f={};for i=0,3 do local aJ,e5,q=d+t-18+i*8,c-aL-14-i*5,2+i;for e=0,5 do f[#f+1]=aJ-q*math.cos(e*1.05);f[#f+1]=e5-q*math.sin(e*1.05)end end;A(f)end
aa(d+t-27,c-aL-10,12,4);bT(d+t-21,c-aL-6,5,22,2);aa(d+t-25,c-aL-6,8,24)bu(d+x(t/2),c-15,6);A({d+x(t/2)-6,c-15,d+x(t/2)+6,c-15,d+x(t/2),c-15,d+x(t/2),c-21,d+x(t/2),c-9});aW({d+x(t/2)-7,c-22,d+x(t/2)+7,c-22,d+x(t/2)+7,c-8,d+x(t/2)-7,c-8})
for e=0,4 do
local aN=c-3-e*7
local a7,d9=j+bl*(c-aN)/aL,n-bl*(c-aN)/aL
local f,i={a7,aN},a7+(e%2)*5
while i<d9-4 do f[#f+1]=i;f[#f+1]=aN;f[#f+1]=i;f[#f+1]=aN-4;f[#f+1]=i;f[#f+1]=aN;i=i+9 end
f[#f+1]=d9;f[#f+1]=aN
A(f)end
X(j-2,c-2,n-j+5,3)A({j,c,j+bl,c-aL,n-bl,c-aL,n,c});A({j+bl,c-aL-1,n-bl,c-aL-1})
aW({j,c,j+bl,c-aL,n-bl,c-aL,n,c})end
end,
[72]=function(L,ex,aG,ab,a,x,fp,c8,aW,H,A,fQ,bT,X,an)
return function(s,g,dS,bh)local q,bI,O,ac,au,dx=c8(s)local aj=s.up or{}local db=a.modernTown(g)and a.year>=1950
ab.begin(0,84,479,424,1,0,0,L)ab.at(0,0)local cy=x((s.rentRate or 7)*13+(s.tp or 0)*7)
if dS then dS(q,O,ac,au)end
for h=#q,1,-1 do
local ah=L-(h-1)*ac
local T=ah-ac
for m,e in ipairs(q[h])do
local d=au+(m-1)*O
local p=cy+h*5+m*3
if aj.power then if e~='nursery'and e~='shop'and e~='books'then fp(d+x(O/2)+(e=='living'and 24 or e=='office'and 22 or 0),T+4,3)end end
if s.cond<5 then local i=d+8+p*7%(O-24);A({i,T+4,i+5,T+12,i+1,T+18,i+7,T+27,i+4,T+34});A({i+5,T+12,i+11,T+15})end
ex[e](d+5,O-9,T+4,ah-5,p,db)if aj.stove and e~='kitchen'and e~='plant'and a.modernTown(g)and O>70 then bT(d+O-17,ah-14,11,8,2);A({d+O-17,ah-14,d+O-6,ah-14,d+O-6,ah-6,d+O-17,ah-6,d+O-17,ah-14})end
local f={}for i=0,x((O-8)/7)do local j=d+4+i*7;for G,Q in ipairs({j,ah-4,j+3,ah-1,j+3,ah-4})do f[#f+1]=Q end end
A(f)if bh then bh(d,T,O,ac,h,m)end
X(d-(m==1 and 2 or 1),T,m==1 and 5 or 3,ac)if m==#q[h]then X(d+O-2,T,5,ac)end
X(d-2,ah-1,O+5,3)
if h==#q or m>#q[h+1]then X(d-2,T-1,O+5,4)end
aW({d,T,d+O,T,d+O,ah,d,ah})end
local a8=q[h+1]and#q[h+1]or 0
if h<#q and#q[h]>a8 then
local j,n=au+a8*O+4,au+#q[h]*O
local f={}for i=0,x((n-j)/8)do local Q=j+i*8;for G,t in ipairs({Q,T-2,Q,T-13,H(n,Q+8),T-13,Q,T-13,Q,T-11,H(n,Q+8),T-11,Q,T-11,Q,T-2})do f[#f+1]=t end end
A(f)end
end
local fY=L-#q*ac
if dx then
aG.lit=true
fQ(au,#q[#q]*O,fY,0,cy,s.cond)if aj.garden then for e=0,11 do local d=70+e*31;A({d,L+14,d,L+9,d-4,L+6,d,L+9,d+4,L+6,d,L+9,d,L+5})end;A({60,L+15,420,L+15})end
if aj.garden then an(60,0,46);an(24,0,58)else an(30,0,60);an(54,0,40,true)end
an(452,0,64,true);an(430,0,44,true)if aj.power then A({400,L,400,L-150,402,L-150,402,L,402,L-142,390,L-142,413,L-142});A({413,L-142,440,L-132,479,L-136})end
A({30,128,36,120,46,121,52,114,64,116,70,122,80,122,84,128,30,128});A({396,108,401,104,406,108,411,104,416,108});A({424,118,428,115,432,118,436,115,440,118})else
local c=L-ac
for dT=0,4 do
local k=L-dT*ac
for e=0,9 do
local d=8+e*47
if k-ac>60 then
if(e*3+dT+cy)%4==0 then bT(d+12,k-ac+14,24,ac-34,3)end
A({d+24,k-20,d+24,k-ac+14,d+24,k-ac+26,d+12,k-ac+26,d+36,k-ac+26});A({d+12,k-ac+14,d+36,k-ac+14,d+36,k-20,d+12,k-20,d+12,k-ac+14});A({d+9,k-19,d+39,k-19})end
end
A({2,k,477,k});A({2,k-3,477,k-3})
end
A({2,L,2,84});A({477,L,477,84})end
A({0,L+1,479,L+1});A({0,L+2,479,L+2})ab.hatch(0,L+4,479,L+4,470,L+18,-9,L+18,9)return ab.tidy(16)end
end,
[73]=function(a,x,D,H)
return function(d,c,a9,dx)local br=a.oy
c=c+br;a.oy=0
local bI=0
for G,r in ipairs(a9)do bI=D(bI,r)end
local O,bz=H(20,x(80/bI)),H(18,x(46/#a9))if not dx then
a.box(d+8,c-62,68,62);for q=0,3 do for m=0,3 do if not(q==1 and m<#a9+bI-1)then a.box(d+15+m*15,c-56+q*15,8,9)else a.ink(d+15+m*15,c-56+q*15,8,9)end end end
a.oy=br;return
end
local au=d+42-x(bI*O/2)
for h,r in ipairs(a9)do
a.box(au,c-h*bz,r*O,bz+1)for m=1,r do if h==1 and m==1 then a.ink(au+x(O/2)-3,c-bz+5,6,bz-5)else a.ink(au+(m-1)*O+x(O/2)-3,c-h*bz+5,6,D(4,bz-10))end end
local a8=a9[h+1]or 0
if r>a8 then
local j,n,aN=au+a8*O-3,au+r*O+3,c-h*bz
local f,aT={},false
for e=0,a8==0 and 12 or 2 do local a7,q=j+e,n-e;if a7>q then break end;if aT then a7,q=q,a7 end;aT=not aT;f[#f+1]=a7;f[#f+1]=aN-e;f[#f+1]=q;f[#f+1]=aN-e end
if a.g.polyline then a.g:polyline(f)end
end
end
a.line(d,c,d+84,c)a.oy=br
end
end,
[74]=function(V,bZ,J,eL,a,_)
return function(h)if h.r then return h.r end
local r,q=_(h.level or 1,1,5),{{}}if h.fmt==9 then q={{'bread1','ware1','show'},{'wear1','shoes1','office'}}
elseif V.retail(h)then
local a4=eL[h.prof or 1]if a4=='tech'and a.year<1925 or h.fmt==1 and a4=='furn'then a4='ware'end
q[1][1]=a4.. 1
for G,E in ipairs(bZ)do if#q[1]<r and E[1]~=a4 and E[7]==1 then q[1][#q[1]+1]=E[1].. 1 end end
else for e=1,r do q[1][e]=({'a','b','c','a','b'})[e].. 1 end end
h.r=q
if not V.retail(h)then h.ext=h.ext or r-1 end
J.sync(h)return q
end
end,
[75]=function(V,aO,J,a,u,aH,D,H,R,bb)
return function(h)local q=J.rooms(h)local o=u.Cities()[h.cid]local ax=o and o.class or 1
if h.st and h.st.y==a.year and h.st.cl==ax then return h.st end
local E,dE=V.FORMATS[h.fmt],J.gears(h)local p={y=a.year,cl=ax,slots=0,cap=0,dem=0,val=0,n=0,kinds=0,wear=0,total=0}
local bE,cO={},{}for G,P in ipairs(q)do for G,C in ipairs(P)do
local e,k=bb(C)p.total=p.total+1
if J.works(e)then
local i,bO=dE[k]or dE[1],aO[e]p.n=p.n+1
bE[e]=(bE[e]or 0)+1
if bE[e]==1 then p.kinds=p.kinds+1 end
local aQ=E[5]*E[6]*i[2]p.slots=p.slots+D(1,aH(E[5]*i[1]))
p.cap=p.cap+aQ
local bv=aQ*i[4]*D(0.35,1-0.09*(p.n-1))*(bE[e]>1 and(bO and 0.6 or 0.9)or 1)if bO then bv=bv*bO[6]*(ax<bO[7]and 0.5 or 1)end
p.dem=p.dem+bv
p.val=p.val+aQ*(i[3]+(bO and bO[5]or 0))p.wear=p.wear+i[5]else cO[e]=(cO[e]or 0)+1 end
end end
local function j(e,B)return H(cO[e]or 0,B)end
p.val=R(p.val/D(1,p.cap))+(V.retail(h)and 0 or(p.kinds-1))+j('lab',2)p.dem=p.dem*(1+0.08*j('show',2)+0.05*j('dock',1))p.work=1+0.06*j('canteen',1)p.calm=1-0.33*j('canteen',1)p.wear=p.wear/D(1,p.n)*(j('fix',1)>0 and 0.5 or 1)
p.raw=1-0.05*j('store',2)p.del=j('dock',1)>0 and 0.5 or 1
p.power=j('power',1)>0
p.order=2*j('office',2)p.teams=V.retail(h)and aH(p.n/3)or p.n
p.keep=D(0,p.total-1)*D(1,R(E[11]*0.25))h.st=p
return p
end
end,
[76]=function(ak,aO,b,J,a,dp,bb)
return function(h,j,m,e)local P=J.rooms(h)[j]if not P or not P[m]or not(J.works(e)or ak[e])then return false end
local en=bb(P[m])if en==e then return false end
if aO[e]and aO[e][8]and a.year<aO[e][8]then a.err=b('–¢√Eˇ¡WC”ﬁˆG¿XTCE')..aO[e][8]..b(' .');return false end
if J.works(en)and not J.works(e)and J.stats(h).n<=1 then a.err=b('–≠tK=C∆FCREqNQ…V.');return false end
return dp(h,J.roomCost(h,e),function()P[m]=J.works(e)and e.. 1 or e end)
end
end,
[77]=function(F,V,b,J,I,a,cL,aH,bt)
return function(v,S)local h=cL.firm(v.fid)if not h or not h.b and not J.canAdd(h,v.fl)then return false end
local aR=S.crew and v.mat or S.first
if bt(h)<aR then return false,b('¯ ')..a.dollars(aR)..'.'end
if S.crew and S.crew>(h.workers or 0)-cL.away(h)then return false,b('˜wXÕ NWV.')end
return F.tx(function()V.payFrom(h,aR)
local l={k='shop',f=h.id,fl=v.fl,mw=v.mw}if S.crew then l.cw={f=h.id,n=S.crew};l.w=cL.crewWeeks(v.mw,S.crew)else local cd=S.price-S.first;l.w=S.weeks;l.ct={n=I(S.name),p=S.pace or S.n,r=cd,q=aH(cd/S.weeks),d=S.late,s=S.scam,e=S.early,t=S.weeks}end
h.b=l
a.log(b('˜'),h.name..b(':WQBhDHSF=R]')..l.w..'.')return true
end)end
end,
[78]=function(V,bZ,ey,J,eJ,fM,bb)
return function(h)local q=J.rooms(h)if J.total(h)>=J.limit(h)then return false end
local a6={}for G,P in ipairs(q)do for G,C in ipairs(P)do a6[bb(C)]=true end end
local e=not a6.a and'a'or not a6.b and'b'or not a6.c and'c'or'a'
if V.retail(h)then e='bread';for G,E in ipairs(bZ)do if not a6[E[1]]and E[7]==1 then e=E[1];break end end end
for j=1,ey do if j==#q+1 or q[j]and#q[j]<(j==1 and eJ or#q[j-1])then fM(h,j,e.. 1);return true end end
end
end,
[79]=function(x,aa,aW,D,H,A,bu,R,X)
return function(h,d,t,c,fK)if fK then
local r=D(1,R(t/45))
local p=t/r
local s=d+t-20
X(s,c-60,11,60);X(s-2,c-62,15,3)if h.cond>0 and not h.conserved then for e=0,2 do bu(s+10+e*9,c-66-e*5,4+e)end end
aW({s-2,c-62,s+13,c-62,s+13,c,s-2,c})for e=0,r-1 do
local j=d+e*p
A({j,c,j,c-22,j+p,c,j,c});for i=1,3 do A({j+3,c-3-i*4,j+p*(1-(3+i*4)/22)-3,c-3-i*4})end
A({j+1,c-22,j+1,c});aW({j,c,j,c-22,j+p,c})end
X(d-4,c-2,t+8,4)else
local n=H(t+6,150)local j=d+x((t-n)/2)aa(j,c-30,n,20);aa(j+2,c-28,n-4,16);A({j+10,c-10,j+10,c-4});A({j+n-10,c-10,j+n-10,c-4})X(d-5,c-4,t+10,5);A({d-2,c-7,d+t+2,c-7})
end
end
end,
[80]=function(L,V,aO,ab,eB,dF,by,eG,K,a3,x,aa,c8,aW,A,bD,dm,X,bb,bV)
return function(h)local q,bI,O,ac,au=c8(h)local dn=V.retail(h)ab.begin(0,84,479,424,1,0,0,L)ab.at(0,0)for j=#q,1,-1 do
local ah=L-(j-1)*ac
local T=ah-ac
for m,C in ipairs(q[j])do
local d,e,r=au+(m-1)*O,bb(C)local p=h.id*3+j*5+m*3
local bf,t,o,k=d+5,O-9,T+4,ah-5
if h.cond<5 then local i=d+8+p*7%(O-24);A({i,T+4,i+5,T+12,i+1,T+18,i+7,T+27})end
if dF[e]then
local dV=eB[h.prof or 1][dF[e]]if r==1 then by[1][h.prof or 1](bf,t,o,k)elseif r==4 then by[4](bf,t,o,k,h.prof,dV)else by[r](bf,t,o,k,h.prof)end
if ac>60 then dm(bf+t-(r==4 and 30 or 44),r==4 and 14 or 44,o+18,dV,r==4 and 0 or 3,0)end
elseif aO[e]then
K[r](bf,t,o,k,aO[e][3])if r<3 then if ac>58 then dm(bf,t,o+14,aO[e][3],9,p);end;dm(bf,t,o+(ac>58 and 29 or 14),aO[e][3],9,p+2)end
else eG[e](bf,t,o,k,p)end
if not dn then A({d+4,ah-4,d+O-4,ah-4})else local f={};for i=0,x((O-8)/8)do local Q=d+4+i*8;for G,dy in ipairs({Q,ah-4,Q,ah-1,Q,ah-4})do f[#f+1]=dy end end;A(f)end
X(d-(m==1 and 2 or 1),T,m==1 and 5 or 3,ac)if m==#q[j]then X(d+O-2,T,5,ac)end
X(d-2,ah-1,O+5,3)if j==#q or m>#q[j+1]then X(d-2,T-1,O+5,4)end
aW({d,T,d+O,T,d+O,ah,d,ah})end
local a8=q[j+1]and#q[j+1]or 0
if j<#q and#q[j]>a8 then local f,n=au+a8*O+4,au+#q[j]*O;A({f,T-9,n,T-9,n,T-2});A({f,T-5,n,T-5})end
end
bV(h,au,#q[#q]*O,L-#q*ac,not dn)if h.b then
local r=h.b.fl
local d=au+#(q[r]or{})*O+6
local c=L-(r-1)*ac
if d+46<478 then A({d,c,d,c-56});A({d+40,c,d+40,c-56});for e=1,3 do A({d-3,c-e*17,d+43,c-e*17})end;A({d,c,d+40,c-17,d,c-34,d+40,c-51});X(d+8,c-22,16,4)end
end
A({14,L,14,L-62,24,L-66,24,L-62})ab.tree(466,0,52)if au>70 then if dn then ab.tree(44,0,46,true)else local k=L;a3(28,k-4,4);a3(58,k-4,4);aa(38,k-26,28,18);bD(39,k-25,26,16,6);A({20,k-5,20,k-14,25,k-22,37,k-22,37,k-5,20,k-5})end end
A({0,L+1,479,L+1});A({0,L+2,479,L+2})ab.hatch(0,L+4,479,L+4,470,L+18,-9,L+18,9)return ab.tidy(16)end
end,
[81]=function(ak,V,bZ,ez,b,J,eH,I,a,u,x,bt,R,fS,bb)
return function()local h=fS()if not h then a.screen='business';return end
local P=J.rooms(h)[J.f]local C=P and P[J.c]if not C then a.screen='plant';return end
local ag,k=bb(C)local bh=a.go('plant')if J.mode=='gear'and J.works(ag)then
a.header(b('˙'),J.name(h,ag))local c=78
for r,i in ipairs(J.gears(h))do
local fr=a.year<i[7]a.card(8,c,464,116)a.bold(18,c+8,J.gearName(h,r),440,20)local aE=R((i[2]-1)*100)local o={}if aE~=0 then o[#o+1]=b(' ')..(aE>0 and'+'or'')..aE..'%'end
if i[1]<1 then o[#o+1]=b('ˆPœC@')end
if i[3]>0 then o[#o+1]=b('˘ +$')..i[3]end
if i[4]>1 then o[#o+1]=b(' +')..R((i[4]-1)*100)..'%'end
if i[5]>1 and#o<3 then o[#o+1]=b(' ')end
a.wrap(#o>0 and a.upper(table.concat(o,', '))..'.'or b('˝¡EA”DG–õZQÃWs.'),c+34,440,18,2)if r==k then a.text(18,c+84,b('˜ '),440,18)elseif fr then a.text(18,c+84,b('¿  ')..i[7]..b(' '),440,18)
else a.btn(264,c+70,200,42,b('˛ﬂ›')..a.dollars(J.gearCost(h,r)),function()if J.setGear(h,J.f,J.c,r)then a.screen='plant'end end)end
c=c+124
end
a.wrap(b('˜·HCwpUOC¡MoZG¿QM SiRFKZ  √RS.'),c+4,444,21,2)
a.bottom(bh);return
end
a.header(b('–ßtyIV?'),b('SBA√R¡]')..a.dollars(bt(h)))local M={}if V.retail(h)then for G,E in ipairs(bZ)do M[#M+1]={E[1],E[8]and a.year<E[8]and b(' ')..E[8]..b(' ')or(u.Cities()[h.cid].class or 1)<E[7]and b(' ')or E[5]>0 and b('eCo$')..E[5]or b('LMS*@')}end
else for G,e in ipairs({'a','b','c'})do M[#M+1]={e,b('˘')}end end
for G,e in ipairs(V.retail(h)and eH or ez)do M[#M+1]={e,I(ak[e][3])}end
for ad,E in ipairs(M)do
local d,c=8+(ad-1)%2*234,76+x((ad-1)/2)*67
a.card(d,c,230,61,function()if E[1]==ag or J.setRoom(h,J.f,J.c,E[1])then a.screen='plant'end end)
a.bold(d+10,c+7,J.name(h,E[1]),212,18)a.text(d+10,c+34,(E[1]==ag and b('')or a.dollars(J.roomCost(h,E[1])))..' ¬∑ '..E[2],212,16)end
a.bottom(bh)end
end}