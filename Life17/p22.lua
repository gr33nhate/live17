return{[1]=function(k,b,r,f,a,z,B)
return function()local d=a.candidate or k.reroll()local H=k.freePoints(d)
a.header(b(-12568))a.card(8,66,464,114)k.portrait(18,70,d,0.95)a.bold(130,74,d.name,336,22)a.text(130,104,(d.sex==1 and b(-12569)or b(-12570))..' · '..a.years(d.age),210,18)a.btn(130,132,165,44,b(-12571),function()f.edit=d.name;f.lat=not a.ru;f.cap=true;a.screen='letter'end)
a.btn(300,132,164,44,b(-12572),a.go('face'))a.hit(12,68,112,108,a.go('face'),'face')a.btn(8,186,148,48,b(-339),k.reroll)a.btn(160,186,148,48,b(-12573),function()d.sex=3-d.sex;d.look=a.Face.random(d.sex);if not d.custom then k.rollName(d)end end)
a.btn(312,186,78,48,b(-12574),function()d.age=z(d.age-1,18,65)end)a.btn(394,186,78,48,b(-12575),function()d.age=z(d.age+1,18,65)end)local bm=k.statNames()local ay=a.ru and{'сколько можно унести','бодрость в пути и на смене','ремесло и вождение','учёба и конторы','люди, торговля, выборы','поиск и удача'}
or{'how much you can carry','energy on the road, at work','crafts and driving','study and offices','people, trade, elections','searching and luck'}for h=1,6 do
local c=246+(h-1)*66
a.bold(14,c+6,bm[h],172,20)a.bold(186,c+5,tostring(d.stats[h]),34,22)
a.text(14,c+32,ay[h],208,16)a.btn(224,c,60,56,'-',function()d.stats[h]=B(1,d.stats[h]-1)end)for e=1,k.TOP do local i=278+e*15;if e<=d.stats[h]then a.ink(i,c+18,9,20)else a.box(i,c+18,9,20)end end
a.btn(410,c,60,56,'+',function()if H<=0 then a.err=b(-12576)
elseif d.stats[h]<k.TOP then d.stats[h]=d.stats[h]+1
else a.err=b(-12577)end
end)end
a.bold(12,650,b(-12578)..H,456,21,true)
a.text(12,680,b(-12579),456,16,true)a.btn(8,722,148,66,b(-11),function()a.candidate=nil;a.screen='pick'end)
a.btn(164,722,308,66,b(-12580),function()if H>0 and not d.warned then d.warned=true;a.err=b(-12581);return end
local ac=r.saveHeroTemplate(d,a.Face.of(d))
if ac then a.Guide.hid=ac;a.candidate=nil;a.screen='pick'end
end)end
end,
[2]=function(b,f,a,q)
return function()a.header(b(-12585))a.card(10,74,460,66)a.bold(18,94,f.edit..'_',444,24,true)local bb=f.lat and'abcdefghijklmnopqrstuvwxyz'or'абвгдеёжзийклмнопрстуфхцчшщъыьэюя'local bq=f.lat and'ABCDEFGHIJKLMNOPQRSTUVWXYZ'or'АБВГДЕЁЖЗИЙКЛМНОПРСТУФХЦЧШЩЪЫЬЭЮЯ'
local aB=f.cap and bq or bb
local aw=f.lat and 1 or 2
local function al(S)local Q,at=f.edit:gsub('[^\128-\191]','')if at<24 then f.edit=f.edit..S;f.cap=(S==' 'or S=='-')end
end
for A=1,#aB/aw do
local S=aB:sub(1+(A-1)*aw,A*aw)a.btn(6+((A-1)%7)*67,156+q((A-1)/7)*68,66,66,S,function()al(S)end)
end
a.btn(8,510,102,60,f.lat and'АБВ'or'ABC',function()f.lat=not f.lat end)a.btn(114,510,96,60,f.cap and'abc'or'ABC',function()f.cap=not f.cap end)a.btn(214,510,168,60,b(-12586),function()al(' ')end)a.btn(386,510,86,60,'-',function()al('-')end)
a.btn(8,576,224,60,b(-12587),function()f.edit='';f.cap=true end)a.btn(238,576,234,60,b(-12588),function()f.edit=f.edit:gsub('[^\128-\191][\128-\191]*$','')end)a.btn(8,646,168,68,b(-12589),a.go('creator'))a.btn(182,646,290,68,b(-342),function()
local E=f.edit:match('^%s*(.-)%s*$')if E~=''and a.candidate then a.candidate.name=E;a.candidate.custom=true end
a.screen='creator'end)end
end,
[3]=function(v,f,a,g)
return function(l,c,o)local u=v.cityScale(g.Cities()[l])
for h,m in ipairs(u)do
a.bold(14,c+5,m[2],170,19)for e=1,10 do
local i=188+(e-1)*20
if e<=m[3]then a.ink(i,c+8,16,14)else a.box(i,c+8,16,14)end
end
a.bold(394,c+4,tostring(m[3]),40,21,true)a.bold(446,c+12,'›',22,26)a.text(14,c+31,m[4],424,17)a.line(14,c+o-1,466,c+o-1)
a.hit(0,c,480,o,function()f.scaleCid,f.scaleIdx=l,h;a.screen='city_item'end,m[2])c=c+o
end
return c
end
end,
[4]=function(t,v,b,f,a,g,z,x,as,B)
return function()local l=f.scaleCid or x()or 1
local j=g.Cities()[l]local u=v.cityScale(j)local m=u[z(f.scaleIdx or 1,1,B(1,#u))]
if not m then as();return end
a.header(m[2],g.title(j))for e=1,10 do
local i=16+(e-1)*37
if e<=m[3]then a.ink(i,84,31,30)else a.box(i,84,31,30)end
end
a.bold(390,84,m[3]..'/10',80,26,true)local c=a.wrap(m[4],134,444,30)+10
a.bold(16,c,b(-12602),448,19)
c=a.wrap(m[5],c+28,444,27)+14
a.bold(16,c,b(-12603),448,19)c=a.wrap(m[6],c+28,444,27)+14
local ae=x()and j.cells[1]and g.city(a.hero)if ae and x()~=l and ae.d then
local aR=v.cityScale(ae)[f.scaleIdx]
if aR then
a.text(16,c,b(-12604)..g.title(ae)..': '..aR[3]..'/10',448,19)c=c+36
end
end
if x()==l then
for Q,n in ipairs(m[7]or{})do
if t.screens[n[2]]then
a.btn(8,c,464,62,n[1],function()a.open(n[2],n[3]or 1)end)c=c+70
end
end
end
a.btn(8,620,228,58,'‹ '..(u[(f.scaleIdx-2)%#u+1][2]),function()f.scaleIdx=(f.scaleIdx-2)%#u+1 end)a.btn(244,620,228,58,u[f.scaleIdx%#u+1][2]..' ›',function()f.scaleIdx=f.scaleIdx%#u+1 end)a.bottom(function()if x()==l then a.open('place',2)else a.screen='inspect'end end)
end
end,
[5]=function(v,b,a,g,bl)
return function()local h=a.sel;local j=g.city(h);local l=g.S(h)a.header(j and g.title(j)or g.name(h),g.title(g.country(h))..' · '..g.temp(h))if j and l then
local V=v.publicSummary(l)if j.ghost then
a.wrap(table.concat(V.lines,' '),84,444,27)
elseif V.lvl>=1 then
bl(l,68,59)a.text(16,546,(V.lvl>=2 and''or b(-12605))..V.popStr..' · '..((j.now or 0)>0 and g.product(j,1)or b(-12606)),448,17)else
a.wrap(b(-12607),84,444,28)
a.wrap(V.lines[2]..' '..V.lines[4],200,444,27)end
if a.sel~=a.hero then
a.btn(8,590,228,62,b(-12608),a.go('trip'))a.btn(244,590,228,62,b(-1022),function()a.open('transit',1)end)end
else
local Z=g.W(h)local c=a.wrap((Z==0 and b(-12609)or Z and b(-12610)or(g.terrain(h)..', '..g.cover(h)))..'. '..g.climate(h)..'.',84,444,28)+14
local aD=a.Great and a.Great.note(h);if aD then c=a.wrap(aD,c,444,27)+10 end
if Z and g.routeSteps(h)then a.wrap(b(-12611),c,444,27)
elseif Z==0 then a.wrap(b(-12612),c,444,27)
elseif Z then a.wrap(b(-12613),c,444,27)
else a.wrap(b(-12614),c,444,27)end
if a.sel~=a.hero and g.routeSteps(a.sel)then a.btn(8,590,464,62,g.W(h)and b(-12615)or b(-12616),a.go('trip'))end
end
a.bottom(a.go('map'))end
end,
[6]=function(t,L,k,v,b,f,a,g,z,q,x,as,B,bj)
return function()local d=a.person;local l=x();local j=g.city(a.hero)if not l or not j or j.ghost then as();return end
local H=a.Week.minutesLeft()a.header(b(-12617),g.title(j)..b(-2116)..q(H/60)..b(-6989)..H%60 ..b(-4953))
a.wrap(f.walkMsg or b(-12618),76,444,26,4)local function O(be,an,ap,ar)return function()
if ap>0 and d.energy<ap+5 then a.err=b(-2105);return end
if d.cash<an then a.err=b(-1073)..a.dollars(an)..'.';return end
if not a.Week.spend(be)then return end
t.tx(function()d.cash=d.cash-an;d.energy=B(0,d.energy-ap);ar()end)
end
end
local function T(a8,bg,bn)d.satiety=z(d.satiety+a8,0,100);d.mood=z((d.mood or 60)+bg,0,100);d.stress=z((d.stress or 0)+bn,0,100)end
local u={}local function K(bp,bo,ar)u[#u+1]={bp,bo,ar}end
K(b(-12619),b(-12620),O(60,0,4,function()
T(0,3,0)local aV=a.Items and a.Items.weeklyRoomRent(j)or 8
v.record(l,'rent','$'..aV..b(-369),b(-12621),true)local br=bj((L.meanWeeklyWage(j)or 20)*(L.econState(j).mult or 1))local aO=(j.now>0 and(g.product(j,1)..', ')or'')..b(-5465)..br..b(-151)
v.record(l,'jobs',aO,b(-12622),true)f.walkMsg=b(-12623)..aV..b(-12624)..aO..b(-12625)
end))K(b(-12626),b(-12627),O(30,0,2,function()local aU=a.Social and a.Social.townPeople(l)or{}local J=aU[(q((a.hour or 8)*2+(a.minute or 0)/30)+(a.elapsed or 0))%B(1,#aU)+1]
local av=J and J.name or L.mayor({originId=l*7+a.day%5})if J then a.Social.bond(J,5)else v.addContact(av,b(-12628),l,0)end
local aq=a.Events and a.Events.here(l)[1]local aH=j.services and j.services[3]and j.services[3].open>0 and b(-12629)or b(-12630)
v.record(l,'clinic',aH,av,false)local aT=a.Events and a.Events.news
f.walkMsg=av..': «'..(aq and(a.Events.title(aq)..b(-12631)..aq.left..b(-12632))or aT and(b(-12633)..aT..'. ')or'')..b(-12634)..L.mayor(j)..b(-12635)..aH..'».'
end))local ag=j.class==1
local am=not ag or a.Serv and a.Serv.has(l,13)K(ag and b(-12636)or b(-602),b(-12637)..a.dollars(L.at(2))..b(-7860),O(45,L.at(2),0,function()T(42,5,0);f.walkMsg=b(-12638)end))
K(ag and b(-12639)or b(-12640),b(-12641),O(60,0,0,function()T(-2,6,-10);f.walkMsg=b(-12642)end))
K(not am and b(-12643)or b(-12644),not am and b(-12645)or(b(-12646)..a.dollars(L.at(4))..b(-12647)),O(90,not am and 0 or L.at(4),0,function()
T(12,10,-18)local J=a.Social and a.Social.townPeople(l)[4]if J then a.Social.bond(J,4)end
f.walkMsg=J and(b(-12648)..J.name..'.')or b(-12649)
end))if not ag then K(b(-12650),j.class>=3 and b(-12651)or b(-12652),a.go('luxe'))end
if not(a.Jobs and a.Jobs.current)then
K(b(-12653),b(-12654),function()if d.oddDay==a.elapsed then a.err=b(-12655);return end
O(240,0,24,function()d.oddDay=a.elapsed;d.cash=d.cash+3;T(-12,-2,3);k.gainCraft(d,4,1)f.walkMsg=b(-12656)end)()end)elseif j.services and j.services[1]and j.services[1].open>0 then
K(b(-12657),b(-12658),O(120,0,4,function()T(-4,3,-6)if d.readDay~=a.elapsed then d.readDay=a.elapsed;k.gainCraft(d,11,1);a.Odds.read(1);a.Odds.grow(4,2)end
f.walkMsg=b(-12659)
end))end
if a.Scene then K(b(-6284),b(-12660),a.go('gigs'))end
for e,m in ipairs(u)do
local c=184+(e-1)*63
a.card(8,c,464,58,m[3])a.bold(18,c+6,m[1],440,20)
a.text(18,c+32,m[2],440,17)end
a.bottom(a.go('place'))end
end,
[7]=function(t,k,b,f,a,g,z,q)
return function(d)a.bold(16,88,g.name(a.hero),448,24)local az=a.Week
a.text(16,122,b(-12661)..g.temp(a.hero),448,18)local j=g.city(a.hero)if j and j.ghost then a.text(16,148,b(-12662),448,17)end
a.btn(8,184,464,68,b(-12663)..(t.cfg.napEnergy or 12),function()if d.napDay==a.elapsed then a.err=b(-12664);return end
if not az.spend(120)then return end
d.napDay=a.elapsed;d.energy=z(d.energy+(t.cfg.napEnergy or 12),0,100)end)a.btn(8,260,464,68,d.tent and b(-12665)or b(-12666),function()az.advanceTurn(1)end)
a.btn(8,336,464,68,b(-12667),function()a.open('transit',3)end)if(d.rations or 0)>0 then
a.btn(8,412,464,68,b(-12668)..d.rations,function()f.eatRation()end)end
local m,a1=k.illnessRisk(d,d.tent and'tent'or'open')
a.wrap(b(-12669)..q(m/10)..','..m%10 ..'%'..(#a1>0 and(' ('..table.concat(a1,', ')..')')or'')..'.',500,444,25)end
end,
[8]=function(k,b,f,a,g,z,q,x,B)
return function()f.topBar(false)
local d=a.person
k.portrait(404,80,d,0.62);a.hit(398,79,80,72,a.go('face'),'face')a.bold(16,84,d.name..', '..k.age(d),380,24)a.text(16,118,(d.illness or 0)>0 and k.illName(d.illness)or a.Past and a.Past.standing()or'',380,18)a.tabs({b(-340),b(-2374),b(-12705),b(-2397),b(-1732)})
if a.filter==1 then
local A=a.Jobs and a.Jobs.current
local au=a.Politics and a.Politics.mayorCid>0
local bh=au and g.Cities()[a.Politics.mayorCid]local a9=d.housing=='hotel'and b(-12706)or d.housing=='relatives'and b(-12707)
or d.housing=='rent'and a.Items and a.Items.lease and((a.Items.lease.kind=='dorm'and b(-12708)or b(-12709))..a.Items.lease.weekly..b(-151))or d.housing=='own'and b(-12710)or d.tent and b(-12711)or b(-12712)
a.card(8,208,464,60,au and a.go('politics')or function()a.open('jobs',1)end)a.text(18,216,b(-149),100,17)a.bold(18,238,au and(b(-12713)..g.title(bh)..', $'..a.Politics.mayorSalary())or A and((A.posTitle or d.jobTitle or'')..', $'..A.weeklyPay..b(-151))or b(-12714),420,19)
a.bold(446,222,'›',22,28)a.card(8,276,464,60,function()if x()then a.screen='housing'else a.err=b(-12715)end end)a.text(18,284,b(-12716),100,17)a.bold(18,306,a9,420,19)a.bold(446,290,'›',22,28)
a.bar(352,b(-12717),d.health,100)for e=1,4 do a.hit(8,346+(e-1)*34,464,34,function()a.open('care',e)end,'care '..e)end
a.bar(386,b(-12718),d.energy,100)a.bar(420,b(-12719),d.satiety,100)a.bar(454,b(-12720),d.stress or 0,100)
a.bar(488,b(-12721),d.mood or 60,100)local F=a.Week and a.Week.diagnose(d)if F and F.btn then
a.wrap(F.body,524,444,22,4)a.btn(8,622,464,62,F.btn,F.act)else
a.wrap(b(-12722),530,444,25)
a.btn(8,622,464,62,b(-550),a.go('week_plan'))end
elseif a.filter==2 then
local P={}for w=1,k.craftCount()do local Y=k.craftLevel(d,w);if Y>0 then P[#P+1]={w,Y}end end
table.sort(P,function(i,c)if i[2]==c[2]then return i[1]<c[1]end;return i[2]>c[2]end)
local a5=a.ru and{'грамотность','школа','училище','университет'}or{'literacy','school','college','university'}a.text(16,210,b(-320)..a5[d.edu or 1]..b(-12723)..(d.weeksExp or 0)..b(-12724),448,18)
local c=240
if#P==0 then c=a.wrap(b(-12725),244,444,26)+6 end
local n,y=a.pager(398,#P,3)for e=n,y do
local w,Y=P[e][1],P[e][2]a.bold(16,c,k.craftName(w),250,19)a.text(270,c,k.craftRankTitle(Y),110,17)a.bold(384,c,'+'..k.craftWageBonusPct(d,w)..'% $',88,18)a.box(16,c+27,448,12);a.ink(18,c+29,q(444*z(Y,0,100)/100),8)c=c+50
end
local X=k.statNames()
a.line(14,456,466,456)for h=1,6 do
local ah=462+(h-1)*32
a.text(16,ah,X[h],176,19)for e=1,10 do local i=198+(e-1)*20;if e<=d.stats[h]then a.ink(i,ah+4,16,14)else a.box(i,ah+4,16,14)end end
a.bold(404,ah,tostring(d.stats[h]),60,20,true)end
a.btn(8,656,464,44,b(-2375)..a.Odds.level(),function()a.Odds.said=nil;a.open('train',1)end)
elseif a.filter==3 then
local X=a.ru and{[0]='Карманы','Сумка через плечо','Городской ранец','Походный рюкзак','Экспедиционный рюкзак'}or{[0]='Pockets','Shoulder bag','City pack','Hiking pack','Expedition pack'}a.bold(16,208,X[d.bagType or 0],448,21)
a.bar(240,b(-12726)..k.maxWeight(d)..b(-841),k.curWeight(d),B(1,k.maxWeight(d)))a.bar(270,b(-12727)..k.maxVolume(d)..b(-12728),k.curVolume(d),B(1,k.maxVolume(d)))local p={}if(d.rations or 0)>0 then p[#p+1]={b(-12729)..d.rations,b(-12730),b(-12731),f.eatRation}end
if(d.meds or 0)>0 then p[#p+1]={b(-12732)..d.meds,b(-12733),b(-12734),f.takeMeds}end
if d.tent then p[#p+1]={b(-447),b(-12735)}end
local ad={}for D,N in pairs(a.Items and a.Items.bag or{})do if N>0 and a.Items.def(D)then ad[#ad+1]=D end end
a.Items.tidy()table.sort(ad,function(n,y)local i,c=a.Items.worn(n),a.Items.worn(y);if i~=c then return i end;return n<y end)for Q,D in ipairs(ad)do
local a2=a.Items.worn(D)
local F,N=a.Items.def(D),a.Items.bag[D]local ab,H=a.Goods and a.Goods.G[D],a.Goods and a.Goods.w[D]p[#p+1]={(a2 and b(-12736)or'')..b(F[2],F[3])..(N>1 and(' × '..N)or'')..(ab and ab.k~='now'and H and b(-12737)..H or''),a.Items.note(D),ab and ab.k=='now'and b(-5697)or a.Items.SLOT[D]and(a2 and b(-12738)or b(-12739))or nil,function()if a.Items.SLOT[D]then a.Items.dress(D)else a.Goods.use(D)end end}
end
local n,y=a.pager(644,#p,5)if#p==0 then a.text(16,316,b(-12740),448,19)end
for e=n,y do
local C=p[e];local c=306+(e-n)*66
a.card(8,c,464,60)a.bold(18,c+7,C[1],C[3]and 310 or 440,19)
a.text(18,c+33,C[2],C[3]and 310 or 440,16)if C[3]then a.btn(338,c+6,128,48,C[3],C[4])end
end
elseif a.filter==4 then
a.Kin.tree(212)a.btn(8,640,464,48,b(-12741),a.go('family'))else
local ak=a.Past
local c=a.wrap(k.bioLines(d)[1]..'. '..k.bioLines(d)[3]..'.',208,444,22,2)+4
local a0=ak.vetText(d)if a0 then a.bold(16,c,a0,448,18);c=c+26 end
for Q,a_ in ipairs(a.Story.traitLines(d))do
if c<400 then a.bold(16,c,a_[1],448,18);c=a.wrap(a_[2],c+23,444,20,2)+4 end
end
a.line(14,c,466,c);c=c+8
for h=#ak.life,1,-1 do
local C=ak.life[h]if c>500 then break end
a.bold(16,c,tostring(C[2]),56,18)c=a.wrapAt(C[3],78,c,386,21,2)+6
end
a.btn(8,552,464,54,b(-12742),function()a.open('life',1)end)
a.btn(8,612,228,54,b(-1738),a.go('fate'))a.btn(244,612,228,54,b(-12743),function()a.open('journal',1)end)end
f.dock()end
end,
[9]=function(t,b,f,a)
return function()f.topBar(false)local d=a.person
a.bold(16,84,b(-4132),220,24)
a.bold(240,84,a.dollars(d.cash),224,24)local R={}t.emit('deal_cards',R)local n,y=a.pager(644,#R,7)for e=n,y do
local c=124+(e-n)*73
a.card(8,c,464,67,R[e][2])local Q,at=R[e][1]:gsub('[^\128-\191]','')if at>40 then a.wrap(R[e][1],c+10,416,22,2)else a.text(20,c+21,R[e][1],416,20)end
a.bold(446,c+18,'›',22,28)end
f.dock()end
end,
[10]=function(v,b,r,f,a,g,z,a6,q,x,bc)
return function()f.topBar(false)a.bold(16,84,b(-12745),448,24)
a.tabs({b(-12743),b(-12746),b(-12747),b(-12748)})if a.filter==1 then
local aZ=(a.logPages or 0)*r.pageSize+#(a.logbook or{})local n,y=a.pager(646,aZ,4)if aZ==0 then a.text(16,230,b(-12749),448,20)end
for e=n,y do
local c=210+(e-n)*108
local C=bc(e)local bs,ay=C:match('^(.-) · (.*)$')a.text(16,c,bs or'',440,16)a.wrap(ay or C,c+22,444,23,3)a.line(14,c+99,466,c+99)end
elseif a.filter==2 then
local l=g.S(a.sel)or x()local aE=l and v.ensureCity(l)or{}
a.bold(16,210,l and g.title(g.Cities()[l])or g.shortPlace(a.sel),448,21)local M={}for e in pairs(aE)do M[#M+1]=tostring(e)end
table.sort(M)local n,y=a.pager(646,#M,5)for e=n,y do
local aa=aE[M[e]]local c=242+(e-n)*80
local aA=(a.elapsed or 0)-(aa.obsDay or 0)
a.card(8,c,464,74)a.bold(18,c+8,a6(M[e])..': '..aa.val,440,19)a.text(18,c+42,aa.src..' · '..(aA<=0 and b(-3005)or aA..b(-12750))..(v.isStale(aa,M[e]=='jobs'and'vacancy'or'price')and b(-12751)or''),440,17)
end
if#M==0 then a.wrap(b(-12752),250,444,26)end
elseif a.filter==4 then
local U=a.Press.issues
if#U==0 then a.wrap(b(-12753),230,444,26)end
for h=#U,1,-1 do
local c=210+(#U-h)*72
a.card(8,c,464,66,function()a.Press.view=U[h].n;a.open('press',1)end)
a.bold(18,c+8,a.Press.monthName(U[h].n),440,19)a.text(18,c+37,a.Press.headline(U[h]),440,17)end
else
local p={}for Q,w in ipairs(v.contacts)do p[#p+1]=w end
table.sort(p,function(i,c)if i.trust==c.trust then return i.id<c.id end;return i.trust>c.trust end)
local n,y=a.pager(646,#p,5)if#p==0 then a.wrap(b(-12754),230,444,26)end
for e=n,y do
local w=p[e];local c=210+(e-n)*86
local j=g.Cities()[w.cid]a.card(8,c,464,80)
a.Face.who(13,c+5,0.62,w)a.bold(84,c+8,w.name,240,20)a.text(84,c+34,w.role..' · '..(j and g.title(j)or'?'),376,17)a.text(84,c+56,(a.Social and a.Social.friendTier(w.trust)or'')..' · '..w.trust..'/100',440,16)a.box(330,c+14,130,12);a.ink(332,c+16,q(126*z(w.trust,0,100)/100),8)
end
end
f.dock()end
end,
[11]=function(t,k,b,f,a,g,q,x,B)
return function()local d=a.person
a.header(g.shortPlace(a.hero)..' → '..g.shortPlace(a.sel))local aW,aF=g.routeSteps(a.sel),g.routeCost(a.sel)
if a.sel==a.hero then a.wrap(b(-12755),90,444,28);a.bottom(a.go('map'));return end
local c=80
if aW then
local aM=math.ceil(aF/5)local ao=k.stepEnergy(d,aF)local aJ=B(0,d.energy-t.cfg.energyStop)local af=B(q(B(0,(a.hour or 8)+aM-22)/14+0.99),ao>aJ and 1+q((ao-aJ)/60)or 0)
a.bold(16,c,b(-12756)..aM..b(-827)..(af>0 and(b(-12757)..af)or''),448,24)a.text(16,c+36,b(-12758)..ao..b(-466)..d.energy..b(-12759)..(d.rations or 0),448,18)
c=c+70
if af>0 then
c=a.wrap(d.tent and b(-12760)or b(-12761),c,444,25)+6
if(d.rations or 0)<af then c=a.wrap(b(-12762),c,444,25)+6 end
end
else
c=a.wrap(b(-12763),c,444,27)+10
end
local aj=a.Items
if aj and aj.lease and g.S(a.sel)~=aj.lease.cid then
c=a.wrap(b(-12764),c,444,25)+6
end
c=B(c+8,330)if aW then
a.btn(8,c,464,72,b(-12765),function()local aX=a.sel
local aK=function()f.walkTo(aX)end
if a.Jobs and a.Jobs.guardLeaveTown then a.Jobs.guardLeaveTown(aX,aK)else aK()end
end)c=c+80
end
if a.Transit and a.Transit.tripOptions and a.Transit.tripOptions(c-8)then c=c+70 end
if t.screens.transit then
if x()and g.S(a.sel)then a.btn(8,c,228,62,b(-1022),function()a.open('transit',1)end)end
a.btn(x()and g.S(a.sel)and 244 or 8,c,x()and g.S(a.sel)and 228 or 464,62,b(-12766),function()a.open('transit',3)end)
end
a.bottom(a.go('map'))end
end,
[12]=function(b,r,a)
return function()a.header(b(-12767))local X=a.ru and{'Города и деревни','Дороги и мосты','Железные дороги','Ресурсы','Рельеф и лес','Температура','Номера дорог'}or{'Settlements','Roads and bridges','Railways','Resources','Hills and forest','Temperature','Road numbers'}
for e=1,7 do
a.btn(8,74+(e-1)*68,464,62,(a.on[e]and'●  'or'○  ')..X[e],function()a.on[e]=not a.on[e];a.layerKey=nil end)end
a.btn(8,556,464,62,(a.mapLite and'●  'or'○  ')..b(-12768),function()a.mapLite=not a.mapLite;a.layerKey=nil;r.saveIndex()end)
a.bottom(a.go('map'))end
end,
[13]=function(b,f,a,g,q)
return function()a.header(a.debug and b(-12769)or b(-12770),g.shortPlace(a.sel)..' · '..a.stamp(0))local aG=a.current()local a3=(g.Z(a.sel)==3 and g.O(a.sel)>=55)and 4 or g.Z(a.sel)
for A,bf in ipairs(a.calendar())do
local i=8+(A-1)%3*155;local c=80+q((A-1)/3)*118
local o=a.heat(a.sel)-a.temps[a3][aG]+a.temps[a3][A]a.btn(i,c,152,110,nil,a.debug and function()a.date(A);g.updateRoutes();a.screen='map'end or nil)a.text(i+4,c+18,bf,144,19,true)
a.bold(i+4,c+52,(o>0 and'+'or'')..o..'°',144,25,true)if A==aG then a.ink(i+16,c+94,120,7)end
end
a.wrap(b(-12771),570,444,25)
if a.playing()and not a.debug then a.btn(8,630,228,54,b(-535),function()f.live(30)end);a.btn(244,630,228,54,b(-508),a.go('week_plan'))end
a.bottom(a.go('map'))end
end,
[14]=function(t,b,r,a)
return function()a.header(b(-4022))
local u={{b(-12499),a.go('slots')},{b(-12772),function()a.open('roster',2)end},{b(-12773),a.go('keys')},{b(-3376),function()a.Guide.topic=nil;a.screen='help'end},
{b(-12774),a.go('settings')},{b(-12497),function()a.Guide.newGame()end},{b(-12775),function()if a.playing()then r.saveSlot(0,true)end;a.home()end},{b(-12776),a.quit},
}for h,m in ipairs(u)do a.btn(8,72+(h-1)*66,464,59,m[1],m[2])end
a.text(16,606,'Life17 '..t.ver..b(-12777)..a.seed,448,18,true)a.bottom(a.go('map'))end
end,
[15]=function(b,r,a)
return function()a.header(b(-12774))local function bk()r.saveIndex()end
a.btn(8,80,464,70,b(-12778),a.otherLang)a.btn(8,160,464,70,b(-12779),a.go('keys'))a.btn(8,240,464,70,b(-12780)..(a.mapLite and b(-12781)or b(-12782)),function()a.mapLite=not a.mapLite;a.layerKey=nil;bk()end)
a.btn(8,320,464,70,b(-12783)..(a.noEvents and b(-12784)or b(-12785)),function()a.noEvents=not a.noEvents end)a.btn(8,420,464,60,b(-12786),a.go('diagnostics'))a.btn(8,490,464,60,b(-12787)..(a.debug and b(-12788)or b(-12789)),function()a.debug=not a.debug;a.layerKey=nil end)
a.bottom(a.go('menu'))end
end,
[16]=function(t,b,r,a,q)
return function()a.header(b(-12786))local aS=a.mem()local u={{'Lua',tostring(_VERSION)},{b(-12790),t.ver},{b(-12791),aS and(q(aS)..' KB')or'—'},
{b(-12792),a.highGC and(q(a.highGC)..' KB')or'—'},{b(-12793),t.lean==nil and'—'or t.lean and b(-523)or b(-524)},{b(-12794),r.ioReads..' / '..r.ioWrites},
{b(-12795),r.lastSaveBytes..' B'},{b(-2000),'#'..a.seed..', '..(a.totalHex or 0)},}for h,m in ipairs(u)do
local c=78+(h-1)*47
a.text(16,c,m[1],260,20);a.bold(280,c,m[2],184,20)a.line(14,c+36,466,c+36)end
a.btn(8,470,464,62,b(-12796),function()
if ctx and ctx.gc then pcall(function()ctx.gc:collect()end)end
end)a.bottom(a.go(a.playing()and'settings'or'start'))end
end,
[17]=function(t,s,b,a4,G,_,a,q,bd)
return function()local j=s.topic and _[s.topic]if not j then
a.header(b(-3376))local I=#_
local o=bd(68,q(618/q((I+1)/2)))for e,F in ipairs(_)do
local i,c=8+(e-1)%2*234,72+q((e-1)/2)*o
a.card(i,c,e==I and I%2==1 and 464 or 230,o-4,function()s.topic=e end)
a.bold(i+12,c+7,G(F[1]),e==I and 440 or 210,19);a.text(i+12,c+o-33,G(F[2]),e==I and 440 or 210,16)end
a.bottom(a.go(a.playing()and'menu'or'start'))return
end
a.header(G(j[1]))local c=80
if j[3]then for Q,E in ipairs(j[3])do local aY=#j[3]>=5;c=a.wrap(G(E),c,444,aY and 22 or 26)+(aY and 12 or 16)end
else
local aP=a.playing()and a.person.alive
local bi=aP and s.nextStep()local ax=0
for e,E in ipairs(a4)do
local aI=aP and E[3](a.person)a.box(14,c+2,20,20);if aI then a.ink(18,c+6,12,12)end
a.bold(46,c,G(E[1]),420,20)if not aI and ax<4 then ax=ax+1;c=a.wrapAt(G(E[2]),46,c+27,418,22,3)+8 else c=c+36 end
if e==bi and E[4]and t.screens[E[4]]then a.btn(46,c,240,42,b(-12917),function()s.topic=nil;if E[4]=='place'then a.open('place',3)else a.open(E[4],1)end end);c=c+50 end
end
end
a.btn(8,a.frameOn and 626 or 650,228,56,b(-12918),function()s.topic=nil end)
a.btn(244,a.frameOn and 626 or 650,228,56,b(-12919),function()s.topic=s.topic%#_+1 end)a.bottom(a.go(a.playing()and'menu'or'start'))end
end,
[18]=function(s,k,b,r,a,q)
return function()
local aN=r.loadIndex()a.header(b(-12920))local p={}for ac=1,aN.nextHid do p[#p+1]=aN.heroes[ac]end
if#p==0 then a.wrap(b(-12921),90,444,28)end
local W
a.Face.coarse=#p>5
for e,o in ipairs(p)do
if e>8 then break end
local i,c=8+(e-1)%2*234,68+q((e-1)/2)*116
if s.hid==o.hid then W=o end
a.card(i,c,230,110,function()s.hid=o.hid end)if s.hid==o.hid then a.box(i+3,c+3,224,104);a.box(i+4,c+4,222,102)end
a.Face.draw(i+8,c+18,0.76,o.note and o.note:find('%.')and o.note or a.Face.of(o),o.age)local a7,ba=o.name:match('^(%S+)%s*(.*)$')a.bold(i+92,c+14,a7 or o.name,132,19);a.text(i+92,c+38,ba or'',132,18)a.text(i+92,c+64,a.years(o.age),132,17)local aC,I=1,0;for N=1,6 do if o.stats[N]>I then aC,I=N,o.stats[N]end end
a.text(i+92,c+85,k.statNames()[aC]..' '..I,134,15)end
a.Face.coarse=nil
local function aQ()a.candidate=r.loadHeroTemplate(W.hid);return a.candidate end
if W then
a.btn(8,540,464,66,b(-5910)..W.name,function()aQ();a.screen='new'end)
a.btn(8,612,228,52,b(-12922),function()aQ();a.screen='creator'end)a.btn(244,612,228,52,b(-12528),function()a.confirm(b(-12529),W.name..b(-12923),function()r.deleteHeroTemplate(W.hid);s.hid=nil end,b(-12528))
end)elseif#p>0 then a.text(16,560,b(-12924),448,20,true)end
a.btn(8,670,228,50,b(-12925),function()if#p>=r.maxHeroes then a.err=b(-12926);return end
k.reroll();a.screen='creator'end)a.btn(244,670,228,50,b(-12927),function()k.reroll();a.screen='new'end)a.btn(8,728,464,62,b(-11),a.go(a.playing()and'menu'or'start'))end
end,
[19]=function(ai,s,b,r,G,a)
return function()a.header(b(-12773),b(-12944))
s.key=s.key or'up'for h,e in ipairs({'up','down'})do
local i=8+(h-1)*236
a.btn(i,74,228,70,'',function()s.key=e end)a.bold(i+8,82,e=='up'and b(-12945)or b(-12946),212,19,true)a.text(i+8,110,G(ai[a.keys[e]][2]),212,16,true)if s.key==e then a.ink(i+8,134,212,5)end
end
local aL=math.ceil(#ai/2)for h,n in ipairs(ai)do
local i,c=8+(h>aL and 236 or 0),154+(h-1)%aL*52
a.btn(i,c,228,46,'',function()a.keys[s.key]=h;a.sideOff=false;r.saveIndex()end)a.text(i+8,c+14,(a.keys[s.key]==h and'● 'or'')..G(n[2]),212,16,true)
end
a.btn(8,580,464,50,(a.keys.page and'● 'or'○ ')..b(-12947),function()a.keys.page=not a.keys.page;r.saveIndex()end)a.wrap(b(-12948),642,444,21,1)
a.bottom(a.go('menu'))end
end}