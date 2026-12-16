local t=L17
do
local a=t.V
local L,H,y,B,O=t.math.fl,t.math.min,t.math.max,t.math.round,t.math.clamp
local b,K=a.L,a.Scene
local l,aD,s=a.World,a.Hero,K.dice
local function q()return a.elapsed or 0 end
local S={last={}}a.Care=S
local aM={{false,'Health'},{false,'Energy'},{false,'Food'},{false,'Nerves'}}
local function C(I)return b(I[1],I[2])end
local function bq(f,j)return B(j==1 and f.health or j==2 and f.energy or j==3 and f.satiety or f.stress or 0)end
local function cX(f,j)local I=bq(f,j);if j==4 then return I>=70 end;return I<=({35,18,25})[j]end
local function ae(a4,bM,a0,aR,ck)
return{a4,function()local f=a.person
if f.cash<a0 then a.err=b(false,'You need ')..a.dollars(a0)..'.';return end
if not a.Week.spend(bM)then return end
t.tx(function()f.cash=f.cash-a0
f.stress=O((f.stress or 0)-(aR.n or 0),0,100);f.satiety=O(f.satiety+(aR.s or 0),0,100)
f.energy=O(f.energy+(aR.e or 0),0,100);f.mood=O((f.mood or 60)+(aR.m or 0),0,100)if aR.h then aD.heal(f,aR.h)end
if ck then ck(f)end
a.err=a.err or b(false,'That helped.')end)end}end
local function aF(a4,D,dt)return{a4,function()a.open(D,dt or 1)end}end
local function bT(a4)return{a4,function()t.tx(function()a.Week.restDay()end)end}end
local function cy(j)local f,d=a.person,l.S(a.hero)local p=d and l.Cities()[d];if p and p.ghost then d,p=nil,nil end
local aj={}local function F(u)if u and#aj<7 then aj[#aj+1]=u end end
local cB=a.Week.tempo=='hard'and{b(false,'Slow down at work'),function()t.tx(function()a.Week.tempo='normal';a.weekTempo='normal'end);a.err=b(false,'You now work at a normal pace.')end}local dz=a.Jobs.current
if j==4 then
F(cB)if p then
F(ae(b(false,'Park · 1 h · nerves -10'),60,0,{n=10,m=6,s=-2}))F(ae(b(false,'Bar · 1 h 30 min, $4 · nerves -18'),90,4,{n=18,m=10,s=12}))F(ae(b(false,'Bath house · 2 h, $3 · nerves -15, energy +5'),120,3,{n=15,m=8,e=5,s=-6}))
if p.class>=2 then F(ae(b(false,'Restaurant · 1 h 30 min, $9 · nerves -14'),90,9,{n=14,m=14,s=65}))end
F(aF(b(false,'Talk to people · nerves -3'),'place',3))else F(ae(b(false,'Sit by the fire · 1 h · nerves -7'),60,0,{n=7,m=4}))end
F(bT(b(false,'A day of rest · nerves -12')))elseif j==3 then
if(f.rations or 0)>0 then F({b(false,'Eat a ration · you have ')..f.rations,function()a.UI.eatRation()end})end
if p then
F(ae(b(false,'Canteen · 45 min, $2 · food +42'),45,2,{s=42,m=5}))
if p.class>=2 then F(ae(b(false,'Restaurant · 1 h 30 min, $9 · food +65'),90,9,{s=65,m=14,n=14}))end
F(ae(b(false,'Invite yourself to dinner · 2 h · food +25'),120,0,{s=25,n=-3},function()if S.guest and q()-S.guest<6 then a.person.satiety=y(0,a.person.satiety-25);a.err=b(false,'You were fed this week already. They gave you a rusk and looked at the clock.')else a.err=b(false,'They fed you. And told you of all their ailments.')end;S.guest=q()end))
F(aF(b(false,'Buy food for the road'),'shop'))end
F(aF(b(false,'Eat more every day: the food plan'),'week_plan'))elseif j==2 then
F(cB)if f.napDay~=q()then F({b(false,'Lie down · 2 h · energy +')..(t.cfg.napEnergy or 12),function()if not a.Week.spend(120)then return end;t.tx(function()f.napDay=q();f.energy=O(f.energy+(t.cfg.napEnergy or 12),0,100)end);a.err=b(false,'Two hours passed like two minutes.')end})end
if p and S.cup~=q()then F(ae(b(false,'Strong coffee · 15 min, $1 · energy +8, nerves +4'),15,1,{e=8,n=-4},function()S.cup=q()end))end
F({b(false,'Go to bed right now'),function()a.Week.advanceTurn(1)end})
F(bT(b(false,'A day of rest, no shift')))if d and f.housing~='own'then F(aF(b(false,'Better housing: deeper sleep'),'housing'))end
else
if(f.meds or 0)>0 and(f.illness or 0)>0 then F({b(false,'Take medicine · you have ')..f.meds,function()a.UI.takeMeds()end})end
F(aF(b(false,'What hurts and how to treat it'),'body'))if p then F(aF(b(false,'See a doctor'),'clinic'))end
if p and S.walk~=q()then F(ae(b(false,'A walk in the air · 1 h · health +2'),60,0,{h=2,n=4},function()S.walk=q()end))end
F(bT(b(false,'A day in bed')))F(aF(b(false,'Eat better: the food plan'),'week_plan'))end
return aj
end
local function dx(f,j)local A,dm,cl=a.Week.shelterInfo(f)if j==4 then
local n=(f.housing=='own'or f.housing=='relatives')and 8 or f.housing=='rent'and 5 or 2
return b(false,'The higher, the worse. Above 70 crafts grow half as fast and illness comes easier. A night takes off ')..n..b(false,'; a hard pace, debts, quarrels and danger add to it.')..(f.traits and f.traits.shell and b(false,' Shell shock adds 2 a day.')or'')
elseif j==3 then return b(false,'Food is used up every day. Below 35 you sleep badly and lose health. Zero is hunger.')elseif j==2 then return b(false,'Energy comes back with sleep. You sleep like this now: ')..a.lower(tostring(dm))..(type(cl)=='number'and', +'..cl or'')..b(false,'. A shift takes 32 to 56.')end
return b(false,'Health is spent by illness, hunger, injuries and nights outdoors. It grows slowly: sleep, food, a doctor.')end
local function aq()local f=a.person
local j=O(a.filter or 4,1,4)a.header(b(false,'How to put yourself right'),C(aM[j])..': '..bq(f,j)..b(false,' of 100'))a.tabs({C(aM[1]),C(aM[2]),C(aM[3]),C(aM[4])})a.box(8,206,464,18);a.ink(10,208,L(460*O(bq(f,j),0,100)/100),14)
local o=a.wrap(dx(f,j),232,444,22,4)+8
a.bold(16,o,b(false,'What helps now:'),448,19);o=o+27
for A,P in ipairs(cy(j))do if o+48<=700 then a.btn(8,o,464,48,P[1],P[2]);o=o+53 end end
a.bottom(a.go('hero'))end
local function dg()a.screen='care';a.filter=4;aq()end
local function U(j)return{{false,'Show every way'},function()a.Scene.after=function()a.open('care',j)end;return b(false,'You took a sheet and wrote down what helps.')end}end
local function bh(j)return function(f)if s(3)>1 then return b(false,'It did not go away, but it did not get worse.')end
if j==4 then f.mood=O((f.mood or 60)-8,0,100);f.stress=H(100,f.stress+6);return b(false,'In the evening you shouted at the coat stand. It kept silent, the neighbours did not.')end
if j==1 then f.health=y(8,f.health-4);return b(false,'By evening it was worse. The body keeps a record.')end
f.health=y(8,f.health-3);return b(false,'It went dark before your eyes right on the stairs. You sat for a while and it passed.')end end
K.add({care_4={t={false,'Nerves at the limit'},x={false,'The kettle whistled and you jumped. The spoon rattles in the glass by itself. Something must be done before it does itself.'},o={
{{false,'To the bar, among people · $4'},{cash=-4,stress=-20,mood=10,satiety=8},{false,'The third toast was to silence. It was shouted.'}},{{false,'The bath house · $3'},{cash=-3,stress=-18,energy=4},{false,'You came out red, light and owing nothing to anyone.'}},
{{false,'Shrug it off'},bh(4)},U(4)}},care_3={t={false,'The stomach speaks up'},x={false,'You caught yourself reading the menu in somebody\'s window. Aloud. With feeling.'},o={
{{false,'The canteen · $2'},{cash=-2,satiety=45,mood=5},{false,'Soup, porridge, stewed fruit. Life is back in its place.'}},{{false,'Drop in on friends "for a minute"'},{satiety=26,stress=3},{false,'The minute took three plates.'}},
{{false,'Tighten the belt'},bh(3)},U(3)}},care_2={t={false,'No strength left'},x={false,'You sat down to tie a shoelace and found that twenty minutes had passed. The lace is not tied.'},o={
{{false,'Ask for leave and sleep'},{energy=34,stress=-6,trust=-2},{false,'You slept so hard that the neighbours knocked to check.'}},{{false,'Coffee, more coffee · $1'},{cash=-1,energy=14,stress=8},{false,'The hands shake, but quickly.'}},
{{false,'Bear it'},bh(2)},U(2)}},care_1={t={false,'Health is failing'},x={false,'On the second step you stopped to admire the view. There is no view on the stairs.'},o={
{{false,'A doctor at home · $8'},{cash=-8,health=12},{false,'The doctor listened, sighed and prescribed what you knew already.'}},{{false,'Two days in bed with broth'},{health=7,energy=12,mood=-3,trust=-2},{false,'A neighbour brought the broth. It cures loneliness too.'}},
{{false,'It will pass'},bh(1)},U(1)}},})local function bD(f,ag)if not f.alive or a.noEvents or a.Army and a.Army.f or not l.S(a.hero)or a.EduLaw.prisonDays>0 or K.q[1]or a.Way and a.Way.cur then return end
local p=l.city(a.hero);if not p or p.ghost then return end
for A,j in ipairs({1,4,3,2})do
if cX(f,j)and q()-(S.last[j]or-99)>=12 and q()-(S.any or-99)>=4 then
S.last[j],S.any=q(),q();K.push('care_'..j,{})if ag and not ag.stopReason then ag.stopReason=C(aM[j])..': '..bq(f,j)..'.'end
return
end
end
end
S.remedies=cy
t.reg('care',{reset=function()S.last,S.any,S.guest,S.cup,S.walk={},nil,nil,nil,nil end,day_step=bD,extra=function()return{l=S.last,a=S.any,g=S.guest}end,setExtra=function(u)S.last,S.any,S.guest=u.l or{},u.a,u.g end,screens={care=aq,nerves=dg}})
end
do
local a=t.V
local L,H,y,B,O=t.math.fl,t.math.min,t.math.max,t.math.round,t.math.clamp
local b,ah=a.L,a.roll
local l,aa,aD,K,aN,aY,al,at,ai=a.World,a.Civic,a.Hero,a.Scene,a.Story,a.Events,a.Items,a.Week,a.Past
local s=K.dice
local function C(I)return b(I[1],I[2])end
local function q()return a.elapsed or 0 end
local function ak(d)return l.title(l.Cities()[d])end
local function aw(f,a6,dq)f.mood=O((f.mood or 60)+a6,0,100);f.stress=O((f.stress or 0)+dq,0,100)end
local function aB(d,n)if a.Politics then a.Politics.addFame(d,n)end end
local T
local function bA()return{hits={},plan=nil,met={}}end
T=bA()local ax={}a.Doom=ax
function ax.hits()return T.hits end
local function aH(cp,ab,P)local aJ,c={[cp]=0},{cp};local j=1
while c[j]do local i=c[j];j=j+1
if ab(i)then return i end
if aJ[i]<(P or 1)then for E=1,6 do local r=l.near(i,E);if r and not aJ[r]then aJ[r]=aJ[i]+1;c[#c+1]=r end end end
end
end
local aL={tsunami={{false,'Tsunami'},{false,'First the sea went out and the children ran to gather fish. Then it came back higher than the roofs. The lower town of {c} is gone.'},150,0.55,45,function(w)return aH(w,function(i)return l.W(i)==0 end)end},
quake={{false,'Earthquake'},{false,'Forty seconds. First the dishes rang, then they fell silent. In {c} one wall of three still stands.'},130,0.62,40,function(w)return aH(w,function(i)return l.T(i)==3 end,2)end},
volcano={{false,'An eruption'},{false,'The mountain the tourists climbed has woken. Over {c} it has been night for three days and grey snow falls.'},170,0.5,35,function(w)return aH(w,function(i)return l.T(i)==3 end)end},
storm={{false,'Hurricane'},{false,'The wind took the roofs off {c} and put them down in the next field, almost in order.'},60,0.85,25,function()return true end},blaze={{false,'The great fire'},{false,'It began in a candle store. By morning half of {c} was gone, and the chimneys stand like a forest.'},100,0.75,30,function(A,p)return p.class>=2 end},
dam={{false,'A burst dam'},{false,'The dam above {c} did not survive the spring. The water came at night and took bridges, gardens and ground floors.'},110,0.7,35,function(w)return aH(w,function(i)return l.W(i)and l.W(i)~=0 or l.T(i)==2 end)end},
stone={{false,'A meteorite'},{false,'At noon there were two suns over {c}. One fell on the market square. Professors are coming from all over the world.'},80,0.8,20,function(w)return ah(w,771,4)==1 end},
}local cP={'tsunami','quake','volcano','storm','blaze','dam','stone'}ax.KIND=aL
local function cC(f,n)if f.energy<n+4 then a.err=b(false,'No strength left.');return false end;f.energy=f.energy-n;return true end
local cQ={{{false,'Pull people out of the rubble (30 energy)'},function(f,cj)
if not cC(f,30)then return false end
local n=1+s(4);aB(cj.cid,14);aw(f,12,8);aD.gainCraft(f,12,3)if ai then ai.add(b(false,'Disaster in ')..ak(cj.cid)..b(false,'. People you pulled from the rubble: ')..n..'.')end
a.err=b(false,'People you pulled out: ')..n..b(false,'. One asked if the table was laid.')end},{{false,'Save your own things'},function(f)T.keep=q();aw(f,-6,4);a.err=b(false,'You carried out a suitcase, a cat and somebody\'s samovar.')end},
{{false,'Leave with the refugees'},function(f)f.satiety=y(10,(f.satiety or 50)-15);aw(f,-8,6);a.err=b(false,'The road is full of carts. Choose on the map where to go.')end},
}for j,E in pairs(aL)do aY.KINDS[j]={weeks=4,care=-1,econ=-4,t=E[1],x=E[2],e={false,'The town lies in ruins for many months: half of the offices are closed, hands are needed, prices and people are angry.'},o=cQ}end
function ax.strike(bK,d)local E,p,f=aL[bK],l.Cities()[d],a.person
if not E or not p or p.ghost then return false end
local co=l.S(a.hero)==d and not(a.jailed and a.jailed())for i=#aN.mods,1,-1 do local Z=aN.mods[i];if Z.cid==d and Z.ruin then table.remove(aN.mods,i)end end
T.hits[d]={k=bK,d=q(),y=a.year,n=p.live or p.pop}aN.mods[#aN.mods+1]={cid=d,clean=-5,care=-5,safe=-3,econ=-26,left=E[3],total=E[3],ruin=1}p.basePop=p.basePop or p.pop;p.live=y(40,L((p.live or p.pop)*E[4]));p.pop=p.live;p.children,p.seniors=nil,nil
local aU=al.ownedHome[d];local bk
if aU then aU.cond=y(1,(aU.cond or 5)-3-s(4));aU.tenant=false;bk=b(false,'Your house is damaged.')end
for A,v in ipairs(a.Biz.firms)do if v.cid==d then v.cond=y(1,v.cond-4);v.stock=L(v.stock/3);v.idle=2;bk=b(false,'Your business has suffered.')end end
for A,x in ipairs(a.Know.contacts)do if x.cid==d then x.trust=O((x.trust or 20)+(co and 8 or 0),0,100)end end
aY.spawn(bK,d)a.layerKey=nil
if bk then a.log(b(false,'Losses'),ak(d)..': '..bk)end
if co then
if al.lease and al.lease.cid==d and s(2)==1 then al.lease=nil;al.syncHousing()end
local dn=a.Goods and a.Goods.has('safe')and 8 or 0
if s(100)<=E[5]-dn then f.health=y(4,f.health-14-s(16));a.Body.hurt(f,({'ribs','arm','leg','head'})[s(4)],C(E[1])..'.')end
if f.alive and s(100)<=2 then a.Body.die('luck',C(E[1])..b(false,'. The town had taken two hundred years to build.'));return true end
if ai then ai.add(C(E[1])..': '..ak(d)..b(false,'. You were there.'),true)end
end
return true
end
function ax.text(d)local w=T.hits[d]if not w or ai.ruinLevel(d)<=0 then return nil end
return C(aL[w.k][1])..', '..w.y,K.say(aL[w.k][2],{c=d})..b(false,' Before that ')..a.num(w.n)..b(false,' people lived here.')
end
local di=ai.ruinText
function ai.ruinText(d)local g,V=ax.text(d);if g then return g,V end;return di(d)end
K.add({dm_omen={thing=true,t={false,'The dogs are leaving'},x={false,'{c}, early morning. The dogs walk away down the road in silence, the cats behind them. No birds since yesterday. The old people watch and pack.'},o={
{{false,'Put money and things in a safe place'},function(f)T.keep=q();aw(f,0,6);return b(false,'The neighbours laughed. One asked if his china could go there too.')end},
{{false,'Go away for a week'},{stress=-2},{false,'Tickets are at the station, the path is on the map. Be quick.'}},{{false,'Warn the town hall'},function(f)if s(10)<=f.stats[5]then T.warn=true;aB(l.S(a.hero)or 1,8);return b(false,'They listened and opened the cellars. Just in case.')end;return b(false,'The clerk wrote down: "Dogs. Noted."')end}}},
dm_come={t={false,'The town that is not there'},x={false,'You had read about it, but the paper had no smell. {c}: a street begins and has no houses. A queue stands at the well. "Are you here to help or to look?"'},o={
{{false,'Clear the rubble · 25 energy'},function(f)if not cC(f,25)then return false end;local x=l.S(a.hero);aB(x,10);aw(f,10,0);for A,Z in ipairs(aN.mods)do if Z.cid==x and Z.ruin then Z.left=y(1,Z.left-6)end end;return b(false,'By evening a whole street was clear. Under it lay a sign: "Open".')end},
{{false,'Give money for bread · $20'},{cash=-20,fame=12,mood=10,honor=3},{false,'The bread was gone in an hour. You got a piece too.'}},{{false,'Look for things without owners'},function(f)local n=6+s(24);f.cash=f.cash+n;aw(f,-14,10);if a.Street then local D=a.Street.get();D.rep=H(100,D.rep+2)end;if s(4)==1 then a.EduLaw.openCase(l.S(a.hero),b(false,'Looting'),60,30,3);return b(false,'Found ')..a.dollars(n)..b(false,'. Then a patrol found you.')end;return b(false,'Found ')..a.dollars(n)..b(false,' in a child\'s money box.')end},
{{false,'Only walk the streets'},{mood=-8},{false,'Chalk on a wall: "We are at aunt\'s. The key is where it was."'}}}},})local dh=al.onHexEnter
function al.onHexEnter(w)dh(w)
local x=l.S(w);local c=x and T.hits[x]if c and ai.ruinLevel(x)>25 and T.met[x]~=c.d and c.d<q()then T.met[x]=c.d;if K.push('dm_come',{c=x})then T.door=true end end
end
function ax.door()if T.door then T.door=nil;return K.q[1]~=nil end end
local function c1(f)
local W=T.plan
if W then
if q()<W.d then return end
T.plan=nil
if W.c==l.S(a.hero)and T.warn then T.warn=nil;aB(W.c,15)end
local a0=f.cash
ax.strike(W.k,W.c)if f.alive and W.c==l.S(a.hero)and not(T.keep and q()-T.keep<15)then local n=H(L(a0*0.2),150);if n>0 then f.cash=f.cash-n;a.log(b(false,'Losses'),b(false,'Left under the rubble: ')..a.dollars(n))end end
return
end
if q()<60 or s(64)>1 or aY.pending then return end
local U=l.Cities()local d=s(7)==1 and l.S(a.hero)or s(#U)local p=U[d]if p.ghost or ai.ruinLevel(d)>0 then return end
local ab={}for A,j in ipairs(cP)do if aL[j][6](p.cells[1],p)then ab[#ab+1]=j end end
if#ab==0 then return end
T.plan={k=ab[s(#ab)],c=d,d=q()+7+s(7)}if d==l.S(a.hero)and s(3)>1 then K.push('dm_omen',{c=d})end
end
local J={list={},next=90}local e={}a.Great=e
local ad={rail={{false,'A railway'},90,{false,'trains to the very town'},1840},
road={{false,'A highway'},70,{false,'a highway: faster and cheaper travel'},1900},dam={{false,'A dam with a power station'},110,{false,'work and light for the land'},1890},
light={{false,'A lighthouse'},40,{false,'a safe shore and trade'},0},mast={{false,'A radio tower'},60,{false,'fame travels further'},1922},air={{false,'An airport'},100,{false,'planes to the wide world'},1925},
stat={{false,'A monument'},35,{false,'pride and visitors with cameras'},0},park={{false,'A nature reserve'},45,{false,'clean air and silence'},1880},star={{false,'An observatory'},55,{false,'scholars, schools and clear nights'},0},
}local bu={'rail','road','dam','light','mast','air','stat','park','star'}e.WORK=ad
local cL={dam={econ=14,clean=-1},light={econ=6,safe=1},mast={econ=4},air={econ=6},stat={econ=5},park={clean=3,econ=2},star={econ=4,care=1},rail={econ=8},road={econ=6}}
function e.mast()for A,k in ipairs(J.list)do if k.k=='mast'and k.e then return true end end end
local function bf(d,j)for A,k in ipairs(J.list)do if k.c==d and(not j or k.k==j)then return k end end end
e.of=bf
local function bV(d,j)local w=l.cityHex(d)if j=='rail'or j=='road'then return w end
local cD={};for A,k in ipairs(J.list)do cD[k.h]=true end
local function a1(i)if l.S(i)or l.W(i)~=nil or cD[i]then return false end;for E=1,6 do local r=l.near(i,E);if r and l.road(i,r)then return false end end;return true end
local cE={light=function(i)return aH(i,function(r)return l.W(r)==0 end)end,star=function(i)return l.T(i)>=2 end,dam=function(i)return l.T(i)>=2 or aH(i,function(r)return l.W(r)end)end,park=function(i)return l.B(i)==1 or l.T(i)==3 end,air=function(i)return l.T(i)==1 end}
return aH(w,function(i)return a1(i)and(not cE[j]or cE[j](i))end,2)end
local function bl(d,j)return l.roadPath(l.cityHex(d),j=='rail'and function(i)local x=l.S(i);return x and x~=d and l.Cities()[x].station end or function(i)local x=l.S(i);return x and x~=d and l.Cities()[x].class>=H(3,l.Cities()[d].class+1)end)end
function e.fits(d,j)local p,k=l.Cities()[d],ad[j]if p.ghost or a.year<k[4]or bf(d,j)then return false end
if j=='rail'then return not p.station and bl(d,j)~=nil end
if j=='air'then return not p.air and p.class>=2 and bV(d,j)~=nil end
if j=='road'then return bl(d,j)~=nil end
return bV(d,j)~=nil
end
local function aT(k)return ad[k.k][2]end
function e.start(d,j,a5)local k={k=j,c=d,h=bV(d,j),p=0,y=a.year,me=0,st=0,my=a5 or nil}J.list[#J.list+1]=k;a.layerKey=nil
a.log(b(false,'Great works'),C(ad[j][1])..': '..ak(d)..b(false,'. The work has begun.'))
aY.news=C(ad[j][1])..': '..ak(d)return k
end
local function ca(k)local p=l.Cities()[k.c]if k.k=='rail'then local c=bl(k.c,'rail');if k.r then c=k.r elseif c then k.r=c end;if c then l.layRail(c)end
elseif k.k=='air'then p.air,p.futureAir=true,nil
elseif k.k=='road'and not k.r then k.r=bl(k.c,'road');if k.r then l.paveRoad(k.r,4)end end
end
function e.name(k)return C(ad[k.k][1])..(k.nm and' «'..k.nm..'»'or'')end
local function c8(k)k.e=a.year;ca(k)if k.me>=25 then k.nm=a.person.name;aB(k.c,25);aw(a.person,20,-15);if ai then ai.add(b(false,'Completed: ')..C(ad[k.k][1])..', '..ak(k.c)..b(false,'. Your name is on the plaque.'))end end
a.log(b(false,'Great works'),e.name(k)..', '..ak(k.c)..b(false,': open. Now there is ')..C(ad[k.k][3])..'.')aY.news=e.name(k)..': '..ak(k.c);a.layerKey=nil;aa.refresh()if l.S(a.hero)==k.c then K.push('gw_open',{n=C(ad[k.k][1]),c=k.c})end
end
local function a7(k,n)k.p=k.p+n;if k.p>=aT(k)and not k.e then c8(k)end end
function e.give(k,n)local f=a.person
if f.cash<n then a.err=b(false,'Not enough money.');return false end
return t.tx(function()f.cash=f.cash-n;k.me=k.me+L(n/8);aB(k.c,y(1,L(n/25)));a.err=b(false,'The money went into concrete. You are in the book of donors.');a7(k,n/8);return true end)
end
function e.work(k)local f=a.person
if l.S(a.hero)~=k.c then a.err=b(false,'The site is in ')..ak(k.c)..'.';return false end
if k.day==q()then a.err=b(false,'You have worked your shift.');return false end
if f.energy<30 then a.err=b(false,'You need 30 energy.');return false end
if not at.spend(300)then return false end
return t.tx(function()k.day=q();f.energy=f.energy-26;local aV=6+l.Cities()[k.c].class;f.cash=f.cash+aV;k.me=k.me+1;aD.gainCraft(f,4,1)a.err=b(false,'A shift on the site: +')..a.dollars(aV)..'. '..C(({{false,'You laid a hundred and twelve bricks and took one out: a hedgehog slept under it.'},{false,'The foreman drew a sun instead of a signature.'},{false,'From the scaffold you can see the next town. It waves its washing.'}})[s(3)])
a7(k,1.5);if s(5)==1 then K.push('gw_'..({'find','risk','song'})[s(3)],{c=k.c,n=C(ad[k.k][1])})end
return true
end)end
e.COST=150
function e.propose(d,j)local f=a.person
local dc=a.Politics and a.Politics.mayorCid==d
if#J.list>0 then for A,k in ipairs(J.list)do if k.c==d and not k.e then a.err=b(false,'The town is already building. It cannot carry two great works at once.');return false end end end
if not dc and a.Politics and a.Politics.getFame(d)<25 then a.err=b(false,'They will listen when they know you: fame 25 is needed.');return false end
if f.cash<e.COST then a.err=b(false,'The project and the first payment: ')..a.dollars(e.COST)..'.';return false end
return t.tx(function()f.cash=f.cash-e.COST;local k=e.start(d,j,true);k.me=15;a7(k,12);aB(d,8);a.err=b(false,'The plan is accepted. You drove in the first peg.');return true end)end
local function c0()for A,k in ipairs(J.list)do if k.c==l.S(a.hero)and not k.e then return k end end end
local function aX(n)return function()local k=c0();if k then a7(k,n)end end end
K.add({gw_open={t={false,'The opening'},x={false,'A band, a ribbon, a speech of forty minutes. {n}: done. The scissors are blunt, so a goat bit through the ribbon.'},o={
{{false,'Stand in the front row'},{mood=12,fame=3},{false,'In the photograph you stand next to the goat. The goat is recognised more often.'}},{{false,'Come at night when nobody is there'},{mood=10,stress=-14},{false,'The watchman said: "I like it quiet too."'}}}},
gw_find={t={false,'Under the foundation'},x={false,'The bucket lifted a small chest. Inside is a clay bird, a thousand years old, and it whistles.'},o={{{false,'Give it to the museum'},function(f)aX(-3)();aB(l.S(a.hero)or 1,8);aw(f,10,0);return b(false,'Work stopped for a week. The bird whistles under glass if asked.')end},{{false,'Sell it to a dealer'},{cash=35,honor=-3},{false,'The dealer whistled and left faster than usual.'}},{{false,'Wall it in again, for luck'},function()aX(4)();return b(false,'Not one accident since. On windy nights the wall sings.')end}}},
gw_risk={t={false,'The deadline'},x={false,'The foreman whispers: it can be ready for the holiday if nobody waits for the concrete to set.'},o={{{false,'Wait as long as it takes'},function()aX(1)();return b(false,'The concrete set. So did the foreman\'s face, but it softened later.')end},{{false,'Be ready for the holiday'},function(f)if s(2)==1 then aX(10)();return b(false,'It held. You walked round that corner for a long time.')end;aX(-12)();f.health=y(5,f.health-10);return b(false,'The corner sank at night. Luckily at night.')end}}},
gw_song={t={false,'Lunch on the scaffold'},x={false,'Forty people sit on a beam eating onions. Somebody began to sing and the crane stopped to listen.'},o={
{{false,'Join in'},function(f)aw(f,12,-12);aX(2)();return b(false,'After lunch the work went to the beat.')end},{{false,'Tell them about the town below'},{fame=4,mood=6},{false,'They listened and pointed: "There is my house."'}}}},
})local b6={dam={{-24,-12,-14,10,14,10,24,-12},{-20,-12,20,-12},{-12,-12,-9,9},{-4,-12,-3,9},{4,-12,3,9},{12,-12,9,9},{-18,15,-9,13,0,16,9,13,18,15},{-12,20,-4,18,4,20,12,18},{-6,-12,-6,-22,6,-22,6,-12}},light={{-6,14,-4,-12,4,-12,6,14,-6,14},{-6,-12,6,-12},{-4,-12,-4,-19,0,-24,4,-19,4,-12},{-5,4,5,4},{-5,-3,5,-3},{8,-16,24,-22},{8,-14,26,-13},{-8,-16,-24,-22},{-8,-14,-26,-13},{-16,16,-8,13,8,13,16,16}},
mast={{-12,16,0,-28,12,16},{-9,6,9,6},{-6,-5,6,-5},{-12,16,9,6,-6,-5,3,-15},{12,16,-9,6,6,-5,-3,-15},{7,-30,11,-25,7,-20},{-7,-30,-11,-25,-7,-20},{12,-34,18,-25,12,-16},{-12,-34,-18,-25,-12,-16}},air={{-26,12,26,12},{-26,17,26,17},{-18,14,-10,14},{-4,14,4,14},{10,14,18,14},{-20,-4,12,-10,20,-14,16,-6,-16,0,-20,-4},{2,-8,-8,-18,-4,-19,8,-9},{0,-4,-6,6,-2,6,7,-5}},
stat={{-12,16,12,16,12,11,-12,11,-12,16},{-7,11,-7,-2,7,-2,7,11},{-3,-2,-4,-14,-1,-18,3,-15,3,-2},{3,-14,12,-24},{-4,-12,-9,-5},{-2,-18,-2,-23,2,-23,2,-18}},park={{-20,14,20,14},{-14,14,-14,2},{-20,4,-14,-14,-8,4,-20,4},{14,14,14,4},{8,6,14,-10,20,6,8,6},{-4,14,-4,4,-8,0,-9,-5},{-4,4,4,3,5,14},{4,3,7,-2,11,-3},{7,-2,5,-8}},
star={{-14,14,-14,0,14,0,14,14,-14,14},{-13,0,-11,-9,-5,-15,5,-15,11,-9,13,0},{2,-14,12,-26,16,-22,7,-12},{-3,14,-3,6,3,6,3,14},{-20,-20,-20,-14},{-23,-17,-17,-17},{22,-34,22,-28},{19,-31,25,-31}},}local b7={dam={{-24,-14,48,4},{-6,-22,12,8},{-18,-10,3,12},{15,-10,3,12}},light={{-5,-19,10,3},{-5,-3,10,7},{-3,-26,6,3}},
mast={{-3,12,6,5},{-1,-31,3,6}},air={{-6,14,12,2},{-14,-4,20,3}},stat={{-12,12,24,4},{-3,-14,6,12},{-7,-1,3,12}},park={{-15,4,3,10},{13,6,3,8},{-4,3,9,3}},star={{-14,3,5,11},{9,3,5,11},{-13,-1,26,3}},crane={{-13,-24,3,40},{-18,-27,9,5},{8,-10,9,7},{8,5,10,5}},
}local b0={{-12,16,-12,-24,18,-24},{-12,-16,-4,-24},{-18,-24,-12,-24},{12,-24,12,-10},{8,-10,16,-10,16,-4,8,-4,8,-10},{-2,16,-2,4,18,4,18,16},{-2,10,18,10},{8,4,8,16},{-20,16,22,16}}local cT={{-22,-16,-18,-24,-20,-32,-14,-40},{-14,-18,-11,-26,-13,-34},{18,-14,21,-22,18,-30,22,-38}}
function e.sign(j,u,o,aK)for A,c in ipairs(b6[j]or b0)do aK(u,o,c)end
for A,c in ipairs(b7[j]or b7.crane)do a.ink(u+c[1],o+c[2],c[3],c[4])end
end
function e.busy(i)for A,k in ipairs(J.list)do if k.h==i then return true end end end
local function dj(u,o,c)for j=1,#c-3,2 do a.line(u+c[j],o+c[j+1],u+c[j+2],o+c[j+3])end end
function e.mark(i,u,o,aK)for A,k in ipairs(J.list)do if k.h==i then
local D=not k.e and b0 or b6[k.k]if D then
local ch,ci=0,0
if k.k=='rail'or k.k=='road'then ch,ci=-30,12 else a.cut(u-24,o-20,48,38)end
e.sign(not k.e and'crane'or k.k,u+ch,o+ci,aK)end
end end
local x=l.S(i)if x and ai.ruinLevel(x)>10 then
for A,c in ipairs(cT)do aK(u,o,c)end
a.cut(u+4,o-14,13,15);aK(u,o,{3,-14,6,-9,4,-5,9,-2,8,2,17,1,15,-6,18,-10});aK(u,o,{6,2,15,-9});aK(u,o,{8,-8,14,2})end
end
function e.note(i)for A,k in ipairs(J.list)do if k.h==i and not l.S(i)then return e.name(k)..', '..ak(k.c)..'. '..(k.e and b(false,'Opened in ')..k.e..b(false,'. Gives: ')..C(ad[k.k][3])or b(false,'Under construction, ready: ')..H(99,L(k.p/aT(k)*100))..'%')..'.'end end
end
local function bb(f)if not a.noEvents and f.alive then c1(f)end
for A,k in ipairs(J.list)do if not k.e then a7(k,(0.5+l.Cities()[k.c].class*0.22)*(ai.ruinLevel(k.c)>30 and 0.3 or 1))end end
if a.noEvents or q()<J.next then return end
J.next=q()+420+s(420)
local bP=0;for A,k in ipairs(J.list)do if not k.e then bP=bP+1 end end
if bP>=3 or#J.list>=24 then return end
for A=1,12 do
local d=s(5)<=2 and l.S(a.hero)or s(#l.Cities());local j=bu[s(#bu)]if e.fits(d,j)and not(bf(d)and not bf(d).e)then e.start(d,j);return end
end
end
local function c_(p)for A,k in ipairs(J.list)do if k.c==p.id then
local M=k.e and cL[k.k]or{econ=7}p.econMod=(p.econMod or 0)+M.econ
for A,u in ipairs({'clean','care','safe'})do if M[u]and p.d[u]then p.d[u]=O(p.d[u]+M[u],1,10)end end
end end
end
local function aq()
local d,f=l.S(a.hero),a.person
if d and l.Cities()[d].ghost then d=nil end
a.header(b(false,'Great works'),b(false,'what stays on the map'))for j,k in ipairs({'dam','light','crane','mast','star','stat','park'})do e.sign(k,42+(j-1)*66,122,dj)end
a.ink(8,140,464,2)a.tabs({b(false,'Built and building'),b(false,'Propose')})if e.sel and J.list[e.sel]then
local k=J.list[e.sel]a.bold(16,212,e.name(k),448,22);a.text(16,242,ak(k.c)..(k.e and b(false,' · opened in ')..k.e or b(false,' · begun in ')..k.y),448,18)
a.bar(272,b(false,'Ready'),k.e and 100 or H(99,L(k.p/aT(k)*100)),100)local o=a.wrap(b(false,'Gives: ')..C(ad[k.k][3])..b(false,'. Your part: ')..k.me..(k.me>=25 and b(false,'. Your name will be on the plaque.')or b(false,' of 25 to have your name on the plaque.')),306,444,26)+10
if not k.e then
a.btn(8,o,464,60,b(false,'Work a shift · 5 h'),function()e.work(k)end)a.btn(8,o+68,228,60,b(false,'Give $25'),function()e.give(k,25)end);a.btn(244,o+68,228,60,b(false,'Give $100'),function()e.give(k,100)end)
end
a.btn(8,o+136,464,60,b(false,'Show on the map'),function()a.sel,a.center,a.layerKey=k.h,k.h,nil;a.screen='map'end)a.bottom(function()e.sel=nil end);return
end
if a.filter==1 then
if#J.list==0 then a.wrap(b(false,'Nobody is building anything great yet. Once in a year or two the country starts, or you may propose it yourself.'),220,444,26)end
local g,V=a.pager(620,#J.list,6)for j=g,V do local k=J.list[#J.list+1-j];local o=208+(j-g)*67
a.card(8,o,464,61,function()e.sel=#J.list+1-j end)a.bold(20,o+7,e.name(k),440,19);a.text(20,o+34,ak(k.c)..' · '..(k.e and b(false,'since ')..k.e or b(false,'ready: ')..H(99,L(k.p/aT(k)*100))..'%'),440,17)end
elseif not d then a.wrap(b(false,'You must propose it to a town and there is none here.'),220,444,26)else
local o=a.wrap(ak(d)..b(false,'. The project and the first payment cost $150, then the town builds for one to three years. Faster if you help.'),210,444,24)+6
e.c=e.c and e.c.d==q()and e.c.i==d and e.c.n==#J.list and e.c or(function()local X={};for A,j in ipairs(bu)do if e.fits(d,j)then X[#X+1]=j end end;return{d=q(),i=d,n=#J.list,l=X}end)()for A,j in ipairs(e.c.l)do if o<650 then a.btn(8,o,464,44,C(ad[j][1]),function()
a.confirm(C(ad[j][1])..'?',b(false,'The town gets: ')..C(ad[j][3])..b(false,'. Your word costs ')..a.dollars(e.COST)..'.',function()if e.propose(d,j)then e.sel=#J.list end end,b(false,'Propose'))end);o=o+49 end end
end
a.bottom(a.back)end
t.reg('great',{reset=function()T=bA();J={list={},next=90};e.sel,e.c=nil,nil end,week_end=bb,city_mod=c_,extra=function()return{q=T,g=J}end,setExtra=function(u)T=bA();for j,I in pairs(u.q or{})do T[j]=I end
J=u.g or{list={},next=q()+90};J.list=J.list or{};e.sel,e.c=nil,nil
if#l.Cities()>0 then for A,k in ipairs(J.list)do if k.e then ca(k)end end end
end,deal_cards=function(ap)ap[#ap+1]={b(false,'Great works of the land'),function()e.sel=nil;a.open('great',1)end}end,screens={great=aq},})
end
do
local a=t.V
local L,H,y,B,O=t.math.fl,t.math.min,t.math.max,t.math.round,t.math.clamp
local b=a.L
local l,aD,K=a.World,a.Hero,a.Scene
local s=K.dice
local function C(I)return b(I[1],I[2])end
local br={{false,'An octopus has three hearts and blue blood.'},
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
{false,'Smells bring back memories more strongly than pictures do.'},}local cU={{1826,'Во Франции сделали первый снимок светом. Выдержка несколько часов.','In France the first photograph was made. The exposure took hours.'},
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
}local Q={n=0}local e={}a.Facts=e
local function df()local X,a_,ba,U={},nil,nil,0
for j,p in ipairs(l.Cities())do if not p.ghost then X[#X+1]=j;U=U+p.pop;if not a_ or p.pop>l.Cities()[a_].pop then a_=j end;if not ba or p.pop<l.Cities()[ba].pop then ba=j end end end
local function bO(j)return l.title(l.Cities()[j])end
local c=s(6)if c==1 then return b(false,'The largest place on the map: ')..bO(a_)..', '..a.num(l.Cities()[a_].pop)..b(false,' people.')end
if c==2 then return bO(ba)..b(false,': only ')..a.num(l.Cities()[ba].pop)..b(false,' people live here, and everyone knows whose dog that is.')end
if c==3 then local n=l.country(a.hero);local x=0;for A,j in ipairs(n.ids)do if a.Prison.has(j)then x=x+1 end end;return b(false,'Prisons in your country: ')..x..b(false,'. Other towns send their convicts there.')end
if c==4 then return b(false,'This whole world holds ')..a.num(U)..b(false,' people. You are one of them.')end
local g=X[s(#X)];local p=l.Cities()[g]if c==5 and p.now>0 then return bO(g)..b(false,' is known for this: ')..a.lower(l.product(p,1))..'.'end
local n=0;for A in pairs(a.Doom.hits())do n=n+1 end
return n>0 and b(false,'Towns that lived through a great disaster in your time: ')..n..'.'or b(false,'Old people say the surest omens are printed in the papers, but a day later.')
end
function e.take()Q.n=Q.n%#br+1;return Q.n%4==0 and df()or C(br[(Q.n*17+(a.seed or 1))%#br+1])end
function e.line()local k=L((a.elapsed or 0)/7);if Q.w~=k or not Q.s then Q.w,Q.s=k,e.take()end;return Q.s end
local m={{{false,'A fellow traveller'},{false,'A stranger on the bench knows an odd thing: "{n}" He watches whether you believe it.'},true,
{{false,'Tell one of your own'},{mood=8,fame=1},{false,'He wrote it on his cuff.'}},{{false,'Bet $2 on it'},{cash=-2,mood=4},{false,'You went to the library. He was right.'}}},
{{false,'Somebody else\'s umbrella'},{false,'In the morning you took an umbrella in the hall. In the evening you saw it was not yours. A note in the handle: "Return it, it is used to me."'},nil,
{{false,'Return it'},{mood=8,fame=2},{false,'The owner gave you yours. It was used to you too.'}},{{false,'Keep it'},{mood=2,stress=3},{false,'It opens when it likes.'}}},
{{false,'The circus passed'},{false,'An elephant was led down the main street. It stopped at the bakery and stood until they brought a bun.'},nil,
{{false,'Buy it another · $1'},{cash=-1,mood=12},{false,'It put its trunk on your shoulder. The shoulder remembers.'}},{{false,'Go about your business'},{stress=-2},{false,'The elephant was going the same way on business.'}}},
{{false,'A bottle'},{false,'A bottle in a ditch, a map in the bottle: your town, a cross, the words "it was good here".'},nil,{{false,'Find the place'},{mood=12,energy=-10,stress=-8},{false,'A bench, a view of the river, nobody. It was good.'}},{{false,'Dig under the cross'},function(f)if s(3)==1 then f.cash=f.cash+22;return b(false,'A tin and $22. And one more map.')end;f.energy=y(0,f.energy-14);return b(false,'The worms watched with respect.')end}},
{{false,'The post office cat'},{false,'The cat lay down on your letter and will not move. The postmaster says: "He sorts. So it should not be sent."'},nil,
{{false,'Trust the cat'},{mood=7,stress=-6},{false,'A week later you were glad it was not sent.'}},{{false,'Send a telegram · $2'},{cash=-2,mood=3},{false,'The cat lay down on the operator.'}}},
{{false,'A raffle'},{false,'A drum turns in the square. First prize: a live goose. Second prize: two geese.'},nil,{{false,'A ticket for $2'},function(f)if f.cash<2 then a.err=b(false,'You have no $2.');return false end;f.cash=f.cash-2;local P=s(10);if P==1 then f.cash=f.cash+45;return b(false,'You won money, $45. The geese looked relieved.')elseif P<5 then f.rations=(f.rations or 0)+3;return b(false,'A goose. It became three dinners and a long regret.')end;return b(false,'Nothing. The goose winked.')end},{{false,'Just watch'},{mood=5},{false,'Second prize went to the man who had won the first.'}}},
{{false,'The night tuner'},{false,'At two in the night somebody tunes a piano in the empty house opposite. The same note, each time a little truer.'},nil,
{{false,'Go up to the window'},{mood=10,energy=-6},{false,'Nobody there, but the key was still going down.'}},{{false,'Listen and fall asleep'},{energy=12,stress=-10},{false,'In the morning you woke up in tune.'}}},
{{false,'The tower clock'},{false,'The tower clock struck thirteen. The town decided to call that hour a gift.'},nil,{{false,'Spend it asleep'},{energy=15},{false,'The best hour of the month.'}},{{false,'Spend it on a walk'},{mood=12,stress=-6},{false,'Everyone walked and said hello. Tomorrow they will pretend it never was.'}}},
{{false,'A photographer'},{false,'A photographer asks you to stand with a strange family: to make the number even.'},nil,{{false,'Stand with them'},{mood=9,fame=1},{false,'They sent the picture. On the back: "uncle, Peter, we think".'}},{{false,'Decline'},{stress=-1},{false,'They put a chair in your place. It came out best of all.'}}},
{{false,'A duel at chess'},{false,'An old man in the yard has waited for a rival since spring. The board is set, white to move, a nest on the rook.'},nil,
{{false,'Sit down to play'},function(f)if s(12)<=f.stats[4]then f.mood=O((f.mood or 60)+12,0,100);return b(false,'You won without moving the rook. He shook hands with you and the bird.')end;f.mood=O((f.mood or 60)+5,0,100);return b(false,'Mate. "Come in autumn, the chicks will be gone."')end},{{false,'Feed the bird'},{mood=6},{false,'The old man counted it as a move.'}}},
{{false,'A case at the station'},{false,'A porter handed you a case and ran off. Inside are forty left gloves.'},nil,{{false,'Take it to lost property'},{mood=5,fame=2},{false,'Forty right ones have lain there for three years.'}},{{false,'Sell them at the market'},{cash=11,stress=2},{false,'A one-armed man bought them without bargaining.'}}},
{{false,'A snowman'},{false,'At night a snowman appeared in the yard in your hat. The hat is on your head. Now there are two.'},'winter',{{false,'Say hello'},{mood=10},{false,'By spring he had lost weight but kept his bearing.'}},{{false,'Swap hats'},{mood=6,health=1},{false,'His hat is warmer.'}}},
{{false,'Falling stars'},{false,'August, the sky is falling. The neighbours sit on the roof and nobody says what they wished.'},'august',{{false,'Wish for money'},function(f)local n=s(12);f.cash=f.cash+n;return b(false,'In the morning an old coat gave up ')..a.dollars(n)..'.'end},{{false,'Wish for peace'},{stress=-20,mood=8},{false,'It came true at once and lasted until morning.'}}},
}for j,E in ipairs(m)do K.add({['fc_'..j]={thing=true,t=E[1],x=E[2],o={E[4],E[5]}}})end
local function bb(f)if not f.alive then return end
if a.noEvents or K.q[1]or not l.S(a.hero)or a.jailed and a.jailed()or(a.elapsed or 0)<(Q.next or 20)or a.Trip and a.Trip.away()then return end
Q.next=(a.elapsed or 0)+28+s(30)Q.seen=Q.seen or{}for A=1,8 do
local j=s(#m);local k=m[j][3];local Z=a.current()if not Q.seen[j]and(k~='winter'or(Z==12 or Z<=2)and a.heat(a.hero)<=2)and(k~='august'or Z==8)then
local n=0;Q.seen[j]=true;for A in pairs(Q.seen)do n=n+1 end;if n>=#m-2 then Q.seen={[j]=true}end
K.push('fc_'..j,{n=k==true and e.take()or nil});return
end
end
end
local function bD()if Q.y==a.year then return end
if not Q.y then Q.y=a.year;return end
if a.current()<3 then return end
Q.y=a.year
for A,o in ipairs(cU)do if o[1]==a.year then a.log(b(false,'The world'),b(o[2],o[3]));if a.Events then a.Events.news=b(o[2],o[3])end end end
end
t.reg('facts',{reset=function()Q={n=0}end,week_end=bb,day_step=bD,extra=function()return Q end,setExtra=function(u)Q=u or{};Q.n=Q.n or 0 end})
end
do
local a=t.V
local L,H,y,B,O=t.math.fl,t.math.min,t.math.max,t.math.round,t.math.clamp
local b,ah=a.L,a.roll
local l,aa,aD,K,at=a.World,a.Civic,a.Hero,a.Scene,a.Week
local s=K.dice
local function C(I)return b(I[1],I[2])end
local function q()return a.elapsed or 0 end
local m
local function aE()return{own={},ipo={}}end
m=aE()local e={}a.Stock=e
function e.get()return m end
local cH={{false,'Dawn'},{false,'Progress'},{false,'Titan'},{false,'Lind Brothers'},{false,'North'},{false,'Phoenix'},{false,'Orion'},{false,'Hope'},{false,'Granite'},{false,'Mercury'},{false,'Atlas'},{false,'Sunrise'}}
local b4={{false,'crown'},{false,'lira'},{false,'thaler'},{false,'franc'},{false,'dinar'},{false,'peso'},{false,'ducat'},{false,'mark'}}local function cc(n)return'$'..L(n/100)..'.'..string.format('%02d',n%100)end
function e.name(g)
if g.k=='co'then return'«'..C(cH[g.b])..'»'end
if g.k=='fx'then return C(b4[(g.c-1)%#b4+1])..' · '..l.title(l.Countries()[g.c])end
return g.k=='bond'and b(false,'State loan')or g.k=='fund'and b(false,'Whole market fund')or b(false,'Digital coin')
end
local function b8(g)if g.k=='co'then return l.product(l.Cities()[g.c],g.u)..', '..l.title(l.Cities()[g.c])end
return g.k=='fx'and b(false,'currency')or g.k=='bond'and b(false,'4% a year, a steady price')or g.k=='fund'and b(false,'a little of every plant')or b(false,'rests on a word of honour')
end
local function bG()if not m.a then
m.a={{k='bond',p=2500,v=2500,h={2500}}}local aJ,n={},#l.Cities()for c=1,n do local x=(ah(c,901,n)+c*7)%n+1;local p=l.Cities()[x]if#m.a<11 and not aJ[x]and not p.ghost and p.items and p.items[1]then
aJ[x]=true;local I=800+ah(x,902,40)*100
m.a[#m.a+1]={k='co',c=x,u=1,b=#m.a,p=B(I*(70+ah(x,903,70))/100),v=I,h={}}end end
if#m.a>4 then m.a[4].x=q()+250+s(300)end
end
local function bI(j)for A,g in ipairs(m.a)do if g.k==j then return true end end end
local function F(j,x,I)m.a[#m.a+1]={k=j,c=x,p=I,v=I,h={}}end
if a.year>=1971 and not bI('fx')then for x=1,H(6,#l.Countries())do F('fx',x,40+ah(x,905,30)*12)end end
if a.year>=1976 and not bI('fund')then F('fund',nil,5000)end
if a.year>=2010 and not bI('coin')then F('coin',nil,900)end
end
function e.fee()local p=l.city(a.hero)
if a.year>=1998 then return 3 elseif p and not p.ghost and p.class>=3 then return 10 elseif a.year>=1905 and p and not p.ghost then return 25 end end
local cM={{false,'won an order from the navy'},{false,'hired a night shift'},{false,'made a novelty, sold out before noon'},{false,'paid off its debts'}}
local cG={{false,'a fire in the warehouse'},{false,'the director left no address'},{false,'a whole batch was sent back'},{false,'the workers stopped the machines'}}
local function dp(f)bG()local ce=s(420)==1
local am,aQ=0,0
for A,g in ipairs(m.a)do
local bZ=g.p
if g.k=='co'then
local p=l.Cities()[g.c];local a2=aa.econState(p).id
g.v=y(60,B(g.v*(10000+({boom=g.v<20000 and 14 or 4,stable=6,stagnant=-3,decline=-25})[a2]+s(131)-66)/10000))
if a.Doom and a.Doom.hits()[g.c]and q()-a.Doom.hits()[g.c].d<7 then g.v=B(g.v*0.5);g.p=B(g.p*0.6)end
if s(60)==1 then local bX=s(2)==1;g.v=B(g.v*(bX and 1.2 or 0.8));g.p=B(g.p*(bX and 1.1 or 0.88));m.news={d=q(),s=e.name(g)..': '..C((bX and cM or cG)[s(4)])}end
if g.x then g.p=B(g.p*1.008)+1
if q()>g.x then g.p,g.v,g.x,g.dead=4,60,nil,true;m.news={d=q(),s=e.name(g)..b(false,': there was no plant. Only a gate and a sign.')}end
else g.p=g.p+B((g.v-g.p)*0.05)end
g.p=y(4,B(g.p*(970+s(59))/1000));am=am+g.p;aQ=aQ+1
elseif g.k=='fx'then g.v=O(B(g.v*(995+s(9))/1000),10,4000);if s(220)==1 then g.v=B(g.v*0.6);m.news={d=q(),s=e.name(g)..b(false,': devalued by decree, on a Friday evening.')}end;g.p=y(5,g.p+B((g.v-g.p)*0.3)+s(5)-3)
elseif g.k=='coin'then g.p=O(B(g.p*(860+s(287))/1000),20,900000)end
if ce and g.k~='bond'and g.k~='fx'then g.p=y(4,B(g.p*0.62))end
g.h[#g.h+1]=bZ;if#g.h>24 then table.remove(g.h,1)end
end
for A,g in ipairs(m.a)do if g.k=='fund'and aQ>0 then local Z=am/aQ;if m.mean then g.p=y(50,B(g.p*O(Z/m.mean,0.5,1.5)))end end end
m.mean=aQ>0 and B(am/aQ)or nil
if ce then m.news={d=q(),s=b(false,'The exchange has crashed. Brokers are counting what a pencil costs.')}end
if m.news and m.news.d==q()and next(m.own)then a.log(b(false,'Exchange'),m.news.s)end
m.q=(m.q or 0)+1
if m.q>=13 then m.q=0;local Y=0
for i,h in pairs(m.own)do local g=m.a[i];if g and h.n>0 then if g.k=='bond'then Y=Y+h.n*25 elseif g.k=='co'and not g.dead and not g.x then Y=Y+h.n*g.v*0.009 elseif g.k=='fund'then Y=Y+h.n*g.p*0.007 end end end
Y=B(Y/100);if Y>0 then f.cash=f.cash+Y;a.log(b(false,'Exchange'),b(false,'Dividends and interest: ')..a.dollars(Y)..'.')end
end
end
function e.buy(i,dd)local g,f,az=m.a[i],a.person,e.fee()if not az then a.err=b(false,'No broker can be reached from here.');return false end
local cx=g.p*(1+az/1000)local h=m.own[i]or{n=0,b=0}local n=H(L(H(dd,f.cash)*100/cx),L(800000/g.p)-h.n)
if n<1 then a.err=b(false,'Not enough for a single one, or no more are sold to you.');return false end
return t.tx(function()local x=H(f.cash,math.ceil(n*cx/100));f.cash=f.cash-x;h.n=h.n+n;h.b=h.b+x;m.own[i]=h
a.err=b(false,'Bought: ')..n..b(false,' for ')..a.dollars(x)..'.';aD.gainCraft(f,11,s(4)==1 and 1 or 0);return true
end)end
function e.sell(i,cv)local g,f,h,az=m.a[i],a.person,m.own[i],e.fee()if not az or not h or h.n<1 then a.err=b(false,'Cannot sell now.');return false end
return t.tx(function()local n=cv and y(1,L(h.n*cv))or h.n;local Y=L(n*g.p*(1-az/1000)/100);local by=B(h.b*n/h.n)f.cash=f.cash+Y;h.n=h.n-n;h.b=h.b-by;if h.n<1 then m.own[i]=nil end
a.err=b(false,'Sold for ')..a.dollars(Y)..(Y>=by and b(false,', profit ')or b(false,', loss '))..a.dollars(math.abs(Y-by))..'.';return true
end)end
function e.look(i)local g,f=m.a[i],a.person
if l.S(a.hero)~=g.c then a.err=b(false,'The plant is in ')..l.title(l.Cities()[g.c])..'.';return false end
if not at.spend(120)then return false end
return t.tx(function()g.s=q();g.r=g.x and 0 or B(g.v*100/g.p);f.energy=y(0,f.energy-8);return true end)
end
function e.seen(g)if not g.s or q()-g.s>120 then return b(false,'Shares in the paper are one thing, the plant is another. Go and see for yourself.')end
if g.r==0 then return b(false,'You saw fresh gates and a sign, behind them waste ground and a watchman. The machines are painted on the fence.')end
return g.r>=115 and b(false,'You saw three shifts, a queue of lorries, laughter in the canteen. The shares are cheaper than the plant.')or g.r<=87 and b(false,'You saw half the shops locked and a director with a new motor car. The shares are too dear.')
or b(false,'You saw an ordinary plant and ordinary smoke. The price is fair.')end
function e.expose(i)local g,f=m.a[i],a.person
if not(g.x and g.s and q()-g.s<=120)then return false end
return t.tx(function()g.p,g.v,g.x,g.dead=4,60,nil,true;f.cash=f.cash+60;a.Politics.addFame(l.S(a.hero)or g.c,10);a.err=b(false,'The paper printed the photo of the fence. You get $60 and fame +10.');if a.Past then a.Past.add(b(false,'You exposed a plant that never was: ')..e.name(g)..'.')end;return true end)
end
function e.worth(v)return y(0,a.Biz.liquidationValue(v))+y(0,B((m.avg and m.avg[v.id]or v.lastProfit or 0)*45))end
function e.issue(v,bp)local k=e.worth(v)if v.illegal then a.err=b(false,'An illegal workshop is not listed.');return false end
if k<800 then a.err=b(false,'The exchange lists firms from $800. Yours makes ')..a.dollars(k)..'.';return false end
local c=m.ipo[v.id]or{s=0,m=60}if c.s+bp>80 then a.err=b(false,'No more than 80% can be sold.');return false end
return t.tx(function()local Y=B(k*bp/100*0.92);a.person.cash=a.person.cash+Y;c.s=c.s+bp;m.ipo[v.id]=c
a.err=b(false,'The issue is sold. You get ')..a.dollars(Y)..'.'a.log(b(false,'Exchange'),v.name..b(false,': shares sold ')..c.s..'%.');if a.Past and c.s==bp then a.Past.add(v.name..b(false,' went public.'),true)end;return true
end)end
function e.buyback(v)local c,f=m.ipo[v.id],a.person;local x=B(e.worth(v)*c.s/100*1.1)if f.cash<x then a.err=b(false,'You need ')..a.dollars(x)..'.';return false end
return t.tx(function()f.cash=f.cash-x;m.ipo[v.id]=nil;return true end)end
local dl=a.Biz.closeAndSellFirm
function a.Biz.closeAndSellFirm(cs)local v=a.Biz.firms[cs];local c=v and m.ipo[v.id];local k=c and a.Biz.liquidationValue(v)local ab,Y=dl(cs)if ab and c then a.person.cash=y(0,a.person.cash-B(k*c.s/100));m.ipo[v.id]=nil end
return ab,Y
end
local function c9(f,ag)m.avg=m.avg or{}for j=#a.Biz.firms,1,-1 do local v=a.Biz.firms[j]m.avg[v.id]=B((m.avg[v.id]or v.lastProfit or 0)*0.85+(v.lastProfit or 0)*0.15)local c=m.ipo[v.id]if c then
local cg=B(y(0,v.lastProfit or 0)*c.s/100);local g=H(cg,y(0,v.cash));v.cash=v.cash-g;f.cash=y(0,f.cash-(cg-g))
c.m=O(c.m+((v.lastProfit or 0)>0 and 1 or-3),0,100)if c.s>50 and c.m<15 then
local D=v.name..b(false,': the shareholders removed you and paid you your part.');a.Biz.closeAndSellFirm(j);a.log(b(false,'Exchange'),D);if ag then ag.stopReason=D end
elseif not a.noEvents and not K.q[1]and s(40)==1 and l.S(a.hero)then K.push('sx_meet',{f=v.id,n=v.name})end
end
end
end
local function a6(g,n)local c=m.ipo[g.f];if c then c.m=O(c.m+n,0,100)end end
K.add({sx_meet={t={false,'The shareholders meet'},x={false,'{n}. Forty people with five shares and ten questions each. The first: why are there no sandwiches.'},o={
{{false,'Serve sandwiches · $10'},function(f,g)if f.cash<10 then a.err=b(false,'You need $10.');return false end;f.cash=f.cash-10;a6(g,12);return b(false,'The other questions were dropped unanimously.')end},
{{false,'Show an honest report'},function(f,g)a6(g,s(2)==1 and 10 or-4);f.stress=H(100,f.stress+4);return b(false,'The figures were read aloud. One old lady found an error of one cent.')end},
{{false,'Promise mountains of gold'},function(f,g)a6(g,16);f.stress=H(100,f.stress+10);return b(false,'They applauded standing. Now you must find the mountains.')end}}},
sx_tip={t={false,'A whisper at the desk'},x={false,'The broker leans over: "{n}. Do not ask how I know. Tomorrow everybody will."'},o={{{false,'Buy for $30'},function(f,g)bG();local c=m.a[g.i or 2];if f.cash<30 then a.err=b(false,'You need $30.');return false end;if s(100)<=45 then c.p=B(c.p*1.25)else c.p=B(c.p*0.8)end;f.cash=f.cash-30;local h=m.own[g.i or 2]or{n=0,b=0};local n=y(1,L(3000/c.p));h.n,h.b=h.n+n,h.b+30;m.own[g.i or 2]=h;return b(false,'You bought. So did the broker: from you.')end},
{{false,'Thank him and leave'},{stress=-2},{false,'By evening he was whispering it to the whole hall.'}}}}})local function cd(g,u,o,k,w)local n=#g.h+1;local aG,aS=g.p,g.p
for A,c in ipairs(g.h)do aG,aS=H(aG,c),y(aS,c)end
if aS-aG<g.p*0.06 then aG,aS=aG-g.p*0.05,aS+g.p*0.05 end
local bm,bR
for j=1,n do local c=g.h[j]or g.p;local bv,bw=u+B((j-1)*k/y(1,n-1)),o+w-B((c-aG)*w/y(1,aS-aG));if bm then a.line(bm,bR,bv,bw);a.line(bm,bR+1,bv,bw+1)end;bm,bR=bv,bw end
end
local function cw(g)local h=g.h[y(1,#g.h-3)]or g.p;local n=B((g.p-h)*100/y(1,h));return(n>0 and'+'or'')..n..'%'end
local function c4(i)local g,f,az,h=m.a[i],a.person,e.fee(),m.own[i]a.header(e.name(g),b8(g))a.bold(16,82,cc(g.p),200,28);a.text(230,90,b(false,'in a month ')..cw(g),230,18)a.box(14,124,452,130);cd(g,20,132,440,114)a.text(16,264,h and(b(false,'You hold ')..h.n..b(false,' worth ')..a.dollars(L(h.n*g.p/100))..b(false,', paid ')..a.dollars(h.b))or b(false,'You hold none'),448,18)
a.text(16,290,az and b(false,'Broker\'s fee ')..az/10 ..'%'or b(false,'The exchange is in big towns. No trading from here.'),448,17)local o=318
if g.k=='co'then o=a.wrap(e.seen(g),o,444,24,3)+6
a.btn(8,406,228,50,b(false,'See the plant · 2 h'),function()e.look(i)end)if g.x and g.r==0 and g.s and q()-g.s<=120 then a.btn(244,406,228,50,b(false,'Tell the paper'),function()e.expose(i)end)else a.btn(244,406,228,50,b(false,'Where it is'),function()local x=l.cityHex(g.c);a.center,a.sel,a.layerKey=x,x,nil;a.screen='map'end)end
end
for j,Z in ipairs({25,100,500})do a.btn(8+(j-1)*156,470,152,54,b(false,'For ')..a.dollars(Z),function()e.buy(i,Z)end)end
a.btn(8,530,464,50,b(false,'Buy for all: ')..a.dollars(f.cash),function()a.confirm(b(false,'Put in everything?'),b(false,'There will be nothing for food and rent until you sell.'),function()e.buy(i,f.cash)end,b(false,'Buy'))end)
if h then a.btn(8,590,228,54,b(false,'Sell half'),function()e.sell(i,0.5)end);a.btn(244,590,228,54,b(false,'Sell all'),function()e.sell(i)end)end
a.bottom(function()m.i=nil end)end
local function aq()bG()if m.i and m.a[m.i]then return c4(m.i)end
a.header(b(false,'The exchange'),b(false,'shares, loans, currencies'))local am=0;for i,h in pairs(m.own)do if m.a[i]then am=am+L(h.n*m.a[i].p/100)end end
a.bold(16,80,b(false,'Your papers are worth ')..a.dollars(am),448,20)
a.tabs({b(false,'Market'),b(false,'Mine'),b(false,'My issue')})if a.filter==3 then
local g,V=a.pager(628,#a.Biz.firms,3);local o=204
if#a.Biz.firms==0 then a.wrap(b(false,'When you own a plant or a shop you may sell a part of it to people. Money at once, but the profit is shared, and giving away more than half is dangerous: they may dismiss you.'),220,444,26)end
for j=g,V do local v=a.Biz.firms[j];local c=m.ipo[v.id]a.card(8,o,464,130);a.bold(20,o+8,v.name,440,19)a.text(20,o+36,b(false,'The firm is worth ')..a.dollars(e.worth(v))..(c and b(false,' · sold ')..c.s..b(false,'% · mood ')..c.m or''),440,17)
for r,D in ipairs({10,25,40})do a.btn(16+(r-1)*112,o+70,106,50,D..'%',function()a.confirm(b(false,'Sell shares: ')..D..'%?',b(false,'You get ')..a.dollars(B(e.worth(v)*D/100*0.92))..b(false,'. This part of the profit will go to people every week.'),function()e.issue(v,D)end,b(false,'Issue'))end)end
if c then a.btn(352,o+70,112,50,b(false,'Buy back'),function()a.confirm(b(false,'Buy the shares back?'),a.dollars(B(e.worth(v)*c.s/100*1.1))..'.',function()e.buyback(v)end,b(false,'Buy'))end)end
o=o+138 end
a.bottom(a.back);return
end
local N={}for i,g in ipairs(m.a)do if a.filter==1 or m.own[i]then N[#N+1]=i end end
if#N==0 then a.wrap(b(false,'No papers yet. The calmest is the state loan.'),220,444,26)end
local g,V=a.pager(628,#N,6)
for j=g,V do local i=N[j];local c=m.a[i];local o=200+(j-g)*66
a.card(8,o,464,61,function()m.i=i end)a.bold(18,o+7,e.name(c),250,18);a.text(18,o+34,m.own[i]and b(false,'you hold ')..m.own[i].n..' · '..a.dollars(L(m.own[i].n*c.p/100))or b8(c),262,15)
cd(c,286,o+10,76,40);a.bold(374,o+8,cc(c.p),94,17);a.text(374,o+34,cw(c),90,16)end
if m.news and q()-m.news.d<14 then a.text(16,602,m.news.s,448,16)end
a.bottom(a.back)end
t.reg('stock',{reset=function()m=aE()end,week_end=function(f,ag)
if not f.alive then return end
dp(f);c9(f,ag)if next(m.own)and not a.noEvents and not K.q[1]and s(30)==1 and e.fee()and l.S(a.hero)then local i=1+s(H(9,#m.a-1));if m.a[i].k=='co'and not m.a[i].dead then K.push('sx_tip',{i=i,n=e.name(m.a[i])})end end
end,extra=function()return m end,setExtra=function(u)m=aE();for j,I in pairs(u)do m[j]=I end end,deal_cards=function(ap)ap[#ap+1]={b(false,'The exchange: shares, loans, currencies'),function()m.i=nil;a.open('stock',1)end}end,
screens={stock=aq},})
end
do
local a=t.V
local H,y,O=t.math.min,t.math.max,t.math.clamp
local b,ah=a.L,a.roll
local l,aa,G,aP,K=a.World,a.Civic,a.Town,a.Works,a.Scene
local s=K.dice
local function C(I)return b(I[1],I[2])end
local function q()return a.elapsed or 0 end
local ar={log={}}local e={}a.Alive=e
local bt={{false,'A monument to the station cat'},{false,'A monument to the unknown street sweeper'},{false,'A bronze rider without a horse'},{false,'A monument to the first tram'},
{false,'A girl with an umbrella'},{false,'A monument to the letter Yo'},{false,'The granite loaf'},{false,'A monument to those who wait'}}function e.monument(n)return C(bt[(n-1)%#bt+1])end
local b5={flat={false,'a block of flats'},bc={false,'a business centre'},['13']={false,'a new plant'},sq={false,'a square'},['9']={false,'a monument'}}local be={[13]={false,'a plant'},[19]={false,'a shop'},[20]={false,'an office'}}
local function a8(d)local P=G.own[d];if not P then P={};G.own[d]=P end;return P end
local function aC(d,bi)local ac=G.plan(d);local N={}for i=1,ac.n do if bi(ac[i],i)then N[#N+1]=i end end
if#N>0 then local i=N[s(#N)];return i,ac[i]end
end
local function bU(d,D)table.insert(ar.log,1,{c=d,d=q(),s=D});ar.log[13]=nil
if d==l.S(a.hero)then a.log(b(false,'The town'),D)end
end
local function bB(d,i,R)local bN=R=='9'and s(#bt)or nil
a8(d)[i]={k='m',s=R,w=({['9']=6,sq=5,flat=14,bc=20})[R]or 16,ci=1,mn=bN}
return bN and e.monument(bN)or C(b5[R])end
local function cm(h)return h.t=='park'or h.t=='own'and h.o.k=='m'and not h.o.w and(h.o.s=='park'or h.o.s=='sq'or h.o.s=='9')or h.t=='obj'and h.k==9 and h.u>1 end
local function bx(h)return h.t=='free'or h.t=='ruin'or h.t=='field'or h.t=='wood'or h.t=='own'and h.o.k=='clear'end
local function cF(d)local x=l.Cities()[d].class
local X={'flat'}if x>=2 then X[2]='13'end
if x>=3 and a.year>=1925 then X[#X+1]='bc';X[#X+1]='bc'end
return X[s(#X)]end
function e.replace(d,i,R)local h=G.plan(d)[i]if not h or not cm(h)then return end
local bZ=a.lower(G.nameOf(d,i))aP.drop(d,h);local D=bB(d,i,R)bU(d,b(false,'Pulled down: ')..bZ..b(false,'. In its place comes ')..D..'.')G.touch();aa.refresh()end
local ao={}function ao.fix(d)
local i,h=aC(d,function(h)return h.t=='house'and(h.c or 5)<=6 end);if not i then return end
a8(d)[i]={k='alt',tt='house',cc=H(10,(h.c or 5)+3)}return b(false,'An old house was repaired. The tenants look for their windows.')
end
function ao.new(d)local i=aC(d,bx);if i then return b(false,'Work began: ')..bB(d,i,cF(d))..'.'end end
function ao.mon(d)local i=aC(d,bx);if i then return b(false,'Soon to open: ')..bB(d,i,s(2)==1 and'9'or'sq')..'.'end end
function ao.open(d)for j,E in pairs(aP.gone[d]or{})do local n=tonumber(j:match('^(%d+):'))if E~='x'and be[n]then aP.gone[d][j]=nil;return b(false,'Open again: ')..C(be[n])..'.'end end
end
function ao.green(d)local i,h=aC(d,cm);if not i then return end
local R=cF(d)if d==l.S(a.hero)and not a.noEvents and not K.q[1]and not(a.jailed and a.jailed())then K.push('al_green',{c=d,i=i,k=R,m=C(b5[R]),n=G.nameOf(d,i)});return end
e.replace(d,i,R)end
function ao.void(d)local i=aC(d,function(h)return h.t=='house'and(h.c or 5)<=7 end);if not i then return end
a8(d)[i]={k='alt',tt='ruin'}return b(false,'One more house stands empty. Boards in the windows, a cat on the steps.')end
function ao.worn(d)local i,h=aC(d,function(h)return h.t=='house'and(h.c or 5)>=4 end);if not i then return end
a8(d)[i]={k='alt',tt='house',cc=y(1,(h.c or 5)-2)}end
function ao.shut(d)local i,h=aC(d,function(h)return h.t=='obj'and h.open and be[h.k]and h.u>1 end);if not i then return end
aP.gone[d]=aP.gone[d]or{};aP.gone[d][h.k..':'..h.u]=q()
return b(false,'Abandoned: ')..C(be[h.k])..b(false,'. The watchman stayed, out of habit.')end
function ao.lose(d)local i,h=aC(d,function(h)return h.t=='own'and h.o.k=='m'and h.o.ci and not h.o.w and(h.o.s=='9'or h.o.s=='sq')end);if not i then return end
local D=a.lower(G.nameOf(d,i));a8(d)[i]={k='clear'}return b(false,'Taken apart for stone: ')..D..'.'end
local b1,b_={'fix','fix','new','new','mon','open','green'},{'void','shut','worn','worn','lose'}function e.change(d,_)
local p=l.Cities()[d]if not p or p.ghost then return end
local a2=aa.econState(p).id
local n=0;for A,h in pairs(G.own[d]or{})do if h.k=='alt'or h.ci then n=n+1 end end
local aA=a2=='boom'or a2=='stable'and s(3)>1 or a2=='stagnant'and s(4)==1
_=_ or aA and b1[s(#b1)]or not aA and b_[s(#b_)]
if n>=16 and _~='green'and _~='lose'and _~='open'then return end
if _=='new'or _=='mon'then
local a1,ac=0,G.plan(d);for i=1,ac.n do if bx(ac[i])then a1=a1+1 end end
if a1<5 then return end
end
local D=ao[_](d)if D then bU(d,D)end
G.touch();if _=='shut'or _=='open'then aa.refresh()end
return D
end
function e.news()local W=ar.log[1];if W and q()-W.d<7 then return l.title(l.Cities()[W.c])..': '..W.s end end
function e.last(d)for A,W in ipairs(ar.log)do if W.c==d then return W.s end end end
local function bS(g)e.replace(g.c,g.i,g.k)end
K.add({al_green={t={false,'Pegs in the grass'},x={false,'{n}. Men with a tape measure walk the grass. Instead there will be {m}. An old woman on the bench asks if she may finish sitting.'},o={
{{false,'Collect signatures'},function(f,g)f.energy=y(0,f.energy-16)if s(100)<=35+f.stats[5]*4+H(25,a.Politics.getFame(g.c)/3)then a.Politics.addFame(g.c,5);f.mood=H(100,(f.mood or 60)+10);bU(g.c,b(false,'The works were cancelled: people saved the green.'));return b(false,'Even the man with the tape signed. The pegs were pulled out, the bench was painted.')end
bS(g);return b(false,'The signatures were accepted, filed and built over.')end},{{false,'Sign on with the builders'},function(f,g)bS(g);f.cash=f.cash+14;f.energy=y(0,f.energy-20);return b(false,'Two days of work, $14. The old woman got a chair by the fence.')end},
{{false,'Walk past'},function(A,g)bS(g);return b(false,'In a week you could not recall what had grown there.')end}}}})t.reg('alive',{reset=function()ar={log={}}end,week_end=function(f)
if not f.alive then return end
local d,n=l.S(a.hero),#l.Cities()if d and s(3)==1 then e.change(d)end
for A=1,2 do local x=s(n);if x~=d then e.change(x)end end
end,extra=function()return ar end,setExtra=function(u)ar=u or{};ar.log=ar.log or{}end,})
end
do
local a=t.V
local L,H,y,B=t.math.fl,t.math.min,t.math.max,t.math.round
local b=a.L
local l,aa,G,al=a.World,a.Civic,a.Town,a.Items
local function C(I)return b(I[1],I[2])end
local e={}a.Block=e
local aO={{{false,'Flats'},1,0.9,1,0,1},{{false,'Shop'},1.9,1.2,0.6,0.06,1},{{false,'Restaurant'},1.6,1.1,0.85,0.12,2},{{false,'Café, bakery'},1.7,1.2,0.6,0.03,1},
{{false,'Offices'},1.5,0.9,1.1,0.07,2},{{false,'Workshop'},1.6,1.1,0.4,0.08,1},{{false,'Hotel'},1.2,0.8,1.1,0.1,2},{{false,'Empty'},0,1,1,0,1},}e.USE=aO
local bd=9
local function bY(z)return z==bd and b(false,'Your rooms')or C(aO[z][1])end
local bs={shop=2,rest=3,cafe=4,office=5,work=6,hotel=7}local function aI(z)return{z,z,z}end
local function cz(d)return(al.weeklyRoomRent(l.Cities()[d])or 6)/5 end
function e.fit(d,z)return(l.Cities()[d].class or 1)>=aO[z][6]end
function e.grid(d,i)
local h=G.own[d]and G.own[d][i]if not h or h.w then return nil end
if not h.g then
if h.k=='rent'then h.g={aI(1),aI(1),aI(1)}elseif h.k=='home'then local w=a.Works.homeAt(d,i);local n=w and a.Home.shape and#a.Home.shape(w)or 1;h.g={};for v=1,y(1,H(5,n))do h.g[v]=aI(bd)end
else return nil end
end
return h.g,h
end
function e.made(h)local z=bs[h.k:sub(3)]or 1
h.k='block';h.g={aI(z)}h.g[2]=aI(z==2 and 1 or z==4 and 1 or z==6 and 5 or z)if z==5 or z==7 then h.g[3]=aI(z)end
end
function e.name(h)if h.k~='block'then return b(false,'Building: ')..a.lower(bY(bs[h.k:sub(3)]or 1))end
local n,bz={},8
for A,P in ipairs(h.g)do for A,z in ipairs(P)do z=math.abs(z);n[z]=(n[z]or 0)+1;if z~=8 and n[z]>(n[bz]or 0)then bz=z end end end
return b(false,'Your building: ')..a.lower(bY(bz))end
function e.income(d,h)local n,am,cu,p={},0,false,l.Cities()[d]
for A,P in ipairs(h.g)do for A,z in ipairs(P)do if z>0 then n[z]=(n[z]or 0)+1;if z==6 then cu=true end end end end
for v,P in ipairs(h.g)do for A,z in ipairs(P)do
local E=aO[z]if E and e.fit(d,z)then am=am+E[2]*(v==1 and E[3]or E[4])*(1+H(8,n[z]-1)*E[5])*((cu and(z==1 or z==7))and 0.75 or 1)end
end end
local bL=0;for A,c in pairs(G.own[d]or{})do if c.g and not c.w then bL=bL+1 end end
return B(am*cz(d)*(aa.econState(p).mult or 1)/(1+y(0,bL-1)*0.12))end
function e.week(f,ag)local U=0
for d,aU in pairs(G.own)do for A,h in pairs(aU)do if h.g and not h.w then
U=U+e.income(d,h)for A,P in ipairs(h.g)do for j,z in ipairs(P)do if z<0 then P[j]=-z end end end
end end end
U=B(U-y(0,U-250)*0.4);f.cash=f.cash+U
if ag and U>0 then ag.earned=(ag.earned or 0)+U end
end
function e.fitCost(d,z)return y(4,B(cz(d)*(z==8 and 3 or 15)*y(1,aO[z][2])))end
function e.set(d,i,v,j,z,U)local M,h=e.grid(d,i)if not M or not M[v]then return false end
if not e.fit(d,z)then a.err=b(false,'The town is too small for it.');return false end
if z==6 and v>1 then a.err=b(false,'Machines stand on the ground floor only.');return false end
local n,a5=0,0
for c,P in ipairs(M)do for r,u in ipairs(P)do local cr=c==v and(U or r==j);if cr and math.abs(u)~=z then n=n+1 end;if u==bd and not cr then a5=a5+1 end end end
if n==0 then return false end
if h.k=='home'and a5==0 then a.err=b(false,'Keep one room: you live here.');return false end
local af=n*e.fitCost(d,z)if a.person.cash<af then a.err=b(false,'You need ')..a.dollars(af)..'.';return false end
return t.tx(function()a.person.cash=a.person.cash-af
for r=1,3 do if U or r==j then if math.abs(M[v][r])~=z then M[v][r]=-z end end end
h.c=(h.c or 0)+B(af/2);G.touch();return true
end)end
function e.floorCost(d,M)return B((al.homePrice(l.Cities()[d])or 400)*(0.2+#M*0.03))end
function e.maxFloors(d)return H(5,2+(l.Cities()[d].class or 1))end
function e.addFloor(d,i)
local M,h=e.grid(d,i);local f=a.person
if#M>=e.maxFloors(d)then a.err=b(false,'Nothing higher is allowed here.');return false end
local af=e.floorCost(d,M)if f.cash<af then a.err=b(false,'You need ')..a.dollars(af)..'.';return false end
return t.tx(function()f.cash=f.cash-af;M[#M+1]={-8,-8,-8};h.c=(h.c or 0)+B(af*0.6);G.touch();return true end)end
function e.takeCost(d)return B((al.homePrice(l.Cities()[d])or 400)*0.3)end
function e.take(d,i)local h,f=G.own[d][i],a.person
if h.k~='lot'or h.b~='house'and h.b~='bld'then return false end
local af=e.takeCost(d)if f.cash<af then a.err=b(false,'You need ')..a.dollars(af)..'.';return false end
return t.tx(function()f.cash=f.cash-af
local M={};for v=1,H(e.maxFloors(d),h.b=='bld'and 3 or 2)do M[v]={-8,-8,-8}end
G.own[d][i]={k='block',g=M,c=(h.c or 0)+af};G.touch();e.open(d,i);return true
end)end
function e.has(d)for A,h in pairs(G.own[d]or{})do if h.g and h.k~='home'and not h.w then return true end end return false end
function e.open(d,i)e.at={d,i};e.f,e.k,e.all=1,1,true;a.screen='block'end
local function cZ(u,o,k,w,z,dy)a.box(u,o,k,w)local g=math.abs(z)if z<0 then for c=1,5 do a.line(u+c*22,o+w,u+c*22+18,o)end;a.cut(u+6,o+w/2-13,k-12,26)elseif g==1 or g==7 or g==bd then for c=0,2 do a.box(u+16+c*42,o+6,22,15);a.line(u+27+c*42,o+6,u+27+c*42,o+21)end
elseif g==5 then a.box(u+8,o+5,k-16,16);for c=1,7 do a.line(u+8+c*16,o+5,u+8+c*16,o+21)end
elseif g==6 then for c=0,3 do a.line(u+10+c*32,o+21,u+10+c*32,o+6);a.line(u+10+c*32,o+6,u+42+c*32,o+21)end
elseif g<8 then for c=0,7 do if c%2==0 then a.ink(u+8+c*16,o+5,16,8)else a.box(u+8+c*16,o+5,17,8)end end;a.line(u+8,o+21,u+k-8,o+21)end
a.text(u+3,o+w-25,bY(g),k-6,16,true)end
local function aq()local d,i=e.at and e.at[1],e.at and e.at[2]local M,h=nil,nil
if d then M,h=e.grid(d,i)end
if not M then a.screen='town';return end
e.f=H(e.f or 1,#M)a.header(h.k=='home'and b(false,'Your house by floors')or h.k=='rent'and b(false,'Tenement')or e.name(h),l.title(l.Cities()[d])..b(false,' · a week ')..a.dollars(e.income(d,h)))
local w=58;local bW=96+(5-#M)*w/2
a.ink(16,bW-8,448,5)for v=#M,1,-1 do local o=bW+(#M-v)*w
for j=1,3 do local u=20+(j-1)*147
cZ(u,o,146,w,M[v][j],v==1)if e.f==v and(e.all or e.k==j)then a.box(u+2,o+2,142,w-4);a.box(u+3,o+3,140,w-6)end
a.hit(u,o,146,w,function()if e.f==v and e.k==j then e.all=not e.all end;e.f,e.k=v,j end,b(false,'Floor ')..v)
end
end
a.ink(6,bW+#M*w,468,4)a.text(16,398,(e.all and b(false,'Floor ')..e.f or b(false,'Floor ')..e.f..b(false,', room ')..e.k)..b(false,'. Tap again: whole floor or one room.'),448,16)for z=1,8 do local u,o=8+(z-1)%2*236,424+L((z-1)/2)*50
a.btn(u,o,228,45,C(aO[z][1])..' · '..a.dollars(e.fitCost(d,z)*(e.all and 3 or 1)),function()e.set(d,i,e.f,e.k,z,e.all)end)end
a.btn(8,628,464,50,#M>=e.maxFloors(d)and b(false,'No higher here')or b(false,'Add a floor · ')..a.dollars(e.floorCost(d,M)),function()e.addFloor(d,i)end)
a.bottom(function()a.screen='town'end)end
local b3={{'home',{false,'A house to live in'}},{'rent',{false,'Tenement'}},{'g:shop',{false,'Shop with flats above'}},{'g:rest',{false,'Restaurant on two floors'}},{'g:cafe',{false,'Café or bakery'}},
{'g:office',{false,'Office building'}},{'g:work',{false,'Workshop with an office'}},{'g:hotel',{false,'Hotel'}}}function e.label(R)for A,E in ipairs(b3)do if E[1]==R then return a.lower(C(E[2]))end end return R end
function e.price(d,R)local k=al.homePrice(l.Cities()[d])or 400;return B(k*(({['g:shop']=0.9,['g:cafe']=0.85,['g:rest']=1,['g:work']=0.8})[R]or 1.35))end
function e.raise(d,i)e.at={d,i};a.screen='raise'end
local function c6()local d,i=e.at and e.at[1],e.at and e.at[2]
local h=d and G.own[d]and G.own[d][i]if not h or h.k~='lot'then a.screen='town';return end
a.header(b(false,'What to build'),b(false,'every floor can be rebuilt later'))for c,E in ipairs(b3)do local bi=E[1]:sub(1,2)~='g:'or e.fit(d,bs[E[1]:sub(3)])
a.btn(8,76+(c-1)*60,464,54,C(E[2])..(bi and b(false,' · about ')..a.dollars(a.Works.usual(d,a.Works.plan(d,i,'build',E[1],'me')))or b(false,' · small town')),function()if not bi then a.err=b(false,'The town is too small for it.');return end
local ab,Z=G.canBuild(d,i,E[1]);if ab then a.Works.tender(a.Works.plan(d,i,'build',E[1],'me'))else a.err=Z end end)end
a.btn(8,562,464,54,b(false,'A plant or a stall: a business here'),function()e.want={d,i};a.open('business',2)end)
a.wrap(b(false,'A plant grows with workshops on the next plots.'),626,444,22,2)a.bottom(function()a.screen='town'end)end
t.reg('block',{reset=function()e.at,e.want=nil,nil end,week_end=function(f,ag)if f.alive then e.week(f,ag)end end,screens={block=aq,raise=c6}})
end
do
local a=t.V
local L,H,y,B,O=t.math.fl,t.math.min,t.math.max,t.math.round,t.math.clamp
local b,ah=a.L,a.roll
local l,aa,G,K,at,as,cJ,bc=a.World,a.Civic,a.Town,a.Scene,a.Week,a.Social,a.EduLaw,a.Know
local s=K.dice
local function C(I)return b(I[1],I[2])end
local function q()return a.elapsed or 0 end
local e={}a.Owner=e
local function aE()return{o={},j={},v={},gone={}}end
local m=aE()function e.get()return m end
local cS={{false,'greedy: loves figures'},{false,'stubborn: it was his grandfather\'s'},{false,'kind: listens to people'},{false,'timid: afraid of the dark'}}
local cO={{false,'Zachary'},{false,'Simon'},{false,'Ignatius'},{false,'Matthew'},{false,'Gleb'},{false,'Timur'},{false,'Stephen'},{false,'Macarius'}}local cK={{false,'Barbara'},{false,'Lydia'},{false,'Tamara'},{false,'Agatha'},{false,'Pauline'},{false,'Raisa'},{false,'Zinaida'},{false,'Glafira'}}
local function bQ(d,cA,M)local w=ah(d*97+cA,951+M,960)local bF=w%5<2
local ds=aa.mayor({originId=w}):match('%S+$')or''local an=C((bF and cK or cO)[w%8+1])..' '..a.Family.surname(ds,bF)return{cid=d,name=an,trust=as.findTrust(d,an),role='',fem=bF,age=30+w%41,slot=6+cA%50,tr=w%6+1,tm=L(w/8)%4+1,craftId=9}
end
local function da(h,i)return h.t=='obj'and h.k..':'..h.u or'h'..i end
local function de(h)return h.t=='hall'or h.t=='obj'and(h.k>=5 and h.k<=8 or h.k==14)end
local function dw(d,i,h)if h.t=='own'then return(h.o.k=='m'or h.o.k=='clear')and not h.o.w and'm'or nil end
if h.t=='obj'then return aa.private(h.k)and'p'or'm'end
if h.t=='hall'or h.t=='park'then return'm'end
if h.t=='house'or h.t=='bank'or h.t=='club'or h.t=='church'then return'p'end
if h.t=='free'then return ah(d*31+i,955,2)==1 and'm'or'p'end
if G.LAND[h.t]then return ah(d*31+i,955,3)==1 and'm'or'p'end
end
function e.vacant(d)return y(0,(m.v[d]or 0)-q())end
function e.gone(an)return y(0,(m.gone[an]or 0)-q())end
function e.bury(an)m.gone[an]=q()+7 end
local b2={bank={false,'the bank manager'},club={false,'runs the club'},church={false,'the dean'},field={false,'owns the allotments'},wood={false,'owns the grove'},ruin={false,'heir to the ruins'},free={false,'owns the plot'},house={false,'owns the house'}}
function e.mayor(d)local p=l.Cities()[d]if not p or p.ghost or a.Politics.mayorCid==d then return nil end
local W=a.Power.epoch(d);local R=d..':mayor';local D=m.o[R]or{}local c=bQ(d,4000,W)local an=aa.mayor(p,true)c.name,c.fem,c.trust,c.craftId,c.slot=an,false,as.findTrust(d,an),16,61
c.key,c.s,c.town,c.gone=R,D,true,e.vacant(d)c.role,c.place,c.trait=b(false,'mayor of the town'),b(false,'Town Hall'),a.Power.known(d)==nil and b(false,'takes bribes or not: unknown')or a.Power.known(d)and b(false,'takes bribes')or b(false,'takes no bribes')
return c
end
function e.of(d,i)local h=G.plan(d)[i];local k=h and dw(d,i,h)if not k or l.Cities()[d].ghost then return nil end
local c
if k=='m'then
c=e.mayor(d);if not c then return nil end
local R=d..':t'..i;c.deal=m.o[R]or{};c.dealKey=R
else
local R=d..':'..da(h,i);local D=m.o[R]or{}
c=bQ(d,h.t=='obj'and h.k*40+h.u or 2000+i,D.g or 0)c.key,c.s,c.deal,c.dealKey,c.gone=R,D,D,R,y(0,(D.v or 0)-q())c.role=b2[h.t]and C(b2[h.t])or b(false,'owner: ')..a.lower(aa.placeName(h.k))c.place,c.trait=b(false,'At home'),C(cS[c.tm]);if h.t~='obj'then c.craftId=ah(d+i,952,8)end
end
c.i,c.o,c.never=i,h,de(h)return c
end
local function a3(c)m.o[c.key]=c.s;if c.dealKey then m.o[c.dealKey]=c.deal end;return c.s end
local cW=a.Market.homes
function e.notice(d)local aj,aW,ac={},{},G.plan(d)for j,w in ipairs(cW(d))do
local D=ah(d*7+w.tp,953+L(q()/28),ac.n)for r=0,ac.n-1 do local i=(D+r*5-1)%ac.n+1;if not aW[i]and ac[i].t=='house'and not(G.own[d]or{})[i]then aW[i]=w;w.at=i;break end end
end
for i=1,ac.n do local h=ac[i];if h.t=='obj'and aa.private(h.k)and ah(d*19+i,954+L(q()/56),5)==1 then aW[i]=true;aj[#aj+1]=i end end
return aW,aj
end
function a.Market.homes(d)local aj={}for A,w in pairs(e.notice(d))do if w~=true then aj[#aj+1]=w end end
table.sort(aj,function(g,V)return g.price<V.price or g.price==V.price and g.tp<V.tp end)return aj
end
function e.ad(c)return c.o and not c.never and(c.o.t=='free'or c.o.t=='own'and c.o.o.k=='clear'or e.notice(c.cid)[c.i]~=nil)or false end
function e.sells(c)return c.o~=nil and c.gone==0 and(c.deal.a~=nil or e.ad(c))end
function e.worth(c)local h,d,i=c.o,c.cid,c.i
local w=e.notice(d)[i]if type(w)=='table'then return w.price end
if h.t=='obj'then return a.Power.buyPrice(d,i)end
local n=G.landPrice(d,i)
if n then return y(10,B(n*(h.t=='house'and 1.6 or 1)))end
local db=(a.Items.homePrice(l.Cities()[d])or 400)*(i<=36 and 1.25 or 1)return y(10,B(db*(h.t=='bank'and 3 or h.t=='club'and 1.6 or h.t=='church'and 1.4 or h.t=='own'and(h.o.k=='clear'and 0.045 or 0.7)or 0.3)))
end
function e.price(c)return c.deal.a or e.worth(c)end
function e.least(c)local j=e.ad(c)and 1 or c.town and 1.5 or({1.35,1.8,1.1,1.15})[c.tm]j=j*(1-(a.Odds.s(5)-5)*0.03)*(1-O(a.Odds.fame(c.cid),-60,60)/600)*(1-as.findTrust(c.cid,c.name)/450)*(1-(c.deal.m or 0)/100)*(a.Odds.has('trade')and 0.9 or 1)
return y(3,B(e.worth(c)*j*(({0.55,0.3})[c.deal.f or 0]or 1)))end
local function cV(c,n)a3(c);c.deal.a=n;c.s.no=nil end
local function bn(c,bE)if c.key then a3(c).no=q()+bE end end
local function a9(c)if(c.gone or 0)>0 then a.err=b(false,'Nobody is here yet. A new person comes in days: ')..c.gone..'.';return true end
if(c.s.no or 0)>q()then a.err=b(false,'The door is closed. Try again in days: ')..c.s.no-q()..'.';return true end
if c.never then e.line=c.o.t=='hall'and b(false,'"The Town Hall? And where shall I sit? At the station? That is not for sale either."')or b(false,'"That is not the town and not me. It is the state, and the state never sells, it only loses."');return true end
end
function e.bid(c,n)if a9(c)then return false end
if a.person.cash<n then a.err=b(false,'You do not have that much.');return false end
if not at.spend(20)then return false end
return t.tx(function()local aT=e.least(c);local P=n/aT
if P>=1 then
cV(c,n);a.Odds.xp(8);e.line=P>=1.6 and b(false,'The hand was out before you finished. "Agreed. Today. Now." It seems it could have been cheaper.')
or c.town and b(false,'"The council will not mind. I am the council." Will sell for ')..a.dollars(n)..'.'or b(false,'A long silence, a sigh. "All right. I will sell for ')..a.dollars(n)..b(false,'."')
return true
end
c.deal.t=(c.deal.t or 0)+1;a3(c)local bj=(a.Odds.s(5)>=7 and 4 or 3)-c.deal.t
if P<0.4 then bj=bj-1;c.deal.t=c.deal.t+1 end
e.line=P<0.4 and b(false,'Loud laughter. "For that I will sell you the door handle. One."')or P<0.75 and b(false,'"Too little. Are you bargaining or saying hello?"')or b(false,'The hand reached for the pen and stopped. "Almost. A little more."')
if bj<=0 then c.deal.t=0;bn(c,10);e.line=e.line..b(false,' The talk is over for ten days.')else e.line=e.line..b(false,' You may name another sum, times: ')..bj..'.'end
return true
end)end
function e.coaxOdds(c)return a.Odds.talk(c.cid,({35,18,55,45})[c.tm]-(c.town and 5 or 0),as.findTrust(c.cid,c.name))end
function e.coax(c)if a9(c)then return false end
if c.deal.day==q()then a.err=b(false,'You have already tried today. Tomorrow.');return false end
if(c.deal.m or 0)>=45 then a.err=b(false,'There is nothing more to give. Name a sum.');return false end
if not at.spend(60)then return false end
return t.tx(function()c.deal.day=q();a3(c)if a.Odds.hit(e.coaxOdds(c))then c.deal.m=H(45,(c.deal.m or 0)+15);a.Odds.grow(5,2);a.Odds.xp(4);e.line=c.town and b(false,'"The town does need an owner who sweeps the yard." The price will be looked at more kindly.')or b(false,'"You know, it is hard for me here alone." Now a smaller sum will do.')
else e.line=({b(false,'"You speak well. I can hear the price going up."'),b(false,'"My grandfather died here, my father was born here and I am having dinner. No."'),b(false,'"Forgive me. I am used to these walls more than to people."'),b(false,'"I must ask my mother." Mother said no.')})[c.tm];if s(4)==1 then bn(c,5)end end
return true
end)end
local function bC(c,an,c7,bE,x)a.Politics.addFame(c.cid,-3)if a.Odds.hit((a.Odds.caught(c.cid,x)))then cJ.openCase(c.cid,an,c7,bE,4);return true end
end
local function cn(c,n)local D=a.Street.get();local X=l.Cities()[c.cid].country;D.heat[X]=O((D.heat[X]or 0)+n,0,100)end
function e.pressOdds(c,au)return a.Odds.scare(c.cid,22+(au==2 and 25 or 0)+({0,-18,5,30})[c.tm]-(c.town and 12 or 0))end
function e.press(c,au)local av=a.Street.get()if a9(c)then return false end
if au==2 and#av.gang==0 then a.err=b(false,'Nobody to send: you have no gang.');return false end
if(c.deal.f or 0)>=au then a.err=b(false,'You are already feared here. Name a sum.');return false end
if not at.spend(60)then return false end
return t.tx(function()cn(c,au*6+(c.town and 10 or 0));as.bond(c,-40)
if a.Odds.hit((e.pressOdds(c,au)))then c.deal.a=nil;c.deal.f=au;a3(c);a.Odds.xp(5);av.rep=H(100,av.rep+1);a.Politics.addFame(c.cid,-2)e.line=au==2 and b(false,'In the morning flowers and a brick lay on the steps. "I understand everything. Name your price."')or b(false,'The paper was folded for a long time, with shaking hands. "Very well. Name your price."')
else bn(c,30);local bg=bC(c,b(false,'Threats and extortion'),60,12+au*6,26+(c.town and 15 or 0))e.line=a.Odds.fame(c.cid)>=25 and b(false,'"You? The whole street knows you, you take cats down from roofs. Go home."')or c.tm==2 and b(false,'A gun was taken from the wall and you were asked to say it louder.')or b(false,'"Out." The door closed, and behind it a telephone clicked.')
if bg then e.line=e.line..b(false,' There will be a trial.')end end
return true
end)end
function e.kill(c,_)local av,f=a.Street.get(),a.person
if(c.gone or 0)>0 then return a9(c)and false end
if f.energy<30 then a.err=b(false,'No strength for such a job.');return false end
if not at.spend(180)then return false end
return t.tx(function()f.energy=f.energy-26;cn(c,c.town and 50 or 35)if not a.Odds.hit((a.Odds.sneak(c.town and 68 or 80)))then f.health=y(4,f.health-30);e.line=b(false,'The house was awake. You left through the window, and not an open one.');bn(c,60);bC(c,b(false,'Attempted murder'),120,50,45);return true end
av.kills=av.kills+1;av.rep=H(100,av.rep+8);av.ghost=q()+8+s(20)f.stress=O(f.stress+35,0,100);f.mood=O((f.mood or 60)-30,0,100)if a.Under then a.Under.deadNpcs[c.name]=true end;e.bury(c.name)for j=#bc.contacts,1,-1 do if bc.contacts[j].name==c.name and bc.contacts[j].cid==c.cid then table.remove(bc.contacts,j)end end
local bg=bC(c,b(false,'Murder'),200,100,c.town and 42 or 30)a.Politics.addFame(c.cid,bg and-35 or-8)if _=='j'then local r=m.j[c.cid]or{};m.j[c.cid]={g=(r.g or 0)+1,r=-30,v=q()+7}elseif c.town then a.Power.unseat(c.cid);m.v[c.cid]=q()+7;for j in pairs(m.o)do if j:find('^'..c.cid..':t')or j==c.key then m.o[j]=nil end end
else m.o[c.key]={g=(c.s.g or 0)+1,v=q()+7}end
if a.Past then a.Past.add(c.name..b(false,': a death you know more about than anybody.'),true)end
a.log(b(false,'The paper'),b(false,'A death in the town: ')..c.name..'.')
e.line=(_=='j'and b(false,'The paper came out with an empty column. Another journalist comes in a week, and he has read it.')or c.town and b(false,'The flag was lowered and the band played out of tune. In a week the Town Hall will have a new mayor.')or b(false,'The whole street came to the funeral. In a week an heir will come. He does not know you. Yet.'))..(bg and b(false,' You were seen. There will be a trial.')or'')
return true
end)end
function e.buy(c,bo)local f,n,d=a.person,e.price(c),c.cid
if f.cash<n then a.err=b(false,'You are short of ')..a.dollars(n-f.cash)..'.';return false end
return t.tx(function()local ab
if bo then ab=a.Biz.acquireExisting(d,c.o.k,c.o.u,n)else f.cash=f.cash-n;ab=a.Power.take(d,c.i,n)end
if not ab then return false end
if c.town then local A,dv=a.Politics.ensureCityGov(d);a.Politics.treasury[d]=(dv or 0)+n;if c.o.t~='free'and c.o.t~='own'and not G.LAND[c.o.t]then a.Politics.addFame(d,-6)end end
m.o[c.dealKey]=nil;a.Town.touch();G.settle(d)
a.log(b(false,'Purchase'),c.name..b(false,': sold to you for ')..a.dollars(n)..'.');a.screen='town';return true
end)end
function e.go(d,i)e.at,e.line,e.sum={d,i},nil,nil;a.screen='owner'end
local cN={{false,'"Another buyer? Sit down. We shall count aloud."'},{false,'"If it is about selling, goodbye. If it is about tea, good day."'},{false,'"Come in. Mind the cat."'},{false,'"Who sent you? Nobody? That is even worse."'}}
local function cb(N)for j,V in ipairs(N)do if V then a.btn(8+(j-1)%2*236,420+L((j-1)/2)*62,228,56,V[1],V[2])end end end
local function bJ(c,dr,du)a.header(c.name,dr)a.card(8,72,116,132);a.Face.who(11,79,1.1,c,c.s and c.s.f and 2 or nil)a.bold(136,80,c.age..b(false,' years old'),330,19);a.text(136,108,c.trait,330,17)
a.text(136,134,b(false,'Trust ')..(c.r or as.findTrust(c.cid,c.name))..b(false,' of 100'),330,17)a.wrap(e.line or du,220,444,26,5)end
local function ct(c,_)return function()a.confirm(b(false,'Go for a killing?'),c.name..b(false,'. The police will search, and at night there will be dreams.'),function()e.kill(c,_)end,b(false,'Go'))end end
local function cq(c)local g,V=a.Odds.guess(e.worth(c),c.cid*41+c.i)return g and b(false,'You would say it is worth ')..a.dollars(g)..b(false,' to ')..a.dollars(V)..'.'or b(false,'You do not know the real price: too few books read.')
end
local function cf()local c=e.at and e.of(e.at[1],e.at[2])if not c or l.S(a.hero)~=c.cid then a.screen=l.S(a.hero)and'town'or'map';return end
return c
end
local function aq()local c=cf();if not c then return end
local _=G.nameOf(c.cid,c.i)if c.gone>0 then
a.header(_,c.role)a.wrap(e.line or(c.town and b(false,'The mayor\'s office is empty, with cold tea on the desk. A new mayor takes office in days: ')or b(false,'The shutters are closed and a wreath hangs on the door. The heir comes in days: '))..c.gone..'.',90,444,28)
a.btn(8,560,464,68,b(false,'Back to the plan'),function()a.screen='town'end);a.bottom(function()a.screen='town'end);return
end
bJ(c,c.role..' · '.._,c.town and b(false,'"A plot? One may ask the town for anything. Politely, in writing or with an envelope."')or C(cN[c.tm]))
local b9,ay=e.ad(c),c.deal.a
a.bold(16,340,ay and b(false,'Agreed: will sell to you for ')..a.dollars(ay)or b9 and b(false,'Advertised for sale: ')..a.dollars(e.price(c))or c.deal.f and b(false,'Frightened, waits for your price')or(c.deal.m or 0)>0 and b(false,'Ready to hear a price')or b(false,'No notice was put up, but you may ask'),448,19)
a.text(16,394,a.Odds.fameWord(c.cid)..b(false,': persuading ')..e.coaxOdds(c)..b(false,' of 100, a threat ')..e.pressOdds(c,1),448,16)local bo=c.o.t=='obj'and(c.o.k==13 or c.o.k==19)and c.o.open
local N={}local function F(g,V,bH)N[#N+1]={b(g,V),bH}end
if ay or b9 then
if bo then F('Купить и вести дело','Buy and run it',function()e.buy(c,bo)end);F('Купить только стены','Buy the walls only',function()e.buy(c)end)else F('Купить за эту цену','Buy at this price',function()e.buy(c)end)end
end
if not ay then F('Назвать свою цену','Name your price',function()e.sum,e.line=e.sum or y(5,L(H(a.person.cash,(a.Odds.guess(e.worth(c),c.cid*41+c.i))or 50)/5)*5),nil;a.screen='bid'end)end
if not ay then F('Уговорить уступить · 1 ч','Talk the price down · 1 h',function()e.coax(c)end)end
F('Просто поговорить','Just talk',function()as.openTalk(c)end)if c.town and not ay then F('Дать взятку мэру','Bribe the mayor',function()if not a9(c)then a.Power.go({k='plot',i=c.i})end end)end
if not ay and#N<7 then F('Угрожать, чтобы продал','Threaten: sell it to me',function()e.press(c,1)end)end
if not ay and#N<7 then F('Прислать банду','Send the gang',function()e.press(c,2)end)end
a.wrap(cq(c),362,444,17,1)N[#N+1]={b(false,'Kill...'),ct(c)}
cb(N)a.bottom(function()a.screen='town'end)end
local function c3()local c=cf();if not c then return end
if c.gone>0 or c.deal.a then a.screen='owner';return end
local f=a.person
bJ(c,b(false,'Buying: ')..G.nameOf(c.cid,c.i),b(false,'How much will you pay for this place? Too small a sum offends, and after three refusals the talk is over.'))
a.wrap(cq(c),332,444,22,2)e.sum=O(e.sum or 50,1,y(1,f.cash))a.box(8,384,464,60);a.bold(16,398,a.dollars(e.sum),448,30,true)local j=f.cash>=15000 and 100 or f.cash>=1500 and 10 or 1
for r=0,2 do local n=j*10^r//1
n=L(n)a.btn(8+r*156,452,152,56,'+'..n,function()e.sum=e.sum+n end)
a.btn(8+r*156,512,152,56,'-'..n,function()e.sum=y(1,e.sum-n)end)end
a.text(16,574,b(false,'You have ')..a.dollars(f.cash),448,17,true)a.btn(8,600,464,68,b(false,'Offer ')..a.dollars(e.sum)..b(false,' for this place'),function()if e.bid(c,e.sum)~=nil then a.screen='owner'end end)
a.bottom(function()a.screen='owner'end)end
local function c2()local d=l.S(a.hero);local p=d and l.Cities()[d]if not p or p.ghost then a.screen='map';return end
a.header(b(false,'Notices'),l.title(p)..b(false,' · the plan shows the same'))
local N,ac={},G.plan(d)local aW,cY=e.notice(d)for i,w in pairs(aW)do if w~=true then N[#N+1]={i,C(w.h[1]),a.dollars(w.price)}end end
for A,i in ipairs(cY)do local c=e.of(d,i);N[#N+1]={i,G.nameOf(d,i),c and a.dollars(e.price(c))or''}end
for i=1,ac.n do if ac[i].t=='free'then local c=e.of(d,i);N[#N+1]={i,b(false,'A plot to build on'),a.dollars(c and e.price(c)or G.landPrice(d,i)or 0)}end end
table.sort(N,function(g,V)return g[1]<V[1]end)if#N==0 then a.wrap(b(false,'Nobody sells today. Talk to the owners on the town plan.'),90,444,26)end
local g,V=a.pager(628,#N,9)for j=g,V do local W=N[j];local o=76+(j-g)*60
a.card(8,o,464,55,function()G.show(d,W[1])end);a.bold(20,o+7,W[2],330,18);a.text(20,o+31,b(false,'district ')..a.Ward.name(d,a.Ward.of(W[1])),300,15);a.bold(356,o+16,W[3],106,19)end
a.bottom(a.back)end
function e.reporter(d)local p=l.Cities()[d]if not p or p.ghost or p.class<2 then return nil end
local r=m.j[d]or{g=0,r=0}if(r.v or 0)>q()then return nil end
local c=bQ(d,3000,r.g or 0);c.s,c.j,c.craftId,c.slot={},r,15,60
c.r=O(50+L(r.r/2),0,100);c.honest=c.tm==2 or c.tm==3
c.role,c.place,c.trait=b(false,'journalist'),b(false,'The editors'),c.honest and b(false,'writes what is seen')or b(false,'writes what is ordered')return c
end
local cR={{false,'"{n}: the one who returned the umbrella"'},{false,'"The town rests on people like {n}"'},{false,'"{n} feeds the pigeons and, it seems, all of us"'},{false,'"{n} on bread, conscience and the weather"'}}
local cI={{false,'"Where is the money from, {n}?"'},{false,'"{n} and the shadow on the fence"'},{false,'"Seven questions {n} will not answer"'},{false,'"{n} did not greet the monument yesterday"'}}
local function aZ(d,r,aA)local f=a.person
local D=C((aA and cR or cI)[s(4)]):gsub('{n}',f.name)a.Politics.addFame(d,aA and 4 or-4)if not aA then
if a.Politics.mayorCid==d then a.Politics.changeApproval(d,-3)end
if a.Street.get().rep>=20 then local w=a.Street.get().heat;local X=l.Cities()[d].country;w[X]=H(100,(w[X]or 0)+8)end
end
for A,w in ipairs(a.Serv.list())do if w.c==d then w.r=O(w.r+(aA and 4 or-4),5,100)end end
a.log(b(false,'The paper'),D..(aA and b(false,'. Fame +4.')or b(false,'. Fame -4.')))m.last={d=q(),s=D}return D
end
local function c5()
local d,f=l.S(a.hero),a.person;local c=d and e.reporter(d)if not c then a.screen=d and'place'or'map';return end
local r=c.j
local function dk()m.j[d]=r end
bJ(c,b(false,'journalist of the town paper'),r.r>=25 and b(false,'"Ah, the hero of my column! The tea is hot, so is the news."')or r.r<=-25 and b(false,'"You? Here by yourself? Wait, let me take my notebook."')or b(false,'"Sit down on that pile of papers. No, on yesterday\'s."'))
a.text(16,364,(r.hush or 0)>q()and b(false,'Silent: writes nothing about you.')or(r.paid or 0)>q()and b(false,'Bought: writes good things.')or r.r>=25 and b(false,'Writes of you warmly.')or r.r<=-25 and b(false,'Digs for dirt on you.')or b(false,'Is watching you.'),448,18)
a.text(16,390,b(false,'A word in the paper changes fame, income and police attention.'),448,15)local function ae(bM,bH)return function()if r.day==q()then a.err=b(false,'Enough talk for today.');return end;if at.spend(bM)then t.tx(function()r.day=q();bH();dk();return true end)end end end
local aV=25+l.Cities()[d].class*20
cb({{b(false,'Have tea · 1 h'),ae(60,function()local n=5+s(5);r.r=H(100,r.r+n);e.line=b(false,'You talked of commas and parted almost friends.')end)},
{b(false,'Talk'),function()as.openTalk(c)end},{b(false,'Give an interview'),function()if q()-(r.int or-99)<30 then a.err=b(false,'One interview a month.');return end;ae(90,function()r.int=q();e.line=b(false,'Tomorrow in print: ')..aZ(d,r,r.r>-25)end)()end},
{b(false,'Bribe · ')..a.dollars(aV),function()if f.cash<aV then a.err=b(false,'Not enough money.');return end;ae(60,function()if c.honest then r.r=y(-100,r.r-35);e.line=b(false,'The envelope was photographed and returned. ')..aZ(d,r,false)else f.cash=f.cash-aV;r.paid=q()+120;r.r=y(r.r,20);e.line=b(false,'The envelope went into the drawer with manuscripts. The drawer closed by itself.')end end)()end},
{b(false,'Frighten'),ae(60,function()if a.Odds.hit((a.Odds.scare(d,20+(c.tm==4 and 30 or 0))))then r.hush=q()+180;r.r=H(r.r,-20);e.line=b(false,'For half a year the column will be about the weather.')else r.r=y(-100,r.r-40);e.line=b(false,'The threat was printed. With your name misspelt, on purpose. ')..aZ(d,r,false)end end)},
{b(false,'Remove...'),function()m.j[d]=r;ct(c,'j')()end}})a.bottom(a.back)end
local function bb(f)for j,D in pairs(m.o)do if not D.g and not D.a and not D.f and not D.m and(D.no or 0)<q()then m.o[j]=nil end end
for j,E in pairs(m.gone)do if E<q()-1 then m.gone[j]=nil end end
for j,E in pairs(m.v)do if E<=q()then m.v[j]=nil;if j==l.S(a.hero)then a.log(b(false,'Town Hall'),b(false,'The Town Hall has a new mayor: ')..aa.mayor(l.Cities()[j])..'.')end end end
local d=l.S(a.hero);local c=d and f.alive and e.reporter(d)
if not c then return end
local r=c.j
if as.findTrust(d,c.name)>=55 and r.r<25 then r.r=25;m.j[d]=r end
if a.Street.get().rep>=25 and s(3)==1 then r.r=y(-100,r.r-3);m.j[d]=r end
if r.r~=0 and(r.hush or 0)<q()and s(6)==1 then
if(r.paid or 0)>q()or r.r>=25 then aZ(d,r,true)elseif r.r<=-25 then aZ(d,r,false)end end
end
function e.news()if m.last and q()-m.last.d<7 then return b(false,'The paper: ')..m.last.s end end
t.reg('owner',{reset=function()m=aE();e.at,e.sum,e.line=nil,nil,nil end,week_end=bb,extra=function()return m end,setExtra=function(u)m=aE();for j,I in pairs(u or{})do m[j]=I end end,
deal_cards=function(ap)local d=l.S(a.hero);local p=d and l.Cities()[d];if not p or p.ghost then return end
ap[#ap+1]={b(false,'Notices: houses, firms, land'),a.go('ads')}local c=e.reporter(d);if c then ap[#ap+1]={b(false,'Journalist: ')..c.name,function()e.line=nil;a.screen='press_man'end}end
end,screens={owner=aq,bid=c3,ads=c2,press_man=c5},})
end
