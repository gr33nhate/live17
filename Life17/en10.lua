local z=L17
do
local a=z.V
local X,V,H,C,M=z.math.fl,z.math.min,z.math.max,z.math.round,z.math.clamp
local b,ab=a.L,a.roll
local u,aU,a6,U,S,O,aW=a.World,a.Civic,a.Know,a.Hero,a.Scene,a.Items,a.Store
local A={w={},sold={},line=nil}
a.Goods=A
local y=S.dice
local function F(G)return b(G[1],G[2])end
local function E()return a.elapsed or 0 end
local function cb()return a.year*12+a.current()end
local _=O.catalog()local aV=#_+1
local bO={{{false,'Market pies'},0.4,0.5,1,0,1,1,95,{false,'Food +24. Now and then with a surprise'},{k='now',fx={satiety=24,mood=3},risk={9,{health=-5,energy=-10},{false,'The filling was older than you. The stomach objects.'}}}},
{{false,'Smoked fish'},0.7,0.8,2,0,1,1,55,{false,'Food +38, then thirst: energy -3'},{k='now',sea=true,fx={satiety=38,energy=-3,mood=2}}},{{false,'Oranges'},1.0,1.4,4,1870,1,2,45,{false,'Health +2, mood +4. Dear in the north'},{k='now',south=true,g=1,like='136',fx={health=2,mood=4,satiety=8}}},
{{false,'Coffee beans'},0.2,0.3,3,0,1,2,70,{false,'Energy +16, stress +5'},{k='now',g=1,like='2456',fx={energy=16,stress=5}}},{{false,'Herbal tea'},0.1,0.2,2,0,1,1,70,{false,'Stress -9, makes you sleepy: energy -3'},{k='now',g=1,like='14',fx={stress=-9,energy=-3}}},
{{false,'Box of sweets'},0.4,0.8,4,1860,1,2,75,{false,'A present. Or for yourself: mood +7'},{k='now',g=1,like='1356',fx={mood=7,satiety=8},risk={12,{health=-2,stress=4},{false,'A tooth made itself known.'}}}},
{{false,'Pot of honey'},0.9,0.7,4,0,1,1,50,{false,'Health +3, food +10. A good present'},{k='now',g=1,like='1246',fx={health=3,satiety=10}}},{{false,'Bottle of wine'},1.2,1.0,5,0,1,2,65,{false,'Stress -12, mood +8, health -2'},{k='now',g=1,like='1356',fx={stress=-12,mood=8,health=-2,energy=-6}}},
{{false,'Strong bitters'},0.8,0.7,3,0,1,1,70,{false,'Stress -20, health -4. Shame in the morning'},{k='now',g=1,like='25',fx={stress=-20,mood=6,health=-4,energy=-14},risk={18,{cash=-3,fame=0,mood=-8},{false,'In the morning a hat and $3 were missing.'}}}},
{{false,'Tobacco and pipe'},0.2,0.3,3,0,1,1,80,{false,'Stress -10, health -3'},{k='now',g=1,like='26',fx={stress=-10,health=-3}}},{{false,'Sturdy boots'},1.6,3.0,14,0,2,1,70,{false,'Walking 15% easier. They pinch at first'},{k='keep',on='feet',n=45,start={stress=4,energy=-4},made={11}}},
{{false,'Warm underwear'},0.5,1.2,6,0,2,1,60,{false,'Fewer winter colds. Idle in summer'},{k='keep',on='under',n=30,made={8,9,28,29}}},{{false,'Fashionable hat'},0.3,4.0,9,0,2,2,55,{false,'Charm +10%. The wind takes it away'},{k='keep',on='head',n=40,g=1,like='56',charm=10,lose={5,{false,'The wind tried on your hat and left in it.'}},made={9}}},
{{false,'Silk scarf'},0.1,0.2,8,0,2,2,45,{false,'Charm +6%, a welcome present'},{k='keep',on='neck',n=50,g=1,like='1356',charm=6,made={28,9}}},{{false,'Umbrella'},0.6,1.5,4,0,2,1,75,{false,'Stress -1 a week. Likes to stay behind'},{k='keep',n=50,wk={stress=-1},lose={8,{false,'The umbrella stayed in somebody\'s hall. It is happier there.'}}}},
{{false,'White sun hat'},0.1,0.8,3,0,2,1,55,{false,'In the heat energy +4 a week'},{k='keep',on='head',n=24,hot=true,wk={energy=4},zone=3}},{{false,'Scent or cologne'},0.2,0.2,7,1860,2,2,60,{false,'Charm +12%, 10 weeks. Not everybody sneezes'},{k='keep',n=10,g=1,like='1356',charm=12}},
{{false,'Shaving set'},0.3,0.4,5,0,2,1,65,{false,'Job interviews +2. Cuts at times'},{k='keep',n=35,job=2,bad={8,{health=-1,mood=-2},{false,'You cut yourself hurrying to look better.'}}}},
{{false,'Guitar'},1.8,8.0,16,0,3,2,45,{false,'Mood +3 a week, good for a musician. The neighbours disagree'},{k='keep',music=true,n=200,wk={mood=3,stress=-2},bad={10,{stress=5},{false,'The neighbours knocked in time. Then out of time.'}},made={24}}},
{{false,'Gramophone'},7.0,20.0,34,1898,3,2,45,{false,'At home: mood +4, records $0.5'},{k='keep',n=250,home=true,wk={mood=4,stress=-2,cash=-0.5}},1965},{{false,'Radio set'},5.0,14.0,30,1926,3,1,55,{false,'At home: mood +3. The news: stress +1'},{k='keep',n=250,home=true,wk={mood=3,stress=1},made={7,2}}},
{{false,'Television'},14.0,60.0,85,1951,3,2,60,{false,'At home: mood +5, energy -3'},{k='keep',n=300,home=true,wk={mood=5,energy=-3}}},{{false,'Sewing machine'},9.0,25.0,38,1870,3,1,50,{false,'At home: $2.5 a week, energy -4'},{k='keep',n=260,home=true,wk={cash=2.5,energy=-4},craft={2,12},made={8,28}}},
{{false,'Chess set'},0.8,1.5,6,0,3,1,55,{false,'Stress -2 a week. Losing hurts'},{k='keep',n=150,g=1,like='246',wk={stress=-2},bad={10,{mood=-3},{false,'Mated in seven moves by the neighbour\'s child.'}},made={24}}},
{{false,'Camera'},1.1,1.6,32,1895,3,2,40,{false,'Photos: mood +2, $1 a week, film'},{k='keep',n=180,wk={mood=2,cash=1},craft={23,5},lose={1,{false,'The camera was stolen. The thief was in the picture, but he had the picture.'}}}},
{{false,'Paraffin stove'},2.0,5.0,8,1893,3,1,65,{false,'At home: $1 a week off food. It may flare'},{k='keep',n=120,home=true,wk={cash=1},bad={3,{health=-7,stress=8},{false,'The stove flared up. The eyebrow will grow back.'}},made={16,15}},1975},
{{false,'Potted fig'},3.0,10.0,4,0,3,1,55,{false,'At home: mood +1. Dries up without you'},{k='keep',n=120,home=true,g=1,like='14',wk={mood=1},lose={2,{false,'The fig shed its leaves. A draught, they say. Or you.'}}}},
{{false,'Cat in a basket'},3.2,9.0,2,0,3,1,40,{false,'Stress -3, mood +3. Eats $0.7 a week'},{k='keep',n=500,g=1,like='14',wk={stress=-3,mood=3,cash=-0.7},bad={9,{energy=-5,mood=1},{false,'At three in the morning the cat remembered something important.'}},lose={1,{false,'The cat left on business and did not say when he would be back.'}}}},
{{false,'Wrist watch'},0.1,0.1,24,1905,3,2,50,{false,'Interviews +3, stress -1. Thieves like them'},{k='keep',on='wrist',n=220,g=1,like='256',job=3,wk={stress=-1},lose={2,{false,'In the crowd somebody asked the time. The watch was gone.'},city=2},made={14}}},
{{false,'Fishing rod'},1.0,3.0,5,0,3,1,65,{false,'By water: food +12 a week, stress -2'},{k='keep',n=70,water=true,wk={satiety=12,stress=-2},bad={12,{mood=-2},{false,'You caught a boot. A left one. So was the last.'}}}},
{{false,'Novel in three volumes'},1.5,2.0,5,0,4,1,70,{false,'Mood +5 for three weeks, too little sleep'},{k='keep',n=3,g=1,like='134',wk={mood=5,stress=-3,energy=-4},made={23}}},{{false,'Book of jokes'},0.3,0.3,3,0,4,1,60,{false,'Jokes work more often: +20%. Stale in 12 weeks'},{k='keep',n=12,g=1,like='35',joke=20,made={23}}},
{{false,'Accounting self-taught'},0.6,0.8,7,0,4,1,55,{false,'Accounting +1 a week, 12 weeks. Energy -3'},{k='keep',n=12,wk={energy=-3},craft={11,1},made={23}}},{{false,'Home doctor'},0.9,1.0,8,0,4,1,55,{false,'Medicine +1, 12 weeks. You find everything in yourself'},{k='keep',n=12,wk={stress=2},craft={12,1},made={23}}},
{{false,'Code of laws'},1.4,1.5,12,0,4,2,45,{false,'Law +1 a week, 14 weeks. Sends you to sleep'},{k='keep',n=14,wk={mood=-1,stress=-1},craft={14,1},made={23}}},{{false,'Cookery book'},0.7,0.9,5,0,4,1,60,{false,'Cooking +1, food +4 a week. Experiments happen'},{k='keep',n=14,g=1,like='135',wk={satiety=4},craft={20,1},bad={10,{health=-2,satiety=-5},{false,'The soup from the new recipe had to be buried.'}}}},
{{false,'Electrician\'s manual'},0.8,1.0,9,1895,4,2,45,{false,'Electrics +1 a week, 12 weeks. Gives shocks'},{k='keep',n=12,craft={17,1},wk={energy=-2},bad={8,{health=-3},{false,'You checked the chapter on voltage in person.'}},made={23}}},
{{false,'Guidebook'},0.3,0.4,3,1850,4,1,65,{false,'Tells about two towns nearby'},{k='now',fx={mood=2},guide=true}},{{false,'Dr Flock\'s mixture'},0.3,0.3,4,0,5,1,70,{false,'Health +8 or -6. The doctor has not tried it'},{k='now',fx={health=8},risk={45,{health=-14,mood=-4},{false,'The mixture turned out to be paint. Good, lasting paint.'}}},1962},
{{false,'Vitamins'},0.1,0.1,6,1936,5,1,70,{false,'Health +1 a week, 6 weeks'},{k='keep',n=6,wk={health=1}}},{{false,'Cod-liver oil'},0.4,0.4,3,1840,5,1,65,{false,'Health +1, mood -2, 5 weeks'},{k='keep',n=5,wk={health=1,mood=-2},sea=true}},
{{false,'Calming drops'},0.1,0.1,5,1860,5,1,70,{false,'Stress -25, energy -12'},{k='now',fx={stress=-25,energy=-12}}},{{false,'Pep powder'},0.1,0.1,6,1890,5,2,45,{false,'Energy +35, then health -5, stress +10'},{k='now',fx={energy=35,health=-5,stress=10}}},
{{false,'Bandages and iodine'},0.3,0.6,4,1865,5,1,80,{false,'Health +5. Stings: mood -1'},{k='now',fx={health=5,mood=-1},made={10}}},{{false,'Work gloves'},0.2,0.3,2,0,6,1,80,{false,'Manual work: stress -2 a week, 12 weeks'},{k='keep',on='hands',n=12,hands=true,wk={stress=-2,energy=2}}},
{{false,'Pocket torch'},0.4,0.4,6,1900,6,1,60,{false,'Fewer robberies at night'},{k='keep',n=60,safe=true,made={7}}},{{false,'Vacuum flask'},0.8,1.3,7,1907,6,1,60,{false,'In frost energy +5 a week. It breaks'},{k='keep',n=80,cold=true,wk={energy=5},lose={4,{false,'The flask tinkled inside. Those were its last words.'}},made={22,16}}},
{{false,'Bunch of flowers'},0.3,2.0,2,0,7,1,70,{false,'A present. Withers in a week'},{k='gift',n=1,g=1,like='1356',warm=true}},{{false,'Toy'},0.5,1.2,4,0,7,1,60,{false,'Children at home: closeness +6. Others may like it too'},{k='now',g=1,like='15',kids=6,fx={mood=3},made={13,24}}},
{{false,'Porcelain cup'},0.3,0.6,7,0,7,2,45,{false,'A present for friends. Fragile'},{k='gift',n=150,g=1,like='146',lose={2,{false,'The cup broke for good luck. Whose, is not clear.'}},made={17,25,16}}},
{{false,'Silver brooch'},0.1,0.1,30,0,7,2,40,{false,'A dear present. Charm +8%. Thieves notice'},{k='keep',on='pin',n=400,g=1,like='1356',charm=8,keepPrice=true,lose={2,{false,'The brooch came undone. Or was undone.'},city=2},made={5}}},
{{false,'Lottery ticket'},0.0,0.0,2,1860,7,1,80,{false,'One in seven wins. Usually a neighbour'},{k='now',lottery=true,fx={}}},{{false,'Stamped gingerbread'},0.5,0.6,3,0,7,1,100,{false,'Local pride. Dearer elsewhere'},{k='now',g=1,like='135',here=0,fx={satiety=16,mood=6}}},
{{false,'Clay whistle'},0.2,0.3,2,0,7,1,100,{false,'Local pride. The neighbours hate it'},{k='gift',n=200,g=1,like='35',here=1}},{{false,'Wheel of cheese'},1.5,1.6,5,0,7,1,100,{false,'Local pride. Food +45, and the smell'},{k='now',g=1,like='126',here=2,fx={satiety=45,mood=-1,health=1}}},
{{false,'Lace collar'},0.1,0.2,9,0,7,1,100,{false,'Local pride. Charm +8%'},{k='keep',on='neck',n=60,g=1,like='1456',charm=8,here=3}},{{false,'Carved box'},0.6,1.0,8,0,7,1,100,{false,'Local pride. Masters like it'},{k='gift',n=300,g=1,like='246',here=4}},
{{false,'Mountain balm'},0.4,0.4,6,0,7,1,100,{false,'Local pride. Health +4, stress -8, tipsy'},{k='now',g=1,like='256',here=5,fx={health=4,stress=-8,energy=-5}}},{{false,'Knitted shawl'},0.5,1.2,10,0,7,1,100,{false,'Local pride. Warm in winter, charm +4%'},{k='keep',on='neck',n=80,g=1,like='14',charm=4,warmth=true,here=6}},
{{false,'Clasp knife'},0.2,0.2,7,0,7,1,100,{false,'Local pride. Commands respect'},{k='keep',n=200,g=1,like='25',safe=true,here=7}},{{false,'Cloudberry jam'},0.8,0.8,4,0,7,1,100,{false,'Local pride. Mood +8, food +12'},{k='now',g=1,like='13456',here=8,fx={mood=8,satiety=12}}},
{{false,'Crystal ball'},1.1,1.0,12,0,7,1,100,{false,'Local pride. The future is hazy'},{k='keep',n=300,g=1,like='36',here=9,wk={mood=1},bad={6,{stress=4},{false,'Your face appeared in the ball. A tired one.'}}}},
}local Y,bP={},{}for P,j in ipairs(bO)do
local t=#_+1
_[t]={t,j[1][1],j[1][2],j[2],j[3],j[4],j[5],j[6]==1 and 1 or j[6]==5 and 7 or 3,nil,j[11]}j[10].dep,j[10].class,j[10].seen=j[6],j[7],j[8]Y[t]=j[10];bP[t]=j[9];O.SLOT[t]=j[10].on
end
A.G,A.first=Y,aV
local c2={1,5,2,2,3,4,6,6,6,3,6,6,6,6,5,5,2}local cl=#bO
bO=nil
local cZ={{false,'Food'},{false,'Clothes'},{false,'Home'},{false,'Books'},{false,'Chemist'},{false,'Road'},{false,'Presents'},{false,'Used'}}function A.dep(t)return Y[t]and Y[t].dep or c2[t]end
local dt=O.note
function O.note(t)return bP[t]and F(bP[t])or dt(t)end
local function ca(s,i)if i.made and s.now>0 then for P,w in ipairs(s.items)do for P,f in ipairs(i.made)do if w==f then return true end end end end
end
local function cj(s)local cC=s.cells[1]
for v=1,6 do local I=u.near and u.near(cC,v)or nil;if I and u.W(I)~=nil then return true,u.W(I)==0 end;if I and u.stream and u.stream(cC,I)then return true end end
end
A.wet=cj
function A.stock(g,v,al)local s,i=u.Cities()[g],Y[v[1]]if not s or s.ghost or a.year<v[7]or(v[10]and a.year>v[10])then return 0 end
if i.here then return g%10==i.here and 4 or 0 end
if ca(s,i)then return 6+g%4 end
if s.class<i.class then return 0 end
local Z=u.Z(s.cells[1])local aB=i.seen-(s.class==1 and 22 or s.class==2 and 6 or 0)if i.south then aB=aB+(Z==3 and 45 or Z==1 and-22 or 0)end
if i.zone and Z~=i.zone then aB=aB-40 end
if i.sea then local T,l=cj(s);aB=aB+(l and 45 or T and 10 or-35)end
if i.warm then local f=al%12;aB=aB+((f>=4 and f<=9)and 25 or-35)end
if(ab(g*97+v[1]*13,5,100)+ab(g*89+v[1]*7,al,100))/2>aB then return 0 end
return 1+ab(g+v[1],al+9,4)+(s.class>=3 and 2 or 0)
end
local cF,dJ=O.initTownState,O.unpackTownState
function A.restock(N)local al=cb()if N.stock[0]==al then return N end
local by=cF(N.cid)for P,v in ipairs(_)do
local t=v[1]if Y[t]then N.stock[t]=A.stock(N.cid,v,al)else N.stock[t]=H(N.stock[t]or 0,by.stock[t]or 0)end
end
N.cash=H(N.cash or 0,by.cash);N.stock[0]=al;N.dirty=true
return N
end
function O.initTownState(g)local N=cF(g);N.stock[0]=nil;A.restock(N);N.dirty=false;return N end
z.mods.items_housing.initTownState=O.initTownState
local dx=O.localPrice
function O.localPrice(s,v)local i=Y[v[1]]if not i or not s then return dx(s,v)end
local f=1
if i.here then f=s.id and s.id%10==i.here and 0.8 or 1.45
else
f=ca(s,i)and 0.65 or 1+(ab((s.id or 1)*53+v[1],8,31)-16)/100
if s.class==1 and not ca(s,i)then f=f*1.12 end
if i.south then f=f*(u.Z(s.cells[1])==3 and 0.6 or u.Z(s.cells[1])==1 and 1.6 or 1)end
end
if a.Events and a.Events.priceMult then f=f*a.Events.priceMult(s,v[1])end
return H(1,C(v[6]*f))end
function A.payout(s,t)local v,i=_[t],Y[t]local d=O.localPrice(s,v)
if not i then return H(1,X(d*0.55))end
if i.here then return H(1,X(d*0.8))end
local aM=i.n and A.w[t]and M(A.w[t]/i.n,0.2,1)or 1
return H(1,X(d*(i.keepPrice and 0.75 or 0.5)*(i.keepPrice and 1 or aM)))end
function O.sell(g,t)local d,v,s=a.person,_[t],u.Cities()[g]
if not d or not v or not s or s.ghost or not O.hasItem(t)then return false end
local N=aW.swapActiveTown(g)local ax=A.payout(s,t)if(N.cash or 0)<ax then return false,b(false,'Shop out of cash')end
return z.tx(function()if t==1 then d.rations=d.rations-1 elseif t==2 then d.meds=d.meds-1 elseif t==7 then d.tent=false
else A.take(t)end
d.cash=d.cash+ax;N.cash=N.cash-ax;N.stock[t]=(N.stock[t]or 0)+1;N.dirty=true
return true
end)end
local c6=O.buy
function O.buy(g,t,bS)local bE=not bS and O.canWear(t)local aa,aO=c6(g,t,bS)if aa and bE then O.tidy();a.err=b(_[t][2],_[t][3])..b(false,': bought and put on at once, the bag stays free.')end
local i=Y[t]if aa and i and not bS and i.n and(O.bag[t]or 0)==1 then
A.w[t]=i.n
if i.start then S.fx(a.person,i.start,{})end
end
return aa,aO
end
function A.take(t)local j=O.bag[t]or 0
if j<=0 then return false end
O.bag[t]=j>1 and j-1 or nil
A.w[t]=j>1 and Y[t]and Y[t].n or nil
return true
end
function A.use(t)local d,i,v=a.person,Y[t],_[t]if not i or i.k~='now'or(O.bag[t]or 0)<=0 then return false end
if i.fx.satiety and d.satiety>=96 and not i.fx.mood then a.err=b(false,'You are full.');return false end
return z.tx(function()
A.take(t)local s=''if i.lottery then
local D=y(1000)local aq=D<=2 and 250 or D<=12 and 40 or D<=50 and 10 or D<=143 and 3 or 0
s=aq>0 and S.fx(d,{cash=aq,mood=aq>=10 and 12 or 5},{})..b(false,' The number matched!')or S.fx(d,{mood=-1},{})..' '..({b(false,'No luck. But the paper is good.'),b(false,'One digit short. As for everybody.'),b(false,'The ticket next to yours won.')})[y(3)]
else
s=S.fx(d,i.fx,{})if i.risk and y(100)<=i.risk[1]then s=s..' '..S.fx(d,i.risk[2],{})..' '..F(i.risk[3])end
if i.kids and a.Family then local j=0;for P,c in ipairs(a.Family.atHome())do c.bond=M(c.bond+i.kids,0,100);j=j+1 end;if j>0 then s=s..b(false,' The children are delighted.')end end
if i.guide then
local Q,p,e={},u.xy(a.hero)for W,m in ipairs(u.Cities())do if not m.ghost and m.cells[1]and m.cells[1]~=a.hero and not a6.visited[W]then local q,x=u.xy(m.cells[1]);Q[#Q+1]={math.abs(q-p)+math.abs(x-e),W}end end
table.sort(Q,function(q,x)return q[1]==x[1]and q[2]<x[2]or q[1]<x[1]end)
for c=1,V(2,#Q)do
local m=u.Cities()[Q[c][2]]a6.record(Q[c][2],'jobs',b(false,'about $')..C((aU.meanWeeklyWage(m)or 20)*(aU.econState(m).mult or 1))..b(false,' a week'),b(false,'guidebook'),false)a6.record(Q[c][2],'rent','$'..O.weeklyRoomRent(m)..b(false,'/wk'),b(false,'guidebook'),false)
s=s..(c==1 and b(false,' Noted: ')or', ')..u.title(m)end
if#Q>0 then s=s..'.'end
end
end
A.line=b(v[2],v[3])..'. '..s
a.err=A.line
return true
end)end
local function dG(t,bd)if(O.bag[t]or 0)>0 then return'bag'end
if Y[t].home and bd and(bd[t]or 0)>0 then return'home'end
end
local function dp()local m,d=u.S(a.hero),a.person
if not m or d.housing=='none'or d.homeCid~=m then return nil end
local N=aW.activeTownId==m and aW.activeTownData or aW.swapActiveTown(m)return N and N.locker
end
function A.bonus(ai)local j=0
for t,w in pairs(O.bag)do if w>0 and Y[t]then j=j+(Y[t][ai]or 0)end end
return V(j,30)end
function A.has(ai)for t,w in pairs(O.bag)do if w>0 and Y[t]and Y[t][ai]then return true end end return false end
function A.liking(t,cT)local i=Y[t]return i.like and i.like:find(tostring(cT),1,true)and 2 or(t+cT)%5==0 and 0 or 1,_[t][6]
end
function A.gifts()local Q={};for t,w in pairs(O.bag)do if w>0 and Y[t]and Y[t].g then Q[#Q+1]=t end end;table.sort(Q,function(q,x)return _[q][6]==_[x][6]and q<x or _[q][6]>_[x][6]end);return Q end
function A.tip(g)local s=u.Cities()[g]
for P,v in ipairs(_)do
local i=Y[v[1]]if i and i.here==g%10 then return b(false,'"Take our own: '..a.lower(v[3])..'. Elsewhere it goes for nearly twice as much."')end
end
end
local dH={}function A.week(d,a2)local bd,ac,aK=dp(),{mood=0,stress=0,health=0,energy=0,cash=0,satiety=0},{}local s=u.city(a.hero)local aC,f=a.heat(a.hero),a.current()local I=a.Jobs and a.Jobs.current
for t=aV,#_ do
local i=Y[t]
local cu=i.k~='now'and dG(t,bd)if cu then
local dv=not(i.hot and aC<24)and not(i.cold and aC>0)and not(i.hands and not(I and(I.load or 1)>=2))and not(i.water and not(s and cj(s)))and not(i.home and not bd)if dv then
for c,G in pairs(i.wk or{})do ac[c]=ac[c]+G end
if i.craft and(i.craft[2]<=2 or E()%(i.craft[2]*7)<7)then aK[#aK+1]=i.craft[1]end
if i.bad and y(100)<=i.bad[1]then S.fx(d,i.bad[2],{});a.log(b(false,'Things'),F(i.bad[3]))end
end
if cu=='bag'then
local di=i.lose and y(100)<=i.lose[1]and not(i.lose.city and(not s or s.class<i.lose.city))and not(a.jailed and a.jailed())
if di then A.take(t);a.log(b(false,'Things'),F(i.lose[2]));if a2 then a2.note=F(i.lose[2])end
else
A.w[t]=(A.w[t]or i.n or 50)-1
if A.w[t]<=0 then
A.take(t)a.log(b(false,'Things'),b(_[t][2],_[t][3])..(i.dep==4 and b(false,': read and given to the neighbours.')or t and i.warm and b(false,': withered.')or i.dep==5 and b(false,': used up.')or b(false,': has served its time.')))
end
end
end
end
end
d.mood=M((d.mood or 60)+M(ac.mood,-5,7),0,100);d.stress=M((d.stress or 0)+M(ac.stress,-7,5),0,100)if ac.health>0 then U.heal(d,V(2,ac.health))end
d.energy=M(d.energy+M(ac.energy,-8,8),0,100);d.satiety=M((d.satiety or 50)+M(ac.satiety,0,14),0,100)
local m=ac.cash+(A.cents or 0)local cV=m>=0 and X(m)or-X(-m)A.cents=m-cV;d.cash=H(0,d.cash+cV)for c=1,V(2,#aK)do if U.craftLevel(d,aK[c])<45 then U.gainCraft(d,aK[c],1)end end
local al=cb()for c in pairs(A.sold)do if tonumber(c:match('^%d+:(%d+)'))~=al then A.sold[c]=nil end end
end
local dD,cf=U.stepEnergy,U.illnessRisk
function U.stepEnergy(d,m)local B=dD(d,m);if(O.bag[aV+10]or 0)>0 then B=math.ceil(B*0.85)end;return B end
function U.illnessRisk(d,ai)local D,bl=cf(d,ai)local f=a.current()if(f==12 or f<=2)and((O.bag[aV+11]or 0)>0 or A.has('warmth'))then D=H(1,D-2)end
return D,bl
end
function A.used(g)local Q,s,al={},u.Cities()[g],cb()if not s or s.ghost then return Q end
for c=1,s.class+1 do
local t=aV-1+ab(g*41+c*17,al+3,cl)for P=1,cl do local i,v=Y[t],_[t];if i.k=='keep'and i.n>=30 and not i.here and v[6]>=5 and a.year>=v[7]and not(v[10]and a.year>v[10]+25)then break end;t=t>=#_ and aV or t+1 end
local a1=g..':'..al..':'..t
if not A.sold[a1]then A.sold[a1]=nil;local bZ;for P,cd in ipairs(Q)do bZ=bZ or cd.id==t end;if not bZ then Q[#Q+1]={id=t,key=a1,pr=H(1,C(_[t][6]*(0.3+ab(t+g,al,20)/100))),dud=ab(t*3+g,al+1,100)<=22}end end
end
return Q
end
function A.buyUsed(g,ah)local d,v,i=a.person,_[ah.id],Y[ah.id]if d.cash<ah.pr then return false,b(false,'Not enough money')end
if(O.bag[ah.id]or 0)>0 then return false,b(false,'You already have one.')end
if not i.home and not O.canWear(ah.id)and(U.curWeight(d)+v[4]>U.maxWeight(d)or U.curVolume(d)+v[5]>U.maxVolume(d))then return false,b(false,'Does not fit in your bag.')end
return z.tx(function()d.cash=d.cash-ah.pr;A.sold[ah.key]=1
if i.home then local N=aW.swapActiveTown(g);N.locker[ah.id]=(N.locker[ah.id]or 0)+(ah.dud and 0 or 1);N.dirty=true
elseif not ah.dud then O.bag[ah.id]=1;A.w[ah.id]=H(4,X(i.n/2))end
a.err=ah.dud and b(false,'At home it fell into parts, some of them spare. The seller is gone.')or i.home and b(false,'Bought and put in storage (Housing).')or b(false,'Lucky: it will serve a while.')
return true
end)end
local function dz()local g,s,d=u.S(a.hero),u.city(a.hero),a.person
if not g or not s then a.screen='place';return end
local N=A.restock(aW.swapActiveTown(g))a.header(b(false,'Shops'),b(false,'Bag ')..U.curWeight(d)..'/'..U.maxWeight(d)..b(false,' kg, ')..U.curVolume(d)..'/'..U.maxVolume(d)..b(false,' L · till $')..(N.cash or 0))
local bs={{},{},{},{},{},{},{},{}}for P,v in ipairs(_)do
if a.year>=v[7]and((N.stock[v[1]]or 0)>0 or O.hasItem(v[1]))then local Q=bs[A.dep(v[1])];Q[#Q+1]=v end
end
local dy=A.used(g)bs[8]=dy
A.d=A.d or 1
for c=1,8 do
local p,e=8+(c-1)%4*117,68+X((c-1)/4)*45
a.btn(p,e,113,41,F(cZ[c])..' '..#bs[c],function()A.d=c;a.page=1 end)if c==A.d then a.ink(p+5,e+35,103,4)end
end
local aG=bs[A.d]if#aG==0 then
a.wrap(s.ghost and b(false,'Empty shelves: nothing gets delivered here.')or b(false,'Nothing here this month. New goods come on the first, and another town has other shelves.'),190,444,26)
end
local q,x=a.pager(634,#aG,5)for c=q,x do
local e=162+(c-q)*93
a.card(8,e,464,88)if A.d==8 then
local ah=aG[c];local v=_[ah.id]a.bold(16,e+5,b(v[2],v[3]),300,19);a.text(318,e+7,b(false,'new $')..O.localPrice(s,v),146,16,true)a.text(16,e+28,O.note(ah.id),446,16)
a.text(16,e+58,b(false,'used, no promises'),320,16)a.btn(344,e+46,126,40,b(false,'Buy $')..ah.pr,function()local aa,f=A.buyUsed(g,ah);if not aa then a.err=f end end)else
local v=aG[c];local t=v[1]local ce,bF,bz,i=O.localPrice(s,v),N.stock[t]or 0,O.hasItem(t),Y[t]
local dE=i and(ce<=v[6]*0.8 and b(false,' · cheap')or ce>=v[6]*1.25 and b(false,' · dear'))or''a.bold(16,e+5,b(v[2],v[3]),270,19)a.text(288,e+7,v[4]..b(false,' kg · ')..v[5]..b(false,' L')..dE,178,16,true)a.text(16,e+28,O.note(t),446,16)
local aM=bz and i and i.n and A.w[t]a.text(16,e+58,(bF>0 and bF..b(false,' left')or'')..(aM and b(false,' wk ')..aM or bz and(O.worn(t)and b(false,' worn')or b(false,' owned'))or''),120,16)local cJ=i and i.k=='now'if bz and cJ then a.btn(138,e+46,100,40,b(false,'Use'),function()A.use(t)end)
elseif bF>0 and not v[9]and not cJ then
a.btn(138,e+46,100,40,b(false,'Store it'),function()local aa,aO=O.buy(g,t,true);a.err=aa and b(false,'Bought and put in storage (Housing).')or aO
end)end
if bz and not v[9]then a.btn(241,e+46,114,40,b(false,'Sell $')..A.payout(s,t),function()local aa,aO=O.sell(g,t);a.err=not aa and(aO or b(false,'Not bought here.'))or nil end)end
if bF>0 then a.btn(358,e+46,112,40,b(false,'Buy $')..ce,function()local aa,aO=O.buy(g,t,false);if not aa then a.err=aO end end)end
end
end
a.bottom(a.go('place'))end
local function cO()A.w,A.sold,A.cents,A.d,A.line={},{},0,1,nil end
z.reg('goods',{reset=cO,week_end=A.week,extra=function()local l={};for c in pairs(A.sold)do l[#l+1]=c end;return{w=A.w,s=l,c=C((A.cents or 0)*100)}end,setExtra=function(p)cO();A.w=p.w or{};for P,c in ipairs(p.s or{})do A.sold[c]=1 end;A.cents=(p.c or 0)/100 end,
screens={shop=dz},})
end
do
local a=z.V
local X,V,H,C,M=z.math.fl,z.math.min,z.math.max,z.math.round,z.math.clamp
local b,ab=a.L,a.roll
local u,a6,U,S,aA,c0,ct=a.World,a.Know,a.Hero,a.Scene,a.Week,a.Jobs,a.Transit
local y=S.dice
local function F(G)return b(G[1],G[2])end
local function E()return a.elapsed or 0 end
local az=25
local k
local function au()return{on=false,st=1,m={},songs={},recs={},pop={},last={},tie=20,n=0,tour={},next=20,reh=-1,best=0}end
k=au()local n={}a.Band=n
function n.get()return k end
local a7={{{false,'Folk songs'},0,2100},{{false,'Waltzes and romances'},0,1950},{{false,'Brass band'},1850,2100},{{false,'Jazz'},1917,2100},{{false,'Tango'},1905,2100},{{false,'Rock and roll'},1955,2100},{{false,'Songs with a guitar'},1955,2100},{{false,'Electronic music'},1980,2100},
}local bM={{false,'violin'},{false,'drums'},{false,'bass'},{false,'trumpet'},{false,'accordion'},{false,'piano'},{false,'voice'}}local ar={{false,'fast'},{false,'slow'},{false,'funny'}}local bN={{false,'Three Suitcases'},{false,'The Late Tram'},{false,'North Wind'},{false,'The Copper Kettle'},{false,'The Downstairs Neighbours'},{false,'Moon Carpenters'},{false,'Second Wind'},{false,'Emergency Exit'},{false,'The Ginger Cat'},{false,'A Full Carriage'}}
local cr={{false,'The last'},{false,'The wet'},{false,'The neighbour\'s'},{false,'The night'},{false,'The paper'},{false,'The old'},{false,'The loving'},{false,'Another\'s'},{false,'The blue'},{false,'The tipsy'}}
local cs={{false,'tram'},{false,'umbrella'},{false,'platform'},{false,'snow'},{false,'postman'},{false,'waltz'},{false,'lighthouse'},{false,'suitcase'},{false,'lantern'},{false,'rain'},{false,'address'},{false,'drum'}}
local aw={{{false,'In the street, by the fountain'},40,0,30,1,0},{{false,'A café'},70,3,90,1,0},{{false,'A club'},220,18,75,2,18},{{false,'The theatre'},700,80,50,3,40},{{false,'The stadium'},4000,350,25,3,70},}n.HALL=aw
function n.fame()local q,x=0,0
for c,s in ipairs(u.Cities())do if not s.ghost then q=q+(k.pop[c]or 0)*s.class;x=x+100*s.class end end
return x>0 and C(q/x*100)or 0
end
function n.rank(o)o=o or n.fame()return o>=60 and b(false,'a legend')or o>=35 and b(false,'stars')or o>=15 and b(false,'known in the region')or o>=4 and b(false,'local favourites')or b(false,'nobody knows you yet')
end
local function a_(d,j)return M(C(d),0,j or 100)end
local function aX(g,j)if not g or not u.Cities()[g]then return end
k.pop[g]=a_((k.pop[g]or 0)+j)if k.pop[g]==0 then k.pop[g]=nil end
end
n.addPop=aX
local function dB(g,j)local p,e=u.xy(u.cityHex(g))
for c,s in ipairs(u.Cities())do if c~=g and not s.ghost then
local q,x=u.xy(u.cityHex(c))local cy=(q-p)^2+(x-e)^2>(a.year>=1925 and 144 or 64)if not cy or a.Great and a.Great.mast()then aX(c,j*(cy and 0.15 or 0.3))end
end end
end
local function be(j)for P,f in ipairs(k.m)do f.h=a_(f.h+j)end end
local function aR()return U.craftLevel(a.person,az)end
local function bc()local l=aR()*0.5;local j=0
for P,f in ipairs(k.m)do j=j+f.s end
if#k.m>0 then l=l+j/#k.m*0.3+k.tie*0.2 else l=l+aR()*0.15 end
if a.Goods and a.Goods.has('music')then l=l+4 end
return M(l/10,0,10)end
n.level=bc
local function bB()local x;for P,l in ipairs(k.songs)do if not x or l.q*10+l.h>x.q*10+x.h then x=l end end;return x end
n.hit=bB
local function bk(j)local d=a.person;if d.energy<j+5 then a.err=b(false,'No strength left. Rest first.');return true end end
function n.start(ag,N)return z.tx(function()k.on=true;k.name=ag;k.st=N;k.day=E()if aR()<8 then U.gainCraft(a.person,az,8)end
a.log(b(false,'Music'),b(false,'You go on stage as '..ag..'.'))
if a.Past then a.Past.add(b(false,'On stage for the first time: '..ag..'.'))end
return true
end)end
function n.rehearse()if k.reh==E()then a.err=b(false,'Enough for today: the neighbours are knocking.');return false end
if bk(14)then return false end
if not aA.spend(120)then return false end
return z.tx(function()local d=a.person
k.reh=E();d.energy=d.energy-14
U.gainCraft(d,az,aR()<50 and 2 or 1)k.tie=a_(k.tie+5+y(4));be(1)for P,f in ipairs(k.m)do if y(3)==1 then f.s=a_(f.s+1)end end
a.err=#k.m==0 and b(false,'You played for two hours. The cat stayed to the end.')or b(false,'Harmony ')..k.tie..'.'return true
end)end
function n.compose(c)if bk(18)then return false end
if k.wr and E()-k.wr<6 then a.err=b(false,'No words come. A new song in days: ').. 6-(E()-k.wr)..'.';return false end
if not aA.spend(180)then return false end
return z.tx(function()local d=a.person
d.energy=d.energy-18;k.wr=E()local s=F(cr[y(#cr)])..' '..F(cs[y(#cs)])local dA=math.abs((d.mood or 60)-55)/15+(d.stress or 0)/40
local w=M(C(1+aR()/16+(d.stats[4]+d.stats[6])/6+dA+y(4)-3),1,10)
if#k.songs>=8 then local T=1;for W,l in ipairs(k.songs)do if l.q<k.songs[T].q then T=W end end;table.remove(k.songs,T)end
k.songs[#k.songs+1]={t=s,k=c,q=w,h=0}U.gainCraft(d,az,1)a.err='«'..s..'»: '..(w>=9 and b(false,'everyone fell silent, then asked to hear it again.')or w>=6 and b(false,'a good song.')or w>=4 and b(false,'it can be sung.')or b(false,'only mother will understand it.'))
a.log(b(false,'Music'),b(false,'A new song ')..'«'..s..'».')return true
end)end
function n.people(g)local ae,ap={},a.year*12+a.current()for c=1,3 do
local l=g*71+c*13
local o=ab(l,ap,2)==1
local j=F((o and{{false,'Olga'},{false,'Nina'},{false,'Rita'},{false,'Vera'}}or{{false,'Gleb'},{false,'Anton'},{false,'Mark'},{false,'Boris'}})[ab(l,ap+3,4)])..' '..F(({{false,'Strauss'},{false,'Grom'},{false,'Lind'},{false,'Volt'},{false,'Bach'},{false,'Sokolik'}})[ab(l,ap+4,6)])
local a0;for P,f in ipairs(k.m)do if f.n==j then a0=true end end
if not a0 then ae[#ae+1]={n=j,f=o,i=ab(l,ap+1,#bM),s=15+ab(l,ap+2,60),h=70,c=g}end
end
return ae
end
function n.hire(f)if#k.m>=4 then a.err=b(false,'There are five of you. A sixth will not fit on the poster.');return false end
if f.s>35+n.fame()and f.s>aR()+25 then a.err=b(false,'"With you? Some day. When people have heard of you."');return false end
return z.tx(function()k.m[#k.m+1]=f;k.tie=H(5,k.tie-12);a.err=f.n..b(false,' is with you now.');a.log(b(false,'Music'),a.err);return true end)
end
local function b7(c,bl)local f=table.remove(k.m,c);k.tie=H(5,k.tie-10);a.log(b(false,'Music'),f.n..': '..bl);return f end
function n.fire(c)return z.tx(function()b7(c,b(false,'you parted.'));be(-6);return true end)end
local aI={
{{false,'They are dancing in the aisle. Somebody took off his boots.'},1},{{false,'They stamp to the beat and the chandelier counts with them.'},1},{{false,'Couples moved closer. An old man in the third row took off his hat.'},2},
{{false,'The hall is quiet, rain can be heard on the roof.'},2},{{false,'Somebody looks at his watch. His neighbour looks at it too.'},3},{{false,'The public studies the ceiling. It is a good ceiling, but still.'},3},
{{false,'A shout from the gallery: "Where did you learn to play like that?" Laughter.'},4},{{false,'The lights went out. The hall hums and waits for a word from you.'},4},
{{false,'They want that one song. Nobody recalls its name, but they sing it.'},5},{{false,'The front row brought a banner with a line from your song.'},5},
}local cm={{false,'A fast one, and louder'},{false,'A slow one, under the breath'},{false,'A solo'},{false,'Talk to the hall'},{false,'The big song'}}local c_={{false,'The floor heaves. The barmaid dances with a fire extinguisher.'},{false,'Nobody claps at the last note: they fear to scare it off.'},{false,'The watch is forgotten. So is the ceiling.'},{false,'Laughter, then silence, then they are yours.'},{false,'Everyone sings. You merely hold on.'}}
local cY={{false,'The fast one was faster than the hall.'},{false,'Slow. Too slow. Somebody yawned in key.'},{false,'The solo pleased the one who played it.'},{false,'The joke reached the fifth row and stayed there.'},{false,'The big song was spent at the wrong time.'}}
function n.halls(g)local s=u.Cities()[g];local ae={}for c,J in ipairs(aw)do if s.class>=J[5]then ae[#ae+1]=c end end
return ae
end
function n.crowd(g,c)local J,d=aw[c],k.pop[g]or 0
local cg=c==1 and 0.5 or M(0.3+d/100*0.8-(c-2)*0.07,0.06,1)if k.last[g]and E()-k.last[g]<28 then cg=cg*0.45 end
local s=u.Cities()[g]return H(3,V(J[2],C(J[2]*cg),C((s.live or s.pop)*0.25)))end
function n.play(c)local d,g=a.person,u.S(a.hero)if not g or u.Cities()[g].ghost then return false end
local J=aw[c]if#k.songs<2 then a.err=b(false,'You need at least two songs of your own.');return false end
if k.last[g]and E()-k.last[g]<3 then a.err=b(false,'The posters are still wet. Give the town a couple of days or go to another.');return false end
if(k.pop[g]or 0)<J[6]then a.err=b(false,'This hall wants a name people know: you need ')..J[6]..b(false,', you have ')..X(k.pop[g]or 0)..'.';return false end
if d.cash<J[3]then a.err=b(false,'The rent is ')..a.dollars(J[3])..'.';return false end
if(a.hour or 8)>19 then a.err=b(false,'Too late: the public is asleep.');return false end
if bk(26)then return false end
return z.tx(function()
d.cash=d.cash-J[3]local w={};for W=1,5 do w[W]=y(#aI);for I=1,W-1 do if w[I]==w[W]then w[W]=w[W]%#aI+1 end end end
k.gig={c=g,k=c,i=1,q=w,p=0,n=n.crowd(g,c),hall=12+C(bc()),air=70}a.screen='gig';return true
end)end
function n.effect(q)local i,d=k.gig,a.person
if not i.hall then i.hall,i.air=M(20+i.p*5,5,70),60 end
local aS=aI[i.q[i.i]][2]==q
local J=({22,14,10+C(bc()),9+C(d.stats[5]*0.7),i.hall>=60 and 34 or 20})[q]local aD=({-28,16,-14,8,-26})[q]if not aS then J=C(J/3)-2 end
if q==1 and i.prev==2 then J=J+9 end
if q==i.prev then J=C(J/2)-2 end
if i.air+aD<0 then J=-8 end
return J,aD,aS
end
function n.number(q)local i,d=k.gig,a.person
if not i or i.done then return end
z.tx(function()if q==5 then if i.big then a.err=b(false,'The big song has been played tonight.');return false end;i.big=true end
local J,aD,aS=n.effect(q)if i.air+aD<0 then i.say=b(false,'No strength left: you lost it halfway and finished on your feet.')elseif aS then i.say=F(c_[q])elseif J>4 then i.say=b(false,'Polite applause.')else i.say=F(cY[q])end
J=J+y(5)-3
i.hall=M(i.hall+J,0,100);i.air=M(i.air+aD,0,100);i.prev=q;i.p=i.p+(aS and 3 or 0)i.i=i.i+1
if i.i>5 then
local J=aw[i.k]local aF=M(i.hall/100,0,1)local du=k.last[i.c]and E()-k.last[i.c]<28
local dj=C(i.n*J[4]/100*(i.k==1 and aF*1.6 or 1))
local as=C(dj/(1+#k.m*0.2))local am=C(aF*(6+i.k*4)*(du and 0.3 or 1)*(1-(k.pop[i.c]or 0)/160)-(aF<0.3 and 4 or 0))d.cash=d.cash+as;d.energy=H(3,d.energy-26);d.mood=M((d.mood or 60)+C(aF*16-4),0,100);d.stress=M((d.stress or 0)+C(6-aF*14),0,100)
aX(i.c,am);if am>0 then dB(i.c,am)end
k.last[i.c]=E();k.n=k.n+1;k.best=H(k.best,i.n);be(aF>0.5 and 6 or-4)U.gainCraft(d,az,2);for P,l in ipairs(k.songs)do l.h=a_(l.h+C(l.q*aF*J[2]^0.3/2))end
if a.Politics and am>2 then a.Politics.addFame(i.c,X(am/3))end
i.done,i.got,i.up,i.gr=true,as,am,aF
k.tour[i.c]=E()local j=0;for m,v in pairs(k.tour)do if E()-v>70 then k.tour[m]=nil else j=j+1 end end
if j>=5 then
k.tour={};k.tours=(k.tours or 0)+1
local cM=20+n.fame()*4;d.cash=d.cash+cM;i.tour=cM
for m in pairs(k.pop)do aX(m,5)end
if a.Past then a.Past.add(b(false,'A tour: five towns in one go.'))end
end
a.log(b(false,'Concert'),u.title(u.Cities()[i.c])..', '..a.lower(F(J[1]))..b(false,': public ')..i.n..', +'..a.dollars(as)..'.')
aA.spend(180)end
return true
end)end
function n.record()local l,d=bB(),a.person
if a.year<1900 then a.err=b(false,'Records are not invented yet. But songs are sung in the streets.');return false end
if#k.songs<4 then a.err=b(false,'A record needs four songs.');return false end
if k.rd and E()-k.rd<120 then a.err=b(false,'The last record is still warm. Days to the next: ').. 120-(E()-k.rd)..'.';return false end
if d.cash<60 then a.err=b(false,'The studio costs $60.');return false end
if u.city(a.hero).class<2 then a.err=b(false,'Only towns have a studio.');return false end
return z.tx(function()d.cash=d.cash-60;k.rd=E()local w=0;for P,p in ipairs(k.songs)do w=w+p.q end;w=w/#k.songs*0.5+bc()*0.5
k.recs[#k.recs+1]={t=l.t,q=C(w*10),w=40}
if#k.recs>4 then table.remove(k.recs,1)end
a.err=b(false,'The record ')..l.t..b(false,' is out. It pays every week while people remember it.')a.log(b(false,'Music'),a.err);return true
end)
end
local function aH()return k.m[1]and k.m[y(#k.m)]end
S.ext.pop=function(P,G)local m=u.S(a.hero);for c in pairs(k.pop)do aX(c,G)end;if m then aX(m,G)end;return b(false,'The group\'s fame ')..(G>0 and'+'or'')..G..'.'end
S.ext.band=function(P,G)be(G);k.tie=a_(k.tie+X(G/2));return b(false,'The group\'s spirits ')..(G>0 and'+'or'')..G..'.'end
S.add({bd_fight={group=true,t={false,'A quarrel about the name'},x={false,'{n} thinks the names on the poster should go by the alphabet. The name of {n}, naturally, starts with the right letter.'},o={
{{false,'By the alphabet then'},{band=10,mood=-3},{false,'The poster got longer and the group got closer.'}},{{false,'Only the group\'s name'},{band=-8,pop=2},{false,'Everyone was equally hurt. That is unity too.'}}}},
bd_fan={t={false,'An admirer'},x={false,'He has followed you through three towns, knows every word and corrects you when you slip.'},o={{{false,'Let him carry the instruments'},{pop=3,energy=8},{false,'He carries them with care and tells every station about you.'}},
{{false,'Sign a photograph'},{pop=1,mood=8},{false,'He asked you to write: "The words of line two are correct."'}}}},bd_crit={t={false,'The critic'},x={false,'The paper says: "The musicians bravely did without talent." The signature cannot be read.'},o={
{{false,'Print it on the poster'},{pop=4,mood=10},{false,'People came to check in person.'}},{{false,'Rehearse out of spite'},{energy=-18,stress=5,muz=4},{false,'The critic came again and forgot his pencil.'}}}},
bd_lost={t={false,'The lost case'},x={false,'An instrument went off in the wrong luggage van. A telegram came: "Plays well, will return tomorrow."'},o={
{{false,'Play what is at hand'},{pop=3,energy=-12},{false,'The saucepan sounded honest. They asked for an encore with the saucepan.'}},{{false,'Hire another · $9'},{cash=-9,stress=-3},{false,'Somebody had scratched on it: "Cheer up."'}}}},
bd_radio={year=1924,t={false,'The radio calls'},x={false,'They give you six minutes live, between the weather and the price of grain.'},o={{{false,'Play something new'},function(d)local aa=y(10)<=bc()+2;return S.fx(d,aa and{pop=9,mood=10}or{pop=1,stress=6})..' '..(aa and b(false,'You were heard in every kitchen.')or b(false,'The grain was liked better.'))end},
{{false,'Play the sure thing'},{pop=5},{false,'The speaker forgot the prices and nobody noticed.'}}}},bd_twin={big=true,t={false,'The doubles'},x={false,'In the next town a group performs under your name. Out of tune, they say, but with soul.'},o={
{{false,'Come and join them on stage'},{pop=7,energy=-15,mood=12},{false,'The public guessed who was real and got it wrong. But it was fun.'}},{{false,'Go to court · $20'},{cash=-12,pop=2},{false,'The judge asked for a song. You won by ear.'}}}},
bd_offer={group=true,big=true,t={false,'Poached'},x={false,'{n} has an offer from a famous orchestra: a salary, tails and a personal hat peg.'},o={
{{false,'Pay $30 and put up a peg'},{cash=-30,band=14},{false,'It was the peg that settled it.'}},{{false,'Let the bird fly'},function(P,q)for c,f in ipairs(k.m)do if f.n==q.n then b7(c,b(false,'left for the big orchestra.'));break end end;return b(false,'You played a farewell duet. Then a place on the stage stood empty.')end}}},
bd_yard={t={false,'A song in the yard'},x={false,'Children are singing your song. Their words are different, about a goat, and it must be said: better.'},o={
{{false,'Take the goat verse'},{pop=4,mood=10},{false,'The authors were paid in ice cream. The next day there were twenty of them.'}},{{false,'Sing it the right way'},{mood=6,pop=1},{false,'They heard you out. "The goat is better."'}}}},
})S.ext.muz=function(d,G)U.gainCraft(d,az,G);return U.craftName(az)..' +'..G..'.'end
local function aT(d)if not k.on or not d.alive then return end
for m,G in pairs(k.pop)do local j=G>5 and G*0.985 or G-0.2;k.pop[m]=j>0.5 and j or nil end
local o,ac=n.fame(),0
for c=#k.recs,1,-1 do local D=k.recs[c];ac=ac+D.q/100*(2+o*0.9)*D.w/40;D.w=D.w-1;if D.w<=0 then table.remove(k.recs,c)end end
ac=C(ac);k.roy=ac;if ac>0 then d.cash=d.cash+ac end
for P,l in ipairs(k.songs)do l.h=H(0,l.h-1)end
if#k.m>0 and E()-(k.gigDay or 0)>0 then
local b3=999;for P,v in pairs(k.last)do b3=V(b3,E()-v)end
if b3>35 then be(-4)end
for c=#k.m,1,-1 do if k.m[c].h<=10 then local f=b7(c,b(false,'bored without concerts, left the group.'));a.err=f.n..b(false,' is no longer with you: no concerts for too long.')end end
end
if k.n>0 and E()>=k.next and not a.noEvents and not S.q[1]and not(a.jailed and a.jailed())and u.S(a.hero)then
local Q={}for c,v in pairs(S.defs)do if c:sub(1,3)=='bd_'and(not v.group or#k.m>0)and(not v.big or o>=8)and(not v.year or a.year>=v.year)and c~=k.sc then Q[#Q+1]=c end end
table.sort(Q)local c=Q[y(#Q)];local f=aH()if c and S.push(c,S.defs[c].group and{n=f.n,f=f.f,c=f.c}or{})then k.sc=c end
k.next=E()+21+y(21)end
end
a.Rules.add('gig',{false,'A concert'},{false,'Warm up the hall in five numbers: the bar "Hall" should come to its end.'},
{false,'The hall shows what it wants, and that number is marked by a black square. Please it and it warms three times as much. Fast songs take strength, slow ones and talking give it back. A fast one right after a slow one hits harder, a repeat is dull. Save the big song: when the hall is past 60 it thunders.'},
{false,'The warmer the hall at the end, the more money and fame. Without strength a number falls apart.'})local function dl(W)local r=a.Pen
return function(K,L,c)
if W==1 then r.limb(K(4),L(70),0.8*c,K(30),L(78),0.8*c,1);r.ball(K(6),L(70),6*c,4,4*c);r.path({K(0),L(84),K(28),L(62)})elseif W==2 then r.ball(K(-20),L(52),10*c,2,2.5*c);r.ball(K(20),L(56),12*c,2,2*c);r.ball(K(0),L(26),17*c,3);r.box(K(-30),L(52),20*c,22*c);r.path({K(20),L(56),K(20),L(4)})
elseif W==3 then r.limb(K(14),L(96),1.4*c,K(14),L(54),1.6*c,1);r.shape({K(4),L(58),K(24),L(58),K(22),L(42),K(30),L(22),K(22),L(4),K(6),L(4),K(-2),L(22),K(6),L(42)},3,2)elseif W==4 then r.shape({K(8),L(84),K(30),L(84),K(38),L(90),K(38),L(76),K(30),L(81),K(8),L(81)},1);r.box(K(14),L(82),10*c,6*c)
elseif W==5 then for w=-3,3 do r.path({K(w*3),L(72),K(w*3),L(50)})end;r.box(K(-12),L(73),24*c,24*c);r.box(K(-18),L(75),6*c,28*c);r.box(K(12),L(75),6*c,28*c)elseif W==6 then r.box(K(-26),L(44),52*c,5*c);for w=0,8 do r.path({K(-24+w*6),L(44),K(-24+w*6),L(39)})end;r.shape({K(-28),L(39),K(28),L(39),K(28),L(4),K(-28),L(4)},4)
elseif W==7 then r.ball(K(12),L(80),2.6*c,1);r.path({K(12),L(79),K(12),L(2)});r.path({K(13),L(79),K(13),L(2)});r.path({K(4),L(1),K(20),L(1)})else r.limb(K(6),L(54),1.2*c,K(34),L(72),1.2*c,1);r.ball(K(4),L(53),4*c,1);r.ball(K(-3),L(50),9*c,3);r.ball(K(8),L(56),7*c,3)end
end
end
local function cS(e,i)local r=a.Pen
local j=1+#k.m;local cH=i and X((i.hall or 0)/25)or 1
e=e+a.oy
local bu=M(C((i and i.n or 8)^0.5*1.3),4,17)r.show('stage'..j..cH..bu..(i and i.i or 0),8,e,471,e+200,function()for bg=0,1 do for c=1,bu-bg do
local p=240+(c-(bu-bg+1)/2)*448/bu;local Z=e+186-bg*13
if c*7%5<cH then local B=c%2==0 and 1 or-1;r.limb(p+B*8,Z+12,3,p+B*13,Z-17,2.5,1);r.ball(p+B*13,Z-20,3,2)end
local b0=(c*5+bg)%4
if b0==0 then r.shape({p-14,Z-3,p+14,Z-3,p+14,Z-5,p+8,Z-5,p+7,Z-12,p-7,Z-12,p-8,Z-5,p-14,Z-5},1)elseif b0==1 then r.ball(p,Z-9,4,1)end
r.ball(p,Z,8,b0==3 and 2 or 1);r.shape({p-14,Z+26,p-13,Z+13,p-5,Z+8,p+5,Z+8,p+13,Z+13,p+14,Z+26},bg==0 and 1 or 4)end end
r.lines(34,e+148,412,12,3);r.box(34,e+146,412,16);r.solid(30,e+143,420,4)for c=0,8 do local p=60+c*45;r.ball(p,e+141,6,2,4)end
for c=1,j do
local p=240+(c-(j+1)/2)*V(86,330/j);local f=k.m[c-(c>(j+1)/2 and 1 or 0)];local ba=c==X((j+1)/2)local s=ba and a.person or f or k.m[1];if ba then f=nil else f=k.m[c<X((j+1)/2)and c or c-1]end
r.man(p,e+141,92,{coat=ba and 1 or c%2==0 and 3 or 2,legs=1,fem=ba and a.person.female or f and f.f,hat=ba and'bowler'or nil,arms=f and f.i==6 and{12,46,-14,46}or f and f.i==4 and{16,80,10,80}or{17,62,-4,54},hold=dl(f and f.i or 8),step=c%2==1})
end
for c=0,10 do r.path({90+c*30,e+122,46+c*39,e+143})end;r.path({80,e+122,400,e+122});r.mark({80,e+122,400,e+122,450,e+143,30,e+143})for B=-1,1 do for w=0,1 do r.ball(240+B*30,e+32+w+(B==0 and 5 or 0),4,2,6)end end
r.shape({196,e+40,284,e+40,264,e+50,216,e+50},3);for c=0,6 do r.path({208+c*11,e+50,208+c*11,e+56})end;r.path({240,e+20,240,e+40});r.path({200,e+40,240,e+20,280,e+40})
for B=-1,1,2 do local p=240+B*232
local d={p,e+6,p-B*96,e+6,p-B*88,e+50,p-B*62,e+92,p-B*34,e+108,p-B*52,e+143,p,e+143}for c=1,8 do r.path({p-B*c*11,e+20,p-B*c*9,e+56,p-B*c*4.4,e+106});r.path({p-B*c*4.4,e+110,p-B*c*6,e+143})end
r.shape({p,e+103,p-B*37,e+104,p-B*35,e+111,p,e+110},1);r.shape(d,2)
end
for c=0,7 do local p=8+c*58;r.shape({p,e+5,p+58,e+5,p+50,e+18,p+29,e+25,p+8,e+18},3,1)end
r.solid(8,e,464,5)r.path({120,e+122,120,e+90,170,e+78,210,e+92,262,e+72,310,e+90,360,e+80,360,e+122})r.ball(318,e+66,12,4);r.box(8,e,463,200)end)
end
local function c9()local i=k.gig
if not i then a.screen='band';return end
if not i.done and a.Rules.gate('gig')then return end
if not i.done then n.effect(1)end
a.header(u.title(u.Cities()[i.c])..', '..a.lower(F(aw[i.k][1])),b(false,'public ')..i.n..(i.done and''or b(false,' · number ')..i.i..b(false,' of 5')))
cS(70,i)if a.dry then return end
if i.done then
a.bold(16,290,i.gr>0.75 and b(false,'They would not let you go')or i.gr>0.5 and b(false,'A good night')or i.gr>0.3 and b(false,'It went off')or b(false,'A flop'),448,28,true)local e=a.wrap((i.say or'')..' '..b(false,'Your share is ')..a.dollars(i.got)..b(false,'. Fame in town ')..(i.up>=0 and'+'or'')..i.up..b(false,', now ')..C(k.pop[i.c]or 0)..'.',340,444,28)
if i.tour then a.wrap(b(false,'Five towns in one go: the tour is a success. A bonus of ')..a.dollars(i.tour)..b(false,', people talk of you everywhere.'),e+8,444,28)end
a.btn(8,600,464,70,b(false,'Backstage'),function()z.tx(function()k.gig=nil end);a.screen='band'end)
return
end
a.bar(278,b(false,'Hall'),i.hall,100);a.bar(304,b(false,'Strength'),i.air,100)a.Rules.mark('gig',440,332)a.wrap(i.say or b(false,'The curtain is up. Five numbers, all yours.'),332,414,20,2)
a.wrap(F(aI[i.q[i.i]][1]),378,444,23,2)local cR=i.i<5 and aI[i.q[i.i+1]][2]if cR then a.text(16,428,b(false,'After that they seem to want: ')..a.lower(F(cm[cR]))..'.',448,16)end
for c,v in ipairs(cm)do
local dn=c==5 and bB()and'«'..bB().t..'»'or F(v);local e=452+(c-1)*46
local J,aD,aS=n.effect(c)a.card(8,e,464,43,function()n.number(c)end)if aS then a.ink(16,e+15,12,12)end
a.bold(36,e+10,dn,236,18)a.text(272,e+11,c==5 and i.big and b(false,'already played')or b(false,'hall ')..(J>=0 and'+'or'')..J..b(false,', strength ')..(aD>0 and'+'or'')..aD,190,16)
end
end
local function dC()a.header(b(false,'Music'),b(false,'your name on the poster'))k.pick=k.pick or{n=1,s=1}cS(72)local e=a.wrap(b(false,'Songs, rehearsals, concerts. One town tires of you soon, so musicians live on the road: more towns, a bigger name. You need not leave your job.'),278,444,24)+8
local N=a7[k.pick.s]a.btn(8,e,464,60,b(false,'Name: ')..F(bN[k.pick.n])..' ›',function()k.pick.n=k.pick.n%#bN+1 end)a.btn(8,e+68,464,60,b(false,'Play: ')..a.lower(F(N[1]))..' ›',function()repeat k.pick.s=k.pick.s%#a7+1 until a.year>=a7[k.pick.s][2]and a.year<=a7[k.pick.s][3]end)
a.btn(8,e+136,464,70,b(false,'Face the public'),function()n.start(F(bN[k.pick.n]),k.pick.s);k.pick=nil end)a.bottom(a.back)end
local function cQ(g)local Q={}for c,s in ipairs(u.Cities())do if c~=g and not s.ghost then
local x;for P,ch in ipairs(ct.listTickets(g,c))do if ch.seats>0 and(not x or ch.fare<x.fare)then x=ch end end
if x then
local by=not k.last[c]or E()-k.last[c]>=28
local bC=1;for P,J in ipairs(n.halls(c))do if(k.pop[c]or 0)>=aw[J][6]then bC=J end end
Q[#Q+1]={c=c,tk=x,cost=C(x.fare*(1+#k.m*0.2)),fresh=by,gain=C(n.crowd(c,bC)*aw[bC][4]/100/(1+#k.m*0.2))-aw[bC][3]}
end
end end
table.sort(Q,function(q,x)if q.fresh~=x.fresh then return q.fresh end;local p,e=q.gain-q.cost,x.gain-x.cost;if p~=e then return p>e end;return q.c<x.c end)return Q
end
n.routes=cQ
function n.go(D)local d=a.person
if d.cash<D.cost then a.err=b(false,'The tickets cost ')..a.dollars(D.cost)..'.';return false end
c0.guardLeaveTown(u.cityHex(D.c),function()local aa,f=z.tx(function()d.cash=d.cash-(D.cost-D.tk.fare);return true end)aa,f=ct.buyTicket(D.tk)if aa then if a.person.alive and u.S(a.hero)==D.c and a.screen=='place'then a.screen='band';a.filter=1 end else a.err=f or a.err end
end)end
local function aL()if not k.on then return dC()end
if k.gig then a.screen='gig';return end
local g,d=u.S(a.hero),a.person
if g and u.Cities()[g].ghost then g=nil end
a.header('«'..k.name..'»',n.rank()..b(false,' · concerts ')..k.n)
a.text(16,78,F(a7[k.st][1])..b(false,' · mastery ')..aR()..(#k.m>0 and b(false,' · harmony ')..k.tie or''),448,18)a.bar(106,b(false,'Fame'),n.fame(),100)a.text(16,132,(k.roy or 0)>0 and b(false,'Records bring ')..a.dollars(k.roy)..b(false,' a week')or b(false,'A tour: five different towns in 70 days'),448,17)
a.tabs({b(false,'Concert'),b(false,'The road'),b(false,'Songs'),b(false,'Group')})if a.filter==1 then
if not g then a.wrap(b(false,'Only birds sing here. Get to a town.'),220,444,26)else
local e=a.wrap(b(false,'In this town you are known at ')..C(k.pop[g]or 0)..b(false,' of 100. ')..(k.last[g]and E()-k.last[g]<28 and b(false,'You have just played here: few will come.')or b(false,'You have not been heard here for a while.')),214,444,24,3)+8
for P,c in ipairs(n.halls(g))do local J=aw[c]a.btn(8,e,464,62,F(J[1])..((k.pop[g]or 0)<J[6]and b(false,' · fame needed ')..J[6]or b(false,' · public ')..n.crowd(g,c)..(J[3]>0 and b(false,' · rent ')..a.dollars(J[3])or'')),function()n.play(c)end);e=e+69 end
a.btn(8,620,464,60,b(false,'Rehearsal · 2 h'),n.rehearse)end
elseif a.filter==2 then
local Q=g and cQ(g)or{}if#Q==0 then a.wrap(b(false,'No tickets from here. You can walk by the map or catch a lift.'),220,444,26)end
local q,x=a.pager(618,#Q,5)for c=q,x do local D=Q[c];local e=208+(c-q)*80
a.card(8,e,464,74,function()n.go(D)end)a.bold(20,e+11,u.title(u.Cities()[D.c]),250,20)a.text(20,e+42,b(false,'fame ')..C(k.pop[D.c]or 0)..(D.fresh and b(false,' · takings about ')..a.dollars(H(1,D.gain))or b(false,' · played lately')),300,17)
a.bold(330,e+25,b(false,'Go · ')..a.dollars(D.cost),130,18)end
elseif a.filter==3 then
for c,l in ipairs(k.songs)do local e=206+(c-1)*37
a.text(16,e+6,'«'..l.t..'», '..F(ar[l.k]),290,18)for w=1,10 do if w<=l.q then a.ink(316+w*14,e+9,10,12)else a.box(316+w*14,e+9,10,12)end end end
if#k.songs==0 then a.wrap(b(false,'No songs yet. They come best in great joy and in great sorrow.'),220,444,26)end
for c=1,3 do a.btn(8+(c-1)*157,512,150,60,b(false,'New ')..a.lower(F(ar[c])),function()n.compose(c)end)end
a.btn(8,582,464,60,b(false,'Make a record · $60'),n.record)a.text(16,650,b(false,'A song takes 3 hours. Nobody keeps more than eight in mind.'),448,17)else
local e=206
for c,f in ipairs(k.m)do
a.card(8,e,464,66);a.Face.who(13,e+3,0.54,{name=f.n,cid=f.c or 1,fem=f.f,craftId=az},f.h>70 and 1 or f.h<30 and 2 or nil)a.bold(80,e+8,f.n,240,19);a.text(80,e+36,F(bM[f.i])..' '..f.s..b(false,' · spirits ')..f.h,260,17)a.btn(352,e+10,112,46,b(false,'Part'),function()a.confirm(b(false,'Part ways?'),f.n..b(false,' will leave and the others will not like it.'),function()n.fire(c)end)end)
e=e+71
end
if g and#k.m<4 then
local Q=n.people(g)a.bold(16,e+2,#Q>0 and b(false,'Ready to play in this town:')or b(false,'No more musicians here until next month.'),448,18);e=e+28
for P,f in ipairs(Q)do if e<620 then
a.card(8,e,464,60);a.Face.who(13,e+2,0.48,{name=f.n,cid=f.c,fem=f.f,craftId=az})a.bold(80,e+7,f.n,240,19);a.text(80,e+33,F(bM[f.i])..b(false,', plays at ')..f.s..b(false,' of 100'),260,17)a.btn(352,e+8,112,44,b(false,'Invite'),function()n.hire(f)end);e=e+65 end end
elseif not g then a.text(16,e+8,b(false,'Musicians are found in towns.'),448,18)end
end
a.bottom(a.back)end
z.reg('band',{reset=function()k=au()end,week_end=aT,extra=function()return k end,setExtra=function(p)k=au();for c,G in pairs(p)do k[c]=G end end,
deal_cards=function(av)av[#av+1]={k.on and'«'..k.name..'»: '..n.rank()or b(false,'Music: form a group and tour'),function()a.open('band',1)end}end,screens={band=aL,gig=c9},})
end
do
local a=z.V
local X,V,H,C,M=z.math.fl,z.math.min,z.math.max,z.math.round,z.math.clamp
local b,ab=a.L,a.roll
local u,a6,U,S,aA,a4,aU=a.World,a.Know,a.Hero,a.Scene,a.Week,a.EduLaw,a.Civic
local y=S.dice
local function F(G)return b(G[1],G[2])end
local function E()return a.elapsed or 0 end
local h
local function au()return{rep=0,heat={},gang={},turf={},dead={},kills=0,jobs=0,last=-9,cop={}}end
h=au()local n={}a.Street=n
function n.get()return h end
local function b6(g)local s=u.Cities()[g or 0];return s and s.country or u.C(a.hero)end
local function aC(g)return h.heat[b6(g)]or 0 end
n.heat=aC
local function at(g,j)local m=b6(g);h.heat[m]=M(aC(g)+(h.cop[g]and j>0 and C(j/2)or j),0,100)end
local function ag(j)h.rep=M(h.rep+j,0,100);if j>0 then a.Odds.xp(V(12,j*2))end end
n.name=ag
local function aP(d)return a.Odds.s(1)*2+a.Odds.s(2)+a.Odds.s(3)+(d.inj and-12 or 0)+X(U.craftLevel(d,24)/4)+X(h.rep/8)end
local function aY()return a.Goods and a.Goods.has('safe')and 8 or 0 end
local function bt()local j=0;for P,f in ipairs(h.gang)do j=j+f.s end;return j end
local function dm()local j=0;for P,G in pairs(h.turf)do if G>=100 then j=j+1 end end;return j end
function n.title()local c=dm()return c>=3 and b(false,'king of the streets')or c>0 and b(false,'boss of a town')or h.rep>=50 and b(false,'people step aside')or h.rep>=20 and b(false,'a known name')or h.rep>0 and b(false,'small fry')or b(false,'clean hands')
end
function n.boss(g)local s=u.Cities()[g]local j=(h.dead[g]or 0)local dg=F(({{false,'Sava'},{false,'Foma'},{false,'Arkady'},{false,'Miron'},{false,'Luka'},{false,'Klim'}})[ab(g*7,731+j,6)])local ds=F(({{false,'the Tailor'},{false,'Crosseye'},{false,'the Bookkeeper'},{false,'the Quiet'},{false,'the Butcher'},{false,'the Fiddler'},{false,'the Nail'}})[ab(g*11,733+j,7)])
return dg..' '..ds,12+s.class*14+(10-(s.d and s.d.safe or 5))*3+ab(g,735+j,15)end
local function ao(g,c7,df,c8,c4)local m=a.Odds.caught(g,14+(c4 or 0))if y(100)>m then return false end
a4.openCase(g,c7,df,c8,3);a.Politics.addFame(g,-5);return true
end
local function aZ(B,dq)local d=a.person
if a.jailed and a.jailed()then return false end
if d.energy<B+8 then a.err=b(false,'No strength for such a job.');return false end
if h.last==E()then a.err=b(false,'Enough for today. The greedy are caught first.');return false end
return aA.spend(dq)end
local function a3(d,j)d.cash=d.cash+j;h.got=(h.got or 0)+j end
local function cG(af,j)return H(1,C(j*({0,0.7,1,1.5})[af+1]))end
function n.pocket()local g,d=u.S(a.hero),a.person
if not aZ(8,60)then return false end
return z.tx(function()
h.last=E();h.jobs=h.jobs+1;d.energy=d.energy-8;at(g,3)return a.Hands.gig('purse',{id='purse',c=g,lv=V(3,u.Cities()[g].class),dark=1,back='street'})end)end
function n.shoplift()local g,d=u.S(a.hero),a.person
if not aZ(10,60)then return false end
return z.tx(function()h.last=E();h.jobs=h.jobs+1;d.energy=d.energy-10;at(g,4)return a.Hands.gig('shelf',{id='shelf',c=g,lv=1,dark=1,back='street'})end)end
local function db()local bm,bo=a.Gigs.ENDS,a.Gigs.NAMES
bo.purse,bo.shelf,bo.burgle,bo.big={false,'Picking pockets'},{false,'Shoplifting'},{false,'The back door'},{false,'The strongroom'}
bm.purse=function(m,af,i)if af>0 then local j=cG(af,3+y(5)+u.Cities()[i.c].class*4);a3(a.person,j);ag(1);return b(false,'The purse held ')..a.dollars(j)..b(false,' and a stranger\'s comb.')end
if m.quit then return b(false,'At least your conscience will sleep.')end
return ao(i.c,b(false,'Pickpocketing'),12,7,22)and b(false,'You were taken to the station, there will be a trial.')or b(false,'You broke free and did not look back for two blocks.')
end
bm.shelf=function(m,af,i)if af>0 then
local j=cG(af,5+y(5)+u.Cities()[i.c].class*5);a3(a.person,j);ag(1);a.person.rations=(a.person.rations or 0)+1
return b(false,'The things went for ')..a.dollars(j)..b(false,', and the sausage stayed with you.')..(af==1 and ao(i.c,b(false,'Shoplifting'),16,8,-6)and b(false,' The owner remembered your face. There will be a trial.')or'')
end
if m.quit then return b(false,'The change was right.')end
return ao(i.c,b(false,'Shoplifting'),16,8,24)and b(false,'The station is across the road. There will be a trial.')or b(false,'You were chased out with a broom. A new one, from the same shop.')
end
bm.burgle=function(m,af,i)if af>0 then n.enter(i.k,i.c,af,i.n);i.back='burgle';return b(false,'The door opened. The house sleeps.')end
if m.quit then return''end
return ao(i.c,b(false,'Attempted burglary'),25,9,4)and b(false,'A neighbour with a lantern heard the creak. There will be a trial.')or b(false,'The dog behind the fence kept a tactful silence.')
end
bm.big=function(m,af,i)return n.raid(i.k,i.p,af,m)end
end
function n.mug()local g,d=u.S(a.hero),a.person
if not aZ(16,90)then return false end
h.last=E();h.jobs=h.jobs+1;d.energy=d.energy-16
local l=y(5)h.mark={k=l,n=6+y(8)+u.Cities()[g].class*5+(l==2 and 14 or 0)}
S.push('st_mug'..l,{m=h.mark.n});a.screen='scene'return true
end
local bn={{{false,'A clerk with a case. He holds it like a child.'},20,'bowler'},{{false,'A gentleman in a good coat, tipsy. He sings and greets the lamps.'},10,'top'},
{{false,'A docker after his shift. His shoulders do not fit the lane.'},45,'cap'},{{false,'An old woman with a bundle. She looks straight at you: "Whose boy are you?"'},15,'scarf'},
{{false,'A retired soldier, marching in step with himself.'},60,'helm'},}for c,f in ipairs(bn)do
S.add({['st_mug'..c]={must=true,t={false,'The lane'},x=f[1],o={{{false,'Block the way'},function()n.meet(c);return b(false,'You stepped out of the shadow.')end,{'',''}},
c==4 and{{false,'Carry the bundle home for her'},{mood=14,honor=2,satiety=25},{false,'She fed you at home and hid her purse before your eyes, without shame.'}}or{{false,'Let him pass'},{stress=-2},{false,'He never learned what kind of evening it was.'}}}}})
end
a.Rules.add('mug',{false,'A robbery'},{false,'Fill the stranger\'s fear before his anger.'},{false,'Watch what he does and answer it. His hands shake: demand. He looks around: block the way. He clenches his fists: lower your tone. He reaches into his coat: hold the arm. The right answer does not always work: the odds depend on your strength and name.'},
{false,'Anger boils over: he strikes, and it may be you who loses the purse. Out of moves: the patrol comes.'})local aI={{{false,'His hands are shaking.'},{false,'He swallowed and stepped back.'}},
{{false,'He looks around for somebody to call.'},{false,'He glances at the lit street.'}},{{false,'He clenched his fists.'},{false,'He took a step towards you.'}},
{{false,'He slowly reaches into his coat.'},{false,'His hand disappeared in a pocket.'}},}local cW={{false,'Demand the purse'},{false,'Block the way'},{false,'Lower your tone'},{false,'Hold his arm'}}
function n.meet(c)h.mark=h.mark or{k=c,n=15};h.mark.k=c
h.m={k=c,n=h.mark.n,fear=0,rage=bn[c][2]//4,left=7,cue=y(4),v=y(2)}a.screen='mug'end
local aJ={{'ему','ей'},{'У него','У неё'},{'Его рука','Её рука'},{'Держать его','Держать её'},{'его часы','её часы'},{'с ним%.','с ней.'},{'Упал и больше не встал','Упала и больше не встала'},{'не разозлился','не разозлилась'},{'разозлился','разозлилась'},{'бросился','бросилась'},{'попятился','попятилась'},{'оказался сильнее','оказалась сильнее'},{' сам%.',' сама.'},{'побежал на','побежала на'}}
for T in('сглотнул сжал шагнул заговорил понял оттолкнул отдал принял разжал нашёл'):gmatch('%S+')do aJ[#aJ+1]={T..'([ %.])',(T=='нашёл'and'нашла'or T..'а')..'%1'}end
aJ[#aJ+1]={'Он ','Она '};aJ[#aJ+1]={' он ',' она '}local function bA(l)if a.ru and h.m and h.m.k==4 then for P,d in ipairs(aJ)do l=l:gsub(d[1],d[2])end elseif h.m and h.m.k==4 then l=l:gsub('%f[%a]He%f[%A]','She'):gsub('%f[%a]he%f[%A]','she'):gsub('%f[%a]His%f[%A]','Her'):gsub('%f[%a]his%f[%A]','her'):gsub('%f[%a]him%f[%A]','her'):gsub('himself','herself')end;return l end
function n.mugOdds()local f=h.m;return M(62+C(aP(a.person)/2)+aY()-bn[f.k][2],15,92)end
local function bf(f,aq,bH)bH=bA(bH);f.over,f.win,f.say=true,aq,bH;a.log(b(false,'Night'),bH);return true end
function n.answer(q)
local f,d,g=h.m,a.person,u.S(a.hero)or 1
if not f or f.over then return false end
return z.tx(function()local bJ=bn[f.k][2]f.left=f.left-1
if q==5 then f.knife=true;f.fear=f.fear+45;f.rage=f.rage+8+bJ//6;f.say=b(false,'The blade caught the light of the lamp.')
elseif q==f.cue then
if y(100)<=n.mugOdds()then f.fear=f.fear+30;f.say=({b(false,'He began to speak more quietly.'),b(false,'There is no way out, and he knows it.'),b(false,'He opened his fists.'),b(false,'It was a whistle. Now you have it.')})[q]
else f.fear=f.fear+10;f.rage=f.rage+10;f.say=b(false,'You read him right, but it came out shaky.')end
else f.rage=f.rage+22+bJ//5;f.say=({b(false,'Shouting only made him angry.'),b(false,'You stood in the wrong place and he pushed you away.'),b(false,'He took politeness for weakness.'),b(false,'You grabbed the air.')})[q]end
f.fear,f.rage=V(100,f.fear),V(100,f.rage)local a9=f.knife and 2 or 1
if f.rage>=100 then
at(g,8+a9*6)if f.knife and y(100)<=22 then
h.kills=h.kills+1;ag(8);a3(d,f.n);at(g,30);d.stress=M(d.stress+35,0,100);d.mood=M((d.mood or 60)-30,0,100);h.ghost=E()+10+y(20)
local m=ao(g,b(false,'Murder'),200,90,25)if a.Past then a.Past.add(b(false,'A night after which you no longer sleep well.'),true)end
return bf(f,true,b(false,'He threw himself at the knife, fell and did not get up. You have ')..a.dollars(f.n)..b(false,' and his watch. It is still ticking.')..(m and b(false,' You were seen.')or''))
end
ag(-1)if y(100)<=M(40+bJ-aP(d)-aY(),10,90)then
local b8=V(d.cash,C(d.cash*0.15)+y(6));d.cash=d.cash-b8;d.health=H(6,d.health-12-X(bJ/4));d.stress=M(d.stress+12,0,100)local m=ao(g,b(false,'Attempted robbery'),30,7,10)
return bf(f,false,b(false,'He was the stronger one. You lie in a puddle')..(b8>0 and b(false,', and your ')..a.dollars(b8)..b(false,' walk away with him.')or'.')..(m and b(false,' Then came the police station.')or''))
end
d.health=H(6,d.health-5)return bf(f,false,b(false,'He pushed you against the wall and ran for the light. The purse ran with him.')..(ao(g,b(false,'Attempted robbery'),30,7,0)and b(false,' A block away he found a policeman.')or''))
elseif f.fear>=100 then
at(g,8+a9*8);a3(d,f.n);ag(2+a9);d.stress=M(d.stress+6+a9*5,0,100)local m=ao(g,b(false,'Robbery'),40+f.n,10+a9*9)return bf(f,true,b(false,'He handed the purse over himself. You took ')..a.dollars(f.n)..'. '..(m and b(false,'A policeman stood at the corner.')or b(false,'The steps died away.')))
elseif f.left<=0 then
at(g,8);local bi=y(100)<=a.Odds.run(60)local m=not bi and ao(g,b(false,'Attempted robbery'),30,7,40)return bf(f,false,b(false,'A patrol with lanterns turned the corner. ')..(m and b(false,'You did not get away. A trial follows.')or b(false,'You left through the yards, empty-handed.')))
end
f.cue,f.v=y(4),y(2)return true
end)end
local function cL(r,p,e,B)r.lines(p-15,e+34,30,22,3);r.box(p-15,e+34,30,22)r.path({p-B*9,e+4,p-B*2,e+14,p-B*3,e+26});r.path({p+B*12,e+6,p+B*2,e+10})r.limb(p+B*12,e+16,6,p+B*26,e-6,5,2)
r.shape(r.soft({p-18,e-4,p+18,e-4,p+15,e+36,p-15,e+36},2),2)for c=0,3 do local q=p-13+c*9;r.limb(q,e+2,4.6,q+(c-1.5)*2.4,e-28-({2,7,8,1})[B>0 and c+1 or 4-c],4,2)end
end
local function b_(r,p,e,l)r.path({p+4*l,e+5*l,p+9*l,e+9*l});r.limb(p-18*l,e+13*l,7*l,p+8*l,e+8*l,6*l,2)
for c=0,3 do r.path({p+(-19+c*12)*l,e-2*l,p+(-14+c*12)*l,e-2*l});r.shape(r.soft({p+(-25+c*12)*l,e-(20+(c%3>0 and 4 or 0))*l,p+(-13+c*12)*l,e-(20+(c%3>0 and 4 or 0))*l,p+(-13+c*12)*l,e+8*l,p+(-25+c*12)*l,e+8*l}),2)end
r.lines(p-16*l,e+24*l,34*l,26*l,3);r.box(p-17*l,e+24*l,35*l,26*l)
r.shape(r.soft({p-27*l,e-20*l,p+25*l,e-20*l,p+25*l,e+18*l,p+14*l,e+27*l,p-14*l,e+27*l,p-27*l,e+18*l},2),2)end
function n.hands(r,m,cK)if cK and m==1 then
r.ball(393,262,4);r.ball(401,262,4);r.solid(378,268,38,4);r.shape(r.soft({380,272,414,272,426,306,368,306},2),4)
for c=0,3 do r.limb(352+c*4,318-c*4,6,420+c*6,316-c*5,5,2)end
r.shape(r.soft({340,312,430,310,440,322,412,342,366,344},2),3);r.lines(356,344,44,22,3);r.box(354,344,48,22)elseif cK then b_(r,392,300,1.25);for c=0,9 do local q=c*0.6283;r.path({396+math.cos(q)*50,292+math.sin(q)*46,396+math.cos(q)*(60+c%2*8),292+math.sin(q)*(56+c%2*8)})end
elseif m==1 then cL(r,366,296,1);cL(r,428,302,-1)for B=0,1 do for c=0,2 do local q,x=340+B*114,276+c*16;r.path({q,x,q+(B==0 and-5 or 5),x+4,q,x+8})end end
elseif m==2 then
r.man(428,346,58,{coat=1,legs=1,hat='helm',belt=true});r.lamp(396,350,104)
for c=0,8 do local q=c*0.7;r.path({396+math.cos(q)*18,254+math.sin(q)*16,396+math.cos(q)*27,254+math.sin(q)*24})end
for D=0,8 do r.path({330,236+D*15,366,246+D*12})end;for D=0,8 do r.path({336+D%2*14,238+D*15,336+D%2*14,252+D*14})end;r.path({366,232,366,352})
for D=0,2 do for c=0,4 do r.path({336+c*27+D%2*12,354+D*6,350+c*27+D%2*12,354+D*6})end end
elseif m==3 then b_(r,364,292,0.98);b_(r,430,298,0.98)else
r.shape({398,232,424,232,440,262,424,268,432,276,404,330,392,300},2)for c=0,2 do r.path({386+c*5,296+c*6,396+c*3,290+c*7})end
r.limb(352,352,17,398,304,13,3);r.ball(404,344,4);r.ball(404,360,4)r.path({396,232,392,366});r.lines(332,234,62,132,4);r.slope(396,236,66,128,7)end
end
local function da()local f,r=h.m,a.Pen
if not f then a.screen='street';return end
if a.Rules.gate('mug')then return end
a.header(b(false,'The lane'),f.over and(f.win and b(false,'it worked')or b(false,'it failed'))or b(false,'moves until the patrol: ')..f.left)local m=f.over and(f.win and 1 or 3)or f.cue
r.show('lane',8,92,471,372,function()
r.mark(r.oval(198,264,82,108,24));r.mark({92,376,112,342,160,328,236,328,286,342,304,376})r.lamp(62,346,214)r.shape({366,104,374,116,386,118,376,128,362,126,356,114},2,2)for B=-1,1,2 do local p=240+B*232
for D=0,12 do local q,x=92+D*20,150+D*12;r.path({p,q,p-B*150,x});for w=0,3 do local s=(w+(D%2)*0.5)/4;if s<1 then r.path({p-B*150*s,q+(x-q)*s,p-B*150*s,q+20+(x+12-q-20)*s})end end end
r.mark({p,92,p-B*150,150,p-B*150,300,p,352})end
for c=0,2 do r.house(206+c*36,300,26+c%2*6,true)end
for D=0,5 do local e=306+D*D*2.6;for c=0,11 do local l=20+D*9;local p=240+(c-5.5+D%2*0.5)*l;r.path({p-l*0.4,e+2,p-l*0.2,e,p+l*0.2,e,p+l*0.4,e+2})end end
end)a.rest()local cd=a.oy;a.oy=0
a.Face.who(96,160,2.04,{name='stranger '..f.k..f.n,fem=f.k==4,age=({34,52,41,74,61})[f.k],craftId=({11,16,21,12,14})[f.k]},(m==3 or f.rage>f.fear+25)and 2 or nil)a.rest()a.cut(0,373,480,18);a.ink(8,373,464,2)a.cut(324,226,146,146);a.box(324,226,146,146);a.box(327,229,140,140)
r.show('hands'..m..(f.over and'x'or''),330,232,464,366,function()a.pause(3);n.hands(r,m,f.over)end)a.oy=cd
if a.dry then return end
if f.over then
a.wrap(f.say,372,444,28,8)a.btn(8,610,464,68,b(false,'Leave'),function()z.tx(function()h.m=nil;return true end);a.screen='street'end);return
end
a.bar(358,b(false,'Fear'),f.fear,100);a.bar(388,b(false,'Anger'),f.rage,100)local e=a.wrap(f.say and bA(f.say)or'',420,404,21,2)a.bold(16,464,bA(F(aI[f.cue][f.v])),448,21)for c,v in ipairs(cW)do a.btn(8+(c-1)%2*236,498+X((c-1)/2)*60,228,55,bA(F(v)),function()n.answer(c)end)end
a.btn(8,620,228,54,f.knife and b(false,'The knife is out')or b(false,'Draw a knife'),function()if f.knife then a.err=b(false,'You have no second knife.')else n.answer(5)end end)a.btn(244,620,228,54,b(false,'Step back'),function()z.tx(function()h.m=nil;return true end);a.err=b(false,'You apologised and asked the time.');a.screen='street'end)
a.Rules.mark('mug',440,420)end
n.kit={can=aZ,take=a3,warm=at,caught=ao,name=ag,nerve=aP,armed=aY}local co={{false,'Awl'},{false,'Beard'},{false,'Student'},{false,'Red Rose'},{false,'Sailor'},{false,'Vixen'},{false,'Brick'},{false,'Mute'},{false,'Countess'},{false,'Baker'}}
function n.recruits(g)local ae,ap={},a.year*12+a.current()for c=1,3 do local W=ab(g*19+c,ap,#co);local j=F(co[W]);local a0
for P,f in ipairs(h.gang)do if f.n==j then a0=true end end;for P,f in ipairs(ae)do if f.n==j then a0=true end end
if not a0 then ae[#ae+1]={n=j,f=W==4 or W==6 or W==9,s=8+ab(g+c*5,ap+1,22),l=60,c=g}end end
return ae
end
function n.hire(f)local d=a.person;local bV=f.s*2
if#h.gang>=5 then a.err=b(false,'Five is plenty: the table is full.');return false end
if h.rep<5 then a.err=b(false,'"And who are you?" First make a name by deeds.');return false end
if d.cash<bV then a.err=b(false,'An advance: ')..a.dollars(bV)..'.';return false end
return z.tx(function()d.cash=d.cash-bV;h.gang[#h.gang+1]=f;a.err=f.n..b(false,' is with you now.');return true end)end
local bK={{{false,'The jeweller'},1,90,25},{{false,'The mail car'},2,220,45},{{false,'The bank'},3,520,70}}
local bQ={{{false,'At night, by the roof'},-10,0.8},{{false,'By day, masked and fast'},12,1.15},{{false,'Dressed as cash guards'},0,1}}function n.big(c,bD)local g,d=u.S(a.hero),a.person
local x,w=bK[c],bQ[bD]
if#h.gang<c then a.err=b(false,'People needed: ')..c..'.';return false end
if h.bigDay and E()-h.bigDay<30 then a.err=b(false,'After the last job wait days: ').. 30-(E()-h.bigDay)..'.';return false end
if not aZ(35,240)then return false end
return z.tx(function()h.last,h.bigDay=E(),E();h.jobs=h.jobs+1;d.energy=d.energy-35;h.pick=nil
return a.Hands.gig('safe',{id='big',c=g,k=c,p=bD,lv=c,dark=1,back='street'})end)end
function n.raid(c,bD,af,m)local g,d=u.S(a.hero)or 1,a.person
local x,w=bK[c],bQ[bD]local cv=m and m.bags or 3
return z.tx(function()if m and not m.alarm and cv==0 then at(g,6);return m.quit and b(false,'You left one by one, as you came.')or ao(g,b(false,'An attempted raid'),60,20,10)and b(false,'The watchman remembered your faces. A trial follows.')or b(false,'You left by the roof with nothing.')end
local aa=y(100)<=M(58+bt()-x[4]+aP(d)/2-w[2]-X(aC(g)/4)-(m and m.alarm and 34 or 0)+(a.Odds.s(4)-5)*3,6,94)at(g,25+c*10)local l=F(x[1])..'. 'if aa then
local j=C(x[3]*w[3]*(0.35+cv*0.25)*(80+y(40))/100);local as=C(j/(1+#h.gang*0.5));a3(d,as);ag(6+c*4)
for P,f in ipairs(h.gang)do f.l=V(100,f.l+10);f.s=V(60,f.s+2)end
l=l..b(false,'Clean. In all ')..a.dollars(j)..b(false,', your share ')..a.dollars(as)..'.'else
d.health=H(5,d.health-10-y(15));local f=h.gang[y(#h.gang)]
l=l..b(false,'The bell rang. It was a fight to the corner. ')if f and y(2)==1 then for W,p in ipairs(h.gang)do if p==f then table.remove(h.gang,W);break end end;l=l..f.n..b(false,' did not come back.')end
end
if ao(g,b(false,'Armed raid'),150,45,aa and 0 or 30)then l=l..b(false,' You were identified, a trial follows.')end
a.log(b(false,'Raid'),l)return l
end)end
function n.fight(ci)local g,d=u.S(a.hero),a.person
local aE,bG=n.boss(g)if#h.gang<1 and ci~=3 then a.err=b(false,'Nobody takes the streets alone. Gather people.');return false end
if not aZ(28,180)then return false end
return z.tx(function()h.last=E();d.energy=d.energy-28
local cI=bt()+aP(d)/2+aY()+(h.turf[g]or 0)/4
local l
if ci==2 then
if y(100)<=a.Odds.calc(34+X(h.rep/3),{{k=5,w=5},{k=4,w=2}})then local j=12+y(10);h.turf[g]=V(90,(h.turf[g]or 0)+j);l=aE..b(false,' gave up the market. The tea was strong and all hands were on the table.')
else ag(-2);l=aE..b(false,' listened, laughed and poured your tea into the ficus.')end
elseif ci==1 then
at(g,12)if y(100)<=M(50+cI-bG,8,92)then local j=18+y(14);h.turf[g]=V(100,(h.turf[g]or 0)+j);ag(4);l=b(false,'Two streets are yours. The lamps there are lit at your word now.')
else d.health=H(5,d.health-10-y(12));h.turf[g]=H(0,(h.turf[g]or 0)-10);for P,f in ipairs(h.gang)do f.l=f.l-8 end;l=b(false,'You fell back through the yards. ')..aE..b(false,' did not even leave his house.')end
else
at(g,35)if y(100)<=M(22+cI-bG/2,5,80)then
h.kills=h.kills+1;h.dead[g]=(h.dead[g]or 0)+1;h.turf[g]=V(100,(h.turf[g]or 0)+45);ag(14);d.stress=M(d.stress+30,0,100);h.ghost=E()+8+y(20)l=aE..b(false,' no longer rules these streets. There were many flowers at the funeral and everyone watched you.')
if a.Past then a.Past.add(u.title(u.Cities()[g])..b(false,': the old street boss is gone.'),true)end
if ao(g,b(false,'Murder'),200,100,15)then l=l..b(false,' So did the police.')end
elseif y(100)<=22 then d.health,d.alive,d.deathCause=0,false,'violence';d.deathNote=aE..b(false,' was waiting. The chair opposite had been drawn back.');a4.checkDeathBio();return true
else d.health=H(4,d.health-35);ag(-3);h.vend=E()+5+y(12);l=aE..b(false,' survived and remembers. You had to be stitched up too.')end
end
if(h.turf[g]or 0)>=100 and not h.crown then h.crown=true;if a.Past then a.Past.add(b(false,'The streets of ')..u.title(u.Cities()[g])..b(false,' are yours now.'))end end
a.log(b(false,'Street'),l);a.err=l
return true
end)end
function n.bribe()a.Power.go({k='chief',back='street'})end
function n.income(g)local s=u.Cities()[g];local G=h.turf[g]or 0;return C(G/100*(6+s.class*11)*(G>=100 and 1.4 or 1))end
local function dh(d,q)if a.Odds.hit((a.Odds.run(62)))then return b(false,'You ran until the town ended. Then you came back.')end;d.cash=H(0,d.cash-q.m);d.health=H(6,d.health-12);return b(false,'They caught you at the second corner. You lost ')..a.dollars(q.m)..'.'end
local function c5(d,q)if y(100)<=22+aP(d)+aY()then ag(2);local j=y(9);d.cash=d.cash+j;return b(false,'Two are down, the third apologises. They had ')..a.dollars(j)..'.'end
if y(100)<=4 then a.Body.die('crime',b(false,'The wallet should have been given up. It held ')..a.dollars(q.m)..'.');return''end
d.cash=H(0,d.cash-q.m);return a.Body.hurt(d,y(2)==1 and'ribs'or'head',b(false,'There were three. They took ')..a.dollars(q.m)..'.')or b(false,'There were three.')end
S.add({st_hit={t={false,'A lane without lamps'},x={false,'Three men left the wall. "Good evening. What have you in your pockets?" They ask as if they knew the answer.'},o={
{{false,'Give them the wallet'},function(d,q)d.cash=H(0,d.cash-q.m);d.stress=M(d.stress+10,0,100);return b(false,'They took ')..a.dollars(q.m)..b(false,'. One wished you a good evening and seemed to mean it.')end},
{{false,'Run'},dh},{{false,'Fight'},c5},{{false,'Talk them out of it'},function(d,q)if a.Odds.hit((a.Odds.talk(u.S(a.hero)or 1,30)))then a.Odds.xp(5);return b(false,'In ten minutes they were complaining to you about their boss. One asked for advice on marriage.')end;d.cash=H(0,d.cash-q.m);d.stress=M(d.stress+6,0,100);return b(false,'"Speaks well. A pity he is rich." They took ')..a.dollars(q.m)..'.'end},
{{false,'Say your name'},function(d,q)if h.rep>=20 then ag(1);return b(false,'Silence. Then they walked you home and carried your bag.')end;d.cash=H(0,d.cash-q.m);return b(false,'The name told them nothing. The wallet told more: ')..a.dollars(q.m)..'.'end}}},
st_home={t={false,'Strange footprints'},x={false,'The door is open, drawers on the floor. The thief finished your soup and washed the plate.'},o={{{false,'Tell the police'},function(d,q)d.cash=H(0,d.cash-q.m);if y(4)==1 then d.cash=d.cash+q.m;return b(false,'Found in a day: the thief came back for the recipe.')end;return b(false,'Stolen: ')..a.dollars(q.m)..b(false,'. The station wrote it down and sighed.')end},
{{false,'Fit a good lock · $6'},function(d,q)d.cash=H(0,d.cash-q.m-6);h.lock=E()+360;return b(false,'Stolen: ')..a.dollars(q.m)..b(false,'. The new lock will guard what is left for a year.')end},
{{false,'Ask in the street'},function(d,q)if h.rep>=15 then return b(false,'By evening it all lay at the door with a note: "wrong address".')end;d.cash=H(0,d.cash-q.m);return b(false,'The street shrugged.')end}}},
st_ghost={t={false,'No sleep'},x={false,'For the third night you hear a stranger\'s watch ticking. You sold it a week ago.'},o={{{false,'Take money to the family'},function(d)local j=V(d.cash,40);d.cash=d.cash-j;d.mood=M((d.mood or 60)+12,0,100);d.stress=M(d.stress-15,0,100);return b(false,'You left ')..a.dollars(j)..b(false,' at the door. The ticking grew softer.')end},
{{false,'Drink and forget'},{health=-6,mood=4,cash=-4},{false,'You forgot all but that.'}},{{false,'Give yourself up'},function(d)a4.openCase(u.S(a.hero)or 1,b(false,'Confession'),20,40,2);d.stress=M(d.stress-40,0,100);return b(false,'The detective poured tea. You slept at last, on a chair.')end}}},
st_vend={t={false,'A return visit'},x={false,'At night a stone came through the window, wrapped in a map of the town. Your house is circled.'},o={{{false,'Strike first'},function(d)if y(100)<=35+bt()then ag(6);return b(false,'By morning the map had been redrawn.')end;d.health=H(5,d.health-22);return b(false,'They were waiting for just that.')end},
{{false,'Pay for peace · $40'},{cash=-40,stress=-6},{false,'They sent you a new pane. With a letter cut into it.'}},{{false,'Leave for a while'},{stress=6},{false,'A suitcase under the bed was always a good idea.'}}}},
st_kid={t={false,'An apprentice'},x={false,'A boy of twelve wants to join the gang. He says he has stolen a tram. The tram was returned.'},o={{{false,'Lead him to school by the ear'},{mood=10,honor=3},{false,'The teacher asked if you had studied here. You had.'}},
{{false,'Let him carry notes'},function()ag(2);return b(false,'He read the notes and corrected the spelling.')end}}},})local function bY(d)if not d.alive or a.noEvents or S.q[1]or a.jailed and a.jailed()then return end
local g,s=u.S(a.hero),u.city(a.hero)if h.ghost and E()>=h.ghost then h.ghost=nil;S.push('st_ghost',{});return end
if h.vend and E()>=h.vend then h.vend=nil;if g then S.push('st_vend',{})end;return end
if not g or s.ghost or not s.d or E()<(h.hit or 12)then return end
local bT=7-s.d.safe
if bT<=0 then return end
if d.cash>=4 and y(1000)<=C(bT*1.5*((h.turf[g]or 0)>=60 and 0.2 or 1)*(a.Goods and a.Goods.has('safe')and 0.6 or 1)*a.Odds.prey()/100)then
h.hit=E()+25;S.push('st_hit',{m=V(120,H(3,C(d.cash*(15+y(20))/100)))})
elseif(d.housing=='own'or d.housing=='rent')and d.cash>=10 and E()>(h.lock or 0)and y(1000)<=bT then
h.hit=E()+25;S.push('st_home',{m=V(90,H(3,C(d.cash*0.2)))})end
end
local function aT(d,a2)for m,G in pairs(h.heat)do local j=G-(b6(u.S(a.hero))==m and 3 or 8);h.heat[m]=j>0 and j or nil end
if not d.alive then return end
local ac=0
local b4=a.jailed and a.jailed()for g,G in pairs(h.turf)do
ac=ac+n.income(g)if b4 or#h.gang==0 or u.S(a.hero)~=g then G=G-(#h.gang>0 and E()%14<7 and 0 or 1)elseif G>=100 then G=101 end
h.turf[g]=G>0 and V(100,G)or nil
end
for g in pairs(h.cop)do local m=a.Power.chiefFee(g);if d.cash>=m then d.cash=d.cash-m else h.cop[g]=nil end end
local ax=0;for P,f in ipairs(h.gang)do ax=ax+3+X(f.s/8)end
if b4 then ax=0;for P,f in ipairs(h.gang)do f.l=f.l-1 end end
h.inc=ac-ax
if d.cash+ac>=ax then d.cash=d.cash+ac-ax else d.cash=0;for P,f in ipairs(h.gang)do f.l=f.l-20 end end
for c=#h.gang,1,-1 do local f=h.gang[c];f.l=V(100,f.l+(h.inc>0 and 1 or-2))if f.l<=15 then table.remove(h.gang,c);local cN=y(3)==1;if cN then a4.openCase(u.S(a.hero)or f.c,b(false,'A tip from a former partner'),60,30,5)end
a.log(b(false,'Gang'),f.n..(cN and b(false,' went to the detective and told everything.')or b(false,' left without a word.')))end end
local g=u.S(a.hero)if g and not b4 and not a.noEvents and aC(g)>=55 and y(100)<=aC(g)-45 then
a4.openCase(g,b(false,'Robbery and extortion'),80,25,3);at(g,-30)local l=b(false,'A raid. You were dragged out of bed and given three days until the trial.');a.log(b(false,'Police'),l);if a2 then a2.stopReason=l end
elseif h.rep>=10 and g and y(18)==1 and not S.q[1]then S.push('st_kid',{})end
end
local function aL()local d,g=a.person,u.S(a.hero)local s=g and u.Cities()[g];if s and s.ghost then g=nil end
a.header(b(false,'The street'),n.title()..(h.kills>0 and b(false,' · on your conscience ')..h.kills or''))
a.bar(80,b(false,'Street name'),h.rep,100);a.bar(108,b(false,'Police attention'),aC(g),100)a.text(16,134,b(false,'Abroad you are wanted less: every country searches for itself.'),448,16)
a.tabs({b(false,'Jobs'),b(false,'Gang'),b(false,'Districts')})if not g then a.wrap(b(false,'Nobody to rob in the woods. Squirrels are poor.'),220,444,26);a.bottom(a.back);return end
if a.filter==1 then
a.btn(8,206,152,50,b(false,'Pockets'),n.pocket)
a.btn(164,206,152,50,b(false,'A shop'),n.shoplift)a.btn(320,206,152,50,b(false,'A lane'),n.mug)local cf,bl=a.Odds.caught(g,14)a.text(16,259,b(false,'Caught: ')..cf..b(false,' of 100 · ')..a.Odds.why(bl,2),448,15)a.bold(16,277,b(false,'Break into a house · 2.5 h'),448,17)
for c,v in ipairs(n.DWELL)do a.btn(8+(c-1)%2*236,298+X((c-1)/2)*60,228,54,F(v[1]),function()n.scout(c)end)end
a.bold(16,424,b(false,'A big job with the gang'),448,18)if h.pick then
for c,w in ipairs(bQ)do a.btn(8,450+(c-1)*58,464,52,F(w[1]),function()n.big(h.pick,c)end)end
a.btn(8,626,464,52,b(false,'Change your mind'),function()h.pick=nil end)else
for c,x in ipairs(bK)do a.btn(8,450+(c-1)*58,464,52,F(x[1])..b(false,' · people ')..c..b(false,' · up to ')..a.dollars(C(x[3]*1.4)),function()h.pick=c end)end
a.text(16,634,b(false,'Murder costs up to a hundred days, and the dreams last longer.'),448,16)end
elseif a.filter==2 then
local e=206
for c,f in ipairs(h.gang)do
a.card(8,e,464,58);a.Face.who(13,e+2,0.46,{name=f.n,cid=f.c or 1,fem=f.f,craftId=1},f.l<35 and 2 or nil)
a.bold(72,e+6,f.n,200,19);a.text(72,e+32,b(false,'strength ')..f.s..b(false,' · loyalty ')..f.l,270,17)a.btn(352,e+7,112,44,b(false,'Dismiss'),function()z.tx(function()table.remove(h.gang,c)end)end);e=e+63
end
a.text(16,e+2,b(false,'A week gives: ')..a.dollars(h.inc or 0)..b(false,' after shares'),448,17);e=e+28
if#h.gang<5 then
for P,f in ipairs(n.recruits(g))do if e<620 then
a.card(8,e,464,58);a.Face.who(13,e+2,0.46,{name=f.n,cid=f.c,fem=f.f,craftId=1})a.bold(72,e+6,f.n,200,19);a.text(72,e+32,b(false,'strength ')..f.s..b(false,' · waits in the pub'),270,17)
a.btn(332,e+7,132,44,b(false,'Take · ')..a.dollars(f.s*2),function()n.hire(f)end);e=e+63 end end
end
else
local aE,bG=n.boss(g);local G=h.turf[g]or 0
a.bar(214,u.title(s),G,100)local e=a.wrap(G>=100 and b(false,'The town is yours. While you are here with your people nobody argues.')or b(false,'The street boss: ')..aE..b(false,'. His strength ')..bG..b(false,', yours ')..C(bt()+aP(d)/2+aY())..'.',246,444,25,3)+8
if G<100 then
a.btn(8,e,464,56,b(false,'Push his people out'),function()n.fight(1)end)a.btn(8,e+62,464,56,b(false,'Agree on a division'),function()n.fight(2)end)a.btn(8,e+124,464,56,b(false,'Remove the boss...'),function()a.confirm(b(false,'Go for a killing?'),b(false,'You may die yourself. The police will search, and at night there will be dreams.'),function()n.fight(3)end,b(false,'Go'))end)
end
e=e+(G<100 and 190 or 6)a.btn(8,e,464,56,b(false,'Police chief: ')..(h.cop[g]and b(false,'on your side')or a.Power.knownChief(g)==false and b(false,'honest')or b(false,'have a talk')),n.bribe)e=e+70
for m,w in pairs(h.turf)do if e<650 then a.text(16,e,u.title(u.Cities()[m])..': '..w..b(false,' of 100 · income ')..a.dollars(n.income(m)),448,18);e=e+25 end end
if e<640 then a.wrap(b(false,'Three towns, and they will call you king of the streets.'),e+4,444,22)end
end
a.bottom(a.back)end
z.reg('street',{wire=db,reset=function()h=au()end,day_step=bY,week_end=aT,
extra=function()return h end,setExtra=function(p)h=au();for c,G in pairs(p)do h[c]=G end end,deal_cards=function(av)av[#av+1]={b(false,'The street: ')..n.title(),function()if h.h then a.screen='burgle'else a.open('street',1)end end}end,screens={street=aL,mug=da},
})
end
do
local a=z.V
local X,V,H,C,M,dI=z.math.fl,z.math.min,z.math.max,z.math.round,z.math.clamp,z.math.abs
local b,ab=a.L,a.roll
local u,aU,U,S,aA,R,an=a.World,a.Civic,a.Hero,a.Scene,a.Week,a.Odds,a.Hands
local Y,bR,bx,y=an.G,an.act,an.finish,S.dice
local function F(G)return b(G[1],G[2])end
local function E()return a.elapsed or 0 end
local n={}a.Gigs=n
local h={day=-1,n=0}function n.get()return h end
local function dc(j)return R.has('eye')or R.s(6)>=j end
local cp={{false,'reads the paper'},{false,'looks at the tram'},{false,'adjusts the hat'},{false,'looks at you'}}
Y.purse={name={false,'Someone else\'s pocket'}}function Y.purse.new(m,aN)local j=3+(aN>=2 and 1 or 0)+(aN>=3 and y(2)-1 or 0)m.p={};for c=1,j do m.p[c]=y(3)end;m.p[y(j)]=4;if j>=5 then local c=y(j);m.p[c]=4 end
m.need,m.got,m.al,m.i,m.left,m.h,m.who=3+(aN>=2 and 1 or 0),0,0,y(j),12+(R.has('pick')and 2 or 0),{},y(9999)
m.h[1]=m.p[m.i]end
local function cA(m)m.i=m.i%#m.p+1;m.left=m.left-1;m.h[#m.h+1]=m.p[m.i];if#m.h>8 then table.remove(m.h,1)end
if m.left<=0 and m.got<m.need then m.quit=1;bx(0,b(false,'The tram came and took the purse away together with its owner.'))end end
function Y.purse.draw(m,e)local cB=m.p[m.i]a.card(8,e,180,196);a.Face.who(16,e+10,1.55,{name='m'..m.who,cid=1,fem=false,age=25+m.who%45},m.al>=50 and 2 or nil)local aj,ay,am=250,e+92,C(54*m.got/m.need)for c=0,2 do a.box(aj+40+c,ay-am-16+c,100-c*2,80-c*2)end
a.ink(aj+82,ay-am-4,16,10);a.cut(aj+86,ay-am-1,8,4)a.cut(aj,ay,190,100);for c=0,1 do a.box(aj+c,ay+c,188-c*2,100-c*2)end
for c=0,15 do a.ink(aj+8+c*11,ay+8,6,2)end;for c=0,7 do a.ink(aj+8,ay+14+c*11,2,6);a.ink(aj+178,ay+14+c*11,2,6)end
for c=0,8 do a.line(aj+24+c*16,ay+92,aj+34+c*16,ay+78)end
e=e+208
a.bold(16,e,b(false,'Now he ')..F(cp[cB]),448,23)local s={};for c=1,#m.h do s[c]=F(({{false,'paper'},{false,'tram'},{false,'hat'},{false,'YOU'}})[m.h[c]])end
a.wrap(b(false,'So far: ')..table.concat(s,', ')..'.',e+32,444,22,2)
if dc(7)then a.text(16,e+80,b(false,'Your eye tells you: next he ')..F(cp[m.p[m.i%#m.p+1]])..'.',448,17)end
a.bar(e+106,b(false,'Suspicion'),m.al,100)a.text(16,e+134,b(false,'Moves until the tram: ')..m.left..b(false,' · pulled out ')..m.got..'/'..m.need,448,18)
e=e+168
a.btn(8,e,228,70,b(false,'Pull'),bR(function()if cB==4 then m.al=m.al+H(18,62-R.s(3)*4-(R.has('soft')and 10 or 0))else m.al=m.al+3 end
m.got=m.got+1
if m.al>=100 then bx(0,b(false,'A hand covered yours. "Can I help you?" It became very quiet around.'));return end
if m.got>=m.need then bx(m.al<15 and 3 or m.al<55 and 2 or 1,b(false,'The purse changed its owner. The passer-by thanked you for making room.'));return end
cA(m)end))a.btn(244,e,228,70,b(false,'Watch'),bR(function()m.al=H(0,m.al-8);cA(m)end))
a.btn(8,e+76,464,56,b(false,'Walk away empty-handed'),bR(function()m.quit=1;bx(0,b(false,'You changed your mind. That is a craft too.'))end))end
Y.load={name={false,'Loading'}}local a5={
{'fair_till',{false,'Behind a stall at the fair'},{false,'The stallholder left you the till for an hour. A long hour.'},'till',150,12,0.8,9,{5,10}},{'fair_load',{false,'Put up tents at the fair'},{false,'Poles, ropes and an elephant that helps the wrong way.'},'load',180,22,1,21,{5,10}},
{'till',{false,'Stand in for the cashier'},{false,'The cashier is having a baby. His wife is, but he cannot work either.'},'till',180,12,0.9,9},{'cart',{false,'Load a trailer'},{false,'The owner is in a hurry, the driver is at lunch.'},'load',150,22,0.9,21},
{'feast',{false,'Wait at a wedding'},{false,'Forty guests, three waiters and a toastmaster who takes you for a nephew.'},'order',210,16,1,20},{'books',{false,'Check a shopkeeper\'s books'},{false,'The shopkeeper suspects the cat of cheating him. The cat is calm.'},'ledger',120,8,1,11},
{'key',{false,'Open a lock for a widow'},{false,'Her husband\'s chest. The key went with him.'},'lock',90,8,0.9,3},{'lost',{false,'Find a lost thing'},{false,'A wedding ring is somewhere in the garden. So was the groom, but he has been found.'},'seek',120,14,0.8,8},
{'mow',{false,'Mow a meadow'},{false,'The meadow is large, the dew is short.'},'field',180,22,0.9,8,{6,9}},{'fence',{false,'Settle a quarrel'},{false,'Four people tell different stories about a goose. The goose is silent.'},'truth',120,8,0.8,14},
{'pipe',{false,'Mend pipes in a cellar'},{false,'The cellar is ankle-deep. The owner has begun to fish there.'},'pipes',150,16,1.1,18},{'snow',{false,'Deliver firewood'},{false,'The stoves are hungry, the trailer is narrow.'},'load',180,22,1,10,{11,3}},
{'cheat',{false,'A till with a secret'},{false,'"Count fast, give change slowly, we split the difference." The owner winks with both eyes.'},'till',150,12,2.2,9,nil,{{false,'Cheating customers'},16,14,7}},
{'cook',{false,'Correct someone\'s books'},{false,'The book must show less than there was. The tax inspector comes tomorrow.'},'ledger',120,8,2.6,11,nil,{{false,'Forging papers'},18,30,10}},
{'safe',{false,'Open an office safe'},{false,'"The safe is mine. Almost. So is the office."'},'lock',120,12,3,3,nil,{{false,'Breaking in'},22,40,14}},{'night',{false,'Night loading without papers'},{false,'The crates are warm and they tick. "Clocks," says the man in the cap.'},'load',180,24,2.4,19,nil,{{false,'Smuggling'},18,30,12}},
}n.JOB=a5
local function bU(t)for P,I in ipairs(a5)do if I[1]==t then return I end end end
function n.pay(g,I)return H(2,C((aU.meanWeeklyWage(u.Cities()[g])or 20)/5*I[7]))end
function n.offers(g)local ae,cU,ap={},{},a.current()for c=1,24 do
local W=ab(g*37+c,981+E(),#a5);local I=a5[W];local f=I[9]local bX=#ae==3
if not cU[W]and a.year>=(I[12]or 0)and(not f or f[1]<=f[2]and ap>=f[1]and ap<=f[2]or f[1]>f[2]and(ap>=f[1]or ap<=f[2]))and(I[10]~=nil)==bX then cU[W]=true;ae[#ae+1]=I;if#ae==4 then break end end
end
if#ae<4 then for P,I in ipairs(a5)do if I[10]and ab(g+E(),985,4)==1 then ae[#ae+1]=I;break end end end
return ae
end
function n.take(t)local d,g,I=a.person,u.S(a.hero),bU(t)if not g or not I then return false end
if h.day==E()then a.err=b(false,'One odd job a day. Tomorrow the board is new.');return false end
if d.energy<I[6]+6 then a.err=b(false,'Not enough energy. Get some sleep.');return false end
if an.cur and not an.cur.stars then a.screen='hands';return false end
if not aA.spend(I[5])then return false end
return z.tx(function()h.day=E();d.energy=d.energy-I[6];d.satiety=H(0,d.satiety-5)
local aN=U.craftLevel(d,I[8])>=45 and 3 or U.craftLevel(d,I[8])>=15 and 2 or 1
return an.gig(I[4],{id=t,c=g,lv=aN,dark=I[10]and 1 or nil,back='gigs'})end)end
n.ENDS,n.NAMES={},{}z.mods.street.wire()function n.title(m)local I=bU(m.gig.id);return I and F(I[2])or n.NAMES[m.gig.id]and F(n.NAMES[m.gig.id])or nil end
function n.done(m,af)local i,d=m.gig,a.person
if n.ENDS[i.id]then return n.ENDS[i.id](m,af,i)or''end
local I=bU(i.id);if not I then return''end
h.n=h.n+1
local j=C(n.pay(i.c,I)*({0.25,0.75,1,1.35})[af+1]*(R.has('deft')and 1.25 or 1))if m.quit then j=0 end
d.cash=d.cash+j
local l=j>0 and b(false,'Paid ')..a.dollars(j)..'. 'or b(false,'Not paid. ')local am=({0,1,2,3})[af+1];if am>0 then U.gainCraft(d,I[8],am);l=l..U.craftName(I[8])..' +'..am..'. 'end
if af==3 then d.mood=V(100,(d.mood or 60)+6);if not I[10]then a.Politics.addFame(i.c,2);l=l..b(false,'People talk of you. ')end end
if I[10]then
local v=I[10];a.Street.name(1)local dr=R.caught(i.c,v[2]+(af==0 and 14 or af==3 and-8 or 0))if R.hit(dr)then a.EduLaw.openCase(i.c,F(v[1]),v[3],v[4],4);a.Politics.addFame(i.c,-6);l=l..b(false,'In the evening a policeman came. There will be a trial.')else l=l..b(false,'Nobody saw a thing.')end
end
a.log(b(false,'Odd job'),F(I[2])..(j>0 and': '..a.dollars(j)or'')..'.')return l
end
function n.leave(i)if an.kept then an.cur=an.kept;an.kept=nil end;a.screen=i.back or(u.S(a.hero)and'place'or'map');if a.screen=='street'then a.filter=1 end end
local cn={till={false,'change'},load={false,'loading'},order={false,'memory'},ledger={false,'mistakes in papers'},lock={false,'a lock'},seek={false,'a search'},field={false,'a path without repeats'},truth={false,'who lies'},pipes={false,'pipes'}}
n.GAME=cn
local function aL()local g=u.S(a.hero);local s=g and u.Cities()[g]if not s or s.ghost then a.screen='map';return end
a.header(b(false,'Odd jobs'),u.title(s)..b(false,' · the board changes every day'))local e=a.wrap(h.day==E()and b(false,'You have done your share today. New papers tomorrow.')or b(false,'The better you play, the better the pay. One job a day.'),72,444,22,2)+8
for P,I in ipairs(n.offers(g))do
a.card(8,e,464,114,function()n.take(I[1])end)a.bold(20,e+8,F(I[2]),330,20);a.bold(352,e+8,b(false,'up to ')..a.dollars(C(n.pay(g,I)*1.35)),112,19)a.wrapAt(F(I[3]),20,e+36,436,21,2)local J=I[5]/60;a.text(20,e+88,(J%1==0 and X(J)or X(J)..(a.ru and',5'or'.5'))..b(false,' h · energy -')..I[6]..' · '..F(cn[I[4]])..(I[10]and b(false,' · caught: ')..R.caught(g,I[10][2])..'%'or''),440,16)
e=e+119
end
a.btn(8,622,464,56,b(false,'Seasonal work'),a.go('season_work'))a.bottom(a.go('go_walk'))end
local function bY()local m=an.cur;if m and m.gig and not m.stars and E()>=(m.day or 0)+1 then m.quit=1;an.finish(0,b(false,'Time ran out and the job fell apart by itself.'));an.cur=nil end end
local function aT(d,a2)local g=u.S(a.hero);local s=g and u.Cities()[g]if not d.alive or not s or s.ghost or a.jailed and a.jailed()or a.noEvents then return end
if not a.Jobs.current and d.cash<6 and d.health>15 then
local j=H(5,C((aU.meanWeeklyWage(s)or 20)*(0.3+R.s(1)*0.02)))
d.cash=d.cash+j;d.energy=H(10,d.energy-12)if E()>=(h.poor or 0)then h.poor=E()+28;a.log(b(false,'Day labour'),b(false,'No money left. You unloaded wagons for ')..a.dollars(j)..b(false,' a week. Enough for bread, not for dreams.'))end
end
if d.cash<12 and d.health<45 and E()>=(h.bed or 0)then
h.bed=E()+35;d.illness=H(0,(d.illness or 0)-2);U.heal(d,22)a.log(b(false,'The charity ward'),b(false,'The neighbours took you to the free ward. They cure with hot water and strictness.'))
end
end
z.reg('gigs',{week_end=aT,reset=function()h={day=-1,n=0}end,day_step=bY,extra=function()return h end,setExtra=function(p)h={day=-1,n=0};for c,G in pairs(p or{})do h[c]=G end end,deal_cards=function(av)local g=u.S(a.hero);if g and not u.Cities()[g].ghost then av[#av+1]={b(false,'Odd jobs: today\'s board'),a.go('gigs')}end end,
screens={gigs=aL},})
end
do
local a=z.V
local X,V,H,C,M=z.math.fl,z.math.min,z.math.max,z.math.round,z.math.clamp
local b,ab=a.L,a.roll
local u,U,S,aA,R=a.World,a.Hero,a.Scene,a.Week,a.Odds
local y=S.dice
local function F(G)return b(G[1],G[2])end
local function E()return a.elapsed or 0 end
local n={}a.Ring=n
local h
local function au()return{w=0,l=0,r={0,0,0},last=-9,ch={},won=0}end
h=au()function n.get()return h end
local ar={{{false,'Boxing'},{false,'Gloves, a referee and a gong. The quick do well.'},{0.9,0.9,1.2},2,0.7,1},
{{false,'Wrestling'},{false,'A mat, holds and fair rules. The strong do well.'},{1.4,1,0.6},1,0.5,0.8},{{false,'Cellar fights'},{false,'No rules and no doctor. Triple pay, police behind the door.'},{1.1,1,0.9},1,1.3,3},
}n.KIND=ar
local bL={{{false,'A student in glasses'},{false,'took off his glasses and cannot see you'}},{{false,'Savva the Baker'},{false,'kneads whatever comes to hand'}},{{false,'Lynx the Postman'},{false,'every dog of the district cheers for him'}},
{{false,'Tikhon the Docker'},{false,'silent, because he counts the blows'}},{{false,'Millstone the Miller'},{false,'deaf in both ears, cannot hear the gong'}},{{false,'Anchor the Sailor'},{false,'sways even on dry land'}},
{{false,'Gromov the Smith'},{false,'shakes hands so that fingers are found later'}},{{false,'Boulder the Butcher'},{false,'apologises before the fight'}},{{false,'Iron Mark the Champion'},{false,'lost once, to a clock'}},
}local cq={{{false,'Quick blow'},{false,'Heavy blow'},{false,'Cover'},{false,'Dodge'}},{{false,'Hold'},{false,'Throw'},{false,'Stand firm'},{false,'Twist out'}}}local c3={{false,'leans forward on his toes'},{false,'draws his shoulder far back'},{false,'tucks in his elbows and his head'},{false,'sways and watches your hands'}}
local function cc(o)return o.k==2 and cq[2]or cq[1]end
function n.foe(ai)local j=V(9,h.r[ai]+1);return j,bL[j],2+j*1.05+(ai==3 and 0.5 or 0)end
function n.prize(g,ai)local j=n.foe(ai);local dF=a.Civic.meanWeeklyWage(u.Cities()[g])or 20;return H(3,C(dF/5*(0.8+j*0.45)*ar[ai][6]*(0.8+R.s(5)*0.04)))end
function n.can(ai)local d,g=a.person,u.S(a.hero);local s=g and u.Cities()[g]if not s or s.ghost then return false,b(false,'There is nobody to fight here.')end
if s.class<ar[ai][4]then return false,b(false,'This town has no ring.')end
if E()-h.last<5 then return false,b(false,'The bruises are still there. Days to the next fight: ').. 5-(E()-h.last)..'.'end
if a.Maim and a.Maim.any(d)then return false,b(false,'The doctor at the door shook your shoulder: no ring for you.')end
if d.inj then return false,b(false,'They will not let you in with an injury.')end
if d.health<45 then return false,b(false,'The doctor at the door shakes his head: health below 45.')end
if d.energy<35 then return false,b(false,'You need at least 35 energy.')end
return true
end
function n.start(ai,bj)local aa,f=n.can(ai);local d,g=a.person,u.S(a.hero)if not aa then a.err=f;return false end
bj=bj or 0
if d.cash<bj then a.err=b(false,'Not enough for the stake.');return false end
if not aA.spend(120)then return false end
return z.tx(function()local j,aH,b9=n.foe(ai)local aK=U.craftLevel(d,24)d.cash=d.cash-bj;d.energy=d.energy-22;h.last=E()h.f={k=ai,c=g,n=j,lv=b9,st=bj,pay=n.prize(g,ai),rd=1,ex=1,hp=60+R.s(2)*5+R.s(1)*2,br=50+R.s(2)*6,ehp=C(60+b9*7),ebr=C(50+b9*6),pt=0,ept=0,cr=aK,
say=F(aH[1])..b(false,': ')..F(aH[2])..'.'}h.f.mh,h.f.mb,h.f.meh,h.f.meb=h.f.hp,h.f.br,h.f.ehp,h.f.ebr
n.think();a.screen='fight';return true
end)end
function n.think()local o=h.f
local bk=o.ebr<25
o.m=bk and({3,3,1,4})[y(4)]or({1,1,2,2,2,3,4,o.ehp<o.meh*0.4 and 3 or 1})[y(8)]
o.tl=y(100)<=M(44+R.s(6)*5+(R.has('eye')and 12 or 0)-o.n*2,40,96)and o.m or y(4)end
local c1={{{0.7,0.7},{0.9,0.6},{0.2,0},{0.8,0.1}},{{0.7,0.9},{1.1,1.1},{0.5,0},{0.1,0.7}},{{0,0.2},{0.2,0.4},{0,0},{0,0}},{{0.2,0.7},{1,0.1},{0.1,0},{0,0}},
}local ck={7,13,-9,5}function n.act(f)local o,d=h.f,a.person
if not o or o.over then return false end
return z.tx(function()local T=ar[o.k][3]local c=c1[f][o.m]local q,x=c[1],c[2]if f==4 and R.has('duck')and o.m~=4 then x=x*0.4;q=q+0.15 end
local as=(R.s(1)*T[1]+R.s(3)*T[3]+R.s(2)*0.3*T[2])*0.95+o.cr/14+3
local b1=o.lv*2.15+4
if o.br<15 then as=as*0.6 end;if o.ebr<15 then b1=b1*0.6 end
if R.has('fist')then as=as*1.25 end
q,x=C(q*as*(80+y(40))/100),C(x*b1*(80+y(40))/100*(1-(R.s(3)-5)*0.03))o.ehp,o.hp=H(0,o.ehp-q),H(0,o.hp-x);o.pt,o.ept=o.pt+q,o.ept+x
o.br=M(o.br-ck[f],0,o.mb);o.ebr=M(o.ebr-ck[o.m],0,o.meb)local dk=a.lower(F(cc(o)[o.m]))o.say=b(false,'You: ')..a.lower(F(cc(o)[f]))..b(false,'. He: ')..dk..'. '..(q>0 and x>0 and b(false,'Both got it: he lost ')..q..b(false,', you ')..x..'.'or q>0 and b(false,'A hit! He lost ')..q..'.'or x>0 and b(false,'You took ')..x..'.'or b(false,'The public wants its money back.'))
if o.ehp<=0 then return n.over(true,true)elseif o.hp<=0 then return n.over(false,true)end
o.ex=o.ex+1
if o.ex>5 then o.ex=1;o.rd=o.rd+1;o.br=V(o.mb,o.br+18+R.s(2)*2);o.ebr=V(o.meb,o.ebr+24);o.hp=V(o.mh,o.hp+R.s(2))if o.rd>3 then return n.over(o.pt>o.ept,false)end
o.say=o.say..b(false,' The gong. Round ')..o.rd..'.'end
n.think();return true
end)end
function n.yield()if not h.f or h.f.over then return false end;return z.tx(function()return n.over(false,false)end)end
function n.over(aq,b5)local o,d=h.f,a.person
local l
o.over,o.win=true,aq
a.Politics.addFame(o.c,o.k<3 and(aq and 3 or 1)or 0)U.gainCraft(d,24,aq and 3 or 1);R.grow(o.k==2 and 1 or 3,8);R.grow(2,6);R.xp(aq and 8+o.n*4 or 5)local b2=C((1-o.hp/o.mh)*26*ar[o.k][5]*(R.has('nine')and 0.7 or 1))d.health=H(6,d.health-b2)
if aq then
h.w=h.w+1;h.r[o.k]=V(9,h.r[o.k]+1);local j=o.pay+o.st*2;d.cash=d.cash+j;h.won=h.won+j
d.mood=V(100,(d.mood or 60)+12)l=(b5 and b(false,'He lies there counting the lamps. ')or b(false,'The referee raised your hand. '))..b(false,'Yours: ')..a.dollars(j)..'.'
if o.n==9 and not h.ch[o.k]then h.ch[o.k]=true;if a.Past then a.Past.add((o.k==3 and b(false,'First in the cellars of the land: ')or b(false,'Champion of the country: '))..a.lower(F(ar[o.k][1]))..'.',true)end;l=l..b(false,' You are the champion!')end
else
h.l=h.l+1;if h.r[o.k]>0 and y(2)==1 then h.r[o.k]=h.r[o.k]-1 end
local j=o.k<3 and C(o.pay*0.3)or 0;d.cash=d.cash+j
l=(b5 and b(false,'The ceiling was closer than you thought. ')or b(false,'The referee raised the other hand. '))..(j>0 and b(false,'For courage ')..a.dollars(j)..'.'or'')
if b5 and y(100)<=20+o.n*3+(o.k==3 and 20 or 0)-(R.has('nine')and 15 or 0)and a.Body then local f=a.Body.hurt(d,({'ribs','head','arm'})[y(3)],b(false,'The fight ended before the blow did.'));if f then l=l..' '..f end end
end
if b2>0 then l=l..b(false,' Health -')..b2..'.'end
if o.k==3 then
if a.Street then a.Street.name(aq and 2 or 1)end
if R.hit(X(R.caught(o.c,8)/2))then a.EduLaw.openCase(o.c,b(false,'Illegal fights'),C(20+o.pay),8,5);l=l..b(false,' A raid! Everyone was written down, there will be a trial.')end
end
a.log(F(ar[o.k][1]),F(bL[o.n][1])..': '..(aq and b(false,'a win')or b(false,'a loss'))..'.')o.say=l
return true
end
S.add({ring_fix={t={false,'An offer before the fight'},x={false,'He smells of cigars and other people\'s money. "On Saturday you go down in the second round. Here is {n}. If you do not, you go down on Sunday."'},o={
{{false,'Take it and go down'},function(d,q)d.cash=d.cash+q.m;h.l=h.l+1;h.last=E();for c=1,3 do h.r[c]=H(0,h.r[c]-1)end;a.Politics.addFame(u.S(a.hero),-6);d.mood=H(0,(d.mood or 60)-12);return b(false,'You fell beautifully. A boy in the gallery cried; he had bet a nickel on you.')end},
{{false,'Refuse'},function(d)a.Politics.addFame(u.S(a.hero),4);if R.hit(R.prey()/3)then d.health=H(8,d.health-16);return b(false,'On Sunday three of them met you. But on Saturday you won.')end;return b(false,'He shrugged and put his money on you.')end},
{{false,'Take the money and win'},function(d,q)if R.hit((R.fight(38)))then d.cash=d.cash+q.m*2;h.w=h.w+1;h.last=E();if a.Street then a.Street.get().vend=E()+4+y(8)end;return b(false,'You won and were paid twice. At night somebody was silent under your windows for a long time.')end;d.health=H(8,d.health-18);h.l=h.l+1;h.last=E();return b(false,'You were beaten fairly, which hurts the most.')end}}}})
local function aT(d)if not d.alive or a.noEvents or S.q[1]or h.w<3 or E()-h.last>40 or not u.S(a.hero)then return end
if y(9)==1 then local j=15+h.w*4;S.push('ring_fix',{n=a.dollars(j),m=j})end
end
local cX={{10,2,40,6,70,-6,2,12,26,10},{10,0,44,-6,84,-20,0,12,24,8},{12,4,34,16,28,-18,4,10,38,-4},{8,4,26,20,36,0,-6,12,16,14}}
local bw={}local function de(p,e,v,aQ,br,bE)local a={ink=function(q,x,T,J)bE(q,x,T,J,1)end,cut=function(q,x,T,J)bE(q,x,T,J,0)end}local B=aQ==4 and-16 or aQ==2 and 10 or aQ==3 and-4 or 0
local ad=cX[aQ]local function ak(aG,bI,cx,dw,cD)
local bi={}local function cz(w)if cD==1 then a.ink(w[1],e+w[3],w[2],w[4])else a.cut(w[1],e+w[3],w[2],w[4])end end
local aM,cP={},{}for c=1,#aG do
local w=aG[c];local q,x={},{};aM[c],cP[c]=q,x
for j=0,8 do
local s=j/8;local bW=w[2]+(w[5]-w[2])*s;local bh=w[3]+(w[6]-w[3])*s+dw;local bv=w[1]+(w[4]-w[1])*s
if bh>0 then
for D=H(bI,bI+2*X((bW-bh-bI)/2)),V(cx,X(bW+bh)),2 do
local J=D-bW;local T=bh*bh-J*J
if T>0 then T=T^0.5;if not q[D]or bv-T<q[D]then q[D]=bv-T end;if not x[D]or bv+T>x[D]then x[D]=bv+T end end
end
end
end
end
z.V.pause(12)for D=bI,cx,2 do
local l={}
for c=1,#aG do local q=aM[c][D];if q then
local j=#l+1;while j>1 and l[j-1][1]>q do l[j]=l[j-1];j=j-1 end
l[j]={q,cP[c][D]}end end
local j,W=1,0
while j<=#l do
local q,x=l[j][1],l[j][2]while l[j+1]and l[j+1][1]<=x do j=j+1;x=H(x,l[j][2])end
j=j+1
local aj,T=C(v>0 and p+q or p-x),H(1,C(x-q))
W=W+1
if cD<3 then
local w=bi[W]if w and w[3]+w[4]==D and math.abs(w[1]-aj)<=1 and math.abs(w[2]-T)<=2 and w[4]<8 then w[4]=w[4]+2
else if w then cz(w)end;bi[W]={aj,T,D,2}end
elseif D%6==0 then local Z=H(2,C(T*0.42));a.ink(v>0 and aj or aj+T-Z,e+D,Z,1)end
end
end
for P,w in pairs(bi)do cz(w)end
end
local bb={{-6,58,13,-24,98,8},{-24,96,9,-32,136,5},{-32,138,5,-16,140,4},{8,58,14,26,94,9},{26,94,9,20,136,5},{20,138,5,38,140,4},{0,56,16,B*0.5,30,15},{B*0.5,30,15,B,6,18},{B-8,2,9,B+12,2,9},{B+2,-6,8,B*1.2+6,-20,7},{B*1.3+7,-32,15,B*1.3+11,-22,10},{B*1.3+21,-27,3,B*1.3+24,-24,3}}
local bp={{ad[7]+B,ad[8],9,ad[9]+B-4,ad[10],7},{ad[9]+B,ad[10],11,ad[9]+B+4,ad[10],11}}local a8={{ad[1]+B,ad[2],10,ad[3]+B,ad[4],7},{ad[3]+B,ad[4],7,ad[5],ad[6],6},{ad[5],ad[6],12,ad[5]+5,ad[6],11}}if br then
ak(bp,-20,30,2,2);ak(bp,-20,30,0,1)ak(bb,-50,144,2,2);ak(bb,-50,144,0,1)
ak(a8,-36,32,3,2);ak(a8,-36,32,0,1)for c=0,5 do a.cut(p+(B*0.6-14+c)*v-(v<0 and 10 or 0),e+12+c*5,10,1)end
a.cut(p-16,e+48,32,3);a.cut(p+14*v-1,e+54,3,18);for c=0,3 do a.cut(p+17*v-(v<0 and 6 or 0),e+74+c*5,6,1)end
a.cut(p+C(B*1.3+15)*v-2,e-32,4,2)
for c=0,3 do a.cut(C(p+(ad[5]+2)*v)-4,C(e+ad[6]-7+c*2),7-c,1)end
else
ak(bp,-20,30,2,1);ak(bp,-20,30,0,2)ak(bb,-50,144,2,1);ak(bb,-50,144,0,2);ak(bb,-14,138,-1,3)a.ink(p-15,e+50,30,22)a.ink(p+C(B*1.3+15)*v-2,e-33,4,3)
local cE=p+C(B*1.3+4)*v;for c=0,11 do local T=X((225-(14-c*2)^2)^0.5);local Z=c<4 and T*2-c*2 or 12-c;a.ink(v>0 and cE+2-T or cE-2+T-Z,e-46+c*2,Z,2)end
ak(a8,-36,32,2,1);ak(a8,-36,32,0,2);ak(a8,-36,32,-1,3)end
end
local function cw(p,e,v,aQ,br)
local a1=aQ+(br and 10 or 0)+(v>0 and 100 or 0)local d=bw[a1]if not d then
d={};local j=0
de(p,e,v,aQ,br,function(q,x,T,J,m)d[j+1],d[j+2],d[j+3],d[j+4],d[j+5]=q,x,T,J,m;j=j+5 end)bw[a1]=d
end
if a.dry then return end
for c=1,#d,5 do if d[c+4]==1 then a.ink(d[c],d[c+1],d[c+2],d[c+3])else a.cut(d[c],d[c+1],d[c+2],d[c+3])end end
end
local function dd()local o=h.f
if not o then a.screen='ring';return end
if not o.over and a.Rules.gate('fight')then return end
local aH=bL[o.n]a.header(F(ar[o.k][1]),o.over and(o.win and b(false,'a win')or b(false,'a loss'))or b(false,'round ')..o.rd..b(false,' of 3 · exchange ')..o.ex..b(false,' of 5'))
a.bold(16,66,a.person.name:match('^%S+'),220,18);a.bold(244,66,F(aH[1]),224,18)local function bq(p,e,G,f,bX)a.box(p,e,220,14);local j=C(216*G/H(1,f));if bX then a.ink(p+2,e+2,j,10)else for w=0,j-2,4 do a.ink(p+2+w,e+2,2,10)end end end
bq(16,90,o.hp,o.mh,true);bq(244,90,o.ehp,o.meh,true);bq(16,108,o.br,o.mb);bq(244,108,o.ebr,o.meb)
a.text(16,124,b(false,'strength ')..o.hp..b(false,' · breath ')..o.br,220,15);a.text(244,124,b(false,'strength ')..o.ehp..b(false,' · breath ')..o.ebr,224,15)a.Pen.hall(o.k)cw(162,248,1,o.pose or 3,true);cw(318,248,-1,o.over and 3 or o.tl,false)
if a.dry then return end
if o.over then
a.wrap(o.say,424,444,27,6)a.btn(8,610,464,70,b(false,'Leave the hall'),function()z.tx(function()h.f=nil end);a.screen='ring'end);a.backFn=function()z.tx(function()h.f=nil end);a.screen='ring'end;return
end
local e=a.wrap(o.say,418,416,22,3);a.Rules.mark('fight',440,456)a.bold(16,486,b(false,'He ')..F(c3[o.tl])..'.',448,18)for c,j in ipairs(cc(o))do a.btn(8+(c-1)%2*236,514+X((c-1)/2)*60,228,54,F(j),function()o.pose=c;n.act(c)end)end
a.btn(8,638,464,48,b(false,'Give up'),n.yield)
a.bottom(function()a.err=b(false,'One leaves the ring after the gong.')end)end
local function aL()if h.f then a.screen='fight';return end
if next(bw)then bw={}end
local g=u.S(a.hero);local s=g and u.Cities()[g]if not s or s.ghost then a.screen='map';return end
a.header(b(false,'Fights'),b(false,'wins ')..h.w..b(false,' · losses ')..h.l..(h.won>0 and b(false,' · earned ')..a.dollars(h.won)or''))a.text(16,68,b(false,'Strength ')..R.s(1)..b(false,' · endurance ')..R.s(2)..b(false,' · dexterity ')..R.s(3)..b(false,' · drill ')..U.craftLevel(a.person,24),448,17)
local e=94
for c,w in ipairs(ar)do
local j,aH,aN=n.foe(c);local aa,f=n.can(c)a.card(8,e,464,172);a.Face.who(14,e+8,0.72,{name='foe'..j..c,cid=1,fem=false,age=22+j*2,craftId=3})a.bold(104,e+8,F(w[1])..(h.ch[c]and b(false,' · champion')or b(false,' · rung ')..j..b(false,' of 9')),360,19)
a.wrapAt(F(w[2]),104,e+34,356,19,2)a.text(104,e+76,F(aH[1])..b(false,', power ')..C(aN)..b(false,' · prize ')..a.dollars(n.prize(g,c)),360,16)if aa then
a.btn(14,e+106,222,58,b(false,'Step in'),function()n.start(c,0)end)local N=H(2,X(V(a.person.cash,n.prize(g,c)*2)))
if a.person.cash>=2 then a.btn(244,e+106,222,58,b(false,'With a stake ')..a.dollars(N),function()n.start(c,N)end)end
else a.wrapAt(f,20,e+112,436,22,2)end
e=e+180
end
a.text(16,e+4,b(false,'Guess the move: a shoulder drawn back means a heavy blow.'),448,15)
a.bottom(a.back)end
z.reg('ring',{reset=function()h=au()end,week_end=aT,extra=function()return h end,setExtra=function(p)h=au();for c,G in pairs(p or{})do h[c]=G end;for c=1,3 do h.r[c]=h.r[c]or 0 end end,deal_cards=function(av)local g=u.S(a.hero);if g and not u.Cities()[g].ghost then av[#av+1]={b(false,'Boxing, wrestling, cellar fights'),a.go('ring')}end end,
screens={ring=aL,fight=dd},})
end
