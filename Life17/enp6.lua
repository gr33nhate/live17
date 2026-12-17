return{[1]=function(L,d,G,eh,u,b,F,bd,aT,U,z,B,I,Q,bX,aC,a1,S,C,cA,aY)
return function(k)
local r,j,H=u.m,b.person,F.S(b.hero)or 1
if not r or r.over then return false end
return L.tx(function()local cC=eh[r.k][2]r.left=r.left-1
if k==5 then r.knife=true;r.fear=r.fear+45;r.rage=r.rage+8+cC//6;r.say=d(false,'The blade caught the light of the lamp.')
elseif k==r.cue then
if z(100)<=G.mugOdds()then r.fear=r.fear+30;r.say=({d(false,'He began to speak more quietly.'),d(false,'There is no way out, and he knows it.'),d(false,'He opened his fists.'),d(false,'It was a whistle. Now you have it.')})[k]
else r.fear=r.fear+10;r.rage=r.rage+10;r.say=d(false,'You read him right, but it came out shaky.')end
else r.rage=r.rage+22+cC//5;r.say=({d(false,'Shouting only made him angry.'),d(false,'You stood in the wrong place and he pushed you away.'),d(false,'He took politeness for weakness.'),d(false,'You grabbed the air.')})[k]end
r.fear,r.rage=Q(100,r.fear),Q(100,r.rage)local bQ=r.knife and 2 or 1
if r.rage>=100 then
aY(H,8+bQ*6)if r.knife and z(100)<=22 then
u.kills=u.kills+1;aC(8);cA(j,r.n);aY(H,30);j.stress=U(j.stress+35,0,100);j.mood=U((j.mood or 60)-30,0,100);u.ghost=S()+10+z(20)
local a=aT(H,d(false,'Murder'),200,90,25)if b.Past then b.Past.add(d(false,'A night after which you no longer sleep well.'),true)end
return bX(r,true,d(false,'He threw himself at the knife, fell and did not get up. You have ')..b.dollars(r.n)..d(false,' and his watch. It is still ticking.')..(a and d(false,' You were seen.')or''))
end
aC(-1)if z(100)<=U(40+cC-a1(j)-bd(),10,90)then
local da=Q(j.cash,C(j.cash*0.15)+z(6));j.cash=j.cash-da;j.health=I(6,j.health-12-B(cC/4));j.stress=U(j.stress+12,0,100)local a=aT(H,d(false,'Attempted robbery'),30,7,10)
return bX(r,false,d(false,'He was the stronger one. You lie in a puddle')..(da>0 and d(false,', and your ')..b.dollars(da)..d(false,' walk away with him.')or'.')..(a and d(false,' Then came the police station.')or''))
end
j.health=I(6,j.health-5)return bX(r,false,d(false,'He pushed you against the wall and ran for the light. The purse ran with him.')..(aT(H,d(false,'Attempted robbery'),30,7,0)and d(false,' A block away he found a policeman.')or''))
elseif r.fear>=100 then
aY(H,8+bQ*8);cA(j,r.n);aC(2+bQ);j.stress=U(j.stress+6+bQ*5,0,100)local a=aT(H,d(false,'Robbery'),40+r.n,10+bQ*9)return bX(r,true,d(false,'He handed the purse over himself. You took ')..b.dollars(r.n)..'. '..(a and d(false,'A policeman stood at the corner.')or d(false,'The steps died away.')))
elseif r.left<=0 then
aY(H,8);local b2=z(100)<=b.Odds.run(60)local a=not b2 and aT(H,d(false,'Attempted robbery'),30,7,40)return bX(r,false,d(false,'A patrol with lanterns turned the corner. ')..(a and d(false,'You did not get away. A trial follows.')or d(false,'You left through the yards, empty-handed.')))
end
r.cue,r.v=z(4),z(2)return true
end)end
end,
[2]=function()
return function(g,c,f,i)g.path({c+4*i,f+5*i,c+9*i,f+9*i});g.limb(c-18*i,f+13*i,7*i,c+8*i,f+8*i,6*i,2)
for e=0,3 do g.path({c+(-19+e*12)*i,f-2*i,c+(-14+e*12)*i,f-2*i});g.shape(g.soft({c+(-25+e*12)*i,f-(20+(e%3>0 and 4 or 0))*i,c+(-13+e*12)*i,f-(20+(e%3>0 and 4 or 0))*i,c+(-13+e*12)*i,f+8*i,c+(-25+e*12)*i,f+8*i}),2)end
g.lines(c-16*i,f+24*i,34*i,26*i,3);g.box(c-17*i,f+24*i,35*i,26*i)
g.shape(g.soft({c-27*i,f-20*i,c+25*i,f-20*i,c+25*i,f+18*i,c+14*i,f+27*i,c-14*i,f+27*i,c-27*i,f+18*i},2),2)end
end,
[3]=function(c_,dY)
return function(g,a,dW)if dW and a==1 then
g.ball(393,262,4);g.ball(401,262,4);g.solid(378,268,38,4);g.shape(g.soft({380,272,414,272,426,306,368,306},2),4)
for e=0,3 do g.limb(352+e*4,318-e*4,6,420+e*6,316-e*5,5,2)end
g.shape(g.soft({340,312,430,310,440,322,412,342,366,344},2),3);g.lines(356,344,44,22,3);g.box(354,344,48,22)elseif dW then c_(g,392,300,1.25);for e=0,9 do local k=e*0.6283;g.path({396+math.cos(k)*50,292+math.sin(k)*46,396+math.cos(k)*(60+e%2*8),292+math.sin(k)*(56+e%2*8)})end
elseif a==1 then dY(g,366,296,1);dY(g,428,302,-1)for m=0,1 do for e=0,2 do local k,n=340+m*114,276+e*16;g.path({k,n,k+(m==0 and-5 or 5),n+4,k,n+8})end end
elseif a==2 then
g.man(428,346,58,{coat=1,legs=1,hat='helm',belt=true});g.lamp(396,350,104)
for e=0,8 do local k=e*0.7;g.path({396+math.cos(k)*18,254+math.sin(k)*16,396+math.cos(k)*27,254+math.sin(k)*24})end
for x=0,8 do g.path({330,236+x*15,366,246+x*12})end;for x=0,8 do g.path({336+x%2*14,238+x*15,336+x%2*14,252+x*14})end;g.path({366,232,366,352})
for x=0,2 do for e=0,4 do g.path({336+e*27+x%2*12,354+x*6,350+e*27+x%2*12,354+x*6})end end
elseif a==3 then c_(g,364,292,0.98);c_(g,430,298,0.98)else
g.shape({398,232,424,232,440,262,424,268,432,276,404,330,392,300},2)for e=0,2 do g.path({386+e*5,296+e*6,396+e*3,290+e*7})end
g.limb(352,352,17,398,304,13,3);g.ball(404,344,4);g.ball(404,360,4)g.path({396,232,392,366});g.lines(332,234,62,132,4);g.slope(396,236,66,128,7)end
end
end,
[4]=function(d9,L,ed,d,G,u,E,b,B,c3)
return function()local r,g=u.m,b.Pen
if not r then b.screen='street';return end
if b.Rules.gate('mug')then return end
b.header(d(false,'The lane'),r.over and(r.win and d(false,'it worked')or d(false,'it failed'))or d(false,'moves until the patrol: ')..r.left)local a=r.over and(r.win and 1 or 3)or r.cue
g.show('lane',8,92,471,372,function()
g.mark(g.oval(198,264,82,108,24));g.mark({92,376,112,342,160,328,236,328,286,342,304,376})g.lamp(62,346,214)g.shape({366,104,374,116,386,118,376,128,362,126,356,114},2,2)for m=-1,1,2 do local c=240+m*232
for x=0,12 do local k,n=92+x*20,150+x*12;g.path({c,k,c-m*150,n});for h=0,3 do local w=(h+(x%2)*0.5)/4;if w<1 then g.path({c-m*150*w,k+(n-k)*w,c-m*150*w,k+20+(n+12-k-20)*w})end end end
g.mark({c,92,c-m*150,150,c-m*150,300,c,352})end
for e=0,2 do g.house(206+e*36,300,26+e%2*6,true)end
for x=0,5 do local f=306+x*x*2.6;for e=0,11 do local i=20+x*9;local c=240+(e-5.5+x%2*0.5)*i;g.path({c-i*0.4,f+2,c-i*0.2,f,c+i*0.2,f,c+i*0.4,f+2})end end
end)b.rest()local J=b.oy;b.oy=0
b.Face.who(96,160,2.04,{name='stranger '..r.k..r.n,fem=r.k==4,age=({34,52,41,74,61})[r.k],craftId=({11,16,21,12,14})[r.k]},(a==3 or r.rage>r.fear+25)and 2 or nil)b.rest()b.cut(0,373,480,18);b.ink(8,373,464,2)b.cut(324,226,146,146);b.box(324,226,146,146);b.box(327,229,140,140)
g.show('hands'..a..(r.over and'x'or''),330,232,464,366,function()b.pause(3);G.hands(g,a,r.over)end)b.oy=J
if b.dry then return end
if r.over then
b.wrap(r.say,372,444,28,8)b.btn(8,610,464,68,d(false,'Leave'),function()L.tx(function()u.m=nil;return true end);b.screen='street'end);return
end
b.bar(358,d(false,'Fear'),r.fear,100);b.bar(388,d(false,'Anger'),r.rage,100)local f=b.wrap(r.say and c3(r.say)or'',420,404,21,2)b.bold(16,464,c3(E(ed[r.cue][r.v])),448,21)for e,y in ipairs(d9)do b.btn(8+(e-1)%2*236,498+B((e-1)/2)*60,228,55,c3(E(y)),function()G.answer(e)end)end
b.btn(8,620,228,54,r.knife and d(false,'The knife is out')or d(false,'Draw a knife'),function()if r.knife then b.err=d(false,'You have no second knife.')else G.answer(5)end end)b.btn(244,620,228,54,d(false,'Step back'),function()L.tx(function()u.m=nil;return true end);b.err=d(false,'You apologised and asked the time.');b.screen='street'end)
b.Rules.mark('mug',440,420)end
end,
[5]=function(L,by,d,bC,u,b,F,cS,S)
return function(e,ct)local H,j=F.S(b.hero),b.person
local n,h=by[e],bC[ct]
if#u.gang<e then b.err=d(false,'People needed: ')..e..'.';return false end
if u.bigDay and S()-u.bigDay<30 then b.err=d(false,'After the last job wait days: ').. 30-(S()-u.bigDay)..'.';return false end
if not cS(35,240)then return false end
return L.tx(function()u.last,u.bigDay=S(),S();u.jobs=u.jobs+1;j.energy=j.energy-35;u.pick=nil
return b.Hands.gig('safe',{id='big',c=H,k=e,p=ct,lv=e,dark=1,back='street'})end)end
end,
[6]=function(L,by,d,bC,u,E,b,F,aT,U,bJ,z,B,c2,I,Q,aC,a1,C,cA,aY)
return function(e,ct,a3,a)local H,j=F.S(b.hero)or 1,b.person
local n,h=by[e],bC[ct]local dB=a and a.bags or 3
return L.tx(function()if a and not a.alarm and dB==0 then aY(H,6);return a.quit and d(false,'You left one by one, as you came.')or aT(H,d(false,'An attempted raid'),60,20,10)and d(false,'The watchman remembered your faces. A trial follows.')or d(false,'You left by the roof with nothing.')end
local al=z(100)<=U(58+bJ()-n[4]+a1(j)/2-h[2]-B(c2(H)/4)-(a and a.alarm and 34 or 0)+(b.Odds.s(4)-5)*3,6,94)aY(H,25+e*10)local i=E(n[1])..'. 'if al then
local s=C(n[3]*h[3]*(0.35+dB*0.25)*(80+z(40))/100);local aB=C(s/(1+#u.gang*0.5));cA(j,aB);aC(6+e*4)
for T,r in ipairs(u.gang)do r.l=Q(100,r.l+10);r.s=Q(60,r.s+2)end
i=i..d(false,'Clean. In all ')..b.dollars(s)..d(false,', your share ')..b.dollars(aB)..'.'else
j.health=I(5,j.health-10-z(15));local r=u.gang[z(#u.gang)]
i=i..d(false,'The bell rang. It was a fight to the corner. ')if r and z(2)==1 then for A,c in ipairs(u.gang)do if c==r then table.remove(u.gang,A);break end end;i=i..r.n..d(false,' did not come back.')end
end
if aT(H,d(false,'Armed raid'),150,45,al and 0 or 30)then i=i..d(false,' You were identified, a trial follows.')end
b.log(d(false,'Raid'),i)return i
end)end
end,
[7]=function(L,cJ,d,G,u,b,F,bd,cS,aT,U,bJ,z,B,I,Q,aC,a1,S,aY)
return function(dm)local H,j=F.S(b.hero),b.person
local a5,cz=G.boss(H)if#u.gang<1 and dm~=3 then b.err=d(false,'Nobody takes the streets alone. Gather people.');return false end
if not cS(28,180)then return false end
return L.tx(function()u.last=S();j.energy=j.energy-28
local dT=bJ()+a1(j)/2+bd()+(u.turf[H]or 0)/4
local i
if dm==2 then
if z(100)<=b.Odds.calc(34+B(u.rep/3),{{k=5,w=5},{k=4,w=2}})then local s=12+z(10);u.turf[H]=Q(90,(u.turf[H]or 0)+s);i=a5..d(false,' gave up the market. The tea was strong and all hands were on the table.')
else aC(-2);i=a5..d(false,' listened, laughed and poured your tea into the ficus.')end
elseif dm==1 then
aY(H,12)if z(100)<=U(50+dT-cz,8,92)then local s=18+z(14);u.turf[H]=Q(100,(u.turf[H]or 0)+s);aC(4);i=d(false,'Two streets are yours. The lamps there are lit at your word now.')
else j.health=I(5,j.health-10-z(12));u.turf[H]=I(0,(u.turf[H]or 0)-10);for T,r in ipairs(u.gang)do r.l=r.l-8 end;i=d(false,'You fell back through the yards. ')..a5..d(false,' did not even leave his house.')end
else
aY(H,35)if z(100)<=U(22+dT-cz/2,5,80)then
u.kills=u.kills+1;u.dead[H]=(u.dead[H]or 0)+1;u.turf[H]=Q(100,(u.turf[H]or 0)+45);aC(14);j.stress=U(j.stress+30,0,100);u.ghost=S()+8+z(20)i=a5..d(false,' no longer rules these streets. There were many flowers at the funeral and everyone watched you.')
if b.Past then b.Past.add(F.title(F.Cities()[H])..d(false,': the old street boss is gone.'),true)end
if aT(H,d(false,'Murder'),200,100,15)then i=i..d(false,' So did the police.')end
elseif z(100)<=22 then j.health,j.alive,j.deathCause=0,false,'violence';j.deathNote=a5..d(false,' was waiting. The chair opposite had been drawn back.');cJ.checkDeathBio();return true
else j.health=I(4,j.health-35);aC(-3);u.vend=S()+5+z(12);i=a5..d(false,' survived and remembers. You had to be stitched up too.')end
end
if(u.turf[H]or 0)>=100 and not u.crown then u.crown=true;if b.Past then b.Past.add(d(false,'The streets of ')..F.title(F.Cities()[H])..d(false,' are yours now.'))end end
b.log(d(false,'Street'),i);b.err=i
return true
end)end
end,
[8]=function(d,b,bd,z,I,aC,a1)
return function(j,k)if z(100)<=22+a1(j)+bd()then aC(2);local s=z(9);j.cash=j.cash+s;return d(false,'Two are down, the third apologises. They had ')..b.dollars(s)..'.'end
if z(100)<=4 then b.Body.die('crime',d(false,'The wallet should have been given up. It held ')..b.dollars(k.m)..'.');return''end
j.cash=I(0,j.cash-k.m);return b.Body.hurt(j,z(2)==1 and'ribs'or'head',d(false,'There were three. They took ')..b.dollars(k.m)..'.')or d(false,'There were three.')end
end,
[9]=function(L,by,d,G,bC,u,E,b,F,bd,bJ,B,c2,a1,C)
return function()local j,H=b.person,F.S(b.hero)local w=H and F.Cities()[H];if w and w.ghost then H=nil end
b.header(d(false,'The street'),G.title()..(u.kills>0 and d(false,' · on your conscience ')..u.kills or''))
b.bar(80,d(false,'Street name'),u.rep,100);b.bar(108,d(false,'Police attention'),c2(H),100)b.text(16,134,d(false,'Abroad you are wanted less: every country searches for itself.'),448,16)
b.tabs({d(false,'Jobs'),d(false,'Gang'),d(false,'Districts')})if not H then b.wrap(d(false,'Nobody to rob in the woods. Squirrels are poor.'),220,444,26);b.bottom(b.back);return end
if b.filter==1 then
b.btn(8,206,152,50,d(false,'Pockets'),G.pocket)
b.btn(164,206,152,50,d(false,'A shop'),G.shoplift)b.btn(320,206,152,50,d(false,'A lane'),G.mug)local aM,bm=b.Odds.caught(H,14)b.text(16,259,d(false,'Caught: ')..aM..d(false,' of 100 · ')..b.Odds.why(bm,2),448,15)b.bold(16,277,d(false,'Break into a house · 2.5 h'),448,17)
for e,y in ipairs(G.DWELL)do b.btn(8+(e-1)%2*236,298+B((e-1)/2)*60,228,54,E(y[1]),function()G.scout(e)end)end
b.bold(16,424,d(false,'A big job with the gang'),448,18)if u.pick then
for e,h in ipairs(bC)do b.btn(8,450+(e-1)*58,464,52,E(h[1]),function()G.big(u.pick,e)end)end
b.btn(8,626,464,52,d(false,'Change your mind'),function()u.pick=nil end)else
for e,n in ipairs(by)do b.btn(8,450+(e-1)*58,464,52,E(n[1])..d(false,' · people ')..e..d(false,' · up to ')..b.dollars(C(n[3]*1.4)),function()u.pick=e end)end
b.text(16,634,d(false,'Murder costs up to a hundred days, and the dreams last longer.'),448,16)end
elseif b.filter==2 then
local f=206
for e,r in ipairs(u.gang)do
b.card(8,f,464,58);b.Face.who(13,f+2,0.46,{name=r.n,cid=r.c or 1,fem=r.f,craftId=1},r.l<35 and 2 or nil)
b.bold(72,f+6,r.n,200,19);b.text(72,f+32,d(false,'strength ')..r.s..d(false,' · loyalty ')..r.l,270,17)b.btn(352,f+7,112,44,d(false,'Dismiss'),function()L.tx(function()table.remove(u.gang,e)end)end);f=f+63
end
b.text(16,f+2,d(false,'A week gives: ')..b.dollars(u.inc or 0)..d(false,' after shares'),448,17);f=f+28
if#u.gang<5 then
for T,r in ipairs(G.recruits(H))do if f<620 then
b.card(8,f,464,58);b.Face.who(13,f+2,0.46,{name=r.n,cid=r.c,fem=r.f,craftId=1})b.bold(72,f+6,r.n,200,19);b.text(72,f+32,d(false,'strength ')..r.s..d(false,' · waits in the pub'),270,17)
b.btn(332,f+7,132,44,d(false,'Take · ')..b.dollars(r.s*2),function()G.hire(r)end);f=f+63 end end
end
else
local a5,cz=G.boss(H);local q=u.turf[H]or 0
b.bar(214,F.title(w),q,100)local f=b.wrap(q>=100 and d(false,'The town is yours. While you are here with your people nobody argues.')or d(false,'The street boss: ')..a5..d(false,'. His strength ')..cz..d(false,', yours ')..C(bJ()+a1(j)/2+bd())..'.',246,444,25,3)+8
if q<100 then
b.btn(8,f,464,56,d(false,'Push his people out'),function()G.fight(1)end)b.btn(8,f+62,464,56,d(false,'Agree on a division'),function()G.fight(2)end)b.btn(8,f+124,464,56,d(false,'Remove the boss...'),function()b.confirm(d(false,'Go for a killing?'),d(false,'You may die yourself. The police will search, and at night there will be dreams.'),function()G.fight(3)end,d(false,'Go'))end)
end
f=f+(q<100 and 190 or 6)b.btn(8,f,464,56,d(false,'Police chief: ')..(u.cop[H]and d(false,'on your side')or b.Power.knownChief(H)==false and d(false,'honest')or d(false,'have a talk')),G.bribe)f=f+70
for a,h in pairs(u.turf)do if f<650 then b.text(16,f,F.title(F.Cities()[a])..': '..h..d(false,' of 100 · income ')..b.dollars(G.income(a)),448,18);f=f+25 end end
if f<640 then b.wrap(d(false,'Three towns, and they will call you king of the streets.'),f+4,444,22)end
end
b.bottom(b.back)end
end,
[10]=function(d,dt,P,E,b,N,eA,K,dJ,I,C)
return function(a,f)local bR=a.p[a.i]b.card(8,f,180,196);b.Face.who(16,f+10,1.55,{name='m'..a.who,cid=1,fem=false,age=25+a.who%45},a.al>=50 and 2 or nil)local aa,aV,aN=250,f+92,C(54*a.got/a.need)for e=0,2 do b.box(aa+40+e,aV-aN-16+e,100-e*2,80-e*2)end
b.ink(aa+82,aV-aN-4,16,10);b.cut(aa+86,aV-aN-1,8,4)b.cut(aa,aV,190,100);for e=0,1 do b.box(aa+e,aV+e,188-e*2,100-e*2)end
for e=0,15 do b.ink(aa+8+e*11,aV+8,6,2)end;for e=0,7 do b.ink(aa+8,aV+14+e*11,2,6);b.ink(aa+178,aV+14+e*11,2,6)end
for e=0,8 do b.line(aa+24+e*16,aV+92,aa+34+e*16,aV+78)end
f=f+208
b.bold(16,f,d(false,'Now he ')..E(dt[bR]),448,23)local w={};for e=1,#a.h do w[e]=E(({{false,'paper'},{false,'tram'},{false,'hat'},{false,'YOU'}})[a.h[e]])end
b.wrap(d(false,'So far: ')..table.concat(w,', ')..'.',f+32,444,22,2)
if eA(7)then b.text(16,f+80,d(false,'Your eye tells you: next he ')..E(dt[a.p[a.i%#a.p+1]])..'.',448,17)end
b.bar(f+106,d(false,'Suspicion'),a.al,100)b.text(16,f+134,d(false,'Moves until the tram: ')..a.left..d(false,' · pulled out ')..a.got..'/'..a.need,448,18)
f=f+168
b.btn(8,f,228,70,d(false,'Pull'),N(function()if bR==4 then a.al=a.al+I(18,62-P.s(3)*4-(P.has('soft')and 10 or 0))else a.al=a.al+3 end
a.got=a.got+1
if a.al>=100 then K(0,d(false,'A hand covered yours. "Can I help you?" It became very quiet around.'));return end
if a.got>=a.need then K(a.al<15 and 3 or a.al<55 and 2 or 1,d(false,'The purse changed its owner. The passer-by thanked you for making room.'));return end
dJ(a)end))b.btn(244,f,228,70,d(false,'Watch'),N(function()a.al=I(0,a.al-8);dJ(a)end))
b.btn(8,f+76,464,56,d(false,'Walk away empty-handed'),N(function()a.quit=1;K(0,d(false,'You changed your mind. That is a craft too.'))end))end
end,
[11]=function(cM,b,S,cw)
return function(H)local ax,ao,cm={},{},b.current()for e=1,24 do
local A=cw(H*37+e,981+S(),#cM);local O=cM[A];local r=O[9]local cV=#ax==3
if not ao[A]and b.year>=(O[12]or 0)and(not r or r[1]<=r[2]and cm>=r[1]and cm<=r[2]or r[1]>r[2]and(cm>=r[1]or cm<=r[2]))and(O[10]~=nil)==cV then ao[A]=true;ax[#ax+1]=O;if#ax==4 then break end end
end
if#ax<4 then for T,O in ipairs(cM)do if O[10]and cw(H+S(),985,4)==1 then ax[#ax+1]=O;break end end end
return ax
end
end,
[12]=function(L,am,az,d,u,b,F,bc,cR,I,S)
return function(bS)local j,H,O=b.person,F.S(b.hero),cR(bS)if not H or not O then return false end
if u.day==S()then b.err=d(false,'One odd job a day. Tomorrow the board is new.');return false end
if j.energy<O[6]+6 then b.err=d(false,'Not enough energy. Get some sleep.');return false end
if am.cur and not am.cur.stars then b.screen='hands';return false end
if not bc.spend(O[5])then return false end
return L.tx(function()u.day=S();j.energy=j.energy-O[6];j.satiety=I(0,j.satiety-5)
local a7=az.craftLevel(j,O[8])>=45 and 3 or az.craftLevel(j,O[8])>=15 and 2 or 1
return am.gig(O[4],{id=bS,c=H,lv=a7,dark=O[10]and 1 or nil,back='gigs'})end)end
end,
[13]=function(az,d,G,P,u,E,b,cR,Q,C)
return function(a,a3)local p,j=a.gig,b.person
if G.ENDS[p.id]then return G.ENDS[p.id](a,a3,p)or''end
local O=cR(p.id);if not O then return''end
u.n=u.n+1
local s=C(G.pay(p.c,O)*({0.25,0.75,1,1.35})[a3+1]*(P.has('deft')and 1.25 or 1))if a.quit then s=0 end
j.cash=j.cash+s
local i=s>0 and d(false,'Paid ')..b.dollars(s)..'. 'or d(false,'Not paid. ')local aN=({0,1,2,3})[a3+1];if aN>0 then az.gainCraft(j,O[8],aN);i=i..az.craftName(O[8])..' +'..aN..'. 'end
if a3==3 then j.mood=Q(100,(j.mood or 60)+6);if not O[10]then b.Politics.addFame(p.c,2);i=i..d(false,'People talk of you. ')end end
if O[10]then
local y=O[10];b.Street.name(1)local co=P.caught(p.c,y[2]+(a3==0 and 14 or a3==3 and-8 or 0))if P.hit(co)then b.EduLaw.openCase(p.c,E(y[1]),y[3],y[4],4);b.Politics.addFame(p.c,-6);i=i..d(false,'In the evening a policeman came. There will be a trial.')else i=i..d(false,'Nobody saw a thing.')end
end
b.log(d(false,'Odd job'),E(O[2])..(s>0 and': '..b.dollars(s)or'')..'.')return i
end
end,
[14]=function(ee,d,G,P,u,E,b,F,B,S,C)
return function()local H=F.S(b.hero);local w=H and F.Cities()[H]if not w or w.ghost then b.screen='map';return end
b.header(d(false,'Odd jobs'),F.title(w)..d(false,' · the board changes every day'))local f=b.wrap(u.day==S()and d(false,'You have done your share today. New papers tomorrow.')or d(false,'The better you play, the better the pay. One job a day.'),72,444,22,2)+8
for T,O in ipairs(G.offers(H))do
b.card(8,f,464,114,function()G.take(O[1])end)b.bold(20,f+8,E(O[2]),330,20);b.bold(352,f+8,d(false,'up to ')..b.dollars(C(G.pay(H,O)*1.35)),112,19)b.wrapAt(E(O[3]),20,f+36,436,21,2)local l=O[5]/60;b.text(20,f+88,(l%1==0 and B(l)or B(l)..(b.ru and',5'or'.5'))..d(false,' h · energy -')..O[6]..' · '..E(ee[O[4]])..(O[10]and d(false,' · caught: ')..P.caught(H,O[10][2])..'%'or''),440,16)
f=f+119
end
b.btn(8,622,464,56,d(false,'Seasonal work'),b.go('season_work'))b.bottom(b.go('go_walk'))end
end,
[15]=function(aZ,d,u,b,F,S)
return function(aH)local j,H=b.person,F.S(b.hero);local w=H and F.Cities()[H]if not w or w.ghost then return false,d(false,'There is nobody to fight here.')end
if w.class<aZ[aH][4]then return false,d(false,'This town has no ring.')end
if S()-u.last<5 then return false,d(false,'The bruises are still there. Days to the next fight: ').. 5-(S()-u.last)..'.'end
if b.Maim and b.Maim.any(j)then return false,d(false,'The doctor at the door shook your shoulder: no ring for you.')end
if j.inj then return false,d(false,'They will not let you in with an injury.')end
if j.health<45 then return false,d(false,'The doctor at the door shakes his head: health below 45.')end
if j.energy<35 then return false,d(false,'You need at least 35 energy.')end
return true
end
end,
[16]=function(L,az,d,G,P,u,E,b,F,bc,S,C)
return function(aH,b5)local al,r=G.can(aH);local j,H=b.person,F.S(b.hero)if not al then b.err=r;return false end
b5=b5 or 0
if j.cash<b5 then b.err=d(false,'Not enough for the stake.');return false end
if not bc.spend(120)then return false end
return L.tx(function()local s,bw,db=G.foe(aH)local ex=az.craftLevel(j,24)j.cash=j.cash-b5;j.energy=j.energy-22;u.last=S()u.f={k=aH,c=H,n=s,lv=db,st=b5,pay=G.prize(H,aH),rd=1,ex=1,hp=60+P.s(2)*5+P.s(1)*2,br=50+P.s(2)*6,ehp=C(60+db*7),ebr=C(50+db*6),pt=0,ept=0,cr=ex,
say=E(bw[1])..d(false,': ')..E(bw[2])..'.'}u.f.mh,u.f.mb,u.f.meh,u.f.meb=u.f.hp,u.f.br,u.f.ehp,u.f.ebr
G.think();b.screen='fight';return true
end)end
end,
[17]=function(L,dq,aZ,d,G,ei,P,u,E,b,U,z,I,Q,cp,C)
return function(r)local o,j=u.f,b.person
if not o or o.over then return false end
return L.tx(function()local t=aZ[o.k][3]local e=ei[r][o.m]local k,n=e[1],e[2]if r==4 and P.has('duck')and o.m~=4 then n=n*0.4;k=k+0.15 end
local aB=(P.s(1)*t[1]+P.s(3)*t[3]+P.s(2)*0.3*t[2])*0.95+o.cr/14+3
local c4=o.lv*2.15+4
if o.br<15 then aB=aB*0.6 end;if o.ebr<15 then c4=c4*0.6 end
if P.has('fist')then aB=aB*1.25 end
k,n=C(k*aB*(80+z(40))/100),C(n*c4*(80+z(40))/100*(1-(P.s(3)-5)*0.03))o.ehp,o.hp=I(0,o.ehp-k),I(0,o.hp-n);o.pt,o.ept=o.pt+k,o.ept+n
o.br=U(o.br-dq[r],0,o.mb);o.ebr=U(o.ebr-dq[o.m],0,o.meb)local eH=b.lower(E(cp(o)[o.m]))o.say=d(false,'You: ')..b.lower(E(cp(o)[r]))..d(false,'. He: ')..eH..'. '..(k>0 and n>0 and d(false,'Both got it: he lost ')..k..d(false,', you ')..n..'.'or k>0 and d(false,'A hit! He lost ')..k..'.'or n>0 and d(false,'You took ')..n..'.'or d(false,'The public wants its money back.'))
if o.ehp<=0 then return G.over(true,true)elseif o.hp<=0 then return G.over(false,true)end
o.ex=o.ex+1
if o.ex>5 then o.ex=1;o.rd=o.rd+1;o.br=Q(o.mb,o.br+18+P.s(2)*2);o.ebr=Q(o.meb,o.ebr+24);o.hp=Q(o.mh,o.hp+P.s(2))if o.rd>3 then return G.over(o.pt>o.ept,false)end
o.say=o.say..d(false,' The gong. Round ')..o.rd..'.'end
G.think();return true
end)end
end,
[18]=function(cK,az,aZ,d,P,u,E,b,z,B,I,Q,C)
return function(bn,c6)local o,j=u.f,b.person
local i
o.over,o.win=true,bn
b.Politics.addFame(o.c,o.k<3 and(bn and 3 or 1)or 0)az.gainCraft(j,24,bn and 3 or 1);P.grow(o.k==2 and 1 or 3,8);P.grow(2,6);P.xp(bn and 8+o.n*4 or 5)local c5=C((1-o.hp/o.mh)*26*aZ[o.k][5]*(P.has('nine')and 0.7 or 1))j.health=I(6,j.health-c5)
if bn then
u.w=u.w+1;u.r[o.k]=Q(9,u.r[o.k]+1);local s=o.pay+o.st*2;j.cash=j.cash+s;u.won=u.won+s
j.mood=Q(100,(j.mood or 60)+12)i=(c6 and d(false,'He lies there counting the lamps. ')or d(false,'The referee raised your hand. '))..d(false,'Yours: ')..b.dollars(s)..'.'
if o.n==9 and not u.ch[o.k]then u.ch[o.k]=true;if b.Past then b.Past.add((o.k==3 and d(false,'First in the cellars of the land: ')or d(false,'Champion of the country: '))..b.lower(E(aZ[o.k][1]))..'.',true)end;i=i..d(false,' You are the champion!')end
else
u.l=u.l+1;if u.r[o.k]>0 and z(2)==1 then u.r[o.k]=u.r[o.k]-1 end
local s=o.k<3 and C(o.pay*0.3)or 0;j.cash=j.cash+s
i=(c6 and d(false,'The ceiling was closer than you thought. ')or d(false,'The referee raised the other hand. '))..(s>0 and d(false,'For courage ')..b.dollars(s)..'.'or'')
if c6 and z(100)<=20+o.n*3+(o.k==3 and 20 or 0)-(P.has('nine')and 15 or 0)and b.Body then local r=b.Body.hurt(j,({'ribs','head','arm'})[z(3)],d(false,'The fight ended before the blow did.'));if r then i=i..' '..r end end
end
if c5>0 then i=i..d(false,' Health -')..c5..'.'end
if o.k==3 then
if b.Street then b.Street.name(bn and 2 or 1)end
if P.hit(B(P.caught(o.c,8)/2))then b.EduLaw.openCase(o.c,d(false,'Illegal fights'),C(20+o.pay),8,5);i=i..d(false,' A raid! Everyone was written down, there will be a trial.')end
end
b.log(E(aZ[o.k][1]),E(cK[o.n][1])..': '..(bn and d(false,'a win')or d(false,'a loss'))..'.')o.say=i
return true
end
end,
[19]=function(ea,L,b,B,I,Q,C)
return function(c,f,y,cu,es,dZ)local b={ink=function(k,n,t,l)dZ(k,n,t,l,1)end,cut=function(k,n,t,l)dZ(k,n,t,l,0)end}local m=cu==4 and-16 or cu==2 and 10 or cu==3 and-4 or 0
local ad=ea[cu]local function aq(aA,Y,dD,eL,dL)
local b2={}local function dI(h)if dL==1 then b.ink(h[1],f+h[3],h[2],h[4])else b.cut(h[1],f+h[3],h[2],h[4])end end
local aw,cv={},{}for e=1,#aA do
local h=aA[e];local k,n={},{};aw[e],cv[e]=k,n
for s=0,8 do
local w=s/8;local cU=h[2]+(h[5]-h[2])*w;local b1=h[3]+(h[6]-h[3])*w+eL;local X=h[1]+(h[4]-h[1])*w
if b1>0 then
for x=I(Y,Y+2*B((cU-b1-Y)/2)),Q(dD,B(cU+b1)),2 do
local l=x-cU;local t=b1*b1-l*l
if t>0 then t=t^0.5;if not k[x]or X-t<k[x]then k[x]=X-t end;if not n[x]or X+t>n[x]then n[x]=X+t end end
end
end
end
end
L.V.pause(12)for x=Y,dD,2 do
local i={}
for e=1,#aA do local k=aw[e][x];if k then
local s=#i+1;while s>1 and i[s-1][1]>k do i[s]=i[s-1];s=s-1 end
i[s]={k,cv[e][x]}end end
local s,A=1,0
while s<=#i do
local k,n=i[s][1],i[s][2]while i[s+1]and i[s+1][1]<=n do s=s+1;n=I(n,i[s][2])end
s=s+1
local aa,t=C(y>0 and c+k or c-n),I(1,C(n-k))
A=A+1
if dL<3 then
local h=b2[A]if h and h[3]+h[4]==x and math.abs(h[1]-aa)<=1 and math.abs(h[2]-t)<=2 and h[4]<8 then h[4]=h[4]+2
else if h then dI(h)end;b2[A]={aa,t,x,2}end
elseif x%6==0 then local v=I(2,C(t*0.42));b.ink(y>0 and aa or aa+t-v,f+x,v,1)end
end
end
for T,h in pairs(b2)do dI(h)end
end
local bW={{-6,58,13,-24,98,8},{-24,96,9,-32,136,5},{-32,138,5,-16,140,4},{8,58,14,26,94,9},{26,94,9,20,136,5},{20,138,5,38,140,4},{0,56,16,m*0.5,30,15},{m*0.5,30,15,m,6,18},{m-8,2,9,m+12,2,9},{m+2,-6,8,m*1.2+6,-20,7},{m*1.3+7,-32,15,m*1.3+11,-22,10},{m*1.3+21,-27,3,m*1.3+24,-24,3}}
local cf={{ad[7]+m,ad[8],9,ad[9]+m-4,ad[10],7},{ad[9]+m,ad[10],11,ad[9]+m+4,ad[10],11}}local bF={{ad[1]+m,ad[2],10,ad[3]+m,ad[4],7},{ad[3]+m,ad[4],7,ad[5],ad[6],6},{ad[5],ad[6],12,ad[5]+5,ad[6],11}}if es then
aq(cf,-20,30,2,2);aq(cf,-20,30,0,1)aq(bW,-50,144,2,2);aq(bW,-50,144,0,1)
aq(bF,-36,32,3,2);aq(bF,-36,32,0,1)for e=0,5 do b.cut(c+(m*0.6-14+e)*y-(y<0 and 10 or 0),f+12+e*5,10,1)end
b.cut(c-16,f+48,32,3);b.cut(c+14*y-1,f+54,3,18);for e=0,3 do b.cut(c+17*y-(y<0 and 6 or 0),f+74+e*5,6,1)end
b.cut(c+C(m*1.3+15)*y-2,f-32,4,2)
for e=0,3 do b.cut(C(c+(ad[5]+2)*y)-4,C(f+ad[6]-7+e*2),7-e,1)end
else
aq(cf,-20,30,2,1);aq(cf,-20,30,0,2)aq(bW,-50,144,2,1);aq(bW,-50,144,0,2);aq(bW,-14,138,-1,3)b.ink(c-15,f+50,30,22)b.ink(c+C(m*1.3+15)*y-2,f-33,4,3)
local aG=c+C(m*1.3+4)*y;for e=0,11 do local t=B((225-(14-e*2)^2)^0.5);local v=e<4 and t*2-e*2 or 12-e;b.ink(y>0 and aG+2-t or aG-2+t-v,f-46+e*2,v,2)end
aq(bF,-36,32,2,1);aq(bF,-36,32,0,2);aq(bF,-36,32,-1,3)end
end
end,
[20]=function(L,cK,aZ,d,G,u,E,eo,b,dC,B,I,cp,C)
return function()local o=u.f
if not o then b.screen='ring';return end
if not o.over and b.Rules.gate('fight')then return end
local bw=cK[o.n]b.header(E(aZ[o.k][1]),o.over and(o.win and d(false,'a win')or d(false,'a loss'))or d(false,'round ')..o.rd..d(false,' of 3 · exchange ')..o.ex..d(false,' of 5'))
b.bold(16,66,b.person.name:match('^%S+'),220,18);b.bold(244,66,E(bw[1]),224,18)local function cg(c,f,q,r,cV)b.box(c,f,220,14);local s=C(216*q/I(1,r));if cV then b.ink(c+2,f+2,s,10)else for h=0,s-2,4 do b.ink(c+2+h,f+2,2,10)end end end
cg(16,90,o.hp,o.mh,true);cg(244,90,o.ehp,o.meh,true);cg(16,108,o.br,o.mb);cg(244,108,o.ebr,o.meb)
b.text(16,124,d(false,'strength ')..o.hp..d(false,' · breath ')..o.br,220,15);b.text(244,124,d(false,'strength ')..o.ehp..d(false,' · breath ')..o.ebr,224,15)b.Pen.hall(o.k)dC(162,248,1,o.pose or 3,true);dC(318,248,-1,o.over and 3 or o.tl,false)
if b.dry then return end
if o.over then
b.wrap(o.say,424,444,27,6)b.btn(8,610,464,70,d(false,'Leave the hall'),function()L.tx(function()u.f=nil end);b.screen='ring'end);b.backFn=function()L.tx(function()u.f=nil end);b.screen='ring'end;return
end
local f=b.wrap(o.say,418,416,22,3);b.Rules.mark('fight',440,456)b.bold(16,486,d(false,'He ')..E(eo[o.tl])..'.',448,18)for e,s in ipairs(cp(o))do b.btn(8+(e-1)%2*236,514+B((e-1)/2)*60,228,54,E(s),function()o.pose=e;G.act(e)end)end
b.btn(8,638,464,48,d(false,'Give up'),G.yield)
b.bottom(function()b.err=d(false,'One leaves the ring after the gong.')end)end
end,
[21]=function(d,b,F,z,K,c8)
return function(a)local s=c8(a);a.blood=a.blood-s;a.lost=a.lost+s
if a.sleep>0 then a.sleep=a.sleep-1;if a.sleep==0 then a.msg=d(false,'The patient opened their eyes and asked how much longer.')end end
if a.blood>0 then return end
a.blood=0
if z(10)<=4 then if b.Politics then b.Politics.addFame(F.S(b.hero)or 1,-3)end;K(0,d(false,'The heart stopped. For a long time you sat in the corridor beside the patient\'s coat.'))
else K(0,d(false,'You had to close the wound and call the senior. The patient lived; so did you, but not at once.'))end
end
end,
[22]=function(d,cc,b,z,K,cn)
return function(a)if a.st>=3 then for e=1,#cc do if a.v[e]==1 or a.v[e]==2 then b.err=d(false,'You cannot sew yet: first tie every vessel.');return end end end
a.st=a.st+1
if a.st==5 then K(a.blood>=70 and 3 or a.blood>=40 and 2 or 1,d(false,'The last stitch. The patient woke and asked for soup. No soup yet.'));return end
a.msg=nil
local s=({1,2,1,0})[a.st]+(a.st<4 and z(4)<a.lv and 1 or 0)
for T=1,s do local bP={};for e=1,#cc do if a.v[e]==0 then bP[#bP+1]=e end end
if#bP>0 then local e=bP[z(#bP)];a.v[e]=1;a.s[e]=z(3)end end
cn(a)end
end,
[23]=function(M,g,V,ah,as,ag)
return function(a)local c,f=240,284;local i=a.st
local k,n=({[0]=0,122,140,140,122})[i],({[0]=0,26,62,62,24})[i]local function c9(j,h)local w={};for e=0,11 do local m=e/12*2*as;w[#w+1]=c+j*ah(m);w[#w+1]=f+h*ag(m)*(V(ah(m))>0.8 and 0.7 or 1)end;return g.soft(w,1)end
if i==2 or i==3 then
for m=-1,1,2 do for h=-1,1,2 do local aG=c+h*62
g.shape({aG-5,f+m*44,aG+5,f+m*44,aG+5,f+m*112,aG-5,f+m*112},2);g.shape({aG-15,f+m*112,aG+15,f+m*112,aG+15,f+m*119,aG-15,f+m*119},1)end end
if i==2 then
local e=a.case
if e==1 then g.shape({c-8,f+4,c+14,f-4,c+40,f+4,c+56,f+20,c+48,f+28,c+30,f+14,c+8,f+10,c-4,f+14},3,2)
elseif e==2 then g.shape({c-20,f+18,c-2,f-24,c+8,f-8,c+26,f-18,c+12,f+22},4)elseif e==3 then for h=0,4 do g.ball(c+ah(h*1.26)*13,f+ag(h*1.26)*9,2)end;g.ball(c,f,24,2,17)elseif e==4 then g.ball(c+4,f+2,17,3);else g.shape({c-26,f+6,c-14,f-18,c+12,f-20,c+28,f-2,c+18,f+18,c-10,f+20},3,2)end
end
for h=-2,2 do local X=c+h*44;g.shape({X-30,f+26,X-26,f+2,X,f-10+h%2*8,X+26,f+4,X+30,f+28,X,f+38},3,2)end
for h=-1,1 do local X=c+h*50;g.shape({X-32,f-8,X-24,f-34,X+4,f-42,X+30,f-30,X+32,f-6,X,f+2},3,2)end
end
if i>0 then
if i==4 then for e=-4,4 do local X=c+e*24;g.path({X-5,f-13,X+5,f+13});g.path({X+5,f-13,X-5,f+13})end;g.path({c-110,f,c-40,f+2,c+40,f-2,c+110,f})end
g.shape(c9(k,n),i==1 and 4 or i==4 and 2 or 1)g.shape(c9(k+7,n+7),2);g.shape(c9(k+16,n+15),4)else for e=0,11 do local D=c-118+e*21;g.path({D,f+ag(e*0.6)*2,D+11,f+ag(e*0.6+0.3)*2})end end
for m=-1,1,2 do g.path({c+m*30,f-104,c+m*80,f-98,c+m*128,f-80,c+m*164,f-50});g.path({c+m*150,f+70,c+m*176,f+40,c+m*186,f+8})end
g.shape(g.oval(c,f,208,122,26),2)for e=0,43 do local m=e/44*2*as;local x=1.06+e%3*0.07;g.path({c+ah(m)*212,f+ag(m)*126,c+ah(m+0.04)*212*x,f+ag(m+0.04)*126*(x+0.03)})end
g.mark(g.oval(c,f,216,129,26))M.hatch(8,152,472,152,472,418,8,418,12);g.box(8,152,463,266)
end
end,
[24]=function(eb,ap,d,g,cc,en,E,b,N,ev,ah,B,c8,Q,cn,eM,as,C,ag)
return function(a,f)b.bar(f-4,d(false,'Strength'),a.blood,100);b.bar(f+26,d(false,'Sleeps, moves'),a.sleep,20)local J=b.oy
g.show('cut'..a.st..a.case,8,152,471,418,function()eM(a)end)b.oy=0
for e,i in ipairs(cc)do if a.v[e]>0 then
local c,v=240+i[1],284+i[2]for h=-20,20,2 do local t=C((1-(h/22)^2)^0.5*27);b.cut(c-t,v+h,t*2,2)end
for h=0,4 do b.g:polyline({c-25,v-7+h,c-8,v-3+h,c+6,v-1+h,c+25,v+5+h})end
for h=0,2 do b.g:polyline({c-4,v-2+h,c+4,v-11+h,c+12,v-15+h});b.g:polyline({c+4,v+2+h,c-3,v+10+h,c-10,v+13+h})end
if a.v[e]==1 then
for h=0,1 do local j={};for m=0,24 do j[#j+1]=C(c+ah(m*as/12)*(29+h));j[#j+1]=C(v+ag(m*as/12)*(22+h))end;b.g:polyline(j)end
for h=1,a.s[e]do local k=c+(h-(a.s[e]+1)/2)*15;b.cut(k-7,v+23,14,20);for x=0,7 do local t=x<5 and 2+x*2 or 14-x;b.ink(k-B(t/2),v+25+x*2,t,2)end end
elseif a.v[e]==2 then
for h=0,2 do b.line(c-12+h,v-26,c+5+h,v+10);b.line(c+12+h,v-26,c-5+h,v+10)end
for m=-1,1,2 do local j={};for x=0,8 do j[#j+1]=C(c+m*15+ah(x*0.7854)*7);j[#j+1]=C(v-32+ag(x*0.7854)*7)end;b.g:polyline(j)end
else for h=-2,2 do b.line(c+h*2-2,v-9,c+h*2+2,v+9)end end
if a.v[e]<3 then b.hit(c-34,v-30,68,62,N(function()ap.cut.tap(a,e)end),'vessel '..e)end
end end
b.oy=J
f=408
local s=c8(a)b.wrap((a.msg and a.msg..' 'or'')..(s>0 and d(false,'Lost each move: ')..s..'. 'or'')..d(false,'Free clamps: ')..ev(a)..'.',f,412,22,2)
local i=en[a.st+1]b.btn(8,462,464,66,a.st+1 ..d(false,' of 5. ')..E(i)..(a.st==2 and E(eb[a.case])or''),N(function()ap.cut.step(a)end))b.btn(8,536,228,60,d(false,'Drip · ')..a.drip,N(function()if a.drip>0 then a.drip=a.drip-1;a.blood=Q(100,a.blood+20);a.msg=d(false,'The cheeks grew pink.');cn(a)else b.err=d(false,'No drips left.')end end))
b.btn(244,536,228,60,d(false,'Ether · ')..a.ether,N(function()if a.ether>0 then a.ether=a.ether-1;a.sleep=Q(20,a.sleep+5);a.blood=a.blood-4;a.msg=d(false,'Even breath, a fainter pulse.');cn(a)else b.err=d(false,'The ether has run out.')end end))
b.text(16,604,d(false,'Drip: strength +20. Ether: sleep +5 moves, strength -4.'),448,17)end
end,
[25]=function(d,cb,g,E,b,N,K,B,I,eN,C)
return function(a,f)b.text(16,f-4,d(false,'Notes: ')..a.n..d(false,' of ')..a.last..d(false,' · mistakes ')..a.bad..d(false,' of 3'),400,19)
g.show('piano',8,114,471,380,eN)local J=b.oy;b.oy=0
local af=a.look and a.q or a.put;local s=a.look and a.n or#a.put
local aa,bZ
for e=1,s do
local c,v=54+(af[e]-1)*93,152+B((e-1)*190/I(1,a.n-1))if aa then local y=I(1,((c-aa)^2+(v-bZ)^2)^0.5);local k,n=(c-aa)/y,(v-bZ)/y;for h=18,y-22,9 do b.line(aa+k*h,bZ+n*h,aa+k*(h+4),bZ+n*(h+4))end end
for h=-15,15 do local t=C((1-(h/16)^2)^0.5*16);b.ink(c-t,v+h,t*2,1)end
for h=-11,11 do local t=C((1-(h/12)^2)^0.5*12);b.cut(c-t,v+h,t*2,1)end
b.bold(c-15,v-12,tostring(e),30,20,true)aa,bZ=c,v
end
b.oy=J
f=362
for e=1,5 do local c=8+(e-1)*93
b.box(c,f,92,178);b.box(c+1,f+1,90,176);if e>1 and e~=4 then b.ink(c-23,f,45,96)end
b.bold(c,f+140,E(cb[e]),92,21,true)if not a.look then b.hit(c,f,92,178,N(function()local A=#a.put+1
if a.q[A]~=e then
a.bad=a.bad+1;a.put,a.look={},1;a.note=d(false,'Wrong one: after number ')..A-1 ..d(false,' comes ')..E(cb[a.q[A]])..'.'
if a.bad>3 then K(0,d(false,'The public clapped before you had finished. Out of politeness.'))end
return
end
a.put[A]=e;a.note=nil
if A==a.n then
if a.n==a.last then local m=a.bad+a.peek;K(m==0 and 3 or m<=2 and 2 or 1,m<=2 and d(false,'The last note still hangs under the ceiling and listeners stand in the doorway.')or d(false,'The melody did not know itself at once. But it did.'))
else a.n,a.put,a.look,a.note=a.n+1,{},1,d(false,'Right! Now one note longer.')end
end
end),d(false,'key ')..e)end
end
b.text(16,546,a.note or a.look and d(false,'Remember the order by the numbers.')or d(false,'Notes played: ')..#a.put..d(false,' of ')..a.n,448,19)
if a.look then b.btn(8,578,464,70,d(false,'I have it, I play'),N(function()a.look,a.note=nil,nil end))else b.btn(8,578,464,70,d(false,'Look once more'),N(function()a.look,a.put,a.peek=1,{},a.peek+1 end))end
end
end,
[26]=function(bH,cX,z,cl)
return function(a,a7)
local cv,af=cX(),{}local bw=cX()for e=1,a7+3 do local j=bw[e]for T=1,30 do
local w=z(6);if w>2 and z(2)==1 then w=z(2)end
local t={j,w,w<=2 and(j+z(5)-1)%6+1 or nil}local d3;for T,h in ipairs(af)do if h[2]<=2 and h[3]==j and h[1]==t[3]then d3=true end end
if not d3 and cl(cv,t)then af[#af+1]=t;break end
end
end
a.w,a.n,a.seed=af,0,z(900)for T=1,60 do a.at=cX();if bH(a.at,af)<=#af-3 then break end end
end
end,
[27]=function(d,bH,K)
return function(a,e)if not a.pick then a.pick=e;return end
if a.pick==e then a.pick=nil;return end
a.at[e],a.at[a.pick]=a.at[a.pick],a.at[e];a.pick=nil;a.n=a.n+1
if bH(a.at,a.w)==#a.w then K(a.n<=5 and 3 or a.n<=9 and 2 or 1,d(false,'Everyone is seated and smiles at each other. Nobody looked away in the photograph.'))elseif a.n>=14 then K(0,d(false,'The guests got tired of changing seats and went to stand in the corridor. They are happy there.'))end
end
end,
[28]=function(ap,cL,d,E,b,N,bH,K,B,cl,I)
return function(a,f)b.text(16,f-4,d(false,'Window'),90,18);b.text(110,f-4,d(false,'Moves: ')..a.n..d(false,' of 14'),220,18,true);b.text(340,f-4,d(false,'Door'),88,18,true)f=f+28
for e=1,6 do
b.pause(3)local j=a.at[e];local c,v=8+(e-1)%3*156,f+B((e-1)/3)*162
local cG,al=false,true
for T,t in ipairs(a.w)do if t[1]==j then cG=true;if not cl(a.at,t)then al=false end end end
b.card(c,v,152,156);if a.pick==e then for h=2,5 do b.box(c+h,v+h,152-h*2,156-h*2)end end
b.Face.coarse=true;b.Face.who(c+30,v+12,0.951,{name='guest '..a.seed..' '..j,fem=j%2==0,age=20+(a.seed+j*37)%50,craftId=11},cG and(al and 1 or 2)or nil);b.Face.coarse=nil
b.cut(c+6,v+124,140,26);b.bold(c+6,v+125,E(cL[j]),140,19,true)b.hit(c,v,152,156,N(function()ap.quiz.swap(a,e)end),'seat '..e)end
f=f+332
local eq={{false,'next to: '},{false,'not next to: '},{false,'in the front row'},{false,'in the back row'},{false,'by the window'},{false,'by the door'}}
for e,t in ipairs(a.w)do
local v=f+(e-1)*27;b.box(18,v+3,16,16);if cl(a.at,t)then b.ink(20,v+5,12,12)end
b.text(44,v,E(cL[t[1]])..': '..E(eq[t[2]])..(t[3]and E(cL[t[3]])or''),420,19)end
f=f+#a.w*27+8
b.btn(8,I(f,600),464,54,d(false,'Let them sit like this'),N(function()local aw=#a.w-bH(a.at,a.w);K(aw==1 and 1 or 0,aw==1 and d(false,'One guest sighed all evening. The rest were content.')or d(false,'In half an hour they all changed seats by themselves, loudly.'))end))
end
end,
[29]=function(d,b,K)
return function(a,s)local e=a.on
if a.s[e]==a.a[e]then b.err=d(false,'This pin is set. Choose another.');return end
a.s[e]=a.s[e]+s;a.left=a.left-1
local aF=true
if a.s[e]>a.a[e]then a.s[e]=0;a.left=a.left-1;a.msg=d(false,'Too hard: the pin fell and it was heard.')elseif a.s[e]==a.a[e]then a.msg=d(false,'Click! The pin is set.')else a.msg=nil end
for h=1,#a.a do if a.s[h]~=a.a[h]then aF=false end end
if aF then K(a.left>=3 and 3 or a.left>=1 and 2 or 1,d(false,'A click, quiet and polite. It is open.'));return end
if a.left<=0 then K(0,d(false,'A light came on behind the door. The pick stayed in the lock, you in the lane.'));return end
if a.s[e]==a.a[e]then for h=1,#a.a do if a.s[h]~=a.a[h]then a.on=h;break end end end
end
end,
[30]=function(ap,d,P,g,E,b,N,et,K,B,I,C)
return function(a,f)local s=#a.a;local t=B(400/s)b.text(16,f-4,d(false,'Moves left: ')..a.left,400,20)g.show('lock'..s,8,114,471,404,function()et(s)end)
local J=b.oy;b.oy=0
for e=1,s do
local c=40+B((e-0.5)*t);local al=a.s[e]==a.a[e]local eJ=346-B(a.s[e]*110/(al and a.a[e]or I(a.a[e]+1,10)))local Y=eJ-46
local j,c0={},false
for h=0,7 do local v=142+(Y-144)*h/7;j[#j+1]=c+(c0 and 13 or-13);j[#j+1]=C(v);c0=not c0 end;b.g:polyline(j)
if al then b.ink(c-15,Y,30,360-Y);b.cut(c-15,234,30,2)else b.cut(c-15,Y,30,360-Y);for h=0,1 do b.box(c-15+h,Y+h,30-h*2,360-Y-h*2)end;for h=Y+8,352,8 do b.line(c+2,h,c+12,h)end end
if a.on==e and not al then b.g:polyline({c-8,372,c,364,c+8,372,c-8,372});b.ink(c-2,370,4,12)end
b.hit(c-34,110,68,262,N(function()a.on=e end),'pin '..e)end
for h=0,1 do for c=24,452,12 do b.line(c,234+h,c+7,234+h)end end
b.oy=J
for e=1,s do local c=40+B((e-0.5)*t);if a.on==e then b.box(c-40,394,80,30)end;b.bold(c-42,398,ap.lock.word(a,e),84,18,true)end
b.wrap(a.msg or(P.has('eye')or P.s(6)>=7)and a.a[a.on]>a.s[a.on]and d(false,'Your fingers tell you: left to go ')..(a.a[a.on]-a.s[a.on])..'.'or d(false,'The dashed line: lift the pin up to it.'),434,444,22,2)
for e,w in ipairs({{false,'Gently · 1'},{false,'Evenly · 2'},{false,'Hard · 3'}})do b.btn(8+(e-1)*156,486,152,76,E(w),N(function()ap.lock.push(a,e)end))end
b.btn(8,572,464,56,d(false,'Give up'),N(function()a.quit=1;K(0,d(false,'The lock kept its opinion.'))end))
end
end,
[31]=function(d,a4,er,z,K,I)
return function(a,e)if a.t[e]then return end
local y=er(e,a.a);a.left=a.left-1
if y==0 then
a.i=a.i+1;a.t={};a.msg=a.i<=3 and d(false,'Click! The dial turns the other way. Find the next number.')
if a.i>3 then a.open=1;a.left=I(1,a.left);a.msg=d(false,'The door opened. Be quick while the watchman is far.')else a.a=(a.a+2+z(a4-5))%a4+1 end
return
end
a.t[e]=y==1 and 3 or y<=3 and 2 or y<=5 and 1 or 4
a.msg=({d(false,'Dull, rather far.'),d(false,'Clear. Somewhere near.'),d(false,'It rings! Right beside.'),d(false,'Silence.')})[a.t[e]]
if a.left<=0 then a.msg=nil;K(0,d(false,'The watchman came to see who turns the dial so patiently.'))end
end
end,
[32]=function(g,a4,ah,B,as,ag)
return function(de)local c,f=240,294
if de then
for e=6-de,5 do local k,n=176+e%3*62,372-B(e/3)*66;g.path({k-8,n-14,k+8,n-14});g.shape({k-22,n+20,k-26,n,k-14,n-20,k-8,n-28,k+8,n-28,k+14,n-20,k+26,n,k+22,n+20},e%2==0 and 3 or 2,1)end
g.lines(128,396,220,24,3);g.box(124,150,228,272)
g.ball(420,284,10,1,26);g.shape({360,128,452,150,452,424,360,444},4);g.box(112,138,252,296)else
g.ball(c,f,12,1);for e=0,3 do local k=e*as/2+0.4;g.limb(c,f,5,c+ah(k)*46,f+ag(k)*46,4,2);end
g.ball(c,f,56,3);g.ball(c,f,62,2)for e=1,a4 do local k=(e-1)/a4*2*as-as/2;g.path({c+ah(k)*64,f+ag(k)*64,c+ah(k)*76,f+ag(k)*76})end
g.ball(c,f,80,2);g.ball(c,f,148,2)for e=0,3 do g.ball(e%2==0 and 60 or 420,e<2 and 142 or 446,8,3)end
end
if not de then g.slope(36,124,408,340,9)end
g.box(36,124,408,340);g.box(28,116,424,354)end
end,
[33]=function(dp,ap,d,g,a4,b,N,ah,K,as,C,ag,d4)
return function(a,f)local J=b.oy
if a.open then
b.bold(16,f-4,d(false,'Bags taken: ')..a.bags..d(false,' of ')..dp,400,20)
g.show('vault'..a.bags,8,114,471,472,function()d4(dp-a.bags)end)b.wrap(a.msg or d(false,'Moves until the watchman comes: ')..a.left..'.',462,444,24,2)b.btn(8,516,464,70,d(false,'Take a bag · moves left ')..a.left,N(ap.safe.take))
b.btn(8,594,464,60,d(false,'Enough, we leave'),N(function()K(a.bags>=4 and 3 or a.bags>=2 and 2 or a.bags==1 and 1 or 0,a.bags>0 and d(false,'You closed the door behind you. In the morning the cashier long wondered what was wrong.')or d(false,'Opened, looked and closed. An excursion.'))end))
return
end
b.text(16,f-4,d(false,'Number ')..a.i..d(false,' of 3 · tries ')..a.left,400,20)g.show('safe',8,114,471,472,function()d4()end)b.oy=0
for e=1,a4 do
local k=(e-1)/a4*2*as-as/2;local c,v=C(240+ah(k)*114),C(294+ag(k)*114)
local w=a.t[e]if w then
b.cut(c-17,v-15,34,30)if w==4 then b.ink(c-3,v-3,6,6)else for h=1,w do for m=0,1 do local j={};for x=-3,3 do j[#j+1]=C(c-12+ah(x*0.3)*(h*8+m));j[#j+1]=C(v+ag(x*0.3)*(h*8+m))end;b.g:polyline(j)end end;b.ink(c-14,v-2,4,4)end
else b.text(c-18,v-10,tostring(e*5),36,18,true)end
b.hit(c-21,v-21,42,42,N(function()ap.safe.listen(a,e)end),'mark '..e)end
b.oy=J
b.wrap(a.msg or d(false,'Put your ear to it and turn: tap any mark.'),462,444,24,2)b.btn(8,594,464,60,d(false,'Leave while it is quiet'),N(function()a.quit=1;K(0,d(false,'The safe kept the money.'))end))
end
end,
[34]=function(d,P,b,U,K,b3)
return function(a)local q,c,f=b3(a)if a.y==6 or not(q[a.x*10+a.y]or c==a.x and f==a.y)then return end
if P.hit(U(6+(P.s(3)-5)*4+(P.has('soft')and 12 or 0),0,40))then b.err=d(false,'He looked straight at you and thought of taxes.');return end
a.seen=a.seen+1;b.err=d(false,'"Looking for something?" You study the soap.')
if a.seen>=2 then b.err=nil;K(0,d(false,'"And now the pockets, please." The shop closed for stock-taking with you inside.'))end
end
end,
[35]=function(d,E,dz,b,V,K,b3,dj,dk,cF)
return function(a,k,n)if V(k-a.x)+V(n-a.y)~=1 or cF(a,k,n)then return end
local T,bt,aK=b3(a)if bt==k and aK==n then b.err=d(false,'The owner stands there. Better not push.');return end
a.x,a.y,a.n=k,n,a.n+1
local ab=k*10+n;local e=a.g[ab]if e then a.g[ab]=nil;a.bag=a.bag+1;a.sum=a.sum+dz[e][2];b.err=d(false,'In your pocket now: ')..E(dz[e][1])..'.'end
if n==6 and a.bag>0 then b.err=nil;K(a.sum>=9 and a.seen==0 and 3 or a.sum>=5 and 2 or 1,d(false,'The bell on the door rang, you held the door for a lady. Out.'));return end
dk(a);dj(a)
end
end,
[36]=function(M,g)
return function(e,D,q)local c,f=M.P(D,q,13)if e==1 then g.ball(c-2,f-4,1.4);g.ball(c+5,f-3,1.2);g.shape({c-11,f,c+10,f,c+10,f-8,c-11,f-1},2)elseif e==2 then g.lines(c-6,f-11,12,5,2);g.box(c-7,f-16,14,16);g.solid(c-8,f-18,16,2)elseif e==3 then g.path({c,f-11,c,f-16,c,f-11,c+4,f-10});g.ball(c,f-11,7,2);g.shape({c-11,f,c-10,f-14,c,f-23,c+10,f-14,c+11,f},1)
else g.ball(c,f-6,2);g.shape({c-12,f-9,c-9,f-16,c+9,f-16,c+12,f-9},4);g.box(c-12,f-9,24,9)end
M.flat(D-0.27,q-0.27,D+0.27,q+0.27,13,0);M.walls(D-0.27,q-0.27,D+0.27,q+0.27,0,13,{dark=3})end
end,
[37]=function(ap,M,d,dv,g,b,V,N,K,B,b3,eS,dj,dk,e_,cF)
return function(a,f)local eR,bt,aK,bM,bN=b3(a)b.text(16,f-4,d(false,'Things in pocket: ')..a.bag..d(false,' · seen ')..a.seen..d(false,' of 2'),410,18)
b.bold(16,f+20,a.blind>0 and d(false,'The owner looks for the coin, moves: ')..a.blind or d(false,'The owner will ')..({d(false,'walk on.'),d(false,'stand still.'),d(false,'turn round!')})[a.nx],410,19)
local ab='shop'..a.m..a.x..a.y..':'..a.o..a.d..a.blind..a.seen;for e in pairs(a.g)do ab=ab..','..e end
g.show('shop'..a.n..':'..#ab..ab:sub(1,22),4,134,475,492,function()local aj={}for n=1,6 do for k=1,6 do local eu=dv[a.m][n]:sub(k,k)local bS=k*10+n
if k==a.x and n==a.y then aj[#aj+1]={k+n+0.2,1,k,n}end
if k==bt and n==aK then aj[#aj+1]={k+n+0.1,2,k,n}end
if n<6 and eu=='#'then aj[#aj+1]={k+n,3,k,n}elseif a.g[bS]then aj[#aj+1]={k+n,4,k,n,a.g[bS]}end
end end
table.sort(aj,function(j,h)if j[1]~=h[1]then return j[1]>h[1]end;return j[3]>h[3]end)
for T,w in ipairs(aj)do
local D,q=w[3]-0.5,w[4]-0.5;local c,p=M.P(D,q,0)if w[2]==1 then g.man(c,p+5,50,{coat=1,hat='cap'})elseif w[2]==2 then g.man(c,p+5,54,{coat=2,legs=1,belt=true,face=(bM-bN)<0 and-1 or 1,back=bM+bN<0,arms={22,60,-14,46}})elseif w[2]==3 then
for h=0,2 do M.round(D-0.28+h*0.28,q-0.1+h%2*0.2,5,h%2==0 and 4 or 3,34,44+h%2*5)end
M.flat(D-0.44,q-0.4,D+0.44,q+0.4,34,0)for h=1,2 do M.line({D-0.44,q+0.4,h*11,D+0.44,q+0.4,h*11});for m=0,4 do local k,n=M.P(D-0.36+m*0.18,q+0.4,h*11);g.box(k-2,n-6-m%2*2,4,5+m%2*2)end end
M.walls(D-0.44,q-0.4,D+0.44,q+0.4,0,34,{dark=3})else e_(w[5],D,q)end
end
for e in pairs(eR)do eS(B(e/10)-1,e%10-1)end
local y=dv[a.m][6]:find('D');M.line({y-0.85,5.15,0,y-0.15,5.15,0,y-0.15,5.85,0,y-0.85,5.85,0,y-0.85,5.15,0});for h=1,4 do M.line({y-0.85+h*0.14,5.2,0,y-0.85+h*0.14,5.8,0})end
M.line({y-1,5,0,y-1,6,0,y,6,0,y,5,0})for h=0,2 do local k,n=M.P(1+h*1.8,0,26);local m,o=M.P(2.2+h*1.8,0,26);for x=0,4 do local i,v=k+(m-k)*(x+0.5)/5,n+(o-n)*(x+0.5)/5;g.box(i-3,v-9-x%2*3,6,9+x%2*3)end;g.path({k,n,m,o});g.path({k,n+2,m,o+2})end
for h=0,1 do local k,n=M.P(0,1+h*2.2,20);local m,o=M.P(0,2.3+h*2.2,20);g.path({k,n,m,o,m,o-30,k,n-30,k,n,(k+m)/2,(n+o)/2,(k+m)/2,(n+o)/2-30});g.path({k,n-15,m,o-15})end
g.board(6,5,62)end,{38,23,240,206})local J=b.oy;b.oy=0
for e=1,4 do local k,n=a.x+({1,-1,0,0})[e],a.y+({0,0,1,-1})[e]
if not cF(a,k,n)then local c,v=240+(k-n)*38,206+(k+n-1)*23;b.hit(c-37,v-22,74,44,function(j,h)if j then local i,w=(j-240)/38,(h-206)/23;local m,o=B((i+w)/2)+1,B((w-i)/2)+1;if V(m-a.x)+V(o-a.y)==1 and not cF(a,m,o)then k,n=m,o end end
N(function()ap.shelf.go(a,k,n)end)()
end,k..':'..n);if not(k==bt and n==aK)then b.g:polyline({c-30,v,c,v-18,c+30,v,c,v+18,c-30,v})end end
end
b.oy=J
b.text(16,480,d(false,'Diamonds show where you may step.'),448,17)b.btn(8,506,228,62,d(false,'Wait'),N(function()a.n=a.n+1;dk(a);dj(a)end))
b.btn(244,506,228,62,d(false,'Toss a coin · ')..a.coin,N(function()if a.coin>0 then a.coin,a.blind,a.n=a.coin-1,3,a.n+1;b.err=d(false,'The coin rolled under a counter. The owner went to listen to it.')else b.err=d(false,'No coins left.')end end))
b.btn(8,576,464,56,d(false,'Put it all back and leave'),N(function()a.quit=1;K(0,d(false,'You put everything back and bought matches.'))end))end
end,
[38]=function(b8,b,ah,as,C,ag)
return function(c,f,e,x)local J=b.oy
if e>=6 then local t,l=C(x*1.5),C(x*0.85);b.cut(c-t,f-l,t*2,l*2);b.box(c-t,f-l,t*2,l*2);b.box(c-t+4,f-l+4,t*2-8,l*2-8)
if x>16 then for m=-1,1,2 do for h=0,5 do b.line(c+m*(t-8)-3,f-l+10+h*4,c+m*(t-8)+3,f-l+8+h*4)end end end
b.bold(c-t,f-(x>16 and 13 or 9),b8[e][1],t*2,x>16 and 22 or 15,true);return end
for h=0,1 do local j={};for k=0,20 do j[#j+1]=C(c+ah(k*0.31416)*(x-h));j[#j+1]=C(f+ag(k*0.31416)*(x-h)+J)end;b.g:polyline(j)end
if x>16 then
local j={};for k=0,35 do local m=k*as/18*1;local i=k%2==0 and x-4 or x-1;j[#j+1]=C(c+ah(m)*i);j[#j+1]=C(f+ag(m)*i+J)end;b.g:polyline(j)end
b.bold(c-x,f-(x>16 and 12 or 8),b8[e][1],x*2,x>16 and 21 or 15,true)end
end,
[39]=function(b8,am,d,g,E,b,N,dF,ew,B)
return function(a,f)local ec={1,5,10,25,50,100,200}local function dc(s)return'$'..s//100 ..'.'..(s%100<10 and'0'or'')..s%100 end
local h=a.q[a.i];local ai,s=0,#a.put
for T,e in ipairs(a.put)do ai=ai+ec[e]end
g.show('till',8,92,471,362,ew)local J=b.oy;b.oy=0
b.Face.who(22,112,1.1,{name='buyer'..h[3],fem=h[3]==1 or h[3]==5,age=({45,12,33,74,38})[h[3]],craftId=9},a.bad>0 and 2 or nil)b.text(146,100,E(am.BUYER[h[3]]),224,17)b.text(146,130,d(false,'Price ')..dc(h[1]),220,21);b.text(146,158,d(false,'Given ')..dc(h[2]),220,21)
b.text(16,254,d(false,'On the counter ')..dc(ai),330,19)for e,A in ipairs(a.put)do dF(30+(e-1)%14*32,304,A,A>=6 and 11 or 10+A)end
b.oy=J
f=352
for e=1,7 do local c,v=8+(e-1)%4*117,f+B((e-1)/4)*88;dF(c+56,v+40,e,e>=6 and 34 or 25+e*3);b.hit(c,v,112,82,N(function()if#a.put<14 then a.put[#a.put+1]=e end end),b8[e][1]..(e<6 and d(false,'c')or''))end
b.btn(359,f+92,113,74,d(false,'Undo'),N(function()a.put[#a.put]=nil end))b.btn(8,f+182,464,66,d(false,'Give the change'),N(function()am.change(a,ai,s)end))if a.note then b.text(16,f+252,a.note,448,17,true)else b.text(16,f+252,d(false,'Buyer ')..a.i..d(false,' of 3'),448,17,true)end
end
end,
[40]=function(g,B,C)
return function(c,f,i,e,x)local r=i/2;local X,p=c+r,f+i-10
if e==1 then for h=0,4 do g.tree(C(X+({-18,14,-2,-26,26})[h+1]*i/84),C(p-({0,3,14,22,26})[h+1]*i/84),C((34+(x+h)%3*4)*i/84),(x+h)%3>0)end
elseif e==2 then g.tree(C(c+i*0.82),C(f+i*0.62),C(i*0.3));g.water(X,f+r+4,i*0.38,i*0.24)
elseif e==3 then g.house(X-i*0.06,p,i*0.42);if x%2==0 then g.tree(C(c+i*0.86),C(p),C(i*0.34))end;if i>70 then g.house(X+i*0.08,p-i*0.36,i*0.3)end
elseif e==4 then g.hill(X-8,p,i*0.34,i*0.3);g.hill(X+i*0.14,p-i*0.22,i*0.28,i*0.26)
elseif e==5 then for h=0,5 do g.wheat(c+i*(0.22+h%3*0.28),f+i*(0.46+B(h/3)*0.42))end
else for h=0,2 do local k,n=c+i*(0.25+h*0.24),f+i*(0.4+(h+x)%3*0.2);g.path({k-6,n,k-3,n-7,k,n,k+3,n-8,k+6,n})end end
end
end,
[41]=function(am,ca,d,g,b,N,z,B,eD)
return function(a,f)local i=B(460/a.w);local aO,Y=240-B(i*a.w/2),118
local e0=a.gig==nil and ca.current and(ca.current.roleId==61 or ca.current.roleId==62 or ca.current.roleId==63)a.seed=a.seed or a.x*7+a.y*3+z(50)b.text(16,f-4,d(false,'Tries left: ')..a.left,410,20)g.show('seek'..a.w..':'..a.seed,4,Y-2,475,Y+a.w*i+2,function()
for n=a.w,1,-1 do for k=1,a.w do local x=(k*11+n*17+k*n*5+a.seed)%12
local e=e0 and(x<7 and 3 or x<10 and 1 or 2)or({1,4,5,3,6,1,5,2,4,6,3,1})[x+1]eD(aO+(k-1)*i,Y+(n-1)*i,i,e,x)end end
for e=0,a.w do for h=0,a.w*4-1 do g.path({aO+e*i,Y+h*i/4+3,aO+e*i,Y+h*i/4+11});g.path({aO+h*i/4+3,Y+e*i,aO+h*i/4+11,Y+e*i})end end
end)local J=b.oy;b.oy=0
for n=1,a.w do for k=1,a.w do
local c,v=aO+(k-1)*i,Y+(n-1)*i;local e=k*10+n;local q=a.t[e]if q then local r=c+B(i/2);local l=v+B(i/2)-24;b.cut(r-22,l-4,44,52);b.box(r-20,l,40,34);b.box(r-18,l+2,36,30);b.ink(r-2,l+34,4,14);b.bold(r-20,l+5,tostring(q),40,23,true)
else b.hit(c,v,i,i,N(function()am.dig(a,k,n)end),k..':'..n)end
end end
b.oy=J
local W=Y-18+a.w*i+12
b.wrap(a.n==0 and d(false,'Start near the middle: that rules out more.')or d(false,'The number on a board: that many steps to the find.'),W,444,22,2)
end
end,
[42]=function(at,ac)
return function(m)local h,aF,e={{m.x,m.y,m.t,m.up or 0,0}},{},1
while h[e]do
local i=h[e];e=e+1
for y=1,6 do
local c,f,D=i[1]+({1,-1,0,0,0,0})[y],i[2]+({0,0,1,-1,0,0})[y],0
if y==6 then D=i[4]+1 end
if c>=1 and c<=ac and f>=1 and f<=ac and(y<6 or c==m.gx and f==1)and i[3]+1<=30 then
if D==2 then return i[5]+1 end
local ab=((i[3]+1)*100+c*10+f)*2+D
if not aF[ab]and not at.seen(m,c,f,i[3]+1)then aF[ab]=true;h[#h+1]={c,f,i[3]+1,D,i[5]+1}end
end
end
end
end
end,
[43]=function(L,at,d,ac,b,V)
return function(c,f,cT)local m=b.Prison.e
if not m or m.over then return false end
if not cT and(V(c-m.x)+V(f-m.y)>1 or c<1 or c>ac or f<1 or f>ac)then return false end
if cT and not(m.x==m.gx and m.y==1)then b.err=d(false,'First reach the rope at the wall.');return false end
return L.tx(function()local eF=at.guard(m,m.t)
local bt,aK=m.x,m.y
m.t=m.t+1;m.x,m.y=c,f;m.say=nil
if cT then m.up=(m.up or 0)+1 else m.up=nil end
if m.up==2 then m.over,m.win=true,true;m.say=d(false,'The barbed wire kept a sleeve to remember you by. On the far side it smelled of a river and of somebody\'s supper.');return true end
local i=at.seen(m,c,f,m.t)local p=at.guard(m,m.t)if aK==m.gr and f==aK and c==eF and p==bt then i=3 end
if i then
if m.left>0 then m.left=m.left-1;m.up=nil;m.say=i==3 and d(false,'The guard stopped, listened and sneezed. Lucky. Not twice.')or d(false,'The beam passed over you. You became a post and were believed. Not twice.')
else m.over=true;m.say=i==3 and d(false,'"Going somewhere?" The guard sounded almost sorry.')or d(false,'The beam stopped, came back and stayed. The siren began to howl.')end
elseif m.t>=30 then m.over=true;m.say=d(false,'The sky turned grey, the bell rang for morning. You were counted in the middle of the yard.')end
return true
end)end
end,
[44]=function(at,M,ac,g,V)
return function(m)local aj={}local eE,eG,eC=at.guard(m,m.t)for f=1,ac do for c=1,ac do
if c==m.x and f==m.y and not(m.over and m.win)then aj[#aj+1]={c+f+0.2,1,c,f}end
if c==eE and f==eG then aj[#aj+1]={c+f+0.1,2,c,f}end
if m.box[c*10+f]then aj[#aj+1]={c+f+(0.3),3,c,f}end
end end
table.sort(aj,function(j,h)if j[1]~=h[1]then return j[1]>h[1]end;return j[3]>h[3]end)for T,w in ipairs(aj)do
local D,q=w[3]-0.5,w[4]-0.5;local c,p=M.P(D,q,0)if w[2]==1 then g.man(c,p-(m.up==1 and 26 or-4)-(m.box[w[3]*10+w[4]]and 4 or 0),42,{coat=4,legs=4,hat='cap',back=true,arms=m.up and{8,100,-8,92}or nil})
elseif w[2]==2 then local y=eC;g.man(c,p+4,48,{coat=1,hat='helm',face=y,belt=true,arms={14,60,-14,46},hold=function(_,R)g.limb(_(16*y),R(48),1,_(20*y),R(104),0.7,1)end})else M.line({D-0.1,q+0.42,0,D-0.1,q+0.42,15});M.flat(D-0.42,q+0.02,D+0.2,q+0.42,15,0);M.walls(D-0.42,q+0.02,D+0.2,q+0.42,0,15,{dark=3});M.flat(D+0.06,q-0.3,D+0.42,q+0.02,22,0);M.walls(D+0.06,q-0.3,D+0.42,q+0.02,0,22,{dark=3})end
end
local S={}for e=1,2 do local k,n=at.light(m,e,m.t);S[e]={k,n}end
local function bG(c,f)for e=1,2 do if V(S[e][1]-c)+V(S[e][2]-f)<=1 then return true end end end
for f=1,ac do for c=1,ac do if bG(c,f)then for h=0,1 do local y=0.03+h*0.04
if not bG(c+1,f)then M.line({c-y,f-1,0,c-y,f,0})end;if not bG(c-1,f)then M.line({c-1+y,f-1,0,c-1+y,f,0})end
if not bG(c,f+1)then M.line({c-1,f-y,0,c,f-y,0})end;if not bG(c,f-1)then M.line({c-1,f-1+y,0,c,f-1+y,0})end
end end end end
for f=1,ac do for c=1,ac do
local dP=false;for e=1,2 do if V(S[e][1]-c)+V(S[e][2]-f)<=1 then dP=true end end
if not dP then for h=0,3 do local w=h/4+0.1;M.line({c-1+w,f-1,0,c-1+w,f,0})end end
end end
local b_,b0=M.P(m.gx-0.5,0,0);for h=-1,1 do g.path({b_+h,b0,b_+h+2,b0-30,b_+h,b0-64})end;for h=1,5 do g.path({b_-3,b0-h*10,b_+5,b0-h*10-2})end
local bk,bl=M.P(0,0,0)g.ball(bk,bl-84,5,2);g.box(bk-16,bl-92,32,20);g.shape({bk-24,bl-92,bk,bl-112,bk+24,bl-92},4);g.lines(bk-12,bl-72,24,80,4);g.box(bk-12,bl-72,24,78)
for e=0,27 do for i=1,2 do local w=e/4;local c,f=M.P(i==1 and w or 0,i==1 and 0 or w,56);g.path({c-3,f-6,c+3,f-1});g.path({c+3,f-6,c-3,f-1})end end
for i=1,2 do for v=1,5 do M.line(i==1 and{0,0,v*9,ac,0,v*9}or{0,0,v*9,0,ac,v*9});for e=0,13 do local w=(e+v%2*0.5)/2;M.line(i==1 and{w,0,v*9-9,w,0,v*9}or{0,w,v*9-9,0,w,v*9})end end end
g.board(ac,ac,56)end
end,
[45]=function(at,ay,aQ,d,ac,dw,dx,g,bD,b,cI)
return function()local m=b.Prison.e
if not m then b.screen='prison';return end
if not m.over and bD.gate('escape')then return end
b.header(d(false,'The prison yard'),m.over and(m.win and d(false,'freedom')or d(false,'alarm'))or d(false,'moves until dawn: ').. 30-m.t)
g.show('yard'..m.t..':'..m.x..m.y..m.o[1]..m.o[2]..m.gx..(m.up or 0)..(m.over and 1 or 0),8,88,471,486,function()cI(m)end,{ay,aQ,dw,dx})if b.dry then return end
if not m.over then
local J=b.oy;b.oy=0
local function W(c,f)return dw+(c-f)*ay,dx+(c+f-1)*aQ end
for n=1,ac do for k=1,ac do if at.seen(m,k,n,m.t+1)then local c,f=W(k,n);for h=0,1 do b.line(c-9,f-5+h,c+9,f+5+h);b.line(c+9,f-5+h,c-9,f+5+h)end end end end
for e=1,4 do local D,q=m.x+({1,-1,0,0})[e],m.y+({0,0,1,-1})[e]if D>=1 and D<=ac and q>=1 and q<=ac then local c,f=W(D,q);for h=0,1 do b.g:polyline({c-24+h,f,c,f-14+h,c+24-h,f,c,f+14-h,c-24+h,f})end;b.hit(c-31,f-18,62,36,function()at.go(D,q)end,D..':'..q)end end
b.oy=J
end
if m.over then b.wrap(m.say,470,444,28,4);b.btn(8,620,464,70,m.win and d(false,'Run for the river')or d(false,'Hands up'),function()b.Prison.escaped(m.win)end);return end
b.wrap(m.say or m.x==m.gx and m.y==1 and d(false,'The rope is in your hands. Two moves up the wall, if the beam does not come first.')or d(false,'Diamonds: where you may step. Crosses: there you will be seen on the next move.'),478,410,22,3)
bD.mark('escape',440,478)b.btn(8,560,464,64,d(false,'Wait a move'),function()at.go(m.x,m.y)end)b.btn(8,632,464,64,(m.up==1 and d(false,'One more pull!')or d(false,'Climb the wall')),function()at.go(m.x,m.y,true)end)
end
end,
[46]=function(g)
return function(aH)g.show('hall'..aH,8,172,471,432,function()if aH~=2 then
for m=-1,1,2 do local c=240+m*222;g.solid(c-9,206,18,12);for e=0,2 do g.box(c-12,224+e*40,24,16)end;g.lines(c-6,218,12,190,3);g.box(c-6,216,12,194)end
for e=0,2 do local f=230+e*40;g.shape({24,f,240,f+3,456,f,456,f+4,240,f+7,24,f+4},e==1 and 2 or 1)end
end
g.solid(8,410,464,4);for e=0,15 do g.path({8+e*31,432,60+e*24,414})end
local eg={'cap','bowler',false,'scarf','cap',false,'top'}for aD=0,1 do for e=0,8-aD%2 do
local c,v=24+e*54+aD%2*27,412-aD*44;local s=e*5+aD*3
g.man(c,v,128,{coat=s%3==0 and 4 or s%3==1 and 2 or 3,legs=2,hat=eg[s%7+1]or nil,fem=s%7==3,face=c<240 and 1 or-1,arms=s%4==0 and{18,104,-14,60}or{12,62,-10,60}})end end
for m=-1,1 do local c=240+m*150;g.ball(c,194,6,2);g.shape({c-24,192,c-8,180,c+8,180,c+24,192},1);for e=-2,2 do g.path({c+e*10,200,c+e*17,216})end end
g.mark({8,172,471,172,471,180,8,180})end)end
end,
[47]=function(bz,z)
return function(a)local e=a.kind[a.i]a.tip=nil
if e==1 then
local y;repeat y=z(#bz)until y~=a.last;a.last=y
local t=2+z(#bz[y]-2);a.doc,a.wr,a.bad=y,t,bz[y][t][1]
elseif e==2 then
a.num,a.put={},{}local aL={}for h=1,6 do local s=1+z(a.lv==1 and 3 or 4);a.num[h]=s;for T=1,s do aL[#aL+1]=h end end
while#aL>24 do local h=aL[#aL];if a.num[h]>1 then a.num[h]=a.num[h]-1 end;aL[#aL]=nil end
if a.lv==1 then a.put=aL else while#aL>0 do a.put[#a.put+1]=table.remove(aL,z(#aL))end end
a.bad=z(6);a.off=a.num[a.bad]<=1 and 1 or z(2)==1 and 1 or-1
else a.pic,a.dif,a.bad=z(2),z(5),z(6)end
end
end,
[48]=function(d,b,N,K,eT)
return function(a,e)return N(function()if e==a.bad then
a.i=a.i+1
if a.i>3 then a.i=3;K(a.miss==0 and 3 or 2,d(false,'All the mistakes are found. One was so old that they wanted to keep it.'))else b.err=d(false,'Found. On to the next desk.');eT(a)end
else a.miss=a.miss+1;b.err=d(false,'Nothing is wrong here.');if a.miss>=2 then K(a.i>1 and 1 or 0,d(false,'You corrected what was right. Now there are two mistakes.'))end end
end)end
end,
[49]=function(g)
return function(e,c,p)
if e==1 then g.path({c-13,p-9,c+13,p-9});g.path({c-13,p-25,c+13,p-25});g.shape({c-10,p,c-14,p-10,c-14,p-24,c-10,p-34,c+10,p-34,c+14,p-24,c+14,p-10,c+10,p},3)elseif e==2 then g.path({c-15,p-15,c+15,p-15});g.path({c-15,p-2,c+15,p-28});g.box(c-16,p-30,32,30)
elseif e==3 then g.shape({c-5,p-27,c-9,p-35,c,p-31,c+9,p-35,c+5,p-27},2);g.path({c-6,p-26,c+6,p-26});g.shape({c-15,p,c-16,p-14,c-5,p-27,c+5,p-27,c+16,p-14,c+15,p},4,1)elseif e==4 then g.solid(c-3,p-39,6,5);g.box(c-6,p-17,12,10);g.shape({c-10,p,c-11,p-20,c-4,p-27,c-4,p-35,c+4,p-35,c+4,p-27,c+11,p-20,c+10,p},3)
elseif e==5 then g.path({c,p-18,c,p-26,c,p-18,c+6,p-16});g.ball(c,p-18,12,2);g.ball(c-8,p-33,4);g.ball(c+8,p-33,4);g.ball(c,p-18,15,3);g.shape({c-12,p,c-8,p-7,c+8,p-7,c+12,p},1)else g.solid(c-10,p-12,20,4);g.shape({c-10,p-4,c-9,p-25,c+9,p-25,c+10,p-4},3);g.ball(c,p-4,18,2,4)end
end
end,
[50]=function(g)
return function(c,f,t,l,cs,aR)local p=f+l-22;local r=c+t/2
if cs==1 then
local _=r-4
if aR~=1 then g.path({_-50,p-26,_-50,p-52,_-34,p-46,_-50,p-41})else g.path({_-50,p-26,_-50,p-52})end
for e=0,aR==2 and 2 or 3 do g.ball(_-30+e*18,p-10,4,2)end
g.shape({_-60,p-22,_+58,p-22,_+46,p,_-46,p},4)
g.solid(_-4,p-56,14,5);if aR==3 then g.solid(_+18,p-52,12,5);g.box(_+18,p-52,12,18)end
g.box(_-4,p-56,14,22)g.lines(_-30,p-34,62,12,4);g.box(_-32,p-34,66,12)local i=aR==4 and-1 or 1
for e=0,2 do g.ball(_+4+i*(8+e*16),p-64-e*4,6+e*2,2,5+e)end
for e=0,aR==5 and 1 or 2 do local j={};for h=0,14 do j[#j+1]=c+14+h*(t-28)/14;j[#j+1]=p+4+e*5+(h%2)*3 end;g.path(j)end
else
local _=r+10
if aR~=1 then g.box(_+12,p-60,8,16)end
g.shape({_-34,p-38,_,p-62,_+34,p-38},4)for e=0,aR==2 and 1 or 2 do g.solid(_-22+e*17,p-30,9,12)end
g.box(_-28,p-38,56,34)g.path({r-60,p-4,r-60,p-18});if aR==3 then g.shape({r-74,p-16,r-60,p-48,r-46,p-16},3)else g.ball(r-60,p-30,15,3)end
g.shape(g.soft({c+8,f+l-12,c+30,p-6,r,p-10,c+t-30,p-4,c+t-8,f+l-12}),2)local k,n=c+t-36,f+30
g.ball(k,n,8,2);for e=0,aR==4 and 6 or 7 do local m=e*math.pi/4;g.path({k+math.cos(m)*12,n+math.sin(m)*12,k+math.cos(m)*19,n+math.sin(m)*19})end
for e=0,aR==5 and 0 or 1 do local D,q=c+30+e*26,f+26+e*10;g.path({D-8,q-4,D-4,q-7,D,q,D+4,q-7,D+8,q-4})end
end
g.path({c+7,f+7,c+t-7,f+7,c+t-7,f+l-7,c+7,f+l-7,c+7,f+7})local j={};local function ch(bo,ba,b6,bx,s)for e=0,s-1 do for h=0,1 do local w=(e+h/2)/s;local J=h==0 and 0 or 3;j[#j+1]=bo+(b6-bo)*w+(ba==bx and 0 or(bo>r and-J or J));j[#j+1]=ba+(bx-ba)*w+(bo==b6 and 0 or(ba>f+l/2 and-J or J))end end end
ch(c,f,c+t,f,18);ch(c+t,f,c+t,f+l,11);g.path(j);local m={j[#j-1],j[#j]};j={}ch(c+t,f+l,c,f+l,18);ch(c,f+l,c,f,11);j[#j+1]=c;j[#j+1]=f;g.path(j)end
end,
[51]=function(bz,ef,d,g,E,b,cO,B,aU,eX)
return function(a,f)local e=a.kind[a.i]b.text(16,f-4,d(false,'Desk ')..a.i..d(false,' of 3 · misses ')..a.miss..d(false,' of 2'),410,19)
local J=b.oy
if e==1 then
local y=bz[a.doc];b.oy=0
g.show('desk',8,122,471,640,function()g.shape({36,118,36,142,44,146,50,140,50,124},2)g.shape({440,126,440,158,468,158},4);g.shape({12,126,440,126,468,158,468,636,12,636},2)end)b.bold(60,134,E(y[1]),370,23);b.line(28,172,452,172)
for h=1,6 do local aP=176+(h-1)*75
b.text(26,aP+12,h..'.',30,20);b.wrapAt(E(h==a.bad and y[a.wr][2]or y[2][h]),60,aP+12,392,26,2)if h<6 then b.line(28,aP+74,452,aP+74)end
b.hit(12,aP,456,74,cO(a,h),'line')end
elseif e==2 then
b.text(16,f+18,d(false,'Check the shelves against the note.'),410,18)
b.oy=0
local ab='store';for T,q in ipairs(a.put)do ab=ab..q end
g.show(ab,8,134,471,400,function()for x=0,2 do local p=208+x*84
for h=1,8 do local q=a.put[x*8+h];if q then aU(q,54+(h-1)*53,p)end end
g.lines(20,p,440,7,3);g.box(20,p,440,7)end
for m=0,1 do g.box(12+m*446,140,10,256)end
g.slope(22,142,436,250,34)end)for h=1,6 do local c,v=8+(h-1)%2*236,412+B((h-1)/2)*76
b.box(c,v,228,70);b.text(c+12,v+24,E(ef[h]),130,21);b.bold(c+150,v+18,tostring(a.num[h]+(h==a.bad and a.off or 0)),66,30,true)b.hit(c,v,228,70,cO(a,h),'line')
end
else
b.text(16,f+18,d(false,'Five are real and one is forged. Which?'),410,18)b.oy=0
g.show('stamps'..a.pic..a.dif..a.bad,4,136,475,620,function()for h=1,6 do eX(12+(h-1)%2*232,142+B((h-1)/2)*160,222,146,a.pic,h==a.bad and a.dif or nil)end end)
for h=1,6 do b.hit(12+(h-1)%2*232,142+B((h-1)/2)*160,222,146,cO(a,h),'line')end
end
b.oy=J
end
end,
[52]=function(am,d,g,E,b,ep,dA,V,N,U,K,B,Q,d6)
return function(a,f)if not a.l then a.l,a.r={},{};for e=1,#a.w do a.l[e],a.r[e]=a.at and a.at[e]==-1 or false,a.at and a.at[e]==1 or false end;a.at=nil end
local cq,ai=a.need[a.i],0
for e,t in ipairs(a.w)do ai=ai+(a.r[e]and t or 0)-(a.l[e]and t or 0)end
b.bold(16,f-6,d(false,'Powder ')..a.i..d(false,' of 3: ')..E(am.DRUG[a.drug[a.i]])..', '..cq..d(false,' g'),410,22)local y=ai-cq;local a8=y==0 and 0 or U(y*2,-24,24);if y~=0 and V(a8)<6 then a8=y>0 and 6 or-6 end
local J=b.oy;b.oy=0
local ab,cx='scale'..a8..':'..cq,{}local function cr(i)return i<0 and 112 or 368,298+i*a8 end
for i=-1,1,2 do
local c,p=cr(i);local b4=i<0 and a.l or a.r;local W=c-(i<0 and 26 or 74)for e=1,#a.w do if b4[e]then ab=ab..(i<0 and'l'or'r')..e;cx[#cx+1]={W+dA[e]/2,p,e};W=W+dA[e]+3 end end
end
g.show(ab,8,122,471,432,function()for T,w in ipairs(cx)do d6(w[1],w[2],w[3],1)end
do local c,p=cr(-1);local l=14+Q(cq,40)*0.5;for h=0,6 do g.path({c-72+h*6,p-3-h%3*3,c-71+h*6,p-3-h%3*3})end;g.shape(g.soft({c-80,p,c-62,p-l*0.7,c-54,p-l,c-46,p-l*0.8,c-30,p}),2)end
for i=-1,1,2 do local c,p=cr(i)g.shape({c-88,p,c+88,p,c+88,p+4,c-88,p+4},2)g.shape(g.soft({c-84,p+4,c+84,p+4,c+50,p+24,c-50,p+24}),3)g.ball(c,p+25,5)end
g.path({240,168,240-a8*1.1,246});g.ball(240,168,9,2);g.ball(240,168,14,3)for h=-4,4 do local m=h*0.1;g.path({240+math.sin(m)*82,168+math.cos(m)*82,240+math.sin(m)*(h==0 and 98 or 91),168+math.cos(m)*(h==0 and 98 or 91)})end
for i=-1,1,2 do local c,p=cr(i);local bf=168+i*a8
g.ball(c,bf,6,2)g.shape({240,160,240+i*60,160+i*a8*0.45,c,bf-4,c,bf+4,240+i*60,174+i*a8*0.45,240,178},3)for h=-1,1 do local dH=c+h*80;local s=10;for m=0,s-1,2 do g.path({c+(dH-c)*m/s,bf+6+(p-bf-6)*m/s,c+(dH-c)*(m+1.2)/s,bf+6+(p-bf-6)*(m+1.2)/s})end end
end
g.ball(240,148,7);g.shape({234,160,246,160,249,372,231,372},3);g.box(224,366,32,8);g.box(216,374,48,8)g.ball(240,402,4);g.box(196,390,88,24);g.lines(168,382,144,40,4);g.box(166,382,148,40)g.limb(66,352,4,88,388,6,2);g.shape({42,378,98,378,90,414,98,422,42,422,50,414},3)
for h=0,2 do local c=366+h*34;g.solid(c-5,360+h%2*8,10,6);g.box(c-9,392,18,14);g.shape({c-13,422,c-13,382+h%2*6,c-5,374+h%2*6,c-5,366+h%2*8,c+5,366+h%2*8,c+5,374+h%2*6,c+13,382+h%2*6,c+13,422},h==1 and 4 or 3)end
g.lines(8,422,463,8,3);g.path({8,422,471,422})
end)for T,w in ipairs(cx)do local e=w[3];b.bold(w[1]-20,w[2]-ep[e]*0.32-8,tostring(a.w[e]),40,e==1 and 12 or 14,true)end
b.text(8,436,y==0 and d(false,'The scales stand level.')or y<0 and d(false,'The left pan is heavier.')or d(false,'The right pan is heavier.'),464,19,true)
local s=#a.w;local av=B(224/s)g.show('weights'..s,8,486,471,560,function()for i=0,1 do for e=1,s do d6(8+i*236+(e-0.5)*av,552,e,1.15)end end end)for i=0,1 do local b4=i==0 and a.l or a.r;local aO=8+i*236
b.text(aO,462,i==0 and d(false,'Beside the powder')or d(false,'Opposite'),228,17,true)
for e,t in ipairs(a.w)do local c=aO+(e-1)*av+2
if b4[e]then b.cut(c,486,av-4,70);b.text(c,512,d(false,'on pan'),av-4,13,true)end
b.box(c,484,av-4,108);b.bold(c,562,t..d(false,' g'),av-4,19,true)b.hit(c,484,av-4,108,N(function()b4[e]=not b4[e]end),(i==0 and'left 'or'right ')..e)
end
end
b.btn(8,604,464,62,d(false,'Pour it into the mortar'),N(function()a.miss=a.miss+V(y);a.i=a.i+1;for e=1,s do a.l[e],a.r[e]=false,false end
if a.i>3 then
a.i=3
if a.miss==0 then K(3,d(false,'The powder came out white, even and exactly as bitter as prescribed.'))
elseif a.miss<=2 then K(2,d(false,'A touch off the recipe. The patient got well a touch later.'))elseif a.miss<=7 then K(1,d(false,'You had to call it "a tonic".'))
else K(0,d(false,'The powder flared up in the mortar. No eyebrows, but the patient had no time to drink it.'))end
end
end))b.oy=J
end
end,
[53]=function(am,ay,aQ,M,d,g,b,V,N,K,B)
return function(a,f)
local a6=b.Jobs.current and b.Jobs.current.craftId==8 or a.gig~=nil
b.text(16,f-4,d(false,'Covered ')..#a.p..d(false,' of ')..a.all..d(false,' · steps back ')..a.back,410,18)local cd,ce=240+(a.h-a.w)*B(ay/2),176
local cy={};for e,A in ipairs(a.p)do cy[A]=e end
local bR=a.p[#a.p]local ab=(a6 and'f'or's')..a.w..a.h..a.best[1]..a.best[#a.best]..':'..table.concat(a.p,'.')local function a9(A)return(A-1)%a.w,B((A-1)/a.w)end
g.show(ab,4,116,475,520,function()local au={};for A=1,a.w*a.h do au[A]=A end
table.sort(au,function(k,n)local D,q=a9(k);local i,w=a9(n);if D+q~=i+w then return D+q>i+w end;return k>n end)
for T,A in ipairs(au)do
local D,q=a9(A);local c,p=M.P(D+0.5,q+0.5,0);local x=(D*7+q*13+a.best[1])%11
if A==bR then g.man(c,p+8,56,{coat=1,hat=a6 and'bowler'or'cap',legs=2})elseif a.free[A]==1 and not cy[A]then
if a6 then for k=2,0,-1 do for n=2,0,-1 do local i,w=M.P(D+0.2+k*0.3,q+0.2+n*0.3,0);g.wheat(i,w+4)end end
else g.path({c-4,p-23,c+4,p-23});g.shape({c-8,p-14,c-8,p-27,c-4,p-31,c+4,p-31,c+8,p-27,c+8,p-14},3);g.solid(c-1,p-14,3,14)end
elseif a.free[A]==0 then
if not a6 and x%4~=3 then
local v=24+x%3*9
if x%2==0 then M.gable(D+0.14,q+0.14,D+0.86,q+0.86,v,18,x%4==0 and'v'or'u')else M.hip(D+0.14,q+0.14,D+0.86,q+0.86,v,16)end
M.walls(D+0.14,q+0.14,D+0.86,q+0.86,0,v,{nl=3,nr=0,fl=v>30 and 2 or 1,w=3,dark=3})elseif x%3==0 then
for h=0,2 do local i,w=M.P(D+0.2+h*0.1,q+0.86-h*0.04,0);g.path({i-2,w,i-3,w-10,i,w,i+2,w-12})end
g.water(c,p,ay*0.62,aQ*0.6)else for T,h in ipairs({{0.66,0.66,40},{0.75,0.28,34},{0.28,0.72,36},{0.3,0.3,42}})do M.tree(D+h[1],q+h[2],h[3]+x%3*3,(x+h[3])%4~=0)end end
end
end
for e,A in ipairs(a.p)do
local D,q=a9(A);D,q=D+0.5,q+0.5
local k,n=a.p[e-1],a.p[e+1];local bg,br,bh,bs
if k then local i,w=a9(k);bg,br=D-0.5-i,q-0.5-w end
if n then local i,w=a9(n);bh,bs=i-D+0.5,w-q+0.5 end
if not bg then bg,br=bh or 1,bs or 0 end;if not bh then bh,bs=bg,br end
for h=-2,2 do if a6 or V(h)==2 then
local w=h*(a6 and 0.18 or 0.12);local dU,dQ,co,dR=-br*w,bg*w,-bs*w,bh*w
local cE=bg~=bh or br~=bs
M.line({D+dU-bg*(k and 0.5 or 0.1),q+dQ-br*(k and 0.5 or 0.1),0,D+dU+(cE and co or 0),q+dQ+(cE and dR or 0),0,D+co+bh*(n and 0.5 or 0.1),q+dR+bs*(n and 0.5 or 0.1),0})
end end
if not a6 then M.line({D-0.08,q,0,D+0.08,q,0})end
end
for e=0,a.w do for h=0,a.h*3-1 do M.line({e,h/3+0.08,0,e,h/3+0.25,0})end end
for e=0,a.h do for h=0,a.w*3-1 do M.line({h/3+0.08,e,0,h/3+0.25,e,0})end end
M.line({0,a.h,0,0,0,0,a.w,0,0})M.walls(0,0,a.w,a.h,-14,0,{dark=3})
end,{ay,aQ,cd,ce})local J=b.oy;b.oy=0
local function dK(A)return N(function()am.pass(a,A,cy,a6)end)end
b.hit(cd-a.h*ay,ce,(a.w+a.h)*ay,(a.w+a.h)*aQ,function(c,v)if not c then return end
local j,h=(c-cd)/ay,(v-ce)/aQ;local k,n=B((j+h)/2),B((h-j)/2)if k>=0 and k<a.w and n>=0 and n<a.h and a.free[1+k+n*a.w]==1 then dK(1+k+n*a.w)()end
end,'board')for A=1,a.w*a.h do if a.free[A]==1 then
local D,q=a9(A);local c,v=cd+(D-q)*ay,ce+(D+q+1)*aQ
b.hit(c-B(ay/2),v-aQ/2,ay,aQ,dK(A),'cell')local k,n=a9(bR);if not cy[A]and V(k-D)+V(n-q)==1 then for h=0,1 do b.g:polyline({c-34+h,v,c,v-24+h,c+34-h,v,c,v+24-h,c-34+h,v})end end
end end
b.oy=J
b.btn(8,560,464,60,d(false,'Leave it at that'),N(function()K(a.all-#a.p<=2 and 1 or 0,d(false,'Squares left: ')..a.all-#a.p..'. '..d(false,'Tomorrow they will say it was meant so.'))end))
end
end,
[54]=function(d,g,b,N,ey,K,B,I,Q,d7)
return function(a,f)local cZ=B(I(0,b.Odds.s(1)-5)/2)+(b.Odds.has('pack')and 2 or 0);local dE=a.cap+cZ
local ai,aw,bj=0,0,{}for e=1,#a.w do if a.on[e]==1 then ai=ai+a.w[e]elseif a.on[e]==0 then aw=aw+1 end end
b.bold(16,f-6,a.trip>a.trips and d(false,'One trip more')or d(false,'Trip ')..a.trip..d(false,' of ')..a.trips,190,22)b.bold(200,f-6,ai..d(false,' of ')..dE..d(false,' kg'),220,22)b.text(16,f+20,(aw>0 and d(false,'Crates in the yard: ')..aw or d(false,'The yard is empty, send it off.'))..(cZ>0 and d(false,' · you are strong, limit up by ')..cZ or''),410,17)
local J=b.oy;b.oy=0
local function d0(t)return 34+B(t*0.72)end
local c,aD,cQ=74,0,{}local ab='load'for e=1,#a.w do ab=ab..a.on[e]..a.w[e];if a.on[e]==1 then local i=d0(a.w[e])if aD==0 and c+i>410 then aD,c=1,74 end
local p=290
if aD==1 then for T,n in ipairs(cQ)do if n[1]<c+i and n[1]+n[2]>c then p=Q(p,290-n[2])end end else cQ[#cQ+1]={c,i}end
bj[#bj+1]={c+i/2,p,i,e};c=c+i+3
elseif a.on[e]==0 then bj[#bj+1]={8+((e-1)%6+0.5)*77,476+B((e-1)/6)*88,d0(a.w[e]),e}end end
g.show(ab,4,128,475,572,function()table.sort(bj,function(k,n)if k[2]~=n[2]then return k[2]<n[2]end;return k[4]<n[4]end)
for T,w in ipairs(bj)do ey(w[1],w[2],w[3])end
d7(196,341,34);d7(276,341,34)g.shape({152,326,162,306,310,306,320,326,312,326,304,313,168,313,160,326},1)for h=0,1 do g.box(62+h*354,240,8,50)end
g.solid(68,298,12,8);g.box(84,297,22,11)
g.solid(58,290,372,4);for e=1,5 do g.path({60+e*61,294,60+e*61,316})end;g.box(60,294,368,22)g.ball(466,312,6,1);g.shape({428,300,464,308,464,316,428,314},1)g.ball(446,367,8,1);g.solid(443,314,6,48);g.solid(74,316,6,59);g.solid(66,372,22,4)
g.lamp(34,374,150)g.path({180,376,180,190,300,190,300,376});for e=0,5 do g.lines(184,194+e*30,112,27,9)end;g.mark({180,376,180,190,300,190,300,376})for e=0,18 do g.path({6+e*26,166,6+e*26,376})end
g.lines(4,134,471,30,5);g.box(4,164,471,6)
g.path({4,376,475,376})for x=0,6 do for e=0,11 do local k,n=14+e*40+x%2*20,392+x*27;g.path({k-9,n+2,k-4,n,k+5,n,k+9,n+2})end end
end)for T,w in ipairs(bj)do local e,i=w[4],w[3]b.bold(w[1]-i/2,w[2]-i*0.5-(i>50 and 10 or 8),tostring(a.w[e]),i,i>50 and 18 or 14,true)
local t=a.on[e]==1 and i or 76;local l=a.on[e]==1 and i or 86
b.hit(w[1]-t/2,w[2]-l,t,l,N(function()if a.on[e]==1 then a.on[e]=0 elseif ai+a.w[e]>dE then b.err=d(false,'The axle creaked a warning: that makes ')..ai+a.w[e]..d(false,' kg.')else a.on[e]=1 end
end),(a.on[e]==1 and'off 'or'crate ')..e)end
b.oy=J
b.btn(8,562,464,62,d(false,'Send the trailer off'),N(function()if ai==0 then b.err=d(false,'The driver refused to carry air.');return end
for e=1,#a.w do if a.on[e]==1 then a.on[e]=2 end end
a.trip=a.trip+1
if aw==0 then K(a.trip-1<=a.trips and 3 or ai<=a.cap/2 and 2 or 1,a.trip-1<=a.trips and d(false,'The yard is empty, one could dance in it. The owner counted twice and silently shook your hand.')or d(false,'All gone, but the driver will remember the extra trip.'))
elseif a.trip>a.trips+1 then K(aw<=2 and 1 or 0,d(false,'Crates left: ')..aw..d(false,'. The watchman is sitting on them, having supper.'))elseif a.trip>a.trips then b.err=d(false,'No trips left. You talked the driver into one more.')end
end))end
end,
[55]=function(dn,am,d,cb,ek,g,el,em,E,b,N,z,K,B,aU,I)
return function(a,f)
local dM=am.ILL[a.ill];a.who=a.who or z(900)local aF={};for T,i in ipairs(a.seen)do aF[i]=true end
local dh=a.max-#a.seen
b.text(16,f-4,dh>0 and d(false,'Questions left: ')..dh or d(false,'No more questions, time to decide.'),410,19)
local J=b.oy;b.oy=0
g.show('office',8,116,471,322,function()g.mark(g.oval(113,226,76,94,24));g.mark({18,326,36,300,80,288,146,288,190,300,206,326})g.shape({206,168,190,184,206,186},2);g.shape(g.soft({204,124,464,124,464,232,204,232},2),2)
for e=0,2 do aU(4,336+e*27,300)end
g.path({226,296,262,288});for e=0,2 do g.path({232,292+e*3,270,284+e*3})end;g.shape({214,300,226,278,288,278,282,300},2)g.solid(298,290,14,10);g.path({306,290,318,264})g.lines(200,302,271,5,2);g.box(198,300,276,8);g.slope(206,308,264,14,8)
for x=0,4 do for e=0,x do local k=11-x*1.6;g.solid(440-(x*(k+4))/2+e*(k+4)-k/2,242+x*10,k,I(3,k*0.7))end end;g.box(410,236,58,62)g.path({8,320,200,320});g.path({18,320,18,124,190,124,190,320});g.path({104,124,104,320})for x=0,2 do local p=178+x*62;for e=0,4 do aU(e%3==1 and 5 or 4,36+e*33,p)end;g.box(18,p,172,4)end
end)b.rest()b.Face.who(22,136,1.82,{name='patient '..a.who,fem=a.who%2==0,age=22+a.who%52,craftId=11+a.who%9},2)b.cut(0,322,480,26);b.ink(8,322,464,2)local bV=a.seen[#a.seen]local dO=a.name and d(false,'Well, doctor? Tell me straight, I am sitting down.')or bV and E(el[bV][dM[bV+1]])or E(ek[em[a.ill]][a.who%2+1])
if bV and not a.name then b.text(220,132,E(dn[bV]),232,15);b.wrapAt(dO,220,154,238,24,3)else b.wrapAt(dO,220,140,238,25,4)end
local i='';for T,e in ipairs(a.seen)do i=i..(i~=''and', 'or'')..E(cb[e][dM[e+1]])end
b.oy=J
b.wrap(d(false,'Notes: ')..(i==''and d(false,'nothing yet')or i)..'.',312,444,22,2)
local Y=362
if not a.name then
for e,m in ipairs(dn)do local c,aP=8+(e-1)%2*236,Y+B((e-1)/2)*60
if aF[e]then b.box(c+6,aP+4,216,46);b.text(c+6,aP+18,d(false,'asked'),216,16,true)else b.btn(c,aP,228,54,E(m),N(function()if dh>0 then a.seen[#a.seen+1]=e else b.err=d(false,'Time to decide.')end end))end
end
b.btn(8,548,300,66,d(false,'Give a diagnosis'),N(function()a.name=1 end))else
for e,A in ipairs(a.o)do local c,aP=8+(e-1)%2*236,Y+B((e-1)/2)*60
b.btn(c,aP,e==5 and 464 or 228,54,E(am.ILL[A][1]),N(function()if A==a.ill then K(#a.seen<=2 and 3 or#a.seen==3 and 2 or 1,d(false,'Right. A week later the patient came back well with a jar of jam.'))
else K(0,d(false,'You treated the wrong thing. It was: ')..b.lower(E(am.ILL[a.ill][1]))..d(false,'. The patient came back in three days, grey and polite.'))end
end))end
b.btn(8,548,300,66,d(false,'Ask some more'),N(function()a.name=nil end))
end
b.btn(314,548,158,66,d(false,'Handbook'),N(function()a.book=1 end))end
end,
[56]=function(d,ae,b,U,z,B,I,Q)
return function(a,c)local j=b.person
local q=a.v and ae.getVehicle(a.v)if c.t then
a.road=(a.road or 0)+c.t
local r=(b.hour or 8)*60+(b.minute or 0)+c.t;r=U(r,0,23*60+59);b.hour,b.minute=B(r/60),B(r%60)end
j.energy=U(j.energy+(c.e or 0),0,100);j.health=U(j.health+(c.h or 0),3,100);j.satiety=U(j.satiety+(c.s or 0),0,100)
j.stress=U((j.stress or 0)+(c.st or 0),0,100);j.mood=U((j.mood or 60)+(c.m or 0),0,100)j.cash=I(0,j.cash+(c.c or 0));j.rations=I(0,(j.rations or 0)+(c.r or 0))local i=''if c.rob then local s=Q(j.cash,B(j.cash*c.rob/100)+1);j.cash=j.cash-s;if s>0 then i=' '..d(false,'Lost ')..b.dollars(s)..'.'end end
if q and c.k then q.cond=I(0,q.cond+c.k)end
if c.hurt and b.Body then i=i..' '..(b.Body.hurt(j,({'ribs','leg','arm','cut'})[z(4)],d(false,'An accident on the road.'))or'')end
return i
end
end,
[57]=function(L,d,aE,ae,b,F,R,z,I,C)
return function(r,bL)local j=b.person
if not j or R.cur or bL==b.hero then return false end
local q=r=='ride'and ae.getVehicle(ae.activeVid)or nil
if r=='ride'and(not q or q.hex~=b.hero or q.cond<=0)then return false,d(false,'No working vehicle here')end
if q and b.Maim and b.Maim.noWheel(j)then return false,b.Maim.noWheel(j)end
if not F.routeSteps(bL)then return false,d(false,'No route')end
return L.tx(function()local Z,bK={},bL
while bK and bK~=b.hero do table.insert(Z,1,bK);bK=F.routeParent(bK)end
table.insert(Z,1,b.hero)local a={m=r,v=q and q.id or nil,path=Z,i=1,to=bL,q=0,sp=1,road=0,sky=aE.make(Z)}R.cur=a
local k,n=F.S(b.hero),F.S(bL)if q and q.kind~='boat'and k and n and k~=n and not F.Cities()[n].ghost and#Z>=4 then
local ai=0;for e=1,#Z-1 do a.i=e;ai=ai+(b.hero and R.plan(a,1))end;a.i=1
a.ask={pay=I(2,C((b.Civic.meanWeeklyWage(F.Cities()[k])or 20)*0.012*#Z)+z(2)),t=C(ai*1.04+10),k=z(5)}end
b.screen='way';return true
end)end
end,
[58]=function(az,aE,ae,b,F,B,I,C,aX,cH)
return function(a,e)local j,ar=b.person,a.path[a.i+1]if a.m=='foot'then
local dG=b.cost(b.hero,ar,b.boat)or 8
local t=cH(a)local m,aI=az.stepEnergy(j,dG),I(10,dG*12)*aE.SLOW[t]
if t==4 then m=I(1,C(m*1.25))end
if e==2 then return C(aI*0.7),I(1,C(m*1.5)),3+(F.T(ar)==3 and 4 or 0)+aE.ADD[t]end
return C(aI),m,t==5 and 3 or 0
end
local q=aX(a);local aU=ae.roadClass(ar)local eI=ae.hexHours(q,aU>=2)
local m=I(1,B(az.stepEnergy(j,4)*(q.kind=='car'and 0.35 or 0.6)))local aM=q.kind=='car'and(aU==0 and ae.spec(q)[9]or 2)or q.kind=='cart'and 2 or 1
local t=cH(a);aM=aM+aE.ADD[t]*0.5
return C(eI*60*({1,0.75,1.3})[e]*aE.SLOW[t]),e==2 and m+1 or m,C(aM*({1,0.8+aE.FAST[t],0.4})[e]+(q.cond<4 and 4 or 0)),q.kind=='car'and(e==2 and 2 or 1)or 0
end
end,
[59]=function(d,cN,E,ae,b,F,R,B,C)
return function(a,bm)R.cur=nil
if a.job and b.hero==a.to then
local c7=C(a.road-a.job.t);local s=c7<=0 and a.job.pay or c7<=60 and B(a.job.pay/2)or 0
b.person.cash=b.person.cash+s
local i=s==0 and d(false,'The parcel was so late that nobody waited for it. No pay.')or c7>0 and d(false,'The parcel was late. They paid half: ')..b.dollars(s)..'.'or d(false,'The parcel came on time: ')..b.dollars(s)..'.'
bm=(bm and bm..' 'or'')..i;b.log(d(false,'A parcel'),E(cN[a.job.k])..'. '..i)end
b.sel,b.center=b.hero,b.hero
ae.syncHere();F.updateRoutes()local i=F.S(b.hero)if i then b.Know.onArrive(i);b.Store.swapActiveTown(i);b.screen='place'else b.screen='map'end
if b.Story then b.Story.check()end
if bm then b.err=bm end
if b.Story and b.Story.pending then b.screen='story'end
end
end,
[60]=function(L,bB,d,ae,b,F,R,bE,z,K,B,I,aX)
return function(e)local a,j=R.cur,b.person
if not a or a.ev then return false end
if a.broken then b.err=d(false,'First mend the vehicle.');return false end
local q=aX(a);local ar=a.path[a.i+1]if a.m=='ride'then
if not q or q.cond<=0 then return R.stop()end
if q.kind=='car'and(q.fuel or 0)<=0 then b.err=d(false,'The tank is empty. Leave the car here and walk on, it will wait.');return false end
if q.kind=='boat'and not ae.shore(ar)then return L.tx(function()K(a,d(false,'On foot from here: the boat stays by the water.'));return true end)end
end
local aI,m,aM,eB=R.plan(a,e)local bq=(b.hour or 8)*60+(b.minute or 0)
if bq+aI>R.limit(a)then b.err=d(false,'It is too late. You need a place for the night.');return false end
if j.energy-m<L.cfg.energyStop then b.err=d(false,'No strength left. Rest or stay for the night.');return false end
return L.tx(function()a.msg,a.sp,a.ask=nil,e,nil;a.road=(a.road or 0)+aI
bq=bq+aI;b.hour,b.minute=B(bq/60),B(bq%60)j.energy=I(0,j.energy-m)b.hero=ar;a.i=a.i+1
if q then q.hex=ar;if q.kind=='car'then q.fuel=I(0,q.fuel-eB)end end
b.Items.onHexEnter(ar);if q then ae.activeVid=q.id end;ae.syncHere()if aM>0 and z(100)<=aM then
if q and q.kind=='car'and q.cond>2 and b.Fix and a.i<#a.path and z(100)<=60 then b.Fix.breakdown(a)elseif q then q.cond=I(0,q.cond-2);a.msg=q.kind=='car'and d(false,'Something crunched and went its own way.')or d(false,'The axle creaked and sagged.')
if q.cond==0 then a.msg=d(false,'It goes no further. You have arrived, but not there.')elseif e==2 and z(100)<=12 then a.msg=a.msg..bE(a,{h=-6,hurt=1})end
else j.health=I(3,j.health-3);a.msg=d(false,'Haste, a stone, a knee. The stone is fine.')end
end
if a.i>=#a.path then K(a,a.msg);return true end
local i=R.town(a)if i and i~=a.seen then a.seen=i;a.msg=(a.msg and a.msg..' 'or'')..d(false,'You have entered the town of ')..F.title(F.Cities()[i])..'.'end
a.q=a.q+1
local eK=bq>=20*60 and 8 or 0
if not b.noEvents and not a.broken and not i and z(100)<=a.q*9+eK then
local af=bB[a.m=='foot'and'foot'or'wheels'];local s=z(#af);if s==a.last then s=s%#af+1 end
a.ev,a.last,a.q=s,s,0
end
return true
end)end
end,
[61]=function(L,bB,d,P,E,b,R,bE,U,cW,z,eZ,aX)
return function(e)local a=R.cur;local m=a and a.ev and bB[a.m=='foot'and'foot'or'wheels'][a.ev]
if not m then return false end
local J=m[e+1]if(J[2].c or 0)<0 and b.person.cash<-J[2].c then b.err=d(false,'You do not have that much.');return false end
if(J[2].r or 0)<0 and(b.person.rations or 0)<1 then b.err=d(false,'You have no rations.');return false end
return L.tx(function()local aU=not J[4]or z(100)<=U(J[4][2]+(P.s(J[4][1])-5)*6,8,95)local c=aU and J[2]or J[5]a.ev=nil;a.msg=E(aU and J[3]or J[6])..bE(a,c)..eZ(c,a)if c.fix and b.Fix and a.m=='ride'and aX(a)and aX(a).kind=='car'then b.Fix.breakdown(a,c.fix)end
cW(b.person);return true
end)end
end,
[62]=function(L,d,b,R,bE)
return function()local a,j=R.cur,b.person
if not a or a.ev then return false end
if(b.hour or 8)>=21 then b.err=d(false,'Too late for a rest, time to sleep.');return false end
if j.energy>=96 and j.satiety>60 then b.err=d(false,'You are fresh and fed.');return false end
return L.tx(function()local cP=j.satiety<70 and(j.rations or 0)>0
if cP then j.rations=j.rations-1 end
bE(a,{t=60,e=9,s=cP and 40 or 0,st=-3})a.msg=cP and d(false,'A fire, a ration and an hour of quiet.')or d(false,'An hour on the grass. A cloud looked like your boss.');return true
end)end
end,
[63]=function(L,d,b,bc,R,U,cW,Q,eU)
return function()local a,j=R.cur,b.person
if not a or a.ev then return false end
return L.tx(function()local dN=bc.newLedger(j)if(j.rations or 0)>0 and j.satiety<60 then j.rations=j.rations-1;j.satiety=U(j.satiety+40,0,100)end
local bp=eU(a)b.pause(4)bc.passNight(dN,bp)if cW(j)then b.screen='bio_end';return true end
b.hour,b.minute=8,0
a.q=Q(a.q+2,6)a.msg=bp=='open'and d(false,'A night under the sky. The stars were good, the ground was not.')or bp=='tent'and d(false,'A night in the tent. Somebody walked around it and sighed.')or bp=='ride'and d(false,'A night on the back seat. You now have its shape.')or d(false,'A night under a roof.')
if(j.illness or 0)>=2 then a.msg=d(false,'You have fallen ill on the road. Find a doctor in the next town.')end
if(b.Biz and b.Biz.pendingEvent)or(b.Social and b.Social.pendingReq)or b.Scene.q[1]or(b.Events and b.Events.pending)or(b.Story and b.Story.pending)then bc.afterTurn(dN,false)end
return true
end)end
end,
[64]=function(d,ae,b,R,aX)
return function()local a=R.cur;local q=a and aX(a)if not q then return false end
if q.kind=='car'and q.fuel<ae.tank(q)then
if not R.town(a)then b.err=d(false,'Petrol is sold only in towns.');return false end
elseif q.cond>=9 then b.err=d(false,'Everything is in order.');return false
elseif not R.town(a)and not b.Items.hasItem(9)then b.err=d(false,'On the road you mend with your own parts, and you have none.');return false end
local al,r=ae.refuelOrRepair(q);if not al then b.err=r else a.msg=d(false,'Done, you can go.')end
return al
end
end,
[65]=function(F)
return function(k,n)
local h,bu,e={},{},1
local c1={};for T,a in ipairs(F.Cities()[n].cells)do c1[a]=true end;if F.Cities()[n].stop then c1[F.Cities()[n].stop]=true end
for T,a in ipairs(F.Cities()[k].cells)do h[#h+1]=a;bu[a]=0 end
local aW=F.Cities()[k].stop;if aW and not bu[aW]then h[#h+1]=aW;bu[aW]=0 end
while h[e]do
local A=h[e];e=e+1
if c1[A]then local ax={};while A~=0 do table.insert(ax,1,A);A=bu[A]end;return ax end
for y=1,6 do local O=F.near(A,y);if O and not bu[O]and F.railed(A,O)then bu[O]=A;h[#h+1]=O end end
end
end
end,
[66]=function(b,F,R,eP,eW)
return function(aJ,cj,bv,eY)R.film=nil
if not b.canFilm or not b.person.alive or cj==bv then return end
local k,n=F.S(cj),F.S(bv);local Z
if aJ=='rail'or aJ==nil then Z=k and n and eP(k,n)end
if not Z and aJ~='air'then local w=n or-1;Z=F.roadPath(cj,function(A)return A==bv or F.S(A)==w end);if Z and aJ==nil then aJ='bus'end end
if aJ=='air'or not Z then Z=eW(cj,bv);if aJ~='air'then aJ=aJ or'bus'end end
if#Z<3 then return end
local o={m=aJ or'rail',path=Z,at=1,step=aJ=='air'and 2 or 1,from=k,to=n,err=b.err,t0=eY,t1=b.elapsed*24+(b.hour or 8),n=0}if#Z>40*o.step then o.step=math.ceil(#Z/40)end
o.ev=b.screen=='scene'and b.Scene.q[1]~=nil
R.film=o;b.err=nil
end
end,
[67]=function(aE,b,F,I,Q)
return function(Z,W,bY,cs,bv,d5)local aK=b.oy;b.oy=0
local aa=F.travel(Z,W,bY);local c,f=aa(Z[W])
if bY then local D,q=aa(bv or Z[#Z]);local y=I(1,((D-c)^2+(q-f)^2)^0.5)for e=34,Q(y,420),22 do local k,n=c+(D-c)*e/y,f+(q-f)*e/y;local m,o=k+(D-c)*12/y,n+(q-f)*12/y;if k>2 and k<478 and m>2 and m<478 and n>90 and n<425 then for h=-1,1 do b.line(k,n+h,m,o+h)end end end end
if d5 then aE.paint(d5,86,428)end
local d1=cs=='hero'local t,l=d1 and 23 or 30,d1 and 27 or 18
b.cut(c-t,f-l-2,t*2,l*2);b.box(c-t,f-l-2,t*2,l*2);b.box(c-t+1,f-l-1,t*2-2,l*2-2);b.pic(cs,c,f-2)b.cut(0,0,480,84);b.cut(0,428,480,372);b.ink(0,428,480,3)
b.oy=aK
end
end,
[68]=function(d,ej,E,b,F,R,B,I,Q,cE,dl)
return function(o)local bY=o.m=='air'local W=Q(o.at,#o.path)dl(o.path,W,bY,ej[o.m]or'bus')
local df=(W-1)/I(1,#o.path-1)local l=B(o.t0+(o.t1-o.t0)*df)%24
b.header((o.from and F.title(F.Cities()[o.from])or d(false,'The road'))..' - '..(o.to and F.title(F.Cities()[o.to])or''),d(false,'on the way, about ')..(l<10 and'0'or'')..l..':00')
b.box(16,440,448,18);b.ink(19,443,B(442*df),12)local dy=bY and{{false,'Below lie fields like a quilt sewn by different people.'},{false,'You went round a cloud. It took offence.'},{false,'The stewardess hands out sweets and calm.'}}
or{{false,'Poles walk past the window, all of them the other way.'},{false,'Your neighbour lays out food as if for a week.'},{false,'At a crossing somebody waves to everyone at once.'},{false,'The road turned and the sun changed seats.'}}
b.wrap(E(dy[B(df*#dy*0.999)+1]),474,444,26,3)if o.hand then b.btn(8,600,464,70,d(false,'Further'),R.tick)end
b.btn(8,680,464,66,d(false,'Arrive at once'),R.land)if not b.dry and not b.hostFilm and not o.hand then cE(o)elseif b.hostFilm then o.wait=true end
end
end,
[69]=function(L,bB,d,cN,bD,aE,E,ae,b,F,R,ez,B,ck,C,aX,dl,cH)
return function()if R.film then return ez(R.film)end
local a,j=R.cur,b.person
if not a then b.screen=F.S(b.hero)and'place'or'map';return end
if not a.ev and bD.gate('way')then return end
local q=aX(a)if a.m=='ride'and not q then a.m,a.v='foot',nil end
dl(a.path,a.i,false,a.m=='foot'and'hero'or q.kind=='car'and'call'or'lorry',nil,cH(a))b.header((a.m=='foot'and d(false,'On foot: ')or ae.name(q)..': ')..F.shortPlace(a.to),d(false,'squares left ')..#a.path-a.i..' · '..(#a.path-a.i)*10 ..d(false,' km'))
ck(16,418,d(false,'Energy'),j.energy,100);ck(246,418,d(false,'Food'),j.satiety,100)if q and q.kind=='car'then ck(16,440,d(false,'Fuel'),q.fuel,ae.tank(q))else b.text(16,440,d(false,'Rations: ')..(j.rations or 0),220,15)end
if q then ck(246,440,d(false,'Condition'),q.cond,10)else b.text(246,440,j.tent and d(false,'You have a tent')or d(false,'No tent'),220,15)end
b.line(14,462,466,462)local f=468
if a.ev then
local m=bB[a.m=='foot'and'foot'or'wheels'][a.ev]
b.wrap(E(m[1]),f,444,26,5)for e=1,2 do b.btn(8,630+(e-1)*66,464,60,E(m[e+1][1]),function()R.answer(e)end)end
return
end
bD.mark('way',440,470)if a.msg then f=b.wrap(a.msg,f,414,20,3)+2 end
if a.broken and b.Fix then return b.Fix.panel(a,f,'way')end
if a.job then local s=C(a.job.t-(a.road or 0));b.text(16,f,s>=0 and d(false,'Parcel: you have ')..(s>=60 and B(s/60)..d(false,' h ')or'')..s%60 ..d(false,' min left')or d(false,'The parcel is late, minutes: ')..-s,414,18);f=f+22 end
local ar=a.path[a.i+1]local k={}if F.W(ar)then k[#k+1]=d(false,'water')elseif F.T(ar)==3 then k[#k+1]=d(false,'hills')end
if F.B(ar)==1 then k[#k+1]=d(false,'forest')end
if ae.roadClass(ar)>0 then k[#k+1]=d(false,'a road')else k[#k+1]=d(false,'no road')end
local i=F.S(ar);if i and not F.Cities()[i].ghost then k[#k+1]=F.title(F.Cities()[i])end
if f<534 then b.text(16,f,d(false,'Weather: ')..aE.ahead(a.sky,a.i+1)..'.',414,18);f=f+22 end
if f<534 then b.text(16,f,d(false,'Ahead: ')..table.concat(k,', ')..'.',414,18)end
local ac=a.m=='foot'and{{false,'Walk'},{false,'Fast'}}or{{false,'Steady'},{false,'Fast'},{false,'Slow'}}local dV=a.m=='foot'and{1,2}or{3,1,2}local t=#dV==2 and 230 or 152
for s,e in ipairs(dV)do
local c=8+(s-1)*(t+4);local aI,m,aM=R.plan(a,e)
b.card(c,556,t,78,function()R.go(e)end)b.bold(c+4,561,E(ac[e]),t-8,20,true)b.text(c+4,587,(aI>=60 and B(aI/60)..d(false,' h ')or'')..(aI%60>0 and aI%60 ..d(false,' min')or'')..d(false,', energy ')..m,t-8,15,true)b.text(c+4,608,aM>0 and d(false,'risk ')..aM..'%'or d(false,'no risk'),t-8,15,true)
end
local d8=q and 113 or 152;local b7={{d(false,'Rest'),R.rest},{d(false,'Night'),R.night}}if q then b7[3]={q.kind=='car'and q.fuel<ae.tank(q)and d(false,'Petrol')or d(false,'Repair'),R.fuel}end
b7[#b7+1]={q and d(false,'Go on')or d(false,'Go on'),R.onward}
for e,n in ipairs(b7)do b.btn(8+(e-1)*(d8+4),640,d8,52,n[1],n[2])end
local w=R.town(a)if a.ask then
if f<534 then b.text(16,f,d(false,'To take along: ')..E(cN[a.ask.k])..'.',448,17)end
b.btn(244,698,228,50,d(false,'Take the parcel · ')..b.dollars(a.ask.pay),function()L.tx(function()a.job,a.ask=a.ask,nil;return true end)end)
end
b.btn(8,698,a.ask and 232 or 464,50,w and d(false,'Stay in ')..F.title(F.Cities()[w])or a.m=='ride'and d(false,'Leave the vehicle and get off')or d(false,'Leave the way'),R.stop)end
end,
[70]=function(bA,b,B,S,cw)
return function(e,H,s)local y,eQ,h=bA[e],611+B(S()/7)*4+s,0
local function an(r)h=h+1;return cw(H*53+e*7+h,eQ,r)end
local cD,ak=y[2][an(#y[2])],y[3][an(#y[3])]
if cD==5 then ak={3+an(2)}end
local x,ao={},{}local function aH(o)local aA=o==1 and y[4]or y[5]for T=1,12 do local v=aA[an(#aA)];if(not ao[v]or v=='empty'and an(3)==1)and not(v=='garage'and b.year<1905)and not(cD==5 and(v=='garage'or v=='bath'or v=='shop'))then ao[v]=true;return v end end
for T,v in ipairs(aA)do if not ao[v]and not(v=='garage'and b.year<1905)then ao[v]=true;return v end end
return'empty'end
for o,a in ipairs(ak)do x[o]={};for A=1,a do x[o][A]='empty'end end
local eV=ak[1]>(ak[2]or 0)and 1 or an(2)local cY=eV==1 and 1 or ak[1];x[1][cY]='hall'
local Y=#ak==1 and 1 or#ak==2 and 2 or 1+an(2)local bp=Y==1 and(cY==1 and ak[1]or 1)or an(ak[Y]);x[Y][bp]='bed';ao.bed=e<4
local dS=e==2 and cD~=5 and{'shop','kitchen'}or{'kitchen','living'}for o,aD in ipairs(x)do for A,v in ipairs(aD)do if v=='empty'then
local r=dS[1];if r and(o==1 or#ak==1)and not ao[r]then x[o][A]=r;ao[r]=true;table.remove(dS,1)else x[o][A]=aH(o)end
end end end
local aW={}for o=1,#ak-1 do local a=an(ak[o+1]);aW[o]={a};if ak[o+1]>=3 and e>=3 then aW[o][2]=(a+1+an(ak[o+1]-2)-1)%ak[o+1]+1;if aW[o][2]==a then aW[o][2]=nil end end end
local aN={};if b.year>=1905 and an(3)>1 then aN.power=1 end;if an(2)==1 then aN.garden=1 end
return{tp=cD,r=x,st=aW,door=cY,up=aN,cond=3+an(3)+e,rentRate=an(90),dog=e>=2 and an(5-e)==1 or nil,n=s}end
end,
[71]=function(L,bb,d,G,b,F,S)
return function(e,s)local H,j,u=F.S(b.hero),b.person,G.get()
if not H or e>F.Cities()[H].class+1 then b.err=d(false,'There are no such houses here.');return false end
if u.h and not u.h.over then b.screen='burgle';return false end
if not bb.can(20,150)then return false end
return L.tx(function()u=G.get();u.last=S();u.jobs=u.jobs+1;j.energy=j.energy-20
return b.Hands.gig('lock',{id='burgle',c=H,k=e,n=s or 1,lv=e>=3 and 2 or 1,dark=1,back='street'})end)end
end,
[72]=function(bA,b9,d,G,E,b,F,bI)
return function()local H,e=F.S(b.hero),G.look or 1
local w=H and F.Cities()[H]if not w or w.ghost then b.screen='map';return end
b.header(E(bA[e][1]),d(false,'choose a house · a job of 2.5 h'))
local f=72
for s=1,3 do
local n=G.plan(e,H,s);local cI=b.Market.HOMES[n.tp][4]b.card(8,f,464,162,function()G.burgle(e,s)end)local ak={};for o,aD in ipairs(n.r)do ak[o]=#aD end
b9.facade(30,f+128,ak,cI)b.bold(150,f+12,E(({{false,'Opposite the pharmacy'},{false,'Round the corner'},{false,'At the end of the street'}})[s]),310,21)
b.text(150,f+44,d(false,'rooms ')..bI(n.r)..d(false,' · floors ')..#n.r..(cI and''or d(false,' · neighbours')),310,17)local i=n.dog and d(false,'There is a bowl marked "Count" in the yard. A large bowl.')or E(({
n.up.power and{false,'Lights go out early. There is a new grating on the office window.'}or{false,'One candle in the evening. They are saving, or hiding.'},
{false,'The postman says the owner is hard of hearing. He says so to everyone.'},n.up.garden and{false,'The garden is wild, but it reaches the windows.'}or{false,'The door says "Beware of repairs". It has said so for years.'}})[s])
b.wrapAt(i,150,f+72,312,22,3)f=f+169
end
b.text(16,f+4,d(false,'The houses change every week.'),448,17)b.btn(8,614,464,60,d(false,'Change your mind'),b.go('street'))end
end,
[73]=function(L,d,G,b,bI,z,bU,C)
return function(e,H,a3,s)return L.tx(function()
local n=G.plan(e,H,s or 1)local l={k=e,c=H,b=n,at=n.door,up=0,noise=0,wake=52-e*5+(a3 or 1)*7,left=8+C(bI(n.r)*1.75),got=0,n=0,seen={}}for A=1,bI(n.r)do if bU(l,A)=='bed'and not l.bed then l.bed=A end end
l.own,l.goal=l.bed,l.bed
if n.dog then repeat l.dog=z(bI(n.r))until l.dog~=l.at and l.dog~=l.bed end
l.note=d(false,'The lock gave way. You are in the hall. A clock ticks and somebody breathes.')G.get().h=l;b.screen='burgle';return true
end)end
end,
[74]=function(d,G,I,Q)
return function(l,a0)l.left,l.n=l.left-1,l.n+1
if a0>0 then l.noise=Q(100,l.noise+a0)else l.noise=I(0,l.noise-14)end
if l.up<2 then
if l.noise>=l.wake then l.up=2;l.calm=0;l.goal=l.at;l.say=d(false,'A light came on. The owner is coming to the sound.')
else l.up=l.noise>=l.wake*0.6 and 1 or 0 end
else
if a0>=6 then l.goal=l.at;l.calm=0 end
if l.own~=l.goal then l.own=G.onward(l.own,l.goal,l)else l.calm=(l.calm or 0)+1;if l.calm>=2 then l.goal=l.bed;if l.own==l.bed then l.up=0;l.noise=Q(l.noise,12);l.say=d(false,'The owner went back to bed. The springs sighed and all was quiet.')end end end
end
if l.up==2 and l.own==l.at then l.met=true;l.say=d(false,'The door opened and the lamp lit you both.')elseif l.left<=0 then l.met=true;l.own=l.at;l.up=2;l.say=d(false,'It is dawn. The owner came out to make coffee, and here you are.')end
end
end,
[75]=function(L,d,G,b,be,z,bT,bU,I,a2,dg,di,cB)
return function(A)local l=G.get().h
if be(l)or not bT(l,l.at,A)then return false end
return L.tx(function()
local o,p=a2(l,l.at),a2(l,A)local a0=I(2,9+z(5)-dg()+(o~=p and 4 or 0))l.note,l.say=(o~=p and d(false,'The third stair creaked. You are here: ')or d(false,'You moved to: '))..b.lower(di(bU(l,A)))..'.',nil;l.at=A
if l.dog==A then
l.dog=nil;local j=b.person
if(j.rations or 0)>0 then j.rations=j.rations-1;l.note=d(false,'Two eyes opened in the dark. Count took your food and turned away.')else a0=a0+22;l.note=d(false,'Two eyes opened in the dark. Count barked. You had no food for him.')end
end
cB(l,a0);return true
end)end
end,
[76]=function(L,d,du,G,E,b,be,z,bU,I,dg,C,cB)
return function(ci)local l=G.get().h
if be(l)then return false end
if l.seen[l.at]then b.err=d(false,'You have searched this room.');return false end
return L.tx(function()local A=l.at;local h=du[bU(l,A)]or du.empty;l.seen[A]=true;l.say=nil
local q=I(1,C(h[1]*(0.5+l.k*0.5)*(40+z(80))/100*(ci and 0.8 or 1)))if z(8)==1 then l.note=d(false,'Nothing here, only a floorboard sighed.')else l.got=l.got+q;l.note=d(false,'Found: ')..E(h[1+z(2)])..', '..b.dollars(q)..'.'end
local a0=I(ci and 14 or 4,(ci and 30 or 11)+(A==l.own and 6 or 0)+z(5)-dg())cB(l,a0);if not ci and not l.met then cB(l,1)end
return true
end)end
end,
[77]=function(L,d,G,P,b,be,a_,I,a2)
return function()local l=G.get().h;if be(l)then return false end
local o=a2(l,l.at)if l.at~=l.b.door and o>1 then b.err=d(false,'No way out from here: go down to the ground floor.');return false end
return L.tx(function()
l.say=nil
if l.at==l.b.door then a_(l);l.note=d(false,'You closed the door behind you. Good manners.');return true end
local al=P.hit((P.run(58)))if al then l.note=d(false,'The frame sighed and a bush took you in like family.')
else b.person.health=I(5,b.person.health-6);l.note=d(false,'Glass, a cactus, a flower bed. In that order. Even the neighbours put on the light.')end
a_(l,not al);return true
end)end
end,
[78]=function(L,cJ,bb,d,G,P,b,U,z,B,a_,I,S,a2)
return function(k)local l,j,u=G.get().h,b.person,G.get()if not l or l.over or not l.met then return false end
L.tx(function()local x=z(100);l.say=nil
if k==1 then
if x<=P.run(a2(l,l.at)==1 and 72 or 52)then l.note=d(false,'A fence, a garden, somebody\'s washing on your shoulders. Away.');a_(l,z(2)==1)
else l.got=B(l.got/2);j.health=I(5,j.health-12);l.note=d(false,'A bad jump from the window, half of the loot stayed in the flower bed.');a_(l,true)end
elseif k==2 then
if x<=P.sneak(52)and l.left>0 then
l.met,l.calm,l.goal,l.noise=nil,2,l.bed,I(0,l.noise-30)local s=G.near(l,l.at);l.own=l.at==l.bed and s[z(#s)]or G.onward(l.at,l.bed,l)l.note=d(false,'The owner stood two steps away with a lamp, yawned and went back.')
else l.note=d(false,'Your boots showed under the curtain. The owner politely asked them to come out.');l.got=0;a_(l,true)end
else
bb.warm(l.c,15)if x<=8+l.k*2 then
u.kills=u.kills+1;u.ghost=S()+10+z(20);bb.name(6);j.stress=U(j.stress+35,0,100);j.mood=U((j.mood or 60)-30,0,100);bb.warm(l.c,25)
l.note=d(false,'The lamp fell and went out. The owner lay still. A child began to cry.');a_(l,true)cJ.openCase(l.c,d(false,'Murder'),150,60,5);l.case=true
elseif x<=50+bb.nerve(j)+bb.armed()then l.note=d(false,'A short struggle in the dark. You are stronger, the door is nearer.');a_(l,true)
else j.health=I(5,j.health-20);l.got=0;l.note=d(false,'The owner had a gun and steady hands. Only salt, but well aimed.');a_(l,true)end
end
return true
end)end
end,
[79]=function(L,bA,b9,M,d,G,E,b,be,Q,eO,a2,di,C)
return function()local u=G.get();local l=u.h
if not l then b.screen='street';return end
if not l.b then local e,a=l.k,l.c;G.enter(e,a,1);l=G.get().h end
if b.Rules.gate('burgle')then return end
b.header(d(false,'A stranger\'s house'),E(bA[l.k][1])..(l.over and''or d(false,' · moves until dawn ')..l.left))local ax=eO(l)
if b.dry then return end
local x,T,av,d_,aO=b9.layout(l.b)local aK=b.oy;b.oy=0
M.show(ax)if not be(l)then for T,A in ipairs(G.near(l,l.at))do
local o,a=a2(l,A);local c,f,i=aO+(a-1)*av,b9.BASE-o*d_,di(x[o][a])local s=l.seen[A]and 13 or 15
b.cut(c+4,f+4,av-7,20);b.box(c+4,f+4,av-7,20);b.text(c+5,f+6,i,av-9,s,true)
b.hit(c,f,av,d_,function()G.step(A)end,i)end end
b.oy=aK
b.bar(408,l.up==2 and d(false,'Owner is up')or l.up==1 and d(false,'He stirs')or d(false,'Noise'),Q(100,C(l.noise/l.wake*100)),100)b.bold(16,438,d(false,'In the bag: ')..b.dollars(l.got),400,20)
if not l.over then b.Rules.mark('burgle',440,438)end
local f=b.wrap((l.say and l.say..' 'or'')..l.note,468,444,22,3)+4
if l.over then
b.wrap(l.case and d(false,'You were recognised. Court in three days.')or d(false,'In the morning the paper will say "persons unknown". That is you.'),f,444,22)
b.btn(8,610,464,68,d(false,'Into the night'),function()L.tx(function()G.get().h=nil end);b.screen='street'end)elseif l.met then
for e,y in ipairs({{false,'Run'},{false,'Hide'},{false,'Fight'}})do b.btn(8+(e-1)*156,556,152,72,E(y),function()G.awake(e)end)end
else
local aF=l.seen[l.at]b.btn(8,546,228,60,aF and d(false,'Searched')or d(false,'Search quietly'),function()G.search()end)b.btn(244,546,228,60,aF and d(false,'Searched')or d(false,'Search quickly'),function()G.search(true)end)
b.btn(8,614,228,60,d(false,'Keep still'),G.still)b.btn(244,614,228,60,l.at==l.b.door and d(false,'Leave with the loot')or a2(l,l.at)==1 and d(false,'Out of the window')or d(false,'Way out: the hall'),G.out)
end
end
end,
[80]=function(dr,ds,b,V,z,B)
return function(a,a7)local t,l,s=a7==1 and 5 or 6,a7==3 and 6 or 5,a7==1 and 3 or 4
local aS
for e1=1,60 do
if e1%4==0 then b.pause(3)end
local ao,aA,au={},{},0
for T=1,s do
local Z
for T=1,12 do
local W=z(t*l)if not ao[W]then
local j,aB,cG={W},{[W]=true},4+z(5)while#j<cG do
local J={}for y=1,4 do local c,f=(W-1)%t+dr[y],B((W-1)/t)+ds[y];local O=1+c+f*t
if c>=0 and c<t and f>=0 and f<l and not ao[O]and not aB[O]then
local dd=0;for m=1,4 do local k,n=c+dr[m],f+ds[m];if k>=0 and k<t and n>=0 and n<l and aB[1+k+n*t]then dd=dd+1 end end
if dd==1 then J[#J+1]=O end
end end
if#J==0 then break end
W=J[z(#J)];aB[W]=true;j[#j+1]=W
end
local k,n=j[1],j[#j]if#j>=4 and V((k-1)%t-(n-1)%t)+V(B((k-1)/t)-B((n-1)/t))>=2 then Z=j;break end
end
end
if not Z then break end
for T,A in ipairs(Z)do ao[A]=true end
aA[#aA+1]=Z;au=au+#Z-1
end
if#aA==s and(not aS or au>aS.all)then aS={list=aA,used=ao,all=au};if au>=s*4.6 then break end end
end
if not aS then aS={list={{1,2,3,4},{t+1,t+2,t+3,t+4},{2*t+1,2*t+2,2*t+3,2*t+4}},used={},all=9}end
a.w,a.h,a.p,a.l,a.b,a.cut=t,l,{},{},{},0
for e,j in ipairs(aS.list)do a.p[e]={j[1],j[#j]};a.l[e]={}end
for A=1,t*l do if not aS.used[A]and z(5)<=2 and#aS.list==s then a.b[#a.b+1]=A end end
a.m=aS.all+7-a7;a.look=z(99999);a.sol=aS.list
end
end,
[81]=function(ap,d,b,V,K,B,bT,I,dX)
return function(a,A)local e,d2=dX(a,A)
local W=a.at
local af=W and a.l[W]if af and#af>0 and A~=af[#af]and(not e or e==W and d2 and af[1]~=A)and not bT(a,W)then
local k=af[#af];local c,f,D,q=(k-1)%a.w,B((k-1)/a.w),(A-1)%a.w,B((A-1)/a.w)if c~=D and f~=q then b.err=d(false,'A wire goes only straight: up, down or sideways.');return end
local s=I(V(D-c),V(q-f));local bM,bN=(D>c and 1 or D<c and-1 or 0),(q>f and 1 or q<f and-1 or 0)for i=1,s do local O=1+c+bM*i+(f+bN*i)*a.w;local J,m=dX(a,O);if J and not(O==A and J==W and m)then b.err=d(false,'That place is taken. Wires must not touch.');return end end
if s>ap.wire.left(a)then b.err=d(false,'The reel is empty. Take off what is too long.');return end
for i=1,s do af[#af+1]=1+c+bM*i+(f+bN*i)*a.w end
if bT(a,W)then
a.at=nil
local au=true;for h=1,#a.p do au=au and bT(a,h)end
if au then K(a.cut<=1 and 3 or a.cut<=4 and 2 or 1,d(false,'The switch clicks: it glows, it rings and it turns. No sparks, and that is the best part.'))end
end
return
end
if not e or e==0 then b.err=not W and d(false,'First tap a device or a fuse.')or d(false,'The wire does not reach there.');return end
local bi=a.l[e]if d2 then
if#bi==1 and bi[1]==A then a.l[e]={};a.at=nil;return end
if#bi>1 then a.cut=a.cut+1 end
a.l[e]={A};a.at=e
else for h,O in ipairs(bi)do if O==A then if h<#bi then for v=#bi,h+1,-1 do bi[v]=nil end;a.cut=a.cut+1 end;a.at=e;break end end end
if a.cut>=a.m-4 then K(0,d(false,'The whole reel went to scraps. The owner lit a candle without a word.'))end
end
end,
[82]=function(g,ah,ag)
return function(e,c,f)if e==1 then
g.path({c-5,f-2,c-2,f-10,c,f-3,c+2,f-10,c+5,f-2});g.box(c-5,f+8,10,9);g.path({c-5,f+12,c+5,f+12});g.ball(c,f-4,13,2)elseif e==2 then
g.ball(c,f+14,3,1);g.shape({c-15,f+10,c-10,f+2,c-9,f-8,c-3,f-15,c+3,f-15,c+9,f-8,c+10,f+2,c+15,f+10},3)
elseif e==3 then
g.ball(c,f-3,3,1);for h=0,2 do local k=h*2.094+0.4;g.shape(g.oval(c+ah(k)*8,f-3+ag(k)*8,6,5,8),4)end;g.ball(c,f-3,15,2);g.solid(c-9,f+13,18,4)else
g.ball(c-5,f-1,7,4);g.solid(c+6,f-7,8,3);g.ball(c+10,f+4,3,1);g.box(c-16,f-13,32,27)
end
end
end,
[83]=function(b,V,I,Q)
return function(e,bo,ba,b6,bx)local bO=ba==bx;local k,n=Q(bo,b6),Q(ba,bx);local s=I(V(bo-b6),V(ba-bx))if e==1 then if bO then b.ink(k,n-3,s,7)else b.ink(k-3,n,7,s)end
elseif e==2 then if bO then b.ink(k,n-5,s,3);b.ink(k,n+3,s,3)else b.ink(k-5,n,3,s);b.ink(k+3,n,3,s)end
elseif e==3 then for h=0,s-8,14 do if bO then b.ink(k+h,n-4,9,9)else b.ink(k-4,n+h,9,9)end end
else if bO then b.ink(k,n-1,s,3)else b.ink(k-1,n,3,s)end;for h=4,s-4,14 do if bO then b.ink(k+h,n-6,3,13)else b.ink(k-6,n+h,13,3)end end end
end
end}