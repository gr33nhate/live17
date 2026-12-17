return{[1]=function(e,ai,F,H,D)
return function(a,eR)a.al=ai(a.al+eR-4,0,100);a.dz=D(0,a.dz-1)if a.al>=100 then H(0,e(false,'A hand covered yours. "Can I help you?" The car went very quiet.'));return end
if a.al>=50 and a.st>=1 and F(100)<=a.al-25 then
if a.st==3 then H(0,e(false,'He patted his pocket while the purse was in your hand. The conductor blew a whistle.'));return end
a.st,a.al=0,a.al+8;a.msg=e(false,'He patted his pocket and buttoned up. Start again.')end
a.pos=a.pos+1
if a.pos>=a.stop then a.quit=1;H(0,e(false,'His stop. He got off, and the purse went with him.'))end
end
end,
[2]=function(d6,O,e,bM,x,em,b,C,V,eY,e3)
return function(a,f)if not a.tr then O.purse.new(a,a.lv or 1)end
local t=V(e3(a),8)b.bold(16,f,e(false,'The track ahead'),200,19);b.text(190,f+2,e(false,'he gets off in ')..(a.stop-a.pos),240,17)
f=f+40
for d=0,t-1 do local h=a.pos+d;local c=12+d*57
if h<=a.stop then eY(c,f,a.tr[h]);b.text(c-2,f+54,x(em[a.tr[h]]),60,14,true)if h==a.stop then b.ink(c+4,f+70,48,3)end
else b.text(c,f+22,'?',56,20,true)end
end
b.box(10,f+6,58,48);b.box(11,f+7,56,46)
f=f+80
b.card(8,f,160,170);b.Face.who(16,f+8,1.35,{name='m'..a.who,cid=1,fem=false,age=25+a.who%45},a.al>=50 and 2 or nil)local ad,aE=196,f+6
b.box(ad,aE,268,158);b.line(ad+134,aE,ad+134,aE+158)if a.st==0 then for d=0,2 do b.ink(ad+140,aE+30+d*44,10,10)end
else b.line(ad+134,aE,ad+190,aE+60);b.line(ad+190,aE+60,ad+134,aE+158)end
b.box(ad+160,aE+92,80,46);b.ink(ad+160,aE+92,80,3)if a.st>=2 then for d=0,1 do b.ink(ad+186+d*14,aE+64,6,40)end end
if a.st>=3 then b.ink(ad+176,aE+74,48,24);b.cut(ad+196,aE+80,8,6)end
f=f+180
b.bar(f,e(false,'Suspicion'),a.al,100)local eS=O.purse.noise(a)b.text(16,f+28,e(false,'Noise of the hand now: ')..eS..e(false,' (the shaking hides ')..d6[a.tr[a.pos]]..')'..(a.dz>0 and e(false,', he looks at his watch')or''),448,17)
if a.msg then b.wrap(a.msg,f+52,444,22,2)end
f=f+96
b.btn(8,f,464,66,x(bM[a.st+1])..' · '..a.st+1 ..'/4',C(function()O.purse.work(a)end))b.btn(8,f+72,228,60,e(false,'Wait'),C(function()O.purse.wait(a)end))b.btn(244,f+72,228,60,e(false,'Distract · ')..a.ds,C(function()O.purse.talk(a)end))
end
end,
[3]=function(cM,b,ae,cA)
return function(_)local aD,av,cr={},{},b.current()for d=1,24 do
local w=cA(_*37+d,981+ae(),#cM);local L=cM[w];local K=L[9]local cU=#aD==3
if not av[w]and b.year>=(L[12]or 0)and(not K or K[1]<=K[2]and cr>=K[1]and cr<=K[2]or K[1]>K[2]and(cr>=K[1]or cr<=K[2]))and(L[10]~=nil)==cU then av[w]=true;aD[#aD+1]=L;if#aD==4 then break end end
end
if#aD<4 then for U,L in ipairs(cM)do if L[10]and cA(_+ae(),985,4)==1 then aD[#aD+1]=L;break end end end
return aD
end
end,
[4]=function(R,as,aH,e,E,b,G,bk,cR,D,ae)
return function(bX)local j,_,L=b.person,G.S(b.hero),cR(bX)if not _ or not L then return false end
if E.day==ae()then b.err=e(false,'One odd job a day. Tomorrow the board is new.');return false end
if j.energy<L[6]+6 then b.err=e(false,'Not enough energy. Get some sleep.');return false end
if as.cur and not as.cur.stars then b.screen='hands';return false end
if not bk.spend(L[5])then return false end
return R.tx(function()E.day=ae();j.energy=j.energy-L[6];j.satiety=D(0,j.satiety-5)
local bd=aH.craftLevel(j,L[8])>=45 and 3 or aH.craftLevel(j,L[8])>=15 and 2 or 1
return as.gig(L[4],{id=bX,c=_,lv=bd,dark=L[10]and 1 or nil,back='gigs'})end)end
end,
[5]=function(aH,e,J,T,E,x,b,cR,V,B)
return function(a,be)local r,j=a.gig,b.person
if J.ENDS[r.id]then return J.ENDS[r.id](a,be,r)or''end
local L=cR(r.id);if not L then return''end
E.n=E.n+1
local t=B(J.pay(r.c,L)*({0.25,0.75,1,1.35})[be+1]*(T.has('deft')and 1.25 or 1))if a.quit then t=0 end
j.cash=j.cash+t
local m=t>0 and e(false,'Paid ')..b.dollars(t)..'. 'or e(false,'Not paid. ')local aQ=({0,1,2,3})[be+1];if aQ>0 then aH.gainCraft(j,L[8],aQ);m=m..aH.craftName(L[8])..' +'..aQ..'. 'end
if be==3 then j.mood=V(100,(j.mood or 60)+6);if not L[10]then b.Politics.addFame(r.c,2);m=m..e(false,'People talk of you. ')end end
if L[10]then
local y=L[10];b.Street.name(1)local ct=T.caught(r.c,y[2]+(be==0 and 14 or be==3 and-8 or 0))if T.hit(ct)then b.EduLaw.openCase(r.c,x(y[1]),y[3],y[4],4);b.Politics.addFame(r.c,-6);m=m..e(false,'In the evening a policeman came. There will be a trial.')else m=m..e(false,'Nobody saw a thing.')end
end
b.log(e(false,'Odd job'),x(L[2])..(t>0 and': '..b.dollars(t)or'')..'.')return m
end
end,
[6]=function(d8,e,J,T,E,x,b,G,z,ae,B)
return function()local _=G.S(b.hero);local v=_ and G.Cities()[_]if not v or v.ghost then b.screen='map';return end
b.header(e(false,'Odd jobs'),G.title(v)..e(false,' · the board changes every day'))local f=b.wrap(E.day==ae()and e(false,'You have done your share today. New papers tomorrow.')or e(false,'The better you play, the better the pay. One job a day.'),72,444,22,2)+8
for U,L in ipairs(J.offers(_))do
b.card(8,f,464,114,function()J.take(L[1])end)b.bold(20,f+8,x(L[2]),330,20);b.bold(352,f+8,e(false,'up to ')..b.dollars(B(J.pay(_,L)*1.35)),112,19)b.wrapAt(x(L[3]),20,f+36,436,21,2)local l=L[5]/60;b.text(20,f+88,(l%1==0 and z(l)or z(l)..(b.ru and',5'or'.5'))..e(false,' h · energy -')..L[6]..' · '..x(d8[L[4]])..(L[10]and e(false,' · caught: ')..T.caught(_,L[10][2])..'%'or''),440,16)
f=f+119
end
b.btn(8,622,464,56,e(false,'Seasonal work'),b.go('season_work'))b.bottom(b.go('go_walk'))end
end,
[7]=function(aA,e,E,b,G,ae)
return function(at)local j,_=b.person,G.S(b.hero);local v=_ and G.Cities()[_]if not v or v.ghost then return false,e(false,'There is nobody to fight here.')end
if v.class<aA[at][4]then return false,e(false,'This town has no ring.')end
if ae()-E.last<5 then return false,e(false,'The bruises are still there. Days to the next fight: ').. 5-(ae()-E.last)..'.'end
if b.Maim and b.Maim.any(j)then return false,e(false,'The doctor at the door shook your shoulder: no ring for you.')end
if j.inj then return false,e(false,'They will not let you in with an injury.')end
if j.health<45 then return false,e(false,'The doctor at the door shakes his head: health below 45.')end
if j.energy<35 then return false,e(false,'You need at least 35 energy.')end
return true
end
end,
[8]=function(R,aH,e,J,T,E,x,b,G,bk,ae,B)
return function(at,b9)local az,K=J.can(at);local j,_=b.person,G.S(b.hero)if not az then b.err=K;return false end
b9=b9 or 0
if j.cash<b9 then b.err=e(false,'Not enough for the stake.');return false end
if not bk.spend(120)then return false end
return R.tx(function()local t,bF,c6=J.foe(at)local ez=aH.craftLevel(j,24)j.cash=j.cash-b9;j.energy=j.energy-22;E.last=ae()E.f={k=at,c=_,n=t,lv=c6,st=b9,pay=J.prize(_,at),rd=1,ex=1,hp=60+T.s(2)*5+T.s(1)*2,br=50+T.s(2)*6,ehp=B(60+c6*7),ebr=B(50+c6*6),pt=0,ept=0,cr=ez,
say=x(bF[1])..e(false,': ')..x(bF[2])..'.'}E.f.mh,E.f.mb,E.f.meh,E.f.meb=E.f.hp,E.f.br,E.f.ehp,E.f.ebr
J.think();b.screen='fight';return true
end)end
end,
[9]=function(R,dl,aA,e,J,ec,T,E,x,b,ai,F,D,V,cu,B)
return function(K)local p,j=E.f,b.person
if not p or p.over then return false end
return R.tx(function()local u=aA[p.k][3]local d=ec[K][p.m]local k,n=d[1],d[2]if K==4 and T.has('duck')and p.m~=4 then n=n*0.4;k=k+0.15 end
local a2=(T.s(1)*u[1]+T.s(3)*u[3]+T.s(2)*0.3*u[2])*0.95+p.cr/14+3
local c0=p.lv*2.15+4
if p.br<15 then a2=a2*0.6 end;if p.ebr<15 then c0=c0*0.6 end
if T.has('fist')then a2=a2*1.25 end
k,n=B(k*a2*(80+F(40))/100),B(n*c0*(80+F(40))/100*(1-(T.s(3)-5)*0.03))p.ehp,p.hp=D(0,p.ehp-k),D(0,p.hp-n);p.pt,p.ept=p.pt+k,p.ept+n
p.br=ai(p.br-dl[K],0,p.mb);p.ebr=ai(p.ebr-dl[p.m],0,p.meb)local eN=b.lower(x(cu(p)[p.m]))p.say=e(false,'You: ')..b.lower(x(cu(p)[K]))..e(false,'. He: ')..eN..'. '..(k>0 and n>0 and e(false,'Both got it: he lost ')..k..e(false,', you ')..n..'.'or k>0 and e(false,'A hit! He lost ')..k..'.'or n>0 and e(false,'You took ')..n..'.'or e(false,'The public wants its money back.'))
if p.ehp<=0 then return J.over(true,true)elseif p.hp<=0 then return J.over(false,true)end
p.ex=p.ex+1
if p.ex>5 then p.ex=1;p.rd=p.rd+1;p.br=V(p.mb,p.br+18+T.s(2)*2);p.ebr=V(p.meb,p.ebr+24);p.hp=V(p.mh,p.hp+T.s(2))if p.rd>3 then return J.over(p.pt>p.ept,false)end
p.say=p.say..e(false,' The gong. Round ')..p.rd..'.'end
J.think();return true
end)end
end,
[10]=function(cK,aH,aA,e,T,E,x,b,F,z,D,V,B)
return function(bt,c2)
local p,j=E.f,b.person
local m
p.over,p.win=true,bt
b.Politics.addFame(p.c,p.k<3 and(bt and 3 or 1)or 0)if not p.quit then aH.gainCraft(j,24,bt and 3 or 1);T.grow(p.k==2 and 1 or 3,8);T.grow(2,6);T.xp(bt and 8+p.n*4 or 5)end
local c1=B((1-p.hp/p.mh)*26*aA[p.k][5]*(T.has('nine')and 0.7 or 1))
j.health=D(6,j.health-c1)if bt then
E.w=E.w+1;E.r[p.k]=V(9,E.r[p.k]+1);local t=p.pay+p.st*2;j.cash=j.cash+t;E.won=E.won+t
j.mood=V(100,(j.mood or 60)+12)m=(c2 and e(false,'He lies there counting the lamps. ')or e(false,'The referee raised your hand. '))..e(false,'Yours: ')..b.dollars(t)..'.'
if p.n==9 and not E.ch[p.k]then E.ch[p.k]=true;if b.Past then b.Past.add((p.k==3 and e(false,'First in the cellars of the land: ')or e(false,'Champion of the country: '))..b.lower(x(aA[p.k][1]))..'.',true)end;m=m..e(false,' You are the champion!')end
else
E.l=E.l+1;if E.r[p.k]>0 and F(2)==1 then E.r[p.k]=E.r[p.k]-1 end
local t=p.k<3 and not p.quit and B(p.pay*0.3)or 0;j.cash=j.cash+t
m=(c2 and e(false,'The ceiling was closer than you thought. ')or e(false,'The referee raised the other hand. '))..(t>0 and e(false,'For courage ')..b.dollars(t)..'.'or'')
if c2 and F(100)<=20+p.n*3+(p.k==3 and 20 or 0)-(T.has('nine')and 15 or 0)and b.Body then local K=b.Body.hurt(j,({'ribs','head','arm'})[F(3)],e(false,'The fight ended before the blow did.'));if K then m=m..' '..K end end
end
if c1>0 then m=m..e(false,' Health -')..c1..'.'end
if p.k==3 then
if b.Street then b.Street.name(bt and 2 or 1)end
if T.hit(z(T.caught(p.c,8)/2))then b.EduLaw.openCase(p.c,e(false,'Illegal fights'),B(20+p.pay),8,5);m=m..e(false,' A raid! Everyone was written down, there will be a trial.')end
end
b.log(x(aA[p.k][1]),x(cK[p.n][1])..': '..(bt and e(false,'a win')or e(false,'a loss'))..'.')p.say=m
return true
end
end,
[11]=function(d4,R,b,z,D,V,B)
return function(c,f,y,cy,er,dS)local b={ink=function(k,n,u,l)dS(k,n,u,l,1)end,cut=function(k,n,u,l)dS(k,n,u,l,0)end}local i=cy==4 and-16 or cy==2 and 10 or cy==3 and-4 or 0
local ah=d4[cy]local function ax(aI,W,dA,eT,dI)
local de={}local function dF(h)if dI==1 then b.ink(h[1],f+h[3],h[2],h[4])else b.cut(h[1],f+h[3],h[2],h[4])end end
local an,cz={},{}for d=1,#aI do
local h=aI[d];local k,n={},{};an[d],cz[d]=k,n
for t=0,8 do
local v=t/8;local cT=h[2]+(h[5]-h[2])*v;local b5=h[3]+(h[6]-h[3])*v+eT;local Q=h[1]+(h[4]-h[1])*v
if b5>0 then
for q=D(W,W+2*z((cT-b5-W)/2)),V(dA,z(cT+b5)),2 do
local l=q-cT;local u=b5*b5-l*l
if u>0 then u=u^0.5;if not k[q]or Q-u<k[q]then k[q]=Q-u end;if not n[q]or Q+u>n[q]then n[q]=Q+u end end
end
end
end
end
R.V.pause(12)for q=W,dA,2 do
local m={}
for d=1,#aI do local k=an[d][q];if k then
local t=#m+1;while t>1 and m[t-1][1]>k do m[t]=m[t-1];t=t-1 end
m[t]={k,cz[d][q]}end end
local t,w=1,0
while t<=#m do
local k,n=m[t][1],m[t][2]while m[t+1]and m[t+1][1]<=n do t=t+1;n=D(n,m[t][2])end
t=t+1
local ad,u=B(y>0 and c+k or c-n),D(1,B(n-k))
w=w+1
if dI<3 then
local h=de[w]if h and h[3]+h[4]==q and math.abs(h[1]-ad)<=1 and math.abs(h[2]-u)<=2 and h[4]<8 then h[4]=h[4]+2
else if h then dF(h)end;de[w]={ad,u,q,2}end
elseif q%6==0 then local o=D(2,B(u*0.42));b.ink(y>0 and ad or ad+u-o,f+q,o,1)end
end
end
for U,h in pairs(de)do dF(h)end
end
local b_={{-6,58,13,-24,98,8},{-24,96,9,-32,136,5},{-32,138,5,-16,140,4},{8,58,14,26,94,9},{26,94,9,20,136,5},{20,138,5,38,140,4},{0,56,16,i*0.5,30,15},{i*0.5,30,15,i,6,18},{i-8,2,9,i+12,2,9},{i+2,-6,8,i*1.2+6,-20,7},{i*1.3+7,-32,15,i*1.3+11,-22,10},{i*1.3+21,-27,3,i*1.3+24,-24,3}}
local aZ={{ah[7]+i,ah[8],9,ah[9]+i-4,ah[10],7},{ah[9]+i,ah[10],11,ah[9]+i+4,ah[10],11}}local bO={{ah[1]+i,ah[2],10,ah[3]+i,ah[4],7},{ah[3]+i,ah[4],7,ah[5],ah[6],6},{ah[5],ah[6],12,ah[5]+5,ah[6],11}}if er then
ax(aZ,-20,30,2,2);ax(aZ,-20,30,0,1)ax(b_,-50,144,2,2);ax(b_,-50,144,0,1)
ax(bO,-36,32,3,2);ax(bO,-36,32,0,1)for d=0,5 do b.cut(c+(i*0.6-14+d)*y-(y<0 and 10 or 0),f+12+d*5,10,1)end
b.cut(c-16,f+48,32,3);b.cut(c+14*y-1,f+54,3,18);for d=0,3 do b.cut(c+17*y-(y<0 and 6 or 0),f+74+d*5,6,1)end
b.cut(c+B(i*1.3+15)*y-2,f-32,4,2)
for d=0,3 do b.cut(B(c+(ah[5]+2)*y)-4,B(f+ah[6]-7+d*2),7-d,1)end
else
ax(aZ,-20,30,2,1);ax(aZ,-20,30,0,2)ax(b_,-50,144,2,1);ax(b_,-50,144,0,2);ax(b_,-14,138,-1,3)b.ink(c-15,f+50,30,22)b.ink(c+B(i*1.3+15)*y-2,f-33,4,3)
local aM=c+B(i*1.3+4)*y;for d=0,11 do local u=z((225-(14-d*2)^2)^0.5);local o=d<4 and u*2-d*2 or 12-d;b.ink(y>0 and aM+2-u or aM-2+u-o,f-46+d*2,o,2)end
ax(bO,-36,32,2,1);ax(bO,-36,32,0,2);ax(bO,-36,32,-1,3)end
end
end,
[12]=function(R,cK,aA,e,J,E,x,el,b,dz,z,D,cu,B)
return function()local p=E.f
if not p then b.screen='ring';return end
if not p.over and b.Rules.gate('fight')then return end
local bF=cK[p.n]b.header(x(aA[p.k][1]),p.over and(p.win and e(false,'a win')or e(false,'a loss'))or e(false,'round ')..p.rd..e(false,' of 3 · exchange ')..p.ex..e(false,' of 5'))
b.bold(16,66,b.person.name:match('^%S+'),220,18);b.bold(244,66,x(bF[1]),224,18)local function cl(c,f,s,K,cU)b.box(c,f,220,14);local t=B(216*s/D(1,K));if cU then b.ink(c+2,f+2,t,10)else for h=0,t-2,4 do b.ink(c+2+h,f+2,2,10)end end end
cl(16,90,p.hp,p.mh,true);cl(244,90,p.ehp,p.meh,true);cl(16,108,p.br,p.mb);cl(244,108,p.ebr,p.meb)
b.text(16,124,e(false,'strength ')..p.hp..e(false,' · breath ')..p.br,220,15);b.text(244,124,e(false,'strength ')..p.ehp..e(false,' · breath ')..p.ebr,224,15)b.Pen.hall(p.k)dz(162,248,1,p.pose or 3,true);dz(318,248,-1,p.over and 3 or p.tl,false)
if b.dry then return end
if p.over then
b.wrap(p.say,424,444,27,6)b.btn(8,610,464,70,e(false,'Leave the hall'),function()R.tx(function()E.f=nil end);b.screen='ring'end);b.backFn=function()R.tx(function()E.f=nil end);b.screen='ring'end;return
end
local f=b.wrap(p.say,418,416,22,3);b.Rules.mark('fight',440,456)b.bold(16,486,e(false,'He ')..x(el[p.tl])..'.',448,18)for d,t in ipairs(cu(p))do b.btn(8+(d-1)%2*236,514+z((d-1)/2)*60,228,54,x(t),function()p.pose=d;J.act(d)end)end
b.btn(8,638,464,48,e(false,'Give up'),J.yield)
b.bottom(function()b.err=e(false,'One leaves the ring after the gong.')end)end
end,
[13]=function(e,bv,b,G,F,H,c4)
return function(a)a.ct=a.ct or{}
local t=c4(a);a.blood=a.blood-t;a.lost=a.lost+t
for d=1,#bv do if a.v[d]==2 then a.ct[d]=(a.ct[d]or 0)+1;if a.ct[d]>=3 then a.v[d]=1;a.msg=e(false,'A clamp slipped and the vessel bleeds again.')end end end
if a.sleep>0 then a.sleep=a.sleep-1;if a.sleep==0 then a.msg=e(false,'The patient opened their eyes and asked how much longer.')end end
if a.blood>0 then return end
a.blood=0
if F(10)<=4 then if b.Politics then b.Politics.addFame(G.S(b.hero)or 1,-3)end;H(0,e(false,'The heart stopped. For a long time you sat in the corridor beside the patient\'s coat.'))
else H(0,e(false,'You had to close the wound and call the senior. The patient lived; so did you, but not at once.'))end
end
end,
[14]=function(e,bv,b,F,H,cs)
return function(a)if a.st>=3 then for d=1,#bv do if a.v[d]==1 or a.v[d]==2 then b.err=e(false,'You cannot sew yet: first tie every vessel.');return end end end
a.st=a.st+1
if a.st==5 then H(a.blood>=70 and 3 or a.blood>=48 and 2 or a.blood>=25 and 1 or 0,a.blood>=25 and e(false,'The last stitch. The patient woke and asked for soup. No soup yet.')or e(false,'It is sewn up, but the patient was wheeled away on drips and the senior said nothing for a long time.'));return end
a.msg=nil
local t=({2,3,2,0})[a.st]+(a.st<4 and F(4)<a.lv and 1 or 0)for U=1,t do local bb={};for d=1,#bv do if a.v[d]==0 then bb[#bb+1]=d end end
if#bb>0 then local d=bb[F(#bb)];a.v[d]=1;a.s[d]=F(3)end end
cs(a)end
end,
[15]=function(N,g,X,Z,ac,Y)
return function(a)local c,f=240,284;local m=a.st
local k,n=({[0]=0,122,140,140,122})[m],({[0]=0,26,62,62,24})[m]local function c5(j,h)local v={};for d=0,11 do local i=d/12*2*ac;v[#v+1]=c+j*Z(i);v[#v+1]=f+h*Y(i)*(X(Z(i))>0.8 and 0.7 or 1)end;return g.soft(v,1)end
if m==2 or m==3 then
for i=-1,1,2 do for h=-1,1,2 do local aM=c+h*62
g.shape({aM-5,f+i*44,aM+5,f+i*44,aM+5,f+i*112,aM-5,f+i*112},2);g.shape({aM-15,f+i*112,aM+15,f+i*112,aM+15,f+i*119,aM-15,f+i*119},1)end end
if m==2 then
local d=a.case
if d==1 then g.shape({c-8,f+4,c+14,f-4,c+40,f+4,c+56,f+20,c+48,f+28,c+30,f+14,c+8,f+10,c-4,f+14},3,2)
elseif d==2 then g.shape({c-20,f+18,c-2,f-24,c+8,f-8,c+26,f-18,c+12,f+22},4)elseif d==3 then for h=0,4 do g.ball(c+Z(h*1.26)*13,f+Y(h*1.26)*9,2)end;g.ball(c,f,24,2,17)elseif d==4 then g.ball(c+4,f+2,17,3);else g.shape({c-26,f+6,c-14,f-18,c+12,f-20,c+28,f-2,c+18,f+18,c-10,f+20},3,2)end
end
for h=-2,2 do local Q=c+h*44;g.shape({Q-30,f+26,Q-26,f+2,Q,f-10+h%2*8,Q+26,f+4,Q+30,f+28,Q,f+38},3,2)end
for h=-1,1 do local Q=c+h*50;g.shape({Q-32,f-8,Q-24,f-34,Q+4,f-42,Q+30,f-30,Q+32,f-6,Q,f+2},3,2)end
end
if m>0 then
if m==4 then for d=-4,4 do local Q=c+d*24;g.path({Q-5,f-13,Q+5,f+13});g.path({Q+5,f-13,Q-5,f+13})end;g.path({c-110,f,c-40,f+2,c+40,f-2,c+110,f})end
g.shape(c5(k,n),m==1 and 4 or m==4 and 2 or 1)g.shape(c5(k+7,n+7),2);g.shape(c5(k+16,n+15),4)else for d=0,11 do local A=c-118+d*21;g.path({A,f+Y(d*0.6)*2,A+11,f+Y(d*0.6+0.3)*2})end end
for i=-1,1,2 do g.path({c+i*30,f-104,c+i*80,f-98,c+i*128,f-80,c+i*164,f-50});g.path({c+i*150,f+70,c+i*176,f+40,c+i*186,f+8})end
g.shape(g.oval(c,f,208,122,26),2)for d=0,43 do local i=d/44*2*ac;local q=1.06+d%3*0.07;g.path({c+Z(i)*212,f+Y(i)*126,c+Z(i+0.04)*212*q,f+Y(i+0.04)*126*(q+0.03)})end
g.mark(g.oval(c,f,216,129,26))N.hatch(8,152,472,152,472,418,8,418,12);g.box(8,152,463,266)
end
end,
[16]=function(aY,O,e,g,bv,bM,x,b,C,ew,Z,z,c4,V,cs,eU,ac,B,Y)
return function(a,f)b.bar(f-4,e(false,'Strength'),a.blood,100);b.bar(f+26,e(false,'Sleeps, moves'),a.sleep,20)local I=b.oy
g.show('cut'..a.st..a.case,8,152,471,418,function()eU(a)end)b.oy=0
for d,m in ipairs(bv)do if a.v[d]>0 then
local c,o=240+m[1],284+m[2]for h=-20,20,2 do local u=B((1-(h/22)^2)^0.5*27);b.cut(c-u,o+h,u*2,2)end
for h=0,4 do b.g:polyline({c-25,o-7+h,c-8,o-3+h,c+6,o-1+h,c+25,o+5+h})end
for h=0,2 do b.g:polyline({c-4,o-2+h,c+4,o-11+h,c+12,o-15+h});b.g:polyline({c+4,o+2+h,c-3,o+10+h,c-10,o+13+h})end
if a.v[d]==1 then
for h=0,1 do local j={};for i=0,24 do j[#j+1]=B(c+Z(i*ac/12)*(29+h));j[#j+1]=B(o+Y(i*ac/12)*(22+h))end;b.g:polyline(j)end
for h=1,a.s[d]do local k=c+(h-(a.s[d]+1)/2)*15;b.cut(k-7,o+23,14,20);for q=0,7 do local u=q<5 and 2+q*2 or 14-q;b.ink(k-z(u/2),o+25+q*2,u,2)end end
elseif a.v[d]==2 then
for h=0,2 do b.line(c-12+h,o-26,c+5+h,o+10);b.line(c+12+h,o-26,c-5+h,o+10)end
for i=-1,1,2 do local j={};for q=0,8 do j[#j+1]=B(c+i*15+Z(q*0.7854)*7);j[#j+1]=B(o-32+Y(q*0.7854)*7)end;b.g:polyline(j)end
else for h=-2,2 do b.line(c+h*2-2,o-9,c+h*2+2,o+9)end end
if a.v[d]<3 then b.hit(c-34,o-30,68,62,C(function()O.cut.tap(a,d)end),'vessel '..d)end
end end
b.oy=I
f=408
local t=c4(a)b.wrap((a.msg and a.msg..' 'or'')..(t>0 and e(false,'Lost each move: ')..t..'. 'or'')..e(false,'Free clamps: ')..ew(a)..'.',f,412,22,2)
local m=bM[a.st+1]b.btn(8,462,464,66,a.st+1 ..e(false,' of 5. ')..x(m)..(a.st==2 and x(aY[a.case])or''),C(function()O.cut.step(a)end))b.btn(8,536,228,60,e(false,'Drip · ')..a.drip,C(function()if a.drip>0 then a.drip=a.drip-1;a.blood=V(100,a.blood+20);a.msg=e(false,'The cheeks grew pink.');cs(a)else b.err=e(false,'No drips left.')end end))
b.btn(244,536,228,60,e(false,'Ether · ')..a.ether,C(function()if a.ether>0 then a.ether=a.ether-1;a.sleep=V(20,a.sleep+5);a.blood=a.blood-4;a.msg=e(false,'Even breath, a fainter pulse.');cs(a)else b.err=e(false,'The ether has run out.')end end))
b.text(16,604,e(false,'Drip: strength +20. Ether: sleep +5 moves, strength -4.'),448,17)end
end,
[17]=function(e,ci,g,x,b,C,H,z,D,eV,B)
return function(a,f)b.text(16,f-4,e(false,'Notes: ')..a.n..e(false,' of ')..a.last..e(false,' · mistakes ')..a.bad..e(false,' of 4'),400,19)
g.show('piano',8,114,471,380,eV)local I=b.oy;b.oy=0
local aa=a.look and a.q or a.put;local t=a.look and a.n or#a.put
local ad,b2
for d=1,t do
local c,o=54+(aa[d]-1)*93,152+z((d-1)*190/D(1,a.n-1))if ad then local y=D(1,((c-ad)^2+(o-b2)^2)^0.5);local k,n=(c-ad)/y,(o-b2)/y;for h=18,y-22,9 do b.line(ad+k*h,b2+n*h,ad+k*(h+4),b2+n*(h+4))end end
for h=-15,15 do local u=B((1-(h/16)^2)^0.5*16);b.ink(c-u,o+h,u*2,1)end
for h=-11,11 do local u=B((1-(h/12)^2)^0.5*12);b.cut(c-u,o+h,u*2,1)end
b.bold(c-15,o-12,tostring(d),30,20,true)ad,b2=c,o
end
b.oy=I
f=362
for d=1,5 do local c=8+(d-1)*93
b.box(c,f,92,178);b.box(c+1,f+1,90,176);if d>1 and d~=4 then b.ink(c-23,f,45,96)end
b.bold(c,f+140,x(ci[d]),92,21,true)if not a.look then b.hit(c,f,92,178,C(function()local w=#a.put+1
if a.q[w]~=d then
a.bad=a.bad+1;a.put,a.look={},1;a.note=e(false,'Wrong one: after number ')..w-1 ..e(false,' comes ')..x(ci[a.q[w]])..'.'
if a.bad>3 then H(0,e(false,'The public clapped before you had finished. Out of politeness.'))end
return
end
a.put[w]=d;a.note=nil
if w==a.n then
if a.n==a.last then local i=a.bad+a.peek;H(i==0 and 3 or i<=2 and 2 or 1,i<=2 and e(false,'The last note still hangs under the ceiling and listeners stand in the doorway.')or e(false,'The melody did not know itself at once. But it did.'))
else a.n,a.put,a.look,a.note=a.n+1,{},1,e(false,'Right! Now one note longer.')end
end
end),e(false,'key ')..d)end
end
b.text(16,546,a.note or a.look and e(false,'Remember the order by the numbers.')or e(false,'Notes played: ')..#a.put..e(false,' of ')..a.n,448,19)
if a.look then b.btn(8,578,464,70,e(false,'I have it, I play'),C(function()a.look,a.note=nil,nil end))else b.btn(8,578,464,70,e(false,'Look once more'),C(function()a.look,a.put,a.peek=1,{},a.peek+1 end))end
end
end,
[18]=function(bR,cW,F,cq)
return function(a,bd)
local cz,aa=cW(),{}local bF=cW()for d=1,bd+3 do local j=bF[d]for U=1,30 do
local v=F(6);if v>2 and F(2)==1 then v=F(2)end
local u={j,v,v<=2 and(j+F(5)-1)%6+1 or nil}local dZ;for U,h in ipairs(aa)do if h[2]<=2 and h[3]==j and h[1]==u[3]then dZ=true end end
if not dZ and cq(cz,u)then aa[#aa+1]=u;break end
end
end
a.w,a.n,a.seed=aa,0,F(900)for U=1,60 do a.at=cW();if bR(a.at,aa)<=#aa-3 then break end end
end
end,
[19]=function(e,bR,H)
return function(a,d)if not a.pick then a.pick=d;return end
if a.pick==d then a.pick=nil;return end
a.at[d],a.at[a.pick]=a.at[a.pick],a.at[d];a.pick=nil;a.n=a.n+1
if bR(a.at,a.w)==#a.w then H(a.n<=5 and 3 or a.n<=9 and 2 or 1,e(false,'Everyone is seated and smiles at each other. Nobody looked away in the photograph.'))elseif a.n>=11 then H(0,e(false,'The guests got tired of changing seats and went to stand in the corridor. They are happy there.'))end
end
end,
[20]=function(O,cL,e,x,b,C,bR,H,z,cq,D)
return function(a,f)b.text(16,f-4,e(false,'Window'),90,18);b.text(110,f-4,e(false,'Moves: ')..a.n..e(false,' of 11'),220,18,true);b.text(340,f-4,e(false,'Door'),88,18,true)f=f+28
for d=1,6 do
b.pause(3)local j=a.at[d];local c,o=8+(d-1)%3*156,f+z((d-1)/3)*162
local cH,az=false,true
for U,u in ipairs(a.w)do if u[1]==j then cH=true;if not cq(a.at,u)then az=false end end end
b.card(c,o,152,156);if a.pick==d then for h=2,5 do b.box(c+h,o+h,152-h*2,156-h*2)end end
b.Face.coarse=true;b.Face.who(c+30,o+12,0.951,{name='guest '..a.seed..' '..j,fem=j%2==0,age=20+(a.seed+j*37)%50,craftId=11},cH and(az and 1 or 2)or nil);b.Face.coarse=nil
b.cut(c+6,o+124,140,26);b.bold(c+6,o+125,x(cL[j]),140,19,true)b.hit(c,o,152,156,C(function()O.quiz.swap(a,d)end),'seat '..d)end
f=f+332
local eo={{false,'next to: '},{false,'not next to: '},{false,'in the front row'},{false,'in the back row'},{false,'by the window'},{false,'by the door'}}
for d,u in ipairs(a.w)do
local o=f+(d-1)*27;b.box(18,o+3,16,16);if cq(a.at,u)then b.ink(20,o+5,12,12)end
b.text(44,o,x(cL[u[1]])..': '..x(eo[u[2]])..(u[3]and x(cL[u[3]])or''),420,19)end
f=f+#a.w*27+8
b.btn(8,D(f,600),464,54,e(false,'Let them sit like this'),C(function()local an=#a.w-bR(a.at,a.w);H(an==1 and 1 or 0,an==1 and e(false,'One guest sighed all evening. The rest were content.')or e(false,'In half an hour they all changed seats by themselves, loudly.'))end))
end
end,
[21]=function(e,b,H)
return function(a,t)local d=a.on
if a.s[d]==a.a[d]then b.err=e(false,'This pin is set. Choose another.');return end
a.s[d]=a.s[d]+t;a.left=a.left-1
local aL=true
if a.s[d]>a.a[d]then a.s[d]=0;a.left=a.left-1;a.msg=e(false,'Too hard: the pin fell and it was heard.')elseif a.s[d]==a.a[d]then a.msg=e(false,'Click! The pin is set.')else a.msg=nil end
for h=1,#a.a do if a.s[h]~=a.a[h]then aL=false end end
if aL then H(a.left>=3 and 3 or a.left>=1 and 2 or 1,e(false,'A click, quiet and polite. It is open.'));return end
if a.left<=0 then H(0,e(false,'A light came on behind the door. The pick stayed in the lock, you in the lane.'));return end
if a.s[d]==a.a[d]then for h=1,#a.a do if a.s[h]~=a.a[h]then a.on=h;break end end end
end
end,
[22]=function(O,e,T,g,x,b,C,et,H,z,D,B)
return function(a,f)local t=#a.a;local u=z(400/t)b.text(16,f-4,e(false,'Moves left: ')..a.left,400,20)g.show('lock'..t,8,114,471,404,function()et(t)end)
local I=b.oy;b.oy=0
for d=1,t do
local c=40+z((d-0.5)*u);local az=a.s[d]==a.a[d]local eP=346-z(a.s[d]*110/(az and a.a[d]or D(a.a[d]+1,10)))local W=eP-46
local j,cZ={},false
for h=0,7 do local o=142+(W-144)*h/7;j[#j+1]=c+(cZ and 13 or-13);j[#j+1]=B(o);cZ=not cZ end;b.g:polyline(j)
if az then b.ink(c-15,W,30,360-W);b.cut(c-15,234,30,2)else b.cut(c-15,W,30,360-W);for h=0,1 do b.box(c-15+h,W+h,30-h*2,360-W-h*2)end;for h=W+8,352,8 do b.line(c+2,h,c+12,h)end end
if a.on==d and not az then b.g:polyline({c-8,372,c,364,c+8,372,c-8,372});b.ink(c-2,370,4,12)end
b.hit(c-34,110,68,262,C(function()a.on=d end),'pin '..d)end
for h=0,1 do for c=24,452,12 do b.line(c,234+h,c+7,234+h)end end
b.oy=I
for d=1,t do local c=40+z((d-0.5)*u);if a.on==d then b.box(c-40,394,80,30)end;b.bold(c-42,398,O.lock.word(a,d),84,18,true)end
b.wrap(a.msg or(T.has('eye')or T.s(6)>=7)and a.a[a.on]>a.s[a.on]and e(false,'Your fingers tell you: left to go ')..(a.a[a.on]-a.s[a.on])..'.'or e(false,'The dashed line: lift the pin up to it.'),434,444,22,2)
for d,v in ipairs({{false,'Gently · 1'},{false,'Evenly · 2'},{false,'Hard · 3'}})do b.btn(8+(d-1)*156,486,152,76,x(v),C(function()O.lock.push(a,d)end))end
b.btn(8,572,464,56,e(false,'Give up'),C(function()a.quit=1;H(0,e(false,'The lock kept its opinion.'))end))
end
end,
[23]=function(e,a7,eq,F,H,D)
return function(a,d)if a.t[d]then return end
local y=eq(d,a.a);a.left=a.left-1
if y==0 then
a.i=a.i+1;a.t={};a.msg=a.i<=3 and e(false,'Click! The dial turns the other way. Find the next number.')
if a.i>3 then a.open=1;a.left=D(1,a.left);a.msg=e(false,'The door opened. Be quick while the watchman is far.')else a.a=(a.a+2+F(a7-5))%a7+1 end
if a.i<=3 and a.left<=0 then a.msg=nil;H(0,e(false,'The click was heard: the watchman came out before the last number was found.'))end
return
end
a.t[d]=y==1 and 3 or y<=3 and 2 or y<=5 and 1 or 4
a.msg=({e(false,'Dull, rather far.'),e(false,'Clear. Somewhere near.'),e(false,'It rings! Right beside.'),e(false,'Silence.')})[a.t[d]]
if a.left<=0 then a.msg=nil;H(0,e(false,'The watchman came to see who turns the dial so patiently.'))end
end
end,
[24]=function(g,a7,Z,z,ac,Y)
return function(da)local c,f=240,294
if da then
for d=6-da,5 do local k,n=176+d%3*62,372-z(d/3)*66;g.path({k-8,n-14,k+8,n-14});g.shape({k-22,n+20,k-26,n,k-14,n-20,k-8,n-28,k+8,n-28,k+14,n-20,k+26,n,k+22,n+20},d%2==0 and 3 or 2,1)end
g.lines(128,396,220,24,3);g.box(124,150,228,272)
g.ball(420,284,10,1,26);g.shape({360,128,452,150,452,424,360,444},4);g.box(112,138,252,296)else
g.ball(c,f,12,1);for d=0,3 do local k=d*ac/2+0.4;g.limb(c,f,5,c+Z(k)*46,f+Y(k)*46,4,2);end
g.ball(c,f,56,3);g.ball(c,f,62,2)for d=1,a7 do local k=(d-1)/a7*2*ac-ac/2;g.path({c+Z(k)*64,f+Y(k)*64,c+Z(k)*76,f+Y(k)*76})end
g.ball(c,f,80,2);g.ball(c,f,148,2)for d=0,3 do g.ball(d%2==0 and 60 or 420,d<2 and 142 or 446,8,3)end
end
if not da then g.slope(36,124,408,340,9)end
g.box(36,124,408,340);g.box(28,116,424,354)end
end,
[25]=function(dk,O,e,g,a7,b,C,Z,H,ac,B,Y,d_)
return function(a,f)local I=b.oy
if a.open then
b.bold(16,f-4,e(false,'Bags taken: ')..a.bags..e(false,' of ')..dk,400,20)
g.show('vault'..a.bags,8,114,471,472,function()d_(dk-a.bags)end)b.wrap(a.msg or e(false,'Moves until the watchman comes: ')..a.left..'.',462,444,24,2)b.btn(8,516,464,70,e(false,'Take a bag · moves left ')..a.left,C(O.safe.take))
b.btn(8,594,464,60,e(false,'Enough, we leave'),C(function()H(a.bags>=4 and 3 or a.bags>=2 and 2 or a.bags==1 and 1 or 0,a.bags>0 and e(false,'You closed the door behind you. In the morning the cashier long wondered what was wrong.')or e(false,'Opened, looked and closed. An excursion.'))end))
return
end
b.text(16,f-4,e(false,'Number ')..a.i..e(false,' of 3 · tries ')..a.left,400,20)g.show('safe',8,114,471,472,function()d_()end)b.oy=0
for d=1,a7 do
local k=(d-1)/a7*2*ac-ac/2;local c,o=B(240+Z(k)*114),B(294+Y(k)*114)
local v=a.t[d]if v then
b.cut(c-17,o-15,34,30)if v==4 then b.ink(c-3,o-3,6,6)else for h=1,v do for i=0,1 do local j={};for q=-3,3 do j[#j+1]=B(c-12+Z(q*0.3)*(h*8+i));j[#j+1]=B(o+Y(q*0.3)*(h*8+i))end;b.g:polyline(j)end end;b.ink(c-14,o-2,4,4)end
else b.text(c-18,o-10,tostring(d*5),36,18,true)end
b.hit(c-21,o-21,42,42,C(function()O.safe.listen(a,d)end),'mark '..d)end
b.oy=I
b.wrap(a.msg or e(false,'Put your ear to it and turn: tap any mark.'),462,444,24,2)b.btn(8,594,464,60,e(false,'Leave while it is quiet'),C(function()a.quit=1;H(0,e(false,'The safe kept the money.'))end))
end
end,
[26]=function(e,T,cO,b,ai,H,b6)
return function(a)if a.n>=cO and not a.stars then b.err=nil;H(0,e(false,'"Closing time!" The owner stood at the door, and nobody passes him with full pockets. You put it all back.'));return end
local s,c,f=b6(a)if a.y==6 or not(s[a.x*10+a.y]or c==a.x and f==a.y)then return end
if T.hit(ai(6+(T.s(3)-5)*4+(T.has('soft')and 12 or 0),0,40))then b.err=e(false,'He looked straight at you and thought of taxes.');return end
a.seen=a.seen+1;b.err=e(false,'"Looking for something?" You study the soap.')if a.seen>=2 then b.err=nil;H(0,e(false,'"And now the pockets, please." The shop closed for stock-taking with you inside.'))end
end
end,
[27]=function(e,x,dv,b,X,H,b6,df,dg,cG)
return function(a,k,n)if X(k-a.x)+X(n-a.y)~=1 or cG(a,k,n)then return end
local U,bC,aP=b6(a)if bC==k and aP==n then b.err=e(false,'The owner stands there. Better not push.');return end
a.x,a.y,a.n=k,n,a.n+1
local af=k*10+n;local d=a.g[af]if d then a.g[af]=nil;a.bag=a.bag+1;a.sum=a.sum+dv[d][2];b.err=e(false,'In your pocket now: ')..x(dv[d][1])..'.'end
if n==6 and a.bag>0 then b.err=nil;H(a.sum>=9 and a.seen==0 and 3 or a.sum>=5 and 2 or 1,e(false,'The bell on the door rang, you held the door for a lady. Out.'));return end
dg(a);df(a)end
end,
[28]=function(N,g)
return function(d,A,s)local c,f=N.P(A,s,13)if d==1 then g.ball(c-2,f-4,1.4);g.ball(c+5,f-3,1.2);g.shape({c-11,f,c+10,f,c+10,f-8,c-11,f-1},2)elseif d==2 then g.lines(c-6,f-11,12,5,2);g.box(c-7,f-16,14,16);g.solid(c-8,f-18,16,2)
elseif d==3 then g.path({c,f-11,c,f-16,c,f-11,c+4,f-10});g.ball(c,f-11,7,2);g.shape({c-11,f,c-10,f-14,c,f-23,c+10,f-14,c+11,f},1)else g.ball(c,f-6,2);g.shape({c-12,f-9,c-9,f-16,c+9,f-16,c+12,f-9},4);g.box(c-12,f-9,24,9)end
N.flat(A-0.27,s-0.27,A+0.27,s+0.27,13,0);N.walls(A-0.27,s-0.27,A+0.27,s+0.27,0,13,{dark=3})
end
end,
[29]=function(O,N,e,dq,g,cO,b,X,C,H,z,D,b6,e4,df,dg,fc,cG)
return function(a,f)local e2,bC,aP,a8,a9=b6(a)
b.text(16,f-4,e(false,'Things in pocket: ')..a.bag..e(false,' · seen ')..a.seen..e(false,' of 2'),410,18)b.bold(16,f+20,a.blind>0 and e(false,'The owner looks for the coin, moves: ')..a.blind or e(false,'The owner will ')..({e(false,'walk on.'),e(false,'stand still.'),e(false,'turn round!')})[a.nx],410,19)
local af='shop'..a.m..a.x..a.y..':'..a.o..a.d..a.blind..a.seen;for d in pairs(a.g)do af=af..','..d end
g.show('shop'..a.n..':'..#af..af:sub(1,22),4,134,475,492,function()local am={}for n=1,6 do for k=1,6 do local ev=dq[a.m][n]:sub(k,k)local bX=k*10+n
if k==a.x and n==a.y then am[#am+1]={k+n+0.2,1,k,n}end
if k==bC and n==aP then am[#am+1]={k+n+0.1,2,k,n}end
if n<6 and ev=='#'then am[#am+1]={k+n,3,k,n}elseif a.g[bX]then am[#am+1]={k+n,4,k,n,a.g[bX]}end
end end
table.sort(am,function(j,h)if j[1]~=h[1]then return j[1]>h[1]end;return j[3]>h[3]end)
for U,v in ipairs(am)do
local A,s=v[3]-0.5,v[4]-0.5;local c,r=N.P(A,s,0)if v[2]==1 then g.man(c,r+5,50,{coat=1,hat='cap'})elseif v[2]==2 then g.man(c,r+5,54,{coat=2,legs=1,belt=true,face=(a8-a9)<0 and-1 or 1,back=a8+a9<0,arms={22,60,-14,46}})elseif v[2]==3 then
for h=0,2 do N.round(A-0.28+h*0.28,s-0.1+h%2*0.2,5,h%2==0 and 4 or 3,34,44+h%2*5)end
N.flat(A-0.44,s-0.4,A+0.44,s+0.4,34,0)for h=1,2 do N.line({A-0.44,s+0.4,h*11,A+0.44,s+0.4,h*11});for i=0,4 do local k,n=N.P(A-0.36+i*0.18,s+0.4,h*11);g.box(k-2,n-6-i%2*2,4,5+i%2*2)end end
N.walls(A-0.44,s-0.4,A+0.44,s+0.4,0,34,{dark=3})else fc(v[5],A,s)end
end
for d in pairs(e2)do e4(z(d/10)-1,d%10-1)end
local y=dq[a.m][6]:find('D');N.line({y-0.85,5.15,0,y-0.15,5.15,0,y-0.15,5.85,0,y-0.85,5.85,0,y-0.85,5.15,0});for h=1,4 do N.line({y-0.85+h*0.14,5.2,0,y-0.85+h*0.14,5.8,0})end
N.line({y-1,5,0,y-1,6,0,y,6,0,y,5,0})for h=0,2 do local k,n=N.P(1+h*1.8,0,26);local i,p=N.P(2.2+h*1.8,0,26);for q=0,4 do local m,o=k+(i-k)*(q+0.5)/5,n+(p-n)*(q+0.5)/5;g.box(m-3,o-9-q%2*3,6,9+q%2*3)end;g.path({k,n,i,p});g.path({k,n+2,i,p+2})end
for h=0,1 do local k,n=N.P(0,1+h*2.2,20);local i,p=N.P(0,2.3+h*2.2,20);g.path({k,n,i,p,i,p-30,k,n-30,k,n,(k+i)/2,(n+p)/2,(k+i)/2,(n+p)/2-30});g.path({k,n-15,i,p-15})end
g.board(6,5,62)end,{38,23,240,206})local I=b.oy;b.oy=0
for d=1,4 do local k,n=a.x+({1,-1,0,0})[d],a.y+({0,0,1,-1})[d]
if not cG(a,k,n)then local c,o=240+(k-n)*38,206+(k+n-1)*23;b.hit(c-37,o-22,74,44,function(j,h)if j then local m,v=(j-240)/38,(h-206)/23;local i,p=z((m+v)/2)+1,z((v-m)/2)+1;if X(i-a.x)+X(p-a.y)==1 and not cG(a,i,p)then k,n=i,p end end
C(function()O.shelf.go(a,k,n)end)()
end,k..':'..n);if not(k==bC and n==aP)then b.g:polyline({c-30,o,c,o-18,c+30,o,c,o+18,c-30,o})end end
end
b.oy=I
b.text(16,480,e(false,'Diamonds show where you may step. Moves until closing: ')..D(0,cO-a.n),448,17)
b.btn(8,506,228,62,e(false,'Wait'),C(function()a.n=a.n+1;dg(a);df(a)end))b.btn(244,506,228,62,e(false,'Toss a coin · ')..a.coin,C(function()if a.coin>0 then a.coin,a.blind,a.n=a.coin-1,3,a.n+1;b.err=e(false,'The coin rolled under a counter. The owner went to listen to it.')else b.err=e(false,'No coins left.')end end))
b.btn(8,576,464,56,e(false,'Put it all back and leave'),C(function()a.quit=1;H(0,e(false,'You put everything back and bought matches.'))end))end
end,
[30]=function(ce,b,Z,ac,B,Y)
return function(c,f,d,q)local I=b.oy
if d>=6 then local u,l=B(q*1.5),B(q*0.85);b.cut(c-u,f-l,u*2,l*2);b.box(c-u,f-l,u*2,l*2);b.box(c-u+4,f-l+4,u*2-8,l*2-8)
if q>16 then for i=-1,1,2 do for h=0,5 do b.line(c+i*(u-8)-3,f-l+10+h*4,c+i*(u-8)+3,f-l+8+h*4)end end end
b.bold(c-u,f-(q>16 and 13 or 9),ce[d][1],u*2,q>16 and 22 or 15,true);return end
for h=0,1 do local j={};for k=0,20 do j[#j+1]=B(c+Z(k*0.31416)*(q-h));j[#j+1]=B(f+Y(k*0.31416)*(q-h)+I)end;b.g:polyline(j)end
if q>16 then
local j={};for k=0,35 do local i=k*ac/18*1;local m=k%2==0 and q-4 or q-1;j[#j+1]=B(c+Z(i)*m);j[#j+1]=B(f+Y(i)*m+I)end;b.g:polyline(j)end
b.bold(c-q,f-(q>16 and 12 or 8),ce[d][1],q*2,q>16 and 21 or 15,true)end
end,
[31]=function(ce,as,e,g,x,b,C,dC,ey,z)
return function(a,f)local d5={1,5,10,25,50,100,200}local function c7(t)return'$'..t//100 ..'.'..(t%100<10 and'0'or'')..t%100 end
local h=a.q[a.i];local ao,t=0,#a.put
for U,d in ipairs(a.put)do ao=ao+d5[d]end
g.show('till',8,92,471,362,ey)local I=b.oy;b.oy=0
b.Face.who(22,112,1.1,{name='buyer'..h[3],fem=h[3]==1 or h[3]==5,age=({45,12,33,74,38})[h[3]],craftId=9},a.bad>0 and 2 or nil)b.text(146,100,x(as.BUYER[h[3]]),224,17)b.text(146,130,e(false,'Price ')..c7(h[1]),220,21);b.text(146,158,e(false,'Given ')..c7(h[2]),220,21)
b.text(16,254,e(false,'On the counter ')..c7(ao),330,19)for d,w in ipairs(a.put)do dC(30+(d-1)%14*32,304,w,w>=6 and 11 or 10+w)end
b.oy=I
f=352
for d=1,7 do local c,o=8+(d-1)%4*117,f+z((d-1)/4)*88;dC(c+56,o+40,d,d>=6 and 34 or 25+d*3);b.hit(c,o,112,82,C(function()if#a.put<14 then a.put[#a.put+1]=d end end),ce[d][1]..(d<6 and e(false,'c')or''))end
b.btn(359,f+92,113,74,e(false,'Undo'),C(function()a.put[#a.put]=nil end))b.btn(8,f+182,464,66,e(false,'Give the change'),C(function()as.change(a,ao,t)end))if a.note then b.text(16,f+252,a.note,448,17,true)else b.text(16,f+252,e(false,'Buyer ')..a.i..e(false,' of 3'),448,17,true)end
end
end,
[32]=function(g,z,B)
return function(c,f,m,d,q)local K=m/2;local Q,r=c+K,f+m-10
if d==1 then for h=0,4 do g.tree(B(Q+({-18,14,-2,-26,26})[h+1]*m/84),B(r-({0,3,14,22,26})[h+1]*m/84),B((34+(q+h)%3*4)*m/84),(q+h)%3>0)end
elseif d==2 then g.tree(B(c+m*0.82),B(f+m*0.62),B(m*0.3));g.water(Q,f+K+4,m*0.38,m*0.24)
elseif d==3 then g.house(Q-m*0.06,r,m*0.42);if q%2==0 then g.tree(B(c+m*0.86),B(r),B(m*0.34))end;if m>70 then g.house(Q+m*0.08,r-m*0.36,m*0.3)end
elseif d==4 then g.hill(Q-8,r,m*0.34,m*0.3);g.hill(Q+m*0.14,r-m*0.22,m*0.28,m*0.26)
elseif d==5 then for h=0,5 do g.wheat(c+m*(0.22+h%3*0.28),f+m*(0.46+z(h/3)*0.42))end
else for h=0,2 do local k,n=c+m*(0.25+h*0.24),f+m*(0.4+(h+q)%3*0.2);g.path({k-6,n,k-3,n-7,k,n,k+3,n-8,k+6,n})end end
end
end,
[33]=function(as,ch,e,g,b,C,F,z,eJ)
return function(a,f)local m=z(460/a.w);local ar,W=240-z(m*a.w/2),118
local fd=a.gig==nil and ch.current and(ch.current.roleId==61 or ch.current.roleId==62 or ch.current.roleId==63)a.seed=a.seed or a.x*7+a.y*3+F(50)b.text(16,f-4,e(false,'Tries left: ')..a.left,410,20)g.show('seek'..a.w..':'..a.seed,4,W-2,475,W+a.w*m+2,function()
for n=a.w,1,-1 do for k=1,a.w do local q=(k*11+n*17+k*n*5+a.seed)%12
local d=fd and(q<7 and 3 or q<10 and 1 or 2)or({1,4,5,3,6,1,5,2,4,6,3,1})[q+1]eJ(ar+(k-1)*m,W+(n-1)*m,m,d,q)end end
for d=0,a.w do for h=0,a.w*4-1 do g.path({ar+d*m,W+h*m/4+3,ar+d*m,W+h*m/4+11});g.path({ar+h*m/4+3,W+d*m,ar+h*m/4+11,W+d*m})end end
end)local I=b.oy;b.oy=0
for n=1,a.w do for k=1,a.w do
local c,o=ar+(k-1)*m,W+(n-1)*m;local d=k*10+n;local s=a.t[d]if s then local K=c+z(m/2);local l=o+z(m/2)-24;b.cut(K-22,l-4,44,52);b.box(K-20,l,40,34);b.box(K-18,l+2,36,30);b.ink(K-2,l+34,4,14);b.bold(K-20,l+5,s>=4 and'4+'or tostring(s),40,23,true)
else b.hit(c,o,m,m,C(function()as.dig(a,k,n)end),k..':'..n)end
end end
b.oy=I
local M=W-18+a.w*m+12
b.wrap(a.n==0 and e(false,'Start near the middle: that rules out more.')or e(false,'The number on a board: that many steps to the find.'),M,444,22,2)
end
end,
[34]=function(aq,aj)
return function(i)local h,aL,d={{i.x,i.y,i.t,i.up or 0,0}},{},1
while h[d]do
local m=h[d];d=d+1
for y=1,6 do
local c,f,A=m[1]+({1,-1,0,0,0,0})[y],m[2]+({0,0,1,-1,0,0})[y],0
if y==6 then A=m[4]+1 end
if c>=1 and c<=aj and f>=1 and f<=aj and(y<6 or c==i.gx and f==1)and m[3]+1<=30 then
if A==2 then return m[5]+1 end
local af=((m[3]+1)*100+c*10+f)*2+A
if not aL[af]and not aq.seen(i,c,f,m[3]+1)then aL[af]=true;h[#h+1]={c,f,m[3]+1,A,m[5]+1}end
end
end
end
end
end,
[35]=function(R,aq,e,aj,b,X)
return function(c,f,cS)local i=b.Prison.e
if not i or i.over then return false end
if not cS and(X(c-i.x)+X(f-i.y)>1 or c<1 or c>aj or f<1 or f>aj)then return false end
if cS and not(i.x==i.gx and i.y==1)then b.err=e(false,'First reach the rope at the wall.');return false end
return R.tx(function()local eL=aq.guard(i,i.t)
local bC,aP=i.x,i.y
i.t=i.t+1;i.x,i.y=c,f;i.say=nil
if cS then i.up=(i.up or 0)+1 else i.up=nil end
if i.up==2 then i.over,i.win=true,true;i.say=e(false,'The barbed wire kept a sleeve to remember you by. On the far side it smelled of a river and of somebody\'s supper.');return true end
local m=aq.seen(i,c,f,i.t)local r=aq.guard(i,i.t)if aP==i.gr and f==aP and c==eL and r==bC then m=3 end
if m then
if i.left>0 then i.left=i.left-1;i.up=nil;i.say=m==3 and e(false,'The guard stopped, listened and sneezed. Lucky. Not twice.')or e(false,'The beam passed over you. You became a post and were believed. Not twice.')
else i.over=true;i.say=m==3 and e(false,'"Going somewhere?" The guard sounded almost sorry.')or e(false,'The beam stopped, came back and stayed. The siren began to howl.')end
elseif i.t>=30 then i.over=true;i.say=e(false,'The sky turned grey, the bell rang for morning. You were counted in the middle of the yard.')end
return true
end)end
end,
[36]=function(aq,N,aj,g,X)
return function(i)local am={}local eK,eM,eH=aq.guard(i,i.t)for f=1,aj do for c=1,aj do
if c==i.x and f==i.y and not(i.over and i.win)then am[#am+1]={c+f+0.2,1,c,f}end
if c==eK and f==eM then am[#am+1]={c+f+0.1,2,c,f}end
if i.box[c*10+f]then am[#am+1]={c+f+(0.3),3,c,f}end
end end
table.sort(am,function(j,h)if j[1]~=h[1]then return j[1]>h[1]end;return j[3]>h[3]end)for U,v in ipairs(am)do
local A,s=v[3]-0.5,v[4]-0.5;local c,r=N.P(A,s,0)if v[2]==1 then g.man(c,r-(i.up==1 and 26 or-4)-(i.box[v[3]*10+v[4]]and 4 or 0),42,{coat=4,legs=4,hat='cap',back=true,arms=i.up and{8,100,-8,92}or nil})
elseif v[2]==2 then local y=eH;g.man(c,r+4,48,{coat=1,hat='helm',face=y,belt=true,arms={14,60,-14,46},hold=function(P,S)g.limb(P(16*y),S(48),1,P(20*y),S(104),0.7,1)end})else N.line({A-0.1,s+0.42,0,A-0.1,s+0.42,15});N.flat(A-0.42,s+0.02,A+0.2,s+0.42,15,0);N.walls(A-0.42,s+0.02,A+0.2,s+0.42,0,15,{dark=3});N.flat(A+0.06,s-0.3,A+0.42,s+0.02,22,0);N.walls(A+0.06,s-0.3,A+0.42,s+0.02,0,22,{dark=3})end
end
local ae={}for d=1,2 do local k,n=aq.light(i,d,i.t);ae[d]={k,n}end
local function bQ(c,f)for d=1,2 do if X(ae[d][1]-c)+X(ae[d][2]-f)<=1 then return true end end end
for f=1,aj do for c=1,aj do if bQ(c,f)then for h=0,1 do local y=0.03+h*0.04
if not bQ(c+1,f)then N.line({c-y,f-1,0,c-y,f,0})end;if not bQ(c-1,f)then N.line({c-1+y,f-1,0,c-1+y,f,0})end
if not bQ(c,f+1)then N.line({c-1,f-y,0,c,f-y,0})end;if not bQ(c,f-1)then N.line({c-1,f-1+y,0,c,f-1+y,0})end
end end end end
for f=1,aj do for c=1,aj do
local dM=false;for d=1,2 do if X(ae[d][1]-c)+X(ae[d][2]-f)<=1 then dM=true end end
if not dM then for h=0,3 do local v=h/4+0.1;N.line({c-1+v,f-1,0,c-1+v,f,0})end end
end end
local b3,b4=N.P(i.gx-0.5,0,0);for h=-1,1 do g.path({b3+h,b4,b3+h+2,b4-30,b3+h,b4-64})end;for h=1,5 do g.path({b3-3,b4-h*10,b3+5,b4-h*10-2})end
local br,bs=N.P(0,0,0)g.ball(br,bs-84,5,2);g.box(br-16,bs-92,32,20);g.shape({br-24,bs-92,br,bs-112,br+24,bs-92},4);g.lines(br-12,bs-72,24,80,4);g.box(br-12,bs-72,24,78)
for d=0,27 do for m=1,2 do local v=d/4;local c,f=N.P(m==1 and v or 0,m==1 and 0 or v,56);g.path({c-3,f-6,c+3,f-1});g.path({c+3,f-6,c-3,f-1})end end
for m=1,2 do for o=1,5 do N.line(m==1 and{0,0,o*9,aj,0,o*9}or{0,0,o*9,0,aj,o*9});for d=0,13 do local v=(d+o%2*0.5)/2;N.line(m==1 and{v,0,o*9-9,v,0,o*9}or{0,v,o*9-9,0,v,o*9})end end end
g.board(aj,aj,56)end
end,
[37]=function(aq,aG,aS,e,aj,dr,ds,g,bL,b,cJ)
return function()local i=b.Prison.e
if not i then b.screen='prison';return end
if not i.over and bL.gate('escape')then return end
b.header(e(false,'The prison yard'),i.over and(i.win and e(false,'freedom')or e(false,'alarm'))or e(false,'moves until dawn: ').. 30-i.t)
g.show('yard'..i.t..':'..i.x..i.y..i.o[1]..i.o[2]..i.gx..(i.up or 0)..(i.over and 1 or 0),8,88,471,486,function()cJ(i)end,{aG,aS,dr,ds})if b.dry then return end
if not i.over then
local I=b.oy;b.oy=0
local function M(c,f)return dr+(c-f)*aG,ds+(c+f-1)*aS end
for n=1,aj do for k=1,aj do if aq.seen(i,k,n,i.t+1)then local c,f=M(k,n);for h=0,1 do b.line(c-9,f-5+h,c+9,f+5+h);b.line(c+9,f-5+h,c-9,f+5+h)end end end end
for d=1,4 do local A,s=i.x+({1,-1,0,0})[d],i.y+({0,0,1,-1})[d]if A>=1 and A<=aj and s>=1 and s<=aj then local c,f=M(A,s);for h=0,1 do b.g:polyline({c-24+h,f,c,f-14+h,c+24-h,f,c,f+14-h,c-24+h,f})end;b.hit(c-31,f-18,62,36,function()aq.go(A,s)end,A..':'..s)end end
b.oy=I
end
if i.over then b.wrap(i.say,470,444,28,4);b.btn(8,620,464,70,i.win and e(false,'Run for the river')or e(false,'Hands up'),function()b.Prison.escaped(i.win)end);return end
b.wrap(i.say or i.x==i.gx and i.y==1 and e(false,'The rope is in your hands. Two moves up the wall, if the beam does not come first.')or e(false,'Diamonds: where you may step. Crosses: there you will be seen on the next move.'),478,410,22,3)
bL.mark('escape',440,478)b.btn(8,560,464,64,e(false,'Wait a move'),function()aq.go(i.x,i.y)end)b.btn(8,632,464,64,(i.up==1 and e(false,'One more pull!')or e(false,'Climb the wall')),function()aq.go(i.x,i.y,true)end)
end
end,
[38]=function(g)
return function(at)g.show('hall'..at,8,172,471,432,function()if at~=2 then
for i=-1,1,2 do local c=240+i*222;g.solid(c-9,206,18,12);for d=0,2 do g.box(c-12,224+d*40,24,16)end;g.lines(c-6,218,12,190,3);g.box(c-6,216,12,194)end
for d=0,2 do local f=230+d*40;g.shape({24,f,240,f+3,456,f,456,f+4,240,f+7,24,f+4},d==1 and 2 or 1)end
end
g.solid(8,410,464,4);for d=0,15 do g.path({8+d*31,432,60+d*24,414})end
local eb={'cap','bowler',false,'scarf','cap',false,'top'}for aJ=0,1 do for d=0,8-aJ%2 do
local c,o=24+d*54+aJ%2*27,412-aJ*44;local t=d*5+aJ*3
g.man(c,o,128,{coat=t%3==0 and 4 or t%3==1 and 2 or 3,legs=2,hat=eb[t%7+1]or nil,fem=t%7==3,face=c<240 and 1 or-1,arms=t%4==0 and{18,104,-14,60}or{12,62,-10,60}})end end
for i=-1,1 do local c=240+i*150;g.ball(c,194,6,2);g.shape({c-24,192,c-8,180,c+8,180,c+24,192},1);for d=-2,2 do g.path({c+d*10,200,c+d*17,216})end end
g.mark({8,172,471,172,471,180,8,180})end)end
end,
[39]=function(bH,F)
return function(a)local d=a.kind[a.i]a.tip=nil
if d==1 then
local y;repeat y=F(#bH)until y~=a.last;a.last=y
local u=2+F(#bH[y]-2);a.doc,a.wr,a.bad=y,u,bH[y][u][1]
elseif d==2 then
a.num,a.put={},{}local aV={}for h=1,6 do local t=1+F(a.lv==1 and 3 or 4);a.num[h]=t;for U=1,t do aV[#aV+1]=h end end
while#aV>24 do for w=#aV,1,-1 do local h=aV[w];if a.num[h]>1 then a.num[h]=a.num[h]-1;table.remove(aV,w);break end end end
if a.lv==1 then a.put=aV else while#aV>0 do a.put[#a.put+1]=table.remove(aV,F(#aV))end end
a.bad=F(6);a.off=a.num[a.bad]<=1 and 1 or F(2)==1 and 1 or-1
else a.pic,a.dif,a.bad=F(2),F(5),F(6)end
end
end,
[40]=function(e,b,C,H,e5)
return function(a,d)return C(function()if d==a.bad then
a.i=a.i+1
if a.i>3 then a.i=3;H(a.miss==0 and 3 or 2,e(false,'All the mistakes are found. One was so old that they wanted to keep it.'))else b.err=e(false,'Found. On to the next desk.');e5(a)end
else a.miss=a.miss+1;b.err=e(false,'Nothing is wrong here.');if a.miss>=2 then H(a.i>1 and 1 or 0,e(false,'You corrected what was right. Now there are two mistakes.'))end end
end)end
end,
[41]=function(g)
return function(d,c,r)
if d==1 then g.path({c-13,r-9,c+13,r-9});g.path({c-13,r-25,c+13,r-25});g.shape({c-10,r,c-14,r-10,c-14,r-24,c-10,r-34,c+10,r-34,c+14,r-24,c+14,r-10,c+10,r},3)elseif d==2 then g.path({c-15,r-15,c+15,r-15});g.path({c-15,r-2,c+15,r-28});g.box(c-16,r-30,32,30)
elseif d==3 then g.shape({c-5,r-27,c-9,r-35,c,r-31,c+9,r-35,c+5,r-27},2);g.path({c-6,r-26,c+6,r-26});g.shape({c-15,r,c-16,r-14,c-5,r-27,c+5,r-27,c+16,r-14,c+15,r},4,1)elseif d==4 then g.solid(c-3,r-39,6,5);g.box(c-6,r-17,12,10);g.shape({c-10,r,c-11,r-20,c-4,r-27,c-4,r-35,c+4,r-35,c+4,r-27,c+11,r-20,c+10,r},3)
elseif d==5 then g.path({c,r-18,c,r-26,c,r-18,c+6,r-16});g.ball(c,r-18,12,2);g.ball(c-8,r-33,4);g.ball(c+8,r-33,4);g.ball(c,r-18,15,3);g.shape({c-12,r,c-8,r-7,c+8,r-7,c+12,r},1)else g.solid(c-10,r-12,20,4);g.shape({c-10,r-4,c-9,r-25,c+9,r-25,c+10,r-4},3);g.ball(c,r-4,18,2,4)end
end
end,
[42]=function(g)
return function(c,f,u,l,cx,aw)local r=f+l-22;local K=c+u/2
if cx==1 then
local P=K-4
if aw~=1 then g.path({P-50,r-26,P-50,r-52,P-34,r-46,P-50,r-41})else g.path({P-50,r-26,P-50,r-52})end
for d=0,aw==2 and 2 or 3 do g.ball(P-30+d*18,r-10,4,2)end
g.shape({P-60,r-22,P+58,r-22,P+46,r,P-46,r},4)
g.solid(P-4,r-56,14,5);if aw==3 then g.solid(P+18,r-52,12,5);g.box(P+18,r-52,12,18)end
g.box(P-4,r-56,14,22)g.lines(P-30,r-34,62,12,4);g.box(P-32,r-34,66,12)local m=aw==4 and-1 or 1
for d=0,2 do g.ball(P+4+m*(8+d*16),r-64-d*4,6+d*2,2,5+d)end
for d=0,aw==5 and 1 or 2 do local j={};for h=0,14 do j[#j+1]=c+14+h*(u-28)/14;j[#j+1]=r+4+d*5+(h%2)*3 end;g.path(j)end
else
local P=K+10
if aw~=1 then g.box(P+12,r-60,8,16)end
g.shape({P-34,r-38,P,r-62,P+34,r-38},4)for d=0,aw==2 and 1 or 2 do g.solid(P-22+d*17,r-30,9,12)end
g.box(P-28,r-38,56,34)g.path({K-60,r-4,K-60,r-18});if aw==3 then g.shape({K-74,r-16,K-60,r-48,K-46,r-16},3)else g.ball(K-60,r-30,15,3)end
g.shape(g.soft({c+8,f+l-12,c+30,r-6,K,r-10,c+u-30,r-4,c+u-8,f+l-12}),2)local k,n=c+u-36,f+30
g.ball(k,n,8,2);for d=0,aw==4 and 6 or 7 do local i=d*math.pi/4;g.path({k+math.cos(i)*12,n+math.sin(i)*12,k+math.cos(i)*19,n+math.sin(i)*19})end
for d=0,aw==5 and 0 or 1 do local A,s=c+30+d*26,f+26+d*10;g.path({A-8,s-4,A-4,s-7,A,s,A+4,s-7,A+8,s-4})end
end
g.path({c+7,f+7,c+u-7,f+7,c+u-7,f+l-7,c+7,f+l-7,c+7,f+7})local j={};local function cm(aF,bi,aR,bG,t)for d=0,t-1 do for h=0,1 do local v=(d+h/2)/t;local I=h==0 and 0 or 3;j[#j+1]=aF+(aR-aF)*v+(bi==bG and 0 or(aF>K and-I or I));j[#j+1]=bi+(bG-bi)*v+(aF==aR and 0 or(bi>f+l/2 and-I or I))end end end
cm(c,f,c+u,f,18);cm(c+u,f,c+u,f+l,11);g.path(j);local i={j[#j-1],j[#j]};j={}cm(c+u,f+l,c,f+l,18);cm(c,f+l,c,f,11);j[#j+1]=c;j[#j+1]=f;g.path(j)end
end,
[43]=function(bH,d9,e,g,x,b,cP,z,aU,e9)
return function(a,f)local d=a.kind[a.i]b.text(16,f-4,e(false,'Desk ')..a.i..e(false,' of 3 · misses ')..a.miss..e(false,' of 2'),410,19)
local I=b.oy
if d==1 then
local y=bH[a.doc];b.oy=0
g.show('desk',8,122,471,640,function()g.shape({36,118,36,142,44,146,50,140,50,124},2)g.shape({440,126,440,158,468,158},4);g.shape({12,126,440,126,468,158,468,636,12,636},2)end)b.bold(60,134,x(y[1]),370,23);b.line(28,172,452,172)
for h=1,6 do local ag=176+(h-1)*75
b.text(26,ag+12,h..'.',30,20);b.wrapAt(x(h==a.bad and y[a.wr][2]or y[2][h]),60,ag+12,392,26,2)if h<6 then b.line(28,ag+74,452,ag+74)end
b.hit(12,ag,456,74,cP(a,h),'line')end
elseif d==2 then
b.text(16,f+18,e(false,'Check the shelves against the note.'),410,18)
b.oy=0
local af='store';for U,s in ipairs(a.put)do af=af..s end
g.show(af,8,134,471,400,function()for q=0,2 do local r=208+q*84
for h=1,8 do local s=a.put[q*8+h];if s then aU(s,54+(h-1)*53,r)end end
g.lines(20,r,440,7,3);g.box(20,r,440,7)end
for i=0,1 do g.box(12+i*446,140,10,256)end
g.slope(22,142,436,250,34)end)for h=1,6 do local c,o=8+(h-1)%2*236,412+z((h-1)/2)*76
b.box(c,o,228,70);b.text(c+12,o+24,x(d9[h]),130,21);b.bold(c+150,o+18,tostring(a.num[h]+(h==a.bad and a.off or 0)),66,30,true)b.hit(c,o,228,70,cP(a,h),'line')
end
else
b.text(16,f+18,e(false,'Five are real and one is forged. Which?'),410,18)b.oy=0
g.show('stamps'..a.pic..a.dif..a.bad,4,136,475,620,function()for h=1,6 do e9(12+(h-1)%2*232,142+z((h-1)/2)*160,222,146,a.pic,h==a.bad and a.dif or nil)end end)
for h=1,6 do b.hit(12+(h-1)%2*232,142+z((h-1)/2)*160,222,146,cP(a,h),'line')end
end
b.oy=I
end
end,
[44]=function(as,e,g,x,b,en,dw,X,C,ai,H,z,V,d1)
return function(a,f)if not a.l then a.l,a.r={},{};for d=1,#a.w do a.l[d],a.r[d]=a.at and a.at[d]==-1 or false,a.at and a.at[d]==1 or false end;a.at=nil end
local cv,ao=a.need[a.i],0
for d,u in ipairs(a.w)do ao=ao+(a.r[d]and u or 0)-(a.l[d]and u or 0)end
b.bold(16,f-6,e(false,'Powder ')..a.i..e(false,' of 3: ')..x(as.DRUG[a.drug[a.i]])..', '..cv..e(false,' g'),410,22)local y=ao-cv;local bf=y==0 and 0 or ai(y*2,-24,24);if y~=0 and X(bf)<6 then bf=y>0 and 6 or-6 end
local I=b.oy;b.oy=0
local af,cB='scale'..bf..':'..cv,{}local function cw(m)return m<0 and 112 or 368,298+m*bf end
for m=-1,1,2 do
local c,r=cw(m);local b7=m<0 and a.l or a.r;local M=c-(m<0 and 26 or 74)for d=1,#a.w do if b7[d]then af=af..(m<0 and'l'or'r')..d;cB[#cB+1]={M+dw[d]/2,r,d};M=M+dw[d]+3 end end
end
g.show(af,8,122,471,432,function()for U,v in ipairs(cB)do d1(v[1],v[2],v[3],1)end
do local c,r=cw(-1);local l=14+V(cv,40)*0.5;for h=0,6 do g.path({c-72+h*6,r-3-h%3*3,c-71+h*6,r-3-h%3*3})end;g.shape(g.soft({c-80,r,c-62,r-l*0.7,c-54,r-l,c-46,r-l*0.8,c-30,r}),2)end
for m=-1,1,2 do local c,r=cw(m)g.shape({c-88,r,c+88,r,c+88,r+4,c-88,r+4},2)g.shape(g.soft({c-84,r+4,c+84,r+4,c+50,r+24,c-50,r+24}),3)g.ball(c,r+25,5)end
g.path({240,168,240-bf*1.1,246});g.ball(240,168,9,2);g.ball(240,168,14,3)for h=-4,4 do local i=h*0.1;g.path({240+math.sin(i)*82,168+math.cos(i)*82,240+math.sin(i)*(h==0 and 98 or 91),168+math.cos(i)*(h==0 and 98 or 91)})end
for m=-1,1,2 do local c,r=cw(m);local a_=168+m*bf
g.ball(c,a_,6,2)g.shape({240,160,240+m*60,160+m*bf*0.45,c,a_-4,c,a_+4,240+m*60,174+m*bf*0.45,240,178},3)for h=-1,1 do local dE=c+h*80;local t=10;for i=0,t-1,2 do g.path({c+(dE-c)*i/t,a_+6+(r-a_-6)*i/t,c+(dE-c)*(i+1.2)/t,a_+6+(r-a_-6)*(i+1.2)/t})end end
end
g.ball(240,148,7);g.shape({234,160,246,160,249,372,231,372},3);g.box(224,366,32,8);g.box(216,374,48,8)g.ball(240,402,4);g.box(196,390,88,24);g.lines(168,382,144,40,4);g.box(166,382,148,40)g.limb(66,352,4,88,388,6,2);g.shape({42,378,98,378,90,414,98,422,42,422,50,414},3)
for h=0,2 do local c=366+h*34;g.solid(c-5,360+h%2*8,10,6);g.box(c-9,392,18,14);g.shape({c-13,422,c-13,382+h%2*6,c-5,374+h%2*6,c-5,366+h%2*8,c+5,366+h%2*8,c+5,374+h%2*6,c+13,382+h%2*6,c+13,422},h==1 and 4 or 3)end
g.lines(8,422,463,8,3);g.path({8,422,471,422})
end)for U,v in ipairs(cB)do local d=v[3];b.bold(v[1]-20,v[2]-en[d]*0.32-8,tostring(a.w[d]),40,d==1 and 12 or 14,true)end
b.text(8,436,y==0 and e(false,'The scales stand level.')or y<0 and e(false,'The left pan is heavier.')or e(false,'The right pan is heavier.'),464,19,true)
local t=#a.w;local aC=z(224/t)g.show('weights'..t,8,486,471,560,function()for m=0,1 do for d=1,t do d1(8+m*236+(d-0.5)*aC,552,d,1.15)end end end)for m=0,1 do local b7=m==0 and a.l or a.r;local ar=8+m*236
b.text(ar,462,m==0 and e(false,'Beside the powder')or e(false,'Opposite'),228,17,true)
for d,u in ipairs(a.w)do local c=ar+(d-1)*aC+2
if b7[d]then b.cut(c,486,aC-4,70);b.text(c,512,e(false,'on pan'),aC-4,13,true)end
b.box(c,484,aC-4,108);b.bold(c,562,u..e(false,' g'),aC-4,19,true)b.hit(c,484,aC-4,108,C(function()b7[d]=not b7[d]end),(m==0 and'left 'or'right ')..d)
end
end
b.btn(8,604,464,62,e(false,'Pour it into the mortar'),C(function()a.miss=a.miss+X(y);a.i=a.i+1;for d=1,t do a.l[d],a.r[d]=false,false end
if a.i>3 then
a.i=3
if a.miss==0 then H(3,e(false,'The powder came out white, even and exactly as bitter as prescribed.'))
elseif a.miss<=2 then H(2,e(false,'A touch off the recipe. The patient got well a touch later.'))elseif a.miss<=7 then H(1,e(false,'You had to call it "a tonic".'))
else H(0,e(false,'The powder flared up in the mortar. No eyebrows, but the patient had no time to drink it.'))end
end
end))b.oy=I
end
end,
[45]=function(as,aG,aS,N,e,g,b,X,C,H,z)
return function(a,f)local ba=b.Jobs.current and b.Jobs.current.craftId==8 or a.gig~=nil
b.text(16,f-4,e(false,'Covered ')..#a.p..e(false,' of ')..a.all..e(false,' · steps back ')..a.back,410,18)local cj,al=240+(a.h-a.w)*z(aG/2),176
local cC={};for d,w in ipairs(a.p)do cC[w]=d end
local dH=a.p[#a.p]local af=(ba and'f'or's')..a.w..a.h..a.best[1]..a.best[#a.best]..':'..table.concat(a.p,'.')local function bh(w)return(w-1)%a.w,z((w-1)/a.w)end
g.show(af,4,116,475,520,function()
local aB={};for w=1,a.w*a.h do aB[w]=w end
table.sort(aB,function(k,n)local A,s=bh(k);local m,v=bh(n);if A+s~=m+v then return A+s>m+v end;return k>n end)for U,w in ipairs(aB)do
local A,s=bh(w);local c,r=N.P(A+0.5,s+0.5,0);local q=(A*7+s*13+a.best[1])%11
if w==dH then g.man(c,r+8,56,{coat=1,hat=ba and'bowler'or'cap',legs=2})
elseif w==a.best[#a.best]then g.solid(c-2,r-46,4,46);g.shape({c+2,r-46,c+30,r-38,c+2,r-30,c+2,r-46},3);g.solid(c+2,r-44,20,10)elseif a.free[w]==1 and not cC[w]then
if ba then for k=1,0,-1 do for n=1,0,-1 do local m,v=N.P(A+0.3+k*0.4,s+0.3+n*0.4,0);g.wheat(m,v+4)end end
else g.path({c-4,r-23,c+4,r-23});g.shape({c-8,r-14,c-8,r-27,c-4,r-31,c+4,r-31,c+8,r-27,c+8,r-14},3);g.solid(c-1,r-14,3,14)end
elseif a.free[w]==0 then
if not ba and q%4~=3 then
local o=24+q%3*9
if q%2==0 then N.gable(A+0.14,s+0.14,A+0.86,s+0.86,o,18,q%4==0 and'v'or'u')else N.hip(A+0.14,s+0.14,A+0.86,s+0.86,o,16)end
N.walls(A+0.14,s+0.14,A+0.86,s+0.86,0,o,{nl=3,nr=0,fl=o>30 and 2 or 1,w=3,dark=3})elseif q%3==0 then
for h=0,2 do local m,v=N.P(A+0.2+h*0.1,s+0.86-h*0.04,0);g.path({m-2,v,m-3,v-10,m,v,m+2,v-12})end
g.water(c,r,aG*0.62,aS*0.6)else for U,h in ipairs({{0.66,0.66,40},{0.75,0.28,34},{0.28,0.72,36},{0.3,0.3,42}})do N.tree(A+h[1],s+h[2],h[3]+q%3*3,(q+h[3])%4~=0)end end
end
end
for d,w in ipairs(a.p)do
local A,s=bh(w);A,s=A+0.5,s+0.5
local k,n=a.p[d-1],a.p[d+1];local bm,bz,bn,bA
if k then local m,v=bh(k);bm,bz=A-0.5-m,s-0.5-v end
if n then local m,v=bh(n);bn,bA=m-A+0.5,v-s+0.5 end
if not bm then bm,bz=bn or 1,bA or 0 end;if not bn then bn,bA=bm,bz end
for h=-2,2 do if ba or X(h)==2 then
local v=h*(ba and 0.18 or 0.12);local dQ,dN,ct,dO=-bz*v,bm*v,-bA*v,bn*v
local cF=bm~=bn or bz~=bA
N.line({A+dQ-bm*(k and 0.5 or 0.1),s+dN-bz*(k and 0.5 or 0.1),0,A+dQ+(cF and ct or 0),s+dN+(cF and dO or 0),0,A+ct+bn*(n and 0.5 or 0.1),s+dO+bA*(n and 0.5 or 0.1),0})
end end
if not ba then N.line({A-0.08,s,0,A+0.08,s,0})end
end
for d=0,a.w do for h=0,a.h*3-1 do N.line({d,h/3+0.08,0,d,h/3+0.25,0})end end
for d=0,a.h do for h=0,a.w*3-1 do N.line({h/3+0.08,d,0,h/3+0.25,d,0})end end
N.line({0,a.h,0,0,0,0,a.w,0,0})N.walls(0,0,a.w,a.h,-14,0,{dark=3})
end,{aG,aS,cj,al})local I=b.oy;b.oy=0
local function dG(w)return C(function()as.pass(a,w,cC,ba)end)end
b.hit(cj-a.h*aG,al,(a.w+a.h)*aG,(a.w+a.h)*aS,function(c,o)if not c then return end
local j,h=(c-cj)/aG,(o-al)/aS;local k,n=z((j+h)/2),z((h-j)/2)if k>=0 and k<a.w and n>=0 and n<a.h and a.free[1+k+n*a.w]==1 then dG(1+k+n*a.w)()end
end,'board')for w=1,a.w*a.h do if a.free[w]==1 then
local A,s=bh(w);local c,o=cj+(A-s)*aG,al+(A+s+1)*aS
b.hit(c-z(aG/2),o-aS/2,aG,aS,dG(w),'cell')local k,n=bh(dH);if not cC[w]and X(k-A)+X(n-s)==1 then for h=0,2 do b.g:polyline({c-34+h,o,c,o-24+h,c+34-h,o,c,o+24-h,c-34+h,o})end;b.g:polyline({c-24,o,c,o-17,c+24,o,c,o+17,c-24,o})end
end end
b.oy=I
b.btn(8,560,464,60,e(false,'Leave it at that'),C(function()H(a.all-#a.p<=2 and 1 or 0,e(false,'Squares left: ')..a.all-#a.p..'. '..e(false,'Tomorrow they will say it was meant so.'))end))
end
end,
[46]=function(e,g,b,C,eA,H,z,D,V,d2)
return function(a,f)local cY=z(D(0,b.Odds.s(1)-5)/2)+(b.Odds.has('pack')and 2 or 0);local dB=a.cap+cY
local ao,an,bq=0,0,{}for d=1,#a.w do if a.on[d]==1 then ao=ao+a.w[d]elseif a.on[d]==0 then an=an+1 end end
b.bold(16,f-6,a.trip>a.trips and e(false,'One trip more')or e(false,'Trip ')..a.trip..e(false,' of ')..a.trips,190,22)b.bold(200,f-6,ao..e(false,' of ')..dB..e(false,' kg'),220,22)b.text(16,f+20,(an>0 and e(false,'Crates in the yard: ')..an or e(false,'The yard is empty, send it off.'))..(cY>0 and e(false,' · you are strong, limit up by ')..cY or''),410,17)
local I=b.oy;b.oy=0
local function dU(u)return 34+z(u*0.72)end
local c,aJ,bP=74,0,{}local af='load'for d=1,#a.w do af=af..a.on[d]..a.w[d];if a.on[d]==1 then local m=dU(a.w[d])if aJ==0 and c+m>410 then aJ,c=1,74 end
local r=290
if aJ==1 then for U,n in ipairs(bP)do if n[1]<c+m and n[1]+n[2]>c then r=V(r,290-n[2])end end else bP[#bP+1]={c,m}end
bq[#bq+1]={c+m/2,r,m,d};c=c+m+3
elseif a.on[d]==0 then bq[#bq+1]={8+((d-1)%6+0.5)*77,476+z((d-1)/6)*88,dU(a.w[d]),d}end end
g.show(af,4,128,475,572,function()table.sort(bq,function(k,n)if k[2]~=n[2]then return k[2]<n[2]end;return k[4]<n[4]end)
for U,v in ipairs(bq)do eA(v[1],v[2],v[3])end
d2(196,341,34);d2(276,341,34)g.shape({152,326,162,306,310,306,320,326,312,326,304,313,168,313,160,326},1)for h=0,1 do g.box(62+h*354,240,8,50)end
g.solid(68,298,12,8);g.box(84,297,22,11)
g.solid(58,290,372,4);for d=1,5 do g.path({60+d*61,294,60+d*61,316})end;g.box(60,294,368,22)g.ball(466,312,6,1);g.shape({428,300,464,308,464,316,428,314},1)g.ball(446,367,8,1);g.solid(443,314,6,48);g.solid(74,316,6,59);g.solid(66,372,22,4)
g.lamp(34,374,150)g.path({180,376,180,190,300,190,300,376});for d=0,5 do g.lines(184,194+d*30,112,27,9)end;g.mark({180,376,180,190,300,190,300,376})for d=0,18 do g.path({6+d*26,166,6+d*26,376})end
g.lines(4,134,471,30,5);g.box(4,164,471,6)
g.path({4,376,475,376})for q=0,6 do for d=0,11 do local k,n=14+d*40+q%2*20,392+q*27;g.path({k-9,n+2,k-4,n,k+5,n,k+9,n+2})end end
end)for U,v in ipairs(bq)do local d,m=v[4],v[3]b.bold(v[1]-m/2,v[2]-m*0.5-(m>50 and 10 or 8),tostring(a.w[d]),m,m>50 and 18 or 14,true)
local u=a.on[d]==1 and m or 76;local l=a.on[d]==1 and m or 86
b.hit(v[1]-u/2,v[2]-l,u,l,C(function()if a.on[d]==1 then a.on[d]=0 elseif ao+a.w[d]>dB then b.err=e(false,'The axle creaked a warning: that makes ')..ao+a.w[d]..e(false,' kg.')else a.on[d]=1 end
end),(a.on[d]==1 and'off 'or'crate ')..d)end
b.oy=I
b.btn(8,562,464,62,e(false,'Send the trailer off'),C(function()if ao==0 then b.err=e(false,'The driver refused to carry air.');return end
for d=1,#a.w do if a.on[d]==1 then a.on[d]=2 end end
a.trip=a.trip+1
if an==0 then H(a.trip-1<=a.trips and 3 or(a.lv or 1)>=2 and 2 or 1,a.trip-1<=a.trips and e(false,'The yard is empty, one could dance in it. The owner counted twice and silently shook your hand.')or e(false,'All gone, but the driver will remember the extra trip.'))
elseif a.trip>a.trips+1 then H(an<=2 and 1 or 0,e(false,'Crates left: ')..an..e(false,'. The watchman is sitting on them, having supper.'))elseif a.trip>a.trips then b.err=e(false,'No trips left. You talked the driver into one more.')end
end))end
end,
[47]=function(dj,as,e,ci,ef,g,eh,ei,x,b,C,F,H,z,aU,D)
return function(a,f)
local dJ=as.ILL[a.ill];a.who=a.who or F(900)local aL={};for U,m in ipairs(a.seen)do aL[m]=true end
local dc=a.max-#a.seen
b.text(16,f-4,dc>0 and e(false,'Questions left: ')..dc or e(false,'No more questions, time to decide.'),410,19)
local I=b.oy;b.oy=0
g.show('office',8,116,471,322,function()g.mark(g.oval(113,226,76,94,24));g.mark({18,326,36,300,80,288,146,288,190,300,206,326})g.shape({206,168,190,184,206,186},2);g.shape(g.soft({204,124,464,124,464,232,204,232},2),2)
for d=0,2 do aU(4,336+d*27,300)end
g.path({226,296,262,288});for d=0,2 do g.path({232,292+d*3,270,284+d*3})end;g.shape({214,300,226,278,288,278,282,300},2)g.solid(298,290,14,10);g.path({306,290,318,264})g.lines(200,302,271,5,2);g.box(198,300,276,8);g.slope(206,308,264,14,8)
for q=0,4 do for d=0,q do local k=11-q*1.6;g.solid(440-(q*(k+4))/2+d*(k+4)-k/2,242+q*10,k,D(3,k*0.7))end end;g.box(410,236,58,62)g.path({8,320,200,320});g.path({18,320,18,124,190,124,190,320});g.path({104,124,104,320})for q=0,2 do local r=178+q*62;for d=0,4 do aU(d%3==1 and 5 or 4,36+d*33,r)end;g.box(18,r,172,4)end
end)b.rest()b.Face.who(22,136,1.82,{name='patient '..a.who,fem=a.who%2==0,age=22+a.who%52,craftId=11+a.who%9},2)b.cut(0,322,480,26);b.ink(8,322,464,2)local bc=a.seen[#a.seen]local dL=a.name and e(false,'Well, doctor? Tell me straight, I am sitting down.')or bc and x(eh[bc][dJ[bc+1]])or x(ef[ei[a.ill]][a.who%2+1])
if bc and not a.name then b.text(220,132,x(dj[bc]),232,15);b.wrapAt(dL,220,154,238,24,3)else b.wrapAt(dL,220,140,238,25,4)end
local m='';for U,d in ipairs(a.seen)do m=m..(m~=''and', 'or'')..x(ci[d][dJ[d+1]])end
b.oy=I
b.wrap(e(false,'Notes: ')..(m==''and e(false,'nothing yet')or m)..'.',312,444,22,2)
local W=362
if not a.name then
for d,i in ipairs(dj)do local c,ag=8+(d-1)%2*236,W+z((d-1)/2)*60
if aL[d]then b.box(c+6,ag+4,216,46);b.text(c+6,ag+18,e(false,'asked'),216,16,true)else b.btn(c,ag,228,54,x(i),C(function()if dc>0 then a.seen[#a.seen+1]=d else b.err=e(false,'Time to decide.')end end))end
end
b.btn(8,548,300,66,e(false,'Give a diagnosis'),C(function()a.name=1 end))else
for d,w in ipairs(a.o)do local c,ag=8+(d-1)%2*236,W+z((d-1)/2)*60
b.btn(c,ag,d==5 and 464 or 228,54,x(as.ILL[w][1]),C(function()if w==a.ill then H(#a.seen<=2 and 3 or#a.seen==3 and 2 or 1,e(false,'Right. A week later the patient came back well with a jar of jam.'))
else H(0,e(false,'You treated the wrong thing. It was: ')..b.lower(x(as.ILL[a.ill][1]))..e(false,'. The patient came back in three days, grey and polite.'))end
end))end
b.btn(8,548,300,66,e(false,'Ask some more'),C(function()a.name=nil end))
end
b.btn(314,548,158,66,e(false,'Handbook'),C(function()a.book=1 end))end
end,
[48]=function(e,ak,b,ai,F,z,D,V)
return function(a,c)local j=b.person
local s=a.v and ak.getVehicle(a.v)if c.t then
a.road=(a.road or 0)+c.t
local K=(b.hour or 8)*60+(b.minute or 0)+c.t;K=ai(K,0,23*60+59);b.hour,b.minute=z(K/60),z(K%60)end
j.energy=ai(j.energy+(c.e or 0),0,100);j.health=ai(j.health+(c.h or 0),3,100);j.satiety=ai(j.satiety+(c.s or 0),0,100)
j.stress=ai((j.stress or 0)+(c.st or 0),0,100);j.mood=ai((j.mood or 60)+(c.m or 0),0,100)j.cash=D(0,j.cash+(c.c or 0));j.rations=D(0,(j.rations or 0)+(c.r or 0))local m=''if c.rob then local t=V(j.cash,z(j.cash*c.rob/100)+1);j.cash=j.cash-t;if t>0 then m=' '..e(false,'Lost ')..b.dollars(t)..'.'end end
if s and c.k then s.cond=D(0,s.cond+c.k)end
if c.hurt and b.Body then m=m..' '..(b.Body.hurt(j,({'ribs','leg','arm','cut'})[F(4)],e(false,'An accident on the road.'))or'')end
return m
end
end,
[49]=function(R,e,aK,ak,b,G,S,F,D,B)
return function(K,bU)local j=b.person
if not j or S.cur or bU==b.hero then return false end
local s=K=='ride'and ak.getVehicle(ak.activeVid)or nil
if K=='ride'and(not s or s.hex~=b.hero or s.cond<=0)then return false,e(false,'No working vehicle here')end
if s and b.Maim and b.Maim.noWheel(j)then return false,b.Maim.noWheel(j)end
if not G.routeSteps(bU)then return false,e(false,'No route')end
return R.tx(function()local ab,bT={},bU
while bT and bT~=b.hero do table.insert(ab,1,bT);bT=G.routeParent(bT)end
table.insert(ab,1,b.hero)local a={m=K,v=s and s.id or nil,path=ab,i=1,to=bU,q=0,sp=1,road=0,sky=aK.make(ab)}S.cur=a
local k,n=G.S(b.hero),G.S(bU)if s and s.kind~='boat'and k and n and k~=n and not G.Cities()[n].ghost and#ab>=4 then
local ao=0;for d=1,#ab-1 do a.i=d;ao=ao+(b.hero and S.plan(a,1))end;a.i=1
a.ask={pay=D(2,B((b.Civic.meanWeeklyWage(G.Cities()[k])or 20)*0.012*#ab)+F(2)),t=B(ao*1.04+10),k=F(5)}end
b.screen='way';return true
end)end
end,
[50]=function(aH,aK,ak,b,G,z,D,B,aX,cI)
return function(a,d)local j,ay=b.person,a.path[a.i+1]if a.m=='foot'then
local dD=b.cost(b.hero,ay,b.boat)or 8
local u=cI(a)local i,aN=aH.stepEnergy(j,dD),D(10,dD*12)*aK.SLOW[u]
if u==4 then i=D(1,B(i*1.25))end
if d==2 then return B(aN*0.7),D(1,B(i*1.5)),3+(G.T(ay)==3 and 4 or 0)+aK.ADD[u]end
return B(aN),i,u==5 and 3 or 0
end
local s=aX(a);local aU=ak.roadClass(ay)local eO=ak.hexHours(s,aU>=2)
local i=D(1,z(aH.stepEnergy(j,4)*(s.kind=='car'and 0.35 or 0.6)))local a4=s.kind=='car'and(aU==0 and ak.spec(s)[9]or 2)or s.kind=='cart'and 2 or 1
local u=cI(a);a4=a4+aK.ADD[u]*0.5
return B(eO*60*({1,0.75,1.3})[d]*aK.SLOW[u]),d==2 and i+1 or i,B(a4*({1,0.8+aK.FAST[u],0.4})[d]+(s.cond<4 and 4 or 0)),s.kind=='car'and(d==2 and 2 or 1)or 0
end
end,
[51]=function(e,cN,x,ak,b,G,S,z,B)
return function(a,bg)S.cur=nil
if a.job and b.hero==a.to then
local c3=B(a.road-a.job.t);local t=c3<=0 and a.job.pay or c3<=60 and z(a.job.pay/2)or 0
b.person.cash=b.person.cash+t
local m=t==0 and e(false,'The parcel was so late that nobody waited for it. No pay.')or c3>0 and e(false,'The parcel was late. They paid half: ')..b.dollars(t)..'.'or e(false,'The parcel came on time: ')..b.dollars(t)..'.'
bg=(bg and bg..' 'or'')..m;b.log(e(false,'A parcel'),x(cN[a.job.k])..'. '..m)end
b.sel,b.center=b.hero,b.hero
ak.syncHere();G.updateRoutes()local m=G.S(b.hero)if m then b.Know.onArrive(m);b.Store.swapActiveTown(m);b.screen='place'else b.screen='map'end
if b.Story then b.Story.check()end
if bg then b.err=bg end
if b.Story and b.Story.pending then b.screen='story'end
end
end,
[52]=function(R,bJ,e,ak,b,G,S,bN,F,H,z,D,aX)
return function(d)local a,j=S.cur,b.person
if not a or a.ev then return false end
if a.broken then b.err=e(false,'First mend the vehicle.');return false end
local s=aX(a);local ay=a.path[a.i+1]if a.m=='ride'then
if not s or s.cond<=0 then return S.stop()end
if s.kind=='car'and(s.fuel or 0)<=0 then b.err=e(false,'The tank is empty. Leave the car here and walk on, it will wait.');return false end
if s.kind=='boat'and not ak.shore(ay)then return R.tx(function()H(a,e(false,'On foot from here: the boat stays by the water.'));return true end)end
end
local aN,i,a4,eG=S.plan(a,d)local by=(b.hour or 8)*60+(b.minute or 0)
if by+aN>S.limit(a)then b.err=e(false,'It is too late. You need a place for the night.');return false end
if j.energy-i<R.cfg.energyStop then b.err=e(false,'No strength left. Rest or stay for the night.');return false end
return R.tx(function()a.msg,a.sp,a.ask=nil,d,nil;a.road=(a.road or 0)+aN
by=by+aN;b.hour,b.minute=z(by/60),z(by%60)j.energy=D(0,j.energy-i)b.hero=ay;a.i=a.i+1
if s then s.hex=ay;if s.kind=='car'then s.fuel=D(0,s.fuel-eG)end end
b.Items.onHexEnter(ay);if s then ak.activeVid=s.id end;ak.syncHere()if a4>0 and F(100)<=a4 then
if s and s.kind=='car'and s.cond>2 and b.Fix and a.i<#a.path and F(100)<=60 then b.Fix.breakdown(a)elseif s then s.cond=D(0,s.cond-2);a.msg=s.kind=='car'and e(false,'Something crunched and went its own way.')or e(false,'The axle creaked and sagged.')
if s.cond==0 then a.msg=e(false,'It goes no further. You have arrived, but not there.')elseif d==2 and F(100)<=12 then a.msg=a.msg..bN(a,{h=-6,hurt=1})end
else j.health=D(3,j.health-3);a.msg=e(false,'Haste, a stone, a knee. The stone is fine.')end
end
if a.i>=#a.path then H(a,a.msg);return true end
local m=S.town(a)if m and m~=a.seen then a.seen=m;a.msg=(a.msg and a.msg..' 'or'')..e(false,'You have entered the town of ')..G.title(G.Cities()[m])..'.'end
a.q=a.q+1
local eQ=by>=20*60 and 8 or 0
if not b.noEvents and not a.broken and not m and F(100)<=a.q*9+eQ then
local aa=bJ[a.m=='foot'and'foot'or'wheels'];local t=F(#aa);if t==a.last then t=t%#aa+1 end
a.ev,a.last,a.q=t,t,0
end
return true
end)end
end,
[53]=function(R,bJ,e,T,x,b,S,bN,ai,cV,F,fb,aX)
return function(d)local a=S.cur;local i=a and a.ev and bJ[a.m=='foot'and'foot'or'wheels'][a.ev]
if not i then return false end
local I=i[d+1]if(I[2].c or 0)<0 and b.person.cash<-I[2].c then b.err=e(false,'You do not have that much.');return false end
if(I[2].r or 0)<0 and(b.person.rations or 0)<1 then b.err=e(false,'You have no rations.');return false end
return R.tx(function()local aU=not I[4]or F(100)<=ai(I[4][2]+(T.s(I[4][1])-5)*6,8,95)local c=aU and I[2]or I[5]a.ev=nil;a.msg=x(aU and I[3]or I[6])..bN(a,c)..fb(c,a)if c.fix and b.Fix and a.m=='ride'and aX(a)and aX(a).kind=='car'then b.Fix.breakdown(a,c.fix)end
cV(b.person);return true
end)end
end,
[54]=function(R,e,b,S,bN)
return function()local a,j=S.cur,b.person
if not a or a.ev then return false end
if(b.hour or 8)>=21 then b.err=e(false,'Too late for a rest, time to sleep.');return false end
if j.energy>=96 and j.satiety>60 then b.err=e(false,'You are fresh and fed.');return false end
return R.tx(function()local cQ=j.satiety<70 and(j.rations or 0)>0
if cQ then j.rations=j.rations-1 end
bN(a,{t=60,e=9,s=cQ and 40 or 0,st=-3})a.msg=cQ and e(false,'A fire, a ration and an hour of quiet.')or e(false,'An hour on the grass. A cloud looked like your boss.');return true
end)end
end,
[55]=function(R,e,b,bk,S,ai,cV,V,e6)
return function()local a,j=S.cur,b.person
if not a or a.ev then return false end
return R.tx(function()local dK=bk.newLedger(j)if(j.rations or 0)>0 and j.satiety<60 then j.rations=j.rations-1;j.satiety=ai(j.satiety+40,0,100)end
local bx=e6(a)b.pause(4)bk.passNight(dK,bx)if cV(j)then b.screen='bio_end';return true end
b.hour,b.minute=8,0
a.q=V(a.q+2,6)a.msg=bx=='open'and e(false,'A night under the sky. The stars were good, the ground was not.')or bx=='tent'and e(false,'A night in the tent. Somebody walked around it and sighed.')or bx=='ride'and e(false,'A night on the back seat. You now have its shape.')or e(false,'A night under a roof.')
if(j.illness or 0)>=2 then a.msg=e(false,'You have fallen ill on the road. Find a doctor in the next town.')end
if(b.Biz and b.Biz.pendingEvent)or(b.Social and b.Social.pendingReq)or b.Scene.q[1]or(b.Events and b.Events.pending)or(b.Story and b.Story.pending)then bk.afterTurn(dK,false)end
return true
end)end
end,
[56]=function(e,ak,b,S,aX)
return function()local a=S.cur;local s=a and aX(a)if not s then return false end
if s.kind=='car'and s.fuel<ak.tank(s)then
if not S.town(a)then b.err=e(false,'Petrol is sold only in towns.');return false end
elseif s.cond>=9 then b.err=e(false,'Everything is in order.');return false
elseif not S.town(a)and not b.Items.hasItem(9)then b.err=e(false,'On the road you mend with your own parts, and you have none.');return false end
local az,K=ak.refuelOrRepair(s);if not az then b.err=K else a.msg=e(false,'Done, you can go.')end
return az
end
end,
[57]=function(G)
return function(k,n)
local h,bD,d={},{},1
local c_={};for U,a in ipairs(G.Cities()[n].cells)do c_[a]=true end;if G.Cities()[n].stop then c_[G.Cities()[n].stop]=true end
for U,a in ipairs(G.Cities()[k].cells)do h[#h+1]=a;bD[a]=0 end
local aW=G.Cities()[k].stop;if aW and not bD[aW]then h[#h+1]=aW;bD[aW]=0 end
while h[d]do
local w=h[d];d=d+1
if c_[w]then local aD={};while w~=0 do table.insert(aD,1,w);w=bD[w]end;return aD end
for y=1,6 do local L=G.near(w,y);if L and not bD[L]and G.railed(w,L)then bD[L]=w;h[#h+1]=L end end
end
end
end,
[58]=function(b,G,S,eZ,e8)
return function(aO,co,bE,fa)S.film=nil
if not b.canFilm or not b.person.alive or co==bE then return end
local k,n=G.S(co),G.S(bE);local ab
if aO=='rail'or aO==nil then ab=k and n and eZ(k,n)end
if not ab and aO~='air'then local v=n or-1;ab=G.roadPath(co,function(w)return w==bE or G.S(w)==v end);if ab and aO==nil then aO='bus'end end
if aO=='air'or not ab then ab=e8(co,bE);if aO~='air'then aO=aO or'bus'end end
if#ab<3 then return end
local p={m=aO or'rail',path=ab,at=1,step=aO=='air'and 2 or 1,from=k,to=n,err=b.err,t0=fa,t1=b.elapsed*24+(b.hour or 8),n=0}if#ab>40*p.step then p.step=math.ceil(#ab/40)end
p.ev=b.screen=='scene'and b.Scene.q[1]~=nil
S.film=p;b.err=nil
end
end,
[59]=function(aK,b,G,D,V)
return function(ab,M,b1,cx,bE,d0)local aP=b.oy;b.oy=0
local ad=G.travel(ab,M,b1);local c,f=ad(ab[M])
if b1 then local A,s=ad(bE or ab[#ab]);local y=D(1,((A-c)^2+(s-f)^2)^0.5)for d=34,V(y,420),22 do local k,n=c+(A-c)*d/y,f+(s-f)*d/y;local i,p=k+(A-c)*12/y,n+(s-f)*12/y;if k>2 and k<478 and i>2 and i<478 and n>90 and n<425 then for h=-1,1 do b.line(k,n+h,i,p+h)end end end end
if d0 then aK.paint(d0,86,428)end
local dW=cx=='hero'local u,l=dW and 23 or 30,dW and 27 or 18
b.cut(c-u,f-l-2,u*2,l*2);b.box(c-u,f-l-2,u*2,l*2);b.box(c-u+1,f-l-1,u*2-2,l*2-2);b.pic(cx,c,f-2)b.cut(0,0,480,84);b.cut(0,428,480,372);b.ink(0,428,480,3)
b.oy=aP
end
end,
[60]=function(e,ed,x,b,G,S,z,D,V,cF,di)
return function(p)local b1=p.m=='air'local M=V(p.at,#p.path)di(p.path,M,b1,ed[p.m]or'bus')
local b0=(M-1)/D(1,#p.path-1)local l=z(p.t0+(p.t1-p.t0)*b0)%24
b.header((p.from and G.title(G.Cities()[p.from])or e(false,'The road'))..' - '..(p.to and G.title(G.Cities()[p.to])or''),e(false,'on the way, about ')..(l<10 and'0'or'')..l..':00')
b.box(16,440,448,18);b.ink(19,443,z(442*b0),12)local du=b1 and{{false,'Below lie fields like a quilt sewn by different people.'},{false,'You went round a cloud. It took offence.'},{false,'The stewardess hands out sweets and calm.'}}
or{{false,'Poles walk past the window, all of them the other way.'},{false,'Your neighbour lays out food as if for a week.'},{false,'At a crossing somebody waves to everyone at once.'},{false,'The road turned and the sun changed seats.'}}
b.wrap(x(du[z(b0*#du*0.999)+1]),474,444,26,3)if p.hand then b.btn(8,600,464,70,e(false,'Further'),S.tick)end
b.btn(8,680,464,66,e(false,'Arrive at once'),S.land)if not b.dry and not b.hostFilm and not p.hand then cF(p)elseif b.hostFilm then p.wait=true end
end
end,
[61]=function(R,bJ,e,cN,bL,aK,x,ak,b,G,S,eC,z,cp,B,aX,di,cI)
return function()if S.film then return eC(S.film)end
local a,j=S.cur,b.person
if not a then b.screen=G.S(b.hero)and'place'or'map';return end
if not a.ev and bL.gate('way')then return end
local s=aX(a)if a.m=='ride'and not s then a.m,a.v='foot',nil end
di(a.path,a.i,false,a.m=='foot'and'hero'or s.kind=='car'and'call'or'lorry',nil,cI(a))b.header((a.m=='foot'and e(false,'On foot: ')or ak.name(s)..': ')..G.shortPlace(a.to),e(false,'squares left ')..#a.path-a.i..' · '..(#a.path-a.i)*10 ..e(false,' km'))
cp(16,418,e(false,'Energy'),j.energy,100);cp(246,418,e(false,'Food'),j.satiety,100)if s and s.kind=='car'then cp(16,440,e(false,'Fuel'),s.fuel,ak.tank(s))else b.text(16,440,e(false,'Rations: ')..(j.rations or 0),220,15)end
if s then cp(246,440,e(false,'Condition'),s.cond,10)else b.text(246,440,j.tent and e(false,'You have a tent')or e(false,'No tent'),220,15)end
b.line(14,462,466,462)local f=468
if a.ev then
local i=bJ[a.m=='foot'and'foot'or'wheels'][a.ev]
b.wrap(x(i[1]),f,444,26,5)for d=1,2 do b.btn(8,630+(d-1)*66,464,60,x(i[d+1][1]),function()S.answer(d)end)end
return
end
bL.mark('way',440,470)if a.msg then f=b.wrap(a.msg,f,414,20,3)+2 end
if a.broken and b.Fix then return b.Fix.panel(a,f,'way')end
if a.job then local t=B(a.job.t-(a.road or 0));b.text(16,f,t>=0 and e(false,'Parcel: you have ')..(t>=60 and z(t/60)..e(false,' h ')or'')..t%60 ..e(false,' min left')or e(false,'The parcel is late, minutes: ')..-t,414,18);f=f+22 end
local ay=a.path[a.i+1]local k={}if G.W(ay)then k[#k+1]=e(false,'water')elseif G.T(ay)==3 then k[#k+1]=e(false,'hills')end
if G.B(ay)==1 then k[#k+1]=e(false,'forest')end
if ak.roadClass(ay)>0 then k[#k+1]=e(false,'a road')else k[#k+1]=e(false,'no road')end
local m=G.S(ay);if m and not G.Cities()[m].ghost then k[#k+1]=G.title(G.Cities()[m])end
if f<534 then b.text(16,f,e(false,'Weather: ')..aK.ahead(a.sky,a.i+1)..'.',414,18);f=f+22 end
if f<534 then b.text(16,f,e(false,'Ahead: ')..table.concat(k,', ')..'.',414,18)end
local aj=a.m=='foot'and{{false,'Walk'},{false,'Fast'}}or{{false,'Steady'},{false,'Fast'},{false,'Slow'}}local dR=a.m=='foot'and{1,2}or{3,1,2}local u=#dR==2 and 230 or 152
for t,d in ipairs(dR)do
local c=8+(t-1)*(u+4);local aN,i,a4=S.plan(a,d)
b.card(c,556,u,78,function()S.go(d)end)b.bold(c+4,561,x(aj[d]),u-8,20,true)b.text(c+4,587,(aN>=60 and z(aN/60)..e(false,' h ')or'')..(aN%60>0 and aN%60 ..e(false,' min')or'')..e(false,', energy ')..i,u-8,15,true)b.text(c+4,608,a4>0 and e(false,'risk ')..a4..'%'or e(false,'no risk'),u-8,15,true)
end
local d3=s and 113 or 152;local cd={{e(false,'Rest'),S.rest},{e(false,'Night'),S.night}}if s then cd[3]={s.kind=='car'and s.fuel<ak.tank(s)and e(false,'Petrol')or e(false,'Repair'),S.fuel}end
cd[#cd+1]={s and e(false,'Go on')or e(false,'Go on'),S.onward}
for d,n in ipairs(cd)do b.btn(8+(d-1)*(d3+4),640,d3,52,n[1],n[2])end
local v=S.town(a)if a.ask then
if f<534 then b.text(16,f,e(false,'To take along: ')..x(cN[a.ask.k])..'.',448,17)end
b.btn(244,698,228,50,e(false,'Take the parcel · ')..b.dollars(a.ask.pay),function()R.tx(function()a.job,a.ask=a.ask,nil;return true end)end)
end
b.btn(8,698,a.ask and 232 or 464,50,v and e(false,'Stay in ')..G.title(G.Cities()[v])or a.m=='ride'and e(false,'Leave the vehicle and get off')or e(false,'Leave the way'),S.stop)end
end,
[62]=function(bI,b,z,ae,cA)
return function(d,_,t)local y,e0,h=bI[d],611+z(ae()/7)*4+t,0
local function au(K)h=h+1;return cA(_*53+d*7+h,e0,K)end
local cE,ap=y[2][au(#y[2])],y[3][au(#y[3])]
if cE==5 then ap={3+au(2)}end
local q,av={},{}local function at(p)local aI=p==1 and y[4]or y[5]for U=1,12 do local o=aI[au(#aI)];if(not av[o]or o=='empty'and au(3)==1)and not(o=='garage'and b.year<1905)and not(cE==5 and(o=='garage'or o=='bath'or o=='shop'))then av[o]=true;return o end end
for U,o in ipairs(aI)do if not av[o]and not(o=='garage'and b.year<1905)then av[o]=true;return o end end
return'empty'end
for p,a in ipairs(ap)do q[p]={};for w=1,a do q[p][w]='empty'end end
local bp=ap[1]>(ap[2]or 0)and 1 or au(2)local cX=bp==1 and 1 or ap[1];q[1][cX]='hall'
local W=#ap==1 and 1 or#ap==2 and 2 or 1+au(2)local bx=W==1 and(cX==1 and ap[1]or 1)or au(ap[W]);q[W][bx]='bed';av.bed=d<4
local dP=d==2 and cE~=5 and{'shop','kitchen'}or{'kitchen','living'}for p,aJ in ipairs(q)do for w,o in ipairs(aJ)do if o=='empty'then
local K=dP[1];if K and(p==1 or#ap==1)and not av[K]then q[p][w]=K;av[K]=true;table.remove(dP,1)else q[p][w]=at(p)end
end end end
local aW={}for p=1,#ap-1 do local a=au(ap[p+1]);aW[p]={a};if ap[p+1]>=3 and d>=3 then aW[p][2]=(a+1+au(ap[p+1]-2)-1)%ap[p+1]+1;if aW[p][2]==a then aW[p][2]=nil end end end
local aQ={};if b.year>=1905 and au(3)>1 then aQ.power=1 end;if au(2)==1 then aQ.garden=1 end
return{tp=cE,r=q,st=aW,door=cX,up=aQ,cond=3+au(3)+d,rentRate=au(90),dog=d>=2 and au(5-d)==1 or nil,n=t}end
end,
[63]=function(R,bj,e,J,b,G,ae)
return function(d,t)local _,j,E=G.S(b.hero),b.person,J.get()
if not _ or d>G.Cities()[_].class+1 then b.err=e(false,'There are no such houses here.');return false end
if E.h and not E.h.over then b.screen='burgle';return false end
if not bj.can(20,150)then return false end
return R.tx(function()E=J.get();E.last=ae();E.jobs=E.jobs+1;j.energy=j.energy-20
return b.Hands.gig('lock',{id='burgle',c=_,k=d,n=t or 1,lv=d>=3 and 2 or 1,dark=1,back='street'})end)end
end,
[64]=function(bI,cg,e,J,x,b,G,bS)
return function()local _,d=G.S(b.hero),J.look or 1
local v=_ and G.Cities()[_]if not v or v.ghost then b.screen='map';return end
b.header(x(bI[d][1]),e(false,'choose a house · a job of 2.5 h'))
local f=72
for t=1,3 do
local n=J.plan(d,_,t);local cJ=b.Market.HOMES[n.tp][4]b.card(8,f,464,162,function()J.burgle(d,t)end)local ap={};for p,aJ in ipairs(n.r)do ap[p]=#aJ end
cg.facade(30,f+128,ap,cJ)b.bold(150,f+12,x(({{false,'Opposite the pharmacy'},{false,'Round the corner'},{false,'At the end of the street'}})[t]),310,21)
b.text(150,f+44,e(false,'rooms ')..bS(n.r)..e(false,' · floors ')..#n.r..(cJ and''or e(false,' · neighbours')),310,17)local m=n.dog and e(false,'There is a bowl marked "Count" in the yard. A large bowl.')or x(({
n.up.power and{false,'Lights go out early. There is a new grating on the office window.'}or{false,'One candle in the evening. They are saving, or hiding.'},
{false,'The postman says the owner is hard of hearing. He says so to everyone.'},n.up.garden and{false,'The garden is wild, but it reaches the windows.'}or{false,'The door says "Beware of repairs". It has said so for years.'}})[t])
b.wrapAt(m,150,f+72,312,22,3)f=f+169
end
b.text(16,f+4,e(false,'The houses change every week.'),448,17)b.btn(8,614,464,60,e(false,'Change your mind'),b.go('street'))end
end,
[65]=function(R,e,J,b,bS,F,bZ,B)
return function(d,_,be,t)return R.tx(function()
local n=J.plan(d,_,t or 1)local l={k=d,c=_,b=n,at=n.door,up=0,noise=0,wake=52-d*5+(be or 1)*7,left=8+B(bS(n.r)*1.75),got=0,n=0,seen={}}for w=1,bS(n.r)do if bZ(l,w)=='bed'and not l.bed then l.bed=w end end
l.own,l.goal=l.bed,l.bed
if n.dog then repeat l.dog=F(bS(n.r))until l.dog~=l.at and l.dog~=l.bed end
l.note=e(false,'The lock gave way. You are in the hall. A clock ticks and somebody breathes.')J.get().h=l;b.screen='burgle';return true
end)end
end,
[66]=function(e,J,D,V)
return function(l,a1)l.left,l.n=l.left-1,l.n+1
if a1>0 then l.noise=V(100,l.noise+a1)else l.noise=D(0,l.noise-14)end
if l.up<2 then
if l.noise>=l.wake then l.up=2;l.calm=0;l.goal=l.at;l.say=e(false,'A light came on. The owner is coming to the sound.')
else l.up=l.noise>=l.wake*0.6 and 1 or 0 end
else
if a1>=6 then l.goal=l.at;l.calm=0 end
if l.own~=l.goal then l.own=J.onward(l.own,l.goal,l)else l.calm=(l.calm or 0)+1;if l.calm>=2 then l.goal=l.bed;if l.own==l.bed then l.up=0;l.noise=V(l.noise,12);l.say=e(false,'The owner went back to bed. The springs sighed and all was quiet.')end end end
end
if l.up==2 and l.own==l.at then l.met=true;l.say=e(false,'The door opened and the lamp lit you both.')elseif l.left<=0 then l.met=true;l.own=l.at;l.up=2;l.say=e(false,'It is dawn. The owner came out to make coffee, and here you are.')end
end
end,
[67]=function(R,e,J,b,bl,F,bY,bZ,D,a3,db,dd,cD)
return function(w)local l=J.get().h
if bl(l)or not bY(l,l.at,w)then return false end
return R.tx(function()
local p,r=a3(l,l.at),a3(l,w)local a1=D(2,9+F(5)-db()+(p~=r and 4 or 0))l.note,l.say=(p~=r and e(false,'The third stair creaked. You are here: ')or e(false,'You moved to: '))..b.lower(dd(bZ(l,w)))..'.',nil;l.at=w
if l.dog==w then
l.dog=nil;local j=b.person
if(j.rations or 0)>0 then j.rations=j.rations-1;l.note=e(false,'Two eyes opened in the dark. Count took your food and turned away.')else a1=a1+22;l.note=e(false,'Two eyes opened in the dark. Count barked. You had no food for him.')end
end
cD(l,a1);return true
end)end
end,
[68]=function(R,e,dp,J,x,b,bl,F,bZ,D,db,B,cD)
return function(cn)local l=J.get().h
if bl(l)then return false end
if l.seen[l.at]then b.err=e(false,'You have searched this room.');return false end
return R.tx(function()local w=l.at;local h=dp[bZ(l,w)]or dp.empty;l.seen[w]=true;l.say=nil
local s=D(1,B(h[1]*(0.5+l.k*0.5)*(40+F(80))/100*(cn and 0.8 or 1)))if F(8)==1 then l.note=e(false,'Nothing here, only a floorboard sighed.')else l.got=l.got+s;l.note=e(false,'Found: ')..x(h[1+F(2)])..', '..b.dollars(s)..'.'end
local a1=D(cn and 14 or 4,(cn and 30 or 11)+(w==l.own and 6 or 0)+F(5)-db())cD(l,a1);if not cn and not l.met then cD(l,1)end
return true
end)end
end,
[69]=function(R,e,J,T,b,bl,a0,D,a3)
return function()local l=J.get().h;if bl(l)then return false end
local p=a3(l,l.at)if l.at~=l.b.door and p>1 then b.err=e(false,'No way out from here: go down to the ground floor.');return false end
return R.tx(function()
l.say=nil
if l.at==l.b.door then a0(l);l.note=e(false,'You closed the door behind you. Good manners.');return true end
local az=T.hit((T.run(58)))if az then l.note=e(false,'The frame sighed and a bush took you in like family.')
else b.person.health=D(5,b.person.health-6);l.note=e(false,'Glass, a cactus, a flower bed. In that order. Even the neighbours put on the light.')end
a0(l,not az);return true
end)end
end,
[70]=function(R,d7,bj,e,J,T,b,ai,F,z,a0,D,ae,a3)
return function(k)local l,j,E=J.get().h,b.person,J.get()if not l or l.over or not l.met then return false end
R.tx(function()local q=F(100);l.say=nil
if k==1 then
if q<=T.run(a3(l,l.at)==1 and 72 or 52)then l.note=e(false,'A fence, a garden, somebody\'s washing on your shoulders. Away.');a0(l,F(2)==1)
else l.got=z(l.got/2);j.health=D(5,j.health-12);l.note=e(false,'A bad jump from the window, half of the loot stayed in the flower bed.');a0(l,true)end
elseif k==2 then
if q<=T.sneak(52)and l.left>0 then
l.met,l.calm,l.goal,l.noise=nil,2,l.bed,D(0,l.noise-30)local t=J.near(l,l.at);l.own=l.at==l.bed and t[F(#t)]or J.onward(l.at,l.bed,l)l.note=e(false,'The owner stood two steps away with a lamp, yawned and went back.')
else l.note=e(false,'Your boots showed under the curtain. The owner politely asked them to come out.');l.got=0;a0(l,true)end
else
bj.warm(l.c,15)if q<=8+l.k*2 then
E.kills=E.kills+1;E.ghost=ae()+10+F(20);bj.name(6);j.stress=ai(j.stress+35,0,100);j.mood=ai((j.mood or 60)-30,0,100);bj.warm(l.c,25)
l.note=e(false,'The lamp fell and went out. The owner lay still. A child began to cry.');a0(l,true)d7.openCase(l.c,e(false,'Murder'),150,60,5);l.case=true
elseif q<=50+bj.nerve(j)+bj.armed()then l.note=e(false,'A short struggle in the dark. You are stronger, the door is nearer.');a0(l,true)
else j.health=D(5,j.health-20);l.got=0;l.note=e(false,'The owner had a gun and steady hands. Only salt, but well aimed.');a0(l,true)end
end
return true
end)end
end,
[71]=function(R,bI,cg,N,e,J,x,b,bl,V,eW,a3,dd,B)
return function()local E=J.get();local l=E.h
if not l then b.screen='street';return end
if not l.b then local d,a=l.k,l.c;J.enter(d,a,1);l=J.get().h end
if b.Rules.gate('burgle')then return end
b.header(e(false,'A stranger\'s house'),x(bI[l.k][1])..(l.over and''or e(false,' · moves until dawn ')..l.left))local aD=eW(l)
if b.dry then return end
local q,U,aC,dT,ar=cg.layout(l.b)local aP=b.oy;b.oy=0
N.show(aD)if not bl(l)then for U,w in ipairs(J.near(l,l.at))do
local p,a=a3(l,w);local c,f,m=ar+(a-1)*aC,cg.BASE-p*dT,dd(q[p][a])local t=l.seen[w]and 13 or 15
b.cut(c+4,f+4,aC-7,20);b.box(c+4,f+4,aC-7,20);b.text(c+5,f+6,m,aC-9,t,true)
b.hit(c,f,aC,dT,function()J.step(w)end,m)end end
b.oy=aP
b.bar(408,l.up==2 and e(false,'Owner is up')or l.up==1 and e(false,'He stirs')or e(false,'Noise'),V(100,B(l.noise/l.wake*100)),100)b.bold(16,438,e(false,'In the bag: ')..b.dollars(l.got),400,20)
if not l.over then b.Rules.mark('burgle',440,438)end
local f=b.wrap((l.say and l.say..' 'or'')..l.note,468,444,22,3)+4
if l.over then
b.wrap(l.case and e(false,'You were recognised. Court in three days.')or e(false,'In the morning the paper will say "persons unknown". That is you.'),f,444,22)
b.btn(8,610,464,68,e(false,'Into the night'),function()R.tx(function()J.get().h=nil end);b.screen='street'end)elseif l.met then
for d,y in ipairs({{false,'Run'},{false,'Hide'},{false,'Fight'}})do b.btn(8+(d-1)*156,556,152,72,x(y),function()J.awake(d)end)end
else
local aL=l.seen[l.at]b.btn(8,546,228,60,aL and e(false,'Searched')or e(false,'Search quietly'),function()J.search()end)b.btn(244,546,228,60,aL and e(false,'Searched')or e(false,'Search quickly'),function()J.search(true)end)
b.btn(8,614,228,60,e(false,'Keep still'),J.still)b.btn(244,614,228,60,l.at==l.b.door and e(false,'Leave with the loot')or a3(l,l.at)==1 and e(false,'Out of the window')or e(false,'Way out: the hall'),J.out)
end
end
end,
[72]=function(dm,dn,b,X,F,z)
return function(a,bd)local u,l,t=bd==1 and 5 or 6,bd==3 and 6 or 5,bd==1 and 3 or 4
local aT
for fe=1,60 do
if fe%4==0 then b.pause(3)end
local av,aI,aB={},{},0
for U=1,t do
local ab
for U=1,12 do
local M=F(u*l)if not av[M]then
local j,a2,cH={M},{[M]=true},4+F(5)while#j<cH do
local I={}for y=1,4 do local c,f=(M-1)%u+dm[y],z((M-1)/u)+dn[y];local L=1+c+f*u
if c>=0 and c<u and f>=0 and f<l and not av[L]and not a2[L]then
local c8=0;for i=1,4 do local k,n=c+dm[i],f+dn[i];if k>=0 and k<u and n>=0 and n<l and a2[1+k+n*u]then c8=c8+1 end end
if c8==1 then I[#I+1]=L end
end end
if#I==0 then break end
M=I[F(#I)];a2[M]=true;j[#j+1]=M
end
local k,n=j[1],j[#j]if#j>=4 and X((k-1)%u-(n-1)%u)+X(z((k-1)/u)-z((n-1)/u))>=2 then ab=j;break end
end
end
if not ab then break end
for U,w in ipairs(ab)do av[w]=true end
aI[#aI+1]=ab;aB=aB+#ab-1
end
if#aI==t and(not aT or aB>aT.all)then aT={list=aI,used=av,all=aB};if aB>=t*4.6 then break end end
end
if not aT then aT={list={{1,2,3,4},{u+1,u+2,u+3,u+4},{2*u+1,2*u+2,2*u+3,2*u+4}},used={},all=9}end
a.w,a.h,a.p,a.l,a.b,a.cut=u,l,{},{},{},0
for d,j in ipairs(aT.list)do a.p[d]={j[1],j[#j]};a.l[d]={}end
for w=1,u*l do if not aT.used[w]and F(5)<=2 and#aT.list==t then a.b[#a.b+1]=w end end
a.m=aT.all+7-bd;a.look=F(99999);a.sol=aT.list
end
end,
[73]=function(O,e,b,X,H,z,bY,D,bB)
return function(a,w)local d,dX=bB(a,w)
local M=a.at
local aa=M and a.l[M]if aa and#aa>0 and w~=aa[#aa]and(not d or d==M and dX and aa[1]~=w)and not bY(a,M)then
local k=aa[#aa];local c,f,A,s=(k-1)%a.w,z((k-1)/a.w),(w-1)%a.w,z((w-1)/a.w)if c~=A and f~=s then b.err=e(false,'A wire goes only straight: up, down or sideways.');return end
local t=D(X(A-c),X(s-f));local a8,a9=(A>c and 1 or A<c and-1 or 0),(s>f and 1 or s<f and-1 or 0)for m=1,t do local L=1+c+a8*m+(f+a9*m)*a.w;local I,i=bB(a,L);if I and not(L==w and I==M and i)then b.err=e(false,'That place is taken. Wires must not touch.');return end end
if t>O.wire.left(a)then b.err=e(false,'The reel is empty. Take off what is too long.');return end
for m=1,t do aa[#aa+1]=1+c+a8*m+(f+a9*m)*a.w end
if bY(a,M)then
a.at=nil
local aB=true;for h=1,#a.p do aB=aB and bY(a,h)end
if aB then H(a.cut<=1 and 3 or a.cut<=4 and 2 or 1,e(false,'The switch clicks: it glows, it rings and it turns. No sparks, and that is the best part.'))end
end
return
end
if not d or d==0 then b.err=not M and e(false,'First tap a device or a fuse.')or e(false,'The wire does not reach there.');return end
local bo=a.l[d]if dX then
if#bo==1 and bo[1]==w then a.l[d]={};a.at=nil;return end
if#bo>1 then a.cut=a.cut+1 end
a.l[d]={w};a.at=d
else for h,L in ipairs(bo)do if L==w then if h<#bo then for o=#bo,h+1,-1 do bo[o]=nil end;a.cut=a.cut+1 end;a.at=d;break end end end
if a.cut>=a.m-4 then H(0,e(false,'The whole reel went to scraps. The owner lit a candle without a word.'))end
end
end,
[74]=function(g,Z,Y)
return function(d,c,f)if d==1 then
g.path({c-5,f-2,c-2,f-10,c,f-3,c+2,f-10,c+5,f-2});g.box(c-5,f+8,10,9);g.path({c-5,f+12,c+5,f+12});g.ball(c,f-4,13,2)elseif d==2 then
g.ball(c,f+14,3,1);g.shape({c-15,f+10,c-10,f+2,c-9,f-8,c-3,f-15,c+3,f-15,c+9,f-8,c+10,f+2,c+15,f+10},3)
elseif d==3 then
g.ball(c,f-3,3,1);for h=0,2 do local k=h*2.094+0.4;g.shape(g.oval(c+Z(k)*8,f-3+Y(k)*8,6,5,8),4)end;g.ball(c,f-3,15,2);g.solid(c-9,f+13,18,4)else
g.ball(c-5,f-1,7,4);g.solid(c+6,f-7,8,3);g.ball(c+10,f+4,3,1);g.box(c-16,f-13,32,27)
end
end
end,
[75]=function(b,X,D,V)
return function(d,aF,bi,aR,bG)local bV=bi==bG;local k,n=V(aF,aR),V(bi,bG);local t=D(X(aF-aR),X(bi-bG))if d==1 then if bV then b.ink(k,n-3,t,7)else b.ink(k-3,n,7,t)end
elseif d==2 then if bV then b.ink(k,n-5,t,3);b.ink(k,n+3,t,3)else b.ink(k-5,n,3,t);b.ink(k+3,n,3,t)end
elseif d==3 then for h=0,t-8,14 do if bV then b.ink(k+h,n-4,9,9)else b.ink(k-4,n+h,9,9)end end
else if bV then b.ink(k,n-1,t,3)else b.ink(k-1,n,3,t)end;for h=4,t-4,14 do if bV then b.ink(k+h,n-6,3,13)else b.ink(k-6,n+h,13,3)end end end
end
end,
[76]=function(O,e,g,b,C,eB,H,z,eI,bB,fg)
return function(a,f)local m,ar,ca=eI(a)local an=O.wire.left(a)b.text(16,70,e(false,'Wire on the reel, m: ')..an..e(false,' · scraps ')..a.cut,410,19)local function M(w)return ar+((w-1)%a.w+0.5)*m,ca+(z((w-1)/a.w)+0.5)*m end
g.show('wire'..a.look,8,116,471,548,function()for d,j in ipairs(a.p)do for i=1,2 do
local c,o=M(j[i]);local q=m/2-8
if i==1 then eB(d,c,o)else g.solid(c-4,o-16,8,5);g.solid(c-4,o+12,8,5);g.shape({c-9,o-11,c+9,o-11,c+9,o+12,c-9,o+12},2)end
g.box(c-q,o-q,q*2,q*2);g.box(c-q-3,o-q-3,q*2+6,q*2+6)
end end
for U,w in ipairs(a.b)do local c,o=M(w);local q=m/2-5
for h=0,2 do g.path({c-q,o-q+12+h*(q*0.6),c+q*0.2,o-q+9+h*(q*0.6),c+q,o-q+13+h*(q*0.6)})end
g.shape({c-q,o-q,c+q,o-q,c+q,o+q,c-q,o+q},4)end
for w=1,a.w*a.h do local c,o=M(w);g.ball(c,o,3,1)end
for i=0,3 do g.ball(i%2==0 and ar-4 or ar+m*a.w+4,i<2 and ca-4 or ca+m*a.h+4,4,2)end
g.box(ar-10,ca-10,m*a.w+20,m*a.h+20);g.box(ar-13,ca-13,m*a.w+26,m*a.h+26)end)b.oy=b.oy or 0;local I=b.oy;b.oy=0
for d,aa in ipairs(a.l)do
for h=2,#aa do local aF,cb=M(aa[h-1]);local aR,cc=M(aa[h]);local q=m/2-5
local U,eD=bB(a,aa[h-1]);local U,eE=bB(a,aa[h]);local a8,a9=(aR>aF and 1 or aR<aF and-1 or 0),(cc>cb and 1 or cc<cb and-1 or 0)if eD then aF,cb=aF+a8*q,cb+a9*q end;if eE then aR,cc=aR-a8*q,cc-a9*q end
fg(d,aF,cb,aR,cc)end
for h,L in ipairs(aa)do local U,i=bB(a,L);if not i then local c,o=M(L);local bc=a.at==d and h==#aa;local q=bc and 11 or 6;b.ink(c-q,o-q,q*2+1,q*2+1);if bc then b.cut(c-6,o-6,13,13)end end end
end
for d,j in ipairs(a.p)do for i=1,2 do local c,o=M(j[i]);local q=m/2-8
b.cut(c+q-19,o-q+1,18,20);b.bold(c+q-20,o-q+1,tostring(d),18,17,true)if a.at==d and#a.l[d]>0 and a.l[d][1]==j[i]then for h=4,6 do b.box(c-q-h,o-q-h,(q+h)*2,(q+h)*2)end end
end end
for w=1,a.w*a.h do local c,o=M(w);b.hit(c-m/2,o-m/2,m,m,C(function()O.wire.tap(a,w)end),'nail '..w)end
b.oy=I
b.wrap(a.at and e(false,'Lead wire ')..a.at..e(false,' to its pair with the same number.')or e(false,'Tap a device and lead the wire to the fuse with the same number.'),534,444,23,2)
b.btn(8,594,464,58,e(false,'Call another man'),C(function()a.quit=1;H(0,e(false,'Another man put in the light. You held the ladder.'))end))end
end,
[77]=function(O,e,b,aw,H)
return function(a,d)if a.st~=2 and a.st~=4 then return end
if a.n[d]<1 then b.err=a.st==2 and e(false,'This one is off already.')or e(false,'This one is tight already.');return end
local eF=O.wheel.across(a,d)or a.free
a.n[d]=a.n[d]-1;a.msg=nil
if not eF and aw(a,a.last==d and e(false,'The same nut twice in a row. The wheel creaked and turned sideways.')or e(false,'A neighbouring nut. The wheel went askew.'))then return end
a.free=nil;a.last=d
local an=0;for h=1,5 do an=an+a.n[h]end
if an>0 then return end
if a.st==2 then a.st,a.last,a.msg=3,nil,nil;return end
H(a.err==0 and 3 or a.err==1 and 2 or 1,a.err==0 and e(false,'The wheel sits as if born there. The old one lies in the boot, thinking.')or e(false,'It goes. It wags a little, like a happy dog.'))
end
end,
[78]=function(g,b,Z,ac,Y,dh)
return function(a)local c9,aQ,b8=b.year<1948,a.st==3,a.where==1 and 0.085 or 0
local eu,a_=128,372
local function M(k,c,f)return eu+c*Z(k)-f*Y(k),a_+c*Y(k)+f*Z(k)end
local bw=b8-(aQ and 0.075 or 0)
local function a6(...)local h,I={...},{};for d=1,#h,2 do I[d],I[d+1]=M(bw,h[d],h[d+1])end;return I end
local function E(at,...)g.shape(a6(...),at)end
local function aq(c,f,q,at,n)local k,y=M(bw,c,f);g.ball(k,y,q,at,n)end
local q=c9 and 37 or 34
local function bK(c,f)return M(b8,c,f)end
if a.put==1 then for U,h in ipairs({{46,0},{-46,0}})do local c,f=bK(h[1],h[2]-9);g.shape(g.soft({c-13,f+9,c-10,f-8,c+4,f-12,c+13,f-3,c+13,f+9},1),3)end end
if aQ then
local c,f=bK(150,0);local U,v=M(bw,150,c9 and-42 or-26)g.solid(c-18,v,36,5);local l=f-v-12
for d=0,1 do local k,n=v+5+l*d/2,v+5+l*(d+1)/2;g.path({c-14,k,c+14,n});g.path({c+14,k,c-14,n});g.path({c-11,k,c+17,n});g.path({c+11,k,c-17,n})end
g.solid(c-22,f-8,44,8)if a.put==2 then g.box(c-40,f,80,9)end
local k,n=M(bw,210,-q);g.ball(k,n,5,1);g.ball(k,n,15,2)
local A,s=bK(304,0);dh(A,s-q,q)elseif a.put==2 then local c,f=bK(150,0);g.box(c-40,f-2,80,9)end
local dV=a.where==2 and 6 or 0
do local c,f=M(bw,0,-q+dV);dh(c,f,q)end
if not aQ then local c,f=M(bw,210,-q+dV);dh(c,f,q,true)end
local function ck(c,bu,bP)local j={};for d=0,12 do local i=ac+d*ac/12;j[#j+1]=c+Z(i)*bu;j[#j+1]=bP+Y(i)*bu end;return a6(table.unpack(j))end
if c9 then
g.shape(ck(0,50,-38),4);g.shape(ck(210,50,-38),4);E(1,44,-34,166,-34,166,-27,44,-27)aq(250,-98,12,2);aq(250,-98,5,1);E(1,244,-86,250,-86,250,-60,244,-60)E(3,-24,-92,-24,-126,24,-126,24,-92);E(3,34,-92,34,-126,84,-126,90,-92)g.path(a6(29,-130,29,-40));g.path(a6(94,-86,94,-40));E(1,68,-78,84,-78,84,-74,68,-74)
for d=0,5 do g.path(a6(124+d*13,-82,124+d*13,-52))end
E(1,232,-96,240,-96,240,-40,232,-40)E(1,-44,-140,104,-140,108,-132,-44,-132)E(2,-38,-34,-38,-134,92,-134,100,-96,236,-92,236,-34)else
g.shape(ck(0,42,-26),2);g.shape(ck(210,42,-26),2)
aq(256,-56,8,2,9);E(1,-66,-62,-58,-62,-58,-50,-66,-50)E(1,236,-36,270,-36,270,-27,236,-27);E(1,-74,-36,-44,-36,-44,-27,-74,-27)E(3,12,-82,30,-112,72,-112,72,-82);E(3,79,-82,79,-112,116,-112,150,-82)g.path(a6(76,-116,76,-30));g.path(a6(154,-78,150,-30));E(1,84,-70,100,-70,100,-66,84,-66);E(1,12,-70,28,-70,28,-66,12,-66)
g.path(a6(-60,-58,250,-56))E(2,-66,-26,-68,-66,-56,-78,-6,-84,20,-116,34,-122,112,-122,124,-116,162,-80,246,-72,264,-58,266,-26)end
local dx,dy=M(b8,-124,0)for i=0,3 do g.path({8,dy+i+(8-dx)*b8,471,dy+i+(471-dx)*b8})end
if a.where==1 then local c,f=bK(318,0);g.solid(c-3,f-62,5,62);g.shape({c-22,f-62,c,f-100,c+22,f-62},2);g.shape({c-9,f-68,c+9,f-68,c+9,f-80},1)
elseif a.where==2 then for d,h in ipairs({{58,390,34},{190,398,44},{330,392,50},{424,400,30}})do g.ball(h[1],h[2],h[3],d%2==0 and 4 or 3,7)end
for d=0,14 do local c,f=20+d*31,146+d*47%90;g.path({c,f,c-7,f+16})end
else for d=0,3 do g.solid(40+d*120,396,56,5)end end
for d=0,2 do local c=28+d*170;local f=158+d*47%30;g.path({c,f,c+10,f-8,c+20,f})end
g.hill(150,340,130,70);g.hill(370,340,150,96)end
end,
[79]=function(O,g,bu,b,P,al,C,Z,ac,B,Y)
return function(a)g.show('wheel_n'..(a.st==2 and 1 or 2),8,128,471,432,function()if a.st==4 then g.ball(P,al,20,2)else g.ball(P,al,20,3)end
for d=0,4 do local k=(d+0.5)*2*ac/5-ac/2;g.ball(P+Z(k)*82,al+Y(k)*82,11,1)end
g.ball(P,al,100,2);g.ball(P,al,106,2);g.ball(P,al,121,1);g.ball(P,al,124,2)if a.st==2 then g.ball(P,al+6,bu+8,1,bu-2)else g.ball(P,al,bu,1)end
local j={};for d=0,24 do local k=ac+d*ac/24;j[#j+1]=P+Z(k)*168;j[#j+1]=al+16+Y(k)*160 end
g.path(j);for i=1,2 do local h={};for d=1,#j,2 do h[d],h[d+1]=j[d],j[d+1]-i end;g.path(h)end;g.mark(j)g.path({8,al+16,P-168,al+16});g.path({P+168,al+16,471,al+16});g.lines(8,150,463,9,4)for i=0,3 do g.path({8,(a.st==2 and 422 or 427)+i,471,(a.st==2 and 422 or 427)+i})end
end)local function bW(c,f,q)local j={};for i=0,6 do j[#j+1]=B(c+Z(i*ac/3)*q);j[#j+1]=B(f+Y(i*ac/3)*q)end;b.g:polyline(j)end
for d=1,5 do
local k=(d-1)*2*ac/5-ac/2;local c,o=B(P+Z(k)*58),B(al+Y(k)*58)local t=a.n[d]if a.st==2 and t==0 then b.ink(c-4,o-4,9,9);bW(c,o,10)
elseif a.st==4 and t==0 then for q=1,18 do bW(c,o,q)end
else
bW(c,o,19);bW(c,o,18)if a.st==2 then b.bold(c-18,o-12,tostring(t),36,22,true)else b.ink(c-3,o-3,7,7)end
if a.last and(a.free or O.wheel.across(a,d))then for q=23,26 do bW(c,o,q)end end
end
b.hit(c-32,o-32,64,64,C(function()O.wheel.nut(a,d)end),'nut '..d)
end
end
end,
[80]=function(O,e,ee,g,bM,x,b,C,ex,e1)
return function(a,f)if not a.st then O.wheel.new(a,2)end
for d,v in ipairs(bM)do local c=8+(d-1)*106
if d==a.st then b.bold(c,68,d..'. '..x(v),106,16);b.line(c,90,c+92,90);b.line(c,91,c+92,91);b.line(c,92,c+92,92)else b.text(c,68,d..'. '..x(v),106,16)end end
local I=b.oy;b.oy=0
if a.st==1 or a.st==3 then g.show('wheel_c'..a.st..a.where..(a.put or 0)..(b.year<1948 and 1 or 2),8,128,471,412,function()e1(a)end)else ex(a)end
b.oy=I
local i=e(false,'Mistakes: ')..a.err..e(false,' of 4')if a.st==1 then
local ag=b.wrap(x(ee[a.where][1]),402,444,24,3)
b.bold(16,ag+4,e(false,'What goes under?'),440,20)for d,v in ipairs({e(false,'Stones under the wheels'),e(false,'A board under the jack'),e(false,'Nothing, it stands well')})do b.btn(8,490+(d-1)*56,464,50,v,C(function()O.wheel.prop(a,d)end))end
elseif a.st==3 then
b.wrap(e(false,'The nuts are off and the car is on the jack. The spare is waiting.'),406,444,24,2)b.text(16,462,i,440,18)b.btn(8,500,464,62,e(false,'Put on the spare'),C(function()O.wheel.lift(a)end))
else
b.bold(16,424,i,440,19)local ag=452;if a.msg then ag=b.wrap(a.msg,ag,444,24,2)end
if not a.msg or not a.last then b.wrap((a.free and e(false,'The oil has dripped. Any nut will do now.'))or(not a.last and(a.st==2 and e(false,'Undo the nuts. The number is how many turns are left. Begin with any.')or e(false,'Now tighten each one once. Begin with any.')))
or e(false,'Next but one: the good ones are ringed.'),ag,444,24,3)end
if a.st==2 then b.btn(8,548,464,56,a.free and e(false,'Dripped: take any')or a.oil>0 and e(false,'A drop of oil · once')or e(false,'The oil is gone'),C(function()if a.oil>0 and a.last then a.oil,a.free,a.msg=0,1,nil elseif a.oil>0 then b.err=e(false,'Not needed yet: begin with any.')end end))end
end
end
end,
[81]=function(g,X)
return function(q,d,c,f)if q==1 then
if d==1 then g.solid(c-5,f-24,10,5);g.path({c-20,f+4,c+20,f+4});g.shape({c-26,f-14,c-18,f-19,c+18,f-19,c+26,f-14,c+26,f+18,c-26,f+18},3)elseif d==2 then g.solid(c-14,f-20,28,6);g.solid(c-2,f-14,5,12);g.ball(c,f+4,10,2);g.box(c-26,f-2,52,12)
elseif d==3 then g.limb(c-8,f-4,3,c-24,f-22,3,2);g.ball(c,f,8,1);g.ball(c,f,20,3)elseif d==4 then for h=-2,2 do g.path({c+h*6,f-10,c+h*6,f+16})end;g.solid(c-18,f-18,36,6);g.shape({c-16,f-12,c+16,f-12,c+13,f+20,c-13,f+20},2)else g.ball(c,f-14,18,4,6);g.box(c-10,f-10,20,12);g.shape({c-20,f+2,c+20,f+2,c+14,f+20,c-14,f+20},3);g.solid(c-24,f-2,8,4)end
else
if d==1 then g.solid(c-18,f-22,8,7);g.solid(c+10,f-22,8,7);g.path({c-18,f,c-8,f});g.path({c+8,f,c+18,f});g.path({c+13,f-5,c+13,f+5});g.box(c-25,f-15,50,34)elseif d==2 then for i=0,2 do g.path({c-26,f+i,c-14,f-12+i,c-2,f+i,c+10,f+12+i,c+26,f-4+i})end;g.ball(c-25,f,4,1);g.ball(c+25,f-4,4,1)
elseif d==3 then for h=0,5 do g.path({c-15,f-12+h*5,c+15,f-9+h*5})end;g.solid(c-5,f-24,10,8);g.box(c-15,f-16,30,36)elseif d==4 then for h=-2,2 do g.solid(c+h*8-2,f-24+X(h)*3,5,9)end;g.shape({c-22,f-8,c-14,f-16,c+14,f-16,c+22,f-8,c+22,f+4,c-22,f+4},1);g.box(c-10,f+4,20,16)
else for h=-1,1 do local k=c+h*16;g.solid(k-2,f-24,4,8);g.box(k-4,f-16,8,14);g.solid(k-6,f-2,12,7);g.path({k,f+5,k,f+16,k+5,f+18})end end
end
end
end,
[82]=function(O,e,dt,g,x,b,C,Z,af,b0,ac,Y)
return function(a,f)b.text(16,70,e(false,'Minutes left: ')..a.t,400,19)local function M(q,d)return 46+(d-1)*79,q==1 and 196 or 346 end
g.show('motor',8,116,471,448,function()for q=1,2 do for d=1,5 do local c,o=M(q,d);b0(q,d,c,o)end end
g.ball(438,196,12,1);for d=0,3 do local k=d*ac/2+0.6;g.shape(g.oval(438+Z(k)*20,196+Y(k)*20,11,9,8),2)end
for d=0,2 do local n=250+d*46;for h=0,3 do g.path({412,n+8+h*8,464,n+8+h*8})end;g.box(410,n,56,40)end
g.shape({404,152,471,152,471,402,404,402},2);g.lines(404,402,67,14,3);g.box(404,402,67,14)for q=1,2 do local o=q==1 and 196 or 346;for i=0,q==1 and 5 or 1 do if q==2 or i==0 or i==5 then g.path({20,o+34+i,404,o+34+i})end end
for d=1,5 do local c=M(q,d);g.path({c,o+22,c,o+34})end end
end)local I=b.oy;b.oy=0
for q=1,2 do
b.bold(14,q==1 and 132 or 282,q==1 and e(false,'Petrol')or e(false,'Spark'),200,17)for d=1,5 do
local c,o=M(q,d)if a.pr==q and a.pk==d then for h=0,2 do b.box(c-36+h,o-30+h,72-h*2,58-h*2)end end
local m=a.s[af(q,d)];local Q=c+26
b.cut(Q-13,o+24,26,26);b.box(Q-13,o+24,26,26);b.box(Q-12,o+25,24,24)if m==1 then b.g:polyline({Q-7,o+37,Q-2,o+43,Q+8,o+30});b.g:polyline({Q-7,o+38,Q-2,o+44,Q+8,o+31})elseif m==2 then for i=0,1 do b.line(Q-7+i,o+30,Q+7+i,o+44);b.line(Q+7+i,o+30,Q-7+i,o+44)end
else b.ink(Q-2,o+35,5,5)end
b.text(c-38,o+54,x(dt[q][d]),76,13,true)b.hit(c-38,o-32,76,54,C(function()a.pr,a.pk=q,d end),'part '..q..d)b.hit(Q-22,o+22,44,34,C(function()O.motor.look(a,q,d)end),'look '..q..d)end
end
b.oy=I
b.wrap(a.msg or O.motor.sign(a),424,444,25,3)
b.btn(8,512,464,62,a.pr and e(false,'Replace: ')..b.lower(x(dt[a.pr][a.pk]))..e(false,' · 8 min')or e(false,'Tap a part to replace it'),C(function()if a.pr then O.motor.swap(a)end end))b.btn(8,582,464,68,e(false,'Start it · 2 min'),C(function()O.motor.start(a)end))
end
end,
[83]=function(a5,e,b)
return function(a,f,aZ)if a.tried then f=b.wrap(e(false,'You did not manage it yourself. The mechanic is left.'),f,444,22,2)+4 end
local W=560
if not a.tried then b.btn(8,W,464,56,a.broken=='wheel'and e(false,'Change the wheel yourself')or e(false,'Look for the fault yourself'),function()a5.self(a,aZ)end)end
b.btn(8,W+62,464,56,e(false,'Call a mechanic · 50 min, ')..b.dollars(a5.price(a,aZ)),function()a5.hire(a,aZ)end)b.btn(8,W+124,464,56,e(false,'Wait for a kind soul · 2.5 h'),function()a5.wait(a,aZ)end)
end
end,
[84]=function(R,a5,e,b,F,ae)
return function(s)local j=b.person
if s.cond>=9 then b.err=e(false,'Nothing to mend.');return false end
if a5.day==ae()then b.err=e(false,'You have lain under the car today already.');return false end
if j.energy<22 then b.err=e(false,'You need 22 energy.');return false end
if not b.Week.spend(120)then return false end
return R.tx(function()a5.day=ae();j.energy=j.energy-12;return a5.begin(s.kind=='car'and F(3)>1 and'motor'or'wheel','fix_home','transit',{v=s.id})end)end
end,
[85]=function(aY,e,x,b,P,C,z,eX,e_)
return function(a,bp,f,W,e7)local u=aY[a.n][bp]for d=1,4 do
local ag=f+(d-1)*64
b.card(8,ag,464,60,C(function()P.pick(a,d);a.side=bp end))if a.at==d and a.side==bp then b.ink(8,ag,9,60)end
local j=eX(a,bp,d)b.wrapAt('«'..x(e_(a,bp,d))..'»',24,ag+4,438,19,j and 1 or 2)
if j then b.text(24,ag+36,j,438,15,true)end
end
f=f+260
b.text(16,f,e(false,'Evidence: tap to read'),448,16)for i=1,#a.ev do
local c,ag=8+(i-1)%2*234,f+22+z((i-1)/2)*44
local h=aY[a.ev[i][1]][8][a.ev[i][2]]b.card(c,ag,230,40,C(function()P.ev(a,i)end))
if a.e==i then b.ink(c,ag,7,40)end
b.text(c+14,ag+10,x(h[1]),210,17,true)end
f=f+22+z((#a.ev+1)/2)*44
if a.e then local h=aY[a.ev[a.e][1]][8][a.ev[a.e][2]];b.wrapAt(x(h[1])..': '..x(h[2]),16,f+2,444,19,2)end
b.btn(8,W,228,48,e(false,'Press · ')..(a.left or 0),C(function()P.press(a)end))
b.btn(244,W,228,48,e(false,'Present'),C(function()e7(a)end))end
end,
[86]=function(aY,cf,O,e,x,b,H,D)
return function(a,s)local y=s>0 and math.abs(s-O.judge.right(a))or 0
local dY=' '..e(false,'In truth: ')..(a.g==1 and e(false,'guilty')or e(false,'innocent'))..e(false,', the liar was ')..b.lower(x(aY[a.n][a.lies][1]))..'.'
if a.g==1 and s==0 then H(0,e(false,'You let the guilty one go. In the evening flowers came from them, which is the worst part.')..dY)elseif a.g==0 and s>0 then H(0,e(false,'You convicted an innocent person. A week later the real culprit was found.')..dY)
elseif s==0 then H(D(1,3-(a.miss or 0)),e(false,'Not guilty. They looked for their hat a long time, though it was in their hands.'))else H(D(1,(y==0 and 3 or y==1 and 2 or 1)-(a.miss or 0)),y==0 and e(false,'Guilty, and the sentence fits. The room rose in silence.')or(s>O.judge.right(a)and e(false,'Guilty, but you were too harsh.')or e(false,'Guilty, but got off lightly.'))..' '..e(false,'The fitting sentence: ')..b.lower(O.judge.right(a)==5 and O.judge.top()or x(cf[O.judge.right(a)]))..'.')end
end
end,
[87]=function(aY,cf,O,ea,e,ej,x,b,ep,C,es)
return function(a)if not a.ev then O.judge.new(a,a.lv or 1)end
local h=aY[a.n]if a.vote then
ep(h,72,2)b.wrapAt(a.msg or x(h[5]),122,102,346,21,4)b.wrap((a.won==6 and e(false,'The prosecution\'s witness lied. ')or a.won==7 and e(false,'The defence\'s witness lied. ')or e(false,'You did not find the liar. '))
..e(false,'The law suggests: ')..(1+h[4]==5 and b.lower(O.judge.top())or b.lower(x(cf[1+h[4]])))..'. '..(a.cir<0 and x(ej[a.ct])or a.cir>0 and x(ea[a.ct])or e(false,'There are no special circumstances.')),196,444,22,4)
b.btn(8,296,464,52,e(false,'Not guilty'),C(function()O.judge.rule(a,0)end))b.text(16,356,e(false,'Guilty:'),448,19)for d=1,5 do b.btn(8,380+(d-1)*48,464,44,d==5 and O.judge.top()or x(cf[d]),C(function()O.judge.rule(a,d)end))end
return
end
b.btn(8,70,228,44,'',C(function()a.side,a.at=6,nil end));b.text(14,82,x(h[6][1]),216,17,true)b.btn(244,70,228,44,'',C(function()a.side,a.at=7,nil end));b.text(250,82,x(h[7][1]),216,17,true)b.ink(a.side==6 and 12 or 248,108,220,4)b.wrapAt(a.msg or x(h[5])..e(false,' Mistakes ')..(a.miss or 0)..'/3.',16,120,448,18,1)
es(a,a.side,142,630,O.judge.show)end
end,
[88]=function(ah,aA,e,J,eg,ek,x,b,G,ai,D,B)
return function(j,d,bg,ff)local v=j.traits
if d=='eye'and v.eye then d='blind'end
if d=='deaf'or d=='shell'or d=='lame'then v[d]=v[d]or true
else
if v[d]then return nil end
v[d]=1
for U,h in ipairs(aA[d][3])do j.stats[h[1]]=D(1,j.stats[h[1]]-h[2])end
end
j.health=D(8,j.health-15);j.mood=ai((j.mood or 60)-25,0,100);j.stress=ai((j.stress or 0)+25,0,100)
if ff then j.pension=D(j.pension or 0,B((b.Civic.meanWeeklyWage(G.Cities()[G.S(b.hero)or j.startCid or 1])or 20)*0.35))end
local m=(bg and bg..' 'or'')..x(b.Story.TRAITS[d][1])..e(false,': this is for life.')eg.add(m,true);b.log(e(false,'Lasting injury'),m)
local L=b.Jobs.current
if L and not ah.f then local aw=J.unfit(j,L.roleId,L.craftId,L.load);if aw then b.Jobs.quit();m=m..' '..e(false,'The job had to go.')end end
if not ah.f then ek.push('maimed',{n=m})end
return m
end
end,
[89]=function(R,aA,e,J,b,V)
return function(d)local j,t=b.person,J.price()
local bb=j.vet and true
if not bb and j.cash<t then b.err=e(false,'You need ')..b.dollars(t)..'.';return false end
if not b.Week.spend(180)then return false end
return R.tx(function()if not bb then j.cash=j.cash-t end
j.traits[d]=2;for U,h in ipairs(aA[d][3])do j.stats[h[1]]=V(10,j.stats[h[1]]+1)end
b.Body.msg=d=='arm'and e(false,'The artificial arm creaks and is the first to shake hands. You will get used to it in a week.')or e(false,'The artificial leg knocks louder than a boot. But you walk by yourself.')
return true
end)end
end}