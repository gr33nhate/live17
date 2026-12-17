return{[1]=function(Q,cL,e,G,w,b,F,bK,ev,ew,ag,cV,D,z,H,V,bw,bZ,ac,d6)
return function(dm)local K,k=F.S(b.hero),b.person
local a5,cD=G.boss(K)if#w.gang<1 and dm~=3 then b.err=e(false,'Nobody takes the streets alone. Gather people.');return false end
if not ev(28,180)then return false end
return Q.tx(function()w.last=ac();k.energy=k.energy-28
local dV=cV()+bZ(k)/2+bK()+(w.turf[K]or 0)/4
local l
if dm==2 then
if D(100)<=b.Odds.calc(34+z(w.rep/3),{{k=5,w=5},{k=4,w=2}})then local t=12+D(10);w.turf[K]=V(90,(w.turf[K]or 0)+t);l=a5..e(false,' gave up the market. The tea was strong and all hands were on the table.')
else bw(-2);l=a5..e(false,' listened, laughed and poured your tea into the ficus.')end
elseif dm==1 then
d6(K,12)if D(100)<=ag(50+dV-cD,8,92)then local t=18+D(14);w.turf[K]=V(100,(w.turf[K]or 0)+t);bw(4);l=e(false,'Two streets are yours. The lamps there are lit at your word now.')
else k.health=H(5,k.health-10-D(12));w.turf[K]=H(0,(w.turf[K]or 0)-10);for U,E in ipairs(w.gang)do E.l=E.l-8 end;l=e(false,'You fell back through the yards. ')..a5..e(false,' did not even leave his house.')end
else
d6(K,35)if D(100)<=ag(22+dV-cD/2,5,80)then
w.kills=w.kills+1;w.dead[K]=(w.dead[K]or 0)+1;w.turf[K]=V(100,(w.turf[K]or 0)+45);bw(14);k.stress=ag(k.stress+30,0,100);w.ghost=ac()+8+D(20)l=a5..e(false,' no longer rules these streets. There were many flowers at the funeral and everyone watched you.')
if b.Past then b.Past.add(F.title(F.Cities()[K])..e(false,': the old street boss is gone.'),true)end
if ew(K,e(false,'Murder'),200,100,15)then l=l..e(false,' So did the police.')end
elseif D(100)<=22 then k.health,k.alive,k.deathCause=0,false,'violence';k.deathNote=a5..e(false,' was waiting. The chair opposite had been drawn back.');cL.checkDeathBio();return true
else k.health=H(4,k.health-35);bw(-3);w.vend=ac()+5+D(12);l=a5..e(false,' survived and remembers. You had to be stitched up too.')end
end
if(w.turf[K]or 0)>=100 and not w.crown then w.crown=true;if b.Past then b.Past.add(e(false,'The streets of ')..F.title(F.Cities()[K])..e(false,' are yours now.'))end end
b.log(e(false,'Street'),l);b.err=l
return true
end)end
end,
[2]=function(e,b,bK,D,H,bw,bZ)
return function(k,j)if D(100)<=22+bZ(k)+bK()then bw(2);local t=D(9);k.cash=k.cash+t;return e(false,'Two are down, the third apologises. They had ')..b.dollars(t)..'.'end
if D(100)<=4 then b.Body.die('crime',e(false,'The wallet should have been given up. It held ')..b.dollars(j.m)..'.');return''end
k.cash=H(0,k.cash-j.m);return b.Body.hurt(k,D(2)==1 and'ribs'or'head',e(false,'There were three. They took ')..b.dollars(j.m)..'.')or e(false,'There were three.')end
end,
[3]=function(Q,eb,e,G,el,w,B,b,F,bK,cV,z,eQ,bZ,C)
return function()local k,K=b.person,F.S(b.hero)local v=K and F.Cities()[K];if v and v.ghost then K=nil end
b.header(e(false,'The street'),G.title()..(w.kills>0 and e(false,' · on your conscience ')..w.kills or''))
b.bar(80,e(false,'Street name'),w.rep,100);b.bar(108,e(false,'Police attention'),eQ(K),100)b.text(16,134,e(false,'Abroad you are wanted less: every country searches for itself.'),448,16)
b.tabs({e(false,'Jobs'),e(false,'Gang'),e(false,'Districts')})if not K then b.wrap(e(false,'Nobody to rob in the woods. Squirrels are poor.'),220,444,26);b.bottom(b.back);return end
if b.filter==1 then
b.btn(8,206,152,50,e(false,'Pockets'),G.pocket)
b.btn(164,206,152,50,e(false,'A shop'),G.shoplift)b.btn(320,206,152,50,e(false,'A lane'),G.mug)local aQ,bo=b.Odds.caught(K,14)b.text(16,259,e(false,'Caught: ')..aQ..e(false,' of 100 · ')..b.Odds.why(bo,2),448,15)b.bold(16,277,e(false,'Break into a house · 2.5 h'),448,17)
for d,y in ipairs(G.DWELL)do b.btn(8+(d-1)%2*236,298+z((d-1)/2)*60,228,54,B(y[1]),function()G.scout(d)end)end
b.bold(16,424,e(false,'A big job with the gang'),448,18)if w.pick then
for d,h in ipairs(el)do b.btn(8,450+(d-1)*58,464,52,B(h[1]),function()G.big(w.pick,d)end)end
b.btn(8,626,464,52,e(false,'Change your mind'),function()w.pick=nil end)else
for d,n in ipairs(eb)do b.btn(8,450+(d-1)*58,464,52,B(n[1])..e(false,' · people ')..d..e(false,' · up to ')..b.dollars(C(n[3]*1.4)),function()w.pick=d end)end
b.text(16,634,e(false,'Murder costs up to a hundred days, and the dreams last longer.'),448,16)end
elseif b.filter==2 then
local f=206
for d,E in ipairs(w.gang)do
b.card(8,f,464,58);b.Face.who(13,f+2,0.46,{name=E.n,cid=E.c or 1,fem=E.f,craftId=1},E.l<35 and 2 or nil)
b.bold(72,f+6,E.n,200,19);b.text(72,f+32,e(false,'strength ')..E.s..e(false,' · loyalty ')..E.l,270,17)b.btn(352,f+7,112,44,e(false,'Dismiss'),function()Q.tx(function()table.remove(w.gang,d)end)end);f=f+63
end
b.text(16,f+2,e(false,'A week gives: ')..b.dollars(w.inc or 0)..e(false,' after shares'),448,17);f=f+28
if#w.gang<5 then
for U,E in ipairs(G.recruits(K))do if f<620 then
b.card(8,f,464,58);b.Face.who(13,f+2,0.46,{name=E.n,cid=E.c,fem=E.f,craftId=1})b.bold(72,f+6,E.n,200,19);b.text(72,f+32,e(false,'strength ')..E.s..e(false,' · waits in the pub'),270,17)
b.btn(332,f+7,132,44,e(false,'Take · ')..b.dollars(E.s*2),function()G.hire(E)end);f=f+63 end end
end
else
local a5,cD=G.boss(K);local s=w.turf[K]or 0
b.bar(214,F.title(v),s,100)local f=b.wrap(s>=100 and e(false,'The town is yours. While you are here with your people nobody argues.')or e(false,'The street boss: ')..a5..e(false,'. His strength ')..cD..e(false,', yours ')..C(cV()+bZ(k)/2+bK())..'.',246,444,25,3)+8
if s<100 then
b.btn(8,f,464,56,e(false,'Push his people out'),function()G.fight(1)end)b.btn(8,f+62,464,56,e(false,'Agree on a division'),function()G.fight(2)end)b.btn(8,f+124,464,56,e(false,'Remove the boss...'),function()b.confirm(e(false,'Go for a killing?'),e(false,'You may die yourself. The police will search, and at night there will be dreams.'),function()G.fight(3)end,e(false,'Go'))end)
end
f=f+(s<100 and 190 or 6)b.btn(8,f,464,56,e(false,'Police chief: ')..(w.cop[K]and e(false,'on your side')or b.Power.knownChief(K)==false and e(false,'honest')or e(false,'have a talk')),G.bribe)f=f+70
for a,h in pairs(w.turf)do if f<650 then b.text(16,f,F.title(F.Cities()[a])..': '..h..e(false,' of 100 · income ')..b.dollars(G.income(a)),448,18);f=f+25 end end
if f<640 then b.wrap(e(false,'Three towns, and they will call you king of the streets.'),f+4,444,22)end
end
b.bottom(b.back)end
end,
[4]=function(e,dt,R,B,b,I,eH,L,dL,H,C)
return function(a,f)local bT=a.p[a.i]b.card(8,f,180,196);b.Face.who(16,f+10,1.55,{name='m'..a.who,cid=1,fem=false,age=25+a.who%45},a.al>=50 and 2 or nil)local af,aV,av=250,f+92,C(54*a.got/a.need)for d=0,2 do b.box(af+40+d,aV-av-16+d,100-d*2,80-d*2)end
b.ink(af+82,aV-av-4,16,10);b.cut(af+86,aV-av-1,8,4)b.cut(af,aV,190,100);for d=0,1 do b.box(af+d,aV+d,188-d*2,100-d*2)end
for d=0,15 do b.ink(af+8+d*11,aV+8,6,2)end;for d=0,7 do b.ink(af+8,aV+14+d*11,2,6);b.ink(af+178,aV+14+d*11,2,6)end
for d=0,8 do b.line(af+24+d*16,aV+92,af+34+d*16,aV+78)end
f=f+208
b.bold(16,f,e(false,'Now he ')..B(dt[bT]),448,23)local v={};for d=1,#a.h do v[d]=B(({{false,'paper'},{false,'tram'},{false,'hat'},{false,'YOU'}})[a.h[d]])end
b.wrap(e(false,'So far: ')..table.concat(v,', ')..'.',f+32,444,22,2)
if eH(7)then b.text(16,f+80,e(false,'Your eye tells you: next he ')..B(dt[a.p[a.i%#a.p+1]])..'.',448,17)end
b.bar(f+106,e(false,'Suspicion'),a.al,100)b.text(16,f+134,e(false,'Moves until the tram: ')..a.left..e(false,' · pulled out ')..a.got..'/'..a.need,448,18)
f=f+168
b.btn(8,f,228,70,e(false,'Pull'),I(function()if bT==4 then a.al=a.al+H(18,62-R.s(3)*4-(R.has('soft')and 10 or 0))else a.al=a.al+3 end
a.got=a.got+1
if a.al>=100 then L(0,e(false,'A hand covered yours. "Can I help you?" It became very quiet around.'));return end
if a.got>=a.need then L(a.al<15 and 3 or a.al<55 and 2 or 1,e(false,'The purse changed its owner. The passer-by thanked you for making room.'));return end
dL(a)end))b.btn(244,f,228,70,e(false,'Watch'),I(function()a.al=H(0,a.al-8);dL(a)end))
b.btn(8,f+76,464,56,e(false,'Walk away empty-handed'),I(function()a.quit=1;L(0,e(false,'You changed your mind. That is a craft too.'))end))end
end,
[5]=function(cO,b,ac,cA)
return function(K)local aC,aw,cr={},{},b.current()for d=1,24 do
local x=cA(K*37+d,981+ac(),#cO);local N=cO[x];local E=N[9]local cX=#aC==3
if not aw[x]and b.year>=(N[12]or 0)and(not E or E[1]<=E[2]and cr>=E[1]and cr<=E[2]or E[1]>E[2]and(cr>=E[1]or cr<=E[2]))and(N[10]~=nil)==cX then aw[x]=true;aC[#aC+1]=N;if#aC==4 then break end end
end
if#aC<4 then for U,N in ipairs(cO)do if N[10]and cA(K+ac(),985,4)==1 then aC[#aC+1]=N;break end end end
return aC
end
end,
[6]=function(Q,as,aF,e,w,b,F,bg,cT,H,ac)
return function(bV)local k,K,N=b.person,F.S(b.hero),cT(bV)if not K or not N then return false end
if w.day==ac()then b.err=e(false,'One odd job a day. Tomorrow the board is new.');return false end
if k.energy<N[6]+6 then b.err=e(false,'Not enough energy. Get some sleep.');return false end
if as.cur and not as.cur.stars then b.screen='hands';return false end
if not bg.spend(N[5])then return false end
return Q.tx(function()w.day=ac();k.energy=k.energy-N[6];k.satiety=H(0,k.satiety-5)
local ba=aF.craftLevel(k,N[8])>=45 and 3 or aF.craftLevel(k,N[8])>=15 and 2 or 1
return as.gig(N[4],{id=bV,c=K,lv=ba,dark=N[10]and 1 or nil,back='gigs'})end)end
end,
[7]=function(aF,e,G,R,w,B,b,cT,V,C)
return function(a,bb)local r,k=a.gig,b.person
if G.ENDS[r.id]then return G.ENDS[r.id](a,bb,r)or''end
local N=cT(r.id);if not N then return''end
w.n=w.n+1
local t=C(G.pay(r.c,N)*({0.25,0.75,1,1.35})[bb+1]*(R.has('deft')and 1.25 or 1))if a.quit then t=0 end
k.cash=k.cash+t
local l=t>0 and e(false,'Paid ')..b.dollars(t)..'. 'or e(false,'Not paid. ')local av=({0,1,2,3})[bb+1];if av>0 then aF.gainCraft(k,N[8],av);l=l..aF.craftName(N[8])..' +'..av..'. 'end
if bb==3 then k.mood=V(100,(k.mood or 60)+6);if not N[10]then b.Politics.addFame(r.c,2);l=l..e(false,'People talk of you. ')end end
if N[10]then
local y=N[10];b.Street.name(1)local ct=R.caught(r.c,y[2]+(bb==0 and 14 or bb==3 and-8 or 0))if R.hit(ct)then b.EduLaw.openCase(r.c,B(y[1]),y[3],y[4],4);b.Politics.addFame(r.c,-6);l=l..e(false,'In the evening a policeman came. There will be a trial.')else l=l..e(false,'Nobody saw a thing.')end
end
b.log(e(false,'Odd job'),B(N[2])..(t>0 and': '..b.dollars(t)or'')..'.')return l
end
end,
[8]=function(ee,e,G,R,w,B,b,F,z,ac,C)
return function()local K=F.S(b.hero);local v=K and F.Cities()[K]if not v or v.ghost then b.screen='map';return end
b.header(e(false,'Odd jobs'),F.title(v)..e(false,' · the board changes every day'))local f=b.wrap(w.day==ac()and e(false,'You have done your share today. New papers tomorrow.')or e(false,'The better you play, the better the pay. One job a day.'),72,444,22,2)+8
for U,N in ipairs(G.offers(K))do
b.card(8,f,464,114,function()G.take(N[1])end)b.bold(20,f+8,B(N[2]),330,20);b.bold(352,f+8,e(false,'up to ')..b.dollars(C(G.pay(K,N)*1.35)),112,19)b.wrapAt(B(N[3]),20,f+36,436,21,2)local m=N[5]/60;b.text(20,f+88,(m%1==0 and z(m)or z(m)..(b.ru and',5'or'.5'))..e(false,' h · energy -')..N[6]..' · '..B(ee[N[4]])..(N[10]and e(false,' · caught: ')..R.caught(K,N[10][2])..'%'or''),440,16)
f=f+119
end
b.btn(8,622,464,56,e(false,'Seasonal work'),b.go('season_work'))b.bottom(b.go('go_walk'))end
end,
[9]=function(aY,e,w,b,F,ac)
return function(at)local k,K=b.person,F.S(b.hero);local v=K and F.Cities()[K]if not v or v.ghost then return false,e(false,'There is nobody to fight here.')end
if v.class<aY[at][4]then return false,e(false,'This town has no ring.')end
if ac()-w.last<5 then return false,e(false,'The bruises are still there. Days to the next fight: ').. 5-(ac()-w.last)..'.'end
if b.Maim and b.Maim.any(k)then return false,e(false,'The doctor at the door shook your shoulder: no ring for you.')end
if k.inj then return false,e(false,'They will not let you in with an injury.')end
if k.health<45 then return false,e(false,'The doctor at the door shakes his head: health below 45.')end
if k.energy<35 then return false,e(false,'You need at least 35 energy.')end
return true
end
end,
[10]=function(Q,aF,e,G,R,w,B,b,F,bg,ac,C)
return function(at,b8)local az,E=G.can(at);local k,K=b.person,F.S(b.hero)if not az then b.err=E;return false end
b8=b8 or 0
if k.cash<b8 then b.err=e(false,'Not enough for the stake.');return false end
if not bg.spend(120)then return false end
return Q.tx(function()local t,bB,c9=G.foe(at)local eB=aF.craftLevel(k,24)k.cash=k.cash-b8;k.energy=k.energy-22;w.last=ac()w.f={k=at,c=K,n=t,lv=c9,st=b8,pay=G.prize(K,at),rd=1,ex=1,hp=60+R.s(2)*5+R.s(1)*2,br=50+R.s(2)*6,ehp=C(60+c9*7),ebr=C(50+c9*6),pt=0,ept=0,cr=eB,
say=B(bB[1])..e(false,': ')..B(bB[2])..'.'}w.f.mh,w.f.mb,w.f.meh,w.f.meb=w.f.hp,w.f.br,w.f.ehp,w.f.ebr
G.think();b.screen='fight';return true
end)end
end,
[11]=function(Q,dq,aY,e,G,eh,R,w,B,b,ag,D,H,V,cu,C)
return function(E)local p,k=w.f,b.person
if not p or p.over then return false end
return Q.tx(function()local u=aY[p.k][3]local d=eh[E][p.m]local j,n=d[1],d[2]if E==4 and R.has('duck')and p.m~=4 then n=n*0.4;j=j+0.15 end
local a1=(R.s(1)*u[1]+R.s(3)*u[3]+R.s(2)*0.3*u[2])*0.95+p.cr/14+3
local c3=p.lv*2.15+4
if p.br<15 then a1=a1*0.6 end;if p.ebr<15 then c3=c3*0.6 end
if R.has('fist')then a1=a1*1.25 end
j,n=C(j*a1*(80+D(40))/100),C(n*c3*(80+D(40))/100*(1-(R.s(3)-5)*0.03))p.ehp,p.hp=H(0,p.ehp-j),H(0,p.hp-n);p.pt,p.ept=p.pt+j,p.ept+n
p.br=ag(p.br-dq[E],0,p.mb);p.ebr=ag(p.ebr-dq[p.m],0,p.meb)local eR=b.lower(B(cu(p)[p.m]))p.say=e(false,'You: ')..b.lower(B(cu(p)[E]))..e(false,'. He: ')..eR..'. '..(j>0 and n>0 and e(false,'Both got it: he lost ')..j..e(false,', you ')..n..'.'or j>0 and e(false,'A hit! He lost ')..j..'.'or n>0 and e(false,'You took ')..n..'.'or e(false,'The public wants its money back.'))
if p.ehp<=0 then return G.over(true,true)elseif p.hp<=0 then return G.over(false,true)end
p.ex=p.ex+1
if p.ex>5 then p.ex=1;p.rd=p.rd+1;p.br=V(p.mb,p.br+18+R.s(2)*2);p.ebr=V(p.meb,p.ebr+24);p.hp=V(p.mh,p.hp+R.s(2))if p.rd>3 then return G.over(p.pt>p.ept,false)end
p.say=p.say..e(false,' The gong. Round ')..p.rd..'.'end
G.think();return true
end)end
end,
[12]=function(cM,aF,aY,e,R,w,B,b,D,z,H,V,C)
return function(bp,c5)local p,k=w.f,b.person
local l
p.over,p.win=true,bp
b.Politics.addFame(p.c,p.k<3 and(bp and 3 or 1)or 0)aF.gainCraft(k,24,bp and 3 or 1);R.grow(p.k==2 and 1 or 3,8);R.grow(2,6);R.xp(bp and 8+p.n*4 or 5)local c4=C((1-p.hp/p.mh)*26*aY[p.k][5]*(R.has('nine')and 0.7 or 1))k.health=H(6,k.health-c4)
if bp then
w.w=w.w+1;w.r[p.k]=V(9,w.r[p.k]+1);local t=p.pay+p.st*2;k.cash=k.cash+t;w.won=w.won+t
k.mood=V(100,(k.mood or 60)+12)l=(c5 and e(false,'He lies there counting the lamps. ')or e(false,'The referee raised your hand. '))..e(false,'Yours: ')..b.dollars(t)..'.'
if p.n==9 and not w.ch[p.k]then w.ch[p.k]=true;if b.Past then b.Past.add((p.k==3 and e(false,'First in the cellars of the land: ')or e(false,'Champion of the country: '))..b.lower(B(aY[p.k][1]))..'.',true)end;l=l..e(false,' You are the champion!')end
else
w.l=w.l+1;if w.r[p.k]>0 and D(2)==1 then w.r[p.k]=w.r[p.k]-1 end
local t=p.k<3 and C(p.pay*0.3)or 0;k.cash=k.cash+t
l=(c5 and e(false,'The ceiling was closer than you thought. ')or e(false,'The referee raised the other hand. '))..(t>0 and e(false,'For courage ')..b.dollars(t)..'.'or'')
if c5 and D(100)<=20+p.n*3+(p.k==3 and 20 or 0)-(R.has('nine')and 15 or 0)and b.Body then local E=b.Body.hurt(k,({'ribs','head','arm'})[D(3)],e(false,'The fight ended before the blow did.'));if E then l=l..' '..E end end
end
if c4>0 then l=l..e(false,' Health -')..c4..'.'end
if p.k==3 then
if b.Street then b.Street.name(bp and 2 or 1)end
if R.hit(z(R.caught(p.c,8)/2))then b.EduLaw.openCase(p.c,e(false,'Illegal fights'),C(20+p.pay),8,5);l=l..e(false,' A raid! Everyone was written down, there will be a trial.')end
end
b.log(B(aY[p.k][1]),B(cM[p.n][1])..': '..(bp and e(false,'a win')or e(false,'a loss'))..'.')p.say=l
return true
end
end,
[13]=function(ea,Q,b,z,H,V,C)
return function(c,f,y,cy,es,dY)local b={ink=function(j,n,u,m)dY(j,n,u,m,1)end,cut=function(j,n,u,m)dY(j,n,u,m,0)end}local i=cy==4 and-16 or cy==2 and 10 or cy==3 and-4 or 0
local ai=ea[cy]local function ax(aH,_,dF,eV,dN)
local dh={}local function dK(h)if dN==1 then b.ink(h[1],f+h[3],h[2],h[4])else b.cut(h[1],f+h[3],h[2],h[4])end end
local an,cz={},{}for d=1,#aH do
local h=aH[d];local j,n={},{};an[d],cz[d]=j,n
for t=0,8 do
local v=t/8;local cW=h[2]+(h[5]-h[2])*v;local b4=h[3]+(h[6]-h[3])*v+eV;local P=h[1]+(h[4]-h[1])*v
if b4>0 then
for q=H(_,_+2*z((cW-b4-_)/2)),V(dF,z(cW+b4)),2 do
local m=q-cW;local u=b4*b4-m*m
if u>0 then u=u^0.5;if not j[q]or P-u<j[q]then j[q]=P-u end;if not n[q]or P+u>n[q]then n[q]=P+u end end
end
end
end
end
Q.V.pause(12)for q=_,dF,2 do
local l={}
for d=1,#aH do local j=an[d][q];if j then
local t=#l+1;while t>1 and l[t-1][1]>j do l[t]=l[t-1];t=t-1 end
l[t]={j,cz[d][q]}end end
local t,x=1,0
while t<=#l do
local j,n=l[t][1],l[t][2]while l[t+1]and l[t+1][1]<=n do t=t+1;n=H(n,l[t][2])end
t=t+1
local af,u=C(y>0 and c+j or c-n),H(1,C(n-j))
x=x+1
if dN<3 then
local h=dh[x]if h and h[3]+h[4]==q and math.abs(h[1]-af)<=1 and math.abs(h[2]-u)<=2 and h[4]<8 then h[4]=h[4]+2
else if h then dK(h)end;dh[x]={af,u,q,2}end
elseif q%6==0 then local o=H(2,C(u*0.42));b.ink(y>0 and af or af+u-o,f+q,o,1)end
end
end
for U,h in pairs(dh)do dK(h)end
end
local bY={{-6,58,13,-24,98,8},{-24,96,9,-32,136,5},{-32,138,5,-16,140,4},{8,58,14,26,94,9},{26,94,9,20,136,5},{20,138,5,38,140,4},{0,56,16,i*0.5,30,15},{i*0.5,30,15,i,6,18},{i-8,2,9,i+12,2,9},{i+2,-6,8,i*1.2+6,-20,7},{i*1.3+7,-32,15,i*1.3+11,-22,10},{i*1.3+21,-27,3,i*1.3+24,-24,3}}
local ck={{ai[7]+i,ai[8],9,ai[9]+i-4,ai[10],7},{ai[9]+i,ai[10],11,ai[9]+i+4,ai[10],11}}local bJ={{ai[1]+i,ai[2],10,ai[3]+i,ai[4],7},{ai[3]+i,ai[4],7,ai[5],ai[6],6},{ai[5],ai[6],12,ai[5]+5,ai[6],11}}if es then
ax(ck,-20,30,2,2);ax(ck,-20,30,0,1)ax(bY,-50,144,2,2);ax(bY,-50,144,0,1)
ax(bJ,-36,32,3,2);ax(bJ,-36,32,0,1)for d=0,5 do b.cut(c+(i*0.6-14+d)*y-(y<0 and 10 or 0),f+12+d*5,10,1)end
b.cut(c-16,f+48,32,3);b.cut(c+14*y-1,f+54,3,18);for d=0,3 do b.cut(c+17*y-(y<0 and 6 or 0),f+74+d*5,6,1)end
b.cut(c+C(i*1.3+15)*y-2,f-32,4,2)
for d=0,3 do b.cut(C(c+(ai[5]+2)*y)-4,C(f+ai[6]-7+d*2),7-d,1)end
else
ax(ck,-20,30,2,1);ax(ck,-20,30,0,2)ax(bY,-50,144,2,1);ax(bY,-50,144,0,2);ax(bY,-14,138,-1,3)b.ink(c-15,f+50,30,22)b.ink(c+C(i*1.3+15)*y-2,f-33,4,3)
local aL=c+C(i*1.3+4)*y;for d=0,11 do local u=z((225-(14-d*2)^2)^0.5);local o=d<4 and u*2-d*2 or 12-d;b.ink(y>0 and aL+2-u or aL-2+u-o,f-46+d*2,o,2)end
ax(bJ,-36,32,2,1);ax(bJ,-36,32,0,2);ax(bJ,-36,32,-1,3)end
end
end,
[14]=function(Q,cM,aY,e,G,w,B,eo,b,dE,z,H,cu,C)
return function()local p=w.f
if not p then b.screen='ring';return end
if not p.over and b.Rules.gate('fight')then return end
local bB=cM[p.n]b.header(B(aY[p.k][1]),p.over and(p.win and e(false,'a win')or e(false,'a loss'))or e(false,'round ')..p.rd..e(false,' of 3 · exchange ')..p.ex..e(false,' of 5'))
b.bold(16,66,b.person.name:match('^%S+'),220,18);b.bold(244,66,B(bB[1]),224,18)local function cl(c,f,s,E,cX)b.box(c,f,220,14);local t=C(216*s/H(1,E));if cX then b.ink(c+2,f+2,t,10)else for h=0,t-2,4 do b.ink(c+2+h,f+2,2,10)end end end
cl(16,90,p.hp,p.mh,true);cl(244,90,p.ehp,p.meh,true);cl(16,108,p.br,p.mb);cl(244,108,p.ebr,p.meb)
b.text(16,124,e(false,'strength ')..p.hp..e(false,' · breath ')..p.br,220,15);b.text(244,124,e(false,'strength ')..p.ehp..e(false,' · breath ')..p.ebr,224,15)b.Pen.hall(p.k)dE(162,248,1,p.pose or 3,true);dE(318,248,-1,p.over and 3 or p.tl,false)
if b.dry then return end
if p.over then
b.wrap(p.say,424,444,27,6)b.btn(8,610,464,70,e(false,'Leave the hall'),function()Q.tx(function()w.f=nil end);b.screen='ring'end);b.backFn=function()Q.tx(function()w.f=nil end);b.screen='ring'end;return
end
local f=b.wrap(p.say,418,416,22,3);b.Rules.mark('fight',440,456)b.bold(16,486,e(false,'He ')..B(eo[p.tl])..'.',448,18)for d,t in ipairs(cu(p))do b.btn(8+(d-1)%2*236,514+z((d-1)/2)*60,228,54,B(t),function()p.pose=d;G.act(d)end)end
b.btn(8,638,464,48,e(false,'Give up'),G.yield)
b.bottom(function()b.err=e(false,'One leaves the ring after the gong.')end)end
end,
[15]=function(e,b,F,D,L,c7)
return function(a)local t=c7(a);a.blood=a.blood-t;a.lost=a.lost+t
if a.sleep>0 then a.sleep=a.sleep-1;if a.sleep==0 then a.msg=e(false,'The patient opened their eyes and asked how much longer.')end end
if a.blood>0 then return end
a.blood=0
if D(10)<=4 then if b.Politics then b.Politics.addFame(F.S(b.hero)or 1,-3)end;L(0,e(false,'The heart stopped. For a long time you sat in the corridor beside the patient\'s coat.'))
else L(0,e(false,'You had to close the wound and call the senior. The patient lived; so did you, but not at once.'))end
end
end,
[16]=function(e,ch,b,D,L,cs)
return function(a)if a.st>=3 then for d=1,#ch do if a.v[d]==1 or a.v[d]==2 then b.err=e(false,'You cannot sew yet: first tie every vessel.');return end end end
a.st=a.st+1
if a.st==5 then L(a.blood>=70 and 3 or a.blood>=40 and 2 or 1,e(false,'The last stitch. The patient woke and asked for soup. No soup yet.'));return end
a.msg=nil
local t=({1,2,1,0})[a.st]+(a.st<4 and D(4)<a.lv and 1 or 0)
for U=1,t do local bS={};for d=1,#ch do if a.v[d]==0 then bS[#bS+1]=d end end
if#bS>0 then local d=bS[D(#bS)];a.v[d]=1;a.s[d]=D(3)end end
cs(a)end
end,
[17]=function(O,g,W,Z,ad,X)
return function(a)local c,f=240,284;local l=a.st
local j,n=({[0]=0,122,140,140,122})[l],({[0]=0,26,62,62,24})[l]local function c8(k,h)local v={};for d=0,11 do local i=d/12*2*ad;v[#v+1]=c+k*Z(i);v[#v+1]=f+h*X(i)*(W(Z(i))>0.8 and 0.7 or 1)end;return g.soft(v,1)end
if l==2 or l==3 then
for i=-1,1,2 do for h=-1,1,2 do local aL=c+h*62
g.shape({aL-5,f+i*44,aL+5,f+i*44,aL+5,f+i*112,aL-5,f+i*112},2);g.shape({aL-15,f+i*112,aL+15,f+i*112,aL+15,f+i*119,aL-15,f+i*119},1)end end
if l==2 then
local d=a.case
if d==1 then g.shape({c-8,f+4,c+14,f-4,c+40,f+4,c+56,f+20,c+48,f+28,c+30,f+14,c+8,f+10,c-4,f+14},3,2)
elseif d==2 then g.shape({c-20,f+18,c-2,f-24,c+8,f-8,c+26,f-18,c+12,f+22},4)elseif d==3 then for h=0,4 do g.ball(c+Z(h*1.26)*13,f+X(h*1.26)*9,2)end;g.ball(c,f,24,2,17)elseif d==4 then g.ball(c+4,f+2,17,3);else g.shape({c-26,f+6,c-14,f-18,c+12,f-20,c+28,f-2,c+18,f+18,c-10,f+20},3,2)end
end
for h=-2,2 do local P=c+h*44;g.shape({P-30,f+26,P-26,f+2,P,f-10+h%2*8,P+26,f+4,P+30,f+28,P,f+38},3,2)end
for h=-1,1 do local P=c+h*50;g.shape({P-32,f-8,P-24,f-34,P+4,f-42,P+30,f-30,P+32,f-6,P,f+2},3,2)end
end
if l>0 then
if l==4 then for d=-4,4 do local P=c+d*24;g.path({P-5,f-13,P+5,f+13});g.path({P+5,f-13,P-5,f+13})end;g.path({c-110,f,c-40,f+2,c+40,f-2,c+110,f})end
g.shape(c8(j,n),l==1 and 4 or l==4 and 2 or 1)g.shape(c8(j+7,n+7),2);g.shape(c8(j+16,n+15),4)else for d=0,11 do local A=c-118+d*21;g.path({A,f+X(d*0.6)*2,A+11,f+X(d*0.6+0.3)*2})end end
for i=-1,1,2 do g.path({c+i*30,f-104,c+i*80,f-98,c+i*128,f-80,c+i*164,f-50});g.path({c+i*150,f+70,c+i*176,f+40,c+i*186,f+8})end
g.shape(g.oval(c,f,208,122,26),2)for d=0,43 do local i=d/44*2*ad;local q=1.06+d%3*0.07;g.path({c+Z(i)*212,f+X(i)*126,c+Z(i+0.04)*212*q,f+X(i+0.04)*126*(q+0.03)})end
g.mark(g.oval(c,f,216,129,26))O.hatch(8,152,472,152,472,418,8,418,12);g.box(8,152,463,266)
end
end,
[18]=function(ec,Y,e,g,ch,cQ,B,b,I,ey,Z,z,c7,V,cs,eW,ad,C,X)
return function(a,f)b.bar(f-4,e(false,'Strength'),a.blood,100);b.bar(f+26,e(false,'Sleeps, moves'),a.sleep,20)local J=b.oy
g.show('cut'..a.st..a.case,8,152,471,418,function()eW(a)end)b.oy=0
for d,l in ipairs(ch)do if a.v[d]>0 then
local c,o=240+l[1],284+l[2]for h=-20,20,2 do local u=C((1-(h/22)^2)^0.5*27);b.cut(c-u,o+h,u*2,2)end
for h=0,4 do b.g:polyline({c-25,o-7+h,c-8,o-3+h,c+6,o-1+h,c+25,o+5+h})end
for h=0,2 do b.g:polyline({c-4,o-2+h,c+4,o-11+h,c+12,o-15+h});b.g:polyline({c+4,o+2+h,c-3,o+10+h,c-10,o+13+h})end
if a.v[d]==1 then
for h=0,1 do local k={};for i=0,24 do k[#k+1]=C(c+Z(i*ad/12)*(29+h));k[#k+1]=C(o+X(i*ad/12)*(22+h))end;b.g:polyline(k)end
for h=1,a.s[d]do local j=c+(h-(a.s[d]+1)/2)*15;b.cut(j-7,o+23,14,20);for q=0,7 do local u=q<5 and 2+q*2 or 14-q;b.ink(j-z(u/2),o+25+q*2,u,2)end end
elseif a.v[d]==2 then
for h=0,2 do b.line(c-12+h,o-26,c+5+h,o+10);b.line(c+12+h,o-26,c-5+h,o+10)end
for i=-1,1,2 do local k={};for q=0,8 do k[#k+1]=C(c+i*15+Z(q*0.7854)*7);k[#k+1]=C(o-32+X(q*0.7854)*7)end;b.g:polyline(k)end
else for h=-2,2 do b.line(c+h*2-2,o-9,c+h*2+2,o+9)end end
if a.v[d]<3 then b.hit(c-34,o-30,68,62,I(function()Y.cut.tap(a,d)end),'vessel '..d)end
end end
b.oy=J
f=408
local t=c7(a)b.wrap((a.msg and a.msg..' 'or'')..(t>0 and e(false,'Lost each move: ')..t..'. 'or'')..e(false,'Free clamps: ')..ey(a)..'.',f,412,22,2)
local l=cQ[a.st+1]b.btn(8,462,464,66,a.st+1 ..e(false,' of 5. ')..B(l)..(a.st==2 and B(ec[a.case])or''),I(function()Y.cut.step(a)end))b.btn(8,536,228,60,e(false,'Drip · ')..a.drip,I(function()if a.drip>0 then a.drip=a.drip-1;a.blood=V(100,a.blood+20);a.msg=e(false,'The cheeks grew pink.');cs(a)else b.err=e(false,'No drips left.')end end))
b.btn(244,536,228,60,e(false,'Ether · ')..a.ether,I(function()if a.ether>0 then a.ether=a.ether-1;a.sleep=V(20,a.sleep+5);a.blood=a.blood-4;a.msg=e(false,'Even breath, a fainter pulse.');cs(a)else b.err=e(false,'The ether has run out.')end end))
b.text(16,604,e(false,'Drip: strength +20. Ether: sleep +5 moves, strength -4.'),448,17)end
end,
[19]=function(e,cg,g,B,b,I,L,z,H,eX,C)
return function(a,f)b.text(16,f-4,e(false,'Notes: ')..a.n..e(false,' of ')..a.last..e(false,' · mistakes ')..a.bad..e(false,' of 3'),400,19)
g.show('piano',8,114,471,380,eX)local J=b.oy;b.oy=0
local aa=a.look and a.q or a.put;local t=a.look and a.n or#a.put
local af,b1
for d=1,t do
local c,o=54+(aa[d]-1)*93,152+z((d-1)*190/H(1,a.n-1))if af then local y=H(1,((c-af)^2+(o-b1)^2)^0.5);local j,n=(c-af)/y,(o-b1)/y;for h=18,y-22,9 do b.line(af+j*h,b1+n*h,af+j*(h+4),b1+n*(h+4))end end
for h=-15,15 do local u=C((1-(h/16)^2)^0.5*16);b.ink(c-u,o+h,u*2,1)end
for h=-11,11 do local u=C((1-(h/12)^2)^0.5*12);b.cut(c-u,o+h,u*2,1)end
b.bold(c-15,o-12,tostring(d),30,20,true)af,b1=c,o
end
b.oy=J
f=362
for d=1,5 do local c=8+(d-1)*93
b.box(c,f,92,178);b.box(c+1,f+1,90,176);if d>1 and d~=4 then b.ink(c-23,f,45,96)end
b.bold(c,f+140,B(cg[d]),92,21,true)if not a.look then b.hit(c,f,92,178,I(function()local x=#a.put+1
if a.q[x]~=d then
a.bad=a.bad+1;a.put,a.look={},1;a.note=e(false,'Wrong one: after number ')..x-1 ..e(false,' comes ')..B(cg[a.q[x]])..'.'
if a.bad>3 then L(0,e(false,'The public clapped before you had finished. Out of politeness.'))end
return
end
a.put[x]=d;a.note=nil
if x==a.n then
if a.n==a.last then local i=a.bad+a.peek;L(i==0 and 3 or i<=2 and 2 or 1,i<=2 and e(false,'The last note still hangs under the ceiling and listeners stand in the doorway.')or e(false,'The melody did not know itself at once. But it did.'))
else a.n,a.put,a.look,a.note=a.n+1,{},1,e(false,'Right! Now one note longer.')end
end
end),e(false,'key ')..d)end
end
b.text(16,546,a.note or a.look and e(false,'Remember the order by the numbers.')or e(false,'Notes played: ')..#a.put..e(false,' of ')..a.n,448,19)
if a.look then b.btn(8,578,464,70,e(false,'I have it, I play'),I(function()a.look,a.note=nil,nil end))else b.btn(8,578,464,70,e(false,'Look once more'),I(function()a.look,a.put,a.peek=1,{},a.peek+1 end))end
end
end,
[20]=function(bN,cZ,D,cq)
return function(a,ba)
local cz,aa=cZ(),{}local bB=cZ()for d=1,ba+3 do local k=bB[d]for U=1,30 do
local v=D(6);if v>2 and D(2)==1 then v=D(2)end
local u={k,v,v<=2 and(k+D(5)-1)%6+1 or nil}local d3;for U,h in ipairs(aa)do if h[2]<=2 and h[3]==k and h[1]==u[3]then d3=true end end
if not d3 and cq(cz,u)then aa[#aa+1]=u;break end
end
end
a.w,a.n,a.seed=aa,0,D(900)for U=1,60 do a.at=cZ();if bN(a.at,aa)<=#aa-3 then break end end
end
end,
[21]=function(e,bN,L)
return function(a,d)if not a.pick then a.pick=d;return end
if a.pick==d then a.pick=nil;return end
a.at[d],a.at[a.pick]=a.at[a.pick],a.at[d];a.pick=nil;a.n=a.n+1
if bN(a.at,a.w)==#a.w then L(a.n<=5 and 3 or a.n<=9 and 2 or 1,e(false,'Everyone is seated and smiles at each other. Nobody looked away in the photograph.'))elseif a.n>=14 then L(0,e(false,'The guests got tired of changing seats and went to stand in the corridor. They are happy there.'))end
end
end,
[22]=function(Y,cN,e,B,b,I,bN,L,z,cq,H)
return function(a,f)b.text(16,f-4,e(false,'Window'),90,18);b.text(110,f-4,e(false,'Moves: ')..a.n..e(false,' of 14'),220,18,true);b.text(340,f-4,e(false,'Door'),88,18,true)f=f+28
for d=1,6 do
b.pause(3)local k=a.at[d];local c,o=8+(d-1)%3*156,f+z((d-1)/3)*162
local cI,az=false,true
for U,u in ipairs(a.w)do if u[1]==k then cI=true;if not cq(a.at,u)then az=false end end end
b.card(c,o,152,156);if a.pick==d then for h=2,5 do b.box(c+h,o+h,152-h*2,156-h*2)end end
b.Face.coarse=true;b.Face.who(c+30,o+12,0.951,{name='guest '..a.seed..' '..k,fem=k%2==0,age=20+(a.seed+k*37)%50,craftId=11},cI and(az and 1 or 2)or nil);b.Face.coarse=nil
b.cut(c+6,o+124,140,26);b.bold(c+6,o+125,B(cN[k]),140,19,true)b.hit(c,o,152,156,I(function()Y.quiz.swap(a,d)end),'seat '..d)end
f=f+332
local eq={{false,'next to: '},{false,'not next to: '},{false,'in the front row'},{false,'in the back row'},{false,'by the window'},{false,'by the door'}}
for d,u in ipairs(a.w)do
local o=f+(d-1)*27;b.box(18,o+3,16,16);if cq(a.at,u)then b.ink(20,o+5,12,12)end
b.text(44,o,B(cN[u[1]])..': '..B(eq[u[2]])..(u[3]and B(cN[u[3]])or''),420,19)end
f=f+#a.w*27+8
b.btn(8,H(f,600),464,54,e(false,'Let them sit like this'),I(function()local an=#a.w-bN(a.at,a.w);L(an==1 and 1 or 0,an==1 and e(false,'One guest sighed all evening. The rest were content.')or e(false,'In half an hour they all changed seats by themselves, loudly.'))end))
end
end,
[23]=function(e,b,L)
return function(a,t)local d=a.on
if a.s[d]==a.a[d]then b.err=e(false,'This pin is set. Choose another.');return end
a.s[d]=a.s[d]+t;a.left=a.left-1
local aK=true
if a.s[d]>a.a[d]then a.s[d]=0;a.left=a.left-1;a.msg=e(false,'Too hard: the pin fell and it was heard.')elseif a.s[d]==a.a[d]then a.msg=e(false,'Click! The pin is set.')else a.msg=nil end
for h=1,#a.a do if a.s[h]~=a.a[h]then aK=false end end
if aK then L(a.left>=3 and 3 or a.left>=1 and 2 or 1,e(false,'A click, quiet and polite. It is open.'));return end
if a.left<=0 then L(0,e(false,'A light came on behind the door. The pick stayed in the lock, you in the lane.'));return end
if a.s[d]==a.a[d]then for h=1,#a.a do if a.s[h]~=a.a[h]then a.on=h;break end end end
end
end,
[24]=function(Y,e,R,g,B,b,I,et,L,z,H,C)
return function(a,f)local t=#a.a;local u=z(400/t)b.text(16,f-4,e(false,'Moves left: ')..a.left,400,20)g.show('lock'..t,8,114,471,404,function()et(t)end)
local J=b.oy;b.oy=0
for d=1,t do
local c=40+z((d-0.5)*u);local az=a.s[d]==a.a[d]local eT=346-z(a.s[d]*110/(az and a.a[d]or H(a.a[d]+1,10)))local _=eT-46
local k,c1={},false
for h=0,7 do local o=142+(_-144)*h/7;k[#k+1]=c+(c1 and 13 or-13);k[#k+1]=C(o);c1=not c1 end;b.g:polyline(k)
if az then b.ink(c-15,_,30,360-_);b.cut(c-15,234,30,2)else b.cut(c-15,_,30,360-_);for h=0,1 do b.box(c-15+h,_+h,30-h*2,360-_-h*2)end;for h=_+8,352,8 do b.line(c+2,h,c+12,h)end end
if a.on==d and not az then b.g:polyline({c-8,372,c,364,c+8,372,c-8,372});b.ink(c-2,370,4,12)end
b.hit(c-34,110,68,262,I(function()a.on=d end),'pin '..d)end
for h=0,1 do for c=24,452,12 do b.line(c,234+h,c+7,234+h)end end
b.oy=J
for d=1,t do local c=40+z((d-0.5)*u);if a.on==d then b.box(c-40,394,80,30)end;b.bold(c-42,398,Y.lock.word(a,d),84,18,true)end
b.wrap(a.msg or(R.has('eye')or R.s(6)>=7)and a.a[a.on]>a.s[a.on]and e(false,'Your fingers tell you: left to go ')..(a.a[a.on]-a.s[a.on])..'.'or e(false,'The dashed line: lift the pin up to it.'),434,444,22,2)
for d,v in ipairs({{false,'Gently · 1'},{false,'Evenly · 2'},{false,'Hard · 3'}})do b.btn(8+(d-1)*156,486,152,76,B(v),I(function()Y.lock.push(a,d)end))end
b.btn(8,572,464,56,e(false,'Give up'),I(function()a.quit=1;L(0,e(false,'The lock kept its opinion.'))end))
end
end,
[25]=function(e,a4,er,D,L,H)
return function(a,d)if a.t[d]then return end
local y=er(d,a.a);a.left=a.left-1
if y==0 then
a.i=a.i+1;a.t={};a.msg=a.i<=3 and e(false,'Click! The dial turns the other way. Find the next number.')
if a.i>3 then a.open=1;a.left=H(1,a.left);a.msg=e(false,'The door opened. Be quick while the watchman is far.')else a.a=(a.a+2+D(a4-5))%a4+1 end
return
end
a.t[d]=y==1 and 3 or y<=3 and 2 or y<=5 and 1 or 4
a.msg=({e(false,'Dull, rather far.'),e(false,'Clear. Somewhere near.'),e(false,'It rings! Right beside.'),e(false,'Silence.')})[a.t[d]]
if a.left<=0 then a.msg=nil;L(0,e(false,'The watchman came to see who turns the dial so patiently.'))end
end
end,
[26]=function(g,a4,Z,z,ad,X)
return function(dd)local c,f=240,294
if dd then
for d=6-dd,5 do local j,n=176+d%3*62,372-z(d/3)*66;g.path({j-8,n-14,j+8,n-14});g.shape({j-22,n+20,j-26,n,j-14,n-20,j-8,n-28,j+8,n-28,j+14,n-20,j+26,n,j+22,n+20},d%2==0 and 3 or 2,1)end
g.lines(128,396,220,24,3);g.box(124,150,228,272)
g.ball(420,284,10,1,26);g.shape({360,128,452,150,452,424,360,444},4);g.box(112,138,252,296)else
g.ball(c,f,12,1);for d=0,3 do local j=d*ad/2+0.4;g.limb(c,f,5,c+Z(j)*46,f+X(j)*46,4,2);end
g.ball(c,f,56,3);g.ball(c,f,62,2)for d=1,a4 do local j=(d-1)/a4*2*ad-ad/2;g.path({c+Z(j)*64,f+X(j)*64,c+Z(j)*76,f+X(j)*76})end
g.ball(c,f,80,2);g.ball(c,f,148,2)for d=0,3 do g.ball(d%2==0 and 60 or 420,d<2 and 142 or 446,8,3)end
end
if not dd then g.slope(36,124,408,340,9)end
g.box(36,124,408,340);g.box(28,116,424,354)end
end,
[27]=function(dp,Y,e,g,a4,b,I,Z,L,ad,C,X,d4)
return function(a,f)local J=b.oy
if a.open then
b.bold(16,f-4,e(false,'Bags taken: ')..a.bags..e(false,' of ')..dp,400,20)
g.show('vault'..a.bags,8,114,471,472,function()d4(dp-a.bags)end)b.wrap(a.msg or e(false,'Moves until the watchman comes: ')..a.left..'.',462,444,24,2)b.btn(8,516,464,70,e(false,'Take a bag · moves left ')..a.left,I(Y.safe.take))
b.btn(8,594,464,60,e(false,'Enough, we leave'),I(function()L(a.bags>=4 and 3 or a.bags>=2 and 2 or a.bags==1 and 1 or 0,a.bags>0 and e(false,'You closed the door behind you. In the morning the cashier long wondered what was wrong.')or e(false,'Opened, looked and closed. An excursion.'))end))
return
end
b.text(16,f-4,e(false,'Number ')..a.i..e(false,' of 3 · tries ')..a.left,400,20)g.show('safe',8,114,471,472,function()d4()end)b.oy=0
for d=1,a4 do
local j=(d-1)/a4*2*ad-ad/2;local c,o=C(240+Z(j)*114),C(294+X(j)*114)
local v=a.t[d]if v then
b.cut(c-17,o-15,34,30)if v==4 then b.ink(c-3,o-3,6,6)else for h=1,v do for i=0,1 do local k={};for q=-3,3 do k[#k+1]=C(c-12+Z(q*0.3)*(h*8+i));k[#k+1]=C(o+X(q*0.3)*(h*8+i))end;b.g:polyline(k)end end;b.ink(c-14,o-2,4,4)end
else b.text(c-18,o-10,tostring(d*5),36,18,true)end
b.hit(c-21,o-21,42,42,I(function()Y.safe.listen(a,d)end),'mark '..d)end
b.oy=J
b.wrap(a.msg or e(false,'Put your ear to it and turn: tap any mark.'),462,444,24,2)b.btn(8,594,464,60,e(false,'Leave while it is quiet'),I(function()a.quit=1;L(0,e(false,'The safe kept the money.'))end))
end
end,
[28]=function(e,R,b,ag,L,b5)
return function(a)local s,c,f=b5(a)if a.y==6 or not(s[a.x*10+a.y]or c==a.x and f==a.y)then return end
if R.hit(ag(6+(R.s(3)-5)*4+(R.has('soft')and 12 or 0),0,40))then b.err=e(false,'He looked straight at you and thought of taxes.');return end
a.seen=a.seen+1;b.err=e(false,'"Looking for something?" You study the soap.')
if a.seen>=2 then b.err=nil;L(0,e(false,'"And now the pockets, please." The shop closed for stock-taking with you inside.'))end
end
end,
[29]=function(e,B,dA,b,W,L,b5,di,dj,cH)
return function(a,j,n)if W(j-a.x)+W(n-a.y)~=1 or cH(a,j,n)then return end
local U,by,aO=b5(a)if by==j and aO==n then b.err=e(false,'The owner stands there. Better not push.');return end
a.x,a.y,a.n=j,n,a.n+1
local ae=j*10+n;local d=a.g[ae]if d then a.g[ae]=nil;a.bag=a.bag+1;a.sum=a.sum+dA[d][2];b.err=e(false,'In your pocket now: ')..B(dA[d][1])..'.'end
if n==6 and a.bag>0 then b.err=nil;L(a.sum>=9 and a.seen==0 and 3 or a.sum>=5 and 2 or 1,e(false,'The bell on the door rang, you held the door for a lady. Out.'));return end
dj(a);di(a)
end
end,
[30]=function(O,g)
return function(d,A,s)local c,f=O.P(A,s,13)if d==1 then g.ball(c-2,f-4,1.4);g.ball(c+5,f-3,1.2);g.shape({c-11,f,c+10,f,c+10,f-8,c-11,f-1},2)elseif d==2 then g.lines(c-6,f-11,12,5,2);g.box(c-7,f-16,14,16);g.solid(c-8,f-18,16,2)elseif d==3 then g.path({c,f-11,c,f-16,c,f-11,c+4,f-10});g.ball(c,f-11,7,2);g.shape({c-11,f,c-10,f-14,c,f-23,c+10,f-14,c+11,f},1)
else g.ball(c,f-6,2);g.shape({c-12,f-9,c-9,f-16,c+9,f-16,c+12,f-9},4);g.box(c-12,f-9,24,9)end
O.flat(A-0.27,s-0.27,A+0.27,s+0.27,13,0);O.walls(A-0.27,s-0.27,A+0.27,s+0.27,0,13,{dark=3})end
end,
[31]=function(Y,O,e,dv,g,b,W,I,L,z,b5,e2,di,dj,fa,cH)
return function(a,f)local e1,by,aO,a6,a7=b5(a)b.text(16,f-4,e(false,'Things in pocket: ')..a.bag..e(false,' · seen ')..a.seen..e(false,' of 2'),410,18)
b.bold(16,f+20,a.blind>0 and e(false,'The owner looks for the coin, moves: ')..a.blind or e(false,'The owner will ')..({e(false,'walk on.'),e(false,'stand still.'),e(false,'turn round!')})[a.nx],410,19)
local ae='shop'..a.m..a.x..a.y..':'..a.o..a.d..a.blind..a.seen;for d in pairs(a.g)do ae=ae..','..d end
g.show('shop'..a.n..':'..#ae..ae:sub(1,22),4,134,475,492,function()local am={}for n=1,6 do for j=1,6 do local ex=dv[a.m][n]:sub(j,j)local bV=j*10+n
if j==a.x and n==a.y then am[#am+1]={j+n+0.2,1,j,n}end
if j==by and n==aO then am[#am+1]={j+n+0.1,2,j,n}end
if n<6 and ex=='#'then am[#am+1]={j+n,3,j,n}elseif a.g[bV]then am[#am+1]={j+n,4,j,n,a.g[bV]}end
end end
table.sort(am,function(k,h)if k[1]~=h[1]then return k[1]>h[1]end;return k[3]>h[3]end)
for U,v in ipairs(am)do
local A,s=v[3]-0.5,v[4]-0.5;local c,r=O.P(A,s,0)if v[2]==1 then g.man(c,r+5,50,{coat=1,hat='cap'})elseif v[2]==2 then g.man(c,r+5,54,{coat=2,legs=1,belt=true,face=(a6-a7)<0 and-1 or 1,back=a6+a7<0,arms={22,60,-14,46}})elseif v[2]==3 then
for h=0,2 do O.round(A-0.28+h*0.28,s-0.1+h%2*0.2,5,h%2==0 and 4 or 3,34,44+h%2*5)end
O.flat(A-0.44,s-0.4,A+0.44,s+0.4,34,0)for h=1,2 do O.line({A-0.44,s+0.4,h*11,A+0.44,s+0.4,h*11});for i=0,4 do local j,n=O.P(A-0.36+i*0.18,s+0.4,h*11);g.box(j-2,n-6-i%2*2,4,5+i%2*2)end end
O.walls(A-0.44,s-0.4,A+0.44,s+0.4,0,34,{dark=3})else fa(v[5],A,s)end
end
for d in pairs(e1)do e2(z(d/10)-1,d%10-1)end
local y=dv[a.m][6]:find('D');O.line({y-0.85,5.15,0,y-0.15,5.15,0,y-0.15,5.85,0,y-0.85,5.85,0,y-0.85,5.15,0});for h=1,4 do O.line({y-0.85+h*0.14,5.2,0,y-0.85+h*0.14,5.8,0})end
O.line({y-1,5,0,y-1,6,0,y,6,0,y,5,0})for h=0,2 do local j,n=O.P(1+h*1.8,0,26);local i,p=O.P(2.2+h*1.8,0,26);for q=0,4 do local l,o=j+(i-j)*(q+0.5)/5,n+(p-n)*(q+0.5)/5;g.box(l-3,o-9-q%2*3,6,9+q%2*3)end;g.path({j,n,i,p});g.path({j,n+2,i,p+2})end
for h=0,1 do local j,n=O.P(0,1+h*2.2,20);local i,p=O.P(0,2.3+h*2.2,20);g.path({j,n,i,p,i,p-30,j,n-30,j,n,(j+i)/2,(n+p)/2,(j+i)/2,(n+p)/2-30});g.path({j,n-15,i,p-15})end
g.board(6,5,62)end,{38,23,240,206})local J=b.oy;b.oy=0
for d=1,4 do local j,n=a.x+({1,-1,0,0})[d],a.y+({0,0,1,-1})[d]
if not cH(a,j,n)then local c,o=240+(j-n)*38,206+(j+n-1)*23;b.hit(c-37,o-22,74,44,function(k,h)if k then local l,v=(k-240)/38,(h-206)/23;local i,p=z((l+v)/2)+1,z((v-l)/2)+1;if W(i-a.x)+W(p-a.y)==1 and not cH(a,i,p)then j,n=i,p end end
I(function()Y.shelf.go(a,j,n)end)()
end,j..':'..n);if not(j==by and n==aO)then b.g:polyline({c-30,o,c,o-18,c+30,o,c,o+18,c-30,o})end end
end
b.oy=J
b.text(16,480,e(false,'Diamonds show where you may step.'),448,17)b.btn(8,506,228,62,e(false,'Wait'),I(function()a.n=a.n+1;dj(a);di(a)end))
b.btn(244,506,228,62,e(false,'Toss a coin · ')..a.coin,I(function()if a.coin>0 then a.coin,a.blind,a.n=a.coin-1,3,a.n+1;b.err=e(false,'The coin rolled under a counter. The owner went to listen to it.')else b.err=e(false,'No coins left.')end end))
b.btn(8,576,464,56,e(false,'Put it all back and leave'),I(function()a.quit=1;L(0,e(false,'You put everything back and bought matches.'))end))end
end,
[32]=function(cd,b,Z,ad,C,X)
return function(c,f,d,q)local J=b.oy
if d>=6 then local u,m=C(q*1.5),C(q*0.85);b.cut(c-u,f-m,u*2,m*2);b.box(c-u,f-m,u*2,m*2);b.box(c-u+4,f-m+4,u*2-8,m*2-8)
if q>16 then for i=-1,1,2 do for h=0,5 do b.line(c+i*(u-8)-3,f-m+10+h*4,c+i*(u-8)+3,f-m+8+h*4)end end end
b.bold(c-u,f-(q>16 and 13 or 9),cd[d][1],u*2,q>16 and 22 or 15,true);return end
for h=0,1 do local k={};for j=0,20 do k[#k+1]=C(c+Z(j*0.31416)*(q-h));k[#k+1]=C(f+X(j*0.31416)*(q-h)+J)end;b.g:polyline(k)end
if q>16 then
local k={};for j=0,35 do local i=j*ad/18*1;local l=j%2==0 and q-4 or q-1;k[#k+1]=C(c+Z(i)*l);k[#k+1]=C(f+X(i)*l+J)end;b.g:polyline(k)end
b.bold(c-q,f-(q>16 and 12 or 8),cd[d][1],q*2,q>16 and 21 or 15,true)end
end,
[33]=function(cd,as,e,g,B,b,I,dH,eA,z)
return function(a,f)local ed={1,5,10,25,50,100,200}local function da(t)return'$'..t//100 ..'.'..(t%100<10 and'0'or'')..t%100 end
local h=a.q[a.i];local al,t=0,#a.put
for U,d in ipairs(a.put)do al=al+ed[d]end
g.show('till',8,92,471,362,eA)local J=b.oy;b.oy=0
b.Face.who(22,112,1.1,{name='buyer'..h[3],fem=h[3]==1 or h[3]==5,age=({45,12,33,74,38})[h[3]],craftId=9},a.bad>0 and 2 or nil)b.text(146,100,B(as.BUYER[h[3]]),224,17)b.text(146,130,e(false,'Price ')..da(h[1]),220,21);b.text(146,158,e(false,'Given ')..da(h[2]),220,21)
b.text(16,254,e(false,'On the counter ')..da(al),330,19)for d,x in ipairs(a.put)do dH(30+(d-1)%14*32,304,x,x>=6 and 11 or 10+x)end
b.oy=J
f=352
for d=1,7 do local c,o=8+(d-1)%4*117,f+z((d-1)/4)*88;dH(c+56,o+40,d,d>=6 and 34 or 25+d*3);b.hit(c,o,112,82,I(function()if#a.put<14 then a.put[#a.put+1]=d end end),cd[d][1]..(d<6 and e(false,'c')or''))end
b.btn(359,f+92,113,74,e(false,'Undo'),I(function()a.put[#a.put]=nil end))b.btn(8,f+182,464,66,e(false,'Give the change'),I(function()as.change(a,al,t)end))if a.note then b.text(16,f+252,a.note,448,17,true)else b.text(16,f+252,e(false,'Buyer ')..a.i..e(false,' of 3'),448,17,true)end
end
end,
[34]=function(g,z,C)
return function(c,f,l,d,q)local E=l/2;local P,r=c+E,f+l-10
if d==1 then for h=0,4 do g.tree(C(P+({-18,14,-2,-26,26})[h+1]*l/84),C(r-({0,3,14,22,26})[h+1]*l/84),C((34+(q+h)%3*4)*l/84),(q+h)%3>0)end
elseif d==2 then g.tree(C(c+l*0.82),C(f+l*0.62),C(l*0.3));g.water(P,f+E+4,l*0.38,l*0.24)
elseif d==3 then g.house(P-l*0.06,r,l*0.42);if q%2==0 then g.tree(C(c+l*0.86),C(r),C(l*0.34))end;if l>70 then g.house(P+l*0.08,r-l*0.36,l*0.3)end
elseif d==4 then g.hill(P-8,r,l*0.34,l*0.3);g.hill(P+l*0.14,r-l*0.22,l*0.28,l*0.26)
elseif d==5 then for h=0,5 do g.wheat(c+l*(0.22+h%3*0.28),f+l*(0.46+z(h/3)*0.42))end
else for h=0,2 do local j,n=c+l*(0.25+h*0.24),f+l*(0.4+(h+q)%3*0.2);g.path({j-6,n,j-3,n-7,j,n,j+3,n-8,j+6,n})end end
end
end,
[35]=function(as,cf,e,g,b,I,D,z,eM)
return function(a,f)local l=z(460/a.w);local aq,_=240-z(l*a.w/2),118
local fb=a.gig==nil and cf.current and(cf.current.roleId==61 or cf.current.roleId==62 or cf.current.roleId==63)a.seed=a.seed or a.x*7+a.y*3+D(50)b.text(16,f-4,e(false,'Tries left: ')..a.left,410,20)g.show('seek'..a.w..':'..a.seed,4,_-2,475,_+a.w*l+2,function()
for n=a.w,1,-1 do for j=1,a.w do local q=(j*11+n*17+j*n*5+a.seed)%12
local d=fb and(q<7 and 3 or q<10 and 1 or 2)or({1,4,5,3,6,1,5,2,4,6,3,1})[q+1]eM(aq+(j-1)*l,_+(n-1)*l,l,d,q)end end
for d=0,a.w do for h=0,a.w*4-1 do g.path({aq+d*l,_+h*l/4+3,aq+d*l,_+h*l/4+11});g.path({aq+h*l/4+3,_+d*l,aq+h*l/4+11,_+d*l})end end
end)local J=b.oy;b.oy=0
for n=1,a.w do for j=1,a.w do
local c,o=aq+(j-1)*l,_+(n-1)*l;local d=j*10+n;local s=a.t[d]if s then local E=c+z(l/2);local m=o+z(l/2)-24;b.cut(E-22,m-4,44,52);b.box(E-20,m,40,34);b.box(E-18,m+2,36,30);b.ink(E-2,m+34,4,14);b.bold(E-20,m+5,tostring(s),40,23,true)
else b.hit(c,o,l,l,I(function()as.dig(a,j,n)end),j..':'..n)end
end end
b.oy=J
local M=_-18+a.w*l+12
b.wrap(a.n==0 and e(false,'Start near the middle: that rules out more.')or e(false,'The number on a board: that many steps to the find.'),M,444,22,2)
end
end,
[36]=function(ap,ah)
return function(i)local h,aK,d={{i.x,i.y,i.t,i.up or 0,0}},{},1
while h[d]do
local l=h[d];d=d+1
for y=1,6 do
local c,f,A=l[1]+({1,-1,0,0,0,0})[y],l[2]+({0,0,1,-1,0,0})[y],0
if y==6 then A=l[4]+1 end
if c>=1 and c<=ah and f>=1 and f<=ah and(y<6 or c==i.gx and f==1)and l[3]+1<=30 then
if A==2 then return l[5]+1 end
local ae=((l[3]+1)*100+c*10+f)*2+A
if not aK[ae]and not ap.seen(i,c,f,l[3]+1)then aK[ae]=true;h[#h+1]={c,f,l[3]+1,A,l[5]+1}end
end
end
end
end
end,
[37]=function(Q,ap,e,ah,b,W)
return function(c,f,cU)local i=b.Prison.e
if not i or i.over then return false end
if not cU and(W(c-i.x)+W(f-i.y)>1 or c<1 or c>ah or f<1 or f>ah)then return false end
if cU and not(i.x==i.gx and i.y==1)then b.err=e(false,'First reach the rope at the wall.');return false end
return Q.tx(function()local eO=ap.guard(i,i.t)
local by,aO=i.x,i.y
i.t=i.t+1;i.x,i.y=c,f;i.say=nil
if cU then i.up=(i.up or 0)+1 else i.up=nil end
if i.up==2 then i.over,i.win=true,true;i.say=e(false,'The barbed wire kept a sleeve to remember you by. On the far side it smelled of a river and of somebody\'s supper.');return true end
local l=ap.seen(i,c,f,i.t)local r=ap.guard(i,i.t)if aO==i.gr and f==aO and c==eO and r==by then l=3 end
if l then
if i.left>0 then i.left=i.left-1;i.up=nil;i.say=l==3 and e(false,'The guard stopped, listened and sneezed. Lucky. Not twice.')or e(false,'The beam passed over you. You became a post and were believed. Not twice.')
else i.over=true;i.say=l==3 and e(false,'"Going somewhere?" The guard sounded almost sorry.')or e(false,'The beam stopped, came back and stayed. The siren began to howl.')end
elseif i.t>=30 then i.over=true;i.say=e(false,'The sky turned grey, the bell rang for morning. You were counted in the middle of the yard.')end
return true
end)end
end,
[38]=function(ap,O,ah,g,W)
return function(i)local am={}local eN,eP,eK=ap.guard(i,i.t)for f=1,ah do for c=1,ah do
if c==i.x and f==i.y and not(i.over and i.win)then am[#am+1]={c+f+0.2,1,c,f}end
if c==eN and f==eP then am[#am+1]={c+f+0.1,2,c,f}end
if i.box[c*10+f]then am[#am+1]={c+f+(0.3),3,c,f}end
end end
table.sort(am,function(k,h)if k[1]~=h[1]then return k[1]>h[1]end;return k[3]>h[3]end)for U,v in ipairs(am)do
local A,s=v[3]-0.5,v[4]-0.5;local c,r=O.P(A,s,0)if v[2]==1 then g.man(c,r-(i.up==1 and 26 or-4)-(i.box[v[3]*10+v[4]]and 4 or 0),42,{coat=4,legs=4,hat='cap',back=true,arms=i.up and{8,100,-8,92}or nil})
elseif v[2]==2 then local y=eK;g.man(c,r+4,48,{coat=1,hat='helm',face=y,belt=true,arms={14,60,-14,46},hold=function(T,S)g.limb(T(16*y),S(48),1,T(20*y),S(104),0.7,1)end})else O.line({A-0.1,s+0.42,0,A-0.1,s+0.42,15});O.flat(A-0.42,s+0.02,A+0.2,s+0.42,15,0);O.walls(A-0.42,s+0.02,A+0.2,s+0.42,0,15,{dark=3});O.flat(A+0.06,s-0.3,A+0.42,s+0.02,22,0);O.walls(A+0.06,s-0.3,A+0.42,s+0.02,0,22,{dark=3})end
end
local ac={}for d=1,2 do local j,n=ap.light(i,d,i.t);ac[d]={j,n}end
local function bM(c,f)for d=1,2 do if W(ac[d][1]-c)+W(ac[d][2]-f)<=1 then return true end end end
for f=1,ah do for c=1,ah do if bM(c,f)then for h=0,1 do local y=0.03+h*0.04
if not bM(c+1,f)then O.line({c-y,f-1,0,c-y,f,0})end;if not bM(c-1,f)then O.line({c-1+y,f-1,0,c-1+y,f,0})end
if not bM(c,f+1)then O.line({c-1,f-y,0,c,f-y,0})end;if not bM(c,f-1)then O.line({c-1,f-1+y,0,c,f-1+y,0})end
end end end end
for f=1,ah do for c=1,ah do
local dR=false;for d=1,2 do if W(ac[d][1]-c)+W(ac[d][2]-f)<=1 then dR=true end end
if not dR then for h=0,3 do local v=h/4+0.1;O.line({c-1+v,f-1,0,c-1+v,f,0})end end
end end
local b2,b3=O.P(i.gx-0.5,0,0);for h=-1,1 do g.path({b2+h,b3,b2+h+2,b3-30,b2+h,b3-64})end;for h=1,5 do g.path({b2-3,b3-h*10,b2+5,b3-h*10-2})end
local bm,bn=O.P(0,0,0)g.ball(bm,bn-84,5,2);g.box(bm-16,bn-92,32,20);g.shape({bm-24,bn-92,bm,bn-112,bm+24,bn-92},4);g.lines(bm-12,bn-72,24,80,4);g.box(bm-12,bn-72,24,78)
for d=0,27 do for l=1,2 do local v=d/4;local c,f=O.P(l==1 and v or 0,l==1 and 0 or v,56);g.path({c-3,f-6,c+3,f-1});g.path({c+3,f-6,c-3,f-1})end end
for l=1,2 do for o=1,5 do O.line(l==1 and{0,0,o*9,ah,0,o*9}or{0,0,o*9,0,ah,o*9});for d=0,13 do local v=(d+o%2*0.5)/2;O.line(l==1 and{v,0,o*9-9,v,0,o*9}or{0,v,o*9-9,0,v,o*9})end end end
g.board(ah,ah,56)end
end,
[39]=function(ap,aE,aS,e,ah,dw,dx,g,bH,b,cK)
return function()local i=b.Prison.e
if not i then b.screen='prison';return end
if not i.over and bH.gate('escape')then return end
b.header(e(false,'The prison yard'),i.over and(i.win and e(false,'freedom')or e(false,'alarm'))or e(false,'moves until dawn: ').. 30-i.t)
g.show('yard'..i.t..':'..i.x..i.y..i.o[1]..i.o[2]..i.gx..(i.up or 0)..(i.over and 1 or 0),8,88,471,486,function()cK(i)end,{aE,aS,dw,dx})if b.dry then return end
if not i.over then
local J=b.oy;b.oy=0
local function M(c,f)return dw+(c-f)*aE,dx+(c+f-1)*aS end
for n=1,ah do for j=1,ah do if ap.seen(i,j,n,i.t+1)then local c,f=M(j,n);for h=0,1 do b.line(c-9,f-5+h,c+9,f+5+h);b.line(c+9,f-5+h,c-9,f+5+h)end end end end
for d=1,4 do local A,s=i.x+({1,-1,0,0})[d],i.y+({0,0,1,-1})[d]if A>=1 and A<=ah and s>=1 and s<=ah then local c,f=M(A,s);for h=0,1 do b.g:polyline({c-24+h,f,c,f-14+h,c+24-h,f,c,f+14-h,c-24+h,f})end;b.hit(c-31,f-18,62,36,function()ap.go(A,s)end,A..':'..s)end end
b.oy=J
end
if i.over then b.wrap(i.say,470,444,28,4);b.btn(8,620,464,70,i.win and e(false,'Run for the river')or e(false,'Hands up'),function()b.Prison.escaped(i.win)end);return end
b.wrap(i.say or i.x==i.gx and i.y==1 and e(false,'The rope is in your hands. Two moves up the wall, if the beam does not come first.')or e(false,'Diamonds: where you may step. Crosses: there you will be seen on the next move.'),478,410,22,3)
bH.mark('escape',440,478)b.btn(8,560,464,64,e(false,'Wait a move'),function()ap.go(i.x,i.y)end)b.btn(8,632,464,64,(i.up==1 and e(false,'One more pull!')or e(false,'Climb the wall')),function()ap.go(i.x,i.y,true)end)
end
end,
[40]=function(g)
return function(at)g.show('hall'..at,8,172,471,432,function()if at~=2 then
for i=-1,1,2 do local c=240+i*222;g.solid(c-9,206,18,12);for d=0,2 do g.box(c-12,224+d*40,24,16)end;g.lines(c-6,218,12,190,3);g.box(c-6,216,12,194)end
for d=0,2 do local f=230+d*40;g.shape({24,f,240,f+3,456,f,456,f+4,240,f+7,24,f+4},d==1 and 2 or 1)end
end
g.solid(8,410,464,4);for d=0,15 do g.path({8+d*31,432,60+d*24,414})end
local eg={'cap','bowler',false,'scarf','cap',false,'top'}for aI=0,1 do for d=0,8-aI%2 do
local c,o=24+d*54+aI%2*27,412-aI*44;local t=d*5+aI*3
g.man(c,o,128,{coat=t%3==0 and 4 or t%3==1 and 2 or 3,legs=2,hat=eg[t%7+1]or nil,fem=t%7==3,face=c<240 and 1 or-1,arms=t%4==0 and{18,104,-14,60}or{12,62,-10,60}})end end
for i=-1,1 do local c=240+i*150;g.ball(c,194,6,2);g.shape({c-24,192,c-8,180,c+8,180,c+24,192},1);for d=-2,2 do g.path({c+d*10,200,c+d*17,216})end end
g.mark({8,172,471,172,471,180,8,180})end)end
end,
[41]=function(bD,D)
return function(a)local d=a.kind[a.i]a.tip=nil
if d==1 then
local y;repeat y=D(#bD)until y~=a.last;a.last=y
local u=2+D(#bD[y]-2);a.doc,a.wr,a.bad=y,u,bD[y][u][1]
elseif d==2 then
a.num,a.put={},{}local aP={}for h=1,6 do local t=1+D(a.lv==1 and 3 or 4);a.num[h]=t;for U=1,t do aP[#aP+1]=h end end
while#aP>24 do local h=aP[#aP];if a.num[h]>1 then a.num[h]=a.num[h]-1 end;aP[#aP]=nil end
if a.lv==1 then a.put=aP else while#aP>0 do a.put[#a.put+1]=table.remove(aP,D(#aP))end end
a.bad=D(6);a.off=a.num[a.bad]<=1 and 1 or D(2)==1 and 1 or-1
else a.pic,a.dif,a.bad=D(2),D(5),D(6)end
end
end,
[42]=function(e,b,I,L,e3)
return function(a,d)return I(function()if d==a.bad then
a.i=a.i+1
if a.i>3 then a.i=3;L(a.miss==0 and 3 or 2,e(false,'All the mistakes are found. One was so old that they wanted to keep it.'))else b.err=e(false,'Found. On to the next desk.');e3(a)end
else a.miss=a.miss+1;b.err=e(false,'Nothing is wrong here.');if a.miss>=2 then L(a.i>1 and 1 or 0,e(false,'You corrected what was right. Now there are two mistakes.'))end end
end)end
end,
[43]=function(g)
return function(d,c,r)
if d==1 then g.path({c-13,r-9,c+13,r-9});g.path({c-13,r-25,c+13,r-25});g.shape({c-10,r,c-14,r-10,c-14,r-24,c-10,r-34,c+10,r-34,c+14,r-24,c+14,r-10,c+10,r},3)elseif d==2 then g.path({c-15,r-15,c+15,r-15});g.path({c-15,r-2,c+15,r-28});g.box(c-16,r-30,32,30)
elseif d==3 then g.shape({c-5,r-27,c-9,r-35,c,r-31,c+9,r-35,c+5,r-27},2);g.path({c-6,r-26,c+6,r-26});g.shape({c-15,r,c-16,r-14,c-5,r-27,c+5,r-27,c+16,r-14,c+15,r},4,1)elseif d==4 then g.solid(c-3,r-39,6,5);g.box(c-6,r-17,12,10);g.shape({c-10,r,c-11,r-20,c-4,r-27,c-4,r-35,c+4,r-35,c+4,r-27,c+11,r-20,c+10,r},3)
elseif d==5 then g.path({c,r-18,c,r-26,c,r-18,c+6,r-16});g.ball(c,r-18,12,2);g.ball(c-8,r-33,4);g.ball(c+8,r-33,4);g.ball(c,r-18,15,3);g.shape({c-12,r,c-8,r-7,c+8,r-7,c+12,r},1)else g.solid(c-10,r-12,20,4);g.shape({c-10,r-4,c-9,r-25,c+9,r-25,c+10,r-4},3);g.ball(c,r-4,18,2,4)end
end
end,
[44]=function(g)
return function(c,f,u,m,cx,aG)local r=f+m-22;local E=c+u/2
if cx==1 then
local T=E-4
if aG~=1 then g.path({T-50,r-26,T-50,r-52,T-34,r-46,T-50,r-41})else g.path({T-50,r-26,T-50,r-52})end
for d=0,aG==2 and 2 or 3 do g.ball(T-30+d*18,r-10,4,2)end
g.shape({T-60,r-22,T+58,r-22,T+46,r,T-46,r},4)
g.solid(T-4,r-56,14,5);if aG==3 then g.solid(T+18,r-52,12,5);g.box(T+18,r-52,12,18)end
g.box(T-4,r-56,14,22)g.lines(T-30,r-34,62,12,4);g.box(T-32,r-34,66,12)local l=aG==4 and-1 or 1
for d=0,2 do g.ball(T+4+l*(8+d*16),r-64-d*4,6+d*2,2,5+d)end
for d=0,aG==5 and 1 or 2 do local k={};for h=0,14 do k[#k+1]=c+14+h*(u-28)/14;k[#k+1]=r+4+d*5+(h%2)*3 end;g.path(k)end
else
local T=E+10
if aG~=1 then g.box(T+12,r-60,8,16)end
g.shape({T-34,r-38,T,r-62,T+34,r-38},4)for d=0,aG==2 and 1 or 2 do g.solid(T-22+d*17,r-30,9,12)end
g.box(T-28,r-38,56,34)g.path({E-60,r-4,E-60,r-18});if aG==3 then g.shape({E-74,r-16,E-60,r-48,E-46,r-16},3)else g.ball(E-60,r-30,15,3)end
g.shape(g.soft({c+8,f+m-12,c+30,r-6,E,r-10,c+u-30,r-4,c+u-8,f+m-12}),2)local j,n=c+u-36,f+30
g.ball(j,n,8,2);for d=0,aG==4 and 6 or 7 do local i=d*math.pi/4;g.path({j+math.cos(i)*12,n+math.sin(i)*12,j+math.cos(i)*19,n+math.sin(i)*19})end
for d=0,aG==5 and 0 or 1 do local A,s=c+30+d*26,f+26+d*10;g.path({A-8,s-4,A-4,s-7,A,s,A+4,s-7,A+8,s-4})end
end
g.path({c+7,f+7,c+u-7,f+7,c+u-7,f+m-7,c+7,f+m-7,c+7,f+7})local k={};local function cm(aD,be,aR,bC,t)for d=0,t-1 do for h=0,1 do local v=(d+h/2)/t;local J=h==0 and 0 or 3;k[#k+1]=aD+(aR-aD)*v+(be==bC and 0 or(aD>E and-J or J));k[#k+1]=be+(bC-be)*v+(aD==aR and 0 or(be>f+m/2 and-J or J))end end end
cm(c,f,c+u,f,18);cm(c+u,f,c+u,f+m,11);g.path(k);local i={k[#k-1],k[#k]};k={}cm(c+u,f+m,c,f+m,18);cm(c,f+m,c,f,11);k[#k+1]=c;k[#k+1]=f;g.path(k)end
end,
[45]=function(bD,ef,e,g,B,b,cR,z,aU,e7)
return function(a,f)local d=a.kind[a.i]b.text(16,f-4,e(false,'Desk ')..a.i..e(false,' of 3 · misses ')..a.miss..e(false,' of 2'),410,19)
local J=b.oy
if d==1 then
local y=bD[a.doc];b.oy=0
g.show('desk',8,122,471,640,function()g.shape({36,118,36,142,44,146,50,140,50,124},2)g.shape({440,126,440,158,468,158},4);g.shape({12,126,440,126,468,158,468,636,12,636},2)end)b.bold(60,134,B(y[1]),370,23);b.line(28,172,452,172)
for h=1,6 do local ar=176+(h-1)*75
b.text(26,ar+12,h..'.',30,20);b.wrapAt(B(h==a.bad and y[a.wr][2]or y[2][h]),60,ar+12,392,26,2)if h<6 then b.line(28,ar+74,452,ar+74)end
b.hit(12,ar,456,74,cR(a,h),'line')end
elseif d==2 then
b.text(16,f+18,e(false,'Check the shelves against the note.'),410,18)
b.oy=0
local ae='store';for U,s in ipairs(a.put)do ae=ae..s end
g.show(ae,8,134,471,400,function()for q=0,2 do local r=208+q*84
for h=1,8 do local s=a.put[q*8+h];if s then aU(s,54+(h-1)*53,r)end end
g.lines(20,r,440,7,3);g.box(20,r,440,7)end
for i=0,1 do g.box(12+i*446,140,10,256)end
g.slope(22,142,436,250,34)end)for h=1,6 do local c,o=8+(h-1)%2*236,412+z((h-1)/2)*76
b.box(c,o,228,70);b.text(c+12,o+24,B(ef[h]),130,21);b.bold(c+150,o+18,tostring(a.num[h]+(h==a.bad and a.off or 0)),66,30,true)b.hit(c,o,228,70,cR(a,h),'line')
end
else
b.text(16,f+18,e(false,'Five are real and one is forged. Which?'),410,18)b.oy=0
g.show('stamps'..a.pic..a.dif..a.bad,4,136,475,620,function()for h=1,6 do e7(12+(h-1)%2*232,142+z((h-1)/2)*160,222,146,a.pic,h==a.bad and a.dif or nil)end end)
for h=1,6 do b.hit(12+(h-1)%2*232,142+z((h-1)/2)*160,222,146,cR(a,h),'line')end
end
b.oy=J
end
end,
[46]=function(as,e,g,B,b,ep,dB,W,I,ag,L,z,V,d7)
return function(a,f)if not a.l then a.l,a.r={},{};for d=1,#a.w do a.l[d],a.r[d]=a.at and a.at[d]==-1 or false,a.at and a.at[d]==1 or false end;a.at=nil end
local cv,al=a.need[a.i],0
for d,u in ipairs(a.w)do al=al+(a.r[d]and u or 0)-(a.l[d]and u or 0)end
b.bold(16,f-6,e(false,'Powder ')..a.i..e(false,' of 3: ')..B(as.DRUG[a.drug[a.i]])..', '..cv..e(false,' g'),410,22)local y=al-cv;local bc=y==0 and 0 or ag(y*2,-24,24);if y~=0 and W(bc)<6 then bc=y>0 and 6 or-6 end
local J=b.oy;b.oy=0
local ae,cB='scale'..bc..':'..cv,{}local function cw(l)return l<0 and 112 or 368,298+l*bc end
for l=-1,1,2 do
local c,r=cw(l);local b6=l<0 and a.l or a.r;local M=c-(l<0 and 26 or 74)for d=1,#a.w do if b6[d]then ae=ae..(l<0 and'l'or'r')..d;cB[#cB+1]={M+dB[d]/2,r,d};M=M+dB[d]+3 end end
end
g.show(ae,8,122,471,432,function()for U,v in ipairs(cB)do d7(v[1],v[2],v[3],1)end
do local c,r=cw(-1);local m=14+V(cv,40)*0.5;for h=0,6 do g.path({c-72+h*6,r-3-h%3*3,c-71+h*6,r-3-h%3*3})end;g.shape(g.soft({c-80,r,c-62,r-m*0.7,c-54,r-m,c-46,r-m*0.8,c-30,r}),2)end
for l=-1,1,2 do local c,r=cw(l)g.shape({c-88,r,c+88,r,c+88,r+4,c-88,r+4},2)g.shape(g.soft({c-84,r+4,c+84,r+4,c+50,r+24,c-50,r+24}),3)g.ball(c,r+25,5)end
g.path({240,168,240-bc*1.1,246});g.ball(240,168,9,2);g.ball(240,168,14,3)for h=-4,4 do local i=h*0.1;g.path({240+math.sin(i)*82,168+math.cos(i)*82,240+math.sin(i)*(h==0 and 98 or 91),168+math.cos(i)*(h==0 and 98 or 91)})end
for l=-1,1,2 do local c,r=cw(l);local aZ=168+l*bc
g.ball(c,aZ,6,2)g.shape({240,160,240+l*60,160+l*bc*0.45,c,aZ-4,c,aZ+4,240+l*60,174+l*bc*0.45,240,178},3)for h=-1,1 do local dJ=c+h*80;local t=10;for i=0,t-1,2 do g.path({c+(dJ-c)*i/t,aZ+6+(r-aZ-6)*i/t,c+(dJ-c)*(i+1.2)/t,aZ+6+(r-aZ-6)*(i+1.2)/t})end end
end
g.ball(240,148,7);g.shape({234,160,246,160,249,372,231,372},3);g.box(224,366,32,8);g.box(216,374,48,8)g.ball(240,402,4);g.box(196,390,88,24);g.lines(168,382,144,40,4);g.box(166,382,148,40)g.limb(66,352,4,88,388,6,2);g.shape({42,378,98,378,90,414,98,422,42,422,50,414},3)
for h=0,2 do local c=366+h*34;g.solid(c-5,360+h%2*8,10,6);g.box(c-9,392,18,14);g.shape({c-13,422,c-13,382+h%2*6,c-5,374+h%2*6,c-5,366+h%2*8,c+5,366+h%2*8,c+5,374+h%2*6,c+13,382+h%2*6,c+13,422},h==1 and 4 or 3)end
g.lines(8,422,463,8,3);g.path({8,422,471,422})
end)for U,v in ipairs(cB)do local d=v[3];b.bold(v[1]-20,v[2]-ep[d]*0.32-8,tostring(a.w[d]),40,d==1 and 12 or 14,true)end
b.text(8,436,y==0 and e(false,'The scales stand level.')or y<0 and e(false,'The left pan is heavier.')or e(false,'The right pan is heavier.'),464,19,true)
local t=#a.w;local aB=z(224/t)g.show('weights'..t,8,486,471,560,function()for l=0,1 do for d=1,t do d7(8+l*236+(d-0.5)*aB,552,d,1.15)end end end)for l=0,1 do local b6=l==0 and a.l or a.r;local aq=8+l*236
b.text(aq,462,l==0 and e(false,'Beside the powder')or e(false,'Opposite'),228,17,true)
for d,u in ipairs(a.w)do local c=aq+(d-1)*aB+2
if b6[d]then b.cut(c,486,aB-4,70);b.text(c,512,e(false,'on pan'),aB-4,13,true)end
b.box(c,484,aB-4,108);b.bold(c,562,u..e(false,' g'),aB-4,19,true)b.hit(c,484,aB-4,108,I(function()b6[d]=not b6[d]end),(l==0 and'left 'or'right ')..d)
end
end
b.btn(8,604,464,62,e(false,'Pour it into the mortar'),I(function()a.miss=a.miss+W(y);a.i=a.i+1;for d=1,t do a.l[d],a.r[d]=false,false end
if a.i>3 then
a.i=3
if a.miss==0 then L(3,e(false,'The powder came out white, even and exactly as bitter as prescribed.'))
elseif a.miss<=2 then L(2,e(false,'A touch off the recipe. The patient got well a touch later.'))elseif a.miss<=7 then L(1,e(false,'You had to call it "a tonic".'))
else L(0,e(false,'The powder flared up in the mortar. No eyebrows, but the patient had no time to drink it.'))end
end
end))b.oy=J
end
end,
[47]=function(as,aE,aS,O,e,g,b,W,I,L,z)
return function(a,f)
local a8=b.Jobs.current and b.Jobs.current.craftId==8 or a.gig~=nil
b.text(16,f-4,e(false,'Covered ')..#a.p..e(false,' of ')..a.all..e(false,' · steps back ')..a.back,410,18)local ci,ak=240+(a.h-a.w)*z(aE/2),176
local cC={};for d,x in ipairs(a.p)do cC[x]=d end
local bT=a.p[#a.p]local ae=(a8 and'f'or's')..a.w..a.h..a.best[1]..a.best[#a.best]..':'..table.concat(a.p,'.')local function bd(x)return(x-1)%a.w,z((x-1)/a.w)end
g.show(ae,4,116,475,520,function()local aA={};for x=1,a.w*a.h do aA[x]=x end
table.sort(aA,function(j,n)local A,s=bd(j);local l,v=bd(n);if A+s~=l+v then return A+s>l+v end;return j>n end)
for U,x in ipairs(aA)do
local A,s=bd(x);local c,r=O.P(A+0.5,s+0.5,0);local q=(A*7+s*13+a.best[1])%11
if x==bT then g.man(c,r+8,56,{coat=1,hat=a8 and'bowler'or'cap',legs=2})elseif a.free[x]==1 and not cC[x]then
if a8 then for j=2,0,-1 do for n=2,0,-1 do local l,v=O.P(A+0.2+j*0.3,s+0.2+n*0.3,0);g.wheat(l,v+4)end end
else g.path({c-4,r-23,c+4,r-23});g.shape({c-8,r-14,c-8,r-27,c-4,r-31,c+4,r-31,c+8,r-27,c+8,r-14},3);g.solid(c-1,r-14,3,14)end
elseif a.free[x]==0 then
if not a8 and q%4~=3 then
local o=24+q%3*9
if q%2==0 then O.gable(A+0.14,s+0.14,A+0.86,s+0.86,o,18,q%4==0 and'v'or'u')else O.hip(A+0.14,s+0.14,A+0.86,s+0.86,o,16)end
O.walls(A+0.14,s+0.14,A+0.86,s+0.86,0,o,{nl=3,nr=0,fl=o>30 and 2 or 1,w=3,dark=3})elseif q%3==0 then
for h=0,2 do local l,v=O.P(A+0.2+h*0.1,s+0.86-h*0.04,0);g.path({l-2,v,l-3,v-10,l,v,l+2,v-12})end
g.water(c,r,aE*0.62,aS*0.6)else for U,h in ipairs({{0.66,0.66,40},{0.75,0.28,34},{0.28,0.72,36},{0.3,0.3,42}})do O.tree(A+h[1],s+h[2],h[3]+q%3*3,(q+h[3])%4~=0)end end
end
end
for d,x in ipairs(a.p)do
local A,s=bd(x);A,s=A+0.5,s+0.5
local j,n=a.p[d-1],a.p[d+1];local bi,bu,bj,bv
if j then local l,v=bd(j);bi,bu=A-0.5-l,s-0.5-v end
if n then local l,v=bd(n);bj,bv=l-A+0.5,v-s+0.5 end
if not bi then bi,bu=bj or 1,bv or 0 end;if not bj then bj,bv=bi,bu end
for h=-2,2 do if a8 or W(h)==2 then
local v=h*(a8 and 0.18 or 0.12);local dW,dS,ct,dT=-bu*v,bi*v,-bv*v,bj*v
local cG=bi~=bj or bu~=bv
O.line({A+dW-bi*(j and 0.5 or 0.1),s+dS-bu*(j and 0.5 or 0.1),0,A+dW+(cG and ct or 0),s+dS+(cG and dT or 0),0,A+ct+bj*(n and 0.5 or 0.1),s+dT+bv*(n and 0.5 or 0.1),0})
end end
if not a8 then O.line({A-0.08,s,0,A+0.08,s,0})end
end
for d=0,a.w do for h=0,a.h*3-1 do O.line({d,h/3+0.08,0,d,h/3+0.25,0})end end
for d=0,a.h do for h=0,a.w*3-1 do O.line({h/3+0.08,d,0,h/3+0.25,d,0})end end
O.line({0,a.h,0,0,0,0,a.w,0,0})O.walls(0,0,a.w,a.h,-14,0,{dark=3})
end,{aE,aS,ci,ak})local J=b.oy;b.oy=0
local function dM(x)return I(function()as.pass(a,x,cC,a8)end)end
b.hit(ci-a.h*aE,ak,(a.w+a.h)*aE,(a.w+a.h)*aS,function(c,o)if not c then return end
local k,h=(c-ci)/aE,(o-ak)/aS;local j,n=z((k+h)/2),z((h-k)/2)if j>=0 and j<a.w and n>=0 and n<a.h and a.free[1+j+n*a.w]==1 then dM(1+j+n*a.w)()end
end,'board')for x=1,a.w*a.h do if a.free[x]==1 then
local A,s=bd(x);local c,o=ci+(A-s)*aE,ak+(A+s+1)*aS
b.hit(c-z(aE/2),o-aS/2,aE,aS,dM(x),'cell')local j,n=bd(bT);if not cC[x]and W(j-A)+W(n-s)==1 then for h=0,1 do b.g:polyline({c-34+h,o,c,o-24+h,c+34-h,o,c,o+24-h,c-34+h,o})end end
end end
b.oy=J
b.btn(8,560,464,60,e(false,'Leave it at that'),I(function()L(a.all-#a.p<=2 and 1 or 0,e(false,'Squares left: ')..a.all-#a.p..'. '..e(false,'Tomorrow they will say it was meant so.'))end))
end
end,
[48]=function(e,g,b,I,eC,L,z,H,V,d8)
return function(a,f)local c0=z(H(0,b.Odds.s(1)-5)/2)+(b.Odds.has('pack')and 2 or 0);local dG=a.cap+c0
local al,an,bl=0,0,{}for d=1,#a.w do if a.on[d]==1 then al=al+a.w[d]elseif a.on[d]==0 then an=an+1 end end
b.bold(16,f-6,a.trip>a.trips and e(false,'One trip more')or e(false,'Trip ')..a.trip..e(false,' of ')..a.trips,190,22)b.bold(200,f-6,al..e(false,' of ')..dG..e(false,' kg'),220,22)b.text(16,f+20,(an>0 and e(false,'Crates in the yard: ')..an or e(false,'The yard is empty, send it off.'))..(c0>0 and e(false,' · you are strong, limit up by ')..c0 or''),410,17)
local J=b.oy;b.oy=0
local function d_(u)return 34+z(u*0.72)end
local c,aI,bL=74,0,{}local ae='load'for d=1,#a.w do ae=ae..a.on[d]..a.w[d];if a.on[d]==1 then local l=d_(a.w[d])if aI==0 and c+l>410 then aI,c=1,74 end
local r=290
if aI==1 then for U,n in ipairs(bL)do if n[1]<c+l and n[1]+n[2]>c then r=V(r,290-n[2])end end else bL[#bL+1]={c,l}end
bl[#bl+1]={c+l/2,r,l,d};c=c+l+3
elseif a.on[d]==0 then bl[#bl+1]={8+((d-1)%6+0.5)*77,476+z((d-1)/6)*88,d_(a.w[d]),d}end end
g.show(ae,4,128,475,572,function()table.sort(bl,function(j,n)if j[2]~=n[2]then return j[2]<n[2]end;return j[4]<n[4]end)
for U,v in ipairs(bl)do eC(v[1],v[2],v[3])end
d8(196,341,34);d8(276,341,34)g.shape({152,326,162,306,310,306,320,326,312,326,304,313,168,313,160,326},1)for h=0,1 do g.box(62+h*354,240,8,50)end
g.solid(68,298,12,8);g.box(84,297,22,11)
g.solid(58,290,372,4);for d=1,5 do g.path({60+d*61,294,60+d*61,316})end;g.box(60,294,368,22)g.ball(466,312,6,1);g.shape({428,300,464,308,464,316,428,314},1)g.ball(446,367,8,1);g.solid(443,314,6,48);g.solid(74,316,6,59);g.solid(66,372,22,4)
g.lamp(34,374,150)g.path({180,376,180,190,300,190,300,376});for d=0,5 do g.lines(184,194+d*30,112,27,9)end;g.mark({180,376,180,190,300,190,300,376})for d=0,18 do g.path({6+d*26,166,6+d*26,376})end
g.lines(4,134,471,30,5);g.box(4,164,471,6)
g.path({4,376,475,376})for q=0,6 do for d=0,11 do local j,n=14+d*40+q%2*20,392+q*27;g.path({j-9,n+2,j-4,n,j+5,n,j+9,n+2})end end
end)for U,v in ipairs(bl)do local d,l=v[4],v[3]b.bold(v[1]-l/2,v[2]-l*0.5-(l>50 and 10 or 8),tostring(a.w[d]),l,l>50 and 18 or 14,true)
local u=a.on[d]==1 and l or 76;local m=a.on[d]==1 and l or 86
b.hit(v[1]-u/2,v[2]-m,u,m,I(function()if a.on[d]==1 then a.on[d]=0 elseif al+a.w[d]>dG then b.err=e(false,'The axle creaked a warning: that makes ')..al+a.w[d]..e(false,' kg.')else a.on[d]=1 end
end),(a.on[d]==1 and'off 'or'crate ')..d)end
b.oy=J
b.btn(8,562,464,62,e(false,'Send the trailer off'),I(function()if al==0 then b.err=e(false,'The driver refused to carry air.');return end
for d=1,#a.w do if a.on[d]==1 then a.on[d]=2 end end
a.trip=a.trip+1
if an==0 then L(a.trip-1<=a.trips and 3 or al<=a.cap/2 and 2 or 1,a.trip-1<=a.trips and e(false,'The yard is empty, one could dance in it. The owner counted twice and silently shook your hand.')or e(false,'All gone, but the driver will remember the extra trip.'))
elseif a.trip>a.trips+1 then L(an<=2 and 1 or 0,e(false,'Crates left: ')..an..e(false,'. The watchman is sitting on them, having supper.'))elseif a.trip>a.trips then b.err=e(false,'No trips left. You talked the driver into one more.')end
end))end
end,
[49]=function(dn,as,e,cg,ek,g,em,en,B,b,I,D,L,z,aU,H)
return function(a,f)
local dO=as.ILL[a.ill];a.who=a.who or D(900)local aK={};for U,l in ipairs(a.seen)do aK[l]=true end
local df=a.max-#a.seen
b.text(16,f-4,df>0 and e(false,'Questions left: ')..df or e(false,'No more questions, time to decide.'),410,19)
local J=b.oy;b.oy=0
g.show('office',8,116,471,322,function()g.mark(g.oval(113,226,76,94,24));g.mark({18,326,36,300,80,288,146,288,190,300,206,326})g.shape({206,168,190,184,206,186},2);g.shape(g.soft({204,124,464,124,464,232,204,232},2),2)
for d=0,2 do aU(4,336+d*27,300)end
g.path({226,296,262,288});for d=0,2 do g.path({232,292+d*3,270,284+d*3})end;g.shape({214,300,226,278,288,278,282,300},2)g.solid(298,290,14,10);g.path({306,290,318,264})g.lines(200,302,271,5,2);g.box(198,300,276,8);g.slope(206,308,264,14,8)
for q=0,4 do for d=0,q do local j=11-q*1.6;g.solid(440-(q*(j+4))/2+d*(j+4)-j/2,242+q*10,j,H(3,j*0.7))end end;g.box(410,236,58,62)g.path({8,320,200,320});g.path({18,320,18,124,190,124,190,320});g.path({104,124,104,320})for q=0,2 do local r=178+q*62;for d=0,4 do aU(d%3==1 and 5 or 4,36+d*33,r)end;g.box(18,r,172,4)end
end)b.rest()b.Face.who(22,136,1.82,{name='patient '..a.who,fem=a.who%2==0,age=22+a.who%52,craftId=11+a.who%9},2)b.cut(0,322,480,26);b.ink(8,322,464,2)local a9=a.seen[#a.seen]local dQ=a.name and e(false,'Well, doctor? Tell me straight, I am sitting down.')or a9 and B(em[a9][dO[a9+1]])or B(ek[en[a.ill]][a.who%2+1])
if a9 and not a.name then b.text(220,132,B(dn[a9]),232,15);b.wrapAt(dQ,220,154,238,24,3)else b.wrapAt(dQ,220,140,238,25,4)end
local l='';for U,d in ipairs(a.seen)do l=l..(l~=''and', 'or'')..B(cg[d][dO[d+1]])end
b.oy=J
b.wrap(e(false,'Notes: ')..(l==''and e(false,'nothing yet')or l)..'.',312,444,22,2)
local _=362
if not a.name then
for d,i in ipairs(dn)do local c,ar=8+(d-1)%2*236,_+z((d-1)/2)*60
if aK[d]then b.box(c+6,ar+4,216,46);b.text(c+6,ar+18,e(false,'asked'),216,16,true)else b.btn(c,ar,228,54,B(i),I(function()if df>0 then a.seen[#a.seen+1]=d else b.err=e(false,'Time to decide.')end end))end
end
b.btn(8,548,300,66,e(false,'Give a diagnosis'),I(function()a.name=1 end))else
for d,x in ipairs(a.o)do local c,ar=8+(d-1)%2*236,_+z((d-1)/2)*60
b.btn(c,ar,d==5 and 464 or 228,54,B(as.ILL[x][1]),I(function()if x==a.ill then L(#a.seen<=2 and 3 or#a.seen==3 and 2 or 1,e(false,'Right. A week later the patient came back well with a jar of jam.'))
else L(0,e(false,'You treated the wrong thing. It was: ')..b.lower(B(as.ILL[a.ill][1]))..e(false,'. The patient came back in three days, grey and polite.'))end
end))end
b.btn(8,548,300,66,e(false,'Ask some more'),I(function()a.name=nil end))
end
b.btn(314,548,158,66,e(false,'Handbook'),I(function()a.book=1 end))end
end,
[50]=function(e,aj,b,ag,D,z,H,V)
return function(a,c)local k=b.person
local s=a.v and aj.getVehicle(a.v)if c.t then
a.road=(a.road or 0)+c.t
local E=(b.hour or 8)*60+(b.minute or 0)+c.t;E=ag(E,0,23*60+59);b.hour,b.minute=z(E/60),z(E%60)end
k.energy=ag(k.energy+(c.e or 0),0,100);k.health=ag(k.health+(c.h or 0),3,100);k.satiety=ag(k.satiety+(c.s or 0),0,100)
k.stress=ag((k.stress or 0)+(c.st or 0),0,100);k.mood=ag((k.mood or 60)+(c.m or 0),0,100)k.cash=H(0,k.cash+(c.c or 0));k.rations=H(0,(k.rations or 0)+(c.r or 0))local l=''if c.rob then local t=V(k.cash,z(k.cash*c.rob/100)+1);k.cash=k.cash-t;if t>0 then l=' '..e(false,'Lost ')..b.dollars(t)..'.'end end
if s and c.k then s.cond=H(0,s.cond+c.k)end
if c.hurt and b.Body then l=l..' '..(b.Body.hurt(k,({'ribs','leg','arm','cut'})[D(4)],e(false,'An accident on the road.'))or'')end
return l
end
end,
[51]=function(Q,e,aJ,aj,b,F,S,D,H,C)
return function(E,bQ)local k=b.person
if not k or S.cur or bQ==b.hero then return false end
local s=E=='ride'and aj.getVehicle(aj.activeVid)or nil
if E=='ride'and(not s or s.hex~=b.hero or s.cond<=0)then return false,e(false,'No working vehicle here')end
if s and b.Maim and b.Maim.noWheel(k)then return false,b.Maim.noWheel(k)end
if not F.routeSteps(bQ)then return false,e(false,'No route')end
return Q.tx(function()local ab,bP={},bQ
while bP and bP~=b.hero do table.insert(ab,1,bP);bP=F.routeParent(bP)end
table.insert(ab,1,b.hero)local a={m=E,v=s and s.id or nil,path=ab,i=1,to=bQ,q=0,sp=1,road=0,sky=aJ.make(ab)}S.cur=a
local j,n=F.S(b.hero),F.S(bQ)if s and s.kind~='boat'and j and n and j~=n and not F.Cities()[n].ghost and#ab>=4 then
local al=0;for d=1,#ab-1 do a.i=d;al=al+(b.hero and S.plan(a,1))end;a.i=1
a.ask={pay=H(2,C((b.Civic.meanWeeklyWage(F.Cities()[j])or 20)*0.012*#ab)+D(2)),t=C(al*1.04+10),k=D(5)}end
b.screen='way';return true
end)end
end,
[52]=function(aF,aJ,aj,b,F,z,H,C,aX,cJ)
return function(a,d)local k,ay=b.person,a.path[a.i+1]if a.m=='foot'then
local dI=b.cost(b.hero,ay,b.boat)or 8
local u=cJ(a)local i,aM=aF.stepEnergy(k,dI),H(10,dI*12)*aJ.SLOW[u]
if u==4 then i=H(1,C(i*1.25))end
if d==2 then return C(aM*0.7),H(1,C(i*1.5)),3+(F.T(ay)==3 and 4 or 0)+aJ.ADD[u]end
return C(aM),i,u==5 and 3 or 0
end
local s=aX(a);local aU=aj.roadClass(ay)local eS=aj.hexHours(s,aU>=2)
local i=H(1,z(aF.stepEnergy(k,4)*(s.kind=='car'and 0.35 or 0.6)))local aQ=s.kind=='car'and(aU==0 and aj.spec(s)[9]or 2)or s.kind=='cart'and 2 or 1
local u=cJ(a);aQ=aQ+aJ.ADD[u]*0.5
return C(eS*60*({1,0.75,1.3})[d]*aJ.SLOW[u]),d==2 and i+1 or i,C(aQ*({1,0.8+aJ.FAST[u],0.4})[d]+(s.cond<4 and 4 or 0)),s.kind=='car'and(d==2 and 2 or 1)or 0
end
end,
[53]=function(e,cP,B,aj,b,F,S,z,C)
return function(a,bo)S.cur=nil
if a.job and b.hero==a.to then
local c6=C(a.road-a.job.t);local t=c6<=0 and a.job.pay or c6<=60 and z(a.job.pay/2)or 0
b.person.cash=b.person.cash+t
local l=t==0 and e(false,'The parcel was so late that nobody waited for it. No pay.')or c6>0 and e(false,'The parcel was late. They paid half: ')..b.dollars(t)..'.'or e(false,'The parcel came on time: ')..b.dollars(t)..'.'
bo=(bo and bo..' 'or'')..l;b.log(e(false,'A parcel'),B(cP[a.job.k])..'. '..l)end
b.sel,b.center=b.hero,b.hero
aj.syncHere();F.updateRoutes()local l=F.S(b.hero)if l then b.Know.onArrive(l);b.Store.swapActiveTown(l);b.screen='place'else b.screen='map'end
if b.Story then b.Story.check()end
if bo then b.err=bo end
if b.Story and b.Story.pending then b.screen='story'end
end
end,
[54]=function(Q,bF,e,aj,b,F,S,bI,D,L,z,H,aX)
return function(d)local a,k=S.cur,b.person
if not a or a.ev then return false end
if a.broken then b.err=e(false,'First mend the vehicle.');return false end
local s=aX(a);local ay=a.path[a.i+1]if a.m=='ride'then
if not s or s.cond<=0 then return S.stop()end
if s.kind=='car'and(s.fuel or 0)<=0 then b.err=e(false,'The tank is empty. Leave the car here and walk on, it will wait.');return false end
if s.kind=='boat'and not aj.shore(ay)then return Q.tx(function()L(a,e(false,'On foot from here: the boat stays by the water.'));return true end)end
end
local aM,i,aQ,eJ=S.plan(a,d)local bt=(b.hour or 8)*60+(b.minute or 0)
if bt+aM>S.limit(a)then b.err=e(false,'It is too late. You need a place for the night.');return false end
if k.energy-i<Q.cfg.energyStop then b.err=e(false,'No strength left. Rest or stay for the night.');return false end
return Q.tx(function()a.msg,a.sp,a.ask=nil,d,nil;a.road=(a.road or 0)+aM
bt=bt+aM;b.hour,b.minute=z(bt/60),z(bt%60)k.energy=H(0,k.energy-i)b.hero=ay;a.i=a.i+1
if s then s.hex=ay;if s.kind=='car'then s.fuel=H(0,s.fuel-eJ)end end
b.Items.onHexEnter(ay);if s then aj.activeVid=s.id end;aj.syncHere()if aQ>0 and D(100)<=aQ then
if s and s.kind=='car'and s.cond>2 and b.Fix and a.i<#a.path and D(100)<=60 then b.Fix.breakdown(a)elseif s then s.cond=H(0,s.cond-2);a.msg=s.kind=='car'and e(false,'Something crunched and went its own way.')or e(false,'The axle creaked and sagged.')
if s.cond==0 then a.msg=e(false,'It goes no further. You have arrived, but not there.')elseif d==2 and D(100)<=12 then a.msg=a.msg..bI(a,{h=-6,hurt=1})end
else k.health=H(3,k.health-3);a.msg=e(false,'Haste, a stone, a knee. The stone is fine.')end
end
if a.i>=#a.path then L(a,a.msg);return true end
local l=S.town(a)if l and l~=a.seen then a.seen=l;a.msg=(a.msg and a.msg..' 'or'')..e(false,'You have entered the town of ')..F.title(F.Cities()[l])..'.'end
a.q=a.q+1
local eU=bt>=20*60 and 8 or 0
if not b.noEvents and not a.broken and not l and D(100)<=a.q*9+eU then
local aa=bF[a.m=='foot'and'foot'or'wheels'];local t=D(#aa);if t==a.last then t=t%#aa+1 end
a.ev,a.last,a.q=t,t,0
end
return true
end)end
end,
[55]=function(Q,bF,e,R,B,b,S,bI,ag,cY,D,e9,aX)
return function(d)local a=S.cur;local i=a and a.ev and bF[a.m=='foot'and'foot'or'wheels'][a.ev]
if not i then return false end
local J=i[d+1]if(J[2].c or 0)<0 and b.person.cash<-J[2].c then b.err=e(false,'You do not have that much.');return false end
if(J[2].r or 0)<0 and(b.person.rations or 0)<1 then b.err=e(false,'You have no rations.');return false end
return Q.tx(function()local aU=not J[4]or D(100)<=ag(J[4][2]+(R.s(J[4][1])-5)*6,8,95)local c=aU and J[2]or J[5]a.ev=nil;a.msg=B(aU and J[3]or J[6])..bI(a,c)..e9(c,a)if c.fix and b.Fix and a.m=='ride'and aX(a)and aX(a).kind=='car'then b.Fix.breakdown(a,c.fix)end
cY(b.person);return true
end)end
end,
[56]=function(Q,e,b,S,bI)
return function()local a,k=S.cur,b.person
if not a or a.ev then return false end
if(b.hour or 8)>=21 then b.err=e(false,'Too late for a rest, time to sleep.');return false end
if k.energy>=96 and k.satiety>60 then b.err=e(false,'You are fresh and fed.');return false end
return Q.tx(function()local cS=k.satiety<70 and(k.rations or 0)>0
if cS then k.rations=k.rations-1 end
bI(a,{t=60,e=9,s=cS and 40 or 0,st=-3})a.msg=cS and e(false,'A fire, a ration and an hour of quiet.')or e(false,'An hour on the grass. A cloud looked like your boss.');return true
end)end
end,
[57]=function(Q,e,b,bg,S,ag,cY,V,e4)
return function()local a,k=S.cur,b.person
if not a or a.ev then return false end
return Q.tx(function()local dP=bg.newLedger(k)if(k.rations or 0)>0 and k.satiety<60 then k.rations=k.rations-1;k.satiety=ag(k.satiety+40,0,100)end
local bs=e4(a)b.pause(4)bg.passNight(dP,bs)if cY(k)then b.screen='bio_end';return true end
b.hour,b.minute=8,0
a.q=V(a.q+2,6)a.msg=bs=='open'and e(false,'A night under the sky. The stars were good, the ground was not.')or bs=='tent'and e(false,'A night in the tent. Somebody walked around it and sighed.')or bs=='ride'and e(false,'A night on the back seat. You now have its shape.')or e(false,'A night under a roof.')
if(k.illness or 0)>=2 then a.msg=e(false,'You have fallen ill on the road. Find a doctor in the next town.')end
if(b.Biz and b.Biz.pendingEvent)or(b.Social and b.Social.pendingReq)or b.Scene.q[1]or(b.Events and b.Events.pending)or(b.Story and b.Story.pending)then bg.afterTurn(dP,false)end
return true
end)end
end,
[58]=function(e,aj,b,S,aX)
return function()local a=S.cur;local s=a and aX(a)if not s then return false end
if s.kind=='car'and s.fuel<aj.tank(s)then
if not S.town(a)then b.err=e(false,'Petrol is sold only in towns.');return false end
elseif s.cond>=9 then b.err=e(false,'Everything is in order.');return false
elseif not S.town(a)and not b.Items.hasItem(9)then b.err=e(false,'On the road you mend with your own parts, and you have none.');return false end
local az,E=aj.refuelOrRepair(s);if not az then b.err=E else a.msg=e(false,'Done, you can go.')end
return az
end
end,
[59]=function(F)
return function(j,n)
local h,bz,d={},{},1
local c2={};for U,a in ipairs(F.Cities()[n].cells)do c2[a]=true end;if F.Cities()[n].stop then c2[F.Cities()[n].stop]=true end
for U,a in ipairs(F.Cities()[j].cells)do h[#h+1]=a;bz[a]=0 end
local aW=F.Cities()[j].stop;if aW and not bz[aW]then h[#h+1]=aW;bz[aW]=0 end
while h[d]do
local x=h[d];d=d+1
if c2[x]then local aC={};while x~=0 do table.insert(aC,1,x);x=bz[x]end;return aC end
for y=1,6 do local N=F.near(x,y);if N and not bz[N]and F.railed(x,N)then bz[N]=x;h[#h+1]=N end end
end
end
end,
[60]=function(b,F,S,eZ,e6)
return function(aN,co,bA,e8)S.film=nil
if not b.canFilm or not b.person.alive or co==bA then return end
local j,n=F.S(co),F.S(bA);local ab
if aN=='rail'or aN==nil then ab=j and n and eZ(j,n)end
if not ab and aN~='air'then local v=n or-1;ab=F.roadPath(co,function(x)return x==bA or F.S(x)==v end);if ab and aN==nil then aN='bus'end end
if aN=='air'or not ab then ab=e6(co,bA);if aN~='air'then aN=aN or'bus'end end
if#ab<3 then return end
local p={m=aN or'rail',path=ab,at=1,step=aN=='air'and 2 or 1,from=j,to=n,err=b.err,t0=e8,t1=b.elapsed*24+(b.hour or 8),n=0}if#ab>40*p.step then p.step=math.ceil(#ab/40)end
p.ev=b.screen=='scene'and b.Scene.q[1]~=nil
S.film=p;b.err=nil
end
end,
[61]=function(aJ,b,F,H,V)
return function(ab,M,b0,cx,bA,d5)local aO=b.oy;b.oy=0
local af=F.travel(ab,M,b0);local c,f=af(ab[M])
if b0 then local A,s=af(bA or ab[#ab]);local y=H(1,((A-c)^2+(s-f)^2)^0.5)for d=34,V(y,420),22 do local j,n=c+(A-c)*d/y,f+(s-f)*d/y;local i,p=j+(A-c)*12/y,n+(s-f)*12/y;if j>2 and j<478 and i>2 and i<478 and n>90 and n<425 then for h=-1,1 do b.line(j,n+h,i,p+h)end end end end
if d5 then aJ.paint(d5,86,428)end
local d1=cx=='hero'local u,m=d1 and 23 or 30,d1 and 27 or 18
b.cut(c-u,f-m-2,u*2,m*2);b.box(c-u,f-m-2,u*2,m*2);b.box(c-u+1,f-m-1,u*2-2,m*2-2);b.pic(cx,c,f-2)b.cut(0,0,480,84);b.cut(0,428,480,372);b.ink(0,428,480,3)
b.oy=aO
end
end,
[62]=function(e,ei,B,b,F,S,z,H,V,cG,dl)
return function(p)local b0=p.m=='air'local M=V(p.at,#p.path)dl(p.path,M,b0,ei[p.m]or'bus')
local b_=(M-1)/H(1,#p.path-1)local m=z(p.t0+(p.t1-p.t0)*b_)%24
b.header((p.from and F.title(F.Cities()[p.from])or e(false,'The road'))..' - '..(p.to and F.title(F.Cities()[p.to])or''),e(false,'on the way, about ')..(m<10 and'0'or'')..m..':00')
b.box(16,440,448,18);b.ink(19,443,z(442*b_),12)local dz=b0 and{{false,'Below lie fields like a quilt sewn by different people.'},{false,'You went round a cloud. It took offence.'},{false,'The stewardess hands out sweets and calm.'}}
or{{false,'Poles walk past the window, all of them the other way.'},{false,'Your neighbour lays out food as if for a week.'},{false,'At a crossing somebody waves to everyone at once.'},{false,'The road turned and the sun changed seats.'}}
b.wrap(B(dz[z(b_*#dz*0.999)+1]),474,444,26,3)if p.hand then b.btn(8,600,464,70,e(false,'Further'),S.tick)end
b.btn(8,680,464,66,e(false,'Arrive at once'),S.land)if not b.dry and not b.hostFilm and not p.hand then cG(p)elseif b.hostFilm then p.wait=true end
end
end,
[63]=function(Q,bF,e,cP,bH,aJ,B,aj,b,F,S,eE,z,cp,C,aX,dl,cJ)
return function()if S.film then return eE(S.film)end
local a,k=S.cur,b.person
if not a then b.screen=F.S(b.hero)and'place'or'map';return end
if not a.ev and bH.gate('way')then return end
local s=aX(a)if a.m=='ride'and not s then a.m,a.v='foot',nil end
dl(a.path,a.i,false,a.m=='foot'and'hero'or s.kind=='car'and'call'or'lorry',nil,cJ(a))b.header((a.m=='foot'and e(false,'On foot: ')or aj.name(s)..': ')..F.shortPlace(a.to),e(false,'squares left ')..#a.path-a.i..' · '..(#a.path-a.i)*10 ..e(false,' km'))
cp(16,418,e(false,'Energy'),k.energy,100);cp(246,418,e(false,'Food'),k.satiety,100)if s and s.kind=='car'then cp(16,440,e(false,'Fuel'),s.fuel,aj.tank(s))else b.text(16,440,e(false,'Rations: ')..(k.rations or 0),220,15)end
if s then cp(246,440,e(false,'Condition'),s.cond,10)else b.text(246,440,k.tent and e(false,'You have a tent')or e(false,'No tent'),220,15)end
b.line(14,462,466,462)local f=468
if a.ev then
local i=bF[a.m=='foot'and'foot'or'wheels'][a.ev]
b.wrap(B(i[1]),f,444,26,5)for d=1,2 do b.btn(8,630+(d-1)*66,464,60,B(i[d+1][1]),function()S.answer(d)end)end
return
end
bH.mark('way',440,470)if a.msg then f=b.wrap(a.msg,f,414,20,3)+2 end
if a.broken and b.Fix then return b.Fix.panel(a,f,'way')end
if a.job then local t=C(a.job.t-(a.road or 0));b.text(16,f,t>=0 and e(false,'Parcel: you have ')..(t>=60 and z(t/60)..e(false,' h ')or'')..t%60 ..e(false,' min left')or e(false,'The parcel is late, minutes: ')..-t,414,18);f=f+22 end
local ay=a.path[a.i+1]local j={}if F.W(ay)then j[#j+1]=e(false,'water')elseif F.T(ay)==3 then j[#j+1]=e(false,'hills')end
if F.B(ay)==1 then j[#j+1]=e(false,'forest')end
if aj.roadClass(ay)>0 then j[#j+1]=e(false,'a road')else j[#j+1]=e(false,'no road')end
local l=F.S(ay);if l and not F.Cities()[l].ghost then j[#j+1]=F.title(F.Cities()[l])end
if f<534 then b.text(16,f,e(false,'Weather: ')..aJ.ahead(a.sky,a.i+1)..'.',414,18);f=f+22 end
if f<534 then b.text(16,f,e(false,'Ahead: ')..table.concat(j,', ')..'.',414,18)end
local ah=a.m=='foot'and{{false,'Walk'},{false,'Fast'}}or{{false,'Steady'},{false,'Fast'},{false,'Slow'}}local dX=a.m=='foot'and{1,2}or{3,1,2}local u=#dX==2 and 230 or 152
for t,d in ipairs(dX)do
local c=8+(t-1)*(u+4);local aM,i,aQ=S.plan(a,d)
b.card(c,556,u,78,function()S.go(d)end)b.bold(c+4,561,B(ah[d]),u-8,20,true)b.text(c+4,587,(aM>=60 and z(aM/60)..e(false,' h ')or'')..(aM%60>0 and aM%60 ..e(false,' min')or'')..e(false,', energy ')..i,u-8,15,true)b.text(c+4,608,aQ>0 and e(false,'risk ')..aQ..'%'or e(false,'no risk'),u-8,15,true)
end
local d9=s and 113 or 152;local cc={{e(false,'Rest'),S.rest},{e(false,'Night'),S.night}}if s then cc[3]={s.kind=='car'and s.fuel<aj.tank(s)and e(false,'Petrol')or e(false,'Repair'),S.fuel}end
cc[#cc+1]={s and e(false,'Go on')or e(false,'Go on'),S.onward}
for d,n in ipairs(cc)do b.btn(8+(d-1)*(d9+4),640,d9,52,n[1],n[2])end
local v=S.town(a)if a.ask then
if f<534 then b.text(16,f,e(false,'To take along: ')..B(cP[a.ask.k])..'.',448,17)end
b.btn(244,698,228,50,e(false,'Take the parcel · ')..b.dollars(a.ask.pay),function()Q.tx(function()a.job,a.ask=a.ask,nil;return true end)end)
end
b.btn(8,698,a.ask and 232 or 464,50,v and e(false,'Stay in ')..F.title(F.Cities()[v])or a.m=='ride'and e(false,'Leave the vehicle and get off')or e(false,'Leave the way'),S.stop)end
end,
[64]=function(bE,b,z,ac,cA)
return function(d,K,t)local y,e_,h=bE[d],611+z(ac()/7)*4+t,0
local function au(E)h=h+1;return cA(K*53+d*7+h,e_,E)end
local cF,ao=y[2][au(#y[2])],y[3][au(#y[3])]
if cF==5 then ao={3+au(2)}end
local q,aw={},{}local function at(p)local aH=p==1 and y[4]or y[5]for U=1,12 do local o=aH[au(#aH)];if(not aw[o]or o=='empty'and au(3)==1)and not(o=='garage'and b.year<1905)and not(cF==5 and(o=='garage'or o=='bath'or o=='shop'))then aw[o]=true;return o end end
for U,o in ipairs(aH)do if not aw[o]and not(o=='garage'and b.year<1905)then aw[o]=true;return o end end
return'empty'end
for p,a in ipairs(ao)do q[p]={};for x=1,a do q[p][x]='empty'end end
local e5=ao[1]>(ao[2]or 0)and 1 or au(2)local c_=e5==1 and 1 or ao[1];q[1][c_]='hall'
local _=#ao==1 and 1 or#ao==2 and 2 or 1+au(2)local bs=_==1 and(c_==1 and ao[1]or 1)or au(ao[_]);q[_][bs]='bed';aw.bed=d<4
local dU=d==2 and cF~=5 and{'shop','kitchen'}or{'kitchen','living'}for p,aI in ipairs(q)do for x,o in ipairs(aI)do if o=='empty'then
local E=dU[1];if E and(p==1 or#ao==1)and not aw[E]then q[p][x]=E;aw[E]=true;table.remove(dU,1)else q[p][x]=at(p)end
end end end
local aW={}for p=1,#ao-1 do local a=au(ao[p+1]);aW[p]={a};if ao[p+1]>=3 and d>=3 then aW[p][2]=(a+1+au(ao[p+1]-2)-1)%ao[p+1]+1;if aW[p][2]==a then aW[p][2]=nil end end end
local av={};if b.year>=1905 and au(3)>1 then av.power=1 end;if au(2)==1 then av.garden=1 end
return{tp=cF,r=q,st=aW,door=c_,up=av,cond=3+au(3)+d,rentRate=au(90),dog=d>=2 and au(5-d)==1 or nil,n=t}end
end,
[65]=function(Q,bf,e,G,b,F,ac)
return function(d,t)local K,k,w=F.S(b.hero),b.person,G.get()
if not K or d>F.Cities()[K].class+1 then b.err=e(false,'There are no such houses here.');return false end
if w.h and not w.h.over then b.screen='burgle';return false end
if not bf.can(20,150)then return false end
return Q.tx(function()w=G.get();w.last=ac();w.jobs=w.jobs+1;k.energy=k.energy-20
return b.Hands.gig('lock',{id='burgle',c=K,k=d,n=t or 1,lv=d>=3 and 2 or 1,dark=1,back='street'})end)end
end,
[66]=function(bE,ce,e,G,B,b,F,bO)
return function()local K,d=F.S(b.hero),G.look or 1
local v=K and F.Cities()[K]if not v or v.ghost then b.screen='map';return end
b.header(B(bE[d][1]),e(false,'choose a house · a job of 2.5 h'))
local f=72
for t=1,3 do
local n=G.plan(d,K,t);local cK=b.Market.HOMES[n.tp][4]b.card(8,f,464,162,function()G.burgle(d,t)end)local ao={};for p,aI in ipairs(n.r)do ao[p]=#aI end
ce.facade(30,f+128,ao,cK)b.bold(150,f+12,B(({{false,'Opposite the pharmacy'},{false,'Round the corner'},{false,'At the end of the street'}})[t]),310,21)
b.text(150,f+44,e(false,'rooms ')..bO(n.r)..e(false,' · floors ')..#n.r..(cK and''or e(false,' · neighbours')),310,17)local l=n.dog and e(false,'There is a bowl marked "Count" in the yard. A large bowl.')or B(({
n.up.power and{false,'Lights go out early. There is a new grating on the office window.'}or{false,'One candle in the evening. They are saving, or hiding.'},
{false,'The postman says the owner is hard of hearing. He says so to everyone.'},n.up.garden and{false,'The garden is wild, but it reaches the windows.'}or{false,'The door says "Beware of repairs". It has said so for years.'}})[t])
b.wrapAt(l,150,f+72,312,22,3)f=f+169
end
b.text(16,f+4,e(false,'The houses change every week.'),448,17)b.btn(8,614,464,60,e(false,'Change your mind'),b.go('street'))end
end,
[67]=function(Q,e,G,b,bO,D,bX,C)
return function(d,K,bb,t)return Q.tx(function()
local n=G.plan(d,K,t or 1)local m={k=d,c=K,b=n,at=n.door,up=0,noise=0,wake=52-d*5+(bb or 1)*7,left=8+C(bO(n.r)*1.75),got=0,n=0,seen={}}for x=1,bO(n.r)do if bX(m,x)=='bed'and not m.bed then m.bed=x end end
m.own,m.goal=m.bed,m.bed
if n.dog then repeat m.dog=D(bO(n.r))until m.dog~=m.at and m.dog~=m.bed end
m.note=e(false,'The lock gave way. You are in the hall. A clock ticks and somebody breathes.')G.get().h=m;b.screen='burgle';return true
end)end
end,
[68]=function(e,G,H,V)
return function(m,a0)m.left,m.n=m.left-1,m.n+1
if a0>0 then m.noise=V(100,m.noise+a0)else m.noise=H(0,m.noise-14)end
if m.up<2 then
if m.noise>=m.wake then m.up=2;m.calm=0;m.goal=m.at;m.say=e(false,'A light came on. The owner is coming to the sound.')
else m.up=m.noise>=m.wake*0.6 and 1 or 0 end
else
if a0>=6 then m.goal=m.at;m.calm=0 end
if m.own~=m.goal then m.own=G.onward(m.own,m.goal,m)else m.calm=(m.calm or 0)+1;if m.calm>=2 then m.goal=m.bed;if m.own==m.bed then m.up=0;m.noise=V(m.noise,12);m.say=e(false,'The owner went back to bed. The springs sighed and all was quiet.')end end end
end
if m.up==2 and m.own==m.at then m.met=true;m.say=e(false,'The door opened and the lamp lit you both.')elseif m.left<=0 then m.met=true;m.own=m.at;m.up=2;m.say=e(false,'It is dawn. The owner came out to make coffee, and here you are.')end
end
end,
[69]=function(Q,e,G,b,bh,D,bW,bX,H,a2,de,dg,cE)
return function(x)local m=G.get().h
if bh(m)or not bW(m,m.at,x)then return false end
return Q.tx(function()
local p,r=a2(m,m.at),a2(m,x)local a0=H(2,9+D(5)-de()+(p~=r and 4 or 0))m.note,m.say=(p~=r and e(false,'The third stair creaked. You are here: ')or e(false,'You moved to: '))..b.lower(dg(bX(m,x)))..'.',nil;m.at=x
if m.dog==x then
m.dog=nil;local k=b.person
if(k.rations or 0)>0 then k.rations=k.rations-1;m.note=e(false,'Two eyes opened in the dark. Count took your food and turned away.')else a0=a0+22;m.note=e(false,'Two eyes opened in the dark. Count barked. You had no food for him.')end
end
cE(m,a0);return true
end)end
end,
[70]=function(Q,e,du,G,B,b,bh,D,bX,H,de,C,cE)
return function(cn)local m=G.get().h
if bh(m)then return false end
if m.seen[m.at]then b.err=e(false,'You have searched this room.');return false end
return Q.tx(function()local x=m.at;local h=du[bX(m,x)]or du.empty;m.seen[x]=true;m.say=nil
local s=H(1,C(h[1]*(0.5+m.k*0.5)*(40+D(80))/100*(cn and 0.8 or 1)))if D(8)==1 then m.note=e(false,'Nothing here, only a floorboard sighed.')else m.got=m.got+s;m.note=e(false,'Found: ')..B(h[1+D(2)])..', '..b.dollars(s)..'.'end
local a0=H(cn and 14 or 4,(cn and 30 or 11)+(x==m.own and 6 or 0)+D(5)-de())cE(m,a0);if not cn and not m.met then cE(m,1)end
return true
end)end
end,
[71]=function(Q,e,G,R,b,bh,a_,H,a2)
return function()local m=G.get().h;if bh(m)then return false end
local p=a2(m,m.at)if m.at~=m.b.door and p>1 then b.err=e(false,'No way out from here: go down to the ground floor.');return false end
return Q.tx(function()
m.say=nil
if m.at==m.b.door then a_(m);m.note=e(false,'You closed the door behind you. Good manners.');return true end
local az=R.hit((R.run(58)))if az then m.note=e(false,'The frame sighed and a bush took you in like family.')
else b.person.health=H(5,b.person.health-6);m.note=e(false,'Glass, a cactus, a flower bed. In that order. Even the neighbours put on the light.')end
a_(m,not az);return true
end)end
end,
[72]=function(Q,cL,bf,e,G,R,b,ag,D,z,a_,H,ac,a2)
return function(j)local m,k,w=G.get().h,b.person,G.get()if not m or m.over or not m.met then return false end
Q.tx(function()local q=D(100);m.say=nil
if j==1 then
if q<=R.run(a2(m,m.at)==1 and 72 or 52)then m.note=e(false,'A fence, a garden, somebody\'s washing on your shoulders. Away.');a_(m,D(2)==1)
else m.got=z(m.got/2);k.health=H(5,k.health-12);m.note=e(false,'A bad jump from the window, half of the loot stayed in the flower bed.');a_(m,true)end
elseif j==2 then
if q<=R.sneak(52)and m.left>0 then
m.met,m.calm,m.goal,m.noise=nil,2,m.bed,H(0,m.noise-30)local t=G.near(m,m.at);m.own=m.at==m.bed and t[D(#t)]or G.onward(m.at,m.bed,m)m.note=e(false,'The owner stood two steps away with a lamp, yawned and went back.')
else m.note=e(false,'Your boots showed under the curtain. The owner politely asked them to come out.');m.got=0;a_(m,true)end
else
bf.warm(m.c,15)if q<=8+m.k*2 then
w.kills=w.kills+1;w.ghost=ac()+10+D(20);bf.name(6);k.stress=ag(k.stress+35,0,100);k.mood=ag((k.mood or 60)-30,0,100);bf.warm(m.c,25)
m.note=e(false,'The lamp fell and went out. The owner lay still. A child began to cry.');a_(m,true)cL.openCase(m.c,e(false,'Murder'),150,60,5);m.case=true
elseif q<=50+bf.nerve(k)+bf.armed()then m.note=e(false,'A short struggle in the dark. You are stronger, the door is nearer.');a_(m,true)
else k.health=H(5,k.health-20);m.got=0;m.note=e(false,'The owner had a gun and steady hands. Only salt, but well aimed.');a_(m,true)end
end
return true
end)end
end,
[73]=function(Q,bE,ce,O,e,G,B,b,bh,V,eY,a2,dg,C)
return function()local w=G.get();local m=w.h
if not m then b.screen='street';return end
if not m.b then local d,a=m.k,m.c;G.enter(d,a,1);m=G.get().h end
if b.Rules.gate('burgle')then return end
b.header(e(false,'A stranger\'s house'),B(bE[m.k][1])..(m.over and''or e(false,' · moves until dawn ')..m.left))local aC=eY(m)
if b.dry then return end
local q,U,aB,dZ,aq=ce.layout(m.b)local aO=b.oy;b.oy=0
O.show(aC)if not bh(m)then for U,x in ipairs(G.near(m,m.at))do
local p,a=a2(m,x);local c,f,l=aq+(a-1)*aB,ce.BASE-p*dZ,dg(q[p][a])local t=m.seen[x]and 13 or 15
b.cut(c+4,f+4,aB-7,20);b.box(c+4,f+4,aB-7,20);b.text(c+5,f+6,l,aB-9,t,true)
b.hit(c,f,aB,dZ,function()G.step(x)end,l)end end
b.oy=aO
b.bar(408,m.up==2 and e(false,'Owner is up')or m.up==1 and e(false,'He stirs')or e(false,'Noise'),V(100,C(m.noise/m.wake*100)),100)b.bold(16,438,e(false,'In the bag: ')..b.dollars(m.got),400,20)
if not m.over then b.Rules.mark('burgle',440,438)end
local f=b.wrap((m.say and m.say..' 'or'')..m.note,468,444,22,3)+4
if m.over then
b.wrap(m.case and e(false,'You were recognised. Court in three days.')or e(false,'In the morning the paper will say "persons unknown". That is you.'),f,444,22)
b.btn(8,610,464,68,e(false,'Into the night'),function()Q.tx(function()G.get().h=nil end);b.screen='street'end)elseif m.met then
for d,y in ipairs({{false,'Run'},{false,'Hide'},{false,'Fight'}})do b.btn(8+(d-1)*156,556,152,72,B(y),function()G.awake(d)end)end
else
local aK=m.seen[m.at]b.btn(8,546,228,60,aK and e(false,'Searched')or e(false,'Search quietly'),function()G.search()end)b.btn(244,546,228,60,aK and e(false,'Searched')or e(false,'Search quickly'),function()G.search(true)end)
b.btn(8,614,228,60,e(false,'Keep still'),G.still)b.btn(244,614,228,60,m.at==m.b.door and e(false,'Leave with the loot')or a2(m,m.at)==1 and e(false,'Out of the window')or e(false,'Way out: the hall'),G.out)
end
end
end,
[74]=function(dr,ds,b,W,D,z)
return function(a,ba)local u,m,t=ba==1 and 5 or 6,ba==3 and 6 or 5,ba==1 and 3 or 4
local aT
for fc=1,60 do
if fc%4==0 then b.pause(3)end
local aw,aH,aA={},{},0
for U=1,t do
local ab
for U=1,12 do
local M=D(u*m)if not aw[M]then
local k,a1,cI={M},{[M]=true},4+D(5)while#k<cI do
local J={}for y=1,4 do local c,f=(M-1)%u+dr[y],z((M-1)/u)+ds[y];local N=1+c+f*u
if c>=0 and c<u and f>=0 and f<m and not aw[N]and not a1[N]then
local db=0;for i=1,4 do local j,n=c+dr[i],f+ds[i];if j>=0 and j<u and n>=0 and n<m and a1[1+j+n*u]then db=db+1 end end
if db==1 then J[#J+1]=N end
end end
if#J==0 then break end
M=J[D(#J)];a1[M]=true;k[#k+1]=M
end
local j,n=k[1],k[#k]if#k>=4 and W((j-1)%u-(n-1)%u)+W(z((j-1)/u)-z((n-1)/u))>=2 then ab=k;break end
end
end
if not ab then break end
for U,x in ipairs(ab)do aw[x]=true end
aH[#aH+1]=ab;aA=aA+#ab-1
end
if#aH==t and(not aT or aA>aT.all)then aT={list=aH,used=aw,all=aA};if aA>=t*4.6 then break end end
end
if not aT then aT={list={{1,2,3,4},{u+1,u+2,u+3,u+4},{2*u+1,2*u+2,2*u+3,2*u+4}},used={},all=9}end
a.w,a.h,a.p,a.l,a.b,a.cut=u,m,{},{},{},0
for d,k in ipairs(aT.list)do a.p[d]={k[1],k[#k]};a.l[d]={}end
for x=1,u*m do if not aT.used[x]and D(5)<=2 and#aT.list==t then a.b[#a.b+1]=x end end
a.m=aT.all+7-ba;a.look=D(99999);a.sol=aT.list
end
end,
[75]=function(Y,e,b,W,L,z,bW,H,bx)
return function(a,x)local d,d2=bx(a,x)
local M=a.at
local aa=M and a.l[M]if aa and#aa>0 and x~=aa[#aa]and(not d or d==M and d2 and aa[1]~=x)and not bW(a,M)then
local j=aa[#aa];local c,f,A,s=(j-1)%a.w,z((j-1)/a.w),(x-1)%a.w,z((x-1)/a.w)if c~=A and f~=s then b.err=e(false,'A wire goes only straight: up, down or sideways.');return end
local t=H(W(A-c),W(s-f));local a6,a7=(A>c and 1 or A<c and-1 or 0),(s>f and 1 or s<f and-1 or 0)for l=1,t do local N=1+c+a6*l+(f+a7*l)*a.w;local J,i=bx(a,N);if J and not(N==x and J==M and i)then b.err=e(false,'That place is taken. Wires must not touch.');return end end
if t>Y.wire.left(a)then b.err=e(false,'The reel is empty. Take off what is too long.');return end
for l=1,t do aa[#aa+1]=1+c+a6*l+(f+a7*l)*a.w end
if bW(a,M)then
a.at=nil
local aA=true;for h=1,#a.p do aA=aA and bW(a,h)end
if aA then L(a.cut<=1 and 3 or a.cut<=4 and 2 or 1,e(false,'The switch clicks: it glows, it rings and it turns. No sparks, and that is the best part.'))end
end
return
end
if not d or d==0 then b.err=not M and e(false,'First tap a device or a fuse.')or e(false,'The wire does not reach there.');return end
local bk=a.l[d]if d2 then
if#bk==1 and bk[1]==x then a.l[d]={};a.at=nil;return end
if#bk>1 then a.cut=a.cut+1 end
a.l[d]={x};a.at=d
else for h,N in ipairs(bk)do if N==x then if h<#bk then for o=#bk,h+1,-1 do bk[o]=nil end;a.cut=a.cut+1 end;a.at=d;break end end end
if a.cut>=a.m-4 then L(0,e(false,'The whole reel went to scraps. The owner lit a candle without a word.'))end
end
end,
[76]=function(g,Z,X)
return function(d,c,f)if d==1 then
g.path({c-5,f-2,c-2,f-10,c,f-3,c+2,f-10,c+5,f-2});g.box(c-5,f+8,10,9);g.path({c-5,f+12,c+5,f+12});g.ball(c,f-4,13,2)elseif d==2 then
g.ball(c,f+14,3,1);g.shape({c-15,f+10,c-10,f+2,c-9,f-8,c-3,f-15,c+3,f-15,c+9,f-8,c+10,f+2,c+15,f+10},3)
elseif d==3 then
g.ball(c,f-3,3,1);for h=0,2 do local j=h*2.094+0.4;g.shape(g.oval(c+Z(j)*8,f-3+X(j)*8,6,5,8),4)end;g.ball(c,f-3,15,2);g.solid(c-9,f+13,18,4)else
g.ball(c-5,f-1,7,4);g.solid(c+6,f-7,8,3);g.ball(c+10,f+4,3,1);g.box(c-16,f-13,32,27)
end
end
end,
[77]=function(b,W,H,V)
return function(d,aD,be,aR,bC)local bR=be==bC;local j,n=V(aD,aR),V(be,bC);local t=H(W(aD-aR),W(be-bC))if d==1 then if bR then b.ink(j,n-3,t,7)else b.ink(j-3,n,7,t)end
elseif d==2 then if bR then b.ink(j,n-5,t,3);b.ink(j,n+3,t,3)else b.ink(j-5,n,3,t);b.ink(j+3,n,3,t)end
elseif d==3 then for h=0,t-8,14 do if bR then b.ink(j+h,n-4,9,9)else b.ink(j-4,n+h,9,9)end end
else if bR then b.ink(j,n-1,t,3)else b.ink(j-1,n,3,t)end;for h=4,t-4,14 do if bR then b.ink(j+h,n-6,3,13)else b.ink(j-6,n+h,13,3)end end end
end
end,
[78]=function(Y,e,g,b,I,eD,L,z,eL,bx,fd)
return function(a,f)local l,aq,b9=eL(a)local an=Y.wire.left(a)b.text(16,70,e(false,'Wire on the reel, m: ')..an..e(false,' · scraps ')..a.cut,410,19)local function M(x)return aq+((x-1)%a.w+0.5)*l,b9+(z((x-1)/a.w)+0.5)*l end
g.show('wire'..a.look,8,116,471,548,function()for d,k in ipairs(a.p)do for i=1,2 do
local c,o=M(k[i]);local q=l/2-8
if i==1 then eD(d,c,o)else g.solid(c-4,o-16,8,5);g.solid(c-4,o+12,8,5);g.shape({c-9,o-11,c+9,o-11,c+9,o+12,c-9,o+12},2)end
g.box(c-q,o-q,q*2,q*2);g.box(c-q-3,o-q-3,q*2+6,q*2+6)
end end
for U,x in ipairs(a.b)do local c,o=M(x);local q=l/2-5
for h=0,2 do g.path({c-q,o-q+12+h*(q*0.6),c+q*0.2,o-q+9+h*(q*0.6),c+q,o-q+13+h*(q*0.6)})end
g.shape({c-q,o-q,c+q,o-q,c+q,o+q,c-q,o+q},4)end
for x=1,a.w*a.h do local c,o=M(x);g.ball(c,o,3,1)end
for i=0,3 do g.ball(i%2==0 and aq-4 or aq+l*a.w+4,i<2 and b9-4 or b9+l*a.h+4,4,2)end
g.box(aq-10,b9-10,l*a.w+20,l*a.h+20);g.box(aq-13,b9-13,l*a.w+26,l*a.h+26)end)b.oy=b.oy or 0;local J=b.oy;b.oy=0
for d,aa in ipairs(a.l)do
for h=2,#aa do local aD,ca=M(aa[h-1]);local aR,cb=M(aa[h]);local q=l/2-5
local U,eF=bx(a,aa[h-1]);local U,eG=bx(a,aa[h]);local a6,a7=(aR>aD and 1 or aR<aD and-1 or 0),(cb>ca and 1 or cb<ca and-1 or 0)if eF then aD,ca=aD+a6*q,ca+a7*q end;if eG then aR,cb=aR-a6*q,cb-a7*q end
fd(d,aD,ca,aR,cb)end
for h,N in ipairs(aa)do local U,i=bx(a,N);if not i then local c,o=M(N);local a9=a.at==d and h==#aa;local q=a9 and 11 or 6;b.ink(c-q,o-q,q*2+1,q*2+1);if a9 then b.cut(c-6,o-6,13,13)end end end
end
for d,k in ipairs(a.p)do for i=1,2 do local c,o=M(k[i]);local q=l/2-8
b.cut(c+q-19,o-q+1,18,20);b.bold(c+q-20,o-q+1,tostring(d),18,17,true)if a.at==d and#a.l[d]>0 and a.l[d][1]==k[i]then for h=4,6 do b.box(c-q-h,o-q-h,(q+h)*2,(q+h)*2)end end
end end
for x=1,a.w*a.h do local c,o=M(x);b.hit(c-l/2,o-l/2,l,l,I(function()Y.wire.tap(a,x)end),'nail '..x)end
b.oy=J
b.wrap(a.at and e(false,'Lead wire ')..a.at..e(false,' to its pair with the same number.')or e(false,'Tap a device and lead the wire to the fuse with the same number.'),534,444,23,2)
b.btn(8,594,464,58,e(false,'Call another man'),I(function()a.quit=1;L(0,e(false,'Another man put in the light. You held the ladder.'))end))end
end,
[79]=function(Y,e,b,aG,L)
return function(a,d)if a.st~=2 and a.st~=4 then return end
if a.n[d]<1 then b.err=a.st==2 and e(false,'This one is off already.')or e(false,'This one is tight already.');return end
local eI=Y.wheel.across(a,d)or a.free
a.n[d]=a.n[d]-1;a.msg=nil
if not eI and aG(a,a.last==d and e(false,'The same nut twice in a row. The wheel creaked and turned sideways.')or e(false,'A neighbouring nut. The wheel went askew.'))then return end
a.free=nil;a.last=d
local an=0;for h=1,5 do an=an+a.n[h]end
if an>0 then return end
if a.st==2 then a.st,a.last,a.msg=3,nil,nil;return end
L(a.err==0 and 3 or a.err==1 and 2 or 1,a.err==0 and e(false,'The wheel sits as if born there. The old one lies in the boot, thinking.')or e(false,'It goes. It wags a little, like a happy dog.'))
end
end,
[80]=function(g,b,Z,ad,X,dk)
return function(a)local dc,av,b7=b.year<1948,a.st==3,a.where==1 and 0.085 or 0
local eu,aZ=128,372
local function M(j,c,f)return eu+c*Z(j)-f*X(j),aZ+c*X(j)+f*Z(j)end
local br=b7-(av and 0.075 or 0)
local function a3(...)local h,J={...},{};for d=1,#h,2 do J[d],J[d+1]=M(br,h[d],h[d+1])end;return J end
local function w(at,...)g.shape(a3(...),at)end
local function ap(c,f,q,at,n)local j,y=M(br,c,f);g.ball(j,y,q,at,n)end
local q=dc and 37 or 34
local function bG(c,f)return M(b7,c,f)end
if a.put==1 then for U,h in ipairs({{46,0},{-46,0}})do local c,f=bG(h[1],h[2]-9);g.shape(g.soft({c-13,f+9,c-10,f-8,c+4,f-12,c+13,f-3,c+13,f+9},1),3)end end
if av then
local c,f=bG(150,0);local U,v=M(br,150,dc and-42 or-26)g.solid(c-18,v,36,5);local m=f-v-12
for d=0,1 do local j,n=v+5+m*d/2,v+5+m*(d+1)/2;g.path({c-14,j,c+14,n});g.path({c+14,j,c-14,n});g.path({c-11,j,c+17,n});g.path({c+11,j,c-17,n})end
g.solid(c-22,f-8,44,8)if a.put==2 then g.box(c-40,f,80,9)end
local j,n=M(br,210,-q);g.ball(j,n,5,1);g.ball(j,n,15,2)
local A,s=bG(304,0);dk(A,s-q,q)elseif a.put==2 then local c,f=bG(150,0);g.box(c-40,f-2,80,9)end
local d0=a.where==2 and 6 or 0
do local c,f=M(br,0,-q+d0);dk(c,f,q)end
if not av then local c,f=M(br,210,-q+d0);dk(c,f,q,true)end
local function cj(c,bq,bL)local k={};for d=0,12 do local i=ad+d*ad/12;k[#k+1]=c+Z(i)*bq;k[#k+1]=bL+X(i)*bq end;return a3(table.unpack(k))end
if dc then
g.shape(cj(0,50,-38),4);g.shape(cj(210,50,-38),4);w(1,44,-34,166,-34,166,-27,44,-27)ap(250,-98,12,2);ap(250,-98,5,1);w(1,244,-86,250,-86,250,-60,244,-60)w(3,-24,-92,-24,-126,24,-126,24,-92);w(3,34,-92,34,-126,84,-126,90,-92)g.path(a3(29,-130,29,-40));g.path(a3(94,-86,94,-40));w(1,68,-78,84,-78,84,-74,68,-74)
for d=0,5 do g.path(a3(124+d*13,-82,124+d*13,-52))end
w(1,232,-96,240,-96,240,-40,232,-40)w(1,-44,-140,104,-140,108,-132,-44,-132)w(2,-38,-34,-38,-134,92,-134,100,-96,236,-92,236,-34)else
g.shape(cj(0,42,-26),2);g.shape(cj(210,42,-26),2)
ap(256,-56,8,2,9);w(1,-66,-62,-58,-62,-58,-50,-66,-50)w(1,236,-36,270,-36,270,-27,236,-27);w(1,-74,-36,-44,-36,-44,-27,-74,-27)w(3,12,-82,30,-112,72,-112,72,-82);w(3,79,-82,79,-112,116,-112,150,-82)g.path(a3(76,-116,76,-30));g.path(a3(154,-78,150,-30));w(1,84,-70,100,-70,100,-66,84,-66);w(1,12,-70,28,-70,28,-66,12,-66)
g.path(a3(-60,-58,250,-56))w(2,-66,-26,-68,-66,-56,-78,-6,-84,20,-116,34,-122,112,-122,124,-116,162,-80,246,-72,264,-58,266,-26)end
local dC,dD=M(b7,-124,0)for i=0,3 do g.path({8,dD+i+(8-dC)*b7,471,dD+i+(471-dC)*b7})end
if a.where==1 then local c,f=bG(318,0);g.solid(c-3,f-62,5,62);g.shape({c-22,f-62,c,f-100,c+22,f-62},2);g.shape({c-9,f-68,c+9,f-68,c+9,f-80},1)
elseif a.where==2 then for d,h in ipairs({{58,390,34},{190,398,44},{330,392,50},{424,400,30}})do g.ball(h[1],h[2],h[3],d%2==0 and 4 or 3,7)end
for d=0,14 do local c,f=20+d*31,146+d*47%90;g.path({c,f,c-7,f+16})end
else for d=0,3 do g.solid(40+d*120,396,56,5)end end
for d=0,2 do local c=28+d*170;local f=158+d*47%30;g.path({c,f,c+10,f-8,c+20,f})end
g.hill(150,340,130,70);g.hill(370,340,150,96)end
end,
[81]=function(Y,g,bq,b,T,ak,I,Z,ad,C,X)
return function(a)g.show('wheel_n'..(a.st==2 and 1 or 2),8,128,471,432,function()if a.st==4 then g.ball(T,ak,20,2)else g.ball(T,ak,20,3)end
for d=0,4 do local j=(d+0.5)*2*ad/5-ad/2;g.ball(T+Z(j)*82,ak+X(j)*82,11,1)end
g.ball(T,ak,100,2);g.ball(T,ak,106,2);g.ball(T,ak,121,1);g.ball(T,ak,124,2)if a.st==2 then g.ball(T,ak+6,bq+8,1,bq-2)else g.ball(T,ak,bq,1)end
local k={};for d=0,24 do local j=ad+d*ad/24;k[#k+1]=T+Z(j)*168;k[#k+1]=ak+16+X(j)*160 end
g.path(k);for i=1,2 do local h={};for d=1,#k,2 do h[d],h[d+1]=k[d],k[d+1]-i end;g.path(h)end;g.mark(k)g.path({8,ak+16,T-168,ak+16});g.path({T+168,ak+16,471,ak+16});g.lines(8,150,463,9,4)for i=0,3 do g.path({8,(a.st==2 and 422 or 427)+i,471,(a.st==2 and 422 or 427)+i})end
end)local function bU(c,f,q)local k={};for i=0,6 do k[#k+1]=C(c+Z(i*ad/3)*q);k[#k+1]=C(f+X(i*ad/3)*q)end;b.g:polyline(k)end
for d=1,5 do
local j=(d-1)*2*ad/5-ad/2;local c,o=C(T+Z(j)*58),C(ak+X(j)*58)local t=a.n[d]if a.st==2 and t==0 then b.ink(c-4,o-4,9,9);bU(c,o,10)
elseif a.st==4 and t==0 then for q=1,18 do bU(c,o,q)end
else
bU(c,o,19);bU(c,o,18)if a.st==2 then b.bold(c-18,o-12,tostring(t),36,22,true)else b.ink(c-3,o-3,7,7)end
if a.last and(a.free or Y.wheel.across(a,d))then for q=23,26 do bU(c,o,q)end end
end
b.hit(c-32,o-32,64,64,I(function()Y.wheel.nut(a,d)end),'nut '..d)
end
end
end,
[82]=function(Y,e,ej,g,cQ,B,b,I,ez,e0)
return function(a,f)if not a.st then Y.wheel.new(a,2)end
for d,v in ipairs(cQ)do local c=8+(d-1)*106
if d==a.st then b.bold(c,68,d..'. '..B(v),106,16);b.line(c,90,c+92,90);b.line(c,91,c+92,91);b.line(c,92,c+92,92)else b.text(c,68,d..'. '..B(v),106,16)end end
local J=b.oy;b.oy=0
if a.st==1 or a.st==3 then g.show('wheel_c'..a.st..a.where..(a.put or 0)..(b.year<1948 and 1 or 2),8,128,471,412,function()e0(a)end)else ez(a)end
b.oy=J
local i=e(false,'Mistakes: ')..a.err..e(false,' of 4')if a.st==1 then
local ar=b.wrap(B(ej[a.where][1]),402,444,24,3)
b.bold(16,ar+4,e(false,'What goes under?'),440,20)for d,v in ipairs({e(false,'Stones under the wheels'),e(false,'A board under the jack'),e(false,'Nothing, it stands well')})do b.btn(8,490+(d-1)*56,464,50,v,I(function()Y.wheel.prop(a,d)end))end
elseif a.st==3 then
b.wrap(e(false,'The nuts are off and the car is on the jack. The spare is waiting.'),406,444,24,2)b.text(16,462,i,440,18)b.btn(8,500,464,62,e(false,'Put on the spare'),I(function()Y.wheel.lift(a)end))
else
b.bold(16,424,i,440,19)local ar=452;if a.msg then ar=b.wrap(a.msg,ar,444,24,2)end
if not a.msg or not a.last then b.wrap((a.free and e(false,'The oil has dripped. Any nut will do now.'))or(not a.last and(a.st==2 and e(false,'Undo the nuts. The number is how many turns are left. Begin with any.')or e(false,'Now tighten each one once. Begin with any.')))
or e(false,'Next but one: the good ones are ringed.'),ar,444,24,3)end
if a.st==2 then b.btn(8,548,464,56,a.free and e(false,'Dripped: take any')or a.oil>0 and e(false,'A drop of oil · once')or e(false,'The oil is gone'),I(function()if a.oil>0 and a.last then a.oil,a.free,a.msg=0,1,nil elseif a.oil>0 then b.err=e(false,'Not needed yet: begin with any.')end end))end
end
end
end,
[83]=function(g,W)
return function(q,d,c,f)if q==1 then
if d==1 then g.solid(c-5,f-24,10,5);g.path({c-20,f+4,c+20,f+4});g.shape({c-26,f-14,c-18,f-19,c+18,f-19,c+26,f-14,c+26,f+18,c-26,f+18},3)elseif d==2 then g.solid(c-14,f-20,28,6);g.solid(c-2,f-14,5,12);g.ball(c,f+4,10,2);g.box(c-26,f-2,52,12)
elseif d==3 then g.limb(c-8,f-4,3,c-24,f-22,3,2);g.ball(c,f,8,1);g.ball(c,f,20,3)elseif d==4 then for h=-2,2 do g.path({c+h*6,f-10,c+h*6,f+16})end;g.solid(c-18,f-18,36,6);g.shape({c-16,f-12,c+16,f-12,c+13,f+20,c-13,f+20},2)else g.ball(c,f-14,18,4,6);g.box(c-10,f-10,20,12);g.shape({c-20,f+2,c+20,f+2,c+14,f+20,c-14,f+20},3);g.solid(c-24,f-2,8,4)end
else
if d==1 then g.solid(c-18,f-22,8,7);g.solid(c+10,f-22,8,7);g.path({c-18,f,c-8,f});g.path({c+8,f,c+18,f});g.path({c+13,f-5,c+13,f+5});g.box(c-25,f-15,50,34)elseif d==2 then for i=0,2 do g.path({c-26,f+i,c-14,f-12+i,c-2,f+i,c+10,f+12+i,c+26,f-4+i})end;g.ball(c-25,f,4,1);g.ball(c+25,f-4,4,1)
elseif d==3 then for h=0,5 do g.path({c-15,f-12+h*5,c+15,f-9+h*5})end;g.solid(c-5,f-24,10,8);g.box(c-15,f-16,30,36)elseif d==4 then for h=-2,2 do g.solid(c+h*8-2,f-24+W(h)*3,5,9)end;g.shape({c-22,f-8,c-14,f-16,c+14,f-16,c+22,f-8,c+22,f+4,c-22,f+4},1);g.box(c-10,f+4,20,16)
else for h=-1,1 do local j=c+h*16;g.solid(j-2,f-24,4,8);g.box(j-4,f-16,8,14);g.solid(j-6,f-2,12,7);g.path({j,f+5,j,f+16,j+5,f+18})end end
end
end
end,
[84]=function(Y,e,dy,g,B,b,I,Z,ae,b_,ad,X)
return function(a,f)b.text(16,70,e(false,'Minutes left: ')..a.t,400,19)local function M(q,d)return 46+(d-1)*79,q==1 and 196 or 346 end
g.show('motor',8,116,471,448,function()for q=1,2 do for d=1,5 do local c,o=M(q,d);b_(q,d,c,o)end end
g.ball(438,196,12,1);for d=0,3 do local j=d*ad/2+0.6;g.shape(g.oval(438+Z(j)*20,196+X(j)*20,11,9,8),2)end
for d=0,2 do local n=250+d*46;for h=0,3 do g.path({412,n+8+h*8,464,n+8+h*8})end;g.box(410,n,56,40)end
g.shape({404,152,471,152,471,402,404,402},2);g.lines(404,402,67,14,3);g.box(404,402,67,14)for q=1,2 do local o=q==1 and 196 or 346;for i=0,q==1 and 5 or 1 do if q==2 or i==0 or i==5 then g.path({20,o+34+i,404,o+34+i})end end
for d=1,5 do local c=M(q,d);g.path({c,o+22,c,o+34})end end
end)local J=b.oy;b.oy=0
for q=1,2 do
b.bold(14,q==1 and 132 or 282,q==1 and e(false,'Petrol')or e(false,'Spark'),200,17)for d=1,5 do
local c,o=M(q,d)if a.pr==q and a.pk==d then for h=0,2 do b.box(c-36+h,o-30+h,72-h*2,58-h*2)end end
local l=a.s[ae(q,d)];local P=c+26
b.cut(P-13,o+24,26,26);b.box(P-13,o+24,26,26);b.box(P-12,o+25,24,24)if l==1 then b.g:polyline({P-7,o+37,P-2,o+43,P+8,o+30});b.g:polyline({P-7,o+38,P-2,o+44,P+8,o+31})elseif l==2 then for i=0,1 do b.line(P-7+i,o+30,P+7+i,o+44);b.line(P+7+i,o+30,P-7+i,o+44)end
else b.ink(P-2,o+35,5,5)end
b.text(c-38,o+54,B(dy[q][d]),76,13,true)b.hit(c-38,o-32,76,54,I(function()a.pr,a.pk=q,d end),'part '..q..d)b.hit(P-22,o+22,44,34,I(function()Y.motor.look(a,q,d)end),'look '..q..d)end
end
b.oy=J
b.wrap(a.msg or Y.motor.sign(a),424,444,25,3)
b.btn(8,512,464,62,a.pr and e(false,'Replace: ')..b.lower(B(dy[a.pr][a.pk]))..e(false,' · 8 min')or e(false,'Tap a part to replace it'),I(function()if a.pr then Y.motor.swap(a)end end))b.btn(8,582,464,68,e(false,'Start it · 2 min'),I(function()Y.motor.start(a)end))
end
end}