return{[1]=function(E,aJ,c,N,bn,a0,ah,w,a,x,u,bx,A,s)
return function(g)local f,i=N.s,a.person;local e=f.k and f.who[g];if not e or not bx()then return false end
return E.tx(function()local aa=aJ[f.k];local bh=g==f.g;f.done[aa.id]=bh and 2 or 1;f.last=s()
if bh then
local h=20+x.Cities()[f.c].class*15+u(40);i.cash=i.cash+h;a0.addFame(f.c,12);bn.xp(30);i.mood=A(100,(i.mood or 60)+15);f.won=(f.won or 0)+1
f.fin=ah.say(aa.e,e)..c(-11692)..a.dollars(h)..'.';a.Past.add(c(-11693)..w(aa.t)..'.')
else
local z=f.who[f.g];a0.addFame(f.c,-8);i.stress=A(100,(i.stress or 0)+10)f.fin=ah.say({'2sk','2sk'},e)..c(-11695)..z.n..'. '..c(-11696)
end
f.ft,f.k=aa.t,nil;return true
end)end
end,
[2]=function(aJ,c,N,bp,w,a,x,p,s)
return function()local f=N.s
if not f.k then
if not f.fin then a.screen='deals';return end
a.header(c(-11690),w(f.ft));a.wrap(f.fin,96,444,30);a.bottom(function()f.fin=nil;a.screen='deals'end);return
end
local aa=aJ[f.k]a.header(w(aa.t),x.title(x.Cities()[f.c])..c(-11698)..p(0,f.by-s()))
a.wrap(w(aa.x),72,448,22,4);a.tabs({c(-194),c(-4312)})local d=210
if a.filter==1 then
for g,e in ipairs(f.who)do
local bc=e.met or 0;a.card(8,d,464,83);a.Face.who(12,d+8,0.62,{name=e.n,cid=f.c,fem=e.f})a.bold(88,d+4,e.n,270,18);a.text(88,d+26,w(bp[e.r]),270,15)
local B={};for y=1,bc*2 do B[#B+1]=N.trait(e,y)end
a.wrapAt(B[1]and table.concat(B,', ')or c(-11699),88,d+44,274,18,2)if bc<2 then a.btn(370,d+3,98,38,c(-11700),function()N.talk(g)end)end
a.btn(370,d+42,98,38,e.no and c(-11701)or c(-11702),function()e.no=not e.no or nil end)
if e.no then a.line(88,d+14,360,d+14);a.line(88,d+15,360,d+15)else a.hit(8,d,356,83,function()a.confirm(e.n..'?',c(-11703),function()N.accuse(g)end,c(-11704))end,e.n)end
d=d+86
end
if f.say then a.wrapAt(f.say,14,d+2,452,20,2)else a.wrapAt(c(-11705),14,d+2,452,20,2)end
else
for g=1,5 do
local aj=f.cl[g];if aj[3]then a.card(8,d,464,74)else a.btn(8,d,464,74,'',function()N.look(g)end)end
a.bold(20,d+7,w(aa.p[g]),330,19);a.wrapAt(aj[3]and N.clue(g)or c(-11706),20,d+32,440,20,2);if g>3 then a.text(330,d+8,c(-11707),130,16)end;d=d+80
end
a.wrap(c(-11708),d+6,444,24)end
a.bottom(a.go('deals'))end
end,
[3]=function(c,au,N,bo,w,a)
return function()local b=N.no();local o=au[b];local e=au[b+1]
a.header(w(o.t),a.year..c(-11855))local d=a.wrap(w(bo[o.id][1]),84,444,26)+16
a.bold(16,d,c(-11856),448,20);d=d+34
for V,S in ipairs(o.r)do a.ink(18,d+8,7,7);d=a.wrapAt(w(S),38,d,424,25,2)+8 end
local Q=N.s.lend;if Q then d=a.wrap(c(-11857)..a.dollars(Q.v)..c(-11858),d+10,444,25)+6 end
d=d+12;for g=1,#au do local q=20+(g-1)*49;a.box(q,d,40,22);if g==b then a.ink(q+3,d+3,34,16)end;a.text(q-4,d+26,tostring(au[g].y),50,14)end
if e then a.wrap(c(-11859),d+56,444,25)end
a.bottom(a.go('self'))end
end,
[4]=function(E,ar,c,j,a,X,A,aU)
return function(b,ab)j.fit(b)if not j.canUni(b)then aU(b,c(-11883));return false end
local h=X(ab==1 and j.PRICE.uni or ab==2 and j.PRICE.dear or j.PRICE.gift)if ab<3 and b.st[4]<(ab==1 and 5 or 6)then aU(b,ab==1 and c(-11884)or c(-11885));return false end
if ar.need(a.person,h)then return false end
E.tx(function()a.person.cash=a.person.cash-h;b.uni={k=ab==1 and 1 or 2,y=a.year+5};b.away,b.sch,b.tut=true,nil,nil;b.bond=A(100,b.bond+6);a.log(c(-2397),b.n..(ab==1 and c(-11886)or c(-11887)))end)
aU(b,ab==3 and c(-11888)or c(-11889))
return true
end
end,
[5]=function(l,c,j,bq,a,u,p,A,s,L)
return function(b,g)j.fit(b);local k=l.kidAge(b)
if b.uni and a.year>=b.uni.y then b.edu,b.dear=4,b.uni.k==2 or nil;b.uni=nil;b.r=p(b.r or 1,b.dear and 2 or 1);a.log(c(-2397),b.n..c(-12001))end
if k>=6 and k<=18 and not(b.away and not b.sch)then
local D=function(h,y)if u(100)<=h then j.lift(b,y)end end
if b.sch==2 then D(48,4);D(40,5)elseif b.sch==3 then D(45,4);D(45,2);b.bond=p(0,b.bond-4)elseif(b.edu or 1)>=2 then D(22,4)end
if b.tut then if b.craft and u(2)==1 then b.lv=A(60,(b.lv or 5)+6)else D(60,4)end end
if b.bond>=70 then D(18,u(6))end
end
if k>=18 and b.away and not b.uni then
b.r=b.r or 1
local ao=A(4,(b.edu or 1)+1)if b.r<ao and u(100)<=5+b.st[4]+b.st[2]+(b.dear and 8 or 0)+(b.ch=='work'and 5 or 0)then b.r=b.r+1;a.log(c(-2397),b.n..': '..j.job(b)..'.')elseif b.r>1 and u(100)<=5 then b.r=b.r-1 end
b.cash=A(2000000,L((b.cash or 0)*1.03+bq[b.r]*(b.dear and 1.5 or 1)))
if not b.sp and k>=20 and k<=50 and u(100)<=16 then local h,ay=a.Foe.somebody(nil,not b.f);b.sp={n=h,f=ay,by=a.year-k+u(7)-4};j.s.due={'kn_wed',g,h}end
if b.sp and#(b.gk or{})<4 and k>=21 and(b.f and k or a.year-b.sp.by)<=43 and u(100)<=22 then
local ay=u(2)==1;local h=l.freeName(ay,u(8));b.gk=b.gk or{};b.gk[#b.gk+1]={n=h,f=ay,b=s(),by=a.year,m=a.current(),d=A(28,a.day)};j.s.due={'kn_grand',g,h}
end
end
end
end,
[6]=function(E,l,ae,aZ,c,j,ah,a,x,C,u,aP,m,p,A,s)
return function(g)local t=a.person
local b,e=l.kids[g],l.p
if not t or t.alive or not(b or g=='sp'and e or g=='far')then return false end
return E.tx(function()local aX,i=0,nil
local W=t.homeCid and t.homeCid>0 and t.homeCid or t.home
if b then
j.fit(b)local aH=p(0,16*365+4-(s()-b.b));aX=m(aH/365)
if aH>0 then
local bS=a.year
local D,G,d=a.future(aH)a.day=D;a.date(G);a.year=d;a.elapsed=s()+aH
for bT=bS+1,d do E.emit('year_end',bT)end
end
end
local v=g=='far'and aP(t)local K=b and l.kidAge(b)or v and v.age or a.year-e.by
local bf=l.surname
local M,a9={},b and b.f or v and v.f or not b and not v and e.f
local aA=b and b.st or v and v.st or j.mate(e)for y=1,6 do M[y]=C(aA[y],2,9)end
local a4,ap={},b and(b.away and p(0,K-18)or 0)or p(0,K-20)local aj=b and(b.craft or ap>0 and({4,2,5,11,9,14})[j.best(b)])or v and v.craft or g=='sp'and(e.craft or 8)
if aj then a4[aj]=C((b and b.lv or 14)+ap*3,5,80)end
local bJ=b and 0.8 or v and 0.5 or 0.9
local a2=p(6,m(t.cash*bJ))+(b and b.cash or 0)i={name=(b and b.n or v and v.n or e.n:match('^%S+'))..' '..bf(t.name,a9),sex=a9 and 2 or 1,age=K,m=b and b.m or 7,day=b and b.d or 1,birthY=b and b.by or a.year-K,
stats=M,home=W,startCid=x.S(a.hero)or t.home,familyTier=t.cash>=400 and 3 or t.cash>=80 and 2 or 1,edu=b and((b.uni and 3)or b.edu or 1)or M[4]>=7 and 3 or 2,cash=a2,chronic=0,housing='none',homeCid=0,health=C(96-p(0,K-35),55,96),energy=85,satiety=75,
mood=50,stress=20,happy=60,illness=0,sleepDebt=0,rations=2,meds=0,bagType=p(1,t.bagType or 1),tent=t.tent,skills={work=10+A(40,ap*3),nav=10,drive=0,count=M[4]*4},crafts=a4,travel=0,alive=true,weeksExp=ap*40,hasRec=not b or b.bond>=60 or ap>3,rentDebt=0,traits={},noKin=true,look=b and a.Face.kid(b)or nil,
}local bA,bu,br,a5=ae.ownedHome,ae.flats,ae.bag,a.Under and a.Under.deadNpcs
for V,h in ipairs({'edu_law','politics','underworld','jobs_career','items_housing','time_week'})do
local G=E.mods[h]if G then
if G.reset then G.reset()elseif G.unpack then G.unpack(nil)end
if G.setExtra then G.setExtra({})end
a.Scene.shut();E.coldDrop()end
end
ae.ownedHome,ae.flats,ae.bag=bA,bu,br
if a5 then a.Under.deadNpcs=a5 end
local bD=g=='sp'and 0.8 or 0.5
for V,n in ipairs(aZ.contacts)do n.trust=p(12,m((n.trust or 14)*bD))end
local f={next=s()+60}local ba,P,bb,aQ={},{},nil,l.kids
if g=='sp'then
P=aQ;for V,n in ipairs(P)do j.fit(n);a.Face.kid(n)end
f.nan=j.s.nan;f.hello={'kn_widow'}elseif b then
if e and a.year-e.by<80 then ba[1]={n=e.n,f=e.f,by=e.by};i.noKin=false;W=e.cid;i.home=W end
local as
for y,n in ipairs(aQ)do
if y~=g then
local aF=n.n..' '..bf(t.name,n.f)local bs=aZ.addContact(aF,n.f and c(-12004)or c(-12005),W,0);bs.trust=C(40+m(n.bond/3),40,80)if l.kidAge(n)>=16 and not as then as={n=aF,f=n.f}end
end
end
if as and a2>=100 then as.d=#aQ;f.share=as end
if b.sp and a.year-b.sp.by<85 then bb={n=b.sp.n,f=b.sp.f,by=b.sp.by,cid=W,love=70,st=3,seen=s(),craft=u(20)}end
for V,n in ipairs(b.gk or{})do P[#P+1]={n=n.n,f=n.f,b=n.b,by=n.by,m=n.m,d=n.d,bond=60,edu=m((s()-n.b)/365)>=7 and 2 or 1,done=m((s()-n.b)/365)}end
else f.hello={'kn_far',t.name}end
local bw=l.gen+(g=='sp'and 0 or 1)l.p,l.kids,l.kin,l.due,l.want,l.gap,l.gen=bb,P,ba,nil,false,s()+30,bw
j.s=f
ah.q={}a.person=i
if x.Cities()[W]and not x.Cities()[W].ghost then a.hero=x.cityHex(W)end
i.start=a.hero;i.startCid=x.S(a.hero)or W
a.sel,a.center=a.hero,a.hero
a.hour,a.minute,a.layerKey=8,0,nil
x.updateRoutes()ae.syncHousing()local bP=g=='sp'and c(-12006)or v and c(-12007)or c(-12008)
if a.Past then
a.Past.before={{i.birthY,bP..t.name..(b and c(-12009)or'.')},{a.year,c(-12010)..a.dollars(i.cash)..c(-12011)}}
a.Past.life,a.Past.seen,a.Past.freed={},{},nil
a.Past.add(c(-12012)..t.name..'.',true)end
if a.Politics and a.Politics.addFame then a.Politics.addFame(i.startCid,6+(b and b.dear and 6 or 0))end
a.log(c(-12013),i.name..c(-12014)..K..c(-12015)..(aX>0 and c(-12016)..aX..'.'or''))
if a.Dream then a.Dream.heir()end
if a.Mogul then a.Mogul.heir()end
if a.Pal then a.Pal.heir(t.name)end
if a.Clan then a.Clan.heir(t)end
for V,h in ipairs({'Goal','Temper','Secret','Fork','Opus','Dare','Heist','Axe','Stake'})do if a[h]and a[h].heir then a[h].heir(t)end end
if b then a.Temper.give(b.ch)end
if ap>0 and i.startCid then a.Jobs.begin(i,i.startCid,75)end
if a.Story then a.Story.goal,a.Story.goalDone=0,false;if not a.noStory then a.Story.start('legacy',i.startCid)end end
a.nav,a.err={},nil
a.screen=a.Story and a.Story.pending and'story'or'place'
return true
end)end
end,
[7]=function(E,l,F,ar,c,j,a,C,u,m,bz,p,A,s,bL)
return function()local i,b=a.person,l.kids[l.sel]if not b then a.screen='family';return end
j.fit(b)local k=l.kidAge(b)a.header(b.n..', '..k,(b.f and c(-12027)or c(-12028))..string.format('%02d.%02d.%d',b.d or 1,b.m or 1,b.by))
a.card(8,68,116,128);a.Face.draw(12,74,1.08,a.Face.kid(b),k,b.bond>=60 and 1 or b.bond<25 and 2 or nil)a.text(136,72,c(-2393)..b.bond..'/100',330,18);a.box(136,96,330,12);a.ink(138,98,m(326*C(b.bond,0,100)/100),8)local f=b.away and k>=18 and not b.uni and j.job(b)..'. 'or''
f=f..(k<7 and c(-12029)or c(-12030)..j.learning(b)..'.')..(b.craft and f==''and' '..c(-12031)..F.craftName(b.craft)..'.'or'')
..(b.sp and' '..c(-2643)..b.sp.n..(b.gk and c(-12032)..#b.gk or'')..'.'or'')a.wrapAt(f,136,116,330,21,4)a.text(16,204,c(-12033)..j.trait(b),448,17)local d=bL(b,230)if b.away then
a.btn(8,d,464,56,c(-12034),function()
if(b.day or-9)>s()-7 then a.err=c(-12035);return end
if not a.Week.spend(30)then return end
E.tx(function()b.day=s();b.bond=C(b.bond+4,0,100)end)a.err=c(-12036)end);d=d+64
if k>=18 then
a.btn(8,d,464,56,c(-12037)..a.dollars(ar.part(0.1,10,50000)),function()j.give(b)end);d=d+64
a.text(16,d,c(-12038)..a.money(b.cash or 0),448,18);d=d+30
end
elseif b.sch~=3 then
local function bg(bE,a7,bv)return function()if not bz()then a.err=c(-12039);return end
if b.day==s()then a.err=c(-12040);return end
if i.energy<a7+5 then a.err=c(-2699);return end
if not a.Week.spend(bE)then return end
E.tx(function()b.day=s();i.energy=i.energy-a7;bv()end)end
end
a.btn(8,d,464,56,k<10 and c(-12041)or c(-12042),bg(60,4,function()
b.bond=C(b.bond+4,0,100);i.stress=p(0,(i.stress or 0)-8);i.mood=C((i.mood or 60)+6,0,100)local y=u(6);local T=u(14)==1 and j.lift(b,y)a.err=c(-12043)..(T and' '..F.statNames()[y]..' +1.'or'')end));d=d+64
if k>=8 then
a.btn(8,d,464,56,c(-12044),bg(120,10,function()local ao,aR=8,0
for aj,H in pairs(i.crafts or{})do if H>aR then ao,aR=aj,H end end
if b.craft~=ao then b.craft,b.lv=ao,0 end
b.lv=A(p(5,m(aR*0.7)),(b.lv or 0)+1);b.bond=C(b.bond+2,0,100)
a.err=F.craftName(ao)..': '..b.lv..'/100'end));d=d+64
end
end
if not b.away or j.canUni(b)then a.btn(8,d,464,56,c(-12045),a.go('upbring'));d=d+64 end
a.wrap(c(-12046),d+4,444,22,2)
a.bottom(a.go('family'))end
end,
[8]=function(l,c,j,a,X,ac)
return function()local b=l.kids[l.sel];if not b then a.screen='family';return end
j.fit(b);local af,k,at=j.PRICE,l.kidAge(b),c(-12047)a.header(c(-12048)..b.n,c(-12049)..a.dollars(l.weekCost())..at)local d=76
a.bold(16,d,c(-12050),448,18)
ac(8,d+26,464,j.s.nan,j.s.nan and j.s.nan.n..c(-12051)or c(-12052),a.dollars(X(af.nan))..at..c(-12053),j.hire)d=d+106
a.bold(16,d,c(-12054),448,18)
ac(8,d+26,150,not b.sch and(b.edu or 1)>=2,c(-12055),c(-8057),function()j.school(b,1)end)ac(165,d+26,150,b.sch==2,c(-12056),a.dollars(X(af.priv))..at,function()j.school(b,2)end)ac(322,d+26,150,b.sch==3,c(-12057),a.dollars(X(af.board))..at,function()j.school(b,3)end)
d=a.wrap(c(-12058),d+98,444,21,2)+12
a.bold(16,d,c(-12059),448,18)
ac(8,d+26,464,b.tut,b.tut and c(-12060)or c(-12061),a.dollars(X(af.tut))..at..c(-12062),function()j.tutor(b)end)d=d+106
a.bold(16,d,c(-12063),448,18)
if j.canUni(b)then
ac(8,d+26,150,false,c(-12064),a.dollars(X(af.uni)),function()j.study(b,1)end)ac(165,d+26,150,false,c(-12065),a.dollars(X(af.dear)),function()j.study(b,2)end)ac(322,d+26,150,false,c(-12066),a.dollars(X(af.gift)),function()j.study(b,3)end)
a.wrap(c(-12067),d+98,444,21,2)else a.wrap(b.uni and c(-12068)..b.uni.y..'.'or(b.edu or 1)>=4 and c(-12069)or k<17 and c(-12070)or c(-12071),d+30,444,23,2)end
a.bottom(a.go('kid'))end
end,
[9]=function(l,F,c,j,a,aP)
return function()local i=a.person
if not i or i.alive then a.screen='place';return end
a.header(c(-12072))local d=a.wrap(c(-12073),88,444,23)+10
local Q,aS=l.next(),F.statNames()local k,ai=a.pager(640,#Q,4)for h=k,ai do
local g=Q[h];local b,e=l.kids[g],l.p
local v=g=='far'and aP(i)local M=b and j.fit(b).st or v and v.st or j.mate(e)local K=b and l.kidAge(b)or v and v.age or a.year-e.by
a.card(8,d,464,108,function()l.continueAs(g)end)a.bold(20,d+7,(b and b.n or v and v.n or e.n)..', '..K,290,21)
a.text(314,d+10,b and(b.f and c(-12074)or c(-12075))or v and c(-10847)or e.f and c(-12076)or c(-12077),130,17)a.text(20,d+35,b and((K>=18 and b.away and not b.uni)and j.job(b)or j.learning(b)..(b.craft and' · '..F.craftName(b.craft)or''))or v and c(-12078)or c(-12079),410,17)
local n={1,2,3,4,5,6};table.sort(n,function(q,aY)if M[q]==M[aY]then return q<aY end return M[q]>M[aY]end)a.text(20,d+58,aS[n[1]]..' '..M[n[1]]..' · '..aS[n[2]]..' '..M[n[2]]..' · '..c(-12080)..a.lower(aS[n[6]])..' '..M[n[6]],420,16)
a.text(20,d+81,b and j.trait(b)..((b.cash or 0)>0 and c(-12081)..a.money(b.cash)or'')or v and c(-12082)or c(-12083),420,16)a.bold(446,d+36,'›',22,28)
d=d+116
end
a.btn(8,706,464,58,c(-11),a.go('bio_end'))end
end,
[10]=function(l,F,c,j,a,ax,m,p,A)
return function(d)local i,e=a.person,l.p
local aB=a.Clan and a.Clan.s.heads or{}local aE=118
local T={}for g=p(1,#aB-2),#aB do local O=aB[g];T[#T+1]={O.n,O.b..'-'..O.d}end
if not T[1]then for V,n in ipairs(l.kin)do T[#T+1]={n.n,a.years(a.year-n.by)}end end
if T[1]then
local h=#T;local r=m(464/h)
a.text(14,d,aB[1]and c(-12084)..l.gen or c(-12085),448,16);d=d+22
for g,O in ipairs(T)do
local q=8+(g-1)*r
ax(q,d,r-18,46,O[1],O[2])if g<h then a.line(q+r-18,d+23,q+r,d+23)end
end
aE=8+(h-1)*r+m((r-18)/2)
a.line(aE,d+46,aE,d+58);d=d+58
end
a.line(aE,d,118,d);a.line(118,d,118,d+4);d=d+4
ax(8,d,220,48,i.name,a.years(F.age(i))..c(-12086),function()a.screen='family'end)if e then
ax(252,d,220,48,e.n,a.years(a.year-e.by)..' · '..(e.f and c(-12076)or c(-12077)),function()a.screen='family'end)
a.line(228,d+21,252,d+21);a.line(228,d+27,252,d+27)else a.text(256,d+14,c(-12087),210,17)end
d=d+48
local P=l.kids
if#P==0 then
return a.wrap(e and c(-12088)
or c(-12089),d+14,444,21)end
local h=A(5,#P);local r=m(464/h)local aA=e and 240 or 118
a.line(aA,d,aA,d+12);a.line(8+m(r/2)-4,d+12,8+(h-1)*r+m(r/2)-4,d+12)
d=d+12
for g=1,h do
local b,q=P[g],8+(g-1)*r
local am=q+m(r/2)-4
a.line(am,d,am,d+8)local K=l.kidAge(b)ax(q,d+8,r-8,66,b.n,a.years(K)..(b.sp and' · '..b.sp.n or''),function()l.sel=g;a.screen='kid'end)a.text(q+5,d+50,K>=18 and j.job(b)or j.learning(b),r-10,14)
local z=b.gk or{}if z[1]then
a.line(am,d+74,am,d+84)for y=1,A(3,#z)do
local n=z[y]a.text(q+4,d+84+(y-1)*21,n.n..', '..p(0,a.year-n.by),r-8,15)end
if#z>3 then a.text(q+4,d+147,c(-12090)..(#z-3),r-8,15)end
end
end
if#P>5 then a.text(14,d+170,c(-12091)..(#P-5)..c(-12092),448,16)end
return d+190
end
end,
[11]=function(E,al,aq,ar,aK,ah,a,x,u,p,s)
return function(g)local e,i=aK[g],a.person;local h=al.at(e[6])if ar.need(i,h)then return false end
if a.Week.minutesLeft()<e[7]then return a.Week.spend(e[7])end
if e[7]==0 and a.Jobs.current and a.Jobs.current.weeksWorked and(a.Jobs.current.leaveUntil or 0)<s()and g==10 then a.Jobs.current.leaveUntil=s()+15 end
local bF=E.tx(function()local f,bQ=e[8](i,h);if not f then a.err=bQ;return false end
i.cash=p(0,i.cash-h);aq.msg=f;return true
end)if bF==false then return false end
if e[7]>0 then a.Week.spend(e[7])end
if g~=1 and not ah.q[1]and u(100)<=22 then local Q={'lx_soup','lx_glove','lx_twin','lx_tip'};ah.push(Q[u(#Q)],{c=x.S(a.hero),v=h,m=a.dollars(h)})end
return true
end
end,
[12]=function(al,bk,c,a_,w,a,x,L)
return function()local i,B=a.person,x.city(a.hero);local r=a.Week
a.header(c(-520),B and x.title(B)..c(-512)..(al.here()<0.95 and c(-12235)or al.here()>1.15 and c(-12236)or c(-12237))or'')
local a3=B and B.class or 1;local b=a3==1 and 1 or a3<=3 and 2 or 3
for g,h in ipairs(r.PLANS)do
local d=72+(g-1)*92
a.card(8,d,464,86,function()r.foodPlan=h;a.dirty=true end)if r.foodPlan==h then a.ink(8,d,8,86)end
a.bold(24,d+6,w(a_[h][1]),240,20);a.text(270,d+9,a.dollars(L(r.foodCost(h)*7))..c(-151),190,17,true)
a.wrapAt(r.foodPlan==h and w(bk[h][b])or w(a_[h][2]),24,d+33,436,21,2)end
a.wrap(c(-12238),630,444,21,2)a.bottom(a.go('week_plan'))
end
end,
[13]=function(al,aq,c,aK,w,a,x,m,p)
return function()local i,B=a.person,x.city(a.hero)if not B or B.ghost then a.screen='place';return end
a.header(c(-12239),x.title(B)..' · '..a.dollars(i.cash))local d=a.wrap(aq.msg or c(-12240),74,444,22,4)+8
d=p(d,130)local Q=aq.open();local k,ai=a.pager(644,#Q,m((632-d)/68))for b=k,ai do
local g=Q[b];local e=aK[g]a.card(8,d,464,62,function()aq.go(g)end)a.bold(18,d+6,w(e[1]),320,20);a.bold(350,d+6,a.dollars(al.at(e[6])),110,20)a.text(18,d+34,w(e[2]),440,16);d=d+68
end
a.bottom(a.go('go_walk'))end
end,
[14]=function(bi,F,bm,av,a,C,m,bC,p,A,s)
return function(y)y=y or bC();if not y then return 99 end
local i,aV=a.person,C(y.tier or 1,1,4)local bB=p(0,m((s()-(bi.s.stu or s()))/365)-2)local t=aV==1 and 0 or A(30,bB*(aV+2))local h=F.craftLevel(i,y.craftId or 3)+(F.brainy(y.craftId)and av.s(4)or av.s(2))-t
h=h-((i.stress or 0)>=75 and 10 or 0)-(i.energy<20 and 8 or 0)+(a.Week.tempo=='hard'and 5 or 0)+(av.has and av.has('work')and 5 or 0)return h-bm[aV],t
end
end,
[15]=function(C,u,m,p,L)
return function(e)e.t=e.t+182
if u(1000)<=C(L(28-(e.q-50)*0.7),8,60)then return'bust'end
local S=u(100)+(e.q-50)*0.12
local aw=e.v>1000000 and 0.25 or e.v>100000 and 0.5 or 1
if S<=38 then e.v=p(1,m(e.v*0.93));return'low',0 end
local D=L(e.v*(S<=85 and 0.04 or 0.06)*aw)e.dv=e.dv+D
if S<=85 then e.v=L(e.v*(1+0.03*aw));return'ok',D end
if S<=97 then e.v=L(e.v*(1+0.2*aw));return'good',D end
e.v=L(e.v*(1+0.8*aw));return'big',D
end
end,
[16]=function(c,ag,a,m,p,s)
return function()a.header(c(-12433),c(-12434)..a.money(ag.worth()))local d=78
if#ag.s.l==0 then a.wrap(c(-12435),d+8,444,26)end
for g,e in ipairs(ag.s.l)do
a.card(8,d,464,134)a.bold(18,d+6,ag.title(e)..' · '..e.pct..'%',440,20)a.text(18,d+33,(e.n==ag.title(e)and''or e.n..' · ')..c(-12436)..a.money(e.p)..c(-12437)..a.money(e.v),440,17)a.text(18,d+56,c(-12438)..a.money(e.dv)..c(-12439)..p(0,e.t-s())..c(-537),440,17)
a.btn(16,d+82,220,44,c(-12440),function()ag.help(g)end)a.btn(244,d+82,220,44,c(-8659)..a.money(m(e.v*0.85)),function()a.confirm(c(-12441),c(-12442),function()ag.sell(g)end,c(-849))end)
d=d+142
end
a.bottom(a.go('deals'))end
end,
[17]=function(bj,J,F,c,w,a,C,m,p)
return function()local i=a.person
a.header(c(-12475),c(-12476)..#J.s.l..c(-1745))
local d=76
for V,aD in ipairs(J.s.l)do
local z=J.LIST[bj[aD]]local H,f=z.f(i)local D=J.s.d[aD]a.card(8,d,464,84)a.bold(18,d+6,w(z.t),300,20)a.text(318,d+9,D and c(-12477)..D or f or(m(C(H,0,1)*100)..'%'),146,16)a.text(18,d+33,J.text(z),440,16)
a.box(18,d+60,300,12);a.ink(20,d+62,m(296*C(D and 1 or H,0,1)),8)a.text(326,d+57,'+1 '..a.lower(F.statNames()[z.st]),140,15)d=d+92
end
if#J.s.l>=3 then
a.wrap(c(-12478),d+8,444,21)else
d=a.wrap(c(-12479)..(3-#J.s.l)..c(-12480),d+2,444,20)+4
local az={}for g,z in ipairs(J.LIST)do local aW;for V,aD in ipairs(J.s.l)do aW=aW or aD==z.id end;if not aW then az[#az+1]=g end end
local bH=p(1,m((626-d)/64))local k,ai=a.pager(630,#az,bH)for h=k,ai do
local g=az[h];local z=J.LIST[g]a.card(8,d,464,58,function()a.confirm(w(z.t)..'?',J.text(z)..c(-12481),function()J.take(g)end,c(-8040))end)
a.bold(18,d+5,w(z.t),220,19)a.text(244,d+8,'+1 '..a.lower(F.statNames()[z.st]),196,15)a.text(18,d+31,J.text(z),420,15)a.bold(446,d+14,'›',22,28)d=d+64
end
end
a.bottom(a.go('deals'))end
end,
[18]=function(c,U,a)
return function()local Y=U.loadIndex()a.header(c(-12499))local aM=a.playing()for I=0,5 do
local d=70+I*100
local f=Y.slots[I]a.card(8,d,464,94)a.bold(18,d+8,I==0 and c(-12507)or(c(-12508)..I),130,18)if f then
a.bold(150,d+8,f.heroName..' · '..a.dollars(f.money),310,18)a.text(18,d+32,f.dateStr..' · '..f.placeName,440,17)
else
a.text(150,d+8,c(-12509),310,18)end
if f then
a.btn(14,d+54,148,36,c(-1268),function()if I~=0 and Y.slots[0]then
a.confirm(c(-12510)..I..'?',c(-12511),function()U.loadSlot(I)end,c(-1268))
else U.loadSlot(I)end
end)end
if aM and I>0 then
a.btn(f and 166 or 14,d+54,148,36,c(-12512),function()local function be()if U.saveSlot(I,true)then a.err=c(-12513)..I..'.'end end
if f then a.confirm(c(-12514)..I..'?',f.heroName..', '..f.dateStr..c(-12515),be,c(-12516))else be()end
end)end
if f and(I>0 or not aM)then
a.btn(318,d+54,148,36,c(-12517),function()a.confirm(c(-12518),f.heroName..', '..f.dateStr..c(-12519),function()U.deleteSlot(I)end,c(-12517))
end)end
end
a.bottom(a.go(aM and'menu'or'start'))end
end,
[19]=function(c,U,aL,a)
return function()local Y=U.loadIndex()a.header(c(-12520))a.tabs({c(-12521),c(-12522),c(-12523)})local Z={}if a.filter==1 then for by=1,Y.nextHid do Z[#Z+1]=Y.heroes[by]end
elseif a.filter==2 then for bR=1,Y.nextWid do Z[#Z+1]=Y.worlds[bR]end
else for g=#Y.bios,1,-1 do Z[#Z+1]=Y.bios[g]end end
local k,ai=a.pager(640,#Z,5)if#Z==0 then
a.wrap(a.filter==1 and c(-12524)
or a.filter==2 and c(-12525)or c(-12526),240,444,28)end
for b=k,ai do
local o=Z[b]local d=212+(b-k)*84
a.card(8,d,464,76)
if a.filter==1 then
a.bold(18,d+10,o.name..', '..o.age,250,20)a.text(18,d+42,table.concat(o.stats,' · '),250,18)a.btn(276,d+12,92,52,c(-12527),function()a.candidate=U.loadHeroTemplate(o.hid);a.draft='';a.originPick=1;a.screen='new'end)
a.btn(372,d+12,92,52,c(-12528),function()a.confirm(c(-12529),o.name..c(-12530),function()U.deleteHeroTemplate(o.hid)end,c(-12528))
end)elseif a.filter==2 then
a.bold(18,d+10,o.label..'  ·  '..o.baseYear,300,20)a.text(18,d+42,c(-12531)..o.nations..' · '..c(-12532)..o.sizeId,300,18)a.btn(326,d+12,138,52,c(-12533),function()a.draft=tostring(o.seed);a.pending=o.sizeId;a.mode=o.profile
a.nn=o.nations;a.nd=o.density;a.pendingChance=o.chance;a.start=o.baseYear
a.candidate=nil;a.Guide.hid=nil;a.screen='pick'end)else
a.bold(18,d+10,o.name..' ('..o.years..')',440,20)a.text(18,d+42,o.epitaph,440,18)a.hit(8,d,464,76,function()aL.bio=o.sid;a.screen='bio'end)
end
end
a.bottom(a.go(a.playing()and'menu'or'start'))end
end,
[20]=function(a,m,L)
return function(q,d,r,O,ad,R,bN)a.box(q,d,r,O);a.box(q+3,d+3,r-6,O-6)local am,bt=q+r/2,d+O/2
local bd,bI=(r/2-14)*(0.46+ad*0.135),(O/2-12)*(0.46+ad*0.135)local aI={94,100,88,97,82,92,100,90,96,84,93,100,87,95,90,98,83,92,99,88}
local function aG(k,b)local h=m(k)%20
local S=(aI[h+1]+(aI[(h+1)%20+1]-aI[h+1])*(k-m(k)))/100*b
local B=k*math.pi/10
return am+bd*S*math.cos(B),bt+bI*S*math.sin(B)end
for o=1,3 do
local _={}for k=0,20 do local ak,H=aG(k,1+(o-1)*4/bd);_[#_+1],_[#_+2]=L(ak),L(H+a.oy)end
if o==1 then a.g:polyline(_)else for k=o,19,2 do a.line(_[k*2-1],_[k*2]-a.oy,_[k*2+1],_[k*2+2]-a.oy)end end
end
if R>1 then
for h=0,R-1 do
local k=20*h/R+1
for b=1,9,2 do
local ak,H=aG(k+(b%4-1)*0.22,b/10);local e,S=aG(k+(b%4-1)*0.1,(b+1.1)/10)
a.line(ak,H,e,S)end
end
end
for h=0,R-1 do
local k,bG=20*h/R+1,20/R
for B=1,bN do
local ak,H=aG(k+bG*(0.14+0.72*((B*0.618+h*0.21)%1)),0.3+0.56*((B*0.414+0.1+h*0.17)%1))if B==1 then a.ink(ak-3,H-3,7,7);a.cut(ak-1,H-1,3,3)else a.ink(ak-1,H-1,3,3)end
end
end
end
end,
[21]=function(E,bl,F,c,a1,aL,a,x,C,m,p,A,bK,bM)
return function()a.draft=a.draft or''a.mode=a.mode or 1
local an,aC=E.cfg.minStartYear,E.cfg.maxStartYear
a.start=C(a.start or 1932,an,aC)a.header(c(-8447)..(a.candidate and' · '..a.candidate.name or''))
local ad,R,aN=a.pending or 1,a.nn or 2,a.nd or 5
local a6=aN+m(aN*0.7)+1
local bU=({{30,20},{40,30},{50,40},{60,50}})[ad]bK(8,68,184,124,ad,R,a6)local a8;for V,o in ipairs(bl)do if a.start<o[1]then a8=c(o[2][1],o[2][2]);break end end
a.wrapAt(a8,204,74,264,24,3)a.text(204,150,c(-12541)..R*a6..c(-12542),264,17)a.text(204,172,ad>=3 and c(-12543)or c(-12544),264,17)
local function aT(d,aF,bO)a.text(14,d,aF,150,19);a.bold(168,d-1,bO,200,20)end
aT(206,c(-12545),tostring(a.start))a.scale(92,236,296,a.start-an+1,aC-an+1,an,aC,function(b)a.start=an+b-1 end,20)a.btn(8,226,60,50,'-1',function()a.start=p(an,a.start-1)end)
a.btn(412,226,60,50,'+1',function()a.start=A(aC,a.start+1)end)aT(300,c(-12546),({c(-12547),c(-12548),c(-12549),c(-12550)})[ad])a.scale(26,330,428,ad,4,c(-12551),c(-12552),function(b)a.pending=b end)
aT(390,c(-12553),tostring(R))a.scale(26,420,182,R,6,'1','6',function(b)a.nn=b end)local aO=3;for b,H in ipairs(a1)do if H==aN then aO=b end end
a.text(258,390,c(-12554),84,19);a.bold(346,389,({c(-12555),c(-12556),c(-12557),c(-12558),c(-12559)})[aO],124,20)
a.scale(272,420,182,aO,5,c(-12555),c(-12559),function(b)a.nd=a1[b]end)a.text(14,482,c(-12560),150,19)for b,G in ipairs({2,3,4,1})do
local q=8+(b-1)*117
a.card(q,508,113,90,function()a.mode=G end)if G==2 then a.pic('pine',q+56,538)elseif G==3 then a.pic('hut',q+56,538)elseif G==4 then bM(q+56,538)else a.pic('peak',q+56,538)end
a.text(q+4,570,x.profiles()[G],105,17,true)if a.mode==G then a.box(q+3,511,107,84);a.box(q+4,512,105,82)end
end
a.card(8,612,464,62,a.go('code'))a.text(22,621,c(-12561),130,19);a.bold(168,620,a.draft==''and c(-12562)or a.draft,270,20)
a.text(22,646,c(-12563),420,16)a.bold(448,628,'›',20,26)a.btn(8,722,148,66,c(-11),a.go('pick'))a.btn(164,722,308,66,a.Story and c(-12564)or c(-12565),function()
if not a.candidate then F.reroll()end
if a.Story then a.originPick=a.originPick or 1;a.screen='origin'else aL.startLife()end
end)end
end,
[22]=function(c,a,m)
return function()a.header(c(-12561))a.wrap(c(-12566),78,444,26)
a.card(8,190,464,78)a.bold(18,212,a.draft==''and c(-12562)or a.draft..(#a.draft<7 and'_'or''),444,30,true)for b=1,12 do
local f=({[10]=c(-12567),[11]='0',[12]='‹'})[b]or tostring(b)a.btn(8+(b-1)%3*157,292+m((b-1)/3)*88,150,80,f,function()
if b==10 then a.draft=''elseif b==12 then a.draft=a.draft:sub(1,-2)elseif#a.draft<7 then a.draft=a.draft..f end
end)end
a.btn(8,722,464,66,c(-342),a.go('new'))end
end}