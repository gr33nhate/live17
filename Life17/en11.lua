local J=L17
do
local b=J.V
local y,U,N,K,ad,af=J.math.fl,J.math.min,J.math.max,J.math.round,J.math.clamp,J.math.abs
local d=b.L
local s,am,ae,M,b0=b.World,b.Hero,b.Scene,b.Jobs,b.Transit
local k=ae.dice
local function A(I)return d(I[1],I[2])end
local function Q()return b.elapsed or 0 end
local i={cur=nil,km=0,n=0,best=0}b.Runs=i
local bS={[32]='lorry',[33]='bus',[35]='train',[36]='train',[60]='plane'}local aI={[12]={false,'a patient in a village, the roads are washed out'},[15]={false,'they saw something the telephone does not believe'},[17]={false,'a village sits without light'},[18]={false,'a village sits without water'},[24]={false,'something is missing and all point at each other'},[6]={false,'a tractor stopped in mid-field'},[14]={false,'two brothers divide one cow'}}
local bT={call={false,'The tools are whole'},lorry={false,'Load'},bus={false,'Happy riders'},train={false,'The train is whole'},plane={false,'Happy riders'}}local aJ={{false,'flour'},{false,'bricks'},{false,'crockery'},{false,'apples'},{false,'a grand piano'},{false,'glass'},{false,'mail'},{false,'furniture'}}
local b2={{false,'clear'},{false,'rain'},{false,'fog'},{false,'snow'}}function i.mode()local m=M.current;return m and(bS[m.roleId]or aI[m.craftId]and(m.tier or 1)>=2 and'call')end
function i.away()return i.cur~=nil and i.cur.at~=nil and s.S(b.hero)==i.cur.to end
function i.grade()return 1+U(3,y(i.n/6))end
local function bJ(aZ,z)local B,aj=s.Cities()[aZ],{}if z=='plane'then
local bk,bl=s.xy(B.cells[1])for by,a in ipairs(s.Cities())do if by~=aZ and not a.ghost and(a.air or a.class>=3)then
local bK,bL=s.xy(a.cells[1]);local C=N(af(bk-bK),af(bl-bL));local R={}
for c=0,C do R[c+1]=1+K(bk+(bK-bk)*c/C)+K(bl+(bL-bl)*c/C)*b.cols end
if C>=4 then aj[#aj+1]={by,C,R}end
end end
else
local ai,r,c,aD={},{},1,{}for T,a in ipairs(B.cells)do ai[a]=0;aD[a]=0;r[#r+1]=a end
if B.stop and not ai[B.stop]then ai[B.stop]=0;aD[B.stop]=0;r[#r+1]=B.stop end
local bF={[aZ]=true}while c<=#r do
local p=r[c];c=c+1
local g=s.S(p)if g and not bF[g]and not s.Cities()[g].ghost and(z~='train'or s.Cities()[g].station)then
bF[g]=true
local R,j={},p
while j and j~=0 do table.insert(R,1,j);j=ai[j]end
if#R>=3 then aj[#aj+1]={g,#R-1,R}end
end
if aD[p]<60 then for C=1,6 do
local m=s.near(p,C)if m and not ai[m]and(z=='train'and s.railed(p,m)or z~='train'and s.road(p,m))then ai[m]=p;aD[m]=aD[p]+1;r[#r+1]=m end
end end
end
end
table.sort(aj,function(j,t)if j[2]~=t[2]then return j[2]<t[2]end;return j[1]<t[1]end)
return aj
end
i.ways=bJ
local function cf(z)local as=b.year>=1955;return z=='plane'and 0.14 or z=='train'and(as and 0.3 or 0.42)or as and 0.42 or 0.65 end
function i.offers()local m,z=M.current,i.mode()if not z then return{}end
local bz=m.cid..':'..Q()..':'..z..i.n
if i.day and i.day.k==bz then return i.day.l end
local _,ba=bJ(m.cid,z),{}local aP=z=='call'and 9 or({14,22,34,99})[i.grade()]*(z=='plane'and 2 or 1)while#_>2 and _[#_][2]>aP do _[#_]=nil end
for c=1,U(3,#_)do
local j,t=y((c-1)*#_/U(3,#_))+1,y(c*#_/U(3,#_))
local o=_[j+b.roll(m.cid*7+c,Q()+i.n,t-j+1)-1]local v=N(1,K(o[2]*cf(z)))ba[c]={to=o[1],d=o[2],path=o[3],h=v,pay=N(3,K(m.weeklyPay*((z=='call'and 0.06 or 0.1)+v*0.016))),g=b.roll(m.cid+c,Q()+5,#aJ)}end
i.day={k=bz,l=ba}return ba
end
local function bg(a)local j,t=a.path,a.n
local ai,bI=y((a.i-1)*(#j-1)/t)+1,y(a.i*(#j-1)/t)+1
local g={a=ai,b=bI,hill=0,wood=0,water=0}for c=ai+1,bI do
local v=j[c]if v<=b.totalHex and v>=1 then
if s.W(v)then g.water=g.water+1 elseif s.T(v)==3 then g.hill=g.hill+1 elseif s.B(v)==1 then g.wood=g.wood+1 end
if c>1 and s.stream(j[c-1],v)then g.river=true end
local B=s.S(v);if B and c<#j and B~=a.h and B~=a.to and not s.Cities()[B].ghost then g.town=B end
end
end
g.night=(a.clock%24)>=21 or a.clock%24<5
return g
end
local function bj(a)local v=a.path[U(#a.path,y((a.i-0.5)*#a.path/a.n)+1)]
local D=k(10)a.wx=D<=5 and 1 or b.heat(v)<=0 and 4 or D<=8 and 2 or 3
if a.m=='plane'then a.wind={k(5)-3,k(5)-3,k(5)-3}end
end
function i.start(h)local m,q=M.current,b.person
if i.cur then return false end
if i.mode()=='call'and Q()<(i.rest or 0)then b.err=d(false,'The next call comes in days: ')..i.rest-Q()..'.';return false end
if s.S(b.hero)~=m.cid then b.err=d(false,'A run begins in the town of your job.');return false end
if q.energy<45 then b.err=d(false,'The tired are not let drive: you need 45 energy.');return false end
if(q.illness or 0)>0 or q.inj then b.err=d(false,'The doctor did not let you go.');return false end
if m.lastShiftDay==Q()or(b.hour or 8)>12 then b.err=d(false,'Too late today. Runs leave in the morning.');return false end
return J.tx(function()local a={m=i.mode(),h=m.cid,to=h.to,path=h.path,d=h.d,hrs=h.h,pay=h.pay,g=h.g,n=i.mode()=='call'and ad(K(h.d/2),2,4)or ad(K(h.d/3),3,6),i=1,clock=b.hour,late=0,load=100,fuel=100,z=0,st=60,used=0}if a.m=='call'then i.rest=Q()+10;a.todo=1 end
if a.m=='bus'then a.pax=8+k(14)elseif a.m=='plane'then a.pax=4+k(b.year<1950 and 8 or 40)end
i.cur=a;m.lastShiftDay=Q();bj(a);b.screen='run'return true
end)end
local aR={call={{{false,'The footbridge is gone. An old man on the far bank shows where not to drown.'},{{false,'Ford it where he points'},{t=10,l=-8,m=5},{false,'You did not drown. The old man took off his cap: he had not been sure.'}},{{false,'Go round'},{t=45,z=5},{false,'The detour was drawn by someone who never drove it.'}}},
{{false,'The whole village waits at the gate with an accordion. They seem to take you for someone else.'},{{false,'Make a speech'},{t=15,f=4,m=12},{false,'They clapped. The real inspector came an hour later and got no music.'}},{{false,'Own up'},{m=3},{false,'They were sorry but gave you the pie.'}}},
{{false,'Two signs at the fork, both point one way but name different villages.'},{{false,'Follow the poles'},{t=5},{false,'Poles do not lie, they have no reason to.'}},{{false,'Ask the shepherd'},{t=15,m=6},{false,'The shepherd told you the road, the weather and his first love.'}}},
{{false,'A woman with a basket asks for a lift. Somebody is breathing in the basket.'},{{false,'Give a lift'},{c=1,m=8},{false,'It was a goose. It was going to a wedding and did not yet know as what.'}},{{false,'No room'},{m=-3},{false,'The basket looked after you.'}}},
},lorry={{{false,'A man with a goat is thumbing a lift. The goat eyes your load with interest.'},{{false,'Take both'},{c=2,l=-6,m=8},{false,'He paid in milk and two dollars. The goat tried the invoice.'}},{{false,'Drive on'},{},{false,'The goat stood in the mirror for a long time.'}}},
{{false,'The canvas is flapping: a rope has snapped. Ten minutes to the rain.'},{{false,'Tie the load again'},{t=25,z=4},{false,'The knot was such that they sawed it off at the store.'}},{{false,'I will make it'},{l=-18},{false,'You did not. The upper row is washed now.'}}},
{{false,'The hairpin bend is ahead. An old driver advises the low way, through the meadow.'},{{false,'Through the meadow'},{t=-20,l=-8},{false,'A short cut. The meadow rattled the doors.'}},{{false,'The bend, carefully'},{t=15,z=5},{false,'You took it inch by inch, and a shepherd clapped.'}}},
{{false,'A lorry like yours has stalled. Its owner lies under it and sings.'},{{false,'Help'},{t=35,z=6,f=4,m=8,k=1},{false,'You got it going together. You know the song now too.'}},{{false,'Honk and pass'},{m=-4},{false,'He waved a spanner. Kindly or not is unclear.'}}},
},bus={{{false,'A man with a cake is running to the stop. The riders look at the clock.'},{{false,'Wait'},{t=8,l=8,m=5},{false,'He made it. The cake was shared by the whole bus.'}},{{false,'Close the doors'},{l=-6},{false,'He took the next one. The cake did not.'}}},
{{false,'Two riders quarrel over a window: one is cold, one is stuffy. Parties are forming.'},{{false,'Move one to the front'},{l=8,z=2},{false,'Now he calls the stops. Louder than you.'}},{{false,'"I am driving, do not disturb"'},{l=-12},{false,'The window went up and down to the terminus.'}}},
{{false,'A woman at the back is unwell: the baby was due on Saturday and has begun now.'},{{false,'Off the route, to the nearest hospital'},{t=35,f=10,l=12,m=14},{false,'You made it. They named the boy after the route number, then thought better.'}},{{false,'Ask for a doctor on board'},{t=12,l=4,z=6},{false,'There was a vet. He said the principle is the same.'}}},
{{false,'A boy rides with no ticket and no grown-ups. "To my granny, she knows."'},{{false,'Take him and see to it'},{t=10,f=3,m=8},{false,'Granny did not know. But she fed you.'}},{{false,'Hand him to the stationmaster'},{m=-3},{false,'The stationmaster taught him dominoes.'}}},
},train={{{false,'A cow on the rails. The whistle did not convince her.'},{{false,'Brake'},{t=12,z=3},{false,'You stopped two yards away. The cow finished reading the sign and left.'}},{{false,'Another whistle and steam'},{l=-7,m=3},{false,'The cow left, offended. The soup fell in the dining car.'}}},
{{false,'The signal is at danger, but by the clock the line is clear. The telephone in the box is silent.'},{{false,'Wait'},{t=25},{false,'Twenty minutes later a train that was not in the timetable went by.'}},{{false,'Creep on sight'},{t=8,r=12,z=8},{false,'You passed. The signalman slept with a flag under his cheek.'}}},
{{false,'A hot axle box: smoke under the third carriage and a smell of fried eggs.'},{{false,'Stop and oil it'},{t=22,z=4,k=1},{false,'There really were eggs, the guard was frying them. But the box was hot too.'}},{{false,'Make it to the station'},{l=-20,r=5},{false,'You made it on three wheels and a word of honour.'}}},
{{false,'A girl waves at the crossing: her groom is on the train and he forgot the ring.'},{{false,'Slow down'},{t=6,m=12,f=3},{false,'The ring was handed over on the move, on a poker.'}},{{false,'Against the rules'},{m=-6},{false,'The groom got off at the next stop and walked back.'}}},
},plane={{{false,'The left engine sneezed and fell to thinking. The oil needle creeps down.'},{{false,'Throttle back and spare it'},{t=15,z=6},{false,'The engine got there on its honour and kind words.'}},{{false,'Keep going'},{r=10,fu=-8},{false,'The needle tired before the engine.'}}},
{{false,'A passenger asks to see his house from above. "That one, with the red roof." There are forty.'},{{false,'Circle once'},{t=8,l=10,fu=-6,m=8},{false,'A wife waved a tablecloth. Not his wife, but nice.'}},{{false,'Keep the course'},{l=-3},{false,'He waved at every roof in turn.'}}},
{{false,'A flock of geese at the same height and, it seems, on the same timetable.'},{{false,'Go above'},{fu=-7,z=3},{false,'The leader nodded. Or so it seemed.'}},{{false,'Slip under them'},{r=8,t=-4},{false,'You passed. One review was left on the windscreen.'}}},
{{false,'The radio says: fog is closing the airfield, in an hour only birds will land.'},{{false,'Speed up to be in time'},{t=-15,fu=-12,z=5},{false,'Ten minutes ahead of the birds.'}},{{false,'Fly on instruments'},{z=12,k=2},{false,'The instruments argued, you went by majority.'}}},
},}i.EV=aR
local b_={call={{false,'You sank to the axles. A horse named Minister pulled you out.'},{false,'The silencer fell off. Now they hear you coming.'},{false,'A flat tyre by the graveyard. The keeper lent a pump.'}},
lorry={{false,'A puncture. The spare is sad too, but it holds.'},{false,'The pit was deeper than the puddle promised.'},{false,'You skidded, spun and stopped straight. The load disagrees.'}},
bus={{false,'A flat tyre. The riders got out to give advice.'},{false,'A sharp stop. A bag of eggs travelled the whole bus.'},{false,'The radiator boiled. Hot water was offered to all.'}},
train={{false,'The wheels slipped. You put down sand and went on.'},{false,'The coupling jerked. The second carriage now knows it is second.'},{false,'A branch on the line. The whole crew sawed it.'}},
plane={{false,'An air pocket. The tea went up, and so did the hats.'},{false,'Ice on the edge of the wing. The plane grew heavy and silent.'},{false,'Rough air. The passengers made friends.'}},
}local function a2(a,Y)local q=b.person
a.late=a.late+(Y.t or 0);a.load=ad(a.load+(Y.l or 0),0,100);a.z=a.z+(Y.z or 0);a.fuel=ad(a.fuel+(Y.fu or 0),0,100)a.used=a.used+N(0,Y.t or 0);a.clock=a.clock+(Y.t or 0)/60
q.cash=q.cash+(Y.c or 0);q.mood=ad((q.mood or 60)+(Y.m or 0),0,100)
if Y.f and b.Politics then b.Politics.addFame(a.h,Y.f)end
if Y.k then am.gainCraft(q,M.current and M.current.craftId or 19,Y.k)end
if Y.r and k(100)<=Y.r then i.crash(a)end
end
function i.crash(a)local q=b.person
a.load=N(0,a.load-35);a.late=a.late+50;a.used=a.used+50
if k(100)<=(a.m=='plane'and 12 or 5)then
b.Body.die('crash',a.m=='plane'and d(false,'The last thing the radio man wrote down: "I see the ground. It is beautiful."')or d(false,'It was not far to the town. Others delivered the load.'))
i.cur=nil;return
end
a.msg=(a.msg or'')..' '..(b.Body.hurt(q,({'ribs','arm','head','cut'})[k(4)],d(false,'An accident on the run.'))or'')end
function i.risk(a,c)local g,m=bg(a),M.current
local D
if a.m=='plane'then D=c==1 and 3+g.hill*5+(a.wx==3 and 10 or 0)or c==2 and(a.wx==1 and 4 or a.wx==4 and 20 or 12)or 4+(a.wx==2 and 5 or 0)
else
D=5+g.hill*4+(g.river and 2 or 0)+(g.night and 5 or 0)+({0,5,8,11})[a.wx]*(a.m=='train'and 0.5 or 1)D=D*({0.4,1,2.2})[c]end
D=D*(1+N(0,a.z-40)/50)*(1.15-am.craftLevel(b.person,m and m.craftId or 19)/160)return ad(K(D),1,85)end
function i.minutes(a,c)
local bv=a.hrs*60/a.n
if a.m=='plane'then return K(bv*(1-a.wind[c]*0.1))end
return K(bv*({1.25,1,0.8})[c]*(a.m=='train'and a.st<15 and 1.4 or 1))end
function i.go(c)local a=i.cur
if not a or a.ev or a.fin then return false end
return J.tx(function()local g,q=bg(a),b.person
local z,ch=i.minutes(a,c),i.risk(a,c)a.msg=nil
a.late=a.late+z-K(a.hrs*60/a.n*1.04);a.used=a.used+z;a.clock=a.clock+z/60
a.z=a.z+(a.m=='plane'and 5 or({6,7,10})[c])+(g.night and 5 or 0)if a.m=='plane'then a.fuel=a.fuel-K(86/a.n*(1-a.wind[c]*0.1)*(c==3 and 1.12 or 1))
elseif a.m=='train'and b.year<1956 then
a.st=a.st-({10,18,30})[c]-U(12,g.hill*5)if a.st<=0 then a.st=35;a.late=a.late+30;a.used=a.used+30;a.msg=d(false,'The steam fell and the train stopped. It took half an hour to raise it.')end
else a.fuel=a.fuel-K(80/a.n*({0.85,1,1.4})[c])end
if a.fuel<=0 then
a.fuel=25
if a.m=='plane'then a.late=a.late+90;a.load=N(0,a.load-40);a.used=a.used+90;a.msg=d(false,'The tanks are dry. You landed in a pasture between two haystacks. Petrol came by cart.')
else a.late=a.late+60;a.used=a.used+60;a.msg=d(false,'Out of petrol. An hour on foot with a can to a village and back.')end
end
if k(100)<=ch then
local cg=k(3)a.msg=(a.msg and a.msg..' 'or'')..A(b_[a.m][cg])
a.late=a.late+12+k(18);a.load=N(0,a.load-5-k(14))if k(100)<=7 then i.crash(a)end
end
if not q.alive then return true end
if a.m=='bus'and g.town then local n=k(9)-4;a.pax=ad(a.pax+n,2,40)end
a.i=a.i+1
if a.i>a.n then
a.i=a.n;a.over=1
if a.m=='train'then a.fin={w=k(3),s=k(3),wx=a.wx}elseif a.m=='plane'then a.fin={w=k(4),g=1}else i.arrive()end
return true
end
bj(a)if k(100)<=55 then
local x=k(4);if x==a.last then x=x%4+1 end
a.ev=x;a.last=x
end
return true
end)end
function i.answer(c)local a=i.cur
local x=a and a.ev and aR[a.m][a.ev]if not x then return false end
return J.tx(function()a.ev=nil;a.msg=A(x[c+1][3]);a2(a,x[c+1][2]);return true end)
end
function i.brake(c)local a=i.cur;local V=a.fin
local S=ad(4-K((V.w+V.s+(V.wx>1 and 2 or 0))/2.4),1,3)return J.tx(function()a.fin=nil
if c==S then a.load=U(100,a.load+6);a.msg=d(false,'You stopped door to door. The stationmaster saluted.')
elseif c<S then a.late=a.late+8;a.msg=d(false,'You braked early and crept to the platform before the band.')else a.load=N(0,a.load-22);a.msg=d(false,'You overshot the platform by two carriages. The suitcases went on foot.');if c-S>1 and k(12)==1 then i.crash(a)end end
if b.person.alive then i.arrive()end
return true
end)end
function i.land(c)local a=i.cur;local V=a.fin
return J.tx(function()if c==5 then
if a.fuel<12 then b.err=d(false,'Not enough petrol for another circle.');return false end
a.fuel=a.fuel-10;a.late=a.late+8;V.w=k(4);return true
end
a.fin=nil
local bB=(c-V.w)%4
if bB==0 then a.load=U(100,a.load+8);a.msg=d(false,'You landed into the wind, soft as into an armchair. The passengers clapped.')elseif bB==2 then a.load=N(0,a.load-25);a.msg=d(false,'The wind pushed from behind. The strip was long enough, the fence was not.');if k(100)<=5 then i.crash(a)end
else a.load=N(0,a.load-10);a.msg=d(false,'A cross wind. You landed on one wheel, then on the other, and then agreed.')end
if b.person.alive then i.arrive()end
return true
end)end
function i.arrive()local a,m,q=i.cur,M.current,b.person
local a_=a.back and a.h or a.to
local a5=N(1,K(a.used/60))if m then m.leaveUntil=Q()+y(a5/12)+6 end
q.energy=N(8,q.energy-K(a.z*0.7))a.at=1;a.over=nil;a.used=0
i.quiet=true
local ah=b0.ride(a5,'ride',s.Cities()[a_].cells[1])i.quiet=nil
if not ah or not q.alive then i.cur=nil;return end
i.km=i.km+a.d*10
if not a.back then
a.z=0;b.Items.syncHousing()b.screen='run'return
end
local as,F=a.late,3
if as>25 then F=F-1 end;if as>90 then F=F-1 end;if a.load<75 then F=F-1 end;if a.load<45 then F=F-1 end
if a.m=='call'then F=a.stars and N(0,a.stars-(F<2 and 1 or 0))or 0 end
F=N(0,F)local az=K(a.pay*({0.2,0.6,1,1.35})[F+1])i.n=i.n+1;i.best=N(i.best,a.d*10)q.cash=q.cash+az
local g=({d(false,'The run went badly.'),d(false,'You got there, and that will do.'),d(false,'A good run.'),d(false,'A run like clockwork.')})[F+1]
g=g..' '..(as>5 and d(false,'Minutes late: ')..as or d(false,'On time'))..'. '..A(bT[a.m])..': '..a.load..'%. '..d(false,'Run money ')..b.dollars(az)..'.'if m then
m.leaveUntil=0;m.shiftsDone=U(6,(m.shiftsDone or 0)+ad(K(a5*2/8),1,4));m.lastShiftDay=Q()
local aH=1+F;am.gainCraft(q,m.craftId or 19,aH);g=g..' '..am.craftName(m.craftId or 19)..' +'..aH..'.'end
if i.n%6==0 and i.n<=18 then g=g..d(false,' You are trusted with longer runs.')end
b.log(d(false,'Run'),s.title(s.Cities()[a.to])..'. '..g)
i.cur=nil;i.last=(a.msg and a.msg..' 'or'')..g
b.Items.syncHousing();b.screen='run'end
function i.home()local a,q=i.cur,b.person
if not a or not a.at then return false end
if q.energy<30 then b.err=d(false,'Sleep first: you need 30 energy.');return false end
if(b.hour or 8)>16 then b.err=d(false,'They will not let you out at night. In the morning.');return false end
return J.tx(function()local r={};for c=#a.path,1,-1 do r[#r+1]=a.path[c]end
a.path,a.back,a.at,a.i,a.clock,a.fuel,a.z,a.st,a.msg,a.ev=r,1,nil,1,b.hour,100,0,60,nil,nil
if a.pax then a.pax=5+k(16)end
bj(a);b.screen='run'return true
end)end
function i.locked()return i.cur~=nil and not i.cur.at end
local function ci(a)local cc=b.oy;b.oy=0
local L=a.at and#a.path or U(#a.path,y((a.i-(a.over and 0 or 1))*(#a.path-1)/a.n)+1)
local bD=s.travel(a.path,L,a.m=='plane')local f,e=bD(a.path[L])if a.m=='plane'then
local al,I=bD(a.path[#a.path]);local C=N(1,((al-f)^2+(I-e)^2)^0.5)for c=34,U(C,420),22 do local j,t=f+(al-f)*c/C,e+(I-e)*c/C;local x,V=j+(al-f)*12/C,t+(I-e)*12/C
if j>2 and j<478 and x>2 and x<478 and t>90 and t<425 then for r=-1,1 do b.line(j,t+r,x,V+r)end end end
end
b.cut(f-30,e-21,60,36);b.box(f-30,e-21,60,36);b.box(f-29,e-20,58,34);b.pic(a.m,f,e-3)b.cut(0,0,480,84);b.cut(0,428,480,372);b.ink(0,428,480,3)b.oy=cc
end
local function a3(f,e,ca,I)b.text(f,e,ca,150,15);b.box(f+136,e+2,84,12);if I>0 then b.ink(f+138,e+4,y(80*U(100,I)/100),8)end
end
local function b5(a)local v=y(a.clock)%24;local z=y(a.clock*60)%60;return(v<10 and'0'or'')..v..':'..(z<10 and'0'or'')..z end
local bX={{false,'Slow'},{false,'Steady'},{false,'Fast'}}local bO={{false,'Low'},{false,'In cloud'},{false,'Above'}}
local bW={{false,'from the north'},{false,'from the east'},{false,'from the south'},{false,'from the west'}}local function aO()local a,m=i.cur,M.current
if not a then
local z=i.mode()if not z then b.screen='jobs';return end
b.header(z=='call'and d(false,'Calls to the villages')or d(false,'Runs'),d(false,'leave in the morning · runs ')..i.n..d(false,', km ')..i.km)
local e=80
if i.last then e=b.wrap(i.last,e,444,24,7)+12 end
local aj=i.offers()if#aj==0 then b.wrap(z=='plane'and d(false,'There are no other airfields yet.')or d(false,'Nowhere to go: no town is linked with this one.'),e,444,26)end
for c,h in ipairs(aj)do
b.card(8,e,464,96,function()i.last=nil;i.start(h)end)b.bold(18,e+8,s.title(s.Cities()[h.to]),290,22);b.bold(330,e+8,b.dollars(h.pay),110,22)b.text(18,e+40,h.d*10 ..d(false,' km · hours one way ')..h.h,430,18)
b.text(18,e+66,z=='call'and A(aI[m.craftId])or z=='lorry'and d(false,'load: ')..A(aJ[h.g])or z=='train'and d(false,'a passenger train')or z=='bus'and d(false,'with stops on the way')or d(false,'passengers and mail'),430,17)
b.text(446,e+34,'›',20,24)e=e+104
end
if e<560 then b.wrap(z=='call'and d(false,'You drive there yourself and do your work with your own hands. A call comes once in ten days; pay and fame depend on it.')or d(false,'On a run you drive yourself: speed, weather, people on the way. You may stay and walk about the other town. Runs are paid on top of wages.'),e+8,444,22,4)end
b.bottom(b.go('jobs'))return
end
local a_=a.back and a.h or a.to
ci(a)b.header(s.title(s.Cities()[a.back and a.to or a.h])..' - '..s.title(s.Cities()[a_]),a.at and d(false,'arrived')or b5(a)..' · '..A(b2[a.wx])..d(false,' · km left ')..a.d*10-y(a.d*10*(a.i-1)/a.n))
if a.at then
b.wrap((a.msg and a.msg..' 'or'')..d(false,'You are in ')..s.title(s.Cities()[a.to])..(a.late>5 and d(false,', minutes late: ')..a.late or d(false,', on time'))..'. '..d(false,'The night is paid for. Walk about, see friends and go back within five days.'),422,444,20,7)
if a.todo and b.Hands then b.btn(8,548,464,60,d(false,'Get to work'),function()if b.person.energy<15 then b.err=d(false,'Rest first: you need 15 energy.')else J.tx(function()return b.Hands.start()end)end end)end
b.btn(8,616,228,62,d(false,'The run home'),a.todo and function()b.confirm(d(false,'Leave without doing the work?'),d(false,'They waited for you. Such a trip is hardly paid.'),i.home,d(false,'Leave'))end or i.home)
b.btn(244,616,228,62,d(false,'Look round the town'),function()b.open('place',1)end)b.bottom(function()b.open('place',1)end)return
end
b.text(16,418,a.late>5 and d(false,'Late, min: ')..a.late or a.late<-5 and d(false,'Early, min: ')..-a.late or d(false,'On schedule'),220,17)
if a.pax then b.text(246,418,d(false,'On board: ')..a.pax,220,17)elseif a.m=='lorry'then b.text(246,418,d(false,'Load: ')..A(aJ[a.back and a.g%#aJ+1 or a.g]),224,17)end
local be=a.m=='train'and b.year<1956
a3(16,440,a.m=='lorry'and d(false,'Load is whole')or a.m=='train'and d(false,'Order')or d(false,'Content'),a.load)
a3(246,440,be and d(false,'Steam')or d(false,'Fuel'),be and a.st or a.fuel)a3(16,460,d(false,'Tiredness'),a.z)b.line(14,482,466,482)local e=488
if a.msg and not a.fin then e=b.wrap(a.msg,e,444,19,3)+4 end
if a.ev then
local x=aR[a.m][a.ev]e=b.wrap(A(x[1]),e,444,22,4)+8
for c=1,2 do b.btn(8,652+(c-1)*62,464,58,A(x[c+1][1]),function()i.answer(c)end)end
return
end
if a.fin then
local V=a.fin
if a.m=='train'then
e=b.wrap(d(false,'The platform is ahead. The train is ')..A(({{false,'light'},{false,'usual'},{false,'heavy'}})[V.w])..d(false,', the speed is ')..A(({{false,'low'},{false,'middling'},{false,'full'}})[V.s])..d(false,', the rails are ')..(V.wx>1 and d(false,'wet')or d(false,'dry'))..d(false,'. The heavier, faster and wetter, the earlier one brakes.'),e,444,24,5)+10
for c,n in ipairs({{false,'At the signal, far away'},{false,'At the water tower'},{false,'At the very platform'}})do b.btn(8,594+(c-1)*60,464,56,A(n),function()i.brake(c)end)end
else
e=b.wrap(d(false,'The strip is below. The wind blows ')..A(bW[V.w])..d(false,'. One lands into the wind: point the nose where it comes from.'),e,444,24,4)+10
e=586
for c,n in ipairs({{false,'Nose to the north'},{false,'To the east'},{false,'To the south'},{false,'To the west'}})do b.btn(8+(c-1)%2*236,e+y((c-1)/2)*62,228,56,A(n),function()i.land(c)end)end
b.btn(8,e+124,464,54,d(false,'Circle again · fuel -10'),function()i.land(5)end)
end
return
end
local g=bg(a)local j={}if g.hill>0 then j[#j+1]=d(false,'hills')end
if g.wood>0 then j[#j+1]=d(false,'forest')end
if g.water>0 then j[#j+1]=d(false,'water')end
if g.river and a.m~='plane'then j[#j+1]=d(false,'a bridge')end
if g.night then j[#j+1]=d(false,'night')end
if g.town then j[#j+1]=d(false,'the town of ')..s.title(s.Cities()[g.town])end
e=b.wrap(d(false,'Ahead: ')..(j[1]and table.concat(j,', ')or d(false,'an even road'))..'.',e,444,24,2)+4
e=606
for c=1,3 do
local f=8+(c-1)*156
b.card(f,e,152,96,function()i.go(c)end)
b.bold(f+4,e+8,A((a.m=='plane'and bO or bX)[c]),144,20,true)b.text(f+4,e+38,a.m=='plane'and(a.wind[c]>0 and d(false,'tail wind ')..a.wind[c]or a.wind[c]<0 and d(false,'head wind ')..-a.wind[c]or d(false,'calm'))or i.minutes(a,c)..d(false,' min'),144,16,true)
b.text(f+4,e+66,d(false,'risk ')..i.risk(a,c)..'%',144,17,true)end
e=e+104
b.btn(8,e,228,56,d(false,'A break · 15 min'),function()if a.z<15 then b.err=d(false,'You are not tired yet.')else J.tx(function()a.z=N(0,a.z-22);a2(a,{t=15});a.msg=nil;return true end)end end)
if be then b.btn(244,e,228,56,d(false,'Shovel coal'),function()J.tx(function()a.st=a.st+26;a.z=a.z+4;if a.st>100 then a.st=70;a.late=a.late+10;a.load=N(0,a.load-6);a.msg=d(false,'The valve blew: the steam went into the sky and the riders thought they had arrived.')end;return true end)end)
elseif a.m~='plane'then b.btn(244,e,228,56,d(false,'Fill up · $2'),function()if not g.town then b.err=d(false,'Petrol is sold in towns. There is none on this leg.');return end
if a.fuel>85 then b.err=d(false,'The tank is full.');return end
if b.person.cash<2 then b.err=d(false,'You need $2.');return end
J.tx(function()b.person.cash=b.person.cash-2;a.fuel=100;a2(a,{t=8});return true end)end)end
end
J.reg('runs',{reset=function()i.cur,i.km,i.n,i.best,i.last,i.day,i.rest=nil,0,0,0,nil,nil,0 end,
extra=function()return{c=i.cur,km=i.km,n=i.n,b=i.best,r=i.rest}end,setExtra=function(f)i.cur,i.km,i.n,i.best,i.rest=f.c,f.km or 0,f.n or 0,f.b or 0,f.r or 0 end,day_step=function()local a=i.cur;if a and a.at and(not M.current or M.current.cid~=a.h or M.current.leaveUntil and Q()>M.current.leaveUntil)then i.cur=nil;b.Items.onHexEnter(b.hero)end end,
deal_cards=function(ac)if i.cur then ac[#ac+1]={d(false,'A run: go back to ')..s.title(s.Cities()[i.cur.h]),b.go('run')}elseif i.mode()and s.S(b.hero)==M.current.cid then if i.mode()~='call'then ac[#ac+1]={d(false,'Take a run'),b.go('run')}elseif Q()>=(i.rest or 0)and#i.offers()>0 then ac[#ac+1]={d(false,'A village is waiting for you'),b.go('run')}end end
end,screens={run=aO},})
end
do
local b=J.V
local y,U,N,K,ad,af=J.math.fl,J.math.min,J.math.max,J.math.round,J.math.clamp,J.math.abs
local d=b.L
local s,am,ae,M=b.World,b.Hero,b.Scene,b.Jobs
local k=ae.dice
local function A(I)return d(I[1],I[2])end
local function Q()return b.elapsed or 0 end
local l={cur=nil,next=10,last=-9,n=0,three=0,log={}}b.Hands=l
local bM={'lathe','lathe','lathe','lathe','lathe','lathe','lathe','field','till','field','ledger','dx','ledger','truth','truth','ledger','pipes','pipes','lathe','order','lathe','pipes','order','truth','tune','seek'}
local bU={[96]='till',[98]='till',[99]='quiz',[100]='quiz',[106]='order',[112]='quiz',[16]='quiz',[80]='quiz',[81]='quiz',[84]='order',[87]='quiz',[92]='seek',[61]='seek',[62]='seek',[63]='seek',[82]='dx',[86]='tune',[90]='ledger',[77]='quiz',[14]='cut',[15]='cut',[13]='dx',[54]='scale',[55]='scale',[56]='scale',[42]='pipes',[64]='pipes',[50]='order',[34]='pipes',[53]='truth',[65]='order',[57]='ledger'}
function l.kind(m)return m and(bU[m.roleId]or bM[m.craftId or 3])end
function l.pick(m)local c=l.kind(m)if c=='cut'then return({'cut','dx','cut','scale'})[k(4)]elseif c=='dx'then return k(2)==1 and'dx'or'scale'elseif c=='scale'and m.roleId==55 then return k(2)==1 and'dx'or'scale'end
return c
end
local function bA()local m=M.current;local n=am.craftLevel(b.person,m and m.craftId or 3);return n<30 and 1 or n<60 and 2 or 3 end
local w={}l.G=w
local function H(Z,cj)local a,q,m=l.cur,b.person,M.current
a.stars,a.text=Z,cj
b.Odds.xp(2+Z*3)
if a.gig then a.gain=b.Gigs.done(a,Z);return end
local aG=b.Runs and b.Runs.cur
if aG and aG.at and aG.todo then aG.todo,aG.stars=nil,Z end
if#l.log<4 and(Z==3 and k(2)==1 or Z==0 and k(3)==1)then l.log[#l.log+1]={k=a.k,s=Z,d=Q()+15+k(40)}end
local g=''l.n=l.n+1;if Z==3 then l.three=l.three+1 end
if m then
local az=Z>0 and N(1,K(m.weeklyPay*({0.04,0.09,0.16})[Z]))or 0
if az>0 then q.cash=q.cash+az;g=d(false,'Extra pay ')..b.dollars(az)..'. 'end
local aH=({1,1,2,4})[Z+1];am.gainCraft(q,m.craftId or 3,aH);g=g..am.craftName(m.craftId or 3)..' +'..aH..'. '
if Z==0 then q.stress=U(100,(q.stress or 0)+8);g=g..d(false,'Stress +8. ')end
if Z==3 then
q.mood=U(100,(q.mood or 60)+8)if b.Politics then b.Politics.addFame(m.cid,2)end
g=g..d(false,'People talk of you. ')if l.three%5==0 then q.hasRec=true;g=g..d(false,'The boss wrote you a reference. ')end
end
end
a.gain=g
b.log(d(false,'Work'),A(w[a.k].name)..': '..({d(false,'a failure'),d(false,'it will do'),d(false,'well done'),d(false,'brilliant')})[Z+1]..'.')end
local function bH(f,e,D,V)for c=-D,D,2 do local o=y(V(c));if o>0 then b.ink(f-o,e+c,o*2+1,2)end end end
local function G(b9)return function()J.tx(function()b9(l.cur);return true end)end end
l.finish,l.act=H,G
w.cut={name={false,'An operation'},how={false,'Go down layer by layer. Open vessels (black) bleed: tap one to clamp it. Reach the goal, clamp everything and sew up.'}}
local bn={{false,'Appendicitis'},{false,'A splinter by the rib'},{false,'An ulcer'},{false,'A bladder stone'},{false,'A hernia'}}local bP={{false,'skin'},{false,'fat'},{false,'muscle'},{false,'membrane'},{false,'the goal'}}
local aB={{110,60},{190,40},{280,52},{350,84},{96,128},{352,148},{130,186},{225,200},{310,190}}function w.cut.new(a,E)a.case,a.kg,a.blood,a.deep,a.v,a.drip,a.step,a.lost=k(#bn),45+k(10)*5,100,0,{},2,1,0
for c=1,#aB do a.v[c]=0 end
a.lv=E
end
local function aW(a)local n=0
for c=1,#aB do if a.v[c]==1 then n=n+1 end end
a.blood=a.blood-n*5-(a.awake and 2 or 0);a.lost=a.lost+n*5
if a.blood<=25 then
a.blood=N(0,a.blood)if k(10)<=4 then if b.Politics then b.Politics.addFame(s.S(b.hero)or 1,-3)end;H(0,d(false,'The heart stopped. For a long time you sat in the corridor beside the patient\'s coat.'))
else H(0,d(false,'You had to close the wound and call the senior. The patient lived; so did you, but not at once.'))end
return true
end
end
local function cb(a,n)for T=1,n do
local aE={};for c=1,#aB do if a.v[c]==0 then aE[#aE+1]=c end end
if#aE>0 then a.v[aE[k(#aE)]]=1 end
end
end
function w.cut.draw(a,e)if a.step==1 then
e=b.wrap(A(bn[a.case])..d(false,'. The patient weighs ')..a.kg..d(false,' kg. One drop of ether for every 5 kg. Too little: they wake. Too much: the heart.'),e,444,25)+14
local aF=a.kg//5
a.opt=a.opt or(function()local h={aF,aF+2+k(2),aF-2-k(2)};local j=k(3);h[1],h[j]=h[j],h[1];return h end)()for c,n in ipairs(a.opt)do b.btn(8,e+(c-1)*72,464,64,n..d(false,' drops'),G(function()a.step=2;if n<aF then a.awake=1;a.msg=d(false,'The patient stirs and asks how much longer.')elseif n>aF then a.blood=80;a.msg=d(false,'The pulse has sunk. The nurses look at you.')else a.msg=d(false,'Sleeping evenly.')end end))end
return
end
b.text(16,e,d(false,'Patient\'s strength'),180,17);b.box(200,e+2,206,14);b.ink(203,e+5,2*a.blood,8);b.text(414,e,a.blood,50,17)e=e+26
local h=b.oy
local ag=e+180
local function L(j,o,v)return K(240+math.cos(j)*o*(1+0.05*math.sin(j*3))),K(ag+math.sin(j)*v*(1+0.04*math.cos(j*5)))end
local function bE(o,v,n)for r=0,n-1 do local q={};for c=0,36 do local f,O=L(c/36*6.2832,o-r,v-r);q[#q+1]=f;q[#q+1]=O+h end;b.g:polyline(q)end end
b.box(8,e,464,360)for c=0,35 do local x=c/36*6.2832;local f,O=L(x,206,152);local al,I=L(x+0.05,226+c%3*9,168+c%3*5);if al>12 and al<468 and I>e+3 and I<e+357 then b.line(f,O,al,I)end end
bE(204,150,3)for c=1,a.deep do
local o,v=204-c*27,150-c*20
local n=({40,26,48,20,0})[c]for r=0,n-1 do local x=r/n*6.2832;local f,O=L(x,o+3,v+3);local al,I=L(x+(c==3 and 0.12 or 0),o+(c==2 and 10 or 17),v+(c==2 and 8 or 13));b.line(f,O,al,I)end
bE(o,v,c==a.deep and 3 or 1)
end
if a.deep>=5 then bH(240,ag,22,function(c)return(484-c*c)^0.5*1.7+c%5 end);b.cut(222,ag-9,16,3);b.cut(218,ag-5,8,3)end
for c,g in ipairs(aB)do if a.v[c]>0 then
local f,O=g[1]+10,e+26+y(g[2]*1.3)for r=0,2 do b.g:polyline({f-34,O-12+r+h,f-20,O-8+r+h,f-8,O+r+h,f+8,O+1+r+h,f+20,O+8+r+h,f+34,O+6+r+h})end
if a.v[c]==1 then
bH(f,O,13,function(D)return(170-D*D)^0.5 end)b.cut(f-6,O-7,4,4);b.ink(f-3,O+17,7,8);b.ink(f-1,O+14,3,4);b.ink(f+9,O+20,4,5)b.hit(f-34,O-28,68,56,G(function()a.v[c]=2;a.msg=d(false,'The clamp is on.');if k(100)>92+a.lv*2 then a.v[c]=1;a.msg=d(false,'The clamp slipped.')end;aW(a)end),'vessel')
else
for r=0,2 do b.line(f-12+r,O-26,f+5+r,O+12);b.line(f+12+r,O-26,f-5+r,O+12)end
for x=-1,1,2 do local q={};for D=0,8 do q[#q+1]=K(f+x*15+math.cos(D*0.7854)*7);q[#q+1]=K(O-32+math.sin(D*0.7854)*7+h)end;b.g:polyline(q)end
end
end end
e=e+370
b.wrap((a.msg and a.msg..' 'or'')..(a.deep<5 and d(false,'Next: ')..A(bP[a.deep+1])or d(false,'The goal is found and removed'))..'.',e,444,22,2)
e=e+50
if a.deep<5 then b.btn(8,e,228,62,d(false,'Deeper'),G(function()a.deep=a.deep+1;a.msg=nil;cb(a,a.deep==5 and 2 or k(2)+(a.lv==1 and 0 or k(3)==1 and 1 or 0));aW(a)end))else b.btn(8,e,228,62,d(false,'Sew up'),G(function()local a8=0;for c=1,#aB do if a.v[c]==1 then a8=a8+1 end end
if a8>0 then H(1,d(false,'You sewed up while it still seeped inside. It had to be opened again at night. The patient pulled through and took offence.'))
else H(a.blood>=70 and 3 or a.blood>=48 and 2 or 1,d(false,'The last stitch. The patient woke and asked for soup. No soup yet.'))end
end))end
b.btn(244,e,228,62,d(false,'Drip · ')..a.drip,G(function()if a.drip>0 then a.drip=a.drip-1;a.blood=U(100,a.blood+22);a.msg=d(false,'The cheeks grew pink.');aW(a)end end))
end
local bN={{false,'Listen to the chest'},{false,'Thermometer'},{false,'Feel the belly'},{false,'Blood test'},{false,'Look at the throat'},{false,'Ask about food'}}local bp={
{{false,'clear'},{false,'rattling'},{false,'a murmur in the heart'}},{{'36,6','98.6'},{'37,5','99.5'},{'39,4','103'}},{{false,'soft'},{false,'sore on the right'},{false,'sore in the pit'}},{{false,'normal'},{false,'inflammation'},{false,'low iron'}},{{false,'as usual'},{false,'red'},{false,'a white coating'}},{{false,'eats as everybody'},{false,'mushrooms yesterday'},{false,'nothing but rusks'}},
}local an={{{false,'A cold'},1,2,1,1,2,1},{{false,'Pneumonia'},2,3,1,2,1,1},{{false,'Tonsillitis'},1,3,1,2,3,1},{{false,'Appendicitis'},1,2,2,2,1,1},{{false,'Poisoning'},1,2,3,1,1,2},{{false,'Anaemia'},3,1,1,3,1,3},{{false,'A stomach ulcer'},1,1,3,3,1,3},{{false,'A weak heart'},3,1,1,1,1,1},{{false,'Overwork'},1,1,1,1,1,1},{{false,'Bronchitis'},2,2,1,2,2,1},
}l.ILL=an
local bq={{false,'"Doctor, I am weak and nothing pleases me"'},{false,'"The third day I am not myself"'},{false,'"My wife told me to come, so I came"'},{false,'"Nothing hurts, but somehow everywhere"'}}
w.dx={name={false,'Seeing a patient'},how={false,'You may do only a few examinations. Use the findings to rule out illnesses and name one. The fewer, the better.'}}
function w.dx.new(a,E)a.ill,a.seen,a.max,a.tale=k(#an),{},E==1 and 4 or 3,k(#bq)local h,X={a.ill},{[a.ill]=true}while#h<5 do local c=k(#an);if not X[c]then X[c]=true;h[#h+1]=c end end
table.sort(h);a.o=h
end
function w.dx.draw(a,e)e=b.wrap(A(bq[a.tale])..d(false,'. Examinations left: ')..a.max-#a.seen..'.',e,444,24,2)+8
for c,x in ipairs(bN)do
local f,u=8+(c-1)%2*236,e+y((c-1)/2)*62
local aN;for T,g in ipairs(a.seen)do if g==c then aN=true end end
b.btn(f,u,228,56,'',not aN and G(function()if#a.seen<a.max then a.seen[#a.seen+1]=c else b.err=d(false,'Time to decide.')end end)or function()end)
b.text(f+6,u+(aN and 6 or 18),A(x),216,17,true);if aN then b.bold(f+6,u+29,A(bp[c][an[a.ill][c+1]]),216,18,true)end
end
e=e+194
b.bold(16,e,d(false,'Your diagnosis'),300,19);b.btn(330,e-8,142,38,d(false,'Handbook'),G(function()a.book=1 end));e=e+36
for c,p in ipairs(a.o)do
local f,u=8+(c-1)%2*236,e+y((c-1)/2)*60
b.btn(f,u,c==5 and 464 or 228,54,'',G(function()if p==a.ill then H(#a.seen<=2 and 3 or#a.seen==3 and 2 or 1,d(false,'Right. A week later the patient came back well with a jar of jam.'))
else H(0,d(false,'You treated the wrong thing. It was: ')..b.lower(A(an[a.ill][1]))..d(false,'. The patient came back in three days, grey and polite.'))end
end))b.text(f+6,u+16,A(an[p][1]),(c==5 and 464 or 228)-12,19,true)
end
end
local function b4(a)local e=72
for T,p in ipairs(a.o)do
local g=''for c=1,6 do local n=an[p][c+1];if n>1 then g=g..(g~=''and', 'or'')..A(bp[c][n])end end
b.bold(16,e,A(an[p][1]),448,20)e=b.wrap(g==''and d(false,'everything else is normal')or g,e+26,444,21,3)+12
end
b.btn(8,622,464,60,d(false,'Back to the patient'),G(function()a.book=nil end))end
local bo={{false,'soda'},{false,'aspirin'},{false,'quinine'},{false,'mint'},{false,'sulphur'},{false,'zinc'}}w.scale={name={false,'A medicine by prescription'},how={false,'Weigh the powder out. A weight may go to the right pan or to the left one beside the powder: then it is subtracted. Tap a weight to move it.'}}
function w.scale.new(a,E)a.w=E==1 and{1,3,9}or{1,3,9,27}a.need,a.drug,a.i,a.at,a.miss={},{},1,{},0
for c=1,3 do a.need[c]=1+k(E==1 and 12 or 39);a.drug[c]=(k(2)+(c-1)*2-1)%#bo+1 end
for c=1,#a.w do a.at[c]=0 end
end
function w.scale.draw(a,e)local S,aa=a.need[a.i],0
for c,o in ipairs(a.w)do aa=aa+o*a.at[c]end
b.bold(16,e,d(false,'Powder ')..a.i..d(false,' of 3: ')..A(bo[a.drug[a.i]])..' '..S..d(false,' g'),448,22)e=e+40
local bh=ad((aa-S)*3,-34,34)local h=b.oy
b.ink(237,e+14,6,150);b.ink(190,e+164,100,6);b.ink(230,e+6,20,10)
for r=0,2 do b.g:line(90,e+24-bh+r+h,390,e+24+bh+r+h)end
for g=-1,1,2 do
local f,W=240+g*150,e+24+g*bh
b.line(f,W,f-48,W+78);b.line(f,W,f+48,W+78)b.g:polyline({f-56,W+78+h,f-40,W+92+h,f+40,W+92+h,f+56,W+78+h,f-56,W+78+h})local ab=f-40
if g<0 then b.g:polyline({f-22,W+77+h,f-8,W+58+h,f+4,W+54+h,f+22,W+77+h});ab=f+22 end
for c,o in ipairs(a.w)do if a.at[c]==g then local v=12+c*5;b.ink(ab,W+77-v,18,v);b.cut(ab+5,W+80-v,8,2);ab=ab+(g<0 and-20 or 21);if g<0 and ab>f-22 then ab=f-40 end end end
end
b.text(16,e+178,aa==S and d(false,'The scales stand level.')or aa<S and d(false,'The powder is heavier.')or d(false,'The weights are heavier.'),448,20,true)
e=e+212
local n=#a.w
for c,o in ipairs(a.w)do
local f=8+(c-1)*y(468/n)b.btn(f,e,y(468/n)-6,76,'',G(function()a.at[c]=a.at[c]==0 and 1 or a.at[c]==1 and-1 or 0 end))b.bold(f,e+10,o..d(false,' g'),y(468/n)-6,24,true);b.text(f,e+44,a.at[c]==0 and d(false,'in the box')or a.at[c]==1 and d(false,'right')or d(false,'left'),y(468/n)-6,16,true)
end
b.btn(8,e+92,464,64,d(false,'Pour it into the mortar'),G(function()if aa~=S then a.miss=a.miss+af(aa-S)end
a.i=a.i+1;for c=1,n do a.at[c]=0 end
if a.i>3 then
a.i=3
if a.miss==0 then H(3,d(false,'The powder came out white, even and exactly as bitter as prescribed.'))
elseif a.miss<=2 then H(2,d(false,'A touch off the recipe. The patient got well a touch later.'))elseif a.miss<=7 then H(1,d(false,'You had to call it "a tonic".'))
else H(0,d(false,'The powder flared up in the mortar. No eyebrows, but the patient had no time to drink it.'))end
end
end))end
w.pipes={name={false,'The network'},how={false,'Turn the pieces by tapping until the line joins the entry at the upper left with the exit at the lower right. The fewer turns, the better.'}}
local aK,aL={0,1,0,-1},{-1,0,1,0}local function bd(z,n)for T=1,n do z=((z<<1)&15)|(z>>3)end;return z end
function w.pipes.new(a,E)a.w,a.h=E==1 and 4 or 5,E==3 and 5 or 4
local o,v=a.w,a.h
local P
for T=1,60 do
local L,X,R=1,{[1]=true},{1}while L~=o*v do
local h={}
for C=1,4 do local f,e=(L-1)%o+aK[C],y((L-1)/o)+aL[C];if f>=0 and f<o and e>=0 and e<v and not X[1+f+e*o]then h[#h+1]=1+f+e*o end end
if#h==0 then break end
L=h[k(#h)];X[L]=true;R[#R+1]=L
end
if L==o*v and(not P or af(#R-(o+v+1))<af(#P-(o+v+1)))then P=R end
end
P=P or(function()local r={};for f=1,o do r[f]=f end;for e=2,v do r[#r+1]=e*o end;return r end)()local z={}for p=1,o*v do z[p]=({5,3,3,7,5})[k(5)]end
local function aM(j,t)local x=t-j;return x==1 and 2 or x==-1 and 4 or x==o and 3 or 1 end
for c,p in ipairs(P)do
local j=c==1 and 4 or aM(p,P[c-1]);local t=c==#P and 2 or aM(p,P[c+1])
z[p]=(1<<(j-1))|(1<<(t-1))end
local S=0
for p=1,o*v do local n=k(4)-1;local ck=z[p];z[p]=bd(ck,n)end
for T,p in ipairs(P)do for n=0,3 do local j=z[p];local c=T;local cd=c==1 and 4 or aM(p,P[c-1]);local ce=c==#P and 2 or aM(p,P[c+1]);if bd(j,n)==(1<<(cd-1))|(1<<(ce-1))then S=S+n;break end end end
a.m,a.need,a.n=z,S,0
end
function w.pipes.lit(a)local o,v,ao,r,c=a.w,a.h,{},{},1
if a.m[1]&8~=0 then r[1]=1;ao[1]=true end
while c<=#r do
local p=r[c];c=c+1
for C=1,4 do if a.m[p]&(1<<(C-1))~=0 then
local f,e=(p-1)%o+aK[C],y((p-1)/o)+aL[C];local m=1+f+e*o
if f>=0 and f<o and e>=0 and e<v and not ao[m]and a.m[m]&(1<<((C+1)%4))~=0 then ao[m]=true;r[#r+1]=m end
end end
end
return ao,ao[o*v]and a.m[o*v]&2~=0
end
function w.pipes.draw(a,e)local ao=w.pipes.lit(a)local g=y(U(420/a.w,440/a.h));local ap=y(240-g*a.w/2)b.text(16,e,d(false,'Turns: ')..a.n..d(false,' · a master needs ')..a.need,448,18);e=e+32
b.ink(ap-16,e+g/2-5,16,11);b.ink(ap+g*a.w,e+g*(a.h-0.5)-5,16,11)for p=1,a.w*a.h do
local f,u=ap+(p-1)%a.w*g,e+y((p-1)/a.w)*g
b.box(f,u,g,g)local aC,ag,B=f+g/2,u+g/2,7
for C=1,4 do if a.m[p]&(1<<(C-1))~=0 then
local ab,aY=C==4 and f or C==2 and aC or aC-B,C==1 and u or C==3 and ag or ag-B
local aX,aV=C%2==0 and g/2 or B*2,C%2==1 and g/2 or B*2
b.ink(ab,aY,aX,aV);if not ao[p]then if C%2==0 then b.cut(ab,aY+3,aX,aV-6)else b.cut(ab+3,aY,aX-6,aV)end end
end end
if ao[p]then b.ink(aC-10,ag-10,20,20)else b.ink(aC-10,ag-10,20,20);b.cut(aC-7,ag-7,14,14)end
b.hit(f,u,g,g,G(function()a.m[p]=bd(a.m[p],1);a.n=a.n+1
local T,ah=w.pipes.lit(a)if ah then H(a.n<=a.need+3 and 3 or a.n<=a.need*2+4 and 2 or 1,d(false,'It runs! Somewhere in the house they gasped and thanked the wall.'))end
end),'piece')end
end
w.lathe={name={false,'An exact part'},how={false,'Take off what is over, down to size. The coarse tool takes much and unevenly, the fine one little and exactly. Nothing can be put back, and tools grow blunt.'}}
local bZ={{{false,'Scraper'},{false,'Cutter'},{false,'Sandpaper'}},{{false,'Big shears'},{false,'Scissors'},{false,'A blade'}},{{false,'Roughing tool'},{false,'Finishing tool'},{false,'Grinding'}},{{false,'Axe'},{false,'Plane'},{false,'Sandpaper'}}}
local bV={1,2,3,4,3,3,3,[19]=3,[21]=4}function w.lathe.new(a,E)a.over,a.size,a.n,a.max,a.a=26+k(22),40+k(50),0,9-E,bA()end
function w.lathe.draw(a,e)local m=M.current;local B=bZ[bV[m and m.craftId or 3]or 3]b.bold(16,e,d(false,'Wanted ')..a.size..d(false,' mm, now ')..a.size+a.over,448,22)
b.text(16,e+30,d(false,'Passes left: ')..a.max-a.n,448,18);e=e+66
local h,o=b.oy,40+a.over*1.7
b.ink(20,e+20,34,170);b.cut(26,e+30,8,150);b.ink(54,e+78,14,54)b.box(68,e+105-o,300,o*2);b.box(69,e+106-o,298,o*2-2)for c=0,7 do b.line(80+c*36,e+105-o,72+c*36,e+105+o)end
for c=0,18 do b.ink(68+c*16,e+64,9,2);b.ink(68+c*16,e+145,9,2)end
b.g:polyline({368,e+105-y(o)+h,386,e+85-y(o)+h,440,e+85-y(o)+h,440,e+105-y(o)+h,368,e+105-y(o)+h})b.text(372,e+52,d(false,'to'),60,16)e=e+226
if a.msg then b.text(16,e,a.msg,448,19,true)end
e=e+34
local bc=({3,2,1})[a.a]local ar={{9,3+bc},{4,bc-1>0 and bc-1 or 1},{1,0}}for c=1,3 do
local f=8+(c-1)*156
b.btn(f,e,152,92,'',G(function()local j,t=ar[c][1],ar[c][2];local bw=N(1,j-t+k(t*2+1)-1)a.over=a.over-bw;a.n=a.n+1;a.msg=d(false,'Taken off ')..bw..d(false,' mm')
if a.over<0 then
if a.over==-1 then H(1,d(false,'A millimetre too thin. They took the part, but made a face.'))else H(0,d(false,'Spoilt. The part was hung on the wall as an example.'))end
elseif a.over==0 then H(3,d(false,'Size for size. The foreman tried the gauge, took off his glasses and shook hands with the machine.'))elseif a.n>=a.max then H(a.over<=2 and 2 or a.over<=6 and 1 or 0,d(false,'The tool is blunt. Millimetres over: ')..a.over..'.')end
end))b.text(f+4,e+12,A(B[c]),144,16,true);b.bold(f+4,e+50,ar[c][2]==0 and'1'or N(1,ar[c][1]-ar[c][2])..'-'..ar[c][1]+ar[c][2],144,22,true)end
b.btn(8,e+106,464,58,d(false,'Hand it in as it is'),G(function()H(a.over<=1 and 3 or a.over<=3 and 2 or a.over<=8 and 1 or 0,d(false,'Handed in. Millimetres over: ')..a.over..'.')end))
end
local aq={1,5,10,25,50,100,200}local bm={{false,'A lady with a lapdog'},{false,'A boy with a note'},{false,'A sailor'},{false,'An old man who counts aloud'},{false,'A schoolmistress'}}
w.till={name={false,'The queue at the till'},how={false,'Give exact change, with as few coins as you can. Three people are waiting.'}}local function b8(n)local c=0;for p=#aq,1,-1 do c=c+n//aq[p];n=n%aq[p]end;return c end
local function aQ(n)return'$'..n//100 ..'.'..(n%100<10 and'0'or'')..n%100 end
function w.till.new(a,E)a.i,a.q,a.put,a.bad,a.more=1,{},{},0,0;for c=1,3 do local bb=E==1 and k(38)*5 or k(380);a.q[c]={bb,bb<=100 and(k(2)==1 and 100 or 200)or bb<=200 and 200 or 500,k(#bm)}end end
function w.till.draw(a,e)local r=a.q[a.i];local aa,n=0,#a.put
for T,c in ipairs(a.put)do aa=aa+aq[c]end
e=b.wrap(A(bm[r[3]])..'. '..d(false,'The bill is ')..aQ(r[1])..d(false,', given ')..aQ(r[2])..'.',e,444,26,2)+10
b.card(8,e,464,96);b.bold(20,e+10,d(false,'On the counter: ')..aQ(aa),440,22)
for c,p in ipairs(a.put)do if c<=14 then local f=34+(c-1)*31;local O=e+66;local h=b.oy;local D=9+p;local q={};for j=0,10 do q[#q+1]=K(f+math.cos(j*0.6283)*D);q[#q+1]=K(O+math.sin(j*0.6283)*D+h)end;b.g:polyline(q)end end
e=e+110
for c=1,#aq do local f=8+(c-1)%4*117;b.btn(f,e+y((c-1)/4)*78,112,70,c<6 and aq[c]..d(false,'c')or'$'..aq[c]//100,G(function()if#a.put<14 then a.put[#a.put+1]=c end end))end
b.btn(359,e+78,112,70,d(false,'Take back'),G(function()a.put[#a.put]=nil end))b.btn(8,e+166,464,66,d(false,'Give the change'),G(function()local S=r[2]-r[1]if aa~=S then a.bad=a.bad+1;a.note=d(false,'Last buyer: wrong, it should be ')..aQ(S)..'.'else a.more=a.more+n-b8(S);a.note=d(false,'The last buyer is content.')end
a.put={};a.i=a.i+1
if a.i>3 then a.i=3;H(a.bad==0 and(a.more<=1 and 3 or 2)or a.bad==1 and 1 or 0,a.bad==0 and d(false,'The queue melted away. Even the lapdog bowed.')or d(false,'You counted it together, aloud, with the whole shop.'))end
end))if a.note then b.text(16,e+246,a.note,448,17,true)end
end
w.ledger={name={false,'Find the mistake'},how={false,'One line is wrong. Find it and tap it. Three sheets, one miss is allowed.'}}
local function bG(a,E)a.r={}local bu=k(6)for c=1,6 do
local ay=E==1 and k(2)or k(3)local j,t=ay==3 and 2+k(E==3 and 17 or 8)or 10+k(E==1 and 60 or 400),ay==3 and 2+k(8)or 5+k(E==1 and 40 or 300)if ay==2 and t>j then j,t=t,j end
local g=ay==1 and j+t or ay==2 and j-t or j*t
if c==bu then g=g+({10,-10,1,-1,2})[k(5)]*(g>10 and 1 or 0)+(g<=10 and 1 or 0)end
a.r[c]={j,ay,t,g}end
a.bad=bu
end
function w.ledger.new(a,E)a.lv,a.i,a.miss=E,1,0;bG(a,E)end
function w.ledger.draw(a,e)b.text(16,e,d(false,'Sheet ')..a.i..d(false,' of 3 · misses ')..a.miss,448,19);e=e+34
b.box(8,e,464,420);b.line(70,e,70,e+420)for c,D in ipairs(a.r)do
local u=e+(c-1)*70
if c>1 then b.line(8,u,472,u)end
b.text(26,u+22,c,40,20);b.bold(90,u+18,D[1]..' '..({'+','-','x'})[D[2]]..' '..D[3]..' = '..D[4],370,26)b.hit(8,u,464,70,G(function()
if c==a.bad then
a.i=a.i+1
if a.i>3 then a.i=3;H(a.miss==0 and 3 or 2,d(false,'All the mistakes are found. One was so old that they wanted to keep it.'))else bG(a,a.lv)end
else a.miss=a.miss+1;b.err=d(false,'This one is right.');if a.miss>=2 then H(a.i>1 and 1 or 0,d(false,'You corrected what was right. Now there are two mistakes.'))end end
end),'line')end
end
local bR={{false,'Borscht'},{false,'Cutlet'},{false,'Pancakes'},{false,'Fish soup'},{false,'Goulash'},{false,'Porridge'},{false,'Pie'},{false,'Tea'},{false,'Jelly'}}local aS={{false,'Titles'},{false,'The chase'},{false,'The kiss'},{false,'The duel'},{false,'The wedding'},{false,'The train'},{false,'The storm'},{false,'Tears'},{false,'The end'}}
w.order={name={false,'Everything in order'},how={false,'Remember the order, then repeat it by heart.'}}function w.order.new(a,E)a.s,a.put={},{};local X={};while#a.s<3+E do local c=k(9);if not X[c]then X[c]=true;a.s[#a.s+1]=c end end end
function w.order.draw(a,e)local m=M.current;local aA=not a.gig and m and m.craftId==23 and aS or bR
if not a.go then
e=b.wrap(aA==aS and d(false,'The film tore. Join the pieces like this:')or d(false,'The waiter said it in one breath:'),e,444,26)+12
for c,p in ipairs(a.s)do b.bold(60,e+(c-1)*46,c..'. '..A(aA[p]),380,26)end
b.btn(8,600,464,70,d(false,'Got it'):gsub('<(.-)|(.-)>',b.person.sex==2 and'%2'or'%1')..'',G(function()a.go=1 end));return
end
b.text(16,e,d(false,'What was number ')..#a.put+1 ..'?',448,21);e=e+36
for c=1,#a.s do b.box(8+(c-1)*77,e,72,40);if a.put[c]then b.text(10+(c-1)*77,e+12,A(aA[a.put[c]]),68,14,true)end end
e=e+60
for p=1,9 do b.btn(8+(p-1)%3*156,e+y((p-1)/3)*92,152,84,A(aA[p]),G(function()a.put[#a.put+1]=p
if#a.put==#a.s then
local ah=0;for c=1,#a.s do if a.s[c]==a.put[c]then ah=ah+1 end end
local a9=#a.s-ah
H(a9==0 and 3 or a9<=2 and 1 or 0,a9==0 and d(false,'Word for word. Somebody at the third table wept with pleasure.')or aA==aS and d(false,'The wedding came before they met. The hall decided it was art.')or d(false,'The sailor was brought jelly. He ate it and asked for an explanation.'))
end
end))end
end
local aT={{false,'The cook'},{false,'The watchman'},{false,'The driver'},{false,'The seamstress'}}w.truth={name={false,'Testimonies'},how={false,'One is guilty. It is known how many told the truth. Find the guilty one.'}}
local function bi(a,au)local n=0;for c=1,4 do local g=a.s[c];local I;if g[1]==1 then I=au==g[2]elseif g[1]==2 then I=au~=g[2]else I=au==g[2]or au==g[3]end;if I then n=n+1 end end;return n end
l.truths=bi
function w.truth.new(a,E)for T=1,400 do
a.s={}for c=1,4 do local B=k(E==1 and 2 or 3);local j=k(4);local t=j%4+1;if B==2 and k(2)==1 then j=c end;a.s[c]={B,j,t}end
a.n=k(2)==1 and 1 or E==1 and 3 or k(3)local a4,au=0,0
for F=1,4 do if bi(a,F)==a.n then a4=a4+1;au=F end end
if a4==1 then a.who=au;break end
end
if not a.who then a.s={{1,2,3},{2,2,3},{2,3,4},{1,1,2}};a.n=2;a.who=1;for F=1,4 do if bi(a,F)==2 then a.who=F end end end
a.lives=2;a.loot=k(4)end
local bQ={{false,'the samovar'},{false,'the club\'s cash box'},{false,'a pedigree cock'},{false,'the Town Hall seal'}}function w.truth.draw(a,e)e=b.wrap(d(false,'Missing: ')..A(bQ[a.loot])..d(false,'. Told the truth: ')..a.n..d(false,' of 4.'),e,444,26,3)+14
for c=1,4 do
local g=a.s[c]b.card(8,e,464,92,G(function()if c==a.who then H(a.lives==2 and 3 or 2,d(false,'It all fits. The guilty one sighed and asked where you had been before.'))else a.lives=a.lives-1;if a.lives==0 then H(0,d(false,'The innocent one took offence for ever, and the guilty one brought you flowers.'))else b.err=d(false,'It does not fit. One answer is left.')end end
end))b.bold(20,e+12,A(aT[c]),430,20)local j,t=A(aT[g[2]]),A(aT[g[3]])b.text(20,e+48,g[1]==1 and d(false,'"Guilty: ')..b.lower(j)..d(false,'"')or g[1]==2 and(g[2]==c and d(false,'"It was not me"')or d(false,'"Certainly not: ')..b.lower(j)..d(false,'"'))or d(false,'"Either ')..b.lower(j)..d(false,' or ')..b.lower(t)..d(false,'"'),440,19)
e=e+100
end
b.text(16,e+4,d(false,'Tap the guilty one.'),448,18,true)end
w.field={name={false,'In one pass'},how={false,'Cover every square without stepping on any twice. Tap a neighbouring square. Tapping the last one takes a step back.'}}
function w.field.new(a,E)local o,v=5,E==1 and 4 or 5
local P
for T=1,80 do
local L=k(o*v);local X,R={[L]=true},{L}while true do
local h,a1={},9
for C=1,4 do
local f,e=(L-1)%o+aK[C],y((L-1)/o)+aL[C];local m=1+f+e*o
if f>=0 and f<o and e>=0 and e<v and not X[m]then
local n=0;for x=1,4 do local j,t=f+aK[x],e+aL[x];if j>=0 and j<o and t>=0 and t<v and not X[1+j+t*o]then n=n+1 end end
if n<a1 then a1,h=n,{m}elseif n==a1 then h[#h+1]=m end
end
end
if#h==0 then break end
L=h[k(#h)];X[L]=true;R[#R+1]=L
end
if#R>=o*v-5 and#R<=o*v-1 and(not P or#R<#P)then P=R elseif not P and#R==o*v then a.full=R end
end
P=P or a.full or{1,2,3,4,5,10,9,8,7,6};a.full=nil
a.w,a.h,a.p,a.all,a.back=o,v,{P[1]},#P,0
a.free={};for p=1,o*v do a.free[p]=0 end;for T,p in ipairs(P)do a.free[p]=1 end
a.best=P
end
function w.field.draw(a,e)local g=84;local ap=30;local a0=M.current and M.current.craftId==8
b.text(16,e,d(false,'Covered ')..#a.p..d(false,' of ')..a.all..d(false,' · steps back ')..a.back,448,18);e=e+30
local bf={};for c,p in ipairs(a.p)do bf[p]=c end
local h=b.oy
for p=1,a.w*a.h do
local f,u=ap+(p-1)%a.w*g,e+y((p-1)/a.w)*g
if a.free[p]==0 then
if a0 then b.g:polyline({f+14,u+64+h,f+30,u+34+h,f+48,u+26+h,f+70,u+64+h,f+14,u+64+h});b.line(f+48,u+26,f+44,u+62)else b.box(f+16,u+22,52,46);b.g:polyline({f+10,u+24+h,f+42,u+6+h,f+74,u+24+h});b.ink(f+36,u+46,12,22)end
else
b.box(f,u,g,g)if bf[p]then for c=1,6 do b.ink(f+6,u+c*12-2,g-12,2)end elseif a0 then for c=0,5 do local j,t=f+14+c%3*24,u+24+y(c/3)*32;b.line(j,t,j,t+14);b.line(j,t+4,j-5,t-2);b.line(j,t+4,j+5,t-2)end
else for c=0,4 do b.line(f+14+c*13,u+30+c*17%29,f+22+c*13,u+34+c*17%29)end end
b.hit(f,u,g,g,G(function()local a7=a.p[#a.p]if#a.p>1 and(p==a.p[#a.p-1]or p==a7)then a.p[#a.p]=nil;a.back=a.back+1;return end
if bf[p]then return end
local b6,b7=af((p-1)%a.w-(a7-1)%a.w),af(y((p-1)/a.w)-y((a7-1)/a.w))if b6+b7~=1 then b.err=d(false,'Only to the next square.');return end
a.p[#a.p+1]=p
if#a.p==a.all then H(a.back<=1 and 3 or a.back<=8 and 2 or 1,a0 and d(false,'The field lies as if combed. The rooks came to check and approved.')or d(false,'The block is done, and no dog was met twice.'))end
end),'cell')end
end
local L=a.p[#a.p];local f,u=ap+(L-1)%a.w*g,e+y((L-1)/a.w)*g
b.cut(f+24,u+16,36,54);b.box(f+24,u+16,36,54);s.drawMan(f+42,u+30,b.ink,2)b.btn(8,e+a.h*g+14,464,54,d(false,'Leave it at that'),G(function()H(a.all-#a.p<=2 and 1 or 0,d(false,'Squares left: ')..a.all-#a.p..'. '..d(false,'Tomorrow they will say it was meant so.'))end))
end
w.tune={name={false,'A melody'},how={false,'Look at the notes and remember how high they stand. Then they are hidden and you play them on five keys. Three phrases.'}}
local function bC(n)local r,c={},k(5);for p=1,n do r[p]=c;local g=k(3)==1 and 2 or 1;c=c+(k(2)==1 and g or-g);if c<1 then c=1+g elseif c>5 then c=5-g end end;return r end
function w.tune.new(a,E)a.n,a.i,a.bad,a.put,a.look=3+E,1,0,{},1;a.q=bC(a.n)end
function w.tune.draw(a,e)b.text(16,e,d(false,'Phrase ')..a.i..d(false,' of 3 · mistakes ')..a.bad,448,18)b.card(8,e+28,464,190)for c=0,4 do b.ink(22,e+70+c*24,436,1)end
local aw=a.look and a.q or a.put
for c,I in ipairs(aw)do
local f,ax=20+(c-0.5)*436/#a.q,e+70+(5-I)*24
for r=-7,7 do local o=K((1-(r/8)^2)^0.5*10);b.ink(f-o+y(-r/3),ax+r,o*2,1)end
b.ink(f+9,ax-42,2,42);if c%3==0 then b.line(f+10,ax-42,f+20,ax-28);b.line(f+10,ax-41,f+20,ax-27)end
end
if a.look then
b.wrap(d(false,'Remember where the tune goes: up, down, over a step.'),e+236,444,27)
b.btn(8,e+330,464,74,d(false,'I have it, I play'),G(function()a.look=nil end));return
end
b.text(16,e+228,a.note or d(false,'Play: low notes on the left, high on the right.'),448,18)for c=1,5 do local f=8+(c-1)*93
b.box(f,e+260,90,190);b.box(f+1,e+261,88,188);if c>1 then b.ink(f-24,e+260,45,104)end
b.hit(f,e+260,90,190,G(function()local n=#a.put+1
if a.q[n]==c then a.put[n]=c;a.note=nil else a.bad=a.bad+1;a.note=d(false,'Off key! The note should be ')..(a.q[n]>c and d(false,'higher.')or d(false,'lower.'))end
if#a.put==#a.q then
if a.i==3 then H(a.bad==0 and 3 or a.bad<=2 and 2 or a.bad<=5 and 1 or 0,a.bad<=2 and d(false,'The last note still hangs under the ceiling and listeners stand in the doorway.')or d(false,'The melody did not know itself at once. But it did.'))
else a.i,a.put,a.look,a.q=a.i+1,{},1,bC(a.n)end
end
end),d(false,'key ')..c)end
end
w.quiz={name={false,'Curious people'},how={false,'You are asked about the towns and things of this world. The map knows the answers. Three questions.'}}
local function bs()local aw,B,h={},s.Cities(),{}for c,a in ipairs(B)do if not a.ghost then aw[#aw+1]=c end end
local function at(ah)for T=1,60 do local c=aw[k(#aw)];local X;for T,f in ipairs(h)do if f==c then X=true end end;if not X and(not ah or ah(B[c]))then return c end end end
local a6=k(4)if a6==1 then
for c=1,3 do h[c]=at()end
if#h==3 then local t=1;for c=2,3 do if B[h[c]].pop>B[h[t]].pop then t=c end end;return{d(false,'Which of these towns is the largest?'),s.title(B[h[1]]),s.title(B[h[2]]),s.title(B[h[3]]),r=t}end
elseif a6==2 then
local n=s.country(b.hero);local _=s.Countries();n=k(2)==1 and n or _[k(b.nations)]h[1]=n.cap;h[2],h[3]=at(),at()if h[2]and h[3]then local g=k(3);local ak={s.title(B[h[2]]),s.title(B[h[3]])};table.insert(ak,g,s.title(B[h[1]]));return{d(false,'What is the capital of ')..s.title(n)..'?',ak[1],ak[2],ak[3],r=g}end
elseif a6==3 then
local j=at(function(a)return a.now>0 and a.items[1]end)if j then local F=B[j].items[1];h[1]=j;h[2]=at(function(a)for T,f in ipairs(a.items)do if f==F then return false end end return true end);h[3]=at(function(a)for T,f in ipairs(a.items)do if f==F then return false end end return true end)
if h[2]and h[3]then local g=k(3);local ak={s.title(B[h[2]]),s.title(B[h[3]])};table.insert(ak,g,s.title(B[j]));return{d(false,'Where do they make: ')..b.lower(s.goods(F))..'?',ak[1],ak[2],ak[3],r=g}end end
end
local f,e=s.xy(b.hero);local function aP(c)local j,t=s.xy(s.cityHex(c));return(j-f)^2+(t-e)^2 end
h={};for c=1,3 do h[c]=at(function(a)return a.cells[1]~=b.hero end)end
if#h<3 then return{d(false,'How many days are in a leap year?'),'365','366','367',r=2}end
local t=1;for c=2,3 do if aP(h[c])<aP(h[t])then t=c end end
return{d(false,'Which town is nearest to this place?'),s.title(B[h[1]]),s.title(B[h[2]]),s.title(B[h[3]]),r=t}
end
function w.quiz.new(a)a.i,a.ok,a.q=1,0,bs()end
function w.quiz.draw(a,e)local b1={{false,'A lady with a guidebook'},{false,'A boy who writes everything down'},{false,'An old man with a stick, he knows the answer'}}
e=b.wrap(A(b1[a.i])..':',e,444,26)+4
e=b.wrap('«'..a.q[1]..'»',e,444,30)+14
for c=1,3 do b.btn(8,e+(c-1)*78,464,68,a.q[c+1],G(function()if c==a.q.r then a.ok=a.ok+1;a.note=d(false,'Right.')else a.note=d(false,'No: ')..a.q[a.q.r+1]..'.'end
a.i=a.i+1
if a.i>3 then a.i=3;H(a.ok,a.ok==3 and d(false,'They asked you to say it all again, slower: they are taking notes.')or a.ok>0 and d(false,'The old man corrected you, but nodded.')or d(false,'The old man with the stick finished the tour.'))else a.q=bs()end
end))end
b.text(16,e+246,(a.note or'')..d(false,' Right: ')..a.ok,448,19)end
w.seek={name={false,'The search'},how={false,'What you were sent for lies somewhere on the plot. Every try shows how many steps it is to the goal: up, down and sideways, never across.'}}
function w.seek.new(a,E)a.w=5+(E>1 and 1 or 0);a.x,a.y,a.t,a.left,a.n=k(a.w),k(a.w),{},6-y(E/3),0 end
function w.seek.draw(a,e)local g=y(440/a.w);local ap=240-y(g*a.w/2)b.text(16,e,d(false,'Tries left: ')..a.left,448,20)for t=1,a.w do for j=1,a.w do
local f,u=ap+(j-1)*g,e+30+(t-1)*g;local c=j*10+t;local I=a.t[c]b.box(f+2,u+2,g-4,g-4)if I then b.bold(f,u+y(g/2)-14,tostring(I),g,26,true)else local D=(j*7+t*13)%4;b.line(f+14+D*4,u+g-18,f+18+D*4,u+g-28);b.line(f+22+D*4,u+g-18,f+20+D*4,u+g-26);if D==1 then b.line(f+g-26,u+18,f+g-14,u+18)end end
if not I then b.hit(f,u,g,g,G(function()local C=af(j-a.x)+af(t-a.y);a.t[c]=C;a.n=a.n+1;a.left=a.left-1
if C==0 then H(a.n<=3 and 3 or a.left>=1 and 2 or 1,d(false,'Here it is. It lay and kept silent, as always.'))elseif a.left<=0 then H(0,d(false,'Evening. It was where you had your lunch.'))end
end),j..':'..t)end
end end
end
function l.gig(c,F)if l.cur and not l.cur.stars then b.err=d(false,'First finish what you began.');b.screen='hands';return false end
local a={k=c,gig=F,day=Q()}l.cur=a;w[c].new(a,F.lv or 1);b.screen='hands'
return true
end
function l.start(c)local m=M.current
c=c or l.pick(m)if not c or l.cur and not l.cur.stars then return false end
local a={k=c}l.cur=a;w[c].new(a,bA());l.last=Q();l.next=Q()+14+k(14)b.screen='hands'return true
end
function l.ready()local m=M.current;return m and l.kind(m)and s.S(b.hero)==m.cid and Q()-l.last>=7 end
function l.take()if l.cur and not l.cur.stars then b.screen='hands';return true end
if not l.ready()then b.err=d(false,'A hard task is given once a week. The next one in days: ')..N(1,7-(Q()-l.last))..'.';return false end
if b.person.energy<20 then b.err=d(false,'Your hands do not obey: you need 20 energy.');return false end
return J.tx(function()b.person.energy=b.person.energy-8;return l.start()end)end
local function aO()local a=l.cur
if not a then b.screen=s.S(b.hero)and'place'or'map';return end
local F=w[a.k]b.header(A(F.name),a.gig and b.Gigs.title(a)or M.current and M.current.posTitle or nil)if a.stars then
local h=b.oy
for c=1,3 do
local f,e,q=150+(c-1)*90,130,{}for j=0,10 do local D=j%2==0 and 34 or 14;q[#q+1]=K(f+math.sin(j*0.62832)*D);q[#q+1]=K(e-math.cos(j*0.62832)*D+h)end
b.g:polyline(q);if c<=a.stars then
for r=-33,29,2 do
local av={}for x=1,#q-2,2 do local br,aU,b3,bt=q[x],q[x+1]-h-e,q[x+2],q[x+3]-h-e;if(aU<=r)~=(bt<=r)then av[#av+1]=br+(b3-br)*(r-aU)/(bt-aU)end end
table.sort(av);for x=1,#av-1,2 do b.ink(av[x],e+r-1,av[x+1]-av[x],2)end
end
end
end
local e=b.wrap(a.text,196,444,28,6)+12
b.wrap(a.gain,e,444,24,4)b.btn(8,560,464,70,d(false,'Go on'),function()local bx=a.gig;l.cur=nil;if bx then b.Gigs.leave(bx)elseif b.Runs and b.Runs.cur and b.Runs.cur.at then b.screen='run'elseif l.back=='week'then l.back=nil;ae.close()else b.screen='jobs'end end)
return
end
if not a.seenHow then
b.wrap(A(F.how),96,444,28)b.btn(8,540,464,70,d(false,'Begin'),G(function()a.seenHow=1 end))if a.gig and not a.gig.dark then b.btn(8,618,464,56,d(false,'Do it like everybody, no game'),G(function()H(1,d(false,'Done without shine, but done. Your back confirms it.'))end))end
return
end
if a.book then return b4(a)end
F.draw(a,72)end
l.drawing=aO
ae.add({hand_call={t={false,'A hard task'},x={'{n}','{n}'},o={{{false,'Do it yourself'},function(T,j)l.start(j.k);l.back='week';return d(false,'You rolled up your sleeves.')end,{'',''}},
{{false,'Leave it to another'},{stress=-3},{false,'Somebody else managed. Now he tells it at lunch, each time with new details.'}}}}})local aI={tune={false,'You play in an hour and the notes have just come. Wet.'},quiz={false,'A party of visitors looks at you and raises its hands.'},seek={false,'The plot is large and the day is short. Search with wit.'},
cut={false,'A patient was brought in. There is one surgeon, and it is you.'},dx={false,'A patient has sat in the corridor for two hours and nobody can tell what is wrong.'},scale={false,'The prescription is tricky, the chemist is on leave, the patient waits.'},
pipes={false,'There is a break somewhere, half the house is cut off. There is a plan, but a kettle stood on it.'},lathe={false,'One part is needed, but an exact one. There is also one blank.'},till={false,'The cashier is ill, the queue is not.'},
ledger={false,'Three sheets on the desk, and something is wrong in each. They are due by evening.'},order={false,'Rush hour, everybody talks at once, no time to write.'},truth={false,'Four people say four things, and all have honest eyes.'},field={false,'Everything must be covered before dark without a wasted step.'}}
local bY={tune={false,'That melody is whistled under your window. Almost right.'},quiz={false,'A postcard came from another town: "We checked. All as you said."'},seek={false,'Your find stands under glass. Your name is smaller than the inventory number.'},
cut={false,'A man with a stick stands under the window. You sewed him up. He brought a fish and the scar, to show.'},dx={false,'A former patient met you in the street and breathed deep and clear for all to see.'},scale={false,'The old lady your powder helped now treats her neighbour, the cat and rheumatism with it.'},
pipes={false,'The tenants of the house you repaired named a tap after you. It does not drip.'},lathe={false,'Your piece was brought back. Not broken: they want another just like it, for the son.'},till={false,'The lady with the lapdog found you to say it was right to the cent, and she counted twice.'},
ledger={false,'The audit looked for a mistake for three days and found none. The auditor was hurt and shook your hand.'},order={false,'The guests still retell that evening. Each time you grow taller in it.'},truth={false,'The one you cleared sent a postcard. "Out walking. Thank you."'},field={false,'People came from the next district to see your work. They stood in silence, then asked to see it again.'}}
ae.add({hand_thanks={t={false,'You are remembered'},x={'{n}','{n}'},o={{{false,'Sit together'},{mood=12,stress=-10,fame=2},{false,'The tea went cold twice.'}},{{false,'Ask to put in a good word'},{trust=4,rec=1},{false,'They put in a word. A long one, on two sheets.'}}}},
hand_claim={t={false,'A complaint'},x={false,'The boss lays a letter on the desk. It is about your work, with details and a blot.'},o={{{false,'Redo it at your own cost'},{cash=-8,energy=-15,trust=3,skl=2},{false,'You redid it. The same person wrote the next complaint about the weather.'}},
{{false,'Explain that such things happen'},{stress=8,fine=10},{false,'The boss agreed that it happens and docked you for it.'}}}}})local function cl(q)for c=#l.log,1,-1 do local x=l.log[c]
if Q()>=x.d and q.alive and not b.noEvents and not ae.q[1]and(x.s==3 or M.current)then table.remove(l.log,c);ae.push(x.s==3 and'hand_thanks'or'hand_claim',{n=A(bY[x.k])});break end
end
local m=M.current
if not(l.cur and l.cur.gig)and(not m or l.cur and Q()-l.last>13)then l.cur=nil end
if not q.alive or b.noEvents or not m or Q()<l.next or ae.q[1]or not l.ready()or(m.weeksWorked or 0)<1 or(q.illness or 0)>1 or b.Trip and b.Trip.away()or l.cur then return end
local c=l.pick(m)if c and ae.push('hand_call',{k=c,n=A(aI[c])})then l.next=Q()+28+k(21)end
end
J.reg('hands',{reset=function()l.cur,l.next,l.last,l.n,l.three,l.back,l.log=nil,10,-9,0,0,nil,{}end,week_end=cl,extra=function()return{c=l.cur,n=l.next,l=l.last,k=l.n,t=l.three,g=l.log}end,setExtra=function(f)l.cur,l.next,l.last,l.n,l.three,l.log=f.c,f.n or Q()+5,f.l or-9,f.k or 0,f.t or 0,f.g or{}end,
deal_cards=function(ac)if l.cur and not l.cur.stars then ac[#ac+1]={d(false,'Finish: ')..A(w[l.cur.k].name),b.go('hands')}elseif l.ready()then ac[#ac+1]={d(false,'Take a hard task at work'),l.take}end end,
screens={hands=aO},})
end
