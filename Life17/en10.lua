local B=L17
do
local b=B.V
local E,P,G,I,Q,al=B.math.fl,B.math.min,B.math.max,B.math.round,B.math.clamp,B.math.abs
local c=b.L
local v,X,Y,L,co=b.World,b.Hero,b.Scene,b.Jobs,b.Transit
local r=Y.dice
local function C(J)return c(J[1],J[2])end
local function A()return b.elapsed or 0 end
local g={cur=nil,km=0,n=0,best=0}b.Runs=g
local cd={[32]='lorry',[33]='bus',[35]='train',[36]='train',[60]='plane'}local aH={[12]={false,'a patient in a village, the roads are washed out'},[15]={false,'they saw something the telephone does not believe'},[17]={false,'a village sits without light'},[18]={false,'a village sits without water'},[24]={false,'something is missing and all point at each other'},[6]={false,'a tractor stopped in mid-field'},[14]={false,'two brothers divide one cow'}}
local cf={call={false,'The tools are whole'},lorry={false,'Load'},bus={false,'Happy riders'},train={false,'The train is whole'},plane={false,'Happy riders'}}local aV={{false,'flour'},{false,'bricks'},{false,'crockery'},{false,'apples'},{false,'a grand piano'},{false,'glass'},{false,'mail'},{false,'furniture'}}
local aY={{false,'clear'},{false,'rain'},{false,'fog'},{false,'snow'},{false,'ice'}}local ac={NAME=aY,SLOW={1,1.1,1.15,1.3,1.2},ADD={0,4,6,8,11},FAST={1.4,2.3,2.7,2.9,3.8}}b.Sky=ac
function ac.make(N)local aq,a0,l={},0,1
for p=1,#N do
if a0==0 then
local u,O,by=b.heat(N[p]),r(10),l
if O<=4 then l=1 elseif u<=-4 then l=O<=8 and 4 or O==9 and 5 or 3 elseif u<=2 then l=O<=7 and 5 or O<=9 and 4 or 3 else l=O<=8 and 2 or 3 end
if l==by and l>1 then l=1 end
a0=(l==1 and 2 or 1)+r(3)end
aq[p]=l;a0=a0-1
end
return aq
end
function ac.ahead(br,p)local l,q=br[p]or 1,0
while br[p+q]==l do q=q+1 end
local bZ=br[p+q]return C(aY[l])..c(false,', squares: ')..G(1,q)..(bZ and c(false,', then ')..C(aY[bZ])or c(false,', to the very end'))end
function ac.paint(l,cT,aU)
if l==1 or b.dry then return end
local d=0
for e=cT+14,aU-16,l==3 and 22 or 40 do
d=d+1
for f=14+d*23%46,466,l==3 and 116 or 58 do
if l==2 then b.line(f,e,f-6,e+13)elseif l==3 then b.line(f,e,P(474,f+70),e)elseif l==4 then b.line(f-4,e,f+4,e);b.line(f,e-4,f,e+4)else b.line(f-5,e+3,f,e-4);b.line(f,e-4,f+5,e+3);b.line(f+5,e+3,f-5,e+3)end
end
end
end
function g.mode()local n=L.current;return n and(cd[n.roleId]or aH[n.craftId]and(n.tier or 1)>=2 and'call')end
function g.away()return g.cur~=nil and g.cur.at~=nil and v.S(b.hero)==g.cur.to end
function g.grade()return 1+P(3,E(g.n/6))end
local function b7(bf,y)
local u,ap=v.Cities()[bf],{}if y=='plane'then
local bB,aU=v.xy(u.cells[1])for aP,a in ipairs(v.Cities())do if aP~=bf and not a.ghost and(a.air or a.class>=3)then
local b8,b9=v.xy(a.cells[1]);local x=G(al(bB-b8),al(aU-b9));local N={}for d=0,x do N[d+1]=1+I(bB+(b8-bB)*d/x)+I(aU+(b9-aU)*d/x)*b.cols end
if x>=4 then ap[#ap+1]={aP,x,N}end
end end
else
local ao,s,d,aO={},{},1,{}for V,a in ipairs(u.cells)do ao[a]=0;aO[a]=0;s[#s+1]=a end
if u.stop and not ao[u.stop]then ao[u.stop]=0;aO[u.stop]=0;s[#s+1]=u.stop end
local b4={[bf]=true}while d<=#s do
local p=s[d];d=d+1
local j=v.S(p)if j and not b4[j]and not v.Cities()[j].ghost and(y~='train'or v.Cities()[j].station)then
b4[j]=true
local N,o={},p
while o and o~=0 do table.insert(N,1,o);o=ao[o]end
if#N>=3 then ap[#ap+1]={j,#N-1,N}end
end
if aO[p]<60 then for x=1,6 do
local n=v.near(p,x)if n and not ao[n]and(y=='train'and v.railed(p,n)or y~='train'and v.road(p,n))then ao[n]=p;aO[n]=aO[p]+1;s[#s+1]=n end
end end
end
end
table.sort(ap,function(o,F)if o[2]~=F[2]then return o[2]<F[2]end;return o[1]<F[1]end)
return ap
end
g.ways=b7
local function cH(y)local au=b.year>=1955;return y=='plane'and 0.14 or y=='train'and(au and 0.3 or 0.42)or au and 0.42 or 0.65 end
function g.offers()local n,y=L.current,g.mode()if not y then return{}end
local aE=n.cid..':'..A()..':'..y..g.n
if g.day and g.day.k==aE then return g.day.l end
local aa,aq=b7(n.cid,y),{}local ct=y=='call'and 9 or({14,22,34,99})[g.grade()]*(y=='plane'and 2 or 1)while#aa>2 and aa[#aa][2]>ct do aa[#aa]=nil end
for d=1,P(3,#aa)do
local o,F=E((d-1)*#aa/P(3,#aa))+1,E(d*#aa/P(3,#aa))
local l=aa[o+b.roll(n.cid*7+d,A()+g.n,F-o+1)-1]local w=G(1,I(l[2]*cH(y)))aq[d]={to=l[1],d=l[2],path=l[3],h=w,pay=G(3,I(n.weeklyPay*((y=='call'and 0.06 or 0.1)+w*0.016))),g=b.roll(n.cid+d,A()+5,#aV)}end
g.day={k=aE,l=aq}return aq
end
local function a2(a)local o,F=a.path,a.n
local ao,b6=E((a.i-1)*(#o-1)/F)+1,E(a.i*(#o-1)/F)+1
local j={a=ao,b=b6,hill=0,wood=0,water=0}for d=ao+1,b6 do
local w=o[d]if w<=b.totalHex and w>=1 then
if v.W(w)then j.water=j.water+1 elseif v.T(w)==3 then j.hill=j.hill+1 elseif v.B(w)==1 then j.wood=j.wood+1 end
if d>1 and v.stream(o[d-1],w)then j.river=true end
local u=v.S(w);if u and d<#o and u~=a.h and u~=a.to and not v.Cities()[u].ghost then j.town=u end
end
end
j.night=(a.clock%24)>=21 or a.clock%24<5
return j
end
local function bz(a)if a.q then a.sky=a.sky or ac.make(a.path);a.wx=a.sky[a.i]or 1;return end
local w=a.path[P(#a.path,E((a.i-0.5)*#a.path/a.n)+1)]local O=r(10)a.wx=O<=5 and 1 or b.heat(w)<=0 and 4 or O<=8 and 2 or 3
if a.m=='plane'then a.wind={r(5)-3,r(5)-3,r(5)-3}end
end
local function bv(a)if not a.q then return end
a.sky=ac.make(a.path)local W,as=a.hrs*60/a.n,0
for p=1,a.n do as=as+W*ac.SLOW[a.sky[p]]end
a.plan,a.t0,a.used=I(as*0.94+4),a.clock,0
end
function g.spare(a)local W,as=a.hrs*60/a.n,0
for p=a.i,a.over and 0 or a.n do as=as+W*ac.SLOW[a.sky[p]or 1]end
return I(a.plan-a.used-as)end
local function aF(a,u)a.late=a.late+u;a.used=a.used+u;a.clock=a.clock+u/60 end
g.lose=aF
function g.start(t)local n,m=L.current,b.person
if g.cur then return false end
if g.mode()=='call'and A()<(g.rest or 0)then b.err=c(false,'The next call comes in days: ')..g.rest-A()..'.';return false end
if v.S(b.hero)~=n.cid then b.err=c(false,'A run begins in the town of your job.');return false end
if m.energy<45 then b.err=c(false,'The tired are not let drive: you need 45 energy.');return false end
if(m.illness or 0)>0 or m.inj then b.err=c(false,'The doctor did not let you go.');return false end
if n.lastShiftDay==A()or(b.hour or 8)>12 then b.err=c(false,'Too late today. Runs leave in the morning.');return false end
return B.tx(function()local a={m=g.mode(),h=n.cid,to=t.to,path=t.path,d=t.d,hrs=t.h,pay=t.pay,g=t.g,n=#t.path-1,i=1,clock=b.hour,late=0,load=100,fuel=100,z=0,st=60,used=0}
local bU=a.m=='call'and Q(I(t.d/2),2,4)or Q(I(t.d/3),3,6)if a.m=='plane'then a.n=bU else a.q=P(1,bU/a.n)end
if a.m=='call'then g.rest=A()+10;a.todo=1 end
if a.m=='bus'then a.pax=8+r(14)elseif a.m=='plane'then a.pax=4+r(b.year<1950 and 8 or 40)end
g.cur=a;n.lastShiftDay=A();bv(a);bz(a);b.screen='run'return true
end)end
local aJ={call={{{false,'The footbridge is gone. An old man on the far bank shows where not to drown.'},{{false,'Ford it where he points'},{t=10,l=-8,m=5},{false,'You did not drown. The old man took off his cap: he had not been sure.'}},{{false,'Go round'},{t=45,z=5},{false,'The detour was drawn by someone who never drove it.'}}},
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
},}g.EV=aJ
g.EV=aJ
local cn={call={{false,'You sank to the axles. A horse named Minister pulled you out.'},{false,'The silencer fell off. Now they hear you coming.'},{false,'A flat tyre by the graveyard. The keeper lent a pump.'}},
lorry={{false,'A puncture. The spare is sad too, but it holds.'},{false,'The pit was deeper than the puddle promised.'},{false,'You skidded, spun and stopped straight. The load disagrees.'}},
bus={{false,'A flat tyre. The riders got out to give advice.'},{false,'A sharp stop. A bag of eggs travelled the whole bus.'},{false,'The radiator boiled. Hot water was offered to all.'}},
train={{false,'The wheels slipped. You put down sand and went on.'},{false,'The coupling jerked. The second carriage now knows it is second.'},{false,'A branch on the line. The whole crew sawed it.'}},
plane={{false,'An air pocket. The tea went up, and so did the hats.'},{false,'Ice on the edge of the wing. The plane grew heavy and silent.'},{false,'Rough air. The passengers made friends.'}},
}local function bj(a,T)local m=b.person
a.late=a.late+(T.t or 0);a.load=Q(a.load+(T.l or 0),0,100);a.z=a.z+(T.z or 0);a.fuel=Q(a.fuel+(T.fu or 0),0,100)a.used=a.used+G(0,T.t or 0);a.clock=a.clock+(T.t or 0)/60
m.cash=m.cash+(T.c or 0);m.mood=Q((m.mood or 60)+(T.m or 0),0,100)
if T.f and b.Politics then b.Politics.addFame(a.h,T.f)end
if T.k then X.gainCraft(m,L.current and L.current.craftId or 19,T.k)end
if T.r and r(100)<=T.r then g.crash(a)end
end
function g.crash(a)local m=b.person
a.load=G(0,a.load-35);a.late=a.late+50;a.used=a.used+50
if r(100)<=(a.m=='plane'and 12 or 5)then
b.Body.die('crash',a.m=='plane'and c(false,'The last thing the radio man wrote down: "I see the ground. It is beautiful."')or c(false,'It was not far to the town. Others delivered the load.'))
g.cur=nil;return
end
a.msg=(a.msg or'')..' '..(b.Body.hurt(m,({'ribs','arm','head','cut'})[r(4)],c(false,'An accident on the run.'))or'')end
function g.risk(a,d)local j,n=a2(a),L.current
local O
if a.m=='plane'then O=d==1 and 3+j.hill*5+(a.wx==3 and 10 or 0)or d==2 and(a.wx==1 and 4 or a.wx==4 and 20 or 12)or 4+(a.wx==2 and 5 or 0)
else
local b1=a.m=='train'and 0.5 or 1
O=5+j.hill*4+(j.river and 2 or 0)+(j.night and 5 or 0)+(ac.ADD[a.wx]+(a.wx==5 and(j.hill>0 or j.river)and 8 or 0))*b1
O=O*({0.35,1,1.4+(ac.FAST[a.wx]-1.4)*b1})[d]end
O=O*(1+G(0,a.z-40)/50)*(1.15-X.craftLevel(b.person,n and n.craftId or 19)/160)
return Q(I(O*(a.q or 1)),1,85)end
function g.here(a)if not a.q then return a2(a).town end
local w=a.path[a.i];local u=w and w>=1 and w<=b.totalHex and v.S(w)return u and u~=a.h and u~=a.to and not v.Cities()[u].ghost and u or nil
end
function g.minutes(a,d)local W=a.hrs*60/a.n
if a.q then return W*({1.3,1,0.74})[d]*ac.SLOW[a.wx or 1]*(a.m=='train'and a.st<15 and 1.4 or 1)end
if a.m=='plane'then return I(W*(1-a.wind[d]*0.1))end
return I(W*({1.25,1,0.8})[d]*(a.m=='train'and a.st<15 and 1.4 or 1))end
function g.go(d)local a=g.cur
if not a or a.ev or a.fin then return false end
if a.broken then b.err=c(false,'First mend the vehicle.');return false end
return B.tx(function()local j,m=a2(a),b.person
local s=a.q or 1;a.sp=d
local y,cJ=g.minutes(a,d),g.risk(a,d)a.msg=nil
a.late=a.late+y-(a.q and a.hrs*60/a.n*1.04 or I(a.hrs*60/a.n*1.04));a.used=a.used+y;a.clock=a.clock+y/60
a.z=a.z+(a.m=='plane'and 5 or({6,7,10})[d]*s)+(j.night and 5*s or 0)if a.m=='plane'then a.fuel=a.fuel-I(86/a.n*(1-a.wind[d]*0.1)*(d==3 and 1.12 or 1))
elseif a.m=='train'and b.year<1956 then
a.st=a.st-({10,18,30})[d]*s-P(12,j.hill*5*s)if a.st<=0 then a.st=35;a.late=a.late+30;a.used=a.used+30;a.msg=c(false,'The steam fell and the train stopped. It took half an hour to raise it.')end
else a.fuel=a.fuel-(a.q and 92/a.n*({0.8,0.95,1.15})[d]or I(80/a.n*({0.85,1,1.4})[d]))end
if a.fuel<=0 then
a.fuel=25
if a.m=='plane'then a.late=a.late+90;a.load=G(0,a.load-40);a.used=a.used+90;a.msg=c(false,'The tanks are dry. You landed in a pasture between two haystacks. Petrol came by cart.')
else a.late=a.late+40;a.used=a.used+40;a.msg=c(false,'Out of petrol. Forty minutes on foot with a can to a village and back.')end
end
if r(100)<=cJ then
local ar=r(3)if a.q and a.m~='train'and b.Fix and a.i<a.n and r(100)<=55 then b.Fix.breakdown(a)else
a.msg=(a.msg and a.msg..' 'or'')..C(cn[a.m][ar])aF(a,12+r(18));a.load=G(0,a.load-5-r(14))if r(100)<=7 then g.crash(a)end
end
end
if not m.alive then return true end
if a.m=='bus'and j.town and not a.q then local q=r(9)-4;a.pax=Q(a.pax+q,2,40)end
if a.q and a.m=='bus'and g.here(a)and a.stop~=a.i and not(a.i>1 and v.S(a.path[a.i+1])==v.S(a.path[a.i]))then
a.load=G(0,a.load-12);a.msg=(a.msg and a.msg..' 'or'')..c(false,'You passed the stop. Three wanted to get off and now tell everyone so.')
end
a.i=a.i+1
if a.i>a.n then
a.i=a.n;a.over=1
if a.m=='train'then a.fin={w=r(3),s=r(3),wx=a.wx}elseif a.m=='plane'then a.fin={w=r(4),g=1}else g.arrive()end
return true
end
bz(a)local u=a.q and g.here(a)if u and u~=a.seen then a.seen=u;a.msg=(a.msg and a.msg..' 'or'')..c(false,'You drove into ')..v.title(v.Cities()[u])..(a.m=='train'and'.'or c(false,'. There is a filling station here.'))end
if not a.broken and r(100)<=55*s then
local aa=#aJ[a.m];local H=r(aa);if H==a.last then H=H%aa+1 end
a.ev=H;a.last=H
end
return true
end)end
function g.halt()local a=g.cur
if not a or a.ev or a.fin then return false end
local u=a.q and g.here(a)if a.z<10 and not(u and a.m=='bus'and a.stop~=a.i)then b.err=c(false,'You are not tired yet, and nobody gets off here.');return false end
return B.tx(function()a.z=G(0,a.z-22);bj(a,{t=u and a.m=='bus'and 8 or 15})a.msg=c(false,'You stood a while. Your legs remembered what they are for.')if u and a.m=='bus'and a.stop~=a.i then local aq,bX=r(5),r(6);a.stop=a.i;a.pax=Q(a.pax-aq+bX,2,40);a.load=P(100,a.load+6);a.msg=c(false,'A stop. Got off: ')..aq..c(false,', got on: ')..bX..'.'end
return true
end)end
function g.fill()local a=g.cur
if not g.here(a)then b.err=c(false,'Petrol is sold only in towns. Drive on to the next one.');return false end
if a.fuel>92 then b.err=c(false,'The tank is full.');return false end
if b.person.cash<2 then b.err=c(false,'You need $2.');return false end
return B.tx(function()b.person.cash=b.person.cash-2;a.fuel=100;bj(a,{t=8});a.msg=c(false,'A full tank. The man wiped the windscreen and asked how things are where you come from.');return true end)
end
function g.onward()local a=g.cur
if not a or not a.q or a.ev or a.fin then return false end
local cS=a.wx
for V=1,80 do
if not g.go(a.sp or 2)then break end
if g.cur~=a or a.broken or a.at or a.ev or a.fin or a.over or a.msg or a.wx~=cS or a.z>=60 or a.fuel<20 or a.m=='train'and b.year<1956 and a.st<25 or g.here(a)then break end
b.pause(1)end
return true
end
function g.answer(d)local a=g.cur
local H=a and a.ev and aJ[a.m][a.ev]if not H then return false end
return B.tx(function()a.ev=nil;a.msg=C(H[d+1][3]);bj(a,H[d+1][2]);return true end)end
function g.brake(d)local a=g.cur;local Z=a.fin
local ak=Q(4-I((Z.w+Z.s+(Z.wx>1 and 2 or 0))/2.4),1,3)return B.tx(function()a.fin=nil
if d==ak then a.load=P(100,a.load+6);a.msg=c(false,'You stopped door to door. The stationmaster saluted.')elseif d<ak then aF(a,8);a.msg=c(false,'You braked early and crept to the platform before the band.')
else a.load=G(0,a.load-22);a.msg=c(false,'You overshot the platform by two carriages. The suitcases went on foot.');if d-ak>1 and r(12)==1 then g.crash(a)end end
if b.person.alive then g.arrive()end
return true
end)end
function g.land(d)local a=g.cur;local Z=a.fin
return B.tx(function()if d==5 then
if a.fuel<12 then b.err=c(false,'Not enough petrol for another circle.');return false end
a.fuel=a.fuel-10;a.late=a.late+8;Z.w=r(4);return true
end
a.fin=nil
local b_=(d-Z.w)%4
if b_==0 then a.load=P(100,a.load+8);a.msg=c(false,'You landed into the wind, soft as into an armchair. The passengers clapped.')elseif b_==2 then a.load=G(0,a.load-25);a.msg=c(false,'The wind pushed from behind. The strip was long enough, the fence was not.');if r(100)<=5 then g.crash(a)end
else a.load=G(0,a.load-10);a.msg=c(false,'A cross wind. You landed on one wheel, then on the other, and then agreed.')end
if b.person.alive then g.arrive()end
return true
end)end
function g.arrive()local a,n,m=g.cur,L.current,b.person
local bg=a.back and a.h or a.to
local bm=G(1,I(a.used/60))if a.q and a.plan then a.late=I(a.used-a.plan)end
if n then n.leaveUntil=A()+E(bm/12)+6 end
m.energy=G(8,m.energy-I(a.z*0.7))
a.at=1;a.over=nil;a.used=0;a.late=I(a.late);a.load=I(a.load)if a.q and a.m~='train'then a.fuel=100;if not a.back then a.msg=(a.msg and a.msg..' 'or'')..c(false,'They filled the tank at the terminus.')end end
g.quiet=true
local ae=co.ride(bm,'ride',v.Cities()[bg].cells[1])g.quiet=nil
if not ae or not m.alive then g.cur=nil;return end
g.km=g.km+a.d*10
if not a.back then
a.z=0;b.Items.syncHousing()b.screen='run'return
end
local au,z=a.late+(a.out or 0),3
if au>10 then z=z-1 end;if au>45 then z=z-1 end;if au>120 then z=z-1 end;if a.load<75 then z=z-1 end;if a.load<45 then z=z-1 end
if a.m=='call'then z=a.stars and G(0,a.stars-(z<2 and 1 or 0))or 0 end
z=G(0,z)local an=I(a.pay*({0.2,0.6,1,1.35})[z+1])g.n=g.n+1;g.best=G(g.best,a.d*10)m.cash=m.cash+an
local j=({c(false,'The run went badly.'),c(false,'You got there, and that will do.'),c(false,'A good run.'),c(false,'A run like clockwork.')})[z+1]
j=j..' '..(au>5 and c(false,'Minutes late: ')..au or c(false,'On time'))..'. '..C(cf[a.m])..': '..a.load..'%. '..c(false,'Run money ')..b.dollars(an)..'.'if n then
n.leaveUntil=0;n.shiftsDone=P(6,(n.shiftsDone or 0)+Q(I(bm*2/8),1,4));n.lastShiftDay=A()
local aT=1+z;X.gainCraft(m,n.craftId or 19,aT);j=j..' '..X.craftName(n.craftId or 19)..' +'..aT..'.'end
if g.n%6==0 and g.n<=18 then j=j..c(false,' You are trusted with longer runs.')end
b.log(c(false,'Run'),v.title(v.Cities()[a.to])..'. '..j)
g.cur=nil;g.last=(a.msg and a.msg..' 'or'')..j
b.Items.syncHousing();b.screen='run'end
function g.home()local a,m=g.cur,b.person
if not a or not a.at then return false end
if m.energy<30 then b.err=c(false,'Sleep first: you need 30 energy.');return false end
if(b.hour or 8)>16 then b.err=c(false,'They will not let you out at night. In the morning.');return false end
return B.tx(function()local s={};for d=#a.path,1,-1 do s[#s+1]=a.path[d]end
a.path,a.back,a.at,a.i,a.clock,a.fuel,a.z,a.st,a.msg,a.ev,a.seen,a.stop=s,1,nil,1,b.hour,100,0,60,nil,nil,nil,nil
a.out=a.q and G(0,a.late)or nil;bv(a)if a.pax then a.pax=5+r(16)end
bz(a);b.screen='run'return true
end)end
function g.locked()return g.cur~=nil and not g.cur.at end
local function cL(a)local cE=b.oy;b.oy=0
local U=a.at and#a.path or P(#a.path,E((a.i-(a.over and 0 or 1))*(#a.path-1)/a.n)+1)
local b0=v.travel(a.path,U,a.m=='plane')local f,e=b0(a.path[U])if a.m=='plane'then
local bx,J=b0(a.path[#a.path]);local x=G(1,((bx-f)^2+(J-e)^2)^0.5)for d=34,P(x,420),22 do local o,F=f+(bx-f)*d/x,e+(J-e)*d/x;local H,Z=o+(bx-f)*12/x,F+(J-e)*12/x
if o>2 and o<478 and H>2 and H<478 and F>90 and F<425 then for s=-1,1 do b.line(o,F+s,H,Z+s)end end end
end
if a.wx and not a.at then ac.paint(a.q and a.wx or a.wx,86,428)end
b.cut(f-30,e-21,60,36);b.box(f-30,e-21,60,36);b.box(f-29,e-20,58,34);b.pic(a.m,f,e-3)b.cut(0,0,480,84);b.cut(0,428,480,372);b.ink(0,428,480,3)b.oy=cE
end
local function bk(f,e,cy,J)
b.text(f,e,cy,150,15);b.box(f+136,e+2,84,12);if J>0 then b.ink(f+138,e+4,E(80*P(100,J)/100),8)end
end
local function bP(a)local w=E(a.clock)%24;local y=E(a.clock*60)%60;return(w<10 and'0'or'')..w..':'..(y<10 and'0'or'')..y end
local cj={{false,'Slow'},{false,'Steady'},{false,'Fast'}}
local ca={{false,'Low'},{false,'In cloud'},{false,'Above'}}local ch={{false,'from the north'},{false,'from the east'},{false,'from the south'},{false,'from the west'}}local function aC()local a,n=g.cur,L.current
if not a then
local y=g.mode()if not y then b.screen='jobs';return end
b.header(y=='call'and c(false,'Calls to the villages')or c(false,'Runs'),c(false,'leave in the morning · runs ')..g.n..c(false,', km ')..g.km)local e=80
if g.last then e=b.wrap(g.last,e,444,24,7)+12 end
local ap=g.offers()if#ap==0 then b.wrap(y=='plane'and c(false,'There are no other airfields yet.')or c(false,'Nowhere to go: no town is linked with this one.'),e,444,26)end
for d,t in ipairs(ap)do
b.card(8,e,464,96,function()g.last=nil;g.start(t)end)b.bold(18,e+8,v.title(v.Cities()[t.to]),290,22);b.bold(330,e+8,b.dollars(t.pay),110,22)b.text(18,e+40,t.d*10 ..c(false,' km · hours one way ')..t.h,430,18)
b.text(18,e+66,y=='call'and C(aH[n.craftId])or y=='lorry'and c(false,'load: ')..C(aV[t.g])or y=='train'and c(false,'a passenger train')or y=='bus'and c(false,'with stops on the way')or c(false,'passengers and mail'),430,17)
b.text(446,e+34,'›',20,24)e=e+104
end
if e<560 then b.wrap(y=='call'and c(false,'You drive there yourself and do your work with your own hands. A call comes once in ten days; pay and fame depend on it.')or c(false,'On a run you drive yourself: speed, weather, people on the way. You may stay and walk about the other town. Runs are paid on top of wages.'),e+8,444,22,4)end
b.bottom(b.go('jobs'))return
end
if not a.at and not a.ev and not a.fin and b.Rules.gate('run')then return end
local bg=a.back and a.h or a.to
cL(a)b.header(v.title(v.Cities()[a.back and a.to or a.h])..' - '..v.title(v.Cities()[bg]),a.at and c(false,'arrived')or bP(a)..' · '..C(aY[a.wx])..c(false,' · km left ')..a.d*10-E(a.d*10*(a.i-1)/a.n))
if a.at then
b.wrap((a.msg and a.msg..' 'or'')..c(false,'You are in ')..v.title(v.Cities()[a.to])..(a.late>5 and c(false,', minutes late: ')..a.late or c(false,', on time'))..'. '..c(false,'The night is paid for. Walk about, see friends and go back within five days.'),422,444,20,7)
if a.todo and b.Hands then b.btn(8,548,464,60,c(false,'Get to work'),function()if b.person.energy<15 then b.err=c(false,'Rest first: you need 15 energy.')else B.tx(function()return b.Hands.start()end)end end)end
b.btn(8,616,228,62,c(false,'The run home'),a.todo and function()b.confirm(c(false,'Leave without doing the work?'),c(false,'They waited for you. Such a trip is hardly paid.'),g.home,c(false,'Leave'))end or g.home)
b.btn(244,616,228,62,c(false,'Look round the town'),function()b.open('place',1)end)b.bottom(function()b.open('place',1)end)return
end
if a.q then
local q,bS=g.spare(a),a.t0+a.plan/60
b.text(16,418,c(false,'Due ')..bP({clock=bS})..(bS>=24 and c(false,' tomorrow')or'')..(q>=0 and c(false,' · to spare: ')or c(false,' · late by: '))..al(q),300,17)
else b.text(16,418,a.late>5 and c(false,'Late, min: ')..I(a.late)or a.late<-5 and c(false,'Early, min: ')..-I(a.late)or c(false,'On schedule'),220,17)end
if a.pax then b.text(a.q and 324 or 246,418,c(false,'On board: ')..a.pax,a.q and 142 or 220,17)elseif a.m=='lorry'then b.text(324,418,C(aV[a.back and a.g%#aV+1 or a.g]),142,17)end
local bu=a.m=='train'and b.year<1956
bk(16,440,a.m=='lorry'and c(false,'Load is whole')or a.m=='train'and c(false,'Order')or c(false,'Content'),a.load)bk(246,440,bu and c(false,'Steam')or c(false,'Fuel'),bu and a.st or a.fuel)
bk(16,460,c(false,'Tiredness'),a.z)b.line(14,482,466,482)local e=488
if a.msg and not a.fin then e=b.wrap(a.msg,e,444,19,3)+4 end
if a.broken and b.Fix then return b.Fix.panel(a,e,'run')end
if a.ev then
local H=aJ[a.m][a.ev]e=b.wrap(C(H[1]),e,444,22,4)+8
for d=1,2 do b.btn(8,652+(d-1)*62,464,58,C(H[d+1][1]),function()g.answer(d)end)end
return
end
if a.fin then
local Z=a.fin
if a.m=='train'then
e=b.wrap(c(false,'The platform is ahead. The train is ')..C(({{false,'light'},{false,'usual'},{false,'heavy'}})[Z.w])..c(false,', the speed is ')..C(({{false,'low'},{false,'middling'},{false,'full'}})[Z.s])..c(false,', the rails are ')..(Z.wx>1 and c(false,'wet')or c(false,'dry'))..c(false,'. The heavier, faster and wetter, the earlier one brakes.'),e,444,24,5)+10
for d,q in ipairs({{false,'At the signal, far away'},{false,'At the water tower'},{false,'At the very platform'}})do b.btn(8,594+(d-1)*60,464,56,C(q),function()g.brake(d)end)end
else
e=b.wrap(c(false,'The strip is below. The wind blows ')..C(ch[Z.w])..c(false,'. One lands into the wind: point the nose where it comes from.'),e,444,24,4)+10
e=586
for d,q in ipairs({{false,'Nose to the north'},{false,'To the east'},{false,'To the south'},{false,'To the west'}})do b.btn(8+(d-1)%2*236,e+E((d-1)/2)*62,228,56,C(q),function()g.land(d)end)end
b.btn(8,e+124,464,54,c(false,'Circle again · fuel -10'),function()g.land(5)end)
end
return
end
local j=a2(a)local o={}if j.hill>0 then o[#o+1]=c(false,'hills')end
if j.wood>0 then o[#o+1]=c(false,'forest')end
if j.water>0 then o[#o+1]=c(false,'water')end
if j.river and a.m~='plane'then o[#o+1]=c(false,'a bridge')end
if j.night then o[#o+1]=c(false,'night')end
if j.town and j.town~=g.here(a)then o[#o+1]=c(false,'the town of ')..v.title(v.Cities()[j.town])end
if a.q then e=b.wrap(c(false,'Weather: ')..ac.ahead(a.sky,a.i)..'.',e,410,21,2)end
if e<570 then e=b.wrap(c(false,'Ahead: ')..(o[1]and table.concat(o,', ')or c(false,'an even road'))..'.',e,410,21,1)+4 end
e=606
for d=1,3 do
local f=8+(d-1)*156
b.card(f,e,152,96,function()g.go(d)end)b.bold(f+4,e+8,C((a.m=='plane'and ca or cj)[d]),144,20,true)b.text(f+4,e+38,a.m=='plane'and(a.wind[d]>0 and c(false,'tail wind ')..a.wind[d]or a.wind[d]<0 and c(false,'head wind ')..-a.wind[d]or c(false,'calm'))or G(1,I(g.minutes(a,d)))..c(false,' min'),144,16,true)
b.text(f+4,e+66,c(false,'risk ')..g.risk(a,d)..'%',144,17,true)end
e=e+104
local l=a.q and 152 or 228
b.btn(8,e,l,56,c(false,'Stop'),g.halt)if bu then b.btn(a.q and 164 or 244,e,l,56,c(false,'Coal'),function()B.tx(function()a.st=a.st+26;a.z=a.z+4*(a.q or 1);if a.st>100 then a.st=70;aF(a,10);a.load=G(0,a.load-6);a.msg=c(false,'The valve blew: the steam went into the sky and the riders thought they had arrived.')end;return true end)end)
elseif a.m~='plane'then b.btn(a.q and 164 or 244,e,l,56,g.here(a)and c(false,'Petrol · $2')or c(false,'Petrol'),g.fill)end
if a.q then b.btn(320,e,152,56,c(false,'Drive on'),g.onward)end
b.Rules.mark('run',440,566)end
b.Rules.add('run',{false,'A run'},
{false,'Bring the vehicle to the town whole and by the hour set. You drive every square of the map.'},{false,'Choose a speed on every square. The weather is seen ahead: make up time on clear stretches, slow down on ice and in fog, where haste ends in a ditch. "To spare" tells whether a steady pace is enough. "Stop" takes off tiredness, towns sell petrol, a bus changes its riders. If you break down, mend it or pay a mechanic.'},
{false,'The pay depends on the hour and on the state of what you bring. Two hours late eats nearly all of it.'})B.reg('runs',{reset=function()g.cur,g.km,g.n,g.best,g.last,g.day,g.rest=nil,0,0,0,nil,nil,0 end,
extra=function()return{c=g.cur,km=g.km,n=g.n,b=g.best,r=g.rest}end,setExtra=function(f)g.cur,g.km,g.n,g.best,g.rest=f.c,f.km or 0,f.n or 0,f.b or 0,f.r or 0;local a=g.cur;if a and a.q and not a.plan then a.late=0;a.sky=nil;bv(a);a.i=1 end end,day_step=function()local a=g.cur;if a and a.at and(not L.current or L.current.cid~=a.h or L.current.leaveUntil and A()>L.current.leaveUntil)then g.cur=nil;b.Items.onHexEnter(b.hero)end end,
deal_cards=function(aj)if g.cur then aj[#aj+1]={c(false,'A run: go back to ')..v.title(v.Cities()[g.cur.h]),b.go('run')}elseif g.mode()and v.S(b.hero)==L.current.cid then if g.mode()~='call'then aj[#aj+1]={c(false,'Take a run'),b.go('run')}elseif A()>=(g.rest or 0)and#g.offers()>0 then aj[#aj+1]={c(false,'A village is waiting for you'),b.go('run')}end end
end,screens={run=aC},})
end
do
local b=B.V
local E,P,G,I,Q,al=B.math.fl,B.math.min,B.math.max,B.math.round,B.math.clamp,B.math.abs
local c=b.L
local v,X,Y,L=b.World,b.Hero,b.Scene,b.Jobs
local r=Y.dice
local function C(J)return c(J[1],J[2])end
local function A()return b.elapsed or 0 end
local k={cur=nil,next=10,last=-9,n=0,three=0,log={}}b.Hands=k
local bD={'lathe','lathe','lathe','lathe','lathe','lathe','lathe','field','till','field','ledger','dx','ledger','truth','truth','ledger','pipes','pipes','lathe','order','lathe','pipes','order','truth','tune','seek'}
local bL={[96]='till',[98]='till',[99]='quiz',[100]='quiz',[106]='order',[112]='quiz',[16]='quiz',[80]='quiz',[81]='quiz',[84]='order',[87]='quiz',[92]='seek',[61]='seek',[62]='seek',[63]='seek',[82]='dx',[86]='tune',[90]='ledger',[77]='quiz',[14]='cut',[15]='cut',[13]='dx',[54]='scale',[55]='scale',[56]='scale',[42]='pipes',[64]='pipes',[50]='order',[34]='pipes',[53]='truth',[65]='order',[57]='ledger'}
k.BY,k.ROLE=bD,bL
function k.kind(n)return n and(bL[n.roleId]or bD[n.craftId or 3])end
function k.pick(n)local d=k.kind(n)if d=='cut'then return({'cut','dx','cut','scale'})[r(4)]elseif d=='dx'then return r(2)==1 and'dx'or'scale'elseif d=='scale'and n.roleId==55 then return r(2)==1 and'dx'or'scale'end
if d=='motor'or d=='wheel'then if b.year<1912 then return'load'end;return r(3)==1 and(d=='motor'and'wheel'or'motor')or d end
if d=='wire'and b.year<1890 then return'pipes'end
if k.more and k.more[d]then return k.more[d](n)end
return d
end
local function bV()local n=L.current;local q=X.craftLevel(b.person,n and n.craftId or 3);return q<30 and 1 or q<60 and 2 or 3 end
local D={}k.G=D
local function _(ab,cQ)local a,m,n=k.cur,b.person,L.current
a.stars,a.text=ab,cQ
b.Odds.xp(2+ab*3)if a.gig then a.gain=b.Gigs.done(a,ab);return end
local aR=b.Runs and b.Runs.cur
if aR and aR.at and aR.todo then aR.todo,aR.stars=nil,ab end
if#k.log<4 and(ab==3 and r(2)==1 or ab==0 and r(3)==1)then k.log[#k.log+1]={k=a.k,s=ab,d=A()+15+r(40)}end
local j=''k.n=k.n+1;if ab==3 then k.three=k.three+1 end
if n then
local an=ab>0 and G(1,I(n.weeklyPay*({0.04,0.09,0.16})[ab]))or 0
if an>0 then m.cash=m.cash+an;j=c(false,'Extra pay ')..b.dollars(an)..'. 'end
local aT=({1,1,2,4})[ab+1];X.gainCraft(m,n.craftId or 3,aT);j=j..X.craftName(n.craftId or 3)..' +'..aT..'. 'if ab==0 then m.stress=P(100,(m.stress or 0)+8);j=j..c(false,'Stress +8. ')end
if ab==3 then
m.mood=P(100,(m.mood or 60)+8)if b.Politics then b.Politics.addFame(n.cid,2)end
j=j..c(false,'People talk of you. ')if k.three%5==0 then m.hasRec=true;j=j..c(false,'The boss wrote you a reference. ')end
end
end
a.gain=j
b.log(c(false,'Work'),C(D[a.k].name)..': '..({c(false,'a failure'),c(false,'it will do'),c(false,'well done'),c(false,'brilliant')})[ab+1]..'.')end
local function cU(f,e,O,Z)for d=-O,O,2 do local l=E(Z(d));if l>0 then b.ink(f-l,e+d,l*2+1,2)end end end
local function ah(cw)return function()B.tx(function()cw(k.cur);return true end)end end
k.finish,k.act=_,ah
local ci={{{false,'clear'},{false,'rattling'},{false,'a murmur in the heart'}},{{'36,6','98.6'},{'37,5','99.5'},{'39,4','103'}},{{false,'soft'},{false,'sore on the right'},{false,'sore in the pit'}},
{{false,'normal'},{false,'inflammation'},{false,'low iron'}},{{false,'as usual'},{false,'red'},{false,'a white coating'}},{{false,'eats as everybody'},{false,'mushrooms yesterday'},{false,'nothing but rusks'}},
}local aK={{{false,'A cold'},1,2,1,1,2,1},{{false,'Pneumonia'},2,3,1,2,1,1},{{false,'Tonsillitis'},1,3,1,2,3,1},{{false,'Appendicitis'},1,2,2,2,1,1},{{false,'Poisoning'},1,2,3,1,1,2},{{false,'Anaemia'},3,1,1,3,1,3},{{false,'A stomach ulcer'},1,1,3,3,1,3},{{false,'A weak heart'},3,1,1,1,1,1},{{false,'Overwork'},1,1,1,1,1,1},{{false,'Bronchitis'},2,2,1,2,2,1},
}k.ILL=aK
D.dx={name={false,'Seeing a patient'}}function D.dx.new(a,S)a.ill,a.seen,a.max,a.who=r(#aK),{},S==1 and 4 or 3,r(900)local t,ag={a.ill},{[a.ill]=true}while#t<5 do local d=r(#aK);if not ag[d]then ag[d]=true;t[#t+1]=d end end
table.sort(t);a.o=t
end
local function cp(a)local e=72
for V,p in ipairs(a.o)do
local j=''for d=1,6 do local q=aK[p][d+1];if q>1 then j=j..(j~=''and', 'or'')..C(ci[d][q])end end
b.bold(16,e,C(aK[p][1]),448,20)e=b.wrap(j==''and c(false,'everything else is normal')or j,e+26,444,21,3)+12
end
b.btn(8,622,464,60,c(false,'Back to the patient'),ah(function()a.book=nil end))end
local bE={{false,'soda'},{false,'aspirin'},{false,'quinine'},{false,'mint'},{false,'sulphur'},{false,'zinc'}}D.scale={name={false,'A medicine by prescription'}}
function D.scale.new(a,S)a.w=S==1 and{1,3,9}or{1,3,9,27}a.need,a.drug,a.i,a.l,a.r,a.miss={},{},1,{},{},0
for d=1,3 do a.need[d]=1+r(S==1 and 12 or 39);a.drug[d]=(r(2)+(d-1)*2-1)%#bE+1 end
for d=1,#a.w do a.l[d],a.r[d]=false,false end
end
k.DRUG=bE
D.pipes={name={false,'The network'}}local aW,aX={0,1,0,-1},{-1,0,1,0}local function bt(y,q)for V=1,q do y=((y<<1)&15)|(y>>3)end;return y end
function D.pipes.new(a,S)a.w,a.h=S==1 and 4 or 5,S==3 and 5 or 4
local l,w=a.w,a.h
local K
for V=1,60 do
local U,ag,N=1,{[1]=true},{1}
while U~=l*w do
local t={}for x=1,4 do local f,e=(U-1)%l+aW[x],E((U-1)/l)+aX[x];if f>=0 and f<l and e>=0 and e<w and not ag[1+f+e*l]then t[#t+1]=1+f+e*l end end
if#t==0 then break end
U=t[r(#t)];ag[U]=true;N[#N+1]=U
end
if U==l*w and(not K or al(#N-(l+w+1))<al(#K-(l+w+1)))then K=N end
end
K=K or(function()local s={};for f=1,l do s[f]=f end;for e=2,w do s[#s+1]=e*l end;return s end)()local y={}for p=1,l*w do y[p]=({5,3,3,7,5})[r(5)]end
local function aZ(o,F)local H=F-o;return H==1 and 2 or H==-1 and 4 or H==l and 3 or 1 end
for d,p in ipairs(K)do
local o=d==1 and 4 or aZ(p,K[d-1]);local F=d==#K and 2 or aZ(p,K[d+1])
y[p]=(1<<(o-1))|(1<<(F-1))end
local ak=0
for p=1,l*w do local q=r(4)-1;local by=y[p];y[p]=bt(by,q)end
for V,p in ipairs(K)do for q=0,3 do local o=y[p];local d=V;local cF=d==1 and 4 or aZ(p,K[d-1]);local cG=d==#K and 2 or aZ(p,K[d+1]);if bt(o,q)==(1<<(cF-1))|(1<<(cG-1))then ak=ak+q;break end end end
a.m,a.need,a.n=y,ak,0
end
function D.pipes.lit(a)local l,w,av,s,d=a.w,a.h,{},{},1
if a.m[1]&8~=0 then s[1]=1;av[1]=true end
while d<=#s do
local p=s[d];d=d+1
for x=1,4 do if a.m[p]&(1<<(x-1))~=0 then
local f,e=(p-1)%l+aW[x],E((p-1)/l)+aX[x];local n=1+f+e*l
if f>=0 and f<l and e>=0 and e<w and not av[n]and a.m[n]&(1<<((x+1)%4))~=0 then av[n]=true;s[#s+1]=n end
end end
end
return av,av[l*w]and a.m[l*w]&2~=0
end
function D.pipes.draw(a,e)local av=D.pipes.lit(a)local j=E(P(420/a.w,440/a.h));local bA=E(240-j*a.w/2)b.text(16,e,c(false,'Turns: ')..a.n..c(false,' · a master needs ')..a.need,448,18);e=e+32
b.ink(bA-16,e+j/2-5,16,11);b.ink(bA+j*a.w,e+j*(a.h-0.5)-5,16,11)for p=1,a.w*a.h do
local f,a3=bA+(p-1)%a.w*j,e+E((p-1)/a.w)*j
b.box(f,a3,j,j)local aM,aN,u=f+j/2,a3+j/2,7
for x=1,4 do if a.m[p]&(1<<(x-1))~=0 then
local bd,be=x==4 and f or x==2 and aM or aM-u,x==1 and a3 or x==3 and aN or aN-u
local bc,bb=x%2==0 and j/2 or u*2,x%2==1 and j/2 or u*2
b.ink(bd,be,bc,bb);if not av[p]then if x%2==0 then b.cut(bd,be+3,bc,bb-6)else b.cut(bd+3,be,bc-6,bb)end end
end end
if av[p]then b.ink(aM-10,aN-10,20,20)else b.ink(aM-10,aN-10,20,20);b.cut(aM-7,aN-7,14,14)end
b.hit(f,a3,j,j,ah(function()a.m[p]=bt(a.m[p],1);a.n=a.n+1
local V,ae=D.pipes.lit(a)if ae then _(a.n<=a.need+3 and 3 or a.n<=a.need*2+4 and 2 or 1,c(false,'It runs! Somewhere in the house they gasped and thanked the wall.'))end
end),'piece')end
end
D.lathe={name={false,'An exact part'}}local cl={{{false,'Scraper'},{false,'Cutter'},{false,'Sandpaper'}},{{false,'Big shears'},{false,'Scissors'},{false,'A blade'}},{{false,'Roughing tool'},{false,'Finishing tool'},{false,'Grinding'}},{{false,'Axe'},{false,'Plane'},{false,'Sandpaper'}}}
local cg={1,2,3,4,3,3,3,[19]=3,[21]=4}function D.lathe.new(a,S)a.over,a.size,a.n,a.max,a.a=26+r(22),40+r(50),0,9-S,bV()end
function D.lathe.draw(a,e)local n=L.current;local u=cl[cg[n and n.craftId or 3]or 3]b.bold(16,e,c(false,'Wanted ')..a.size..c(false,' mm, now ')..a.size+a.over,448,22)
b.text(16,e+30,c(false,'Passes left: ')..a.max-a.n,448,18);e=e+66
local t,l=b.oy,40+a.over*1.7
b.ink(20,e+20,34,170);b.cut(26,e+30,8,150);b.ink(54,e+78,14,54)b.box(68,e+105-l,300,l*2);b.box(69,e+106-l,298,l*2-2)for d=0,7 do b.line(80+d*36,e+105-l,72+d*36,e+105+l)end
for d=0,18 do b.ink(68+d*16,e+64,9,2);b.ink(68+d*16,e+145,9,2)end
b.g:polyline({368,e+105-E(l)+t,386,e+85-E(l)+t,440,e+85-E(l)+t,440,e+105-E(l)+t,368,e+105-E(l)+t})b.text(372,e+52,c(false,'to'),60,16)e=e+226
if a.msg then b.text(16,e,a.msg,448,19,true)end
e=e+34
local bs=({3,2,1})[a.a]local ax={{9,3+bs},{4,bs-1>0 and bs-1 or 1},{1,0}}for d=1,3 do
local f=8+(d-1)*156
b.btn(f,e,152,92,'',ah(function()local o,F=ax[d][1],ax[d][2];local bQ=G(1,o-F+r(F*2+1)-1)a.over=a.over-bQ;a.n=a.n+1;a.msg=c(false,'Taken off ')..bQ..c(false,' mm')
if a.over<0 then
if a.over==-1 then _(1,c(false,'A millimetre too thin. They took the part, but made a face.'))else _(0,c(false,'Spoilt. The part was hung on the wall as an example.'))end
elseif a.over==0 then _(3,c(false,'Size for size. The foreman tried the gauge, took off his glasses and shook hands with the machine.'))elseif a.n>=a.max then _(a.over<=2 and 2 or a.over<=6 and 1 or 0,c(false,'The tool is blunt. Millimetres over: ')..a.over..'.')end
end))b.text(f+4,e+12,C(u[d]),144,16,true);b.bold(f+4,e+50,ax[d][2]==0 and'1'or G(1,ax[d][1]-ax[d][2])..'-'..ax[d][1]+ax[d][2],144,22,true)end
b.btn(8,e+106,464,58,c(false,'Hand it in as it is'),ah(function()_(a.over<=1 and 3 or a.over<=3 and 2 or a.over<=8 and 1 or 0,c(false,'Handed in. Millimetres over: ')..a.over..'.')end))
end
local a5={1,5,10,25,50,100,200}local bC={{false,'A lady with a lapdog'},{false,'A boy with a note'},{false,'A sailor'},{false,'An old man who counts aloud'},{false,'A schoolmistress'}}
D.till={name={false,'The queue at the till'}}local function cv(q)local d=0;for p=#a5,1,-1 do d=d+q//a5[p];q=q%a5[p]end;return d end
local function cC(q)return'$'..q//100 ..'.'..(q%100<10 and'0'or'')..q%100 end
function D.till.new(a,S)a.i,a.q,a.put,a.bad,a.more=1,{},{},0,0;for d=1,3 do local aQ=S==1 and r(38)*5 or r(380);a.q[d]={aQ,aQ<=100 and(r(2)==1 and 100 or 200)or aQ<=200 and 200 or 500,r(#bC)}end end
k.BUYER=bC
function k.change(a,as,q)local s=a.q[a.i];local ak=s[2]-s[1]if as~=ak then a.bad=a.bad+1;a.note=c(false,'Last buyer: wrong, it should be ')..cC(ak)..'.'else a.more=a.more+q-cv(ak);a.note=c(false,'The last buyer is content.')end
a.put={};a.i=a.i+1
if a.i>3 then a.i=3;_(a.bad==0 and(a.more<=1 and 3 or 2)or a.bad==1 and 1 or 0,a.bad==0 and c(false,'The queue melted away. Even the lapdog bowed.')or c(false,'You counted it together, aloud, with the whole shop.'))end
end
local cc={{false,'Borscht'},{false,'Cutlet'},{false,'Pancakes'},{false,'Fish soup'},{false,'Goulash'},{false,'Porridge'},{false,'Pie'},{false,'Tea'},{false,'Jelly'}}local a7={{false,'Titles'},{false,'The chase'},{false,'The kiss'},{false,'The duel'},{false,'The wedding'},{false,'The train'},{false,'The storm'},{false,'Tears'},{false,'The end'}}
D.order={name={false,'Everything in order'}}function D.order.new(a,S)a.s,a.put={},{};local ag={};while#a.s<3+S do local d=r(9);if not ag[d]then ag[d]=true;a.s[#a.s+1]=d end end end
function D.order.draw(a,e)local n=L.current;local aL=not a.gig and n and n.craftId==23 and a7 or cc
if not a.go then
e=b.wrap(aL==a7 and c(false,'The film tore. Join the pieces like this:')or c(false,'The waiter said it in one breath:'),e,444,26)+12
for d,p in ipairs(a.s)do b.bold(60,e+(d-1)*46,d..'. '..C(aL[p]),380,26)end
b.btn(8,600,464,70,c(false,'Got it'):gsub('<(.-)|(.-)>',b.person.sex==2 and'%2'or'%1')..'',ah(function()a.go=1 end));return
end
b.text(16,e,c(false,'What was number ')..#a.put+1 ..'?',448,21);e=e+36
for d=1,#a.s do b.box(8+(d-1)*77,e,72,40);if a.put[d]then b.text(10+(d-1)*77,e+12,C(aL[a.put[d]]),68,14,true)end end
e=e+60
for p=1,9 do b.btn(8+(p-1)%3*156,e+E((p-1)/3)*92,152,84,C(aL[p]),ah(function()a.put[#a.put+1]=p
if#a.put==#a.s then
local ae=0;for d=1,#a.s do if a.s[d]==a.put[d]then ae=ae+1 end end
local bo=#a.s-ae
_(bo==0 and 3 or bo<=2 and 1 or 0,bo==0 and c(false,'Word for word. Somebody at the third table wept with pleasure.')or aL==a7 and c(false,'The wedding came before they met. The hall decided it was art.')or c(false,'The sailor was brought jelly. He ate it and asked for an explanation.'))
end
end))end
end
local a8={{false,'The cook'},{false,'The watchman'},{false,'The driver'},{false,'The seamstress'}}D.truth={name={false,'Testimonies'}}local function bw(a,ay)local q=0;for d=1,4 do local j=a.s[d];local J;if j[1]==1 then J=ay==j[2]elseif j[1]==2 then J=ay~=j[2]else J=ay==j[2]or ay==j[3]end;if J then q=q+1 end end;return q end
k.truths=bw
function D.truth.new(a,S)for V=1,400 do
a.s={}for d=1,4 do local u=r(S==1 and 2 or 3);local o=r(4);local F=o%4+1;if u==2 and r(2)==1 then o=d end;a.s[d]={u,o,F}end
a.n=r(2)==1 and 1 or S==1 and 3 or r(3)local bl,ay=0,0
for z=1,4 do if bw(a,z)==a.n then bl=bl+1;ay=z end end
if bl==1 then a.who=ay;break end
end
if not a.who then a.s={{1,2,3},{2,2,3},{2,3,4},{1,1,2}};a.n=2;a.who=1;for z=1,4 do if bw(a,z)==2 then a.who=z end end end
a.lives=2;a.loot=r(4)end
local cb={{false,'the samovar'},{false,'the club\'s cash box'},{false,'a pedigree cock'},{false,'the Town Hall seal'}}
function D.truth.draw(a,e)e=b.wrap(c(false,'Missing: ')..C(cb[a.loot])..c(false,'. Told the truth: ')..a.n..c(false,' of 4.'),e,444,26,3)+14
for d=1,4 do
local j=a.s[d]b.card(8,e,464,92,ah(function()if d==a.who then _(a.lives==2 and 3 or 2,c(false,'It all fits. The guilty one sighed and asked where you had been before.'))
else a.lives=a.lives-1;if a.lives==0 then _(0,c(false,'The innocent one took offence for ever, and the guilty one brought you flowers.'))else b.err=c(false,'It does not fit. One answer is left.')end end
end))b.bold(20,e+12,C(a8[d]),430,20)local o,F=C(a8[j[2]]),C(a8[j[3]])b.text(20,e+48,j[1]==1 and c(false,'"Guilty: ')..b.lower(o)..c(false,'"')or j[1]==2 and(j[2]==d and c(false,'"It was not me"')or c(false,'"Certainly not: ')..b.lower(o)..c(false,'"'))or c(false,'"Either ')..b.lower(o)..c(false,' or ')..b.lower(F)..c(false,'"'),440,19)
e=e+100
end
b.text(16,e+4,c(false,'Tap the guilty one.'),448,18,true)end
D.field={name={false,'In one pass'}}function D.field.new(a,S)local l,w=5,S==1 and 4 or 5
local K
for d=1,80 do
if d%10==0 then b.pause(3)end
local U=r(l*w);local ag,N={[U]=true},{U}
while true do
local t,bh={},9
for x=1,4 do
local f,e=(U-1)%l+aW[x],E((U-1)/l)+aX[x];local n=1+f+e*l
if f>=0 and f<l and e>=0 and e<w and not ag[n]then
local q=0;for H=1,4 do local o,F=f+aW[H],e+aX[H];if o>=0 and o<l and F>=0 and F<w and not ag[1+o+F*l]then q=q+1 end end
if q<bh then bh,t=q,{n}elseif q==bh then t[#t+1]=n end
end
end
if#t==0 then break end
U=t[r(#t)];ag[U]=true;N[#N+1]=U
end
if#N>=l*w-5 and#N<=l*w-1 and(not K or#N<#K)then K=N elseif not K and#N==l*w then a.full=N end
end
K=K or a.full or{1,2,3,4,5,10,9,8,7,6};a.full=nil
a.w,a.h,a.p,a.all,a.back=l,w,{K[1]},#K,0
a.free={};for p=1,l*w do a.free[p]=0 end;for V,p in ipairs(K)do a.free[p]=1 end
a.best=K
end
function k.pass(a,p,cM,cu)local bn=a.p[#a.p]if#a.p>1 and(p==a.p[#a.p-1]or p==bn)then a.p[#a.p]=nil;a.back=a.back+1;return end
if cM[p]then return end
local cq,cr=al((p-1)%a.w-(bn-1)%a.w),al(E((p-1)/a.w)-E((bn-1)/a.w))
if cq+cr~=1 then b.err=c(false,'Only to the next square.');return end
a.p[#a.p+1]=p
if#a.p==a.all then _(a.back<=1 and 3 or a.back<=8 and 2 or 1,cu and c(false,'The field lies as if combed. The rooks came to check and approved.')or c(false,'The block is done, and no dog was met twice.'))end
end
D.seek={name={false,'The search'}}function D.seek.new(a,S)a.w=5+(S>1 and 1 or 0);a.x,a.y,a.t,a.left,a.n=r(a.w),r(a.w),{},6-E(S/3),0 end
function k.dig(a,o,F)local x=al(o-a.x)+al(F-a.y);a.t[o*10+F]=x;a.n=a.n+1;a.left=a.left-1
if x==0 then _(a.n<=3 and 3 or a.left>=1 and 2 or 1,c(false,'Here it is. It lay and kept silent, as always.'))elseif a.left<=0 then _(0,c(false,'Evening. It was where you had your lunch.'))end
end
function k.gig(d,z)if k.cur and not k.cur.stars then b.err=c(false,'First finish what you began.');b.screen='hands';return false end
local a={k=d,gig=z,day=A(),z=3}k.cur=a;D[d].new(a,z.lv or 1);b.screen='hands'return true
end
function k.start(d)
local n=L.current
d=d or k.pick(n)if not d or k.cur and not k.cur.stars then return false end
local a={k=d,z=3}k.cur=a;D[d].new(a,bV());k.last=A();k.next=A()+14+r(14)b.screen='hands'return true
end
function k.ready()local n=L.current;return n and k.kind(n)and v.S(b.hero)==n.cid and A()-k.last>=7 end
function k.take()if k.cur and not k.cur.stars then b.screen='hands';return true end
if not k.ready()then b.err=c(false,'A hard task is given once a week. The next one in days: ')..G(1,7-(A()-k.last))..'.';return false end
if b.person.energy<20 then b.err=c(false,'Your hands do not obey: you need 20 energy.');return false end
return B.tx(function()b.person.energy=b.person.energy-8;return k.start()end)end
local function aC()local a=k.cur
if not a then b.screen=v.S(b.hero)and'place'or'map';return end
local z=D[a.k]b.header(C(z.name),a.gig and b.Gigs.title(a)or L.current and L.current.posTitle or nil)if a.stars then
b.Pen.seal(a.stars,a.quit and c(false,'You stepped back')or nil)local e=b.wrap(a.text,330,444,28,5)+12
b.wrap(a.gain,e,444,24,4)b.btn(8,560,464,70,c(false,'Go on'),function()local bT=a.gig;k.cur=nil;if bT then b.Gigs.leave(bT)elseif b.Runs and b.Runs.cur and b.Runs.cur.at then b.screen='run'elseif k.back=='week'then k.back=nil;Y.close()else b.screen='jobs'end end)
return
end
if not a.seenHow then
b.Rules.page(a.k,78)b.btn(8,548,464,70,a.was and c(false,'Go on playing')or c(false,'Begin'),ah(function()a.seenHow,a.was=1,1 end))if a.gig and not a.gig.dark and not a.gig.hard and not a.was then b.btn(8,624,464,54,c(false,'Do it like everybody, no game'),ah(function()_(1,c(false,'Done without shine, but done. Your back confirms it.'))end))end
return
end
if a.book then return cp(a)end
z.draw(a,72)if k.cur==a and not a.stars then b.Rules.mark(a.k,(z.at or{438,64})[1],(z.at or{438,64})[2],ah(function()a.seenHow=nil end))end
end
k.drawing=aC
Y.add({hand_call={t={false,'A hard task'},x={'{n}','{n}'},
o={{{false,'Do it yourself'},function(V,o)k.start(o.k);k.back='week';return c(false,'You rolled up your sleeves.')end,{'',''}},{{false,'Leave it to another'},{stress=-3},{false,'Somebody else managed. Now he tells it at lunch, each time with new details.'}}}}})
local aH={tune={false,'You play in an hour and the notes have just come. Wet.'},quiz={false,'Six guests stand in the doorway, each with a condition on where to sit.'},seek={false,'The plot is large and the day is short. Search with wit.'},
cut={false,'A patient was brought in. There is one surgeon, and it is you.'},dx={false,'A patient has sat in the corridor for two hours and nobody can tell what is wrong.'},scale={false,'The prescription is tricky, the chemist is on leave, the patient waits.'},
pipes={false,'There is a break somewhere, half the house is cut off. There is a plan, but a kettle stood on it.'},lathe={false,'One part is needed, but an exact one. There is also one blank.'},till={false,'The cashier is ill, the queue is not.'},
ledger={false,'Three sheets on the desk, and something is wrong in each. They are due by evening.'},order={false,'Rush hour, everybody talks at once, no time to write.'},truth={false,'Four people say four things, and all have honest eyes.'},field={false,'Everything must be covered before dark without a wasted step.'}}
local bO={tune={false,'That melody is whistled under your window. Almost right.'},quiz={false,'Two from that seating got married. You are invited to the wedding, to seat the guests.'},seek={false,'Your find stands under glass. Your name is smaller than the inventory number.'},
cut={false,'A man with a stick stands under the window. You sewed him up. He brought a fish and the scar, to show.'},dx={false,'A former patient met you in the street and breathed deep and clear for all to see.'},scale={false,'The old lady your powder helped now treats her neighbour, the cat and rheumatism with it.'},
pipes={false,'The tenants of the house you repaired named a tap after you. It does not drip.'},lathe={false,'Your piece was brought back. Not broken: they want another just like it, for the son.'},till={false,'The lady with the lapdog found you to say it was right to the cent, and she counted twice.'},
ledger={false,'The audit looked for a mistake for three days and found none. The auditor was hurt and shook your hand.'},order={false,'The guests still retell that evening. Each time you grow taller in it.'},truth={false,'The one you cleared sent a postcard. "Out walking. Thank you."'},field={false,'People came from the next district to see your work. They stood in silence, then asked to see it again.'}}
Y.add({hand_thanks={t={false,'You are remembered'},x={'{n}','{n}'},o={{{false,'Sit together'},{mood=12,stress=-10,fame=2},{false,'The tea went cold twice.'}},{{false,'Ask to put in a good word'},{trust=4,rec=1},{false,'They put in a word. A long one, on two sheets.'}}}},
hand_claim={t={false,'A complaint'},x={false,'The boss lays a letter on the desk. It is about your work, with details and a blot.'},o={{{false,'Redo it at your own cost'},{cash=-8,energy=-15,trust=3,skl=2},{false,'You redid it. The same person wrote the next complaint about the weather.'}},
{{false,'Explain that such things happen'},{stress=8,fine=10},{false,'The boss agreed that it happens and docked you for it.'}}}}})k.CALL,k.THANKS=aH,bO
local function cR(m)
for d=#k.log,1,-1 do local H=k.log[d]if A()>=H.d and m.alive and not b.noEvents and not Y.q[1]and(H.s==3 or L.current)then table.remove(k.log,d);Y.push(H.s==3 and'hand_thanks'or'hand_claim',{n=C(bO[H.k])});break end
end
local n=L.current
if not(k.cur and k.cur.gig)and(not n or k.cur and A()-k.last>13)then k.cur=nil end
if not m.alive or b.noEvents or not n or A()<k.next or Y.q[1]or not k.ready()or(n.weeksWorked or 0)<1 or(m.illness or 0)>1 or b.Trip and b.Trip.away()or k.cur then return end
local d=k.pick(n)if d and Y.push('hand_call',{k=d,n=C(aH[d])})then k.next=A()+28+r(21)end
end
B.reg('hands',{reset=function()k.cur,k.next,k.last,k.n,k.three,k.back,k.log,k.kept=nil,10,-9,0,0,nil,{},nil end,week_end=cR,extra=function()return{c=k.cur,n=k.next,l=k.last,k=k.n,t=k.three,g=k.log,kp=k.kept}end,setExtra=function(f)k.kept=f.kp;k.cur,k.next,k.last,k.n,k.three,k.log=f.c,f.n or A()+5,f.l or-9,f.k or 0,f.t or 0,f.g or{};local a=k.cur;if a and not a.stars and a.z~=3 and D[a.k]then local z=a.gig;k.cur={k=a.k,gig=z,day=a.day or A(),z=3};D[a.k].new(k.cur,z and z.lv or 1)end end,
deal_cards=function(aj)if k.cur and not k.cur.stars then aj[#aj+1]={c(false,'Finish: ')..C(D[k.cur.k].name),b.go('hands')}elseif k.ready()then aj[#aj+1]={c(false,'Take a hard task at work'),k.take}end end,
screens={hands=aC},})
end
do
local b=B.V
local E,P,G,I,Q=B.math.fl,B.math.min,B.math.max,B.math.round,B.math.clamp
local c,a1=b.L,b.roll
local v,aI,aB,X,Y,ad=b.World,b.Civic,b.Know,b.Hero,b.Scene,b.Social
local i={askDay={},seen={},known={},gift={},ask=nil,line=nil,said=nil,last={}}
b.Talk=i
local r=Y.dice
local function C(J)return c(J[1],J[2])end
local function a_(q)return tostring(q or''):match('^%S+')or''end
local function A()return b.elapsed or 0 end
local a6={winter=function(f)return f.m==12 or f.m<=2 end,summer=function(f)return f.m>=6 and f.m<=8 end,autumn=function(f)return f.m>=9 and f.m<=11 end,spring=function(f)return f.m>=3 and f.m<=5 end,
cold=function(f)return f.heat<=-8 end,hot=function(f)return f.heat>=30 end,evening=function(f)return(b.hour or 8)>=18 end,morning=function(f)return(b.hour or 8)<11 end,job=function(f)return f.job end,idle=function(f)return not f.job end,boss=function(f)return b.Biz and b.Biz.firms and#b.Biz.firms>0 end,mayor=function(f)return b.Politics and b.Politics.mayorCid==f.npc.cid end,
ill=function(f)return(f.p.illness or 0)>0 end,tired=function(f)return f.p.energy<30 end,rich=function(f)return f.p.cash>=800 end,poor=function(f)return f.p.cash<12 end,family=function()return b.Family and b.Family.p end,kids=function()return b.Family and#b.Family.kids>0 end,alone=function()return not(b.Family and b.Family.p)end,
plant=function(f)return f.t.now>0 end,small=function(f)return f.t.class==1 end,large=function(f)return f.t.class>=3 end,crisis=function(f)return f.eco<0.95 end,boom=function(f)return f.eco>1.05 end,old=function(f)return f.npc.age>=50 end,young=function(f)return f.npc.age<32 end,friend=function(f)return f.npc.trust>=55 end,new=function(f)return f.npc.trust<15 end,warm=function(f)return f.npc.trust>=30 end,
jail=function(f)return X.trait(f.p,'record')end,elder=function(f)return X.age(f.p)>=55 end,modern=function()return b.year>=1990 end,past=function()return b.year<1960 end,colleague=function(f)return f.npc.slot<=2 and f.job end,}local bF={{{false,'"{h}? We have heard. In {c} a new face is noticed sooner than a new puddle."'},'new'},
{{false,'"On business or just so? If just so, sit down. Standing we only quarrel."'},'new'},{{false,'Nods, but the handshake takes a while: the hand is wiped first.'},'new'},
{{false,'"Not from here, the shoes tell. Ours would be soaked by now."'},'new'},{{false,'"Ah, {h}! We were just talking of you. Do not worry, good things."'},'warm'},
{{false,'"{h}, come in! The kettle has just changed its mind about cooling."'},'friend'},{{false,'Waves from afar and nearly knocks off a hat.'},'friend'},
{{false,'"Sit down, {h}. We can be silent too. Silence with you is never dull."'},'friend'},{{false,'"You again! I mean, I am glad. It just slipped out."'},'warm'},
{{false,'"Good day. Unless somebody proves otherwise."'}},{{false,'"You are just in time. A minute ago I was busy, and in a minute I will be."'}},
{{false,'"Have a seat. This chair hardly rocks."'}},{{false,'"Hello, hello. How is life? Briefly, it is my lunch."'}},{{false,'"Shut the door, the warmth will escape! Firewood knows its worth these days."'},'cold'},
{{false,'"Hot. The shade on the square has been taken since six."'},'hot'},{{false,'"You are early. The town still pretends to sleep."'},'morning'},{{false,'"Good evening. It was a long day, let us not stretch it with business."'},'evening'},
{{false,'"You are pale. Go to bed, and I will wipe the chair later, no offence."'},'ill'},{{false,'"You look worn out. When did you sleep? Yesterday does not count."'},'tired'},
{{false,'"The mayor in person. Shall I stand up or will this do?"'},'mayor'},{{false,'"Oh, the boss! Your people say you count everything. Have you counted us?"'},'boss'},
{{false,'"No luck with work? It will come. Every town has a hole a person fits."'},'idle'},{{false,'"The shift is over and we are still here. This must be friendship."'},'colleague'},
{{false,'"How are the little ones? Mine ate soap at that age. They grew up clean."'},'kids'},{{false,'"It has been snowing for three days. Soon it will start going back."'},'winter'},
{{false,'"Spring. Two shovels and a galosh came out from under the snow."'},'spring'},}local bM={work={{{false,'"{r}: it sounds simple until you try. The first year I spoiled more than I made."'}},
{{false,'"A good tool is half the master. People look for the other half all their lives."'},nil,2},{{false,'"The boss said: do it as for yourself. I did. Now he wants it as for people."'}},
{{false,'"The main thing is not to hurry. Only lunch hurries here."'},nil,2},{{false,'"Work is not a wolf, true. A wolf rests sometimes."'}},
{{false,'"They say the plant ("{p}") is hiring. Go in the morning: by night the manager is kind but forgets why."'},'plant'},{{false,'"A recommendation weighs more than two diplomas. I put them on the scales."'},'idle'},
{{false,'"Without a job mornings are the worst: everybody goes somewhere and you are merely dressed."'},'idle'},{{false,'"Do not drive the crew. A tired man does the job twice: badly and again."'},'boss'},
{{false,'"The foreman walks about with an abacus again. Something will be cut by Friday."'},'colleague'},{{false,'"The other shift argued who was less tired. The winner fell asleep standing."'},'colleague'},
{{false,'"In a slump you hold on to a job like a handrail. All are shaken, those on one leg fall."'},'crisis'},{{false,'"There are so many orders that refusing is a pleasure. A pity it never lasts."'},'boom'},
{{false,'"Learn while you are paid. Later learning costs more, and those who can are paid anyway."'},'old'},{{false,'"I would go to {w}, they pay more. But they ask more as well."'},'young'},
{{false,'"Thirty years in the trade. The hands remember all, the head only the main thing: where the glasses are."'},'old'},{{false,'Shows a callus and tells its biography.'},nil,3},
{{false,'"I do it. It works. What is there to tell."'},nil,4},},town={{{false,'"Mayor {m} promises to pave the streets. They are waiting politely, without hope."'}},
{{false,'"{c} is small: sneeze at the market and they bless you at the station."'},'small'},{{false,'"In a big city everybody hurries. I once walked slowly and was taken for a monument."'},'large'},
{{false,'"The plant hoots at six. The roosters took offence and moved to seven."'},'plant'},{{false,'"We have everything: a school, a bathhouse and an argument which matters more."'}},
{{false,'"The shop on the square gives short weight fairly: the same to everybody."'}},{{false,'"There used to be a bog here. Now it is Bog Street. Progress is plain."'},'old'},
{{false,'"The town hall has a new door. The old one creaked and you could hear who left unhappy."'},nil,6},{{false,'"To understand {c}, stand in the morning bread queue. But do not argue."'}},
{{false,'"{w}? We have been there. Good food, bad pavement, and people the other way round."'}},{{false,'"The shops get new goods every month. The good things go by the tenth, the rest lie with dignity."'}},
{{false,'"Everything is getting dearer. Even free advice has grown longer."'},'crisis'},{{false,'"The town is growing. Yesterday I got lost on my way home and felt proud."'},'boom'},
{{false,'"No offence to the mayor, but the lamp by my house shines for its own people only."'},'mayor'},{{false,'"It is good here in summer. In winter too, but that takes skill."'},'summer'},
{{false,'"In autumn we have two roads: the washed-out one and the detour."'},'autumn'},{{false,'"Not a bad town. Quiet." That was a long speech.'},nil,4},
{{false,'Draws a town plan on a napkin, and half the houses are "where my aunt lived".'},nil,3},},gossip={{{false,'"They say {o} is saving for something big. A house or an escape."'}},
{{false,'"{o} mentioned you yesterday. With respect. I was surprised and remembered it."'},'warm'},{{false,'"Mayor {m} has a new hat. It is awkward to ask who paid, so everybody asks."'}},
{{false,'"The chemist and the baker are not speaking. Since then the syrups are bitter and the buns dry."'}},{{false,'"{o} gets letters from {w}. Thick ones. Love or bills, the weight is the same."'}},
{{false,'"The watchman saw a ghost. It asked for a light. Now they argue whose ghost it is."'}},{{false,'"The music teacher sold her piano. The neighbours would have chipped in earlier had they known."'}},
{{false,'"I do not like gossip. So listen once and carefully."'},nil,6},{{false,'"The postman knows everything and is silent. I know less, but I share."'},nil,3},
{{false,'"They say you have money. I said it was a lie. You are welcome."'},'rich'},{{false,'"They say you have been inside. I said: whoever sat has sat enough and walks."'},'jail'},
{{false,'"Elections soon. You can tell candidates by clean shoes and a sudden love of children."'}},{{false,'"{o} sold a cow and the cow came back. Now it is for the lawyers."'},'small'},
{{false,'"Two buckets of paint are missing at the plant. But the director has a green fence now."'},'plant'},},complain={{{false,'"I understand. I wish I had your troubles. No, wait, at least I know my own."'}},
{{false,'Listens without a word and at the end silently moves the sugar towards you.'},nil,4},{{false,'"It is nothing. The year before last was worse, and we had dinner even then."'},'old'},
{{false,'"Hold on. Nothing worse than Monday has been invented, and look how many we have survived."'}},{{false,'"Do you know what helps? Sleep, and prove nothing to anybody for three days."'},'tired'},
{{false,'"Money will come. It likes those who do not cry over it in public."'},'poor'},{{false,'"Now you are one of us. Visitors praise the place, locals complain."'}},
{{false,'You complained for twenty minutes. Then you were complained to for twenty. A draw.'},nil,3},{{false,'"It will get easier. Not at once, but by the way, when you forget to check."'}},
{{false,'"You need treatment, not talk. Talk when you are well."'},'ill'},},praise={{{false,'"Oh, come on", and straightens the collar.'}},
{{false,'"Really? Say it again in front of my boss."'}},{{false,'"Thank you. Nobody has said such a thing since I had a tooth out without a sound."'}},
{{false,'Blushes, drops a spoon, picks it up and drops it again.'}},{{false,'"Do you say it to everybody or am I the first today?" But the pleasure shows.'}},
{{false,'"Hands like hands." But now shows them from both sides.'},nil,2},{{false,'"At last a person with eyes!"'},nil,5},{{false,'"I will remember. I have about six such words, enough for the winter."'}},
},}local a4={work={{false,'"Let us not talk of work. I have just washed it off."'},{false,'Yawns so well that you both yawn.'}},town={{false,'"A town is a town. You might as well ask about the weather."'},{false,'"What is there to discuss? There is a window, look."'}},
gossip={{false,'"I do not talk behind backs. Nor should you: the back is broad."'},{false,'Gives you such a look that you remember urgent business.'}},
complain={{false,'"Oh, please. I came to have fun, not to a wake for your mood."'},{false,'"Everybody lives like that." The talk closed like a shop for lunch.'}},
praise={{false,'"What do you want?" The praise only made it worse.'},{false,'Narrows eyes: "You told the horse the same yesterday."'}},life={{false,'"It is too early for you to know. And too late: I must go."'},{false,'"I was born, I work. The details are for friends."'}},
}local bG={{false,'You told about a man who repaired a clock and had some time left over.'},{false,'You told how a horse sued the coachman and won the oats.'},
{false,'You played the mayor opening a bridge with nail scissors.'},{false,'You told of a fisherman whose fish grew faster than the neighbours could lie.'},
{false,'You told how a doctor prescribed rest, but rest was taken.'},{false,'You told of a baker who saved on the holes in bagels.'},
{false,'You told how two deaf men agreed on a price and both were pleased.'},{false,'You told of a watchman so quiet that he was carried out together with his chair.'},
{false,'You told how a recruit saluted a samovar. The samovar outranked him.'},{false,'You told of an accountant who counted sheep and found a shortage by morning.'},
{false,'You told of a tailor who made a suit to grow into, and the client grew the other way.'},{false,'You told how a train was a day late and arrived exactly on time.'},
}local bH={{false,'Laughs to tears and asks you to repeat it for the neighbour.'},{false,'Laughs so hard that a lid falls in the kitchen.'},{false,'"I will write it down! Where is the pencil? There, forgot it. Once more."'},{false,'Grunts. From such a person it is an ovation.'},{false,'Laughs a minute later, but with the whole body.'},
}local bN={{false,'Silence. You can hear the neighbours\' soup boiling.'},{false,'"And then?" There was no then. That was the end.'},{false,'"I know it. My grandfather told it. He could not either."'},{false,'Smiles politely with half the face.'},{false,'"That is how my uncle died." Awkward.'},
}local bI={{{false,'"I was born here, behind the bathhouse. Never been farther than two days away, but I have a wide view: I live on a hill."'},
{false,'"I come from {w}. Came for a week, some ten years ago."'},{false,'"There were seven of us. Mother called the names in turn until she hit mine."'},
{false,'"Father wanted me to be a musician. The neighbours had other plans."'}},{{false,'"I kept pigeons when young. All flew away but one. A homebody like me, it seems."'},{false,'"I collect buttons. Do not laugh: I have an admiral\'s."'},
{false,'"On Sundays I go to the river. The fish know me and do not worry."'},{false,'"I sing in the choir. In the back row, at the request of the front."'}},
{{false,'"Once I could have gone overseas. The ticket in my pocket, the case in my hand. And it rained. I still do not know if I was a coward or wise."'},
{false,'"I had a friend who borrowed money and vanished. I do not mind the money. I mind that he thinks I do."'},{false,'"One year we ate nothing but turnips. I respect turnips since then, from a distance."'},
{false,'"I have been in a fire, in a flood and once spoke at a meeting. The meeting was worse."'}},{{false,'"There is someone I still write letters to. I do not send them. My handwriting has improved."'},{false,'"My brother has not spoken to me for nine years. Over a ladder. The ladder rotted long ago."'},
{false,'"I fear one thing: that it has all happened already and I slept through it."'},{false,'"The doctor told me to take care. I do: I do not go to him any more."'}},
{{false,'"I want a garden. A small one, where apples fall and nobody counts them."'},{false,'"I am saving for a house by the water. I have enough for the porch. I will sit on the porch for now."'},
{false,'"If anything happens to me, will you take the cat? He has already asked about you."'},{false,'"I tell you as a friend: I am happy. But quietly, or they will jinx it."'}},
}local ck={0,18,32,46,60}local az={{{false,'"Honestly: money or peace?"'},{{{false,'Money. Then I will buy peace'},3,{false,'"Peace is not sold. But it is let by the day."'},nil,'56','1'},{{false,'Peace'},4,{false,'"So I thought. Then the roof leaked."'},{stress=-4},'14'},{{false,'And you?'},4,{false,'"Me? Nobody usually asks." And talks till evening.'},nil,'3'}}},
{{false,'"{o} wants me as a partner: breeding ducks. Shall I agree?"'},{{{false,'Agree, ducks never let you down'},4,{false,'A week later two ducks live in the hall. You are given an egg.'},{satiety=4,mood=3},'15'},{{false,'Count the feed first'},5,{false,'Counts. Turns pale. Thanks you.'},{craft={11,1}},'24'},{{false,'Never take partners'},1,{false,'"You live sadly. But perhaps well fed."'},nil,'4','15'}}},
{{false,'"Lend me an umbrella? I will return it when the rain is over. Or the umbrella."'},{{{false,'Take it'},7,{false,'The umbrella came back three days later, drier than before.'},nil,'12'},{{false,'Let me walk you home'},6,{false,'You both got soaked but finished the talk.'},{energy=-4,mood=5},'35'},{{false,'I need it myself'},-2,{false,'"Fair." Walks off into the rain beautifully and with reproach.'},nil,'4'}}},
{{false,'"What do you think, is {m} an honest mayor?"'},{{{false,'As honest as the budget allows'},5,{false,'Laughs and looks around.'},nil,'56'},{{false,'Steals like everybody'},2,{false,'"Hush! Our walls are thin and the ears are thick."'},{stress=2},'3','4'},{{false,'I do not discuss politics'},2,{false,'"Wise. Dull, but wise."'},nil,'24'}}},
{{false,'"I have a spare theatre ticket. A sad play, but a good buffet."'},{{{false,'I am coming!'},7,{false,'You both wept: you over the play, your friend over the prices.'},{mood=8,energy=-6,stress=-5},'15'},{{false,'I would go to the buffet and straight home'},5,{false,'So you did. The barmaid knows the ending.'},{satiety=12,mood=5},'35'},{{false,'I do not like theatre'},0,{false,'"And it seems to feel the same."'}}}},
{{false,'"My son wants to leave school for the factory. What shall I tell him?"'},{{{false,'Let him finish, the factory will wait'},6,{false,'A month later the son solves problems aloud and the whole house knows fractions.'},nil,'14'},{{false,'Let him try, hands are wiser'},4,{false,'Your friend ponders: "My father said so too. He was wrong, though."'},nil,'2'},{{false,'None of my business'},-3,{false,'"True. I was not asking about business."'}}}},
{{false,'"I have written a poem. Four lines. Shall I read it?"'},{{{false,'Do read it!'},6,{false,'There was only one rhyme, but a sincere one.'},{mood=4},'1345'},{{false,'Let me read it myself'},4,{false,'The handwriting saved the poem: unreadable but pretty.'},nil,'4'},{{false,'Anything but poems'},-4,{false,'The sheet is folded in four and vanishes for ever.'},nil,'2','15'}}},
{{false,'"I have lost my purse. Have you seen it? Brown, with a hole."'},{{{false,'Help to look'},8,{false,'The purse was in the bread bin. Why is not discussed.'},{energy=-6},'126'},{{false,'Give $2 for bread'},8,{false,'Takes it, blushes and writes the debt on the wall.'},{cash=-2},'1'},{{false,'No, I have not'},1,{false,'"With a hole, I say. Perhaps it left by itself."'}}}},
{{false,'"Tell me, why do you do it all? Get up, run, count."'},{{{false,'I want something to remain'},6,{false,'A long silence. "A good answer. I will steal it."'},{mood=3},'124'},{{false,'A habit'},4,{false,'"There! The heart does the same."'},nil,'26'},{{false,'I wonder myself'},5,{false,'You go on wondering together. Not easier, but merrier.'},{stress=-6},'35'}}},
{{false,'"Will you help me carry a wardrobe? It is small. On the second floor it will be big."'},{{{false,'Let us carry it'},9,{false,'The wardrobe arrived. The stairs suffered morally.'},{energy=-14,mood=3},'25'},{{false,'Let us hire a porter for $3'},6,{false,'The porter lifted it with one hand and looked at you both.'},{cash=-3},'6'},{{false,'My back aches'},-2,{false,'"So does the wardrobe\'s." Carries it alone.'}}}},
{{false,'"Is it true you are after a rich match? The town is arguing."'},{{{false,'I am looking for a wise heart'},5,{false,'By tomorrow the street knows. Three hearts are already offended.'},{mood=2},'16'},{{false,'I am fine as I am'},4,{false,'"They all say so. And then buy a second cup."'},nil,'4'},{{false,'Is that an offer?'},3,{false,'Coughs, laughs, coughs again.'},{mood=5},'35','4'}},'alone'},
{{false,'"You are a boss. What is the price of a conscience now?"'},{{{false,'Not for sale'},6,{false,'"We will remember." And indeed remembers.'},nil,'124'},{{false,'Low demand, I keep it for myself'},5,{false,'Laughs, and half the street repeats it.'},{mood=3},'356'},{{false,'You mean wages? Let us talk'},7,{false,'It was a useful talk. You learned where it hurts.'},{stress=3},'26'}},'boss'},
{{false,'"If you became mayor, what would you start with?"'},{{{false,'With street lamps'},5,{false,'"It is dark here, right. You have my vote."'},{fame=1},'126'},{{false,'With myself: a pay rise'},4,{false,'"At last an honest one!"'},{mood=3},'35'},{{false,'God forbid'},3,{false,'"Those are the ones we need. A pity they never agree."'},nil,'4'}}},
{{false,'"Doctors say quit smoking, the wife says quit doctors. Whom shall I obey?"'},{{{false,'The doctors'},4,{false,'"I was afraid you would say that." Puts out the cigarette.'},{craft={12,1}},'2'},{{false,'The wife: she is closer'},5,{false,'"And louder", your friend agrees.'},nil,'135'},{{false,'Both, in turn'},4,{false,'Health on even days, family on odd ones. A system.'},nil,'6'}}},
{{false,'"A game of draughts? For interest. The interest is half a dollar."'},{{{false,'Play to win'},3,{false,'The game took an hour. Both sides declared victory.'},{mood=5,energy=-3},'246'},{{false,'Let them win'},6,{false,'The victory is so sweet that you are given tea.'},{satiety=5},'135'},{{false,'I do not gamble'},1,{false,'"Draughts? Gambling?" Even the draughts take offence.'}}}},
{{false,'"They say the winter will be cold. Have you stocked firewood?"'},{{{false,'I have, I can share'},8,{false,'By evening you have less wood and more friends.'},{cash=-2},'12'},{{false,'I hope I will not freeze'},2,{false,'"Hope burns worse than birch." Gives you two logs.'},{mood=3},'35'},{{false,'I will go where it is warm'},2,{false,'"Send us a lemon."'}}},'autumn'},
{{false,'"I have decided to quit. Tomorrow. Or to take up running. Which is scarier?"'},{{{false,'Do not quit without savings'},5,{false,'Counts the savings. The savings look back. Running it is.'},nil,'24'},{{false,'Quit, you live once'},4,{false,'A week later at the same place, but with a proud look.'},nil,'15'},{{false,'Shall we run together?'},7,{false,'You ran as far as the bakery. And walked back.'},{energy=-8,health=1,satiety=6},'35'}}},
{{false,'"Guess how old I am."'},{{{false,'Take off ten years'},6,{false,'"You are a terrible liar. Come more often."'},nil,'1356'},{{false,'Say it as it is'},2,{false,'"Right." The room gets a degree colder.'},nil,'24'},{{false,'I am no judge'},3,{false,'"A wise answer. So you are married."'}}}},
{{false,'"What would you save from a burning house?"'},{{{false,'People, then papers'},5,{false,'"Right. I would save the jam and regret it all my life."'},nil,'126'},{{false,'The fire'},5,{false,'Thinks all evening. Says goodbye thoughtfully.'},{mood=2},'45'},{{false,'Money'},2,{false,'"And here is an honest man."'},nil,'6','1'}}},
{{false,'"I dreamt of you. You were selling me my own cat."'},{{{false,'And for how much?'},5,{false,'"Dear. I bargained till morning and got no sleep."'},{mood=4},'356'},{{false,'I am sorry'},4,{false,'"Never mind. The cat was pleased."'},nil,'14'},{{false,'Dreams mean money'},3,{false,'"Whose?"'},nil,'2'}}},
{{false,'"I hear it is hard for you. Take a couple of dollars, pay back some day."'},{{{false,'Take it with thanks'},2,{false,'"Just do not tell my mother."'},{cash=3,mood=2}},{{false,'Refuse'},6,{false,'"Proud. Then at least eat." And puts down a plate.'},{satiety=25},'24'},{{false,'I will work it off'},7,{false,'You chopped the wood. The dollars are honest.'},{cash=3,energy=-12},'2'}},'poor'},
{{false,'"Children ask where money comes from. What do you tell yours?"'},{{{false,'From work'},4,{false,'"So do I. They do not believe it: daddy works, but there is no money."'},nil,'2'},{{false,'From patience'},5,{false,'"I will write it down. I have patience but no interest on it."'},nil,'14'},{{false,'From Father Christmas'},5,{false,'"And who are the taxes from?"'},{mood=4},'35'}},'kids'},
}local bJ={work={2,3,2,2,1,2},town={2,1,3,1,2,3},life={3,2,3,0,2,2},joke={2,1,2,1,3,2},gossip={1,0,3,0,2,3},complain={3,2,2,2,0,1},advice={2,3,2,2,1,3},praise={2,1,2,0,3,1},}i.LIKE=bJ
local cm={{'work',{false,'About work'}},{'town',{false,'About the town'}},{'life',{false,'Ask about their life'}},{'joke',{false,'Tell a joke'}},
{'gossip',{false,'What do people say?'}},{'complain',{false,'Complain'}},{'advice',{false,'Ask for advice'}},{'praise',{false,'Pay a compliment'}}}local ce={{false,'in good spirits'},{false,'as usual'},{false,'weary'},{false,'out of sorts'}}
local function aE(h)return h.cid..':'..h.name end
function i.temper(h)return h.tr or 1 end
function i.moodOf(h)local O=a1(h.cid*31+#h.name*7+h.slot,A()+77,10);return O<=3 and 1 or O<=7 and 2 or O<=8 and 3 or 4 end
local function ba(h)local u=v.Cities()[h.cid]
local H=aI.econState and aI.econState(u)return{npc=h,p=b.person,t=u,m=b.current(),heat=b.heat(b.hero),job=b.Jobs and b.Jobs.current,eco=H and H.mult or 1}end
local function bW(u)local K,x=nil,1e9
local f,e=v.xy(u.cells[1])for p,t in ipairs(v.Cities())do
if t~=u and not t.ghost and t.cells[1]then local o,F=v.xy(t.cells[1]);local s=math.abs(o-f)+math.abs(F-e)+a1(p,A()+3,4);if s<x then K,x=t,s end end
end
return K
end
function i.fill(J,h)local j,u=C(J),v.Cities()[h.cid]if j:find('{o}',1,true)then
local t
for V,s in ipairs(ad.townPeople(h.cid))do if s.name~=h.name and(not t or r(2)==1)then t=s end end
i.other=t and t.name
j=j:gsub('{o} {([^{}|]*)|([^{}|]*)}',function(o,F)return'{o} '..(t and t.fem and F or o)end):gsub('{o}',(t and a_(t.name)or c(false,'A neighbour')))
end
if j:find('{w}',1,true)then local t=bW(u);j=j:gsub('{w}',t and v.title(t)or c(false,'Faraway'))end
j=j:gsub('{h}',a_(b.person.name)):gsub('{m}',(aI.mayor(u):gsub('%%',''))):gsub('{r}',X.craftName(h.craftId)):gsub('{p}',u.items and u.items[1]and v.product(u,1)or'')
return Y.say({j,j},{f=h.fem,c=h.cid})end
local function ar(cI,h,cP)local f,at,a9=ba(h),{},{}for V,s in ipairs(cI)do
local J=type(s[1])=='table'and s[1]or s
local a=J~=s and s[2]if not(a and not a6[a](f))and not(J~=s and s[3]and s[3]~=cP)then
local l=J[1]or J[2]local w=#l*131+(l:byte(8)or 0)*7+(l:byte(-9)or 0)+(l:byte(14)or 0)local aG=false
for V,j in ipairs(i.seen)do if j==w then aG=true;break end end
a9[#a9+1]={J,w}if not aG then at[#at+1]={J,w};if a or(J~=s and s[3])then at[#at+1]=at[#at]end end
end
end
local M=#at>0 and at or a9
if#M==0 then return''end
local z=M[r(#M)]i.seen[#i.seen+1]=z[2]if#i.seen>60 then table.remove(i.seen,1)end
return i.fill(z[1],h)end
i.pick=ar
function i.advice(h)local m,f,u=b.person,ba(h),v.Cities()[h.cid]
local M={}local function am(cK,cs)M[#M+1]={cK,cs}end
if(m.illness or 0)>0 then am('«Вы больны. Сначала врач или лекарство, потом геройство. В обратном порядке бывает один раз».','"You are ill. First a doctor or medicine, then heroics. The other order works only once."')end
if(m.stress or 0)>60 then am('«Нервы у вас натянуты. Баня, прогулка, чай с травами. И ни одного подвига до субботы».','"Your nerves are tight. A bath, a walk, herbal tea. And no feats till Saturday."')end
if m.energy<30 then am('«Ложитесь спать в десять. Открытие простое, а никто не пользуется».','"Go to bed at ten. A simple discovery, and nobody uses it."')end
if not f.job then am('«Загляните в "Дела", потом "Работа", и не гордитесь первым местом: с него уходят, а не начинают с него жизнь».','"Look at Affairs, then Jobs, and do not be proud about the first place: people leave it, they do not start life there."')end
if f.m>=9 and b.Items and not b.Items.hasItem(17)and f.heat<12 then am('«Купите тёплое пальто до морозов. В январе оно стоит столько же, но вы уже кашляете».','"Buy a warm coat before the frosts. In January it costs the same, but you are already coughing."')end
if m.housing=='none'then am('«Снимите угол. Под звёздами красиво, но звёзды не запирают дверь».','"Rent a room. It is pretty under the stars, but stars do not lock the door."')end
if m.cash>600 and not a6.boss(f)then am('«Деньги в кармане худеют. Положите в дело: ларёк небольшой, зато свой».','"Money in a pocket grows thin. Put it into business: a stall is small but your own."')end
if f.job and(m.tenure or 0)>=0 and not m.hasRec then am('«Просите повышение после трёх месяцев и с рекомендацией. Без неё вас слушают вполуха».','"Ask for promotion after three months and with a recommendation. Without it they listen with half an ear."')end
if b.Goods then local z=b.Goods.tip(h.cid);if z then am(z,z)end end
local l=bW(u)if l then
local an=I((aI.meanWeeklyWage(l)or 20)*(aI.econState(l).mult or 1))am('«В городе '..l.ru..' платят около $'..an..' в неделю. '..(l.now>0 and'Делают там: '..b.lower(v.product(l,1))..'».'or'Заводов нет, зато тихо».'),'"In '..l.en..' they pay about $'..an..' a week."')
if a1(h.slot,A(),2)==1 then aB.record(l.id,'jobs',c(false,'about $')..an..c(false,' a week'),h.name,false)end
end
local s=M[(A()+h.slot+#i.seen)%#M+1]i.seen[#i.seen+1]=-A()if#i.seen>60 then table.remove(i.seen,1)end
return c(s[1],s[2])end
function i.open(h)h.tr=h.tr or 1
ad.selectedNpc=h
i.ask,i.said,i.list=nil,nil,nil
i.line=ar(bF,h,h.tr)b.err=nil;b.screen='talk_npc'end
ad.openTalk=i.open
B.mods.social.openTalk=i.open
local function aD(m,cD,cN)m.mood=Q((m.mood or 60)+cD,0,100);m.stress=Q((m.stress or 0)+cN,0,100)end
local function aF(h,q)local a=aB.addContact(h.name,h.role,h.cid,0);a.trust=Q((a.trust or 14)-q,0,100)end
function i.say(h,af)
local m=b.person
if m.energy<4 then b.err=c(false,'You are too tired to talk.');return false end
if not b.Week.spend(30)then return false end
m.energy=G(0,m.energy-3)local aS,aw=h.tr,i.moodOf(h)local R=bJ[af][aS]
local d=aE(h)if i.last[d]==af and R>0 then R=R-1 end
i.last[d]=af
if af=='complain'and aw==4 then R=3 elseif aw==4 and R>1 then R=R-1 elseif aw==1 and R==1 then R=2 end
local W=({[0]=-2,4,7,10})[R]i.said=nil
if af=='joke'then
local ae=r(100)<=30+(m.stats[5]or 5)*4+R*9+(b.Goods and b.Goods.bonus('joke')or 0)i.said=ar(bG,h)i.line=ar(ae and bH or bN,h)W=ae and 6+R*2 or(aw==4 or R==1)and-2 or 1
aD(m,ae and 7 or-2,ae and-6 or 2)elseif af=='life'then
local q=i.known[d]or 0
if q<5 and h.trust>=ck[q+1]and(R>0 or h.trust>=25)then
local b5=bI[q+1]i.known[d]=q+1
i.line=i.fill(b5[(a1(h.cid*7+h.slot,40+q,#b5))],h)W=9
elseif q>=5 then i.line=c(false,'You know this life almost by heart. It is still pleasant to listen.');W=4
else i.line=ar(a4.life,h);W=q==0 and 1 or 2 end
aD(m,3,-3)elseif af=='advice'then i.line=i.advice(h);aD(m,2,-2)elseif R==0 then i.line=ar(a4[af],h);aD(m,-1,1)else
local bY=af=='gossip'and b.Events and b.Events.news
if bY and r(4)==1 then i.line=c(false,'"Heard? ')..bY..c(false,'"')else i.line=ar(bM[af],h,aS)end
if af=='complain'then aD(m,2,-9)else aD(m,4,-3)end
end
if W<0 then aF(h,-W)else
local V,bi=ad.bond(h,I(W*(1+(b.Goods and b.Goods.bonus('charm')or 0)/100)))
if not bi then b.err=c(false,'You have already grown closer today: the rest is just a pleasant talk.')end
end
if af=='gossip'and R>0 and i.other and r(8)==1 then
for V,a in ipairs(aB.contacts)do if a.name==i.other and a.cid==h.cid then a.trust=G(0,(a.trust or 14)-3);i.said=c(false,'Word reached the person you discussed: ')..a_(a.name)..c(false,' -3 trust.')end end
end
i.other=nil
if r(5)<=2 and i.askDay[d]~=A()then i.askDay[d]=A();i.question(h)end
return W
end
function i.question(h,q)local f,M=ba(h),{}for p,s in ipairs(az)do
if not s[3]or a6[s[3]](f)then local aG;for V,j in ipairs(i.seen)do aG=aG or j==100000+p end;if not aG then M[#M+1]=p end end
end
if q==nil and#M==0 then return end
local p=q or M[r(#M)]i.seen[#i.seen+1]=100000+p
if#i.seen>60 then table.remove(i.seen,1)end
i.ask=p;i.askText=i.fill(az[p][1],h)end
i.questions=#az
function i.answer(h,d)local s=az[i.ask or 0];local o=s and s[2][d]
if not o then return false end
local m,T=b.person,o[4]if T and(T.cash or 0)<0 and m.cash<-T.cash then b.err=c(false,'Not enough money.');return false end
return B.tx(function()local q,aS=o[2],tostring(h.tr)if o[5]and o[5]:find(aS,1,true)then q=q+3 end
if o[6]and o[6]:find(aS,1,true)then q=q-4 end
local a=aB.addContact(h.name,h.role,h.cid,0)a.trust=Q((a.trust or 14)+q,0,100)local cO=T and Y.fx(m,T,{n=h.name,f=h.fem,c=h.cid})or''i.said=nil
i.line=i.fill(o[3],h)..' '..c(false,'Trust ')..(q>0 and'+'or'')..q..'. '..cO
i.ask=nil
return true
end)end
local function cz(h)local m=b.person
if m.energy<10 then b.err=c(false,'You need at least 10 energy.');return end
if m.learnDay==b.elapsed then b.err=c(false,'Enough lessons for today.');return end
if not b.Week.spend(60)then return end
m.learnDay=b.elapsed;m.energy=G(0,m.energy-7)local cB=X.gainCraft(m,h.craftId,h.trust>=55 and 3 or 2)local n=b.Jobs and b.Jobs.current
if n and n.craftId==h.craftId then n.weeklyPay=b.Jobs.effectivePay(m,n.basePay,h.craftId)end
ad.bond(h,5)i.said=nil
i.line=X.craftName(h.craftId)..': '..(cB or X.craftLevel(m,h.craftId))..'/100. '..({c(false,'"Remember it with your hands, not your head."'),c(false,'"Again. And again. Now it is almost not a shame."'),c(false,'"Who taught you that? Oh, I did, yesterday."'),c(false,'"Spoiled it? Good. It is educational damage."')})[A()%4+1]
end
local function cA(h)local m=b.person
if m.cash<4 then b.err=c(false,'You need $4.');return end
if not b.Week.spend(60)then return end
m.cash=m.cash-4;m.satiety=Q((m.satiety or 50)+32,0,100);m.mood=Q((m.mood or 60)+7,0,100)local V,bi=ad.bond(h,13)
local b2=b.Items and b.Items.weeklyRoomRent(v.Cities()[h.cid])if b2 then aB.record(h.cid,'rent','$'..b2..c(false,'/wk'),h.name,false)end
i.said=nil
i.line=not bi and c(false,'Another lunch. Nice, but friendship does not grow twice a day.')
or({c(false,'You ate the soup in silence and argued about the compote.'),c(false,'You shared lunch and talked about how the town lives.'),c(false,'The cutlets were of different sizes. You got the bigger one.'),c(false,'"You pay? Then a pie as well."')})[A()%3+1]
end
local function cx(h)local m=b.person
if A()-(ad.helpedDay[h.name]or-99)<14 then b.err=c(false,'This friend helped you recently. Wait a couple of weeks.');return end
B.tx(function()ad.helpedDay[h.name]=A();m.hasRec=true
if m.cash<15 then m.cash=m.cash+12 end
b.log(c(false,'Friends'),h.name..c(false,' gave a recommendation.'))i.said=nil;i.line=c(false,'"Anything for a friend. I will put in a word for you." You have a recommendation.')
end)end
function i.give(h,aP)local D,m=b.Goods,b.person
local d=aE(h)if A()-(i.gift[d]or-99)<7 then b.err=c(false,'One present a week, or it looks like a bribe.');return false end
local R,aQ=D.liking(aP,h.tr)
return B.tx(function()if not D.take(aP)then return false end
i.gift[d]=A()local q=R==0 and-2 or P(18,I((5+aQ^0.5*2)*(R==2 and 1.4 or 0.8)))local a=aB.addContact(h.name,h.role,h.cid,0)a.trust=Q((a.trust or 14)+q,0,100)i.list,i.said=nil,nil
i.line=i.fill(R==2 and{false,'"For me? How did you know!" The present goes to the best place, facing the guests.'}or R==1 and{false,'"Thank you, you should not have." The eyes say: you should, but perhaps something else.'}
or{false,'"Oh... thank you." The present goes into a cupboard where others like it live.'},h)..' '..c(false,'Trust ')..(q>0 and'+'or'')..q..'.'if b.Family and b.Family.p and b.Family.p.n==h.name and q>0 then b.Family.p.love=Q(b.Family.p.love+E(q/2),0,100)end
return true
end)end
local function aC()local h,m=ad.selectedNpc,b.person
if not h or not m then b.screen='place';return end
h.trust=ad.findTrust(h.cid,h.name);h.tr=h.tr or 1
local aw=i.moodOf(h)b.header(h.name,h.age..c(false,' y · ')..h.role)
b.card(8,68,116,132)b.Face.who(11,75,1.1,h,aw==1 and 1 or aw==4 and 2 or nil)b.bold(134,72,ad.friendTier(h.trust),220,20);b.text(360,75,h.trust..'/100',106,17,true)b.box(134,100,332,12);b.ink(136,102,E(328*Q(h.trust,0,100)/100),8)b.text(134,120,h.trait,332,18);b.text(134,145,c(false,'Today ')..C(ce[aw]),332,17)
b.text(134,170,h.place..c(false,' · known of their life: ')..(i.known[aE(h)]or 0)..'/5',332,16)local e=210
if i.said then e=b.wrap(i.said,e,448,22,3)+4 end
if i.line then e=b.wrap(i.line,e,448,25,i.said and 4 or 6)+4 end
if i.ask then
e=b.wrap(i.askText,G(e+4,300),448,26,5)+10
for d,o in ipairs(az[i.ask][2])do b.btn(8,e,464,58,C(o[1]),function()i.answer(h,d)end);e=e+64 end
b.bottom(function()i.ask=nil end);return
end
if i.list then
local M=b.Goods.gifts()
b.bold(16,366,c(false,'What to give?'),448,20)if#M==0 then b.wrap(c(false,'Nothing to give. Sweets, flowers, books and trifles are sold in shops, each town has its own.'),396,448,25)end
for d=1,P(8,#M)do local x=b.Items.def(M[d]);b.btn(8+(d-1)%2*236,396+E((d-1)/2)*58,228,52,c(x[2],x[3]),function()i.give(h,M[d])end)end
b.bottom(function()i.list=nil end);return
end
e=366
b.text(16,e-2,c(false,'Talk, half an hour:'),448,16)
for d,s in ipairs(cm)do b.btn(8+(d-1)%2*236,e+19+E((d-1)/2)*49,228,44,C(s[2]),function()i.say(h,s[1])end)end
e=e+219
local ai={{c(false,'Learn the trade'),cz},{c(false,'Lunch · $4, 1 h'),cA}}if b.Goods then ai[#ai+1]={c(false,'Give a present...'),function()i.list=true end}end
if h.trust>=55 then ai[#ai+1]={c(false,'Ask for help'),cx}end
local aA=b.Family
if aA and aA.p and aA.p.n==h.name then ai[#ai+1]={c(false,'Family'),b.go('family')}elseif aA and aA.canCourt(h)then ai[#ai+1]={c(false,'Date · 2 h, $4'),function()aA.court(h)end}end
local l=#ai>4 and 152 or 228
local bp=#ai>4 and 3 or 2
for d,o in ipairs(ai)do b.btn(8+(d-1)%bp*(l+4+(bp==2 and 4 or 0)),e+E((d-1)/bp)*49,l,44,o[1],function()o[2](h)end)end
b.bottom(function()b.open('place',3)end)end
local bK={{{false,'"{h}, I am bad at asking, so quickly: I need ${a}. My daughter has coughed for three weeks and the doctor without money only sympathises. I will repay in two weeks."'},
{false,'Comes at night, crumpling a hat. "Teeth. All at once. ${a} and I am human again. I will pay back in two weeks, not in teeth."'},{false,'"The cow is ill, and she is our breadwinner. The vet wants ${a}, I will settle in two weeks."'}},
{{false,'"The landlord put my case on the stairs. The case does not complain, but I would rather not. I need a ${a} deposit for two weeks."'},
{false,'"The pawnshop holds my tools, and without them I am just a man in an apron. ${a} and I redeem them. Will you vouch?"'}},{{false,'"The roof slid off last night. Literally: it is in the garden. One day off, four hands and ${a} for nails."'},
{false,'"The stove fell apart, the children sleep in coats. There is brick and clay, I need hands and ${a} for the pipe."'}},{{false,'"My mother-in-law is moving. Three carts, and every pot is a memory. I need hands and ${a} for a cart."'},
{false,'"I bought a piano. Cheap, because of the fourth floor. ${a} for straps and the porters, and will you help carry it?"'}},{{false,'"My son has an exam tomorrow and I have a shift. Will you stand in? It costs you ${a}, me a son."'},
{false,'"I am to be a witness at a wedding, and the foreman says: marry on Sunday. Stand in for me? It is ${a} of yours."'}},{},}function i.request(bq,bR)
local M=bK[bq.tpl or 0]if not M or#M==0 then return bR end
local d=(#bq.name+(ad.lastReqDay or 0))%(#M+1)if d==0 then return bR end
local j=C(M[d]):gsub('{h}',a_(b.person.name)):gsub('{a}',tostring(bq.amt))return Y.say({j,j},{})end
i.pools={HELLO=bF,SAY=bM,BAD=a4,JOKE=bG,LAUGH=bH,SILENCE=bN,LIFE=bI,ASK=az,REQ=bK}
local function b3()i.askDay={};i.seen,i.known,i.gift,i.last,i.ask,i.line,i.said,i.list={},{},{},{},nil,nil,nil,nil end
B.reg('talk',{reset=b3,week_end=function()for d,x in pairs(i.gift)do if A()-x>30 then i.gift[d]=nil end end;i.askDay={}end,
extra=function()return{s=i.seen,k=i.known,g=i.gift}end,setExtra=function(f)b3();i.seen,i.known,i.gift=f.s or{},f.k or{},f.g or{}end,screens={talk_npc=aC},})
end
