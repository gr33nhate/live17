return{[1]=function(K,b,F,a,T)
return function(n,fP)local e=a.person
if not n or n.status~='open'or not e then return false end
return K.tx(function()local cV=fP
if not cV then
local q=a.rollHero(100)
cV=q<=6 and'cancel'or q<=42 and'win'or'loss'end
if cV=='cancel'then
e.cash=e.cash+n.stake
n.status='cancelled'F.lastBetMsg=b(false,'Match rained out — $'..n.stake..' stake refunded.')elseif cV=='win'then
local dL=T(n.stake*n.odds10/10.0)e.cash=e.cash+dL
F.betNet4w=(F.betNet4w or 0)+(dL-n.stake)n.status='won'F.lastBetMsg=b(false,'WIN 2:1! Payout +$'..dL..'!')
else
F.betNet4w=(F.betNet4w or 0)-n.stake
n.status='lost'F.lastBetMsg=b(false,'LOSS 0:2! Lost stake -$'..n.stake..'.')end
return true,n.status
end)end
end,
[2]=function(K,b,F,a)
return function(g,cs,fB)
local e=a.person
local a7=fB or 60
if a.Biz and a.Biz.openNew then
local Q,k=a.Biz.openNew(g,6,a7,cs and b(false,'Licensed Bookie')or b(false,'Shadow Bookie'),cs)if not Q then return false,k end
F.bookie={cid=g,licensed=cs and true or false,cash=a7,reserved=0,firmId=k.id}
return true
end
local dq=(cs and 60 or 15)+a7
if not e or e.cash<dq then return false,b(false,'Need ')..a.dollars(dq)end
return K.tx(function()e.cash=e.cash-dq
F.bookie={cid=g,licensed=cs and true or false,cash=a7,reserved=0}return true
end)end
end,
[3]=function(K,b,F,a)
return function(cW,f9,g,cc,gv,eG)local e=a.person
if not e or cc<=0 then return false end
local da=0
for M,j in ipairs(F.contracts)do
if j.status=='active'then
da=da+1
if cW=='borrower'and j.role=='borrower'then return false,b(false,'Repay your current private debt first.')end
end
end
if da>=3 then return false,b(false,'No more than three contracts at once.')end
if cW=='lender'and e.cash<cc then return false,b(false,'Not enough cash to lend')end
return K.tx(function()
if cW=='lender'then e.cash=e.cash-cc else e.cash=e.cash+cc end
local ay=F.nextCid;F.nextCid=F.nextCid+1
local j={id=ay,role=cW,party=f9,cid=g,principal=cc,interestAcc=0,wkFee=gv,dueDay=(a.elapsed or 0)+7,
partyCash=eG~=nil and eG or cc,status='active',}F.contracts[#F.contracts+1]=j
return true,j
end)end
end,
[4]=function(K,b,a,E,J)
return function(j,bb)local e=a.person
if not j or j.status~='active'or bb<=0 then return false end
if j.role=='lender'then
bb=J(bb,j.partyCash or bb)if bb<=0 then return false,b(false,'Debtor has $0')end
elseif e.cash<bb then
return false,b(false,'Not enough cash')end
return K.tx(function()j.late=0
if j.role=='lender'then
j.partyCash=E(0,(j.partyCash or 0)-bb)e.cash=e.cash+bb
else
e.cash=e.cash-bb
end
local es=J(j.interestAcc or 0,bb)
j.interestAcc=(j.interestAcc or 0)-es
local gd=bb-es
j.principal=E(0,j.principal-gd)if j.principal==0 and j.interestAcc==0 then j.status='closed'end
return true,j.principal
end)end
end,
[5]=function(K,au,b,F,a,u,A,J)
return function(j,cI)local e=a.person;if not j or j.status~='active'then return false end
return K.tx(function()if cI=='forgive'then
j.principal=0;j.interestAcc=0;j.status='closed'au.addContact(j.party,b(false,'debtor'),j.cid,12)elseif cI=='negotiate'then
j.dueDay=(a.elapsed or 0)+7
local cv=J(j.partyCash or 0,A((j.principal+j.interestAcc)*0.35))
if cv>0 then F.applyContractPayment(j,cv)end
elseif cI=='court'then
if e.cash<10 then a.err=b(false,'The court fee is $10.')end
if e.cash>=10 then
e.cash=e.cash-10
local cp=J(j.partyCash or 0,j.principal+j.interestAcc)if cp>0 then F.applyContractPayment(j,cp)end
end
elseif cI=='intimidate'then
local cp=J(j.partyCash or 0,j.principal+j.interestAcc)if cp>0 then F.applyContractPayment(j,cp)end
au.addContact(j.party,b(false,'debtor'),j.cid,-35)local p=u.Cities()[j.cid]local fu=(a.EduLaw and a.EduLaw.arrestChance(p,15))or 35
if a.rollHero(100)<=fu and a.EduLaw then
a.EduLaw.openCase(j.cid,b(false,'Extortion'),45,14,3)end
end
return true
end)end
end,
[6]=function(K,b,F,a,u,A)
return function(gu,gr)local g=F.orgCid>0 and F.orgCid or u.S(a.hero)or 1
local p=u.Cities()[g]local dl=gr or#F.orgCitiesInCountry(p and p.country or 1)return K.tx(function()
if F.rank==1 and F.endorsements>=2 then
F.rank=2;F.orgTreasury=120;return true
elseif F.rank==2 then
F.rank=3;F.orgTreasury=F.orgTreasury+250;return true
elseif F.rank==3 then
if dl<2 then return false,b(false,'Single-city org: max rank is City Boss')end
local gt=gu or dl
if gt*2>dl then
F.rank=4;F.orgTreasury=F.orgTreasury+600;F.lastVoteWeek=A((a.elapsed or 0)/7)return true
end
return false,b(false,'Need majority of active city organizations')
end
return false
end)end
end,
[7]=function(K,aJ,b,F,a,u,af,A,E,aB)
return function(bf,dn)local G=F.mission;local e=a.person
if not G or G.stage=='done'or not e then return false end
if bf=='ask_kill'then
return K.tx(function()G.stage='confirm_kill';return true end)
elseif bf=='cancel_kill'then
return K.tx(function()G.stage='conflict';return true end)end
return K.tx(function()local p=u.Cities()[G.cid]local q=dn or a.rollHero(100)local d0=dn and 0 or aJ.craftLevel(e,24)if bf=='abort'then
G.stage='done';G.outcome='aborted'if F.rank>0 then F.endorsements=E(0,F.endorsements-1)end
elseif bf=='negotiate'then
if q<=60 then
e.cash=e.cash+A(G.reward*0.5)G.stage='done';G.outcome='negotiated'else
G.outcome='talks_failed'return true,G.outcome
end
elseif bf=='nonlethal'then
if q<=15-A(d0/8)then
e.health=0;e.alive=false;e.deathCause='violence'G.stage='done';G.outcome='hero_died'if a.EduLaw then a.EduLaw.checkDeathBio()end
return true,G.outcome
else
e.cash=e.cash+G.reward
e.health=E(5,e.health-12)
F.endorsements=(F.endorsements or 0)+1
G.stage='done';G.outcome='completed_nonlethal'end
elseif bf=='confirm_kill'and G.stage=='confirm_kill'then
if q<=18-A(d0/8)then
e.health=0;e.alive=false;e.deathCause='violence'G.stage='done';G.outcome='hero_died'
if a.EduLaw then a.EduLaw.checkDeathBio()end
return true,G.outcome
else
F.removeDeadNpc(G.targetNpc)e.cash=e.cash+G.reward
e.stress=af((e.stress or 0)+25,0,100)F.endorsements=(F.endorsements or 0)+1
G.stage='done';G.outcome='target_killed'
end
else
return false
end
if G.stage=='done'and bf~='abort'and e.alive then
local fv=(a.EduLaw and a.EduLaw.arrestChance(p,bf=='confirm_kill'and 32 or 16))or 30
local ft=dn or aB(G.id*37,(a.elapsed or 0)+707,100)if ft<=E(6,fv-A(d0/5))and a.EduLaw then
a.EduLaw.openCase(G.cid,bf=='confirm_kill'and b(false,'Violent felony')or b(false,'Assault & raid'),120,bf=='confirm_kill'and 60 or 21,3)G.outcome=G.outcome..'+arrested'end
end
return true,G.outcome
end)end
end,
[8]=function(K,au,b,F,a,u,E,J)
return function()local e=a.person;local g=u.S(a.hero);local p=u.city(a.hero)if g and p and p.ghost then g=nil end
a.header(b(false,'Club and underworld'))a.tabs({b(false,'Betting'),b(false,'Loans'),b(false,'Syndicate')})
if a.filter==1 then
local b5=a.EduLaw and a.EduLaw.countryLaw(u.C(a.hero))local df=(a.elapsed or 0)<F.selfBanUntil
a.text(16,210,b(false,'Recent weeks: ')..a.dollars(F.betNet4w)..(df and(b(false,' · ban ')..(F.selfBanUntil-a.elapsed)..b(false,' d'))or''),448,18)
local c=240
if F.lastBetMsg then c=a.wrap(F.lastBetMsg,c,444,24,2)+8 end
if g then
if not df then
for M,bu in ipairs({5,20})do
a.btn(bu==5 and 8 or 244,c,228,60,b(false,'Bet $')..bu,function()if not a.Week.spend(30)then return end
local Q,n=F.placeBet(g,bu,24)
if not Q then a.err=n else F.settleBet(n)end
end)end
a.text(16,c+66,b(false,'A win pays 2.4 to 1, the odds are about 36 in 100.'),448,16)c=c+94
end
a.btn(8,c,464,58,b(false,'Evening at the counter · $7, 3 h, 9 energy'),function()
if F.lastEveningDay==a.elapsed then a.err=b(false,'You already worked there today.');return end
if e.energy<15 then a.err=b(false,'You need at least 15 energy.');return end
if a.Week.spend(180)then
F.lastEveningDay=a.elapsed
e.cash=e.cash+7;e.energy=e.energy-9
F.lastBetMsg=b(false,'Evening at the counter: +$7.')end
end)c=c+66
local fz=F.bookie
if not fz then
a.btn(8,c,464,58,b(false,'Open your own office · $220'),function()
if not b5 or b5.betRule~=0 then a.Ward.choose(6);return end
a.confirm(b(false,'Open a bookmaker office?'),b5 and b5.betRule==0 and b(false,'Betting is legal in this country.')or b(false,'This is illegal here: a raid is possible every week.'),function()
local Q,G=F.openBookie(g,b5 and b5.betRule==0,60)if Q then a.open('business',1)else a.err=G end
end,b(false,'Open'))end)else
a.btn(8,c,464,58,b(false,'Manage your office'),function()a.open('business',1)end)end
if not df then
a.btn(8,c+66,464,54,b(false,'Ban myself from betting for 28 days'),function()K.tx(function()F.selfBanUntil=(a.elapsed or 0)+28 end)end)end
end
elseif a.filter==2 then
local N={}for M,j in ipairs(F.contracts)do if j.status=='active'then N[#N+1]=j end end
local c=208
if#N==0 then c=a.wrap(b(false,'No active contracts. Private loans ask for no papers, and nobody forgives them.'),c+4,444,24)+8 end
for M,j in ipairs(N)do
a.card(8,c,464,102)a.bold(16,c+6,j.party..' · '..(j.role=='lender'and b(false,'owes you $')or b(false,'you owe $'))..(j.principal+j.interestAcc),444,19)a.text(16,c+30,b(false,'per week +$')..j.wkFee..(j.role=='borrower'and(b(false,' · due in ')..E(0,j.dueDay-(a.elapsed or 0))..b(false,' d'))or''),444,16)
if j.role=='lender'then
a.btn(14,c+52,110,44,b(false,'Talk'),function()F.resolveOverdue(j,'negotiate')end)a.btn(128,c+52,110,44,b(false,'Court $10'),function()F.resolveOverdue(j,'court')end)a.btn(242,c+52,110,44,b(false,'Forgive'),function()F.resolveOverdue(j,'forgive')end)
a.btn(356,c+52,110,44,b(false,'Threaten'),function()F.resolveOverdue(j,'intimidate')end)else
local cP=j.principal+j.interestAcc
a.btn(14,c+52,224,44,b(false,'Pay $')..J(20,cP),function()local Q,G=F.applyContractPayment(j,J(20,cP));a.err=not Q and G or nil end)
a.btn(242,c+52,224,44,b(false,'Pay off: $')..cP,function()local Q,G=F.applyContractPayment(j,cP);a.err=not Q and G or nil end)end
c=c+110
end
if g and#N<3 then
a.btn(8,c,464,58,b(false,'Lend the baker $60 for $3 a week'),function()
local Q,G=F.createPrivateLoan('lender',b(false,'Baker'),g,60,3,23);a.err=not Q and G or nil
end)a.btn(8,c+66,464,58,b(false,'Borrow $50 for $4 a week'),function()a.confirm(b(false,'Take a private loan?'),b(false,'You get $50. The debt grows $4 a week and a quarter is collected weekly. After three misses they come in person.'),function()
local Q,G=F.createPrivateLoan('borrower',b(false,'Private lender'),g,50,4,200);a.err=not Q and G or nil
end,b(false,'Take it'))end)end
else
a.bold(16,210,F.rankTitle(),448,21)if F.rank>0 then a.text(16,238,b(false,'Missions done: ')..F.endorsements..b(false,' · treasury ')..a.dollars(F.orgTreasury),448,17)end
local G=F.mission
if G and G.stage~='done'then
local c=a.wrap(b(false,'Mission: ')..G.targetNpc..b(false,'. Pay $')..G.reward..b(false,'. You may die here yourself or end up in court.'),270,444,24)
if G.stage=='confirm_kill'then
c=a.wrap(b(false,'This cannot be undone: the person is gone for good.'),c+8,444,24)a.btn(8,c+16,464,64,b(false,'Step back'),function()F.resolveMission('cancel_kill')end)
a.btn(8,c+90,464,64,b(false,'Confirm the killing'),function()F.resolveMission('confirm_kill')end)else
local l={{b(false,'Refuse'),'abort'},{b(false,'Negotiate'),'negotiate'},{b(false,'Do it without blood'),'nonlethal'},{b(false,'Kill...'),'ask_kill'}}
for v,m in ipairs(l)do
a.btn(8,c+16+(v-1)*68,464,60,m[1],function()F.resolveMission(m[2])local dE=F.mission
if dE and m[2]~='ask_kill'and e.alive then
a.err=({aborted=b(false,'You refused.'),negotiated=b(false,'Settled: half the pay is yours.'),talks_failed=b(false,'Talks failed. Decide again.'),completed_nonlethal=b(false,'Done. You were paid.')})[(dE.outcome or''):gsub('%+arrested','')]or a.err
if(dE.outcome or''):find('arrested',1,true)then a.err=b(false,'You were detained: a trial is set.')end
end
end)end
end
elseif g then
local aE=7-((a.elapsed or 0)-F.lastMissionDay)a.btn(8,276,464,62,aE>0 and(b(false,'No missions, come back in ')..aE..b(false,' d'))or b(false,'Take a dangerous mission · 4 h, 20 energy'),function()
if aE>0 then return end
if e.energy<25 then a.err=b(false,'You need at least 25 energy.');return end
if a.Week.spend(240)then e.energy=e.energy-20;F.startMission(g)end
end)if F.rank==0 then
a.btn(8,346,464,62,b(false,'Join the city group'),function()
a.confirm(b(false,'Join the group?'),b(false,'You will get missions and later a share. Police and neighbours will notice: friends trust you less.'),function()
F.joinOrganization(g)for M,j in ipairs(au.contacts)do if j.cid==g then j.trust=E(0,(j.trust or 0)-8)end end
end,b(false,'Join'))end)else
local Q,b0=F.canPromote()a.btn(8,346,464,62,b(false,'Ask for the next rank'),function()
if not Q then a.err=b0;return end
local cO,fM=F.promoteRank();a.err=not cO and fM or nil
end)if not Q then a.text(16,416,b0,448,17)end
end
end
end
a.bottom(a.go(g and'place'or'deals'))end
end,
[9]=function(K,b,ed,L,a)
return function()a.header(b(false,'Fate'))a.text(16,66,b(false,'How does this life begin? Tap a line.'),448,18)local h,n=a.pager(662,#ed,7)for f=h,n do
local l=ed[f]local c=96+(f-h)*80
local bH=(a.originPick or 1)==f
a.card(8,c,464,74,function()a.originPick=f end)if bH then a.box(11,c+3,458,68);a.box(12,c+4,456,66)end
a.bold(20,c+10,(bH and'● 'or'')..L(l.t),440,21)a.text(20,c+42,L(l.d),440,17)end
a.btn(8,722,148,66,b(false,'Back'),a.back)
a.btn(164,722,308,66,b(false,'Start this life'),function()K.mods.ui_shell.startLife()end)end
end,
[10]=function(b,ah,L,a,u,b9)
return function()local o,j=ah.s,ah.chapter()if not o or not o.pend or not j then ah.pending=false;a.screen=u.S(a.hero)and'place'or'map';return end
a.header(L(ah.def().t),b(false,'chapter ')..o.ch..b(false,' of ')..#ah.def())local c=92
if o.ch==1 and a.Past then
local M,b0=a.Past.ruinText(o.home or o.cid)if b0 then c=a.wrap(b0,c,444,28)+14 end
end
c=a.wrap(b9(j.x),c,444,30)+24
for f,l in ipairs(j.o)do
a.btn(8,c,464,68,L(l[1]),function()if ah.choose(f)then a.screen=u.S(a.hero)and'place'or'map'end
end)c=c+78
end
if not(o.ch==1 and#j.o==1)and j.done then
a.btn(8,c+10,464,54,b(false,'Put the story aside'),function()o.off=true;ah.pending=false;a.screen=u.S(a.hero)and'place'or'map'end)
elseif o.ch==1 then
a.btn(8,c+10,464,54,b(false,'Live without a story'),function()o.off=true;ah.pending=false;o.pend=false;a.screen=u.S(a.hero)and'place'or'map'end)end
end
end,
[11]=function(b,ah,L,a,u,ac,af,b9,A,J)
return function()local e=a.person
local o,j=ah.s,ah.chapter()
a.header(b(false,'Story and goal'),ah.originTitle())local c=76
if o and j then
a.bold(16,c,L(ah.def().t),448,22)c=a.wrap(b9(j.x),c+32,444,23,7)+6
if not o.pend then
a.line(14,c,466,c)c=a.wrap(b(false,'Now: ')..ah.aimText(),c+8,444,26)+8
end
if o.off then
a.btn(8,c,464,56,b(false,'Return to the story'),function()o.off=false;if o.pend then ah.pending=true;a.screen='story'end end)c=c+64
elseif not o.ended then
local de=o.cid and not ac(o.cid)and j.aim and L(j.aim):find('{c}',1,true)
if de then
a.btn(8,c,228,56,b(false,'Show on the map'),function()a.sel=u.cityHex(o.cid);a.center=a.sel;a.layerKey=nil;a.screen='map'end)end
a.btn(de and 244 or 8,c,de and 228 or 464,56,b(false,'Put it aside'),function()o.off=true end)
c=c+64
end
end
for M,eV in ipairs(ah.traitLines(e))do
if c<520 then
a.bold(16,c+4,eV[1],448,19)c=a.wrap(eV[2],c+30,444,22)+6
end
end
if ah.goal>0 then
local h,n=ah.goalProgress()a.bold(16,c+8,b(false,'Life goal: ')..ah.goalTitle()..(ah.goalDone and b(false,' · reached')or''),448,20)
a.box(16,c+40,330,18)a.ink(18,c+42,A(326*af(h/n,0,1)),14)a.text(354,c+38,a.num(A(h))..' / '..a.num(n),110,18)c=c+68
end
a.btn(8,J(620,c+6),464,56,ah.goal>0 and b(false,'Change the goal')or b(false,'Choose a life goal'),a.go('goals'))
a.bottom(a.go('deals'))end
end,
[12]=function(e6,b,ah,L,a,A)
return function()a.header(b(false,'Life goal'),b(false,'It is remembered at the end'))for v,i in ipairs(e6)do
local c=70+(v-1)*61
local h,n=ah.goalProgress(v)a.card(8,c,464,57,function()ah.goal,ah.goalDone=v,false;a.dirty=true;a.screen='fate'end)
if ah.goal==v then a.box(11,c+3,458,51)end
a.bold(20,c+7,L(i[1]),320,20)a.text(20,c+32,L(i[2]),320,17)a.text(346,c+18,a.num(A(h))..' / '..a.num(n),118,18,true)end
a.bottom(a.go('fate'))end
end,
[13]=function(aj,a,u,dM,T)
return function(s)local g=u.S(a.hero)or 1
local h={}local d9=a.Events
local bR=0
if d9 then
for M,b8 in ipairs(d9.list)do
if bR<2 then h[#h+1]={1,'E',b8.k,b8.cid or 0,b8.co or 0,b8.left};bR=bR+1 end
end
local cU=aj.plan
if cU and cU.day>(a.elapsed or 0)and bR<2 then h[#h+1]={1,'F',cU.k,cU.cid};bR=bR+1 end
end
dM(1,s,3-bR,h)local I=a.Politics
local aE=3
if I then
if I.mayorCid>0 then h[#h+1]={3,'H',1,I.mayorCid,T(I.approval[I.mayorCid]or 55)};aE=aE-1
elseif I.getFame(g)>=40 then h[#h+1]={3,'H',2,g,I.getFame(g)};aE=aE-1
else h[#h+1]={3,'M',g,T(I.approval[g]or(u.Cities()[g].support)or 56)};aE=aE-1 end
end
dM(3,s,aE,h)dM(4,s,2,h)return h
end
end,
[14]=function(ak,au,b,a,u,J)
return function(h,g,ek)local eS=b(false,'newspaper')local et=a.Jobs and a.Jobs.findRegionalLeads(g,nil)or{}for v=1,J(5,#et)do
local bD=et[v]h[#h+1]={2,'J',bD.cid,bD.sample.title,bD.sample.weeklyPay,bD.count,bD.distKm}
au.record(bD.cid,'jobs',bD.sample.title..' $'..bD.sample.weeklyPay..b(false,'/wk'),eS,true,ek)end
local cb,H=u.xy(a.hero)local cn,dg
for ay,p in ipairs(u.Cities())do
if not p.ghost and ak.econState(p).id=='decline'then
local d,c=u.xy(p.cells[1]);local z=math.abs(d-cb)+math.abs(c-H)
if not dg or z<dg then cn,dg=ay,z end
end
end
if cn then h[#h+1]={2,'D',cn}end
local dZ=a.EduLaw and a.EduLaw.findNearestSchools and a.EduLaw.findNearestSchools(1)or{}if dZ[1]then au.record(dZ[1].cid,'edu',b(false,'University open ($')..dZ[1].crs.fee..')',eS,true,ek)end
end
end,
[15]=function(cE,K,e8,b,aj,a,u,fo,dk,dm,dz,aB)
return function()local g,p,e=u.S(a.hero),u.city(a.hero),a.person
if not g or not p or p.ghost then return false,b(false,'There is no stand here.')end
local s=dm()if dz(s)then aj.view=s;return true end
if e.cash<1 then return false,b(false,'You need $1.')end
return K.tx(function()e.cash=e.cash-1
local aO={n=s,a=dk(s),ad=(aB(7,3,#cE)+s)%#cE+1,c=g}fo(aO.a,g,a.elapsed or 0)aj.issues[#aj.issues+1]=aO
table.sort(aj.issues,function(d,c)return d.n<c.n end)while#aj.issues>e8 do table.remove(aj.issues,1)end
aj.view=s
return true
end)end
end,
[16]=function(ak,b,fd,L,a,u,af,T)
return function(x)local b6=u.Cities()local function bG(ay)return b6[ay]and u.title(b6[ay])or'?'end
local function dB(ay)return u.title(u.Countries()[ay])end
local Z=x[2]if Z=='T'then
local aO=fd[x[1]][x[3]]if not aO then return'?',''end
local cZ=b6[x[4]]local ap=cZ and cZ.country or 1
local dJ=b6[x[5]]and b6[x[5]].country or ap
if dJ==ap and#u.Countries()>1 then dJ=ap%#u.Countries()+1 end
local gf={a=bG(x[4]),b=bG(x[5]),m=cZ and ak.mayor(cZ)or'?',n=tostring(x[6]),l=dB(ap),k=dB(dJ)}
local function b9(S)return(L(S):gsub('{(%a)}',gf))end
return b9(aO[1]),b9(aO[2])elseif Z=='E'or Z=='F'then
local f=a.Events.KINDS[x[3]]if not f then return'?',''end
local e_=(x[4]or 0)>0 and bG(x[4])or(x[5]or 0)>0 and dB(x[5])or'?'if Z=='E'then return L(f.t)..' · '..e_,L(f.e)..b(false,' Weeks to go: ')..x[6]..'.',(x[4]or 0)>0 and x[4]or nil end
return b(false,'Expected: ')..L(f.t)..' · '..e_,b(false,'Our man on the spot is sure it starts within weeks. ')..L(f.e),x[4]elseif Z=='J'then
return bG(x[3])..' · $'..x[5]..b(false,'/wk'),x[4]..b(false,'. Openings: ')..x[6]..b(false,', about ')..x[7]..b(false,' km away.'),x[3]
elseif Z=='D'then
return bG(x[3])..b(false,' is losing jobs'),b(false,'Workshops are idle and pay is down by a quarter. Do not go there for work.')elseif Z=='M'then
local p=b6[x[3]]local o=x[4]return b(false,'Mayor: ')..(p and ak.mayor(p)or'?'),bG(x[3])..b(false,': about ')..af(T(o/10),1,9)..b(false,' in 10 are satisfied. ')..(o>=60 and b(false,'Hard to unseat.')or o>=45 and b(false,'An election could go either way.')or b(false,'People are waiting for a challenger.'))
elseif Z=='H'then
local e=a.person
if x[3]==1 then
return b(false,'What they say of the mayor'),e.name..', '..bG(x[4])..b(false,': support ')..x[5]..b(false,' of 100. ')..(x[5]>=55 and b(false,'The editors offer careful praise.')or b(false,'The editors print angry letters.'))
end
return b(false,'The person everyone talks about'),e.name..b(false,' is on everyone\'s lips. ')..bG(x[4])..b(false,': will this be the next candidate for mayor?')
end
return'?',''end
end,
[17]=function(cE,K,b,aj,L,a,u,fr,ei,dk,dm,as,dz,cT,eF)
return function()local g=u.S(a.hero)local s=dm()local aO=dz(aj.view or s)
local bA=a.go(g and'place'or'map')if not aO then
aj.view=nil
a.header(eF(),b(false,'Comes out once a month'))a.tabCount=nil
a.bold(16,166,cT(s),448,26)local c=210
if g then
c=a.wrap(b(false,'On the front page: ')..'«'..ei(dk(s)[1])..'».',c,444,26)+10
c=a.wrap(b(false,'Inside: world news, jobs nearby, politics and oddities. The small ad on the last page sometimes pays.'),c,444,26)+16
a.btn(8,c,464,66,b(false,'Buy this issue for $1'),function()local Q,G=aj.buy();a.err=not Q and G or nil;a.filter=1
end)c=c+80
else c=a.wrap(b(false,'No papers are sold out here.'),c,444,26)+10 end
if#aj.issues>0 then
a.btn(8,c,464,58,b(false,'Reread the last issue'),function()aj.view=aj.issues[#aj.issues].n;a.filter=1 end)end
a.bottom(bA)return
end
a.header(eF(),cT(aO.n))a.tabs({b(false,'World'),b(false,'Jobs'),b(false,'Politics'),b(false,'Oddities')})
local c=214
for M,x in ipairs(aO.a)do
if x[1]==a.filter then
local gs,fy,a_=ei(x)a.bold(16,c,gs,448,20)c=a.wrap(fy,c+28,a_ and a_~=g and 310 or 444,23,4)if a_ and a_~=g and u.Cities()[a_]then
a.btn(340,c-48,132,46,b(false,'Route'),function()a.sel=u.Cities()[a_].cells[1];a.screen='trip'end)
end
c=c+8;a.line(14,c,466,c);c=c+10
end
end
if a.filter==4 then
local aS=cE[aO.ad]a.bold(16,c,b(false,'Small ad'),448,18)c=a.wrap(L(aS[1]),c+26,444,23)+6
if aO.done then a.text(16,c,b(false,'You have already answered.'),448,18)elseif aO.n~=s or not g then a.text(16,c,b(false,'This ad is out of date.'),448,18)
else
a.btn(8,c,464,58,L(aS[2]),function()local e=a.person
if e.energy<aS[4]+5 then a.err=b(false,'Not enough energy.');return end
if(aS[5].cash or 0)<0 and e.cash<-aS[5].cash then a.err=b(false,'Not enough money.');return end
K.tx(function()
if not a.Week.spend(aS[3])then return false end
e.energy=e.energy-aS[4];aO.done=true
local ey=not aS[7]or as(100)<=60
local aU=ey and aS[5]or{cash=(aS[5].cash or 0)<0 and aS[5].cash or nil}local o=(aS[6]and L(ey and aS[6]or aS[7])or b(false,'Done.'))..fr(e,aU,g)
a.log(b(false,'Small ad'),L(aS[1])..' '..o)a.err=o
end)end)end
elseif a.filter==2 and c<230 then a.wrap(b(false,'Nobody is hiring now.'),c,444,26)end
local ac
for v,d in ipairs(aj.issues)do if d==aO then ac=v end end
if ac>1 then a.btn(8,704,228,46,'‹ '..cT(aj.issues[ac-1].n),function()aj.view=aj.issues[ac-1].n end)end
if ac<#aj.issues then a.btn(244,704,228,46,cT(aj.issues[ac+1].n)..' ›',function()aj.view=aj.issues[ac+1].n end)elseif aO.n<s and g then a.btn(244,704,228,46,b(false,'New issue ›'),function()aj.view=s end)end
a.bottom(bA)
end
end,
[18]=function(aJ,cF,a,u,fA,fN)
return function(g,cK)local e,p=a.person,u.Cities()[g or 0]local bu=a.Street and a.Street.get()or{cop={},heat={},rep=0}local fS=a.Street and a.Street.heat(g)or 0
local k=fN(g)return fA(cK,{{((p and p.d and p.d.safe or 5)-5)*4,{false,'order in the town'}},
{fS/4,{false,'you are wanted'}},{bu.cop[g or 0]and-18 or 0,{false,'the station is bought'}},{k<0 and-k/6 or-k/10,k<0 and{false,'a bad name'}or{false,'a good name'}},{-aJ.craftLevel(e,24)/8,{false,'drill'}},{-(bu.jobs or 0)/4>-8 and-(bu.jobs or 0)/4 or-8,{false,'experience'}},
{cF.has('trace')and-10 or 0,{false,'no traces'}},{(aJ.trait(e,'scar')and 5 or 0)+(aJ.trait(e,'lame')and 4 or 0),{false,'easy to describe'}},{k=4,w=-3},{k=6,w=-2},{k=3,w=-2},},2,90)end
end,
[19]=function(b,cF,a,fJ,fL,A,J)
return function()local e=a.person;local bq,d,dI,ba=cF.level()a.header(b(false,'Development'),cF.nick()..b(false,' · level ')..bq..b(false,' · experience ')..d..b(false,' of ')..dI)
a.box(16,72,448,14);a.ink(18,74,A(444*J(d,dI)/dI),10)a.wrap(b(false,'Work, deals, games and fights give experience. A level opens one skill. Free points: ')..ba..'.',94,444,21,2)
a.tabs({b(false,'Training'),ba>0 and b(false,'Skills: ')..'+'..ba or b(false,'Skills')})if a.filter==1 then fL(208)else fJ(208)end
a.bottom(a.back)end
end,
[20]=function(K,al,aJ,b,aR,a,af,as,X,gi)
return function(aW)local e=a.person
if not al.canCourt(aW)then return false end
if e.cash<4 then a.err=b(false,'An evening for two costs $4.');return false end
if not a.Week.spend(120)then return false end
return K.tx(function()e.cash=e.cash-4
local Q=as(100)<=20+aW.trust/2+(e.stats[5]or 5)*4-(aJ.trait(e,'scar')and 8 or 0)if not Q then
aR.ext.tr(e,-4,{n=aW.name})a.Social.lastLine=gi({false,'{n} smiles: "I like your company. Let us keep it that way." The friendship is intact, and so is the evening.'},{n=aW.name})
e.mood=af((e.mood or 60)-6,0,100)return true
end
al.p={n=aW.name,f=aW.fem,cid=aW.cid,by=a.year-aW.age,role=aW.role,craft=aW.craftId,love=35,st=1,seen=X()}a.log(b(false,'Family'),aW.name..b(false,': first date.'))aR.push('love_first',{n=aW.name:match('^%S+')or aW.name,f=aW.fem,c=aW.cid})
a.screen='scene'return true
end)end
end,
[21]=function(al,au,b,aR,a,u,af)
return function()return{{{false,'A feast for the whole street · $40'},function(e,h)if e.cash<40 then a.err=b(false,'You need $40.');return false end
al.p.st=3
for M,j in ipairs(au.contacts)do if j.cid==u.S(a.hero)then j.trust=af((j.trust or 14)+6,0,100)end end
return aR.fx(e,{cash=-40,mood=25,stress=-20,fame=10,love=18},h)end,{false,'The accordionist fell asleep in his plate, two aunts made peace and in the morning there was a stranger\'s trombone.'}},
{{false,'Just the two of you · $5'},function(e,h)if e.cash<5 then a.err=b(false,'You need $5.');return false end
al.p.st=3
return aR.fx(e,{cash=-5,mood=18,stress=-12,love=14},h)end,{false,'The clerk asked twice whether you had changed your minds. Then he shook both your hands.'}},
{{false,'Wait a little longer'},{love=-8},{false,'"All right," says {n}. "I have always been able to wait."'}},}end
end,
[22]=function(K,al,am,b,a,u,af,A,cQ,fY,E,X)
return function(e,m)local bi=u.S(a.hero)==m.cid
local bY={}local function b3(p,bU)bY[#bY+1]={p,bU}end
b3(b(false,'Evening together · 2 h, $3'),function()
if not bi then a.err=m.n..b(false,' lives in ')..u.title(u.Cities()[m.cid])..'.';return end
if m.day==X()then a.err=b(false,'You have already spent this evening together.');return end
if e.cash<3 then a.err=b(false,'You need $3.');return end
if not a.Week.spend(120)then return end
K.tx(function()e.cash=e.cash-3;m.day,m.seen=X(),X();m.love=af(m.love+5,0,100);e.mood=af((e.mood or 60)+8,0,100);e.stress=E(0,(e.stress or 0)-10)end)a.err=b(false,'A good evening. Closeness +5.')
end)b3(bi and b(false,'A present · $8, once a week')or b(false,'A letter and a present · $8'),function()if(m.gift or-9)>X()-7 then a.err=b(false,'There was a present this week already.');return end
if e.cash<8 then a.err=b(false,'You need $8.');return end
K.tx(function()e.cash=e.cash-8;m.gift,m.seen=X(),X();m.love=af(m.love+8,0,100)end)a.err=b(false,'Closeness +8.')end)if m.st==1 then
b3(b(false,'Live together'),function()
if not bi or not cQ()then a.err=b(false,'You need a home in the same town.');return end
if e.housing=='rent'and am.lease and am.lease.kind=='dorm'then a.err=b(false,'A dormitory does not take couples.');return end
if m.love<60 then a.err=b(false,'Too early: closeness 60 is needed.');return end
K.tx(function()m.st=2;m.love=af(m.love+6,0,100);a.log(b(false,'Family'),m.n..b(false,': we live together now.'))end)end)
else
if not bi and cQ()then
b3(b(false,'Ask to move here'),function()if m.love<50 then a.err=b(false,'Closeness 50 is needed.');return end
if e.cash<15 then a.err=b(false,'Moving costs $15.');return end
K.tx(function()e.cash=e.cash-15;m.cid=u.S(a.hero);m.love=m.love-5;m.seen=X();a.log(b(false,'Family'),b(false,'The family moved to ')..u.title(u.Cities()[m.cid])..'.')end)end)end
if(m.f and true or false)~=(e.sex==2)then
b3(al.due and b(false,'Expecting a child')or al.want and b(false,'Want a child: yes')or b(false,'Want a child: no'),function()if al.due then a.err=b(false,'Weeks left: ')..E(1,A((al.due-X())/7));return end
K.tx(function()al.want=not al.want end)end)end
end
b3(b(false,'Part'),function()a.confirm(b(false,'Part?'),b(false,'This cannot be undone. The children stay with you.'),function()K.tx(function()fY(b(false,'you parted.'))end);a.screen='family'end,b(false,'Part'))
end)return bY
end
end,
[23]=function(K,al,b,fj,aR,L,a,u,db,af,as,A,fQ,cQ,E,J,X,f8)
return function()local e=a.person
a.header(b(false,'Family'),al.gen>1 and b(false,'generation ')..al.gen or nil)local c,m=72,al.p
if m then
a.card(8,c,88,94);a.Face.who(11,c+5,0.8,{name=m.n,fem=m.f or false,age=db(m),cid=m.cid},m.love>=70 and 1 or m.love<30 and 2 or nil)
a.bold(106,c+4,m.n..', '..db(m),360,22)a.text(106,c+34,L(fj[m.st]),360,17)a.text(106,c+60,b(false,'Closeness ')..m.love,130,17);a.box(240,c+64,226,12);a.ink(242,c+66,A(222*af(m.love,0,100)/100),8)c=c+102
for M,q in ipairs(f8(e,m))do a.btn(8,c,464,48,q[1],q[2]);c=c+54 end
else
c=a.wrap(b(false,'You have no partner yet. At trust 45 "Ask out" appears when you talk to a person.'),c,444,24)+8
end
a.line(14,c+2,466,c+2);c=c+10
local s=#al.kids
local ga=E(1,A((570-c)/56))local h,n=a.pager(650,s,J(ga,5))for v=h,n do
local f=al.kids[v]a.card(8,c,464,50,function()al.sel=v;a.screen='kid'end)a.Face.draw(12,c+2,0.41,a.Face.kid(f),al.kidAge(f))a.bold(62,c+13,f.n..', '..al.kidAge(f),146,20)
a.text(210,c+15,f.away and b(false,'lives apart')or b(false,'at home'),130,16)a.box(346,c+18,90,12);a.ink(348,c+20,A(86*f.bond/100),8)a.bold(446,c+8,'›',22,28)c=c+56
end
local cR={}for M,f in ipairs(al.kin)do cR[#cR+1]=f.n..' ('..db(f)..')'end
if s==0 then c=a.wrap(#cR>0 and b(false,'Parents: ')..table.concat(cR,', ')..'.'or b(false,'Your parents are gone.'),c,444,22)+4 end
local p=u.city(a.hero)if p and(p.class or 1)>=2 and s<5 and(cQ()and(e.housing=='own'or(m and m.st>=2)))then
a.btn(8,J(c,592),464,50,b(false,'Adopt a child'),function()if al.adoptDay and X()-al.adoptDay<30 then a.err=b(false,'The orphanage sees you once a month.');return end
local k=as(2)==1
K.tx(function()al.adoptDay=X();aR.push('adopt',{n=fQ(k,as(8)),f=k,m=3+as(6)})end)
if aR.q[1]then a.screen='scene'end
end)end
a.bottom(a.go('deals'))end
end,
[24]=function(fb,fc)
return function(r)local q,ai=r.r,r.up
for M,f in ipairs({'bath','garage'})do
if ai[f]then
ai[f]=nil
local s,ac=0,nil
for M,k in ipairs(q)do s=s+#k end
for j,S in ipairs(q[1])do if S=='empty'then ac=j end end
if not ac and s<fb and#q[1]<fc then ac=#q[1]+1 end
if not ac then for M,dN in ipairs({'living','kitchen','nursery','bed','books','gym','office','rent','dorm'})do for j,S in ipairs(q[1])do if S==dN then ac=ac or j end end end end
if ac then q[1][ac]=f end
end
end
end
end,
[25]=function(a,eP)
return function(r,ad)if r.r then if r.up and(r.up.bath or r.up.garage)then eP(r)end;return r.r end
local bO=a.Market
ad=ad or r.tp and bO and bO.HOMES[r.tp]and bO.HOMES[r.tp][8][1]or{2,1}local a6,q={},{}for k,s in ipairs(ad)do q[k]={};for j=1,s do q[k][j]='empty';a6[#a6+1]={k,j}end end
local ai=r.up or{}local function bo(Z)for M,eR in ipairs({'empty','living','kitchen','bed'})do
if eR=='bed'and Z=='rent'then return end
for M,e in ipairs(a6)do if q[e[1]][e[2]]==eR then q[e[1]][e[2]]=Z;return end end
end
end
if#a6>1 then q[#q][#q[#q]]='bed';bo('kitchen');if#a6>2 then bo('living')end else q[1][1]='bed'end
for M,f in ipairs({'work','books','nursery','lodger'})do if ai[f]then bo(f=='lodger'and'rent'or f);ai[f]=nil end end
if ai.beds then for M,e in ipairs(a6)do q[e[1]][e[2]]='dorm'end;ai.beds=nil end
if r.mode=='beds'then r.mode='rooms'end
r.r=q
if r.up and(r.up.bath or r.up.garage)then eP(r)end
return q
end
end,
[26]=function(aD,am,cl,E,T)
return function(r,p)if not p or p.ghost then return 0 end
local ai,N=r.up or{},{}
for M,k in ipairs(aD.rooms(r))do for M,f in ipairs(k)do
if cl[f]then
local S=cl[f]if f=='shop'then S=S*(0.6+0.2*(p.class or 1))elseif f=='plant'then S=S*(ai.power and 1.2 or 0.8)else S=S*(ai.furn and 1.2 or 1)end
N[#N+1]=S
end
end end
table.sort(N,function(h,n)return h>n end)
local a4=0
for f,S in ipairs(N)do a4=a4+S*(f>6 and 0.7 or 1)end
if a4==0 then return 0 end
return E(1,T((am.weeklyRoomRent(p)or 6)*a4*(0.5+0.06*r.cond)*(1+(ai.pipes and 0.12 or 0)+(ai.power and 0.08 or 0)+(ai.stove and 0.05 or 0))))end
end,
[27]=function(K,aD,b,cl,fh,a,af,dO)
return function(r,k,j,Z)local R,z=aD.rooms(r)[k],fh[Z]if not R or not R[j]or not z or R[j]==Z then return false end
if z[7]and not a.Market.hasYard(r)then a.err=b(false,'Not in a flat: it takes a house of your own.');return false end
if z[6]and a.year<z[6]then a.err=b(false,'Not invented yet. Wait until ')..z[6]..b(false,'.');return false end
if z[5]and k>1 then a.err=b(false,'Only on the ground floor.');return false end
if cl[Z]and not cl[R[j]]and not r.tenant and r==aD.here()and aD.ownRooms(r)<=1 then a.err=b(false,'This is the last room you live in yourself.');return false end
if not dO(r,z[3])then return false end
return K.tx(function()
local e=a.person
e.cash=e.cash-z[3];R[j]=Z
e.mood=af((e.mood or 60)+3,0,100)return true
end)end
end,
[28]=function(K,aD,b,a,dO)
return function(r,g,k)local aF=aD.addCost(g,k)
if not aD.canAdd(r,k)or not dO(r,aF)then return false end
return K.tx(function()a.person.cash=a.person.cash-aF
local q=aD.rooms(r)q[k]=q[k]or{}q[k][#q[k]+1]='empty'r.f=(r.f or 1)+0.18
r.upkeep=(r.upkeep or 4)+1
a.log(b(false,'Home'),(k>1 and b(false,'A new room upstairs, rooms now: ')or b(false,'The extension is ready, rooms now: '))..aD.total(r)..'.')
if a.Town then a.Town.touch()end
return true
end)end
end,
[29]=function(K,aD,b,fm,a,af,du)
return function(v)local ar,e=fm[v],a.person
local r,g=aD.target()
if not r or du(r,ar[1])then return false end
if ar[5]and a.year<ar[5]then a.err=b(false,'Not invented yet. Wait until ')..ar[5]..b(false,'.');return false end
if r.cond<4 then a.err=b(false,'Repair first: the house is below 4.');return false end
if e.cash<ar[3]then a.err=b(false,'You are short of ')..a.dollars(ar[3]-e.cash);return false end
return K.tx(function()e.cash=e.cash-ar[3]r.up=r.up or{};r.up[ar[1]]=1
e.mood=af((e.mood or 60)+8,0,100)a.log(b(false,'Home'),aD.upName(ar,g)..b(false,': done.'))
return true
end)end
end,
[30]=function(K,aJ,aD,b,a,as,A,du,gp)
return function()local e=a.person
local r=aD.here()if not du(r,'work')then return false end
if aD.workDay==a.elapsed then a.err=b(false,'Enough at the bench for today.');return false end
if e.energy<20 then a.err=b(false,'Not enough energy.');return false end
if not a.Week.spend(180)then return false end
return K.tx(function()local j,f0=gp(e)local a1=2+A(f0/12)+as(2)aD.workDay=a.elapsed
e.energy=e.energy-15;e.cash=e.cash+a1
aJ.gainCraft(e,j,1)a.err=aJ.craftName(j)..': +$'..a1..b(false,', craft +1')
return true
end)end
end,
[31]=function(am,D,a,u,eD,bX,aB,gk,ch)
return function(g)local ap,eh=bX(g),{}local p=u.Cities()[g]if not p or p.ghost then return end
for M,k in ipairs(a.Biz and a.Biz.firms or{})do
if k.cid==g and not k.at and(k.acqK or 0)>0 then
k.at=true
local v,ct=gk(g,k)if v and v~=ct then if ct then ap[ct]=nil end;ap[v]={k='firm',f=k.id};ch()end
end
end
local aA=D.plan(g)local co=false
local function c_(N,l)for M,bL in ipairs({'free','field','wood','ruin','house'})do
for M,v in ipairs(N)do
if aA[v]and aA[v].t==bL and not ap[v]then ap[v]=l;co=true;aA[v]={t='own',o=l};return v end
end
end
end
local a6
local function dc()if not a6 then a6={};local o=aB(g,815,aA.n);for V=0,aA.n-1 do a6[V+1]=(o+V*5-1)%aA.n+1 end end
return a6
end
for M,k in ipairs(a.Biz and a.Biz.firms or{})do
if k.cid==g then
eh[k.id]=true
local ac,cz=nil,0
for v,l in pairs(ap)do if l.f==k.id then if l.k=='firm'then ac=v elseif l.k=='shop'and not l.w then cz=cz+1 end end end
local m=not ac and a.Block.want;if m and m[1]==g and ap[m[2]]and ap[m[2]].k=='lot'and not ap[m[2]].b then ac=m[2];ap[ac]={k='firm',f=k.id,c=ap[ac].c};a.Block.want=nil;co=true end
if not ac then ac=c_(dc(),{k='firm',f=k.id})end
if ac and not a.Biz.retail(k)and not k.illegal then
while cz<(k.ext or k.level or 1)-(k.ext and 0 or 1)do
local N=eD(ac)for v,l in pairs(ap)do if l.f==k.id and l.k=='shop'then for M,V in ipairs(eD(v))do N[#N+1]=V end end end
if not(c_(N,{k='shop',f=k.id})or c_(dc(),{k='shop',f=k.id}))then break end
cz=cz+1
end
end
end
end
local ca,bL=0,#am.props(g)for v,l in pairs(ap)do
if l.f and not eh[l.f]then ap[v]=nil;co=true
elseif l.k=='home'and not l.w then
if ca<bL then ca=ca+1 else ap[v]=nil;co=true end
end
end
while ca<bL and c_(dc(),{k='home'})do ca=ca+1 end
if co then ch()end
end
end,
[32]=function(K,ak,b,D,a,bF,X,ch)
return function(g,f,ar)local by=a.Politics
local i,cM=D.grade(g,f,ar)if not bF(g)or cM or i>=9 then return false,b(false,'No repair needed.')end
local aN=D.fixCost(g,f,i)local M,bv=by.ensureCityGov(g)if bv<aN then return false,b(false,'The treasury has ')..a.dollars(bv)..'.'end
return K.tx(function()by.treasury[g]=bv-aN
D.fix[g]=D.fix[g]or{};D.fix[g][f..':'..ar]=X()by.changeApproval(g,2)ak.refresh();ch()a.log(b(false,'Mayor'),ak.placeName(f)..b(false,': repaired, -')..a.dollars(aN)..b(false,' of the treasury.'))
return true
end)end
end,
[33]=function(K,b,D,a,u,bX,ch)
return function(g,v)local e,l=a.person,D.plan(g)[v]local aF=D.landPrice(g,v)if not aF then return false,b(false,'This plot is not for sale.')end
if e.cash<aF then return false,b(false,'You are short of ')..a.dollars(aF-e.cash)..'.'end
return K.tx(function()e.cash=e.cash-aF
bX(g)[v]={k='lot',b=l.t~='free'and l.t or nil,c=aF}ch()a.log(b(false,'Land'),b(false,'Bought a plot in ')..u.title(u.Cities()[g])..', '..a.dollars(aF)..'.')return true
end)
end
end,
[34]=function(b,D,a,fO,bX)
return function(g,v,bw)local l=bX(g)[v]if not l or l.k~='lot'then return false end
if l.b then return false,b(false,'Clear the plot first.')end
local k=(bw=='shop'or bw=='store')and fO(g,v)if(bw=='shop'or bw=='store')and not k then return false,b(false,'Your plant is not next to this plot.')end
if bw=='shop'and a.Plant.total(k)+D.shopsPlanned(k)+(k.b and 1 or 0)>=a.Plant.limit(k)then return false,b(false,'The plant cannot take more rooms.')end
return true
end
end,
[35]=function(b,D,a,bX)
return function(g,v)
local l=bX(g)[v];local s=a.Block.value(g,v)a.confirm(l.k=='lot'and b(false,'Sell the plot?')or b(false,'Sell the building?'),b(false,'You will get ')..a.dollars(s)..(l.g and b(false,'. Put in ')..a.dollars(l.c or 0)..b(false,', let ')..(l.oc or 70)..b(false,'%, condition ')..(l.q or 8)..'/10'or'')..'.',
function()a.screen='town';local Q=D.sellLot(g,v);if not Q then a.err=a.err or b(false,'Not now.')end end,b(false,'Sell'))end
end,
[36]=function(d5,b,be,L,a,u)
return function(g,aA,z)local bz,bZ=a.TownArt,{}local eg,fx={},nil
if g==u.S(a.hero)and a.Owner then eg,fx=a.Owner.notice(g)end
for s=1,be do
local l=aA[(z-1)*be+s]if l.t=='own'then
local m=l.o
local o=tonumber(m.s)or m.s
local a7=m.w and(m.k=='raze'and b(false,'razing ')or b(false,'works '))..m.w or m.k=='m'and L(d5[o]or{false,'Homes'})or({lot=b(false,'plot'),firm=b(false,'firm'),shop=b(false,'shop'),store=b(false,'store'),rent=b(false,'rent'),block=b(false,'mine'),home=b(false,'home')})[m.k]
if a7 then bz.label(s,a7,m.k~='m'and m.k~='clear')end
else
local f=l.t=='obj'and l.k or l.t
if eg[(z-1)*be+s]then bz.label(s,b(false,'for sale'),true)elseif bz.named(l,not bZ[f])then bZ[f]=true;bz.label(s,L(d5[f]))end
end
end
end
end,
[37]=function(b,be,L,D,a,u,af,fI,A,fU,bF,d_)
return function()local g,p,bi=d_()if not g then a.screen='map';return end
D.settle(g)local s=D.districts(p)
D.d=af(D.d or 1,1,s)local aA=D.plan(g)if not D.sel or A((D.sel-1)/be)+1~=D.d or not aA[D.sel]then D.sel=(D.d-1)*be+1;for v=(D.d-1)*be+1,D.d*be do if aA[v].t=='own'or aA[v].t=='hall'then D.sel=v;break end end end
a.header(u.title(p)..': '..b(false,'town plan'),(a.Past and a.Past.ruinText(g)and b(false,'After the disaster: ')..a.Past.ruinText(g)or b(false,'Tap a building or a plot'))..(bi and''or b(false,' · you are away, look only')))
local t=A(464/(s+1))for f=1,s do
a.btn(8+(f-1)*t,68,t-4,42,a.Ward.name(g,f),function()D.d=f;D.sel=nil;D.mode=nil end)if f==D.d then a.ink(12+(f-1)*t,103,t-12,4)end
end
a.btn(8+s*t,68,t,42,b(false,'A list'),function()a.Ward.show(g,D.d)end)
a.tabCount,a.tabActions=s,{}for f=1,s do a.tabActions[f]=function()D.d=f;D.sel=nil;D.mode=nil;a.filter=f end end
a.filter=D.d
local bz,bI=a.TownArt,a.oy
a.oy=0
bz.draw(g,D.d,aA)bz.pick((D.sel-1)%be+1)fU(g,aA,D.d)a.hit(0,130,480,396,function(d,c)
local f=d and bz.touch(d,c)if f then D.sel=(D.d-1)*be+f;D.mode=nil end
end,'plan')a.oy=bI
if D.mode=='city'and bF(g)then
local M,bv=a.Politics.ensureCityGov(g)a.bold(16,511,b(false,'What to build? Treasury ')..a.dollars(bv),448,19)
local N,h,n=D.menu(g,0,6,635)for f=h,n do
local G=N[f]local y=a.Works.plan(g,D.sel,'build',tostring(G[1]),'city')a.btn(8+(f-h)%2*234,532+A((f-h)/2)*34,230,32,L(G[2])..' '..a.Purse.short(a.Works.usual(g,y)),function()local Q,x=D.canCity(g,D.sel)
if Q then a.Works.tender(y)else a.err=x or b(false,'Not here.')end
end)end
a.bottom(a.go('place'));return
end
local dH,dW,cm=fI(g,D.sel,bi)a.bold(16,511,dH,448,21)a.wrap(dW,536,448,21,#cm>2 and 2 or 3)for f,h in ipairs(cm)do
local eW=#cm>2
local fW=#cm%2==1 and f==#cm
a.btn(8+(f-1)%2*234,(eW and 584 or 614)+A((f-1)/2)*50,fW and 464 or 230,eW and 46 or 60,h[1],h[2])end
a.bottom(a.go(D.back or'place'))end
end,
[38]=function(ak,b,D,a,u,bF,J,T,d_)
return function()local g,p,bi=d_()if not g then a.screen='map';return end
local z,by=p.d,a.Politics
a.header(b(false,'Figures: ')..u.title(p),bF(g)and b(false,'your town')or b(false,'mayor ')..ak.mayor(p))a.tabs({b(false,'People'),b(false,'Buildings'),b(false,'Money')})local c=212
local function R(h,n)a.text(16,c,h,290,19);a.bold(300,c,tostring(n),168,19,true);c=c+31 end
local function aI(s)s=T(s or 0);local o=tostring(s);while true do local f;o,f=o:gsub('^(%-?%d+)(%d%d%d)','%1 %2');if f==0 then break end end;return o end
if p.ghost or not z then a.wrap(b(false,'Nobody lives here.'),212,444,26);a.bottom(a.go('town'));return end
if a.filter==1 then
R(b(false,'People'),aI(z.pop));R(b(false,'Children'),aI(z.kids));R(b(false,'Adults'),aI(z.adults));R(b(false,'Elderly'),aI(z.old))a.line(16,c,464,c);c=c+8
R(b(false,'At work'),aI(z.work));R(b(false,'Looking for work'),aI(z.seek));R(b(false,'Public service'),aI(z.public));R(b(false,'In private firms'),aI(z.private))
a.line(16,c,464,c);c=c+8
R(b(false,'Poor'),aI(z.poor));R(b(false,'Middle'),aI(z.middle));R(b(false,'Rich'),aI(z.rich))a.line(16,c,464,c);c=c+8
R(b(false,'Born and died in a year'),aI(z.births)..' / '..aI(z.deaths));R(b(false,'Doctors'),aI(a.Purse.doctors(g)));R(b(false,'Crimes in a year'),aI(z.crimes))
a.text(16,c+2,b(false,'Care ')..z.care..b(false,' · clean ')..z.clean..b(false,' · safety ')..z.safe..b(false,' · roads ')..z.road,448,18)elseif a.filter==2 then
local N={}for f=1,23 do
local i=p.services and p.services[f]or p.business and p.business[f]
if i and i.count>0 then
local bE,ex,a4,G=11,1,0,0
for ar=1,J(i.open,5)do local m=D.grade(g,f,ar);a4=a4+m;G=G+1;if m<bE then bE,ex=m,ar end end
N[#N+1]={k=f,n=i.count,o=i.open,low=bE,u=ex,avg=G>0 and T(a4/G)or 0}end
end
local h,n=a.pager(716,#N,8)
for m=h,n do
local x=N[m]a.card(8,c-4,464,58,function()local aA=D.plan(g)for v=1,aA.n do if aA[v].t=='obj'and aA[v].k==x.k and aA[v].u==x.u then D.show(g,v);return end end
a.err=b(false,'It is not on the plan.')end)
a.bold(18,c+2,ak.placeName(x.k),290,19)a.bold(316,c+2,x.o..(x.n>x.o and b(false,' of ')..x.n or''),120,19,true)a.text(18,c+28,x.avg>0 and(b(false,'average condition ')..x.avg..'/10'..(x.low<5 and b(false,' · worst ')..x.low..b(false,', needs repair')or''))or b(false,'closed'),440,16)
a.bold(446,c+8,'›',22,26)c=c+62
end
else
local k=by.flow(g)local bK=a.Purse.short
R(b(false,'At work'),aI(k.work));R(b(false,'Average wage'),a.dollars(k.wage)..b(false,'/wk'));R(b(false,'All wages a week'),bK(k.pay))
R(b(false,'Firms'),aI(p.firms));R(b(false,'Their sales a week'),bK(k.sales))for M,f in ipairs({19,20,21,13})do local i=p.business and p.business[f];if i then R('  '..ak.placeName(f)..' · '..i.open,bK(i.sales/by.YEAR))end end
a.line(16,c,464,c);c=c+8
if bF(g)or a.Jobs and a.Jobs.current and a.Jobs.current.cid==g and a.Jobs.current.craftId==16 then
local gn,bv,fs=by.ensureCityGov(g)local gg,cA,f5=by.cityBudgetNumbers(g)R(b(false,'Town treasury'),bK(bv));R(b(false,'Local tax'),gn..'%');R(b(false,'Weekly revenue'),bK(gg));R(b(false,'Weekly spending'),bK(cA))
R(b(false,'Weekly result'),bK(f5));R(b(false,'Approval'),fs..'%')a.btn(8,c+4,464,48,b(false,'Where the money comes from and goes'),function()a.Purse.go('flow')end)else a.wrap(b(false,'Only the mayor and the town hall staff see the treasury and weekly spending.'),c+4,444,24)end
end
a.bottom(a.go('town'))end
end,
[39]=function(au,b,D,a,u,fp)
return function()a.header(b(false,'My places'),b(false,'Tap to see it on the map'))a.tabs({b(false,'Mine'),b(false,'Been there')})local N={}for g,p in ipairs(u.Cities())do
if a.filter==1 then
local dX=D.tags(g)if#dX>0 then N[#N+1]={hex=p.cells[1],cid=g,name=u.title(p),sub=table.concat(dX,', '),key=-#dX}end
elseif au.seenDay[g]and au.visited[g]then
N[#N+1]={hex=p.cells[1],cid=g,name=u.title(p),sub=b(false,'last time ')..fp(au.seenDay[g]),key=-au.seenDay[g]}
end
end
if a.filter==1 then
for M,S in ipairs(a.Transit and a.Transit.vehicles or{})do
if not u.S(S.hex)then N[#N+1]={hex=S.hex,name=a.Transit.name(S),sub=b(false,'left on the way: ')..u.name(S.hex),key=0}end
end
end
table.sort(N,function(h,n)if h.key==n.key then return h.hex<n.hex end;return h.key<n.key end)
if#N==0 then a.wrap(b(false,'Nothing of yours anywhere yet. A home, a job, a plant or a car will appear here by itself.'),216,444,26)end
local h,n=a.pager(716,#N,6)for f=h,n do
local x=N[f]local c=208+(f-h)*83
local ac=x.hex==a.hero or x.cid and x.cid==u.S(a.hero)a.card(8,c,464,77);a.hit(8,c,ac and 464 or 334,77,function()a.sel,a.center,a.layerKey=x.hex,x.hex,nil;a.screen='map'end)a.bold(18,c+7,x.name,310,21)a.wrap(x.sub,c+34,310,19,2)
if ac then a.text(344,c+26,b(false,'you are here'),120,18,true)else a.btn(344,c+10,122,56,b(false,'Go there'),function()a.sel,a.center,a.layerKey=x.hex,x.hex,nil
if x.cid and u.S(a.hero)then a.open('transit',1)else a.screen='trip'end
end)end
end
a.bottom(a.go('map'))end
end,
[40]=function(ab,dh,cq,dr,bt,at)
return function(o,j,aM,gy)if aM>=3 and gy>=1958 and o%5==0 then bt(0.2,0.24,0.8,0.56,54,8,7);at(0.84,0.8,12);at(0.5,0.86,13);return 56
elseif aM>=3 and o%5<=1 or aM==2 and o%6==0 then
bt(0.14,0.2,0.84,0.5,32,4,8);at(0.3,0.76,13);at(0.62,0.8,14);ab.car(0.5,0.95,true);return 36
elseif aM>=2 and o%5==2 then
for f=2,0,-1 do cq(0.12+f*0.25,0.22,0.23,0.4,16,10,'v',2)end
at(0.36,0.84,10);at(0.74,0.86,11);return 30
elseif o%5==3 then
at(0.84,0.72,15);cq(0.16,0.2,0.5,0.42,13,11,o%2==0 and'u'or'v',3);dh(0.14,0.72,0.56,0.9,7);return 30
elseif o%5==4 then
cq(0.52,0.5,0.34,0.32,9,9,'u',2);cq(0.14,0.16,0.34,0.34,10,9,'v',1);at(0.8,0.26,14);at(0.24,0.78,12);return 28
end
at(0.18,0.8,13);cq(0.28,0.24,0.5,0.4,12,11,'u',3);dr(0.1,0.12,0.92,0.92);return 28
end
end,
[41]=function(ab,I,fE,az)
return function(o)local function c3(bd,cj,c0,c1,s,cN)local p,G={bd,cj,0},{}for f=0,s do local m=f/s;local d2=f%2==0 and 15-(o+f)%3*3 or 5+(o+f)%4*2;for M,t in ipairs({bd+(c0-bd)*m,cj+(c1-cj)*m,d2})do p[#p+1]=t end end
for M,t in ipairs({c0,c1,0,bd,cj,0})do p[#p+1]=t end
az(p)if cN then local h,n,j,z={I(bd,cj,0)},{I(c0,c1,0)},{I(c0,c1,8)},{I(bd,cj,8)};ab.hatch(h[1],h[2],n[1],n[2],j[1],j[2],z[1],z[2],3)end
fE(p)end
for f=0,3 do local d,c=I(0.2+f*0.2,0.84+(f%2)*0.06,0);ab.path({d-4,c,d-1,c-4,d+3,c-3,d+5,c,d-4,c})end
c3(0.2,0.66,0.72,0.66,4);c3(0.72,0.66,0.72,0.2,3,true)az({0.3,0.3,0,0.6,0.5,16});c3(0.2,0.2,0.2,0.62,3);c3(0.2,0.2,0.72,0.2,4)return 24
end
end,
[42]=function(a,dh,fR,E,J,bt,at,cC)
return function(r)local eO=r and a.Home and a.Home.shape and a.Home.shape(r)or{2}local k,t=#eO,0
for M,s in ipairs(eO)do t=E(t,s)end
local z=0.16+t*0.11
local dw=4+k*9
local bd=0.5-z/2
if r and a.Market and not a.Market.hasYard(r)then bt(0.18,0.2,0.8,0.56,36,4,7);at(0.4,0.8,12)
return 40 end
at(0.88,0.78,14);fR(bd,0.24,bd+z,0.62,dw,10);cC(bd,0.24,bd+z,0.62,0,dw,{nl=J(8,t+1),fl=k,wh=5});dh(0.16,0.74,0.6,0.9,7)return dw+14
end
end,
[43]=function(ab,aK,I,a,fw,cM,fG,em,dr,en,dt,az,E,f4,aB,dQ,bt,at,cC,eY,e0,gx)
return function(g,p,v,l)local o=aB(g*43+v,841,1000)local aM=p.class or 1
if l.t=='obj'then local k=aK[l.k];local r=20;if not l.open then cM()end;if k then r=k(o,a.year,aM,not l.open)end;return r end
if l.t=='own'then
local m=l.o
if m.w and m.k=='raze'then az({0.8,0.26,0,0.8,0.26,50,0.3,0.26,50,0.3,0.26,47,0.83,0.26,47,0.83,0.26,0});az({0.4,0.26,47,0.4,0.26,26});return E(52,dQ(o))end
if m.w then return gx()end
if m.k=='m'then local f=tonumber(m.s)or m.s;if f=='homes'or f=='social'then bt(0.12,0.5,0.86,0.74,26,3,8);bt(0.12,0.12,0.86,0.34,34,4,8);return 40 end;return(aK[f]or aK[20])(o,a.year,aM)end
if m.k=='firm'then
for M,k in ipairs(a.Biz.firms)do if k.id==m.f then local f=not a.Biz.retail(k)and 13 or k.fmt==1 and 21 or 19;return aK[f](o,a.year,aM,k.cond<=0 or k.conserved)end end
return eY(o)elseif m.k=='shop'then ab.smoke(0.8,0.3,40,7);fG(0.8,0.3,3,2,0,40);dt(0.1,0.16,0.4,0.84,13,9,'v');cC(0.1,0.16,0.4,0.84,0,13,{nl=2});dt(0.42,0.4,0.72,0.84,13,9,'v');cC(0.42,0.4,0.72,0.84,0,13,{nl=2});return 44
elseif m.k=='store'then dt(0.1,0.16,0.88,0.7,15,10,'u',4);az({0.4,0.7,0,0.4,0.7,11,0.6,0.7,11,0.6,0.7,0,0.4,0.7,11});cC(0.1,0.16,0.88,0.7,0,15,{});ab.car(0.5,0.88,true);return 30
elseif m.k=='block'then local s=#m.g;bt(0.14,0.2,0.84,0.6,s*10+4,s,7,3);if math.abs(m.g[1][1])>=2 and math.abs(m.g[1][1])<=4 then fw(0.2,0.78,0.6,9)end;ab.car(0.5,0.92,true);return s*10+8
elseif m.k=='rent'then bt(0.14,0.2,0.84,0.6,38,4,8,3);at(0.4,0.86,12);return 42
elseif m.k=='home'then
return f4(a.Works.homeAt(g,v))end
local d,c=I(0.5,0.78,0);ab.path({d,c,d,c-12,d-9,c-12,d-9,c-20,d+9,c-20,d+9,c-12,d,c-12});ab.mark({d-9,c-20,d+9,c-20,d+9,c-12,d-9,c-12})dr(0.08,0.08,0.93,0.93)if m.b=='house'then return em(o,4,aM,a.year)elseif m.b=='wood'then return e0(o)elseif m.b=='ruin'then return dQ(o)elseif m.b=='field'then return en(o)
elseif m.b=='bld'and aK[m.bk]then cM();return aK[m.bk](o,a.year,aM,true)or 20 end
return 20
end
if aK[l.t]then return aK[l.t](o,a.year,aM)end
if l.t=='wood'then return e0(o)elseif l.t=='field'then return en(o)elseif l.t=='ruin'then return dQ(o)elseif l.t=='house'then return em(o,l.c or 5,aM,a.year)end
return eY(o)end
end,
[44]=function(d4,d6,d7,bl,bN,ab,b2,cH,fK,az,E,J,f7)
return function(g,p,z,aA)
ab.begin(0,cH,479,d4,bl,bN,d6,d7)local eT={}for a4=18,-8,-1 do
for v=E(-5,a4-11),J(11,a4+5)do
local V=a4-v
local d,c=d6+(v-V)*bl,d7+(v+V+1)*bN
if d>-bl and d<480+bl and c>cH-bN and c<d4+bN+30 then
ab.at(v,V)if v>=0 and v<b2 and V>=0 and V<b2 then
local s=(z-1)*b2*b2+V*b2+v+1
eT[V*b2+v+1]=fK(g,p,s,aA[s])or 10
az({0.04,0.96,0,0.96,0.96,0,0.96,0.04,0,0.04,0.04,0,0.04,0.96,0})elseif not(ab.lod>1 and(v+V)%2==0)then f7(g,p,z,v,V)end
end
end
end
ab.at(0,0)if not p.ghost then
for f=0,3 do ab.car(0.6+(g*7+f*31)%50/10,({3,1,5,2})[f+1],true)end
for M,h in ipairs({2.96,3.04})do az({h,6,0,h,11,0});az({h,0,0,h,-6,0});az({6,h,0,11,h,0});az({0,h,0,-6,h,0})end
end
return ab.tidy(),eT
end
end,
[45]=function(c6,bl,bN,cH,a,A,E)
return function(s)local d,c=c6.spot(s)local r=c6.cache and c6.cache.tall[s]or 20
a.g:polyline({d-bl+3,c,d,c-bN+3,d+bl-3,c})for m=0,3 do a.g:polyline({d-bl+1+m,c,d,c+bN-1-m,d+bl-1-m,c})end
local cd=E(cH+24,c-r-4)local e,aT={},false
for f=0,16 do
local t=f<=7 and f or A((7.5*7.5-(f-9)*(f-9))^0.5+0.5)if f>7 then t=E(0,t)end
local h,n=d-t,d+t
if aT then h,n=n,h end;aT=not aT
e[#e+1]=h;e[#e+1]=cd-f;e[#e+1]=n;e[#e+1]=cd-f
end
a.cut(d-9,cd-18,19,13);a.g:polyline(e);a.cut(d-2,cd-12,5,5)end
end,
[46]=function(fa,O,D,a,aX,E,T)
return function(g,v,h,aC,a1)local l=D.plan(g)[v]local cD=O.wage(g)local y={cid=g,i=v,a=h,key=aC,pay=a1,mw=0,mat=0}if h=='raze'or h=='move'then
local aV=O.razeMan(l)if h=='raze'then y.mw,y.mat=aV,O.razeMat(g,aV)else y.mat=T(aV*cD*1.35);y.rmw=aV end
if l.t=='house'and a1=='city'then y.mat=y.mat+O.comp(g,v)end
end
if h=='build'or h=='move'then
local aV
if a1=='city'then aV=fa[tonumber(aC)or aC]or 20;y.mat=y.mat+O.buildMat(g,aV)if h=='build'then local q=O.razeMan(l);aV=aV+q;if l.t=='house'then y.mat=y.mat+O.comp(g,v)end end
else
local j=D.buildCost(g,aC,D.firmNear(g,v))aV=E(4,T(j*0.52/cD));y.mat=T(j*0.35)end
y.mw=y.mw+aV
end
if h=='floor'then
local n=l.o
if n.add then y.mw=E(1,aX(n.add.mw or 1))else local j=a.Block.floorCost(g,n.g,n);y.mw,y.mat,y.c=E(4,T(j*0.52/cD)),T(j*0.35),j end
end
if h=='go'then y.mw=E(1,aX(l.o.mw or 1));y.mat=0 end
return y
end
end,
[47]=function(e3,O,aX,A,E,J,f6,X,aB,T)
return function(y)local ao,cD,n={},O.wage(y.cid),A(X()/14)local o,aw=y.cid*1000+y.i,O.k(y)local dK=O.big(y)or 1
local aV,f2=y.mw/dK,y.mat/dK
for f=1,3 do
local function q(m,s)return aB(o+f*7,n*5+861+m,s)end
local s=f==1 and 1+q(1,3)or f==2 and 4+q(1,3)or 9+q(1,5)
s=J(s,E(f+1,aX(aV/(f==3 and 1.2 or 2))))if y.a=='floor'then s=J(s,E(f,aX(aV/(f==3 and 5 or 7))))end
local eZ=E(1,aX(aV/s))local f1=f==1 and 7+q(2,8)or f==2 and 20+q(2,10)or 38+q(2,17)local aF=T(s*eZ*cD*(f==1 and 0.9 or f==3 and 1.15 or 1)*(1+f1/100)+f2)
if aw>1 then aF=f6(aF*aw)end
ao[f]={name=e3[f][q(3,5)],n=s,pace=s*dK,men=y.pay=='city'and T(s*E(1,aw/12))or T(s*E(1,aw/2)),weeks=eZ,price=aF,first=aX(aF*0.4),k=f,late=f==1 and 48+q(4,17)or f==2 and 22+q(4,13)or 5+q(4,8),
scam=f==1 and 1+q(5,2)or f==2 and 1 or 0,early=f==1 and 0 or f==2 and 8+q(6,7)or 32+q(6,16)}end
return ao
end
end,
[48]=function(e1,ak,O,D,u,A,E,T)
return function(g,v,fD)local l=D.plan(g)[v]local p=u.Cities()[g]local f=l.t=='obj'and l.k or l.t=='own'and l.o.k=='m'and(tonumber(l.o.s)or l.o.s)or l.t
if l.t=='house'then return 3+A((l.c or 5)*0.7)end
if f=='park'or f=='sq'then return 5+(p.class or 1)elseif f=='church'then return 14 elseif f=='homes'or f=='flat'or f=='social'then return 9 end
local h=e1[f]if not h then return l.t=='obj'and ak.private(f)and 10 or 0 end
if l.t=='obj'and not l.open then return 1 end
local M,f_,eq,bp=O.loss(g,f)local aE=bp-f_+eq-1
if l.t=='own'and bp==0 then aE=eq-1 end
local s=aE>=E(1,bp)and 1 or aE>=1 and E(2,T(h[1]/(aE+1)))or h[1]
return fD and E(1,T(s*0.6))or s
end
end,
[49]=function(K,ak,b,O,D,a,cr,X,cY)
return function(g,v)local Q,G=O.can(g,v,'close');if not Q then return false,G end
local l=D.plan(g)[v]if l.t~='obj'then return false end
local aC=cr(l)local cf=(O.gone[g]or{})[aC]if not cf and not l.open then return false,b(false,'It is already closed for lack of money.')end
if cf and D.grade(g,l.k,l.u)<=1 then return false,b(false,'The building has fallen apart. It can only be pulled down.')end
local s=O.anger(g,v,true)return K.tx(function()if cf then cY(g,aC,nil);a.Politics.changeApproval(g,2)else cY(g,aC,X());a.Politics.changeApproval(g,-s)end
ak.refresh();D.touch()a.log(b(false,'Mayor'),ak.placeName(l.k)..(cf and b(false,': open again.')or b(false,': closed, approval -')..s..'%.'))return true
end)end
end,
[50]=function(K,ak,am,b,O,L,D,a,aX,A,cr,E,J,ap,a1,a2,cY)
return function(y,W)local g,v=y.cid,y.i
local l=D.plan(g)[v]local q
local j=ap(g)[v]local aY=y.pay=='city'local k=not aY and(y.key=='shop'or y.key=='store')and D.firmNear(g,v)or nil
local b4=0
if y.a=='raze'then
if aY then local Q,G=O.can(g,v,'raze');if not Q then return false,G end;b4=(l.t=='ruin'or l.t=='wood'or l.t=='field')and 0 or O.anger(g,v)end
q={k='raze',to=aY and'clear'or'lot',c=j and j.c or nil,b=j and j.b or nil,bk=j and j.bk or nil}elseif y.a=='build'then
if aY then q={k='m',s=y.key};if l.t=='house'then b4=O.anger(g,v)end else q={k=y.key,f=k and k.id or nil,c=(j and j.c or 0)+O.usual(g,y)}end
elseif y.a=='move'then
local Q,G=O.can(g,v,'move');if not Q then return false,G end
local V=D.site(g)if not V then return false,b(false,'There is no free land left in the town.')end
q={k='m',s=y.key,mv=v,rw=y.rmw}
v=V
elseif y.a=='floor'then q=j and(j.add or{k='floor',c=y.c})else q=j end
if not q or y.a=='floor'and W.crew then return false end
local cd=aY and'c'or nil
local bn={py=q.py or cd,f=q.f or k and k.id}local aN=W.crew and y.mat or W.first
if a2(bn,g)<aN then return false,(bn.py=='c'and b(false,'The treasury has ')..a.dollars(a2(bn,g))..b(false,', you need ')or b(false,'You need '))..a.dollars(aN)..'.'end
local dv
if W.crew then
local ba
dv,ba=O.hands(g)if aY or not dv or W.crew>ba then return false,b(false,'There are no free workers.')end
end
return K.tx(function()a1(bn,g,aN)q.py=bn.py
q.mw=y.mw;q.st=nil
if W.crew then q.cw={f=dv.id,n=W.crew};q.ct=nil;q.w=O.crewWeeks(y.mw,W.crew)
else
local cx=W.price-W.first
q.cw=nil;q.w=W.weeks
q.ct={n=L(W.name),p=W.pace or W.n,r=cx,q=aX(cx/W.weeks),d=W.late,s=W.scam,e=W.early,t=W.weeks}end
if y.a=='raze'then
local aC=cr(l)if aC then cY(g,aC,'x')end
if not aY and l.t=='own'then
local m=l.o
if m.k=='home'then local r=O.homeAt(g,v);if r then am.removeProp(g,r)end
elseif m.k=='shop'then local x=O.firm(m.f);if x then a.Plant.rooms(x);x.ext=E(0,(x.ext or 1)-1);a.Plant.shrink(x);q.b=nil end end
end
end
if y.a=='floor'then j.add=q else ap(g)[v]=q end
if b4>0 then a.Politics.changeApproval(g,-b4)end
if aY and l.t=='obj'and ak.private(l.k)then a.Mayor.susp=J(100,a.Mayor.susp+14)end
D.touch();ak.refresh()local bw=q.k=='raze'and b(false,'demolition')or q.mv and b(false,'moving: ')..a.lower(D.ownName(q))or D.ownName(q)
a.log(aY and b(false,'Mayor')or b(false,'Building'),b(false,'Started: ')..bw..', '..(q.ct and q.ct.n or b(false,'own workers'))..b(false,', weeks: ')..q.w..(b4>0 and b(false,'. Approval -')..b4..'%'or'')..'.')
D.sel=v;D.d=A((v-1)/36)+1
return true
end)end
end,
[51]=function(b,L,D,a)
return function(y)
if y.a=='sec'then return b(false,'Extension')end
local l=D.plan(y.cid)[y.i]if y.a=='build'then return b(false,'Build: ')..(y.pay=='city'and L(D.MKEY[y.key][2])or({shop=b(false,'workshop'),store=b(false,'warehouse'),home=b(false,'house'),rent=b(false,'tenement')})[y.key]or a.Block.label(y.key))end
if y.a=='move'then return b(false,'Move: ')..D.nameOf(y.cid,y.i)end
if y.a=='floor'then return b(false,'Add a floor')end
if y.a=='go'then return b(false,'Finish what was begun')end
if l.t=='own'and l.o.k=='lot'and l.o.b and l.o.b~='wood'then return(l.o.b=='house'and b(false,'Pull down: ')or b(false,'Clear: '))..a.lower(L(D.LAND[l.o.b]))end
return(l.t=='own'and l.o.b=='wood'or l.t=='wood')and b(false,'Fell the grove')or b(false,'Pull down: ')..D.nameOf(y.cid,y.i)end
end,
[52]=function(b,O,L,D,a,ap,a2,eU)
return function()local y=O.job
if not y then a.screen='town';return end
local g=y.cid
local aY=y.pay=='city'
local eK=ap(g)[y.i]local f3=a2({py=aY and'c'or nil,f=y.fid or eK and eK.f or(y.key=='shop'or y.key=='store')and(D.firmNear(g,y.i)or{}).id or nil},g)a.header(eU(y),(aY and b(false,'treasury ')or b(false,'you have '))..a.dollars(f3)..b(false,' · a worker gets ')..a.dollars(O.wage(g))..b(false,'/wk'))
local function a_(W)if y.a=='sec'then
local Q,G=a.Plant.begin(y,W)if Q then O.job=nil;a.screen='plant'else a.err=G or b(false,'Not now.')end
return
end
local Q,G=O.start(y,W)if Q then O.job=nil;a.screen=y.a=='floor'and'block'or'town';D.cid=g;D.mode=nil else a.err=G or b(false,'Not now.')end
end
local c=74
local cy=(y.a=='raze'or y.a=='build'and D.plan(g)[y.i].t=='house')and aY and O.anger(g,y.i)or 0
local Z=(D.plan(g)[y.i]or{}).t
if Z=='ruin'or Z=='wood'or Z=='field'then cy=0 end
for M,k in ipairs(O.offers(y))do
a.card(8,c,464,130)a.bold(18,c+7,L(k.name),440,20)a.text(18,c+35,b(false,'people ')..k.men..b(false,' · weeks ')..k.weeks..b(false,' · total ')..a.dollars(k.price),440,19)a.text(18,c+61,b(false,'may be late: ')..k.late..'%'..(k.early>0 and k.weeks>1 and b(false,' · early: ')..k.early..'%'or''),440,17)
a.text(18,c+85,k.scam>0 and b(false,'may vanish')or b(false,'never let down'),270,17)a.text(18,c+106,k.scam>0 and b(false,'with the advance: ')..k.scam..'%'or b(false,'anybody'),270,17)a.btn(266,c+82,198,42,b(false,'Advance ')..a.dollars(k.first),function()
a.confirm(eU(y)..'?',L(k.name)..b(false,': advance ')..a.dollars(k.first)..b(false,' now, the rest ')..a.dollars(k.price-k.first)..b(false,' in weekly parts.')..(cy>0 and b(false,' Approval -')..cy..'%.'or''),function()a_(k)end,b(false,'Hire'))
end)c=c+136
end
if y.a=='floor'then
a.wrap(b(false,'The building goes on working, but it is noisy above: income is a fifth lower and some tenants leave. They will be back.'),c+6,444,23,4)
elseif not aY then
local k,ba=O.hands(g)a.bold(16,c+4,b(false,'With your own workers'),448,19)if k then
a.text(16,c+30,k.name..b(false,': free ')..ba..b(false,' · materials ')..a.dollars(y.mat),448,17)local d=8
for M,s in ipairs(ba>=100 and{20,60,100}or ba>=20 and{5,10,20}or{1,3,6})do
if s==1 or s<=ba then
a.btn(d,c+54,150,50,s..b(false,' ppl · ')..O.crewWeeks(y.mw,s)..b(false,' wk'),function()a_({crew=s})end)d=d+157
end
end
a.wrap(b(false,'Wages go on as usual, but the shop has fewer hands. You can add or recall people later.'),c+112,444,20,3)
else a.wrap(b(false,'You need a business in this town with workers to spare.'),c+30,444,21,2)end
else
a.wrap((cy>0 and b(false,'People will be angry: approval -')..cy..'%. 'or'')
..(y.a=='move'and b(false,'First the new one is built, then the same people pull down the old one. The town loses nothing.')or y.key=='social'and(function()local h,n=O.social(g,y.i);return b(false,'When it is finished, the poor add +')..h..b(false,'%, the well-off neighbours take -')..n..'%.'end)()
or b(false,'New bidders come every two weeks. If the treasury is empty, the work stops.')),c+6,444,22,5)end
a.bottom(a.go(y.a=='sec'and'plant'or y.a=='floor'and'block'or'town'))
end
end,
[53]=function(ak,b,O,D,a,u,cr,bF)
return function()local g,v=D.cid or u.S(a.hero),D.sel
if not g or not v or not bF(g)then a.screen='town';return end
local l=D.plan(g)[v]local dH=D.nameOf(g,v)local M,bv,fq=a.Politics.ensureCityGov(g)a.header(dH,b(false,'treasury ')..a.dollars(bv)..b(false,' · approval ')..fq..'%')
local c=76
local function cu(dA,dU,bU)a.card(8,c,464,92,bU)a.bold(18,c+8,dA,436,21)a.wrap(dU,c+37,436,22,2)c=c+100
end
local function dY(bU)return function()local Q,G=bU();if not Q then a.err=G or b(false,'Not now.')end end end
local Q,b0=O.can(g,v,'raze')
if not Q then a.wrap(b0 or b(false,'The town can do nothing with this plot.'),84,444,25);a.bottom(a.go('town'));return end
local h=O.anger(g,v)local dN=l.t=='ruin'or l.t=='wood'or l.t=='field'local eI=O.plan(g,v,'raze',nil,'city')
local aC=l.t=='obj'and tostring(l.k)or l.t=='own'and l.o.s or l.t
local cf=l.t=='obj'and O.gone[g]and O.gone[g][cr(l)]local dR=l.t=='obj'and ak.private(l.k)if D.MKEY[aC]and not dR then
local eA=O.plan(g,v,'move',aC,'city')cu(b(false,'Move · about ')..a.dollars(O.usual(g,eA)),b(false,'build a new one on free land, then pull this down; nobody is hurt'),function()O.tender(eA)end)
end
if l.t=='obj'and not dR then
local i=D.grade(g,l.k,l.u)if l.open and i<9 then cu(b(false,'Repair · ')..a.dollars(D.fixCost(g,l.k,i)),b(false,'condition ')..i..b(false,'/10, will rise by 4; approval +2%'),dY(function()return D.repair(g,l.k,l.u)end))end
if cf then cu(b(false,'Open again'),b(false,'condition ')..i..b(false,'/10, approval +2%; the service will cost money again'),dY(function()return O.close(g,v)end))elseif l.open then cu(b(false,'Close · approval -')..O.anger(g,v,true)..'%',b(false,'free and saves the budget, but the building decays and falls apart in about two years'),dY(function()return O.close(g,v)end))end
end
local gm=dN and b(false,'nobody minds')or b(false,'approval -')..h..'%'local cn=dR and b(false,'; the owner will complain, auditors may notice')or l.t=='obj'and h>=5 and b(false,'; the town has no other')or l.t=='house'and b(false,'; the price includes paying off the tenants')or''
cu(b(false,'Pull down · about ')..a.dollars(O.usual(g,eI)),gm..cn,function()O.tender(eI)end)a.wrap(b(false,'The wise order: build a replacement first, then pull down. The freed plot can take any building.'),c+6,444,23,3)
a.bottom(a.go('town'))end
end,
[54]=function(e2,av,a,u,ee,di,E,J,aB,T)
return function(g)local p=u.Cities()[g]if not p or p.ghost then return{}end
local n,ao=di(14),{}local cL={}local eQ=false
for M,j in ipairs(p.cells)do for z=1,6 do local s=u.near(j,z);if s and u.W(s)~=nil then eQ=true end end end
for M,o in ipairs(e2)do
if a.year>=o[4]and a.year<=o[5]+22 and(o[2]~='boat'or eQ)then cL[#cL+1]=o end
end
local s=3+J(3,p.class)local cB={}for f=1,s do
local o=cL[aB(g*71+f,n+91,#cL)]if o and not cB[o[1]]then
cB[o[1]]=true
local bj=a.year<=o[5]and aB(g*73+f,n+92,3)==1 and(o[2]~='car'or p.class>=2)
local bT=bj and 10 or 1+aB(g*79+f,n+93,8)local eN=bj and 10 or J(9,bT+aB(g*83+f,n+94,3)-1)local ct=a.year>o[5]and 0.8 or 1
local aF=E(4,T(o[6]*(bj and 1 or(0.16+0.065*eN))*ct*(88+aB(g*89+f,n+95,27))/100))local aC=g..':'..n..':'..o[1]
if not av.sold[aC]then ao[#ao+1]={s=o,new=bj,cond=bT,said=eN,price=aF,key=aC,who=ee[aB(g+f*7,n+96,#ee)]}end
end
end
return ao
end
end,
[55]=function(K,b,av,L,bP,a,A,E,X)
return function(l)
local e=a.person
if e.cash<l.price then return false,b(false,'You are short of ')..a.dollars(l.price-e.cash)..'.'end
return K.tx(function()e.cash=e.cash-l.price
av.sold[l.key]=X()local c2=1
for M,S in ipairs(bP.vehicles)do c2=E(c2,S.id+1)end
bP.vehicles[#bP.vehicles+1]={id=c2,kind=l.s[2],hex=a.hero,cond=l.cond,fuel=l.s[2]=='car'and A(l.s[10]/(l.new and 1 or 3))or 0,m=l.s[1]}bP.activeVid=c2;bP.syncHere()a.log(b(false,'Purchase'),L(l.s[3])..', '..a.dollars(l.price)..'.')
if l.said>l.cond then a.err=b(false,'It turned out the condition is not ')..l.said..b(false,' but ')..l.cond..'/10.'end
return true
end)end
end,
[56]=function(a,u,A)
return function(d,c,o)
local aq,bI=u.Art,a.oy
c=c+bI;a.oy=0
local ay,f=o[1],o[2]local function bM(ax,q)aq.stroke({ax-q,c,ax-A(q*0.7),c-A(q*0.7),ax,c-q,ax+A(q*0.7),c-A(q*0.7),ax+q,c,ax+A(q*0.7),c+A(q*0.7),ax,c+q,ax-A(q*0.7),c+A(q*0.7),ax-q,c});aq.ink(ax-1,c-1,3,3)end
if ay==1 or ay==9 then
bM(d+12,10);bM(d+46,10)aq.stroke({d+12,c,d+22,c-16,d+40,c-16,d+28,c,d+12,c,d+22,c-16,d+20,c-20,d+26,c-20,d+22,c-16,d+28,c,d+40,c-16,d+46,c,d+39,c-22,d+45,c-24})if ay==9 then aq.ink(d+24,c-12,14,9);aq.ink(d+18,c-22,18,4)end
elseif f=='cart'then
bM(d+14,9);bM(d+46,9)aq.stroke({d+4,c-10,d+58,c-10,d+62,c-22,d+2,c-22,d+4,c-10,d+4,c-16,d+60,c-16})if ay==4 then aq.stroke({d+4,c-22,d+6,c-38,d+20,c-43,d+44,c-43,d+58,c-38,d+60,c-22,d+44,c-22,d+44,c-43,d+20,c-43,d+20,c-22})elseif ay==3 then aq.stroke({d+4,c-22,d+8,c-36,d+30,c-38,d+34,c-30,d+14,c-22})end
aq.stroke({d+60,c-14,d+74,c-12})elseif f=='boat'then
aq.stroke({d+2,c-8,d+70,c-8,d+60,c+4,d+12,c+4,d+2,c-8,d+12,c-4,d+66,c-4})if ay==16 then aq.stroke({d+34,c-8,d+34,c-44,d+60,c-12,d+34,c-12,d+34,c-40,d+14,c-12,d+34,c-12})elseif ay==17 then aq.stroke({d+24,c-8,d+28,c-20,d+46,c-20,d+50,c-8,d+37,c-8,d+37,c-20})end
aq.stroke({d-2,c+8,d+8,c+6,d+18,c+8,d+28,c+6,d+38,c+8,d+48,c+6,d+58,c+8,d+70,c+6})elseif ay==8 or ay==14 then
bM(d+14,8);bM(d+58,8)aq.stroke({d+2,c-5,d+2,c-30,d+42,c-30,d+42,c-5,d+2,c-5,d+2,c-22,d+42,c-22,d+42,c-14,d+2,c-14})aq.stroke({d+44,c-5,d+44,c-28,d+58,c-28,d+63,c-16,d+72,c-14,d+72,c-5,d+44,c-5});aq.stroke({d+48,c-17,d+48,c-24,d+56,c-24,d+59,c-17,d+48,c-17})
else
local bE=ay==13 or ay==10 or ay==12
bM(d+15,8);bM(d+56,8)aq.stroke({d+2,c-4,d+2,c-15,d+14,c-18,d+20,c-(bE and 29 or 33),d+(bE and 42 or 46),c-(bE and 29 or 33),d+(bE and 52 or 48),c-18,d+70,c-14,d+72,c-4,d+2,c-4,d+2,c-10,d+72,c-10})aq.stroke({d+19,c-18,d+23,c-27,d+32,c-27,d+32,c-18,d+19,c-18});aq.stroke({d+35,c-18,d+35,c-27,d+42,c-27,d+46,c-18,d+35,c-18})
end
a.oy=bI
end
end,
[57]=function(K,b,av,L,a,u,fC,A,X)
return function()local g,e=u.S(a.hero),a.person
local p=g and u.Cities()[g]if not p or p.ghost then a.screen='map';return end
a.header(b(false,'Vehicle market'),b(false,'Wallet ')..a.dollars(e.cash)..b(false,' · offers change every two weeks'))
local N=av.vehicles(g)if#N==0 then a.wrap(b(false,'Nobody is selling anything now. Come back in a couple of weeks.'),84,444,26)end
local h,n=a.pager(632,#N,4)for f=h,n do
local l=N[f]
local o,c=l.s,70+(f-h)*138
local cS=l.new or av.sharp(e)or av.seen[l.key]a.card(8,c,464,132)fC(20,c+56,o)a.bold(108,c+8,L(o[3]),240,20)a.bold(352,c+8,a.dollars(l.price),112,20,true)a.text(108,c+34,l.new and b(false,'new, 10/10')or cS and(b(false,'checked: ')..l.cond..'/10')or(b(false,'the owner says ')..l.said..'/10'),250,17)
a.text(108,c+56,L(o[13])..(l.new and''or' · '..L(l.who)),356,16)a.text(18,c+80,b(false,'cargo +')..o[11]..b(false,' kg')..(o[10]>0 and b(false,' · tank ')..o[10]or''),216,16)a.text(18,c+102,b(false,'an hour: ')..A(5/o[8]+0.5)..b(false,' km on a road'),216,16)
if not cS then
a.btn(236,c+80,112,46,b(false,'Check $3'),function()if e.cash<3 then a.err=b(false,'You need $3.');return end
K.tx(function()e.cash=e.cash-3;av.seen[l.key]=X()end)a.err=l.cond<l.said and b(false,'The mechanic shook his head: really ')..l.cond..'/10.'or b(false,'The mechanic nodded: the owner is honest.')
end)end
a.btn(352,c+80,112,46,b(false,'Buy'),function()a.confirm(b(false,'Buy: ')..L(o[3])..'?',b(false,'Price ')..a.dollars(l.price)..b(false,', condition ')..(cS and l.cond or l.said)..'/10'..(cS and''or b(false,' by the owner\'s word'))..b(false,'. You have ')..a.dollars(e.cash)..'.',function()
local Q,G=av.buyVehicle(l);if Q then a.open('transit',2)else a.err=G end
end,b(false,'Buy'))end)end
a.bottom(a.go('transit'))end
end,
[58]=function(c7,am,av,u,di,E,J,aB,T)
return function(g)local p=u.Cities()[g]local cK=p and not p.ghost and am.homePrice(p)if not cK then return{}end
local n,ao,cB=di(28),{},{}for f=1,3+J(3,p.class)do
local ci=aB(g*61+f,n+71,#c7)local eX=aB(g*71+f,n+74,#c7[ci][8])local r=c7[ci]if p.class>=r[6]and not cB[ci]then
cB[ci]=true
local bT=1+aB(g*67+f,n+72,9)local aC='h'..g..':'..n..':'..ci
if not av.sold[aC]then
local dP=0
for M,m in ipairs(r[8][eX])do dP=dP+m end
ao[#ao+1]={tp=ci,h=r,shape=r[8][eX],rooms=dP,cond=bT,key=aC,price=E(20,T(cK*r[2]*(0.34+0.07*bT)*(90+aB(g+f,n+73,21))/100))}end
end
end
table.sort(ao,function(d,c)return d.price<c.price end)
return ao
end
end,
[59]=function(K,ak,am,b,av,L,a,u,E,X,T)
return function(g,l)local e,p=a.person,u.Cities()[g]if e.cash<l.price then return false,b(false,'You are short of ')..a.dollars(l.price-e.cash)..'.'end
return K.tx(function()e.cash=e.cash-l.price
local eL=T((ak.monthlyRoomRent(p)or 40)*l.h[2])
local ai={}for f in pairs(l.h[5])do ai[f]=1 end
local bj={cond=l.cond,upkeep=E(4,T(eL*0.18)),tenant=false,rentRate=eL,tp=l.tp,f=l.h[2],up=ai}a.Home.rooms(bj,l.shape)for v,r in pairs(a.Owner.notice(g))do if r~=true and r.key==l.key then bj.at=v end end
a.estate=am.addProp(g,bj)if bj.at then a.Town.own[g]=a.Town.own[g]or{};a.Town.own[g][bj.at]={k='home'};a.Town.touch()end
av.sold[l.key]=X()a.log(b(false,'Home'),L(l.h[1])..', '..u.title(p)..b(false,': bought for ')..a.dollars(l.price)..'.')
return true
end)end
end,
[60]=function(b,av,L,a,u,dy)
return function()local g,e=u.S(a.hero),a.person
local p=g and u.Cities()[g]if not p or p.ghost then a.screen='map';return end
a.header(b(false,'Homes for sale'),u.title(p)..b(false,' · wallet ')..a.dollars(e.cash)..b(false,' · new every month'))
local N=av.homes(g)if#N==0 then a.wrap(b(false,'Nothing is for sale now. Come back in a month.'),84,444,26)end
local h,n=a.pager(632,#N,4)for f=h,n do
local l=N[f]local c=70+(f-h)*138
a.card(8,c,464,132)
dy(14,c+84,l.shape,l.h[4])a.bold(104,c+8,L(l.h[1]),250,20)a.bold(356,c+8,a.dollars(l.price),108,20,true)a.text(104,c+34,b(false,'rooms ')..l.rooms..(#l.shape>1 and b(false,', floors ')..#l.shape or'')..b(false,' · cond. ')..l.cond..'/10'..(l.h[4]and b(false,' · yard')or''),356,17)
a.text(104,c+56,L(l.h[7]),356,16)local d={}for M,ar in ipairs(a.Home and a.Home.UP or{})do if l.h[5][ar[1]]then d[#d+1]=a.lower(a.Home.upName(ar,g))end end
for M,ar in ipairs(a.Home and a.Home.ROOMS or{})do if l.h[5][ar[1]]then d[#d+1]=a.lower(L(ar[2]))end end
a.text(18,c+94,#d>0 and b(false,'included: ')..table.concat(d,', ')or l.cond<4 and b(false,'needs a lot of repair')or'',326,16)
a.btn(352,c+80,112,46,b(false,'Buy'),function()a.confirm(b(false,'Buy: ')..L(l.h[1])..'?',b(false,'Price ')..a.dollars(l.price)..b(false,', condition ')..l.cond..b(false,'/10. You have ')..a.dollars(e.cash)..'.',function()
local Q,G=av.buyHome(g,l);if Q then a.screen='estate'else a.err=G end
end,b(false,'Buy'))end)end
a.bottom(a.go('housing'))end
end,
[61]=function(K,am,b,av,fl,a,u,dy,E,T)
return function()local r,g=a.Home.target()if not r then a.screen=u.S(a.hero)and'housing'or'map';return end
local e,p=a.person,u.Cities()[g]
local ai=r.up or{}local ew=r==am.ownedHome[g]and e.housing=='own'a.header(av.homeName(r),u.title(p)..b(false,' · condition ')..r.cond..'/10 · '..fl(r.cond))a.card(8,72,464,96)dy(14,160,a.Home.shape(r),av.hasYard(r))
a.text(116,82,b(false,'Upkeep $')..E(1,T(r.upkeep/4))..b(false,' a week'),348,18)a.text(116,108,b(false,'Would sell for ')..a.dollars(am.homeValue(g,r)),348,18)a.bold(116,134,r.tenant and(r.cond>=3 and b(false,'Income $')..am.rentIncome(r,p)..b(false,' a week')or b(false,'No tenants: needs repair'))or ew and b(false,'You live here')or b(false,'Empty'),348,19)
a.bold(16,182,b(false,'How it is used'),448,19)local function dF(c,bH,dA,dU,bU)a.card(8,c,464,58,bU)if bH then a.box(11,c+3,458,52);a.box(12,c+4,456,50)end
a.bold(20,c+6,(bH and'● 'or'')..dA,440,19)a.text(20,c+32,dU,440,16)end
dF(210,ew,b(false,'I live here'),b(false,'your own home: +75 energy, stress -8 a night'),function()if a.Home.ownRooms(r)==0 then a.err=b(false,'Every room is let, there is nowhere to sleep. Keep at least one.');return end
K.tx(function()am.moveInto(g,r)end)end)dF(274,r.tenant and r.mode==nil,b(false,'Let to a family'),'$'..am.rentIncome(r,p,'family')..b(false,' a week, calm wear'),function()if r.cond<3 then a.err=b(false,'Repair first: at least 3/10.');return end
K.tx(function()r.tenant,r.mode=true,nil;am.syncHousing()end)if e.housing=='none'then a.err=b(false,'Let. Now you need a bed yourself: see Where I live.')end
end)local dj=a.Home.roomIncome(r,p)dF(338,r.tenant and r.mode~=nil,b(false,'Let room by room'),dj>0 and('$'..dj..b(false,' a week, rooms let: ')..a.Home.count(r,'rent')+a.Home.count(r,'dorm')+a.Home.count(r,'shop')+a.Home.count(r,'plant'))or b(false,'first set rooms aside for it'),function()
if r.cond<3 then a.err=b(false,'Repair first: at least 3/10.');return end
local function bH()K.tx(function()r.tenant,r.mode=true,'rooms';am.syncHousing()end)end
if dj>0 then bH()else
local s,aF,a_=a.Home.allLet(r,'rent')
a.confirm(b(false,'Turn every room into one to let?'),b(false,'Rooms: ')..s..b(false,', price ')..a.dollars(aF)..b(false,'. One by one they can be changed in Rooms.'),function()if a_()then bH()end end,b(false,'Do it'))
end
end)a.btn(8,408,228,56,b(false,'Repair $')..am.repairCost(g,r)..' (+1)',function()local j=am.repairCost(g,r)if r.cond>=10 then a.err=b(false,'It is in top condition.');return end
if e.cash<j then a.err=b(false,'Not enough money.');return end
K.tx(function()e.cash=e.cash-j;r.cond=r.cond+1;r.wear=0 end)end)a.btn(244,408,228,56,b(false,'Rooms')..': '..a.Home.total(r),a.go('home_up'))if not ai.furn then a.btn(8,470,464,52,b(false,'Furniture for tenants · $22 (+20% rent)'),function()a.Home.buildKey('furn')end)
else a.text(16,484,b(false,'Furnished for tenants: +20% rent.'),448,18)end
a.btn(8,530,464,52,b(false,'Sell for ')..a.dollars(am.homeValue(g,r)),function()local S=am.homeValue(g,r)a.confirm(b(false,'Sell it?'),av.homeName(r)..b(false,'. You will get ')..a.dollars(S)..b(false,'. The deal cannot be undone.'),function()
K.tx(function()e.cash=e.cash+S;am.removeProp(g,r);a.estate=nil;a.log(b(false,'Home'),av.homeName(r)..', '..u.title(p)..b(false,': sold for ')..a.dollars(S)..'.')end)a.open('housing',2)end,b(false,'Sell'))end)a.wrap(b(false,'Each home beyond the first is taxed $4 a month. Rent grows with condition, heating, water and light.'),594,444,22,4)
a.bottom(function()a.open('housing',2)end)end
end,
[62]=function(aa,B,bJ,_)
return function(d,t,p,i,o,dG)B({d+9,i-27,d+7,i-31,d+10,i-34,d+8,i-38})_(d+6,i-25,9,4);aa(d+2,i-20,17,20);_(d+6,i-12,9,7);B({d+4,i-16,d+17,i-16})if dG and t>50 then aa(d+21,i-33,13,33);B({d+21,i-22,d+34,i-22});_(d+23,i-19,2,6);d,t=d+14,t-14 end
local m=d+24
if t>44 then B({m,i,m,i-13,m-2,i-13,d+t-3,i-13,d+t-3,i-14,m-2,i-14,m-2,i-13});B({d+t-6,i-13,d+t-6,i});bJ(m+7,i-17,2);aa(m+13,i-19,4,5)end
local c=p+15
for f=0,2 do aa(d+t-8-f*7,c-6-f%2*2,4,6+f%2*2)end
B({d+t-26,c,d+t-2,c,d+t-2,c+1,d+t-26,c+1})
end
end,
[63]=function(a,A,aa,J,B,cw,gb,bY,ce)
return function(d,t,p,i,o)if t>60 then
if a.year>=1955 then aa(d+t-17,i-20,15,12);aa(d+t-15,i-18,9,8);B({d+t-10,i-20,d+t-14,i-28,d+t-10,i-20,d+t-5,i-27})else aa(d+t-16,i-20,14,12);bY(d+t-14,i-18,10,8,2)end
B({d+t-15,i-8,d+t-15,i,d+t-15,i-8,d+t-4,i-8,d+t-4,i})
end
cw(d+16,i-2,true)local n=J(t-8,42)aa(d+2,i-14,5,12);aa(d+n-2,i-14,5,12);aa(d+7,i-9,n-9,6);ce(d+8,i-19,n-11,9,5);aa(d+7,i-20,n-9,12)B({d+4,i-2,d+4,i});B({d+n,i-2,d+n,i})gb(d+A(t/2)-10,p+8,20,13)end
end,
[64]=function(A,aa,E,B,cw)
return function(d,t,p,i,o)
local n=t>52 and t-22 or t-4
if t>52 then cw(d+t-11,i-1,true);aa(d+t-17,i-10,12,9);B({d+t-18,i-10,d+t-18,i-22,d+t-15,i-22,d+t-15,i-10})end
local s=E(3,A((i-p-10)/13))for f=0,s-1 do
local c=i-2-f*13
local e,aT,m={},false,d+4
while m<d+n-2 do
local r=7+(m*7+f*5+o)%4
if(m+f)%11~=0 then for V=0,1 do local h,x=c,c-r;if aT then h,x=x,h end;aT=not aT;e[#e+1]=m+V;e[#e+1]=h;e[#e+1]=m+V;e[#e+1]=x end end
m=m+3
end
B(e);B({d+2,c+1,d+n,c+1})end
B({d+2,i,d+2,i-s*13,d+n,i-s*13,d+n,i,d+n-1,i,d+n-1,i-s*13})end
end,
[65]=function(aa,J,B,_)
return function(d,t,p,i,o)
local n=J(t-4,48)_(d+8,i-22,10,5);B({d+13,i-22,d+13,i-27,d+9,i-27,d+17,i-27});aa(d+n-16,i-23,11,6)_(d+2,i-17,n,3);_(d+5,i-14,3,14);_(d+n-4,i-14,3,14);B({d+8,i-5,d+n-4,i-5})local c=p+10
B({d+6,c,d+20,c+4,d+20,c+9,d+18,c+7,d+16,c+8,d+14,c+6,d+12,c+7,d+10,c+5,d+8,c+5,d+6,c})
_(d+25,c,8,4);B({d+28,c+4,d+28,c+14,d+29,c+14,d+29,c+4});B({d+38,c,d+38,c+8,d+36,c+13,d+40,c+13,d+39,c+8,d+39,c})end
end,
[66]=function(aH,A,aa,J,B,_)
return function(d,t,p,i,o)local n=J(t-16,36)for f=0,5 do local m=d+3+f*n/5;B({m,i-4,m,i-20})end
B({d+2,i-20,d+3+n,i-20,d+3+n,i,d+3+n,i-4,d+2,i-4,d+2,i,d+2,i-20});_(d+5,i-9,n-4,4)
aa(d+t-9,i-7,7,7);aa(d+t-8,i-14,6,6);aH(d+t-14,i-3,3)local j=d+A(n/2)B({j,p,j,p+8,j-12,p+10,j-12,p+15,j-14,p+18,j-10,p+18,j-12,p+15,j-12,p+10,j,p+8,j,p+17,j-2,p+20,j+2,p+20,j,p+17,j,p+8,j+12,p+10,j+12,p+15,j+10,p+18,j+14,p+18,j+12,p+15})
end
end,
[67]=function(aH,A,aa,J,B,cw,_)
return function(d,t,p,i,o)B({d+9,i-25,d+9,p});B({d+11,i-25,d+11,p})for f=0,2 do aH(d+6+f*4,i-24-f%2*2,2)end
_(d+5,i-11,9,6);aa(d+2,i-21,16,21)for f=0,2 do local m=d+22+f*7;B({m,i-32,m+3,i-36,m,i-40,m+3,i-44,m,i-48})end
local n=J(t-24,44)local m=d+t-n
cw(m+n-12,i-23,true)_(m+A(n/2),i-23,n-A(n/2),3);_(m,i-11,n,3)B({m+n-2,i-20,m+n-2,i});B({m+A(n/2)+1,i-20,m+A(n/2)+1,i-11});B({m+2,i-8,m+2,i})
if t>52 then aa(m+5,i-18,9,7);B({m+5,i-15,m+14,i-15});B({m+9,i-18,m+6,i-25,m+9,i-18,m+9,i-27,m+9,i-18,m+13,i-25})end
end
end,
[68]=function(aH,A,aa,aP,J,B,bJ,_)
return function(d,t,p,i,o)local n=J(t-4,66)local h=d+2
aH(h+A(n*0.22),i-5,5);aH(h+A(n*0.78),i-5,5)B({h+n*0.34,i-17,h+n*0.4,i-25,h+n*0.68,i-25,h+n*0.76,i-17});B({h+n*0.54,i-25,h+n*0.54,i-8})
_(h+n-3,i-14,3,3);B({h+n*0.46,i-13,h+n*0.5,i-13})B({h,i-7,h,i-15,h+4,i-17,h+n*0.3,i-18,h+n*0.38,i-27,h+n*0.7,i-27,h+n*0.8,i-18,h+n,i-16,h+n,i-7,h,i-7})aP({h,i-7,h,i-16,h+n*0.3,i-18,h+n*0.38,i-27,h+n*0.7,i-27,h+n*0.8,i-18,h+n,i-16,h+n,i-7})
bJ(d+8,p+11,6);bJ(d+8,p+11,3)local c=p+16
for f=0,2 do aa(d+t-9-f*8,c-8,6,8)end
B({d+t-28,c,d+t-2,c,d+t-2,c+1,d+t-28,c+1})end
end,
[69]=function(a,A,aa,aP,J,B,bJ,ce,_)
return function(d,t,c,r,cX,bT)local a3=34
local h,n=d-9,d+t+9
local bC=J(A(t/2)-4,34)if bT>=3 and a.Home.lit then local e={};for m=0,3 do local ax,bg,q=d+t-18+m*8,c-a3-14-m*5,2+m;for f=0,5 do e[#e+1]=ax-q*math.cos(f*1.05);e[#e+1]=bg-q*math.sin(f*1.05)end end;B(e)end
aa(d+t-27,c-a3-10,12,4);ce(d+t-21,c-a3-6,5,22,2);aa(d+t-25,c-a3-6,8,24)bJ(d+A(t/2),c-15,6);B({d+A(t/2)-6,c-15,d+A(t/2)+6,c-15,d+A(t/2),c-15,d+A(t/2),c-21,d+A(t/2),c-9});aP({d+A(t/2)-7,c-22,d+A(t/2)+7,c-22,d+A(t/2)+7,c-8,d+A(t/2)-7,c-8})
for f=0,4 do
local bk=c-3-f*7
local bq,eM=h+bC*(c-bk)/a3,n-bC*(c-bk)/a3
local e,m={bq,bk},bq+(f%2)*5
while m<eM-4 do e[#e+1]=m;e[#e+1]=bk;e[#e+1]=m;e[#e+1]=bk-4;e[#e+1]=m;e[#e+1]=bk;m=m+9 end
e[#e+1]=eM;e[#e+1]=bk
B(e)end
_(h-2,c-2,n-h+5,3)B({h,c,h+bC,c-a3,n-bC,c-a3,n,c});B({h+bC,c-a3-1,n-bC,c-a3-1})
aP({h,c,h+bC,c-a3,n-bC,c-a3,n,c})end
end,
[70]=function(P,e4,aD,ab,a,A,fV,dC,aP,J,B,gh,ce,_,at)
return function(r,g,eo,bA)local q,b1,U,ag,aG,d1=dC(r)local ai=r.up or{}local dG=a.modernTown(g)and a.year>=1950
ab.begin(0,84,479,424,1,0,0,P)ab.at(0,0)local cX=A((r.rentRate or 7)*13+(r.tp or 0)*7)
if eo then eo(q,U,ag,aG)end
for k=#q,1,-1 do
local an=P-(k-1)*ag
local Y=an-ag
for j,f in ipairs(q[k])do
local d=aG+(j-1)*U
local o=cX+k*5+j*3
if ai.power then if f~='nursery'and f~='shop'and f~='books'then fV(d+A(U/2)+(f=='living'and 24 or f=='office'and 22 or 0),Y+4,3)end end
if r.cond<5 then local m=d+8+o*7%(U-24);B({m,Y+4,m+5,Y+12,m+1,Y+18,m+7,Y+27,m+4,Y+34});B({m+5,Y+12,m+11,Y+15})end
e4[f](d+5,U-9,Y+4,an-5,o,dG)if ai.stove and f~='kitchen'and f~='plant'and a.modernTown(g)and U>70 then ce(d+U-17,an-14,11,8,2);B({d+U-17,an-14,d+U-6,an-14,d+U-6,an-6,d+U-17,an-6,d+U-17,an-14})end
local e={}for m=0,A((U-8)/7)do local h=d+4+m*7;for M,S in ipairs({h,an-4,h+3,an-1,h+3,an-4})do e[#e+1]=S end end
B(e)if bA then bA(d,Y,U,ag,k,j)end
_(d-(j==1 and 2 or 1),Y,j==1 and 5 or 3,ag)if j==#q[k]then _(d+U-2,Y,5,ag)end
_(d-2,an-1,U+5,3)
if k==#q or j>#q[k+1]then _(d-2,Y-1,U+5,4)end
aP({d,Y,d+U,Y,d+U,an,d,an})end
local a0=q[k+1]and#q[k+1]or 0
if k<#q and#q[k]>a0 then
local h,n=aG+a0*U+4,aG+#q[k]*U
local e={}for m=0,A((n-h)/8)do local S=h+m*8;for M,t in ipairs({S,Y-2,S,Y-13,J(n,S+8),Y-13,S,Y-13,S,Y-11,J(n,S+8),Y-11,S,Y-11,S,Y-2})do e[#e+1]=t end end
B(e)end
end
local gq=P-#q*ag
if d1 then
aD.lit=true
gh(aG,#q[#q]*U,gq,0,cX,r.cond)if ai.garden then for f=0,11 do local d=70+f*31;B({d,P+14,d,P+9,d-4,P+6,d,P+9,d+4,P+6,d,P+9,d,P+5})end;B({60,P+15,420,P+15})end
if ai.garden then at(60,0,46);at(24,0,58)else at(30,0,60);at(54,0,40,true)end
at(452,0,64,true);at(430,0,44,true)if ai.power then B({400,P,400,P-150,402,P-150,402,P,402,P-142,390,P-142,413,P-142});B({413,P-142,440,P-132,479,P-136})end
B({30,128,36,120,46,121,52,114,64,116,70,122,80,122,84,128,30,128});B({396,108,401,104,406,108,411,104,416,108});B({424,118,428,115,432,118,436,115,440,118})else
local c=P-ag
for ep=0,4 do
local i=P-ep*ag
for f=0,9 do
local d=8+f*47
if i-ag>60 then
if(f*3+ep+cX)%4==0 then ce(d+12,i-ag+14,24,ag-34,3)end
B({d+24,i-20,d+24,i-ag+14,d+24,i-ag+26,d+12,i-ag+26,d+36,i-ag+26});B({d+12,i-ag+14,d+36,i-ag+14,d+36,i-20,d+12,i-20,d+12,i-ag+14});B({d+9,i-19,d+39,i-19})end
end
B({2,i,477,i});B({2,i-3,477,i-3})
end
B({2,P,2,84});B({477,P,477,84})end
B({0,P+1,479,P+1});B({0,P+2,479,P+2})ab.hatch(0,P+4,479,P+4,470,P+18,-9,P+18,9)return ab.tidy(16)end
end,
[71]=function(a,A,E,J)
return function(d,c,ad,d1)local bI=a.oy
c=c+bI;a.oy=0
local b1=0
for M,s in ipairs(ad)do b1=E(b1,s)end
local U,bQ=J(20,A(80/b1)),J(18,A(46/#ad))if not d1 then
a.box(d+8,c-62,68,62);for q=0,3 do for j=0,3 do if not(q==1 and j<#ad+b1-1)then a.box(d+15+j*15,c-56+q*15,8,9)else a.ink(d+15+j*15,c-56+q*15,8,9)end end end
a.oy=bI;return
end
local aG=d+42-A(b1*U/2)
for k,s in ipairs(ad)do
a.box(aG,c-k*bQ,s*U,bQ+1)for j=1,s do if k==1 and j==1 then a.ink(aG+A(U/2)-3,c-bQ+5,6,bQ-5)else a.ink(aG+(j-1)*U+A(U/2)-3,c-k*bQ+5,6,E(4,bQ-10))end end
local a0=ad[k+1]or 0
if s>a0 then
local h,n,bk=aG+a0*U-3,aG+s*U+3,c-k*bQ
local e,aT={},false
for f=0,a0==0 and 12 or 2 do local bq,q=h+f,n-f;if bq>q then break end;if aT then bq,q=q,bq end;aT=not aT;e[#e+1]=bq;e[#e+1]=bk-f;e[#e+1]=q;e[#e+1]=bk-f end
if a.g.polyline then a.g:polyline(e)end
end
end
a.line(d,c,d+84,c)a.oy=bI
end
end,
[72]=function(aQ,ck,I,fk,a,af)
return function(k)if k.r then return k.r end
local s,q=af(k.level or 1,1,5),{{}}if k.fmt==9 then q={{'bread1','ware1','show'},{'wear1','shoes1','office'}}
elseif aQ.retail(k)then
local bo=fk[k.prof or 1]if bo=='tech'and a.year<1925 or k.fmt==1 and bo=='furn'then bo='ware'end
q[1][1]=bo.. 1
for M,z in ipairs(ck)do if#q[1]<s and z[1]~=bo and z[7]==1 then q[1][#q[1]+1]=z[1].. 1 end end
else for f=1,s do q[1][f]=({'a','b','c','a','b'})[f].. 1 end end
k.r=q
if not aQ.retail(k)then k.ext=k.ext or s-1 end
I.sync(k)return q
end
end,
[73]=function(aQ,a5,I,a,u,aX,E,J,T,bc)
return function(k)local q=I.rooms(k)local p=u.Cities()[k.cid]local aM=p and p.class or 1
if k.st and k.st.y==a.year and k.st.cl==aM then return k.st end
local z,ea=aQ.FORMATS[k.fmt],I.gears(k)local o={y=a.year,cl=aM,slots=0,cap=0,dem=0,val=0,n=0,kinds=0,wear=0,total=0}
local bZ,dd={},{}for M,R in ipairs(q)do for M,x in ipairs(R)do
local f,i=bc(x)o.total=o.total+1
if I.works(f)then
local m,b7=ea[i]or ea[1],a5[f]o.n=o.n+1
bZ[f]=(bZ[f]or 0)+1
if bZ[f]==1 then o.kinds=o.kinds+1 end
local a7=z[5]*z[6]*m[2]o.slots=o.slots+E(1,aX(z[5]*m[1]))
o.cap=o.cap+a7
local bL=a7*m[4]*E(0.35,1-0.09*(o.n-1))*(bZ[f]>1 and(b7 and 0.6 or 0.9)or 1)if b7 then bL=bL*b7[6]*(aM<b7[7]and 0.5 or 1)end
o.dem=o.dem+bL
o.val=o.val+a7*(m[3]+(b7 and b7[5]or 0))o.wear=o.wear+m[5]else dd[f]=(dd[f]or 0)+1 end
end end
local function h(f,G)return J(dd[f]or 0,G)end
o.val=T(o.val/E(1,o.cap))+(aQ.retail(k)and 0 or(o.kinds-1))+h('lab',2)o.dem=o.dem*(1+0.08*h('show',2)+0.05*h('dock',1))o.work=1+0.06*h('canteen',1)o.calm=1-0.33*h('canteen',1)o.wear=o.wear/E(1,o.n)*(h('fix',1)>0 and 0.5 or 1)
o.raw=1-0.05*h('store',2)o.del=h('dock',1)>0 and 0.5 or 1
o.power=h('power',1)>0
o.order=2*h('office',2)o.teams=aQ.retail(k)and aX(o.n/3)or o.n
o.keep=E(0,o.total-1)*E(1,T(z[11]*0.25))k.st=o
return o
end
end,
[74]=function(aq,a5,b,I,a,cA,bc)
return function(k,h,j,f)local R=I.rooms(k)[h]if not R or not R[j]or not(I.works(f)or aq[f])then return false end
local c4=bc(R[j])if c4==f then return false end
if a5[f]and a5[f][8]and a.year<a5[f][8]then a.err=b(false,'Nobody sells that yet. Wait until ')..a5[f][8]..b(false,'.');return false end
if I.works(c4)and not I.works(f)and I.stats(k).n<=1 then a.err=b(false,'This is the last place where the business earns.');return false end
return cA(k,I.roomCost(k,f),function()R[j]=I.works(f)and f.. 1 or f end)
end
end,
[75]=function(b,I,a,J,cA,bc)
return function(k,h,j,i)local R=I.rooms(k)[h]local f,c4=bc(R and R[j]or'empty')local m=I.gears(k)[i]if not I.works(f)or not m or c4==i then return false end
if a.year<m[7]then a.err=b(false,'No such equipment yet. Wait until ')..m[7]..b(false,'.');return false end
return cA(k,I.gearCost(k,i),function()R[j]=f..i;k.cond=J(10,k.cond+1)a.log(b(false,'Business'),k.name..': '..a.lower(I.gearName(k,i))..', '..a.lower(I.name(k,f))..'.')end)end
end,
[76]=function(K,aQ,b,I,L,a,c9,aX,a2)
return function(y,W)local k=c9.firm(y.fid)if not k or not k.b and not I.canAdd(k,y.fl)then return false end
local aN=W.crew and y.mat or W.first
if a2(k)<aN then return false,b(false,'You need ')..a.dollars(aN)..'.'end
if W.crew and W.crew>(k.workers or 0)-c9.away(k)then return false,b(false,'There are no free workers.')end
return K.tx(function()aQ.payFrom(k,aN)
local l={k='shop',f=k.id,fl=y.fl,mw=y.mw}if W.crew then l.cw={f=k.id,n=W.crew};l.w=c9.crewWeeks(y.mw,W.crew)else local cx=W.price-W.first;l.w=W.weeks;l.ct={n=L(W.name),p=W.pace or W.n,r=cx,q=aX(cx/W.weeks),d=W.late,s=W.scam,e=W.early,t=W.weeks}end
k.b=l
a.log(b(false,'Building'),k.name..b(false,': the extension has begun, weeks: ')..l.w..'.')return true
end)end
end,
[77]=function(aQ,ck,e5,I,fi,ge,bc)
return function(k)local q=I.rooms(k)if I.total(k)>=I.limit(k)then return false end
local bp={}for M,R in ipairs(q)do for M,x in ipairs(R)do bp[bc(x)]=true end end
local f=not bp.a and'a'or not bp.b and'b'or not bp.c and'c'or'a'
if aQ.retail(k)then f='bread';for M,z in ipairs(ck)do if not bp[z[1]]and z[7]==1 then f=z[1];break end end end
for h=1,e5 do if h==#q+1 or q[h]and#q[h]<(h==1 and fi or#q[h-1])then ge(k,h,f.. 1);return true end end
end
end,
[78]=function(A,aa,aP,E,J,B,bJ,T,_)
return function(k,d,t,c,gc)if gc then
local s=E(1,T(t/45))
local o=t/s
local r=d+t-20
_(r,c-60,11,60);_(r-2,c-62,15,3)if k.cond>0 and not k.conserved then for f=0,2 do bJ(r+10+f*9,c-66-f*5,4+f)end end
aP({r-2,c-62,r+13,c-62,r+13,c,r-2,c})for f=0,s-1 do
local h=d+f*o
B({h,c,h,c-22,h+o,c,h,c});for m=1,3 do B({h+3,c-3-m*4,h+o*(1-(3+m*4)/22)-3,c-3-m*4})end
B({h+1,c-22,h+1,c});aP({h,c,h,c-22,h+o,c})end
_(d-4,c-2,t+8,4)else
local n=J(t+6,150)local h=d+A((t-n)/2)aa(h,c-30,n,20);aa(h+2,c-28,n-4,16);B({h+10,c-10,h+10,c-4});B({h+n-10,c-10,h+n-10,c-4})_(d-5,c-4,t+10,5);B({d-2,c-7,d+t+2,c-7})
end
end
end,
[79]=function(P,aQ,a5,ab,e9,eb,bO,ff,O,aH,A,aa,dC,aP,B,bY,dS,_,bc,go)
return function(k)local q,b1,U,ag,aG=dC(k)local dT=aQ.retail(k)ab.begin(0,84,479,424,1,0,0,P)ab.at(0,0)for h=#q,1,-1 do
local an=P-(h-1)*ag
local Y=an-ag
for j,x in ipairs(q[h])do
local d,f,s=aG+(j-1)*U,bc(x)local o=k.id*3+h*5+j*3
local w,t,p,i=d+5,U-9,Y+4,an-5
if k.cond<5 then local m=d+8+o*7%(U-24);B({m,Y+4,m+5,Y+12,m+1,Y+18,m+7,Y+27})end
if eb[f]then
local er=e9[k.prof or 1][eb[f]]if s==1 then bO[1][k.prof or 1](w,t,p,i)elseif s==4 then bO[4](w,t,p,i,k.prof,er)else bO[s](w,t,p,i,k.prof)end
if ag>60 then dS(w+t-(s==4 and 30 or 44),s==4 and 14 or 44,p+18,er,s==4 and 0 or 3,0)end
elseif a5[f]then
O[s](w,t,p,i,a5[f][3])if s<3 then if ag>58 then dS(w,t,p+14,a5[f][3],9,o);end;dS(w,t,p+(ag>58 and 29 or 14),a5[f][3],9,o+2)end
else ff[f](w,t,p,i,o)end
if not dT then B({d+4,an-4,d+U-4,an-4})else local e={};for m=0,A((U-8)/8)do local S=d+4+m*8;for M,d2 in ipairs({S,an-4,S,an-1,S,an-4})do e[#e+1]=d2 end end;B(e)end
_(d-(j==1 and 2 or 1),Y,j==1 and 5 or 3,ag)if j==#q[h]then _(d+U-2,Y,5,ag)end
_(d-2,an-1,U+5,3)if h==#q or j>#q[h+1]then _(d-2,Y-1,U+5,4)end
aP({d,Y,d+U,Y,d+U,an,d,an})end
local a0=q[h+1]and#q[h+1]or 0
if h<#q and#q[h]>a0 then local e,n=aG+a0*U+4,aG+#q[h]*U;B({e,Y-9,n,Y-9,n,Y-2});B({e,Y-5,n,Y-5})end
end
go(k,aG,#q[#q]*U,P-#q*ag,not dT)if k.b then
local s=k.b.fl
local d=aG+#(q[s]or{})*U+6
local c=P-(s-1)*ag
if d+46<478 then B({d,c,d,c-56});B({d+40,c,d+40,c-56});for f=1,3 do B({d-3,c-f*17,d+43,c-f*17})end;B({d,c,d+40,c-17,d,c-34,d+40,c-51});_(d+8,c-22,16,4)end
end
B({14,P,14,P-62,24,P-66,24,P-62})ab.tree(466,0,52)if aG>70 then if dT then ab.tree(44,0,46,true)else local i=P;aH(28,i-4,4);aH(58,i-4,4);aa(38,i-26,28,18);bY(39,i-25,26,16,6);B({20,i-5,20,i-14,25,i-22,37,i-22,37,i-5,20,i-5})end end
B({0,P+1,479,P+1});B({0,P+2,479,P+2})ab.hatch(0,P+4,479,P+4,470,P+18,-9,P+18,9)return ab.tidy(16)end
end,
[80]=function(aq,aQ,ck,e7,b,I,fg,L,a,u,A,a2,T,gj,bc)
return function()local k=gj()if not k then a.screen='business';return end
local R=I.rooms(k)[I.f]local x=R and R[I.c]if not x then a.screen='plant';return end
local Z,i=bc(x)local bA=a.go('plant')if I.mode=='gear'and I.works(Z)then
a.header(b(false,'Equipment'),I.name(k,Z))local c=78
for s,m in ipairs(I.gears(k))do
local fX=a.year<m[7]a.card(8,c,464,116)a.bold(18,c+8,I.gearName(k,s),440,20)local ao=T((m[2]-1)*100)local p={}if ao~=0 then p[#p+1]=b(false,'output ')..(ao>0 and'+'or'')..ao..'%'end
if m[1]<1 then p[#p+1]=b(false,'half the people')end
if m[3]>0 then p[#p+1]=b(false,'price +$')..m[3]end
if m[4]>1 then p[#p+1]=b(false,'buyers +')..T((m[4]-1)*100)..'%'end
if m[5]>1 and#p<3 then p[#p+1]=b(false,'faster wear')end
a.wrap(#p>0 and a.upper(table.concat(p,', '))..'.'or b(false,'Cheap and simple. Nothing to break.'),c+34,440,18,2)if s==i then a.text(18,c+84,b(false,'Installed now'),440,18)elseif fX then a.text(18,c+84,b(false,'Available from ')..m[7]..b(false,''),440,18)
else a.btn(264,c+70,200,42,b(false,'Buy · ')..a.dollars(I.gearCost(k,s)),function()if I.setGear(k,I.f,I.c,s)then a.screen='plant'end end)end
c=c+124
end
a.wrap(b(false,'Old equipment goes for scrap. The firm pays first, then your wallet.'),c+4,444,21,2)
a.bottom(bA);return
end
a.header(b(false,'What will it be?'),b(false,'cash and wallet: ')..a.dollars(a2(k)))local N={}if aQ.retail(k)then for M,z in ipairs(ck)do N[#N+1]={z[1],z[8]and a.year<z[8]and b(false,'from ')..z[8]..b(false,'')or(u.Cities()[k.cid].class or 1)<z[7]and b(false,'town too small')or z[5]>0 and b(false,'dearer by $')..z[5]or b(false,'bought daily')}end
else for M,f in ipairs({'a','b','c'})do N[#N+1]={f,b(false,'workshop')}end end
for M,f in ipairs(aQ.retail(k)and fg or e7)do N[#N+1]={f,L(aq[f][3])}end
for V,z in ipairs(N)do
local d,c=8+(V-1)%2*234,76+A((V-1)/2)*67
a.card(d,c,230,61,function()if z[1]==Z or I.setRoom(k,I.f,I.c,z[1])then a.screen='plant'end end)
a.bold(d+10,c+7,I.name(k,z[1]),212,18)a.text(d+10,c+34,(z[1]==Z and b(false,'now')or a.dollars(I.roomCost(k,z[1])))..' · '..z[2],212,16)end
a.bottom(bA)end
end,
[81]=function(A,E,J,B)
return function(e,gl,cv,aZ)
local dD,dx=1e9,-1e9
for f=2,#e,2 do dD=J(dD,e[f]);dx=E(dx,e[f])end
local az,aT,ej={},false,0
local function ao()if#az>=4 then B(az)end;az={}end
for c=A(dD)+1,A(dx),gl do
local bx,s={},#e
for f=1,s,2 do
local h,n,j,z=e[f],e[f+1],e[f+2]or e[1],e[f+3]or e[2]
if(n<=c)~=(z<=c)then bx[#bx+1]=h+(j-h)*(c-n)/(z-n)end
end
table.sort(bx)if#bx~=ej then ao()end
ej=#bx
for f=1,#bx-1,2 do
local h,n=bx[f],bx[f+1]if cv then h=h+(n-h)*(1-cv)*(1+(c*7%5-2)*0.12);if aZ then n=n-(n-h)*aZ end end
if n-h>=1 then
if aT then h,n=n,h end;aT=not aT
if#bx>2 then B({h,c,n,c})else local G=#az;az[G+1],az[G+2],az[G+3],az[G+4]=h,c,n,c end
end
end
end
ao()end
end,
[82]=function(aH,ev,E,J,B,ad)
return function(d,i,r,l)l=l or{}local f=r/100
local function w(h)return d+h*f end
local function C(n)return i-n*f end
local z,bS=l.face or 1,l.coat or 1
local cJ=l.arms or{15,46,-15,46}local function eJ(dV,cb,H,Z)local eB,eC=(dV+cb)/2+(cb>=dV and 3 or-3),(74+H)/2-5
aH(w(cb),C(H),E(1,3.4*f),2);ev(w(eB),C(eC),3.8*f,w(cb),C(H),3*f,Z);ev(w(dV),C(73),4.8*f,w(eB),C(eC),4*f,Z)end
if l.hold then l.hold(w,C,f)end
eJ(9*z,cJ[1]*z,cJ[2],bS)local H=89
if l.hat=='cap'then ad({w(-8),C(H+3),w(-7),C(H+9),w(0),C(H+11),w(7),C(H+9),w(8),C(H+4),w(8+5*z),C(H+3),w(-8+5*J(0,z)),C(H+3)},1)elseif l.hat=='bowler'then ad({w(-12),C(H+3),w(12),C(H+3),w(12),C(H+5),w(7),C(H+5),w(6),C(H+11),w(-6),C(H+11),w(-7),C(H+5),w(-12),C(H+5)},1)
elseif l.hat=='top'then ad({w(-12),C(H+3),w(12),C(H+3),w(12),C(H+5),w(7),C(H+5),w(7),C(H+18),w(-7),C(H+18),w(-7),C(H+5),w(-12),C(H+5)},1)elseif l.hat=='helm'then ad({w(-9),C(H+2),w(9),C(H+2),w(8),C(H+8),w(1),C(H+12),w(0),C(H+16),w(-1),C(H+12),w(-8),C(H+8)},3)
elseif l.hat=='scarf'then ad({w(-8),C(H-8),w(-9),C(H+4),w(0),C(H+10),w(9),C(H+4),w(8),C(H-8),w(5),C(H-2),w(5),C(H+3),w(-5),C(H+3),w(-5),C(H-2)},4)elseif l.fem then ad({w(-9),C(H-6),w(-9),C(H+5),w(-3),C(H+10),w(4),C(H+10),w(9),C(H+5),w(9),C(H-6),w(6),C(H-2),w(5),C(H+4),w(-5),C(H+4),w(-6),C(H-2)},1)
else ad({w(-8),C(H),w(-7),C(H+7),w(0),C(H+10),w(7),C(H+7),w(8),C(H),w(5),C(H+4),w(-5),C(H+4)},1)end
if l.back then aH(w(0),C(H),7.4*f,1)else
if r>=60 then B({w(2*z-3),C(H),w(2*z-1),C(H)});B({w(2*z+2),C(H),w(2*z+4),C(H)});B({w(2*z),C(H-4),w(2*z+3),C(H-4)})end
aH(w(0),C(H),7.4*f,2,8*f)end
if bS~=2 and r>=56 and not l.back then ad({w(-3),C(80),w(3),C(80),w(1),C(66),w(0),C(64)},2)end
if l.belt then ad({w(-9),C(53),w(9),C(53),w(9),C(50),w(-9),C(50)},bS==1 and 2 or 1)end
if l.fem then ad({w(-9),C(78),w(9),C(78),w(8),C(60),w(15),C(16),w(-15),C(16),w(-8),C(60)},bS)
else ad({w(-10),C(78),w(10),C(78),w(11),C(60),w(11),C(44),w(-11),C(44),w(-11),C(60)},bS)end
local fZ=l.legs or(bS==1 and 4 or 1)local bu=l.step and 7 or 0
for o=-1,1,2 do local aU=o*(5+bu)ad({w(aU-3),C(3),w(aU+3+4*E(0,z)),C(3),w(aU+3+4*E(0,z)),C(0),w(aU-3-4*E(0,-z)),C(0),w(aU-3-4*E(0,-z)),C(3)},1)
ad({w(o*5-4.4),C(l.fem and 17 or 45),w(o*5+4.4),C(l.fem and 17 or 45),w(aU+3.4),C(3),w(aU-3.4),C(3)},l.fem and 2 or fZ)end
eJ(-9*z,cJ[3]*z,cJ[4],bS)end
end,
[83]=function(ab,bn,aP,B,ad)
return function(d,i,o,aw)local t,z,r,q=o,o*0.6,o*(aw and 0.9 or 0.45),o*0.42
ad({d-t*0.24,i-r*0.2-1,d-t*0.24,i,d-t*0.08,i,d-t*0.08,i-r*(aw and 0.35 or 0.7),d-t*0.24,i-r*(aw and 0.35 or 0.7)},1)
for k=0,aw and 2 or 0 do for f=0,1 do local h,n=d-t*0.5+t*(0.12+f*0.5),i-r*(aw and 0.42+k*0.2 or 0.75);if not(k==0 and f==0 and not aw)then bn(h,n,t*0.16,o*0.13)end end end
bn(d+t*0.2,i-r-q-o*0.16,o*0.1,q*0.7)local h,n,j=d-t*0.56,d+t*0.5,i-r
ad({h,j,h+z*0.35,j-q,n+z*0.1,j-q,n,j},4)
ab.hatch(n,j,n+z*0.5,j-3,n+z*0.5,i-3,n,i,3);B({n,i,n+z*0.5,i-4,n+z*0.5,j-4,n+z*0.1,j-q});aP({n,i,n+z*0.5,i-4,n+z*0.5,j-4,n+z*0.1,j-q,n,j})bn(d-t*0.5,j,t,r)end
end,
[84]=function(b,fe,a,ef,aH,bB,aP,B,eH,ad,bs)
return function(b_,gw)local d,c=240,190
fe.show('seal'..b_,60,92,420,290,function()if b_==0 then
for x=-1,1,2 do local h=d+x*40
for f=0,4 do B({h-24,c-46+f*20+x*3,h+24,c-46+f*20+x*3})end
local bV,eE=d+x*9,d+x*78
ad({eE,c-72+x*4,bV+x*4,c-72-x*4,bV-4,c-50,bV+5,c-30,bV-5,c-8,bV+6,c+14,bV-4,c+36,bV+3,c+66,eE,c+70+x*4},x>0 and 3 or 2)
end
return
end
for m=0,5 do B({d-19,c-8+m,d-6,c+8+m,d+22,c-22+m})end
aP({d-20,c-8,d-6,c+14,d+23,c-22,d+22,c-16});aP({d-20,c-9,d-5,c+6,d-6,c+14})aH(d,c-2,33,2);aH(d,c-2,37,1)if b_==3 then aH(d,c-2,43,2)end
if b_>=2 then for x=-1,1,2 do for f=0,8 do
local h=eH*(0.42-f*0.12);local ax,bg=d+x*bB(h)*60,c-2+bs(h)*60
local ar,S=-bs(h)*x,-bB(h)*-1
local a8,a9=x*(bB(h)*0.55+bs(h)*0.85),bs(h)*0.55-bB(h)*0.85
ad({ax,bg,ax+a8*9-a9*5,bg+a9*9+a8*5,ax+a8*21,bg+a9*21,ax+a8*9+a9*5,bg+a9*9-a8*5},x*(ar+S)>0 and 1 or 3,1)
a8,a9=x*(-bB(h)*0.5+bs(h)*0.8),-bs(h)*0.5-bB(h)*0.8
ad({ax,bg,ax+a8*7-a9*4,bg+a9*7+a8*4,ax+a8*15,bg+a9*15,ax+a8*7+a9*4,bg+a9*7-a8*4},1,1)end end end
for x=-1,1,2 do ad({d+x*4,c+36,d+x*26,c+30,d+x*40,c+84,d+x*27,c+78,d+x*20,c+90},x>0 and 4 or 2)end
if b_==3 then for f=0,35 do local h=f*eH/18;local q,o=f%2==0 and 92 or 100,f%2==0 and 112 or 106;if bs(h)<0.75 then B({d+bB(h)*q,c+bs(h)*q*0.9,d+bB(h)*o,c+bs(h)*o*0.9})end end end
end)a.bold(10,296-a.oy,gw or b(ef[b_+1][1],ef[b_+1][2]),460,30,true)
end
end,
[85]=function(u,as,dp,J)
return function(aZ,Z)local bi=u.Cities()[aZ]local N={}for g,p in ipairs(u.Cities())do
if g~=aZ and not p.ghost and p.country==bi.country then
local Q=Z=='work'and(p.now or 0)>0 or Z=='study'and p.services and p.services[2]and p.services[2].open>0
or Z=='fair'and p.class>=2 or Z=='audit'or Z=='aid'if Q then N[#N+1]={g,dp(aZ,g)-p.class*(Z=='fair'and 14 or 3)+as(16)}end
end
end
if#N==0 then return nil end
table.sort(N,function(h,n)return h[2]<n[2]end)return N[as(J(3,#N))][1]
end
end,
[86]=function(bm,aK,b,L,bP,ae,a,u,A,fT,X)
return function(g,Z,bh,fH,ds)local aZ=u.S(a.hero)local r=fT(aZ,g)ae.cur={c=g,h=aZ,k=Z,s=X(),e=X()+bh+A(r/20),p=0,n=5+A(bh/2),d=-1,u={},f=ds,m=fH}local V=bm.current
if V and not ds then V.leaveUntil=ae.cur.e+4 end
ae.quiet=true
local Q=bP.ride(r,'ride',u.Cities()[g].cells[1])ae.quiet=nil
if not Q then ae.cur=nil;return false end
ae.cur.e=X()+bh
if V and not ds then V.leaveUntil=ae.cur.e+4 end
a.Items.syncHousing()a.log(b(false,'Business trip'),u.title(u.Cities()[g])..', '..L(aK[Z][1])..b(false,', days: ')..bh..'.')
return true
end
end,
[87]=function(c5,K,ak,bm,au,b,ec,aR,L,ae,a,fn,as,E,X)
return function(v)local j,h,e=ae.cur,c5[v],a.person
if not j or not ae.away()or j.u[v]then return false end
if X()>j.e then a.err=b(false,'Time is up, go home.');return false end
if e.energy<h[3]+4 then a.err=b(false,'Not enough energy. Sleep on it.');return false end
if h[6]=='gift'and e.cash<4 then a.err=b(false,'You need $4.');return false end
if not fn.spend(h[2]*60)then return false end
return K.tx(function()j.u[v]=1
e.energy=E(0,e.energy-h[3])local Q=h[5]==0 or as(12)<=(e.stats[h[5]]or 5)+2
local aU,dW,bW=Q and h[6]or h[8],Q and h[7]or h[9],Q and h[4]or 0
local o=L(dW)local fF=bm.current and bm.current.craftId or 11
if aU=='pal'then
local s=ak.mayor({originId=j.c*31+v*7+X()})au.addContact(s,L(ec[as(#ec)]),j.c,14)o=o..b(false,' A new acquaintance: ')..s..'.'elseif aU=='bribe'then
local s=8+as(10);e.cash=e.cash+s;e.mood=E(0,(e.mood or 60)-8);o=o..' +$'..s..'.'if as(100)<=25 and a.EduLaw then a.EduLaw.openCase(j.c,b(false,'A bribe at an inspection'),90,14,3);o=o..b(false,' You were seen.')end
elseif aU=='gift'then e.cash=e.cash-4;j.g=1
elseif aU then
local x={}for f,S in pairs(aU)do if f=='p'then bW=S elseif f=='craft'then x.craft={fF,S}else x[f]=S end end
o=o..' '..aR.fx(e,x,{})end
if bW~=0 then j.p=E(0,j.p+bW);if bW>0 then j.d=X()end end
ae.msg=o..(bW~=0 and b(false,' Task: ')..(bW>0 and'+'or'')..bW..'.'or'')
return true
end)end
end,
[88]=function(aJ,bm,au,b,aR,ae,a,af,J,X,T)
return function()local j,V,e=ae.cur,bm.current,a.person
local i=ae.grade()ae.cur,ae.msg=nil,nil
ae.count=ae.count+1
local o=''
if j.g then
for M,f in ipairs(au.contacts)do if f.cid==j.h then f.trust=af((f.trust or 20)+3,0,100)end end
if a.Family and a.Family.p then a.Family.p.love=J(100,(a.Family.p.love or 50)+6)end
e.mood=af((e.mood or 60)+4,0,100)o=b(false,' The presents were welcome.')
end
if j.f then
for M,k in ipairs(a.Biz.firms)do if k.id==j.f then
local G=({1,1.12,1.25,1.4})[i]if G>1 then k.deal={m=G,w=8};o=o..b(false,' Orders: sales +')..T((G-1)*100)..b(false,'% for eight weeks.')end
end end
elseif V then
local a1=T(V.weeklyPay*({0,0.1,0.25,0.45})[i])if a1>0 then e.cash=e.cash+a1;o=o..b(false,' Bonus $')..a1..'.'end
local ai=({0,1,3,6})[i]+(j.k=='study'and i>1 and 3 or 0)if ai>0 then aJ.gainCraft(e,V.craftId or 3,ai);o=o..' '..aJ.craftName(V.craftId or 3)..' +'..ai..'.'end
if i==4 or i==3 and j.k=='study'then
e.hasRec=true
if(V.raises or 0)<6 then V.basePay=(V.basePay or V.weeklyPay)+(i==4 and 3 or 2);V.raises=(V.raises or 0)+1;V.weeklyPay=bm.effectivePay(e,V.basePay,V.craftId or 3);o=o..b(false,' Your pay is now $')..V.weeklyPay..b(false,' a week.')end
elseif i==1 then e.stress=J(100,(e.stress or 0)+10);ae.next=X()+90 end
V.leaveUntil=0
end
a.log(b(false,'Business trip'),({b(false,'Back with nothing.'),b(false,'It went as usual.'),b(false,'The job is done.'),b(false,'A brilliant trip.')})[i])
aR.push('trip_end',{c=j.c,g=i,m=o})end
end,
[89]=function(K,bm,aK,b,ae,a,u,dp,a_,E,T)
return function(k)local aZ,e=u.S(a.hero),a.person
if ae.cur then a.err=b(false,'You are on a trip already.');return false end
if not aZ or aZ~=k.cid then a.err=b(false,'The samples are in the firm\'s store: go there first.');return false end
if k.deal then a.err=b(false,'Orders from the last fair are not done yet.');return false end
local g=ae.place(aZ,'fair')if not g then a.err=b(false,'No fairs nearby: it takes a bigger town in your country.');return false end
local aN=14+T(dp(aZ,g)*1.2)+4*aK.fair[3]
a.confirm(b(false,'Take the goods to a trade fair?'),u.title(u.Cities()[g])..b(false,', days: ')..aK.fair[3]..b(false,'. Tickets, a stall and a hotel: ')..a.dollars(aN)..b(false,'. The better it goes, the more orders you get for eight weeks.'),function()
if e.cash+E(0,k.cash)<aN then a.err=b(false,'You need ')..a.dollars(aN)..'.';return end
bm.guardLeaveTown(u.Cities()[g].cells[1],function()K.tx(function()a.Biz.payFrom(k,aN);if a_(g,'fair',aK.fair[3],0,k.id)then a.screen='mission'end;return true end)end)
end,b(false,'Go'))end
end,
[90]=function(c5,aK,b,L,ae,a,u,A,aE,X)
return function()local j=ae.cur
if not j then a.screen=u.S(a.hero)and'place'or'map';return end
local a0=X()>=j.e
a.header(b(false,'Business trip'),u.title(u.Cities()[j.c])..b(false,' · days left ')..aE())a.bold(16,76,b(false,'Done'),100,19)for f=1,j.n do local t=A(300/j.n);local d=120+(f-1)*t;if f<=j.p then a.ink(d,80,t-5,14)else a.box(d,80,t-5,14)end end
a.bold(424,76,j.p..'/'..j.n,50,19)local c=a.wrap(ae.msg or L(aK[j.k][2])..b(false,' A working day without extra tasks still gives one point.'),106,444,22,5)+8
if ae.away()then
for v,h in ipairs(c5)do
if(not h[10]or h[10]==j.k)and c<560 then
local cO=j.u[v]a.card(8,c,464,58,not cO and not a0 and function()ae.act(v)end or nil)a.bold(18,c+6,L(h[1]),440,18)a.text(18,c+31,cO and b(false,'done')or h[2]..b(false,' h · energy -')..h[3]..(h[4]>0 and b(false,' · task +')..h[4]or h[4]<0 and b(false,' · task ')..h[4]or'')..(h[5]>0 and b(false,' · with luck')or''),440,16)
c=c+64
end
end
else a.wrap(b(false,'You are not in the town you were sent to. You can go home from here, the fare is paid.'),c,444,24);c=c+80 end
local i=ae.grade()a.btn(8,622,464,58,b(false,'Go home · ')..({b(false,'failed'),b(false,'so-so'),b(false,'good'),b(false,'brilliant')})[i],function()
if a0 or i>=3 then ae.back()else a.confirm(b(false,'Go home early?'),b(false,'The job is not done: there will be hardly any bonus.'),ae.back,b(false,'Go home'))end
end)a.bottom(a.go('place'))
end
end,
[91]=function(b,cG,ah,a,u)
return function(bK)local e=a.person
local d8,I,d3,c8=a.EduLaw,a.Politics,a.Biz,a.Jobs
if d8 and(d8.prisonDays or 0)>0 then return b(false,'Prisoner')end
if I and I.mayorCid>0 then return b(false,'Mayor of ')..u.title(u.Cities()[I.mayorCid])end
local aw,s,cN
for M,k in ipairs(d3 and d3.firms or{})do if k.illegal then cN=true else s=(s or 0)+1;if not aw or k.fmt*10+(k.level or 1)>aw.fmt*10+(aw.level or 1)then aw=k end end end
if aw then
local bw=aw.fmt==9 and b(false,'Department store owner')or aw.fmt>=5 and((aw.level or 1)>=3 and b(false,'Plant owner')or b(false,'Factory owner'))or aw.fmt>=3 and b(false,'Workshop owner')or b(false,'Business owner')
return bw..(s>1 and b(false,', firms: ')..s or'')end
if cN then return b(false,'Shadow dealer')end
if c8 and c8.current then return c8.current.posTitle or e.jobTitle or''end
if e.traits and e.traits.record and cG.freed then return b(false,'Former prisoner')end
return cG.vetText(e)or ah.originTitle()end
end,
[92]=function(aJ,b,cG,a,u,af,as,E)
return function(e,bh)if(a.Politics and a.Politics.mayorCid or 0)>0 then a.err=b(false,'A mayor is not called up.');return false end
local br,a2,el=a.Jobs and a.Jobs.current,e.cash,e.rentDebt
if br then a.Jobs.quit();br.shiftsDone,br.owed,a2=0,0,e.cash end
local b8=a.noEvents;a.noEvents=true
local eu=a.Week.newLedger(e)for M=1,bh do
e.satiety=E(e.satiety,60);e.energy=E(e.energy,60);e.illness=0;e.health=E(e.health,45)eu.stopReason=nil;e.cash,e.rentDebt=E(e.cash,a2),el
if a.Week.passNight(eu,'dorm')=='dead'then break end
end
a.noEvents=b8
if not e.alive then return''end
aJ.gainCraft(e,24,18);e.cash=E(e.cash,a2)+45;e.rentDebt=el
e.stress=af((e.stress or 0)+28,0,100)local ao,m='',as(100)local ez=as(100)<=25+aJ.craftLevel(e,24)/4
if m<=5 then e.alive=false;e.health=0;e.deathCause='violence';a.EduLaw.checkDeathBio();return b(false,'You did not come back.')
elseif m<=30 then e.health=E(20,e.health-30);ao=b(false,'Wounded: a month in hospital. ')end
if br and u.S(a.hero)==br.cid then a.Jobs.current=br;e.job,e.jobTitle=br.roleId,br.posTitle..' · '..(br.employer or'');ao=ao..b(false,'Your post was kept for you. ')end
e.vet={y=a.year,w=1,m=ez and 1 or 0,live=1}cG.add(b(false,'The front. ')..ao,true)return b(false,'Two months of mud, tobacco and a silence that rings in the ears. ')..ao..(ez and b(false,'A medal on your chest. ')or'')..b(false,'How the war ends will be decided without you.')
end
end,
[93]=function(au,b,aL,aR,a,u,as,A,E,J,X)
return function(bh)local g=u.S(a.hero)local cg=bh>7 and aL.town(g)or g
aL.from=nil
if cg and cg~=g then
aL.from=g
if a.Runs then a.Runs.cur=nil end;if a.Trip then a.Trip.cur=nil end
a.hero=u.cityHex(cg);a.sel,a.center=a.hero,a.hero
a.Items.onHexEnter(a.hero);a.Transit.syncHere();u.updateRoutes()au.onArrive(cg);if a.Store.swapActiveTown then a.Store.swapActiveTown(cg)end
a.log(b(false,'Court'),b(false,'Your town has no prison. A barred railway car took you to ')..u.title(u.Cities()[cg])..'.')end
if bh>7 and a.Purse then a.Purse.seize()end
aL.act,aL.resp,aL.guard,aL.dig,aL.total,aL.served='quiet',15+J(25,(a.Under and a.Under.rank or 0)*10),50,0,bh,0
aL.terms,aL.asked,aL.next=aL.terms+1,-99,X()+8+as(4)aR.q={}if a.Events then a.Events.pending=nil end
if a.Social then a.Social.pendingReq=nil end
local I=a.Politics
if I then
for g,k in pairs(I.fame)do I.fame[g]=k<0 and k or A(k*0.45)end
if a.Mayor then a.Mayor.fall(b(false,'The sentence is in force: you are no longer mayor.'))end
end
for M,j in ipairs(au.contacts)do j.trust=E(5,A((j.trust or 14)*0.75))end
if aL.terms<=2 then aR.push(aL.terms==2 and'jail_back'or'jail_first',{})else aL.next=X()+3 end
end
end}