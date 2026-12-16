local u=L17
do
local a=u.V
local Q,K,D,E,S=u.math.fl,u.math.min,u.math.max,u.math.round,u.math.clamp
local b,ab=a.L,a.roll
local o,ac,aI,N,aS,a4,ai,ap,aj=a.World,a.Civic,a.Hero,a.Scene,a.Story,a.Events,a.Items,a.Week,a.Past
local w=N.dice
local function G(L)return b(L[1],L[2])end
local function x()return a.elapsed or 0 end
local function am(d)return o.title(o.Cities()[d])end
local function az(i,be,dL)i.mood=S((i.mood or 60)+be,0,100);i.stress=S((i.stress or 0)+dL,0,100)end
local function aL(d,n)if a.Politics then a.Politics.addFame(d,n)end end
local Z
local function bH()return{hits={},plan=nil,met={}}end
Z=bH()local y={}a.Doom=y
function y.hits()return Z.hits end
local function aN(cz,_,R)local aP,c={[cz]=0},{cz};local l=1
while c[l]do local h=c[l];l=l+1
if _(h)then return h end
if aP[h]<(R or 1)then for p=1,6 do local v=o.near(h,p);if v and not aP[v]then aP[v]=aP[h]+1;c[#c+1]=v end end end
end
end
local W={tsunami={{false,'Tsunami'},{false,'First the sea went out and the children ran to gather fish. Then it came back higher than the roofs. The lower town of {c} is gone.'},150,0.55,45,function(m)return aN(m,function(h)return o.W(h)==0 end)end},
quake={{false,'Earthquake'},{false,'Forty seconds. First the dishes rang, then they fell silent. In {c} one wall of three still stands.'},130,0.62,40,function(m)return aN(m,function(h)return o.T(h)==3 end,2)end},
volcano={{false,'An eruption'},{false,'The mountain the tourists climbed has woken. Over {c} it has been night for three days and grey snow falls.'},170,0.5,35,function(m)return aN(m,function(h)return o.T(h)==3 end)end},
storm={{false,'Hurricane'},{false,'The wind took the roofs off {c} and put them down in the next field, almost in order.'},60,0.85,25,function()return true end},blaze={{false,'The great fire'},{false,'It began in a candle store. By morning half of {c} was gone, and the chimneys stand like a forest.'},100,0.75,30,function(H,r)return r.class>=2 end},
dam={{false,'A burst dam'},{false,'The dam above {c} did not survive the spring. The water came at night and took bridges, gardens and ground floors.'},110,0.7,35,function(m)return aN(m,function(h)return o.W(h)and o.W(h)~=0 or o.T(h)==2 end)end},
stone={{false,'A meteorite'},{false,'At noon there were two suns over {c}. One fell on the market square. Professors are coming from all over the world.'},80,0.8,20,function(m)return ab(m,771,4)==1 end},
}local cZ={'tsunami','quake','volcano','storm','blaze','dam','stone'}y.KIND=W
local function cK(i,n)if i.energy<n+4 then a.err=b(false,'No strength left.');return false end;i.energy=i.energy-n;return true end
local c_={{{false,'Pull people out of the rubble (30 energy)'},function(i,cu)
if not cK(i,30)then return false end
local n=1+w(4);aL(cu.cid,14);az(i,12,8);aI.gainCraft(i,12,3)if aj then aj.add(b(false,'Disaster in ')..am(cu.cid)..b(false,'. People you pulled from the rubble: ')..n..'.')end
a.err=b(false,'People you pulled out: ')..n..b(false,'. One asked if the table was laid.')end},{{false,'Save your own things'},function(i)Z.keep=x();az(i,-6,4);a.err=b(false,'You carried out a suitcase, a cat and somebody\'s samovar.')end},
{{false,'Leave with the refugees'},function(i)i.satiety=D(10,(i.satiety or 50)-15);az(i,-8,6);a.err=b(false,'The road is full of carts. Choose on the map where to go.')end},
}for l,p in pairs(W)do a4.KINDS[l]={weeks=4,care=-1,econ=-4,t=p[1],x=p[2],e={false,'The town lies in ruins for many months: half of the offices are closed, hands are needed, prices and people are angry.'},o=c_}end
function y.strike(bR,d)local p,r,i=W[bR],o.Cities()[d],a.person
if not p or not r or r.ghost then return false end
local aX=o.S(a.hero)==d and not(a.jailed and a.jailed())for h=#aS.mods,1,-1 do local A=aS.mods[h];if A.cid==d and A.ruin then table.remove(aS.mods,h)end end
Z.hits[d]={k=bR,d=x(),y=a.year,n=r.live or r.pop}aS.mods[#aS.mods+1]={cid=d,clean=-5,care=-5,safe=-3,econ=-26,left=p[3],total=p[3],ruin=1}r.basePop=r.basePop or r.pop;r.live=D(40,Q((r.live or r.pop)*p[4]));r.pop=r.live;r.children,r.seniors=nil,nil
local aZ=ai.ownedHome[d];local bs
if aZ then aZ.cond=D(1,(aZ.cond or 5)-3-w(4));aZ.tenant=false;bs=b(false,'Your house is damaged.')end
for H,q in ipairs(a.Biz.firms)do if q.cid==d then q.cond=D(1,q.cond-4);q.stock=Q(q.stock/3);q.idle=2;bs=b(false,'Your business has suffered.')end end
for H,z in ipairs(a.Know.contacts)do if z.cid==d then z.trust=S((z.trust or 20)+(aX and 8 or 0),0,100)end end
a4.spawn(bR,d)a.layerKey=nil
if bs then a.log(b(false,'Losses'),am(d)..': '..bs)end
if aX then
if ai.lease and ai.lease.cid==d and w(2)==1 then ai.lease=nil;ai.syncHousing()end
local dJ=a.Goods and a.Goods.has('safe')and 8 or 0
if w(100)<=p[5]-dJ then i.health=D(4,i.health-14-w(16));a.Body.hurt(i,({'ribs','arm','leg','head'})[w(4)],G(p[1])..'.')end
if i.alive and w(100)<=2 then a.Body.die('luck',G(p[1])..b(false,'. The town had taken two hundred years to build.'));return true end
if aj then aj.add(G(p[1])..': '..am(d)..b(false,'. You were there.'),true)end
end
return true
end
function y.text(d)local m=Z.hits[d]if not m or aj.ruinLevel(d)<=0 then return nil end
return G(W[m.k][1])..', '..m.y,N.say(W[m.k][2],{c=d})..b(false,' Before that ')..a.num(m.n)..b(false,' people lived here.')
end
local dA=aj.ruinText
function aj.ruinText(d)local g,J=y.text(d);if g then return g,J end;return dA(d)end
N.add({dm_omen={thing=true,t={false,'The dogs are leaving'},x={false,'{c}, early morning. The dogs walk away down the road in silence, the cats behind them. No birds since yesterday. The old people watch and pack.'},o={
{{false,'Put money and things in a safe place'},function(i)Z.keep=x();az(i,0,6);return b(false,'The neighbours laughed. One asked if his china could go there too.')end},
{{false,'Go away for a week'},{stress=-2},{false,'Tickets are at the station, the path is on the map. Be quick.'}},{{false,'Warn the town hall'},function(i)if w(10)<=i.stats[5]then Z.warn=true;aL(o.S(a.hero)or 1,8);return b(false,'They listened and opened the cellars. Just in case.')end;return b(false,'The clerk wrote down: "Dogs. Noted."')end}}},
dm_come={t={false,'The town that is not there'},x={false,'You had read about it, but the paper had no smell. {c}: a street begins and has no houses. A queue stands at the well. "Are you here to help or to look?"'},o={
{{false,'Clear the rubble · 25 energy'},function(i)if not cK(i,25)then return false end;local z=o.S(a.hero);aL(z,10);az(i,10,0);for H,A in ipairs(aS.mods)do if A.cid==z and A.ruin then A.left=D(1,A.left-6)end end;return b(false,'By evening a whole street was clear. Under it lay a sign: "Open".')end},
{{false,'Give money for bread · $20'},{cash=-20,fame=12,mood=10,honor=3},{false,'The bread was gone in an hour. You got a piece too.'}},{{false,'Look for things without owners'},function(i)local n=6+w(24);i.cash=i.cash+n;az(i,-14,10);if a.Street then local B=a.Street.get();B.rep=K(100,B.rep+2)end;if w(4)==1 then a.EduLaw.openCase(o.S(a.hero),b(false,'Looting'),60,30,3);return b(false,'Found ')..a.dollars(n)..b(false,'. Then a patrol found you.')end;return b(false,'Found ')..a.dollars(n)..b(false,' in a child\'s money box.')end},
{{false,'Only walk the streets'},{mood=-8},{false,'Chalk on a wall: "We are at aunt\'s. The key is where it was."'}}}},})local dz=ai.onHexEnter
function ai.onHexEnter(m)dz(m)
local z=o.S(m);local c=z and Z.hits[z]if c and aj.ruinLevel(z)>25 and Z.met[z]~=c.d and c.d<x()then Z.met[z]=c.d;if N.push('dm_come',{c=z})then Z.door=true end end
end
function y.door()if Z.door then Z.door=nil;return N.q[1]~=nil end end
local function dd(i)
local V=Z.plan
if V then
if x()<V.d then return end
Z.plan=nil
if V.c==o.S(a.hero)and Z.warn then Z.warn=nil;aL(V.c,15)end
local c9=i.cash
y.strike(V.k,V.c)if i.alive and V.c==o.S(a.hero)and not(Z.keep and x()-Z.keep<15)then local n=K(Q(c9*0.2),150);if n>0 then i.cash=i.cash-n;a.log(b(false,'Losses'),b(false,'Left under the rubble: ')..a.dollars(n))end end
return
end
if x()<60 or w(64)>1 or a4.pending then return end
local ad=o.Cities()local d=w(7)==1 and o.S(a.hero)or w(#ad)local r=ad[d]if r.ghost or aj.ruinLevel(d)>0 then return end
local _={}for H,l in ipairs(cZ)do if W[l][6](r.cells[1],r)then _[#_+1]=l end end
if#_==0 then return end
Z.plan={k=_[w(#_)],c=d,d=x()+7+w(7)}if d==o.S(a.hero)and w(3)>1 then N.push('dm_omen',{c=d})end
end
local O={list={},next=90}local e={}a.Great=e
local af={rail={{false,'A railway'},90,{false,'trains to the very town'},1840},
road={{false,'A highway'},70,{false,'a highway: faster and cheaper travel'},1900},dam={{false,'A dam with a power station'},110,{false,'work and light for the land'},1890},
light={{false,'A lighthouse'},40,{false,'a safe shore and trade'},0},mast={{false,'A radio tower'},60,{false,'fame travels further'},1922},air={{false,'An airport'},100,{false,'planes to the wide world'},1925},
stat={{false,'A monument'},35,{false,'pride and visitors with cameras'},0},park={{false,'A nature reserve'},45,{false,'clean air and silence'},1880},star={{false,'An observatory'},55,{false,'scholars, schools and clear nights'},0},
}local bC={'rail','road','dam','light','mast','air','stat','park','star'}e.WORK=af
local cV={dam={econ=14,clean=-1},light={econ=6,safe=1},mast={econ=4},air={econ=6},stat={econ=5},park={clean=3,econ=2},star={econ=4,care=1},rail={econ=8},road={econ=6}}
function e.mast()for H,k in ipairs(O.list)do if k.k=='mast'and k.e then return true end end end
local function aA(d,l)for H,k in ipairs(O.list)do if k.c==d and(not l or k.k==l)then return k end end end
e.of=aA
local function b4(d,l)local m=o.cityHex(d)if l=='rail'or l=='road'then return m end
local cL={};for H,k in ipairs(O.list)do cL[k.h]=true end
local function a9(h)if o.S(h)or o.W(h)~=nil or cL[h]then return false end;for p=1,6 do local v=o.near(h,p);if v and o.road(h,v)then return false end end;return true end
local cM={light=function(h)return aN(h,function(v)return o.W(v)==0 end)end,star=function(h)return o.T(h)>=2 end,dam=function(h)return o.T(h)>=2 or aN(h,function(v)return o.W(v)end)end,park=function(h)return o.B(h)==1 or o.T(h)==3 end,air=function(h)return o.T(h)==1 end}
return aN(m,function(h)return a9(h)and(not cM[l]or cM[l](h))end,2)end
local function bt(d,l)return o.roadPath(o.cityHex(d),l=='rail'and function(h)local z=o.S(h);return z and z~=d and o.Cities()[z].station end or function(h)local z=o.S(h);return z and z~=d and o.Cities()[z].class>=K(3,o.Cities()[d].class+1)end)end
function e.fits(d,l)local r,k=o.Cities()[d],af[l]if r.ghost or a.year<k[4]or aA(d,l)then return false end
if l=='rail'then return not r.station and bt(d,l)~=nil end
if l=='air'then return not r.air and r.class>=2 and b4(d,l)~=nil end
if l=='road'then return bt(d,l)~=nil end
return b4(d,l)~=nil
end
local function ay(k)return af[k.k][2]end
function e.start(d,l,bd)local k={k=l,c=d,h=b4(d,l),p=0,y=a.year,me=0,st=0,my=bd or nil}O.list[#O.list+1]=k;a.layerKey=nil
a.log(b(false,'Great works'),G(af[l][1])..': '..am(d)..b(false,'. The work has begun.'))
a4.news=G(af[l][1])..': '..am(d)return k
end
local function cl(k)local r=o.Cities()[k.c]if k.k=='rail'then local c=bt(k.c,'rail');if k.r then c=k.r elseif c then k.r=c end;if c then o.layRail(c)end
elseif k.k=='air'then r.air,r.futureAir=true,nil
elseif k.k=='road'and not k.r then k.r=bt(k.c,'road');if k.r then o.paveRoad(k.r,4)end end
end
function e.name(k)return G(af[k.k][1])..(k.nm and' «'..k.nm..'»'or'')end
local function dn(k)k.e=a.year;cl(k)if k.me>=25 then k.nm=a.person.name;aL(k.c,25);az(a.person,20,-15);if aj then aj.add(b(false,'Completed: ')..G(af[k.k][1])..', '..am(k.c)..b(false,'. Your name is on the plaque.'))end end
a.log(b(false,'Great works'),e.name(k)..', '..am(k.c)..b(false,': open. Now there is ')..G(af[k.k][3])..'.')a4.news=e.name(k)..': '..am(k.c);a.layerKey=nil;ac.refresh()if o.S(a.hero)==k.c then N.push('gw_open',{n=G(af[k.k][1]),c=k.c})end
end
local function bf(k,n)k.p=k.p+n;if k.p>=ay(k)and not k.e then dn(k)end end
function e.give(k,n)local i=a.person
if i.cash<n then a.err=b(false,'Not enough money.');return false end
return u.tx(function()i.cash=i.cash-n;k.me=k.me+Q(n/40);a.Purse.note(k.c,n);a.err=b(false,'The money went into concrete. You are in the book of donors.');bf(k,n/e.point(k.c));return true end)
end
function e.point(d)return a.Politics.big(d,100)end
function e.total(d,l)return af[l][2]*e.point(d)end
function e.work(k)local i=a.person
if o.S(a.hero)~=k.c then a.err=b(false,'The site is in ')..am(k.c)..'.';return false end
if k.day==x()then a.err=b(false,'You have worked your shift.');return false end
if i.energy<30 then a.err=b(false,'You need 30 energy.');return false end
if not ap.spend(300)then return false end
return u.tx(function()k.day=x();i.energy=i.energy-26;local a_=6+o.Cities()[k.c].class;i.cash=i.cash+a_;k.me=k.me+1;aI.gainCraft(i,4,1)
a.err=b(false,'A shift on the site: +')..a.dollars(a_)..'. '..G(({{false,'You laid a hundred and twelve bricks and took one out: a hedgehog slept under it.'},{false,'The foreman drew a sun instead of a signature.'},{false,'From the scaffold you can see the next town. It waves its washing.'}})[w(3)])
bf(k,1.5);if w(5)==1 then N.push('gw_'..({'find','risk','song'})[w(3)],{c=k.c,n=G(af[k.k][1])})end
return true
end)end
e.COST=600
function e.propose(d,l)local i=a.person
local bU=a.Politics and a.Politics.mayorCid==d
if#O.list>0 then for H,k in ipairs(O.list)do if k.c==d and not k.e then a.err=b(false,'The town is already building. It cannot carry two great works at once.');return false end end end
if not bU and a.Politics and a.Politics.getFame(d)<25 then a.err=b(false,'They will listen when they know you: fame 25 is needed.');return false end
if i.cash<e.COST then a.err=b(false,'The project and the first payment: ')..a.dollars(e.COST)..'.';return false end
return u.tx(function()i.cash=i.cash-e.COST;local k=e.start(d,l,true);k.me=15;bf(k,12);aL(d,8);a.err=b(false,'The plan is accepted. You drove in the first peg.');return true end)end
local function bK()for H,k in ipairs(O.list)do if k.c==o.S(a.hero)and not k.e then return k end end end
local function a3(n)return function()local k=bK();if k then bf(k,n)end end end
N.add({gw_open={t={false,'The opening'},x={false,'A band, a ribbon, a speech of forty minutes. {n}: done. The scissors are blunt, so a goat bit through the ribbon.'},o={
{{false,'Stand in the front row'},{mood=12,fame=3},{false,'In the photograph you stand next to the goat. The goat is recognised more often.'}},{{false,'Come at night when nobody is there'},{mood=10,stress=-14},{false,'The watchman said: "I like it quiet too."'}}}},
gw_find={t={false,'Under the foundation'},x={false,'The bucket lifted a small chest. Inside is a clay bird, a thousand years old, and it whistles.'},o={{{false,'Give it to the museum'},function(i)a3(-3)();aL(o.S(a.hero)or 1,8);az(i,10,0);return b(false,'Work stopped for a week. The bird whistles under glass if asked.')end},{{false,'Sell it to a dealer'},{cash=35,honor=-3},{false,'The dealer whistled and left faster than usual.'}},{{false,'Wall it in again, for luck'},function()a3(4)();return b(false,'Not one accident since. On windy nights the wall sings.')end}}},
gw_risk={t={false,'The deadline'},x={false,'The foreman whispers: it can be ready for the holiday if nobody waits for the concrete to set.'},o={{{false,'Wait as long as it takes'},function()a3(1)();return b(false,'The concrete set. So did the foreman\'s face, but it softened later.')end},{{false,'Be ready for the holiday'},function(i)if w(2)==1 then a3(10)();return b(false,'It held. You walked round that corner for a long time.')end;a3(-12)();i.health=D(5,i.health-10);return b(false,'The corner sank at night. Luckily at night.')end}}},
gw_song={t={false,'Lunch on the scaffold'},x={false,'Forty people sit on a beam eating onions. Somebody began to sing and the crane stopped to listen.'},o={
{{false,'Join in'},function(i)az(i,12,-12);a3(2)();return b(false,'After lunch the work went to the beat.')end},{{false,'Tell them about the town below'},{fame=4,mood=6},{false,'They listened and pointed: "There is my house."'}}}},
})local ch={dam={{-24,-12,-14,10,14,10,24,-12},{-20,-12,20,-12},{-12,-12,-9,9},{-4,-12,-3,9},{4,-12,3,9},{12,-12,9,9},{-18,15,-9,13,0,16,9,13,18,15},{-12,20,-4,18,4,20,12,18},{-6,-12,-6,-22,6,-22,6,-12}},light={{-6,14,-4,-12,4,-12,6,14,-6,14},{-6,-12,6,-12},{-4,-12,-4,-19,0,-24,4,-19,4,-12},{-5,4,5,4},{-5,-3,5,-3},{8,-16,24,-22},{8,-14,26,-13},{-8,-16,-24,-22},{-8,-14,-26,-13},{-16,16,-8,13,8,13,16,16}},
mast={{-12,16,0,-28,12,16},{-9,6,9,6},{-6,-5,6,-5},{-12,16,9,6,-6,-5,3,-15},{12,16,-9,6,6,-5,-3,-15},{7,-30,11,-25,7,-20},{-7,-30,-11,-25,-7,-20},{12,-34,18,-25,12,-16},{-12,-34,-18,-25,-12,-16}},air={{-26,12,26,12},{-26,17,26,17},{-18,14,-10,14},{-4,14,4,14},{10,14,18,14},{-20,-4,12,-10,20,-14,16,-6,-16,0,-20,-4},{2,-8,-8,-18,-4,-19,8,-9},{0,-4,-6,6,-2,6,7,-5}},
stat={{-12,16,12,16,12,11,-12,11,-12,16},{-7,11,-7,-2,7,-2,7,11},{-3,-2,-4,-14,-1,-18,3,-15,3,-2},{3,-14,12,-24},{-4,-12,-9,-5},{-2,-18,-2,-23,2,-23,2,-18}},park={{-20,14,20,14},{-14,14,-14,2},{-20,4,-14,-14,-8,4,-20,4},{14,14,14,4},{8,6,14,-10,20,6,8,6},{-4,14,-4,4,-8,0,-9,-5},{-4,4,4,3,5,14},{4,3,7,-2,11,-3},{7,-2,5,-8}},
star={{-14,14,-14,0,14,0,14,14,-14,14},{-13,0,-11,-9,-5,-15,5,-15,11,-9,13,0},{2,-14,12,-26,16,-22,7,-12},{-3,14,-3,6,3,6,3,14},{-20,-20,-20,-14},{-23,-17,-17,-17},{22,-34,22,-28},{19,-31,25,-31}},}local ci={dam={{-24,-14,48,4},{-6,-22,12,8},{-18,-10,3,12},{15,-10,3,12}},light={{-5,-19,10,3},{-5,-3,10,7},{-3,-26,6,3}},
mast={{-3,12,6,5},{-1,-31,3,6}},air={{-6,14,12,2},{-14,-4,20,3}},stat={{-12,12,24,4},{-3,-14,6,12},{-7,-1,3,12}},park={{-15,4,3,10},{13,6,3,8},{-4,3,9,3}},star={{-14,3,5,11},{9,3,5,11},{-13,-1,26,3}},crane={{-13,-24,3,40},{-18,-27,9,5},{8,-10,9,7},{8,5,10,5}},
}local b9={{-12,16,-12,-24,18,-24},{-12,-16,-4,-24},{-18,-24,-12,-24},{12,-24,12,-10},{8,-10,16,-10,16,-4,8,-4,8,-10},{-2,16,-2,4,18,4,18,16},{-2,10,18,10},{8,4,8,16},{-20,16,22,16}}local c4={{-22,-16,-18,-24,-20,-32,-14,-40},{-14,-18,-11,-26,-13,-34},{18,-14,21,-22,18,-30,22,-38}}
function e.sign(l,t,s,aQ)for H,c in ipairs(ch[l]or b9)do aQ(t,s,c)end
for H,c in ipairs(ci[l]or ci.crane)do a.ink(t+c[1],s+c[2],c[3],c[4])end
end
function e.busy(h)for H,k in ipairs(O.list)do if k.h==h then return true end end end
local function dC(t,s,c)for l=1,#c-3,2 do a.line(t+c[l],s+c[l+1],t+c[l+2],s+c[l+3])end end
function e.mark(h,t,s,aQ)for H,k in ipairs(O.list)do if k.h==h then
local B=not k.e and b9 or ch[k.k]if B then
local cs,ct=0,0
if k.k=='rail'or k.k=='road'then cs,ct=-30,12 else a.cut(t-24,s-20,48,38)end
e.sign(not k.e and'crane'or k.k,t+cs,s+ct,aQ)end
end end
local z=o.S(h)if z and aj.ruinLevel(z)>10 then
for H,c in ipairs(c4)do aQ(t,s,c)end
a.cut(t+4,s-14,13,15);aQ(t,s,{3,-14,6,-9,4,-5,9,-2,8,2,17,1,15,-6,18,-10});aQ(t,s,{6,2,15,-9});aQ(t,s,{8,-8,14,2})end
end
function e.note(h)for H,k in ipairs(O.list)do if k.h==h and not o.S(h)then return e.name(k)..', '..am(k.c)..'. '..(k.e and b(false,'Opened in ')..k.e..b(false,'. Gives: ')..G(af[k.k][3])or b(false,'Under construction, ready: ')..K(99,Q(k.p/ay(k)*100))..'%')..'.'end end
end
local function aR(i)if not a.noEvents and i.alive then dd(i)end
for H,k in ipairs(O.list)do if not k.e then bf(k,(0.5+o.Cities()[k.c].class*0.22)*(aj.ruinLevel(k.c)>30 and 0.3 or 1))end end
if a.noEvents or x()<O.next then return end
O.next=x()+420+w(420)
local bY=0;for H,k in ipairs(O.list)do if not k.e then bY=bY+1 end end
if bY>=3 or#O.list>=24 then return end
for H=1,12 do
local d=w(5)<=2 and o.S(a.hero)or w(#o.Cities());local l=bC[w(#bC)]if e.fits(d,l)and not(aA(d)and not aA(d).e)then e.start(d,l);return end
end
end
local function db(r)for H,k in ipairs(O.list)do if k.c==r.id then
local M=k.e and cV[k.k]or{econ=7}r.econMod=(r.econMod or 0)+M.econ
for H,t in ipairs({'clean','care','safe'})do if M[t]and r.d[t]then r.d[t]=S(r.d[t]+M[t],1,10)end end
end end
end
local function aw()
local d,i=o.S(a.hero),a.person
if d and o.Cities()[d].ghost then d=nil end
a.header(b(false,'Great works'),b(false,'what stays on the map'))for l,k in ipairs({'dam','light','crane','mast','star','stat','park'})do e.sign(k,42+(l-1)*66,122,dC)end
a.ink(8,140,464,2)a.tabs({b(false,'Built and building'),b(false,'Propose')})if e.sel and O.list[e.sel]then
local k=O.list[e.sel]a.bold(16,212,e.name(k),448,22);a.text(16,242,am(k.c)..(k.e and b(false,' · opened in ')..k.e or b(false,' · begun in ')..k.y),448,18)
a.bar(272,b(false,'Ready'),k.e and 100 or K(99,Q(k.p/ay(k)*100)),100)local s=a.wrap(b(false,'Gives: ')..G(af[k.k][3])..b(false,'. The whole work: ')..a.Purse.short(e.total(k.c,k.k))..b(false,'. Your part: ')..k.me..(k.me>=25 and b(false,'. Your name will be on the plaque.')or b(false,' of 25 to have your name on the plaque.')),306,444,26)+10
if not k.e then
a.btn(8,s,464,60,b(false,'Work a shift · 5 h'),function()e.work(k)end)a.btn(8,s+68,464,60,b(false,'Give money to the works'),function()a.Purse.go('great',k)end)end
a.btn(8,s+136,464,60,b(false,'Show on the map'),function()a.sel,a.center,a.layerKey=k.h,k.h,nil;a.screen='map'end)
a.bottom(function()e.sel=nil end);return
end
if a.filter==1 then
if#O.list==0 then a.wrap(b(false,'Nobody is building anything great yet. Once in a year or two the country starts, or you may propose it yourself.'),220,444,26)end
local g,J=a.pager(620,#O.list,6)for l=g,J do local k=O.list[#O.list+1-l];local s=208+(l-g)*67
a.card(8,s,464,61,function()e.sel=#O.list+1-l end)a.bold(20,s+7,e.name(k),440,19);a.text(20,s+34,am(k.c)..' · '..(k.e and b(false,'since ')..k.e or b(false,'ready: ')..K(99,Q(k.p/ay(k)*100))..'%'),440,17)end
elseif not d then a.wrap(b(false,'You must propose it to a town and there is none here.'),220,444,26)else
local s=a.wrap(am(d)..b(false,'. You pay for the drawings and the papers: $600. The town and the country pay for the work itself, one to three years. Faster if you help.'),210,444,24)+6
e.c=e.c and e.c.d==x()and e.c.i==d and e.c.n==#O.list and e.c or(function()local aa={};for H,l in ipairs(bC)do if e.fits(d,l)then aa[#aa+1]=l end end;return{d=x(),i=d,n=#O.list,l=aa}end)()for H,l in ipairs(e.c.l)do if s<650 then a.btn(8,s,464,44,G(af[l][1]),function()
a.confirm(G(af[l][1])..'?',b(false,'The town gets: ')..G(af[l][3])..b(false,'. The whole work costs ')..a.Purse.short(e.total(d,l))..b(false,'. You pay for the drawings ')..a.dollars(e.COST)..'.',function()if e.propose(d,l)then e.sel=#O.list end end,b(false,'Propose'))end);s=s+49 end end
end
a.bottom(a.back)end
u.reg('great',{reset=function()Z=bH();O={list={},next=90};e.sel,e.c=nil,nil end,week_end=aR,city_mod=db,extra=function()return{q=Z,g=O}end,setExtra=function(t)Z=bH();for l,L in pairs(t.q or{})do Z[l]=L end
O=t.g or{list={},next=x()+90};O.list=O.list or{};e.sel,e.c=nil,nil
if#o.Cities()>0 then for H,k in ipairs(O.list)do if k.e then cl(k)end end end
end,deal_cards=function(al)al[#al+1]={b(false,'Great works of the land'),function()e.sel=nil;a.open('great',1)end}end,screens={great=aw},})
end
do
local a=u.V
local Q,K,D,E,S=u.math.fl,u.math.min,u.math.max,u.math.round,u.math.clamp
local b=a.L
local o,aI,N=a.World,a.Hero,a.Scene
local w=N.dice
local function G(L)return b(L[1],L[2])end
local bz={{false,'An octopus has three hearts and blue blood.'},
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
{false,'Smells bring back memories more strongly than pictures do.'},}local c5={{1826,'Во Франции сделали первый снимок светом. Выдержка несколько часов.','In France the first photograph was made. The exposure took hours.'},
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
}local U={n=0}local e={}a.Facts=e
local function dy()local aa,a7,bi,ad={},nil,nil,0
for l,r in ipairs(o.Cities())do if not r.ghost then aa[#aa+1]=l;ad=ad+r.pop;if not a7 or r.pop>o.Cities()[a7].pop then a7=l end;if not bi or r.pop<o.Cities()[bi].pop then bi=l end end end
local function bX(l)return o.title(o.Cities()[l])end
local c=w(6)if c==1 then return b(false,'The largest place on the map: ')..bX(a7)..', '..a.num(o.Cities()[a7].pop)..b(false,' people.')end
if c==2 then return bX(bi)..b(false,': only ')..a.num(o.Cities()[bi].pop)..b(false,' people live here, and everyone knows whose dog that is.')end
if c==3 then local n=o.country(a.hero);local z=0;for H,l in ipairs(n.ids)do if a.Prison.has(l)then z=z+1 end end;return b(false,'Prisons in your country: ')..z..b(false,'. Other towns send their convicts there.')end
if c==4 then return b(false,'This whole world holds ')..a.num(ad)..b(false,' people. You are one of them.')end
local g=aa[w(#aa)];local r=o.Cities()[g]if c==5 and r.now>0 then return bX(g)..b(false,' is known for this: ')..a.lower(o.product(r,1))..'.'end
local n=0;for H in pairs(a.Doom.hits())do n=n+1 end
return n>0 and b(false,'Towns that lived through a great disaster in your time: ')..n..'.'or b(false,'Old people say the surest omens are printed in the papers, but a day later.')
end
function e.take()U.n=U.n%#bz+1;return U.n%4==0 and dy()or G(bz[(U.n*17+(a.seed or 1))%#bz+1])end
function e.line()local k=Q((a.elapsed or 0)/7);if U.w~=k or not U.s then U.w,U.s=k,e.take()end;return U.s end
local j={{{false,'A fellow traveller'},{false,'A stranger on the bench knows an odd thing: "{n}" He watches whether you believe it.'},true,
{{false,'Tell one of your own'},{mood=8,fame=1},{false,'He wrote it on his cuff.'}},{{false,'Bet $2 on it'},{cash=-2,mood=4},{false,'You went to the library. He was right.'}}},
{{false,'Somebody else\'s umbrella'},{false,'In the morning you took an umbrella in the hall. In the evening you saw it was not yours. A note in the handle: "Return it, it is used to me."'},nil,
{{false,'Return it'},{mood=8,fame=2},{false,'The owner gave you yours. It was used to you too.'}},{{false,'Keep it'},{mood=2,stress=3},{false,'It opens when it likes.'}}},
{{false,'The circus passed'},{false,'An elephant was led down the main street. It stopped at the bakery and stood until they brought a bun.'},nil,
{{false,'Buy it another · $1'},{cash=-1,mood=12},{false,'It put its trunk on your shoulder. The shoulder remembers.'}},{{false,'Go about your business'},{stress=-2},{false,'The elephant was going the same way on business.'}}},
{{false,'A bottle'},{false,'A bottle in a ditch, a map in the bottle: your town, a cross, the words "it was good here".'},nil,{{false,'Find the place'},{mood=12,energy=-10,stress=-8},{false,'A bench, a view of the river, nobody. It was good.'}},{{false,'Dig under the cross'},function(i)if w(3)==1 then i.cash=i.cash+22;return b(false,'A tin and $22. And one more map.')end;i.energy=D(0,i.energy-14);return b(false,'The worms watched with respect.')end}},
{{false,'The post office cat'},{false,'The cat lay down on your letter and will not move. The postmaster says: "He sorts. So it should not be sent."'},nil,
{{false,'Trust the cat'},{mood=7,stress=-6},{false,'A week later you were glad it was not sent.'}},{{false,'Send a telegram · $2'},{cash=-2,mood=3},{false,'The cat lay down on the operator.'}}},
{{false,'A raffle'},{false,'A drum turns in the square. First prize: a live goose. Second prize: two geese.'},nil,{{false,'A ticket for $2'},function(i)if i.cash<2 then a.err=b(false,'You have no $2.');return false end;i.cash=i.cash-2;local R=w(10);if R==1 then i.cash=i.cash+45;return b(false,'You won money, $45. The geese looked relieved.')elseif R<5 then i.rations=(i.rations or 0)+3;return b(false,'A goose. It became three dinners and a long regret.')end;return b(false,'Nothing. The goose winked.')end},{{false,'Just watch'},{mood=5},{false,'Second prize went to the man who had won the first.'}}},
{{false,'The night tuner'},{false,'At two in the night somebody tunes a piano in the empty house opposite. The same note, each time a little truer.'},nil,
{{false,'Go up to the window'},{mood=10,energy=-6},{false,'Nobody there, but the key was still going down.'}},{{false,'Listen and fall asleep'},{energy=12,stress=-10},{false,'In the morning you woke up in tune.'}}},
{{false,'The tower clock'},{false,'The tower clock struck thirteen. The town decided to call that hour a gift.'},nil,{{false,'Spend it asleep'},{energy=15},{false,'The best hour of the month.'}},{{false,'Spend it on a walk'},{mood=12,stress=-6},{false,'Everyone walked and said hello. Tomorrow they will pretend it never was.'}}},
{{false,'A photographer'},{false,'A photographer asks you to stand with a strange family: to make the number even.'},nil,{{false,'Stand with them'},{mood=9,fame=1},{false,'They sent the picture. On the back: "uncle, Peter, we think".'}},{{false,'Decline'},{stress=-1},{false,'They put a chair in your place. It came out best of all.'}}},
{{false,'A duel at chess'},{false,'An old man in the yard has waited for a rival since spring. The board is set, white to move, a nest on the rook.'},nil,
{{false,'Sit down to play'},function(i)if w(12)<=i.stats[4]then i.mood=S((i.mood or 60)+12,0,100);return b(false,'You won without moving the rook. He shook hands with you and the bird.')end;i.mood=S((i.mood or 60)+5,0,100);return b(false,'Mate. "Come in autumn, the chicks will be gone."')end},{{false,'Feed the bird'},{mood=6},{false,'The old man counted it as a move.'}}},
{{false,'A case at the station'},{false,'A porter handed you a case and ran off. Inside are forty left gloves.'},nil,{{false,'Take it to lost property'},{mood=5,fame=2},{false,'Forty right ones have lain there for three years.'}},{{false,'Sell them at the market'},{cash=11,stress=2},{false,'A one-armed man bought them without bargaining.'}}},
{{false,'A snowman'},{false,'At night a snowman appeared in the yard in your hat. The hat is on your head. Now there are two.'},'winter',{{false,'Say hello'},{mood=10},{false,'By spring he had lost weight but kept his bearing.'}},{{false,'Swap hats'},{mood=6,health=1},{false,'His hat is warmer.'}}},
{{false,'Falling stars'},{false,'August, the sky is falling. The neighbours sit on the roof and nobody says what they wished.'},'august',{{false,'Wish for money'},function(i)local n=w(12);i.cash=i.cash+n;return b(false,'In the morning an old coat gave up ')..a.dollars(n)..'.'end},{{false,'Wish for peace'},{stress=-20,mood=8},{false,'It came true at once and lasted until morning.'}}},
}for l,p in ipairs(j)do N.add({['fc_'..l]={thing=true,t=p[1],x=p[2],o={p[4],p[5]}}})end
local function aR(i)if not i.alive then return end
if a.noEvents or N.q[1]or not o.S(a.hero)or a.jailed and a.jailed()or(a.elapsed or 0)<(U.next or 20)or a.Trip and a.Trip.away()then return end
U.next=(a.elapsed or 0)+28+w(30)U.seen=U.seen or{}for H=1,8 do
local l=w(#j);local k=j[l][3];local A=a.current()if not U.seen[l]and(k~='winter'or(A==12 or A<=2)and a.heat(a.hero)<=2)and(k~='august'or A==8)then
local n=0;U.seen[l]=true;for H in pairs(U.seen)do n=n+1 end;if n>=#j-2 then U.seen={[l]=true}end
N.push('fc_'..l,{n=k==true and e.take()or nil});return
end
end
end
local function dc()if U.y==a.year then return end
if not U.y then U.y=a.year;return end
if a.current()<3 then return end
U.y=a.year
for H,s in ipairs(c5)do if s[1]==a.year then a.log(b(false,'The world'),b(s[2],s[3]));if a.Events then a.Events.news=b(s[2],s[3])end end end
end
u.reg('facts',{reset=function()U={n=0}end,week_end=aR,day_step=dc,extra=function()return U end,setExtra=function(t)U=t or{};U.n=U.n or 0 end})
end
do
local a=u.V
local Q,K,D,E,S=u.math.fl,u.math.min,u.math.max,u.math.round,u.math.clamp
local b,ab=a.L,a.roll
local o,ac,aI,N,ap=a.World,a.Civic,a.Hero,a.Scene,a.Week
local w=N.dice
local function G(L)return b(L[1],L[2])end
local function x()return a.elapsed or 0 end
local j
local function aK()return{own={},ipo={}}end
j=aK()local e={}a.Stock=e
function e.get()return j end
local cQ={{false,'Dawn'},{false,'Progress'},{false,'Titan'},{false,'Lind Brothers'},{false,'North'},{false,'Phoenix'},{false,'Orion'},{false,'Hope'},{false,'Granite'},{false,'Mercury'},{false,'Atlas'},{false,'Sunrise'}}
local cf={{false,'crown'},{false,'lira'},{false,'thaler'},{false,'franc'},{false,'dinar'},{false,'peso'},{false,'ducat'},{false,'mark'}}local function cn(n)return'$'..Q(n/100)..'.'..string.format('%02d',n%100)end
function e.name(g)
if g.k=='co'then return'«'..G(cQ[g.b])..'»'end
if g.k=='fx'then return G(cf[(g.c-1)%#cf+1])..' · '..o.title(o.Countries()[g.c])end
return g.k=='bond'and b(false,'State loan')or g.k=='fund'and b(false,'Whole market fund')or b(false,'Digital coin')
end
local function cj(g)if g.k=='co'then return o.product(o.Cities()[g.c],g.u)..', '..o.title(o.Cities()[g.c])end
return g.k=='fx'and b(false,'currency')or g.k=='bond'and b(false,'4% a year, a steady price')or g.k=='fund'and b(false,'a little of every plant')or b(false,'rests on a word of honour')
end
local function bN()if not j.a then
j.a={{k='bond',p=2500,v=2500,h={2500}}}local aP,n={},#o.Cities()for c=1,n do local z=(ab(c,901,n)+c*7)%n+1;local r=o.Cities()[z]if#j.a<11 and not aP[z]and not r.ghost and r.items and r.items[1]then
aP[z]=true;local L=800+ab(z,902,40)*100
j.a[#j.a+1]={k='co',c=z,u=1,b=#j.a,p=E(L*(70+ab(z,903,70))/100),v=L,h={}}end end
if#j.a>4 then j.a[4].x=x()+250+w(300)end
end
local function bP(l)for H,g in ipairs(j.a)do if g.k==l then return true end end end
local function ak(l,z,L)j.a[#j.a+1]={k=l,c=z,p=L,v=L,h={}}end
if a.year>=1971 and not bP('fx')then for z=1,K(6,#o.Countries())do ak('fx',z,40+ab(z,905,30)*12)end end
if a.year>=1976 and not bP('fund')then ak('fund',nil,5000)end
if a.year>=2010 and not bP('coin')then ak('coin',nil,900)end
end
function e.fee()local r=o.city(a.hero)
if a.year>=1998 then return 3 elseif r and not r.ghost and r.class>=3 then return 10 elseif a.year>=1905 and r and not r.ghost then return 25 end end
local cW={{false,'won an order from the navy'},{false,'hired a night shift'},{false,'made a novelty, sold out before noon'},{false,'paid off its debts'}}
local cP={{false,'a fire in the warehouse'},{false,'the director left no address'},{false,'a whole batch was sent back'},{false,'the workers stopped the machines'}}
local function dK(i)bN()local cp=w(420)==1
local P,aV=0,0
for H,g in ipairs(j.a)do
local aH=g.p
if g.k=='co'then
local r=o.Cities()[g.c];local ba=ac.econState(r).id
g.v=D(60,E(g.v*(10000+({boom=g.v<20000 and 14 or 4,stable=6,stagnant=-3,decline=-25})[ba]+w(131)-66)/10000))
if a.Doom and a.Doom.hits()[g.c]and x()-a.Doom.hits()[g.c].d<7 then g.v=E(g.v*0.5);g.p=E(g.p*0.6)end
if w(60)==1 then local b6=w(2)==1;g.v=E(g.v*(b6 and 1.2 or 0.8));g.p=E(g.p*(b6 and 1.1 or 0.88));j.news={d=x(),s=e.name(g)..': '..G((b6 and cW or cP)[w(4)])}end
if g.x then g.p=E(g.p*1.008)+1
if x()>g.x then g.p,g.v,g.x,g.dead=4,60,nil,true;j.news={d=x(),s=e.name(g)..b(false,': there was no plant. Only a gate and a sign.')}end
else g.p=g.p+E((g.v-g.p)*0.05)end
g.p=D(4,E(g.p*(970+w(59))/1000));P=P+g.p;aV=aV+1
elseif g.k=='fx'then g.v=S(E(g.v*(995+w(9))/1000),10,4000);if w(220)==1 then g.v=E(g.v*0.6);j.news={d=x(),s=e.name(g)..b(false,': devalued by decree, on a Friday evening.')}end;g.p=D(5,g.p+E((g.v-g.p)*0.3)+w(5)-3)
elseif g.k=='coin'then g.p=S(E(g.p*(860+w(287))/1000),20,900000)end
if cp and g.k~='bond'and g.k~='fx'then g.p=D(4,E(g.p*0.62))end
g.h[#g.h+1]=aH;if#g.h>24 then table.remove(g.h,1)end
end
for H,g in ipairs(j.a)do if g.k=='fund'and aV>0 then local A=P/aV;if j.mean then g.p=D(50,E(g.p*S(A/j.mean,0.5,1.5)))end end end
j.mean=aV>0 and E(P/aV)or nil
if cp then j.news={d=x(),s=b(false,'The exchange has crashed. Brokers are counting what a pencil costs.')}end
if j.news and j.news.d==x()and next(j.own)then a.log(b(false,'Exchange'),j.news.s)end
j.q=(j.q or 0)+1
if j.q>=13 then j.q=0;local X=0
for h,f in pairs(j.own)do local g=j.a[h];if g and f.n>0 then if g.k=='bond'then X=X+f.n*25 elseif g.k=='co'and not g.dead and not g.x then X=X+f.n*g.v*0.009 elseif g.k=='fund'then X=X+f.n*g.p*0.007 end end end
X=E(X/100);if X>0 then i.cash=i.cash+X;a.log(b(false,'Exchange'),b(false,'Dividends and interest: ')..a.dollars(X)..'.')end
end
end
function e.buy(h,dw)local g,i,aD=j.a[h],a.person,e.fee()if not aD then a.err=b(false,'No broker can be reached from here.');return false end
local cH=g.p*(1+aD/1000)local f=j.own[h]or{n=0,b=0}local n=K(Q(K(dw,i.cash)*100/cH),Q(800000/g.p)-f.n)
if n<1 then a.err=b(false,'Not enough for a single one, or no more are sold to you.');return false end
return u.tx(function()local z=K(i.cash,math.ceil(n*cH/100));i.cash=i.cash-z;f.n=f.n+n;f.b=f.b+z;j.own[h]=f
a.err=b(false,'Bought: ')..n..b(false,' for ')..a.dollars(z)..'.';aI.gainCraft(i,11,w(4)==1 and 1 or 0);return true
end)end
function e.sell(h,cG)local g,i,f,aD=j.a[h],a.person,j.own[h],e.fee()if not aD or not f or f.n<1 then a.err=b(false,'Cannot sell now.');return false end
return u.tx(function()local n=cG and D(1,Q(f.n*cG))or f.n;local X=Q(n*g.p*(1-aD/1000)/100);local bG=E(f.b*n/f.n)i.cash=i.cash+X;f.n=f.n-n;f.b=f.b-bG;if f.n<1 then j.own[h]=nil end
a.err=b(false,'Sold for ')..a.dollars(X)..(X>=bG and b(false,', profit ')or b(false,', loss '))..a.dollars(math.abs(X-bG))..'.';return true
end)end
function e.look(h)local g,i=j.a[h],a.person
if o.S(a.hero)~=g.c then a.err=b(false,'The plant is in ')..o.title(o.Cities()[g.c])..'.';return false end
if not ap.spend(120)then return false end
return u.tx(function()g.s=x();g.r=g.x and 0 or E(g.v*100/g.p);i.energy=D(0,i.energy-8);return true end)
end
function e.seen(g)if not g.s or x()-g.s>120 then return b(false,'Shares in the paper are one thing, the plant is another. Go and see for yourself.')end
if g.r==0 then return b(false,'You saw fresh gates and a sign, behind them waste ground and a watchman. The machines are painted on the fence.')end
return g.r>=115 and b(false,'You saw three shifts, a queue of lorries, laughter in the canteen. The shares are cheaper than the plant.')or g.r<=87 and b(false,'You saw half the shops locked and a director with a new motor car. The shares are too dear.')
or b(false,'You saw an ordinary plant and ordinary smoke. The price is fair.')end
function e.expose(h)local g,i=j.a[h],a.person
if not(g.x and g.s and x()-g.s<=120)then return false end
return u.tx(function()g.p,g.v,g.x,g.dead=4,60,nil,true;i.cash=i.cash+60;a.Politics.addFame(o.S(a.hero)or g.c,10);a.err=b(false,'The paper printed the photo of the fence. You get $60 and fame +10.');if a.Past then a.Past.add(b(false,'You exposed a plant that never was: ')..e.name(g)..'.')end;return true end)
end
function e.worth(q)return D(0,a.Biz.liquidationValue(q))+D(0,E((j.avg and j.avg[q.id]or q.lastProfit or 0)*45))end
function e.issue(q,by)local k=e.worth(q)if q.illegal then a.err=b(false,'An illegal workshop is not listed.');return false end
if k<5000 then a.err=b(false,'The exchange lists firms from $5000. Yours makes ')..a.dollars(k)..'.';return false end
local c=j.ipo[q.id]or{s=0,m=60}if c.s+by>80 then a.err=b(false,'No more than 80% can be sold.');return false end
return u.tx(function()local X=E(k*by/100*0.92);a.person.cash=a.person.cash+X;c.s=c.s+by;j.ipo[q.id]=c
a.err=b(false,'The issue is sold. You get ')..a.dollars(X)..'.'a.log(b(false,'Exchange'),q.name..b(false,': shares sold ')..c.s..'%.');if a.Past and c.s==by then a.Past.add(q.name..b(false,' went public.'),true)end;return true
end)end
function e.buyback(q)local c,i=j.ipo[q.id],a.person;local z=E(e.worth(q)*c.s/100*1.1)if i.cash<z then a.err=b(false,'You need ')..a.dollars(z)..'.';return false end
return u.tx(function()i.cash=i.cash-z;j.ipo[q.id]=nil;return true end)end
local dI=a.Biz.closeAndSellFirm
function a.Biz.closeAndSellFirm(cB)local q=a.Biz.firms[cB];local c=q and j.ipo[q.id];local k=c and a.Biz.liquidationValue(q)local _,X=dI(cB)if _ and c then a.person.cash=D(0,a.person.cash-E(k*c.s/100));j.ipo[q.id]=nil end
return _,X
end
local function dq(i,ag)j.avg=j.avg or{}for l=#a.Biz.firms,1,-1 do local q=a.Biz.firms[l]j.avg[q.id]=E((j.avg[q.id]or q.lastProfit or 0)*0.85+(q.lastProfit or 0)*0.15)local c=j.ipo[q.id]if c then
local cr=E(D(0,q.lastProfit or 0)*c.s/100);local g=K(cr,D(0,q.cash));q.cash=q.cash-g;i.cash=D(0,i.cash-(cr-g))
c.m=S(c.m+((q.lastProfit or 0)>0 and 1 or-3),0,100)if c.s>50 and c.m<15 then
local B=q.name..b(false,': the shareholders removed you and paid you your part.');a.Biz.closeAndSellFirm(l);a.log(b(false,'Exchange'),B);if ag then ag.stopReason=B end
elseif not a.noEvents and not N.q[1]and w(40)==1 and o.S(a.hero)then N.push('sx_meet',{f=q.id,n=q.name})end
end
end
end
local function be(g,n)local c=j.ipo[g.f];if c then c.m=S(c.m+n,0,100)end end
N.add({sx_meet={t={false,'The shareholders meet'},x={false,'{n}. Forty people with five shares and ten questions each. The first: why are there no sandwiches.'},o={
{{false,'Serve sandwiches · $10'},function(i,g)if i.cash<10 then a.err=b(false,'You need $10.');return false end;i.cash=i.cash-10;be(g,12);return b(false,'The other questions were dropped unanimously.')end},
{{false,'Show an honest report'},function(i,g)be(g,w(2)==1 and 10 or-4);i.stress=K(100,i.stress+4);return b(false,'The figures were read aloud. One old lady found an error of one cent.')end},
{{false,'Promise mountains of gold'},function(i,g)be(g,16);i.stress=K(100,i.stress+10);return b(false,'They applauded standing. Now you must find the mountains.')end}}},
sx_tip={t={false,'A whisper at the desk'},x={false,'The broker leans over: "{n}. Do not ask how I know. Tomorrow everybody will."'},o={{{false,'Buy for $30'},function(i,g)bN();local c=j.a[g.i or 2];if i.cash<30 then a.err=b(false,'You need $30.');return false end;if w(100)<=45 then c.p=E(c.p*1.25)else c.p=E(c.p*0.8)end;i.cash=i.cash-30;local f=j.own[g.i or 2]or{n=0,b=0};local n=D(1,Q(3000/c.p));f.n,f.b=f.n+n,f.b+30;j.own[g.i or 2]=f;return b(false,'You bought. So did the broker: from you.')end},
{{false,'Thank him and leave'},{stress=-2},{false,'By evening he was whispering it to the whole hall.'}}}}})local function co(g,t,s,k,m)local n=#g.h+1;local aM,aY=g.p,g.p
for H,c in ipairs(g.h)do aM,aY=K(aM,c),D(aY,c)end
if aY-aM<g.p*0.06 then aM,aY=aM-g.p*0.05,aY+g.p*0.05 end
local bu,b_
for l=1,n do local c=g.h[l]or g.p;local bD,bE=t+E((l-1)*k/D(1,n-1)),s+m-E((c-aM)*m/D(1,aY-aM));if bu then a.line(bu,b_,bD,bE);a.line(bu,b_+1,bD,bE+1)end;bu,b_=bD,bE end
end
local function a0(g)local f=g.h[D(1,#g.h-3)]or g.p;local n=E((g.p-f)*100/D(1,f));return(n>0 and'+'or'')..n..'%'end
local function dh(h)local g,i,aD,f=j.a[h],a.person,e.fee(),j.own[h]a.header(e.name(g),cj(g))a.bold(16,82,cn(g.p),200,28);a.text(230,90,b(false,'in a month ')..a0(g),230,18)a.box(14,124,452,130);co(g,20,132,440,114)a.text(16,264,f and(b(false,'You hold ')..f.n..b(false,' worth ')..a.dollars(Q(f.n*g.p/100))..b(false,', paid ')..a.dollars(f.b))or b(false,'You hold none'),448,18)
a.text(16,290,aD and b(false,'Broker\'s fee ')..aD/10 ..'%'or b(false,'The exchange is in big towns. No trading from here.'),448,17)local s=318
if g.k=='co'then s=a.wrap(e.seen(g),s,444,24,3)+6
a.btn(8,406,228,50,b(false,'See the plant · 2 h'),function()e.look(h)end)if g.x and g.r==0 and g.s and x()-g.s<=120 then a.btn(244,406,228,50,b(false,'Tell the paper'),function()e.expose(h)end)else a.btn(244,406,228,50,b(false,'Where it is'),function()local z=o.cityHex(g.c);a.center,a.sel,a.layerKey=z,z,nil;a.screen='map'end)end
end
for l,A in ipairs({25,100,500})do a.btn(8+(l-1)*156,470,152,54,b(false,'For ')..a.dollars(A),function()e.buy(h,A)end)end
a.btn(8,530,464,50,b(false,'Buy for all: ')..a.dollars(i.cash),function()a.confirm(b(false,'Put in everything?'),b(false,'There will be nothing for food and rent until you sell.'),function()e.buy(h,i.cash)end,b(false,'Buy'))end)
if f then a.btn(8,590,228,54,b(false,'Sell half'),function()e.sell(h,0.5)end);a.btn(244,590,228,54,b(false,'Sell all'),function()e.sell(h)end)end
a.bottom(function()j.i=nil end)end
local function aw()bN()if j.i and j.a[j.i]then return dh(j.i)end
a.header(b(false,'The exchange'),b(false,'shares, loans, currencies'))local P=0;for h,f in pairs(j.own)do if j.a[h]then P=P+Q(f.n*j.a[h].p/100)end end
a.bold(16,80,b(false,'Your papers are worth ')..a.dollars(P),448,20)
a.tabs({b(false,'Market'),b(false,'Mine'),b(false,'My issue')})if a.filter==3 then
local g,J=a.pager(628,#a.Biz.firms,3);local s=204
if#a.Biz.firms==0 then a.wrap(b(false,'When you own a plant or a shop you may sell a part of it to people. Money at once, but the profit is shared, and giving away more than half is dangerous: they may dismiss you.'),220,444,26)end
for l=g,J do local q=a.Biz.firms[l];local c=j.ipo[q.id]a.card(8,s,464,130);a.bold(20,s+8,q.name,440,19)a.text(20,s+36,b(false,'The firm is worth ')..a.dollars(e.worth(q))..(c and b(false,' · sold ')..c.s..b(false,'% · mood ')..c.m or''),440,17)
for v,B in ipairs({10,25,40})do a.btn(16+(v-1)*112,s+70,106,50,B..'%',function()a.confirm(b(false,'Sell shares: ')..B..'%?',b(false,'You get ')..a.dollars(E(e.worth(q)*B/100*0.92))..b(false,'. This part of the profit will go to people every week.'),function()e.issue(q,B)end,b(false,'Issue'))end)end
if c then a.btn(352,s+70,112,50,b(false,'Buy back'),function()a.confirm(b(false,'Buy the shares back?'),a.dollars(E(e.worth(q)*c.s/100*1.1))..'.',function()e.buyback(q)end,b(false,'Buy'))end)end
s=s+138 end
a.bottom(a.back);return
end
local I={}for h,g in ipairs(j.a)do if a.filter==1 or j.own[h]then I[#I+1]=h end end
if#I==0 then a.wrap(b(false,'No papers yet. The calmest is the state loan.'),220,444,26)end
local g,J=a.pager(628,#I,6)
for l=g,J do local h=I[l];local c=j.a[h];local s=200+(l-g)*66
a.card(8,s,464,61,function()j.i=h end)a.bold(18,s+7,e.name(c),250,18);a.text(18,s+34,j.own[h]and b(false,'you hold ')..j.own[h].n..' · '..a.dollars(Q(j.own[h].n*c.p/100))or cj(c),262,15)
co(c,286,s+10,76,40);a.bold(374,s+8,cn(c.p),94,17);a.text(374,s+34,a0(c),90,16)end
if j.news and x()-j.news.d<14 then a.text(16,602,j.news.s,448,16)end
a.bottom(a.back)end
u.reg('stock',{reset=function()j=aK()end,week_end=function(i,ag)
if not i.alive then return end
dK(i);dq(i,ag)if next(j.own)and not a.noEvents and not N.q[1]and w(30)==1 and e.fee()and o.S(a.hero)then local h=1+w(K(9,#j.a-1));if j.a[h].k=='co'and not j.a[h].dead then N.push('sx_tip',{i=h,n=e.name(j.a[h])})end end
end,extra=function()return j end,setExtra=function(t)j=aK();for l,L in pairs(t)do j[l]=L end end,deal_cards=function(al)al[#al+1]={b(false,'The exchange: shares, loans, currencies'),function()j.i=nil;a.open('stock',1)end}end,
screens={stock=aw},})
end
do
local a=u.V
local K,D,S=u.math.min,u.math.max,u.math.clamp
local b,ab=a.L,a.roll
local o,ac,C,aU,N=a.World,a.Civic,a.Town,a.Works,a.Scene
local w=N.dice
local function G(L)return b(L[1],L[2])end
local function x()return a.elapsed or 0 end
local au={log={}}local e={}a.Alive=e
local bB={{false,'A monument to the station cat'},{false,'A monument to the unknown street sweeper'},{false,'A bronze rider without a horse'},{false,'A monument to the first tram'},
{false,'A girl with an umbrella'},{false,'A monument to the letter Yo'},{false,'The granite loaf'},{false,'A monument to those who wait'}}function e.monument(n)return G(bB[(n-1)%#bB+1])end
local cg={flat={false,'a block of flats'},bc={false,'a business centre'},['13']={false,'a new plant'},sq={false,'a square'},['9']={false,'a monument'}}local bl={[13]={false,'a plant'},[19]={false,'a shop'},[20]={false,'an office'}}
local function bg(d)local R=C.own[d];if not R then R={};C.own[d]=R end;return R end
local function aG(d,aW)local T=C.plan(d);local I={}for h=1,T.n do if aW(T[h],h)then I[#I+1]=h end end
if#I>0 then local h=I[w(#I)];return h,T[h]end
end
local function b3(d,B)table.insert(au.log,1,{c=d,d=x(),s=B});au.log[13]=nil
if d==o.S(a.hero)then a.log(b(false,'The town'),B)end
end
local function bI(d,h,Y)local bW=Y=='9'and w(#bB)or nil
bg(d)[h]={k='m',s=Y,w=({['9']=6,sq=5,flat=14,bc=20})[Y]or 16,ci=1,mn=bW}
return bW and e.monument(bW)or G(cg[Y])end
local function cw(f)return f.t=='park'or f.t=='own'and f.o.k=='m'and not f.o.w and(f.o.s=='park'or f.o.s=='sq'or f.o.s=='9')or f.t=='obj'and f.k==9 and f.u>1 end
local function bF(f)return f.t=='free'or f.t=='ruin'or f.t=='field'or f.t=='wood'or f.t=='own'and f.o.k=='clear'end
local function cO(d)local z=o.Cities()[d].class
local aa={'flat'}if z>=2 then aa[2]='13'end
if z>=3 and a.year>=1925 then aa[#aa+1]='bc';aa[#aa+1]='bc'end
return aa[w(#aa)]end
function e.replace(d,h,Y)local f=C.plan(d)[h]if not f or not cw(f)then return end
local aH=a.lower(C.nameOf(d,h))aU.drop(d,f);local B=bI(d,h,Y)b3(d,b(false,'Pulled down: ')..aH..b(false,'. In its place comes ')..B..'.')C.touch();ac.refresh()end
local as={}function as.fix(d)
local h,f=aG(d,function(f)return f.t=='house'and(f.c or 5)<=6 end);if not h then return end
bg(d)[h]={k='alt',tt='house',cc=K(10,(f.c or 5)+3)}return b(false,'An old house was repaired. The tenants look for their windows.')
end
function as.new(d)local h=aG(d,bF);if h then return b(false,'Work began: ')..bI(d,h,cO(d))..'.'end end
function as.mon(d)local h=aG(d,bF);if h then return b(false,'Soon to open: ')..bI(d,h,w(2)==1 and'9'or'sq')..'.'end end
function as.open(d)for l,p in pairs(aU.gone[d]or{})do local n=tonumber(l:match('^(%d+):'))if p~='x'and bl[n]then aU.gone[d][l]=nil;return b(false,'Open again: ')..G(bl[n])..'.'end end
end
function as.green(d)local h,f=aG(d,cw);if not h then return end
local Y=cO(d)if d==o.S(a.hero)and not a.noEvents and not N.q[1]and not(a.jailed and a.jailed())then N.push('al_green',{c=d,i=h,k=Y,m=G(cg[Y]),n=C.nameOf(d,h)});return end
e.replace(d,h,Y)end
function as.void(d)local h=aG(d,function(f)return f.t=='house'and(f.c or 5)<=7 end);if not h then return end
bg(d)[h]={k='alt',tt='ruin'}return b(false,'One more house stands empty. Boards in the windows, a cat on the steps.')end
function as.worn(d)local h,f=aG(d,function(f)return f.t=='house'and(f.c or 5)>=4 end);if not h then return end
bg(d)[h]={k='alt',tt='house',cc=D(1,(f.c or 5)-2)}end
function as.shut(d)local h,f=aG(d,function(f)return f.t=='obj'and f.open and bl[f.k]and f.u>1 end);if not h then return end
aU.gone[d]=aU.gone[d]or{};aU.gone[d][f.k..':'..f.u]=x()
return b(false,'Abandoned: ')..G(bl[f.k])..b(false,'. The watchman stayed, out of habit.')end
function as.lose(d)local h,f=aG(d,function(f)return f.t=='own'and f.o.k=='m'and f.o.ci and not f.o.w and(f.o.s=='9'or f.o.s=='sq')end);if not h then return end
local B=a.lower(C.nameOf(d,h));bg(d)[h]={k='clear'}return b(false,'Taken apart for stone: ')..B..'.'end
local ca,b8={'fix','fix','new','new','mon','open','green'},{'void','shut','worn','worn','lose'}function e.change(d,ae)
local r=o.Cities()[d]if not r or r.ghost then return end
local ba=ac.econState(r).id
local n=0;for H,f in pairs(C.own[d]or{})do if f.k=='alt'or f.ci then n=n+1 end end
local aE=ba=='boom'or ba=='stable'and w(3)>1 or ba=='stagnant'and w(4)==1
ae=ae or aE and ca[w(#ca)]or not aE and b8[w(#b8)]
if n>=16 and ae~='green'and ae~='lose'and ae~='open'then return end
if ae=='new'or ae=='mon'then
local a9,T=0,C.plan(d);for h=1,T.n do if bF(T[h])then a9=a9+1 end end
if a9<5 then return end
end
local B=as[ae](d)if B then b3(d,B)end
C.touch();if ae=='shut'or ae=='open'then ac.refresh()end
return B
end
function e.news()local V=au.log[1];if V and x()-V.d<7 then return o.title(o.Cities()[V.c])..': '..V.s end end
function e.last(d)for H,V in ipairs(au.log)do if V.c==d then return V.s end end end
local function b1(g)e.replace(g.c,g.i,g.k)end
N.add({al_green={t={false,'Pegs in the grass'},x={false,'{n}. Men with a tape measure walk the grass. Instead there will be {m}. An old woman on the bench asks if she may finish sitting.'},o={
{{false,'Collect signatures'},function(i,g)i.energy=D(0,i.energy-16)if w(100)<=35+i.stats[5]*4+K(25,a.Politics.getFame(g.c)/3)then a.Politics.addFame(g.c,5);i.mood=K(100,(i.mood or 60)+10);b3(g.c,b(false,'The works were cancelled: people saved the green.'));return b(false,'Even the man with the tape signed. The pegs were pulled out, the bench was painted.')end
b1(g);return b(false,'The signatures were accepted, filed and built over.')end},{{false,'Sign on with the builders'},function(i,g)b1(g);i.cash=i.cash+14;i.energy=D(0,i.energy-20);return b(false,'Two days of work, $14. The old woman got a chair by the fence.')end},
{{false,'Walk past'},function(H,g)b1(g);return b(false,'In a week you could not recall what had grown there.')end}}}})u.reg('alive',{reset=function()au={log={}}end,week_end=function(i)
if not i.alive then return end
local d,n=o.S(a.hero),#o.Cities()if d and w(3)==1 then e.change(d)end
for H=1,2 do local z=w(n);if z~=d then e.change(z)end end
end,extra=function()return au end,setExtra=function(t)au=t or{};au.log=au.log or{}end,})
end
do
local a=u.V
local Q,K,D,E=u.math.fl,u.math.min,u.math.max,u.math.round
local b=a.L
local o,ac,C,ai=a.World,a.Civic,a.Town,a.Items
local function G(L)return b(L[1],L[2])end
local e={}a.Block=e
local aT={{{false,'Flats'},1,0.9,1,0,1},{{false,'Shop'},1.9,1.2,0.6,0.06,1},{{false,'Restaurant'},1.6,1.1,0.85,0.12,2},{{false,'Café, bakery'},1.7,1.2,0.6,0.03,1},
{{false,'Offices'},1.5,0.9,1.1,0.07,2},{{false,'Workshop'},1.6,1.1,0.4,0.08,1},{{false,'Hotel'},1.2,0.8,1.1,0.1,2},{{false,'Empty'},0,1,1,0,1},}e.USE=aT
local bk=9
local function b7(F)return F==bk and b(false,'Your rooms')or G(aT[F][1])end
local bA={shop=2,rest=3,cafe=4,office=5,work=6,hotel=7}local function aO(F)return{F,F,F}end
local function cI(d)return(ai.weeklyRoomRent(o.Cities()[d])or 6)/5 end
function e.fit(d,F)return(o.Cities()[d].class or 1)>=aT[F][6]end
function e.grid(d,h)
local f=C.own[d]and C.own[d][h]if not f or f.w then return nil end
if not f.g then
if f.k=='rent'then f.g={aO(1),aO(1),aO(1)}elseif f.k=='home'then local m=a.Works.homeAt(d,h);local n=m and a.Home.shape and#a.Home.shape(m)or 1;f.g={};for q=1,D(1,K(5,n))do f.g[q]=aO(bk)end
else return nil end
end
return f.g,f
end
function e.made(f)local F=bA[f.k:sub(3)]or 1
f.k='block';f.g={aO(F)}f.g[2]=aO(F==2 and 1 or F==4 and 1 or F==6 and 5 or F)if F==5 or F==7 then f.g[3]=aO(F)end
end
function e.name(f)if f.k~='block'then return b(false,'Building: ')..a.lower(b7(bA[f.k:sub(3)]or 1))end
local n,aJ={},8
for H,R in ipairs(f.g)do for H,F in ipairs(R)do F=math.abs(F);n[F]=(n[F]or 0)+1;if F~=8 and n[F]>(n[aJ]or 0)then aJ=F end end end
return b(false,'Your building: ')..a.lower(b7(aJ))end
function e.income(d,f)local n,P,cD,r={},0,false,o.Cities()[d]
for H,R in ipairs(f.g)do for H,F in ipairs(R)do if F>0 then n[F]=(n[F]or 0)+1;if F==6 then cD=true end end end end
for q,R in ipairs(f.g)do for H,F in ipairs(R)do
local p=aT[F]if p and e.fit(d,F)then P=P+p[2]*(q==1 and p[3]or p[4])*(1+K(8,n[F]-1)*p[5])*((cD and(F==1 or F==7))and 0.75 or 1)end
end end
local bT=0;for H,c in pairs(C.own[d]or{})do if c.g and not c.w then bT=bT+1 end end
return E(P*cI(d)*(ac.econState(r).mult or 1)/(1+D(0,bT-1)*0.12))end
function e.week(i,ag)local ad=0
for d,aZ in pairs(C.own)do for H,f in pairs(aZ)do if f.g and not f.w then
ad=ad+e.income(d,f)for H,R in ipairs(f.g)do for l,F in ipairs(R)do if F<0 then R[l]=-F end end end
end end end
ad=E(ad-D(0,ad-250)*0.4);i.cash=i.cash+ad
if ag and ad>0 then ag.earned=(ag.earned or 0)+ad end
end
function e.fitCost(d,F)return D(4,E(cI(d)*(F==8 and 3 or 15)*D(1,aT[F][2])))end
function e.set(d,h,q,l,F,ad)local M,f=e.grid(d,h)if not M or not M[q]then return false end
if not e.fit(d,F)then a.err=b(false,'The town is too small for it.');return false end
if F==6 and q>1 then a.err=b(false,'Machines stand on the ground floor only.');return false end
local n,bd=0,0
for c,R in ipairs(M)do for v,t in ipairs(R)do local cA=c==q and(ad or v==l);if cA and math.abs(t)~=F then n=n+1 end;if t==bk and not cA then bd=bd+1 end end end
if n==0 then return false end
if f.k=='home'and bd==0 then a.err=b(false,'Keep one room: you live here.');return false end
local ah=n*e.fitCost(d,F)if a.person.cash<ah then a.err=b(false,'You need ')..a.dollars(ah)..'.';return false end
return u.tx(function()a.person.cash=a.person.cash-ah
for v=1,3 do if ad or v==l then if math.abs(M[q][v])~=F then M[q][v]=-F end end end
f.c=(f.c or 0)+E(ah/2);C.touch();return true
end)end
function e.floorCost(d,M)return E((ai.homePrice(o.Cities()[d])or 400)*(0.2+#M*0.03))end
function e.maxFloors(d)return K(5,2+(o.Cities()[d].class or 1))end
function e.addFloor(d,h)
local M,f=e.grid(d,h);local i=a.person
if#M>=e.maxFloors(d)then a.err=b(false,'Nothing higher is allowed here.');return false end
local ah=e.floorCost(d,M)if i.cash<ah then a.err=b(false,'You need ')..a.dollars(ah)..'.';return false end
return u.tx(function()i.cash=i.cash-ah;M[#M+1]={-8,-8,-8};f.c=(f.c or 0)+E(ah*0.6);C.touch();return true end)end
function e.takeCost(d)return E((ai.homePrice(o.Cities()[d])or 400)*0.3)end
function e.take(d,h)local f,i=C.own[d][h],a.person
if f.k~='lot'or f.b~='house'and f.b~='bld'then return false end
local ah=e.takeCost(d)if i.cash<ah then a.err=b(false,'You need ')..a.dollars(ah)..'.';return false end
return u.tx(function()i.cash=i.cash-ah
local M={};for q=1,K(e.maxFloors(d),f.b=='bld'and 3 or 2)do M[q]={-8,-8,-8}end
C.own[d][h]={k='block',g=M,c=(f.c or 0)+ah};C.touch();e.open(d,h);return true
end)end
function e.has(d)for H,f in pairs(C.own[d]or{})do if f.g and f.k~='home'and not f.w then return true end end return false end
function e.open(d,h)e.at={d,h};e.f,e.k,e.all=1,1,true;a.screen='block'end
local function da(t,s,k,m,F,dS)a.box(t,s,k,m)local g=math.abs(F)if F<0 then for c=1,5 do a.line(t+c*22,s+m,t+c*22+18,s)end;a.cut(t+6,s+m/2-13,k-12,26)elseif g==1 or g==7 or g==bk then for c=0,2 do a.box(t+16+c*42,s+6,22,15);a.line(t+27+c*42,s+6,t+27+c*42,s+21)end
elseif g==5 then a.box(t+8,s+5,k-16,16);for c=1,7 do a.line(t+8+c*16,s+5,t+8+c*16,s+21)end
elseif g==6 then for c=0,3 do a.line(t+10+c*32,s+21,t+10+c*32,s+6);a.line(t+10+c*32,s+6,t+42+c*32,s+21)end
elseif g<8 then for c=0,7 do if c%2==0 then a.ink(t+8+c*16,s+5,16,8)else a.box(t+8+c*16,s+5,17,8)end end;a.line(t+8,s+21,t+k-8,s+21)end
a.text(t+3,s+m-25,b7(g),k-6,16,true)end
local function aw()local d,h=e.at and e.at[1],e.at and e.at[2]local M,f=nil,nil
if d then M,f=e.grid(d,h)end
if not M then a.screen='town';return end
e.f=K(e.f or 1,#M)a.header(f.k=='home'and b(false,'Your house by floors')or f.k=='rent'and b(false,'Tenement')or e.name(f),o.title(o.Cities()[d])..b(false,' · a week ')..a.dollars(e.income(d,f)))
local m=58;local b5=96+(5-#M)*m/2
a.ink(16,b5-8,448,5)for q=#M,1,-1 do local s=b5+(#M-q)*m
for l=1,3 do local t=20+(l-1)*147
da(t,s,146,m,M[q][l],q==1)if e.f==q and(e.all or e.k==l)then a.box(t+2,s+2,142,m-4);a.box(t+3,s+3,140,m-6)end
a.hit(t,s,146,m,function()if e.f==q and e.k==l then e.all=not e.all end;e.f,e.k=q,l end,b(false,'Floor ')..q)
end
end
a.ink(6,b5+#M*m,468,4)a.text(16,398,(e.all and b(false,'Floor ')..e.f or b(false,'Floor ')..e.f..b(false,', room ')..e.k)..b(false,'. Tap again: whole floor or one room.'),448,16)for F=1,8 do local t,s=8+(F-1)%2*236,424+Q((F-1)/2)*50
a.btn(t,s,228,45,G(aT[F][1])..' · '..a.dollars(e.fitCost(d,F)*(e.all and 3 or 1)),function()e.set(d,h,e.f,e.k,F,e.all)end)end
a.btn(8,628,464,50,#M>=e.maxFloors(d)and b(false,'No higher here')or b(false,'Add a floor · ')..a.dollars(e.floorCost(d,M)),function()e.addFloor(d,h)end)
a.bottom(function()a.screen='town'end)end
local ce={{'home',{false,'A house to live in'}},{'rent',{false,'Tenement'}},{'g:shop',{false,'Shop with flats above'}},{'g:rest',{false,'Restaurant on two floors'}},{'g:cafe',{false,'Café or bakery'}},
{'g:office',{false,'Office building'}},{'g:work',{false,'Workshop with an office'}},{'g:hotel',{false,'Hotel'}}}function e.label(Y)for H,p in ipairs(ce)do if p[1]==Y then return a.lower(G(p[2]))end end return Y end
function e.price(d,Y)local k=ai.homePrice(o.Cities()[d])or 400;return E(k*(({['g:shop']=0.9,['g:cafe']=0.85,['g:rest']=1,['g:work']=0.8})[Y]or 1.35))end
function e.raise(d,h)e.at={d,h};a.screen='raise'end
local function dj()local d,h=e.at and e.at[1],e.at and e.at[2]
local f=d and C.own[d]and C.own[d][h]if not f or f.k~='lot'then a.screen='town';return end
a.header(b(false,'What to build'),b(false,'every floor can be rebuilt later'))for c,p in ipairs(ce)do local aW=p[1]:sub(1,2)~='g:'or e.fit(d,bA[p[1]:sub(3)])
a.btn(8,76+(c-1)*60,464,54,G(p[2])..(aW and b(false,' · about ')..a.dollars(a.Works.usual(d,a.Works.plan(d,h,'build',p[1],'me')))or b(false,' · small town')),function()if not aW then a.err=b(false,'The town is too small for it.');return end
local _,A=C.canBuild(d,h,p[1]);if _ then a.Works.tender(a.Works.plan(d,h,'build',p[1],'me'))else a.err=A end end)end
a.btn(8,562,464,54,b(false,'A plant or a stall: a business here'),function()e.want={d,h};a.open('business',2)end)
a.wrap(b(false,'A plant grows with workshops on the next plots.'),626,444,22,2)a.bottom(function()a.screen='town'end)end
u.reg('block',{reset=function()e.at,e.want=nil,nil end,week_end=function(i,ag)if i.alive then e.week(i,ag)end end,screens={block=aw,raise=dj}})
end
do
local a=u.V
local Q,K,D,E,S=u.math.fl,u.math.min,u.math.max,u.math.round,u.math.clamp
local b,ab=a.L,a.roll
local o,ac,C,N,ap,av,cS,bj=a.World,a.Civic,a.Town,a.Scene,a.Week,a.Social,a.EduLaw,a.Know
local w=N.dice
local function G(L)return b(L[1],L[2])end
local function x()return a.elapsed or 0 end
local e={}a.Owner=e
local function aK()return{o={},j={},v={},gone={}}end
local j=aK()function e.get()return j end
local c3={{false,'greedy: loves figures'},{false,'stubborn: it was his grandfather\'s'},{false,'kind: listens to people'},{false,'timid: afraid of the dark'}}
local cY={{false,'Zachary'},{false,'Simon'},{false,'Ignatius'},{false,'Matthew'},{false,'Gleb'},{false,'Timur'},{false,'Stephen'},{false,'Macarius'}}local cU={{false,'Barbara'},{false,'Lydia'},{false,'Tamara'},{false,'Agatha'},{false,'Pauline'},{false,'Raisa'},{false,'Zinaida'},{false,'Glafira'}}
local function bZ(d,cJ,M)local m=ab(d*97+cJ,951+M,960)local bM=m%5<2
local dN=ac.mayor({originId=m}):match('%S+$')or''local aq=G((bM and cU or cY)[m%8+1])..' '..a.Family.surname(dN,bM)return{cid=d,name=aq,trust=av.findTrust(d,aq),role='',fem=bM,age=30+m%41,slot=6+cJ%50,tr=m%6+1,tm=Q(m/8)%4+1,craftId=9}
end
local function dr(f,h)return f.t=='obj'and f.k..':'..f.u or'h'..h end
local function dx(f)return f.t=='hall'or f.t=='obj'and(f.k>=5 and f.k<=8 or f.k==14)end
local function dR(d,h,f)if f.t=='own'then return(f.o.k=='m'or f.o.k=='clear')and not f.o.w and'm'or nil end
if f.t=='obj'then return ac.private(f.k)and'p'or'm'end
if f.t=='hall'or f.t=='park'then return'm'end
if f.t=='house'or f.t=='bank'or f.t=='club'or f.t=='church'then return'p'end
if f.t=='free'then return ab(d*31+h,955,2)==1 and'm'or'p'end
if C.LAND[f.t]then return ab(d*31+h,955,3)==1 and'm'or'p'end
end
function e.vacant(d)return D(0,(j.v[d]or 0)-x())end
function e.gone(aq)return D(0,(j.gone[aq]or 0)-x())end
function e.bury(aq)j.gone[aq]=x()+7 end
local cb={bank={false,'the bank manager'},club={false,'runs the club'},church={false,'the dean'},field={false,'owns the allotments'},wood={false,'owns the grove'},ruin={false,'heir to the ruins'},free={false,'owns the plot'},house={false,'owns the house'}}
function e.mayor(d)local r=o.Cities()[d]if not r or r.ghost or a.Politics.mayorCid==d then return nil end
local V=a.Power.epoch(d);local Y=d..':mayor';local B=j.o[Y]or{}local c=bZ(d,4000,V)local aq=ac.mayor(r,true)c.name,c.fem,c.trust,c.craftId,c.slot=aq,false,av.findTrust(d,aq),16,61
c.key,c.s,c.town,c.gone=Y,B,true,e.vacant(d)c.role,c.place,c.trait=b(false,'mayor of the town'),b(false,'Town Hall'),a.Power.known(d)==nil and b(false,'takes bribes or not: unknown')or a.Power.known(d)and b(false,'takes bribes')or b(false,'takes no bribes')
return c
end
function e.of(d,h)local f=C.plan(d)[h];local k=f and dR(d,h,f)if not k or o.Cities()[d].ghost then return nil end
local c
if k=='m'then
c=e.mayor(d);if not c then return nil end
local Y=d..':t'..h;c.deal=j.o[Y]or{};c.dealKey=Y
else
local Y=d..':'..dr(f,h);local B=j.o[Y]or{}
c=bZ(d,f.t=='obj'and f.k*40+f.u or 2000+h,B.g or 0)c.key,c.s,c.deal,c.dealKey,c.gone=Y,B,B,Y,D(0,(B.v or 0)-x())c.role=cb[f.t]and G(cb[f.t])or b(false,'owner: ')..a.lower(ac.placeName(f.k))c.place,c.trait=b(false,'At home'),G(c3[c.tm]);if f.t~='obj'then c.craftId=ab(d+h,952,8)end
end
c.i,c.o,c.never=h,f,dx(f)return c
end
local function bb(c)j.o[c.key]=c.s;if c.dealKey then j.o[c.dealKey]=c.deal end;return c.s end
local c7=a.Market.homes
function e.notice(d)local ao,a2,T={},{},C.plan(d)for l,m in ipairs(c7(d))do
local B=ab(d*7+m.tp,953+Q(x()/28),T.n)for v=0,T.n-1 do local h=(B+v*5-1)%T.n+1;if not a2[h]and T[h].t=='house'and not(C.own[d]or{})[h]then a2[h]=m;m.at=h;break end end
end
for h=1,T.n do local f=T[h];if f.t=='obj'and ac.private(f.k)and ab(d*19+h,954+Q(x()/56),5)==1 then a2[h]=true;ao[#ao+1]=h end end
return a2,ao
end
function a.Market.homes(d)local ao={}for H,m in pairs(e.notice(d))do if m~=true then ao[#ao+1]=m end end
table.sort(ao,function(g,J)return g.price<J.price or g.price==J.price and g.tp<J.tp end)return ao
end
function e.ad(c)return c.o and not c.never and(c.o.t=='free'or c.o.t=='own'and c.o.o.k=='clear'or e.notice(c.cid)[c.i]~=nil)or false end
function e.sells(c)return c.o~=nil and c.gone==0 and(c.deal.a~=nil or e.ad(c))end
function e.worth(c)local f,d,h=c.o,c.cid,c.i
local m=e.notice(d)[h]if type(m)=='table'then return m.price end
if f.t=='obj'then return a.Power.buyPrice(d,h)end
local n=C.landPrice(d,h)
if n then return D(10,E(n*(f.t=='house'and 1.6 or 1)))end
local bS=a.Items.homePrice(o.Cities()[d])or 400
return D(10,E(C.land(d,h)+bS*(f.t=='bank'and 3 or f.t=='club'and 1.6 or f.t=='church'and 1.4 or f.t=='own'and(f.o.k=='clear'and 0 or 0.7)or 0.3)))
end
function e.price(c)return c.deal.a or e.worth(c)end
function e.least(c)local l=e.ad(c)and 1 or c.town and 1.5 or({1.35,1.8,1.1,1.15})[c.tm]l=l*(1-(a.Odds.s(5)-5)*0.03)*(1-S(a.Odds.fame(c.cid),-60,60)/600)*(1-av.findTrust(c.cid,c.name)/450)*(1-(c.deal.m or 0)/100)*(a.Odds.has('trade')and 0.9 or 1)
return D(3,E(e.worth(c)*l*(({0.55,0.3})[c.deal.f or 0]or 1)))end
local function c6(c,n)bb(c);c.deal.a=n;c.s.no=nil end
local function bv(c,bL)if c.key then bb(c).no=x()+bL end end
local function bh(c)if(c.gone or 0)>0 then a.err=b(false,'Nobody is here yet. A new person comes in days: ')..c.gone..'.';return true end
if(c.s.no or 0)>x()then a.err=b(false,'The door is closed. Try again in days: ')..c.s.no-x()..'.';return true end
if c.never then e.line=c.o.t=='hall'and b(false,'"The Town Hall? And where shall I sit? At the station? That is not for sale either."')or b(false,'"That is not the town and not me. It is the state, and the state never sells, it only loses."');return true end
end
function e.bid(c,n)if bh(c)then return false end
if a.person.cash<n then a.err=b(false,'You do not have that much.');return false end
if not ap.spend(20)then return false end
return u.tx(function()local ay=e.least(c);local R=n/ay
if R>=1 then
c6(c,n);a.Odds.xp(8);e.line=R>=1.6 and b(false,'The hand was out before you finished. "Agreed. Today. Now." It seems it could have been cheaper.')
or c.town and b(false,'"The council will not mind. I am the council." Will sell for ')..a.dollars(n)..'.'or b(false,'A long silence, a sigh. "All right. I will sell for ')..a.dollars(n)..b(false,'."')
return true
end
c.deal.t=(c.deal.t or 0)+1;bb(c)local br=(a.Odds.s(5)>=7 and 4 or 3)-c.deal.t
if R<0.4 then br=br-1;c.deal.t=c.deal.t+1 end
e.line=R<0.4 and b(false,'Loud laughter. "For that I will sell you the door handle. One."')or R<0.75 and b(false,'"Too little. Are you bargaining or saying hello?"')or b(false,'The hand reached for the pen and stopped. "Almost. A little more."')
if br<=0 then c.deal.t=0;bv(c,10);e.line=e.line..b(false,' The talk is over for ten days.')else e.line=e.line..b(false,' You may name another sum, times: ')..br..'.'end
return true
end)end
function e.coaxOdds(c)return a.Odds.talk(c.cid,({35,18,55,45})[c.tm]-(c.town and 5 or 0),av.findTrust(c.cid,c.name))end
function e.coax(c)if bh(c)then return false end
if c.deal.day==x()then a.err=b(false,'You have already tried today. Tomorrow.');return false end
if(c.deal.m or 0)>=45 then a.err=b(false,'There is nothing more to give. Name a sum.');return false end
if not ap.spend(60)then return false end
return u.tx(function()c.deal.day=x();bb(c)if a.Odds.hit(e.coaxOdds(c))then c.deal.m=K(45,(c.deal.m or 0)+15);a.Odds.grow(5,2);a.Odds.xp(4);e.line=c.town and b(false,'"The town does need an owner who sweeps the yard." The price will be looked at more kindly.')or b(false,'"You know, it is hard for me here alone." Now a smaller sum will do.')
else e.line=({b(false,'"You speak well. I can hear the price going up."'),b(false,'"My grandfather died here, my father was born here and I am having dinner. No."'),b(false,'"Forgive me. I am used to these walls more than to people."'),b(false,'"I must ask my mother." Mother said no.')})[c.tm];if w(4)==1 then bv(c,5)end end
return true
end)end
local function bJ(c,aq,dm,bL,z)a.Politics.addFame(c.cid,-3)if a.Odds.hit((a.Odds.caught(c.cid,z)))then cS.openCase(c.cid,aq,dm,bL,4);return true end
end
local function cy(c,n)local B=a.Street.get();local aa=o.Cities()[c.cid].country;B.heat[aa]=S((B.heat[aa]or 0)+n,0,100)end
function e.pressOdds(c,ax)return a.Odds.scare(c.cid,22+(ax==2 and 25 or 0)+({0,-18,5,30})[c.tm]-(c.town and 12 or 0))end
function e.press(c,ax)local ar=a.Street.get()if bh(c)then return false end
if ax==2 and#ar.gang==0 then a.err=b(false,'Nobody to send: you have no gang.');return false end
if(c.deal.f or 0)>=ax then a.err=b(false,'You are already feared here. Name a sum.');return false end
if not ap.spend(60)then return false end
return u.tx(function()cy(c,ax*6+(c.town and 10 or 0));av.bond(c,-40)
if a.Odds.hit((e.pressOdds(c,ax)))then c.deal.a=nil;c.deal.f=ax;bb(c);a.Odds.xp(5);ar.rep=K(100,ar.rep+1);a.Politics.addFame(c.cid,-2)e.line=ax==2 and b(false,'In the morning flowers and a brick lay on the steps. "I understand everything. Name your price."')or b(false,'The paper was folded for a long time, with shaking hands. "Very well. Name your price."')
else bv(c,30);local bo=bJ(c,b(false,'Threats and extortion'),60,12+ax*6,26+(c.town and 15 or 0))e.line=a.Odds.fame(c.cid)>=25 and b(false,'"You? The whole street knows you, you take cats down from roofs. Go home."')or c.tm==2 and b(false,'A gun was taken from the wall and you were asked to say it louder.')or b(false,'"Out." The door closed, and behind it a telephone clicked.')
if bo then e.line=e.line..b(false,' There will be a trial.')end end
return true
end)end
function e.kill(c,ae)local ar,i=a.Street.get(),a.person
if(c.gone or 0)>0 then return bh(c)and false end
if i.energy<30 then a.err=b(false,'No strength for such a job.');return false end
if not ap.spend(180)then return false end
return u.tx(function()i.energy=i.energy-26;cy(c,c.town and 50 or 35)if not a.Odds.hit((a.Odds.sneak(c.town and 68 or 80)))then i.health=D(4,i.health-30);e.line=b(false,'The house was awake. You left through the window, and not an open one.');bv(c,60);bJ(c,b(false,'Attempted murder'),120,50,45);return true end
ar.kills=ar.kills+1;ar.rep=K(100,ar.rep+8);ar.ghost=x()+8+w(20)i.stress=S(i.stress+35,0,100);i.mood=S((i.mood or 60)-30,0,100)if a.Under then a.Under.deadNpcs[c.name]=true end;e.bury(c.name)for l=#bj.contacts,1,-1 do if bj.contacts[l].name==c.name and bj.contacts[l].cid==c.cid then table.remove(bj.contacts,l)end end
local bo=bJ(c,b(false,'Murder'),200,100,c.town and 42 or 30)a.Politics.addFame(c.cid,bo and-35 or-8)if ae=='j'then local v=j.j[c.cid]or{};j.j[c.cid]={g=(v.g or 0)+1,r=-30,v=x()+7}elseif c.town then a.Power.unseat(c.cid);j.v[c.cid]=x()+7;for l in pairs(j.o)do if l:find('^'..c.cid..':t')or l==c.key then j.o[l]=nil end end
else j.o[c.key]={g=(c.s.g or 0)+1,v=x()+7}end
if a.Past then a.Past.add(c.name..b(false,': a death you know more about than anybody.'),true)end
a.log(b(false,'The paper'),b(false,'A death in the town: ')..c.name..'.')
e.line=(ae=='j'and b(false,'The paper came out with an empty column. Another journalist comes in a week, and he has read it.')or c.town and b(false,'The flag was lowered and the band played out of tune. In a week the Town Hall will have a new mayor.')or b(false,'The whole street came to the funeral. In a week an heir will come. He does not know you. Yet.'))..(bo and b(false,' You were seen. There will be a trial.')or'')
return true
end)end
function e.buy(c,bx)local i,n,d=a.person,e.price(c),c.cid
if i.cash<n then a.err=b(false,'You are short of ')..a.dollars(n-i.cash)..'.';return false end
return u.tx(function()local _
if bx then _=a.Biz.acquireExisting(d,c.o.k,c.o.u,n)else i.cash=i.cash-n;_=a.Power.take(d,c.i,n)end
if not _ then return false end
if c.town then local H,dQ=a.Politics.ensureCityGov(d);a.Politics.treasury[d]=(dQ or 0)+n;if c.o.t~='free'and c.o.t~='own'and not C.LAND[c.o.t]then a.Politics.addFame(d,-6)end end
j.o[c.dealKey]=nil;a.Town.touch();C.settle(d)
a.log(b(false,'Purchase'),c.name..b(false,': sold to you for ')..a.dollars(n)..'.');a.screen='town';return true
end)end
function e.go(d,h)e.at,e.line,e.sum={d,h},nil,nil;a.screen='owner'end
local cX={{false,'"Another buyer? Sit down. We shall count aloud."'},{false,'"If it is about selling, goodbye. If it is about tea, good day."'},{false,'"Come in. Mind the cat."'},{false,'"Who sent you? Nobody? That is even worse."'}}
local function cm(I)for l,J in ipairs(I)do if J then a.btn(8+(l-1)%2*236,420+Q((l-1)/2)*62,228,56,J[1],J[2])end end end
local function bQ(c,dM,dP)a.header(c.name,dM)a.card(8,72,116,132);a.Face.who(11,79,1.1,c,c.s and c.s.f and 2 or nil)a.bold(136,80,c.age..b(false,' years old'),330,19);a.text(136,108,c.trait,330,17)
a.text(136,134,b(false,'Trust ')..(c.r or av.findTrust(c.cid,c.name))..b(false,' of 100'),330,17)a.wrap(e.line or dP,220,444,26,5)end
local function cC(c,ae)return function()a.confirm(b(false,'Go for a killing?'),c.name..b(false,'. The police will search, and at night there will be dreams.'),function()e.kill(c,ae)end,b(false,'Go'))end end
local function bq(c)local g,J=a.Odds.guess(e.worth(c),c.cid*41+c.i)return g and b(false,'You would say it is worth ')..a.dollars(g)..b(false,' to ')..a.dollars(J)..'.'or b(false,'You do not know the real price: too few books read.')
end
local function cq()local c=e.at and e.of(e.at[1],e.at[2])if not c or o.S(a.hero)~=c.cid then a.screen=o.S(a.hero)and'town'or'map';return end
return c
end
local function aw()local c=cq();if not c then return end
local ae=C.nameOf(c.cid,c.i)if c.gone>0 then
a.header(ae,c.role)a.wrap(e.line or(c.town and b(false,'The mayor\'s office is empty, with cold tea on the desk. A new mayor takes office in days: ')or b(false,'The shutters are closed and a wreath hangs on the door. The heir comes in days: '))..c.gone..'.',90,444,28)
a.btn(8,560,464,68,b(false,'Back to the plan'),function()a.screen='town'end);a.bottom(function()a.screen='town'end);return
end
bQ(c,c.role..' · '..ae,c.town and b(false,'"A plot? One may ask the town for anything. Politely, in writing or with an envelope."')or G(cX[c.tm]))
local ck,aB=e.ad(c),c.deal.a
a.bold(16,340,aB and b(false,'Agreed: will sell to you for ')..a.dollars(aB)or ck and b(false,'Advertised for sale: ')..a.dollars(e.price(c))or c.deal.f and b(false,'Frightened, waits for your price')or(c.deal.m or 0)>0 and b(false,'Ready to hear a price')or b(false,'No notice was put up, but you may ask'),448,19)
a.text(16,394,a.Odds.fameWord(c.cid)..b(false,': persuading ')..e.coaxOdds(c)..b(false,' of 100, a threat ')..e.pressOdds(c,1),448,16)local bx=c.o.t=='obj'and(c.o.k==13 or c.o.k==19)and c.o.open
local I={}local function ak(g,J,bO)I[#I+1]={b(g,J),bO}end
if aB or ck then
if bx then ak('Купить и вести дело','Buy and run it',function()e.buy(c,bx)end);ak('Купить только стены','Buy the walls only',function()e.buy(c)end)else ak('Купить за эту цену','Buy at this price',function()e.buy(c)end)end
end
if not aB then ak('Назвать свою цену','Name your price',function()e.sum,e.line=e.sum or D(5,Q(K(a.person.cash,(a.Odds.guess(e.worth(c),c.cid*41+c.i))or 50)/5)*5),nil;a.screen='bid'end)end
if not aB then ak('Уговорить уступить · 1 ч','Talk the price down · 1 h',function()e.coax(c)end)end
ak('Просто поговорить','Just talk',function()av.openTalk(c)end)if c.town and not aB then ak('Дать взятку мэру','Bribe the mayor',function()if not bh(c)then a.Power.go({k='plot',i=c.i})end end)end
if not aB and#I<7 then ak('Угрожать, чтобы продал','Threaten: sell it to me',function()e.press(c,1)end)end
if not aB and#I<7 then ak('Прислать банду','Send the gang',function()e.press(c,2)end)end
a.wrap(bq(c),362,444,17,1)I[#I+1]={b(false,'Kill...'),cC(c)}
cm(I)a.bottom(function()a.screen='town'end)end
local function df()local c=cq();if not c then return end
if c.gone>0 or c.deal.a then a.screen='owner';return end
local i=a.person
bQ(c,b(false,'Buying: ')..C.nameOf(c.cid,c.i),b(false,'How much will you pay for this place? Too small a sum offends, and after three refusals the talk is over.'))
a.wrap(bq(c),332,444,22,2)e.sum=S(e.sum or 50,1,D(1,i.cash))a.box(8,384,464,60);a.bold(16,398,a.dollars(e.sum),448,30,true)local l=i.cash>=15000 and 100 or i.cash>=1500 and 10 or 1
for v=0,2 do local n=l*10^v//1
n=Q(n)a.btn(8+v*156,452,152,56,'+'..n,function()e.sum=e.sum+n end)
a.btn(8+v*156,512,152,56,'-'..n,function()e.sum=D(1,e.sum-n)end)end
a.text(16,574,b(false,'You have ')..a.dollars(i.cash),448,17,true)a.btn(8,600,464,68,b(false,'Offer ')..a.dollars(e.sum)..b(false,' for this place'),function()if e.bid(c,e.sum)~=nil then a.screen='owner'end end)
a.bottom(function()a.screen='owner'end)end
local function de()local d=o.S(a.hero);local r=d and o.Cities()[d]if not r or r.ghost then a.screen='map';return end
a.header(b(false,'Notices'),o.title(r)..b(false,' · the plan shows the same'))
local I,T={},C.plan(d)local a2,c8=e.notice(d)for h,m in pairs(a2)do if m~=true then I[#I+1]={h,G(m.h[1]),a.dollars(m.price)}end end
for H,h in ipairs(c8)do local c=e.of(d,h);I[#I+1]={h,C.nameOf(d,h),c and a.dollars(e.price(c))or''}end
for h=1,T.n do if T[h].t=='free'then local c=e.of(d,h);I[#I+1]={h,b(false,'A plot to build on'),a.dollars(c and e.price(c)or C.landPrice(d,h)or 0)}end end
table.sort(I,function(g,J)return g[1]<J[1]end)if#I==0 then a.wrap(b(false,'Nobody sells today. Talk to the owners on the town plan.'),90,444,26)end
local g,J=a.pager(628,#I,9)for l=g,J do local V=I[l];local s=76+(l-g)*60
a.card(8,s,464,55,function()C.show(d,V[1])end);a.bold(20,s+7,V[2],330,18);a.text(20,s+31,b(false,'district ')..a.Ward.name(d,a.Ward.of(V[1])),300,15);a.bold(356,s+16,V[3],106,19)end
a.bottom(a.back)end
function e.reporter(d)local r=o.Cities()[d]if not r or r.ghost or r.class<2 then return nil end
local v=j.j[d]or{g=0,r=0}if(v.v or 0)>x()then return nil end
local c=bZ(d,3000,v.g or 0);c.s,c.j,c.craftId,c.slot={},v,15,60
c.r=S(50+Q(v.r/2),0,100);c.honest=c.tm==2 or c.tm==3
c.role,c.place,c.trait=b(false,'journalist'),b(false,'The editors'),c.honest and b(false,'writes what is seen')or b(false,'writes what is ordered')return c
end
local c1={{false,'"{n}: the one who returned the umbrella"'},{false,'"The town rests on people like {n}"'},{false,'"{n} feeds the pigeons and, it seems, all of us"'},{false,'"{n} on bread, conscience and the weather"'}}
local cR={{false,'"Where is the money from, {n}?"'},{false,'"{n} and the shadow on the fence"'},{false,'"Seven questions {n} will not answer"'},{false,'"{n} did not greet the monument yesterday"'}}
local function a6(d,v,aE)local i=a.person
local B=G((aE and c1 or cR)[w(4)]):gsub('{n}',i.name)a.Politics.addFame(d,aE and 4 or-4)if not aE then
if a.Politics.mayorCid==d then a.Politics.changeApproval(d,-3)end
if a.Street.get().rep>=20 then local m=a.Street.get().heat;local aa=o.Cities()[d].country;m[aa]=K(100,(m[aa]or 0)+8)end
end
for H,m in ipairs(a.Serv.list())do if m.c==d then m.r=S(m.r+(aE and 4 or-4),5,100)end end
a.log(b(false,'The paper'),B..(aE and b(false,'. Fame +4.')or b(false,'. Fame -4.')))j.last={d=x(),s=B}return B
end
local function di()
local d,i=o.S(a.hero),a.person;local c=d and e.reporter(d)if not c then a.screen=d and'place'or'map';return end
local v=c.j
local function dG()j.j[d]=v end
bQ(c,b(false,'journalist of the town paper'),v.r>=25 and b(false,'"Ah, the hero of my column! The tea is hot, so is the news."')or v.r<=-25 and b(false,'"You? Here by yourself? Wait, let me take my notebook."')or b(false,'"Sit down on that pile of papers. No, on yesterday\'s."'))
a.text(16,364,(v.hush or 0)>x()and b(false,'Silent: writes nothing about you.')or(v.paid or 0)>x()and b(false,'Bought: writes good things.')or v.r>=25 and b(false,'Writes of you warmly.')or v.r<=-25 and b(false,'Digs for dirt on you.')or b(false,'Is watching you.'),448,18)
a.text(16,390,b(false,'A word in the paper changes fame, income and police attention.'),448,15)local function bm(du,bO)return function()if v.day==x()then a.err=b(false,'Enough talk for today.');return end;if ap.spend(du)then u.tx(function()v.day=x();bO();dG();return true end)end end end
local a_=25+o.Cities()[d].class*20
cm({{b(false,'Have tea · 1 h'),bm(60,function()local n=5+w(5);v.r=K(100,v.r+n);e.line=b(false,'You talked of commas and parted almost friends.')end)},
{b(false,'Talk'),function()av.openTalk(c)end},{b(false,'Give an interview'),function()if x()-(v.int or-99)<30 then a.err=b(false,'One interview a month.');return end;bm(90,function()v.int=x();e.line=b(false,'Tomorrow in print: ')..a6(d,v,v.r>-25)end)()end},
{b(false,'Bribe · ')..a.dollars(a_),function()if i.cash<a_ then a.err=b(false,'Not enough money.');return end;bm(60,function()if c.honest then v.r=D(-100,v.r-35);e.line=b(false,'The envelope was photographed and returned. ')..a6(d,v,false)else i.cash=i.cash-a_;v.paid=x()+120;v.r=D(v.r,20);e.line=b(false,'The envelope went into the drawer with manuscripts. The drawer closed by itself.')end end)()end},
{b(false,'Frighten'),bm(60,function()if a.Odds.hit((a.Odds.scare(d,20+(c.tm==4 and 30 or 0))))then v.hush=x()+180;v.r=K(v.r,-20);e.line=b(false,'For half a year the column will be about the weather.')else v.r=D(-100,v.r-40);e.line=b(false,'The threat was printed. With your name misspelt, on purpose. ')..a6(d,v,false)end end)},
{b(false,'Remove...'),function()j.j[d]=v;cC(c,'j')()end}})a.bottom(a.back)end
local function aR(i)for l,B in pairs(j.o)do if not B.g and not B.a and not B.f and not B.m and(B.no or 0)<x()then j.o[l]=nil end end
for l,p in pairs(j.gone)do if p<x()-1 then j.gone[l]=nil end end
for l,p in pairs(j.v)do if p<=x()then j.v[l]=nil;if l==o.S(a.hero)then a.log(b(false,'Town Hall'),b(false,'The Town Hall has a new mayor: ')..ac.mayor(o.Cities()[l])..'.')end end end
local d=o.S(a.hero);local c=d and i.alive and e.reporter(d)
if not c then return end
local v=c.j
if av.findTrust(d,c.name)>=55 and v.r<25 then v.r=25;j.j[d]=v end
if a.Street.get().rep>=25 and w(3)==1 then v.r=D(-100,v.r-3);j.j[d]=v end
if v.r~=0 and(v.hush or 0)<x()and w(6)==1 then
if(v.paid or 0)>x()or v.r>=25 then a6(d,v,true)elseif v.r<=-25 then a6(d,v,false)end end
end
function e.news()if j.last and x()-j.last.d<7 then return b(false,'The paper: ')..j.last.s end end
u.reg('owner',{reset=function()j=aK();e.at,e.sum,e.line=nil,nil,nil end,week_end=aR,extra=function()return j end,setExtra=function(t)j=aK();for l,L in pairs(t or{})do j[l]=L end end,
deal_cards=function(al)local d=o.S(a.hero);local r=d and o.Cities()[d];if not r or r.ghost then return end
al[#al+1]={b(false,'Notices: houses, firms, land'),a.go('ads')}local c=e.reporter(d);if c then al[#al+1]={b(false,'Journalist: ')..c.name,function()e.line=nil;a.screen='press_man'end}end
end,screens={owner=aw,bid=df,ads=de,press_man=di},})
end
do
local a=u.V
local Q,K,D,E,S=u.math.fl,u.math.min,u.math.max,u.math.round,u.math.clamp
local b,ab=a.L,a.roll
local o,ac,ai,C,at=a.World,a.Civic,a.Items,a.Town,a.Biz
local function G(L)return b(L[1],L[2])end
local a5=36
local y={pick=nil}a.Ward=y
local cd={{false,'the centre'},{false,'a suburb'},{false,'over the river'},{false,'the outskirts'}}local c2={{false,'Riverside'},{false,'The Limes'},{false,'The Hill'},{false,'Gardens'},{false,'Belleview'},{false,'The Oaks'}}
local c0={{false,'Old Row'},{false,'Backwater'},{false,'Far End'},{false,'Brickyard'},{false,'The Sands'},{false,'Gullies'}}local cT={{false,'Cherry Row'},{false,'Newgate'},{false,'The Mills'},{false,'Northside'},{false,'Southside'},{false,'Coachway'}}
function y.count(d)return C.districts(o.Cities()[d])end
local function b0(d,p)local n=y.count(d)if n<2 then return 0 end
local R=ab(d*37,981,100)<=45 and 1 or 1+ab(d*41,982,n-1)local B=ab(d*43,983,n-1)local i=(R+B-1)%n+1
return p==R and 1 or p==i and-1 or 0
end
function y.name(d,p)local n=y.count(d)if n<2 then return b(false,'Village')end
if p==1 then return b(false,'Centre')end
local R=b0(d,p)local dD=R>0 and c2 or R<0 and c0 or cT
return G(dD[(ab(d*47,984,6)+p)%6+1])end
function y.kind(p)return G(cd[p]or cd[4])end
function y.of(h)return Q((h-1)/a5)+1 end
function y.base(d,p)local r=o.Cities()[d]local dE=r.d and r.d.poor and r.d.poor/D(1,r.d.pop or 1)or 0.3
local L=4.2+(r.class or 1)*0.6-dE*3+b0(d,p)*3+ab(d*53+p,985,3)-2
return S(E(L),1,10)end
function y.shift(d,p)return b0(d,p)*3 end
local bV={}function y.info(d,p)local T=C.plan(d)local A=bV[d..':'..p]if A and A.plan==T then return A end
A={plan=T,houses=0,works=0,land=0,police=false,smoke=0,green=0}bV[d..':'..p]=A
local P,n,bw=0,0,0
for h=(p-1)*a5+1,K(T.n,p*a5)do
local f=T[h]local c=f.t=='own'and f.o
local l=f.t=='obj'and f.open and f.k or c and c.k=='m'and not c.w and(tonumber(c.s)or c.s)or f.t
if f.t=='house'then A.houses=A.houses+1;P=P+(f.c or 5);n=n+1
elseif f.t=='obj'then A.works=A.works+1;P=P+(f.open and C.grade(d,f.k,f.u)or 2);n=n+1
elseif f.t=='ruin'then bw=bw+1;A.land=A.land+1;P=P+1.5;n=n+0.5
elseif f.t=='free'or f.t=='wood'or f.t=='field'or c and(c.k=='lot'and(not c.b or c.b~='house'and c.b~='bld')or c.k=='clear')then A.land=A.land+1
else A.works=A.works+1 end
if l==4 then A.police=true elseif l==13 or l==15 or l==18 then A.smoke=A.smoke+1 elseif l=='park'or l=='sq'or l==12 or l==9 then A.green=A.green+1 end
if c and c.k=='shop'then A.smoke=A.smoke+1 end
end
A.cond=S(E(P/D(1,n)),1,10)A.wealth=S(y.base(d,p)+K(1,A.green)-(A.smoke>=3 and 1 or 0)-(bw>=12 and 2 or bw>=8 and 1 or 0),1,10)local r=o.Cities()[d]A.safe=S(E((r.d and r.d.safe or 5)+(A.wealth-5)*0.5+(A.police and 1 or 0)),1,10)
return A
end
function y.word(k)return k>=9 and b(false,'very rich')or k>=7 and b(false,'rich')or k>=5 and b(false,'of modest means')or k>=3 and b(false,'poor')or b(false,'destitute')end
function y.land(d,h)local p=y.of(h);return(0.7+0.06*y.base(d,p))*(p==1 and y.count(d)>1 and 1.1 or 1)end
local function bp(q)for h,f in pairs(C.own[q.cid]or{})do if f.f==q.id and f.k=='firm'then return h end end
end
function y.firm(q)if not q.id then return q.d or 1 end
local h=bp(q)if not h then C.settle(q.cid);h=bp(q)end
return S(h and y.of(h)or 1,1,y.count(q.cid))
end
function y.trade(q)local p=y.firm(q);local h=q.id and bp(q)return(0.8+0.04*y.info(q.cid,p).wealth)*(h and 1+(C.address(q.cid,h)-1)/3 or 1)end
function y.raid(q,p)local d=q.cid
local r=o.Cities()[d]local A=y.info(d,p or y.firm(q))local ar=a.Street and a.Street.get()or{cop={},turf={}}
local an=a.Power
return a.Odds.calc(8,{{(A.wealth-5)*3,A.wealth>5 and{false,'a rich district'}or{false,'a poor district'}},{((r.d and r.d.safe or 5)-5)*2,{false,'order in the town'}},{(an.law(d)-5)*0.8,an.law(d)>5 and{false,'a strict country'}or{false,'weak laws'}},
{A.police and 6 or 0,{false,'a station nearby'}},{a.Street and a.Street.heat(d)/6 or 0,{false,'you are wanted'}},{an.paid(d)and-12 or 0,{false,'the police chief is bought'}},{an.roofed(d)and-9 or 0,{false,'the mayor covers you'}},
{-(ar.turf[d]or 0)/12,{false,'the streets are yours'}},{((q.level or 1)-1)*2,{false,'a large scale'}},{k=4,w=-0.6},{k=6,w=-0.6},},1,60)end
function y.open(d,a8,p)local _,q
if a8==6 and a.Under then _,q=a.Under.openBookie(d,false,at.start(6))else _,q=at.openNew(d,a8,at.start(a8))end
if not _ then return false,q end
a.Power.settle(at.firms[#at.firms],{d=p})return true
end
function y.moveCost(q)return D(20,E(at.FORMATS[q.fmt][4]*0.25))end
function y.move(q,p)local i,n=a.person,y.moveCost(q)if i.cash<n then return false,b(false,'You are short of ')..a.dollars(n-i.cash)..'.'end
local aH=bp(q)return u.tx(function()if aH then C.own[q.cid][aH]=nil;C.touch()end
if not a.Power.settle(q,{d=p})then if aH then C.own[q.cid][aH]={k='firm',f=q.id};C.touch()end;a.err=b(false,'No room there.');return false end
i.cash=i.cash-n
a.log(b(false,'Business'),q.name..b(false,': moved by night, ')..y.name(q.cid,p)..'.')return true
end)end
local function dp()for n,q in ipairs(at.firms)do if y.pick and q.id==y.pick.id then return q,n end end end
local function dk()
local c=y.pick
local q=c and c.id and dp()local aX=o.S(a.hero)local d=q and q.cid or aX
local r=d and o.Cities()[d]if not c or c.id and not q or not r or r.ghost then a.screen='business';return end
local aC=at.FORMATS[q and q.fmt or c.fmt]local aA=q and y.firm(q)a.header(q and b(false,'The risk of a raid')or b(false,'In which district?'),(q and q.name or b(aC[2],aC[3])..' · '..a.dollars(aC[4]+at.start(aC[1])))..' · '..o.title(r))
local n,s=y.count(d),76
for p=1,n do
local A=y.info(d,p)local a0,cN=y.raid(q or{cid=d,level=1},p)a.card(8,s,464,88,function()if not q then
a.confirm(b(false,'Open an illegal business?'),b(aC[2],aC[3])..', '..y.name(d,p)..'. '..b(false,'Weekly raid risk ')..a0..b(false,'%. Price ')..a.dollars(aC[4]+at.start(aC[1]))..'.',function()
local _,V=y.open(d,c.fmt,p)if _ then a.open('business',1)else a.err=V end
end,b(false,'Open'))elseif p==aA then a.err=b(false,'The business is already here.')elseif aX~=d then a.err=b(false,'You must be in the town to move it.')
else a.confirm(b(false,'Move the business?'),y.name(d,p)..b(false,', raid risk ')..a0..b(false,'% a week. A cart, a night and silence: ')..a.dollars(y.moveCost(q))..'.',function()local _,V=y.move(q,p);if not _ then a.err=a.err or V end end,b(false,'Move'))end
end)if p==aA then a.ink(8,s+6,6,76)end
a.bold(22,s+7,y.name(d,p)..(n>1 and p>1 and' · '..y.kind(p)or'')..(p==aA and b(false,' · here')or''),330,20)a.bold(360,s+5,a0..'%',102,26,true)a.text(22,s+35,b(false,'Wealth ')..A.wealth..b(false,' · houses ')..A.cond..b(false,' · order ')..A.safe,440,17)
a.text(22,s+60,#cN>0 and a.Odds.why(cN,3)or'',440,16)s=s+94
end
s=s+6
local an=a.Power
local bU=a.Politics.mayorCid==d
if aX==d then
a.btn(8,s,464,54,b(false,'Police chief: ')..(an.paid(d)and b(false,'on your side')or an.knownChief(d)==false and b(false,'honest')or b(false,'have a talk')),function()an.go({k='chief',back='shady'})end)
if not bU then a.btn(8,s+60,464,54,b(false,'Mayor: ')..(an.roofed(d)and b(false,'covers you, days left ')..an.roofed(d)or an.known(d)==false and b(false,'honest')or b(false,'have a talk')),function()an.go({k='roof',back='shady'})end)end
s=s+124
end
if s<620 then a.wrap(b(false,'In a rich district people pay more, and complain more. In a poor one nobody has seen anything.'),s,444,22,3)end
a.bottom(function()if q then a.open('business',1)else a.open('business',3)end end)
end
function y.choose(a8)y.pick={fmt=a8};a.screen='shady'end
function y.risk(q)y.pick={id=q.id};a.screen='shady'end
local function dB(f)if f.t=='own'then return f.o.k=='m'and 3 or(f.o.k=='lot'or f.o.k=='clear')and 99 or 1 end
if f.t=='obj'then return ac.private(f.k)and 4 or 2 end
if f.t=='house'then return 5 end
if f.t=='free'or f.t=='wood'or f.t=='field'or f.t=='ruin'then return 99 end
return 2
end
function y.list(d,p)local T,I=C.plan(d),{}for h=(p-1)*a5+1,K(T.n,p*a5)do
local B=dB(T[h])if B<99 then I[#I+1]={i=h,s=B,c=T[h].c or 0,k=T[h].k or 0}end
end
table.sort(I,function(g,J)if g.s~=J.s then return g.s<J.s end;if g.k~=J.k then return g.k<J.k end;if g.c~=J.c then return g.c>J.c end;return g.i<J.i end)return I
end
local function dt(d,h,f,bn)local B
if f.t=='obj'then
if not f.open then B=b(false,'closed')else local M=C.grade(d,f.k,f.u);B=b(false,'condition ')..C.word(M)..', '..M..'/10'end
elseif f.t=='house'then B=b(false,'condition ')..C.word(f.c or 5)..', '..(f.c or 5)..'/10'elseif f.t=='own'then B=f.o.w and b(false,'works, weeks ')..f.o.w or f.o.k=='m'and b(false,'built by the town')or b(false,'yours')
else B=f.t~='hall'and f.t~='park'and f.t~='church'and b(false,'private')or b(false,'of the town')end
if bn[h]then B=B..b(false,' · for sale')end
local c=f.t~='own'and a.Owner.of(d,h)if c and not c.town then B=B..' · '..c.name end
return B
end
local function dl()local d=C.cid or o.S(a.hero)local r=d and o.Cities()[d]if not r then a.screen='map';return end
C.settle(d)local n=y.count(d)a.header(o.title(r)..b(false,': buildings'),b(false,'by district, tap to see it on the plan'))
local cE={}for p=1,n do cE[p]=y.name(d,p)end
a.tabs(cE)local p=a.filter
C.d=p
if r.ghost then a.wrap(b(false,'Nobody lives here.'),212,444,26);a.bottom(a.go('town'));return end
local A=y.info(d,p)a.bold(16,212,b(false,'District: ')..y.word(A.wealth)..(n>1 and', '..y.kind(p)or''),290,19)
a.btn(312,206,160,42,b(false,'Figures ›'),function()a.open('town_sum',1)end)a.bar(246,b(false,'Wealth'),A.wealth);a.bar(272,b(false,'Houses'),A.cond);a.bar(298,b(false,'Order'),A.safe)a.text(16,327,b(false,'Dwellings ')..A.houses..b(false,' · other buildings ')..A.works..b(false,' · empty plots ')..A.land,448,16)
local I=y.list(d,p)local T,bn=C.plan(d),{}if d==o.S(a.hero)then bn=a.Owner.notice(d)end
local g,J=a.pager(718,#I,6)for l=g,J do
local h=I[l].i
local s=352+(l-g)*60
a.card(8,s,464,55,function()C.show(d,h);C.back=nil end)a.bold(18,s+6,C.nameOf(d,h),420,19)
a.text(18,s+31,dt(d,h,T[h],bn),420,16)a.bold(446,s+12,'›',22,26)end
a.bottom(a.go('town'))end
function y.show(d,p)C.cid=d;a.open('wards',p or 1)end
u.reg('ward',{reset=function()y.pick,bV=nil,{}end,screens={wards=dl,shady=dk}})
end
do
local a=u.V
local Q,K,D,E,S=u.math.fl,u.math.min,u.math.max,u.math.round,u.math.clamp
local b,ab=a.L,a.roll
local o,aI,N,ap=a.World,a.Hero,a.Scene,a.Week
local w=N.dice
local function G(L)return b(L[1],L[2])end
local function x()return a.elapsed or 0 end
local W={{{false,'A café'},160,26,1,0,{{false,'Pies and tea'},{false,'Workers\' lunches'},{false,'Coffee and cakes'},{false,'A fish day'}},9},{{false,'A barber\'s shop'},90,15,1,0,{{false,'Short cuts'},{false,'Curls'},{false,'A shave and the news'},{false,'As in the magazine'}},2},
{{false,'A hotel'},700,92,2,0,{{false,'Cheap and clean'},{false,'Family rooms'},{false,'Rooms with a view'},{false,'For business guests'}},9},{{false,'A cinema'},900,120,2,1908,{{false,'A comedy'},{false,'A tearful drama'},{false,'Spies'},{false,'A fairy tale'}},23},
{{false,'Your own newspaper'},520,70,2,0,{{false,'Town news'},{false,'A serial novel'},{false,'Prices and notices'},{false,'Satire'}},15},{{false,'Haulage'},600,80,1,0,{{false,'Furniture and moving'},{false,'Morning milk'},{false,'Timber and brick'},{false,'Mail and parcels'}},19},
{{false,'A farm'},350,48,1,0,{{false,'Potatoes and onions'},{false,'Milk and cheese'},{false,'Apples and honey'},{false,'Flowers'}},8},{{false,'A restaurant'},1100,142,3,0,{{false,'Sea menu'},{false,'Old cooking'},{false,'Music and dancing'},{false,'Business lunches'}},20},
{{false,'A bakery'},140,23,1,0,{{false,'Black bread'},{false,'Buns'},{false,'Cakes to order'},{false,'Meat pie'}},20},{{false,'A coffee house'},240,37,2,0,{{false,'Strong and fast'},{false,'With milk and a paper'},{false,'Coffee and chess'},{false,'Hot chocolate'}},20},
{{false,'A shop'},320,45,1,0,{{false,'Bread, salt, matches'},{false,'Clothes and shoes'},{false,'Everything for the home'},{false,'Gifts and sweets'}},9},{{false,'A business centre'},1900,225,3,1925,{{false,'Lawyers and notaries'},{false,'Insurance societies'},{false,'Engineers and draughtsmen'},{false,'Small firms, a room each'}},11},
}local j={l={}}local e={}a.Serv=e
e.KIND=W
function e.list()return j.l end
local function a1(m,f)return(ab(m.c*13+m.k*7,861+a.year*12+a.current(),4)+f*(m.c%2==0 and 1 or 3))%4 end
local function cF(m)local n=0;for H,t in ipairs(j.l)do if t~=m and t.k==m.k and t.c~=m.c then n=n+1 end end;return n end
function e.cost(m)return E(W[m.k][2]*0.6*m.v)end
function e.week(m,dO)local p,r=W[m.k],o.Cities()[m.c]local bc=K(1.5,0.55+r.class*0.17+((r.d and r.d.care or 5)-5)*0.03)local dv=a.Civic.econState(r).id
if dv=='decline'then bc=bc*0.7 end
if a.Past and a.Past.ruinLevel(m.c)>20 then bc=bc*0.45 end
local ds=({0.6,0.9,1.15,1.4})[a1(m,m.o)+1]*(1-K(5,m.same or 0)*0.07)local dH=m.k==7 and({0.5,0.5,0.6,0.8,1,1.1,1.2,1.5,1.6,1.2,0.8,0.5})[a.current()]or 1
local X=p[3]*0.85*(0.75+m.v*0.25)*bc*ds*dH*(0.4+m.r/100)*(1+K(4,cF(m))*0.12)*(1+aI.craftLevel(a.person,p[7])/400)
if not dO then X=X*(80+w(40))/100 end
local ao=p[3]*0.7*(0.8+m.v*0.2)+(m.m and 6+p[3]*0.1 or 0)if a.Block.has(m.c)then ao=ao*0.85 end
return E(X),E(ao)end
function e.open(l,cv)local i,d=a.person,cv or o.S(a.hero);local p=W[l];local r=o.Cities()[d]
if r.class<p[4]then a.err=b(false,'Too few people here. A bigger town is needed.');return false end
for H,m in ipairs(j.l)do if m.c==d and m.k==l then a.err=b(false,'You already have one here.');return false end end
if#j.l>=30 then a.err=b(false,'Thirty houses are an empire already.');return false end
if i.cash<p[2]then a.err=b(false,'You are short of ')..a.dollars(p[2]-i.cash)..'.';return false end
return u.tx(function()i.cash=i.cash-p[2];j.l[#j.l+1]={k=l,c=d,v=1,r=40,o=1,same=0,y=a.year,m=cv and true or nil}
a.log(b(false,'Business'),G(p[1])..', '..o.title(r)..b(false,': the doors are open.'));if a.Past then a.Past.add(G(p[1])..b(false,': your own business in ')..o.title(r)..'.')end
j.i=#j.l;return true
end)end
function e.stand(m)
local i=a.person
if o.S(a.hero)~=m.c then a.err=b(false,'The house is in ')..o.title(o.Cities()[m.c])..'.';return false end
if m.day==x()then a.err=b(false,'You have been here today.');return false end
if i.energy<20 then a.err=b(false,'No strength to smile.');return false end
if not ap.spend(120)then return false end
return u.tx(function()m.day=x();i.energy=i.energy-12;m.r=K(100,m.r+3)local J=1;for f=2,4 do if a1(m,f)>a1(m,J)then J=f end end
m.hint={m=a.year*12+a.current(),o=J}a.err=b(false,'You talked to people. This month they all want one thing: ')..a.lower(G(W[m.k][6][J]))..'.'
return true
end)end
local function bK()return j.l[j.who or 1]end
local function dF(n)local m=bK();if m then m.r=S(m.r+n,5,100)end end
N.ext.hrep=function(H,L)dF(L);return b(false,'The good name of the house ')..(L>0 and'+'or'')..L..'.'end
N.add({sv_rat={t={false,'A guest with a tail'},x={false,'A mouse sits in the middle of the room washing its paws. The public pretends it was your idea.'},o={
{{false,'Give it a name and a place'},{hrep=6,mood=8},{false,'Her name is Clara. People come to see her.'}},{{false,'Send for a cat · $3'},{cash=-3,hrep=3},{false,'The cat sat down by the mouse. Now there are two of them.'}}}},
sv_debt={t={false,'On credit'},x={false,'An old teacher has paid "tomorrow" for three months. He writes it all down and has never been wrong.'},o={{{false,'Tear up the bill'},{hrep=8,cash=-6,honor=1},{false,'Next morning his whole old class came to you. The class of thirty years ago.'}},{{false,'Ask him to pay'},{cash=6,hrep=-5},{false,'He paid in coins, in a neat pile, exactly.'}}}},
sv_insp={t={false,'An inspection'},x={false,'The inspector ran a finger along the shelf, looked at the finger, then at you. The finger is clean. The inspector is upset.'},o={
{{false,'Treat the inspector on the house'},{hrep=2,dirt=2},{false,'The word "exemplary" appeared in the report.'}},{{false,'Wait till the end'},{stress=6,hrep=5},{false,'One wrong comma was found on the sign. It was corrected before witnesses.'}}}},
sv_star={t={false,'A celebrity'},x={false,'A famous singer came in, sat in the corner and asked to let nobody in. Forty people stand at the door.'},o={
{{false,'Close the doors'},{hrep=10,mood=6},{false,'She signed the wall. The wall is no longer washed.'}},{{false,'Let them in for a dollar each'},{cash=40,hrep=-10},{false,'She left through the kitchen and sang a song about it.'}}}},
sv_flood={t={false,'The pipe'},x={false,'A pipe burst. Water to the ankles, the guests lifted their feet and carry on.'},o={{{false,'Call a plumber · $12'},{cash=-12,hrep=3},{false,'The plumber fixed it and stayed till closing.'}},{{false,'Fix it yourself'},{energy=-18,skl=1,hrep=-2},{false,'The leak was found. Then a second one.'}}}},
sv_rival={t={false,'A rival'},x={false,'Exactly the same house opened across the street. Even the curtains match. The owner waves to you.'},o={{{false,'Wave back and be better'},{energy=-12,hrep=7},{false,'In a month he came to you as a guest and liked it.'}},{{false,'Cut the price'},{cash=-15,hrep=3},{false,'So did he. The town had a splendid month.'}}}},
sv_wed={t={false,'A wedding'},x={false,'They ask you to host a wedding for a hundred. Tomorrow. The bride has chosen where to cry.'},o={{{false,'Take it on'},{cash=32,energy=-25,hrep=6},{false,'Everybody cried, the cook too. The onions were praised.'}},{{false,'Decline with good wishes'},{hrep=-1,stress=-2},{false,'They hung your card where all could see it.'}}}},
})local cc={'sv_rat','sv_debt','sv_insp','sv_star','sv_flood','sv_rival','sv_wed'}local function aR(i,ag)if not i.alive then return end
local P=0
for l=#j.l,1,-1 do local m=j.l[l]local g,J=e.week(m);m.last=g-J;P=P+g-J
m.same=(m.was==m.o)and K(5,(m.same or 0)+0.5)or 0;m.was=m.o
local aW=a1(m,m.o)m.r=S(m.r+({-2,0,1,2})[aW+1],5,(o.S(a.hero)==m.c or m.m)and 100 or D(45,m.r-2))if m.m and m.r<80 and w(3)==1 then local aJ=1;for f=2,4 do if a1(m,f)>a1(m,aJ)then aJ=f end end;if w(3)>1 then m.o=aJ end end
end
if P>250 then P=P-E((P-250)*0.35)end
j.sum=P
if P>=0 then i.cash=i.cash+P;if ag and P>0 then ag.earned=(ag.earned or 0)+P end
else
local ay=-P
if i.cash>=ay then i.cash=i.cash-ay
else i.cash=0;local k=1;for l,m in ipairs(j.l)do if(m.last or 0)<(j.l[k].last or 0)then k=l end end
local m=table.remove(j.l,k);local B=G(W[m.k][1])..', '..o.title(o.Cities()[m.c])..b(false,': nothing to pay with, the house has closed.');a.log(b(false,'Business'),B);if ag then ag.stopReason=B end end
end
if a.noEvents or N.q[1]or x()<(j.next or 0)then return end
for l,m in ipairs(j.l)do if m.c==o.S(a.hero)and w(4)==1 then j.who=l;j.next=x()+28;N.push(cc[w(#cc)],{c=m.c});return end end
end
local function dg()local i,aF=a.person,j.net
a.header(G(W[aF][1])..b(false,': the chain'),b(false,'branches all over the country'))
a.btn(8,76,464,50,b(false,'Another kind of house'),function()local n={};for H,t in ipairs(j.l)do n[t.k]=(n[t.k]or 0)+1 end;for v=1,#W do local l=(aF+v-1)%#W+1;if(n[l]or 0)>=2 then j.net=l;a.page=1;return end end end)a.text(16,136,b(false,'A manager runs it from the first day.'),448,17)
local I,bS={},o.C(a.hero)for z,r in ipairs(o.Cities())do if not r.ghost and r.country==bS and r.class>=W[aF][4]then local cx;for H,t in ipairs(j.l)do if t.c==z and t.k==aF then cx=true end end;if not cx then I[#I+1]=z end end end
local g,J=a.pager(628,#I,7)
if#I==0 then a.wrap(b(false,'You are everywhere in this country. Abroad is left.'),180,444,26)end
for c=g,J do local z=I[c];local r=o.Cities()[z];local s=166+(c-g)*64
a.btn(8,s,464,58,o.title(r)..' · '..a.Civic.econState(r).tag..' · '..a.dollars(W[aF][2]),function()a.confirm(b(false,'Open a branch?'),G(W[aF][1])..', '..o.title(r)..'. '..a.dollars(W[aF][2])..'.',function()e.open(aF,z);j.i=nil end,b(false,'Open'))end)end
a.bottom(function()j.far=nil end)end
local function aw()if j.far and j.net then return dg()end
local i,d=a.person,o.S(a.hero);local r=d and o.Cities()[d]if r and r.ghost then d=nil end
a.header(b(false,'Houses for people'),b(false,'restaurants, shops, cinemas, offices'))
a.bold(16,84,b(false,'A week gives: ')..a.dollars(j.sum or 0),448,20)a.text(16,114,b(false,'Every month the town wants something else. Ask.'),448,18)a.tabs({b(false,'Mine'),b(false,'Open')})
local m=j.i and j.l[j.i]if a.filter==1 and m then
local p=W[m.k];local g,J=e.week(m,true)a.bold(16,210,G(p[1])..', '..o.title(o.Cities()[m.c]),448,21)a.bar(240,b(false,'Good name'),m.r,100)a.text(16,268,b(false,'Expected this week ')..a.dollars(g)..b(false,', costs ')..a.dollars(J)..(m.last and b(false,', last ')..a.dollars(m.last)or''),448,17)
a.bold(16,298,b(false,'What to offer people:'),448,18)for f=1,4 do local bq=m.hint and m.hint.m==a.year*12+a.current()and m.hint.o==f
a.btn(8,324+(f-1)*52,464,47,(m.o==f and'● 'or'○ ')..G(p[6][f])..(bq and b(false,' · wanted now')or''),function()u.tx(function()m.o=f;return true end)end)end
a.btn(8,536,464,50,b(false,'Spend time with people · 2 h'),function()e.stand(m)end)a.btn(8,591,228,46,m.v>=4 and b(false,'No room to grow')or b(false,'Expand · ')..a.dollars(e.cost(m)),function()if m.v>=4 then return end;if i.cash<e.cost(m)then a.err=b(false,'Not enough money.');return end
u.tx(function()i.cash=i.cash-e.cost(m);m.v=m.v+1;return true end)end)a.btn(244,591,228,46,m.m and b(false,'Dismiss the manager')or b(false,'Hire a manager'),function()u.tx(function()m.m=not m.m or nil;return true end)end)local b2=E(W[m.k][2]*(0.35+m.v*0.2)*(0.5+m.r/150))
a.btn(8,641,464,42,b(false,'Sell · ')..a.dollars(b2),function()a.confirm(b(false,'Sell the house?'),G(p[1])..'. '..b(false,'They offer ')..a.dollars(b2)..'.',function()u.tx(function()i.cash=i.cash+b2;table.remove(j.l,j.i);j.i=nil;return true end)end,b(false,'Sell'))end)
a.bottom(function()j.i=nil end);return
end
if a.filter==1 then
if#j.l==0 then a.wrap(b(false,'Here one earns by a good evening. Every month a town wants something else: guess, or ask people. The same houses in different towns help each other and make a chain.'),220,444,26)end
local n={};for H,t in ipairs(j.l)do n[t.k]=(n[t.k]or 0)+1;if n[t.k]==2 then j.net=j.net and n[j.net]and n[j.net]>=2 and j.net or t.k end end
local g,J=a.pager(628,#j.l,6)if next(n)and j.net and(n[j.net]or 0)>=2 then a.btn(8,562,464,54,b(false,'Chain: open in another town'),function()j.far=true;a.page=1 end)end
for l=g,J do local t=j.l[l];local s=208+(l-g)*58
a.card(8,s,464,53,function()j.i=l end)a.bold(20,s+5,G(W[t.k][1])..', '..o.title(o.Cities()[t.c]),440,18);a.text(20,s+29,b(false,'name ')..t.r..b(false,' · week ')..a.dollars(t.last or 0)..(cF(t)>0 and b(false,' · chain')or''),440,16)end
elseif not d then a.wrap(b(false,'Open where there are people.'),220,444,26)else
local s,I=208,{}for l,p in ipairs(W)do if a.year>=p[5]then I[#I+1]=l end end
local g,J=a.pager(628,#I,6)for c=g,J do local l=I[c];local p=W[l];do
a.btn(8,s,464,56,G(p[1])..' · '..a.dollars(p[2])..(r.class<p[4]and b(false,' · needs a bigger town')or b(false,' · up to ')..a.dollars(p[3])..b(false,'/wk')),function()if r.class<p[4]then e.open(l);return end
a.confirm(b(false,'Open: ')..G(p[1])..'?',o.title(r)..'. '..b(false,'Price ')..a.dollars(p[2])..b(false,'. Without the owner or a manager the good name melts.'),function()if e.open(l)then a.filter=1 end end,b(false,'Open'))
end);s=s+62 end end
end
a.bottom(a.back)end
u.reg('serv',{reset=function()j={l={}}end,week_end=aR,extra=function()return j end,setExtra=function(t)j=t or{};j.l=j.l or{}end,deal_cards=function(al)al[#al+1]={#j.l>0 and b(false,'Houses: ')..#j.l..b(false,' · week ')..a.dollars(j.sum or 0)or b(false,'Open a café, a hotel, a cinema, a farm'),function()j.i,j.far=nil,nil;a.open('serv',#j.l>0 and 1 or 2)end}end,
screens={serv=aw},})
end
