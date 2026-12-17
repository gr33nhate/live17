return{[1]=function(K,av,b,J,a,t,z,G)
return function(m,cG)local f=a.person;if not m or m.status~='active'then return false end
return K.tx(function()if cG=='forgive'then
m.principal=0;m.interestAcc=0;m.status='closed'av.addContact(m.party,b(false,'debtor'),m.cid,12)elseif cG=='negotiate'then
m.dueDay=(a.elapsed or 0)+7
local ct=G(m.partyCash or 0,z((m.principal+m.interestAcc)*0.35))
if ct>0 then J.applyContractPayment(m,ct)end
elseif cG=='court'then
if f.cash<10 then a.err=b(false,'The court fee is $10.')end
if f.cash>=10 then
f.cash=f.cash-10
local co=G(m.partyCash or 0,m.principal+m.interestAcc)if co>0 then J.applyContractPayment(m,co)end
end
elseif cG=='intimidate'then
local co=G(m.partyCash or 0,m.principal+m.interestAcc)if co>0 then J.applyContractPayment(m,co)end
av.addContact(m.party,b(false,'debtor'),m.cid,-35)local p=t.Cities()[m.cid]local fm=(a.EduLaw and a.EduLaw.arrestChance(p,15))or 35
if a.rollHero(100)<=fm and a.EduLaw then
a.EduLaw.openCase(m.cid,b(false,'Extortion'),45,14,3)end
end
return true
end)end
end,
[2]=function(K,b,J,a,t,z)
return function(gk,gh)local h=J.orgCid>0 and J.orgCid or t.S(a.hero)or 1
local p=t.Cities()[h]local dg=gh or#J.orgCitiesInCountry(p and p.country or 1)return K.tx(function()
if J.rank==1 and J.endorsements>=2 then
J.rank=2;J.orgTreasury=120;return true
elseif J.rank==2 then
J.rank=3;J.orgTreasury=J.orgTreasury+250;return true
elseif J.rank==3 then
if dg<2 then return false,b(false,'Single-city org: max rank is City Boss')end
local gj=gk or dg
if gj*2>dg then
J.rank=4;J.orgTreasury=J.orgTreasury+600;J.lastVoteWeek=z((a.elapsed or 0)/7)return true
end
return false,b(false,'Need majority of active city organizations')
end
return false
end)end
end,
[3]=function(K,aG,b,J,a,t,ae,z,E,aC)
return function(bf,di)local F=J.mission;local f=a.person
if not F or F.stage=='done'or not f then return false end
if bf=='ask_kill'then
return K.tx(function()F.stage='confirm_kill';return true end)
elseif bf=='cancel_kill'then
return K.tx(function()F.stage='conflict';return true end)end
return K.tx(function()local p=t.Cities()[F.cid]local q=di or a.rollHero(100)local dU=di and 0 or aG.craftLevel(f,24)if bf=='abort'then
F.stage='done';F.outcome='aborted'if J.rank>0 then J.endorsements=E(0,J.endorsements-1)end
elseif bf=='negotiate'then
if q<=60 then
f.cash=f.cash+z(F.reward*0.5)F.stage='done';F.outcome='negotiated'else
F.outcome='talks_failed'return true,F.outcome
end
elseif bf=='nonlethal'then
if q<=15-z(dU/8)then
f.health=0;f.alive=false;f.deathCause='violence'F.stage='done';F.outcome='hero_died'if a.EduLaw then a.EduLaw.checkDeathBio()end
return true,F.outcome
else
f.cash=f.cash+F.reward
f.health=E(5,f.health-12)
J.endorsements=(J.endorsements or 0)+1
F.stage='done';F.outcome='completed_nonlethal'end
elseif bf=='confirm_kill'and F.stage=='confirm_kill'then
if q<=18-z(dU/8)then
f.health=0;f.alive=false;f.deathCause='violence'F.stage='done';F.outcome='hero_died'
if a.EduLaw then a.EduLaw.checkDeathBio()end
return true,F.outcome
else
J.removeDeadNpc(F.targetNpc)f.cash=f.cash+F.reward
f.stress=ae((f.stress or 0)+25,0,100)J.endorsements=(J.endorsements or 0)+1
F.stage='done';F.outcome='target_killed'
end
else
return false
end
if F.stage=='done'and bf~='abort'and f.alive then
local fn=(a.EduLaw and a.EduLaw.arrestChance(p,bf=='confirm_kill'and 32 or 16))or 30
local fl=di or aC(F.id*37,(a.elapsed or 0)+707,100)if fl<=E(6,fn-z(dU/5))and a.EduLaw then
a.EduLaw.openCase(F.cid,bf=='confirm_kill'and b(false,'Violent felony')or b(false,'Assault & raid'),120,bf=='confirm_kill'and 60 or 21,3)F.outcome=F.outcome..'+arrested'end
end
return true,F.outcome
end)end
end,
[4]=function(K,av,b,J,a,t,E,G)
return function()local f=a.person;local h=t.S(a.hero);local p=t.city(a.hero)if h and p and p.ghost then h=nil end
a.header(b(false,'Club and underworld'))a.tabs({b(false,'Betting'),b(false,'Loans'),b(false,'Syndicate')})
if a.filter==1 then
local b4=a.EduLaw and a.EduLaw.countryLaw(t.C(a.hero))local da=(a.elapsed or 0)<J.selfBanUntil
a.text(16,210,b(false,'Recent weeks: ')..a.dollars(J.betNet4w)..(da and(b(false,' · ban ')..(J.selfBanUntil-a.elapsed)..b(false,' d'))or''),448,18)
local c=240
if J.lastBetMsg then c=a.wrap(J.lastBetMsg,c,444,24,2)+8 end
if h then
if not da then
for M,bv in ipairs({5,20})do
a.btn(bv==5 and 8 or 244,c,228,60,b(false,'Bet $')..bv,function()if not a.Week.spend(30)then return end
local Q,o=J.placeBet(h,bv,24)
if not Q then a.err=o else J.settleBet(o)end
end)end
a.text(16,c+66,b(false,'A win pays 2.4 to 1, the odds are about 36 in 100.'),448,16)c=c+94
end
a.btn(8,c,464,58,b(false,'Evening at the counter · $7, 3 h, 9 energy'),function()
if J.lastEveningDay==a.elapsed then a.err=b(false,'You already worked there today.');return end
if f.energy<15 then a.err=b(false,'You need at least 15 energy.');return end
if a.Week.spend(180)then
J.lastEveningDay=a.elapsed
f.cash=f.cash+7;f.energy=f.energy-9
J.lastBetMsg=b(false,'Evening at the counter: +$7.')end
end)c=c+66
local fr=J.bookie
if not fr then
a.btn(8,c,464,58,b(false,'Open your own office · $220'),function()
if not b4 or b4.betRule~=0 then a.Ward.choose(6);return end
a.confirm(b(false,'Open a bookmaker office?'),b4 and b4.betRule==0 and b(false,'Betting is legal in this country.')or b(false,'This is illegal here: a raid is possible every week.'),function()
local Q,F=J.openBookie(h,b4 and b4.betRule==0,60)if Q then a.open('business',1)else a.err=F end
end,b(false,'Open'))end)else
a.btn(8,c,464,58,b(false,'Manage your office'),function()a.open('business',1)end)end
if not da then
a.btn(8,c+66,464,54,b(false,'Ban myself from betting for 28 days'),function()K.tx(function()J.selfBanUntil=(a.elapsed or 0)+28 end)end)end
end
elseif a.filter==2 then
local N={}for M,m in ipairs(J.contracts)do if m.status=='active'then N[#N+1]=m end end
local c=208
if#N==0 then c=a.wrap(b(false,'No active contracts. Private loans ask for no papers, and nobody forgives them.'),c+4,444,24)+8 end
for M,m in ipairs(N)do
a.card(8,c,464,102)a.bold(16,c+6,m.party..' · '..(m.role=='lender'and b(false,'owes you $')or b(false,'you owe $'))..(m.principal+m.interestAcc),444,19)a.text(16,c+30,b(false,'per week +$')..m.wkFee..(m.role=='borrower'and(b(false,' · due in ')..E(0,m.dueDay-(a.elapsed or 0))..b(false,' d'))or''),444,16)
if m.role=='lender'then
a.btn(14,c+52,110,44,b(false,'Talk'),function()J.resolveOverdue(m,'negotiate')end)a.btn(128,c+52,110,44,b(false,'Court $10'),function()J.resolveOverdue(m,'court')end)a.btn(242,c+52,110,44,b(false,'Forgive'),function()J.resolveOverdue(m,'forgive')end)
a.btn(356,c+52,110,44,b(false,'Threaten'),function()J.resolveOverdue(m,'intimidate')end)else
local cN=m.principal+m.interestAcc
a.btn(14,c+52,224,44,b(false,'Pay $')..G(20,cN),function()local Q,F=J.applyContractPayment(m,G(20,cN));a.err=not Q and F or nil end)
a.btn(242,c+52,224,44,b(false,'Pay off: $')..cN,function()local Q,F=J.applyContractPayment(m,cN);a.err=not Q and F or nil end)end
c=c+110
end
if h and#N<3 then
a.btn(8,c,464,58,b(false,'Lend the baker $60 for $3 a week'),function()
local Q,F=J.createPrivateLoan('lender',b(false,'Baker'),h,60,3,23);a.err=not Q and F or nil
end)a.btn(8,c+66,464,58,b(false,'Borrow $50 for $4 a week'),function()a.confirm(b(false,'Take a private loan?'),b(false,'You get $50. The debt grows $4 a week and a quarter is collected weekly. After three misses they come in person.'),function()
local Q,F=J.createPrivateLoan('borrower',b(false,'Private lender'),h,50,4,200);a.err=not Q and F or nil
end,b(false,'Take it'))end)end
else
a.bold(16,210,J.rankTitle(),448,21)if J.rank>0 then a.text(16,238,b(false,'Missions done: ')..J.endorsements..b(false,' · treasury ')..a.dollars(J.orgTreasury),448,17)end
local F=J.mission
if F and F.stage~='done'then
local c=a.wrap(b(false,'Mission: ')..F.targetNpc..b(false,'. Pay $')..F.reward..b(false,'. You may die here yourself or end up in court.'),270,444,24)
if F.stage=='confirm_kill'then
c=a.wrap(b(false,'This cannot be undone: the person is gone for good.'),c+8,444,24)a.btn(8,c+16,464,64,b(false,'Step back'),function()J.resolveMission('cancel_kill')end)
a.btn(8,c+90,464,64,b(false,'Confirm the killing'),function()J.resolveMission('confirm_kill')end)else
local k={{b(false,'Refuse'),'abort'},{b(false,'Negotiate'),'negotiate'},{b(false,'Do it without blood'),'nonlethal'},{b(false,'Kill...'),'ask_kill'}}
for v,l in ipairs(k)do
a.btn(8,c+16+(v-1)*68,464,60,l[1],function()J.resolveMission(l[2])local dy=J.mission
if dy and l[2]~='ask_kill'and f.alive then
a.err=({aborted=b(false,'You refused.'),negotiated=b(false,'Settled: half the pay is yours.'),talks_failed=b(false,'Talks failed. Decide again.'),completed_nonlethal=b(false,'Done. You were paid.')})[(dy.outcome or''):gsub('%+arrested','')]or a.err
if(dy.outcome or''):find('arrested',1,true)then a.err=b(false,'You were detained: a trial is set.')end
end
end)end
end
elseif h then
local az=7-((a.elapsed or 0)-J.lastMissionDay)a.btn(8,276,464,62,az>0 and(b(false,'No missions, come back in ')..az..b(false,' d'))or b(false,'Take a dangerous mission · 4 h, 20 energy'),function()
if az>0 then return end
if f.energy<25 then a.err=b(false,'You need at least 25 energy.');return end
if a.Week.spend(240)then f.energy=f.energy-20;J.startMission(h)end
end)if J.rank==0 then
a.btn(8,346,464,62,b(false,'Join the city group'),function()
a.confirm(b(false,'Join the group?'),b(false,'You will get missions and later a share. Police and neighbours will notice: friends trust you less.'),function()
J.joinOrganization(h)for M,m in ipairs(av.contacts)do if m.cid==h then m.trust=E(0,(m.trust or 0)-8)end end
end,b(false,'Join'))end)else
local Q,b0=J.canPromote()a.btn(8,346,464,62,b(false,'Ask for the next rank'),function()
if not Q then a.err=b0;return end
local cM,fE=J.promoteRank();a.err=not cM and fE or nil
end)if not Q then a.text(16,416,b0,448,17)end
end
end
end
a.bottom(a.go(h and'place'or'deals'))end
end,
[5]=function(K,b,d6,L,a)
return function()a.header(b(false,'Fate'))a.text(16,66,b(false,'How does this life begin? Tap a line.'),448,18)local g,o=a.pager(662,#d6,7)for e=g,o do
local k=d6[e]local c=96+(e-g)*80
local ba=(a.originPick or 1)==e
a.card(8,c,464,74,function()a.originPick=e end)if ba then a.box(11,c+3,458,68);a.box(12,c+4,456,66)end
a.bold(20,c+10,(ba and'● 'or'')..L(k.t),440,21)a.text(20,c+42,L(k.d),440,17)end
a.btn(8,722,148,66,b(false,'Back'),a.back)
a.btn(164,722,308,66,b(false,'Start this life'),function()K.mods.ui_shell.startLife()end)end
end,
[6]=function(b,aj,L,a,t,b9)
return function()local n,m=aj.s,aj.chapter()if not n or not n.pend or not m then aj.pending=false;a.screen=t.S(a.hero)and'place'or'map';return end
a.header(L(aj.def().t),b(false,'chapter ')..n.ch..b(false,' of ')..#aj.def())local c=92
if n.ch==1 and a.Past then
local M,b0=a.Past.ruinText(n.home or n.cid)if b0 then c=a.wrap(b0,c,444,28)+14 end
end
c=a.wrap(b9(m.x),c,444,30)+24
for e,k in ipairs(m.o)do
a.btn(8,c,464,68,L(k[1]),function()if aj.choose(e)then a.screen=t.S(a.hero)and'place'or'map'end
end)c=c+78
end
if not(n.ch==1 and#m.o==1)and m.done then
a.btn(8,c+10,464,54,b(false,'Put the story aside'),function()n.off=true;aj.pending=false;a.screen=t.S(a.hero)and'place'or'map'end)
elseif n.ch==1 then
a.btn(8,c+10,464,54,b(false,'Live without a story'),function()n.off=true;aj.pending=false;n.pend=false;a.screen=t.S(a.hero)and'place'or'map'end)end
end
end,
[7]=function(b,aj,L,a,t,ad,ae,b9,z,G)
return function()local f=a.person
local n,m=aj.s,aj.chapter()
a.header(b(false,'Story and goal'),aj.originTitle())local c=76
if n and m then
a.bold(16,c,L(aj.def().t),448,22)c=a.wrap(b9(m.x),c+32,444,23,7)+6
if not n.pend then
a.line(14,c,466,c)c=a.wrap(b(false,'Now: ')..aj.aimText(),c+8,444,26)+8
end
if n.off then
a.btn(8,c,464,56,b(false,'Return to the story'),function()n.off=false;if n.pend then aj.pending=true;a.screen='story'end end)c=c+64
elseif not n.ended then
local c9=n.cid and not ad(n.cid)and m.aim and L(m.aim):find('{c}',1,true)
if c9 then
a.btn(8,c,228,56,b(false,'Show on the map'),function()a.sel=t.cityHex(n.cid);a.center=a.sel;a.layerKey=nil;a.screen='map'end)end
a.btn(c9 and 244 or 8,c,c9 and 228 or 464,56,b(false,'Put it aside'),function()n.off=true end)
c=c+64
end
end
for M,eM in ipairs(aj.traitLines(f))do
if c<520 then
a.bold(16,c+4,eM[1],448,19)c=a.wrap(eM[2],c+30,444,22)+6
end
end
if aj.goal>0 then
local g,o=aj.goalProgress()a.bold(16,c+8,b(false,'Life goal: ')..aj.goalTitle()..(aj.goalDone and b(false,' · reached')or''),448,20)
a.box(16,c+40,330,18)a.ink(18,c+42,z(326*ae(g/o,0,1)),14)a.text(354,c+38,a.num(z(g))..' / '..a.num(o),110,18)c=c+68
end
a.btn(8,G(620,c+6),464,56,b(false,'Life goals: ')..(a.Goal and a.Goal.chosen()or 0)..b(false,' of 3'),a.go('aims'))
a.bottom(a.go('deals'))end
end,
[8]=function(eZ,b,aj,L,a,z)
return function()a.header(b(false,'Life goal'),b(false,'It is remembered at the end'))for v,i in ipairs(eZ)do
local c=70+(v-1)*61
local g,o=aj.goalProgress(v)a.card(8,c,464,57,function()aj.goal,aj.goalDone=v,false;a.dirty=true;a.screen='fate'end)
if aj.goal==v then a.box(11,c+3,458,51)end
a.bold(20,c+7,L(i[1]),320,20)a.text(20,c+32,L(i[2]),320,17)a.text(346,c+18,a.num(z(g))..' / '..a.num(o),118,18,true)end
a.bottom(a.go('fate'))end
end,
[9]=function(ak,a,t,dF,W)
return function(s)local h=t.S(a.hero)or 1
local g={}local d2=a.Events
local bR=0
if d2 then
for M,b8 in ipairs(d2.list)do
if bR<2 then g[#g+1]={1,'E',b8.k,b8.cid or 0,b8.co or 0,b8.left};bR=bR+1 end
end
local cS=ak.plan
if cS and cS.day>(a.elapsed or 0)and bR<2 then g[#g+1]={1,'F',cS.k,cS.cid};bR=bR+1 end
end
dF(1,s,3-bR,g)local I=a.Politics
local az=3
if I then
if I.mayorCid>0 then g[#g+1]={3,'H',1,I.mayorCid,W(I.approval[I.mayorCid]or 55)};az=az-1
elseif I.getFame(h)>=40 then g[#g+1]={3,'H',2,h,I.getFame(h)};az=az-1
else g[#g+1]={3,'M',h,W(I.approval[h]or(t.Cities()[h].support)or 56)};az=az-1 end
end
dF(3,s,az,g)dF(4,s,2,g)return g
end
end,
[10]=function(al,av,b,a,t,G)
return function(g,h,ed)local eJ=b(false,'newspaper')local el=a.Jobs and a.Jobs.findRegionalLeads(h,nil)or{}for v=1,G(5,#el)do
local bE=el[v]g[#g+1]={2,'J',bE.cid,bE.sample.title,bE.sample.weeklyPay,bE.count,bE.distKm}
av.record(bE.cid,'jobs',bE.sample.title..' $'..bE.sample.weeklyPay..b(false,'/wk'),eJ,true,ed)end
local cb,H=t.xy(a.hero)local cm,db
for aF,p in ipairs(t.Cities())do
if not p.ghost and al.econState(p).id=='decline'then
local d,c=t.xy(p.cells[1]);local w=math.abs(d-cb)+math.abs(c-H)
if not db or w<db then cm,db=aF,w end
end
end
if cm then g[#g+1]={2,'D',cm}end
local dS=a.EduLaw and a.EduLaw.findNearestSchools and a.EduLaw.findNearestSchools(1)or{}if dS[1]then av.record(dS[1].cid,'edu',b(false,'University open ($')..dS[1].crs.fee..')',eJ,true,ed)end
end
end,
[11]=function(cC,K,e0,b,ak,a,t,fg,df,dh,dt,aC)
return function()local h,p,f=t.S(a.hero),t.city(a.hero),a.person
if not h or not p or p.ghost then return false,b(false,'There is no stand here.')end
local s=dh()if dt(s)then ak.view=s;return true end
if f.cash<1 then return false,b(false,'You need $1.')end
return K.tx(function()f.cash=f.cash-1
local aO={n=s,a=df(s),ad=(aC(7,3,#cC)+s)%#cC+1,c=h}fg(aO.a,h,a.elapsed or 0)ak.issues[#ak.issues+1]=aO
table.sort(ak.issues,function(d,c)return d.n<c.n end)while#ak.issues>e0 do table.remove(ak.issues,1)end
ak.view=s
return true
end)end
end,
[12]=function(al,b,e5,L,a,t,ae,W)
return function(y)local b6=t.Cities()local function bH(aF)return b6[aF]and t.title(b6[aF])or'?'end
local function dv(aF)return t.title(t.Countries()[aF])end
local _=y[2]if _=='T'then
local aO=e5[y[1]][y[3]]if not aO then return'?',''end
local cV=b6[y[4]]local ar=cV and cV.country or 1
local dD=b6[y[5]]and b6[y[5]].country or ar
if dD==ar and#t.Countries()>1 then dD=ar%#t.Countries()+1 end
local f5={a=bH(y[4]),b=bH(y[5]),m=cV and al.mayor(cV)or'?',n=tostring(y[6]),l=dv(ar),k=dv(dD)}
local function b9(T)return(L(T):gsub('{(%a)}',f5))end
return b9(aO[1]),b9(aO[2])elseif _=='E'or _=='F'then
local e=a.Events.KINDS[y[3]]if not e then return'?',''end
local eR=(y[4]or 0)>0 and bH(y[4])or(y[5]or 0)>0 and dv(y[5])or'?'if _=='E'then return L(e.t)..' · '..eR,L(e.e)..b(false,' Weeks to go: ')..y[6]..'.',(y[4]or 0)>0 and y[4]or nil end
return b(false,'Expected: ')..L(e.t)..' · '..eR,b(false,'Our man on the spot is sure it starts within weeks. ')..L(e.e),y[4]elseif _=='J'then
return bH(y[3])..' · $'..y[5]..b(false,'/wk'),y[4]..b(false,'. Openings: ')..y[6]..b(false,', about ')..y[7]..b(false,' km away.'),y[3]
elseif _=='D'then
return bH(y[3])..b(false,' is losing jobs'),b(false,'Workshops are idle and pay is down by a quarter. Do not go there for work.')elseif _=='M'then
local p=b6[y[3]]local n=y[4]return b(false,'Mayor: ')..(p and al.mayor(p)or'?'),bH(y[3])..b(false,': about ')..ae(W(n/10),1,9)..b(false,' in 10 are satisfied. ')..(n>=60 and b(false,'Hard to unseat.')or n>=45 and b(false,'An election could go either way.')or b(false,'People are waiting for a challenger.'))
elseif _=='H'then
local f=a.person
if y[3]==1 then
return b(false,'What they say of the mayor'),f.name..', '..bH(y[4])..b(false,': support ')..y[5]..b(false,' of 100. ')..(y[5]>=55 and b(false,'The editors offer careful praise.')or b(false,'The editors print angry letters.'))
end
return b(false,'The person everyone talks about'),f.name..b(false,' is on everyone\'s lips. ')..bH(y[4])..b(false,': will this be the next candidate for mayor?')
end
return'?',''end
end,
[13]=function(cC,K,b,ak,L,a,t,fj,eb,df,dh,ap,dt,cR,ex)
return function()local h=t.S(a.hero)local s=dh()local aO=dt(ak.view or s)
local bB=a.go(h and'place'or'map')if not aO then
ak.view=nil
a.header(ex(),b(false,'Comes out once a month'))a.tabCount=nil
a.bold(16,166,cR(s),448,26)local c=210
if h then
c=a.wrap(b(false,'On the front page: ')..'«'..eb(df(s)[1])..'».',c,444,26)+10
c=a.wrap(b(false,'Inside: world news, jobs nearby, politics and oddities. The small ad on the last page sometimes pays.'),c,444,26)+16
a.btn(8,c,464,66,b(false,'Buy this issue for $1'),function()local Q,F=ak.buy();a.err=not Q and F or nil;a.filter=1
end)c=c+80
else c=a.wrap(b(false,'No papers are sold out here.'),c,444,26)+10 end
if#ak.issues>0 then
a.btn(8,c,464,58,b(false,'Reread the last issue'),function()ak.view=ak.issues[#ak.issues].n;a.filter=1 end)end
a.bottom(bB)return
end
a.header(ex(),cR(aO.n))a.tabs({b(false,'World'),b(false,'Jobs'),b(false,'Politics'),b(false,'Oddities')})
local c=214
for M,y in ipairs(aO.a)do
if y[1]==a.filter then
local gi,fq,a_=eb(y)a.bold(16,c,gi,448,20)c=a.wrap(fq,c+28,a_ and a_~=h and 310 or 444,23,4)if a_ and a_~=h and t.Cities()[a_]then
a.btn(340,c-48,132,46,b(false,'Route'),function()a.sel=t.Cities()[a_].cells[1];a.screen='trip'end)
end
c=c+8;a.line(14,c,466,c);c=c+10
end
end
if a.filter==4 then
local aS=cC[aO.ad]a.bold(16,c,b(false,'Small ad'),448,18)c=a.wrap(L(aS[1]),c+26,444,23)+6
if aO.done then a.text(16,c,b(false,'You have already answered.'),448,18)elseif aO.n~=s or not h then a.text(16,c,b(false,'This ad is out of date.'),448,18)
else
a.btn(8,c,464,58,L(aS[2]),function()local f=a.person
if f.energy<aS[4]+5 then a.err=b(false,'Not enough energy.');return end
if(aS[5].cash or 0)<0 and f.cash<-aS[5].cash then a.err=b(false,'Not enough money.');return end
K.tx(function()
if not a.Week.spend(aS[3])then return false end
f.energy=f.energy-aS[4];aO.done=true
local eq=not aS[7]or ap(100)<=60
local aU=eq and aS[5]or{cash=(aS[5].cash or 0)<0 and aS[5].cash or nil}local n=(aS[6]and L(eq and aS[6]or aS[7])or b(false,'Done.'))..fj(f,aU,h)
a.log(b(false,'Small ad'),L(aS[1])..' '..n)a.err=n
end)end)end
elseif a.filter==2 and c<230 then a.wrap(b(false,'Nobody is hiring now.'),c,444,26)end
local ad
for v,d in ipairs(ak.issues)do if d==aO then ad=v end end
if ad>1 then a.btn(8,704,228,46,'‹ '..cR(ak.issues[ad-1].n),function()ak.view=ak.issues[ad-1].n end)end
if ad<#ak.issues then a.btn(244,704,228,46,cR(ak.issues[ad+1].n)..' ›',function()ak.view=ak.issues[ad+1].n end)elseif aO.n<s and h then a.btn(244,704,228,46,b(false,'New issue ›'),function()ak.view=s end)end
a.bottom(bB)
end
end,
[14]=function(aG,cD,a,t,fs,fF)
return function(h,cI)local f,p=a.person,t.Cities()[h or 0]local bv=a.Street and a.Street.get()or{cop={},heat={},rep=0}local fJ=a.Street and a.Street.heat(h)or 0
local j=fF(h)return fs(cI,{{((p and p.d and p.d.safe or 5)-5)*4,{false,'order in the town'}},
{fJ/4,{false,'you are wanted'}},{bv.cop[h or 0]and-18 or 0,{false,'the station is bought'}},{j<0 and-j/6 or-j/10,j<0 and{false,'a bad name'}or{false,'a good name'}},{-aG.craftLevel(f,24)/8,{false,'drill'}},{-(bv.jobs or 0)/4>-8 and-(bv.jobs or 0)/4 or-8,{false,'experience'}},
{cD.has('trace')and-10 or 0,{false,'no traces'}},{(aG.trait(f,'scar')and 5 or 0)+(aG.trait(f,'lame')and 4 or 0),{false,'easy to describe'}},{k=4,w=-3},{k=6,w=-2},{k=3,w=-2},},2,90)end
end,
[15]=function(b,cD,a,fB,fD,z,G)
return function()local f=a.person;local br,d,dC,a9=cD.level()a.header(b(false,'Development'),cD.nick()..b(false,' · level ')..br..b(false,' · experience ')..d..b(false,' of ')..dC)
a.box(16,72,448,14);a.ink(18,74,z(444*G(d,dC)/dC),10)a.wrap(b(false,'Work, deals, games and fights give experience. A level opens one skill. Free points: ')..a9..'.',94,444,21,2)
a.tabs({b(false,'Training'),a9>0 and b(false,'Skills: ')..'+'..a9 or b(false,'Skills')})if a.filter==1 then fD(208)else fB(208)end
a.bottom(a.back)end
end,
[16]=function(K,am,aG,b,aR,a,ae,ap,X,f8)
return function(aW)local f=a.person
if not am.canCourt(aW)then return false end
if f.cash<4 then a.err=b(false,'An evening for two costs $4.');return false end
if not a.Week.spend(120)then return false end
return K.tx(function()f.cash=f.cash-4
local Q=ap(100)<=20+aW.trust/2+(f.stats[5]or 5)*4-(aG.trait(f,'scar')and 8 or 0)if not Q then
aR.ext.tr(f,-4,{n=aW.name})a.Social.lastLine=f8({false,'{n} smiles: "I like your company. Let us keep it that way." The friendship is intact, and so is the evening.'},{n=aW.name})
f.mood=ae((f.mood or 60)-6,0,100)return true
end
am.p={n=aW.name,f=aW.fem,cid=aW.cid,by=a.year-aW.age,role=aW.role,craft=aW.craftId,love=35,st=1,seen=X()}a.log(b(false,'Family'),aW.name..b(false,': first date.'))aR.push('love_first',{n=aW.name:match('^%S+')or aW.name,f=aW.fem,c=aW.cid})
a.screen='scene'return true
end)end
end,
[17]=function(am,av,b,aR,a,t,ae)
return function()return{{{false,'A feast for the whole street · $40'},function(f,g)if f.cash<40 then a.err=b(false,'You need $40.');return false end
am.p.st=3
for M,m in ipairs(av.contacts)do if m.cid==t.S(a.hero)then m.trust=ae((m.trust or 14)+6,0,100)end end
return aR.fx(f,{cash=-40,mood=25,stress=-20,fame=10,love=18},g)end,{false,'The accordionist fell asleep in his plate, two aunts made peace and in the morning there was a stranger\'s trombone.'}},
{{false,'Just the two of you · $5'},function(f,g)if f.cash<5 then a.err=b(false,'You need $5.');return false end
am.p.st=3
return aR.fx(f,{cash=-5,mood=18,stress=-12,love=14},g)end,{false,'The clerk asked twice whether you had changed your minds. Then he shook both your hands.'}},
{{false,'Wait a little longer'},{love=-8},{false,'"All right," says {n}. "I have always been able to wait."'}},}end
end,
[18]=function(K,am,an,b,a,t,ae,z,cO,fQ,E,X)
return function(f,l)local bi=t.S(a.hero)==l.cid
local bY={}local function be(p,bU)bY[#bY+1]={p,bU}end
be(b(false,'Evening together · 2 h, $3'),function()
if not bi then a.err=l.n..b(false,' lives in ')..t.title(t.Cities()[l.cid])..'.';return end
if l.day==X()then a.err=b(false,'You have already spent this evening together.');return end
if f.cash<3 then a.err=b(false,'You need $3.');return end
if not a.Week.spend(120)then return end
K.tx(function()f.cash=f.cash-3;l.day,l.seen=X(),X();l.love=ae(l.love+5,0,100);f.mood=ae((f.mood or 60)+8,0,100);f.stress=E(0,(f.stress or 0)-10)end)a.err=b(false,'A good evening. Closeness +5.')
end)be(bi and b(false,'A present · $8, once a week')or b(false,'A letter and a present · $8'),function()if(l.gift or-9)>X()-7 then a.err=b(false,'There was a present this week already.');return end
if f.cash<8 then a.err=b(false,'You need $8.');return end
K.tx(function()f.cash=f.cash-8;l.gift,l.seen=X(),X();l.love=ae(l.love+8,0,100)end)a.err=b(false,'Closeness +8.')end)if l.st==1 then
be(b(false,'Live together'),function()
if not bi or not cO()then a.err=b(false,'You need a home in the same town.');return end
if f.housing=='rent'and an.lease and an.lease.kind=='dorm'then a.err=b(false,'A dormitory does not take couples.');return end
if l.love<60 then a.err=b(false,'Too early: closeness 60 is needed.');return end
K.tx(function()l.st=2;l.love=ae(l.love+6,0,100);a.log(b(false,'Family'),l.n..b(false,': we live together now.'))end)end)
else
if not bi and cO()then
be(b(false,'Ask to move here'),function()if l.love<50 then a.err=b(false,'Closeness 50 is needed.');return end
if f.cash<15 then a.err=b(false,'Moving costs $15.');return end
K.tx(function()f.cash=f.cash-15;l.cid=t.S(a.hero);l.love=l.love-5;l.seen=X();a.log(b(false,'Family'),b(false,'The family moved to ')..t.title(t.Cities()[l.cid])..'.')end)end)end
if(l.f and true or false)~=(f.sex==2)then
be(am.due and b(false,'Expecting a child')or am.want and b(false,'Want a child: yes')or b(false,'Want a child: no'),function()if am.due then a.err=b(false,'Weeks left: ')..E(1,z((am.due-X())/7));return end
K.tx(function()am.want=not am.want end)end)end
end
be(b(false,'Part'),function()a.confirm(b(false,'Part?'),b(false,'This cannot be undone. The children stay with you.'),function()K.tx(function()fQ(b(false,'you parted.'))end);a.screen='family'end,b(false,'Part'))
end)return bY
end
end,
[19]=function(K,am,b,fb,aR,L,a,t,c6,ae,ap,z,fH,cO,E,G,X,f0)
return function()local f=a.person
a.header(b(false,'Family'),am.gen>1 and b(false,'generation ')..am.gen or nil)local c,l=72,am.p
if l then
a.card(8,c,88,94);a.Face.who(11,c+5,0.8,{name=l.n,fem=l.f or false,age=c6(l),cid=l.cid},l.love>=70 and 1 or l.love<30 and 2 or nil)
a.bold(106,c+4,l.n..', '..c6(l),360,22)a.text(106,c+34,L(fb[l.st]),360,17)a.text(106,c+60,b(false,'Closeness ')..l.love,130,17);a.box(240,c+64,226,12);a.ink(242,c+66,z(222*ae(l.love,0,100)/100),8)c=c+102
for M,q in ipairs(f0(f,l))do a.btn(8,c,464,48,q[1],q[2]);c=c+54 end
else
c=a.wrap(b(false,'You have no partner yet. At trust 45 "Ask out" appears when you talk to a person.'),c,444,24)+8
end
a.line(14,c+2,466,c+2);c=c+10
local s=#am.kids
local f1=E(1,z((570-c)/56))local g,o=a.pager(650,s,G(f1,5))for v=g,o do
local e=am.kids[v]a.card(8,c,464,50,function()am.sel=v;a.screen='kid'end)a.Face.draw(12,c+2,0.41,a.Face.kid(e),am.kidAge(e))a.bold(62,c+13,e.n..', '..am.kidAge(e),146,20)
a.text(210,c+15,e.away and b(false,'lives apart')or b(false,'at home'),130,16)a.box(346,c+18,90,12);a.ink(348,c+20,z(86*e.bond/100),8)a.bold(446,c+8,'›',22,28)c=c+56
end
local cP={}for M,e in ipairs(am.kin)do cP[#cP+1]=e.n..' ('..c6(e)..')'end
if s==0 then c=a.wrap(#cP>0 and b(false,'Parents: ')..table.concat(cP,', ')..'.'or b(false,'Your parents are gone.'),c,444,22)+4 end
local p=t.city(a.hero)if p and(p.class or 1)>=2 and s<5 and(cO()and(f.housing=='own'or(l and l.st>=2)))then
a.btn(8,G(c,592),464,50,b(false,'Adopt a child'),function()if am.adoptDay and X()-am.adoptDay<30 then a.err=b(false,'The orphanage sees you once a month.');return end
local j=ap(2)==1
K.tx(function()am.adoptDay=X();aR.push('adopt',{n=fH(j,ap(8)),f=j,m=3+ap(6)})end)
if aR.q[1]then a.screen='scene'end
end)end
a.bottom(a.go('deals'))end
end,
[20]=function(e3,e4)
return function(r)local q,ai=r.r,r.up
for M,e in ipairs({'bath','garage'})do
if ai[e]then
ai[e]=nil
local s,ad=0,nil
for M,j in ipairs(q)do s=s+#j end
for m,T in ipairs(q[1])do if T=='empty'then ad=m end end
if not ad and s<e3 and#q[1]<e4 then ad=#q[1]+1 end
if not ad then for M,dG in ipairs({'living','kitchen','nursery','bed','books','gym','office','rent','dorm'})do for m,T in ipairs(q[1])do if T==dG then ad=ad or m end end end end
if ad then q[1][ad]=e end
end
end
end
end,
[21]=function(a,eG)
return function(r,af)if r.r then if r.up and(r.up.bath or r.up.garage)then eG(r)end;return r.r end
local bO=a.Market
af=af or r.tp and bO and bO.HOMES[r.tp]and bO.HOMES[r.tp][8][1]or{2,1}local a6,q={},{}for j,s in ipairs(af)do q[j]={};for m=1,s do q[j][m]='empty';a6[#a6+1]={j,m}end end
local ai=r.up or{}local function bp(_)for M,eI in ipairs({'empty','living','kitchen','bed'})do
if eI=='bed'and _=='rent'then return end
for M,f in ipairs(a6)do if q[f[1]][f[2]]==eI then q[f[1]][f[2]]=_;return end end
end
end
if#a6>1 then q[#q][#q[#q]]='bed';bp('kitchen');if#a6>2 then bp('living')end else q[1][1]='bed'end
for M,e in ipairs({'work','books','nursery','lodger'})do if ai[e]then bp(e=='lodger'and'rent'or e);ai[e]=nil end end
if ai.beds then for M,f in ipairs(a6)do q[f[1]][f[2]]='dorm'end;ai.beds=nil end
if r.mode=='beds'then r.mode='rooms'end
r.r=q
if r.up and(r.up.bath or r.up.garage)then eG(r)end
return q
end
end,
[22]=function(aE,an,ck,E,W)
return function(r,p)if not p or p.ghost then return 0 end
local ai,N=r.up or{},{}
for M,j in ipairs(aE.rooms(r))do for M,e in ipairs(j)do
if ck[e]then
local T=ck[e]if e=='shop'then T=T*(0.6+0.2*(p.class or 1))elseif e=='plant'then T=T*(ai.power and 1.2 or 0.8)else T=T*(ai.furn and 1.2 or 1)end
N[#N+1]=T
end
end end
table.sort(N,function(g,o)return g>o end)
local a4=0
for e,T in ipairs(N)do a4=a4+T*(e>6 and 0.7 or 1)end
if a4==0 then return 0 end
return E(1,W((an.weeklyRoomRent(p)or 6)*a4*(0.5+0.06*r.cond)*(1+(ai.pipes and 0.12 or 0)+(ai.power and 0.08 or 0)+(ai.stove and 0.05 or 0))))end
end,
[23]=function(K,aE,b,ck,e9,a,ae,dH)
return function(r,j,m,_)local S,w=aE.rooms(r)[j],e9[_]if not S or not S[m]or not w or S[m]==_ then return false end
if w[7]and not a.Market.hasYard(r)then a.err=b(false,'Not in a flat: it takes a house of your own.');return false end
if w[6]and a.year<w[6]then a.err=b(false,'Not invented yet. Wait until ')..w[6]..b(false,'.');return false end
if w[5]and j>1 then a.err=b(false,'Only on the ground floor.');return false end
if ck[_]and not ck[S[m]]and not r.tenant and r==aE.here()and aE.ownRooms(r)<=1 then a.err=b(false,'This is the last room you live in yourself.');return false end
if not dH(r,w[3])then return false end
return K.tx(function()
local f=a.person
f.cash=f.cash-w[3];S[m]=_
f.mood=ae((f.mood or 60)+3,0,100)return true
end)end
end,
[24]=function(K,aE,b,a,dH)
return function(r,h,j)local aH=aE.addCost(h,j)
if not aE.canAdd(r,j)or not dH(r,aH)then return false end
return K.tx(function()a.person.cash=a.person.cash-aH
local q=aE.rooms(r)q[j]=q[j]or{}q[j][#q[j]+1]='empty'r.f=(r.f or 1)+0.18
r.upkeep=(r.upkeep or 4)+1
a.log(b(false,'Home'),(j>1 and b(false,'A new room upstairs, rooms now: ')or b(false,'The extension is ready, rooms now: '))..aE.total(r)..'.')
if a.Town then a.Town.touch()end
return true
end)end
end,
[25]=function(K,aE,b,fe,a,ae,dn)
return function(v)local at,f=fe[v],a.person
local r,h=aE.target()
if not r or dn(r,at[1])then return false end
if at[5]and a.year<at[5]then a.err=b(false,'Not invented yet. Wait until ')..at[5]..b(false,'.');return false end
if r.cond<4 then a.err=b(false,'Repair first: the house is below 4.');return false end
if f.cash<at[3]then a.err=b(false,'You are short of ')..a.dollars(at[3]-f.cash);return false end
return K.tx(function()f.cash=f.cash-at[3]r.up=r.up or{};r.up[at[1]]=1
f.mood=ae((f.mood or 60)+8,0,100)a.log(b(false,'Home'),aE.upName(at,h)..b(false,': done.'))
return true
end)end
end,
[26]=function(K,aG,aE,b,a,ap,z,dn,gf)
return function()local f=a.person
local r=aE.here()if not dn(r,'work')then return false end
if aE.workDay==a.elapsed then a.err=b(false,'Enough at the bench for today.');return false end
if f.energy<20 then a.err=b(false,'Not enough energy.');return false end
if not a.Week.spend(180)then return false end
return K.tx(function()local m,fT=gf(f)local a1=2+z(fT/12)+ap(2)aE.workDay=a.elapsed
f.energy=f.energy-15;f.cash=f.cash+a1
aG.gainCraft(f,m,1)a.err=aG.craftName(m)..': +$'..a1..b(false,', craft +1')
return true
end)end
end,
[27]=function(an,D,a,t,ev,bX,aC,ga,cg)
return function(h)local ar,ea=bX(h),{}local p=t.Cities()[h]if not p or p.ghost then return end
for M,j in ipairs(a.Biz and a.Biz.firms or{})do
if j.cid==h and not j.at and(j.acqK or 0)>0 then
j.at=true
local v,cr=ga(h,j)if v and v~=cr then if cr then ar[cr]=nil end;ar[v]={k='firm',f=j.id};cg()end
end
end
local aB=D.plan(h)local cn=false
local function cW(N,k)for M,bL in ipairs({'free','field','wood','ruin','house'})do
for M,v in ipairs(N)do
if aB[v]and aB[v].t==bL and not ar[v]then ar[v]=k;cn=true;aB[v]={t='own',o=k};return v end
end
end
end
local a6
local function c7()if not a6 then a6={};local n=aC(h,815,aB.n);for V=0,aB.n-1 do a6[V+1]=(n+V*5-1)%aB.n+1 end end
return a6
end
for M,j in ipairs(a.Biz and a.Biz.firms or{})do
if j.cid==h then
ea[j.id]=true
local ad,cx=nil,0
for v,k in pairs(ar)do if k.f==j.id then if k.k=='firm'then ad=v elseif k.k=='shop'and not k.w then cx=cx+1 end end end
local l=not ad and a.Block.want;if l and l[1]==h and ar[l[2]]and ar[l[2]].k=='lot'and not ar[l[2]].b then ad=l[2];ar[ad]={k='firm',f=j.id,c=ar[ad].c};a.Block.want=nil;cn=true end
if not ad then ad=cW(c7(),{k='firm',f=j.id})end
if ad and not a.Biz.retail(j)and not j.illegal then
while cx<(j.ext or j.level or 1)-(j.ext and 0 or 1)do
local N=ev(ad)for v,k in pairs(ar)do if k.f==j.id and k.k=='shop'then for M,V in ipairs(ev(v))do N[#N+1]=V end end end
if not(cW(N,{k='shop',f=j.id})or cW(c7(),{k='shop',f=j.id}))then break end
cx=cx+1
end
end
end
end
local ca,bL=0,#an.props(h)for v,k in pairs(ar)do
if k.f and not ea[k.f]then ar[v]=nil;cn=true
elseif k.k=='home'and not k.w then
if ca<bL then ca=ca+1 else ar[v]=nil;cn=true end
end
end
while ca<bL and cW(c7(),{k='home'})do ca=ca+1 end
if cn then cg()end
end
end,
[28]=function(K,al,b,D,a,bG,X,cg)
return function(h,e,at)local bz=a.Politics
local i,cK=D.grade(h,e,at)if not bG(h)or cK or i>=9 then return false,b(false,'No repair needed.')end
local aN=D.fixCost(h,e,i)local M,bw=bz.ensureCityGov(h)if bw<aN then return false,b(false,'The treasury has ')..a.dollars(bw)..'.'end
return K.tx(function()bz.treasury[h]=bw-aN
D.fix[h]=D.fix[h]or{};D.fix[h][e..':'..at]=X()bz.changeApproval(h,2)al.refresh();cg()a.log(b(false,'Mayor'),al.placeName(e)..b(false,': repaired, -')..a.dollars(aN)..b(false,' of the treasury.'))
return true
end)end
end,
[29]=function(K,b,D,a,t,bX,cg)
return function(h,v)local f,k=a.person,D.plan(h)[v]local aH=D.landPrice(h,v)if not aH then return false,b(false,'This plot is not for sale.')end
if f.cash<aH then return false,b(false,'You are short of ')..a.dollars(aH-f.cash)..'.'end
return K.tx(function()f.cash=f.cash-aH
bX(h)[v]={k='lot',b=k.t~='free'and k.t or nil,c=aH}cg()a.log(b(false,'Land'),b(false,'Bought a plot in ')..t.title(t.Cities()[h])..', '..a.dollars(aH)..'.')return true
end)
end
end,
[30]=function(b,D,a,fG,bX)
return function(h,v,bx)local k=bX(h)[v]if not k or k.k~='lot'then return false end
if k.b then return false,b(false,'Clear the plot first.')end
local j=(bx=='shop'or bx=='store')and fG(h,v)if(bx=='shop'or bx=='store')and not j then return false,b(false,'Your plant is not next to this plot.')end
if bx=='shop'and a.Plant.total(j)+D.shopsPlanned(j)+(j.b and 1 or 0)>=a.Plant.limit(j)then return false,b(false,'The plant cannot take more rooms.')end
return true
end
end,
[31]=function(b,D,a,bX)
return function(h,v)
local k=bX(h)[v];local s=a.Block.value(h,v)a.confirm(k.k=='lot'and b(false,'Sell the plot?')or b(false,'Sell the building?'),b(false,'You will get ')..a.dollars(s)..(k.g and b(false,'. Put in ')..a.dollars(k.c or 0)..b(false,', let ')..(k.oc or 70)..b(false,'%, condition ')..(k.q or 8)..'/10'or'')..'.',
function()a.screen='town';local Q=D.sellLot(h,v);if not Q then a.err=a.err or b(false,'Not now.')end end,b(false,'Sell'))end
end,
[32]=function(dZ,b,bd,L,a,t)
return function(h,aB,w)local bA,bZ=a.TownArt,{}local d9,fp={},nil
if h==t.S(a.hero)and a.Owner then d9,fp=a.Owner.notice(h)end
for s=1,bd do
local k=aB[(w-1)*bd+s]if k.t=='own'then
local l=k.o
local n=tonumber(l.s)or l.s
local b5=l.w and(l.k=='raze'and b(false,'razing ')or b(false,'works '))..l.w or l.k=='m'and L(dZ[n]or{false,'Homes'})or({lot=b(false,'plot'),firm=b(false,'firm'),shop=b(false,'shop'),store=b(false,'store'),rent=b(false,'rent'),block=b(false,'mine'),home=b(false,'home')})[l.k]
if b5 then bA.label(s,b5,l.k~='m'and l.k~='clear')end
else
local e=k.t=='obj'and k.k or k.t
if d9[(w-1)*bd+s]then bA.label(s,b(false,'for sale'),true)elseif bA.named(k,not bZ[e])then bZ[e]=true;bA.label(s,L(dZ[e]))end
end
end
end
end,
[33]=function(b,bd,L,D,a,t,ae,fA,z,fL,bG,dT)
return function()local h,p,bi=dT()if not h then a.screen='map';return end
D.settle(h)local s=D.districts(p)
D.d=ae(D.d or 1,1,s)local aB=D.plan(h)if not D.sel or z((D.sel-1)/bd)+1~=D.d or not aB[D.sel]then D.sel=(D.d-1)*bd+1;for v=(D.d-1)*bd+1,D.d*bd do if aB[v].t=='own'or aB[v].t=='hall'then D.sel=v;break end end end
a.header(t.title(p)..': '..b(false,'town plan'),(a.Past and a.Past.ruinText(h)and b(false,'After the disaster: ')..a.Past.ruinText(h)or b(false,'Tap a building or a plot'))..(bi and''or b(false,' · you are away, look only')))
local u=z(464/(s+1))for e=1,s do
a.btn(8+(e-1)*u,68,u-4,42,a.Ward.name(h,e),function()D.d=e;D.sel=nil;D.mode=nil end)if e==D.d then a.ink(12+(e-1)*u,103,u-12,4)end
end
a.btn(8+s*u,68,u,42,b(false,'A list'),function()a.Ward.show(h,D.d)end)
a.tabCount,a.tabActions=s,{}for e=1,s do a.tabActions[e]=function()D.d=e;D.sel=nil;D.mode=nil;a.filter=e end end
a.filter=D.d
local bA,bI=a.TownArt,a.oy
a.oy=0
bA.draw(h,D.d,aB)bA.pick((D.sel-1)%bd+1)fL(h,aB,D.d)a.hit(0,130,480,396,function(d,c)
local e=d and bA.touch(d,c)if e then D.sel=(D.d-1)*bd+e;D.mode=nil end
end,'plan')a.oy=bI
if D.mode=='city'and bG(h)then
local M,bw=a.Politics.ensureCityGov(h)a.bold(16,511,b(false,'What to build? Treasury ')..a.dollars(bw),448,19)
local N,g,o=D.menu(h,0,6,635)for e=g,o do
local F=N[e]local A=a.Works.plan(h,D.sel,'build',tostring(F[1]),'city')a.btn(8+(e-g)%2*234,532+z((e-g)/2)*34,230,32,L(F[2])..' '..a.Purse.short(a.Works.usual(h,A)),function()local Q,y=D.canCity(h,D.sel)
if Q then a.Works.tender(A)else a.err=y or b(false,'Not here.')end
end)end
a.bottom(a.go('place'));return
end
local dB,dP,cl=fA(h,D.sel,bi)a.bold(16,511,dB,448,21)a.wrap(dP,536,448,21,#cl>2 and 2 or 3)for e,g in ipairs(cl)do
local eN=#cl>2
local fN=#cl%2==1 and e==#cl
a.btn(8+(e-1)%2*234,(eN and 584 or 614)+z((e-1)/2)*50,fN and 464 or 230,eN and 46 or 60,g[1],g[2])end
a.bottom(a.go(D.back or'place'))end
end,
[34]=function(al,b,D,a,t,bG,G,W,dT)
return function()local h,p,bi=dT()if not h then a.screen='map';return end
local w,bz=p.d,a.Politics
a.header(b(false,'Figures: ')..t.title(p),bG(h)and b(false,'your town')or b(false,'mayor ')..al.mayor(p))a.tabs({b(false,'People'),b(false,'Buildings'),b(false,'Money')})local c=212
local function S(g,o)a.text(16,c,g,290,19);a.bold(300,c,tostring(o),168,19,true);c=c+31 end
local function aK(s)s=W(s or 0);local n=tostring(s);while true do local e;n,e=n:gsub('^(%-?%d+)(%d%d%d)','%1 %2');if e==0 then break end end;return n end
if p.ghost or not w then a.wrap(b(false,'Nobody lives here.'),212,444,26);a.bottom(a.go('town'));return end
if a.filter==1 then
S(b(false,'People'),aK(w.pop));S(b(false,'Children'),aK(w.kids));S(b(false,'Adults'),aK(w.adults));S(b(false,'Elderly'),aK(w.old))a.line(16,c,464,c);c=c+8
S(b(false,'At work'),aK(w.work));S(b(false,'Looking for work'),aK(w.seek));S(b(false,'Public service'),aK(w.public));S(b(false,'In private firms'),aK(w.private))
a.line(16,c,464,c);c=c+8
S(b(false,'Poor'),aK(w.poor));S(b(false,'Middle'),aK(w.middle));S(b(false,'Rich'),aK(w.rich))a.line(16,c,464,c);c=c+8
S(b(false,'Born and died in a year'),aK(w.births)..' / '..aK(w.deaths));S(b(false,'Doctors'),aK(a.Purse.doctors(h)));S(b(false,'Crimes in a year'),aK(w.crimes))
a.text(16,c+2,b(false,'Care ')..w.care..b(false,' · clean ')..w.clean..b(false,' · safety ')..w.safe..b(false,' · roads ')..w.road,448,18)elseif a.filter==2 then
local N={}for e=1,23 do
local i=p.services and p.services[e]or p.business and p.business[e]
if i and i.count>0 then
local bF,ep,a4,F=11,1,0,0
for at=1,G(i.open,5)do local l=D.grade(h,e,at);a4=a4+l;F=F+1;if l<bF then bF,ep=l,at end end
N[#N+1]={k=e,n=i.count,o=i.open,low=bF,u=ep,avg=F>0 and W(a4/F)or 0}end
end
local g,o=a.pager(716,#N,8)
for l=g,o do
local y=N[l]a.card(8,c-4,464,58,function()local aB=D.plan(h)for v=1,aB.n do if aB[v].t=='obj'and aB[v].k==y.k and aB[v].u==y.u then D.show(h,v);return end end
a.err=b(false,'It is not on the plan.')end)
a.bold(18,c+2,al.placeName(y.k),290,19)a.bold(316,c+2,y.o..(y.n>y.o and b(false,' of ')..y.n or''),120,19,true)a.text(18,c+28,y.avg>0 and(b(false,'average condition ')..y.avg..'/10'..(y.low<5 and b(false,' · worst ')..y.low..b(false,', needs repair')or''))or b(false,'closed'),440,16)
a.bold(446,c+8,'›',22,26)c=c+62
end
else
local j=bz.flow(h)local bK=a.Purse.short
S(b(false,'At work'),aK(j.work));S(b(false,'Average wage'),a.dollars(j.wage)..b(false,'/wk'));S(b(false,'All wages a week'),bK(j.pay))
S(b(false,'Firms'),aK(p.firms));S(b(false,'Their sales a week'),bK(j.sales))for M,e in ipairs({19,20,21,13})do local i=p.business and p.business[e];if i then S('  '..al.placeName(e)..' · '..i.open,bK(i.sales/bz.YEAR))end end
a.line(16,c,464,c);c=c+8
if bG(h)or a.Jobs and a.Jobs.current and a.Jobs.current.cid==h and a.Jobs.current.craftId==16 then
local gd,bw,fk=bz.ensureCityGov(h)local f6,cy,fY=bz.cityBudgetNumbers(h)S(b(false,'Town treasury'),bK(bw));S(b(false,'Local tax'),gd..'%');S(b(false,'Weekly revenue'),bK(f6));S(b(false,'Weekly spending'),bK(cy))
S(b(false,'Weekly result'),bK(fY));S(b(false,'Approval'),fk..'%')a.btn(8,c+4,464,48,b(false,'Where the money comes from and goes'),function()a.Purse.go('flow')end)else a.wrap(b(false,'Only the mayor and the town hall staff see the treasury and weekly spending.'),c+4,444,24)end
end
a.bottom(a.go('town'))end
end,
[35]=function(av,b,D,a,t,fh)
return function()a.header(b(false,'My places'),b(false,'Tap to see it on the map'))a.tabs({b(false,'Mine'),b(false,'Been there')})local N={}for h,p in ipairs(t.Cities())do
if a.filter==1 then
local dQ=D.tags(h)if#dQ>0 then N[#N+1]={hex=p.cells[1],cid=h,name=t.title(p),sub=table.concat(dQ,', '),key=-#dQ}end
elseif av.seenDay[h]and av.visited[h]then
N[#N+1]={hex=p.cells[1],cid=h,name=t.title(p),sub=b(false,'last time ')..fh(av.seenDay[h]),key=-av.seenDay[h]}
end
end
if a.filter==1 then
for M,T in ipairs(a.Transit and a.Transit.vehicles or{})do
if not t.S(T.hex)then N[#N+1]={hex=T.hex,name=a.Transit.name(T),sub=b(false,'left on the way: ')..t.name(T.hex),key=0}end
end
end
table.sort(N,function(g,o)if g.key==o.key then return g.hex<o.hex end;return g.key<o.key end)
if#N==0 then a.wrap(b(false,'Nothing of yours anywhere yet. A home, a job, a plant or a car will appear here by itself.'),216,444,26)end
local g,o=a.pager(716,#N,6)for e=g,o do
local y=N[e]local c=208+(e-g)*83
local ad=y.hex==a.hero or y.cid and y.cid==t.S(a.hero)a.card(8,c,464,77);a.hit(8,c,ad and 464 or 334,77,function()a.sel,a.center,a.layerKey=y.hex,y.hex,nil;a.screen='map'end)a.bold(18,c+7,y.name,310,21)a.wrap(y.sub,c+34,310,19,2)
if ad then a.text(344,c+26,b(false,'you are here'),120,18,true)else a.btn(344,c+10,122,56,b(false,'Go there'),function()a.sel,a.center,a.layerKey=y.hex,y.hex,nil
if y.cid and t.S(a.hero)then a.open('transit',1)else a.screen='trip'end
end)end
end
a.bottom(a.go('map'))end
end,
[36]=function(ac,dc,cp,dk,bu,au)
return function(n,m,aM,gn)if aM>=3 and gn>=1958 and n%5==0 then bu(0.2,0.24,0.8,0.56,54,8,7);au(0.84,0.8,12);au(0.5,0.86,13);return 56
elseif aM>=3 and n%5<=1 or aM==2 and n%6==0 then
bu(0.14,0.2,0.84,0.5,32,4,8);au(0.3,0.76,13);au(0.62,0.8,14);ac.car(0.5,0.95,true);return 36
elseif aM>=2 and n%5==2 then
for e=2,0,-1 do cp(0.12+e*0.25,0.22,0.23,0.4,16,10,'v',2)end
au(0.36,0.84,10);au(0.74,0.86,11);return 30
elseif n%5==3 then
au(0.84,0.72,15);cp(0.16,0.2,0.5,0.42,13,11,n%2==0 and'u'or'v',3);dc(0.14,0.72,0.56,0.9,7);return 30
elseif n%5==4 then
cp(0.52,0.5,0.34,0.32,9,9,'u',2);cp(0.14,0.16,0.34,0.34,10,9,'v',1);au(0.8,0.26,14);au(0.24,0.78,12);return 28
end
au(0.18,0.8,13);cp(0.28,0.24,0.5,0.4,12,11,'u',3);dk(0.1,0.12,0.92,0.92);return 28
end
end,
[37]=function(ac,I,fw,aA)
return function(n)local function c_(bc,ci,cX,cY,s,cL)local p,F={bc,ci,0},{}for e=0,s do local l=e/s;local dW=e%2==0 and 15-(n+e)%3*3 or 5+(n+e)%4*2;for M,u in ipairs({bc+(cX-bc)*l,ci+(cY-ci)*l,dW})do p[#p+1]=u end end
for M,u in ipairs({cX,cY,0,bc,ci,0})do p[#p+1]=u end
aA(p)if cL then local g,o,m,w={I(bc,ci,0)},{I(cX,cY,0)},{I(cX,cY,8)},{I(bc,ci,8)};ac.hatch(g[1],g[2],o[1],o[2],m[1],m[2],w[1],w[2],3)end
fw(p)end
for e=0,3 do local d,c=I(0.2+e*0.2,0.84+(e%2)*0.06,0);ac.path({d-4,c,d-1,c-4,d+3,c-3,d+5,c,d-4,c})end
c_(0.2,0.66,0.72,0.66,4);c_(0.72,0.66,0.72,0.2,3,true)aA({0.3,0.3,0,0.6,0.5,16});c_(0.2,0.2,0.2,0.62,3);c_(0.2,0.2,0.72,0.2,4)return 24
end
end,
[38]=function(a,dc,fI,E,G,bu,au,cA)
return function(r)local eF=r and a.Home and a.Home.shape and a.Home.shape(r)or{2}local j,u=#eF,0
for M,s in ipairs(eF)do u=E(u,s)end
local w=0.16+u*0.11
local dq=4+j*9
local bc=0.5-w/2
if r and a.Market and not a.Market.hasYard(r)then bu(0.18,0.2,0.8,0.56,36,4,7);au(0.4,0.8,12)
return 40 end
au(0.88,0.78,14);fI(bc,0.24,bc+w,0.62,dq,10);cA(bc,0.24,bc+w,0.62,0,dq,{nl=G(8,u+1),fl=j,wh=5});dc(0.16,0.74,0.6,0.9,7)return dq+14
end
end,
[39]=function(ac,aL,I,a,fo,cK,fy,ef,dk,eg,dm,aA,E,fX,aC,dJ,bu,au,cA,eP,eS,gm)
return function(h,p,v,k)local n=aC(h*43+v,841,1000)local aM=p.class or 1
if k.t=='obj'then local j=aL[k.k];local r=20;if not k.open then cK()end;if j then r=j(n,a.year,aM,not k.open)end;return r end
if k.t=='own'then
local l=k.o
if l.w and l.k=='raze'then aA({0.8,0.26,0,0.8,0.26,50,0.3,0.26,50,0.3,0.26,47,0.83,0.26,47,0.83,0.26,0});aA({0.4,0.26,47,0.4,0.26,26});return E(52,dJ(n))end
if l.w then return gm()end
if l.k=='m'then local e=tonumber(l.s)or l.s;if e=='homes'or e=='social'then bu(0.12,0.5,0.86,0.74,26,3,8);bu(0.12,0.12,0.86,0.34,34,4,8);return 40 end;return(aL[e]or aL[20])(n,a.year,aM)end
if l.k=='firm'then
for M,j in ipairs(a.Biz.firms)do if j.id==l.f then local e=not a.Biz.retail(j)and 13 or j.fmt==1 and 21 or 19;return aL[e](n,a.year,aM,j.cond<=0 or j.conserved)end end
return eP(n)elseif l.k=='shop'then ac.smoke(0.8,0.3,40,7);fy(0.8,0.3,3,2,0,40);dm(0.1,0.16,0.4,0.84,13,9,'v');cA(0.1,0.16,0.4,0.84,0,13,{nl=2});dm(0.42,0.4,0.72,0.84,13,9,'v');cA(0.42,0.4,0.72,0.84,0,13,{nl=2});return 44
elseif l.k=='store'then dm(0.1,0.16,0.88,0.7,15,10,'u',4);aA({0.4,0.7,0,0.4,0.7,11,0.6,0.7,11,0.6,0.7,0,0.4,0.7,11});cA(0.1,0.16,0.88,0.7,0,15,{});ac.car(0.5,0.88,true);return 30
elseif l.k=='block'then local s=#l.g;bu(0.14,0.2,0.84,0.6,s*10+4,s,7,3);if math.abs(l.g[1][1])>=2 and math.abs(l.g[1][1])<=4 then fo(0.2,0.78,0.6,9)end;ac.car(0.5,0.92,true);return s*10+8
elseif l.k=='rent'then bu(0.14,0.2,0.84,0.6,38,4,8,3);au(0.4,0.86,12);return 42
elseif l.k=='home'then
return fX(a.Works.homeAt(h,v))end
local d,c=I(0.5,0.78,0);ac.path({d,c,d,c-12,d-9,c-12,d-9,c-20,d+9,c-20,d+9,c-12,d,c-12});ac.mark({d-9,c-20,d+9,c-20,d+9,c-12,d-9,c-12})dk(0.08,0.08,0.93,0.93)if l.b=='house'then return ef(n,4,aM,a.year)elseif l.b=='wood'then return eS(n)elseif l.b=='ruin'then return dJ(n)elseif l.b=='field'then return eg(n)
elseif l.b=='bld'and aL[l.bk]then cK();return aL[l.bk](n,a.year,aM,true)or 20 end
return 20
end
if aL[k.t]then return aL[k.t](n,a.year,aM)end
if k.t=='wood'then return eS(n)elseif k.t=='field'then return eg(n)elseif k.t=='ruin'then return dJ(n)elseif k.t=='house'then return ef(n,k.c or 5,aM,a.year)end
return eP(n)end
end,
[40]=function(dY,d_,d0,bm,bN,ac,b2,cF,fC,aA,E,G,f_)
return function(h,p,w,aB)
ac.begin(0,cF,479,dY,bm,bN,d_,d0)local eK={}for a4=18,-8,-1 do
for v=E(-5,a4-11),G(11,a4+5)do
local V=a4-v
local d,c=d_+(v-V)*bm,d0+(v+V+1)*bN
if d>-bm and d<480+bm and c>cF-bN and c<dY+bN+30 then
ac.at(v,V)if v>=0 and v<b2 and V>=0 and V<b2 then
local s=(w-1)*b2*b2+V*b2+v+1
eK[V*b2+v+1]=fC(h,p,s,aB[s])or 10
aA({0.04,0.96,0,0.96,0.96,0,0.96,0.04,0,0.04,0.04,0,0.04,0.96,0})elseif not(ac.lod>1 and(v+V)%2==0)then f_(h,p,w,v,V)end
end
end
end
ac.at(0,0)if not p.ghost then
for e=0,3 do ac.car(0.6+(h*7+e*31)%50/10,({3,1,5,2})[e+1],true)end
for M,g in ipairs({2.96,3.04})do aA({g,6,0,g,11,0});aA({g,0,0,g,-6,0});aA({6,g,0,11,g,0});aA({0,g,0,-6,g,0})end
end
return ac.tidy(),eK
end
end,
[41]=function(c2,bm,bN,cF,a,z,E)
return function(s)local d,c=c2.spot(s)local r=c2.cache and c2.cache.tall[s]or 20
a.g:polyline({d-bm+3,c,d,c-bN+3,d+bm-3,c})for l=0,3 do a.g:polyline({d-bm+1+l,c,d,c+bN-1-l,d+bm-1-l,c})end
local cc=E(cF+24,c-r-4)local f,aT={},false
for e=0,16 do
local u=e<=7 and e or z((7.5*7.5-(e-9)*(e-9))^0.5+0.5)if e>7 then u=E(0,u)end
local g,o=d-u,d+u
if aT then g,o=o,g end;aT=not aT
f[#f+1]=g;f[#f+1]=cc-e;f[#f+1]=o;f[#f+1]=cc-e
end
a.cut(d-9,cc-18,19,13);a.g:polyline(f);a.cut(d-2,cc-12,5,5)end
end,
[42]=function(e2,O,D,a,aX,E,W)
return function(h,v,g,aD,a1)local k=D.plan(h)[v]local cB=O.wage(h)local A={cid=h,i=v,a=g,key=aD,pay=a1,mw=0,mat=0}if g=='raze'or g=='move'then
local aV=O.razeMan(k)if g=='raze'then A.mw,A.mat=aV,O.razeMat(h,aV)else A.mat=W(aV*cB*1.35);A.rmw=aV end
if k.t=='house'and a1=='city'then A.mat=A.mat+O.comp(h,v)end
end
if g=='build'or g=='move'then
local aV
if a1=='city'then aV=e2[tonumber(aD)or aD]or 20;A.mat=A.mat+O.buildMat(h,aV)if g=='build'then local q=O.razeMan(k);aV=aV+q;if k.t=='house'then A.mat=A.mat+O.comp(h,v)end end
else
local m=D.buildCost(h,aD,D.firmNear(h,v))aV=E(4,W(m*0.52/cB));A.mat=W(m*0.35)end
A.mw=A.mw+aV
end
if g=='floor'then
local o=k.o
if o.add then A.mw=E(1,aX(o.add.mw or 1))else local m=a.Block.floorCost(h,o.g,o);A.mw,A.mat,A.c=E(4,W(m*0.52/cB)),W(m*0.35),m end
end
if g=='go'then A.mw=E(1,aX(k.o.mw or 1));A.mat=0 end
return A
end
end,
[43]=function(eW,O,aX,z,E,G,fZ,X,aC,W)
return function(A)local aq,cB,o={},O.wage(A.cid),z(X()/14)local n,ax=A.cid*1000+A.i,O.k(A)local dE=O.big(A)or 1
local aV,fV=A.mw/dE,A.mat/dE
for e=1,3 do
local function q(l,s)return aC(n+e*7,o*5+861+l,s)end
local s=e==1 and 1+q(1,3)or e==2 and 4+q(1,3)or 9+q(1,5)
s=G(s,E(e+1,aX(aV/(e==3 and 1.2 or 2))))if A.a=='floor'then s=G(s,E(e,aX(aV/(e==3 and 5 or 7))))end
local eQ=E(1,aX(aV/s))local fU=e==1 and 7+q(2,8)or e==2 and 20+q(2,10)or 38+q(2,17)local aH=W(s*eQ*cB*(e==1 and 0.9 or e==3 and 1.15 or 1)*(1+fU/100)+fV)
if ax>1 then aH=fZ(aH*ax)end
aq[e]={name=eW[e][q(3,5)],n=s,pace=s*dE,men=A.pay=='city'and W(s*E(1,ax/12))or W(s*E(1,ax/2)),weeks=eQ,price=aH,first=aX(aH*0.4),k=e,late=e==1 and 48+q(4,17)or e==2 and 22+q(4,13)or 5+q(4,8),
scam=e==1 and 1+q(5,2)or e==2 and 1 or 0,early=e==1 and 0 or e==2 and 8+q(6,7)or 32+q(6,16)}end
return aq
end
end,
[44]=function(eU,al,O,D,t,z,E,W)
return function(h,v,fv)local k=D.plan(h)[v]local p=t.Cities()[h]local e=k.t=='obj'and k.k or k.t=='own'and k.o.k=='m'and(tonumber(k.o.s)or k.o.s)or k.t
if k.t=='house'then return 3+z((k.c or 5)*0.7)end
if e=='park'or e=='sq'then return 5+(p.class or 1)elseif e=='church'then return 14 elseif e=='homes'or e=='flat'or e=='social'then return 9 end
local g=eU[e]if not g then return k.t=='obj'and al.private(e)and 10 or 0 end
if k.t=='obj'and not k.open then return 1 end
local M,fS,ej,bq=O.loss(h,e)local az=bq-fS+ej-1
if k.t=='own'and bq==0 then az=ej-1 end
local s=az>=E(1,bq)and 1 or az>=1 and E(2,W(g[1]/(az+1)))or g[1]
return fv and E(1,W(s*0.6))or s
end
end,
[45]=function(K,al,b,O,D,a,cq,X,cU)
return function(h,v)local Q,F=O.can(h,v,'close');if not Q then return false,F end
local k=D.plan(h)[v]if k.t~='obj'then return false end
local aD=cq(k)local ce=(O.gone[h]or{})[aD]if not ce and not k.open then return false,b(false,'It is already closed for lack of money.')end
if ce and D.grade(h,k.k,k.u)<=1 then return false,b(false,'The building has fallen apart. It can only be pulled down.')end
local s=O.anger(h,v,true)return K.tx(function()if ce then cU(h,aD,nil);a.Politics.changeApproval(h,2)else cU(h,aD,X());a.Politics.changeApproval(h,-s)end
al.refresh();D.touch()a.log(b(false,'Mayor'),al.placeName(k.k)..(ce and b(false,': open again.')or b(false,': closed, approval -')..s..'%.'))return true
end)end
end,
[46]=function(K,al,an,b,O,L,D,a,aX,z,cq,E,G,ar,a1,a2,cU)
return function(A,Y)local h,v=A.cid,A.i
local k=D.plan(h)[v]local q
local m=ar(h)[v]local aY=A.pay=='city'local j=not aY and(A.key=='shop'or A.key=='store')and D.firmNear(h,v)or nil
local b3=0
if A.a=='raze'then
if aY then local Q,F=O.can(h,v,'raze');if not Q then return false,F end;b3=(k.t=='ruin'or k.t=='wood'or k.t=='field')and 0 or O.anger(h,v)end
q={k='raze',to=aY and'clear'or'lot',c=m and m.c or nil,b=m and m.b or nil,bk=m and m.bk or nil}elseif A.a=='build'then
if aY then q={k='m',s=A.key};if k.t=='house'then b3=O.anger(h,v)end else q={k=A.key,f=j and j.id or nil,c=(m and m.c or 0)+O.usual(h,A)}end
elseif A.a=='move'then
local Q,F=O.can(h,v,'move');if not Q then return false,F end
local V=D.site(h)if not V then return false,b(false,'There is no free land left in the town.')end
q={k='m',s=A.key,mv=v,rw=A.rmw}
v=V
elseif A.a=='floor'then q=m and(m.add or{k='floor',c=A.c})else q=m end
if not q or A.a=='floor'and Y.crew then return false end
local cc=aY and'c'or nil
local bo={py=q.py or cc,f=q.f or j and j.id}local aN=Y.crew and A.mat or Y.first
if a2(bo,h)<aN then return false,(bo.py=='c'and b(false,'The treasury has ')..a.dollars(a2(bo,h))..b(false,', you need ')or b(false,'You need '))..a.dollars(aN)..'.'end
local dp
if Y.crew then
local a9
dp,a9=O.hands(h)if aY or not dp or Y.crew>a9 then return false,b(false,'There are no free workers.')end
end
return K.tx(function()a1(bo,h,aN)q.py=bo.py
q.mw=A.mw;q.st=nil
if Y.crew then q.cw={f=dp.id,n=Y.crew};q.ct=nil;q.w=O.crewWeeks(A.mw,Y.crew)
else
local cv=Y.price-Y.first
q.cw=nil;q.w=Y.weeks
q.ct={n=L(Y.name),p=Y.pace or Y.n,r=cv,q=aX(cv/Y.weeks),d=Y.late,s=Y.scam,e=Y.early,t=Y.weeks}end
if A.a=='raze'then
local aD=cq(k)if aD then cU(h,aD,'x')end
if not aY and k.t=='own'then
local l=k.o
if l.k=='home'then local r=O.homeAt(h,v);if r then an.removeProp(h,r)end
elseif l.k=='shop'then local y=O.firm(l.f);if y then a.Plant.rooms(y);y.ext=E(0,(y.ext or 1)-1);a.Plant.shrink(y);q.b=nil end end
end
end
if A.a=='floor'then m.add=q else ar(h)[v]=q end
if b3>0 then a.Politics.changeApproval(h,-b3)end
if aY and k.t=='obj'and al.private(k.k)then a.Mayor.susp=G(100,a.Mayor.susp+14)end
D.touch();al.refresh()local bx=q.k=='raze'and b(false,'demolition')or q.mv and b(false,'moving: ')..a.lower(D.ownName(q))or D.ownName(q)
a.log(aY and b(false,'Mayor')or b(false,'Building'),b(false,'Started: ')..bx..', '..(q.ct and q.ct.n or b(false,'own workers'))..b(false,', weeks: ')..q.w..(b3>0 and b(false,'. Approval -')..b3..'%'or'')..'.')
D.sel=v;D.d=z((v-1)/36)+1
return true
end)end
end,
[47]=function(b,L,D,a)
return function(A)
if A.a=='sec'then return b(false,'Extension')end
local k=D.plan(A.cid)[A.i]if A.a=='build'then return b(false,'Build: ')..(A.pay=='city'and L(D.MKEY[A.key][2])or({shop=b(false,'workshop'),store=b(false,'warehouse'),home=b(false,'house'),rent=b(false,'tenement')})[A.key]or a.Block.label(A.key))end
if A.a=='move'then return b(false,'Move: ')..D.nameOf(A.cid,A.i)end
if A.a=='floor'then return b(false,'Add a floor')end
if A.a=='go'then return b(false,'Finish what was begun')end
if k.t=='own'and k.o.k=='lot'and k.o.b and k.o.b~='wood'then return(k.o.b=='house'and b(false,'Pull down: ')or b(false,'Clear: '))..a.lower(L(D.LAND[k.o.b]))end
return(k.t=='own'and k.o.b=='wood'or k.t=='wood')and b(false,'Fell the grove')or b(false,'Pull down: ')..D.nameOf(A.cid,A.i)end
end,
[48]=function(b,O,L,D,a,ar,a2,eL)
return function()local A=O.job
if not A then a.screen='town';return end
local h=A.cid
local aY=A.pay=='city'
local eB=ar(h)[A.i]local fW=a2({py=aY and'c'or nil,f=A.fid or eB and eB.f or(A.key=='shop'or A.key=='store')and(D.firmNear(h,A.i)or{}).id or nil},h)a.header(eL(A),(aY and b(false,'treasury ')or b(false,'you have '))..a.dollars(fW)..b(false,' · a worker gets ')..a.dollars(O.wage(h))..b(false,'/wk'))
local function a_(Y)if A.a=='sec'then
local Q,F=a.Plant.begin(A,Y)if Q then O.job=nil;a.screen='plant'else a.err=F or b(false,'Not now.')end
return
end
local Q,F=O.start(A,Y)if Q then O.job=nil;a.screen=A.a=='floor'and'block'or'town';D.cid=h;D.mode=nil else a.err=F or b(false,'Not now.')end
end
local c=74
local cw=(A.a=='raze'or A.a=='build'and D.plan(h)[A.i].t=='house')and aY and O.anger(h,A.i)or 0
local _=(D.plan(h)[A.i]or{}).t
if _=='ruin'or _=='wood'or _=='field'then cw=0 end
for M,j in ipairs(O.offers(A))do
a.card(8,c,464,130)a.bold(18,c+7,L(j.name),440,20)a.text(18,c+35,b(false,'people ')..j.men..b(false,' · weeks ')..j.weeks..b(false,' · total ')..a.dollars(j.price),440,19)a.text(18,c+61,b(false,'may be late: ')..j.late..'%'..(j.early>0 and j.weeks>1 and b(false,' · early: ')..j.early..'%'or''),440,17)
a.text(18,c+85,j.scam>0 and b(false,'may vanish')or b(false,'never let down'),270,17)a.text(18,c+106,j.scam>0 and b(false,'with the advance: ')..j.scam..'%'or b(false,'anybody'),270,17)a.btn(266,c+82,198,42,b(false,'Advance ')..a.dollars(j.first),function()
a.confirm(eL(A)..'?',L(j.name)..b(false,': advance ')..a.dollars(j.first)..b(false,' now, the rest ')..a.dollars(j.price-j.first)..b(false,' in weekly parts.')..(cw>0 and b(false,' Approval -')..cw..'%.'or''),function()a_(j)end,b(false,'Hire'))
end)c=c+136
end
if A.a=='floor'then
a.wrap(b(false,'The building goes on working, but it is noisy above: income is a fifth lower and some tenants leave. They will be back.'),c+6,444,23,4)
elseif not aY then
local j,a9=O.hands(h)a.bold(16,c+4,b(false,'With your own workers'),448,19)if j then
a.text(16,c+30,j.name..b(false,': free ')..a9..b(false,' · materials ')..a.dollars(A.mat),448,17)local d=8
for M,s in ipairs(a9>=100 and{20,60,100}or a9>=20 and{5,10,20}or{1,3,6})do
if s==1 or s<=a9 then
a.btn(d,c+54,150,50,s..b(false,' ppl · ')..O.crewWeeks(A.mw,s)..b(false,' wk'),function()a_({crew=s})end)d=d+157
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
[49]=function(al,b,O,D,a,t,cq,bG)
return function()local h,v=D.cid or t.S(a.hero),D.sel
if not h or not v or not bG(h)then a.screen='town';return end
local k=D.plan(h)[v]local dB=D.nameOf(h,v)local M,bw,fi=a.Politics.ensureCityGov(h)a.header(dB,b(false,'treasury ')..a.dollars(bw)..b(false,' · approval ')..fi..'%')
local c=76
local function cs(du,dN,bU)a.card(8,c,464,92,bU)a.bold(18,c+8,du,436,21)a.wrap(dN,c+37,436,22,2)c=c+100
end
local function dR(bU)return function()local Q,F=bU();if not Q then a.err=F or b(false,'Not now.')end end end
local Q,b0=O.can(h,v,'raze')
if not Q then a.wrap(b0 or b(false,'The town can do nothing with this plot.'),84,444,25);a.bottom(a.go('town'));return end
local g=O.anger(h,v)local dG=k.t=='ruin'or k.t=='wood'or k.t=='field'local ez=O.plan(h,v,'raze',nil,'city')
local aD=k.t=='obj'and tostring(k.k)or k.t=='own'and k.o.s or k.t
local ce=k.t=='obj'and O.gone[h]and O.gone[h][cq(k)]local dK=k.t=='obj'and al.private(k.k)if D.MKEY[aD]and not dK then
local es=O.plan(h,v,'move',aD,'city')cs(b(false,'Move · about ')..a.dollars(O.usual(h,es)),b(false,'build a new one on free land, then pull this down; nobody is hurt'),function()O.tender(es)end)
end
if k.t=='obj'and not dK then
local i=D.grade(h,k.k,k.u)if k.open and i<9 then cs(b(false,'Repair · ')..a.dollars(D.fixCost(h,k.k,i)),b(false,'condition ')..i..b(false,'/10, will rise by 4; approval +2%'),dR(function()return D.repair(h,k.k,k.u)end))end
if ce then cs(b(false,'Open again'),b(false,'condition ')..i..b(false,'/10, approval +2%; the service will cost money again'),dR(function()return O.close(h,v)end))elseif k.open then cs(b(false,'Close · approval -')..O.anger(h,v,true)..'%',b(false,'free and saves the budget, but the building decays and falls apart in about two years'),dR(function()return O.close(h,v)end))end
end
local gc=dG and b(false,'nobody minds')or b(false,'approval -')..g..'%'local cm=dK and b(false,'; the owner will complain, auditors may notice')or k.t=='obj'and g>=5 and b(false,'; the town has no other')or k.t=='house'and b(false,'; the price includes paying off the tenants')or''
cs(b(false,'Pull down · about ')..a.dollars(O.usual(h,ez)),gc..cm,function()O.tender(ez)end)a.wrap(b(false,'The wise order: build a replacement first, then pull down. The freed plot can take any building.'),c+6,444,23,3)
a.bottom(a.go('town'))end
end,
[50]=function(eV,aw,a,t,d7,dd,E,G,aC,W)
return function(h)local p=t.Cities()[h]if not p or p.ghost then return{}end
local o,aq=dd(14),{}local cJ={}local eH=false
for M,m in ipairs(p.cells)do for w=1,6 do local s=t.near(m,w);if s and t.W(s)~=nil then eH=true end end end
for M,n in ipairs(eV)do
if a.year>=n[4]and a.year<=n[5]+22 and(n[2]~='boat'or eH)then cJ[#cJ+1]=n end
end
local s=3+G(3,p.class)local cz={}for e=1,s do
local n=cJ[aC(h*71+e,o+91,#cJ)]if n and not cz[n[1]]then
cz[n[1]]=true
local bj=a.year<=n[5]and aC(h*73+e,o+92,3)==1 and(n[2]~='car'or p.class>=2)
local bT=bj and 10 or 1+aC(h*79+e,o+93,8)local eE=bj and 10 or G(9,bT+aC(h*83+e,o+94,3)-1)local cr=a.year>n[5]and 0.8 or 1
local aH=E(4,W(n[6]*(bj and 1 or(0.16+0.065*eE))*cr*(88+aC(h*89+e,o+95,27))/100))local aD=h..':'..o..':'..n[1]
if not aw.sold[aD]then aq[#aq+1]={s=n,new=bj,cond=bT,said=eE,price=aH,key=aD,who=d7[aC(h+e*7,o+96,#d7)]}end
end
end
return aq
end
end,
[51]=function(K,b,aw,L,bP,a,z,E,X)
return function(k)
local f=a.person
if f.cash<k.price then return false,b(false,'You are short of ')..a.dollars(k.price-f.cash)..'.'end
return K.tx(function()f.cash=f.cash-k.price
aw.sold[k.key]=X()local cZ=1
for M,T in ipairs(bP.vehicles)do cZ=E(cZ,T.id+1)end
bP.vehicles[#bP.vehicles+1]={id=cZ,kind=k.s[2],hex=a.hero,cond=k.cond,fuel=k.s[2]=='car'and z(k.s[10]/(k.new and 1 or 3))or 0,m=k.s[1]}bP.activeVid=cZ;bP.syncHere()a.log(b(false,'Purchase'),L(k.s[3])..', '..a.dollars(k.price)..'.')
if k.said>k.cond then a.err=b(false,'It turned out the condition is not ')..k.said..b(false,' but ')..k.cond..'/10.'end
return true
end)end
end,
[52]=function(a,t,z)
return function(d,c,n)
local as,bI=t.Art,a.oy
c=c+bI;a.oy=0
local aF,e=n[1],n[2]local function bM(ay,q)as.stroke({ay-q,c,ay-z(q*0.7),c-z(q*0.7),ay,c-q,ay+z(q*0.7),c-z(q*0.7),ay+q,c,ay+z(q*0.7),c+z(q*0.7),ay,c+q,ay-z(q*0.7),c+z(q*0.7),ay-q,c});as.ink(ay-1,c-1,3,3)end
if aF==1 or aF==9 then
bM(d+12,10);bM(d+46,10)as.stroke({d+12,c,d+22,c-16,d+40,c-16,d+28,c,d+12,c,d+22,c-16,d+20,c-20,d+26,c-20,d+22,c-16,d+28,c,d+40,c-16,d+46,c,d+39,c-22,d+45,c-24})if aF==9 then as.ink(d+24,c-12,14,9);as.ink(d+18,c-22,18,4)end
elseif e=='cart'then
bM(d+14,9);bM(d+46,9)as.stroke({d+4,c-10,d+58,c-10,d+62,c-22,d+2,c-22,d+4,c-10,d+4,c-16,d+60,c-16})if aF==4 then as.stroke({d+4,c-22,d+6,c-38,d+20,c-43,d+44,c-43,d+58,c-38,d+60,c-22,d+44,c-22,d+44,c-43,d+20,c-43,d+20,c-22})elseif aF==3 then as.stroke({d+4,c-22,d+8,c-36,d+30,c-38,d+34,c-30,d+14,c-22})end
as.stroke({d+60,c-14,d+74,c-12})elseif e=='boat'then
as.stroke({d+2,c-8,d+70,c-8,d+60,c+4,d+12,c+4,d+2,c-8,d+12,c-4,d+66,c-4})if aF==16 then as.stroke({d+34,c-8,d+34,c-44,d+60,c-12,d+34,c-12,d+34,c-40,d+14,c-12,d+34,c-12})elseif aF==17 then as.stroke({d+24,c-8,d+28,c-20,d+46,c-20,d+50,c-8,d+37,c-8,d+37,c-20})end
as.stroke({d-2,c+8,d+8,c+6,d+18,c+8,d+28,c+6,d+38,c+8,d+48,c+6,d+58,c+8,d+70,c+6})elseif aF==8 or aF==14 then
bM(d+14,8);bM(d+58,8)as.stroke({d+2,c-5,d+2,c-30,d+42,c-30,d+42,c-5,d+2,c-5,d+2,c-22,d+42,c-22,d+42,c-14,d+2,c-14})as.stroke({d+44,c-5,d+44,c-28,d+58,c-28,d+63,c-16,d+72,c-14,d+72,c-5,d+44,c-5});as.stroke({d+48,c-17,d+48,c-24,d+56,c-24,d+59,c-17,d+48,c-17})
else
local bF=aF==13 or aF==10 or aF==12
bM(d+15,8);bM(d+56,8)as.stroke({d+2,c-4,d+2,c-15,d+14,c-18,d+20,c-(bF and 29 or 33),d+(bF and 42 or 46),c-(bF and 29 or 33),d+(bF and 52 or 48),c-18,d+70,c-14,d+72,c-4,d+2,c-4,d+2,c-10,d+72,c-10})as.stroke({d+19,c-18,d+23,c-27,d+32,c-27,d+32,c-18,d+19,c-18});as.stroke({d+35,c-18,d+35,c-27,d+42,c-27,d+46,c-18,d+35,c-18})
end
a.oy=bI
end
end,
[53]=function(K,b,aw,L,a,t,ft,z,X)
return function()local h,f=t.S(a.hero),a.person
local p=h and t.Cities()[h]if not p or p.ghost then a.screen='map';return end
a.header(b(false,'Vehicle market'),b(false,'Wallet ')..a.dollars(f.cash)..b(false,' · offers change every two weeks'))
local N=aw.vehicles(h)if#N==0 then a.wrap(b(false,'Nobody is selling anything now. Come back in a couple of weeks.'),84,444,26)end
local g,o=a.pager(632,#N,4)for e=g,o do
local k=N[e]
local n,c=k.s,70+(e-g)*138
local cQ=k.new or aw.sharp(f)or aw.seen[k.key]a.card(8,c,464,132)ft(20,c+56,n)a.bold(108,c+8,L(n[3]),240,20)a.bold(352,c+8,a.dollars(k.price),112,20,true)a.text(108,c+34,k.new and b(false,'new, 10/10')or cQ and(b(false,'checked: ')..k.cond..'/10')or(b(false,'the owner says ')..k.said..'/10'),250,17)
a.text(108,c+56,L(n[13])..(k.new and''or' · '..L(k.who)),356,16)a.text(18,c+80,b(false,'cargo +')..n[11]..b(false,' kg')..(n[10]>0 and b(false,' · tank ')..n[10]or''),216,16)a.text(18,c+102,b(false,'an hour: ')..z(5/n[8]+0.5)..b(false,' km on a road'),216,16)
if not cQ then
a.btn(236,c+80,112,46,b(false,'Check $3'),function()if f.cash<3 then a.err=b(false,'You need $3.');return end
K.tx(function()f.cash=f.cash-3;aw.seen[k.key]=X()end)a.err=k.cond<k.said and b(false,'The mechanic shook his head: really ')..k.cond..'/10.'or b(false,'The mechanic nodded: the owner is honest.')
end)end
a.btn(352,c+80,112,46,b(false,'Buy'),function()a.confirm(b(false,'Buy: ')..L(n[3])..'?',b(false,'Price ')..a.dollars(k.price)..b(false,', condition ')..(cQ and k.cond or k.said)..'/10'..(cQ and''or b(false,' by the owner\'s word'))..b(false,'. You have ')..a.dollars(f.cash)..'.',function()
local Q,F=aw.buyVehicle(k);if Q then a.open('transit',2)else a.err=F end
end,b(false,'Buy'))end)end
a.bottom(a.go('transit'))end
end,
[54]=function(c3,an,aw,t,dd,E,G,aC,W)
return function(h)local p=t.Cities()[h]local cI=p and not p.ghost and an.homePrice(p)if not cI then return{}end
local o,aq,cz=dd(28),{},{}for e=1,3+G(3,p.class)do
local ch=aC(h*61+e,o+71,#c3)local eO=aC(h*71+e,o+74,#c3[ch][8])local r=c3[ch]if p.class>=r[6]and not cz[ch]then
cz[ch]=true
local bT=1+aC(h*67+e,o+72,9)local aD='h'..h..':'..o..':'..ch
if not aw.sold[aD]then
local dI=0
for M,l in ipairs(r[8][eO])do dI=dI+l end
aq[#aq+1]={tp=ch,h=r,shape=r[8][eO],rooms=dI,cond=bT,key=aD,price=E(20,W(cI*r[2]*(0.34+0.07*bT)*(90+aC(h+e,o+73,21))/100))}end
end
end
table.sort(aq,function(d,c)return d.price<c.price end)
return aq
end
end,
[55]=function(K,al,an,b,aw,L,a,t,E,X,W)
return function(h,k)local f,p=a.person,t.Cities()[h]if f.cash<k.price then return false,b(false,'You are short of ')..a.dollars(k.price-f.cash)..'.'end
return K.tx(function()f.cash=f.cash-k.price
local eC=W((al.monthlyRoomRent(p)or 40)*k.h[2])
local ai={}for e in pairs(k.h[5])do ai[e]=1 end
local bj={cond=k.cond,upkeep=E(4,W(eC*0.18)),tenant=false,rentRate=eC,tp=k.tp,f=k.h[2],up=ai}a.Home.rooms(bj,k.shape)for v,r in pairs(a.Owner.notice(h))do if r~=true and r.key==k.key then bj.at=v end end
a.estate=an.addProp(h,bj)if bj.at then a.Town.own[h]=a.Town.own[h]or{};a.Town.own[h][bj.at]={k='home'};a.Town.touch()end
aw.sold[k.key]=X()a.log(b(false,'Home'),L(k.h[1])..', '..t.title(p)..b(false,': bought for ')..a.dollars(k.price)..'.')
return true
end)end
end,
[56]=function(b,aw,L,a,t,ds)
return function()local h,f=t.S(a.hero),a.person
local p=h and t.Cities()[h]if not p or p.ghost then a.screen='map';return end
a.header(b(false,'Homes for sale'),t.title(p)..b(false,' · wallet ')..a.dollars(f.cash)..b(false,' · new every month'))
local N=aw.homes(h)if#N==0 then a.wrap(b(false,'Nothing is for sale now. Come back in a month.'),84,444,26)end
local g,o=a.pager(632,#N,4)for e=g,o do
local k=N[e]local c=70+(e-g)*138
a.card(8,c,464,132)
ds(14,c+84,k.shape,k.h[4])a.bold(104,c+8,L(k.h[1]),250,20)a.bold(356,c+8,a.dollars(k.price),108,20,true)a.text(104,c+34,b(false,'rooms ')..k.rooms..(#k.shape>1 and b(false,', floors ')..#k.shape or'')..b(false,' · cond. ')..k.cond..'/10'..(k.h[4]and b(false,' · yard')or''),356,17)
a.text(104,c+56,L(k.h[7]),356,16)local d={}for M,at in ipairs(a.Home and a.Home.UP or{})do if k.h[5][at[1]]then d[#d+1]=a.lower(a.Home.upName(at,h))end end
for M,at in ipairs(a.Home and a.Home.ROOMS or{})do if k.h[5][at[1]]then d[#d+1]=a.lower(L(at[2]))end end
a.text(18,c+94,#d>0 and b(false,'included: ')..table.concat(d,', ')or k.cond<4 and b(false,'needs a lot of repair')or'',326,16)
a.btn(352,c+80,112,46,b(false,'Buy'),function()a.confirm(b(false,'Buy: ')..L(k.h[1])..'?',b(false,'Price ')..a.dollars(k.price)..b(false,', condition ')..k.cond..b(false,'/10. You have ')..a.dollars(f.cash)..'.',function()
local Q,F=aw.buyHome(h,k);if Q then a.screen='estate'else a.err=F end
end,b(false,'Buy'))end)end
a.bottom(a.go('housing'))end
end,
[57]=function(K,an,b,aw,fd,a,t,ds,E,W)
return function()local r,h=a.Home.target()if not r then a.screen=t.S(a.hero)and'housing'or'map';return end
local f,p=a.person,t.Cities()[h]
local ai=r.up or{}local eo=r==an.ownedHome[h]and f.housing=='own'a.header(aw.homeName(r),t.title(p)..b(false,' · condition ')..r.cond..'/10 · '..fd(r.cond))a.card(8,72,464,96)ds(14,160,a.Home.shape(r),aw.hasYard(r))
a.text(116,82,b(false,'Upkeep $')..E(1,W(r.upkeep/4))..b(false,' a week'),348,18)a.text(116,108,b(false,'Would sell for ')..a.dollars(an.homeValue(h,r)),348,18)a.bold(116,134,r.tenant and(r.cond>=3 and b(false,'Income $')..an.rentIncome(r,p)..b(false,' a week')or b(false,'No tenants: needs repair'))or eo and b(false,'You live here')or b(false,'Empty'),348,19)
a.bold(16,182,b(false,'How it is used'),448,19)local function dz(c,ba,du,dN,bU)a.card(8,c,464,58,bU)if ba then a.box(11,c+3,458,52);a.box(12,c+4,456,50)end
a.bold(20,c+6,(ba and'● 'or'')..du,440,19)a.text(20,c+32,dN,440,16)end
dz(210,eo,b(false,'I live here'),b(false,'your own home: +75 energy, stress -8 a night'),function()if a.Home.ownRooms(r)==0 then a.err=b(false,'Every room is let, there is nowhere to sleep. Keep at least one.');return end
K.tx(function()an.moveInto(h,r)end)end)dz(274,r.tenant and r.mode==nil,b(false,'Let to a family'),'$'..an.rentIncome(r,p,'family')..b(false,' a week, calm wear'),function()if r.cond<3 then a.err=b(false,'Repair first: at least 3/10.');return end
K.tx(function()r.tenant,r.mode=true,nil;an.syncHousing()end)if f.housing=='none'then a.err=b(false,'Let. Now you need a bed yourself: see Where I live.')end
end)local de=a.Home.roomIncome(r,p)dz(338,r.tenant and r.mode~=nil,b(false,'Let room by room'),de>0 and('$'..de..b(false,' a week, rooms let: ')..a.Home.count(r,'rent')+a.Home.count(r,'dorm')+a.Home.count(r,'shop')+a.Home.count(r,'plant'))or b(false,'first set rooms aside for it'),function()
if r.cond<3 then a.err=b(false,'Repair first: at least 3/10.');return end
local function ba()K.tx(function()r.tenant,r.mode=true,'rooms';an.syncHousing()end)end
if de>0 then ba()else
local s,aH,a_=a.Home.allLet(r,'rent')
a.confirm(b(false,'Turn every room into one to let?'),b(false,'Rooms: ')..s..b(false,', price ')..a.dollars(aH)..b(false,'. One by one they can be changed in Rooms.'),function()if a_()then ba()end end,b(false,'Do it'))
end
end)a.btn(8,408,228,56,b(false,'Repair $')..an.repairCost(h,r)..' (+1)',function()local m=an.repairCost(h,r)if r.cond>=10 then a.err=b(false,'It is in top condition.');return end
if f.cash<m then a.err=b(false,'Not enough money.');return end
K.tx(function()f.cash=f.cash-m;r.cond=r.cond+1;r.wear=0 end)end)a.btn(244,408,228,56,b(false,'Rooms')..': '..a.Home.total(r),a.go('home_up'))if not ai.furn then a.btn(8,470,464,52,b(false,'Furniture for tenants · $22 (+20% rent)'),function()a.Home.buildKey('furn')end)
else a.text(16,484,b(false,'Furnished for tenants: +20% rent.'),448,18)end
a.btn(8,530,464,52,b(false,'Sell for ')..a.dollars(an.homeValue(h,r)),function()local T=an.homeValue(h,r)a.confirm(b(false,'Sell it?'),aw.homeName(r)..b(false,'. You will get ')..a.dollars(T)..b(false,'. The deal cannot be undone.'),function()
K.tx(function()f.cash=f.cash+T;an.removeProp(h,r);a.estate=nil;a.log(b(false,'Home'),aw.homeName(r)..', '..t.title(p)..b(false,': sold for ')..a.dollars(T)..'.')end)a.open('housing',2)end,b(false,'Sell'))end)a.wrap(b(false,'Each home beyond the first is taxed $4 a month. Rent grows with condition, heating, water and light.'),594,444,22,4)
a.bottom(function()a.open('housing',2)end)end
end,
[58]=function(ab,B,bJ,aa)
return function(d,u,p,i,n,dA)B({d+9,i-27,d+7,i-31,d+10,i-34,d+8,i-38})aa(d+6,i-25,9,4);ab(d+2,i-20,17,20);aa(d+6,i-12,9,7);B({d+4,i-16,d+17,i-16})if dA and u>50 then ab(d+21,i-33,13,33);B({d+21,i-22,d+34,i-22});aa(d+23,i-19,2,6);d,u=d+14,u-14 end
local l=d+24
if u>44 then B({l,i,l,i-13,l-2,i-13,d+u-3,i-13,d+u-3,i-14,l-2,i-14,l-2,i-13});B({d+u-6,i-13,d+u-6,i});bJ(l+7,i-17,2);ab(l+13,i-19,4,5)end
local c=p+15
for e=0,2 do ab(d+u-8-e*7,c-6-e%2*2,4,6+e%2*2)end
B({d+u-26,c,d+u-2,c,d+u-2,c+1,d+u-26,c+1})
end
end,
[59]=function(a,z,ab,G,B,cu,f2,bY,cd)
return function(d,u,p,i,n)if u>60 then
if a.year>=1955 then ab(d+u-17,i-20,15,12);ab(d+u-15,i-18,9,8);B({d+u-10,i-20,d+u-14,i-28,d+u-10,i-20,d+u-5,i-27})else ab(d+u-16,i-20,14,12);bY(d+u-14,i-18,10,8,2)end
B({d+u-15,i-8,d+u-15,i,d+u-15,i-8,d+u-4,i-8,d+u-4,i})
end
cu(d+16,i-2,true)local o=G(u-8,42)ab(d+2,i-14,5,12);ab(d+o-2,i-14,5,12);ab(d+7,i-9,o-9,6);cd(d+8,i-19,o-11,9,5);ab(d+7,i-20,o-9,12)B({d+4,i-2,d+4,i});B({d+o,i-2,d+o,i})f2(d+z(u/2)-10,p+8,20,13)end
end,
[60]=function(z,ab,E,B,cu)
return function(d,u,p,i,n)
local o=u>52 and u-22 or u-4
if u>52 then cu(d+u-11,i-1,true);ab(d+u-17,i-10,12,9);B({d+u-18,i-10,d+u-18,i-22,d+u-15,i-22,d+u-15,i-10})end
local s=E(3,z((i-p-10)/13))for e=0,s-1 do
local c=i-2-e*13
local f,aT,l={},false,d+4
while l<d+o-2 do
local r=7+(l*7+e*5+n)%4
if(l+e)%11~=0 then for V=0,1 do local g,y=c,c-r;if aT then g,y=y,g end;aT=not aT;f[#f+1]=l+V;f[#f+1]=g;f[#f+1]=l+V;f[#f+1]=y end end
l=l+3
end
B(f);B({d+2,c+1,d+o,c+1})end
B({d+2,i,d+2,i-s*13,d+o,i-s*13,d+o,i,d+o-1,i,d+o-1,i-s*13})end
end,
[61]=function(ab,G,B,aa)
return function(d,u,p,i,n)
local o=G(u-4,48)aa(d+8,i-22,10,5);B({d+13,i-22,d+13,i-27,d+9,i-27,d+17,i-27});ab(d+o-16,i-23,11,6)aa(d+2,i-17,o,3);aa(d+5,i-14,3,14);aa(d+o-4,i-14,3,14);B({d+8,i-5,d+o-4,i-5})local c=p+10
B({d+6,c,d+20,c+4,d+20,c+9,d+18,c+7,d+16,c+8,d+14,c+6,d+12,c+7,d+10,c+5,d+8,c+5,d+6,c})
aa(d+25,c,8,4);B({d+28,c+4,d+28,c+14,d+29,c+14,d+29,c+4});B({d+38,c,d+38,c+8,d+36,c+13,d+40,c+13,d+39,c+8,d+39,c})end
end,
[62]=function(aJ,z,ab,G,B,aa)
return function(d,u,p,i,n)local o=G(u-16,36)for e=0,5 do local l=d+3+e*o/5;B({l,i-4,l,i-20})end
B({d+2,i-20,d+3+o,i-20,d+3+o,i,d+3+o,i-4,d+2,i-4,d+2,i,d+2,i-20});aa(d+5,i-9,o-4,4)
ab(d+u-9,i-7,7,7);ab(d+u-8,i-14,6,6);aJ(d+u-14,i-3,3)local m=d+z(o/2)B({m,p,m,p+8,m-12,p+10,m-12,p+15,m-14,p+18,m-10,p+18,m-12,p+15,m-12,p+10,m,p+8,m,p+17,m-2,p+20,m+2,p+20,m,p+17,m,p+8,m+12,p+10,m+12,p+15,m+10,p+18,m+14,p+18,m+12,p+15})
end
end,
[63]=function(aJ,z,ab,G,B,cu,aa)
return function(d,u,p,i,n)B({d+9,i-25,d+9,p});B({d+11,i-25,d+11,p})for e=0,2 do aJ(d+6+e*4,i-24-e%2*2,2)end
aa(d+5,i-11,9,6);ab(d+2,i-21,16,21)for e=0,2 do local l=d+22+e*7;B({l,i-32,l+3,i-36,l,i-40,l+3,i-44,l,i-48})end
local o=G(u-24,44)local l=d+u-o
cu(l+o-12,i-23,true)aa(l+z(o/2),i-23,o-z(o/2),3);aa(l,i-11,o,3)B({l+o-2,i-20,l+o-2,i});B({l+z(o/2)+1,i-20,l+z(o/2)+1,i-11});B({l+2,i-8,l+2,i})
if u>52 then ab(l+5,i-18,9,7);B({l+5,i-15,l+14,i-15});B({l+9,i-18,l+6,i-25,l+9,i-18,l+9,i-27,l+9,i-18,l+13,i-25})end
end
end,
[64]=function(aJ,z,ab,aP,G,B,bJ,aa)
return function(d,u,p,i,n)local o=G(u-4,66)local g=d+2
aJ(g+z(o*0.22),i-5,5);aJ(g+z(o*0.78),i-5,5)B({g+o*0.34,i-17,g+o*0.4,i-25,g+o*0.68,i-25,g+o*0.76,i-17});B({g+o*0.54,i-25,g+o*0.54,i-8})
aa(g+o-3,i-14,3,3);B({g+o*0.46,i-13,g+o*0.5,i-13})B({g,i-7,g,i-15,g+4,i-17,g+o*0.3,i-18,g+o*0.38,i-27,g+o*0.7,i-27,g+o*0.8,i-18,g+o,i-16,g+o,i-7,g,i-7})aP({g,i-7,g,i-16,g+o*0.3,i-18,g+o*0.38,i-27,g+o*0.7,i-27,g+o*0.8,i-18,g+o,i-16,g+o,i-7})
bJ(d+8,p+11,6);bJ(d+8,p+11,3)local c=p+16
for e=0,2 do ab(d+u-9-e*8,c-8,6,8)end
B({d+u-28,c,d+u-2,c,d+u-2,c+1,d+u-28,c+1})end
end,
[65]=function(a,z,ab,aP,G,B,bJ,cd,aa)
return function(d,u,c,r,cT,bT)local a3=34
local g,o=d-9,d+u+9
local bD=G(z(u/2)-4,34)if bT>=3 and a.Home.lit then local f={};for l=0,3 do local ay,bg,q=d+u-18+l*8,c-a3-14-l*5,2+l;for e=0,5 do f[#f+1]=ay-q*math.cos(e*1.05);f[#f+1]=bg-q*math.sin(e*1.05)end end;B(f)end
ab(d+u-27,c-a3-10,12,4);cd(d+u-21,c-a3-6,5,22,2);ab(d+u-25,c-a3-6,8,24)bJ(d+z(u/2),c-15,6);B({d+z(u/2)-6,c-15,d+z(u/2)+6,c-15,d+z(u/2),c-15,d+z(u/2),c-21,d+z(u/2),c-9});aP({d+z(u/2)-7,c-22,d+z(u/2)+7,c-22,d+z(u/2)+7,c-8,d+z(u/2)-7,c-8})
for e=0,4 do
local bk=c-3-e*7
local br,eD=g+bD*(c-bk)/a3,o-bD*(c-bk)/a3
local f,l={br,bk},br+(e%2)*5
while l<eD-4 do f[#f+1]=l;f[#f+1]=bk;f[#f+1]=l;f[#f+1]=bk-4;f[#f+1]=l;f[#f+1]=bk;l=l+9 end
f[#f+1]=eD;f[#f+1]=bk
B(f)end
aa(g-2,c-2,o-g+5,3)B({g,c,g+bD,c-a3,o-bD,c-a3,o,c});B({g+bD,c-a3-1,o-bD,c-a3-1})
aP({g,c,g+bD,c-a3,o-bD,c-a3,o,c})end
end,
[66]=function(P,eX,aE,ac,a,z,fM,dw,aP,G,B,f7,cd,aa,au)
return function(r,h,eh,bB)local q,b1,U,ah,aI,dV=dw(r)local ai=r.up or{}local dA=a.modernTown(h)and a.year>=1950
ac.begin(0,84,479,424,1,0,0,P)ac.at(0,0)local cT=z((r.rentRate or 7)*13+(r.tp or 0)*7)
if eh then eh(q,U,ah,aI)end
for j=#q,1,-1 do
local ao=P-(j-1)*ah
local Z=ao-ah
for m,e in ipairs(q[j])do
local d=aI+(m-1)*U
local n=cT+j*5+m*3
if ai.power then if e~='nursery'and e~='shop'and e~='books'then fM(d+z(U/2)+(e=='living'and 24 or e=='office'and 22 or 0),Z+4,3)end end
if r.cond<5 then local l=d+8+n*7%(U-24);B({l,Z+4,l+5,Z+12,l+1,Z+18,l+7,Z+27,l+4,Z+34});B({l+5,Z+12,l+11,Z+15})end
eX[e](d+5,U-9,Z+4,ao-5,n,dA)if ai.stove and e~='kitchen'and e~='plant'and a.modernTown(h)and U>70 then cd(d+U-17,ao-14,11,8,2);B({d+U-17,ao-14,d+U-6,ao-14,d+U-6,ao-6,d+U-17,ao-6,d+U-17,ao-14})end
local f={}for l=0,z((U-8)/7)do local g=d+4+l*7;for M,T in ipairs({g,ao-4,g+3,ao-1,g+3,ao-4})do f[#f+1]=T end end
B(f)if bB then bB(d,Z,U,ah,j,m)end
aa(d-(m==1 and 2 or 1),Z,m==1 and 5 or 3,ah)if m==#q[j]then aa(d+U-2,Z,5,ah)end
aa(d-2,ao-1,U+5,3)
if j==#q or m>#q[j+1]then aa(d-2,Z-1,U+5,4)end
aP({d,Z,d+U,Z,d+U,ao,d,ao})end
local a0=q[j+1]and#q[j+1]or 0
if j<#q and#q[j]>a0 then
local g,o=aI+a0*U+4,aI+#q[j]*U
local f={}for l=0,z((o-g)/8)do local T=g+l*8;for M,u in ipairs({T,Z-2,T,Z-13,G(o,T+8),Z-13,T,Z-13,T,Z-11,G(o,T+8),Z-11,T,Z-11,T,Z-2})do f[#f+1]=u end end
B(f)end
end
local gg=P-#q*ah
if dV then
aE.lit=true
f7(aI,#q[#q]*U,gg,0,cT,r.cond)if ai.garden then for e=0,11 do local d=70+e*31;B({d,P+14,d,P+9,d-4,P+6,d,P+9,d+4,P+6,d,P+9,d,P+5})end;B({60,P+15,420,P+15})end
if ai.garden then au(60,0,46);au(24,0,58)else au(30,0,60);au(54,0,40,true)end
au(452,0,64,true);au(430,0,44,true)if ai.power then B({400,P,400,P-150,402,P-150,402,P,402,P-142,390,P-142,413,P-142});B({413,P-142,440,P-132,479,P-136})end
B({30,128,36,120,46,121,52,114,64,116,70,122,80,122,84,128,30,128});B({396,108,401,104,406,108,411,104,416,108});B({424,118,428,115,432,118,436,115,440,118})else
local c=P-ah
for ei=0,4 do
local i=P-ei*ah
for e=0,9 do
local d=8+e*47
if i-ah>60 then
if(e*3+ei+cT)%4==0 then cd(d+12,i-ah+14,24,ah-34,3)end
B({d+24,i-20,d+24,i-ah+14,d+24,i-ah+26,d+12,i-ah+26,d+36,i-ah+26});B({d+12,i-ah+14,d+36,i-ah+14,d+36,i-20,d+12,i-20,d+12,i-ah+14});B({d+9,i-19,d+39,i-19})end
end
B({2,i,477,i});B({2,i-3,477,i-3})
end
B({2,P,2,84});B({477,P,477,84})end
B({0,P+1,479,P+1});B({0,P+2,479,P+2})ac.hatch(0,P+4,479,P+4,470,P+18,-9,P+18,9)return ac.tidy(16)end
end,
[67]=function(a,z,E,G)
return function(d,c,af,dV)local bI=a.oy
c=c+bI;a.oy=0
local b1=0
for M,s in ipairs(af)do b1=E(b1,s)end
local U,bQ=G(20,z(80/b1)),G(18,z(46/#af))if not dV then
a.box(d+8,c-62,68,62);for q=0,3 do for m=0,3 do if not(q==1 and m<#af+b1-1)then a.box(d+15+m*15,c-56+q*15,8,9)else a.ink(d+15+m*15,c-56+q*15,8,9)end end end
a.oy=bI;return
end
local aI=d+42-z(b1*U/2)
for j,s in ipairs(af)do
a.box(aI,c-j*bQ,s*U,bQ+1)for m=1,s do if j==1 and m==1 then a.ink(aI+z(U/2)-3,c-bQ+5,6,bQ-5)else a.ink(aI+(m-1)*U+z(U/2)-3,c-j*bQ+5,6,E(4,bQ-10))end end
local a0=af[j+1]or 0
if s>a0 then
local g,o,bk=aI+a0*U-3,aI+s*U+3,c-j*bQ
local f,aT={},false
for e=0,a0==0 and 12 or 2 do local br,q=g+e,o-e;if br>q then break end;if aT then br,q=q,br end;aT=not aT;f[#f+1]=br;f[#f+1]=bk-e;f[#f+1]=q;f[#f+1]=bk-e end
if a.g.polyline then a.g:polyline(f)end
end
end
a.line(d,c,d+84,c)a.oy=bI
end
end,
[68]=function(aQ,cj,I,fc,a,ae)
return function(j)if j.r then return j.r end
local s,q=ae(j.level or 1,1,5),{{}}if j.fmt==9 then q={{'bread1','ware1','show'},{'wear1','shoes1','office'}}
elseif aQ.retail(j)then
local bp=fc[j.prof or 1]if bp=='tech'and a.year<1925 or j.fmt==1 and bp=='furn'then bp='ware'end
q[1][1]=bp.. 1
for M,w in ipairs(cj)do if#q[1]<s and w[1]~=bp and w[7]==1 then q[1][#q[1]+1]=w[1].. 1 end end
else for e=1,s do q[1][e]=({'a','b','c','a','b'})[e].. 1 end end
j.r=q
if not aQ.retail(j)then j.ext=j.ext or s-1 end
I.sync(j)return q
end
end,
[69]=function(aQ,a5,I,a,t,aX,E,G,W,bb)
return function(j)local q=I.rooms(j)local p=t.Cities()[j.cid]local aM=p and p.class or 1
if j.st and j.st.y==a.year and j.st.cl==aM then return j.st end
local w,d3=aQ.FORMATS[j.fmt],I.gears(j)local n={y=a.year,cl=aM,slots=0,cap=0,dem=0,val=0,n=0,kinds=0,wear=0,total=0}
local bZ,c8={},{}for M,S in ipairs(q)do for M,y in ipairs(S)do
local e,i=bb(y)n.total=n.total+1
if I.works(e)then
local l,b7=d3[i]or d3[1],a5[e]n.n=n.n+1
bZ[e]=(bZ[e]or 0)+1
if bZ[e]==1 then n.kinds=n.kinds+1 end
local b5=w[5]*w[6]*l[2]n.slots=n.slots+E(1,aX(w[5]*l[1]))
n.cap=n.cap+b5
local bL=b5*l[4]*E(0.35,1-0.09*(n.n-1))*(bZ[e]>1 and(b7 and 0.6 or 0.9)or 1)if b7 then bL=bL*b7[6]*(aM<b7[7]and 0.5 or 1)end
n.dem=n.dem+bL
n.val=n.val+b5*(l[3]+(b7 and b7[5]or 0))n.wear=n.wear+l[5]else c8[e]=(c8[e]or 0)+1 end
end end
local function g(e,F)return G(c8[e]or 0,F)end
n.val=W(n.val/E(1,n.cap))+(aQ.retail(j)and 0 or(n.kinds-1))+g('lab',2)n.dem=n.dem*(1+0.08*g('show',2)+0.05*g('dock',1))n.work=1+0.06*g('canteen',1)n.calm=1-0.33*g('canteen',1)n.wear=n.wear/E(1,n.n)*(g('fix',1)>0 and 0.5 or 1)
n.raw=1-0.05*g('store',2)n.del=g('dock',1)>0 and 0.5 or 1
n.power=g('power',1)>0
n.order=2*g('office',2)n.teams=aQ.retail(j)and aX(n.n/3)or n.n
n.keep=E(0,n.total-1)*E(1,W(w[11]*0.25))j.st=n
return n
end
end,
[70]=function(as,a5,b,I,a,cy,bb)
return function(j,g,m,e)local S=I.rooms(j)[g]if not S or not S[m]or not(I.works(e)or as[e])then return false end
local c0=bb(S[m])if c0==e then return false end
if a5[e]and a5[e][8]and a.year<a5[e][8]then a.err=b(false,'Nobody sells that yet. Wait until ')..a5[e][8]..b(false,'.');return false end
if I.works(c0)and not I.works(e)and I.stats(j).n<=1 then a.err=b(false,'This is the last place where the business earns.');return false end
return cy(j,I.roomCost(j,e),function()S[m]=I.works(e)and e.. 1 or e end)
end
end,
[71]=function(b,I,a,G,cy,bb)
return function(j,g,m,i)local S=I.rooms(j)[g]local e,c0=bb(S and S[m]or'empty')local l=I.gears(j)[i]if not I.works(e)or not l or c0==i then return false end
if a.year<l[7]then a.err=b(false,'No such equipment yet. Wait until ')..l[7]..b(false,'.');return false end
return cy(j,I.gearCost(j,i),function()S[m]=e..i;j.cond=G(10,j.cond+1)a.log(b(false,'Business'),j.name..': '..a.lower(I.gearName(j,i))..', '..a.lower(I.name(j,e))..'.')end)end
end,
[72]=function(K,aQ,b,I,L,a,c5,aX,a2)
return function(A,Y)local j=c5.firm(A.fid)if not j or not j.b and not I.canAdd(j,A.fl)then return false end
local aN=Y.crew and A.mat or Y.first
if a2(j)<aN then return false,b(false,'You need ')..a.dollars(aN)..'.'end
if Y.crew and Y.crew>(j.workers or 0)-c5.away(j)then return false,b(false,'There are no free workers.')end
return K.tx(function()aQ.payFrom(j,aN)
local k={k='shop',f=j.id,fl=A.fl,mw=A.mw}if Y.crew then k.cw={f=j.id,n=Y.crew};k.w=c5.crewWeeks(A.mw,Y.crew)else local cv=Y.price-Y.first;k.w=Y.weeks;k.ct={n=L(Y.name),p=Y.pace or Y.n,r=cv,q=aX(cv/Y.weeks),d=Y.late,s=Y.scam,e=Y.early,t=Y.weeks}end
j.b=k
a.log(b(false,'Building'),j.name..b(false,': the extension has begun, weeks: ')..k.w..'.')return true
end)end
end,
[73]=function(aQ,cj,eY,I,fa,f4,bb)
return function(j)local q=I.rooms(j)if I.total(j)>=I.limit(j)then return false end
local bq={}for M,S in ipairs(q)do for M,y in ipairs(S)do bq[bb(y)]=true end end
local e=not bq.a and'a'or not bq.b and'b'or not bq.c and'c'or'a'
if aQ.retail(j)then e='bread';for M,w in ipairs(cj)do if not bq[w[1]]and w[7]==1 then e=w[1];break end end end
for g=1,eY do if g==#q+1 or q[g]and#q[g]<(g==1 and fa or#q[g-1])then f4(j,g,e.. 1);return true end end
end
end,
[74]=function(z,ab,aP,E,G,B,bJ,W,aa)
return function(j,d,u,c,f3)if f3 then
local s=E(1,W(u/45))
local n=u/s
local r=d+u-20
aa(r,c-60,11,60);aa(r-2,c-62,15,3)if j.cond>0 and not j.conserved then for e=0,2 do bJ(r+10+e*9,c-66-e*5,4+e)end end
aP({r-2,c-62,r+13,c-62,r+13,c,r-2,c})for e=0,s-1 do
local g=d+e*n
B({g,c,g,c-22,g+n,c,g,c});for l=1,3 do B({g+3,c-3-l*4,g+n*(1-(3+l*4)/22)-3,c-3-l*4})end
B({g+1,c-22,g+1,c});aP({g,c,g,c-22,g+n,c})end
aa(d-4,c-2,u+8,4)else
local o=G(u+6,150)local g=d+z((u-o)/2)ab(g,c-30,o,20);ab(g+2,c-28,o-4,16);B({g+10,c-10,g+10,c-4});B({g+o-10,c-10,g+o-10,c-4})aa(d-5,c-4,u+10,5);B({d-2,c-7,d+u+2,c-7})
end
end
end,
[75]=function(P,aQ,a5,ac,e1,d4,bO,e7,O,aJ,z,ab,dw,aP,B,bY,dL,aa,bb,ge)
return function(j)local q,b1,U,ah,aI=dw(j)local dM=aQ.retail(j)ac.begin(0,84,479,424,1,0,0,P)ac.at(0,0)for g=#q,1,-1 do
local ao=P-(g-1)*ah
local Z=ao-ah
for m,y in ipairs(q[g])do
local d,e,s=aI+(m-1)*U,bb(y)local n=j.id*3+g*5+m*3
local x,u,p,i=d+5,U-9,Z+4,ao-5
if j.cond<5 then local l=d+8+n*7%(U-24);B({l,Z+4,l+5,Z+12,l+1,Z+18,l+7,Z+27})end
if d4[e]then
local ek=e1[j.prof or 1][d4[e]]if s==1 then bO[1][j.prof or 1](x,u,p,i)elseif s==4 then bO[4](x,u,p,i,j.prof,ek)else bO[s](x,u,p,i,j.prof)end
if ah>60 then dL(x+u-(s==4 and 30 or 44),s==4 and 14 or 44,p+18,ek,s==4 and 0 or 3,0)end
elseif a5[e]then
O[s](x,u,p,i,a5[e][3])if s<3 then if ah>58 then dL(x,u,p+14,a5[e][3],9,n);end;dL(x,u,p+(ah>58 and 29 or 14),a5[e][3],9,n+2)end
else e7[e](x,u,p,i,n)end
if not dM then B({d+4,ao-4,d+U-4,ao-4})else local f={};for l=0,z((U-8)/8)do local T=d+4+l*8;for M,dW in ipairs({T,ao-4,T,ao-1,T,ao-4})do f[#f+1]=dW end end;B(f)end
aa(d-(m==1 and 2 or 1),Z,m==1 and 5 or 3,ah)if m==#q[g]then aa(d+U-2,Z,5,ah)end
aa(d-2,ao-1,U+5,3)if g==#q or m>#q[g+1]then aa(d-2,Z-1,U+5,4)end
aP({d,Z,d+U,Z,d+U,ao,d,ao})end
local a0=q[g+1]and#q[g+1]or 0
if g<#q and#q[g]>a0 then local f,o=aI+a0*U+4,aI+#q[g]*U;B({f,Z-9,o,Z-9,o,Z-2});B({f,Z-5,o,Z-5})end
end
ge(j,aI,#q[#q]*U,P-#q*ah,not dM)if j.b then
local s=j.b.fl
local d=aI+#(q[s]or{})*U+6
local c=P-(s-1)*ah
if d+46<478 then B({d,c,d,c-56});B({d+40,c,d+40,c-56});for e=1,3 do B({d-3,c-e*17,d+43,c-e*17})end;B({d,c,d+40,c-17,d,c-34,d+40,c-51});aa(d+8,c-22,16,4)end
end
B({14,P,14,P-62,24,P-66,24,P-62})ac.tree(466,0,52)if aI>70 then if dM then ac.tree(44,0,46,true)else local i=P;aJ(28,i-4,4);aJ(58,i-4,4);ab(38,i-26,28,18);bY(39,i-25,26,16,6);B({20,i-5,20,i-14,25,i-22,37,i-22,37,i-5,20,i-5})end end
B({0,P+1,479,P+1});B({0,P+2,479,P+2})ac.hatch(0,P+4,479,P+4,470,P+18,-9,P+18,9)return ac.tidy(16)end
end,
[76]=function(as,aQ,cj,e_,b,I,e8,L,a,t,z,a2,W,f9,bb)
return function()local j=f9()if not j then a.screen='business';return end
local S=I.rooms(j)[I.f]local y=S and S[I.c]if not y then a.screen='plant';return end
local _,i=bb(y)local bB=a.go('plant')if I.mode=='gear'and I.works(_)then
a.header(b(false,'Equipment'),I.name(j,_))local c=78
for s,l in ipairs(I.gears(j))do
local fO=a.year<l[7]a.card(8,c,464,116)a.bold(18,c+8,I.gearName(j,s),440,20)local aq=W((l[2]-1)*100)local p={}if aq~=0 then p[#p+1]=b(false,'output ')..(aq>0 and'+'or'')..aq..'%'end
if l[1]<1 then p[#p+1]=b(false,'half the people')end
if l[3]>0 then p[#p+1]=b(false,'price +$')..l[3]end
if l[4]>1 then p[#p+1]=b(false,'buyers +')..W((l[4]-1)*100)..'%'end
if l[5]>1 and#p<3 then p[#p+1]=b(false,'faster wear')end
a.wrap(#p>0 and a.upper(table.concat(p,', '))..'.'or b(false,'Cheap and simple. Nothing to break.'),c+34,440,18,2)if s==i then a.text(18,c+84,b(false,'Installed now'),440,18)elseif fO then a.text(18,c+84,b(false,'Available from ')..l[7]..b(false,''),440,18)
else a.btn(264,c+70,200,42,b(false,'Buy · ')..a.dollars(I.gearCost(j,s)),function()if I.setGear(j,I.f,I.c,s)then a.screen='plant'end end)end
c=c+124
end
a.wrap(b(false,'Old equipment goes for scrap. The firm pays first, then your wallet.'),c+4,444,21,2)
a.bottom(bB);return
end
a.header(b(false,'What will it be?'),b(false,'cash and wallet: ')..a.dollars(a2(j)))local N={}if aQ.retail(j)then for M,w in ipairs(cj)do N[#N+1]={w[1],w[8]and a.year<w[8]and b(false,'from ')..w[8]..b(false,'')or(t.Cities()[j.cid].class or 1)<w[7]and b(false,'town too small')or w[5]>0 and b(false,'dearer by $')..w[5]or b(false,'bought daily')}end
else for M,e in ipairs({'a','b','c'})do N[#N+1]={e,b(false,'workshop')}end end
for M,e in ipairs(aQ.retail(j)and e8 or e_)do N[#N+1]={e,L(as[e][3])}end
for V,w in ipairs(N)do
local d,c=8+(V-1)%2*234,76+z((V-1)/2)*67
a.card(d,c,230,61,function()if w[1]==_ or I.setRoom(j,I.f,I.c,w[1])then a.screen='plant'end end)
a.bold(d+10,c+7,I.name(j,w[1]),212,18)a.text(d+10,c+34,(w[1]==_ and b(false,'now')or a.dollars(I.roomCost(j,w[1])))..' · '..w[2],212,16)end
a.bottom(bB)end
end,
[77]=function(z,E,G,B)
return function(f,gb,ct,aZ)
local dx,dr=1e9,-1e9
for e=2,#f,2 do dx=G(dx,f[e]);dr=E(dr,f[e])end
local aA,aT,ec={},false,0
local function aq()if#aA>=4 then B(aA)end;aA={}end
for c=z(dx)+1,z(dr),gb do
local by,s={},#f
for e=1,s,2 do
local g,o,m,w=f[e],f[e+1],f[e+2]or f[1],f[e+3]or f[2]
if(o<=c)~=(w<=c)then by[#by+1]=g+(m-g)*(c-o)/(w-o)end
end
table.sort(by)if#by~=ec then aq()end
ec=#by
for e=1,#by-1,2 do
local g,o=by[e],by[e+1]if ct then g=g+(o-g)*(1-ct)*(1+(c*7%5-2)*0.12);if aZ then o=o-(o-g)*aZ end end
if o-g>=1 then
if aT then g,o=o,g end;aT=not aT
if#by>2 then B({g,c,o,c})else local F=#aA;aA[F+1],aA[F+2],aA[F+3],aA[F+4]=g,c,o,c end
end
end
end
aq()end
end,
[78]=function(aJ,en,E,G,B,af)
return function(d,i,r,k)k=k or{}local e=r/100
local function x(g)return d+g*e end
local function C(o)return i-o*e end
local w,bS=k.face or 1,k.coat or 1
local cH=k.arms or{15,46,-15,46}local function eA(dO,cb,H,_)local et,eu=(dO+cb)/2+(cb>=dO and 3 or-3),(74+H)/2-5
aJ(x(cb),C(H),E(1,3.4*e),2);en(x(et),C(eu),3.8*e,x(cb),C(H),3*e,_);en(x(dO),C(73),4.8*e,x(et),C(eu),4*e,_)end
if k.hold then k.hold(x,C,e)end
eA(9*w,cH[1]*w,cH[2],bS)local H=89
if k.hat=='cap'then af({x(-8),C(H+3),x(-7),C(H+9),x(0),C(H+11),x(7),C(H+9),x(8),C(H+4),x(8+5*w),C(H+3),x(-8+5*G(0,w)),C(H+3)},1)elseif k.hat=='bowler'then af({x(-12),C(H+3),x(12),C(H+3),x(12),C(H+5),x(7),C(H+5),x(6),C(H+11),x(-6),C(H+11),x(-7),C(H+5),x(-12),C(H+5)},1)
elseif k.hat=='top'then af({x(-12),C(H+3),x(12),C(H+3),x(12),C(H+5),x(7),C(H+5),x(7),C(H+18),x(-7),C(H+18),x(-7),C(H+5),x(-12),C(H+5)},1)elseif k.hat=='helm'then af({x(-9),C(H+2),x(9),C(H+2),x(8),C(H+8),x(1),C(H+12),x(0),C(H+16),x(-1),C(H+12),x(-8),C(H+8)},3)
elseif k.hat=='scarf'then af({x(-8),C(H-8),x(-9),C(H+4),x(0),C(H+10),x(9),C(H+4),x(8),C(H-8),x(5),C(H-2),x(5),C(H+3),x(-5),C(H+3),x(-5),C(H-2)},4)elseif k.fem then af({x(-9),C(H-6),x(-9),C(H+5),x(-3),C(H+10),x(4),C(H+10),x(9),C(H+5),x(9),C(H-6),x(6),C(H-2),x(5),C(H+4),x(-5),C(H+4),x(-6),C(H-2)},1)
else af({x(-8),C(H),x(-7),C(H+7),x(0),C(H+10),x(7),C(H+7),x(8),C(H),x(5),C(H+4),x(-5),C(H+4)},1)end
if k.back then aJ(x(0),C(H),7.4*e,1)else
if r>=60 then B({x(2*w-3),C(H),x(2*w-1),C(H)});B({x(2*w+2),C(H),x(2*w+4),C(H)});B({x(2*w),C(H-4),x(2*w+3),C(H-4)})end
aJ(x(0),C(H),7.4*e,2,8*e)end
if bS~=2 and r>=56 and not k.back then af({x(-3),C(80),x(3),C(80),x(1),C(66),x(0),C(64)},2)end
if k.belt then af({x(-9),C(53),x(9),C(53),x(9),C(50),x(-9),C(50)},bS==1 and 2 or 1)end
if k.fem then af({x(-9),C(78),x(9),C(78),x(8),C(60),x(15),C(16),x(-15),C(16),x(-8),C(60)},bS)
else af({x(-10),C(78),x(10),C(78),x(11),C(60),x(11),C(44),x(-11),C(44),x(-11),C(60)},bS)end
local fR=k.legs or(bS==1 and 4 or 1)local bv=k.step and 7 or 0
for n=-1,1,2 do local aU=n*(5+bv)af({x(aU-3),C(3),x(aU+3+4*E(0,w)),C(3),x(aU+3+4*E(0,w)),C(0),x(aU-3-4*E(0,-w)),C(0),x(aU-3-4*E(0,-w)),C(3)},1)
af({x(n*5-4.4),C(k.fem and 17 or 45),x(n*5+4.4),C(k.fem and 17 or 45),x(aU+3.4),C(3),x(aU-3.4),C(3)},k.fem and 2 or fR)end
eA(-9*w,cH[3]*w,cH[4],bS)end
end,
[79]=function(ac,bo,aP,B,af)
return function(d,i,n,ax)local u,w,r,q=n,n*0.6,n*(ax and 0.9 or 0.45),n*0.42
af({d-u*0.24,i-r*0.2-1,d-u*0.24,i,d-u*0.08,i,d-u*0.08,i-r*(ax and 0.35 or 0.7),d-u*0.24,i-r*(ax and 0.35 or 0.7)},1)
for j=0,ax and 2 or 0 do for e=0,1 do local g,o=d-u*0.5+u*(0.12+e*0.5),i-r*(ax and 0.42+j*0.2 or 0.75);if not(j==0 and e==0 and not ax)then bo(g,o,u*0.16,n*0.13)end end end
bo(d+u*0.2,i-r-q-n*0.16,n*0.1,q*0.7)local g,o,m=d-u*0.56,d+u*0.5,i-r
af({g,m,g+w*0.35,m-q,o+w*0.1,m-q,o,m},4)
ac.hatch(o,m,o+w*0.5,m-3,o+w*0.5,i-3,o,i,3);B({o,i,o+w*0.5,i-4,o+w*0.5,m-4,o+w*0.1,m-q});aP({o,i,o+w*0.5,i-4,o+w*0.5,m-4,o+w*0.1,m-q,o,m})bo(d-u*0.5,m,u,r)end
end,
[80]=function(b,e6,a,d8,aJ,bC,aP,B,ey,af,bt)
return function(b_,gl)local d,c=240,190
e6.show('seal'..b_,60,92,420,290,function()if b_==0 then
for y=-1,1,2 do local g=d+y*40
for e=0,4 do B({g-24,c-46+e*20+y*3,g+24,c-46+e*20+y*3})end
local bV,ew=d+y*9,d+y*78
af({ew,c-72+y*4,bV+y*4,c-72-y*4,bV-4,c-50,bV+5,c-30,bV-5,c-8,bV+6,c+14,bV-4,c+36,bV+3,c+66,ew,c+70+y*4},y>0 and 3 or 2)
end
return
end
for l=0,5 do B({d-19,c-8+l,d-6,c+8+l,d+22,c-22+l})end
aP({d-20,c-8,d-6,c+14,d+23,c-22,d+22,c-16});aP({d-20,c-9,d-5,c+6,d-6,c+14})aJ(d,c-2,33,2);aJ(d,c-2,37,1)if b_==3 then aJ(d,c-2,43,2)end
if b_>=2 then for y=-1,1,2 do for e=0,8 do
local g=ey*(0.42-e*0.12);local ay,bg=d+y*bC(g)*60,c-2+bt(g)*60
local at,T=-bt(g)*y,-bC(g)*-1
local a7,a8=y*(bC(g)*0.55+bt(g)*0.85),bt(g)*0.55-bC(g)*0.85
af({ay,bg,ay+a7*9-a8*5,bg+a8*9+a7*5,ay+a7*21,bg+a8*21,ay+a7*9+a8*5,bg+a8*9-a7*5},y*(at+T)>0 and 1 or 3,1)
a7,a8=y*(-bC(g)*0.5+bt(g)*0.8),-bt(g)*0.5-bC(g)*0.8
af({ay,bg,ay+a7*7-a8*4,bg+a8*7+a7*4,ay+a7*15,bg+a8*15,ay+a7*7+a8*4,bg+a8*7-a7*4},1,1)end end end
for y=-1,1,2 do af({d+y*4,c+36,d+y*26,c+30,d+y*40,c+84,d+y*27,c+78,d+y*20,c+90},y>0 and 4 or 2)end
if b_==3 then for e=0,35 do local g=e*ey/18;local q,n=e%2==0 and 92 or 100,e%2==0 and 112 or 106;if bt(g)<0.75 then B({d+bC(g)*q,c+bt(g)*q*0.9,d+bC(g)*n,c+bt(g)*n*0.9})end end end
end)a.bold(10,296-a.oy,gl or b(d8[b_+1][1],d8[b_+1][2]),460,30,true)
end
end,
[81]=function(t,ap,dj,G)
return function(aZ,_)local bi=t.Cities()[aZ]local N={}for h,p in ipairs(t.Cities())do
if h~=aZ and not p.ghost and p.country==bi.country then
local Q=_=='work'and(p.now or 0)>0 or _=='study'and p.services and p.services[2]and p.services[2].open>0
or _=='fair'and p.class>=2 or _=='audit'or _=='aid'if Q then N[#N+1]={h,dj(aZ,h)-p.class*(_=='fair'and 14 or 3)+ap(16)}end
end
end
if#N==0 then return nil end
table.sort(N,function(g,o)return g[2]<o[2]end)return N[ap(G(3,#N))][1]
end
end,
[82]=function(bn,aL,b,L,bP,ag,a,t,z,fK,X)
return function(h,_,bh,fz,dl)local aZ=t.S(a.hero)local r=fK(aZ,h)ag.cur={c=h,h=aZ,k=_,s=X(),e=X()+bh+z(r/20),p=0,n=5+z(bh/2),d=-1,u={},f=dl,m=fz}local V=bn.current
if V and not dl then V.leaveUntil=ag.cur.e+4 end
ag.quiet=true
local Q=bP.ride(r,'ride',t.Cities()[h].cells[1])ag.quiet=nil
if not Q then ag.cur=nil;return false end
ag.cur.e=X()+bh
if V and not dl then V.leaveUntil=ag.cur.e+4 end
a.Items.syncHousing()a.log(b(false,'Business trip'),t.title(t.Cities()[h])..', '..L(aL[_][1])..b(false,', days: ')..bh..'.')
return true
end
end,
[83]=function(c1,K,al,bn,av,b,d5,aR,L,ag,a,ff,ap,E,X)
return function(v)local m,g,f=ag.cur,c1[v],a.person
if not m or not ag.away()or m.u[v]then return false end
if X()>m.e then a.err=b(false,'Time is up, go home.');return false end
if f.energy<g[3]+4 then a.err=b(false,'Not enough energy. Sleep on it.');return false end
if g[6]=='gift'and f.cash<4 then a.err=b(false,'You need $4.');return false end
if not ff.spend(g[2]*60)then return false end
return K.tx(function()m.u[v]=1
f.energy=E(0,f.energy-g[3])local Q=g[5]==0 or ap(12)<=(f.stats[g[5]]or 5)+2
local aU,dP,bW=Q and g[6]or g[8],Q and g[7]or g[9],Q and g[4]or 0
local n=L(dP)local fx=bn.current and bn.current.craftId or 11
if aU=='pal'then
local s=al.mayor({originId=m.c*31+v*7+X()})av.addContact(s,L(d5[ap(#d5)]),m.c,14)n=n..b(false,' A new acquaintance: ')..s..'.'elseif aU=='bribe'then
local s=8+ap(10);f.cash=f.cash+s;f.mood=E(0,(f.mood or 60)-8);n=n..' +$'..s..'.'if ap(100)<=25 and a.EduLaw then a.EduLaw.openCase(m.c,b(false,'A bribe at an inspection'),90,14,3);n=n..b(false,' You were seen.')end
elseif aU=='gift'then f.cash=f.cash-4;m.g=1
elseif aU then
local y={}for e,T in pairs(aU)do if e=='p'then bW=T elseif e=='craft'then y.craft={fx,T}else y[e]=T end end
n=n..' '..aR.fx(f,y,{})end
if bW~=0 then m.p=E(0,m.p+bW);if bW>0 then m.d=X()end end
ag.msg=n..(bW~=0 and b(false,' Task: ')..(bW>0 and'+'or'')..bW..'.'or'')
return true
end)end
end,
[84]=function(aG,bn,av,b,aR,ag,a,ae,G,X,W)
return function()local m,V,f=ag.cur,bn.current,a.person
local i=ag.grade()ag.cur,ag.msg=nil,nil
ag.count=ag.count+1
local n=''
if m.g then
for M,e in ipairs(av.contacts)do if e.cid==m.h then e.trust=ae((e.trust or 20)+3,0,100)end end
if a.Family and a.Family.p then a.Family.p.love=G(100,(a.Family.p.love or 50)+6)end
f.mood=ae((f.mood or 60)+4,0,100)n=b(false,' The presents were welcome.')
end
if m.f then
for M,j in ipairs(a.Biz.firms)do if j.id==m.f then
local F=({1,1.12,1.25,1.4})[i]if F>1 then j.deal={m=F,w=8};n=n..b(false,' Orders: sales +')..W((F-1)*100)..b(false,'% for eight weeks.')end
end end
elseif V then
local a1=W(V.weeklyPay*({0,0.1,0.25,0.45})[i])if a1>0 then f.cash=f.cash+a1;n=n..b(false,' Bonus $')..a1..'.'end
local ai=({0,1,3,6})[i]+(m.k=='study'and i>1 and 3 or 0)if ai>0 then aG.gainCraft(f,V.craftId or 3,ai);n=n..' '..aG.craftName(V.craftId or 3)..' +'..ai..'.'end
if i==4 or i==3 and m.k=='study'then
f.hasRec=true
if(V.raises or 0)<6 then V.basePay=(V.basePay or V.weeklyPay)+(i==4 and 3 or 2);V.raises=(V.raises or 0)+1;V.weeklyPay=bn.effectivePay(f,V.basePay,V.craftId or 3);n=n..b(false,' Your pay is now $')..V.weeklyPay..b(false,' a week.')end
elseif i==1 then f.stress=G(100,(f.stress or 0)+10);ag.next=X()+90 end
V.leaveUntil=0
end
a.log(b(false,'Business trip'),({b(false,'Back with nothing.'),b(false,'It went as usual.'),b(false,'The job is done.'),b(false,'A brilliant trip.')})[i])
aR.push('trip_end',{c=m.c,g=i,m=n})end
end,
[85]=function(K,bn,aL,b,ag,a,t,dj,a_,E,W)
return function(j)local aZ,f=t.S(a.hero),a.person
if ag.cur then a.err=b(false,'You are on a trip already.');return false end
if not aZ or aZ~=j.cid then a.err=b(false,'The samples are in the firm\'s store: go there first.');return false end
if j.deal then a.err=b(false,'Orders from the last fair are not done yet.');return false end
local h=ag.place(aZ,'fair')if not h then a.err=b(false,'No fairs nearby: it takes a bigger town in your country.');return false end
local aN=14+W(dj(aZ,h)*1.2)+4*aL.fair[3]
a.confirm(b(false,'Take the goods to a trade fair?'),t.title(t.Cities()[h])..b(false,', days: ')..aL.fair[3]..b(false,'. Tickets, a stall and a hotel: ')..a.dollars(aN)..b(false,'. The better it goes, the more orders you get for eight weeks.'),function()
if f.cash+E(0,j.cash)<aN then a.err=b(false,'You need ')..a.dollars(aN)..'.';return end
bn.guardLeaveTown(t.Cities()[h].cells[1],function()K.tx(function()a.Biz.payFrom(j,aN);if a_(h,'fair',aL.fair[3],0,j.id)then a.screen='mission'end;return true end)end)
end,b(false,'Go'))end
end,
[86]=function(c1,aL,b,L,ag,a,t,z,az,X)
return function()local m=ag.cur
if not m then a.screen=t.S(a.hero)and'place'or'map';return end
local a0=X()>=m.e
a.header(b(false,'Business trip'),t.title(t.Cities()[m.c])..b(false,' · days left ')..az())a.bold(16,76,b(false,'Done'),100,19)for e=1,m.n do local u=z(300/m.n);local d=120+(e-1)*u;if e<=m.p then a.ink(d,80,u-5,14)else a.box(d,80,u-5,14)end end
a.bold(424,76,m.p..'/'..m.n,50,19)local c=a.wrap(ag.msg or L(aL[m.k][2])..b(false,' A working day without extra tasks still gives one point.'),106,444,22,5)+8
if ag.away()then
for v,g in ipairs(c1)do
if(not g[10]or g[10]==m.k)and c<560 then
local cM=m.u[v]a.card(8,c,464,58,not cM and not a0 and function()ag.act(v)end or nil)a.bold(18,c+6,L(g[1]),440,18)a.text(18,c+31,cM and b(false,'done')or g[2]..b(false,' h · energy -')..g[3]..(g[4]>0 and b(false,' · task +')..g[4]or g[4]<0 and b(false,' · task ')..g[4]or'')..(g[5]>0 and b(false,' · with luck')or''),440,16)
c=c+64
end
end
else a.wrap(b(false,'You are not in the town you were sent to. You can go home from here, the fare is paid.'),c,444,24);c=c+80 end
local i=ag.grade()a.btn(8,622,464,58,b(false,'Go home · ')..({b(false,'failed'),b(false,'so-so'),b(false,'good'),b(false,'brilliant')})[i],function()
if a0 or i>=3 then ag.back()else a.confirm(b(false,'Go home early?'),b(false,'The job is not done: there will be hardly any bonus.'),ag.back,b(false,'Go home'))end
end)a.bottom(a.go('place'))
end
end,
[87]=function(b,cE,aj,a,t)
return function(bK)local f=a.person
local d1,I,dX,c4=a.EduLaw,a.Politics,a.Biz,a.Jobs
if d1 and(d1.prisonDays or 0)>0 then return b(false,'Prisoner')end
if I and I.mayorCid>0 then return b(false,'Mayor of ')..t.title(t.Cities()[I.mayorCid])end
local ax,s,cL
for M,j in ipairs(dX and dX.firms or{})do if j.illegal then cL=true else s=(s or 0)+1;if not ax or j.fmt*10+(j.level or 1)>ax.fmt*10+(ax.level or 1)then ax=j end end end
if ax then
local bx=ax.fmt==9 and b(false,'Department store owner')or ax.fmt>=5 and((ax.level or 1)>=3 and b(false,'Plant owner')or b(false,'Factory owner'))or ax.fmt>=3 and b(false,'Workshop owner')or b(false,'Business owner')
return bx..(s>1 and b(false,', firms: ')..s or'')end
if cL then return b(false,'Shadow dealer')end
if c4 and c4.current then return c4.current.posTitle or f.jobTitle or''end
if f.traits and f.traits.record and cE.freed then return b(false,'Former prisoner')end
return cE.vetText(f)or aj.originTitle()end
end,
[88]=function(aG,b,cE,a,t,ae,ap,E)
return function(f,bh)if(a.Politics and a.Politics.mayorCid or 0)>0 then a.err=b(false,'A mayor is not called up.');return false end
local bs,a2,ee=a.Jobs and a.Jobs.current,f.cash,f.rentDebt
if bs then a.Jobs.quit();bs.shiftsDone,bs.owed,a2=0,0,f.cash end
local b8=a.noEvents;a.noEvents=true
local em=a.Week.newLedger(f)for M=1,bh do
f.satiety=E(f.satiety,60);f.energy=E(f.energy,60);f.illness=0;f.health=E(f.health,45)em.stopReason=nil;f.cash,f.rentDebt=E(f.cash,a2),ee
if a.Week.passNight(em,'dorm')=='dead'then break end
end
a.noEvents=b8
if not f.alive then return''end
aG.gainCraft(f,24,18);f.cash=E(f.cash,a2)+45;f.rentDebt=ee
f.stress=ae((f.stress or 0)+28,0,100)local aq,l='',ap(100)local er=ap(100)<=25+aG.craftLevel(f,24)/4
if l<=5 then f.alive=false;f.health=0;f.deathCause='violence';a.EduLaw.checkDeathBio();return b(false,'You did not come back.')
elseif l<=30 then f.health=E(20,f.health-30);aq=b(false,'Wounded: a month in hospital. ')end
if bs and t.S(a.hero)==bs.cid then a.Jobs.current=bs;f.job,f.jobTitle=bs.roleId,bs.posTitle..' · '..(bs.employer or'');aq=aq..b(false,'Your post was kept for you. ')end
f.vet={y=a.year,w=1,m=er and 1 or 0,live=1}cE.add(b(false,'The front. ')..aq,true)return b(false,'Two months of mud, tobacco and a silence that rings in the ears. ')..aq..(er and b(false,'A medal on your chest. ')or'')..b(false,'How the war ends will be decided without you.')
end
end,
[89]=function(av,b,R,aR,a,t,ap,z,E,G,X)
return function(bh)local h=t.S(a.hero)local cf=bh>7 and R.town(h)or h
R.from=nil
if cf and cf~=h then
R.from=h
if a.Runs then a.Runs.cur=nil end;if a.Trip then a.Trip.cur=nil end
a.hero=t.cityHex(cf);a.sel,a.center=a.hero,a.hero
a.Items.onHexEnter(a.hero);a.Transit.syncHere();t.updateRoutes()av.onArrive(cf);if a.Store.swapActiveTown then a.Store.swapActiveTown(cf)end
a.log(b(false,'Court'),b(false,'Your town has no prison. A barred railway car took you to ')..t.title(t.Cities()[cf])..'.')end
if bh>7 and a.Purse then a.Purse.seize()end
R.act,R.resp,R.guard,R.dig,R.total,R.served='quiet',15+G(25,(a.Under and a.Under.rank or 0)*10),50,0,bh,0
R.terms,R.asked,R.next=R.terms+1,-99,X()+8+ap(4)aR.q={}if a.Events then a.Events.pending=nil end
if a.Social then a.Social.pendingReq=nil end
local I=a.Politics
if I then
for h,j in pairs(I.fame)do I.fame[h]=j<0 and j or z(j*0.45)end
if a.Mayor then a.Mayor.fall(b(false,'The sentence is in force: you are no longer mayor.'))end
end
for M,m in ipairs(av.contacts)do m.trust=E(5,z((m.trust or 14)*0.75))end
if R.terms<=2 then aR.push(R.terms==2 and'jail_back'or'jail_first',{})else R.next=X()+3 end
end
end,
[90]=function(K,bl,aG,b,R,a,ae,ap,z,X)
return function()local f=a.person
local o=a.Code.board()-R.served
if o>0 then return false,R.kind=='death'and b(false,'The board does not hear those sentenced to death.')or b(false,'You may ask in: ')..a.Code.span(o)..'.'end
if X()-R.asked<14 then return false,b(false,'The board meets every two weeks.')end
return K.tx(function()R.asked=X()local fu=ae(R.guard-10+f.stats[5]*2+z(aG.craftLevel(f,14)/3)-R.terms*8-(R.kills or 0)*12,3,92)
if ap(100)<=fu then
bl.prisonDays=1;R.kind,R.kill=nil,nil
a.err=b(false,'The board agreed: you are free tomorrow.')else a.err=b(false,'The board refused. Work and good terms with the guards help.')end
return true
end)end
end,
[91]=function(K,bl,b,R,a,t,z,E,G)
return function(Q)local f=a.person
return K.tx(function()R.e=nil
if Q then
local az=bl.prisonDays
bl.prisonDays=0
local h=t.S(a.hero)or 1
local fP=bl.openCase(h,b(false,'Escape'),200,G(25*365,az)+40+G(365,z(az/4)),10)fP.kills=R.kills;R.kind,R.kill,R.kills=nil,nil,nil
if a.Past then a.Past.add(b(false,'Escaped from prison. This country is now looking for you.'),true)end
a.err=b(false,'You are out. Better cross the border within ten days.')a.screen=t.S(a.hero)and'place'or'map'else
R.dig=20;R.guard=E(0,R.guard-30)local be=R.late(25);bl.prisonDays=bl.prisonDays+be;R.total=R.total+be;f.health=E(8,f.health-10)
a.err=b(false,'Caught in the yard. Term +')..a.Code.span(be)..'.';a.screen='prison'end
return true
end)end
end,
[92]=function(eT,K,bl,b,R,L,a,t,G)
return function()local f=a.person
if not a.jailed()then a.screen=t.S(a.hero)and'place'or'map';return end
if R.e then a.screen='escape';return end
local w=bl.prisonDays
a.header(b(false,'Prison of ')..t.title(t.city(a.hero)),a.Code.left()..(R.terms>1 and b(false,' · sentence number ')..R.terms or''))a.bar(70,b(false,'Health'),f.health,100)a.bar(102,b(false,'Stress'),f.stress or 0,100)
a.bar(134,b(false,'Respect'),R.resp,100)a.bar(166,b(false,'Guards'),R.guard,100)a.bold(16,202,b(false,'How the days are spent'),448,19)for v,g in ipairs(eT)do
local c=230+(v-1)*60
local ba=R.act==g[1]a.card(8,c,464,55,function()K.tx(function()R.act=g[1]end)end)
if ba then a.box(11,c+3,458,49);a.box(12,c+4,456,47)end
a.bold(20,c+5,(ba and'● 'or'')..L(g[2])..(g[1]=='dig'and R.dig>0 and' · '..R.dig..'%'or''),440,19)a.text(20,c+30,L(g[3]),440,16)end
a.btn(8,598,110,56,b(false,'Day'),function()a.Week.advanceTurn(1)end)
a.btn(126,598,110,56,b(false,'Week'),function()a.Week.advanceTurn(G(7,w))end)a.btn(244,598,110,56,b(false,'Month'),function()a.Week.advanceTurn(G(30,w))end)a.btn(362,598,110,56,w<365 and b(false,'To the end')or b(false,'Year'),function()a.Week.advanceTurn(G(365,w))end)
if R.dig>=100 then a.btn(8,660,149,56,b(false,'Escape!'),function()a.confirm(b(false,'Escape tonight?'),b(false,'If caught, the term grows by a tenth. If you get away, this country will look for you.'),R.escape,b(false,'Escape'))end)
else a.btn(8,660,149,56,b(false,'Parole'),function()local Q,F=R.parole();if not Q then a.err=F end end)end
a.btn(165,660,150,56,b(false,'Petitions'),a.go('plea'))a.btn(323,660,149,56,b(false,'Menu'),a.go('menu'))a.text(16,728,b(false,'Life goes on outside. A record closes the town hall'),448,17)
a.text(16,750,b(false,'and public service for three years.'),448,17)end
end}