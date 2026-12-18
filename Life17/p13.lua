return{[1]=function(C,b,s,bq,h,a,y,ak,P,L,u,J,H,E,aq,S,_,F,x,aE,T)
return function(p)
local e,l,m=h.m,a.person,y.S(a.hero)or 1
if not e or e.over then return false end
return C.tx(function()local au=bq[e.k][2]e.left=e.left-1
if p==5 then e.knife=true;e.fear=e.fear+45;e.rage=e.rage+10+au*4//5;e.say=au>=45 and b(-6020)or b(-6021)
elseif p==e.cue then
if u(100)<=s.mugOdds()then e.fear=e.fear+30;e.say=({b(-6022),b(-6023),b(-6024),b(-6025)})[p]
else e.fear=e.fear+10;e.rage=e.rage+10;e.say=b(-6026)end
else e.rage=e.rage+22+au//5;e.say=({b(-6027),b(-6028),b(-6029),b(-6030)})[p]end
e.fear,e.rage=E(100,e.fear),E(100,e.rage)local ao=e.knife and 2 or 1
if e.rage>=100 then
T(m,8+ao*6)if e.knife and u(100)<=22 then
h.kills=h.kills+1;S(8);aE(l,e.n);T(m,30);l.stress=L(l.stress+35,0,100);l.mood=L((l.mood or 60)-30,0,100);h.ghost=F()+10+u(20)
local j=P(m,b(-6031),200,90,25)if a.Past then a.Past.add(b(-6032),true)end
return aq(e,true,b(-6033)..a.dollars(e.n)..b(-6034)..(j and b(-3456)or''))
end
S(-1)if u(100)<=L(40+au-_(l)-ak(),10,90)then
local aY=E(l.cash,x(l.cash*0.15)+u(6));l.cash=l.cash-aY;l.health=H(6,l.health-12-J(au/4));l.stress=L(l.stress+12,0,100)local j=P(m,b(-6035),30,7,10)
return aq(e,false,b(-6036)..(aY>0 and b(-6037)..a.dollars(aY)..b(-6038)or'.')..(j and b(-6039)or''))
end
l.health=H(6,l.health-5)return aq(e,false,b(-6040)..(P(m,b(-6035),30,7,0)and b(-6041)or''))
elseif e.fear>=100 then
T(m,8+ao*8);aE(l,e.n);S(2+ao);l.stress=L(l.stress+6+ao*5,0,100)local j=P(m,b(-6042),40+e.n,10+ao*9)return aq(e,true,b(-6043)..a.dollars(e.n)..'. '..(j and b(-6044)or b(-6045)))
elseif e.left<=0 then
T(m,8);local as=u(100)<=a.Odds.run(60)local j=not as and P(m,b(-6035),30,7,40)return aq(e,false,b(-6046)..(j and b(-6047)or b(-6048)))
end
e.cue,e.v=u(4),u(2)return true
end)end
end,
[2]=function()
return function(k,i,c,g)k.path({i+4*g,c+5*g,i+9*g,c+9*g});k.limb(i-18*g,c+13*g,7*g,i+8*g,c+8*g,6*g,2)
for d=0,3 do k.path({i+(-19+d*12)*g,c-2*g,i+(-14+d*12)*g,c-2*g});k.shape(k.soft({i+(-25+d*12)*g,c-(20+(d%3>0 and 4 or 0))*g,i+(-13+d*12)*g,c-(20+(d%3>0 and 4 or 0))*g,i+(-13+d*12)*g,c+8*g,i+(-25+d*12)*g,c+8*g}),2)end
k.lines(i-16*g,c+24*g,34*g,26*g,3);k.box(i-17*g,c+24*g,35*g,26*g)
k.shape(k.soft({i-27*g,c-20*g,i+25*g,c-20*g,i+25*g,c+18*g,i+14*g,c+27*g,i-14*g,c+27*g,i-27*g,c+18*g},2),2)end
end,
[3]=function(aQ,bc)
return function(k,j,bb)if bb and j==1 then
k.ball(393,262,4);k.ball(401,262,4);k.solid(378,268,38,4);k.shape(k.soft({380,272,414,272,426,306,368,306},2),4)
for d=0,3 do k.limb(352+d*4,318-d*4,6,420+d*6,316-d*5,5,2)end
k.shape(k.soft({340,312,430,310,440,322,412,342,366,344},2),3);k.lines(356,344,44,22,3);k.box(354,344,48,22)elseif bb then aQ(k,392,300,1.25);for d=0,9 do local p=d*0.6283;k.path({396+math.cos(p)*50,292+math.sin(p)*46,396+math.cos(p)*(60+d%2*8),292+math.sin(p)*(56+d%2*8)})end
elseif j==1 then bc(k,366,296,1);bc(k,428,302,-1)for o=0,1 do for d=0,2 do local p,r=340+o*114,276+d*16;k.path({p,r,p+(o==0 and-5 or 5),r+4,p,r+8})end end
elseif j==2 then
k.man(428,346,58,{coat=1,legs=1,hat='helm',belt=true});k.lamp(396,350,104)
for d=0,8 do local p=d*0.7;k.path({396+math.cos(p)*18,254+math.sin(p)*16,396+math.cos(p)*27,254+math.sin(p)*24})end
for t=0,8 do k.path({330,236+t*15,366,246+t*12})end;for t=0,8 do k.path({336+t%2*14,238+t*15,336+t%2*14,252+t*14})end;k.path({366,232,366,352})
for t=0,2 do for d=0,4 do k.path({336+d*27+t%2*12,354+t*6,350+d*27+t%2*12,354+t*6})end end
elseif j==3 then aQ(k,364,292,0.98);aQ(k,430,298,0.98)else
k.shape({398,232,424,232,440,262,424,268,432,276,404,330,392,300},2)for d=0,2 do k.path({386+d*5,296+d*6,396+d*3,290+d*7})end
k.limb(352,352,17,398,304,13,3);k.ball(404,344,4);k.ball(404,360,4)k.path({396,232,392,366});k.lines(332,234,62,132,4);k.slope(396,236,66,128,7)end
end
end,
[4]=function(bj,C,bm,b,s,h,w,a,J,aS)
return function()local e,k=h.m,a.Pen
if not e then a.screen='street';return end
if a.Rules.gate('mug')then return end
a.header(b(-5996),e.over and(e.win and b(-6049)or b(-6050))or b(-6051)..e.left)local j=e.over and(e.win and 1 or 3)or e.cue
k.show('lane',8,92,471,372,function()
k.mark(k.oval(198,264,82,108,24));k.mark({92,376,112,342,160,328,236,328,286,342,304,376})k.lamp(62,346,214)k.shape({366,104,374,116,386,118,376,128,362,126,356,114},2,2)for o=-1,1,2 do local i=240+o*232
for t=0,12 do local p,r=92+t*20,150+t*12;k.path({i,p,i-o*150,r});for n=0,3 do local z=(n+(t%2)*0.5)/4;if z<1 then k.path({i-o*150*z,p+(r-p)*z,i-o*150*z,p+20+(r+12-p-20)*z})end end end
k.mark({i,92,i-o*150,150,i-o*150,300,i,352})end
for d=0,2 do k.house(206+d*36,300,26+d%2*6,true)end
for t=0,5 do local c=306+t*t*2.6;for d=0,11 do local g=20+t*9;local i=240+(d-5.5+t%2*0.5)*g;k.path({i-g*0.4,c+2,i-g*0.2,c,i+g*0.2,c,i+g*0.4,c+2})end end
end)a.rest()local bE=a.oy;a.oy=0
a.Face.who(96,160,2.04,{name='stranger '..e.k..e.n,fem=e.k==4,age=({34,52,41,74,61})[e.k],craftId=({11,16,21,12,14})[e.k]},(j==3 or e.rage>e.fear+25)and 2 or nil)a.rest()a.cut(0,373,480,18);a.ink(8,373,464,2)a.cut(324,226,146,146);a.box(324,226,146,146);a.box(327,229,140,140)
k.show('hands'..j..(e.over and'x'or''),330,232,464,366,function()a.pause(3);s.hands(k,j,e.over)end)a.oy=bE
if a.dry then return end
if e.over then
a.wrap(e.say,372,444,28,8)a.btn(8,610,464,68,b(-6052),function()C.tx(function()h.m=nil;return true end);a.screen='street'end);return
end
a.bar(358,b(-6053),e.fear,100);a.bar(388,b(-6054),e.rage,100)local c=a.wrap(e.say and aS(e.say)or'',420,404,21,2)a.bold(16,464,aS(w(bm[e.cue][e.v])),448,21)for d,I in ipairs(bj)do a.btn(8+(d-1)%2*236,498+J((d-1)/2)*60,228,55,aS(w(I)),function()s.answer(d)end)end
a.btn(8,620,228,54,e.knife and b(-6055)or b(-6056),function()if e.knife then a.err=b(-6057)else s.answer(5)end end)a.btn(244,620,228,54,b(-6058),function()C.tx(function()h.m=nil;return true end);a.err=b(-6059);a.screen='street'end)
a.Rules.mark('mug',440,420)end
end,
[5]=function(C,ag,b,ai,h,a,y,aN,F)
return function(d,aB)local m,l=y.S(a.hero),a.person
local r,n=ag[d],ai[aB]
if#h.gang<d then a.err=b(-6078)..d..'.';return false end
if h.bigDay and F()-h.bigDay<30 then a.err=b(-6079).. 30-(F()-h.bigDay)..'.';return false end
if not aN(35,240)then return false end
return C.tx(function()h.last,h.bigDay=F(),F();h.jobs=h.jobs+1;l.energy=l.energy-35;h.pick=nil
return a.Hands.gig('safe',{id='big',c=m,k=d,p=aB,lv=d,dark=1,back='street'})end)end
end,
[6]=function(C,ag,b,ai,h,w,a,y,P,L,am,u,J,aR,H,E,S,_,x,aE,T)
return function(d,aB,aa,j)local m,l=y.S(a.hero)or 1,a.person
local r,n=ag[d],ai[aB]local a3=j and j.bags or 3
return C.tx(function()if j and not j.alarm and a3==0 then T(m,6);return j.quit and b(-6080)or P(m,b(-6081),60,20,10)and b(-6082)or b(-6083)end
local aA=u(100)<=L(58+am()-r[4]+_(l)/2-n[2]-J(aR(m)/4)-(j and j.alarm and 34 or 0)+(a.Odds.s(4)-5)*3,6,94)T(m,25+d*10)local g=w(r[1])..'. 'if aA then
local q=x(r[3]*n[3]*(0.35+a3*0.25)*(80+u(40))/100);local Y=x(q/(1+#h.gang*0.5));aE(l,Y);S(6+d*4)
for ac,e in ipairs(h.gang)do e.l=E(100,e.l+10);e.s=E(60,e.s+2)end
g=g..b(-6084)..a.dollars(q)..b(-6085)..a.dollars(Y)..'.'else
l.health=H(5,l.health-10-u(15));local e=h.gang[u(#h.gang)]
g=g..b(-6086)if e and u(2)==1 then for R,i in ipairs(h.gang)do if i==e then table.remove(h.gang,R);break end end;g=g..e.n..b(-6087)end
end
if P(m,b(-6088),150,45,aA and 0 or 30)then g=g..b(-6089)end
a.log(b(-6090),g)return g
end)end
end,
[7]=function(C,bn,b,s,h,a,y,ak,aN,P,L,am,u,J,H,E,S,_,F,T)
return function(a0)local m,l=y.S(a.hero),a.person
local X,aD=s.boss(m)if#h.gang<1 and a0~=3 then a.err=b(-6091);return false end
if not aN(28,180)then return false end
return C.tx(function()h.last=F();l.energy=l.energy-28
local ba=am()+_(l)/2+ak()+(h.turf[m]or 0)/4
local g
if a0==2 then
if u(100)<=a.Odds.calc(34+J(h.rep/3),{{k=5,w=5},{k=4,w=2}})then local q=12+u(10);h.turf[m]=E(90,(h.turf[m]or 0)+q);g=X..b(-6092)
else S(-2);g=X..b(-6093)end
elseif a0==1 then
T(m,12)if u(100)<=L(50+ba-aD,8,92)then local q=18+u(14);h.turf[m]=E(100,(h.turf[m]or 0)+q);S(4);g=b(-6094)
else l.health=H(5,l.health-10-u(12));h.turf[m]=H(0,(h.turf[m]or 0)-10);for ac,e in ipairs(h.gang)do e.l=e.l-8 end;g=b(-6095)..X..b(-6096)end
else
T(m,35)if u(100)<=L(22+ba-aD/2,5,80)then
h.kills=h.kills+1;h.dead[m]=(h.dead[m]or 0)+1;h.turf[m]=E(100,(h.turf[m]or 0)+45);S(14);l.stress=L(l.stress+30,0,100);h.ghost=F()+8+u(20)g=X..b(-6097)
if a.Past then a.Past.add(y.title(y.Cities()[m])..b(-6098),true)end
if P(m,b(-6031),200,100,15)then g=g..b(-6099)end
elseif u(100)<=22 then l.health,l.alive,l.deathCause=0,false,'violence';l.deathNote=X..b(-6100);bn.checkDeathBio();return true
else l.health=H(4,l.health-35);S(-3);h.vend=F()+5+u(12);g=X..b(-6101)end
end
if(h.turf[m]or 0)>=100 and not h.crown then h.crown=true;if a.Past then a.Past.add(b(-6102)..y.title(y.Cities()[m])..b(-6103))end end
a.log(b(-6104),g);a.err=g
return true
end)end
end,
[8]=function(C,ag,b,s,ai,h,w,a,y,ak,am,J,aR,_,x)
return function()local l,m=a.person,y.S(a.hero)local z=m and y.Cities()[m];if z and z.ghost then m=nil end
a.header(b(-6166),s.title()..(h.kills>0 and b(-6167)..h.kills or''))
a.bar(80,b(-6168),h.rep,100);a.bar(108,b(-6169),aR(m),100)a.text(16,134,b(-6170),448,16)
a.tabs({b(-6171),b(-6161),b(-6172)})if not m then a.wrap(b(-6173),220,444,26);a.bottom(a.back);return end
if a.filter==1 then
a.btn(8,206,152,50,b(-6174),s.pocket)
a.btn(164,206,152,50,b(-6175),s.shoplift)a.btn(320,206,152,50,b(-6176),s.mug)local bH,bJ=a.Odds.caught(m,14)a.text(16,259,b(-6177)..bH..b(-6178)..a.Odds.why(bJ,2),448,15)a.bold(16,277,b(-6179),448,17)
for d,I in ipairs(s.DWELL)do a.btn(8+(d-1)%2*236,298+J((d-1)/2)*60,228,54,w(I[1]),function()s.scout(d)end)end
a.bold(16,424,b(-6180),448,18)if h.pick then
for d,n in ipairs(ai)do a.btn(8,450+(d-1)*58,464,52,w(n[1]),function()s.big(h.pick,d)end)end
a.btn(8,626,464,52,b(-6181),function()h.pick=nil end)else
for d,r in ipairs(ag)do a.btn(8,450+(d-1)*58,464,52,w(r[1])..b(-6182)..d..b(-6183)..a.dollars(x(r[3]*1.4)),function()h.pick=d end)end
a.text(16,634,b(-6184),448,16)end
elseif a.filter==2 then
local c=206
for d,e in ipairs(h.gang)do
a.card(8,c,464,58);a.Face.who(13,c+2,0.46,{name=e.n,cid=e.c or 1,fem=e.f,craftId=1},e.l<35 and 2 or nil)
a.bold(72,c+6,e.n,200,19);a.text(72,c+32,b(-6185)..e.s..b(-6186)..e.l,270,17)a.btn(352,c+7,112,44,b(-6187),function()C.tx(function()table.remove(h.gang,d)end)end);c=c+63
end
a.text(16,c+2,b(-6188)..a.dollars(h.inc or 0)..b(-6189),448,17);c=c+28
if#h.gang<5 then
for ac,e in ipairs(s.recruits(m))do if c<620 then
a.card(8,c,464,58);a.Face.who(13,c+2,0.46,{name=e.n,cid=e.c,fem=e.f,craftId=1})a.bold(72,c+6,e.n,200,19);a.text(72,c+32,b(-6185)..e.s..b(-6190),270,17)
a.btn(332,c+7,132,44,b(-6191)..a.dollars(e.s*2),function()s.hire(e)end);c=c+63 end end
end
else
local X,aD=s.boss(m);local af=h.turf[m]or 0
a.bar(214,y.title(z),af,100)local c=a.wrap(af>=100 and b(-6192)or b(-6193)..X..b(-6194)..aD..b(-6195)..x(am()+_(l)/2+ak())..'.',246,444,25,3)+8
if af<100 then
a.btn(8,c,464,56,b(-6196),function()s.fight(1)end)a.btn(8,c+62,464,56,b(-6197),function()s.fight(2)end)a.btn(8,c+124,464,56,b(-6198),function()a.confirm(b(-6199),b(-6200),function()s.fight(3)end,b(-6201))end)
end
c=c+(af<100 and 190 or 6)a.btn(8,c,464,56,b(-6202)..(h.cop[m]and b(-6203)or a.Power.knownChief(m)==false and b(-6204)or b(-6205)),s.bribe)c=c+70
for j,n in pairs(h.turf)do if c<650 then a.text(16,c,y.title(y.Cities()[j])..': '..n..b(-6206)..a.dollars(s.income(j)),448,18);c=c+25 end end
if c<640 then a.wrap(b(-6207),c+4,444,22)end
end
a.bottom(a.back)end
end,
[9]=function(bl,ah,b,bs,w,bu,a,aL,E,bG,bI)
return function(j,c)if not j.tr then ah.purse.new(j,j.lv or 1)end
local q=E(bI(j),8)a.bold(16,c,b(-6225),200,19);a.text(190,c+2,b(-6226)..(j.stop-j.pos),240,17)
c=c+40
for d=0,q-1 do local n=j.pos+d;local i=12+d*57
if n<=j.stop then bG(i,c,j.tr[n]);a.text(i-2,c+54,w(bu[j.tr[n]]),60,14,true)if n==j.stop then a.ink(i+4,c+70,48,3)end
else a.text(i,c+22,'?',56,20,true)end
end
a.box(10,c+6,58,48);a.box(11,c+7,56,46)
c=c+80
a.card(8,c,160,170);a.Face.who(16,c+8,1.35,{name='m'..j.who,cid=1,fem=false,age=25+j.who%45},j.al>=50 and 2 or nil)local K,N=196,c+6
a.box(K,N,268,158);a.line(K+134,N,K+134,N+158)if j.st==0 then for d=0,2 do a.ink(K+140,N+30+d*44,10,10)end
else a.line(K+134,N,K+190,N+60);a.line(K+190,N+60,K+134,N+158)end
a.box(K+160,N+92,80,46);a.ink(K+160,N+92,80,3)if j.st>=2 then for d=0,1 do a.ink(K+186+d*14,N+64,6,40)end end
if j.st>=3 then a.ink(K+176,N+74,48,24);a.cut(K+196,N+80,8,6)end
c=c+180
a.bar(c,b(-6227),j.al,100)local bD=ah.purse.noise(j)a.text(16,c+28,b(-6228)..bD..b(-6229)..bl[j.tr[j.pos]]..')'..(j.dz>0 and b(-6230)or''),448,17)
if j.msg then a.wrap(j.msg,c+52,444,22,2)end
c=c+96
a.btn(8,c,464,66,w(bs[j.st+1])..' · '..j.st+1 ..'/4',aL(function()ah.purse.work(j)end))a.btn(8,c+72,228,60,b(-4784),aL(function()ah.purse.wait(j)end))a.btn(244,c+72,228,60,b(-6231)..j.ds,aL(function()ah.purse.talk(j)end))
end
end,
[10]=function(aJ,a,F,bg)
return function(m)local Z,bi,ay={},{},a.current()for d=1,24 do
local R=bg(m*37+d,981+F(),#aJ);local v=aJ[R];local e=v[9]local aP=#Z==3
if not bi[R]and a.year>=(v[12]or 0)and(not e or e[1]<=e[2]and ay>=e[1]and ay<=e[2]or e[1]>e[2]and(ay>=e[1]or ay<=e[2]))and(v[10]~=nil)==aP then bi[R]=true;Z[#Z+1]=v;if#Z==4 then break end end
end
if#Z<4 then for ac,v in ipairs(aJ)do if v[10]and bg(m+F(),985,4)==1 then Z[#Z+1]=v;break end end end
return Z
end
end,
[11]=function(C,aI,U,b,h,a,y,aK,aM,H,F)
return function(a8)local l,m,v=a.person,y.S(a.hero),aM(a8)if not m or not v then return false end
if h.day==F()then a.err=b(-6269);return false end
if l.energy<v[6]+6 then a.err=b(-2105);return false end
if aI.cur and not aI.cur.stars then a.screen='hands';return false end
if not aK.spend(v[5])then return false end
return C.tx(function()h.day=F();l.energy=l.energy-v[6];l.satiety=H(0,l.satiety-5)
local bA=U.craftLevel(l,v[8])>=45 and 3 or U.craftLevel(l,v[8])>=15 and 2 or 1
return aI.gig(v[4],{id=a8,c=m,lv=bA,dark=v[10]and 1 or nil,back='gigs'})end)end
end,
[12]=function(U,b,s,A,h,w,a,aM,E,x)
return function(j,aa)local W,l=j.gig,a.person
if s.ENDS[W.id]then return s.ENDS[W.id](j,aa,W)or''end
local v=aM(W.id);if not v then return''end
h.n=h.n+1
local q=x(s.pay(W.c,v)*({0.25,0.75,1,1.35})[aa+1]*(A.has('deft')and 1.25 or 1))if j.quit then q=0 end
l.cash=l.cash+q
local g=q>0 and b(-6270)..a.dollars(q)..'. 'or b(-6271)local a_=({0,1,2,3})[aa+1];if a_>0 then U.gainCraft(l,v[8],a_);g=g..U.craftName(v[8])..' +'..a_..'. 'end
if aa==3 then l.mood=E(100,(l.mood or 60)+6);if not v[10]then a.Politics.addFame(W.c,2);g=g..b(-4970)end end
if v[10]then
local I=v[10];a.Street.name(1)local bC=A.caught(W.c,I[2]+(aa==0 and 14 or aa==3 and-8 or 0))if A.hit(bC)then a.EduLaw.openCase(W.c,w(I[1]),I[3],I[4],4);a.Politics.addFame(W.c,-6);g=g..b(-6272)else g=g..b(-6273)end
end
a.log(b(-6274),w(v[2])..(q>0 and': '..a.dollars(q)or'')..'.')return g
end
end,
[13]=function(bo,b,s,A,h,w,a,y,J,F,x)
return function()local m=y.S(a.hero);local z=m and y.Cities()[m]if not z or z.ghost then a.screen='map';return end
a.header(b(-6284),y.title(z)..b(-6285))local c=a.wrap(h.day==F()and b(-6286)or b(-6287),72,444,22,2)+8
for ac,v in ipairs(s.offers(m))do
a.card(8,c,464,114,function()s.take(v[1])end)a.bold(20,c+8,w(v[2]),330,20);a.bold(352,c+8,b(-6288)..a.dollars(x(s.pay(m,v)*1.35)),112,19)a.wrapAt(w(v[3]),20,c+36,436,21,2)local Q=v[5]/60;a.text(20,c+88,(Q%1==0 and J(Q)or J(Q)..(a.ru and',5'or'.5'))..b(-2120)..v[6]..' · '..w(bo[v[4]])..(v[10]and b(-6289)..A.caught(m,v[10][2])..'%'or''),440,16)
c=c+119
end
a.btn(8,622,464,56,b(-2115),a.go('season_work'))a.bottom(a.go('go_walk'))end
end,
[14]=function(V,b,h,a,y,F)
return function(ad)local l,m=a.person,y.S(a.hero);local z=m and y.Cities()[m]if not z or z.ghost then return false,b(-6333)end
if z.class<V[ad][4]then return false,b(-6334)end
if F()-h.last<5 then return false,b(-6335).. 5-(F()-h.last)..'.'end
if a.Maim and a.Maim.any(l)then return false,b(-6336)end
if l.inj then return false,b(-6337)end
if l.health<45 then return false,b(-6338)end
if l.energy<35 then return false,b(-6339)end
return true
end
end,
[15]=function(C,U,b,s,A,h,w,a,y,aK,F,x)
return function(ad,at)local aA,e=s.can(ad);local l,m=a.person,y.S(a.hero)if not aA then a.err=e;return false end
at=at or 0
if l.cash<at then a.err=b(-6340);return false end
if not aK.spend(120)then return false end
return C.tx(function()local q,aG,aZ=s.foe(ad)local bx=U.craftLevel(l,24)l.cash=l.cash-at;l.energy=l.energy-22;h.last=F()h.f={k=ad,c=m,n=q,lv=aZ,st=at,pay=s.prize(m,ad),rd=1,ex=1,hp=60+A.s(2)*5+A.s(1)*2,br=50+A.s(2)*6,ehp=x(60+aZ*7),ebr=x(50+aZ*6),pt=0,ept=0,cr=bx,
say=w(aG[1])..b(-6341)..w(aG[2])..'.'}h.f.mh,h.f.mb,h.f.meh,h.f.meb=h.f.hp,h.f.br,h.f.ehp,h.f.ebr
s.think();a.screen='fight';return true
end)end
end,
[16]=function(C,a1,V,b,s,br,A,h,w,a,L,u,H,E,az,x)
return function(e)local f,l=h.f,a.person
if not f or f.over then return false end
return C.tx(function()local B=V[f.k][3]local d=br[e][f.m]local p,r=d[1],d[2]if e==4 and A.has('duck')and f.m~=4 then r=r*0.4;p=p+0.15 end
local Y=(A.s(1)*B[1]+A.s(3)*B[3]+A.s(2)*0.3*B[2])*0.95+f.cr/14+3
local aT=f.lv*2.15+4
if f.br<15 then Y=Y*0.6 end;if f.ebr<15 then aT=aT*0.6 end
if A.has('fist')then Y=Y*1.25 end
p,r=x(p*Y*(80+u(40))/100),x(r*aT*(80+u(40))/100*(1-(A.s(3)-5)*0.03))f.ehp,f.hp=H(0,f.ehp-p),H(0,f.hp-r);f.pt,f.ept=f.pt+p,f.ept+r
f.br=L(f.br-a1[e],0,f.mb);f.ebr=L(f.ebr-a1[f.m],0,f.meb)local bz=a.lower(w(az(f)[f.m]))f.say=b(-6342)..a.lower(w(az(f)[e]))..b(-6343)..bz..'. '..(p>0 and r>0 and b(-6344)..p..b(-6345)..r..'.'or p>0 and b(-6346)..p..'.'or r>0 and b(-6347)..r..'.'or b(-6348))
if f.ehp<=0 then return s.over(true,true)elseif f.hp<=0 then return s.over(false,true)end
f.ex=f.ex+1
if f.ex>5 then f.ex=1;f.rd=f.rd+1;f.br=E(f.mb,f.br+18+A.s(2)*2);f.ebr=E(f.meb,f.ebr+24);f.hp=E(f.mh,f.hp+A.s(2))if f.rd>3 then return s.over(f.pt>f.ept,false)end
f.say=f.say..b(-6349)..f.rd..'.'end
s.think();return true
end)end
end,
[17]=function(aH,U,V,b,A,h,w,a,u,J,H,E,x)
return function(ab,aV)
local f,l=h.f,a.person
local g
f.over,f.win=true,ab
a.Politics.addFame(f.c,f.k<3 and(ab and 3 or 1)or 0)if not f.quit then U.gainCraft(l,24,ab and 3 or 1);A.grow(f.k==2 and 1 or 3,8);A.grow(2,6);A.xp(ab and 8+f.n*4 or 5)end
local aU=x((1-f.hp/f.mh)*26*V[f.k][5]*(A.has('nine')and 0.7 or 1))
l.health=H(6,l.health-aU)if ab then
h.w=h.w+1;h.r[f.k]=E(9,h.r[f.k]+1);local q=f.pay+f.st*2;l.cash=l.cash+q;h.won=h.won+q
l.mood=E(100,(l.mood or 60)+12)g=(aV and b(-6350)or b(-6351))..b(-6352)..a.dollars(q)..'.'
if f.n==9 and not h.ch[f.k]then h.ch[f.k]=true;if a.Past then a.Past.add((f.k==3 and b(-6353)or b(-6354))..a.lower(w(V[f.k][1]))..'.',true)end;g=g..b(-6355)end
else
h.l=h.l+1;if h.r[f.k]>0 and u(2)==1 then h.r[f.k]=h.r[f.k]-1 end
local q=f.k<3 and not f.quit and x(f.pay*0.3)or 0;l.cash=l.cash+q
g=(aV and b(-6356)or b(-6357))..(q>0 and b(-6358)..a.dollars(q)..'.'or'')
if aV and u(100)<=20+f.n*3+(f.k==3 and 20 or 0)-(A.has('nine')and 15 or 0)and a.Body then local e=a.Body.hurt(l,({'ribs','head','arm'})[u(3)],b(-6359));if e then g=g..' '..e end end
end
if aU>0 then g=g..b(-6360)..aU..'.'end
if f.k==3 then
if a.Street then a.Street.name(ab and 2 or 1)end
if A.hit(J(A.caught(f.c,8)/2))then a.EduLaw.openCase(f.c,b(-6361),x(20+f.pay),8,5);g=g..b(-6362)end
end
a.log(w(V[f.k][1]),w(aH[f.n][1])..': '..(ab and b(-6363)or b(-6364))..'.')f.say=g
return true
end
end,
[18]=function(bk,C,a,J,H,E,x)
return function(i,c,I,aC,bw,be)local a={ink=function(p,r,B,Q)be(p,r,B,Q,1)end,cut=function(p,r,B,Q)be(p,r,B,Q,0)end}local o=aC==4 and-16 or aC==2 and 10 or aC==3 and-4 or 0
local G=bk[aC]local function M(aX,aF,a5,bF,a7)
local as={}local function a6(n)if a7==1 then a.ink(n[1],c+n[3],n[2],n[4])else a.cut(n[1],c+n[3],n[2],n[4])end end
local a9,bf={},{}for d=1,#aX do
local n=aX[d];local p,r={},{};a9[d],bf[d]=p,r
for q=0,8 do
local z=q/8;local aO=n[2]+(n[5]-n[2])*z;local ar=n[3]+(n[6]-n[3])*z+bF;local D=n[1]+(n[4]-n[1])*z
if ar>0 then
for t=H(aF,aF+2*J((aO-ar-aF)/2)),E(a5,J(aO+ar)),2 do
local Q=t-aO;local B=ar*ar-Q*Q
if B>0 then B=B^0.5;if not p[t]or D-B<p[t]then p[t]=D-B end;if not r[t]or D+B>r[t]then r[t]=D+B end end
end
end
end
end
C.V.pause(12)for t=aF,a5,2 do
local g={}
for d=1,#aX do local p=a9[d][t];if p then
local q=#g+1;while q>1 and g[q-1][1]>p do g[q]=g[q-1];q=q-1 end
g[q]={p,bf[d][t]}end end
local q,R=1,0
while q<=#g do
local p,r=g[q][1],g[q][2]while g[q+1]and g[q+1][1]<=r do q=q+1;r=H(r,g[q][2])end
q=q+1
local K,B=x(I>0 and i+p or i-r),H(1,x(r-p))
R=R+1
if a7<3 then
local n=as[R]if n and n[3]+n[4]==t and math.abs(n[1]-K)<=1 and math.abs(n[2]-B)<=2 and n[4]<8 then n[4]=n[4]+2
else if n then a6(n)end;as[R]={K,B,t,2}end
elseif t%6==0 then local av=H(2,x(B*0.42));a.ink(I>0 and K or K+B-av,c+t,av,1)end
end
end
for ac,n in pairs(as)do a6(n)end
end
local ap={{-6,58,13,-24,98,8},{-24,96,9,-32,136,5},{-32,138,5,-16,140,4},{8,58,14,26,94,9},{26,94,9,20,136,5},{20,138,5,38,140,4},{0,56,16,o*0.5,30,15},{o*0.5,30,15,o,6,18},{o-8,2,9,o+12,2,9},{o+2,-6,8,o*1.2+6,-20,7},{o*1.3+7,-32,15,o*1.3+11,-22,10},{o*1.3+21,-27,3,o*1.3+24,-24,3}}
local aw={{G[7]+o,G[8],9,G[9]+o-4,G[10],7},{G[9]+o,G[10],11,G[9]+o+4,G[10],11}}local aj={{G[1]+o,G[2],10,G[3]+o,G[4],7},{G[3]+o,G[4],7,G[5],G[6],6},{G[5],G[6],12,G[5]+5,G[6],11}}if bw then
M(aw,-20,30,2,2);M(aw,-20,30,0,1)M(ap,-50,144,2,2);M(ap,-50,144,0,1)
M(aj,-36,32,3,2);M(aj,-36,32,0,1)for d=0,5 do a.cut(i+(o*0.6-14+d)*I-(I<0 and 10 or 0),c+12+d*5,10,1)end
a.cut(i-16,c+48,32,3);a.cut(i+14*I-1,c+54,3,18);for d=0,3 do a.cut(i+17*I-(I<0 and 6 or 0),c+74+d*5,6,1)end
a.cut(i+x(o*1.3+15)*I-2,c-32,4,2)
for d=0,3 do a.cut(x(i+(G[5]+2)*I)-4,x(c+G[6]-7+d*2),7-d,1)end
else
M(aw,-20,30,2,1);M(aw,-20,30,0,2)M(ap,-50,144,2,1);M(ap,-50,144,0,2);M(ap,-14,138,-1,3)a.ink(i-15,c+50,30,22)a.ink(i+x(o*1.3+15)*I-2,c-33,4,3)
local O=i+x(o*1.3+4)*I;for d=0,11 do local B=J((225-(14-d*2)^2)^0.5);local av=d<4 and B*2-d*2 or 12-d;a.ink(I>0 and O+2-B or O-2+B-av,c-46+d*2,av,2)end
M(aj,-36,32,2,1);M(aj,-36,32,0,2);M(aj,-36,32,-1,3)end
end
end,
[19]=function(C,aH,V,b,s,h,w,bt,a,a4,J,H,az,x)
return function()local f=h.f
if not f then a.screen='ring';return end
if not f.over and a.Rules.gate('fight')then return end
local aG=aH[f.n]a.header(w(V[f.k][1]),f.over and(f.win and b(-6363)or b(-6364))or b(-6374)..f.rd..b(-6375)..f.ex..b(-5889))
a.bold(16,66,a.person.name:match('^%S+'),220,18);a.bold(244,66,w(aG[1]),224,18)local function ax(i,c,af,e,aP)a.box(i,c,220,14);local q=x(216*af/H(1,e));if aP then a.ink(i+2,c+2,q,10)else for n=0,q-2,4 do a.ink(i+2+n,c+2,2,10)end end end
ax(16,90,f.hp,f.mh,true);ax(244,90,f.ehp,f.meh,true);ax(16,108,f.br,f.mb);ax(244,108,f.ebr,f.meb)
a.text(16,124,b(-6376)..f.hp..b(-6377)..f.br,220,15);a.text(244,124,b(-6376)..f.ehp..b(-6377)..f.ebr,224,15)a.Pen.hall(f.k)a4(162,248,1,f.pose or 3,true);a4(318,248,-1,f.over and 3 or f.tl,false)
if a.dry then return end
if f.over then
a.wrap(f.say,424,444,27,6)a.btn(8,610,464,70,b(-6378),function()C.tx(function()h.f=nil end);a.screen='ring'end);a.backFn=function()C.tx(function()h.f=nil end);a.screen='ring'end;return
end
local c=a.wrap(f.say,418,416,22,3);a.Rules.mark('fight',440,456)a.bold(16,486,b(-6379)..w(bt[f.tl])..'.',448,18)for d,q in ipairs(az(f))do a.btn(8+(d-1)%2*236,514+J((d-1)/2)*60,228,54,w(q),function()f.pose=d;s.act(d)end)end
a.btn(8,638,464,48,b(-6380),s.yield)
a.bottom(function()a.err=b(-6381)end)end
end,
[20]=function(b,a2,a,u,by,bB)
return function(j)if j.st>=3 then for d=1,#a2 do if j.v[d]==1 or j.v[d]==2 then a.err=b(-6417);return end end end
j.st=j.st+1
if j.st==5 then by(j.blood>=70 and 3 or j.blood>=48 and 2 or j.blood>=25 and 1 or 0,j.blood>=25 and b(-6418)or b(-6419));return end
j.msg=nil
local q=({2,3,2,0})[j.st]+(j.st<4 and u(4)<j.lv and 1 or 0)for ac=1,q do local an={};for d=1,#a2 do if j.v[d]==0 then an[#an+1]=d end end
if#an>0 then local d=an[u(#an)];j.v[d]=1;j.s[d]=u(3)end end
bB(j)end
end,
[21]=function(bp,k,bv,al,bd,ae)
return function(j)local i,c=240,284;local g=j.st
local p,r=({[0]=0,122,140,140,122})[g],({[0]=0,26,62,62,24})[g]local function aW(l,n)local z={};for d=0,11 do local o=d/12*2*bd;z[#z+1]=i+l*al(o);z[#z+1]=c+n*ae(o)*(bv(al(o))>0.8 and 0.7 or 1)end;return k.soft(z,1)end
if g==2 or g==3 then
for o=-1,1,2 do for n=-1,1,2 do local O=i+n*62
k.shape({O-5,c+o*44,O+5,c+o*44,O+5,c+o*112,O-5,c+o*112},2);k.shape({O-15,c+o*112,O+15,c+o*112,O+15,c+o*119,O-15,c+o*119},1)end end
if g==2 then
local d=j.case
if d==1 then k.shape({i-8,c+4,i+14,c-4,i+40,c+4,i+56,c+20,i+48,c+28,i+30,c+14,i+8,c+10,i-4,c+14},3,2)
elseif d==2 then k.shape({i-20,c+18,i-2,c-24,i+8,c-8,i+26,c-18,i+12,c+22},4)elseif d==3 then for n=0,4 do k.ball(i+al(n*1.26)*13,c+ae(n*1.26)*9,2)end;k.ball(i,c,24,2,17)elseif d==4 then k.ball(i+4,c+2,17,3);else k.shape({i-26,c+6,i-14,c-18,i+12,c-20,i+28,c-2,i+18,c+18,i-10,c+20},3,2)end
end
for n=-2,2 do local D=i+n*44;k.shape({D-30,c+26,D-26,c+2,D,c-10+n%2*8,D+26,c+4,D+30,c+28,D,c+38},3,2)end
for n=-1,1 do local D=i+n*50;k.shape({D-32,c-8,D-24,c-34,D+4,c-42,D+30,c-30,D+32,c-6,D,c+2},3,2)end
end
if g>0 then
if g==4 then for d=-4,4 do local D=i+d*24;k.path({D-5,c-13,D+5,c+13});k.path({D+5,c-13,D-5,c+13})end;k.path({i-110,c,i-40,c+2,i+40,c-2,i+110,c})end
k.shape(aW(p,r),g==1 and 4 or g==4 and 2 or 1)k.shape(aW(p+7,r+7),2);k.shape(aW(p+16,r+15),4)else for d=0,11 do local bh=i-118+d*21;k.path({bh,c+ae(d*0.6)*2,bh+11,c+ae(d*0.6+0.3)*2})end end
for o=-1,1,2 do k.path({i+o*30,c-104,i+o*80,c-98,i+o*128,c-80,i+o*164,c-50});k.path({i+o*150,c+70,i+o*176,c+40,i+o*186,c+8})end
k.shape(k.oval(i,c,208,122,26),2)for d=0,43 do local o=d/44*2*bd;local t=1.06+d%3*0.07;k.path({i+al(o)*212,c+ae(o)*126,i+al(o+0.04)*212*t,c+ae(o+0.04)*126*(t+0.03)})end
k.mark(k.oval(i,c,216,129,26))bp.hatch(8,152,472,152,472,418,8,418,12);k.box(8,152,463,266)
end
end}