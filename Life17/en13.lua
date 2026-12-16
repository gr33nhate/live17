local w=L17
do
local a=w.V
local N,M,z,D,O=w.math.fl,w.math.min,w.math.max,w.math.round,w.math.clamp
local b,ak=a.L,a.roll
local m,dr,W,L,az,aJ,aT=a.World,a.Know,a.Hero,a.Scene,a.Week,a.EduLaw,a.Civic
local q=L.dice
local function y(C)return b(C[1],C[2])end
local function A()return a.elapsed or 0 end
local f
local function aA()return{rep=0,heat={},gang={},turf={},dead={},kills=0,jobs=0,last=-9,cop={}}end
f=aA()local k={}a.Street=k
function k.get()return f end
local function bK(g)local u=m.Cities()[g or 0];return u and u.country or m.C(a.hero)end
local function aO(g)return f.heat[bK(g)]or 0 end
k.heat=aO
local function ah(g,j)local e=bK(g);f.heat[e]=O(aO(g)+(f.cop[g]and j>0 and D(j/2)or j),0,100)end
local function V(j)f.rep=O(f.rep+j,0,100);if j>0 then a.Odds.xp(M(12,j*2))end end
k.name=V
local function aP(c)return a.Odds.s(1)*2+a.Odds.s(2)+a.Odds.s(3)+(c.inj and-12 or 0)+N(W.craftLevel(c,24)/4)+N(f.rep/8)end
local function aW()return a.Goods and a.Goods.has('safe')and 8 or 0 end
local function be()local j=0;for G,s in ipairs(f.gang)do j=j+s.s end;return j end
local function c0()local j=0;for G,C in pairs(f.turf)do if C>=100 then j=j+1 end end;return j end
function k.title()local d=c0()return d>=3 and b(false,'king of the streets')or d>0 and b(false,'boss of a town')or f.rep>=50 and b(false,'people step aside')or f.rep>=20 and b(false,'a known name')or f.rep>0 and b(false,'small fry')or b(false,'clean hands')
end
function k.boss(g)local u=m.Cities()[g]local j=(f.dead[g]or 0)local cX=y(({{false,'Sava'},{false,'Foma'},{false,'Arkady'},{false,'Miron'},{false,'Luka'},{false,'Klim'}})[ak(g*7,731+j,6)])local c7=y(({{false,'the Tailor'},{false,'Crosseye'},{false,'the Bookkeeper'},{false,'the Quiet'},{false,'the Butcher'},{false,'the Fiddler'},{false,'the Nail'}})[ak(g*11,733+j,7)])
return cX..' '..c7,12+u.class*14+(10-(u.d and u.d.safe or 5))*3+ak(g,735+j,15)end
local function al(g,cM,cW,cR,cI)local e=a.Odds.caught(g,14+(cI or 0))if q(100)>e then return false end
aJ.openCase(g,cM,cW,cR,3);a.Politics.addFame(g,-5);return true
end
local function aM(K,c4)local c=a.person
if a.jailed and a.jailed()then return false end
if c.energy<K+8 then a.err=b(false,'No strength for such a job.');return false end
if f.last==A()then a.err=b(false,'Enough for today. The greedy are caught first.');return false end
return az.spend(c4)end
local function aQ(c,j)c.cash=c.cash+j;f.got=(f.got or 0)+j end
local function cj(S,j)return z(1,D(j*({0,0.7,1,1.5})[S+1]))end
function k.pocket()local g,c=m.S(a.hero),a.person
if not aM(8,60)then return false end
return w.tx(function()
f.last=A();f.jobs=f.jobs+1;c.energy=c.energy-8;ah(g,3)return a.Hands.gig('purse',{id='purse',c=g,lv=M(3,m.Cities()[g].class),dark=1,back='street'})end)end
function k.shoplift()local g,c=m.S(a.hero),a.person
if not aM(10,60)then return false end
return w.tx(function()f.last=A();f.jobs=f.jobs+1;c.energy=c.energy-10;ah(g,4)return a.Hands.gig('shelf',{id='shelf',c=g,lv=1,dark=1,back='street'})end)end
local function cU()local a8,ba=a.Gigs.ENDS,a.Gigs.NAMES
ba.purse,ba.shelf,ba.burgle,ba.big={false,'Picking pockets'},{false,'Shoplifting'},{false,'The back door'},{false,'The strongroom lock'}
a8.purse=function(e,S,P)if S>0 then local j=cj(S,3+q(5)+m.Cities()[P.c].class*4);aQ(a.person,j);V(1);return b(false,'The purse held ')..a.dollars(j)..b(false,' and a stranger\'s comb.')end
if e.quit then return b(false,'At least your conscience will sleep.')end
return al(P.c,b(false,'Pickpocketing'),12,7,22)and b(false,'You were taken to the station, there will be a trial.')or b(false,'You broke free and did not look back for two blocks.')
end
a8.shelf=function(e,S,P)if S>0 then
local j=cj(S,5+q(5)+m.Cities()[P.c].class*5);aQ(a.person,j);V(1);a.person.rations=(a.person.rations or 0)+1
return b(false,'The things went for ')..a.dollars(j)..b(false,', and the sausage stayed with you.')..(S==1 and al(P.c,b(false,'Shoplifting'),16,8,-6)and b(false,' The owner remembered your face. There will be a trial.')or'')
end
if e.quit then return b(false,'The change was right.')end
return al(P.c,b(false,'Shoplifting'),16,8,24)and b(false,'The station is across the road. There will be a trial.')or b(false,'You were chased out with a broom. A new one, from the same shop.')
end
a8.burgle=function(e,S,P)if S>0 then k.enter(P.k,P.c,S);P.back='burgle';return b(false,'The door opened. The house sleeps.')end
if e.quit then return''end
return al(P.c,b(false,'Attempted burglary'),25,9,4)and b(false,'A neighbour with a lantern heard the creak. There will be a trial.')or b(false,'The dog behind the fence kept a tactful silence.')
end
a8.big=function(e,S,P)return k.raid(P.k,P.p,S)end
end
function k.mug()local g,c=m.S(a.hero),a.person
if not aM(16,90)then return false end
f.last=A();f.jobs=f.jobs+1;c.energy=c.energy-16
local v=q(5)f.mark={k=v,n=6+q(8)+m.Cities()[g].class*5+(v==2 and 14 or 0)}
L.push('st_mug'..v,{m=f.mark.n});a.screen='scene'return true
end
local function bS(aN)return function(c)local g=m.S(a.hero)or 1
local j=f.mark and f.mark.n or 8
local J=q(100)local bV=({20,5,45,10,60})[f.mark and f.mark.k or 1]ah(g,8+aN*8)if aN==2 and J<=12+N(bV/4)then
f.kills=f.kills+1;V(8);aQ(c,j);ah(g,30);c.stress=O(c.stress+35,0,100);c.mood=O((c.mood or 60)-30,0,100);f.ghost=A()+10+q(20)local e=al(g,b(false,'Murder'),200,90,25)if a.Past then a.Past.add(b(false,'A night after which you no longer sleep well.'),true)end
return b(false,'The man fell and did not get up. You have ')..a.dollars(j)..b(false,' and his watch. It is still ticking.')..(e and b(false,' You were seen.')or'')elseif J<=48+aP(c)+aN*14+aW()-bV then
aQ(c,j);V(2+aN);c.stress=O(c.stress+6+aN*5,0,100)local e=al(g,b(false,'Robbery'),40+j,10+aN*9)return b(false,'You took ')..a.dollars(j)..'. '..(e and b(false,'A policeman stood at the corner.')or b(false,'The steps died away.'))
end
c.health=z(6,c.health-6-N(bV/5));V(-1)local e=al(g,b(false,'Attempted robbery'),30,7,12)return b(false,'The wrong man. He broke your lip and your pride.')..(e and b(false,' Then came the police station.')or'')
end
end
local cA={{{false,'A clerk with a case. He holds it like a child.'}},{{false,'A gentleman in a good coat, tipsy. He sings and greets the lamps.'}},
{{false,'A docker after his shift. His shoulders do not fit the lane.'}},{{false,'An old woman with a bundle. She looks straight at you: "Whose boy are you?"'}},
{{false,'A retired soldier, marching in step with himself.'}},}for d,s in ipairs(cA)do
L.add({['st_mug'..d]={t={false,'The lane'},x=s[1],o={{{false,'Ask nicely'},bS(0)},{{false,'Push against the wall'},bS(1)},{{false,'Draw a knife'},bS(2)},
d==4 and{{false,'Carry the bundle home for her'},{mood=14,honor=2,satiety=25},{false,'She fed you at home and hid her purse before your eyes, without shame.'}}or{{false,'Let him pass'},{stress=-2},{false,'He never learned what kind of evening it was.'}}}}})
end
local b5={{false,'Hall'},{false,'Kitchen'},{false,'Parlour'},{false,'Bedroom'},{false,'Study'},{false,'Attic'}}local b3={{{false,'an umbrella and change in a coat'},3},{{false,'silver spoons, one bent'},8},{{false,'a mantel clock'},12},
{{false,'a box of rings'},24},{{false,'an envelope under the bills'},30},{{false,'a box of old letters, coins beneath'},9},}local b0={{false,'a cottage on the outskirts'},{false,'a flat above a shop'},{false,'the doctor\'s house'},{false,'the factory owner\'s mansion'}}
function k.burgle(d)local g,c=m.S(a.hero),a.person
if d>m.Cities()[g].class+1 then a.err=b(false,'There are no such houses here.');return false end
if not aM(20,150)then return false end
return w.tx(function()f.last=A();f.jobs=f.jobs+1;c.energy=c.energy-20
return a.Hands.gig('lock',{id='burgle',c=g,k=d,lv=d>=3 and 2 or 1,dark=1,back='street'})end)end
function k.enter(d,g,S)return w.tx(function()f.h={k=d,c=g,noise=0,wake=40+q(45)-d*5+(S or 1)*6,got=0,seen={},dog=d>=3 and q(2)==1 and q(5)+1 or nil,note=b(false,'The window gave way. The house sleeps. A clock ticks and somebody breathes.')}
a.screen='burgle';return true
end)end
local function aE(o,a7)local c=a.person
o.over=true;ah(o.c,a7 and 14 or 7);aQ(c,o.got)if o.got>0 then V(a7 and 1 or 3)end
o.case=al(o.c,b(false,'Burglary'),40+o.got,12+o.k*4,a7 and 35 or-12)
a.log(b(false,'Night'),b(false,'A stranger\'s house. Taken: ')..a.dollars(o.got)..'.')end
function k.search(r)local o,c=f.h,a.person
if not o or o.over or o.seen[r]or o.up then return end
w.tx(function()o.seen[r]=true
local de=a.Odds.s(3)*1.5+W.craftLevel(c,24)/10+(a.Odds.has('soft')and 4 or 0)
o.noise=o.noise+z(3,({5,12,12,20,14,17})[r]+q(9)-D(de))local C=D(b3[r][2]*(0.5+o.k*0.55)*(40+q(80))/100)if o.dog==r then o.noise=o.noise+18;o.note=b(false,'Two eyes opened in the dark. A dog. It is still thinking.')
elseif q(5)==1 then o.note=b(false,'Nothing here, only a floorboard sighed.')else o.got=o.got+C;o.note=b(false,'Found: ')..y(b3[r][1])..', '..a.dollars(C)..'.'end
if o.noise>=o.wake then o.up=true;o.note=o.note..b(false,' A bed creaked upstairs. A light came on.')end
return true
end)end
function k.awake(t)local o,c=f.h,a.person
w.tx(function()local J=q(100)if t==1 then
if J<=a.Odds.run(68)then o.note=b(false,'A fence, a garden, somebody\'s washing on your shoulders. Away.');aE(o,q(2)==1)
else o.got=N(o.got/2);c.health=z(5,c.health-12);o.note=b(false,'A bad jump from the window, half of the loot stayed in the flower bed.');aE(o,true)end
elseif t==2 then
if J<=a.Odds.sneak(52)then o.up,o.noise=nil,z(10,o.noise-25);o.note=b(false,'The owner stood two steps away with a lamp, yawned and left.')
else o.note=b(false,'Your boots showed under the curtain. The owner politely asked them to come out.');o.got=0;aE(o,true)end
else
ah(o.c,15)if J<=8+o.k*2 then
f.kills=f.kills+1;f.ghost=A()+10+q(20);V(6);c.stress=O(c.stress+35,0,100);c.mood=O((c.mood or 60)-30,0,100);ah(o.c,25)
o.note=b(false,'The lamp fell and went out. The owner lay still. A child began to cry.');aE(o,true)aJ.openCase(o.c,b(false,'Murder'),150,60,5);o.case=true
elseif J<=50+aP(c)+aW()then o.note=b(false,'A short struggle in the dark. You are stronger, the door is nearer.');aE(o,true)
else c.health=z(5,c.health-20);o.got=0;o.note=b(false,'The owner had a gun and steady hands. Only salt, but well aimed.');aE(o,true)end
end
return true
end)end
local function cT()
local o=f.h
if not o then a.screen='street';return end
a.header(b(false,'A stranger\'s house'),y(b0[o.k]))a.line(20,150,240,78);a.line(240,78,460,150);a.line(20,151,240,79);a.line(240,79,460,151);a.ink(372,86,22,42)local cE={{34,262,130,100},{164,262,140,100},{304,262,142,100},{34,152,200,110},{234,152,212,110},{150,100,180,52}}
for r,J in ipairs(cE)do
local n,i,h,p=J[1],J[2],J[3],J[4]if r<6 then a.box(n,i,h,p);a.box(n+1,i+1,h-2,p-2)end
if not o.seen[r]then for d=1,N((h+p)/13)do local t=d*13;local bX,bY=M(t,h),z(0,t-h);local dp,dq=z(0,t-p),M(t,p);if r<6 then a.line(n+bX,i+bY,n+dp,i+dq)end end end
a.cut(n+h/2-56,i+p/2-15,112,30);a.text(n+h/2-56,i+p/2-11,y(b5[r]),112,18,true)if o.seen[r]and r<6 then a.ink(n+h/2-1,i+3,2,10);a.ink(n+h/2-9,i+13,18,4)end
if not o.over and not o.up then a.hit(n,i,h,p,function()k.search(r)end,y(b5[r]))end
end
a.ink(20,362,440,4)
a.bar(378,b(false,'Noise'),M(100,o.noise),100)a.bold(16,406,b(false,'In the bag: ')..a.dollars(o.got),448,20)local i=a.wrap(o.note,436,444,25,4)+8
if o.over then
a.wrap(o.case and b(false,'You were recognised. Court in three days.')or b(false,'In the morning the paper will say "persons unknown". That is you.'),i,444,25)
a.btn(8,610,464,68,b(false,'Into the night'),function()w.tx(function()f.h=nil end);a.screen='street'end)elseif o.up then
for d,I in ipairs({{false,'Run'},{false,'Hide'},{false,'Fight'}})do a.btn(8,548+(d-1)*46,464,43,y(I),function()k.awake(d)end)end
else
a.text(16,580,b(false,'Tap a room to search it.'),448,18)a.btn(8,610,464,68,b(false,'Enough, we leave'),function()w.tx(function()aE(o);o.note=b(false,'You closed the window behind you. Good manners.')return true end)end)
end
end
local b1={{false,'Awl'},{false,'Beard'},{false,'Student'},{false,'Red Rose'},{false,'Sailor'},{false,'Vixen'},{false,'Brick'},{false,'Mute'},{false,'Countess'},{false,'Baker'}}function k.recruits(g)local Z,aF={},a.year*12+a.current()
for d=1,3 do local r=ak(g*19+d,aF,#b1);local j=y(b1[r]);local bE
for G,s in ipairs(f.gang)do if s.n==j then bE=true end end;for G,s in ipairs(Z)do if s.n==j then bE=true end end
if not bE then Z[#Z+1]={n=j,f=r==4 or r==6 or r==9,s=8+ak(g+d*5,aF+1,22),l=60,c=g}end end
return Z
end
function k.hire(s)local c=a.person;local bB=s.s*2
if#f.gang>=5 then a.err=b(false,'Five is plenty: the table is full.');return false end
if f.rep<5 then a.err=b(false,'"And who are you?" First make a name by deeds.');return false end
if c.cash<bB then a.err=b(false,'An advance: ')..a.dollars(bB)..'.';return false end
return w.tx(function()c.cash=c.cash-bB;f.gang[#f.gang+1]=s;a.err=s.n..b(false,' is with you now.');return true end)end
local br={{{false,'The jeweller'},1,90,25},{{false,'The mail car'},2,220,45},{{false,'The bank'},3,520,70}}
local bw={{{false,'At night, by the roof'},-10,0.8},{{false,'By day, masked and fast'},12,1.15},{{false,'Dressed as cash guards'},0,1}}function k.big(d,bk)local g,c=m.S(a.hero),a.person
local x,p=br[d],bw[bk]
if#f.gang<d then a.err=b(false,'People needed: ')..d..'.';return false end
if f.bigDay and A()-f.bigDay<30 then a.err=b(false,'After the last job wait days: ').. 30-(A()-f.bigDay)..'.';return false end
if not aM(35,240)then return false end
return w.tx(function()f.last,f.bigDay=A(),A();f.jobs=f.jobs+1;c.energy=c.energy-35;f.pick=nil
return a.Hands.gig('lock',{id='big',c=g,k=d,p=bk,lv=2,dark=1,back='street'})end)end
function k.raid(d,bk,S)local g,c=m.S(a.hero)or 1,a.person
local x,p=br[d],bw[bk]return w.tx(function()local U=q(100)<=O(34+be()-x[4]+aP(c)/2-p[2]-N(aO(g)/4)+(S-1)*14+(a.Odds.s(4)-5)*3,6,90)ah(g,25+d*10)local v=y(x[1])..'. 'if U then
local j=D(x[3]*p[3]*(70+q(60))/100);local am=D(j/(1+#f.gang*0.5));aQ(c,am);V(6+d*4)
for G,s in ipairs(f.gang)do s.l=M(100,s.l+10);s.s=M(60,s.s+2)end
v=v..b(false,'Clean. In all ')..a.dollars(j)..b(false,', your share ')..a.dollars(am)..'.'else
c.health=z(5,c.health-10-q(15));local s=f.gang[q(#f.gang)]
v=v..b(false,'The bell rang. It was a fight to the corner. ')if s and q(2)==1 then for r,n in ipairs(f.gang)do if n==s then table.remove(f.gang,r);break end end;v=v..s.n..b(false,' did not come back.')end
end
if al(g,b(false,'Armed raid'),150,45,U and 0 or 30)then v=v..b(false,' You were identified, a trial follows.')end
a.log(b(false,'Raid'),v)return v
end)end
function k.fight(bW)local g,c=m.S(a.hero),a.person
local au,bp=k.boss(g)if#f.gang<1 and bW~=3 then a.err=b(false,'Nobody takes the streets alone. Gather people.');return false end
if not aM(28,180)then return false end
return w.tx(function()f.last=A();c.energy=c.energy-28
local cl=be()+aP(c)/2+aW()+(f.turf[g]or 0)/4
local v
if bW==2 then
if q(100)<=a.Odds.calc(34+N(f.rep/3),{{k=5,w=5},{k=4,w=2}})then local j=12+q(10);f.turf[g]=M(90,(f.turf[g]or 0)+j);v=au..b(false,' gave up the market. The tea was strong and all hands were on the table.')
else V(-2);v=au..b(false,' listened, laughed and poured your tea into the ficus.')end
elseif bW==1 then
ah(g,12)if q(100)<=O(50+cl-bp,8,92)then local j=18+q(14);f.turf[g]=M(100,(f.turf[g]or 0)+j);V(4);v=b(false,'Two streets are yours. The lamps there are lit at your word now.')
else c.health=z(5,c.health-10-q(12));f.turf[g]=z(0,(f.turf[g]or 0)-10);for G,s in ipairs(f.gang)do s.l=s.l-8 end;v=b(false,'You fell back through the yards. ')..au..b(false,' did not even leave his house.')end
else
ah(g,35)if q(100)<=O(22+cl-bp/2,5,80)then
f.kills=f.kills+1;f.dead[g]=(f.dead[g]or 0)+1;f.turf[g]=M(100,(f.turf[g]or 0)+45);V(14);c.stress=O(c.stress+30,0,100);f.ghost=A()+8+q(20)v=au..b(false,' no longer rules these streets. There were many flowers at the funeral and everyone watched you.')
if a.Past then a.Past.add(m.title(m.Cities()[g])..b(false,': the old street boss is gone.'),true)end
if al(g,b(false,'Murder'),200,100,15)then v=v..b(false,' So did the police.')end
elseif q(100)<=22 then c.health,c.alive,c.deathCause=0,false,'violence';c.deathNote=au..b(false,' was waiting. The chair opposite had been drawn back.');aJ.checkDeathBio();return true
else c.health=z(4,c.health-35);V(-3);f.vend=A()+5+q(12);v=au..b(false,' survived and remembers. You had to be stitched up too.')end
end
if(f.turf[g]or 0)>=100 and not f.crown then f.crown=true;if a.Past then a.Past.add(b(false,'The streets of ')..m.title(m.Cities()[g])..b(false,' are yours now.'))end end
a.log(b(false,'Street'),v);a.err=v
return true
end)end
function k.bribe()local g,c=m.S(a.hero),a.person;local e=30+m.Cities()[g].class*25
if f.cop[g]then w.tx(function()f.cop[g]=nil end);return true end
if c.cash<e then a.err=b(false,'The police chief values himself at ')..a.dollars(e)..'.';return false end
return w.tx(function()c.cash=c.cash-e;f.cop[g]=true;ah(g,-20);a.err=b(false,'The envelope vanished in the desk. The station now sees poorly.');return true end)end
function k.income(g)local u=m.Cities()[g];local C=f.turf[g]or 0;return D(C/100*(6+u.class*11)*(C>=100 and 1.4 or 1))end
local function cY(c,t)if a.Odds.hit((a.Odds.run(62)))then return b(false,'You ran until the town ended. Then you came back.')end;c.cash=z(0,c.cash-t.m);c.health=z(6,c.health-12);return b(false,'They caught you at the second corner. You lost ')..a.dollars(t.m)..'.'end
local function cK(c,t)if q(100)<=22+aP(c)+aW()then V(2);local j=q(9);c.cash=c.cash+j;return b(false,'Two are down, the third apologises. They had ')..a.dollars(j)..'.'end
if q(100)<=4 then a.Body.die('crime',b(false,'The wallet should have been given up. It held ')..a.dollars(t.m)..'.');return''end
c.cash=z(0,c.cash-t.m);return a.Body.hurt(c,q(2)==1 and'ribs'or'head',b(false,'There were three. They took ')..a.dollars(t.m)..'.')or b(false,'There were three.')end
L.add({st_hit={t={false,'A lane without lamps'},x={false,'Three men left the wall. "Good evening. What have you in your pockets?" They ask as if they knew the answer.'},o={
{{false,'Give them the wallet'},function(c,t)c.cash=z(0,c.cash-t.m);c.stress=O(c.stress+10,0,100);return b(false,'They took ')..a.dollars(t.m)..b(false,'. One wished you a good evening and seemed to mean it.')end},
{{false,'Run'},cY},{{false,'Fight'},cK},{{false,'Talk them out of it'},function(c,t)if a.Odds.hit((a.Odds.talk(m.S(a.hero)or 1,30)))then a.Odds.xp(5);return b(false,'In ten minutes they were complaining to you about their boss. One asked for advice on marriage.')end;c.cash=z(0,c.cash-t.m);c.stress=O(c.stress+6,0,100);return b(false,'"Speaks well. A pity he is rich." They took ')..a.dollars(t.m)..'.'end},
{{false,'Say your name'},function(c,t)if f.rep>=20 then V(1);return b(false,'Silence. Then they walked you home and carried your bag.')end;c.cash=z(0,c.cash-t.m);return b(false,'The name told them nothing. The wallet told more: ')..a.dollars(t.m)..'.'end}}},
st_home={t={false,'Strange footprints'},x={false,'The door is open, drawers on the floor. The thief finished your soup and washed the plate.'},o={{{false,'Tell the police'},function(c,t)c.cash=z(0,c.cash-t.m);if q(4)==1 then c.cash=c.cash+t.m;return b(false,'Found in a day: the thief came back for the recipe.')end;return b(false,'Stolen: ')..a.dollars(t.m)..b(false,'. The station wrote it down and sighed.')end},
{{false,'Fit a good lock · $6'},function(c,t)c.cash=z(0,c.cash-t.m-6);f.lock=A()+360;return b(false,'Stolen: ')..a.dollars(t.m)..b(false,'. The new lock will guard what is left for a year.')end},
{{false,'Ask in the street'},function(c,t)if f.rep>=15 then return b(false,'By evening it all lay at the door with a note: "wrong address".')end;c.cash=z(0,c.cash-t.m);return b(false,'The street shrugged.')end}}},
st_ghost={t={false,'No sleep'},x={false,'For the third night you hear a stranger\'s watch ticking. You sold it a week ago.'},o={{{false,'Take money to the family'},function(c)local j=M(c.cash,40);c.cash=c.cash-j;c.mood=O((c.mood or 60)+12,0,100);c.stress=O(c.stress-15,0,100);return b(false,'You left ')..a.dollars(j)..b(false,' at the door. The ticking grew softer.')end},
{{false,'Drink and forget'},{health=-6,mood=4,cash=-4},{false,'You forgot all but that.'}},{{false,'Give yourself up'},function(c)aJ.openCase(m.S(a.hero)or 1,b(false,'Confession'),20,40,2);c.stress=O(c.stress-40,0,100);return b(false,'The detective poured tea. You slept at last, on a chair.')end}}},
st_vend={t={false,'A return visit'},x={false,'At night a stone came through the window, wrapped in a map of the town. Your house is circled.'},o={{{false,'Strike first'},function(c)if q(100)<=35+be()then V(6);return b(false,'By morning the map had been redrawn.')end;c.health=z(5,c.health-22);return b(false,'They were waiting for just that.')end},
{{false,'Pay for peace · $40'},{cash=-40,stress=-6},{false,'They sent you a new pane. With a letter cut into it.'}},{{false,'Leave for a while'},{stress=6},{false,'A suitcase under the bed was always a good idea.'}}}},
st_kid={t={false,'An apprentice'},x={false,'A boy of twelve wants to join the gang. He says he has stolen a tram. The tram was returned.'},o={{{false,'Lead him to school by the ear'},{mood=10,honor=3},{false,'The teacher asked if you had studied here. You had.'}},
{{false,'Let him carry notes'},function()V(2);return b(false,'He read the notes and corrected the spelling.')end}}},})local function a_(c)if not c.alive or a.noEvents or L.q[1]or a.jailed and a.jailed()then return end
local g,u=m.S(a.hero),m.city(a.hero)if f.ghost and A()>=f.ghost then f.ghost=nil;L.push('st_ghost',{});return end
if f.vend and A()>=f.vend then f.vend=nil;if g then L.push('st_vend',{})end;return end
if not g or u.ghost or not u.d or A()<(f.hit or 12)then return end
local bx=7-u.d.safe
if bx<=0 then return end
if c.cash>=4 and q(1000)<=D(bx*1.5*((f.turf[g]or 0)>=60 and 0.2 or 1)*(a.Goods and a.Goods.has('safe')and 0.6 or 1)*a.Odds.prey()/100)then
f.hit=A()+25;L.push('st_hit',{m=M(120,z(3,D(c.cash*(15+q(20))/100)))})
elseif(c.housing=='own'or c.housing=='rent')and c.cash>=10 and A()>(f.lock or 0)and q(1000)<=bx then
f.hit=A()+25;L.push('st_home',{m=M(90,z(3,D(c.cash*0.2)))})end
end
local function as(c,bL)for e,C in pairs(f.heat)do local j=C-(bK(m.S(a.hero))==e and 3 or 8);f.heat[e]=j>0 and j or nil end
if not c.alive then return end
local ae=0
local bI=a.jailed and a.jailed()for g,C in pairs(f.turf)do
ae=ae+k.income(g)if bI or#f.gang==0 or m.S(a.hero)~=g then C=C-(#f.gang>0 and A()%14<7 and 0 or 1)elseif C>=100 then C=101 end
f.turf[g]=C>0 and M(100,C)or nil
end
for g in pairs(f.cop)do local e=4+m.Cities()[g].class*4;if c.cash>=e then c.cash=c.cash-e else f.cop[g]=nil end end
local aq=0;for G,s in ipairs(f.gang)do aq=aq+3+N(s.s/8)end
if bI then aq=0;for G,s in ipairs(f.gang)do s.l=s.l-1 end end
f.inc=ae-aq
if c.cash+ae>=aq then c.cash=c.cash+ae-aq else c.cash=0;for G,s in ipairs(f.gang)do s.l=s.l-20 end end
for d=#f.gang,1,-1 do local s=f.gang[d];s.l=M(100,s.l+(f.inc>0 and 1 or-2))if s.l<=15 then table.remove(f.gang,d);local cn=q(3)==1;if cn then aJ.openCase(m.S(a.hero)or s.c,b(false,'A tip from a former partner'),60,30,5)end
a.log(b(false,'Gang'),s.n..(cn and b(false,' went to the detective and told everything.')or b(false,' left without a word.')))end end
local g=m.S(a.hero)if g and not bI and not a.noEvents and aO(g)>=55 and q(100)<=aO(g)-45 then
aJ.openCase(g,b(false,'Robbery and extortion'),80,25,3);ah(g,-30)local v=b(false,'A raid. You were dragged out of bed and given three days until the trial.');a.log(b(false,'Police'),v);if bL then bL.stopReason=v end
elseif f.rep>=10 and g and q(18)==1 and not L.q[1]then L.push('st_kid',{})end
end
local function aB()local c,g=a.person,m.S(a.hero)local u=g and m.Cities()[g];if u and u.ghost then g=nil end
a.header(b(false,'The street'),k.title()..(f.kills>0 and b(false,' · on your conscience ')..f.kills or''))
a.bar(80,b(false,'Street name'),f.rep,100);a.bar(108,b(false,'Police attention'),aO(g),100)a.text(16,134,b(false,'Abroad you are wanted less: every country searches for itself.'),448,16)
a.tabs({b(false,'Jobs'),b(false,'Gang'),b(false,'Districts')})if not g then a.wrap(b(false,'Nobody to rob in the woods. Squirrels are poor.'),220,444,26);a.bottom(a.back);return end
if a.filter==1 then
a.btn(8,206,152,50,b(false,'Pockets'),k.pocket)
a.btn(164,206,152,50,b(false,'A shop'),k.shoplift)a.btn(320,206,152,50,b(false,'A lane'),k.mug)local df,a7=a.Odds.caught(g,14)a.text(16,259,b(false,'Caught: ')..df..b(false,' of 100 · ')..a.Odds.why(a7,2),448,15)a.bold(16,277,b(false,'Break into a house · 2.5 h'),448,17)
for d,I in ipairs(b0)do local v=y(I);a.btn(8+(d-1)%2*236,298+N((d-1)/2)*60,228,54,(a.ru and(v:gsub('^д','Д'):gsub('^к','К'):gsub('^о','О'))or v),function()k.burgle(d)end)end
a.bold(16,424,b(false,'A big job with the gang'),448,18)
if f.pick then
for d,p in ipairs(bw)do a.btn(8,450+(d-1)*58,464,52,y(p[1]),function()k.big(f.pick,d)end)end
a.btn(8,626,464,52,b(false,'Change your mind'),function()f.pick=nil end)else
for d,x in ipairs(br)do a.btn(8,450+(d-1)*58,464,52,y(x[1])..b(false,' · people ')..d..b(false,' · up to ')..a.dollars(D(x[3]*1.4)),function()f.pick=d end)end
a.text(16,634,b(false,'Murder costs up to a hundred days, and the dreams last longer.'),448,16)end
elseif a.filter==2 then
local i=206
for d,s in ipairs(f.gang)do
a.card(8,i,464,58);a.Face.who(13,i+2,0.46,{name=s.n,cid=s.c or 1,fem=s.f,craftId=1},s.l<35 and 2 or nil)
a.bold(72,i+6,s.n,200,19);a.text(72,i+32,b(false,'strength ')..s.s..b(false,' · loyalty ')..s.l,270,17)a.btn(352,i+7,112,44,b(false,'Dismiss'),function()w.tx(function()table.remove(f.gang,d)end)end);i=i+63
end
a.text(16,i+2,b(false,'A week gives: ')..a.dollars(f.inc or 0)..b(false,' after shares'),448,17);i=i+28
if#f.gang<5 then
for G,s in ipairs(k.recruits(g))do if i<620 then
a.card(8,i,464,58);a.Face.who(13,i+2,0.46,{name=s.n,cid=s.c,fem=s.f,craftId=1})a.bold(72,i+6,s.n,200,19);a.text(72,i+32,b(false,'strength ')..s.s..b(false,' · waits in the pub'),270,17)
a.btn(332,i+7,132,44,b(false,'Take · ')..a.dollars(s.s*2),function()k.hire(s)end);i=i+63 end end
end
else
local au,bp=k.boss(g);local C=f.turf[g]or 0
a.bar(214,m.title(u),C,100)local i=a.wrap(C>=100 and b(false,'The town is yours. While you are here with your people nobody argues.')or b(false,'The street boss: ')..au..b(false,'. His strength ')..bp..b(false,', yours ')..D(be()+aP(c)/2+aW())..'.',246,444,25,3)+8
if C<100 then
a.btn(8,i,464,56,b(false,'Push his people out'),function()k.fight(1)end)a.btn(8,i+62,464,56,b(false,'Agree on a division'),function()k.fight(2)end)a.btn(8,i+124,464,56,b(false,'Remove the boss...'),function()a.confirm(b(false,'Go for a killing?'),b(false,'You may die yourself. The police will search, and at night there will be dreams.'),function()k.fight(3)end,b(false,'Go'))end)
end
i=i+(C<100 and 190 or 6)a.btn(8,i,464,56,f.cop[g]and b(false,'Stop paying the station')or b(false,'Buy the police chief · ')..a.dollars(30+u.class*25),k.bribe)i=i+70
for e,p in pairs(f.turf)do if i<650 then a.text(16,i,m.title(m.Cities()[e])..': '..p..b(false,' of 100 · income ')..a.dollars(k.income(e)),448,18);i=i+25 end end
if i<640 then a.wrap(b(false,'Three towns, and they will call you king of the streets.'),i+4,444,22)end
end
a.bottom(a.back)end
w.reg('street',{wire=cU,reset=function()f=aA()end,day_step=a_,week_end=as,
extra=function()return f end,setExtra=function(n)f=aA();for d,C in pairs(n)do f[d]=C end end,deal_cards=function(aj)aj[#aj+1]={b(false,'The street: ')..k.title(),function()if f.h then a.screen='burgle'else a.open('street',1)end end}end,screens={street=aB,burgle=cT},
})
end
do
local a=w.V
local N,M,z,D,O,b8=w.math.fl,w.math.min,w.math.max,w.math.round,w.math.clamp,w.math.abs
local b,ak=a.L,a.roll
local m,aT,W,L,az,F,ap=a.World,a.Civic,a.Hero,a.Scene,a.Week,a.Odds,a.Hands
local E,ai,aa,q=ap.G,ap.act,ap.finish,L.dice
local function y(C)return b(C[1],C[2])end
local function A()return a.elapsed or 0 end
local k={}a.Gigs=k
local f={day=-1,n=0}function k.get()return f end
local function cc(j)return F.has('eye')or F.s(6)>=j end
local b2={{false,'reads the paper'},{false,'looks at the tram'},{false,'adjusts the hat'},{false,'looks at you'}}
E.purse={name={false,'Someone else\'s pocket'},how={false,'The eyes of the passer-by go round, and the round repeats itself. Watch, remember the order and pull the purse when he looks away. Pulling under his eyes is dangerous. The tram comes in twelve moves.'}}
function E.purse.new(e,ab)local j=3+(ab>=2 and 1 or 0)+(ab>=3 and q(2)-1 or 0)e.p={};for d=1,j do e.p[d]=q(3)end;e.p[q(j)]=4;if j>=5 then local d=q(j);e.p[d]=4 end
e.need,e.got,e.al,e.i,e.left,e.h,e.who=3+(ab>=2 and 1 or 0),0,0,q(j),12+(F.has('pick')and 2 or 0),{},q(9999)
e.h[1]=e.p[e.i]end
local function ce(e)e.i=e.i%#e.p+1;e.left=e.left-1;e.h[#e.h+1]=e.p[e.i];if#e.h>8 then table.remove(e.h,1)end
if e.left<=0 and e.got<e.need then e.quit=1;aa(0,b(false,'The tram came and took the purse away together with its owner.'))end end
function E.purse.draw(e,i)local a0=e.p[e.i]a.card(8,i,180,196);a.Face.who(16,i+10,1.55,{name='m'..e.who,cid=1,fem=false,age=25+e.who%45},e.al>=50 and 2 or nil)local ac,an,ao=250,i+92,D(54*e.got/e.need)for d=0,2 do a.box(ac+40+d,an-ao-16+d,100-d*2,80-d*2)end
a.ink(ac+82,an-ao-4,16,10);a.cut(ac+86,an-ao-1,8,4)a.cut(ac,an,190,100);for d=0,1 do a.box(ac+d,an+d,188-d*2,100-d*2)end
for d=0,15 do a.ink(ac+8+d*11,an+8,6,2)end;for d=0,7 do a.ink(ac+8,an+14+d*11,2,6);a.ink(ac+178,an+14+d*11,2,6)end
for d=0,8 do a.line(ac+24+d*16,an+92,ac+34+d*16,an+78)end
i=i+208
a.bold(16,i,b(false,'Now he ')..y(b2[a0]),448,23)local u={};for d=1,#e.h do u[d]=y(({{false,'paper'},{false,'tram'},{false,'hat'},{false,'YOU'}})[e.h[d]])end
a.wrap(b(false,'So far: ')..table.concat(u,', ')..'.',i+32,444,22,2)
if cc(7)then a.text(16,i+80,b(false,'Your eye tells you: next he ')..y(b2[e.p[e.i%#e.p+1]])..'.',448,17)end
a.bar(i+106,b(false,'Suspicion'),e.al,100)a.text(16,i+134,b(false,'Moves until the tram: ')..e.left..b(false,' · pulled out ')..e.got..'/'..e.need,448,18)
i=i+168
a.btn(8,i,228,70,b(false,'Pull'),ai(function()if a0==4 then e.al=e.al+z(18,62-F.s(3)*4-(F.has('soft')and 10 or 0))else e.al=e.al+3 end
e.got=e.got+1
if e.al>=100 then aa(0,b(false,'A hand covered yours. "Can I help you?" It became very quiet around.'));return end
if e.got>=e.need then aa(e.al<15 and 3 or e.al<55 and 2 or 1,b(false,'The purse changed its owner. The passer-by thanked you for making room.'));return end
ce(e)end))a.btn(244,i,228,70,b(false,'Watch'),ai(function()e.al=z(0,e.al-8);ce(e)end))
a.btn(8,i+76,464,56,b(false,'Walk away empty-handed'),ai(function()e.quit=1;aa(0,b(false,'You changed your mind. That is a craft too.'))end))end
E.lock={name={false,'A lock'},how={false,'Every pin has a height of its own, 1 to 4. Raise the pins by tapping and try to turn. The lock tells how many pins are right, but not which ones. The tries run out.'}}
function E.lock.new(e,ab)e.a,e.s,e.h={},{},{};for d=1,ab>=2 and 4 or 3 do e.a[d]=q(4);e.s[d]=1 end;e.left=(ab>=2 and 7 or 6)+(F.s(3)>=7 and 1 or 0)+(F.has('pick')and 2 or 0)end
function E.lock.draw(e,i)local j=#e.a;local h=64;local bq=20
a.box(8,i,300,250);a.box(11,i+3,294,244)
for d=0,11 do a.line(12,i+8+d*20,20,i+4+d*20)end
for d=1,j do
local n=bq+(d-1)*70+8;local ao=e.s[d]*30
a.box(n,i+14,h-12,200)local H=i+18;local aY=i+190-ao
for p=0,5 do local t,x=H+(aY-H-26)*p/6,H+(aY-H-26)*(p+1)/6;a.line(n+6,D(t),n+h-20,D(x));a.line(n+h-20,D(x),n+6,D(x))end
a.ink(n+8,aY-22,h-28,22);a.box(n+8,aY,h-28,22+ao);a.cut(n+14,aY+4,h-40,12)a.bold(n,i+220,tostring(e.s[d]),h-12,20,true)a.hit(n-6,i+6,h+4,240,ai(function()e.s[d]=e.s[d]%4+1 end),'pin '..d)end
a.text(318,i,b(false,'Tries: ')..e.left,150,20)
for d=1,#e.h do a.text(318,i+24+(d-1)*25,table.concat(e.h[d],' ',1,j)..'  =  '..e.h[d][j+1],150,19)end
i=i+262
a.text(16,i,b(false,'On the right: what was tried and how many were right.'),448,16)if e.tip then a.text(16,i+24,e.tip,448,17)end
a.btn(8,i+52,464,72,b(false,'Turn'),ai(function()local U=0;for d=1,j do if e.s[d]==e.a[d]then U=U+1 end end
local J={};for d=1,j do J[d]=e.s[d]end;J[j+1]=U;e.h[#e.h+1]=J;e.left=e.left-1
if#e.h>9 then table.remove(e.h,1)end
if U==j then aa(e.left>=3 and 3 or e.left>=1 and 2 or 1,b(false,'A click, quiet and polite. It is open.'));return end
if e.left<=0 then aa(0,b(false,'The pick broke inside. Now even the owner will not open it.'));return end
e.tip=nil
if cc(7)and U>0 and q(2)==1 then for d=1,j do if e.s[d]==e.a[d]then e.tip=b(false,'Your fingers feel it: this pin is right: ')..d..'.';break end end end
end))a.btn(8,i+130,464,54,b(false,'Give up'),ai(function()e.quit=1;aa(0,b(false,'The lock kept its opinion.'))end))end
local bu={{'......','.##.#.','......','.#.##.','......','..D...'},{'......','.#.##.','......','.##.#.','......','...D..'},{'......','.##.##','......','.#.#.#','......','...D..'}}
E.shelf={name={false,'The shop'},how={false,'The owner walks round the shop. Dots show where he looks, shelves block the view. One step of yours, one of his. Take up to three things and leave by the door. Seen twice, and it is over.'}}
local function cv(e,n,i)local J=bu[e.m][i];return not J or n<1 or n>6 or J:sub(n,n)=='#'or i==6 and J:sub(n,n)~='D'end
local function cu(e,r)r=(r-1)%18+1
if r<=5 then return r,1,1,0 elseif r<=9 then return 6,r-5,0,1 elseif r<=14 then return 6-(r-10),5,-1,0 else return 1,5-(r-15),0,-1 end
end
local function bo(e)local n,i,aC,aD=cu(e,e.at);local Z={}for d=1,3 do local t,x=n+aC*d,i+aD*d;if cv(e,t,x)or x>5 then break end;Z[t*10+x]=true end
return Z,n,i,aC,aD
end
E.shelf.sees,E.shelf.wall=bo,cv
function E.shelf.new(e,ab)e.m=q(2);e.x=bu[e.m][6]:find('D');e.y,e.at,e.g,e.got,e.seen,e.n=6,4+q(4),{},0,0,0
local cp={11,61,31,41,13,33,43,63,23,53}for G=1,3 do local d=table.remove(cp,q(#cp));e.g[d]=true end
e.lv=ab
end
function E.shelf.draw(e,i)local v=68;local bq=36;local c8=a.oy
local dg,c1,c2,aC,aD=bo(e)a.text(16,i,b(false,'Under the coat: ')..e.got..b(false,' · seen: ')..e.seen..b(false,' of 2'),448,19);i=i+28
for x=1,6 do for t=1,6 do
local n,H=bq+(t-1)*v,i+(x-1)*v
local aZ=bu[e.m][x]:sub(t,t)if x<6 or aZ=='D'then
a.box(n,H,v+1,v+1)if aZ=='#'then for p=0,3 do a.ink(n+4,H+14+p*15,v-8,3);for K=0,4 do a.ink(n+8+K*12+p%2*3,H+5+p*15,7-K%2*2,9)end end;a.box(n+3,H+3,v-5,v-5)
elseif aZ=='D'then a.box(n+14,H+4,40,60);a.box(n+18,H+8,32,24);a.ink(n+46,H+38,4,4)end
local a1=t*10+x
if e.g[a1]then a.box(n+18,H+24,32,26);a.line(n+18,H+34,n+50,H+34);a.line(n+34,H+24,n+34,H+50);a.line(n+26,H+16,n+34,H+24);a.line(n+42,H+16,n+34,H+24)end
if dg[a1]then for p=0,8 do a.ink(n+12+p%3*20,H+12+N(p/3)*20,4,4)end end
if b8(t-e.x)+b8(x-e.y)==1 and aZ~='#'then a.hit(n,H,v,v,ai(function()e.x,e.y,e.n=t,x,e.n+1
if e.g[a1]then e.g[a1]=nil;e.got=e.got+1 end
if aZ=='D'and e.got>0 then aa(e.got==3 and e.seen==0 and 3 or e.got>=2 and 2 or 1,b(false,'The bell on the door rang, you held the door for a lady. Out.'));return end
local bX,bY=cu(e,e.at);if bX==t and bY==x then e.bump=true end
e.at=e.at%18+1
local C,bP,bQ=bo(e)if C[a1]or bP==t and bQ==x or e.bump then
e.bump=nil
if F.hit(O(8+(F.s(3)-5)*4+(F.has('soft')and 12 or 0),0,40))then a.err=b(false,'He looked straight at you and thought of taxes.')else e.seen=e.seen+1;a.err=b(false,'"Looking for something?" You study the soap.')end
if e.seen>=2 then aa(0,b(false,'"And now the pockets, please." The shop closed for stock-taking with you inside.'))end
end
end),t..':'..x)end
end
end end
local function ck(t,x,by,ct,dm)
local n,H=bq+(t-1)*v+34,i+(x-1)*v+34
a.cut(n-15,H-26,30,52)local c={};for d=0,10 do c[#c+1]=D(n+math.cos(d*0.6283)*8);c[#c+1]=D(H-16+math.sin(d*0.6283)*8+c8)end;a.g:polyline(c)if by then a.ink(n-10,H-6,20,24);a.ink(n-8,H+18,6,8);a.ink(n+2,H+18,6,8);a.ink(n-12,H-24,24,4);a.ink(n-7,H-30,14,7)
else a.box(n-11,H-6,22,26);a.line(n-11,H-6,n+11,H+20);a.line(n+11,H-6,n-11,H+20);a.ink(n-8,H+20,6,6);a.ink(n+2,H+20,6,6)end
if ct then a.ink(n+ct*18-3,H+dm*22-3,7,7)end
end
ck(c1,c2,false,aC,aD);ck(e.x,e.y,true)i=i+v*6+8
a.text(16,i,b(false,'You are in black. Tap a neighbouring square.'),448,17)
a.btn(8,i+26,228,54,b(false,'Wait'),ai(function()e.at=e.at%18+1;local C,bP,bQ=bo(e)if e.y<6 and(C[e.x*10+e.y]or bP==e.x and bQ==e.y)then e.seen=e.seen+1;a.err=b(false,'"You have been standing here for long."');if e.seen>=2 then aa(0,b(false,'"And now the pockets, please."'))end end
end))a.btn(244,i+26,228,54,b(false,'Give it up'),ai(function()e.quit=1;aa(0,b(false,'You put everything back and bought matches.'))end))end
E.load={name={false,'Loading'},how={false,'The cart bears exactly what is written on it. Choose crates so that the weight comes as close to the limit as possible. A strong one will manage a little more.'}}
function E.load.new(e,ab)e.w,e.on={},{};local j=7+(ab>=2 and 2 or 0)for d=1,j do e.w[d]=6+q(34)end
local bH,ae={},0;for d=1,j do bH[d]=d end
for G=1,3+(ab>=2 and 1 or 0)do local d=table.remove(bH,q(#bH));ae=ae+e.w[d]end
e.cap=ae
end
function E.load.draw(e,i)
local ae=0;for d=1,#e.w do if e.on[d]then ae=ae+e.w[d]end end
local bD=z(0,F.s(1)-5)+(F.has('pack')and 4 or 0)a.bold(16,i,b(false,'The limit ')..e.cap..b(false,' kg · on the cart ')..ae..b(false,' kg'),448,22)a.text(16,i+28,bD>0 and b(false,'You are strong: extra kg you can manage: ')..bD or b(false,'Overload will break the axle.'),448,17);i=i+58
a.box(30,i+100,400,14);a.box(30,i+8,6,92);a.box(424,i+8,6,92);a.line(430,i+106,470,i+120);a.line(430,i+110,470,i+124)for G,av in ipairs({110,350})do for J=24,30,3 do local c={};for d=0,24 do c[#c+1]=D(av+math.cos(d*0.2618)*J);c[#c+1]=D(i+134+math.sin(d*0.2618)*J+a.oy)end;a.g:polyline(c)end;for d=0,3 do local t,x=math.cos(d*0.7854)*24,math.sin(d*0.7854)*24;a.line(D(av-t),D(i+134-x),D(av+t),D(i+134+x))end end
local n=42;for d=1,#e.w do if e.on[d]then local h=14+e.w[d];if n+h<422 then a.box(n,i+96-h,h,h);a.line(n,i+96-h,n+h,i+96);a.line(n+h,i+96-h,n,i+96)end;n=n+h+3 end end
i=i+176
for d=1,#e.w do local t,x=8+(d-1)%3*156,i+N((d-1)/3)*66;a.btn(t,x,152,60,(e.on[d]and'● 'or'')..e.w[d]..b(false,' kg'),ai(function()e.on[d]=not e.on[d]or nil end));if e.on[d]then a.box(t+4,x+4,144,52)end end
i=i+N((#e.w+2)/3)*66+8
a.btn(8,i,464,66,b(false,'Off we go!'),ai(function()local cm=ae-e.cap
if cm>bD then aa(0,b(false,'The axle said "crack" in the middle of the bridge. The crates floated away, one with a goose.'));return end
local a2=-cm
aa(a2<=0 and 3 or a2<=e.cap*0.06 and 2 or a2<=e.cap*0.2 and 1 or 0,a2<=0 and b(false,'To the gram. The owner counted twice and silently shook your hand.')or a2<=e.cap*0.2 and b(false,'You got there. A little room was left; the owner carried his hat in it.')or b(false,'Half a cart of air. Nobody buys air here.'))
end))end
local a9={{'fair_till',{false,'Behind a stall at the fair'},{false,'The stallholder left you the till for an hour. A long hour.'},'till',150,12,0.8,9,{5,10}},{'fair_load',{false,'Put up tents at the fair'},{false,'Poles, ropes and an elephant that helps the wrong way.'},'load',180,22,1,21,{5,10}},
{'till',{false,'Stand in for the cashier'},{false,'The cashier is having a baby. His wife is, but he cannot work either.'},'till',180,12,0.9,9},{'cart',{false,'Load a cart'},{false,'The merchant is in a hurry, the horse is not.'},'load',150,22,0.9,21},
{'feast',{false,'Wait at a wedding'},{false,'Forty guests, three waiters and a toastmaster who takes you for a nephew.'},'order',210,16,1,20},{'books',{false,'Check a shopkeeper\'s books'},{false,'The shopkeeper suspects the cat of cheating him. The cat is calm.'},'ledger',120,8,1,11},
{'key',{false,'Open a lock for a widow'},{false,'Her husband\'s chest. The key went with him.'},'lock',90,8,0.9,3},{'lost',{false,'Find a lost thing'},{false,'A wedding ring is somewhere in the garden. So was the groom, but he has been found.'},'seek',120,14,0.8,8},
{'mow',{false,'Mow a meadow'},{false,'The meadow is large, the dew is short.'},'field',180,22,0.9,8,{6,9}},{'fence',{false,'Settle a quarrel'},{false,'Four people tell different stories about a goose. The goose is silent.'},'truth',120,8,0.8,14},
{'pipe',{false,'Mend pipes in a cellar'},{false,'The cellar is ankle-deep. The owner has begun to fish there.'},'pipes',150,16,1.1,18},{'snow',{false,'Deliver firewood'},{false,'The stoves are hungry, the sledge is narrow.'},'load',180,22,1,10,{11,3}},
{'cheat',{false,'A till with a secret'},{false,'"Count fast, give change slowly, we split the difference." The owner winks with both eyes.'},'till',150,12,2.2,9,nil,{{false,'Cheating customers'},16,14,7}},
{'cook',{false,'Correct someone\'s books'},{false,'The book must show less than there was. The tax inspector comes tomorrow.'},'ledger',120,8,2.6,11,nil,{{false,'Forging papers'},18,30,10}},
{'safe',{false,'Open an office safe'},{false,'"The safe is mine. Almost. So is the office."'},'lock',120,12,3,3,nil,{{false,'Breaking in'},22,40,14}},{'night',{false,'Night loading without papers'},{false,'The crates are warm and they tick. "Clocks," says the man in the cap.'},'load',180,24,2.4,19,nil,{{false,'Smuggling'},18,30,12}},
}local function bA(bf)for G,B in ipairs(a9)do if B[1]==bf then return B end end end
function k.pay(g,B)return z(2,D((aT.meanWeeklyWage(m.Cities()[g])or 20)/5*B[7]))end
function k.offers(g)local Z,cs,aF={},{},a.current()for d=1,12 do
local r=ak(g*37+d,981+A(),#a9);local B=a9[r];local s=B[9]
local bC=#Z==3
if not cs[r]and(not s or s[1]<=s[2]and aF>=s[1]and aF<=s[2]or s[1]>s[2]and(aF>=s[1]or aF<=s[2]))and(B[10]~=nil)==bC then cs[r]=true;Z[#Z+1]=B;if#Z==4 then break end end
end
if#Z<4 then for G,B in ipairs(a9)do if B[10]and ak(g+A(),985,4)==1 then Z[#Z+1]=B;break end end end
return Z
end
function k.take(bf)local c,g,B=a.person,m.S(a.hero),bA(bf)if not g or not B then return false end
if f.day==A()then a.err=b(false,'One odd job a day. Tomorrow the board is new.');return false end
if c.energy<B[6]+6 then a.err=b(false,'Not enough energy. Get some sleep.');return false end
if ap.cur and not ap.cur.stars then a.screen='hands';return false end
if not az.spend(B[5])then return false end
return w.tx(function()f.day=A();c.energy=c.energy-B[6];c.satiety=z(0,c.satiety-5)
local ab=W.craftLevel(c,B[8])>=45 and 3 or W.craftLevel(c,B[8])>=15 and 2 or 1
return ap.gig(B[4],{id=bf,c=g,lv=ab,dark=B[10]and 1 or nil,back='gigs'})end)end
k.ENDS,k.NAMES={},{}w.mods.street.wire()function k.title(e)local B=bA(e.gig.id);return B and y(B[2])or k.NAMES[e.gig.id]and y(k.NAMES[e.gig.id])or nil end
function k.done(e,S)local P,c=e.gig,a.person
if k.ENDS[P.id]then return k.ENDS[P.id](e,S,P)or''end
local B=bA(P.id);if not B then return''end
f.n=f.n+1
local j=D(k.pay(P.c,B)*({0.25,0.75,1,1.35})[S+1]*(F.has('deft')and 1.25 or 1))if e.quit then j=0 end
c.cash=c.cash+j
local v=j>0 and b(false,'Paid ')..a.dollars(j)..'. 'or b(false,'Not paid. ')local ao=({0,1,2,3})[S+1];if ao>0 then W.gainCraft(c,B[8],ao);v=v..W.craftName(B[8])..' +'..ao..'. 'end
if S==3 then c.mood=M(100,(c.mood or 60)+6);if not B[10]then a.Politics.addFame(P.c,2);v=v..b(false,'People talk of you. ')end end
if B[10]then
local I=B[10];a.Street.name(1)local c6=F.caught(P.c,I[2]+(S==0 and 14 or S==3 and-8 or 0))if F.hit(c6)then a.EduLaw.openCase(P.c,y(I[1]),I[3],I[4],4);a.Politics.addFame(P.c,-6);v=v..b(false,'In the evening a policeman came. There will be a trial.')else v=v..b(false,'Nobody saw a thing.')end
end
a.log(b(false,'Odd job'),y(B[2])..(j>0 and': '..a.dollars(j)or'')..'.')return v
end
function k.leave(P)a.screen=P.back or(m.S(a.hero)and'place'or'map');if a.screen=='street'then a.filter=1 end end
local cy={till={false,'change'},load={false,'loading'},order={false,'memory'},ledger={false,'mistakes in figures'},lock={false,'a lock'},seek={false,'a search'},field={false,'a path without repeats'},truth={false,'who lies'},pipes={false,'pipes'}}
local function aB()local g=m.S(a.hero);local u=g and m.Cities()[g]if not u or u.ghost then a.screen='map';return end
a.header(b(false,'Odd jobs'),m.title(u)..b(false,' · the board changes every day'))local i=a.wrap(f.day==A()and b(false,'You have done your share today. New papers tomorrow.')or b(false,'The better you play, the better the pay. One job a day.'),72,444,22,2)+8
for G,B in ipairs(k.offers(g))do
a.card(8,i,464,114,function()k.take(B[1])end)a.bold(20,i+8,y(B[2]),330,20);a.bold(352,i+8,b(false,'up to ')..a.dollars(D(k.pay(g,B)*1.35)),112,19)a.wrapAt(y(B[3]),20,i+36,436,21,2)local o=B[5]/60;a.text(20,i+88,(o%1==0 and N(o)or N(o)..(a.ru and',5'or'.5'))..b(false,' h · energy -')..B[6]..' · '..y(cy[B[4]])..(B[10]and b(false,' · caught: ')..F.caught(g,B[10][2])..'%'or''),440,16)
i=i+119
end
a.btn(8,622,464,56,b(false,'Seasonal work'),a.go('season_work'))a.bottom(a.go('go_walk'))end
local function a_()local e=ap.cur;if e and e.gig and not e.stars and A()>=(e.day or 0)+1 then e.quit=1;ap.finish(0,b(false,'Time ran out and the job fell apart by itself.'));ap.cur=nil end end
local function as(c,bL)local g=m.S(a.hero);local u=g and m.Cities()[g]if not c.alive or not u or u.ghost or a.jailed and a.jailed()or a.noEvents then return end
if not a.Jobs.current and c.cash<6 and c.health>15 then
local j=z(5,D((aT.meanWeeklyWage(u)or 20)*(0.3+F.s(1)*0.02)))
c.cash=c.cash+j;c.energy=z(10,c.energy-12)if A()>=(f.poor or 0)then f.poor=A()+28;a.log(b(false,'Day labour'),b(false,'No money left. You unloaded wagons for ')..a.dollars(j)..b(false,' a week. Enough for bread, not for dreams.'))end
end
if c.cash<12 and c.health<45 and A()>=(f.bed or 0)then
f.bed=A()+35;c.illness=z(0,(c.illness or 0)-2);W.heal(c,22)a.log(b(false,'The charity ward'),b(false,'The neighbours took you to the free ward. They cure with hot water and strictness.'))
end
end
w.reg('gigs',{week_end=as,reset=function()f={day=-1,n=0}end,day_step=a_,extra=function()return f end,setExtra=function(n)f={day=-1,n=0};for d,C in pairs(n or{})do f[d]=C end end,deal_cards=function(aj)local g=m.S(a.hero);if g and not m.Cities()[g].ghost then aj[#aj+1]={b(false,'Odd jobs: today\'s board'),a.go('gigs')}end end,
screens={gigs=aB},})
end
do
local a=w.V
local N,M,z,D,O=w.math.fl,w.math.min,w.math.max,w.math.round,w.math.clamp
local b,ak=a.L,a.roll
local m,W,L,az,F=a.World,a.Hero,a.Scene,a.Week,a.Odds
local q=L.dice
local function y(C)return b(C[1],C[2])end
local function A()return a.elapsed or 0 end
local k={}a.Ring=k
local f
local function aA()return{w=0,l=0,r={0,0,0},last=-9,ch={},won=0}end
f=aA()function k.get()return f end
local X={{{false,'Boxing'},{false,'Gloves, a referee and a gong. The quick do well.'},{0.9,0.9,1.2},2,0.7,1},
{{false,'Wrestling'},{false,'A mat, holds and fair rules. The strong do well.'},{1.4,1,0.6},1,0.5,0.8},{{false,'Cellar fights'},{false,'No rules and no doctor. Triple pay, police behind the door.'},{1.1,1,0.9},1,1.3,3},
}k.KIND=X
local bt={{{false,'A student in glasses'},{false,'took off his glasses and cannot see you'}},{{false,'Savva the Baker'},{false,'kneads whatever comes to hand'}},{{false,'Lynx the Postman'},{false,'every dog of the district cheers for him'}},
{{false,'Tikhon the Docker'},{false,'silent, because he counts the blows'}},{{false,'Millstone the Miller'},{false,'deaf in both ears, cannot hear the gong'}},{{false,'Anchor the Sailor'},{false,'sways even on dry land'}},
{{false,'Gromov the Smith'},{false,'shakes hands so that fingers are found later'}},{{false,'Boulder the Butcher'},{false,'apologises before the fight'}},{{false,'Iron Mark the Champion'},{false,'lost once, to a clock'}},
}local b4={{{false,'Quick blow'},{false,'Heavy blow'},{false,'Cover'},{false,'Dodge'}},{{false,'Hold'},{false,'Throw'},{false,'Stand firm'},{false,'Twist out'}}}local cF={{false,'leans forward on his toes'},{false,'draws his shoulder far back'},{false,'tucks in his elbows and his head'},{false,'sways and watches your hands'}}
local function bN(l)return l.k==2 and b4[2]or b4[1]end
function k.foe(Y)local j=M(9,f.r[Y]+1);return j,bt[j],2+j*1.05+(Y==3 and 0.5 or 0)end
function k.prize(g,Y)local j=k.foe(Y);local dn=a.Civic.meanWeeklyWage(m.Cities()[g])or 20;return z(3,D(dn/5*(0.8+j*0.45)*X[Y][6]*(0.8+F.s(5)*0.04)))end
function k.can(Y)local c,g=a.person,m.S(a.hero);local u=g and m.Cities()[g]if not u or u.ghost then return false,b(false,'There is nobody to fight here.')end
if u.class<X[Y][4]then return false,b(false,'This town has no ring.')end
if A()-f.last<5 then return false,b(false,'The bruises are still there. Days to the next fight: ').. 5-(A()-f.last)..'.'end
if c.inj then return false,b(false,'They will not let you in with an injury.')end
if c.health<45 then return false,b(false,'The doctor at the door shakes his head: health below 45.')end
if c.energy<35 then return false,b(false,'You need at least 35 energy.')end
return true
end
function k.start(Y,a6)local U,s=k.can(Y);local c,g=a.person,m.S(a.hero)if not U then a.err=s;return false end
a6=a6 or 0
if c.cash<a6 then a.err=b(false,'Not enough for the stake.');return false end
if not az.spend(120)then return false end
return w.tx(function()local j,aR,bM=k.foe(Y)local cO=W.craftLevel(c,24)c.cash=c.cash-a6;c.energy=c.energy-22;f.last=A()f.f={k=Y,c=g,n=j,lv=bM,st=a6,pay=k.prize(g,Y),rd=1,ex=1,hp=60+F.s(2)*5+F.s(1)*2,br=50+F.s(2)*6,ehp=D(60+bM*7),ebr=D(50+bM*6),pt=0,ept=0,cr=cO,
say=y(aR[1])..b(false,': ')..y(aR[2])..'.'}f.f.mh,f.f.mb,f.f.meh,f.f.meb=f.f.hp,f.f.br,f.f.ehp,f.f.ebr
k.think();a.screen='fight';return true
end)end
function k.think()local l=f.f
local dj=l.ebr<25
l.m=dj and({3,3,1,4})[q(4)]or({1,1,2,2,2,3,4,l.ehp<l.meh*0.4 and 3 or 1})[q(8)]
l.tl=q(100)<=O(44+F.s(6)*5+(F.has('eye')and 12 or 0)-l.n*2,40,96)and l.m or q(4)end
local cB={{{0.7,0.7},{0.9,0.6},{0.2,0},{0.8,0.1}},{{0.7,0.9},{1.1,1.1},{0.5,0},{0.1,0.7}},{{0,0.2},{0.2,0.4},{0,0},{0,0}},{{0.2,0.7},{1,0.1},{0.1,0},{0,0}},
}local bZ={7,13,-9,5}function k.act(s)local l,c=f.f,a.person
if not l or l.over then return false end
return w.tx(function()local h=X[l.k][3]local d=cB[s][l.m]local t,x=d[1],d[2]if s==4 and F.has('duck')and l.m~=4 then x=x*0.4;t=t+0.15 end
local am=(F.s(1)*h[1]+F.s(3)*h[3]+F.s(2)*0.3*h[2])*0.95+l.cr/14+3
local bF=l.lv*2.15+4
if l.br<15 then am=am*0.6 end;if l.ebr<15 then bF=bF*0.6 end
if F.has('fist')then am=am*1.25 end
t,x=D(t*am*(80+q(40))/100),D(x*bF*(80+q(40))/100*(1-(F.s(3)-5)*0.03))l.ehp,l.hp=z(0,l.ehp-t),z(0,l.hp-x);l.pt,l.ept=l.pt+t,l.ept+x
l.br=O(l.br-bZ[s],0,l.mb);l.ebr=O(l.ebr-bZ[l.m],0,l.meb)local c_=a.lower(y(bN(l)[l.m]))l.say=b(false,'You: ')..a.lower(y(bN(l)[s]))..b(false,'. He: ')..c_..'. '..(t>0 and x>0 and b(false,'Both got it: he lost ')..t..b(false,', you ')..x..'.'or t>0 and b(false,'A hit! He lost ')..t..'.'or x>0 and b(false,'You took ')..x..'.'or b(false,'The public wants its money back.'))
if l.ehp<=0 then return k.over(true,true)elseif l.hp<=0 then return k.over(false,true)end
l.ex=l.ex+1
if l.ex>5 then l.ex=1;l.rd=l.rd+1;l.br=M(l.mb,l.br+18+F.s(2)*2);l.ebr=M(l.meb,l.ebr+24);l.hp=M(l.mh,l.hp+F.s(2))if l.rd>3 then return k.over(l.pt>l.ept,false)end
l.say=l.say..b(false,' The gong. Round ')..l.rd..'.'end
k.think();return true
end)end
function k.yield()if not f.f or f.f.over then return false end;return w.tx(function()return k.over(false,false)end)end
function k.over(aI,bJ)local l,c=f.f,a.person
local v
l.over,l.win=true,aI
a.Politics.addFame(l.c,l.k<3 and(aI and 3 or 1)or 0)W.gainCraft(c,24,aI and 3 or 1);F.grow(l.k==2 and 1 or 3,8);F.grow(2,6);F.xp(aI and 8+l.n*4 or 5)local bG=D((1-l.hp/l.mh)*26*X[l.k][5]*(F.has('nine')and 0.7 or 1))c.health=z(6,c.health-bG)
if aI then
f.w=f.w+1;f.r[l.k]=M(9,f.r[l.k]+1);local j=l.pay+l.st*2;c.cash=c.cash+j;f.won=f.won+j
c.mood=M(100,(c.mood or 60)+12)v=(bJ and b(false,'He lies there counting the lamps. ')or b(false,'The referee raised your hand. '))..b(false,'Yours: ')..a.dollars(j)..'.'
if l.n==9 and not f.ch[l.k]then f.ch[l.k]=true;if a.Past then a.Past.add((l.k==3 and b(false,'First in the cellars of the land: ')or b(false,'Champion of the country: '))..a.lower(y(X[l.k][1]))..'.',true)end;v=v..b(false,' You are the champion!')end
else
f.l=f.l+1;if f.r[l.k]>0 and q(2)==1 then f.r[l.k]=f.r[l.k]-1 end
local j=l.k<3 and D(l.pay*0.3)or 0;c.cash=c.cash+j
v=(bJ and b(false,'The ceiling was closer than you thought. ')or b(false,'The referee raised the other hand. '))..(j>0 and b(false,'For courage ')..a.dollars(j)..'.'or'')
if bJ and q(100)<=20+l.n*3+(l.k==3 and 20 or 0)-(F.has('nine')and 15 or 0)and a.Body then local s=a.Body.hurt(c,({'ribs','head','arm'})[q(3)],b(false,'The fight ended before the blow did.'));if s then v=v..' '..s end end
end
if bG>0 then v=v..b(false,' Health -')..bG..'.'end
if l.k==3 then
if a.Street then a.Street.name(aI and 2 or 1)end
if F.hit(N(F.caught(l.c,8)/2))then a.EduLaw.openCase(l.c,b(false,'Illegal fights'),D(20+l.pay),8,5);v=v..b(false,' A raid! Everyone was written down, there will be a trial.')end
end
a.log(y(X[l.k][1]),y(bt[l.n][1])..': '..(aI and b(false,'a win')or b(false,'a loss'))..'.')l.say=v
return true
end
L.add({ring_fix={t={false,'An offer before the fight'},x={false,'He smells of cigars and other people\'s money. "On Saturday you go down in the second round. Here is {n}. If you do not, you go down on Sunday."'},o={
{{false,'Take it and go down'},function(c,t)c.cash=c.cash+t.m;f.l=f.l+1;f.last=A();for d=1,3 do f.r[d]=z(0,f.r[d]-1)end;a.Politics.addFame(m.S(a.hero),-6);c.mood=z(0,(c.mood or 60)-12);return b(false,'You fell beautifully. A boy in the gallery cried; he had bet a nickel on you.')end},
{{false,'Refuse'},function(c)a.Politics.addFame(m.S(a.hero),4);if F.hit(F.prey()/3)then c.health=z(8,c.health-16);return b(false,'On Sunday three of them met you. But on Saturday you won.')end;return b(false,'He shrugged and put his money on you.')end},
{{false,'Take the money and win'},function(c,t)if F.hit((F.fight(38)))then c.cash=c.cash+t.m*2;f.w=f.w+1;f.last=A();if a.Street then a.Street.get().vend=A()+4+q(8)end;return b(false,'You won and were paid twice. At night somebody was silent under your windows for a long time.')end;c.health=z(8,c.health-18);f.l=f.l+1;f.last=A();return b(false,'You were beaten fairly, which hurts the most.')end}}}})
local function as(c)if not c.alive or a.noEvents or L.q[1]or f.w<3 or A()-f.last>40 or not m.S(a.hero)then return end
if q(9)==1 then local j=15+f.w*4;L.push('ring_fix',{n=a.dollars(j),m=j})end
end
local cx={{10,2,40,6,70,-6,2,12,26,10},{10,0,44,-6,84,-20,0,12,24,8},{12,4,34,16,28,-18,4,10,38,-4},{8,4,26,20,36,0,-6,12,16,14}}
local function ca(n,i,I,bl,by)local K=bl==4 and-16 or bl==2 and 10 or bl==3 and-4 or 0
local T=cx[bl]local function ad(ci,dk,cJ,dc,cg)local bT={}local function cd(p)if cg==1 then a.ink(p[1],i+p[3],p[2],p[4])else a.cut(p[1],i+p[3],p[2],p[4])end end
for J=dk,cJ,2 do
local v={}for d=1,#ci do
local p=ci[d];local t,x
for j=0,8 do
local u=j/8;local cQ=p[2]+(p[5]-p[2])*u;local o=J-cQ;local bm=p[3]+(p[6]-p[3])*u+dc
if o*o<bm*bm then local h=(bm*bm-o*o)^0.5;local av=p[1]+(p[4]-p[1])*u;if not t or av-h<t then t=av-h end;if not x or av+h>x then x=av+h end end
end
if t then v[#v+1]={t,x}end
end
table.sort(v,function(dl,C)return dl[1]<C[1]end)local j,r=1,0
while j<=#v do
local t,x=v[j][1],v[j][2]while v[j+1]and v[j+1][1]<=x do j=j+1;x=z(x,v[j][2])end
j=j+1
local ac,h=D(I>0 and n+t or n-x),z(1,D(x-t))r=r+1
if cg<3 then
local p=bT[r]if p and p[3]+p[4]==J and math.abs(p[1]-ac)<=1 and math.abs(p[2]-h)<=2 and p[4]<8 then p[4]=p[4]+2
else if p then cd(p)end;bT[r]={ac,h,J,2}end
elseif J%6==0 then local H=z(2,D(h*0.42));a.ink(I>0 and ac or ac+h-H,i+J,H,1)end
end
end
for G,p in pairs(bT)do cd(p)end
end
local a3={{-6,58,13,-24,98,8},{-24,96,9,-32,136,5},{-32,138,5,-16,140,4},{8,58,14,26,94,9},{26,94,9,20,136,5},{20,138,5,38,140,4},{0,56,16,K*0.5,30,15},{K*0.5,30,15,K,6,18},{K-8,2,9,K+12,2,9},{K+2,-6,8,K*1.2+6,-20,7},{K*1.3+7,-32,15,K*1.3+11,-22,10},{K*1.3+21,-27,3,K*1.3+24,-24,3}}
local bc={{T[7]+K,T[8],9,T[9]+K-4,T[10],7},{T[9]+K,T[10],11,T[9]+K+4,T[10],11}}local aV={{T[1]+K,T[2],10,T[3]+K,T[4],7},{T[3]+K,T[4],7,T[5],T[6],6},{T[5],T[6],12,T[5]+5,T[6],11}}if by then
ad(bc,-20,30,2,2);ad(bc,-20,30,0,1)ad(a3,-50,144,2,2);ad(a3,-50,144,0,1)
ad(aV,-36,32,3,2);ad(aV,-36,32,0,1)for d=0,5 do a.cut(n+(K*0.6-14+d)*I-(I<0 and 10 or 0),i+12+d*5,10,1)end
a.cut(n-16,i+48,32,3);a.cut(n+14*I-1,i+54,3,18);for d=0,3 do a.cut(n+17*I-(I<0 and 6 or 0),i+74+d*5,6,1)end
a.cut(n+D(K*1.3+15)*I-2,i-32,4,2)
for d=0,3 do a.cut(D(n+(T[5]+2)*I)-4,D(i+T[6]-7+d*2),7-d,1)end
else
ad(bc,-20,30,2,1);ad(bc,-20,30,0,2)ad(a3,-50,144,2,1);ad(a3,-50,144,0,2);ad(a3,-14,138,-1,3)a.ink(n-15,i+50,30,22)a.ink(n+D(K*1.3+15)*I-2,i-33,4,3)
local ch=n+D(K*1.3+4)*I;for d=0,11 do local h=N((225-(14-d*2)^2)^0.5);local H=d<4 and h*2-d*2 or 12-d;a.ink(I>0 and ch+2-h or ch-2+h-H,i-46+d*2,H,2)end
ad(aV,-36,32,2,1);ad(aV,-36,32,0,2);ad(aV,-36,32,-1,3)end
end
local function cV()local l=f.f
if not l then a.screen='ring';return end
local aR=bt[l.n]a.header(y(X[l.k][1]),l.over and(l.win and b(false,'a win')or b(false,'a loss'))or b(false,'round ')..l.rd..b(false,' of 3 · exchange ')..l.ex..b(false,' of 5'))a.bold(16,66,a.person.name:match('^%S+'),220,18);a.bold(244,66,y(aR[1]),224,18)
local function bd(n,i,C,s,bC)a.box(n,i,220,14);local j=D(216*C/z(1,s));if bC then a.ink(n+2,i+2,j,10)else for p=0,j-2,4 do a.ink(n+2+p,i+2,2,10)end end end
bd(16,90,l.hp,l.mh,true);bd(244,90,l.ehp,l.meh,true);bd(16,108,l.br,l.mb);bd(244,108,l.ebr,l.meb)
a.text(16,124,b(false,'strength ')..l.hp..b(false,' · breath ')..l.br,220,15);a.text(244,124,b(false,'strength ')..l.ehp..b(false,' · breath ')..l.ebr,224,15)for J=0,11 do for d=0,7 do local o=J<7 and(49-(J*2-6)^2)or 0;local h=J<7 and(o>0 and o^0.5 or 2)or 8+(J-7)*4;local p=J+d%3*2;if p<13 then a.ink(40+d*57-h,158+p*2,h*2,2)end end end
if l.k~=2 then for d=0,2 do a.ink(12,196+d*34,456,3)end;a.ink(12,186,8,206);a.ink(460,186,8,206)end
a.ink(8,392,464,4);for d=0,22 do a.line(10+d*20,410,26+d*20,398)end
ca(162,248,1,l.pose or 3,true);ca(318,248,-1,l.over and 3 or l.tl,false)if l.over then
a.wrap(l.say,424,444,27,6)
a.btn(8,610,464,70,b(false,'Leave the hall'),function()w.tx(function()f.f=nil end);a.screen='ring'end);a.backFn=function()w.tx(function()f.f=nil end);a.screen='ring'end;return
end
local i=a.wrap(l.say,416,444,22,3)a.bold(16,486,b(false,'He ')..y(cF[l.tl])..'.',448,18)
for d,j in ipairs(bN(l))do a.btn(8+(d-1)%2*236,514+N((d-1)/2)*60,228,54,y(j),function()l.pose=d;k.act(d)end)end
a.btn(8,638,464,48,b(false,'Give up'),k.yield)a.bottom(function()a.err=b(false,'One leaves the ring after the gong.')end)
end
local function aB()if f.f then a.screen='fight';return end
local g=m.S(a.hero);local u=g and m.Cities()[g]if not u or u.ghost then a.screen='map';return end
a.header(b(false,'Fights'),b(false,'wins ')..f.w..b(false,' · losses ')..f.l..(f.won>0 and b(false,' · earned ')..a.dollars(f.won)or''))
a.text(16,68,b(false,'Strength ')..F.s(1)..b(false,' · endurance ')..F.s(2)..b(false,' · dexterity ')..F.s(3)..b(false,' · drill ')..W.craftLevel(a.person,24),448,17)local i=94
for d,p in ipairs(X)do
local j,aR,ab=k.foe(d);local U,s=k.can(d)
a.card(8,i,464,172);a.Face.who(14,i+8,0.72,{name='foe'..j..d,cid=1,fem=false,age=22+j*2,craftId=3})a.bold(104,i+8,y(p[1])..(f.ch[d]and b(false,' · champion')or b(false,' · rung ')..j..b(false,' of 9')),360,19)a.wrapAt(y(p[2]),104,i+34,356,19,2)
a.text(104,i+76,y(aR[1])..b(false,', power ')..D(ab)..b(false,' · prize ')..a.dollars(k.prize(g,d)),360,16)if U then
a.btn(14,i+106,222,58,b(false,'Step in'),function()k.start(d,0)end)local cq=z(2,N(M(a.person.cash,k.prize(g,d)*2)))
if a.person.cash>=2 then a.btn(244,i+106,222,58,b(false,'With a stake ')..a.dollars(cq),function()k.start(d,cq)end)end
else a.wrapAt(s,20,i+112,436,22,2)end
i=i+180
end
a.text(16,i+4,b(false,'Guess the move: a shoulder drawn back means a heavy blow.'),448,15)
a.bottom(a.back)end
w.reg('ring',{reset=function()f=aA()end,week_end=as,extra=function()return f end,setExtra=function(n)f=aA();for d,C in pairs(n or{})do f[d]=C end;for d=1,3 do f.r[d]=f.r[d]or 0 end end,deal_cards=function(aj)local g=m.S(a.hero);if g and not m.Cities()[g].ghost then aj[#aj+1]={b(false,'Boxing, wrestling, cellar fights'),a.go('ring')}end end,
screens={ring=aB,fight=cV},})
end
do
local a=w.V
local N,M,z,D,O=w.math.fl,w.math.min,w.math.max,w.math.round,w.math.clamp
local b,ak=a.L,a.roll
local m,aT,W,L,aK,aU,ay,az,af=a.World,a.Civic,a.Hero,a.Scene,a.Story,a.Events,a.Items,a.Week,a.Past
local q=L.dice
local function y(C)return b(C[1],C[2])end
local function A()return a.elapsed or 0 end
local function ag(g)return m.title(m.Cities()[g])end
local function ar(c,c5,di)c.mood=O((c.mood or 60)+c5,0,100);c.stress=O((c.stress or 0)+di,0,100)end
local function aw(g,j)if a.Politics then a.Politics.addFame(g,j)end end
local R
local function bz()return{hits={},plan=nil,met={}}end
R=bz()local at={}a.Doom=at
function at.hits()return R.hits end
local function aG(cf,U,J)local bn,p={[cf]=0},{cf};local d=1
while p[d]do local r=p[d];d=d+1
if U(r)then return r end
if bn[r]<(J or 1)then for I=1,6 do local B=m.near(r,I);if B and not bn[B]then bn[B]=bn[r]+1;p[#p+1]=B end end end
end
end
local X={tsunami={{false,'Tsunami'},{false,'First the sea went out and the children ran to gather fish. Then it came back higher than the roofs. The lower town of {c} is gone.'},150,0.55,45,function(o)return aG(o,function(r)return m.W(r)==0 end)end},
quake={{false,'Earthquake'},{false,'Forty seconds. First the dishes rang, then they fell silent. In {c} one wall of three still stands.'},130,0.62,40,function(o)return aG(o,function(r)return m.T(r)==3 end,2)end},
volcano={{false,'An eruption'},{false,'The mountain the tourists climbed has woken. Over {c} it has been night for three days and grey snow falls.'},170,0.5,35,function(o)return aG(o,function(r)return m.T(r)==3 end)end},
storm={{false,'Hurricane'},{false,'The wind took the roofs off {c} and put them down in the next field, almost in order.'},60,0.85,25,function()return true end},blaze={{false,'The great fire'},{false,'It began in a candle store. By morning half of {c} was gone, and the chimneys stand like a forest.'},100,0.75,30,function(G,u)return u.class>=2 end},
dam={{false,'A burst dam'},{false,'The dam above {c} did not survive the spring. The water came at night and took bridges, gardens and ground floors.'},110,0.7,35,function(o)return aG(o,function(r)return m.W(r)and m.W(r)~=0 or m.T(r)==2 end)end},
stone={{false,'A meteorite'},{false,'At noon there were two suns over {c}. One fell on the market square. Professors are coming from all over the world.'},80,0.8,20,function(o)return ak(o,771,4)==1 end},
}local cC={'tsunami','quake','volcano','storm','blaze','dam','stone'}at.KIND=X
local function co(c,j)if c.energy<j+4 then a.err=b(false,'No strength left.');return false end;c.energy=c.energy-j;return true end
local cD={{{false,'Pull people out of the rubble (30 energy)'},function(c,cb)
if not co(c,30)then return false end
local j=1+q(4);aw(cb.cid,14);ar(c,12,8);W.gainCraft(c,12,3)if af then af.add(b(false,'Disaster in ')..ag(cb.cid)..b(false,'. People you pulled from the rubble: ')..j..'.')end
a.err=b(false,'People you pulled out: ')..j..b(false,'. One asked if the table was laid.')end},{{false,'Save your own things'},function(c)R.keep=A();ar(c,-6,4);a.err=b(false,'You carried out a suitcase, a cat and somebody\'s samovar.')end},
{{false,'Leave with the refugees'},function(c)c.satiety=z(10,(c.satiety or 50)-15);ar(c,-8,6);a.err=b(false,'The road is full of carts. Choose on the map where to go.')end},
}for d,I in pairs(X)do aU.KINDS[d]={weeks=4,care=-1,econ=-4,t=I[1],x=I[2],e={false,'The town lies in ruins for many months: half of the offices are closed, hands are needed, prices and people are angry.'},o=cD}end
function at.strike(Y,g)local I,u,c=X[Y],m.Cities()[g],a.person
if not I or not u or u.ghost then return false end
local a0=m.S(a.hero)==g and not(a.jailed and a.jailed())for r=#aK.mods,1,-1 do local s=aK.mods[r];if s.cid==g and s.ruin then table.remove(aK.mods,r)end end
R.hits[g]={k=Y,d=A(),y=a.year,n=u.live or u.pop}aK.mods[#aK.mods+1]={cid=g,clean=-5,care=-5,safe=-3,econ=-26,left=I[3],total=I[3],ruin=1}u.basePop=u.basePop or u.pop;u.live=z(40,N((u.live or u.pop)*I[4]));u.pop=u.live;u.children,u.seniors=nil,nil
local bi=ay.ownedHome[g];local bg
if bi then bi.cond=z(1,(bi.cond or 5)-3-q(4));bi.tenant=false;bg=b(false,'Your house is damaged.')end
for G,l in ipairs(a.Biz.firms)do if l.cid==g then l.cond=z(1,l.cond-4);l.stock=N(l.stock/3);l.idle=2;bg=b(false,'Your business has suffered.')end end
for G,e in ipairs(a.Know.contacts)do if e.cid==g then e.trust=O((e.trust or 20)+(a0 and 8 or 0),0,100)end end
aU.spawn(Y,g)a.layerKey=nil
if bg then a.log(b(false,'Losses'),ag(g)..': '..bg)end
if a0 then
if ay.lease and ay.lease.cid==g and q(2)==1 then ay.lease=nil;ay.syncHousing()end
local dh=a.Goods and a.Goods.has('safe')and 8 or 0
if q(100)<=I[5]-dh then c.health=z(4,c.health-14-q(16));a.Body.hurt(c,({'ribs','arm','leg','head'})[q(4)],y(I[1])..'.')end
if c.alive and q(100)<=2 then a.Body.die('luck',y(I[1])..b(false,'. The town had taken two hundred years to build.'));return true end
if af then af.add(y(I[1])..': '..ag(g)..b(false,'. You were there.'),true)end
end
return true
end
function at.text(g)local o=R.hits[g]if not o or af.ruinLevel(g)<=0 then return nil end
return y(X[o.k][1])..', '..o.y,L.say(X[o.k][2],{c=g})..b(false,' Before that ')..a.num(o.n)..b(false,' people lived here.')
end
local db=af.ruinText
function af.ruinText(g)local t,x=at.text(g);if t then return t,x end;return db(g)end
L.add({dm_omen={thing=true,t={false,'The dogs are leaving'},x={false,'{c}, early morning. The dogs walk away down the road in silence, the cats behind them. No birds since yesterday. The old people watch and pack.'},o={
{{false,'Put money and things in a safe place'},function(c)R.keep=A();ar(c,0,6);return b(false,'The neighbours laughed. One asked if his china could go there too.')end},
{{false,'Go away for a week'},{stress=-2},{false,'Tickets are at the station, the path is on the map. Be quick.'}},{{false,'Warn the town hall'},function(c)if q(10)<=c.stats[5]then R.warn=true;aw(m.S(a.hero)or 1,8);return b(false,'They listened and opened the cellars. Just in case.')end;return b(false,'The clerk wrote down: "Dogs. Noted."')end}}},
dm_come={t={false,'The town that is not there'},x={false,'You had read about it, but the paper had no smell. {c}: a street begins and has no houses. A queue stands at the well. "Are you here to help or to look?"'},o={
{{false,'Clear the rubble · 25 energy'},function(c)if not co(c,25)then return false end;local e=m.S(a.hero);aw(e,10);ar(c,10,0);for G,s in ipairs(aK.mods)do if s.cid==e and s.ruin then s.left=z(1,s.left-6)end end;return b(false,'By evening a whole street was clear. Under it lay a sign: "Open".')end},
{{false,'Give money for bread · $20'},{cash=-20,fame=12,mood=10,honor=3},{false,'The bread was gone in an hour. You got a piece too.'}},{{false,'Look for things without owners'},function(c)local j=6+q(24);c.cash=c.cash+j;ar(c,-14,10);if a.Street then local v=a.Street.get();v.rep=M(100,v.rep+2)end;if q(4)==1 then a.EduLaw.openCase(m.S(a.hero),b(false,'Looting'),60,30,3);return b(false,'Found ')..a.dollars(j)..b(false,'. Then a patrol found you.')end;return b(false,'Found ')..a.dollars(j)..b(false,' in a child\'s money box.')end},
{{false,'Only walk the streets'},{mood=-8},{false,'Chalk on a wall: "We are at aunt\'s. The key is where it was."'}}}},})local da=ay.onHexEnter
function ay.onHexEnter(o)da(o)
local e=m.S(o);local p=e and R.hits[e]if p and af.ruinLevel(e)>25 and R.met[e]~=p.d and p.d<A()then R.met[e]=p.d;if L.push('dm_come',{c=e})then R.door=true end end
end
function at.door()if R.door then R.door=nil;return L.q[1]~=nil end end
local function cS(c)
local K=R.plan
if K then
if A()<K.d then return end
R.plan=nil
if K.c==m.S(a.hero)and R.warn then R.warn=nil;aw(K.c,15)end
local cL=c.cash
at.strike(K.k,K.c)if c.alive and K.c==m.S(a.hero)and not(R.keep and A()-R.keep<15)then local j=M(N(cL*0.2),150);if j>0 then c.cash=c.cash-j;a.log(b(false,'Losses'),b(false,'Left under the rubble: ')..a.dollars(j))end end
return
end
if A()<60 or q(64)>1 or aU.pending then return end
local aL=m.Cities()local g=q(7)==1 and m.S(a.hero)or q(#aL)local u=aL[g]if u.ghost or af.ruinLevel(g)>0 then return end
local U={}for G,d in ipairs(cC)do if X[d][6](u.cells[1],u)then U[#U+1]=d end end
if#U==0 then return end
R.plan={k=U[q(#U)],c=g,d=A()+7+q(7)}if g==m.S(a.hero)and q(3)>1 then L.push('dm_omen',{c=g})end
end
local E={list={},next=90}local k={}a.Great=k
local _={rail={{false,'A railway'},90,{false,'trains to the very town'},1840},
road={{false,'A highway'},70,{false,'a highway: faster and cheaper travel'},1900},dam={{false,'A dam with a power station'},110,{false,'work and light for the land'},1890},
light={{false,'A lighthouse'},40,{false,'a safe shore and trade'},0},mast={{false,'A radio tower'},60,{false,'fame travels further'},1922},air={{false,'An airport'},100,{false,'planes to the wide world'},1925},
stat={{false,'A monument'},35,{false,'pride and visitors with cameras'},0},park={{false,'A nature reserve'},45,{false,'clean air and silence'},1880},star={{false,'An observatory'},55,{false,'scholars, schools and clear nights'},0},
}local bv={'rail','road','dam','light','mast','air','stat','park','star'}k.WORK=_
local cz={dam={econ=14,clean=-1},light={econ=6,safe=1},mast={econ=4},air={econ=6},stat={econ=5},park={clean=3,econ=2},star={econ=4,care=1},rail={econ=8},road={econ=6}}
function k.mast()for G,h in ipairs(E.list)do if h.k=='mast'and h.e then return true end end end
local function bb(g,d)for G,h in ipairs(E.list)do if h.c==g and(not d or h.k==d)then return h end end end
k.of=bb
local function bU(g,d)local o=m.cityHex(g)if d=='rail'or d=='road'then return o end
local cr={};for G,h in ipairs(E.list)do cr[h.h]=true end
local function cZ(r)if m.S(r)or m.W(r)~=nil or cr[r]then return false end;for I=1,6 do local B=m.near(r,I);if B and m.road(r,B)then return false end end;return true end
local cw={light=function(r)return aG(r,function(B)return m.W(B)==0 end)end,star=function(r)return m.T(r)>=2 end,dam=function(r)return m.T(r)>=2 or aG(r,function(B)return m.W(B)end)end,park=function(r)return m.B(r)==1 or m.T(r)==3 end,air=function(r)return m.T(r)==1 end}
return aG(o,function(r)return cZ(r)and(not cw[d]or cw[d](r))end,2)end
local function bj(g,d)return m.roadPath(m.cityHex(g),d=='rail'and function(r)local e=m.S(r);return e and e~=g and m.Cities()[e].station end or function(r)local e=m.S(r);return e and e~=g and m.Cities()[e].class>=M(3,m.Cities()[g].class+1)end)end
function k.fits(g,d)local u,h=m.Cities()[g],_[d]if u.ghost or a.year<h[4]or bb(g,d)then return false end
if d=='rail'then return not u.station and bj(g,d)~=nil end
if d=='air'then return not u.air and u.class>=2 and bU(g,d)~=nil end
if d=='road'then return bj(g,d)~=nil end
return bU(g,d)~=nil
end
local function bh(h)return _[h.k][2]end
function k.start(g,d,am)local h={k=d,c=g,h=bU(g,d),p=0,y=a.year,me=0,st=0,my=am or nil}E.list[#E.list+1]=h;a.layerKey=nil
a.log(b(false,'Great works'),y(_[d][1])..': '..ag(g)..b(false,'. The work has begun.'))
aU.news=y(_[d][1])..': '..ag(g)return h
end
local function b9(h)local u=m.Cities()[h.c]if h.k=='rail'then local p=bj(h.c,'rail');if h.r then p=h.r elseif p then h.r=p end;if p then m.layRail(p)end
elseif h.k=='air'then u.air,u.futureAir=true,nil
elseif h.k=='road'and not h.r then h.r=bj(h.c,'road');if h.r then m.paveRoad(h.r,4)end end
end
function k.name(h)return y(_[h.k][1])..(h.nm and' «'..h.nm..'»'or'')end
local function aa(h)h.e=a.year;b9(h)if h.me>=25 then h.nm=a.person.name;aw(h.c,25);ar(a.person,20,-15);if af then af.add(b(false,'Completed: ')..y(_[h.k][1])..', '..ag(h.c)..b(false,'. Your name is on the plaque.'))end end
a.log(b(false,'Great works'),k.name(h)..', '..ag(h.c)..b(false,': open. Now there is ')..y(_[h.k][3])..'.')aU.news=k.name(h)..': '..ag(h.c);a.layerKey=nil;aT.refresh()if m.S(a.hero)==h.c then L.push('gw_open',{n=y(_[h.k][1]),c=h.c})end
end
local function a4(h,j)h.p=h.p+j;if h.p>=bh(h)and not h.e then aa(h)end end
function k.give(h,j)local c=a.person
if c.cash<j then a.err=b(false,'Not enough money.');return false end
return w.tx(function()c.cash=c.cash-j;h.me=h.me+N(j/8);aw(h.c,z(1,N(j/25)));a.err=b(false,'The money went into concrete. You are in the book of donors.');a4(h,j/8);return true end)
end
function k.work(h)local c=a.person
if m.S(a.hero)~=h.c then a.err=b(false,'The site is in ')..ag(h.c)..'.';return false end
if h.day==A()then a.err=b(false,'You have worked your shift.');return false end
if c.energy<30 then a.err=b(false,'You need 30 energy.');return false end
if not az.spend(300)then return false end
return w.tx(function()h.day=A();c.energy=c.energy-26;local aq=6+m.Cities()[h.c].class;c.cash=c.cash+aq;h.me=h.me+1;W.gainCraft(c,4,1)a.err=b(false,'A shift on the site: +')..a.dollars(aq)..'. '..y(({{false,'You laid a hundred and twelve bricks and took one out: a hedgehog slept under it.'},{false,'The foreman drew a sun instead of a signature.'},{false,'From the scaffold you can see the next town. It waves its washing.'}})[q(3)])
a4(h,1.5);if q(5)==1 then L.push('gw_'..({'find','risk','song'})[q(3)],{c=h.c,n=y(_[h.k][1])})end
return true
end)end
k.COST=150
function k.propose(g,d)local c=a.person
local c3=a.Politics and a.Politics.mayorCid==g
if#E.list>0 then for G,h in ipairs(E.list)do if h.c==g and not h.e then a.err=b(false,'The town is already building. It cannot carry two great works at once.');return false end end end
if not c3 and a.Politics and a.Politics.getFame(g)<25 then a.err=b(false,'They will listen when they know you: fame 25 is needed.');return false end
if c.cash<k.COST then a.err=b(false,'The project and the first payment: ')..a.dollars(k.COST)..'.';return false end
return w.tx(function()c.cash=c.cash-k.COST;local h=k.start(g,d,true);h.me=15;a4(h,12);aw(g,8);a.err=b(false,'The plan is accepted. You drove in the first peg.');return true end)end
local function cP()for G,h in ipairs(E.list)do if h.c==m.S(a.hero)and not h.e then return h end end end
local function aS(j)return function()local h=cP();if h then a4(h,j)end end end
L.add({gw_open={t={false,'The opening'},x={false,'A band, a ribbon, a speech of forty minutes. {n}: done. The scissors are blunt, so a goat bit through the ribbon.'},o={
{{false,'Stand in the front row'},{mood=12,fame=3},{false,'In the photograph you stand next to the goat. The goat is recognised more often.'}},{{false,'Come at night when nobody is there'},{mood=10,stress=-14},{false,'The watchman said: "I like it quiet too."'}}}},
gw_find={t={false,'Under the foundation'},x={false,'The bucket lifted a small chest. Inside is a clay bird, a thousand years old, and it whistles.'},o={{{false,'Give it to the museum'},function(c)aS(-3)();aw(m.S(a.hero)or 1,8);ar(c,10,0);return b(false,'Work stopped for a week. The bird whistles under glass if asked.')end},{{false,'Sell it to a dealer'},{cash=35,honor=-3},{false,'The dealer whistled and left faster than usual.'}},{{false,'Wall it in again, for luck'},function()aS(4)();return b(false,'Not one accident since. On windy nights the wall sings.')end}}},
gw_risk={t={false,'The deadline'},x={false,'The foreman whispers: it can be ready for the holiday if nobody waits for the concrete to set.'},o={{{false,'Wait as long as it takes'},function()aS(1)();return b(false,'The concrete set. So did the foreman\'s face, but it softened later.')end},{{false,'Be ready for the holiday'},function(c)if q(2)==1 then aS(10)();return b(false,'It held. You walked round that corner for a long time.')end;aS(-12)();c.health=z(5,c.health-10);return b(false,'The corner sank at night. Luckily at night.')end}}},
gw_song={t={false,'Lunch on the scaffold'},x={false,'Forty people sit on a beam eating onions. Somebody began to sing and the crane stopped to listen.'},o={
{{false,'Join in'},function(c)ar(c,12,-12);aS(2)();return b(false,'After lunch the work went to the beat.')end},{{false,'Tell them about the town below'},{fame=4,mood=6},{false,'They listened and pointed: "There is my house."'}}}},
})local b6={dam={{-24,-12,-14,10,14,10,24,-12},{-20,-12,20,-12},{-12,-12,-9,9},{-4,-12,-3,9},{4,-12,3,9},{12,-12,9,9},{-18,15,-9,13,0,16,9,13,18,15},{-12,20,-4,18,4,20,12,18},{-6,-12,-6,-22,6,-22,6,-12}},light={{-6,14,-4,-12,4,-12,6,14,-6,14},{-6,-12,6,-12},{-4,-12,-4,-19,0,-24,4,-19,4,-12},{-5,4,5,4},{-5,-3,5,-3},{8,-16,24,-22},{8,-14,26,-13},{-8,-16,-24,-22},{-8,-14,-26,-13},{-16,16,-8,13,8,13,16,16}},
mast={{-12,16,0,-28,12,16},{-9,6,9,6},{-6,-5,6,-5},{-12,16,9,6,-6,-5,3,-15},{12,16,-9,6,6,-5,-3,-15},{7,-30,11,-25,7,-20},{-7,-30,-11,-25,-7,-20},{12,-34,18,-25,12,-16},{-12,-34,-18,-25,-12,-16}},air={{-26,12,26,12},{-26,17,26,17},{-18,14,-10,14},{-4,14,4,14},{10,14,18,14},{-20,-4,12,-10,20,-14,16,-6,-16,0,-20,-4},{2,-8,-8,-18,-4,-19,8,-9},{0,-4,-6,6,-2,6,7,-5}},
stat={{-12,16,12,16,12,11,-12,11,-12,16},{-7,11,-7,-2,7,-2,7,11},{-3,-2,-4,-14,-1,-18,3,-15,3,-2},{3,-14,12,-24},{-4,-12,-9,-5},{-2,-18,-2,-23,2,-23,2,-18}},park={{-20,14,20,14},{-14,14,-14,2},{-20,4,-14,-14,-8,4,-20,4},{14,14,14,4},{8,6,14,-10,20,6,8,6},{-4,14,-4,4,-8,0,-9,-5},{-4,4,4,3,5,14},{4,3,7,-2,11,-3},{7,-2,5,-8}},
star={{-14,14,-14,0,14,0,14,14,-14,14},{-13,0,-11,-9,-5,-15,5,-15,11,-9,13,0},{2,-14,12,-26,16,-22,7,-12},{-3,14,-3,6,3,6,3,14},{-20,-20,-20,-14},{-23,-17,-17,-17},{22,-34,22,-28},{19,-31,25,-31}},}local b7={dam={{-24,-14,48,4},{-6,-22,12,8},{-18,-10,3,12},{15,-10,3,12}},light={{-5,-19,10,3},{-5,-3,10,7},{-3,-26,6,3}},
mast={{-3,12,6,5},{-1,-31,3,6}},air={{-6,14,12,2},{-14,-4,20,3}},stat={{-12,12,24,4},{-3,-14,6,12},{-7,-1,3,12}},park={{-15,4,3,10},{13,6,3,8},{-4,3,9,3}},star={{-14,3,5,11},{9,3,5,11},{-13,-1,26,3}},crane={{-13,-24,3,40},{-18,-27,9,5},{8,-10,9,7},{8,5,10,5}},
}local b_={{-12,16,-12,-24,18,-24},{-12,-16,-4,-24},{-18,-24,-12,-24},{12,-24,12,-10},{8,-10,16,-10,16,-4,8,-4,8,-10},{-2,16,-2,4,18,4,18,16},{-2,10,18,10},{8,4,8,16},{-20,16,22,16}}local cG={{-22,-16,-18,-24,-20,-32,-14,-40},{-14,-18,-11,-26,-13,-34},{18,-14,21,-22,18,-30,22,-38}}
function k.sign(d,n,i,aH)for G,p in ipairs(b6[d]or b_)do aH(n,i,p)end
for G,p in ipairs(b7[d]or b7.crane)do a.ink(n+p[1],i+p[2],p[3],p[4])end
end
function k.busy(r)for G,h in ipairs(E.list)do if h.h==r then return true end end end
local function dd(n,i,p)for d=1,#p-3,2 do a.line(n+p[d],i+p[d+1],n+p[d+2],i+p[d+3])end end
function k.mark(r,n,i,aH)for G,h in ipairs(E.list)do if h.h==r then
local v=not h.e and b_ or b6[h.k]if v then
local aC,aD=0,0
if h.k=='rail'or h.k=='road'then aC,aD=-30,12 else a.cut(n-24,i-20,48,38)end
k.sign(not h.e and'crane'or h.k,n+aC,i+aD,aH)end
end end
local e=m.S(r)if e and af.ruinLevel(e)>10 then
for G,p in ipairs(cG)do aH(n,i,p)end
a.cut(n+4,i-14,13,15);aH(n,i,{3,-14,6,-9,4,-5,9,-2,8,2,17,1,15,-6,18,-10});aH(n,i,{6,2,15,-9});aH(n,i,{8,-8,14,2})end
end
function k.note(r)for G,h in ipairs(E.list)do if h.h==r and not m.S(r)then return k.name(h)..', '..ag(h.c)..'. '..(h.e and b(false,'Opened in ')..h.e..b(false,'. Gives: ')..y(_[h.k][3])or b(false,'Under construction, ready: ')..M(99,N(h.p/bh(h)*100))..'%')..'.'end end
end
local function as(c)if not a.noEvents and c.alive then cS(c)end
for G,h in ipairs(E.list)do if not h.e then a4(h,(0.5+m.Cities()[h.c].class*0.22)*(af.ruinLevel(h.c)>30 and 0.3 or 1))end end
if a.noEvents or A()<E.next then return end
E.next=A()+420+q(420)
local bR=0;for G,h in ipairs(E.list)do if not h.e then bR=bR+1 end end
if bR>=3 or#E.list>=24 then return end
for G=1,12 do
local g=q(5)<=2 and m.S(a.hero)or q(#m.Cities());local d=bv[q(#bv)]if k.fits(g,d)and not(bb(g)and not bb(g).e)then k.start(g,d);return end
end
end
local function cN(u)for G,h in ipairs(E.list)do if h.c==u.id then
local P=h.e and cz[h.k]or{econ=7}u.econMod=(u.econMod or 0)+P.econ
for G,n in ipairs({'clean','care','safe'})do if P[n]and u.d[n]then u.d[n]=O(u.d[n]+P[n],1,10)end end
end end
end
local function aB()
local g,c=m.S(a.hero),a.person
if g and m.Cities()[g].ghost then g=nil end
a.header(b(false,'Great works'),b(false,'what stays on the map'))for d,h in ipairs({'dam','light','crane','mast','star','stat','park'})do k.sign(h,42+(d-1)*66,122,dd)end
a.ink(8,140,464,2)a.tabs({b(false,'Built and building'),b(false,'Propose')})if k.sel and E.list[k.sel]then
local h=E.list[k.sel]a.bold(16,212,k.name(h),448,22);a.text(16,242,ag(h.c)..(h.e and b(false,' · opened in ')..h.e or b(false,' · begun in ')..h.y),448,18)
a.bar(272,b(false,'Ready'),h.e and 100 or M(99,N(h.p/bh(h)*100)),100)local i=a.wrap(b(false,'Gives: ')..y(_[h.k][3])..b(false,'. Your part: ')..h.me..(h.me>=25 and b(false,'. Your name will be on the plaque.')or b(false,' of 25 to have your name on the plaque.')),306,444,26)+10
if not h.e then
a.btn(8,i,464,60,b(false,'Work a shift · 5 h'),function()k.work(h)end)a.btn(8,i+68,228,60,b(false,'Give $25'),function()k.give(h,25)end);a.btn(244,i+68,228,60,b(false,'Give $100'),function()k.give(h,100)end)
end
a.btn(8,i+136,464,60,b(false,'Show on the map'),function()a.sel,a.center,a.layerKey=h.h,h.h,nil;a.screen='map'end)a.bottom(function()k.sel=nil end);return
end
if a.filter==1 then
if#E.list==0 then a.wrap(b(false,'Nobody is building anything great yet. Once in a year or two the country starts, or you may propose it yourself.'),220,444,26)end
local t,x=a.pager(620,#E.list,6)for d=t,x do local h=E.list[#E.list+1-d];local i=208+(d-t)*67
a.card(8,i,464,61,function()k.sel=#E.list+1-d end)a.bold(20,i+7,k.name(h),440,19);a.text(20,i+34,ag(h.c)..' · '..(h.e and b(false,'since ')..h.e or b(false,'ready: ')..M(99,N(h.p/bh(h)*100))..'%'),440,17)end
elseif not g then a.wrap(b(false,'You must propose it to a town and there is none here.'),220,444,26)else
local i=a.wrap(ag(g)..b(false,'. The project and the first payment cost $150, then the town builds for one to three years. Faster if you help.'),210,444,24)+6
k.c=k.c and k.c.d==A()and k.c.i==g and k.c.n==#E.list and k.c or(function()local ax={};for G,d in ipairs(bv)do if k.fits(g,d)then ax[#ax+1]=d end end;return{d=A(),i=g,n=#E.list,l=ax}end)()for G,d in ipairs(k.c.l)do if i<650 then a.btn(8,i,464,44,y(_[d][1]),function()
a.confirm(y(_[d][1])..'?',b(false,'The town gets: ')..y(_[d][3])..b(false,'. Your word costs ')..a.dollars(k.COST)..'.',function()if k.propose(g,d)then k.sel=#E.list end end,b(false,'Propose'))end);i=i+49 end end
end
a.bottom(a.back)end
w.reg('great',{reset=function()R=bz();E={list={},next=90};k.sel,k.c=nil,nil end,week_end=as,city_mod=cN,extra=function()return{q=R,g=E}end,setExtra=function(n)R=bz();for d,C in pairs(n.q or{})do R[d]=C end
E=n.g or{list={},next=A()+90};E.list=E.list or{};k.sel,k.c=nil,nil
if#m.Cities()>0 then for G,h in ipairs(E.list)do if h.e then b9(h)end end end
end,deal_cards=function(aj)aj[#aj+1]={b(false,'Great works of the land'),function()k.sel=nil;a.open('great',1)end}end,screens={great=aB},})
end
do
local a=w.V
local N,M,z,D,O=w.math.fl,w.math.min,w.math.max,w.math.round,w.math.clamp
local b=a.L
local m,W,L=a.World,a.Hero,a.Scene
local q=L.dice
local function y(C)return b(C[1],C[2])end
local bs={{false,'An octopus has three hearts and blue blood.'},
{false,'Honey does not spoil: edible honey was found in ancient tombs.'},{false,'To a botanist a banana is a berry and a strawberry is not.'},
{false,'A day on Venus is longer than its year.'},{false,'Lightning is several times hotter than the surface of the Sun.'},{false,'The Eiffel Tower is taller in summer: iron expands.'},
{false,'The heart of a shrimp is in its head.'},{false,'Wombats leave droppings shaped like cubes.'},{false,'A giraffe has as many neck bones as a human: seven.'},
{false,'Crows recognise human faces and hold grudges for years.'},{false,'Sea otters hold paws in their sleep so as not to drift apart.'},
{false,'There are more trees on Earth than stars in our Galaxy.'},{false,'The shortest war in history lasted under an hour: Zanzibar, 1896.'},
{false,'Oxford University is older than the Aztec Empire.'},{false,'Cleopatra lived closer to the Moon landing than to the building of the Great Pyramid.'},
{false,'The friction match came after the lighter: 1826 against 1823.'},{false,'The tin can is about half a century older than the tin opener.'},
{false,'The first traffic light stood in London in 1868. It ran on gas and exploded.'},{false,'The fingerprints of a koala are hard to tell from human ones.'},
{false,'A bumblebee beats its wings about two hundred times a second.'},{false,'One cloud of middling size weighs hundreds of tons.'},{false,'Hot water sometimes freezes faster than cold. Why is still argued.'},
{false,'Giant pandas eat for about twelve hours a day.'},{false,'Butterflies taste with their feet.'},{false,'A person is a little taller in the morning than in the evening.'},
{false,'There are more possible games of chess than atoms in the visible Universe.'},{false,'Australia once ran a military operation against emus. The emus held out.'},
{false,'The Tower of Pisa began to lean while it was being built.'},{false,'Cats sleep for two thirds of their lives.'},{false,'A snail has thousands of teeth, all on its tongue.'},
{false,'There is gold in sea water, but getting it costs more than it is worth.'},{false,'Paper can be folded in half, but the record is only twelve times.'},
{false,'Whales sing, and their songs change with time like fashion.'},{false,'A tardigrade can survive boiling water and open space.'},{false,'Antarctica has a red waterfall: the water is full of iron.'},
{false,'A sloth can hold its breath longer than a dolphin.'},{false,'The word "salary" is related to salt.'},{false,'Saturn is lighter than water: in a huge bath it would float.'},
{false,'Ants live on every continent but Antarctica.'},{false,'Birch bark burns even when it is wet.'},{false,'Pink flamingos are born grey.'},
{false,'The first novel in the world was written by a woman in Japan a thousand years ago.'},{false,'The Moon moves away from the Earth by almost four centimetres a year.'},
{false,'Smells bring back memories more strongly than pictures do.'},}local cH={{1826,'Во Франции сделали первый снимок светом. Выдержка несколько часов.','In France the first photograph was made. The exposure took hours.'},
{1844,'Морзе передал по проводу первую телеграмму между городами.','Morse sent the first telegram between two cities.'},{1846,'Врачи впервые усыпили больного эфиром перед операцией.','Doctors put a patient to sleep with ether before surgery.'},
{1863,'В Лондоне открыли железную дорогу под землёй.','London opened a railway under the ground.'},{1869,'Менделеев разложил элементы по таблице и оставил пустые места. Их заполнят.','Mendeleev laid out the elements in a table and left gaps. They will be filled.'},
{1876,'Белл запатентовал телефон.','Bell patented the telephone.'},{1879,'Эдисон показал лампу, которая горит ночь напролёт.','Edison showed a lamp that burns all night.'},{1885,'Пастер впервые привил человека от бешенства.','Pasteur gave the first rabies vaccine to a person.'},
{1886,'Бенц получил патент на коляску без лошади.','Benz patented a carriage without a horse.'},{1895,'Рентген увидел кости сквозь кожу. Братья Люмьер показали кино.','Roentgen saw bones through skin. The Lumiere brothers showed moving pictures.'},
{1901,'Вручили первые Нобелевские премии.','The first Nobel Prizes were awarded.'},{1903,'Братья Райт пролетели двенадцать секунд.','The Wright brothers flew for twelve seconds.'},{1911,'Амундсен дошёл до Южного полюса.','Amundsen reached the South Pole.'},
{1912,'«Титаник» не дошёл до Нью-Йорка.','The Titanic never reached New York.'},{1922,'Инсулин спас первого больного диабетом.','Insulin saved the first patient with diabetes.'},{1927,'Линдберг перелетел океан один. Кино заговорило.','Lindbergh crossed the ocean alone. Films began to talk.'},
{1928,'Флеминг забыл вымыть посуду и открыл пенициллин.','Fleming forgot to wash the dishes and found penicillin.'},{1930,'Нашли Плутон. Имя предложила школьница.','Pluto was found. A schoolgirl suggested the name.'},{1937,'Открыли мост Золотые Ворота. Работавших на нём спасала сетка.','The Golden Gate Bridge opened. A net saved many of its builders.'},
{1938,'В Венгрии запатентовали шариковую ручку.','The ballpoint pen was patented in Hungary.'},{1947,'Изобрели транзистор. Он меньше спички.','The transistor was invented. It is smaller than a match.'},{1953,'Люди поднялись на Эверест и прочли, как свёрнута молекула жизни.','People climbed Everest and learned how the molecule of life is coiled.'},
{1957,'Первый спутник пищит над головой. Его слышно по радио.','The first satellite beeps overhead. The radio picks it up.'},{1961,'Гагарин облетел Землю за 108 минут.','Gagarin went round the Earth in 108 minutes.'},{1967,'В Кейптауне впервые пересадили сердце.','The first heart transplant was done in Cape Town.'},
{1969,'Человек наступил на Луну. Следы останутся на миллионы лет.','A man stepped on the Moon. The prints will last for millions of years.'},{1971,'По сети отправили первое электронное письмо. Текст его забыли.','The first e-mail was sent. Nobody remembers what it said.'},
{1973,'Сделали первый звонок с мобильного телефона. Позвонили конкуренту.','The first mobile phone call was made. It was to a rival.'},{1980,'Оспы на Земле больше нет: объявили врачи всего мира.','Smallpox is gone from the Earth, the doctors of the world declared.'},
{1986,'Комета Галлея вернулась, как обещала.','Halley\'s comet came back as promised.'},{1989,'Стена в Берлине пала за одну ночь.','The wall in Berlin fell in one night.'},{1990,'На орбиту вывели телескоп «Хаббл». Он близорук, ему сделают очки.','The Hubble telescope went up. It is short-sighted and will get glasses.'},
{1991,'Открыли первый сайт. На нём написано, что такое сайт.','The first website opened. It explains what a website is.'},{1997,'Компьютер обыграл чемпиона мира по шахматам.','A computer beat the world chess champion.'},{2001,'Начала работу энциклопедия, которую пишут все.','An encyclopedia that everybody writes has started.'},
{2004,'Два марсохода рассчитаны на девяносто дней. Один проработает четырнадцать лет.','Two Mars rovers were built for ninety days. One will work for fourteen years.'},{2012,'Нашли частицу, которую искали почти полвека.','A particle sought for almost half a century was found.'},
{2015,'Гравитационные волны впервые услышали: две чёрные дыры столкнулись миллиард лет назад.','Gravitational waves were first heard: two black holes met a billion years ago.'},{2019,'Показали первый снимок чёрной дыры. Похоже на бублик.','The first picture of a black hole was shown. It looks like a bagel.'},
}local Q={n=0}local k={}a.Facts=k
local function c9()local ax,aX,a5,aL={},nil,nil,0
for d,u in ipairs(m.Cities())do if not u.ghost then ax[#ax+1]=d;aL=aL+u.pop;if not aX or u.pop>m.Cities()[aX].pop then aX=d end;if not a5 or u.pop<m.Cities()[a5].pop then a5=d end end end
local function bO(d)return m.title(m.Cities()[d])end
local p=q(6)if p==1 then return b(false,'The largest place on the map: ')..bO(aX)..', '..a.num(m.Cities()[aX].pop)..b(false,' people.')end
if p==2 then return bO(a5)..b(false,': only ')..a.num(m.Cities()[a5].pop)..b(false,' people live here, and everyone knows whose dog that is.')end
if p==3 then local j=m.country(a.hero);local e=0;for G,d in ipairs(j.ids)do if a.Prison.has(d)then e=e+1 end end;return b(false,'Prisons in your country: ')..e..b(false,'. Other towns send their convicts there.')end
if p==4 then return b(false,'This whole world holds ')..a.num(aL)..b(false,' people. You are one of them.')end
local t=ax[q(#ax)];local u=m.Cities()[t]if p==5 and u.now>0 then return bO(t)..b(false,' is known for this: ')..a.lower(m.product(u,1))..'.'end
local j=0;for G in pairs(a.Doom.hits())do j=j+1 end
return j>0 and b(false,'Towns that lived through a great disaster in your time: ')..j..'.'or b(false,'Old people say the surest omens are printed in the papers, but a day later.')
end
function k.take()Q.n=Q.n%#bs+1;return Q.n%4==0 and c9()or y(bs[(Q.n*17+(a.seed or 1))%#bs+1])end
function k.line()local h=N((a.elapsed or 0)/7);if Q.w~=h or not Q.s then Q.w,Q.s=h,k.take()end;return Q.s end
local f={{{false,'A fellow traveller'},{false,'A stranger on the bench knows an odd thing: "{n}" He watches whether you believe it.'},true,
{{false,'Tell one of your own'},{mood=8,fame=1},{false,'He wrote it on his cuff.'}},{{false,'Bet $2 on it'},{cash=-2,mood=4},{false,'You went to the library. He was right.'}}},
{{false,'Somebody else\'s umbrella'},{false,'In the morning you took an umbrella in the hall. In the evening you saw it was not yours. A note in the handle: "Return it, it is used to me."'},nil,
{{false,'Return it'},{mood=8,fame=2},{false,'The owner gave you yours. It was used to you too.'}},{{false,'Keep it'},{mood=2,stress=3},{false,'It opens when it likes.'}}},
{{false,'The circus passed'},{false,'An elephant was led down the main street. It stopped at the bakery and stood until they brought a bun.'},nil,
{{false,'Buy it another · $1'},{cash=-1,mood=12},{false,'It put its trunk on your shoulder. The shoulder remembers.'}},{{false,'Go about your business'},{stress=-2},{false,'The elephant was going the same way on business.'}}},
{{false,'A bottle'},{false,'A bottle in a ditch, a map in the bottle: your town, a cross, the words "it was good here".'},nil,{{false,'Find the place'},{mood=12,energy=-10,stress=-8},{false,'A bench, a view of the river, nobody. It was good.'}},{{false,'Dig under the cross'},function(c)if q(3)==1 then c.cash=c.cash+22;return b(false,'A tin and $22. And one more map.')end;c.energy=z(0,c.energy-14);return b(false,'The worms watched with respect.')end}},
{{false,'The post office cat'},{false,'The cat lay down on your letter and will not move. The postmaster says: "He sorts. So it should not be sent."'},nil,
{{false,'Trust the cat'},{mood=7,stress=-6},{false,'A week later you were glad it was not sent.'}},{{false,'Send a telegram · $2'},{cash=-2,mood=3},{false,'The cat lay down on the operator.'}}},
{{false,'A raffle'},{false,'A drum turns in the square. First prize: a live goose. Second prize: two geese.'},nil,{{false,'A ticket for $2'},function(c)if c.cash<2 then a.err=b(false,'You have no $2.');return false end;c.cash=c.cash-2;local J=q(10);if J==1 then c.cash=c.cash+45;return b(false,'You won money, $45. The geese looked relieved.')elseif J<5 then c.rations=(c.rations or 0)+3;return b(false,'A goose. It became three dinners and a long regret.')end;return b(false,'Nothing. The goose winked.')end},{{false,'Just watch'},{mood=5},{false,'Second prize went to the man who had won the first.'}}},
{{false,'The night tuner'},{false,'At two in the night somebody tunes a piano in the empty house opposite. The same note, each time a little truer.'},nil,
{{false,'Go up to the window'},{mood=10,energy=-6},{false,'Nobody there, but the key was still going down.'}},{{false,'Listen and fall asleep'},{energy=12,stress=-10},{false,'In the morning you woke up in tune.'}}},
{{false,'The tower clock'},{false,'The tower clock struck thirteen. The town decided to call that hour a gift.'},nil,{{false,'Spend it asleep'},{energy=15},{false,'The best hour of the month.'}},{{false,'Spend it on a walk'},{mood=12,stress=-6},{false,'Everyone walked and said hello. Tomorrow they will pretend it never was.'}}},
{{false,'A photographer'},{false,'A photographer asks you to stand with a strange family: to make the number even.'},nil,{{false,'Stand with them'},{mood=9,fame=1},{false,'They sent the picture. On the back: "uncle, Peter, we think".'}},{{false,'Decline'},{stress=-1},{false,'They put a chair in your place. It came out best of all.'}}},
{{false,'A duel at chess'},{false,'An old man in the yard has waited for a rival since spring. The board is set, white to move, a nest on the rook.'},nil,
{{false,'Sit down to play'},function(c)if q(12)<=c.stats[4]then c.mood=O((c.mood or 60)+12,0,100);return b(false,'You won without moving the rook. He shook hands with you and the bird.')end;c.mood=O((c.mood or 60)+5,0,100);return b(false,'Mate. "Come in autumn, the chicks will be gone."')end},{{false,'Feed the bird'},{mood=6},{false,'The old man counted it as a move.'}}},
{{false,'A case at the station'},{false,'A porter handed you a case and ran off. Inside are forty left gloves.'},nil,{{false,'Take it to lost property'},{mood=5,fame=2},{false,'Forty right ones have lain there for three years.'}},{{false,'Sell them at the market'},{cash=11,stress=2},{false,'A one-armed man bought them without bargaining.'}}},
{{false,'A snowman'},{false,'At night a snowman appeared in the yard in your hat. The hat is on your head. Now there are two.'},'winter',{{false,'Say hello'},{mood=10},{false,'By spring he had lost weight but kept his bearing.'}},{{false,'Swap hats'},{mood=6,health=1},{false,'His hat is warmer.'}}},
{{false,'Falling stars'},{false,'August, the sky is falling. The neighbours sit on the roof and nobody says what they wished.'},'august',{{false,'Wish for money'},function(c)local j=q(12);c.cash=c.cash+j;return b(false,'In the morning an old coat gave up ')..a.dollars(j)..'.'end},{{false,'Wish for peace'},{stress=-20,mood=8},{false,'It came true at once and lasted until morning.'}}},
}for d,I in ipairs(f)do L.add({['fc_'..d]={thing=true,t=I[1],x=I[2],o={I[4],I[5]}}})end
local function as(c)if not c.alive then return end
if a.noEvents or L.q[1]or not m.S(a.hero)or a.jailed and a.jailed()or(a.elapsed or 0)<(Q.next or 20)or a.Trip and a.Trip.away()then return end
Q.next=(a.elapsed or 0)+28+q(30)Q.seen=Q.seen or{}for G=1,8 do
local d=q(#f);local h=f[d][3];local s=a.current()if not Q.seen[d]and(h~='winter'or(s==12 or s<=2)and a.heat(a.hero)<=2)and(h~='august'or s==8)then
local j=0;Q.seen[d]=true;for G in pairs(Q.seen)do j=j+1 end;if j>=#f-2 then Q.seen={[d]=true}end
L.push('fc_'..d,{n=h==true and k.take()or nil});return
end
end
end
local function a_()if Q.y==a.year then return end
if not Q.y then Q.y=a.year;return end
if a.current()<3 then return end
Q.y=a.year
for G,i in ipairs(cH)do if i[1]==a.year then a.log(b(false,'The world'),b(i[2],i[3]));if a.Events then a.Events.news=b(i[2],i[3])end end end
end
w.reg('facts',{reset=function()Q={n=0}end,week_end=as,day_step=a_,extra=function()return Q end,setExtra=function(n)Q=n or{};Q.n=Q.n or 0 end})
end
