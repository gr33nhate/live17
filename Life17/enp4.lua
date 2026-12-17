return{[1]=function(H,b,G,a)
return function(h,cq,fy)
local f=a.person
local a1=fy or 60
if a.Biz and a.Biz.openNew then
local Q,m=a.Biz.openNew(h,6,a1,cq and b(false,'Licensed Bookie')or b(false,'Shadow Bookie'),cq)if not Q then return false,m end
G.bookie={cid=h,licensed=cq and true or false,cash=a1,reserved=0,firmId=m.id}
return true
end
local dj=(cq and 60 or 15)+a1
if not f or f.cash<dj then return false,b(false,'Need ')..a.dollars(dj)end
return H.tx(function()f.cash=f.cash-dj
G.bookie={cid=h,licensed=cq and true or false,cash=a1,reserved=0}return true
end)end
end,
[2]=function(H,b,G,a)
return function(cR,ga,h,ca,gv,ey)local f=a.person
if not f or ca<=0 then return false end
local c5=0
for M,l in ipairs(G.contracts)do
if l.status=='active'then
c5=c5+1
if cR=='borrower'and l.role=='borrower'then return false,b(false,'Repay your current private debt first.')end
end
end
if c5>=3 then return false,b(false,'No more than three contracts at once.')end
if cR=='lender'and f.cash<ca then return false,b(false,'Not enough cash to lend')end
return H.tx(function()
if cR=='lender'then f.cash=f.cash-ca else f.cash=f.cash+ca end
local au=G.nextCid;G.nextCid=G.nextCid+1
local l={id=au,role=cR,party=ga,cid=h,principal=ca,interestAcc=0,wkFee=gv,dueDay=(a.elapsed or 0)+7,
partyCash=ey~=nil and ey or ca,status='active',}G.contracts[#G.contracts+1]=l
return true,l
end)end
end,
[3]=function(H,b,a,F,J)
return function(l,a7)local f=a.person
if not l or l.status~='active'or a7<=0 then return false end
if l.role=='lender'then
a7=J(a7,l.partyCash or a7)if a7<=0 then return false,b(false,'Debtor has $0')end
elseif f.cash<a7 then
return false,b(false,'Not enough cash')end
return H.tx(function()l.late=0
if l.role=='lender'then
l.partyCash=F(0,(l.partyCash or 0)-a7)f.cash=f.cash+a7
else
f.cash=f.cash-a7
end
local em=J(l.interestAcc or 0,a7)
l.interestAcc=(l.interestAcc or 0)-em
local ge=a7-em
l.principal=F(0,l.principal-ge)if l.principal==0 and l.interestAcc==0 then l.status='closed'end
return true,l.principal
end)end
end,
[4]=function(H,aA,b,G,a,v,z,J)
return function(l,cG)local f=a.person;if not l or l.status~='active'then return false end
return H.tx(function()if cG=='forgive'then
l.principal=0;l.interestAcc=0;l.status='closed'aA.addContact(l.party,b(false,'debtor'),l.cid,12)elseif cG=='negotiate'then
l.dueDay=(a.elapsed or 0)+7
local ct=J(l.partyCash or 0,z((l.principal+l.interestAcc)*0.35))
if ct>0 then G.applyContractPayment(l,ct)end
elseif cG=='court'then
if f.cash<10 then a.err=b(false,'The court fee is $10.')end
if f.cash>=10 then
f.cash=f.cash-10
local cn=J(l.partyCash or 0,l.principal+l.interestAcc)if cn>0 then G.applyContractPayment(l,cn)end
end
elseif cG=='intimidate'then
local cn=J(l.partyCash or 0,l.principal+l.interestAcc)if cn>0 then G.applyContractPayment(l,cn)end
aA.addContact(l.party,b(false,'debtor'),l.cid,-35)local p=v.Cities()[l.cid]local fq=(a.EduLaw and a.EduLaw.arrestChance(p,15))or 35
if a.rollHero(100)<=fq and a.EduLaw then
a.EduLaw.openCase(l.cid,b(false,'Extortion'),45,14,3)end
end
return true
end)end
end,
[5]=function(H,b,G,a,v,z)
return function(gu,gr)local h=G.orgCid>0 and G.orgCid or v.S(a.hero)or 1
local p=v.Cities()[h]local dg=gr or#G.orgCitiesInCountry(p and p.country or 1)return H.tx(function()
if G.rank==1 and G.endorsements>=2 then
G.rank=2;G.orgTreasury=120;return true
elseif G.rank==2 then
G.rank=3;G.orgTreasury=G.orgTreasury+250;return true
elseif G.rank==3 then
if dg<2 then return false,b(false,'Single-city org: max rank is City Boss')end
local gt=gu or dg
if gt*2>dg then
G.rank=4;G.orgTreasury=G.orgTreasury+600;G.lastVoteWeek=z((a.elapsed or 0)/7)return true
end
return false,b(false,'Need majority of active city organizations')
end
return false
end)end
end,
[6]=function(H,aM,b,G,a,v,ac,z,F,ax)
return function(bc,di)local E=G.mission;local f=a.person
if not E or E.stage=='done'or not f then return false end
if bc=='ask_kill'then
return H.tx(function()E.stage='confirm_kill';return true end)
elseif bc=='cancel_kill'then
return H.tx(function()E.stage='conflict';return true end)end
return H.tx(function()local p=v.Cities()[E.cid]local q=di or a.rollHero(100)local dU=di and 0 or aM.craftLevel(f,24)if bc=='abort'then
E.stage='done';E.outcome='aborted'if G.rank>0 then G.endorsements=F(0,G.endorsements-1)end
elseif bc=='negotiate'then
if q<=60 then
f.cash=f.cash+z(E.reward*0.5)E.stage='done';E.outcome='negotiated'else
E.outcome='talks_failed'return true,E.outcome
end
elseif bc=='nonlethal'then
if q<=15-z(dU/8)then
f.health=0;f.alive=false;f.deathCause='violence'E.stage='done';E.outcome='hero_died'if a.EduLaw then a.EduLaw.checkDeathBio()end
return true,E.outcome
else
f.cash=f.cash+E.reward
f.health=F(5,f.health-12)
G.endorsements=(G.endorsements or 0)+1
E.stage='done';E.outcome='completed_nonlethal'end
elseif bc=='confirm_kill'and E.stage=='confirm_kill'then
if q<=18-z(dU/8)then
f.health=0;f.alive=false;f.deathCause='violence'E.stage='done';E.outcome='hero_died'
if a.EduLaw then a.EduLaw.checkDeathBio()end
return true,E.outcome
else
G.removeDeadNpc(E.targetNpc)f.cash=f.cash+E.reward
f.stress=ac((f.stress or 0)+25,0,100)G.endorsements=(G.endorsements or 0)+1
E.stage='done';E.outcome='target_killed'
end
else
return false
end
if E.stage=='done'and bc~='abort'and f.alive then
local fr=(a.EduLaw and a.EduLaw.arrestChance(p,bc=='confirm_kill'and 32 or 16))or 30
local fp=di or ax(E.id*37,(a.elapsed or 0)+707,100)if fp<=F(6,fr-z(dU/5))and a.EduLaw then
a.EduLaw.openCase(E.cid,bc=='confirm_kill'and b(false,'Violent felony')or b(false,'Assault & raid'),120,bc=='confirm_kill'and 60 or 21,3)E.outcome=E.outcome..'+arrested'end
end
return true,E.outcome
end)end
end,
[7]=function(H,aA,b,G,a,v,F,J)
return function()local f=a.person;local h=v.S(a.hero);local p=v.city(a.hero)if h and p and p.ghost then h=nil end
a.header(b(false,'Club and underworld'))a.tabs({b(false,'Betting'),b(false,'Loans'),b(false,'Syndicate')})
if a.filter==1 then
local b4=a.EduLaw and a.EduLaw.countryLaw(v.C(a.hero))local da=(a.elapsed or 0)<G.selfBanUntil
a.text(16,210,b(false,'Recent weeks: ')..a.dollars(G.betNet4w)..(da and(b(false,' · ban ')..(G.selfBanUntil-a.elapsed)..b(false,' d'))or''),448,18)
local c=240
if G.lastBetMsg then c=a.wrap(G.lastBetMsg,c,444,24,2)+8 end
if h then
if not da then
for M,bq in ipairs({5,20})do
a.btn(bq==5 and 8 or 244,c,228,60,b(false,'Bet $')..bq,function()if not a.Week.spend(30)then return end
local Q,o=G.placeBet(h,bq,24)
if not Q then a.err=o else G.settleBet(o)end
end)end
a.text(16,c+66,b(false,'A win pays 2.4 to 1, the odds are about 36 in 100.'),448,16)c=c+94
end
a.btn(8,c,464,58,b(false,'Evening at the counter · $7, 3 h, 9 energy'),function()
if G.lastEveningDay==a.elapsed then a.err=b(false,'You already worked there today.');return end
if f.energy<15 then a.err=b(false,'You need at least 15 energy.');return end
if a.Week.spend(180)then
G.lastEveningDay=a.elapsed
f.cash=f.cash+7;f.energy=f.energy-9
G.lastBetMsg=b(false,'Evening at the counter: +$7.')end
end)c=c+66
local fw=G.bookie
if not fw then
a.btn(8,c,464,58,b(false,'Open your own office · $220'),function()
if not b4 or b4.betRule~=0 then a.Ward.choose(6);return end
a.confirm(b(false,'Open a bookmaker office?'),b4 and b4.betRule==0 and b(false,'Betting is legal in this country.')or b(false,'This is illegal here: a raid is possible every week.'),function()
local Q,E=G.openBookie(h,b4 and b4.betRule==0,60)if Q then a.open('business',1)else a.err=E end
end,b(false,'Open'))end)else
a.btn(8,c,464,58,b(false,'Manage your office'),function()a.open('business',1)end)end
if not da then
a.btn(8,c+66,464,54,b(false,'Ban myself from betting for 28 days'),function()H.tx(function()G.selfBanUntil=(a.elapsed or 0)+28 end)end)end
end
elseif a.filter==2 then
local N={}for M,l in ipairs(G.contracts)do if l.status=='active'then N[#N+1]=l end end
local c=208
if#N==0 then c=a.wrap(b(false,'No active contracts. Private loans ask for no papers, and nobody forgives them.'),c+4,444,24)+8 end
for M,l in ipairs(N)do
a.card(8,c,464,102)a.bold(16,c+6,l.party..' · '..(l.role=='lender'and b(false,'owes you $')or b(false,'you owe $'))..(l.principal+l.interestAcc),444,19)a.text(16,c+30,b(false,'per week +$')..l.wkFee..(l.role=='borrower'and(b(false,' · due in ')..F(0,l.dueDay-(a.elapsed or 0))..b(false,' d'))or''),444,16)
if l.role=='lender'then
a.btn(14,c+52,110,44,b(false,'Talk'),function()G.resolveOverdue(l,'negotiate')end)a.btn(128,c+52,110,44,b(false,'Court $10'),function()G.resolveOverdue(l,'court')end)a.btn(242,c+52,110,44,b(false,'Forgive'),function()G.resolveOverdue(l,'forgive')end)
a.btn(356,c+52,110,44,b(false,'Threaten'),function()G.resolveOverdue(l,'intimidate')end)else
local cN=l.principal+l.interestAcc
a.btn(14,c+52,224,44,b(false,'Pay $')..J(20,cN),function()local Q,E=G.applyContractPayment(l,J(20,cN));a.err=not Q and E or nil end)
a.btn(242,c+52,224,44,b(false,'Pay off: $')..cN,function()local Q,E=G.applyContractPayment(l,cN);a.err=not Q and E or nil end)end
c=c+110
end
if h and#N<3 then
a.btn(8,c,464,58,b(false,'Lend the baker $60 for $3 a week'),function()
local Q,E=G.createPrivateLoan('lender',b(false,'Baker'),h,60,3,23);a.err=not Q and E or nil
end)a.btn(8,c+66,464,58,b(false,'Borrow $50 for $4 a week'),function()a.confirm(b(false,'Take a private loan?'),b(false,'You get $50. The debt grows $4 a week and a quarter is collected weekly. After three misses they come in person.'),function()
local Q,E=G.createPrivateLoan('borrower',b(false,'Private lender'),h,50,4,200);a.err=not Q and E or nil
end,b(false,'Take it'))end)end
else
a.bold(16,210,G.rankTitle(),448,21)if G.rank>0 then a.text(16,238,b(false,'Missions done: ')..G.endorsements..b(false,' · treasury ')..a.dollars(G.orgTreasury),448,17)end
local E=G.mission
if E and E.stage~='done'then
local c=a.wrap(b(false,'Mission: ')..E.targetNpc..b(false,'. Pay $')..E.reward..b(false,'. You may die here yourself or end up in court.'),270,444,24)
if E.stage=='confirm_kill'then
c=a.wrap(b(false,'This cannot be undone: the person is gone for good.'),c+8,444,24)a.btn(8,c+16,464,64,b(false,'Step back'),function()G.resolveMission('cancel_kill')end)
a.btn(8,c+90,464,64,b(false,'Confirm the killing'),function()G.resolveMission('confirm_kill')end)else
local j={{b(false,'Refuse'),'abort'},{b(false,'Negotiate'),'negotiate'},{b(false,'Do it without blood'),'nonlethal'},{b(false,'Kill...'),'ask_kill'}}
for u,k in ipairs(j)do
a.btn(8,c+16+(u-1)*68,464,60,k[1],function()G.resolveMission(k[2])local dy=G.mission
if dy and k[2]~='ask_kill'and f.alive then
a.err=({aborted=b(false,'You refused.'),negotiated=b(false,'Settled: half the pay is yours.'),talks_failed=b(false,'Talks failed. Decide again.'),completed_nonlethal=b(false,'Done. You were paid.')})[(dy.outcome or''):gsub('%+arrested','')]or a.err
if(dy.outcome or''):find('arrested',1,true)then a.err=b(false,'You were detained: a trial is set.')end
end
end)end
end
elseif h then
local aJ=7-((a.elapsed or 0)-G.lastMissionDay)a.btn(8,276,464,62,aJ>0 and(b(false,'No missions, come back in ')..aJ..b(false,' d'))or b(false,'Take a dangerous mission · 4 h, 20 energy'),function()
if aJ>0 then return end
if f.energy<25 then a.err=b(false,'You need at least 25 energy.');return end
if a.Week.spend(240)then f.energy=f.energy-20;G.startMission(h)end
end)if G.rank==0 then
a.btn(8,346,464,62,b(false,'Join the city group'),function()
a.confirm(b(false,'Join the group?'),b(false,'You will get missions and later a share. Police and neighbours will notice: friends trust you less.'),function()
G.joinOrganization(h)for M,l in ipairs(aA.contacts)do if l.cid==h then l.trust=F(0,(l.trust or 0)-8)end end
end,b(false,'Join'))end)else
local Q,b_=G.canPromote()a.btn(8,346,464,62,b(false,'Ask for the next rank'),function()
if not Q then a.err=b_;return end
local fI,fM=G.promoteRank();a.err=not fI and fM or nil
end)if not Q then a.text(16,416,b_,448,17)end
end
end
end
a.bottom(a.go(h and'place'or'deals'))end
end,
[8]=function(H,b,d4,K,a)
return function()a.header(b(false,'Fate'))a.text(16,66,b(false,'How does this life begin? Tap a line.'),448,18)local g,o=a.pager(662,#d4,7)for e=g,o do
local j=d4[e]local c=96+(e-g)*80
local bD=(a.originPick or 1)==e
a.card(8,c,464,74,function()a.originPick=e end)if bD then a.box(11,c+3,458,68);a.box(12,c+4,456,66)end
a.bold(20,c+10,(bD and'● 'or'')..K(j.t),440,21)a.text(20,c+42,K(j.d),440,17)end
a.btn(8,722,148,66,b(false,'Back'),a.back)
a.btn(164,722,308,66,b(false,'Start this life'),function()H.mods.ui_shell.startLife()end)end
end,
[9]=function(b,aj,K,a,v,b7)
return function()local n,l=aj.s,aj.chapter()if not n or not n.pend or not l then aj.pending=false;a.screen=v.S(a.hero)and'place'or'map';return end
a.header(K(aj.def().t),b(false,'chapter ')..n.ch..b(false,' of ')..#aj.def())local c=92
if n.ch==1 and a.Past then
local M,b_=a.Past.ruinText(n.home or n.cid)if b_ then c=a.wrap(b_,c,444,28)+14 end
end
c=a.wrap(b7(l.x),c,444,30)+24
for e,j in ipairs(l.o)do
a.btn(8,c,464,68,K(j[1]),function()if aj.choose(e)then a.screen=v.S(a.hero)and'place'or'map'end
end)c=c+78
end
if not(n.ch==1 and#l.o==1)and l.done then
a.btn(8,c+10,464,54,b(false,'Put the story aside'),function()n.off=true;aj.pending=false;a.screen=v.S(a.hero)and'place'or'map'end)
elseif n.ch==1 then
a.btn(8,c+10,464,54,b(false,'Live without a story'),function()n.off=true;aj.pending=false;n.pend=false;a.screen=v.S(a.hero)and'place'or'map'end)end
end
end,
[10]=function(b,aj,K,a,v,_,ac,b7,z,J)
return function()local f=a.person
local n,l=aj.s,aj.chapter()
a.header(b(false,'Story and goal'),aj.originTitle())local c=76
if n and l then
a.bold(16,c,K(aj.def().t),448,22)c=a.wrap(b7(l.x),c+32,444,23,7)+6
if not n.pend then
a.line(14,c,466,c)c=a.wrap(b(false,'Now: ')..aj.aimText(),c+8,444,26)+8
end
if n.off then
a.btn(8,c,464,56,b(false,'Return to the story'),function()n.off=false;if n.pend then aj.pending=true;a.screen='story'end end)c=c+64
elseif not n.ended then
local c9=n.cid and not _(n.cid)and l.aim and K(l.aim):find('{c}',1,true)
if c9 then
a.btn(8,c,228,56,b(false,'Show on the map'),function()a.sel=v.cityHex(n.cid);a.center=a.sel;a.layerKey=nil;a.screen='map'end)end
a.btn(c9 and 244 or 8,c,c9 and 228 or 464,56,b(false,'Put it aside'),function()n.off=true end)
c=c+64
end
end
for M,eO in ipairs(aj.traitLines(f))do
if c<520 then
a.bold(16,c+4,eO[1],448,19)c=a.wrap(eO[2],c+30,444,22)+6
end
end
if aj.goal>0 then
local g,o=aj.goalProgress()a.bold(16,c+8,b(false,'Life goal: ')..aj.goalTitle()..(aj.goalDone and b(false,' · reached')or''),448,20)
a.box(16,c+40,330,18)a.ink(18,c+42,z(326*ac(g/o,0,1)),14)a.text(354,c+38,a.num(z(g))..' / '..a.num(o),110,18)c=c+68
end
a.btn(8,J(620,c+6),464,56,aj.goal>0 and b(false,'Change the goal')or b(false,'Choose a life goal'),a.go('goals'))
a.bottom(a.go('deals'))end
end,
[11]=function(e2,b,aj,K,a,z)
return function()a.header(b(false,'Life goal'),b(false,'It is remembered at the end'))for u,i in ipairs(e2)do
local c=70+(u-1)*61
local g,o=aj.goalProgress(u)a.card(8,c,464,57,function()aj.goal,aj.goalDone=u,false;a.dirty=true;a.screen='fate'end)
if aj.goal==u then a.box(11,c+3,458,51)end
a.bold(20,c+7,K(i[1]),320,20)a.text(20,c+32,K(i[2]),320,17)a.text(346,c+18,a.num(z(g))..' / '..a.num(o),118,18,true)end
a.bottom(a.go('fate'))end
end,
[12]=function(ai,a,v,dF,Y)
return function(s)local h=v.S(a.hero)or 1
local g={}local d0=a.Events
local bO=0
if d0 then
for M,cM in ipairs(d0.list)do
if bO<2 then g[#g+1]={1,'E',cM.k,cM.cid or 0,cM.co or 0,cM.left};bO=bO+1 end
end
local cQ=ai.plan
if cQ and cQ.day>(a.elapsed or 0)and bO<2 then g[#g+1]={1,'F',cQ.k,cQ.cid};bO=bO+1 end
end
dF(1,s,3-bO,g)local L=a.Politics
local aJ=3
if L then
if L.mayorCid>0 then g[#g+1]={3,'H',1,L.mayorCid,Y(L.approval[L.mayorCid]or 55)};aJ=aJ-1
elseif L.getFame(h)>=40 then g[#g+1]={3,'H',2,h,L.getFame(h)};aJ=aJ-1
else g[#g+1]={3,'M',h,Y(L.approval[h]or(v.Cities()[h].support)or 56)};aJ=aJ-1 end
end
dF(3,s,aJ,g)dF(4,s,2,g)return g
end
end,
[13]=function(al,aA,b,a,v,J)
return function(g,h,ed)local eK=b(false,'newspaper')local en=a.Jobs and a.Jobs.findRegionalLeads(h,nil)or{}for u=1,J(5,#en)do
local bz=en[u]g[#g+1]={2,'J',bz.cid,bz.sample.title,bz.sample.weeklyPay,bz.count,bz.distKm}
aA.record(bz.cid,'jobs',bz.sample.title..' $'..bz.sample.weeklyPay..b(false,'/wk'),eK,true,ed)end
local b9,I=v.xy(a.hero)local cl,db
for au,p in ipairs(v.Cities())do
if not p.ghost and al.econState(p).id=='decline'then
local d,c=v.xy(p.cells[1]);local y=math.abs(d-b9)+math.abs(c-I)
if not db or y<db then cl,db=au,y end
end
end
if cl then g[#g+1]={2,'D',cl}end
local dS=a.EduLaw and a.EduLaw.findNearestSchools and a.EduLaw.findNearestSchools(1)or{}if dS[1]then aA.record(dS[1].cid,'edu',b(false,'University open ($')..dS[1].crs.fee..')',eK,true,ed)end
end
end,
[14]=function(cC,H,e4,b,ai,a,v,fk,df,dh,dt,ax)
return function()local h,p,f=v.S(a.hero),v.city(a.hero),a.person
if not h or not p or p.ghost then return false,b(false,'There is no stand here.')end
local s=dh()if dt(s)then ai.view=s;return true end
if f.cash<1 then return false,b(false,'You need $1.')end
return H.tx(function()f.cash=f.cash-1
local aI={n=s,a=df(s),ad=(ax(7,3,#cC)+s)%#cC+1,c=h}fk(aI.a,h,a.elapsed or 0)ai.issues[#ai.issues+1]=aI
table.sort(ai.issues,function(d,c)return d.n<c.n end)while#ai.issues>e4 do table.remove(ai.issues,1)end
ai.view=s
return true
end)end
end,
[15]=function(al,b,e9,K,a,v,ac,Y)
return function(x)local b5=v.Cities()local function bC(au)return b5[au]and v.title(b5[au])or'?'end
local function dv(au)return v.title(v.Countries()[au])end
local Z=x[2]if Z=='T'then
local aI=e9[x[1]][x[3]]if not aI then return'?',''end
local cV=b5[x[4]]local an=cV and cV.country or 1
local dD=b5[x[5]]and b5[x[5]].country or an
if dD==an and#v.Countries()>1 then dD=an%#v.Countries()+1 end
local gg={a=bC(x[4]),b=bC(x[5]),m=cV and al.mayor(cV)or'?',n=tostring(x[6]),l=dv(an),k=dv(dD)}
local function b7(R)return(K(R):gsub('{(%a)}',gg))end
return b7(aI[1]),b7(aI[2])elseif Z=='E'or Z=='F'then
local e=a.Events.KINDS[x[3]]if not e then return'?',''end
local eT=(x[4]or 0)>0 and bC(x[4])or(x[5]or 0)>0 and dv(x[5])or'?'if Z=='E'then return K(e.t)..' · '..eT,K(e.e)..b(false,' Weeks to go: ')..x[6]..'.',(x[4]or 0)>0 and x[4]or nil end
return b(false,'Expected: ')..K(e.t)..' · '..eT,b(false,'Our man on the spot is sure it starts within weeks. ')..K(e.e),x[4]elseif Z=='J'then
return bC(x[3])..' · $'..x[5]..b(false,'/wk'),x[4]..b(false,'. Openings: ')..x[6]..b(false,', about ')..x[7]..b(false,' km away.'),x[3]
elseif Z=='D'then
return bC(x[3])..b(false,' is losing jobs'),b(false,'Workshops are idle and pay is down by a quarter. Do not go there for work.')elseif Z=='M'then
local p=b5[x[3]]local n=x[4]return b(false,'Mayor: ')..(p and al.mayor(p)or'?'),bC(x[3])..b(false,': about ')..ac(Y(n/10),1,9)..b(false,' in 10 are satisfied. ')..(n>=60 and b(false,'Hard to unseat.')or n>=45 and b(false,'An election could go either way.')or b(false,'People are waiting for a challenger.'))
elseif Z=='H'then
local f=a.person
if x[3]==1 then
return b(false,'What they say of the mayor'),f.name..', '..bC(x[4])..b(false,': support ')..x[5]..b(false,' of 100. ')..(x[5]>=55 and b(false,'The editors offer careful praise.')or b(false,'The editors print angry letters.'))
end
return b(false,'The person everyone talks about'),f.name..b(false,' is on everyone\'s lips. ')..bC(x[4])..b(false,': will this be the next candidate for mayor?')
end
return'?',''end
end,
[16]=function(cC,H,b,ai,K,a,v,fn,ea,df,dh,aB,dt,cP,ex)
return function()local h=v.S(a.hero)local s=dh()local aI=dt(ai.view or s)
local bv=a.go(h and'place'or'map')if not aI then
ai.view=nil
a.header(ex(),b(false,'Comes out once a month'))a.tabCount=nil
a.bold(16,166,cP(s),448,26)local c=210
if h then
c=a.wrap(b(false,'On the front page: ')..'«'..ea(df(s)[1])..'».',c,444,26)+10
c=a.wrap(b(false,'Inside: world news, jobs nearby, politics and oddities. The small ad on the last page sometimes pays.'),c,444,26)+16
a.btn(8,c,464,66,b(false,'Buy this issue for $1'),function()local Q,E=ai.buy();a.err=not Q and E or nil;a.filter=1
end)c=c+80
else c=a.wrap(b(false,'No papers are sold out here.'),c,444,26)+10 end
if#ai.issues>0 then
a.btn(8,c,464,58,b(false,'Reread the last issue'),function()ai.view=ai.issues[#ai.issues].n;a.filter=1 end)end
a.bottom(bv)return
end
a.header(ex(),cP(aI.n))a.tabs({b(false,'World'),b(false,'Jobs'),b(false,'Politics'),b(false,'Oddities')})
local c=214
for M,x in ipairs(aI.a)do
if x[1]==a.filter then
local gs,fv,a6=ea(x)a.bold(16,c,gs,448,20)c=a.wrap(fv,c+28,a6 and a6~=h and 310 or 444,23,4)if a6 and a6~=h and v.Cities()[a6]then
a.btn(340,c-48,132,46,b(false,'Route'),function()a.sel=v.Cities()[a6].cells[1];a.screen='trip'end)
end
c=c+8;a.line(14,c,466,c);c=c+10
end
end
if a.filter==4 then
local aN=cC[aI.ad]a.bold(16,c,b(false,'Small ad'),448,18)c=a.wrap(K(aN[1]),c+26,444,23)+6
if aI.done then a.text(16,c,b(false,'You have already answered.'),448,18)elseif aI.n~=s or not h then a.text(16,c,b(false,'This ad is out of date.'),448,18)
else
a.btn(8,c,464,58,K(aN[2]),function()local f=a.person
if f.energy<aN[4]+5 then a.err=b(false,'Not enough energy.');return end
if(aN[5].cash or 0)<0 and f.cash<-aN[5].cash then a.err=b(false,'Not enough money.');return end
H.tx(function()
if not a.Week.spend(aN[3])then return false end
f.energy=f.energy-aN[4];aI.done=true
local er=not aN[7]or aB(100)<=60
local aP=er and aN[5]or{cash=(aN[5].cash or 0)<0 and aN[5].cash or nil}local n=(aN[6]and K(er and aN[6]or aN[7])or b(false,'Done.'))..fn(f,aP,h)
a.log(b(false,'Small ad'),K(aN[1])..' '..n)a.err=n
end)end)end
elseif a.filter==2 and c<230 then a.wrap(b(false,'Nobody is hiring now.'),c,444,26)end
local _
for u,d in ipairs(ai.issues)do if d==aI then _=u end end
if _>1 then a.btn(8,704,228,46,'‹ '..cP(ai.issues[_-1].n),function()ai.view=ai.issues[_-1].n end)end
if _<#ai.issues then a.btn(244,704,228,46,cP(ai.issues[_+1].n)..' ›',function()ai.view=ai.issues[_+1].n end)elseif aI.n<s and h then a.btn(244,704,228,46,b(false,'New issue ›'),function()ai.view=s end)end
a.bottom(bv)
end
end,
[17]=function(aM,cE,a,v,fx,fN)
return function(h,cI)local f,p=a.person,v.Cities()[h or 0]local bq=a.Street and a.Street.get()or{cop={},heat={},rep=0}local fT=a.Street and a.Street.heat(h)or 0
local m=fN(h)return fx(cI,{{((p and p.d and p.d.safe or 5)-5)*4,{false,'order in the town'}},
{fT/4,{false,'you are wanted'}},{bq.cop[h or 0]and-18 or 0,{false,'the station is bought'}},{m<0 and-m/6 or-m/10,m<0 and{false,'a bad name'}or{false,'a good name'}},{-aM.craftLevel(f,24)/8,{false,'drill'}},{-(bq.jobs or 0)/4>-8 and-(bq.jobs or 0)/4 or-8,{false,'experience'}},
{cE.has('trace')and-10 or 0,{false,'no traces'}},{(aM.trait(f,'scar')and 5 or 0)+(aM.trait(f,'lame')and 4 or 0),{false,'easy to describe'}},{k=4,w=-3},{k=6,w=-2},{k=3,w=-2},},2,90)end
end,
[18]=function(b,cE,a,fJ,fL,z,J)
return function()local f=a.person;local bm,d,dC,a5=cE.level()a.header(b(false,'Development'),cE.nick()..b(false,' · level ')..bm..b(false,' · experience ')..d..b(false,' of ')..dC)
a.box(16,72,448,14);a.ink(18,74,z(444*J(d,dC)/dC),10)a.wrap(b(false,'Work, deals, games and fights give experience. A level opens one skill. Free points: ')..a5..'.',94,444,21,2)
a.tabs({b(false,'Training'),a5>0 and b(false,'Skills: ')..'+'..a5 or b(false,'Skills')})if a.filter==1 then fL(208)else fJ(208)end
a.bottom(a.back)end
end,
[19]=function(H,T,aM,b,aU,a,ac,aB,V,gj)
return function(aR)local f=a.person
if not T.canCourt(aR)then return false end
if f.cash<4 then a.err=b(false,'An evening for two costs $4.');return false end
if not a.Week.spend(120)then return false end
return H.tx(function()f.cash=f.cash-4
local Q=aB(100)<=20+aR.trust/2+(f.stats[5]or 5)*4-(aM.trait(f,'scar')and 8 or 0)if not Q then
aU.ext.tr(f,-4,{n=aR.name})a.Social.lastLine=gj({false,'{n} smiles: "I like your company. Let us keep it that way." The friendship is intact, and so is the evening.'},{n=aR.name})
f.mood=ac((f.mood or 60)-6,0,100)return true
end
T.p={n=aR.name,f=aR.fem,cid=aR.cid,by=a.year-aR.age,role=aR.role,craft=aR.craftId,love=35,st=1,seen=V()}a.log(b(false,'Family'),aR.name..b(false,': first date.'))aU.push('love_first',{n=aR.name:match('^%S+')or aR.name,f=aR.fem,c=aR.cid})
a.screen='scene'return true
end)end
end,
[20]=function(T,aA,b,aU,a,v,ac)
return function()return{{{false,'A feast for the whole street · $40'},function(f,g)if f.cash<40 then a.err=b(false,'You need $40.');return false end
T.p.st=3
for M,l in ipairs(aA.contacts)do if l.cid==v.S(a.hero)then l.trust=ac((l.trust or 14)+6,0,100)end end
return aU.fx(f,{cash=-40,mood=25,stress=-20,fame=10,love=18},g)end,{false,'The accordionist fell asleep in his plate, two aunts made peace and in the morning there was a stranger\'s trombone.'}},
{{false,'Just the two of you · $5'},function(f,g)if f.cash<5 then a.err=b(false,'You need $5.');return false end
T.p.st=3
return aU.fx(f,{cash=-5,mood=18,stress=-12,love=14},g)end,{false,'The clerk asked twice whether you had changed your minds. Then he shook both your hands.'}},
{{false,'Wait a little longer'},{love=-8},{false,'"All right," says {n}. "I have always been able to wait."'}},}end
end,
[21]=function(H,T,ab,aA,b,aU,a,v,ac,aB,z,F,V,eL)
return function(u)local ak,e=a.person,T.kids[u]if not ak or ak.alive or not e then return false end
return H.tx(function()local cU=F(0,16*365+4-(V()-e.b))local eW=z(cU/365)if cU>0 then
local X=a.year
local y,E,c=a.future(cU)
a.day=y;a.date(E);a.year=c;a.elapsed=V()+cU
for aX=X+1,c do H.emit('year_end',aX)end
end
local d8=T.kidAge(e)local n={}for ad=1,6 do n[ad]=ac(z(((ak.stats or{})[ad]or 5)/2+2.5)+aB(3)-2,2,9)end
local ec={}if e.craft then ec[e.craft]=e.lv or 14 end
local f={name=e.n..' '..eL(ak.name,e.f),sex=e.f and 2 or 1,age=d8,m=e.m or 7,day=e.d or 1,birthY=e.by,stats=n,home=ak.homeCid and ak.homeCid>0 and ak.homeCid or ak.home,startCid=v.S(a.hero)or ak.home,familyTier=ak.cash>=400 and 3 or ak.cash>=80 and 2 or 1,
edu=e.edu or 1,cash=F(6,z(ak.cash*0.8)),chronic=0,housing='none',homeCid=0,health=94,energy=85,satiety=75,mood=50,stress=20,happy=60,illness=0,sleepDebt=0,rations=2,meds=0,bagType=F(1,ak.bagType or 1),tent=ak.tent,skills={work=10,nav=10,drive=0,count=n[4]*4},crafts=ec,travel=0,alive=true,
weeksExp=0,hasRec=e.bond>=60,rentDebt=0,traits={},noKin=true,look=a.Face.kid(e),}local bx,fP,ft,ee=ab.ownedHome,ab.flats,ab.bag,a.Under and a.Under.deadNpcs
for M,s in ipairs({'edu_law','politics','underworld','jobs_career','items_housing','time_week'})do
local E=H.mods[s]if E then
if E.reset then E.reset()elseif E.unpack then E.unpack(nil)end
if E.setExtra then E.setExtra({})end
a.Scene.shut();H.coldDrop()end
end
ab.ownedHome,ab.flats,ab.bag=bx,fP,ft
if ee then a.Under.deadNpcs=ee end
for M,l in ipairs(aA.contacts)do l.trust=F(12,z((l.trust or 14)*0.5))end
local bS,k={},T.p
if k and a.year-k.by<80 then bS[1]={n=k.n,f=k.f,by=k.by};f.noKin=false;f.home=k.cid end
for ad,j in ipairs(T.kids)do
if ad~=u then local l=aA.addContact(j.n..' '..eL(ak.name,j.f),j.f and b(false,'sister')or b(false,'brother'),f.home,0);l.trust=ac(40+z(j.bond/3),40,80)end
end
local fR=T.gen+1
T.p,T.kids,T.kin,T.due,T.want,T.gap,T.gen=nil,{},bS,nil,false,V()+30,fR
aU.q={}a.person=f
local _=f.home
if v.Cities()[_]and not v.Cities()[_].ghost then a.hero=v.cityHex(_)end
f.start=a.hero;f.startCid=v.S(a.hero)or _
a.sel,a.center=a.hero,a.hero
a.hour,a.minute,a.layerKey=8,0,nil
v.updateRoutes()ab.syncHousing()if a.Past then
a.Past.before={{e.by,b(false,'Parent: ')..ak.name..b(false,'. Childhood was spent in this very house.')},{a.year,b(false,'Inheritance: ')..a.dollars(f.cash)..b(false,', the homes and businesses of the family.')}}
a.Past.life,a.Past.seen,a.Past.freed={},{},nil
a.Past.add(b(false,'Independent life begins after a parent: ')..ak.name..'.',true)end
if a.Politics and a.Politics.addFame then a.Politics.addFame(f.startCid,6)end
a.log(b(false,'A new generation'),f.name..b(false,', ')..d8..b(false,' y. Life goes on.')..(eW>0 and b(false,' Years passed: ')..eW..'.'or''))if a.Dream then a.Dream.heir()end
if a.Mogul then a.Mogul.heir()end
if a.Pal then a.Pal.heir(ak.name)end
if a.Clan then a.Clan.heir(ak)end
for M,e in ipairs({'Temper','Secret','Fork','Opus','Dare','Heist'})do if a[e]then a[e].heir(ak)end end
if a.Story then a.Story.goal,a.Story.goalDone=0,false;if not a.noStory then a.Story.start('legacy',f.startCid)end end
a.nav,a.err={},nil
a.screen=a.Story and a.Story.pending and'story'or'place'return true
end)end
end,
[22]=function(H,T,ab,b,a,v,ac,z,b8,fZ,F,V)
return function(f,k)local be=v.S(a.hero)==k.cid
local bV={}local function b2(p,bj)bV[#bV+1]={p,bj}end
b2(b(false,'Evening together · 2 h, $3'),function()if not be then a.err=k.n..b(false,' lives in ')..v.title(v.Cities()[k.cid])..'.';return end
if k.day==V()then a.err=b(false,'You have already spent this evening together.');return end
if f.cash<3 then a.err=b(false,'You need $3.');return end
if not a.Week.spend(120)then return end
H.tx(function()f.cash=f.cash-3;k.day,k.seen=V(),V();k.love=ac(k.love+5,0,100);f.mood=ac((f.mood or 60)+8,0,100);f.stress=F(0,(f.stress or 0)-10)end)
a.err=b(false,'A good evening. Closeness +5.')end)b2(be and b(false,'A present · $8, once a week')or b(false,'A letter and a present · $8'),function()if(k.gift or-9)>V()-7 then a.err=b(false,'There was a present this week already.');return end
if f.cash<8 then a.err=b(false,'You need $8.');return end
H.tx(function()f.cash=f.cash-8;k.gift,k.seen=V(),V();k.love=ac(k.love+8,0,100)end)a.err=b(false,'Closeness +8.')end)if k.st==1 then
b2(b(false,'Live together'),function()
if not be or not b8()then a.err=b(false,'You need a home in the same town.');return end
if f.housing=='rent'and ab.lease and ab.lease.kind=='dorm'then a.err=b(false,'A dormitory does not take couples.');return end
if k.love<60 then a.err=b(false,'Too early: closeness 60 is needed.');return end
H.tx(function()k.st=2;k.love=ac(k.love+6,0,100);a.log(b(false,'Family'),k.n..b(false,': we live together now.'))end)end)
else
if not be and b8()then
b2(b(false,'Ask to move here'),function()if k.love<50 then a.err=b(false,'Closeness 50 is needed.');return end
if f.cash<15 then a.err=b(false,'Moving costs $15.');return end
H.tx(function()f.cash=f.cash-15;k.cid=v.S(a.hero);k.love=k.love-5;k.seen=V();a.log(b(false,'Family'),b(false,'The family moved to ')..v.title(v.Cities()[k.cid])..'.')end)end)end
if(k.f and true or false)~=(f.sex==2)then
b2(T.due and b(false,'Expecting a child')or T.want and b(false,'Want a child: yes')or b(false,'Want a child: no'),function()if T.due then a.err=b(false,'Weeks left: ')..F(1,z((T.due-V())/7));return end
H.tx(function()T.want=not T.want end)end)end
end
b2(b(false,'Part'),function()a.confirm(b(false,'Part?'),b(false,'This cannot be undone. The children stay with you.'),function()H.tx(function()fZ(b(false,'you parted.'))end);a.screen='family'end,b(false,'Part'))
end)return bV
end
end,
[23]=function(H,T,b,ff,aU,K,a,v,c6,ac,aB,z,fQ,b8,F,J,V,f9)
return function()local f=a.person
a.header(b(false,'Family'),T.gen>1 and b(false,'generation ')..T.gen or nil)local c,k=72,T.p
if k then
a.card(8,c,88,94);a.Face.who(11,c+5,0.8,{name=k.n,fem=k.f or false,age=c6(k),cid=k.cid},k.love>=70 and 1 or k.love<30 and 2 or nil)
a.bold(106,c+4,k.n..', '..c6(k),360,22)a.text(106,c+34,K(ff[k.st]),360,17)a.text(106,c+60,b(false,'Closeness ')..k.love,130,17);a.box(240,c+64,226,12);a.ink(242,c+66,z(222*ac(k.love,0,100)/100),8)c=c+102
for M,q in ipairs(f9(f,k))do a.btn(8,c,464,48,q[1],q[2]);c=c+54 end
else
c=a.wrap(b(false,'You have no partner yet. At trust 45 "Ask out" appears when you talk to a person.'),c,444,24)+8
end
a.line(14,c+2,466,c+2);c=c+10
local s=#T.kids
local gb=F(1,z((570-c)/56))local g,o=a.pager(650,s,J(gb,5))for u=g,o do
local e=T.kids[u]a.card(8,c,464,50,function()T.sel=u;a.screen='kid'end)a.Face.draw(12,c+2,0.41,a.Face.kid(e),T.kidAge(e))a.bold(62,c+13,e.n..', '..T.kidAge(e),146,20)
a.text(210,c+15,e.away and b(false,'lives apart')or b(false,'at home'),130,16)a.box(346,c+18,90,12);a.ink(348,c+20,z(86*e.bond/100),8)a.bold(446,c+8,'›',22,28)c=c+56
end
local bS={}for M,e in ipairs(T.kin)do bS[#bS+1]=e.n..' ('..c6(e)..')'end
if s==0 then c=a.wrap(#bS>0 and b(false,'Parents: ')..table.concat(bS,', ')..'.'or b(false,'Your parents are gone.'),c,444,22)+4 end
local p=v.city(a.hero)if p and(p.class or 1)>=2 and s<5 and(b8()and(f.housing=='own'or(k and k.st>=2)))then
a.btn(8,J(c,592),464,50,b(false,'Adopt a child'),function()if T.adoptDay and V()-T.adoptDay<30 then a.err=b(false,'The orphanage sees you once a month.');return end
local m=aB(2)==1
H.tx(function()T.adoptDay=V();aU.push('adopt',{n=fQ(m,aB(8)),f=m,m=3+aB(6)})end)
if aU.q[1]then a.screen='scene'end
end)end
a.bottom(a.go('deals'))end
end,
[24]=function(H,c2,T,aM,b,K,a,ac,z,b8,F,J,V)
return function()local f,e=a.person,T.kids[T.sel]
if not e then a.screen='family';return end
local g=T.kidAge(e)a.header(e.n..', '..g,(e.f and b(false,'born ')or b(false,'born '))..string.format('%02d.%02d.%d',e.d or 1,e.m or 1,e.by))a.card(8,68,116,128);a.Face.draw(12,74,1.08,a.Face.kid(e),g,e.bond>=60 and 1 or e.bond<25 and 2 or nil)
a.text(136,74,b(false,'Closeness ')..e.bond..'/100',330,18);a.box(136,100,330,12);a.ink(138,102,z(326*ac(e.bond,0,100)/100),8)local c=a.wrapAt((g<7 and b(false,'For now the lessons are a spoon, stairs and words.')or b(false,'Education: ')..K(c2[e.edu or 1])..'.')
..(e.craft and' '..b(false,'Drawn to a trade: ')..aM.craftName(e.craft)..'.'or'')..b(false,' If your life ends, you can go on playing as this person.'),136,124,330,24)+16
c=F(c,212)if e.away then
a.btn(8,c,464,62,b(false,'Write a letter · 30 min'),function()if(e.day or-9)>V()-7 then a.err=b(false,'A letter is already on its way.');return end
if not a.Week.spend(30)then return end
H.tx(function()e.day=V();e.bond=ac(e.bond+4,0,100)end)
a.err=b(false,'Closeness +4.')end)else
local function eU(f3,eg,bj)return function()if not b8()then a.err=b(false,'The children are at home and you are away.');return end
if e.day==V()then a.err=b(false,'Enough for today: bedtime.');return end
if f.energy<eg+5 then a.err=b(false,'Not enough energy.');return end
if not a.Week.spend(f3)then return end
H.tx(function()e.day=V();f.energy=f.energy-eg;bj()end)end
end
a.btn(8,c,464,62,g<10 and b(false,'Play · 1 h')or b(false,'Walk and talk · 1 h'),eU(60,4,function()e.bond=ac(e.bond+4,0,100);f.stress=F(0,(f.stress or 0)-8);f.mood=ac((f.mood or 60)+6,0,100);a.err=b(false,'Closeness +4, stress -8.')end))
if g>=8 then
a.btn(8,c+70,464,62,b(false,'Teach your craft · 2 h'),eU(120,10,function()local ce,cr=8,0
for l,R in pairs(f.crafts or{})do if R>cr then ce,cr=l,R end end
if e.craft~=ce then e.craft,e.lv=ce,0 end
e.lv=J(F(5,z(cr*0.7)),(e.lv or 0)+1);e.bond=ac(e.bond+2,0,100)
a.err=aM.craftName(ce)..': '..e.lv..'/100'end))end
end
a.bottom(a.go('family'))end
end,
[25]=function(c2,T,aM,b,K,a)
return function()local f=a.person
if not f or f.alive then a.screen='place';return end
a.header(b(false,'Who goes on'))local c=a.wrap(b(false,
'The house, the firm and the things stay in the family, and so does the money after the funeral. Debts, office and the job go with the past life. If the child is small, years will pass until the age of 16.'),92,444,26)+14
for s,u in ipairs(T.heirs())do
if s<=5 then
local e=T.kids[u]a.card(8,c,464,70,function()T.continueAs(u)end)a.bold(20,c+9,e.n..', '..T.kidAge(e),400,22)a.text(20,c+40,K(c2[e.edu or 1])..(e.craft and' · '..aM.craftName(e.craft)or'')..b(false,' · closeness ')..e.bond,410,17)
a.bold(446,c+18,'›',22,28)c=c+78
end
end
a.btn(8,706,464,58,b(false,'Back'),a.go('bio_end'))end
end,
[26]=function(e7,e8)
return function(r)local q,ao=r.r,r.up
for M,e in ipairs({'bath','garage'})do
if ao[e]then
ao[e]=nil
local s,_=0,nil
for M,m in ipairs(q)do s=s+#m end
for l,R in ipairs(q[1])do if R=='empty'then _=l end end
if not _ and s<e7 and#q[1]<e8 then _=#q[1]+1 end
if not _ then for M,dG in ipairs({'living','kitchen','nursery','bed','books','gym','office','rent','dorm'})do for l,R in ipairs(q[1])do if R==dG then _=_ or l end end end end
if _ then q[1][_]=e end
end
end
end
end,
[27]=function(a,eH)
return function(r,ag)if r.r then if r.up and(r.up.bath or r.up.garage)then eH(r)end;return r.r end
local bL=a.Market
ag=ag or r.tp and bL and bL.HOMES[r.tp]and bL.HOMES[r.tp][8][1]or{2,1}local a_,q={},{}for m,s in ipairs(ag)do q[m]={};for l=1,s do q[m][l]='empty';a_[#a_+1]={m,l}end end
local ao=r.up or{}local function bi(Z)for M,eJ in ipairs({'empty','living','kitchen','bed'})do
if eJ=='bed'and Z=='rent'then return end
for M,f in ipairs(a_)do if q[f[1]][f[2]]==eJ then q[f[1]][f[2]]=Z;return end end
end
end
if#a_>1 then q[#q][#q[#q]]='bed';bi('kitchen');if#a_>2 then bi('living')end else q[1][1]='bed'end
for M,e in ipairs({'work','books','nursery','lodger'})do if ao[e]then bi(e=='lodger'and'rent'or e);ao[e]=nil end end
if ao.beds then for M,f in ipairs(a_)do q[f[1]][f[2]]='dorm'end;ao.beds=nil end
if r.mode=='beds'then r.mode='rooms'end
r.r=q
if r.up and(r.up.bath or r.up.garage)then eH(r)end
return q
end
end,
[28]=function(az,ab,cj,F,Y)
return function(r,p)if not p or p.ghost then return 0 end
local ao,N=r.up or{},{}
for M,m in ipairs(az.rooms(r))do for M,e in ipairs(m)do
if cj[e]then
local R=cj[e]if e=='shop'then R=R*(0.6+0.2*(p.class or 1))elseif e=='plant'then R=R*(ao.power and 1.2 or 0.8)else R=R*(ao.furn and 1.2 or 1)end
N[#N+1]=R
end
end end
table.sort(N,function(g,o)return g>o end)
local aW=0
for e,R in ipairs(N)do aW=aW+R*(e>6 and 0.7 or 1)end
if aW==0 then return 0 end
return F(1,Y((ab.weeklyRoomRent(p)or 6)*aW*(0.5+0.06*r.cond)*(1+(ao.pipes and 0.12 or 0)+(ao.power and 0.08 or 0)+(ao.stove and 0.05 or 0))))end
end,
[29]=function(H,az,b,cj,fd,a,ac,dH)
return function(r,m,l,Z)local S,y=az.rooms(r)[m],fd[Z]if not S or not S[l]or not y or S[l]==Z then return false end
if y[7]and not a.Market.hasYard(r)then a.err=b(false,'Not in a flat: it takes a house of your own.');return false end
if y[6]and a.year<y[6]then a.err=b(false,'Not invented yet. Wait until ')..y[6]..b(false,'.');return false end
if y[5]and m>1 then a.err=b(false,'Only on the ground floor.');return false end
if cj[Z]and not cj[S[l]]and not r.tenant and r==az.here()and az.ownRooms(r)<=1 then a.err=b(false,'This is the last room you live in yourself.');return false end
if not dH(r,y[3])then return false end
return H.tx(function()
local f=a.person
f.cash=f.cash-y[3];S[l]=Z
f.mood=ac((f.mood or 60)+3,0,100)return true
end)end
end,
[30]=function(H,az,b,a,dH)
return function(r,h,m)local aD=az.addCost(h,m)
if not az.canAdd(r,m)or not dH(r,aD)then return false end
return H.tx(function()a.person.cash=a.person.cash-aD
local q=az.rooms(r)q[m]=q[m]or{}q[m][#q[m]+1]='empty'r.f=(r.f or 1)+0.18
r.upkeep=(r.upkeep or 4)+1
a.log(b(false,'Home'),(m>1 and b(false,'A new room upstairs, rooms now: ')or b(false,'The extension is ready, rooms now: '))..az.total(r)..'.')
if a.Town then a.Town.touch()end
return true
end)end
end,
[31]=function(H,az,b,fi,a,ac,dn)
return function(u)local aq,f=fi[u],a.person
local r,h=az.target()
if not r or dn(r,aq[1])then return false end
if aq[5]and a.year<aq[5]then a.err=b(false,'Not invented yet. Wait until ')..aq[5]..b(false,'.');return false end
if r.cond<4 then a.err=b(false,'Repair first: the house is below 4.');return false end
if f.cash<aq[3]then a.err=b(false,'You are short of ')..a.dollars(aq[3]-f.cash);return false end
return H.tx(function()f.cash=f.cash-aq[3]r.up=r.up or{};r.up[aq[1]]=1
f.mood=ac((f.mood or 60)+8,0,100)a.log(b(false,'Home'),az.upName(aq,h)..b(false,': done.'))
return true
end)end
end,
[32]=function(H,aM,az,b,a,aB,z,dn,gp)
return function()local f=a.person
local r=az.here()if not dn(r,'work')then return false end
if az.workDay==a.elapsed then a.err=b(false,'Enough at the bench for today.');return false end
if f.energy<20 then a.err=b(false,'Not enough energy.');return false end
if not a.Week.spend(180)then return false end
return H.tx(function()local l,cr=gp(f)local bF=2+z(cr/12)+aB(2)az.workDay=a.elapsed
f.energy=f.energy-15;f.cash=f.cash+bF
aM.gainCraft(f,l,1)a.err=aM.craftName(l)..': +$'..bF..b(false,', craft +1')
return true
end)end
end,
[33]=function(ab,D,a,v,ev,bU,ax,gl,cf)
return function(h)local an,d9=bU(h),{}local p=v.Cities()[h]if not p or p.ghost then return end
for M,m in ipairs(a.Biz and a.Biz.firms or{})do
if m.cid==h and not m.at and(m.acqK or 0)>0 then
m.at=true
local u,ak=gl(h,m)if u and u~=ak then if ak then an[ak]=nil end;an[u]={k='firm',f=m.id};cf()end
end
end
local aw=D.plan(h)local cm=false
local function cW(N,j)for M,bI in ipairs({'free','field','wood','ruin','house'})do
for M,u in ipairs(N)do
if aw[u]and aw[u].t==bI and not an[u]then an[u]=j;cm=true;aw[u]={t='own',o=j};return u end
end
end
end
local a_
local function c7()if not a_ then a_={};local n=ax(h,815,aw.n);for ad=0,aw.n-1 do a_[ad+1]=(n+ad*5-1)%aw.n+1 end end
return a_
end
for M,m in ipairs(a.Biz and a.Biz.firms or{})do
if m.cid==h then
d9[m.id]=true
local _,cx=nil,0
for u,j in pairs(an)do if j.f==m.id then if j.k=='firm'then _=u elseif j.k=='shop'and not j.w then cx=cx+1 end end end
local k=not _ and a.Block.want;if k and k[1]==h and an[k[2]]and an[k[2]].k=='lot'and not an[k[2]].b then _=k[2];an[_]={k='firm',f=m.id,c=an[_].c};a.Block.want=nil;cm=true end
if not _ then _=cW(c7(),{k='firm',f=m.id})end
if _ and not a.Biz.retail(m)and not m.illegal then
while cx<(m.ext or m.level or 1)-(m.ext and 0 or 1)do
local N=ev(_)for u,j in pairs(an)do if j.f==m.id and j.k=='shop'then for M,ad in ipairs(ev(u))do N[#N+1]=ad end end end
if not(cW(N,{k='shop',f=m.id})or cW(c7(),{k='shop',f=m.id}))then break end
cx=cx+1
end
end
end
end
local bx,bI=0,#ab.props(h)for u,j in pairs(an)do
if j.f and not d9[j.f]then an[u]=nil;cm=true
elseif j.k=='home'and not j.w then
if bx<bI then bx=bx+1 else an[u]=nil;cm=true end
end
end
while bx<bI and cW(c7(),{k='home'})do bx=bx+1 end
if cm then cf()end
end
end,
[34]=function(H,al,b,D,a,bB,V,cf)
return function(h,e,aq)local bt=a.Politics
local i,cK=D.grade(h,e,aq)if not bB(h)or cK or i>=9 then return false,b(false,'No repair needed.')end
local a2=D.fixCost(h,e,i)local M,br=bt.ensureCityGov(h)if br<a2 then return false,b(false,'The treasury has ')..a.dollars(br)..'.'end
return H.tx(function()bt.treasury[h]=br-a2
D.fix[h]=D.fix[h]or{};D.fix[h][e..':'..aq]=V()bt.changeApproval(h,2)al.refresh();cf()a.log(b(false,'Mayor'),al.placeName(e)..b(false,': repaired, -')..a.dollars(a2)..b(false,' of the treasury.'))
return true
end)end
end,
[35]=function(H,b,D,a,v,bU,cf)
return function(h,u)local f,j=a.person,D.plan(h)[u]local aD=D.landPrice(h,u)if not aD then return false,b(false,'This plot is not for sale.')end
if f.cash<aD then return false,b(false,'You are short of ')..a.dollars(aD-f.cash)..'.'end
return H.tx(function()f.cash=f.cash-aD
bU(h)[u]={k='lot',b=j.t~='free'and j.t or nil,c=aD}cf()a.log(b(false,'Land'),b(false,'Bought a plot in ')..v.title(v.Cities()[h])..', '..a.dollars(aD)..'.')return true
end)
end
end,
[36]=function(b,D,a,fO,bU)
return function(h,u,bZ)local j=bU(h)[u]if not j or j.k~='lot'then return false end
if j.b then return false,b(false,'Clear the plot first.')end
local m=(bZ=='shop'or bZ=='store')and fO(h,u)if(bZ=='shop'or bZ=='store')and not m then return false,b(false,'Your plant is not next to this plot.')end
if bZ=='shop'and a.Plant.total(m)+D.shopsPlanned(m)+(m.b and 1 or 0)>=a.Plant.limit(m)then return false,b(false,'The plant cannot take more rooms.')end
return true
end
end,
[37]=function(b,D,a,bU)
return function(h,u)
local j=bU(h)[u];local s=a.Block.value(h,u)a.confirm(j.k=='lot'and b(false,'Sell the plot?')or b(false,'Sell the building?'),b(false,'You will get ')..a.dollars(s)..(j.g and b(false,'. Put in ')..a.dollars(j.c or 0)..b(false,', let ')..(j.oc or 70)..b(false,'%, condition ')..(j.q or 8)..'/10'or'')..'.',
function()a.screen='town';local Q=D.sellLot(h,u);if not Q then a.err=a.err or b(false,'Not now.')end end,b(false,'Sell'))end
end,
[38]=function(dY,b,bb,K,a,v)
return function(h,aw,y)local bu,bW=a.TownArt,{}local d7,fu={},nil
if h==v.S(a.hero)and a.Owner then d7,fu=a.Owner.notice(h)end
for s=1,bb do
local j=aw[(y-1)*bb+s]if j.t=='own'then
local k=j.o
local n=tonumber(k.s)or k.s
local a1=k.w and(k.k=='raze'and b(false,'razing ')or b(false,'works '))..k.w or k.k=='m'and K(dY[n]or{false,'Homes'})or({lot=b(false,'plot'),firm=b(false,'firm'),shop=b(false,'shop'),store=b(false,'store'),rent=b(false,'rent'),block=b(false,'mine'),home=b(false,'home')})[k.k]
if a1 then bu.label(s,a1,k.k~='m'and k.k~='clear')end
else
local e=j.t=='obj'and j.k or j.t
if d7[(y-1)*bb+s]then bu.label(s,b(false,'for sale'),true)elseif bu.named(j,not bW[e])then bW[e]=true;bu.label(s,K(dY[e]))end
end
end
end
end,
[39]=function(b,bb,K,D,a,v,ac,fG,z,fV,bB,dT)
return function()local h,p,be=dT()if not h then a.screen='map';return end
D.settle(h)local s=D.districts(p)
D.d=ac(D.d or 1,1,s)local aw=D.plan(h)if not D.sel or z((D.sel-1)/bb)+1~=D.d or not aw[D.sel]then D.sel=(D.d-1)*bb+1;for u=(D.d-1)*bb+1,D.d*bb do if aw[u].t=='own'or aw[u].t=='hall'then D.sel=u;break end end end
a.header(v.title(p)..': '..b(false,'town plan'),(a.Past and a.Past.ruinText(h)and b(false,'After the disaster: ')..a.Past.ruinText(h)or b(false,'Tap a building or a plot'))..(be and''or b(false,' · you are away, look only')))
local t=z(464/(s+1))for e=1,s do
a.btn(8+(e-1)*t,68,t-4,42,a.Ward.name(h,e),function()D.d=e;D.sel=nil;D.mode=nil end)if e==D.d then a.ink(12+(e-1)*t,103,t-12,4)end
end
a.btn(8+s*t,68,t,42,b(false,'A list'),function()a.Ward.show(h,D.d)end)
a.tabCount,a.tabActions=s,{}for e=1,s do a.tabActions[e]=function()D.d=e;D.sel=nil;D.mode=nil;a.filter=e end end
a.filter=D.d
local bu,bE=a.TownArt,a.oy
a.oy=0
bu.draw(h,D.d,aw)bu.pick((D.sel-1)%bb+1)fV(h,aw,D.d)a.hit(0,130,480,396,function(d,c)
local e=d and bu.touch(d,c)if e then D.sel=(D.d-1)*bb+e;D.mode=nil end
end,'plan')a.oy=bE
if D.mode=='city'and bB(h)then
local M,br=a.Politics.ensureCityGov(h)a.bold(16,511,b(false,'What to build? Treasury ')..a.dollars(br),448,19)
local N,g,o=D.menu(h,0,6,635)for e=g,o do
local E=N[e]local A=a.Works.plan(h,D.sel,'build',tostring(E[1]),'city')a.btn(8+(e-g)%2*234,532+z((e-g)/2)*34,230,32,K(E[2])..' '..a.Purse.short(a.Works.usual(h,A)),function()local Q,x=D.canCity(h,D.sel)
if Q then a.Works.tender(A)else a.err=x or b(false,'Not here.')end
end)end
a.bottom(a.go('place'));return
end
local dB,dP,ck=fG(h,D.sel,be)a.bold(16,511,dB,448,21)a.wrap(dP,536,448,21,#ck>2 and 2 or 3)for e,g in ipairs(ck)do
local eP=#ck>2
local fX=#ck%2==1 and e==#ck
a.btn(8+(e-1)%2*234,(eP and 584 or 614)+z((e-1)/2)*50,fX and 464 or 230,eP and 46 or 60,g[1],g[2])end
a.bottom(a.go(D.back or'place'))end
end,
[40]=function(al,b,D,a,v,bB,J,Y,dT)
return function()local h,p,be=dT()if not h then a.screen='map';return end
local y,bt=p.d,a.Politics
a.header(b(false,'Figures: ')..v.title(p),bB(h)and b(false,'your town')or b(false,'mayor ')..al.mayor(p))a.tabs({b(false,'People'),b(false,'Buildings'),b(false,'Money')})local c=212
local function S(g,o)a.text(16,c,g,290,19);a.bold(300,c,tostring(o),168,19,true);c=c+31 end
local function aG(s)s=Y(s or 0);local n=tostring(s);while true do local e;n,e=n:gsub('^(%-?%d+)(%d%d%d)','%1 %2');if e==0 then break end end;return n end
if p.ghost or not y then a.wrap(b(false,'Nobody lives here.'),212,444,26);a.bottom(a.go('town'));return end
if a.filter==1 then
S(b(false,'People'),aG(y.pop));S(b(false,'Children'),aG(y.kids));S(b(false,'Adults'),aG(y.adults));S(b(false,'Elderly'),aG(y.old))a.line(16,c,464,c);c=c+8
S(b(false,'At work'),aG(y.work));S(b(false,'Looking for work'),aG(y.seek));S(b(false,'Public service'),aG(y.public));S(b(false,'In private firms'),aG(y.private))
a.line(16,c,464,c);c=c+8
S(b(false,'Poor'),aG(y.poor));S(b(false,'Middle'),aG(y.middle));S(b(false,'Rich'),aG(y.rich))a.line(16,c,464,c);c=c+8
S(b(false,'Born and died in a year'),aG(y.births)..' / '..aG(y.deaths));S(b(false,'Doctors'),aG(a.Purse.doctors(h)));S(b(false,'Crimes in a year'),aG(y.crimes))
a.text(16,c+2,b(false,'Care ')..y.care..b(false,' · clean ')..y.clean..b(false,' · safety ')..y.safe..b(false,' · roads ')..y.road,448,18)elseif a.filter==2 then
local N={}for e=1,23 do
local i=p.services and p.services[e]or p.business and p.business[e]
if i and i.count>0 then
local bA,eq,aW,E=11,1,0,0
for aq=1,J(i.open,5)do local k=D.grade(h,e,aq);aW=aW+k;E=E+1;if k<bA then bA,eq=k,aq end end
N[#N+1]={k=e,n=i.count,o=i.open,low=bA,u=eq,avg=E>0 and Y(aW/E)or 0}end
end
local g,o=a.pager(716,#N,8)
for k=g,o do
local x=N[k]a.card(8,c-4,464,58,function()local aw=D.plan(h)for u=1,aw.n do if aw[u].t=='obj'and aw[u].k==x.k and aw[u].u==x.u then D.show(h,u);return end end
a.err=b(false,'It is not on the plan.')end)
a.bold(18,c+2,al.placeName(x.k),290,19)a.bold(316,c+2,x.o..(x.n>x.o and b(false,' of ')..x.n or''),120,19,true)a.text(18,c+28,x.avg>0 and(b(false,'average condition ')..x.avg..'/10'..(x.low<5 and b(false,' · worst ')..x.low..b(false,', needs repair')or''))or b(false,'closed'),440,16)
a.bold(446,c+8,'›',22,26)c=c+62
end
else
local m=bt.flow(h)local bX=a.Purse.short
S(b(false,'At work'),aG(m.work));S(b(false,'Average wage'),a.dollars(m.wage)..b(false,'/wk'));S(b(false,'All wages a week'),bX(m.pay))
S(b(false,'Firms'),aG(p.firms));S(b(false,'Their sales a week'),bX(m.sales))for M,e in ipairs({19,20,21,13})do local i=p.business and p.business[e];if i then S('  '..al.placeName(e)..' · '..i.open,bX(i.sales/bt.YEAR))end end
a.line(16,c,464,c);c=c+8
if bB(h)or a.Jobs and a.Jobs.current and a.Jobs.current.cid==h and a.Jobs.current.craftId==16 then
local go,br,fo=bt.ensureCityGov(h)local gh,cy,f6=bt.cityBudgetNumbers(h)S(b(false,'Town treasury'),bX(br));S(b(false,'Local tax'),go..'%');S(b(false,'Weekly revenue'),bX(gh));S(b(false,'Weekly spending'),bX(cy))
S(b(false,'Weekly result'),bX(f6));S(b(false,'Approval'),fo..'%')a.btn(8,c+4,464,48,b(false,'Where the money comes from and goes'),function()a.Purse.go('flow')end)else a.wrap(b(false,'Only the mayor and the town hall staff see the treasury and weekly spending.'),c+4,444,24)end
end
a.bottom(a.go('town'))end
end,
[41]=function(aA,b,D,a,v,fl)
return function()a.header(b(false,'My places'),b(false,'Tap to see it on the map'))a.tabs({b(false,'Mine'),b(false,'Been there')})local N={}for h,p in ipairs(v.Cities())do
if a.filter==1 then
local dQ=D.tags(h)if#dQ>0 then N[#N+1]={hex=p.cells[1],cid=h,name=v.title(p),sub=table.concat(dQ,', '),key=-#dQ}end
elseif aA.seenDay[h]and aA.visited[h]then
N[#N+1]={hex=p.cells[1],cid=h,name=v.title(p),sub=b(false,'last time ')..fl(aA.seenDay[h]),key=-aA.seenDay[h]}
end
end
if a.filter==1 then
for M,R in ipairs(a.Transit and a.Transit.vehicles or{})do
if not v.S(R.hex)then N[#N+1]={hex=R.hex,name=a.Transit.name(R),sub=b(false,'left on the way: ')..v.name(R.hex),key=0}end
end
end
table.sort(N,function(g,o)if g.key==o.key then return g.hex<o.hex end;return g.key<o.key end)
if#N==0 then a.wrap(b(false,'Nothing of yours anywhere yet. A home, a job, a plant or a car will appear here by itself.'),216,444,26)end
local g,o=a.pager(716,#N,6)for e=g,o do
local x=N[e]local c=208+(e-g)*83
local _=x.hex==a.hero or x.cid and x.cid==v.S(a.hero)a.card(8,c,464,77);a.hit(8,c,_ and 464 or 334,77,function()a.sel,a.center,a.layerKey=x.hex,x.hex,nil;a.screen='map'end)a.bold(18,c+7,x.name,310,21)a.wrap(x.sub,c+34,310,19,2)
if _ then a.text(344,c+26,b(false,'you are here'),120,18,true)else a.btn(344,c+10,122,56,b(false,'Go there'),function()a.sel,a.center,a.layerKey=x.hex,x.hex,nil
if x.cid and v.S(a.hero)then a.open('transit',1)else a.screen='trip'end
end)end
end
a.bottom(a.go('map'))end
end,
[42]=function(af,dc,co,dk,bp,ar)
return function(n,l,aH,gy)if aH>=3 and gy>=1958 and n%5==0 then bp(0.2,0.24,0.8,0.56,54,8,7);ar(0.84,0.8,12);ar(0.5,0.86,13);return 56
elseif aH>=3 and n%5<=1 or aH==2 and n%6==0 then
bp(0.14,0.2,0.84,0.5,32,4,8);ar(0.3,0.76,13);ar(0.62,0.8,14);af.car(0.5,0.95,true);return 36
elseif aH>=2 and n%5==2 then
for e=2,0,-1 do co(0.12+e*0.25,0.22,0.23,0.4,16,10,'v',2)end
ar(0.36,0.84,10);ar(0.74,0.86,11);return 30
elseif n%5==3 then
ar(0.84,0.72,15);co(0.16,0.2,0.5,0.42,13,11,n%2==0 and'u'or'v',3);dc(0.14,0.72,0.56,0.9,7);return 30
elseif n%5==4 then
co(0.52,0.5,0.34,0.32,9,9,'u',2);co(0.14,0.16,0.34,0.34,10,9,'v',1);ar(0.8,0.26,14);ar(0.24,0.78,12);return 28
end
ar(0.18,0.8,13);co(0.28,0.24,0.5,0.4,12,11,'u',3);dk(0.1,0.12,0.92,0.92);return 28
end
end,
[43]=function(af,L,fB,av)
return function(n)local function c_(a9,ch,cX,cY,s,fF)local p,E={a9,ch,0},{}for e=0,s do local k=e/s;local dW=e%2==0 and 15-(n+e)%3*3 or 5+(n+e)%4*2;for M,t in ipairs({a9+(cX-a9)*k,ch+(cY-ch)*k,dW})do p[#p+1]=t end end
for M,t in ipairs({cX,cY,0,a9,ch,0})do p[#p+1]=t end
av(p)if fF then local g,o,l,y={L(a9,ch,0)},{L(cX,cY,0)},{L(cX,cY,8)},{L(a9,ch,8)};af.hatch(g[1],g[2],o[1],o[2],l[1],l[2],y[1],y[2],3)end
fB(p)end
for e=0,3 do local d,c=L(0.2+e*0.2,0.84+(e%2)*0.06,0);af.path({d-4,c,d-1,c-4,d+3,c-3,d+5,c,d-4,c})end
c_(0.2,0.66,0.72,0.66,4);c_(0.72,0.66,0.72,0.2,3,true)av({0.3,0.3,0,0.6,0.5,16});c_(0.2,0.2,0.2,0.62,3);c_(0.2,0.2,0.72,0.2,4)return 24
end
end,
[44]=function(a,dc,fS,F,J,bp,ar,cA)
return function(r)local eG=r and a.Home and a.Home.shape and a.Home.shape(r)or{2}local m,t=#eG,0
for M,s in ipairs(eG)do t=F(t,s)end
local y=0.16+t*0.11
local dq=4+m*9
local a9=0.5-y/2
if r and a.Market and not a.Market.hasYard(r)then bp(0.18,0.2,0.8,0.56,36,4,7);ar(0.4,0.8,12)
return 40 end
ar(0.88,0.78,14);fS(a9,0.24,a9+y,0.62,dq,10);cA(a9,0.24,a9+y,0.62,0,dq,{nl=J(8,t+1),fl=m,wh=5});dc(0.16,0.74,0.6,0.9,7)return dq+14
end
end,
[45]=function(af,ba,L,a,fs,cK,fD,ef,dk,eh,dm,av,F,f5,ax,dJ,bp,ar,cA,eR,eV,gx)
return function(h,p,u,j)local n=ax(h*43+u,841,1000)local aH=p.class or 1
if j.t=='obj'then local m=ba[j.k];local r=20;if not j.open then cK()end;if m then r=m(n,a.year,aH,not j.open)end;return r end
if j.t=='own'then
local k=j.o
if k.w and k.k=='raze'then av({0.8,0.26,0,0.8,0.26,50,0.3,0.26,50,0.3,0.26,47,0.83,0.26,47,0.83,0.26,0});av({0.4,0.26,47,0.4,0.26,26});return F(52,dJ(n))end
if k.w then return gx()end
if k.k=='m'then local e=tonumber(k.s)or k.s;if e=='homes'or e=='social'then bp(0.12,0.5,0.86,0.74,26,3,8);bp(0.12,0.12,0.86,0.34,34,4,8);return 40 end;return(ba[e]or ba[20])(n,a.year,aH)end
if k.k=='firm'then
for M,m in ipairs(a.Biz.firms)do if m.id==k.f then local e=not a.Biz.retail(m)and 13 or m.fmt==1 and 21 or 19;return ba[e](n,a.year,aH,m.cond<=0 or m.conserved)end end
return eR(n)elseif k.k=='shop'then af.smoke(0.8,0.3,40,7);fD(0.8,0.3,3,2,0,40);dm(0.1,0.16,0.4,0.84,13,9,'v');cA(0.1,0.16,0.4,0.84,0,13,{nl=2});dm(0.42,0.4,0.72,0.84,13,9,'v');cA(0.42,0.4,0.72,0.84,0,13,{nl=2});return 44
elseif k.k=='store'then dm(0.1,0.16,0.88,0.7,15,10,'u',4);av({0.4,0.7,0,0.4,0.7,11,0.6,0.7,11,0.6,0.7,0,0.4,0.7,11});cA(0.1,0.16,0.88,0.7,0,15,{});af.car(0.5,0.88,true);return 30
elseif k.k=='block'then local s=#k.g;bp(0.14,0.2,0.84,0.6,s*10+4,s,7,3);if math.abs(k.g[1][1])>=2 and math.abs(k.g[1][1])<=4 then fs(0.2,0.78,0.6,9)end;af.car(0.5,0.92,true);return s*10+8
elseif k.k=='rent'then bp(0.14,0.2,0.84,0.6,38,4,8,3);ar(0.4,0.86,12);return 42
elseif k.k=='home'then
return f5(a.Works.homeAt(h,u))end
local d,c=L(0.5,0.78,0);af.path({d,c,d,c-12,d-9,c-12,d-9,c-20,d+9,c-20,d+9,c-12,d,c-12});af.mark({d-9,c-20,d+9,c-20,d+9,c-12,d-9,c-12})dk(0.08,0.08,0.93,0.93)if k.b=='house'then return ef(n,4,aH,a.year)elseif k.b=='wood'then return eV(n)elseif k.b=='ruin'then return dJ(n)elseif k.b=='field'then return eh(n)
elseif k.b=='bld'and ba[k.bk]then cK();return ba[k.bk](n,a.year,aH,true)or 20 end
return 20
end
if ba[j.t]then return ba[j.t](n,a.year,aH)end
if j.t=='wood'then return eV(n)elseif j.t=='field'then return eh(n)elseif j.t=='ruin'then return dJ(n)elseif j.t=='house'then return ef(n,j.c or 5,aH,a.year)end
return eR(n)end
end,
[46]=function(dX,dZ,d_,bg,bK,af,b1,cF,fK,av,F,J,f8)
return function(h,p,y,aw)
af.begin(0,cF,479,dX,bg,bK,dZ,d_)local eM={}for aW=18,-8,-1 do
for u=F(-5,aW-11),J(11,aW+5)do
local ad=aW-u
local d,c=dZ+(u-ad)*bg,d_+(u+ad+1)*bK
if d>-bg and d<480+bg and c>cF-bK and c<dX+bK+30 then
af.at(u,ad)if u>=0 and u<b1 and ad>=0 and ad<b1 then
local s=(y-1)*b1*b1+ad*b1+u+1
eM[ad*b1+u+1]=fK(h,p,s,aw[s])or 10
av({0.04,0.96,0,0.96,0.96,0,0.96,0.04,0,0.04,0.04,0,0.04,0.96,0})elseif not(af.lod>1 and(u+ad)%2==0)then f8(h,p,y,u,ad)end
end
end
end
af.at(0,0)if not p.ghost then
for e=0,3 do af.car(0.6+(h*7+e*31)%50/10,({3,1,5,2})[e+1],true)end
for M,g in ipairs({2.96,3.04})do av({g,6,0,g,11,0});av({g,0,0,g,-6,0});av({6,g,0,11,g,0});av({0,g,0,-6,g,0})end
end
return af.tidy(),eM
end
end,
[47]=function(c1,bg,bK,cF,a,z,F)
return function(s)local d,c=c1.spot(s)local r=c1.cache and c1.cache.tall[s]or 20
a.g:polyline({d-bg+3,c,d,c-bK+3,d+bg-3,c})for k=0,3 do a.g:polyline({d-bg+1+k,c,d,c+bK-1-k,d+bg-1-k,c})end
local cb=F(cF+24,c-r-4)local f,aO={},false
for e=0,16 do
local t=e<=7 and e or z((7.5*7.5-(e-9)*(e-9))^0.5+0.5)if e>7 then t=F(0,t)end
local g,o=d-t,d+t
if aO then g,o=o,g end;aO=not aO
f[#f+1]=g;f[#f+1]=cb-e;f[#f+1]=o;f[#f+1]=cb-e
end
a.cut(d-9,cb-18,19,13);a.g:polyline(f);a.cut(d-2,cb-12,5,5)end
end,
[48]=function(e6,O,D,a,aS,F,Y)
return function(h,u,g,ay,bF)local j=D.plan(h)[u]local cB=O.wage(h)local A={cid=h,i=u,a=g,key=ay,pay=bF,mw=0,mat=0}if g=='raze'or g=='move'then
local aQ=O.razeMan(j)if g=='raze'then A.mw,A.mat=aQ,O.razeMat(h,aQ)else A.mat=Y(aQ*cB*1.35);A.rmw=aQ end
if j.t=='house'and bF=='city'then A.mat=A.mat+O.comp(h,u)end
end
if g=='build'or g=='move'then
local aQ
if bF=='city'then aQ=e6[tonumber(ay)or ay]or 20;A.mat=A.mat+O.buildMat(h,aQ)if g=='build'then local q=O.razeMan(j);aQ=aQ+q;if j.t=='house'then A.mat=A.mat+O.comp(h,u)end end
else
local l=D.buildCost(h,ay,D.firmNear(h,u))aQ=F(4,Y(l*0.52/cB));A.mat=Y(l*0.35)end
A.mw=A.mw+aQ
end
if g=='floor'then
local o=j.o
if o.add then A.mw=F(1,aS(o.add.mw or 1))else local l=a.Block.floorCost(h,o.g,o);A.mw,A.mat,A.c=F(4,Y(l*0.52/cB)),Y(l*0.35),l end
end
if g=='go'then A.mw=F(1,aS(j.o.mw or 1));A.mat=0 end
return A
end
end,
[49]=function(e_,O,aS,z,F,J,f7,V,ax,Y)
return function(A)local aC,cB,o={},O.wage(A.cid),z(V()/14)local n,a0=A.cid*1000+A.i,O.k(A)local dE=O.big(A)or 1
local aQ,f2=A.mw/dE,A.mat/dE
for e=1,3 do
local function q(k,s)return ax(n+e*7,o*5+861+k,s)end
local s=e==1 and 1+q(1,3)or e==2 and 4+q(1,3)or 9+q(1,5)
s=J(s,F(e+1,aS(aQ/(e==3 and 1.2 or 2))))if A.a=='floor'then s=J(s,F(e,aS(aQ/(e==3 and 5 or 7))))end
local eS=F(1,aS(aQ/s))local f1=e==1 and 7+q(2,8)or e==2 and 20+q(2,10)or 38+q(2,17)local aD=Y(s*eS*cB*(e==1 and 0.9 or e==3 and 1.15 or 1)*(1+f1/100)+f2)
if a0>1 then aD=f7(aD*a0)end
aC[e]={name=e_[e][q(3,5)],n=s,pace=s*dE,men=A.pay=='city'and Y(s*F(1,a0/12))or Y(s*F(1,a0/2)),weeks=eS,price=aD,first=aS(aD*0.4),k=e,late=e==1 and 48+q(4,17)or e==2 and 22+q(4,13)or 5+q(4,8),
scam=e==1 and 1+q(5,2)or e==2 and 1 or 0,early=e==1 and 0 or e==2 and 8+q(6,7)or 32+q(6,16)}end
return aC
end
end,
[50]=function(eY,al,O,D,v,z,F,Y)
return function(h,u,fA)local j=D.plan(h)[u]local p=v.Cities()[h]local e=j.t=='obj'and j.k or j.t=='own'and j.o.k=='m'and(tonumber(j.o.s)or j.o.s)or j.t
if j.t=='house'then return 3+z((j.c or 5)*0.7)end
if e=='park'or e=='sq'then return 5+(p.class or 1)elseif e=='church'then return 14 elseif e=='homes'or e=='flat'or e=='social'then return 9 end
local g=eY[e]if not g then return j.t=='obj'and al.private(e)and 10 or 0 end
if j.t=='obj'and not j.open then return 1 end
local M,f0,ek,bl=O.loss(h,e)local aJ=bl-f0+ek-1
if j.t=='own'and bl==0 then aJ=ek-1 end
local s=aJ>=F(1,bl)and 1 or aJ>=1 and F(2,Y(g[1]/(aJ+1)))or g[1]
return fA and F(1,Y(s*0.6))or s
end
end,
[51]=function(H,al,b,O,D,a,cp,V,cT)
return function(h,u)local Q,E=O.can(h,u,'close');if not Q then return false,E end
local j=D.plan(h)[u]if j.t~='obj'then return false end
local ay=cp(j)local cd=(O.gone[h]or{})[ay]if not cd and not j.open then return false,b(false,'It is already closed for lack of money.')end
if cd and D.grade(h,j.k,j.u)<=1 then return false,b(false,'The building has fallen apart. It can only be pulled down.')end
local s=O.anger(h,u,true)return H.tx(function()if cd then cT(h,ay,nil);a.Politics.changeApproval(h,2)else cT(h,ay,V());a.Politics.changeApproval(h,-s)end
al.refresh();D.touch()a.log(b(false,'Mayor'),al.placeName(j.k)..(cd and b(false,': open again.')or b(false,': closed, approval -')..s..'%.'))return true
end)end
end,
[52]=function(H,al,ab,b,O,K,D,a,aS,z,cp,F,J,an,bF,bG,cT)
return function(A,W)local h,u=A.cid,A.i
local j=D.plan(h)[u]local q
local l=an(h)[u]local aT=A.pay=='city'local m=not aT and(A.key=='shop'or A.key=='store')and D.firmNear(h,u)or nil
local b3=0
if A.a=='raze'then
if aT then local Q,E=O.can(h,u,'raze');if not Q then return false,E end;b3=(j.t=='ruin'or j.t=='wood'or j.t=='field')and 0 or O.anger(h,u)end
q={k='raze',to=aT and'clear'or'lot',c=l and l.c or nil,b=l and l.b or nil,bk=l and l.bk or nil}elseif A.a=='build'then
if aT then q={k='m',s=A.key};if j.t=='house'then b3=O.anger(h,u)end else q={k=A.key,f=m and m.id or nil,c=(l and l.c or 0)+O.usual(h,A)}end
elseif A.a=='move'then
local Q,E=O.can(h,u,'move');if not Q then return false,E end
local ad=D.site(h)if not ad then return false,b(false,'There is no free land left in the town.')end
q={k='m',s=A.key,mv=u,rw=A.rmw}
u=ad
elseif A.a=='floor'then q=l and(l.add or{k='floor',c=A.c})else q=l end
if not q or A.a=='floor'and W.crew then return false end
local cb=aT and'c'or nil
local bh={py=q.py or cb,f=q.f or m and m.id}local a2=W.crew and A.mat or W.first
if bG(bh,h)<a2 then return false,(bh.py=='c'and b(false,'The treasury has ')..a.dollars(bG(bh,h))..b(false,', you need ')or b(false,'You need '))..a.dollars(a2)..'.'end
local dp
if W.crew then
local a5
dp,a5=O.hands(h)if aT or not dp or W.crew>a5 then return false,b(false,'There are no free workers.')end
end
return H.tx(function()bF(bh,h,a2)q.py=bh.py
q.mw=A.mw;q.st=nil
if W.crew then q.cw={f=dp.id,n=W.crew};q.ct=nil;q.w=O.crewWeeks(A.mw,W.crew)
else
local cv=W.price-W.first
q.cw=nil;q.w=W.weeks
q.ct={n=K(W.name),p=W.pace or W.n,r=cv,q=aS(cv/W.weeks),d=W.late,s=W.scam,e=W.early,t=W.weeks}end
if A.a=='raze'then
local ay=cp(j)if ay then cT(h,ay,'x')end
if not aT and j.t=='own'then
local k=j.o
if k.k=='home'then local r=O.homeAt(h,u);if r then ab.removeProp(h,r)end
elseif k.k=='shop'then local x=O.firm(k.f);if x then a.Plant.rooms(x);x.ext=F(0,(x.ext or 1)-1);a.Plant.shrink(x);q.b=nil end end
end
end
if A.a=='floor'then l.add=q else an(h)[u]=q end
if b3>0 then a.Politics.changeApproval(h,-b3)end
if aT and j.t=='obj'and al.private(j.k)then a.Mayor.susp=J(100,a.Mayor.susp+14)end
D.touch();al.refresh()local bZ=q.k=='raze'and b(false,'demolition')or q.mv and b(false,'moving: ')..a.lower(D.ownName(q))or D.ownName(q)
a.log(aT and b(false,'Mayor')or b(false,'Building'),b(false,'Started: ')..bZ..', '..(q.ct and q.ct.n or b(false,'own workers'))..b(false,', weeks: ')..q.w..(b3>0 and b(false,'. Approval -')..b3..'%'or'')..'.')
D.sel=u;D.d=z((u-1)/36)+1
return true
end)end
end,
[53]=function(b,K,D,a)
return function(A)
if A.a=='sec'then return b(false,'Extension')end
local j=D.plan(A.cid)[A.i]if A.a=='build'then return b(false,'Build: ')..(A.pay=='city'and K(D.MKEY[A.key][2])or({shop=b(false,'workshop'),store=b(false,'warehouse'),home=b(false,'house'),rent=b(false,'tenement')})[A.key]or a.Block.label(A.key))end
if A.a=='move'then return b(false,'Move: ')..D.nameOf(A.cid,A.i)end
if A.a=='floor'then return b(false,'Add a floor')end
if A.a=='go'then return b(false,'Finish what was begun')end
if j.t=='own'and j.o.k=='lot'and j.o.b and j.o.b~='wood'then return(j.o.b=='house'and b(false,'Pull down: ')or b(false,'Clear: '))..a.lower(K(D.LAND[j.o.b]))end
return(j.t=='own'and j.o.b=='wood'or j.t=='wood')and b(false,'Fell the grove')or b(false,'Pull down: ')..D.nameOf(A.cid,A.i)end
end,
[54]=function(b,O,K,D,a,an,bG,eN)
return function()local A=O.job
if not A then a.screen='town';return end
local h=A.cid
local aT=A.pay=='city'
local eC=an(h)[A.i]local f4=bG({py=aT and'c'or nil,f=A.fid or eC and eC.f or(A.key=='shop'or A.key=='store')and(D.firmNear(h,A.i)or{}).id or nil},h)a.header(eN(A),(aT and b(false,'treasury ')or b(false,'you have '))..a.dollars(f4)..b(false,' · a worker gets ')..a.dollars(O.wage(h))..b(false,'/wk'))
local function a6(W)if A.a=='sec'then
local Q,E=a.Plant.begin(A,W)if Q then O.job=nil;a.screen='plant'else a.err=E or b(false,'Not now.')end
return
end
local Q,E=O.start(A,W)if Q then O.job=nil;a.screen=A.a=='floor'and'block'or'town';D.cid=h;D.mode=nil else a.err=E or b(false,'Not now.')end
end
local c=74
local cw=(A.a=='raze'or A.a=='build'and D.plan(h)[A.i].t=='house')and aT and O.anger(h,A.i)or 0
local Z=(D.plan(h)[A.i]or{}).t
if Z=='ruin'or Z=='wood'or Z=='field'then cw=0 end
for M,m in ipairs(O.offers(A))do
a.card(8,c,464,130)a.bold(18,c+7,K(m.name),440,20)a.text(18,c+35,b(false,'people ')..m.men..b(false,' · weeks ')..m.weeks..b(false,' · total ')..a.dollars(m.price),440,19)a.text(18,c+61,b(false,'may be late: ')..m.late..'%'..(m.early>0 and m.weeks>1 and b(false,' · early: ')..m.early..'%'or''),440,17)
a.text(18,c+85,m.scam>0 and b(false,'may vanish')or b(false,'never let down'),270,17)a.text(18,c+106,m.scam>0 and b(false,'with the advance: ')..m.scam..'%'or b(false,'anybody'),270,17)a.btn(266,c+82,198,42,b(false,'Advance ')..a.dollars(m.first),function()
a.confirm(eN(A)..'?',K(m.name)..b(false,': advance ')..a.dollars(m.first)..b(false,' now, the rest ')..a.dollars(m.price-m.first)..b(false,' in weekly parts.')..(cw>0 and b(false,' Approval -')..cw..'%.'or''),function()a6(m)end,b(false,'Hire'))
end)c=c+136
end
if A.a=='floor'then
a.wrap(b(false,'The building goes on working, but it is noisy above: income is a fifth lower and some tenants leave. They will be back.'),c+6,444,23,4)
elseif not aT then
local m,a5=O.hands(h)a.bold(16,c+4,b(false,'With your own workers'),448,19)if m then
a.text(16,c+30,m.name..b(false,': free ')..a5..b(false,' · materials ')..a.dollars(A.mat),448,17)local d=8
for M,s in ipairs(a5>=100 and{20,60,100}or a5>=20 and{5,10,20}or{1,3,6})do
if s==1 or s<=a5 then
a.btn(d,c+54,150,50,s..b(false,' ppl · ')..O.crewWeeks(A.mw,s)..b(false,' wk'),function()a6({crew=s})end)d=d+157
end
end
a.wrap(b(false,'Wages go on as usual, but the shop has fewer hands. You can add or recall people later.'),c+112,444,20,3)
else a.wrap(b(false,'You need a business in this town with workers to spare.'),c+30,444,21,2)end
else
a.wrap((cw>0 and b(false,'People will be angry: approval -')..cw..'%. 'or'')
..(A.a=='move'and b(false,'First the new one is built, then the same people pull down the old one. The town loses nothing.')or A.key=='social'and(function()local g,o=O.social(h,A.i);return b(false,'When it is finished, the poor add +')..g..b(false,'%, the well-off neighbours take -')..o..'%.'end)()
or b(false,'New bidders come every two weeks. If the treasury is empty, the work stops.')),c+6,444,22,5)end
a.bottom(a.go(A.a=='sec'and'plant'or A.a=='floor'and'block'or'town'))
end
end,
[55]=function(al,b,O,D,a,v,cp,bB)
return function()local h,u=D.cid or v.S(a.hero),D.sel
if not h or not u or not bB(h)then a.screen='town';return end
local j=D.plan(h)[u]local dB=D.nameOf(h,u)local M,br,fm=a.Politics.ensureCityGov(h)a.header(dB,b(false,'treasury ')..a.dollars(br)..b(false,' · approval ')..fm..'%')
local c=76
local function cs(du,dN,bj)a.card(8,c,464,92,bj)a.bold(18,c+8,du,436,21)a.wrap(dN,c+37,436,22,2)c=c+100
end
local function dR(bj)return function()local Q,E=bj();if not Q then a.err=E or b(false,'Not now.')end end end
local Q,b_=O.can(h,u,'raze')
if not Q then a.wrap(b_ or b(false,'The town can do nothing with this plot.'),84,444,25);a.bottom(a.go('town'));return end
local g=O.anger(h,u)local dG=j.t=='ruin'or j.t=='wood'or j.t=='field'local eA=O.plan(h,u,'raze',nil,'city')
local ay=j.t=='obj'and tostring(j.k)or j.t=='own'and j.o.s or j.t
local cd=j.t=='obj'and O.gone[h]and O.gone[h][cp(j)]local dK=j.t=='obj'and al.private(j.k)if D.MKEY[ay]and not dK then
local es=O.plan(h,u,'move',ay,'city')cs(b(false,'Move · about ')..a.dollars(O.usual(h,es)),b(false,'build a new one on free land, then pull this down; nobody is hurt'),function()O.tender(es)end)
end
if j.t=='obj'and not dK then
local i=D.grade(h,j.k,j.u)if j.open and i<9 then cs(b(false,'Repair · ')..a.dollars(D.fixCost(h,j.k,i)),b(false,'condition ')..i..b(false,'/10, will rise by 4; approval +2%'),dR(function()return D.repair(h,j.k,j.u)end))end
if cd then cs(b(false,'Open again'),b(false,'condition ')..i..b(false,'/10, approval +2%; the service will cost money again'),dR(function()return O.close(h,u)end))elseif j.open then cs(b(false,'Close · approval -')..O.anger(h,u,true)..'%',b(false,'free and saves the budget, but the building decays and falls apart in about two years'),dR(function()return O.close(h,u)end))end
end
local gn=dG and b(false,'nobody minds')or b(false,'approval -')..g..'%'local cl=dK and b(false,'; the owner will complain, auditors may notice')or j.t=='obj'and g>=5 and b(false,'; the town has no other')or j.t=='house'and b(false,'; the price includes paying off the tenants')or''
cs(b(false,'Pull down · about ')..a.dollars(O.usual(h,eA)),gn..cl,function()O.tender(eA)end)a.wrap(b(false,'The wise order: build a replacement first, then pull down. The freed plot can take any building.'),c+6,444,23,3)
a.bottom(a.go('town'))end
end,
[56]=function(eZ,as,a,v,d5,dd,F,J,ax,Y)
return function(h)local p=v.Cities()[h]if not p or p.ghost then return{}end
local o,aC=dd(14),{}local cJ={}local eI=false
for M,l in ipairs(p.cells)do for y=1,6 do local s=v.near(l,y);if s and v.W(s)~=nil then eI=true end end end
for M,n in ipairs(eZ)do
if a.year>=n[4]and a.year<=n[5]+22 and(n[2]~='boat'or eI)then cJ[#cJ+1]=n end
end
local s=3+J(3,p.class)local cz={}for e=1,s do
local n=cJ[ax(h*71+e,o+91,#cJ)]if n and not cz[n[1]]then
cz[n[1]]=true
local bf=a.year<=n[5]and ax(h*73+e,o+92,3)==1 and(n[2]~='car'or p.class>=2)
local bQ=bf and 10 or 1+ax(h*79+e,o+93,8)local eF=bf and 10 or J(9,bQ+ax(h*83+e,o+94,3)-1)local ak=a.year>n[5]and 0.8 or 1
local aD=F(4,Y(n[6]*(bf and 1 or(0.16+0.065*eF))*ak*(88+ax(h*89+e,o+95,27))/100))local ay=h..':'..o..':'..n[1]
if not as.sold[ay]then aC[#aC+1]={s=n,new=bf,cond=bQ,said=eF,price=aD,key=ay,who=d5[ax(h+e*7,o+96,#d5)]}end
end
end
return aC
end
end,
[57]=function(H,b,as,K,bM,a,z,F,V)
return function(j)
local f=a.person
if f.cash<j.price then return false,b(false,'You are short of ')..a.dollars(j.price-f.cash)..'.'end
return H.tx(function()f.cash=f.cash-j.price
as.sold[j.key]=V()local cZ=1
for M,R in ipairs(bM.vehicles)do cZ=F(cZ,R.id+1)end
bM.vehicles[#bM.vehicles+1]={id=cZ,kind=j.s[2],hex=a.hero,cond=j.cond,fuel=j.s[2]=='car'and z(j.s[10]/(j.new and 1 or 3))or 0,m=j.s[1]}bM.activeVid=cZ;bM.syncHere()a.log(b(false,'Purchase'),K(j.s[3])..', '..a.dollars(j.price)..'.')
if j.said>j.cond then a.err=b(false,'It turned out the condition is not ')..j.said..b(false,' but ')..j.cond..'/10.'end
return true
end)end
end,
[58]=function(a,v,z)
return function(d,c,n)
local ap,bE=v.Art,a.oy
c=c+bE;a.oy=0
local au,e=n[1],n[2]local function bJ(at,q)ap.stroke({at-q,c,at-z(q*0.7),c-z(q*0.7),at,c-q,at+z(q*0.7),c-z(q*0.7),at+q,c,at+z(q*0.7),c+z(q*0.7),at,c+q,at-z(q*0.7),c+z(q*0.7),at-q,c});ap.ink(at-1,c-1,3,3)end
if au==1 or au==9 then
bJ(d+12,10);bJ(d+46,10)ap.stroke({d+12,c,d+22,c-16,d+40,c-16,d+28,c,d+12,c,d+22,c-16,d+20,c-20,d+26,c-20,d+22,c-16,d+28,c,d+40,c-16,d+46,c,d+39,c-22,d+45,c-24})if au==9 then ap.ink(d+24,c-12,14,9);ap.ink(d+18,c-22,18,4)end
elseif e=='cart'then
bJ(d+14,9);bJ(d+46,9)ap.stroke({d+4,c-10,d+58,c-10,d+62,c-22,d+2,c-22,d+4,c-10,d+4,c-16,d+60,c-16})if au==4 then ap.stroke({d+4,c-22,d+6,c-38,d+20,c-43,d+44,c-43,d+58,c-38,d+60,c-22,d+44,c-22,d+44,c-43,d+20,c-43,d+20,c-22})elseif au==3 then ap.stroke({d+4,c-22,d+8,c-36,d+30,c-38,d+34,c-30,d+14,c-22})end
ap.stroke({d+60,c-14,d+74,c-12})elseif e=='boat'then
ap.stroke({d+2,c-8,d+70,c-8,d+60,c+4,d+12,c+4,d+2,c-8,d+12,c-4,d+66,c-4})if au==16 then ap.stroke({d+34,c-8,d+34,c-44,d+60,c-12,d+34,c-12,d+34,c-40,d+14,c-12,d+34,c-12})elseif au==17 then ap.stroke({d+24,c-8,d+28,c-20,d+46,c-20,d+50,c-8,d+37,c-8,d+37,c-20})end
ap.stroke({d-2,c+8,d+8,c+6,d+18,c+8,d+28,c+6,d+38,c+8,d+48,c+6,d+58,c+8,d+70,c+6})elseif au==8 or au==14 then
bJ(d+14,8);bJ(d+58,8)ap.stroke({d+2,c-5,d+2,c-30,d+42,c-30,d+42,c-5,d+2,c-5,d+2,c-22,d+42,c-22,d+42,c-14,d+2,c-14})ap.stroke({d+44,c-5,d+44,c-28,d+58,c-28,d+63,c-16,d+72,c-14,d+72,c-5,d+44,c-5});ap.stroke({d+48,c-17,d+48,c-24,d+56,c-24,d+59,c-17,d+48,c-17})
else
local bA=au==13 or au==10 or au==12
bJ(d+15,8);bJ(d+56,8)ap.stroke({d+2,c-4,d+2,c-15,d+14,c-18,d+20,c-(bA and 29 or 33),d+(bA and 42 or 46),c-(bA and 29 or 33),d+(bA and 52 or 48),c-18,d+70,c-14,d+72,c-4,d+2,c-4,d+2,c-10,d+72,c-10})ap.stroke({d+19,c-18,d+23,c-27,d+32,c-27,d+32,c-18,d+19,c-18});ap.stroke({d+35,c-18,d+35,c-27,d+42,c-27,d+46,c-18,d+35,c-18})
end
a.oy=bE
end
end,
[59]=function(H,b,as,K,a,v,fz,z,V)
return function()local h,f=v.S(a.hero),a.person
local p=h and v.Cities()[h]if not p or p.ghost then a.screen='map';return end
a.header(b(false,'Vehicle market'),b(false,'Wallet ')..a.dollars(f.cash)..b(false,' · offers change every two weeks'))
local N=as.vehicles(h)if#N==0 then a.wrap(b(false,'Nobody is selling anything now. Come back in a couple of weeks.'),84,444,26)end
local g,o=a.pager(632,#N,4)for e=g,o do
local j=N[e]
local n,c=j.s,70+(e-g)*138
local cO=j.new or as.sharp(f)or as.seen[j.key]a.card(8,c,464,132)fz(20,c+56,n)a.bold(108,c+8,K(n[3]),240,20)a.bold(352,c+8,a.dollars(j.price),112,20,true)a.text(108,c+34,j.new and b(false,'new, 10/10')or cO and(b(false,'checked: ')..j.cond..'/10')or(b(false,'the owner says ')..j.said..'/10'),250,17)
a.text(108,c+56,K(n[13])..(j.new and''or' · '..K(j.who)),356,16)a.text(18,c+80,b(false,'cargo +')..n[11]..b(false,' kg')..(n[10]>0 and b(false,' · tank ')..n[10]or''),216,16)a.text(18,c+102,b(false,'an hour: ')..z(5/n[8]+0.5)..b(false,' km on a road'),216,16)
if not cO then
a.btn(236,c+80,112,46,b(false,'Check $3'),function()if f.cash<3 then a.err=b(false,'You need $3.');return end
H.tx(function()f.cash=f.cash-3;as.seen[j.key]=V()end)a.err=j.cond<j.said and b(false,'The mechanic shook his head: really ')..j.cond..'/10.'or b(false,'The mechanic nodded: the owner is honest.')
end)end
a.btn(352,c+80,112,46,b(false,'Buy'),function()a.confirm(b(false,'Buy: ')..K(n[3])..'?',b(false,'Price ')..a.dollars(j.price)..b(false,', condition ')..(cO and j.cond or j.said)..'/10'..(cO and''or b(false,' by the owner\'s word'))..b(false,'. You have ')..a.dollars(f.cash)..'.',function()
local Q,E=as.buyVehicle(j);if Q then a.open('transit',2)else a.err=E end
end,b(false,'Buy'))end)end
a.bottom(a.go('transit'))end
end,
[60]=function(c3,ab,as,v,dd,F,J,ax,Y)
return function(h)local p=v.Cities()[h]local cI=p and not p.ghost and ab.homePrice(p)if not cI then return{}end
local o,aC,cz=dd(28),{},{}for e=1,3+J(3,p.class)do
local cg=ax(h*61+e,o+71,#c3)local eQ=ax(h*71+e,o+74,#c3[cg][8])local r=c3[cg]if p.class>=r[6]and not cz[cg]then
cz[cg]=true
local bQ=1+ax(h*67+e,o+72,9)local ay='h'..h..':'..o..':'..cg
if not as.sold[ay]then
local dI=0
for M,k in ipairs(r[8][eQ])do dI=dI+k end
aC[#aC+1]={tp=cg,h=r,shape=r[8][eQ],rooms=dI,cond=bQ,key=ay,price=F(20,Y(cI*r[2]*(0.34+0.07*bQ)*(90+ax(h+e,o+73,21))/100))}end
end
end
table.sort(aC,function(d,c)return d.price<c.price end)
return aC
end
end,
[61]=function(H,al,ab,b,as,K,a,v,F,V,Y)
return function(h,j)local f,p=a.person,v.Cities()[h]if f.cash<j.price then return false,b(false,'You are short of ')..a.dollars(j.price-f.cash)..'.'end
return H.tx(function()f.cash=f.cash-j.price
local eD=Y((al.monthlyRoomRent(p)or 40)*j.h[2])
local ao={}for e in pairs(j.h[5])do ao[e]=1 end
local bf={cond=j.cond,upkeep=F(4,Y(eD*0.18)),tenant=false,rentRate=eD,tp=j.tp,f=j.h[2],up=ao}a.Home.rooms(bf,j.shape)for u,r in pairs(a.Owner.notice(h))do if r~=true and r.key==j.key then bf.at=u end end
a.estate=ab.addProp(h,bf)if bf.at then a.Town.own[h]=a.Town.own[h]or{};a.Town.own[h][bf.at]={k='home'};a.Town.touch()end
as.sold[j.key]=V()a.log(b(false,'Home'),K(j.h[1])..', '..v.title(p)..b(false,': bought for ')..a.dollars(j.price)..'.')
return true
end)end
end,
[62]=function(b,as,K,a,v,ds)
return function()local h,f=v.S(a.hero),a.person
local p=h and v.Cities()[h]if not p or p.ghost then a.screen='map';return end
a.header(b(false,'Homes for sale'),v.title(p)..b(false,' · wallet ')..a.dollars(f.cash)..b(false,' · new every month'))
local N=as.homes(h)if#N==0 then a.wrap(b(false,'Nothing is for sale now. Come back in a month.'),84,444,26)end
local g,o=a.pager(632,#N,4)for e=g,o do
local j=N[e]local c=70+(e-g)*138
a.card(8,c,464,132)
ds(14,c+84,j.shape,j.h[4])a.bold(104,c+8,K(j.h[1]),250,20)a.bold(356,c+8,a.dollars(j.price),108,20,true)a.text(104,c+34,b(false,'rooms ')..j.rooms..(#j.shape>1 and b(false,', floors ')..#j.shape or'')..b(false,' · cond. ')..j.cond..'/10'..(j.h[4]and b(false,' · yard')or''),356,17)
a.text(104,c+56,K(j.h[7]),356,16)local d={}for M,aq in ipairs(a.Home and a.Home.UP or{})do if j.h[5][aq[1]]then d[#d+1]=a.lower(a.Home.upName(aq,h))end end
for M,aq in ipairs(a.Home and a.Home.ROOMS or{})do if j.h[5][aq[1]]then d[#d+1]=a.lower(K(aq[2]))end end
a.text(18,c+94,#d>0 and b(false,'included: ')..table.concat(d,', ')or j.cond<4 and b(false,'needs a lot of repair')or'',326,16)
a.btn(352,c+80,112,46,b(false,'Buy'),function()a.confirm(b(false,'Buy: ')..K(j.h[1])..'?',b(false,'Price ')..a.dollars(j.price)..b(false,', condition ')..j.cond..b(false,'/10. You have ')..a.dollars(f.cash)..'.',function()
local Q,E=as.buyHome(h,j);if Q then a.screen='estate'else a.err=E end
end,b(false,'Buy'))end)end
a.bottom(a.go('housing'))end
end,
[63]=function(H,ab,b,as,fh,a,v,ds,F,Y)
return function()local r,h=a.Home.target()if not r then a.screen=v.S(a.hero)and'housing'or'map';return end
local f,p=a.person,v.Cities()[h]
local ao=r.up or{}local ep=r==ab.ownedHome[h]and f.housing=='own'a.header(as.homeName(r),v.title(p)..b(false,' · condition ')..r.cond..'/10 · '..fh(r.cond))a.card(8,72,464,96)ds(14,160,a.Home.shape(r),as.hasYard(r))
a.text(116,82,b(false,'Upkeep $')..F(1,Y(r.upkeep/4))..b(false,' a week'),348,18)a.text(116,108,b(false,'Would sell for ')..a.dollars(ab.homeValue(h,r)),348,18)a.bold(116,134,r.tenant and(r.cond>=3 and b(false,'Income $')..ab.rentIncome(r,p)..b(false,' a week')or b(false,'No tenants: needs repair'))or ep and b(false,'You live here')or b(false,'Empty'),348,19)
a.bold(16,182,b(false,'How it is used'),448,19)local function dz(c,bD,du,dN,bj)a.card(8,c,464,58,bj)if bD then a.box(11,c+3,458,52);a.box(12,c+4,456,50)end
a.bold(20,c+6,(bD and'● 'or'')..du,440,19)a.text(20,c+32,dN,440,16)end
dz(210,ep,b(false,'I live here'),b(false,'your own home: +75 energy, stress -8 a night'),function()if a.Home.ownRooms(r)==0 then a.err=b(false,'Every room is let, there is nowhere to sleep. Keep at least one.');return end
H.tx(function()ab.moveInto(h,r)end)end)dz(274,r.tenant and r.mode==nil,b(false,'Let to a family'),'$'..ab.rentIncome(r,p,'family')..b(false,' a week, calm wear'),function()if r.cond<3 then a.err=b(false,'Repair first: at least 3/10.');return end
H.tx(function()r.tenant,r.mode=true,nil;ab.syncHousing()end)if f.housing=='none'then a.err=b(false,'Let. Now you need a bed yourself: see Where I live.')end
end)local de=a.Home.roomIncome(r,p)dz(338,r.tenant and r.mode~=nil,b(false,'Let room by room'),de>0 and('$'..de..b(false,' a week, rooms let: ')..a.Home.count(r,'rent')+a.Home.count(r,'dorm')+a.Home.count(r,'shop')+a.Home.count(r,'plant'))or b(false,'first set rooms aside for it'),function()
if r.cond<3 then a.err=b(false,'Repair first: at least 3/10.');return end
local function bD()H.tx(function()r.tenant,r.mode=true,'rooms';ab.syncHousing()end)end
if de>0 then bD()else
local s,aD,a6=a.Home.allLet(r,'rent')
a.confirm(b(false,'Turn every room into one to let?'),b(false,'Rooms: ')..s..b(false,', price ')..a.dollars(aD)..b(false,'. One by one they can be changed in Rooms.'),function()if a6()then bD()end end,b(false,'Do it'))
end
end)a.btn(8,408,228,56,b(false,'Repair $')..ab.repairCost(h,r)..' (+1)',function()local l=ab.repairCost(h,r)if r.cond>=10 then a.err=b(false,'It is in top condition.');return end
if f.cash<l then a.err=b(false,'Not enough money.');return end
H.tx(function()f.cash=f.cash-l;r.cond=r.cond+1;r.wear=0 end)end)a.btn(244,408,228,56,b(false,'Rooms')..': '..a.Home.total(r),a.go('home_up'))if not ao.furn then a.btn(8,470,464,52,b(false,'Furniture for tenants · $22 (+20% rent)'),function()a.Home.buildKey('furn')end)
else a.text(16,484,b(false,'Furnished for tenants: +20% rent.'),448,18)end
a.btn(8,530,464,52,b(false,'Sell for ')..a.dollars(ab.homeValue(h,r)),function()local R=ab.homeValue(h,r)a.confirm(b(false,'Sell it?'),as.homeName(r)..b(false,'. You will get ')..a.dollars(R)..b(false,'. The deal cannot be undone.'),function()
H.tx(function()f.cash=f.cash+R;ab.removeProp(h,r);a.estate=nil;a.log(b(false,'Home'),as.homeName(r)..', '..v.title(p)..b(false,': sold for ')..a.dollars(R)..'.')end)a.open('housing',2)end,b(false,'Sell'))end)a.wrap(b(false,'Each home beyond the first is taxed $4 a month. Rent grows with condition, heating, water and light.'),594,444,22,4)
a.bottom(function()a.open('housing',2)end)end
end,
[64]=function(ae,B,bH,aa)
return function(d,t,p,i,n,dA)B({d+9,i-27,d+7,i-31,d+10,i-34,d+8,i-38})aa(d+6,i-25,9,4);ae(d+2,i-20,17,20);aa(d+6,i-12,9,7);B({d+4,i-16,d+17,i-16})if dA and t>50 then ae(d+21,i-33,13,33);B({d+21,i-22,d+34,i-22});aa(d+23,i-19,2,6);d,t=d+14,t-14 end
local k=d+24
if t>44 then B({k,i,k,i-13,k-2,i-13,d+t-3,i-13,d+t-3,i-14,k-2,i-14,k-2,i-13});B({d+t-6,i-13,d+t-6,i});bH(k+7,i-17,2);ae(k+13,i-19,4,5)end
local c=p+15
for e=0,2 do ae(d+t-8-e*7,c-6-e%2*2,4,6+e%2*2)end
B({d+t-26,c,d+t-2,c,d+t-2,c+1,d+t-26,c+1})
end
end,
[65]=function(a,z,ae,J,B,cu,gc,bV,cc)
return function(d,t,p,i,n)if t>60 then
if a.year>=1955 then ae(d+t-17,i-20,15,12);ae(d+t-15,i-18,9,8);B({d+t-10,i-20,d+t-14,i-28,d+t-10,i-20,d+t-5,i-27})else ae(d+t-16,i-20,14,12);bV(d+t-14,i-18,10,8,2)end
B({d+t-15,i-8,d+t-15,i,d+t-15,i-8,d+t-4,i-8,d+t-4,i})
end
cu(d+16,i-2,true)local o=J(t-8,42)ae(d+2,i-14,5,12);ae(d+o-2,i-14,5,12);ae(d+7,i-9,o-9,6);cc(d+8,i-19,o-11,9,5);ae(d+7,i-20,o-9,12)B({d+4,i-2,d+4,i});B({d+o,i-2,d+o,i})gc(d+z(t/2)-10,p+8,20,13)end
end,
[66]=function(z,ae,F,B,cu)
return function(d,t,p,i,n)
local o=t>52 and t-22 or t-4
if t>52 then cu(d+t-11,i-1,true);ae(d+t-17,i-10,12,9);B({d+t-18,i-10,d+t-18,i-22,d+t-15,i-22,d+t-15,i-10})end
local s=F(3,z((i-p-10)/13))for e=0,s-1 do
local c=i-2-e*13
local f,aO,k={},false,d+4
while k<d+o-2 do
local r=7+(k*7+e*5+n)%4
if(k+e)%11~=0 then for ad=0,1 do local g,x=c,c-r;if aO then g,x=x,g end;aO=not aO;f[#f+1]=k+ad;f[#f+1]=g;f[#f+1]=k+ad;f[#f+1]=x end end
k=k+3
end
B(f);B({d+2,c+1,d+o,c+1})end
B({d+2,i,d+2,i-s*13,d+o,i-s*13,d+o,i,d+o-1,i,d+o-1,i-s*13})end
end,
[67]=function(ae,J,B,aa)
return function(d,t,p,i,n)
local o=J(t-4,48)aa(d+8,i-22,10,5);B({d+13,i-22,d+13,i-27,d+9,i-27,d+17,i-27});ae(d+o-16,i-23,11,6)aa(d+2,i-17,o,3);aa(d+5,i-14,3,14);aa(d+o-4,i-14,3,14);B({d+8,i-5,d+o-4,i-5})local c=p+10
B({d+6,c,d+20,c+4,d+20,c+9,d+18,c+7,d+16,c+8,d+14,c+6,d+12,c+7,d+10,c+5,d+8,c+5,d+6,c})
aa(d+25,c,8,4);B({d+28,c+4,d+28,c+14,d+29,c+14,d+29,c+4});B({d+38,c,d+38,c+8,d+36,c+13,d+40,c+13,d+39,c+8,d+39,c})end
end,
[68]=function(aF,z,ae,J,B,aa)
return function(d,t,p,i,n)local o=J(t-16,36)for e=0,5 do local k=d+3+e*o/5;B({k,i-4,k,i-20})end
B({d+2,i-20,d+3+o,i-20,d+3+o,i,d+3+o,i-4,d+2,i-4,d+2,i,d+2,i-20});aa(d+5,i-9,o-4,4)
ae(d+t-9,i-7,7,7);ae(d+t-8,i-14,6,6);aF(d+t-14,i-3,3)local l=d+z(o/2)B({l,p,l,p+8,l-12,p+10,l-12,p+15,l-14,p+18,l-10,p+18,l-12,p+15,l-12,p+10,l,p+8,l,p+17,l-2,p+20,l+2,p+20,l,p+17,l,p+8,l+12,p+10,l+12,p+15,l+10,p+18,l+14,p+18,l+12,p+15})
end
end,
[69]=function(aF,z,ae,J,B,cu,aa)
return function(d,t,p,i,n)B({d+9,i-25,d+9,p});B({d+11,i-25,d+11,p})for e=0,2 do aF(d+6+e*4,i-24-e%2*2,2)end
aa(d+5,i-11,9,6);ae(d+2,i-21,16,21)for e=0,2 do local k=d+22+e*7;B({k,i-32,k+3,i-36,k,i-40,k+3,i-44,k,i-48})end
local o=J(t-24,44)local k=d+t-o
cu(k+o-12,i-23,true)aa(k+z(o/2),i-23,o-z(o/2),3);aa(k,i-11,o,3)B({k+o-2,i-20,k+o-2,i});B({k+z(o/2)+1,i-20,k+z(o/2)+1,i-11});B({k+2,i-8,k+2,i})
if t>52 then ae(k+5,i-18,9,7);B({k+5,i-15,k+14,i-15});B({k+9,i-18,k+6,i-25,k+9,i-18,k+9,i-27,k+9,i-18,k+13,i-25})end
end
end,
[70]=function(aF,z,ae,aK,J,B,bH,aa)
return function(d,t,p,i,n)local o=J(t-4,66)local g=d+2
aF(g+z(o*0.22),i-5,5);aF(g+z(o*0.78),i-5,5)B({g+o*0.34,i-17,g+o*0.4,i-25,g+o*0.68,i-25,g+o*0.76,i-17});B({g+o*0.54,i-25,g+o*0.54,i-8})
aa(g+o-3,i-14,3,3);B({g+o*0.46,i-13,g+o*0.5,i-13})B({g,i-7,g,i-15,g+4,i-17,g+o*0.3,i-18,g+o*0.38,i-27,g+o*0.7,i-27,g+o*0.8,i-18,g+o,i-16,g+o,i-7,g,i-7})aK({g,i-7,g,i-16,g+o*0.3,i-18,g+o*0.38,i-27,g+o*0.7,i-27,g+o*0.8,i-18,g+o,i-16,g+o,i-7})
bH(d+8,p+11,6);bH(d+8,p+11,3)local c=p+16
for e=0,2 do ae(d+t-9-e*8,c-8,6,8)end
B({d+t-28,c,d+t-2,c,d+t-2,c+1,d+t-28,c+1})end
end,
[71]=function(a,z,ae,aK,J,B,bH,cc,aa)
return function(d,t,c,r,cS,bQ)local aV=34
local g,o=d-9,d+t+9
local by=J(z(t/2)-4,34)if bQ>=3 and a.Home.lit then local f={};for k=0,3 do local at,bd,q=d+t-18+k*8,c-aV-14-k*5,2+k;for e=0,5 do f[#f+1]=at-q*math.cos(e*1.05);f[#f+1]=bd-q*math.sin(e*1.05)end end;B(f)end
ae(d+t-27,c-aV-10,12,4);cc(d+t-21,c-aV-6,5,22,2);ae(d+t-25,c-aV-6,8,24)bH(d+z(t/2),c-15,6);B({d+z(t/2)-6,c-15,d+z(t/2)+6,c-15,d+z(t/2),c-15,d+z(t/2),c-21,d+z(t/2),c-9});aK({d+z(t/2)-7,c-22,d+z(t/2)+7,c-22,d+z(t/2)+7,c-8,d+z(t/2)-7,c-8})
for e=0,4 do
local aX=c-3-e*7
local bm,eE=g+by*(c-aX)/aV,o-by*(c-aX)/aV
local f,k={bm,aX},bm+(e%2)*5
while k<eE-4 do f[#f+1]=k;f[#f+1]=aX;f[#f+1]=k;f[#f+1]=aX-4;f[#f+1]=k;f[#f+1]=aX;k=k+9 end
f[#f+1]=eE;f[#f+1]=aX
B(f)end
aa(g-2,c-2,o-g+5,3)B({g,c,g+by,c-aV,o-by,c-aV,o,c});B({g+by,c-aV-1,o-by,c-aV-1})
aK({g,c,g+by,c-aV,o-by,c-aV,o,c})end
end,
[72]=function(P,e0,az,af,a,z,fW,dw,aK,J,B,gi,cc,aa,ar)
return function(r,h,ei,bv)local q,b0,U,ah,aE,dV=dw(r)local ao=r.up or{}local dA=a.modernTown(h)and a.year>=1950
af.begin(0,84,479,424,1,0,0,P)af.at(0,0)local cS=z((r.rentRate or 7)*13+(r.tp or 0)*7)
if ei then ei(q,U,ah,aE)end
for m=#q,1,-1 do
local am=P-(m-1)*ah
local X=am-ah
for l,e in ipairs(q[m])do
local d=aE+(l-1)*U
local n=cS+m*5+l*3
if ao.power then if e~='nursery'and e~='shop'and e~='books'then fW(d+z(U/2)+(e=='living'and 24 or e=='office'and 22 or 0),X+4,3)end end
if r.cond<5 then local k=d+8+n*7%(U-24);B({k,X+4,k+5,X+12,k+1,X+18,k+7,X+27,k+4,X+34});B({k+5,X+12,k+11,X+15})end
e0[e](d+5,U-9,X+4,am-5,n,dA)if ao.stove and e~='kitchen'and e~='plant'and a.modernTown(h)and U>70 then cc(d+U-17,am-14,11,8,2);B({d+U-17,am-14,d+U-6,am-14,d+U-6,am-6,d+U-17,am-6,d+U-17,am-14})end
local f={}for k=0,z((U-8)/7)do local g=d+4+k*7;for M,R in ipairs({g,am-4,g+3,am-1,g+3,am-4})do f[#f+1]=R end end
B(f)if bv then bv(d,X,U,ah,m,l)end
aa(d-(l==1 and 2 or 1),X,l==1 and 5 or 3,ah)if l==#q[m]then aa(d+U-2,X,5,ah)end
aa(d-2,am-1,U+5,3)
if m==#q or l>#q[m+1]then aa(d-2,X-1,U+5,4)end
aK({d,X,d+U,X,d+U,am,d,am})end
local bn=q[m+1]and#q[m+1]or 0
if m<#q and#q[m]>bn then
local g,o=aE+bn*U+4,aE+#q[m]*U
local f={}for k=0,z((o-g)/8)do local R=g+k*8;for M,t in ipairs({R,X-2,R,X-13,J(o,R+8),X-13,R,X-13,R,X-11,J(o,R+8),X-11,R,X-11,R,X-2})do f[#f+1]=t end end
B(f)end
end
local gq=P-#q*ah
if dV then
az.lit=true
gi(aE,#q[#q]*U,gq,0,cS,r.cond)if ao.garden then for e=0,11 do local d=70+e*31;B({d,P+14,d,P+9,d-4,P+6,d,P+9,d+4,P+6,d,P+9,d,P+5})end;B({60,P+15,420,P+15})end
if ao.garden then ar(60,0,46);ar(24,0,58)else ar(30,0,60);ar(54,0,40,true)end
ar(452,0,64,true);ar(430,0,44,true)if ao.power then B({400,P,400,P-150,402,P-150,402,P,402,P-142,390,P-142,413,P-142});B({413,P-142,440,P-132,479,P-136})end
B({30,128,36,120,46,121,52,114,64,116,70,122,80,122,84,128,30,128});B({396,108,401,104,406,108,411,104,416,108});B({424,118,428,115,432,118,436,115,440,118})else
local c=P-ah
for ej=0,4 do
local i=P-ej*ah
for e=0,9 do
local d=8+e*47
if i-ah>60 then
if(e*3+ej+cS)%4==0 then cc(d+12,i-ah+14,24,ah-34,3)end
B({d+24,i-20,d+24,i-ah+14,d+24,i-ah+26,d+12,i-ah+26,d+36,i-ah+26});B({d+12,i-ah+14,d+36,i-ah+14,d+36,i-20,d+12,i-20,d+12,i-ah+14});B({d+9,i-19,d+39,i-19})end
end
B({2,i,477,i});B({2,i-3,477,i-3})
end
B({2,P,2,84});B({477,P,477,84})end
B({0,P+1,479,P+1});B({0,P+2,479,P+2})af.hatch(0,P+4,479,P+4,470,P+18,-9,P+18,9)return af.tidy(16)end
end,
[73]=function(a,z,F,J)
return function(d,c,ag,dV)local bE=a.oy
c=c+bE;a.oy=0
local b0=0
for M,s in ipairs(ag)do b0=F(b0,s)end
local U,bN=J(20,z(80/b0)),J(18,z(46/#ag))if not dV then
a.box(d+8,c-62,68,62);for q=0,3 do for l=0,3 do if not(q==1 and l<#ag+b0-1)then a.box(d+15+l*15,c-56+q*15,8,9)else a.ink(d+15+l*15,c-56+q*15,8,9)end end end
a.oy=bE;return
end
local aE=d+42-z(b0*U/2)
for m,s in ipairs(ag)do
a.box(aE,c-m*bN,s*U,bN+1)for l=1,s do if m==1 and l==1 then a.ink(aE+z(U/2)-3,c-bN+5,6,bN-5)else a.ink(aE+(l-1)*U+z(U/2)-3,c-m*bN+5,6,F(4,bN-10))end end
local bn=ag[m+1]or 0
if s>bn then
local g,o,aX=aE+bn*U-3,aE+s*U+3,c-m*bN
local f,aO={},false
for e=0,bn==0 and 12 or 2 do local bm,q=g+e,o-e;if bm>q then break end;if aO then bm,q=q,bm end;aO=not aO;f[#f+1]=bm;f[#f+1]=aX-e;f[#f+1]=q;f[#f+1]=aX-e end
if a.g.polyline then a.g:polyline(f)end
end
end
a.line(d,c,d+84,c)a.oy=bE
end
end,
[74]=function(aL,ci,L,fg,a,ac)
return function(m)if m.r then return m.r end
local s,q=ac(m.level or 1,1,5),{{}}if m.fmt==9 then q={{'bread1','ware1','show'},{'wear1','shoes1','office'}}
elseif aL.retail(m)then
local bi=fg[m.prof or 1]if bi=='tech'and a.year<1925 or m.fmt==1 and bi=='furn'then bi='ware'end
q[1][1]=bi.. 1
for M,y in ipairs(ci)do if#q[1]<s and y[1]~=bi and y[7]==1 then q[1][#q[1]+1]=y[1].. 1 end end
else for e=1,s do q[1][e]=({'a','b','c','a','b'})[e].. 1 end end
m.r=q
if not aL.retail(m)then m.ext=m.ext or s-1 end
L.sync(m)return q
end
end,
[75]=function(aL,aY,L,a,v,aS,F,J,Y,a8)
return function(m)local q=L.rooms(m)local p=v.Cities()[m.cid]local aH=p and p.class or 1
if m.st and m.st.y==a.year and m.st.cl==aH then return m.st end
local y,d1=aL.FORMATS[m.fmt],L.gears(m)local n={y=a.year,cl=aH,slots=0,cap=0,dem=0,val=0,n=0,kinds=0,wear=0,total=0}
local bW,c8={},{}for M,S in ipairs(q)do for M,x in ipairs(S)do
local e,i=a8(x)n.total=n.total+1
if L.works(e)then
local k,b6=d1[i]or d1[1],aY[e]n.n=n.n+1
bW[e]=(bW[e]or 0)+1
if bW[e]==1 then n.kinds=n.kinds+1 end
local a1=y[5]*y[6]*k[2]n.slots=n.slots+F(1,aS(y[5]*k[1]))
n.cap=n.cap+a1
local bI=a1*k[4]*F(0.35,1-0.09*(n.n-1))*(bW[e]>1 and(b6 and 0.6 or 0.9)or 1)if b6 then bI=bI*b6[6]*(aH<b6[7]and 0.5 or 1)end
n.dem=n.dem+bI
n.val=n.val+a1*(k[3]+(b6 and b6[5]or 0))n.wear=n.wear+k[5]else c8[e]=(c8[e]or 0)+1 end
end end
local function g(e,E)return J(c8[e]or 0,E)end
n.val=Y(n.val/F(1,n.cap))+(aL.retail(m)and 0 or(n.kinds-1))+g('lab',2)n.dem=n.dem*(1+0.08*g('show',2)+0.05*g('dock',1))n.work=1+0.06*g('canteen',1)n.calm=1-0.33*g('canteen',1)n.wear=n.wear/F(1,n.n)*(g('fix',1)>0 and 0.5 or 1)
n.raw=1-0.05*g('store',2)n.del=g('dock',1)>0 and 0.5 or 1
n.power=g('power',1)>0
n.order=2*g('office',2)n.teams=aL.retail(m)and aS(n.n/3)or n.n
n.keep=F(0,n.total-1)*F(1,Y(y[11]*0.25))m.st=n
return n
end
end,
[76]=function(ap,aY,b,L,a,cy,a8)
return function(m,g,l,e)local S=L.rooms(m)[g]if not S or not S[l]or not(L.works(e)or ap[e])then return false end
local c0=a8(S[l])if c0==e then return false end
if aY[e]and aY[e][8]and a.year<aY[e][8]then a.err=b(false,'Nobody sells that yet. Wait until ')..aY[e][8]..b(false,'.');return false end
if L.works(c0)and not L.works(e)and L.stats(m).n<=1 then a.err=b(false,'This is the last place where the business earns.');return false end
return cy(m,L.roomCost(m,e),function()S[l]=L.works(e)and e.. 1 or e end)
end
end,
[77]=function(b,L,a,J,cy,a8)
return function(m,g,l,i)local S=L.rooms(m)[g]local e,c0=a8(S and S[l]or'empty')local k=L.gears(m)[i]if not L.works(e)or not k or c0==i then return false end
if a.year<k[7]then a.err=b(false,'No such equipment yet. Wait until ')..k[7]..b(false,'.');return false end
return cy(m,L.gearCost(m,i),function()S[l]=e..i;m.cond=J(10,m.cond+1)a.log(b(false,'Business'),m.name..': '..a.lower(L.gearName(m,i))..', '..a.lower(L.name(m,e))..'.')end)end
end,
[78]=function(H,aL,b,L,K,a,c4,aS,bG)
return function(A,W)local m=c4.firm(A.fid)if not m or not m.b and not L.canAdd(m,A.fl)then return false end
local a2=W.crew and A.mat or W.first
if bG(m)<a2 then return false,b(false,'You need ')..a.dollars(a2)..'.'end
if W.crew and W.crew>(m.workers or 0)-c4.away(m)then return false,b(false,'There are no free workers.')end
return H.tx(function()aL.payFrom(m,a2)
local j={k='shop',f=m.id,fl=A.fl,mw=A.mw}if W.crew then j.cw={f=m.id,n=W.crew};j.w=c4.crewWeeks(A.mw,W.crew)else local cv=W.price-W.first;j.w=W.weeks;j.ct={n=K(W.name),p=W.pace or W.n,r=cv,q=aS(cv/W.weeks),d=W.late,s=W.scam,e=W.early,t=W.weeks}end
m.b=j
a.log(b(false,'Building'),m.name..b(false,': the extension has begun, weeks: ')..j.w..'.')return true
end)end
end,
[79]=function(aL,ci,e1,L,fe,gf,a8)
return function(m)local q=L.rooms(m)if L.total(m)>=L.limit(m)then return false end
local bl={}for M,S in ipairs(q)do for M,x in ipairs(S)do bl[a8(x)]=true end end
local e=not bl.a and'a'or not bl.b and'b'or not bl.c and'c'or'a'
if aL.retail(m)then e='bread';for M,y in ipairs(ci)do if not bl[y[1]]and y[7]==1 then e=y[1];break end end end
for g=1,e1 do if g==#q+1 or q[g]and#q[g]<(g==1 and fe or#q[g-1])then gf(m,g,e.. 1);return true end end
end
end,
[80]=function(z,ae,aK,F,J,B,bH,Y,aa)
return function(m,d,t,c,gd)if gd then
local s=F(1,Y(t/45))
local n=t/s
local r=d+t-20
aa(r,c-60,11,60);aa(r-2,c-62,15,3)if m.cond>0 and not m.conserved then for e=0,2 do bH(r+10+e*9,c-66-e*5,4+e)end end
aK({r-2,c-62,r+13,c-62,r+13,c,r-2,c})for e=0,s-1 do
local g=d+e*n
B({g,c,g,c-22,g+n,c,g,c});for k=1,3 do B({g+3,c-3-k*4,g+n*(1-(3+k*4)/22)-3,c-3-k*4})end
B({g+1,c-22,g+1,c});aK({g,c,g,c-22,g+n,c})end
aa(d-4,c-2,t+8,4)else
local o=J(t+6,150)local g=d+z((t-o)/2)ae(g,c-30,o,20);ae(g+2,c-28,o-4,16);B({g+10,c-10,g+10,c-4});B({g+o-10,c-10,g+o-10,c-4})aa(d-5,c-4,t+10,5);B({d-2,c-7,d+t+2,c-7})
end
end
end,
[81]=function(P,aL,aY,af,e5,d2,bL,fb,O,aF,z,ae,dw,aK,B,bV,dL,aa,a8,ce)
return function(m)local q,b0,U,ah,aE=dw(m)local dM=aL.retail(m)af.begin(0,84,479,424,1,0,0,P)af.at(0,0)for g=#q,1,-1 do
local am=P-(g-1)*ah
local X=am-ah
for l,x in ipairs(q[g])do
local d,e,s=aE+(l-1)*U,a8(x)local n=m.id*3+g*5+l*3
local w,t,p,i=d+5,U-9,X+4,am-5
if m.cond<5 then local k=d+8+n*7%(U-24);B({k,X+4,k+5,X+12,k+1,X+18,k+7,X+27})end
if d2[e]then
local el=e5[m.prof or 1][d2[e]]if s==1 then bL[1][m.prof or 1](w,t,p,i)elseif s==4 then bL[4](w,t,p,i,m.prof,el)else bL[s](w,t,p,i,m.prof)end
if ah>60 then dL(w+t-(s==4 and 30 or 44),s==4 and 14 or 44,p+18,el,s==4 and 0 or 3,0)end
elseif aY[e]then
O[s](w,t,p,i,aY[e][3])if s<3 then if ah>58 then dL(w,t,p+14,aY[e][3],9,n);end;dL(w,t,p+(ah>58 and 29 or 14),aY[e][3],9,n+2)end
else fb[e](w,t,p,i,n)end
if not dM then B({d+4,am-4,d+U-4,am-4})else local f={};for k=0,z((U-8)/8)do local R=d+4+k*8;for M,dW in ipairs({R,am-4,R,am-1,R,am-4})do f[#f+1]=dW end end;B(f)end
aa(d-(l==1 and 2 or 1),X,l==1 and 5 or 3,ah)if l==#q[g]then aa(d+U-2,X,5,ah)end
aa(d-2,am-1,U+5,3)if g==#q or l>#q[g+1]then aa(d-2,X-1,U+5,4)end
aK({d,X,d+U,X,d+U,am,d,am})end
local bn=q[g+1]and#q[g+1]or 0
if g<#q and#q[g]>bn then local f,o=aE+bn*U+4,aE+#q[g]*U;B({f,X-9,o,X-9,o,X-2});B({f,X-5,o,X-5})end
end
ce(m,aE,#q[#q]*U,P-#q*ah,not dM)if m.b then
local s=m.b.fl
local d=aE+#(q[s]or{})*U+6
local c=P-(s-1)*ah
if d+46<478 then B({d,c,d,c-56});B({d+40,c,d+40,c-56});for e=1,3 do B({d-3,c-e*17,d+43,c-e*17})end;B({d,c,d+40,c-17,d,c-34,d+40,c-51});aa(d+8,c-22,16,4)end
end
B({14,P,14,P-62,24,P-66,24,P-62})af.tree(466,0,52)if aE>70 then if dM then af.tree(44,0,46,true)else local i=P;aF(28,i-4,4);aF(58,i-4,4);ae(38,i-26,28,18);bV(39,i-25,26,16,6);B({20,i-5,20,i-14,25,i-22,37,i-22,37,i-5,20,i-5})end end
B({0,P+1,479,P+1});B({0,P+2,479,P+2})af.hatch(0,P+4,479,P+4,470,P+18,-9,P+18,9)return af.tidy(16)end
end,
[82]=function(ap,aL,ci,e3,b,L,fc,K,a,v,z,bG,Y,gk,a8)
return function()local m=gk()if not m then a.screen='business';return end
local S=L.rooms(m)[L.f]local x=S and S[L.c]if not x then a.screen='plant';return end
local Z,i=a8(x)local bv=a.go('plant')if L.mode=='gear'and L.works(Z)then
a.header(b(false,'Equipment'),L.name(m,Z))local c=78
for s,k in ipairs(L.gears(m))do
local fY=a.year<k[7]a.card(8,c,464,116)a.bold(18,c+8,L.gearName(m,s),440,20)local aC=Y((k[2]-1)*100)local p={}if aC~=0 then p[#p+1]=b(false,'output ')..(aC>0 and'+'or'')..aC..'%'end
if k[1]<1 then p[#p+1]=b(false,'half the people')end
if k[3]>0 then p[#p+1]=b(false,'price +$')..k[3]end
if k[4]>1 then p[#p+1]=b(false,'buyers +')..Y((k[4]-1)*100)..'%'end
if k[5]>1 and#p<3 then p[#p+1]=b(false,'faster wear')end
a.wrap(#p>0 and a.upper(table.concat(p,', '))..'.'or b(false,'Cheap and simple. Nothing to break.'),c+34,440,18,2)if s==i then a.text(18,c+84,b(false,'Installed now'),440,18)elseif fY then a.text(18,c+84,b(false,'Available from ')..k[7]..b(false,''),440,18)
else a.btn(264,c+70,200,42,b(false,'Buy · ')..a.dollars(L.gearCost(m,s)),function()if L.setGear(m,L.f,L.c,s)then a.screen='plant'end end)end
c=c+124
end
a.wrap(b(false,'Old equipment goes for scrap. The firm pays first, then your wallet.'),c+4,444,21,2)
a.bottom(bv);return
end
a.header(b(false,'What will it be?'),b(false,'cash and wallet: ')..a.dollars(bG(m)))local N={}if aL.retail(m)then for M,y in ipairs(ci)do N[#N+1]={y[1],y[8]and a.year<y[8]and b(false,'from ')..y[8]..b(false,'')or(v.Cities()[m.cid].class or 1)<y[7]and b(false,'town too small')or y[5]>0 and b(false,'dearer by $')..y[5]or b(false,'bought daily')}end
else for M,e in ipairs({'a','b','c'})do N[#N+1]={e,b(false,'workshop')}end end
for M,e in ipairs(aL.retail(m)and fc or e3)do N[#N+1]={e,K(ap[e][3])}end
for ad,y in ipairs(N)do
local d,c=8+(ad-1)%2*234,76+z((ad-1)/2)*67
a.card(d,c,230,61,function()if y[1]==Z or L.setRoom(m,L.f,L.c,y[1])then a.screen='plant'end end)
a.bold(d+10,c+7,L.name(m,y[1]),212,18)a.text(d+10,c+34,(y[1]==Z and b(false,'now')or a.dollars(L.roomCost(m,y[1])))..' · '..y[2],212,16)end
a.bottom(bv)end
end,
[83]=function(z,F,J,B)
return function(f,gm,ct,bk)
local dx,dr=1e9,-1e9
for e=2,#f,2 do dx=J(dx,f[e]);dr=F(dr,f[e])end
local av,aO,eb={},false,0
local function aC()if#av>=4 then B(av)end;av={}end
for c=z(dx)+1,z(dr),gm do
local bs,s={},#f
for e=1,s,2 do
local g,o,l,y=f[e],f[e+1],f[e+2]or f[1],f[e+3]or f[2]
if(o<=c)~=(y<=c)then bs[#bs+1]=g+(l-g)*(c-o)/(y-o)end
end
table.sort(bs)if#bs~=eb then aC()end
eb=#bs
for e=1,#bs-1,2 do
local g,o=bs[e],bs[e+1]if ct then g=g+(o-g)*(1-ct)*(1+(c*7%5-2)*0.12);if bk then o=o-(o-g)*bk end end
if o-g>=1 then
if aO then g,o=o,g end;aO=not aO
if#bs>2 then B({g,c,o,c})else local E=#av;av[E+1],av[E+2],av[E+3],av[E+4]=g,c,o,c end
end
end
end
aC()end
end,
[84]=function(aF,eo,F,J,B,ag)
return function(d,i,r,j)j=j or{}local e=r/100
local function w(g)return d+g*e end
local function C(o)return i-o*e end
local y,bP=j.face or 1,j.coat or 1
local cH=j.arms or{15,46,-15,46}local function eB(dO,b9,I,Z)local et,eu=(dO+b9)/2+(b9>=dO and 3 or-3),(74+I)/2-5
aF(w(b9),C(I),F(1,3.4*e),2);eo(w(et),C(eu),3.8*e,w(b9),C(I),3*e,Z);eo(w(dO),C(73),4.8*e,w(et),C(eu),4*e,Z)end
if j.hold then j.hold(w,C,e)end
eB(9*y,cH[1]*y,cH[2],bP)local I=89
if j.hat=='cap'then ag({w(-8),C(I+3),w(-7),C(I+9),w(0),C(I+11),w(7),C(I+9),w(8),C(I+4),w(8+5*y),C(I+3),w(-8+5*J(0,y)),C(I+3)},1)elseif j.hat=='bowler'then ag({w(-12),C(I+3),w(12),C(I+3),w(12),C(I+5),w(7),C(I+5),w(6),C(I+11),w(-6),C(I+11),w(-7),C(I+5),w(-12),C(I+5)},1)
elseif j.hat=='top'then ag({w(-12),C(I+3),w(12),C(I+3),w(12),C(I+5),w(7),C(I+5),w(7),C(I+18),w(-7),C(I+18),w(-7),C(I+5),w(-12),C(I+5)},1)elseif j.hat=='helm'then ag({w(-9),C(I+2),w(9),C(I+2),w(8),C(I+8),w(1),C(I+12),w(0),C(I+16),w(-1),C(I+12),w(-8),C(I+8)},3)
elseif j.hat=='scarf'then ag({w(-8),C(I-8),w(-9),C(I+4),w(0),C(I+10),w(9),C(I+4),w(8),C(I-8),w(5),C(I-2),w(5),C(I+3),w(-5),C(I+3),w(-5),C(I-2)},4)elseif j.fem then ag({w(-9),C(I-6),w(-9),C(I+5),w(-3),C(I+10),w(4),C(I+10),w(9),C(I+5),w(9),C(I-6),w(6),C(I-2),w(5),C(I+4),w(-5),C(I+4),w(-6),C(I-2)},1)
else ag({w(-8),C(I),w(-7),C(I+7),w(0),C(I+10),w(7),C(I+7),w(8),C(I),w(5),C(I+4),w(-5),C(I+4)},1)end
if j.back then aF(w(0),C(I),7.4*e,1)else
if r>=60 then B({w(2*y-3),C(I),w(2*y-1),C(I)});B({w(2*y+2),C(I),w(2*y+4),C(I)});B({w(2*y),C(I-4),w(2*y+3),C(I-4)})end
aF(w(0),C(I),7.4*e,2,8*e)end
if bP~=2 and r>=56 and not j.back then ag({w(-3),C(80),w(3),C(80),w(1),C(66),w(0),C(64)},2)end
if j.belt then ag({w(-9),C(53),w(9),C(53),w(9),C(50),w(-9),C(50)},bP==1 and 2 or 1)end
if j.fem then ag({w(-9),C(78),w(9),C(78),w(8),C(60),w(15),C(16),w(-15),C(16),w(-8),C(60)},bP)
else ag({w(-10),C(78),w(10),C(78),w(11),C(60),w(11),C(44),w(-11),C(44),w(-11),C(60)},bP)end
local f_=j.legs or(bP==1 and 4 or 1)local bq=j.step and 7 or 0
for n=-1,1,2 do local aP=n*(5+bq)ag({w(aP-3),C(3),w(aP+3+4*F(0,y)),C(3),w(aP+3+4*F(0,y)),C(0),w(aP-3-4*F(0,-y)),C(0),w(aP-3-4*F(0,-y)),C(3)},1)
ag({w(n*5-4.4),C(j.fem and 17 or 45),w(n*5+4.4),C(j.fem and 17 or 45),w(aP+3.4),C(3),w(aP-3.4),C(3)},j.fem and 2 or f_)end
eB(-9*y,cH[3]*y,cH[4],bP)end
end,
[85]=function(af,bh,aK,B,ag)
return function(d,i,n,a0)local t,y,r,q=n,n*0.6,n*(a0 and 0.9 or 0.45),n*0.42
ag({d-t*0.24,i-r*0.2-1,d-t*0.24,i,d-t*0.08,i,d-t*0.08,i-r*(a0 and 0.35 or 0.7),d-t*0.24,i-r*(a0 and 0.35 or 0.7)},1)
for m=0,a0 and 2 or 0 do for e=0,1 do local g,o=d-t*0.5+t*(0.12+e*0.5),i-r*(a0 and 0.42+m*0.2 or 0.75);if not(m==0 and e==0 and not a0)then bh(g,o,t*0.16,n*0.13)end end end
bh(d+t*0.2,i-r-q-n*0.16,n*0.1,q*0.7)local g,o,l=d-t*0.56,d+t*0.5,i-r
ag({g,l,g+y*0.35,l-q,o+y*0.1,l-q,o,l},4)
af.hatch(o,l,o+y*0.5,l-3,o+y*0.5,i-3,o,i,3);B({o,i,o+y*0.5,i-4,o+y*0.5,l-4,o+y*0.1,l-q});aK({o,i,o+y*0.5,i-4,o+y*0.5,l-4,o+y*0.1,l-q,o,l})bh(d-t*0.5,l,t,r)end
end,
[86]=function(b,fa,a,d6,aF,bw,aK,B,ez,ag,bo)
return function(bY,gw)local d,c=240,190
fa.show('seal'..bY,60,92,420,290,function()if bY==0 then
for x=-1,1,2 do local g=d+x*40
for e=0,4 do B({g-24,c-46+e*20+x*3,g+24,c-46+e*20+x*3})end
local bR,ew=d+x*9,d+x*78
ag({ew,c-72+x*4,bR+x*4,c-72-x*4,bR-4,c-50,bR+5,c-30,bR-5,c-8,bR+6,c+14,bR-4,c+36,bR+3,c+66,ew,c+70+x*4},x>0 and 3 or 2)
end
return
end
for k=0,5 do B({d-19,c-8+k,d-6,c+8+k,d+22,c-22+k})end
aK({d-20,c-8,d-6,c+14,d+23,c-22,d+22,c-16});aK({d-20,c-9,d-5,c+6,d-6,c+14})aF(d,c-2,33,2);aF(d,c-2,37,1)if bY==3 then aF(d,c-2,43,2)end
if bY>=2 then for x=-1,1,2 do for e=0,8 do
local g=ez*(0.42-e*0.12);local at,bd=d+x*bw(g)*60,c-2+bo(g)*60
local aq,R=-bo(g)*x,-bw(g)*-1
local a3,a4=x*(bw(g)*0.55+bo(g)*0.85),bo(g)*0.55-bw(g)*0.85
ag({at,bd,at+a3*9-a4*5,bd+a4*9+a3*5,at+a3*21,bd+a4*21,at+a3*9+a4*5,bd+a4*9-a3*5},x*(aq+R)>0 and 1 or 3,1)
a3,a4=x*(-bw(g)*0.5+bo(g)*0.8),-bo(g)*0.5-bw(g)*0.8
ag({at,bd,at+a3*7-a4*4,bd+a4*7+a3*4,at+a3*15,bd+a4*15,at+a3*7+a4*4,bd+a4*7-a3*4},1,1)end end end
for x=-1,1,2 do ag({d+x*4,c+36,d+x*26,c+30,d+x*40,c+84,d+x*27,c+78,d+x*20,c+90},x>0 and 4 or 2)end
if bY==3 then for e=0,35 do local g=e*ez/18;local q,n=e%2==0 and 92 or 100,e%2==0 and 112 or 106;if bo(g)<0.75 then B({d+bw(g)*q,c+bo(g)*q*0.9,d+bw(g)*n,c+bo(g)*n*0.9})end end end
end)a.bold(10,296-a.oy,gw or b(d6[bY+1][1],d6[bY+1][2]),460,30,true)
end
end,
[87]=function(v,aB,fH,J)
return function(bk,Z)local be=v.Cities()[bk]local N={}for h,p in ipairs(v.Cities())do
if h~=bk and not p.ghost and p.country==be.country then
local Q=Z=='work'and(p.now or 0)>0 or Z=='study'and p.services and p.services[2]and p.services[2].open>0
or Z=='fair'and p.class>=2 or Z=='audit'or Z=='aid'if Q then N[#N+1]={h,fH(bk,h)-p.class*(Z=='fair'and 14 or 3)+aB(16)}end
end
end
if#N==0 then return nil end
table.sort(N,function(g,o)return g[2]<o[2]end)return N[aB(J(3,#N))][1]
end
end,
[88]=function(cD,ba,b,K,bM,aZ,a,v,z,fU,V)
return function(h,Z,cL,fE,dl)local bk=v.S(a.hero)local r=fU(bk,h)aZ.cur={c=h,h=bk,k=Z,s=V(),e=V()+cL+z(r/20),p=0,n=5+z(cL/2),d=-1,u={},f=dl,m=fE}local ad=cD.current
if ad and not dl then ad.leaveUntil=aZ.cur.e+4 end
aZ.quiet=true
local Q=bM.ride(r,'ride',v.Cities()[h].cells[1])aZ.quiet=nil
if not Q then aZ.cur=nil;return false end
aZ.cur.e=V()+cL
if ad and not dl then ad.leaveUntil=aZ.cur.e+4 end
a.Items.syncHousing()a.log(b(false,'Business trip'),v.title(v.Cities()[h])..', '..K(ba[Z][1])..b(false,', days: ')..cL..'.')
return true
end
end,
[89]=function(eX,H,al,cD,aA,b,d3,aU,K,aZ,a,fj,aB,F,V)
return function(u)local l,g,f=aZ.cur,eX[u],a.person
if not l or not aZ.away()or l.u[u]then return false end
if V()>l.e then a.err=b(false,'Time is up, go home.');return false end
if f.energy<g[3]+4 then a.err=b(false,'Not enough energy. Sleep on it.');return false end
if g[6]=='gift'and f.cash<4 then a.err=b(false,'You need $4.');return false end
if not fj.spend(g[2]*60)then return false end
return H.tx(function()l.u[u]=1
f.energy=F(0,f.energy-g[3])local Q=g[5]==0 or aB(12)<=(f.stats[g[5]]or 5)+2
local aP,dP,bT=Q and g[6]or g[8],Q and g[7]or g[9],Q and g[4]or 0
local n=K(dP)local fC=cD.current and cD.current.craftId or 11
if aP=='pal'then
local s=al.mayor({originId=l.c*31+u*7+V()})aA.addContact(s,K(d3[aB(#d3)]),l.c,14)n=n..b(false,' A new acquaintance: ')..s..'.'elseif aP=='bribe'then
local s=8+aB(10);f.cash=f.cash+s;f.mood=F(0,(f.mood or 60)-8);n=n..' +$'..s..'.'if aB(100)<=25 and a.EduLaw then a.EduLaw.openCase(l.c,b(false,'A bribe at an inspection'),90,14,3);n=n..b(false,' You were seen.')end
elseif aP=='gift'then f.cash=f.cash-4;l.g=1
elseif aP then
local x={}for e,R in pairs(aP)do if e=='p'then bT=R elseif e=='craft'then x.craft={fC,R}else x[e]=R end end
n=n..' '..aU.fx(f,x,{})end
if bT~=0 then l.p=F(0,l.p+bT);if bT>0 then l.d=V()end end
aZ.msg=n..(bT~=0 and b(false,' Task: ')..(bT>0 and'+'or'')..bT..'.'or'')
return true
end)end
end}