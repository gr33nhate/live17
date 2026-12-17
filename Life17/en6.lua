return function()
local c=L17
do
local a=c.V
local N,F,s,y,H,e9=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local b,M,bN,dF,aE,v=a.L,a.Hands,a.Pen,a.Rules,a.Odds,a.Scene
local Y,bA,cg,t=M.G,M.finish,M.act,v.dice
local o,ai,b9,aC,b8=a.World,a.Hero,a.Gigs,a.Past,a.EduLaw
local function G(L)return b(L[1],L[2])end
local function u()return a.elapsed or 0 end
local ab,d={},{}a.Army,a.Maim=ab,d
local an={arm={{false,'A lost arm'},{false,'Strength and agility are lower by 2. Heavy work and the wheel are closed until there is an artificial arm.'},{{1,2},{3,2}}},
leg={{false,'A lost leg'},{false,'Agility and stamina are lower. Every step is twice as hard, easier with an artificial leg.'},{{3,2},{2,1}}},eye={{false,'A lost eye'},{false,'Perception is lower by 2. No driving for a living and no ranks.'},{{6,2}}},
blind={{false,'Blindness'},{false,'Perception is lower by 4. Only work where one listens and speaks: school, radio, telephone, music, the town hall. No driving.'},{{6,4}}},
}d.KIND=an
for i,J in pairs(an)do a.Story.TRAITS[i]={J[1],J[2]}end
function d.has(l,i)local B=l and l.traits;return B and B[i]or nil end
function d.any(l)for i in pairs(an)do if d.has(l,i)then return true end end return false end
function d.give(...)return(c.F[6088]or c.cold(6088,function()return ab,an,b,d,aC,v,G,a,o,H,s,y end))(...)end
local ex={[91]=1,[112]=1,[94]=1,[72]=1,[73]=1,[92]=nil}
function d.unfit(l,a4,by,c6)local ch,c5,dY,dO=d.has(l,'arm'),d.has(l,'leg'),d.has(l,'eye'),d.has(l,'blind')if dO and not(ex[a4]or by==25 or by==13 or by==16 or by==15)then return b(false,'it needs eyesight')end
if dY and(by==19 or a4==60)then return b(false,'nobody with one eye is put at the wheel')end
if ch and(a4==14 or a4==15 or a4==72 or a4==50)then return b(false,'it needs both hands')end
if ch==1 and((c6 or 1)>=2 or by==19 or a4==60)then return b(false,'it cannot be done without an artificial arm')end
if c5==1 and(c6 or 1)>=2 then return b(false,'nobody can stand all day without an artificial leg')end
if(ch or c5)and(c6 or 1)>=3 then return b(false,'too heavy')end
if(ch or c5 or dY or dO)and a4 and a4>=116 and a4<=118 then return b(false,'not taken into the ranks')end
end
function d.noWheel(l)return d.has(l,'blind')and b(false,'You cannot see the road. There are tickets, lifts and friends.')or d.has(l,'arm')==1 and b(false,'One hand cannot hold the wheel. You need an artificial arm.')or nil end
function d.step(l)return(d.has(l,'leg')==2 and 1.3 or d.has(l,'leg')and 2 or 1)*(d.has(l,'blind')and 1.4 or 1)end
function d.price()return s(12,y((a.Civic.meanWeeklyWage(o.Cities()[o.S(a.hero)or 1])or 20)*1.6))end
function d.aid(...)return(c.F[6089]or c.cold(6089,function()return c,an,b,d,a,F end))(...)end
function d.sight(...)return(c.F[7001]or c.cold(7001,function()return c,b,d,aC,a,t,F end))(...)end
function d.rows(l,I)for K,i in ipairs({'arm','leg'})do if d.has(l,i)==1 then
a.btn(8,I,464,52,(i=='arm'and b(false,'An artificial arm · ')or b(false,'An artificial leg · '))..(l.vet and b(false,'free for a veteran')or a.dollars(d.price())),function()d.aid(i)end);I=I+58
end end
if d.has(l,'blind')and l.cat and a.year>=1950 then a.btn(8,I,464,52,b(false,'Eye surgery · ')..a.dollars(d.price()*2),d.sight);I=I+58 end
return I
end
v.later('maimed:big:must pension_first',117,function()return v end)
local function au(l)if not l.alive then return end
if l.pension then l.cash=l.cash+l.pension;if not l.pen1 then l.pen1=1;v.push('pension_first')end end
if a.noEvents then return end
if ai.age(l)>=60 and not l.traits.blind and a.Body.lot(0.045)then
l.cat=1;d.give(l,'blind',b(false,'The world clouded year after year like an old mirror, and one morning it went out.'))
end
ab.week(l)end
local eD,eA,e7,e8,bM,bd=64,44,16,96,7,8
Y.soldier={name={false,'The battlefield'},at={440,480}}dF.add('soldier',Y.soldier.name,{false,'Reach the enemy trench at the top. Preferably alive and not alone.'},
{false,'A move is a step to a neighbouring square, diagonals too. Hatching: where a gun fires this move. A circle: where a shell falls. Bullets do not reach into a crater; lying down (tap your own square) is harder to hit. A gun fires for two moves and spends one changing its belt: then it says "belt", time for a dash. Tap a gun: close up a grenade silences it for good. Tap a wounded man beside you to bandage him.'},
{false,'Three wounds and you are carried off the field. With two wounds the trench is taken but earns one star. The attack ends at dusk; staying in your own trench earns no star.'})
local function bT(x,I)return x+(I-1)*bM end
local function ef(w,x,I)for i,ag in ipairs(w.ne)do if ag[1]==x and I==1 and ag[2]==1 then return i end end end
local function ed(w,x,I)for i,q in ipairs(w.fr)do if q[1]==x and q[2]==I then return i end end end
function Y.soldier.aim(...)return(c.F[7002]or c.cold(7002,function()return bM,bd,H,t,bT,s,F end))(...)end
function Y.soldier.new(w,bm)w.lv,w.m,w.ne,w.fr,w.gr,w.t,w.hit,w.sv,w.low=bm,{},{},{},2,21-bm,0,0,nil
for I=1,bd do for x=1,bM do w.m[bT(x,I)]=I>1 and I<bd and(t(100)<=24 and 1 or t(100)<=13 and 2 or 0)or 0 end end
w.x,w.y=4,bd
local a8={1,2,3,4,5,6,7}for K=1,F(bm+1,3)do local i=t(#a8);w.ne[#w.ne+1]={table.remove(a8,i),1,0}end
for i=1,3 do w.fr[i]={({2,3,6})[i],bd,1}end
Y.soldier.aim(w)end
local function gX(w,aX)w.hit=w.hit+1
w.msg=aX
if w.hit>=3 then bA(0,b(false,'After that you remember only the sky and somebody\'s hands under your arms.'));return true end
end
local eM={{false,'Something burned your shoulder. Bearable, and you can still fight.'},{false,'A blow in the side. The flask took half of it.'}}local function eq(...)return(c.F[7003]or c.cold(7003,function()return Y,eM,b,bM,bd,aE,G,H,t,bA,bT,ed,F,ef,gX end))(...)end
function Y.soldier.tap(...)return(c.F[7004]or c.cold(7004,function()return b,aE,a,e9,t,bT,ed,s,ef,eq end))(...)end
local function fT(x,I,cV,fs)if fs then a.ink(x-13,I+8,26,4);a.box(x-18,I+4,9,8);a.line(x-4,I-8,x+4,I-8);a.line(x,I-12,x,I-4);return end
local l={x-12,I-2,x-10,I-10,x-4,I-15,x+4,I-15,x+10,I-10,x+12,I-2,x-12,I-2}a.cut(x-12,I-15,24,32)if cV then a.ink(x-10,I-10,21,8);a.ink(x-5,I-14,11,4);a.ink(x-9,I+7,19,9)else a.box(x-9,I+7,19,9)end
a.g:polyline(l);a.box(x-6,I-2,13,9)end
function Y.soldier.draw(...)return(c.F[7005]or c.cold(7005,function()return eA,eD,Y,b,bM,bd,a,e7,e8,cg,bA,N,fT,bT,y,eq end))(...)end
local ca={{{false,'field'},0},{{false,'wood'},1},{{false,'hill'},2},{{false,'river'},1},{{false,'town'},2}}Y.command={name={false,'The staff map'},at={440,64}}dF.add('command',Y.command.name,{false,'Break the front in one place, or push it back by the end of the sixth day.'},
{false,'The enemy is at the top, you are at the bottom. Choose a sector: under the map the staff counts the odds of attack and defence. Without scouts the enemy is known as a fork, like 2-4; scouting for one night gives the exact number and an arrow where they will strike. Three orders a day. Artillery knocks out a battalion and adds 1 to an attack. A hill or a town gives defence two, a wood or a river one, trenches one more. Strike where success is high, hold where they will strike.'},
{false,'At night the orders are carried out. Strengths are compared, with a little luck. Three steps forward in one sector is a breakthrough and victory, three steps back a rout. Behind every battalion stand a thousand people.'})
function Y.command.plan(w)local aK,cx
for i,g in ipairs(w.s)do g.hit=nil;local f=g.e-g.u-(g.p>0 and-1 or 0)-ca[g.t][2]*0.5+t(3);if g.e>=2 and(not cx or f>cx)then aK,cx=i,f end end
if aK and(cx>=1 or t(3)>1)then w.s[aK].hit=1 end
if w.lv==3 and t(2)==1 then local i=t(5);if w.s[i].e>=3 then w.s[i].hit=1 end end
for K,h in ipairs(w.s)do h.lo=s(0,h.e-t(3)+1)end
end
local function eh(w,g,fc)local eb=s(0,y((aE.s(4)-5)/3));local bV=ca[g.t][2]local aN,a0=g.e,g.e;if not g.see then aN=g.lo or g.e;a0=aN+2 end
local aa,ak=0,0
for k=aN,a0 do for m=0,2 do for J=0,2 do ak=ak+1
if fc then if k==0 or g.u+m+(g.fire and 1 or 0)+eb>k+(g.hit and 0 or bV)+J then aa=aa+1 end
elseif g.u>0 and k+m<=g.u+bV+(g.dig and 1 or 0)+J+eb then aa=aa+1 end
end end end
return y(aa*100/ak),aN,a0
end
Y.command.odds=eh
function Y.command.new(w,bm)w.lv,w.s,w.r,w.o,w.d,w.gun,w.lost,w.sel,w.log=bm,{},4,3,1,3,0,3,{}
for i=1,5 do w.s[i]={u=2,e=2+(t(3)==1 and 1 or 0)-(t(4)==1 and 1 or 0),p=0,t=t(5)}end
for K=1,bm do local g=w.s[t(5)];g.e=g.e+1 end
w.er=1+bm
Y.command.plan(w)end
local eU={add=function(w,g)if w.r<1 then return b(false,'The reserve is empty.')end;if g.u>=6 then return b(false,'No room for more here.')end;w.r=w.r-1;g.u=g.u+1 end,
back=function(w,g)if g.u<1 then return b(false,'Nobody is here.')end;w.r=w.r+1;g.u=g.u-1;g.atk=nil end,see=function(w,g)if g.see then return b(false,'This has been scouted.')end;g.see=1 end,gun=function(w,g)if w.gun<1 then return b(false,'The shells have run out.')end;w.gun=w.gun-1;g.e=s(0,g.e-1);g.fire=1;g.see=1 end,
dig=function(w,g)if g.dig then return b(false,'Trenches are dug here.')end;if g.u<1 then return b(false,'Nobody is here.')end;g.dig=1;g.atk=nil end,atk=function(w,g)if g.atk then return b(false,'The order is given.')end;if g.u<1 then return b(false,'Nobody is here.')end;g.atk=1 end,
}function Y.command.order(w,j)if w.o<1 then a.err=b(false,'No more orders today: let the night come.');return end
local bw=eU[j](w,w.s[w.sel]);if bw then a.err=bw;return end
w.o=w.o-1
end
function Y.command.night(...)return(c.F[7006]or c.cold(7006,function()return Y,b,ca,aE,t,bA,s,F,y end))(...)end
local e1,eQ,eP,e0=91,12,250,26
local function fW(...)return(c.F[7007]or c.cold(7007,function()return bN end))(...)end
local function fX(B,x,I)local aa=pcall(fW,B,x,I);if not aa and B==5 then for i=0,1 do local m=x-24+i*28;bN.shape({m,I+10,m,I-4,m+10,I-12,m+20,I-4,m+20,I+10},3);bN.solid(m+7,I+2,6,8)end end end
local function fM(x,I,g,cV)a.cut(x-20,I-13,40,26);a.box(x-20,I-13,40,26);a.box(x-19,I-12,38,24)if cV then a.ink(x-17,I-10,10,20)else a.line(x-18,I-11,x-8,I+11);a.line(x-8,I-11,x-18,I+11);a.line(x-7,I-11,x-7,I+11)end
if#g>2 then a.bold(x-7,I-9,g,28,15,true)else a.bold(x-6,I-11,g,24,18,true)end
end
function Y.command.draw(...)return(c.F[7008]or c.cold(7008,function()return Y,b,ca,eP,eQ,bN,e0,e1,G,a,cg,H,N,fM,fX,eh end))(...)end
local bO={[116]={false,'private'},[117]={false,'sergeant'},[118]={false,'lieutenant'},[119]={false,'colonel'},[120]={false,'general'}}
function ab.war()local e=o.S(a.hero);for K,af in ipairs(a.Events.list)do if af.k=='war'and(af.co==nil or af.co==o.C(a.hero)or af.cid==e)then return af end end end
function ab.inArmy()local Q=a.Jobs.current;return Q and Q.roleId>=116 and Q.roleId<=120 and Q.roleId or nil end
function ab.locked()return ab.f~=nil end
local eV={{{false,'The first week: they teach you to dig. Digging turned out to be the chief military craft.'},{false,'The kitchen fell behind, but the band caught up. You march to music and hunger.'},{false,'There is a new map at headquarters. The old one went to the cook, with stains marking the supplies.'}},
{{false,'Rain for the third week. The boots lead a life of their own and walk by themselves.'},{false,'At night they sang on the other side. A known tune, foreign words.'},{false,'The mail came. Somebody was sent socks, and the whole company discusses them.'}},
{{false,'They say this is the last offensive. They said so last time too.'},{false,'It is spring and a lark sings over no man\'s land. Both sides listen.'},{false,'Somebody planted onions on the parapet. They came up before the order did.'}},
}function ab.start(...)return(c.F[7009]or c.cold(7009,function()return ab,b,d,a,o,t end))(...)end
local function f5(...)return(c.F[7010]or c.cold(7010,function()return ab,a,s end))(...)end
function ab.fighting()local w=M.cur;return w and not w.stars and w.gig and w.gig.id=='front'end
function ab.battle(...)return(c.F[7011]or c.cold(7011,function()return ab,c,M,ai,a,H,f5 end))(...)end
local function fq(l,aX)l.alive=false;l.health=0;l.deathCause='violence';l.deathNote=aX;ab.f=nil;b8.checkDeathBio()end
local dA={{false,'a medal for bravery'},{false,'a medal for saving a comrade'},{false,'an order, heavy and on a pin'}}b9.NAMES.front={false,'At the front'}function b9.ENDS.front(...)return(c.F[7012]or c.cold(7012,function()return ab,ai,b,d,bO,G,a,H,t,fq,s end))(...)end
function ab.home(...)return(c.F[7013]or c.cold(7013,function()return ab,c,ai,an,b,d,dA,aC,bO,v,G,a,o,s end))(...)end
function ab.promote(n)local Q=a.Jobs.current;local h=a.Jobs.role(n);if not Q or not h then return end
local b5=a.Jobs.role(Q.roleId);local i=h[6]/b5[6]Q.roleId,Q.posTitle,Q.tier,Q.load=n,b(h[4],h[5]),h[3],h[8];Q.basePay=y((Q.basePay or Q.weeklyPay)*i);Q.weeklyPay=y(Q.weeklyPay*i)
a.person.job,a.person.jobTitle=n,Q.posTitle..' · '..(Q.employer or'')end
function ab.desert(...)return(c.F[7014]or c.cold(7014,function()return ab,c,b8,b,aE,aC,a,o end))(...)end
local function fx(...)return(c.F[7015]or c.cold(7015,function()return ab,ai,b,dA,eV,bN,bO,G,a,o,F end))(...)end
v.later('army_call:big',118,function()return ab,b,v,a,o end)
function ab.week(l)local af=ab.war()if af and ab.inArmy()and not ab.f and not af.served and not v.q[1]and o.S(a.hero)then af.served=1;v.push('army_call',{})end
end
M.ROLE[116],M.ROLE[117],M.ROLE[118],M.ROLE[119],M.ROLE[120]='seek','seek','truth','truth','truth'
M.CALL.soldier,M.CALL.command={false,'The flare is up: it is time.'},{false,'The map is spread, the pencils are sharp.'}M.THANKS.soldier,M.THANKS.command={false,'A comrade found you three towns away. He brought that very flask.'},{false,'A soldier saluted you in the market with a cabbage under his arm.'}
b9.GAME.soldier,b9.GAME.command={false,'a battle'},{false,'command'}c.reg('army',{reset=function()ab.f=nil end,week_end=au,extra=function()return{f=ab.f}end,setExtra=function(x)ab.f=x.f end,screens={front=fx},})
end
do
local a=c.V
local b,v,bJ=a.L,a.Scene,a.Days
local t,aG,c3=v.dice,bJ.try,v.fx
local function G(L)return b(L[1],L[2])end
local function f0(aI,cn,fR,bw,fg)return function(l,m)if t(100)<=aI then return G(fR)..' '..c3(l,cn,m)end;return G(fg)..' '..c3(l,bw,m)end end
v.later('q_circus q_petard q_twin q_flat q_bees q_piano q_chess q_ring q_vote q_ladder q_film:when=1910 q_swap q_frost:cold=1 q_heat:hot=1 q_goat q_ghost q_match q_debtor q_lamp q_lost q_stamp q_paint q_guard q_parade q_string q_find q_defend',119,function()return b,v,a,t,c3,f0,aG end)for K,i in ipairs({'q_circus','q_petard','q_twin','q_flat','q_bees','q_piano','q_chess','q_ring','q_vote','q_ladder','q_film','q_swap','q_frost','q_heat','q_goat','q_ghost','q_match','q_debtor','q_lamp','q_lost'})do bJ.STREET[#bJ.STREET+1]=i end
local bu=bJ.TRADE
bu[16],bu[23],bu[24],bu[25],bu[26]={'q_stamp'},{'q_paint'},{'q_guard','q_parade'},{'q_string'},{'q_find'}bu[14]={'d_case','q_defend'}function bJ.fits(i)local J,A=v.mark(i),a.heat(a.hero)return not(J.cold and A>-1 or J.hot and A<22 or J.when and a.year<J.when or i=='q_parade'and not(a.Army and a.Army.inArmy()))
end
local cJ=a.Runs.EV
local function aw(ac,k)if cJ[ac]then cJ[ac][#cJ[ac]+1]=k end end
for K,ac in ipairs({'lorry','bus','call'})do
aw(ac,{{false,'Road menders ahead. They are digging to find where they dug yesterday.'},{{false,'Wait with them'},{t=20,m=3,z=-6},{false,'They gave you tea from a kettle found in the same hole.'}},{{false,'Drive round over the field'},{t=4,l=-6,z=4},{false,'The field was a vegetable garden. Whose, they shouted after you.'}}})
aw(ac,{{false,'At the crossing the traffic policeman is dancing. The traffic stands and watches.'},{{false,'Clap'},{t=12,m=10},{false,'He bowed and let you through first.'}},{{false,'Drive through to the music'},{t=1,z=2},{false,'You kept the beat.'}}})
aw(ac,{{false,'A car by the road with legs sticking out from under it. The legs are waving.'},{{false,'Stop and help'},{t=18,m=10},{false,'You lent a spanner. The legs said thank you.'}},{{false,'Hoot and drive on'},{m=-4},{false,'The legs replied with a gesture. You did not know legs could do that.'}}})
aw(ac,{{false,'Geese cross the road in formation. The last one stops and looks at your number plate.'},{{false,'Let them all pass'},{t=8,m=4},{false,'They passed. The last one nodded.'}},{{false,'Squeeze along the edge'},{t=2,l=-4},{false,'You passed side by side. The goose did not yield a feather.'}}})
end
local W=a.Way.EV
local function bs(ac,k)W[ac][#W[ac]+1]=k end
bs('foot',{{false,'A door stands in the middle of the field. Just a door in its frame, no house.'},{{false,'Go in'},{m=10,st=-8},{false,'On the other side is the same field, but the mood is different.'}},{{false,'Knock'},{m=6,t=5},{false,'Nobody opened. Politeness costs nothing.'}}})
bs('foot',{{false,'Mowers are having lunch under a birch and wave a spoon at you.'},{{false,'Join them'},{t=40,s=35,m=8},{false,'Kvass, bacon, a cucumber and three years of news.'}},{{false,'Help with the mowing'},{t=90,e=-14,c=4,m=5},{false,'You did two rows. They paid you and taught you to whet a scythe.'}}})
bs('foot',{{false,'Boys are building a dam and ask a toll: one secret.'},{{false,'Tell a secret'},{m=10,st=-10},{false,'You feel lighter. The secret will go no farther than the brook.'}},{{false,'Wade across'},{t=10,h=-1},{false,'Wet feet, but the secret is still yours.'}}})
bs('foot',{{false,'A notice on a post: "Careful, it gets interesting further on."'},{{false,'Go carefully'},{t=20,m=5},{false,'It was interesting: a nest, a rainbow and somebody\'s dancing sheep.'}},{{false,'Add "very"'},{m=8},{false,'The next traveller stopped and straightened his hat.'}}})
bs('wheels',{{false,'Two carts met on the bridge. Neither has given way since morning. They already share a fire.'},{{false,'Make peace'},{t=15,m=8},{false,'They tossed a coin. It fell into the river and both went in after it.'}},{{false,'Look for a ford'},{t=35,k=-1},{false,'There was a ford. By the sign "no ford".'}}})
bs('wheels',{{false,'A village fair right on the road. You are surrounded by bread rings.'},{{false,'Buy a bit of everything'},{c=-3,s=30,m=10,t=25},{false,'They hung a string of bread rings on the mirror. It is an ornament now.'}},{{false,'Drive slowly through'},{t=15},{false,'On the way out you found two children and a cock in the back. You returned them.'}}})
bs('wheels',{{false,'An oven stands by the road. Just an oven, warm, with a smell coming from it.'},{{false,'Look inside'},{s=25,m=8,t=8},{false,'A pie and a note "one slice a person". You were honest.'}},{{false,'Put some wood in'},{m=10,t=5},{false,'The next one will have it hot.'}}})
c.reg('chance',{})
end
do
local a=c.V
local N,F,s,y,H=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,v=a.L,a.Scene
local o,ai,t=a.World,a.Hero,v.dice
local function u()return a.elapsed or 0 end
local O={last={}}a.Care=O
local dC={{false,'Health'},{false,'Energy'},{false,'Food'},{false,'Nerves'}}
local function G(L)return b(L[1],L[2])end
local function dm(l,i)return y(i==1 and l.health or i==2 and l.energy or i==3 and l.satiety or l.stress or 0)end
local function bw(l,i)local L=dm(l,i);if i==4 then return L>=70 end;return L<=({35,18,25})[i]end
local function cg(...)return(c.F[7016]or c.cold(7016,function()return c,ai,b,a,H end))(...)end
local function fQ(bl,g,gH)return{bl,function()a.open(g,gH or 1)end}end
local function gu(bl)return{bl,function()c.tx(function()a.Week.restDay()end)end}end
local function el(...)return(c.F[7017]or c.cold(7017,function()return c,O,b,a,o,cg,H,fQ,s,u,gu end))(...)end
local function aX(...)return(c.F[7018]or c.cold(7018,function()return b,a end))(...)end
local function ap(...)return(c.F[7019]or c.cold(7019,function()return b,dC,G,a,H,N,el,dm,aX end))(...)end
local function cq()a.screen='care';a.filter=4;ap()end
local function ak(i)return{{false,'Show every way'},function()a.Scene.after=function()a.open('care',i)end;return b(false,'You took a sheet and wrote down what helps.')end}end
local function fJ(i)return function(l)if t(3)>1 then return b(false,'It did not go away, but it did not get worse.')end
if i==4 then l.mood=H((l.mood or 60)-8,0,100);l.stress=F(100,l.stress+6);return b(false,'In the evening you shouted at the coat stand. It kept silent, the neighbours did not.')end
if i==1 then l.health=s(8,l.health-4);return b(false,'By evening it was worse. The body keeps a record.')end
l.health=s(8,l.health-3);return b(false,'It went dark before your eyes right on the stairs. You sat for a while and it passed.')end end
v.later('care_4 care_3 care_2 care_1',120,function()return v,ak,fJ end)local function cW(l,ad)if not l.alive or a.noEvents or a.Army and a.Army.f or not o.S(a.hero)or a.EduLaw.prisonDays>0 or v.q[1]or a.Way and a.Way.cur then return end
local B=o.city(a.hero);if not B or B.ghost then return end
for K,i in ipairs({1,4,3,2})do
if bw(l,i)and u()-(O.last[i]or-99)>=12 and u()-(O.any or-99)>=4 then
O.last[i],O.any=u(),u();v.push('care_'..i,{})if ad and not ad.stopReason then ad.stopReason=G(dC[i])..': '..dm(l,i)..'.'end
return
end
end
end
O.remedies=el
c.reg('care',{reset=function()O.last,O.any,O.guest,O.cup,O.walk={},nil,nil,nil,nil end,day_step=cW,extra=function()return{l=O.last,a=O.any,g=O.guest}end,setExtra=function(x)O.last,O.any,O.guest=x.l or{},x.a,x.g end,screens={care=ap,nerves=cq}})
end
do
local a=c.V
local N,F,s,y,H=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local o,aj,aB,v,Z,R,aZ,_=a.World,a.Civic,a.Know,a.Scene,a.Politics,a.Town,a.Mayor,a.EduLaw
local function G(L)return b(L[1],L[2])end
local function u()return a.elapsed or 0 end
local function t(f)return v.dice(f)end
local U={}a.Purse=U
local r
local function aU()return{g={},t=0}end
r=aU()U.short=a.money
local cK={care={{{false,'Doctors'},0.42,2.2},{{false,'Nurses, orderlies'},0.30,0.9},{{false,'Medicines, bandages'},0.16},{{false,'Repairs, heating, food'},0.12}},
edu={{{false,'Teachers'},0.62,1.3},{{false,'Caretakers'},0.12,0.6},{{false,'Books, heating, repairs'},0.26}},safe={{{false,'Policemen'},0.48,1.1},{{false,'Firemen'},0.26,1},{{false,'Cars, uniforms, radios'},0.26}},
clean={{{false,'Fitters, engineers'},0.28,1.1},{{false,'Sweepers, dustmen'},0.34,0.65},{{false,'Pipes, pumps, lorries'},0.38}},road={{{false,'Road workers'},0.46,0.9},{{false,'Gravel, asphalt, rollers'},0.54}},
social={{{false,'People on benefit'},0.72,0.25},{{false,'Carers, tutors'},0.16,0.8},{{false,'Food, coal for shelters'},0.12}},}U.STAFF=cK
local function a1(X)for K,bW in ipairs(aZ.LINES)do if bW[1]==X then return bW end end end
function U.staff(e,X,i)local k,a7=cK[X][i],aZ.cost(e,a1(X))local V=a7*k[2]if not k[3]then return nil,nil,y(V)end
local aH=s(1,y(Z.flow(e).wage*k[3]))return V>0 and s(1,y(V/aH))or 0,aH,y(V)end
function U.doctors(e)
local B=o.Cities()[e]if(B.d and B.d.doctors or 0)<=0 then return 0 end
return(U.staff(e,'care',1))end
U.sum=0
local function dd(...)return(c.F[7020]or c.cold(7020,function()return b,U,a,H,N,s,F end))(...)end
function U.noise(gQ,f)return H(6+y(120*(f/s(1,gQ))^0.7),7,100)end
function U.steal(...)return(c.F[7021]or c.cold(7021,function()return c,b,aZ,U,Z,a,N,s,F end))(...)end
function U.term(e,gL)return a.Code.term(e,gL)end
function U.owed()return r.back and r.back[2]or 0 end
function U.clear()r.back=nil end
function U.owe(e,f)if f>0 then r.back={e,f}end end
function U.seize()local C,l=r.back,a.person
if not C then return 0 end
r.back=nil
local f=F(s(0,l.cash),C[2])if f<1 then return 0 end
l.cash=l.cash-f
if o.Cities()[C[1]]then local K,gO=Z.ensureCityGov(C[1]);Z.treasury[C[1]]=gO+f end
a.log(b(false,'Court'),b(false,'What was stolen went back to the treasury: ')..a.dollars(f)..'.')return f
end
local cL={{{false,'A night train, a false passport'},66,{false,'The passport belongs to a man with a moustache. You will have to grow one.'}},
{{false,'A smugglers\' boat'},84,{false,'Reliable, but they take a sixth of all you carry.'}},{{false,'An official visit'},78,{false,'Free and with a band. If nobody suspects you yet.'}},
}U.WAY=cL
function U.fare(i,e)if i==1 then return(Z.flow(e).wage)*6 elseif i==2 then return s(50,N(a.person.cash/6))end
return 0
end
function U.chance(i)return H(y((a.Odds.sneak(cL[i][2]))-aZ.susp*(i==3 and 0.75 or i==1 and 0.35 or 0.2)),5,95)
end
function U.havens(...)return(c.F[7022]or c.cold(7022,function()return o end))(...)end
local function f3(b4)if a.Runs then a.Runs.cur=nil end;if a.Trip then a.Trip.cur=nil end
a.hero=o.cityHex(b4);a.sel,a.center=a.hero,a.hero
a.Items.onHexEnter(a.hero);a.Transit.syncHere();o.updateRoutes()aB.onArrive(b4);if a.Store.swapActiveTown then a.Store.swapActiveTown(b4)end
end
function U.flee(...)return(c.F[7023]or c.cold(7023,function()return c,b,_,aZ,U,Z,r,a,o,t,N,F,f3,u end))(...)end
v.later('p_hunt',121,function()return b,_,U,r,v,a,t,N,s,F,u end)local eK={0.8,1,1.3,1.7,2,2.5}local function gS(e,f)return 7*math.log(1+f/(2*Z.flow(e).wage))/(eK[o.Cities()[e].class or 1]or 1)end
local bO={{50,{false,'your name on a plaque'}},{500,{false,'an honorary citizen'}},{5000,{false,'a street named after you'}}}
function U.given(e)return r.g[e]or 0 end
function U.rank(e,f)local n
for K,h in ipairs(bO)do if(f or U.given(e))>=h[1]*Z.flow(e).wage then n=h end end
return n
end
function U.note(...)return(c.F[7024]or c.cold(7024,function()return b,U,Z,r,G,a,o,s,F,y,gS end))(...)end
local du={{'town',{false,'Treasury'},{false,'The town decides what to spend it on. The roads will show.'}},
{'care',{false,'Hospital'},{false,'Medicines, doctors, beds. Health care improves while the money lasts.'}},{'edu',{false,'Schools'},{false,'Books, stoves, teachers. Schools stay open while the money lasts.'}},
{'clean',{false,'Parks'},{false,'Trees, sweepers, clean water. The town is cleaner while the money lasts.'}},{'poor',{false,'The poor'},{false,'A soup kitchen and coal for winter. Not all say thanks, but all remember.'}},
}U.GIFT=du
function U.weeks(e,X,f)local bW=a1(X);if not bW then return 0 end
local w=s(1,Z.base(e)*0.92*bW[3]*0.1)return F(104,N(f/w))end
function U.give(...)return(c.F[7025]or c.cold(7025,function()return c,aj,b,aZ,U,Z,G,R,a,o,N,s,F,y end))(...)end
function U.go(f2,m)U.mode,U.arg,U.sum,U.way,U.to,U.from=f2,m,0,1,1,a.screen
U.back={a.screen,a.filter}a.err=nil;a.filter,a.page=1,1;a.screen='purse'end
local function ec()local C=U.back or{'politics'};a.screen=C[1];a.filter=C[2]end
local function aG(bj)return function()local aa,ac=bj();if not aa then a.err=ac or b(false,'Not now.')end end end
local function aO(I,m,C,w)a.text(16,I,m,292,18);if C then a.bold(312,I,C,152,19,true)end;if w then a.text(16,I+24,w,448,16)end end
local function cr(f)local g=string.format('%.1f',f):gsub('%.0$','');return b(false,g)..'%'end
local bg={}function bg.flow(...)return(c.F[7026]or c.cold(7026,function()return b,aZ,U,Z,G,R,a,o,s,cr,aO end))(...)end
function bg.line(...)return(c.F[7027]or c.cold(7027,function()return b,aZ,U,Z,cK,G,a,o,a1 end))(...)end
function bg.steal(...)return(c.F[7028]or c.cold(7028,function()return b,aZ,U,Z,a,s,dd,aG end))(...)end
function bg.gift(...)return(c.F[7029]or c.cold(7029,function()return du,b,U,G,a,a1,s,dd,aG end))(...)end
function bg.great(...)return(c.F[7030]or c.cold(7030,function()return b,U,a,ec,s,dd end))(...)end
function bg.flee(...)return(c.F[7031]or c.cold(7031,function()return b,aZ,U,G,a,o,cL,H,aG end))(...)end
local function ap(...)return(c.F[7032]or c.cold(7032,function()return U,Z,R,a,o,bg,ec end))(...)end
local function au(l)if r.back and not r.hunt and not _.legalCase and not a.jailed()then r.back=nil end
local A=r.hunt
if A and not a.noEvents and not a.jailed()and u()>=A[3]and o.S(a.hero)and o.Cities()[o.S(a.hero)].country~=A[1]then
if v.push('p_hunt',{c=o.S(a.hero),m=a.dollars(A[2]),s=A[2]})then A[3]=u()+45 end
end
end
c.reg('purse',{reset=function()r=aU();U.mode,U.sum,U.up,U.back=nil,0,nil,nil end,week_end=au,extra=function()return r end,setExtra=function(x)r=aU();for i,L in pairs(x)do r[i]=L end;local ag={};for i,L in pairs(r.g or{})do ag[tonumber(i)or i]=L end;r.g=ag end,
screens={purse=ap},})
end
do
local a=c.V
local N,F,s,y,H=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local o,_,T,v,aE,Z=a.World,a.EduLaw,a.Prison,a.Scene,a.Odds,a.Politics
local t=v.dice
local function G(L)return b(L[1],L[2])end
local function u()return a.elapsed or 0 end
local O={};a.Code=O
local ah,b7=365,99999
O.YEAR,O.EVER=ah,b7
function O.law(...)return(c.F[7033]or c.cold(7033,function()return a end))(...)end
local function cA(f,m,C,w)local ac,i=f%10,f%100;return f..' '..(ac==1 and i~=11 and m or ac>=2 and ac<=4 and(i<12 or i>14)and C or w)end
function O.span(J)if J>=90000 then return b(false,'for life')end
if J<60 then return J..b(false,' days')end
local I=N(J/ah);local ac=N((J-I*ah)/30.5)local g=I>0 and(a.ru and cA(I,'год','года','лет')or I..(I==1 and' year'or' years'))or''if ac>0 and I<10 then g=g..(g~=''and' 'or'')..(a.ru and ac..' мес.'or ac..(ac==1 and' month'or' months'))end
return g
end
local an={{{false,'Murder'},15*ah,1},{{false,'Violent felony'},15*ah,1},{{false,'Armed raid'},6*ah},{{false,'Assault & raid'},2*ah},{{false,'An attempted raid'},300},{{false,'Robbery'},500},{{false,'Attempted robbery'},120},{{false,'Robbery and extortion'},4*ah},
{{false,'Extortion'},300},{{false,'Threats and extortion'},240},{{false,'Burglary'},270},{{false,'Illegal enterprise'},300},{{false,'Attempted bribery'},60},{{false,'Bribery'},150},{{false,'Corruption'},2*ah},
{{false,'Desertion'},2*ah,2},{{false,'Carrying stolen goods'},60},{{false,'Keeping stolen goods'},90},{{false,'Confession'},200},{{false,'A tip from a former partner'},ah},
}local function aJ(g)for K,i in ipairs(an)do if G(i[1])==g then return i end end end
function O.theft(e,f)local B=o.Cities()[e]local aH=s(500,(a.Civic.meanWeeklyWage(B)or 40)*52)return y(1.2*ah*(s(0,f)/aH)^0.5)end
function O.term(e,f)return H(O.theft(e,f),45,30*ah)end
function O.grand(e,f)return f>=Z.base(e)*2 end
function O.threat(...)return(c.F[7034]or c.cold(7034,function()return O,b,a,o,ah,N,F,y end))(...)end
function _.openCase(...)return(c.F[7035]or c.cold(7035,function()return _,T,a,o,N,aJ,s,F,u,y end))(...)end
function O.capital(S,az)az=az or O.law(S.country)return az.death and((S.kills or 0)>=2 or az.harsh>=2 and(S.kills or 0)>=1 or S.war==1 and az.harsh>=2 or az.harsh==3 and S.grand==1)or false
end
function O.range(S)local az=O.law(S.country)local J=S.prisonDays*az.k*O.soft(S)local m,C=y(J*0.75),y(J*1.25)local gb=C>az.top*ah or(S.kills or 0)>=1
return F(m,az.top*ah),F(C,az.top*ah),O.capital(S,az)and'death'or gb and az.life and(C>az.top*ah or(S.kills or 0)>=2 or az.harsh>=2)and'life'or nil
end
function O.soft(S)local i=1
if S.hasLawyer then i=i*(S.star and 0.6 or 0.78)end
if S.speech then i=i*(S.speech>=26 and 0.6 or S.speech>=16 and 0.75 or S.speech>0 and 0.88 or 1.1)end
if S.plea=='guilty'then i=i*0.7 elseif S.plea=='back'then i=i*0.55 end
return i
end
function O.fee(S,b2)return y((35+F(S.prisonDays,25*ah)*0.25)/5)*5*(b2 and 4 or 1)end
local c8=_.mercy
function _.mercy(S)local f,aX=c8(S)local ag=S.prisonDays>10*ah and 0.45 or S.prisonDays>2*ah and 0.65 or S.prisonDays>200 and 0.85 or 1
if S.plea then ag=0 end
return y((f+(S.star and 10 or 0))*ag),aX
end
local function as(ad,g)a.log(b(false,'Court'),g);if ad then ad.stopReason=g end;a.err=g end
local function d7(...)return(c.F[7036]or c.cold(7036,function()return O,_,T,v,a,t,aJ,u end))(...)end
O.jail=d7
local function fZ(S,az)local f=S.kills or 0;return f>=2 and 50 or f==1 and(az.harsh==3 and 35 or az.harsh==2 and 14)or 0 end
function O.verdict(...)return(c.F[7037]or c.cold(7037,function()return O,b7,b,_,aE,T,a,ah,t,d7,fZ,s,F,u,y,as end))(...)end
function _.hearing(l,ad)local S=_.legalCase
if not S or _.prisonDays>0 then return end
if o.C(a.hero)~=S.country then
if not S.absent and u()>=S.dueDay+30 then
S.absent=u();S.prisonDays=y(S.prisonDays*1.15)+7;S.fine=N(S.fine*1.5)if ad then ad.stopReason=b(false,'Tried in absence: a harsher sentence waits if you return.')end
elseif S.absent and not S.kills and u()>(tonumber(S.absent)or S.dueDay)+O.limit(S)then
_.legalCase=nil
as(ad,b(false,'The case is too old now: nobody at home is looking for you. The detective even sent a postcard.'))
end
return
end
if u()<S.dueDay then return end
if S.prisonDays>60 and not S.asked and not a.noEvents then
S.asked=1
if v.push('law_day',{c=S.cid,m=S.charge})then return end
end
O.verdict(l,ad)end
function O.limit(S)return H(S.prisonDays,3*ah,15*ah)end
v.later('law_day:must law_said:must:jail:quiet law_eve:must:jail:quiet',122,function()return b,_,aE,v,a,F end)local function bz(f,g)T.kind,T.kill=nil,nil
T.total=T.served+f;_.prisonDays=s(1,f)a.log(b(false,'Court'),g);a.err=g
end
function O.appeal(...)return(c.F[7038]or c.cold(7038,function()return c,O,b,_,aE,T,a,ah,bz,t,s,u,y end))(...)end
function O.appealFee(b2)return y((60+F(T.total,25*ah)*0.15)/5)*5*(b2 and 4 or 1)end
function O.appealOdds(b2)return H(14+_.countryLaw(T.co).courtIndep*3+(b2 and 22 or 0)+aE.s(4)*2,5,80)end
function O.begOdds()local l,I=a.person,T.served/ah
return H(y(6+I*3+aE.fame(o.S(a.hero))/8+(T.guard-50)/5+(l.vet and 8 or 0)-(T.kills or 0)*8+((l.mood or 50)>60 and 2 or 0)),2,70)
end
function O.beg(...)return(c.F[7039]or c.cold(7039,function()return c,O,b,_,aE,T,a,ah,bz,N,s,u end))(...)end
function O.board()if T.kind=='death'then return b7 end
if T.kind=='life'then return O.law(T.co).board*ah end
return y(T.total*(T.total>8*ah and 0.66 or 0.5))end
function O.day(...)return(c.F[7040]or c.cold(7040,function()return b7,b,_,T,v,a,ah,bz,t,s,u,y,as end))(...)end
function O.left()if T.kill then return b(false,'execution in days: ')..s(0,T.kill-u())end
if T.kind=='life'then return b(false,'for life · served ')..O.span(T.served)end
return b(false,'left ')..O.span(_.prisonDays)..b(false,' of ')..O.span(s(T.total,_.prisonDays+T.served))
end
local function dN()a.screen=a.jailed()and'prison'or'law'end
local function gi(...)return(c.F[7041]or c.cold(7041,function()return O,b,T,a,dN,u end))(...)end
local function fo(...)return(c.F[7042]or c.cold(7042,function()return O,b,G,a,o,ah,dN,s,F,y end))(...)end
function O.card(...)return(c.F[7043]or c.cold(7043,function()return c,O,b,_,aE,a,u end))(...)end
c.reg('code',{extra=function()return{k=T.kind,n=T.kills,c=T.crime,o=T.co,d=T.day,x=T.kill,a=T.app,b=T.beg,e=T.eve}end,
setExtra=function(x)T.kind,T.kills,T.crime,T.co,T.day,T.kill,T.app,T.beg,T.eve=x.k,x.n,x.c,x.o,x.d,x.x,x.a,x.b,x.e end,reset=function()T.kind,T.kills,T.crime,T.co,T.day,T.kill,T.app,T.beg,T.eve=nil,nil,nil,nil,nil,nil,nil,nil,nil end,
screens={plea=gi,law_code=fo},})
end
do
local a=c.V
local N,F,s,y,H=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,ar=a.L,a.roll
local o,aj,ai,v,bt,bK,aR,aT,aC=a.World,a.Civic,a.Hero,a.Scene,a.Story,a.Events,a.Items,a.Week,a.Past
local t=v.dice
local function G(L)return b(L[1],L[2])end
local function u()return a.elapsed or 0 end
local function at(e)return o.title(o.Cities()[e])end
local function bI(l,bE,gE)l.mood=H((l.mood or 60)+bE,0,100);l.stress=H((l.stress or 0)+gE,0,100)end
local function bD(e,f)if a.Politics then a.Politics.addFame(e,f)end end
local ao
local function cS()return{hits={},plan=nil,met={}}end
ao=cS()local z={}a.Doom=z
function z.hits()return ao.hits end
local function bn(d4,aa,n)local bp,h={[d4]=0},{d4};local i=1
while h[i]do local p=h[i];i=i+1
if aa(p)then return p end
if bp[p]<(n or 1)then for J=1,6 do local Q=o.near(p,J);if Q and not bp[Q]then bp[Q]=bp[p]+1;h[#h+1]=Q end end end
end
end
local an={tsunami={{false,'Tsunami'},{false,'First the sea went out and the children ran to gather fish. Then it came back higher than the roofs. The lower town of {c} is gone.'},150,0.55,45,function(A)return bn(A,function(p)return o.W(p)==0 end)end},
quake={{false,'Earthquake'},{false,'Forty seconds. First the dishes rang, then they fell silent. In {c} one wall of three still stands.'},130,0.62,40,function(A)return bn(A,function(p)return o.T(p)==3 end,2)end},
volcano={{false,'An eruption'},{false,'The mountain the tourists climbed has woken. Over {c} it has been night for three days and grey snow falls.'},170,0.5,35,function(A)return bn(A,function(p)return o.T(p)==3 end)end},
storm={{false,'Hurricane'},{false,'The wind took the roofs off {c} and put them down in the next field, almost in order.'},60,0.85,25,function()return true end},blaze={{false,'The great fire'},{false,'It began in a candle store. By morning half of {c} was gone, and the chimneys stand like a forest.'},100,0.75,30,function(K,B)return B.class>=2 end},
dam={{false,'A burst dam'},{false,'The dam above {c} did not survive the spring. The water came at night and took bridges, gardens and ground floors.'},110,0.7,35,function(A)return bn(A,function(p)return o.W(p)and o.W(p)~=0 or o.T(p)==2 end)end},
stone={{false,'A meteorite'},{false,'At noon there were two suns over {c}. One fell on the market square. Professors are coming from all over the world.'},80,0.8,20,function(A)return ar(A,771,4)==1 end},
}local eR={'tsunami','quake','volcano','storm','blaze','dam','stone'}z.KIND=an
local function eo(l,f)if l.energy<f+4 then a.err=b(false,'No strength left.');return false end;l.energy=l.energy-f;return true end
local eT={{{false,'Pull people out of the rubble (30 energy)'},function(l,af)
if not eo(l,30)then return false end
local f=1+t(4);bD(af.cid,14);bI(l,12,8);ai.gainCraft(l,12,3)if aC then aC.add(b(false,'Disaster in ')..at(af.cid)..b(false,'. People you pulled from the rubble: ')..f..'.')end
a.err=b(false,'People you pulled out: ')..f..b(false,'. One asked if the table was laid.')end},{{false,'Save your own things'},function(l)ao.keep=u();bI(l,-6,4);a.err=b(false,'You carried out a suitcase, a cat and somebody\'s samovar.')end},
{{false,'Leave with the refugees'},function(l)l.satiety=s(10,(l.satiety or 50)-15);bI(l,-8,6);a.err=b(false,'The road is full of carts. Choose on the map where to go.')end},
}for i,J in pairs(an)do bK.KINDS[i]={weeks=4,care=-1,econ=-4,t=J[1],x=J[2],e={false,'The town lies in ruins for many months: half of the offices are closed, hands are needed, prices and people are angry.'},o=eT}end
function z.strike(aJ,e)local J,B,l=an[aJ],o.Cities()[e],a.person
if not J or not B or B.ghost then return false end
local d3=o.S(a.hero)==e and not(a.jailed and a.jailed())for p=#bt.mods,1,-1 do local ac=bt.mods[p];if ac.cid==e and ac.ruin then table.remove(bt.mods,p)end end
ao.hits[e]={k=aJ,d=u(),y=a.year,n=B.live or B.pop}bt.mods[#bt.mods+1]={cid=e,clean=-5,care=-5,safe=-3,econ=-26,left=J[3],total=J[3],ruin=1}B.basePop=B.basePop or B.pop;B.live=s(40,N((B.live or B.pop)*J[4]));B.pop=B.live;B.children,B.seniors=nil,nil
local bF=aR.ownedHome[e];local cp
if bF then bF.cond=s(1,(bF.cond or 5)-3-t(4));bF.tenant=false;cp=b(false,'Your house is damaged.')end
for K,q in ipairs(a.Biz.firms)do if q.cid==e then q.cond=s(1,q.cond-4);q.stock=N(q.stock/3);q.idle=2;cp=b(false,'Your business has suffered.')end end
for K,w in ipairs(a.Know.contacts)do if w.cid==e then w.trust=H((w.trust or 20)+(d3 and 8 or 0),0,100)end end
bK.spawn(aJ,e)a.layerKey=nil
if cp then a.log(b(false,'Losses'),at(e)..': '..cp)end
if d3 then
if aR.lease and aR.lease.cid==e and t(2)==1 then aR.lease=nil;aR.syncHousing()end
local gz=a.Goods and a.Goods.has('safe')and 8 or 0
if t(100)<=J[5]-gz then l.health=s(4,l.health-14-t(16));a.Body.hurt(l,({'ribs','arm','leg','head'})[t(4)],G(J[1])..'.')end
if l.alive and t(100)<=2 then a.Body.die('luck',G(J[1])..b(false,'. The town had taken two hundred years to build.'));return true end
if aC then aC.add(G(J[1])..': '..at(e)..b(false,'. You were there.'),true)end
end
return true
end
function z.text(e)local A=ao.hits[e]if not A or aC.ruinLevel(e)<=0 then return nil end
return G(an[A.k][1])..', '..A.y,v.say(an[A.k][2],{c=e})..b(false,' Before that ')..a.num(A.n)..b(false,' people lived here.')
end
local f9=aC.ruinText
function aC.ruinText(e)local m,C=z.text(e);if m then return m,C end;return f9(e)end
v.later('dm_omen:thing dm_come',123,function()return b,ao,v,bt,a,o,t,bD,s,F,u,eo,bI end)local f8=aR.onHexEnter
function aR.onHexEnter(A)f8(A)
local w=o.S(A);local h=w and ao.hits[w]if h and aC.ruinLevel(w)>25 and ao.met[w]~=h.d and h.d<u()then ao.met[w]=h.d;if v.push('dm_come',{c=w})then ao.door=true end end
end
function z.door()if ao.door then ao.door=nil;return v.q[1]~=nil end end
local function fr(l)
local k=ao.plan
if k then
if u()<k.d then return end
ao.plan=nil
if k.c==o.S(a.hero)and ao.warn then ao.warn=nil;bD(k.c,15)end
local fj=l.cash
z.strike(k.k,k.c)if l.alive and k.c==o.S(a.hero)and not(ao.keep and u()-ao.keep<15)then local f=F(N(fj*0.2),150);if f>0 then l.cash=l.cash-f;a.log(b(false,'Losses'),b(false,'Left under the rubble: ')..a.dollars(f))end end
return
end
if u()<60 or t(64)>1 or bK.pending then return end
local ak=o.Cities()local e=t(7)==1 and o.S(a.hero)or t(#ak)local B=ak[e]if B.ghost or aC.ruinLevel(e)>0 then return end
local aa={}for K,i in ipairs(eR)do if an[i][6](B.cells[1],B)then aa[#aa+1]=i end end
if#aa==0 then return end
ao.plan={k=aa[t(#aa)],c=e,d=u()+7+t(7)}if e==o.S(a.hero)and t(3)>1 then v.push('dm_omen',{c=e})end
end
local Y={list={},next=90}local d={}a.Great=d
local aS={rail={{false,'A railway'},90,{false,'trains to the very town'},1840},
road={{false,'A highway'},70,{false,'a highway: faster and cheaper travel'},1900},dam={{false,'A dam with a power station'},110,{false,'work and light for the land'},1890},
light={{false,'A lighthouse'},40,{false,'a safe shore and trade'},0},mast={{false,'A radio tower'},60,{false,'fame travels further'},1922},air={{false,'An airport'},100,{false,'planes to the wide world'},1925},
stat={{false,'A monument'},35,{false,'pride and visitors with cameras'},0},park={{false,'A nature reserve'},45,{false,'clean air and silence'},1880},star={{false,'An observatory'},55,{false,'scholars, schools and clear nights'},0},
}local cI={'rail','road','dam','light','mast','air','stat','park','star'}d.WORK=aS
local eI={dam={econ=14,clean=-1},light={econ=6,safe=1},mast={econ=4},air={econ=6},stat={econ=5},park={clean=3,econ=2},star={econ=4,care=1},rail={econ=8},road={econ=6}}
function d.mast()for K,D in ipairs(Y.list)do if D.k=='mast'and D.e then return true end end end
local function cj(e,i)for K,D in ipairs(Y.list)do if D.c==e and(not i or D.k==i)then return D end end end
d.of=cj
local function dh(e,i)local A=o.cityHex(e)if i=='rail'or i=='road'then return A end
local ep={};for K,D in ipairs(Y.list)do ep[D.h]=true end
local function a8(p)if o.S(p)or o.W(p)~=nil or ep[p]then return false end;for J=1,6 do local Q=o.near(p,J);if Q and o.road(p,Q)then return false end end;return true end
local eu={light=function(p)return bn(p,function(Q)return o.W(Q)==0 end)end,star=function(p)return o.T(p)>=2 end,dam=function(p)return o.T(p)>=2 or bn(p,function(Q)return o.W(Q)end)end,park=function(p)return o.B(p)==1 or o.T(p)==3 end,air=function(p)return o.T(p)==1 end}
return bn(A,function(p)return a8(p)and(not eu[i]or eu[i](p))end,2)end
local function ba(e,i)return o.roadPath(o.cityHex(e),i=='rail'and function(p)local w=o.S(p);return w and w~=e and o.Cities()[w].station end or function(p)local w=o.S(p);return w and w~=e and o.Cities()[w].class>=F(3,o.Cities()[e].class+1)end)end
function d.fits(e,i)local B,D=o.Cities()[e],aS[i]if B.ghost or a.year<D[4]or cj(e,i)then return false end
if i=='rail'then return not B.station and ba(e,i)~=nil end
if i=='air'then return not B.air and B.class>=2 and dh(e,i)~=nil end
if i=='road'then return ba(e,i)~=nil end
return dh(e,i)~=nil
end
local function aF(D)return aS[D.k][2]end
function d.start(e,i,f1)local D={k=i,c=e,h=dh(e,i),p=0,y=a.year,me=0,st=0,my=f1 or nil}Y.list[#Y.list+1]=D;a.layerKey=nil
a.log(b(false,'Great works'),G(aS[i][1])..': '..at(e)..b(false,'. The work has begun.'))
bK.news=G(aS[i][1])..': '..at(e)return D
end
local function dM(D)local B=o.Cities()[D.c]if D.k=='rail'then local h=ba(D.c,'rail');if D.r then h=D.r elseif h then D.r=h end;if h then o.layRail(h)end
elseif D.k=='air'then B.air,B.futureAir=true,nil
elseif D.k=='road'and not D.r then D.r=ba(D.c,'road');if D.r then o.paveRoad(D.r,4)end end
end
function d.name(D)return G(aS[D.k][1])..(D.nm and' «'..D.nm..'»'or'')end
local function bA(...)return(c.F[7044]or c.cold(7044,function()return aj,bK,b,d,aC,v,G,a,o,aS,dM,bD,at,bI end))(...)end
local function av(D,f)D.p=D.p+f;if D.p>=aF(D)and not D.e then bA(D)end end
function d.give(D,f)local l=a.person
if l.cash<f then a.err=b(false,'Not enough money.');return false end
return c.tx(function()l.cash=l.cash-f;D.me=D.me+N(f/40);a.Purse.note(D.c,f);a.err=b(false,'The money went into concrete. You are in the book of donors.');av(D,f/d.point(D.c));return true end)
end
function d.point(e)return a.Politics.big(e,100)end
function d.total(e,i)return aS[i][2]*d.point(e)end
function d.work(...)return(c.F[7045]or c.cold(7045,function()return c,ai,b,v,G,a,o,aS,aT,t,u,av,at end))(...)end
d.COST=600
function d.propose(...)return(c.F[7046]or c.cold(7046,function()return c,Y,b,d,a,bD,av end))(...)end
local function cU()for K,D in ipairs(Y.list)do if D.c==o.S(a.hero)and not D.e then return D end end end
local function gW(f)return function()local D=cU();if D then av(D,f)end end end
v.later('gw_open gw_find gw_risk gw_song',124,function()return b,v,a,o,t,bD,s,bI,gW end)local dG={dam={{-24,-12,-14,10,14,10,24,-12},{-20,-12,20,-12},{-12,-12,-9,9},{-4,-12,-3,9},{4,-12,3,9},{12,-12,9,9},{-18,15,-9,13,0,16,9,13,18,15},{-12,20,-4,18,4,20,12,18},{-6,-12,-6,-22,6,-22,6,-12}},light={{-6,14,-4,-12,4,-12,6,14,-6,14},{-6,-12,6,-12},{-4,-12,-4,-19,0,-24,4,-19,4,-12},{-5,4,5,4},{-5,-3,5,-3},{8,-16,24,-22},{8,-14,26,-13},{-8,-16,-24,-22},{-8,-14,-26,-13},{-16,16,-8,13,8,13,16,16}},
mast={{-12,16,0,-28,12,16},{-9,6,9,6},{-6,-5,6,-5},{-12,16,9,6,-6,-5,3,-15},{12,16,-9,6,6,-5,-3,-15},{7,-30,11,-25,7,-20},{-7,-30,-11,-25,-7,-20},{12,-34,18,-25,12,-16},{-12,-34,-18,-25,-12,-16}},air={{-26,12,26,12},{-26,17,26,17},{-18,14,-10,14},{-4,14,4,14},{10,14,18,14},{-20,-4,12,-10,20,-14,16,-6,-16,0,-20,-4},{2,-8,-8,-18,-4,-19,8,-9},{0,-4,-6,6,-2,6,7,-5}},
stat={{-12,16,12,16,12,11,-12,11,-12,16},{-7,11,-7,-2,7,-2,7,11},{-3,-2,-4,-14,-1,-18,3,-15,3,-2},{3,-14,12,-24},{-4,-12,-9,-5},{-2,-18,-2,-23,2,-23,2,-18}},park={{-20,14,20,14},{-14,14,-14,2},{-20,4,-14,-14,-8,4,-20,4},{14,14,14,4},{8,6,14,-10,20,6,8,6},{-4,14,-4,4,-8,0,-9,-5},{-4,4,4,3,5,14},{4,3,7,-2,11,-3},{7,-2,5,-8}},
star={{-14,14,-14,0,14,0,14,14,-14,14},{-13,0,-11,-9,-5,-15,5,-15,11,-9,13,0},{2,-14,12,-26,16,-22,7,-12},{-3,14,-3,6,3,6,3,14},{-20,-20,-20,-14},{-23,-17,-17,-17},{22,-34,22,-28},{19,-31,25,-31}},}local dH={dam={{-24,-14,48,4},{-6,-22,12,8},{-18,-10,3,12},{15,-10,3,12}},light={{-5,-19,10,3},{-5,-3,10,7},{-3,-26,6,3}},
mast={{-3,12,6,5},{-1,-31,3,6}},air={{-6,14,12,2},{-14,-4,20,3}},stat={{-12,12,24,4},{-3,-14,6,12},{-7,-1,3,12}},park={{-15,4,3,10},{13,6,3,8},{-4,3,9,3}},star={{-14,3,5,11},{9,3,5,11},{-13,-1,26,3}},crane={{-13,-24,3,40},{-18,-27,9,5},{8,-10,9,7},{8,5,10,5}},
}local dq={{-12,16,-12,-24,18,-24},{-12,-16,-4,-24},{-18,-24,-12,-24},{12,-24,12,-10},{8,-10,16,-10,16,-4,8,-4,8,-10},{-2,16,-2,4,18,4,18,16},{-2,10,18,10},{8,4,8,16},{-20,16,22,16}}local e6={{-22,-16,-18,-24,-20,-32,-14,-40},{-14,-18,-11,-26,-13,-34},{18,-14,21,-22,18,-30,22,-38}}
function d.sign(i,x,I,bq)for K,h in ipairs(dG[i]or dq)do bq(x,I,h)end
for K,h in ipairs(dH[i]or dH.crane)do a.ink(x+h[1],I+h[2],h[3],h[4])end
end
function d.busy(p)for K,D in ipairs(Y.list)do if D.h==p then return true end end end
local function gh(x,I,h)for i=1,#h-3,2 do a.line(x+h[i],I+h[i+1],x+h[i+2],I+h[i+3])end end
function d.mark(p,x,I,bq)for K,D in ipairs(Y.list)do if D.h==p then
local g=not D.e and dq or dG[D.k]if g then
local dW,dX=0,0
if D.k=='rail'or D.k=='road'then dW,dX=-30,12 else a.cut(x-24,I-20,48,38)end
d.sign(not D.e and'crane'or D.k,x+dW,I+dX,bq)end
end end
local w=o.S(p)if w and aC.ruinLevel(w)>10 then
for K,h in ipairs(e6)do bq(x,I,h)end
a.cut(x+4,I-14,13,15);bq(x,I,{3,-14,6,-9,4,-5,9,-2,8,2,17,1,15,-6,18,-10});bq(x,I,{6,2,15,-9});bq(x,I,{8,-8,14,2})end
end
function d.note(p)for K,D in ipairs(Y.list)do if D.h==p and not o.S(p)then return d.name(D)..', '..at(D.c)..'. '..(D.e and b(false,'Opened in ')..D.e..b(false,'. Gives: ')..G(aS[D.k][3])or b(false,'Under construction, ready: ')..F(99,N(D.p/aF(D)*100))..'%')..'.'end end
end
local function au(l)if not a.noEvents and l.alive then fr(l)end
for K,D in ipairs(Y.list)do if not D.e then av(D,(0.5+o.Cities()[D.c].class*0.22)*(aC.ruinLevel(D.c)>30 and 0.3 or 1))end end
if a.noEvents or u()<Y.next then return end
Y.next=u()+420+t(420)
local a2=0;for K,D in ipairs(Y.list)do if not D.e then a2=a2+1 end end
if a2>=3 or#Y.list>=24 then return end
for K=1,12 do
local e=t(5)<=2 and o.S(a.hero)or t(#o.Cities());local i=cI[t(#cI)]if d.fits(e,i)and not(cj(e)and not cj(e).e)then d.start(e,i);return end
end
end
local function fm(B)for K,D in ipairs(Y.list)do if D.c==B.id then
local ag=D.e and eI[D.k]or{econ=7}B.econMod=(B.econMod or 0)+ag.econ
for K,x in ipairs({'clean','care','safe'})do if ag[x]and B.d[x]then B.d[x]=H(B.d[x]+ag[x],1,10)end end
end end
end
local function ap(...)return(c.F[7047]or c.cold(7047,function()return Y,b,d,cI,G,a,o,aS,N,F,aF,u,gh,at end))(...)end
c.reg('great',{reset=function()ao=cS();Y={list={},next=90};d.sel,d.c=nil,nil end,week_end=au,city_mod=fm,extra=function()return{q=ao,g=Y}end,setExtra=function(x)ao=cS();for i,L in pairs(x.q or{})do ao[i]=L end
Y=x.g or{list={},next=u()+90};Y.list=Y.list or{};d.sel,d.c=nil,nil
if#o.Cities()>0 then for K,D in ipairs(Y.list)do if D.e then dM(D)end end end
end,deal_cards=function(am)am[#am+1]={b(false,'Great works of the land'),function()d.sel=nil;a.open('great',1)end}end,screens={great=ap},})
end
do
local a=c.V
local N,F,s,y,H=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local o,ai,v=a.World,a.Hero,a.Scene
local t=v.dice
local function G(L)return b(L[1],L[2])end
local cC={{false,'An octopus has three hearts and blue blood.'},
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
{false,'Smells bring back memories more strongly than pictures do.'},}local ah={{1826,'Во Франции сделали первый снимок светом. Выдержка несколько часов.','In France the first photograph was made. The exposure took hours.'},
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
}local E={n=0}local d={}a.Facts=d
local function f7(...)return(c.F[7048]or c.cold(7048,function()return b,a,o,t end))(...)end
function d.take()E.n=E.n%#cC+1;return E.n%4==0 and f7()or G(cC[(E.n*17+(a.seed or 1))%#cC+1])end
function d.line()local D=N((a.elapsed or 0)/7);if E.w~=D or not E.s then E.w,E.s=D,d.take()end;return E.s end
local r={{{false,'A fellow traveller'},{false,'A stranger on the bench knows an odd thing: "{n}" He watches whether you believe it.'},true,
{{false,'Tell one of your own'},{mood=8,fame=1},{false,'He wrote it on his cuff.'}},{{false,'Bet $2 on it'},{cash=-2,mood=4},{false,'You went to the library. He was right.'}}},
{{false,'Somebody else\'s umbrella'},{false,'In the morning you took an umbrella in the hall. In the evening you saw it was not yours. A note in the handle: "Return it, it is used to me."'},nil,
{{false,'Return it'},{mood=8,fame=2},{false,'The owner gave you yours. It was used to you too.'}},{{false,'Keep it'},{mood=2,stress=3},{false,'It opens when it likes.'}}},
{{false,'The circus passed'},{false,'An elephant was led down the main street. It stopped at the bakery and stood until they brought a bun.'},nil,
{{false,'Buy it another · $1'},{cash=-1,mood=12},{false,'It put its trunk on your shoulder. The shoulder remembers.'}},{{false,'Go about your business'},{stress=-2},{false,'The elephant was going the same way on business.'}}},
{{false,'A bottle'},{false,'A bottle in a ditch, a map in the bottle: your town, a cross, the words "it was good here".'},nil,{{false,'Find the place'},{mood=12,energy=-10,stress=-8},{false,'A bench, a view of the river, nobody. It was good.'}},{{false,'Dig under the cross'},function(l)if t(3)==1 then l.cash=l.cash+22;return b(false,'A tin and $22. And one more map.')end;l.energy=s(0,l.energy-14);return b(false,'The worms watched with respect.')end}},
{{false,'The post office cat'},{false,'The cat lay down on your letter and will not move. The postmaster says: "He sorts. So it should not be sent."'},nil,
{{false,'Trust the cat'},{mood=7,stress=-6},{false,'A week later you were glad it was not sent.'}},{{false,'Send a telegram · $2'},{cash=-2,mood=3},{false,'The cat lay down on the operator.'}}},
{{false,'A raffle'},{false,'A drum turns in the square. First prize: a live goose. Second prize: two geese.'},nil,{{false,'A ticket for $2'},function(l)if l.cash<2 then a.err=b(false,'You have no $2.');return false end;l.cash=l.cash-2;local n=t(10);if n==1 then l.cash=l.cash+45;return b(false,'You won money, $45. The geese looked relieved.')elseif n<5 then l.rations=(l.rations or 0)+3;return b(false,'A goose. It became three dinners and a long regret.')end;return b(false,'Nothing. The goose winked.')end},{{false,'Just watch'},{mood=5},{false,'Second prize went to the man who had won the first.'}}},
{{false,'The night tuner'},{false,'At two in the night somebody tunes a piano in the empty house opposite. The same note, each time a little truer.'},nil,
{{false,'Go up to the window'},{mood=10,energy=-6},{false,'Nobody there, but the key was still going down.'}},{{false,'Listen and fall asleep'},{energy=12,stress=-10},{false,'In the morning you woke up in tune.'}}},
{{false,'The tower clock'},{false,'The tower clock struck thirteen. The town decided to call that hour a gift.'},nil,{{false,'Spend it asleep'},{energy=15},{false,'The best hour of the month.'}},{{false,'Spend it on a walk'},{mood=12,stress=-6},{false,'Everyone walked and said hello. Tomorrow they will pretend it never was.'}}},
{{false,'A photographer'},{false,'A photographer asks you to stand with a strange family: to make the number even.'},nil,{{false,'Stand with them'},{mood=9,fame=1},{false,'They sent the picture. On the back: "uncle, Peter, we think".'}},{{false,'Decline'},{stress=-1},{false,'They put a chair in your place. It came out best of all.'}}},
{{false,'A duel at chess'},{false,'An old man in the yard has waited for a rival since spring. The board is set, white to move, a nest on the rook.'},nil,
{{false,'Sit down to play'},function(l)if t(12)<=l.stats[4]then l.mood=H((l.mood or 60)+12,0,100);return b(false,'You won without moving the rook. He shook hands with you and the bird.')end;l.mood=H((l.mood or 60)+5,0,100);return b(false,'Mate. "Come in autumn, the chicks will be gone."')end},{{false,'Feed the bird'},{mood=6},{false,'The old man counted it as a move.'}}},
{{false,'A case at the station'},{false,'A porter handed you a case and ran off. Inside are forty left gloves.'},nil,{{false,'Take it to lost property'},{mood=5,fame=2},{false,'Forty right ones have lain there for three years.'}},{{false,'Sell them at the market'},{cash=11,stress=2},{false,'A one-armed man bought them without bargaining.'}}},
{{false,'A snowman'},{false,'At night a snowman appeared in the yard in your hat. The hat is on your head. Now there are two.'},'winter',{{false,'Say hello'},{mood=10},{false,'By spring he had lost weight but kept his bearing.'}},{{false,'Swap hats'},{mood=6,health=1},{false,'His hat is warmer.'}}},
{{false,'Falling stars'},{false,'August, the sky is falling. The neighbours sit on the roof and nobody says what they wished.'},'august',{{false,'Wish for money'},function(l)local f=t(12);l.cash=l.cash+f;return b(false,'In the morning an old coat gave up ')..a.dollars(f)..'.'end},{{false,'Wish for peace'},{stress=-20,mood=8},{false,'It came true at once and lasted until morning.'}}},
}for i,J in ipairs(r)do v.add({['fc_'..i]={thing=true,t=J[1],x=J[2],o={J[4],J[5]}}})end
local function au(l)if not l.alive then return end
if a.noEvents or v.q[1]or not o.S(a.hero)or a.jailed and a.jailed()or(a.elapsed or 0)<(E.next or 20)or a.Trip and a.Trip.away()then return end
E.next=(a.elapsed or 0)+28+t(30)E.seen=E.seen or{}for K=1,8 do
local i=t(#r);local D=r[i][3];local ac=a.current()if not E.seen[i]and(D~='winter'or(ac==12 or ac<=2)and a.heat(a.hero)<=2)and(D~='august'or ac==8)then
local f=0;E.seen[i]=true;for K in pairs(E.seen)do f=f+1 end;if f>=#r-2 then E.seen={[i]=true}end
v.push('fc_'..i,{n=D==true and d.take()or nil});return
end
end
end
local function cW()if E.y==a.year then return end
if not E.y then E.y=a.year;return end
if a.current()<3 then return end
E.y=a.year
for K,I in ipairs(ah)do if I[1]==a.year then a.log(b(false,'The world'),b(I[2],I[3]));if a.Events then a.Events.news=b(I[2],I[3])end end end
end
c.reg('facts',{reset=function()E={n=0}end,week_end=au,day_step=cW,extra=function()return E end,setExtra=function(x)E=x or{};E.n=E.n or 0 end})
end
do
local a=c.V
local N,F,s,y,H=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,ar=a.L,a.roll
local o,aj,ai,v,aT=a.World,a.Civic,a.Hero,a.Scene,a.Week
local t=v.dice
local function G(L)return b(L[1],L[2])end
local function u()return a.elapsed or 0 end
local r
local function aU()return{own={},ipo={}}end
r=aU()local d={}a.Stock=d
function d.get()return r end
local ey={{false,'Dawn'},{false,'Progress'},{false,'Titan'},{false,'Lind Brothers'},{false,'North'},{false,'Phoenix'},{false,'Orion'},{false,'Hope'},{false,'Granite'},{false,'Mercury'},{false,'Atlas'},{false,'Sunrise'}}
local dB={{false,'crown'},{false,'lira'},{false,'thaler'},{false,'franc'},{false,'dinar'},{false,'peso'},{false,'ducat'},{false,'mark'}}local function dQ(f)return'$'..N(f/100)..'.'..string.format('%02d',f%100)end
function d.name(m)
if m.k=='co'then return'«'..G(ey[m.b])..'»'end
if m.k=='fx'then return G(dB[(m.c-1)%#dB+1])..' · '..o.title(o.Countries()[m.c])end
return m.k=='bond'and b(false,'State loan')or m.k=='fund'and b(false,'Whole market fund')or b(false,'Digital coin')
end
local function dK(m)if m.k=='co'then return o.product(o.Cities()[m.c],m.u)..', '..o.title(o.Cities()[m.c])end
return m.k=='fx'and b(false,'currency')or m.k=='bond'and b(false,'4% a year, a steady price')or m.k=='fund'and b(false,'a little of every plant')or b(false,'rests on a word of honour')
end
local function c_()if not r.a then
r.a={{k='bond',p=2500,v=2500,h={2500}}}local bp,f={},#o.Cities()for h=1,f do local w=(ar(h,901,f)+h*7)%f+1;local B=o.Cities()[w]if#r.a<11 and not bp[w]and not B.ghost and B.items and B.items[1]then
bp[w]=true;local L=800+ar(w,902,40)*100
r.a[#r.a+1]={k='co',c=w,u=1,b=#r.a,p=y(L*(70+ar(w,903,70))/100),v=L,h={}}end end
if#r.a>4 then r.a[4].x=u()+250+t(300)end
end
local function bB(i)for K,m in ipairs(r.a)do if m.k==i then return true end end end
local function aw(i,w,L)r.a[#r.a+1]={k=i,c=w,p=L,v=L,h={}}end
if a.year>=1971 and not bB('fx')then for w=1,F(6,#o.Countries())do aw('fx',w,40+ar(w,905,30)*12)end end
if a.year>=1976 and not bB('fund')then aw('fund',nil,5000)end
if a.year>=2010 and not bB('coin')then aw('coin',nil,900)end
end
function d.fee()local B=o.city(a.hero)
if a.year>=1998 then return 3 elseif B and not B.ghost and B.class>=3 then return 10 elseif a.year>=1905 and B and not B.ghost then return 25 end end
local eJ={{false,'won an order from the navy'},{false,'hired a night shift'},{false,'made a novelty, sold out before noon'},{false,'paid off its debts'}}
local ew={{false,'a fire in the warehouse'},{false,'the director left no address'},{false,'a whole batch was sent back'},{false,'the workers stopped the machines'}}
local function gD(l)c_()local dS=t(420)==1
local V,bx=0,0
for K,m in ipairs(r.a)do
local b5=m.p
if m.k=='co'then
local B=o.Cities()[m.c];local aD=aj.econState(B).id
m.v=s(60,y(m.v*(10000+({boom=m.v<20000 and 14 or 4,stable=6,stagnant=-3,decline=-25})[aD]+t(131)-66)/10000))
if a.Doom and a.Doom.hits()[m.c]and u()-a.Doom.hits()[m.c].d<7 then m.v=y(m.v*0.5);m.p=y(m.p*0.6)end
if t(60)==1 then local dl=t(2)==1;m.v=y(m.v*(dl and 1.2 or 0.8));m.p=y(m.p*(dl and 1.1 or 0.88));r.news={d=u(),s=d.name(m)..': '..G((dl and eJ or ew)[t(4)])}end
if m.x then m.p=y(m.p*1.008)+1
if u()>m.x then m.p,m.v,m.x,m.dead=4,60,nil,true;r.news={d=u(),s=d.name(m)..b(false,': there was no plant. Only a gate and a sign.')}end
else m.p=m.p+y((m.v-m.p)*0.05)end
m.p=s(4,y(m.p*(970+t(59))/1000));V=V+m.p;bx=bx+1
elseif m.k=='fx'then m.v=H(y(m.v*(995+t(9))/1000),10,4000);if t(220)==1 then m.v=y(m.v*0.6);r.news={d=u(),s=d.name(m)..b(false,': devalued by decree, on a Friday evening.')}end;m.p=s(5,m.p+y((m.v-m.p)*0.3)+t(5)-3)
elseif m.k=='coin'then m.p=H(y(m.p*(860+t(287))/1000),20,900000)end
if dS and m.k~='bond'and m.k~='fx'then m.p=s(4,y(m.p*0.62))end
m.h[#m.h+1]=b5;if#m.h>24 then table.remove(m.h,1)end
end
for K,m in ipairs(r.a)do if m.k=='fund'and bx>0 then local ac=V/bx;if r.mean then m.p=s(50,y(m.p*H(ac/r.mean,0.5,1.5)))end end end
r.mean=bx>0 and y(V/bx)or nil
if dS then r.news={d=u(),s=b(false,'The exchange has crashed. Brokers are counting what a pencil costs.')}end
if r.news and r.news.d==u()and next(r.own)then a.log(b(false,'Exchange'),r.news.s)end
r.q=(r.q or 0)+1
if r.q>=13 then r.q=0;local aM=0
for p,j in pairs(r.own)do local m=r.a[p];if m and j.n>0 then if m.k=='bond'then aM=aM+j.n*25 elseif m.k=='co'and not m.dead and not m.x then aM=aM+j.n*m.v*0.009 elseif m.k=='fund'then aM=aM+j.n*m.p*0.007 end end end
aM=y(aM/100);if aM>0 then l.cash=l.cash+aM;a.log(b(false,'Exchange'),b(false,'Dividends and interest: ')..a.dollars(aM)..'.')end
end
end
function d.buy(...)return(c.F[7049]or c.cold(7049,function()return c,ai,b,d,r,a,t,N,F end))(...)end
function d.sell(...)return(c.F[7050]or c.cold(7050,function()return c,b,d,r,a,N,s,y end))(...)end
function d.look(p)local m,l=r.a[p],a.person
if o.S(a.hero)~=m.c then a.err=b(false,'The plant is in ')..o.title(o.Cities()[m.c])..'.';return false end
if not aT.spend(120)then return false end
return c.tx(function()m.s=u();m.r=m.x and 0 or y(m.v*100/m.p);l.energy=s(0,l.energy-8);return true end)
end
function d.seen(...)return(c.F[7051]or c.cold(7051,function()return b,u end))(...)end
function d.expose(p)local m,l=r.a[p],a.person
if not(m.x and m.s and u()-m.s<=120)then return false end
return c.tx(function()m.p,m.v,m.x,m.dead=4,60,nil,true;l.cash=l.cash+60;a.Politics.addFame(o.S(a.hero)or m.c,10);a.err=b(false,'The paper printed the photo of the fence. You get $60 and fame +10.');if a.Past then a.Past.add(b(false,'You exposed a plant that never was: ')..d.name(m)..'.')end;return true end)
end
function d.worth(q)return s(0,a.Biz.liquidationValue(q))+s(0,y((r.avg and r.avg[q.id]or q.lastProfit or 0)*45))end
function d.issue(...)return(c.F[7052]or c.cold(7052,function()return c,b,d,r,a,y end))(...)end
function d.buyback(q)local h,l=r.ipo[q.id],a.person;local w=y(d.worth(q)*h.s/100*1.1)if l.cash<w then a.err=b(false,'You need ')..a.dollars(w)..'.';return false end
return c.tx(function()l.cash=l.cash-w;r.ipo[q.id]=nil;return true end)end
local gx=a.Biz.closeAndSellFirm
function a.Biz.closeAndSellFirm(d6)local q=a.Biz.firms[d6];local h=q and r.ipo[q.id];local D=h and a.Biz.liquidationValue(q)local aa,aM=gx(d6)if aa and h then a.person.cash=s(0,a.person.cash-y(D*h.s/100));r.ipo[q.id]=nil end
return aa,aM
end
local function fU(l,ad)r.avg=r.avg or{}for i=#a.Biz.firms,1,-1 do local q=a.Biz.firms[i]r.avg[q.id]=y((r.avg[q.id]or q.lastProfit or 0)*0.85+(q.lastProfit or 0)*0.15)local h=r.ipo[q.id]if h then
local ck=y(s(0,q.lastProfit or 0)*h.s/100);local m=F(ck,s(0,q.cash));q.cash=q.cash-m;l.cash=s(0,l.cash-(ck-m))
h.m=H(h.m+((q.lastProfit or 0)>0 and 1 or-3),0,100)if h.s>50 and h.m<15 then
local g=q.name..b(false,': the shareholders removed you and paid you your part.');a.Biz.closeAndSellFirm(i);a.log(b(false,'Exchange'),g);if ad then ad.stopReason=g end
elseif not a.noEvents and not v.q[1]and t(40)==1 and o.S(a.hero)then v.push('sx_meet',{f=q.id,n=q.name})end
end
end
end
local function bE(m,f)local h=r.ipo[m.f];if h then h.m=H(h.m+f,0,100)end end
v.later('sx_meet sx_tip',125,function()return b,r,v,a,t,c_,N,s,F,bE,y end)local function dR(m,x,I,D,A)local f=#m.h+1;local aN,a0=m.p,m.p
for K,h in ipairs(m.h)do aN,a0=F(aN,h),s(a0,h)end
if a0-aN<m.p*0.06 then aN,a0=aN-m.p*0.05,a0+m.p*0.05 end
local cs,dg
for i=1,f do local h=m.h[i]or m.p;local cM,cN=x+y((i-1)*D/s(1,f-1)),I+A-y((h-aN)*A/s(1,a0-aN));if cs then a.line(cs,dg,cM,cN);a.line(cs,dg+1,cM,cN+1)end;cs,dg=cM,cN end
end
local function cr(m)local j=m.h[s(1,#m.h-3)]or m.p;local f=y((m.p-j)*100/s(1,j));return(f>0 and'+'or'')..f..'%'end
local function fC(...)return(c.F[7053]or c.cold(7053,function()return b,d,r,a,o,dK,dQ,dR,N,u,cr end))(...)end
local function ap(...)return(c.F[7054]or c.cold(7054,function()return b,d,r,a,dK,dQ,dR,fC,c_,N,u,cr,y end))(...)end
c.reg('stock',{reset=function()r=aU()end,week_end=function(l,ad)
if not l.alive then return end
gD(l);fU(l,ad)if next(r.own)and not a.noEvents and not v.q[1]and t(30)==1 and d.fee()and o.S(a.hero)then local p=1+t(F(9,#r.a-1));if r.a[p].k=='co'and not r.a[p].dead then v.push('sx_tip',{i=p,n=d.name(r.a[p])})end end
end,extra=function()return r end,setExtra=function(x)r=aU();for i,L in pairs(x)do r[i]=L end end,deal_cards=function(am)am[#am+1]={b(false,'The exchange: shares, loans, currencies'),function()r.i=nil;a.open('stock',1)end}end,
screens={stock=ap},})
end
do
local a=c.V
local F,s,H=c.math.min,c.math.max,c.math.clamp
local b,ar=a.L,a.roll
local o,aj,R,bv,v=a.World,a.Civic,a.Town,a.Works,a.Scene
local t=v.dice
local function G(L)return b(L[1],L[2])end
local function u()return a.elapsed or 0 end
local ab={log={}}local d={}a.Alive=d
local cH={{false,'A monument to the station cat'},{false,'A monument to the unknown street sweeper'},{false,'A bronze rider without a horse'},{false,'A monument to the first tram'},
{false,'A girl with an umbrella'},{false,'A monument to the letter Yo'},{false,'The granite loaf'},{false,'A monument to those who wait'}}function d.monument(f)return G(cH[(f-1)%#cH+1])end
local dD={flat={false,'a block of flats'},bc={false,'a business centre'},['13']={false,'a new plant'},sq={false,'a square'},['9']={false,'a monument'}}local ce={[13]={false,'a plant'},[19]={false,'a shop'},[20]={false,'an office'}}
local function b0(e)local n=R.own[e];if not n then n={};R.own[e]=n end;return n end
local function a3(e,c1)local aW=R.plan(e);local aq={}for p=1,aW.n do if c1(aW[p],p)then aq[#aq+1]=p end end
if#aq>0 then local p=aq[t(#aq)];return p,aW[p]end
end
local function as(e,g)table.insert(ab.log,1,{c=e,d=u(),s=g});ab.log[13]=nil
if e==o.S(a.hero)then a.log(b(false,'The town'),g)end
end
local function cT(e,p,X)local c9=X=='9'and t(#cH)or nil
b0(e)[p]={k='m',s=X,w=({['9']=6,sq=5,flat=14,bc=20})[X]or 16,ci=1,mn=c9}
return c9 and d.monument(c9)or G(dD[X])end
local function d1(j)return j.t=='park'or j.t=='own'and j.o.k=='m'and not j.o.w and(j.o.s=='park'or j.o.s=='sq'or j.o.s=='9')or j.t=='obj'and j.k==9 and j.u>1 end
local function cQ(j)return j.t=='free'or j.t=='ruin'or j.t=='field'or j.t=='wood'or j.t=='own'and j.o.k=='clear'end
local function ev(e)local w=o.Cities()[e].class
local al={'flat'}if w>=2 then al[2]='13'end
if w>=3 and a.year>=1925 then al[#al+1]='bc';al[#al+1]='bc'end
return al[t(#al)]end
function d.replace(e,p,X)local j=R.plan(e)[p]if not j or not d1(j)then return end
local b5=a.lower(R.nameOf(e,p))bv.drop(e,j);local g=cT(e,p,X)as(e,b(false,'Pulled down: ')..b5..b(false,'. In its place comes ')..g..'.')R.touch();aj.refresh()end
local aY={}function aY.fix(e)
local p,j=a3(e,function(j)return j.t=='house'and(j.c or 5)<=6 end);if not p then return end
b0(e)[p]={k='alt',tt='house',cc=F(10,(j.c or 5)+3)}return b(false,'An old house was repaired. The tenants look for their windows.')
end
function aY.new(e)local p=a3(e,cQ);if p then return b(false,'Work began: ')..cT(e,p,ev(e))..'.'end end
function aY.mon(e)local p=a3(e,cQ);if p then return b(false,'Soon to open: ')..cT(e,p,t(2)==1 and'9'or'sq')..'.'end end
function aY.open(e)for i,J in pairs(bv.gone[e]or{})do local f=tonumber(i:match('^(%d+):'))if J~='x'and ce[f]then bv.gone[e][i]=nil;return b(false,'Open again: ')..G(ce[f])..'.'end end
end
function aY.green(e)local p,j=a3(e,d1);if not p then return end
local X=ev(e)if e==o.S(a.hero)and not a.noEvents and not v.q[1]and not(a.jailed and a.jailed())then v.push('al_green',{c=e,i=p,k=X,m=G(dD[X]),n=R.nameOf(e,p)});return end
d.replace(e,p,X)end
function aY.void(e)local p=a3(e,function(j)return j.t=='house'and(j.c or 5)<=7 end);if not p then return end
b0(e)[p]={k='alt',tt='ruin'}return b(false,'One more house stands empty. Boards in the windows, a cat on the steps.')end
function aY.worn(e)local p,j=a3(e,function(j)return j.t=='house'and(j.c or 5)>=4 end);if not p then return end
b0(e)[p]={k='alt',tt='house',cc=s(1,(j.c or 5)-2)}end
function aY.shut(e)local p,j=a3(e,function(j)return j.t=='obj'and j.open and ce[j.k]and j.u>1 end);if not p then return end
bv.gone[e]=bv.gone[e]or{};bv.gone[e][j.k..':'..j.u]=u()
return b(false,'Abandoned: ')..G(ce[j.k])..b(false,'. The watchman stayed, out of habit.')end
function aY.lose(e)local p,j=a3(e,function(j)return j.t=='own'and j.o.k=='m'and j.o.ci and not j.o.w and(j.o.s=='9'or j.o.s=='sq')end);if not p then return end
local g=a.lower(R.nameOf(e,p));b0(e)[p]={k='clear'}return b(false,'Taken apart for stone: ')..g..'.'end
local dv,dp={'fix','fix','new','new','mon','open','green'},{'void','shut','worn','worn','lose'}function d.change(e,aQ)
local B=o.Cities()[e]if not B or B.ghost then return end
local aD=aj.econState(B).id
local f=0;for K,j in pairs(R.own[e]or{})do if j.k=='alt'or j.ci then f=f+1 end end
local cn=aD=='boom'or aD=='stable'and t(3)>1 or aD=='stagnant'and t(4)==1
aQ=aQ or cn and dv[t(#dv)]or not cn and dp[t(#dp)]
if f>=16 and aQ~='green'and aQ~='lose'and aQ~='open'then return end
if aQ=='new'or aQ=='mon'then
local a8,aW=0,R.plan(e);for p=1,aW.n do if cQ(aW[p])then a8=a8+1 end end
if a8<5 then return end
end
local g=aY[aQ](e)if g then as(e,g)end
R.touch();if aQ=='shut'or aQ=='open'then aj.refresh()end
return g
end
function d.news()local k=ab.log[1];if k and u()-k.d<7 then return o.title(o.Cities()[k.c])..': '..k.s end end
function d.last(e)for K,k in ipairs(ab.log)do if k.c==e then return k.s end end end
local function gp(m)d.replace(m.c,m.i,m.k)end
v.later('al_green',126,function()return b,v,a,t,s,F,gp,as end)c.reg('alive',{reset=function()ab={log={}}end,week_end=function(l)
if not l.alive then return end
local e,f=o.S(a.hero),#o.Cities()if e and t(3)==1 then d.change(e)end
for K=1,2 do local w=t(f);if w~=e then d.change(w)end end
end,extra=function()return ab end,setExtra=function(x)ab=x or{};ab.log=ab.log or{}end,})
end
do
local a=c.V
local N,F,s,y,H=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local o,aj,R,aR=a.World,a.Civic,a.Town,a.Items
local function G(L)return b(L[1],L[2])end
local d={}a.Block=d
local bP={{{false,'Flats'},1,0.9,1,0,1},{{false,'Shop'},1.9,1.2,0.6,0.06,1},{{false,'Restaurant'},1.6,1.1,0.85,0.12,2},{{false,'Café, bakery'},1.7,1.2,0.6,0.03,1},
{{false,'Offices'},1.5,0.9,1.1,0.07,2},{{false,'Workshop'},1.6,1.1,0.4,0.08,1},{{false,'Hotel'},1.2,0.8,1.1,0.1,2},{{false,'Empty'},0,1,1,0,1},}d.USE=bP
local cc=9
local function cy(P)return P==cc and b(false,'Your rooms')or G(bP[P][1])end
local cF={shop=2,rest=3,cafe=4,office=5,work=6,hotel=7}local function aO(P)return{P,P,P}end
local dJ={0.62,1,1.1,1,1.2,0.9,1.25,0.5,0.62}local eE=5
local function cX(j)return j and j.k=='home'and 1.4 or eE end
function d.large(bk)if bk.a=='build'then return bk.key=='rent'or tostring(bk.key):sub(1,2)=='g:'end
local j=bk.a=='floor'and R.own[bk.cid]and R.own[bk.cid][bk.i]return j and j.k~='home'or false
end
local function gr(e)return(aR.weeklyRoomRent(o.Cities()[e])or 6)/5 end
function d.fit(e,P)return(o.Cities()[e].class or 1)>=bP[P][6]end
function d.grid(e,p)
local j=R.own[e]and R.own[e][p]if not j or j.w then return nil end
if not j.g then
if j.k=='rent'then j.g={aO(1),aO(1),aO(1)}elseif j.k=='home'then local A=a.Works.homeAt(e,p);local f=A and a.Home.shape and#a.Home.shape(A)or 1;j.g={};for q=1,s(1,F(5,f))do j.g[q]=aO(cc)end
else return nil end
end
return j.g,j
end
local function ea(X)if X=='rent'then return{aO(1),aO(1),aO(1)}end
local P=cF[X:sub(3)]or 1
local ag={aO(P),aO(P==2 and 1 or P==4 and 1 or P==6 and 5 or P)}if P==5 or P==7 then ag[3]=aO(P)end
return ag
end
function d.made(j)j.g=ea(j.k);if j.k~='rent'then j.k='block'end;j.oc,j.q,j.z,j.pr=20,10,nil,nil end
local function cB(e)return aR.homePrice(o.Cities()[e])or 400 end
function d.cost(e,ag,j)local f=0
for q,n in ipairs(ag)do for K,P in ipairs(n)do f=f+(1+(q-1)*0.12)*(dJ[math.abs(P)]or 1)/3 end end
return y(cB(e)*1.1*cX(j)*f)end
function d.name(j)
if j.k~='block'then return b(false,'Building: ')..a.lower(cy(cF[j.k:sub(3)]or 1))end
local f,aK={},8
for K,n in ipairs(j.g)do for K,P in ipairs(n)do P=math.abs(P);f[P]=(f[P]or 0)+1;if P~=8 and f[P]>(f[aK]or 0)then aK=P end end end
return b(false,'Your building: ')..a.lower(cy(aK))
end
local function bf(ag)local f={};for K,n in ipairs(ag)do for K,P in ipairs(n)do P=math.abs(P);f[P]=(f[P]or 0)+1 end end return f end
d.count=bf
function d.where(e,j)for p,h in pairs(R.own[e]or{})do if h==j then return p end end end
local cG={[-1]={{false,'low'},0.8,12},[0]={{false,'usual'},1,0},[1]={{false,'high'},1.25,-19}}
function d.level(j,P)return cG[j.pr and j.pr[P]or j.rl or 0]or cG[0]end
function d.busy(j,P)return j.z and j.z[P]or j.oc or 70 end
local function gN(e,P)local f=0
for K,h in pairs(R.own[e]or{})do if h.g and not h.w then for K,n in ipairs(h.g)do for K,x in ipairs(n)do if math.abs(x)==P then f=f+1 end end end end end
return f
end
local ez={12,4,3,3,4,4,4}local eH={2.1,2.9,3.2,2.8,2.95,3.3,3.5}local bL={{{false,'Watchman with a notebook'},0.7,0,{false,'Keeps order while you are away. Sometimes mistakes your till for his own.'}},
{{false,'Seasoned manager'},1.2,5,{false,'Fuller rooms, and repairs are ordered without reminders, at your cost.'}},{{false,'Director from the capital'},2.2,10,{false,'Clearly more guests. Repairs the building and sets the best prices himself.'}},
}d.MGR=bL
local function gP(f)local i=0;for P=2,7 do i=i+(f[P]or 0)end return i end
function d.needsMan(j)return j.k~='home'and gP(bf(j.g))>3 end
function d.manPay(e,B)return s(5,y(a.Works.wage(e)*bL[B][2]))end
function d.fill(...)return(c.F[7055]or c.cold(7055,function()return ez,aj,b,d,bL,R,a,o,H,bf,F,gN end))(...)end
function d.take1(e,j,P,de,f)if not d.fit(e,P)then return 0 end
local J,V=bP[P],0
for q,n in ipairs(j.g)do for K,x in ipairs(n)do if x==P then V=V+J[2]*(q==1 and J[3]or J[4])end end end
if V==0 then return 0 end
local p=d.where(e,j)return V*eH[P]*(1+F(8,(f[P]or 1)-1)*J[5])*gr(e)*(aj.econState(o.Cities()[e]).mult or 1)*(p and R.address(e,p)or 1)*de*(j.k=='home'and 0.5 or 1)end
function d.keep(e,j,f)f=f or bf(j.g)local ak=0;for P=1,7 do if f[P]then ak=ak+d.take1(e,j,P,1,f)end end
return y(ak*0.2),j.mg and j.mg.y or 0
end
function d.income(e,j)local f,V=bf(j.g),0
for P=1,7 do if f[P]then V=V+d.take1(e,j,P,d.level(j,P)[2]*d.busy(j,P)/100,f)end end
local m,C=d.keep(e,j,f)return y(V-m-C)end
function d.fixCost(e,j)return s(4,y(d.cost(e,j.g,j)*0.011*(10-(j.q or 8))))end
function d.fix(e,p)local ag,j=d.grid(e,p);local f,l=d.fixCost(e,j),a.person
if(j.q or 8)>=10 then return false end
if l.cash<f then a.err=b(false,'You need ')..a.dollars(f)..'.';return false end
return c.tx(function()l.cash=l.cash-f;j.q=10;R.touch();return true end)
end
function d.value(e,p)local j=R.own[e]and R.own[e][p];if not j then return 0 end
local bV=y(R.land(e,p))if not j.g then return s(6,y(s(j.c or 0,bV+(j.b=='bld'and cB(e)*0.3 or 0))*0.9))end
local k=aj.econState(o.Cities()[e]).id
local a6=s(j.c or 0,bV+d.cost(e,j.g,j)*0.55)return y(a6*(0.55+0.04*(j.q or 8))*(0.85+0.002*(j.oc or 70))*(k=='boom'and 1.1 or k=='decline'and 0.8 or 1))end
function d.live(...)return(c.F[7056]or c.cold(7056,function()return b,cG,d,a,H,bf,N,s,F,y end))(...)end
function d.hire(e,p,B)local K,j=d.grid(e,p);if not j then return false end
return c.tx(function()j.mg=B and{t=B,n=d.man(e,p,B),y=d.manPay(e,B)}or nil;R.touch()if B then a.log(b(false,'Staff'),d.name(j)..': '..a.lower(G(bL[B][1]))..', '..j.mg.n..'.')end
return true
end)end
function d.man(e,p,B)return aj.mayor({originId=e*23+p*5+B})end
function d.week(l,ad)local ak=0
for e,bF in pairs(R.own)do for K,j in pairs(bF)do if j.g and not j.w then
ak=ak+d.income(e,j)for K,n in ipairs(j.g)do for i,P in ipairs(n)do if P<0 then n[i]=-P end end end
d.live(e,j,l)local m=j.add
if m and a.Works.tick(e,m,ad)then
j.g[#j.g+1]={8,8,8};j.c=(j.c or 0)+(m.c or 0);j.add=nil;R.touch()local g=d.name(j)..b(false,': the floor is ready, the rooms are empty so far.')a.log(b(false,'Building'),g);if ad and not ad.stopReason then ad.stopReason=g end
end
end end end
ak=y(ak-s(0,ak-250)*0.4)if ak<0 and l.cash+ak<0 then ak=-s(0,l.cash)end
l.cash=l.cash+ak
if ad and ak>0 then ad.earned=(ad.earned or 0)+ak end
end
function d.fitCost(e,P,j)return s(4,y(cB(e)*cX(j)*(0.02+0.3*s(0,dJ[P]-0.5))))end
function d.set(...)return(c.F[7057]or c.cold(7057,function()return c,b,d,cc,R,a,y end))(...)end
function d.floorCost(e,ag,j)return y(cB(e)*0.75*cX(j)*(1+#ag*0.12))end
function d.maxFloors(e)return F(5,2+(o.Cities()[e].class or 1))end
function d.addFloor(e,p)local ag,j=d.grid(e,p)
if not ag then return false end
if j.add and j.add.ct then a.err=b(false,'The floor is being built already.');return false end
if#ag>=d.maxFloors(e)then a.err=b(false,'Nothing higher is allowed here.');return false end
a.Works.tender(a.Works.plan(e,p,'floor',nil,'me'));return true
end
local function en(e,C)local ag={};for q=1,F(d.maxFloors(e),C=='bld'and 3 or 2)do ag[q]={-8,-8,-8}end;return ag end
function d.takeCost(e,C)return y(d.cost(e,en(e,C))*0.4)end
function d.take(e,p)local j,l=R.own[e][p],a.person
if j.k~='lot'or j.b~='house'and j.b~='bld'then return false end
local a7=d.takeCost(e,j.b)if l.cash<a7 then a.err=b(false,'You need ')..a.dollars(a7)..'.';return false end
return c.tx(function()
l.cash=l.cash-a7
R.own[e][p]={k='block',g=en(e,j.b),c=(j.c or 0)+a7,oc=10,q=7};R.touch();d.open(e,p);return true
end)end
function d.has(e)for K,j in pairs(R.own[e]or{})do if j.g and j.k~='home'and not j.w then return true end end return false end
function d.open(e,p)d.at={e,p};d.f,d.k,d.all=1,1,true;a.screen='block'end
local function fk(...)return(c.F[7058]or c.cold(7058,function()return cc,a,cy end))(...)end
local function ap(...)return(c.F[7059]or c.cold(7059,function()return b,d,G,bP,a,o,fk,N,F end))(...)end
local ds={{4,{false,'tenants '}},{40,{false,'buyers a day '}},{30,{false,'dinners a day '}},{70,{false,'guests a day '}},{3,{false,'firms '}},{7,{false,'orders a week '}},{6,{false,'guests '}}}
function d.figure(P,f,f6)return G(ds[P][2])..y(ds[P][1]*f*f6/100)end
local function fy(...)return(c.F[7060]or c.cold(7060,function()return c,aj,b,d,G,R,a,o,bf,s,F,y,cy end))(...)end
local function fB(...)return(c.F[7061]or c.cold(7061,function()return b,d,bL,G,a end))(...)end
local dz={{'home',{false,'A house to live in'}},{'rent',{false,'Tenement'}},{'g:shop',{false,'Shop with flats above'}},{'g:rest',{false,'Restaurant on two floors'}},{'g:cafe',{false,'Café or bakery'}},
{'g:office',{false,'Office building'}},{'g:work',{false,'Workshop with an office'}},{'g:hotel',{false,'Hotel'}}}function d.label(X)for K,J in ipairs(dz)do if J[1]==X then return a.lower(G(J[2]))end end return X end
function d.price(e,X)return d.cost(e,ea(X))end
function d.raise(e,p)d.at={e,p};a.screen='raise'end
local function fG(...)return(c.F[7062]or c.cold(7062,function()return cF,b,dz,d,G,R,a end))(...)end
c.reg('block',{reset=function()d.at,d.want=nil,nil end,week_end=function(l,ad)if l.alive then d.week(l,ad)end end,screens={block=ap,raise=fG,lets=fy,letsman=fB}})
end
do
local a=c.V
local N,F,s,y,H=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,ar=a.L,a.roll
local o,aj,R,v,aT,a5,b8,aB=a.World,a.Civic,a.Town,a.Scene,a.Week,a.Social,a.EduLaw,a.Know
local t=v.dice
local function G(L)return b(L[1],L[2])end
local function u()return a.elapsed or 0 end
local d={}a.Owner=d
local function aU()return{o={},j={},v={},gone={}}end
local r=aU()function d.get()return r end
local cf={{false,'greedy: loves figures'},{false,'stubborn: it was his grandfather\'s'},{false,'kind: listens to people'},{false,'timid: afraid of the dark'}}
local eN={{false,'Zachary'},{false,'Simon'},{false,'Ignatius'},{false,'Matthew'},{false,'Gleb'},{false,'Timur'},{false,'Stephen'},{false,'Macarius'}}local eG={{false,'Barbara'},{false,'Lydia'},{false,'Tamara'},{false,'Agatha'},{false,'Pauline'},{false,'Raisa'},{false,'Zinaida'},{false,'Glafira'}}
local function df(e,em,ag)local A=ar(e*97+em,951+ag,960)local aV=A%5<2
local br=aj.mayor({originId=A}):match('%S+$')or''local ax=G((aV and eG or eN)[A%8+1])..' '..a.Family.surname(br,aV)return{cid=e,name=ax,trust=a5.findTrust(e,ax),role='',fem=aV,age=30+A%41,slot=6+em%50,tr=A%6+1,tm=N(A/8)%4+1,craftId=9}
end
local function fV(j,p)return j.t=='obj'and j.k..':'..j.u or'h'..p end
local function f4(j)return j.t=='hall'or j.t=='obj'and(j.k>=5 and j.k<=8 or j.k==14)end
local function gU(e,p,j)if j.t=='own'then return(j.o.k=='m'or j.o.k=='clear')and not j.o.w and'm'or nil end
if j.t=='obj'then return aj.private(j.k)and'p'or'm'end
if j.t=='hall'or j.t=='park'then return'm'end
if j.t=='house'or j.t=='bank'or j.t=='club'or j.t=='church'then return'p'end
if j.t=='free'then return ar(e*31+p,955,2)==1 and'm'or'p'end
if R.LAND[j.t]then return ar(e*31+p,955,3)==1 and'm'or'p'end
end
function d.vacant(e)return s(0,(r.v[e]or 0)-u())end
function d.gone(ax)return s(0,(r.gone[ax]or 0)-u())end
function d.bury(ax)r.gone[ax]=u()+7 end
local dw={bank={false,'the bank manager'},club={false,'runs the club'},church={false,'the dean'},field={false,'owns the allotments'},wood={false,'owns the grove'},ruin={false,'heir to the ruins'},free={false,'owns the plot'},house={false,'owns the house'}}
function d.mayor(e)local B=o.Cities()[e]if not B or B.ghost or a.Politics.mayorCid==e then return nil end
local k=a.Power.epoch(e);local X=e..':mayor';local g=r.o[X]or{}local h=df(e,4000,k)local ax=aj.mayor(B,true)h.name,h.fem,h.trust,h.craftId,h.slot=ax,false,a5.findTrust(e,ax),16,61
h.key,h.s,h.town,h.gone=X,g,true,d.vacant(e)h.role,h.place,h.trait=b(false,'mayor of the town'),b(false,'Town Hall'),a.Power.known(e)==nil and b(false,'takes bribes or not: unknown')or a.Power.known(e)and b(false,'takes bribes')or b(false,'takes no bribes')
return h
end
function d.of(e,p)local j=R.plan(e)[p];local D=j and gU(e,p,j)if not D or o.Cities()[e].ghost then return nil end
local h
if D=='m'then
h=d.mayor(e);if not h then return nil end
local X=e..':t'..p;h.deal=r.o[X]or{};h.dealKey=X
else
local X=e..':'..fV(j,p);local g=r.o[X]or{}
h=df(e,j.t=='obj'and j.k*40+j.u or 2000+p,g.g or 0)h.key,h.s,h.deal,h.dealKey,h.gone=X,g,g,X,s(0,(g.v or 0)-u())h.role=dw[j.t]and G(dw[j.t])or b(false,'owner: ')..a.lower(aj.placeName(j.k))h.place,h.trait=b(false,'At home'),G(cf[h.tm]);if j.t~='obj'then h.craftId=ar(e+p,952,8)end
end
h.i,h.o,h.never=p,j,f4(j)return h
end
local function bU(h)r.o[h.key]=h.s;if h.dealKey then r.o[h.dealKey]=h.deal end;return h.s end
local fb=a.Market.homes
function d.notice(...)return(c.F[7063]or c.cold(7063,function()return aj,R,fb,N,u,ar end))(...)end
function a.Market.homes(e)local aA={}for K,A in pairs(d.notice(e))do if A~=true then aA[#aA+1]=A end end
table.sort(aA,function(m,C)return m.price<C.price or m.price==C.price and m.tp<C.tp end)return aA
end
function d.ad(h)return h.o and not h.never and(h.o.t=='free'or h.o.t=='own'and h.o.o.k=='clear'or d.notice(h.cid)[h.i]~=nil)or false end
function d.sells(h)return h.o~=nil and h.gone==0 and(h.deal.a~=nil or d.ad(h))end
function d.worth(...)return(c.F[7064]or c.cold(7064,function()return d,R,a,o,s,y end))(...)end
function d.price(h)return h.deal.a or d.worth(h)end
function d.least(h)local i=d.ad(h)and 1 or h.town and 1.5 or({1.35,1.8,1.1,1.15})[h.tm]i=i*(1-(a.Odds.s(5)-5)*0.03)*(1-H(a.Odds.fame(h.cid),-60,60)/600)*(1-a5.findTrust(h.cid,h.name)/450)*(1-(h.deal.m or 0)/100)*(a.Odds.has('trade')and 0.9 or 1)
return s(3,y(d.worth(h)*i*(({0.55,0.3})[h.deal.f or 0]or 1)))end
local function fa(h,f)bU(h);h.deal.a=f;h.s.no=nil end
local function ct(h,bQ)if h.key then bU(h).no=u()+bQ end end
local function b1(...)return(c.F[7065]or c.cold(7065,function()return b,d,a,u end))(...)end
function d.bid(...)return(c.F[7066]or c.cold(7066,function()return c,b,d,a,aT,fa,bU,ct,b1 end))(...)end
function d.coaxOdds(h)return a.Odds.talk(h.cid,({35,18,55,45})[h.tm]-(h.town and 5 or 0),a5.findTrust(h.cid,h.name))end
function d.coax(...)return(c.F[7067]or c.cold(7067,function()return c,b,d,a,aT,t,bU,F,u,ct,b1 end))(...)end
local function dU(h,ax,c0,bQ,w)a.Politics.addFame(h.cid,-3)if a.Odds.hit((a.Odds.caught(h.cid,w)))then b8.openCase(h.cid,ax,c0,bQ,4);return true end
end
local function d2(h,f)local g=a.Street.get();local al=o.Cities()[h.cid].country;g.heat[al]=H((g.heat[al]or 0)+f,0,100)end
function d.pressOdds(h,fS)return a.Odds.scare(h.cid,22+(fS==2 and 25 or 0)+({0,-18,5,30})[h.tm]-(h.town and 12 or 0))end
function d.press(...)return(c.F[7068]or c.cold(7068,function()return c,b,d,a5,a,aT,dU,d2,bU,F,ct,b1 end))(...)end
function d.kill(...)return(c.F[7069]or c.cold(7069,function()return c,aB,b,d,r,a,aT,H,dU,t,d2,s,F,u,ct,b1 end))(...)end
function d.buy(...)return(c.F[7070]or c.cold(7070,function()return c,b,d,r,R,a end))(...)end
function d.go(e,p)d.at,d.line,d.sum={e,p},nil,nil;a.screen='owner'end
local eL={{false,'"Another buyer? Sit down. We shall count aloud."'},{false,'"If it is about selling, goodbye. If it is about tea, good day."'},{false,'"Come in. Mind the cat."'},{false,'"Who sent you? Nobody? That is even worse."'}}
local function dP(aq)for i,C in ipairs(aq)do if C then a.btn(8+(i-1)%2*236,420+N((i-1)/2)*62,228,56,C[1],C[2])end end end
local function c4(h,gF,gJ)a.header(h.name,gF)a.card(8,72,116,132);a.Face.who(11,79,1.1,h,h.s and h.s.f and 2 or nil)a.bold(136,80,h.age..b(false,' years old'),330,19);a.text(136,108,h.trait,330,17)
a.text(136,134,b(false,'Trust ')..(h.r or a5.findTrust(h.cid,h.name))..b(false,' of 100'),330,17)a.wrap(d.line or gJ,220,444,26,5)end
local function d8(h,aQ)return function()a.confirm(b(false,'Go for a killing?'),h.name..b(false,'. The police will search, and at night there will be dreams.'),function()d.kill(h,aQ)end,b(false,'Go'))end end
local function d5(h)local m,C=a.Odds.guess(d.worth(h),h.cid*41+h.i)return m and b(false,'You would say it is worth ')..a.dollars(m)..b(false,' to ')..a.dollars(C)..'.'or b(false,'You do not know the real price: too few books read.')
end
local function dV()local h=d.at and d.of(d.at[1],d.at[2])if not h or o.S(a.hero)~=h.cid then a.screen=o.S(a.hero)and'town'or'map';return end
return h
end
local function ap(...)return(c.F[7071]or c.cold(7071,function()return eL,b,d,a5,G,R,a,dP,dV,N,c4,d5,d8,s,F,b1 end))(...)end
local function fv(...)return(c.F[7072]or c.cold(7072,function()return b,d,R,a,H,dV,N,c4,d5,s end))(...)end
local function ft(...)return(c.F[7073]or c.cold(7073,function()return b,d,G,R,a,o end))(...)end
function d.reporter(e)local B=o.Cities()[e]if not B or B.ghost or B.class<2 then return nil end
local Q=r.j[e]or{g=0,r=0}if(Q.v or 0)>u()then return nil end
local h=df(e,3000,Q.g or 0);h.s,h.j,h.craftId,h.slot={},Q,15,60
h.r=H(50+N(Q.r/2),0,100);h.honest=h.tm==2 or h.tm==3
h.role,h.place,h.trait=b(false,'journalist'),b(false,'The editors'),h.honest and b(false,'writes what is seen')or b(false,'writes what is ordered')return h
end
local eY={{false,'"{n}: the one who returned the umbrella"'},{false,'"The town rests on people like {n}"'},{false,'"{n} feeds the pigeons and, it seems, all of us"'},{false,'"{n} on bread, conscience and the weather"'}}
local eB={{false,'"Where is the money from, {n}?"'},{false,'"{n} and the shadow on the fence"'},{false,'"Seven questions {n} will not answer"'},{false,'"{n} did not greet the monument yesterday"'}}
local function cO(...)return(c.F[7074]or c.cold(7074,function()return eB,b,eY,r,G,a,o,H,t,F,u end))(...)end
local function fE(...)return(c.F[7075]or c.cold(7075,function()return c,b,d,r,a5,a,o,aT,cO,dP,t,c4,d8,s,F,u end))(...)end
local function au(l)for i,g in pairs(r.o)do if not g.g and not g.a and not g.f and not g.m and(g.no or 0)<u()then r.o[i]=nil end end
for i,J in pairs(r.gone)do if J<u()-1 then r.gone[i]=nil end end
for i,J in pairs(r.v)do if J<=u()then r.v[i]=nil;if i==o.S(a.hero)then a.log(b(false,'Town Hall'),b(false,'The Town Hall has a new mayor: ')..aj.mayor(o.Cities()[i])..'.')end end end
local e=o.S(a.hero);local h=e and l.alive and d.reporter(e)
if not h then return end
local Q=h.j
if a5.findTrust(e,h.name)>=55 and Q.r<25 then Q.r=25;r.j[e]=Q end
if a.Street.get().rep>=25 and t(3)==1 then Q.r=s(-100,Q.r-3);r.j[e]=Q end
if Q.r~=0 and(Q.hush or 0)<u()and t(6)==1 then
if(Q.paid or 0)>u()or Q.r>=25 then cO(e,Q,true)elseif Q.r<=-25 then cO(e,Q,false)end end
end
function d.news()if r.last and u()-r.last.d<7 then return b(false,'The paper: ')..r.last.s end end
c.reg('owner',{reset=function()r=aU();d.at,d.sum,d.line=nil,nil,nil end,week_end=au,extra=function()return r end,setExtra=function(x)r=aU();for i,L in pairs(x or{})do r[i]=L end end,
deal_cards=function(am)local e=o.S(a.hero);local B=e and o.Cities()[e];if not B or B.ghost then return end
am[#am+1]={b(false,'Notices: houses, firms, land'),a.go('ads')}local h=d.reporter(e);if h then am[#am+1]={b(false,'Journalist: ')..h.name,function()d.line=nil;a.screen='press_man'end}end
end,screens={owner=ap,bid=fv,ads=ft,press_man=fE},})
end
do
local a=c.V
local N,F,s,y,H=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,ar=a.L,a.roll
local o,aj,aR,R,ay=a.World,a.Civic,a.Items,a.Town,a.Biz
local function G(L)return b(L[1],L[2])end
local cd=36
local z={pick=nil}a.Ward=z
local dy={{false,'the centre'},{false,'a suburb'},{false,'over the river'},{false,'the outskirts'}}local eZ={{false,'Riverside'},{false,'The Limes'},{false,'The Hill'},{false,'Gardens'},{false,'Belleview'},{false,'The Oaks'}}
local eX={{false,'Old Row'},{false,'Backwater'},{false,'Far End'},{false,'Brickyard'},{false,'The Sands'},{false,'Gullies'}}local eF={{false,'Cherry Row'},{false,'Newgate'},{false,'The Mills'},{false,'Northside'},{false,'Southside'},{false,'Coachway'}}
function z.count(e)return R.districts(o.Cities()[e])end
local function b_(e,J)local f=z.count(e)if f<2 then return 0 end
local n=ar(e*37,981,100)<=45 and 1 or 1+ar(e*41,982,f-1)local g=ar(e*43,983,f-1)local l=(n+g-1)%f+1
return J==n and 1 or J==l and-1 or 0
end
function z.name(e,J)local f=z.count(e)if f<2 then return b(false,'Village')end
if J==1 then return b(false,'Centre')end
local n=b_(e,J)local gj=n>0 and eZ or n<0 and eX or eF
return G(gj[(ar(e*47,984,6)+J)%6+1])end
function z.kind(J)return G(dy[J]or dy[4])end
function z.of(p)return N((p-1)/cd)+1 end
function z.base(e,J)local B=o.Cities()[e]local gk=B.d and B.d.poor and B.d.poor/s(1,B.d.pop or 1)or 0.3
local L=4.2+(B.class or 1)*0.6-gk*3+b_(e,J)*3+ar(e*53+J,985,3)-2
return H(y(L),1,10)end
function z.shift(e,J)return b_(e,J)*3 end
local ee={}function z.info(...)return(c.F[7076]or c.cold(7076,function()return z,cd,R,o,H,s,ee,F,y end))(...)end
function z.word(D)return D>=9 and b(false,'very rich')or D>=7 and b(false,'rich')or D>=5 and b(false,'of modest means')or D>=3 and b(false,'poor')or b(false,'destitute')end
function z.land(e,p)local J=z.of(p);return(0.7+0.06*z.base(e,J))*(J==1 and z.count(e)>1 and 1.1 or 1)end
local function cm(q)for p,j in pairs(R.own[q.cid]or{})do if j.f==q.id and j.k=='firm'then return p end end
end
function z.firm(q)if not q.id then return q.d or 1 end
local p=cm(q)if not p then R.settle(q.cid);p=cm(q)end
return H(p and z.of(p)or 1,1,z.count(q.cid))
end
function z.trade(q)local J=z.firm(q);local p=q.id and cm(q)return(0.8+0.04*z.info(q.cid,J).wealth)*(p and 1+(R.address(q.cid,p)-1)/3 or 1)end
function z.raid(...)return(c.F[7077]or c.cold(7077,function()return z,a,o end))(...)end
function z.open(e,bS,J)local aa,q
if bS==6 and a.Under then aa,q=a.Under.openBookie(e,false,ay.start(6))else aa,q=ay.openNew(e,bS,ay.start(bS))end
if not aa then return false,q end
a.Power.settle(ay.firms[#ay.firms],{d=J})return true
end
function z.moveCost(q)return s(20,y(ay.FORMATS[q.fmt][4]*0.25))end
function z.move(...)return(c.F[7078]or c.cold(7078,function()return c,z,b,R,a,cm end))(...)end
local function bi()for f,q in ipairs(ay.firms)do if z.pick and q.id==z.pick.id then return q,f end end end
local function fH(...)return(c.F[7079]or c.cold(7079,function()return ay,z,b,a,o,bi end))(...)end
function z.choose(bS)z.pick={fmt=bS};a.screen='shady'end
function z.risk(q)z.pick={id=q.id};a.screen='shady'end
local function ga(j)if j.t=='own'then return j.o.k=='m'and 3 or(j.o.k=='lot'or j.o.k=='clear')and 99 or 1 end
if j.t=='obj'then return aj.private(j.k)and 4 or 2 end
if j.t=='house'then return 5 end
if j.t=='free'or j.t=='wood'or j.t=='field'or j.t=='ruin'then return 99 end
return 2
end
function z.list(e,J)local aW,aq=R.plan(e),{}for p=(J-1)*cd+1,F(aW.n,J*cd)do
local g=ga(aW[p])if g<99 then aq[#aq+1]={i=p,s=g,c=aW[p].c or 0,k=aW[p].k or 0}end
end
table.sort(aq,function(m,C)if m.s~=C.s then return m.s<C.s end;if m.k~=C.k then return m.k<C.k end;if m.c~=C.c then return m.c>C.c end;return m.i<C.i end)return aq
end
local function a1(...)return(c.F[7080]or c.cold(7080,function()return b,R,a end))(...)end
local function fI(...)return(c.F[7081]or c.cold(7081,function()return z,b,R,a,o,a1 end))(...)end
function z.show(e,J)R.cid=e;a.open('wards',J or 1)end
c.reg('ward',{reset=function()z.pick,ee=nil,{}end,screens={wards=fI,shady=fH}})
end
do
local a=c.V
local N,F,s,y,H=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,ar=a.L,a.roll
local o,ai,v,aT=a.World,a.Hero,a.Scene,a.Week
local t=v.dice
local function G(L)return b(L[1],L[2])end
local function u()return a.elapsed or 0 end
local an={{{false,'A café'},160,26,1,0,{{false,'Pies and tea'},{false,'Workers\' lunches'},{false,'Coffee and cakes'},{false,'A fish day'}},9},{{false,'A barber\'s shop'},90,15,1,0,{{false,'Short cuts'},{false,'Curls'},{false,'A shave and the news'},{false,'As in the magazine'}},2},
{{false,'A hotel'},700,92,2,0,{{false,'Cheap and clean'},{false,'Family rooms'},{false,'Rooms with a view'},{false,'For business guests'}},9},{{false,'A cinema'},900,120,2,1908,{{false,'A comedy'},{false,'A tearful drama'},{false,'Spies'},{false,'A fairy tale'}},23},
{{false,'Your own newspaper'},520,70,2,0,{{false,'Town news'},{false,'A serial novel'},{false,'Prices and notices'},{false,'Satire'}},15},{{false,'Haulage'},600,80,1,0,{{false,'Furniture and moving'},{false,'Morning milk'},{false,'Timber and brick'},{false,'Mail and parcels'}},19},
{{false,'A farm'},350,48,1,0,{{false,'Potatoes and onions'},{false,'Milk and cheese'},{false,'Apples and honey'},{false,'Flowers'}},8},{{false,'A restaurant'},1100,142,3,0,{{false,'Sea menu'},{false,'Old cooking'},{false,'Music and dancing'},{false,'Business lunches'}},20},
{{false,'A bakery'},140,23,1,0,{{false,'Black bread'},{false,'Buns'},{false,'Cakes to order'},{false,'Meat pie'}},20},{{false,'A coffee house'},240,37,2,0,{{false,'Strong and fast'},{false,'With milk and a paper'},{false,'Coffee and chess'},{false,'Hot chocolate'}},20},
{{false,'A shop'},320,45,1,0,{{false,'Bread, salt, matches'},{false,'Clothes and shoes'},{false,'Everything for the home'},{false,'Gifts and sweets'}},9},{{false,'A business centre'},1900,225,3,1925,{{false,'Lawyers and notaries'},{false,'Insurance societies'},{false,'Engineers and draughtsmen'},{false,'Small firms, a room each'}},11},
{{false,'A bar'},220,33,1,0,{{false,'Beer and crayfish'},{false,'An accordion on Fridays'},{false,'Billiards'},{false,'Football on the radio'}},9},}local r={l={}}local d={}a.Serv=d
d.KIND=an
function d.list()return r.l end
function d.has(e,i)for K,A in ipairs(r.l)do if A.c==e and A.k==i then return true end end end
local function b3(A,j)return(ar(A.c*13+A.k*7,861+a.year*12+a.current(),4)+j*(A.c%2==0 and 1 or 3))%4 end
local function ei(A)local f=0;for K,x in ipairs(r.l)do if x~=A and x.k==A.k and x.c~=A.c then f=f+1 end end;return f end
function d.cost(A)return y(an[A.k][2]*0.6*A.v)end
function d.week(...)return(c.F[7082]or c.cold(7082,function()return ai,an,a,o,t,F,ei,y,b3 end))(...)end
function d.open(...)return(c.F[7083]or c.cold(7083,function()return c,an,b,r,G,a,o end))(...)end
function d.stand(...)return(c.F[7084]or c.cold(7084,function()return c,an,b,G,a,o,aT,F,u,b3 end))(...)end
local function cU()return r.l[r.who or 1]end
local function gs(f)local A=cU();if A then A.r=H(A.r+f,5,100)end end
v.ext.hrep=function(K,L)gs(L);return b(false,'The good name of the house ')..(L>0 and'+'or'')..L..'.'end
v.later('sv_rat sv_debt sv_insp sv_star sv_flood sv_rival sv_wed',127,function()return v end)local dx={'sv_rat','sv_debt','sv_insp','sv_star','sv_flood','sv_rival','sv_wed'}local function au(l,ad)if not l.alive then return end
local V=0
for i=#r.l,1,-1 do local A=r.l[i]local m,C=d.week(A);A.last=m-C;V=V+m-C
A.same=(A.was==A.o)and F(5,(A.same or 0)+0.5)or 0;A.was=A.o
local c1=b3(A,A.o)A.r=H(A.r+({-2,0,1,2})[c1+1],5,(o.S(a.hero)==A.c or A.m)and 100 or s(45,A.r-2))if A.m and A.r<80 and t(3)==1 then local aK=1;for j=2,4 do if b3(A,j)>b3(A,aK)then aK=j end end;if t(3)>1 then A.o=aK end end
end
if V>250 then V=V-y((V-250)*0.35)end
r.sum=V
if V>=0 then l.cash=l.cash+V;if ad and V>0 then ad.earned=(ad.earned or 0)+V end
else
local aF=-V
if l.cash>=aF then l.cash=l.cash-aF
else l.cash=0;local D=1;for i,A in ipairs(r.l)do if(A.last or 0)<(r.l[D].last or 0)then D=i end end
local A=table.remove(r.l,D);local g=G(an[A.k][1])..', '..o.title(o.Cities()[A.c])..b(false,': nothing to pay with, the house has closed.');a.log(b(false,'Business'),g);if ad then ad.stopReason=g end end
end
if a.noEvents or v.q[1]or u()<(r.next or 0)then return end
for i,A in ipairs(r.l)do if A.c==o.S(a.hero)and t(4)==1 then r.who=i;r.next=u()+28;v.push(dx[t(#dx)],{c=A.c});return end end
end
local function fw(...)return(c.F[7085]or c.cold(7085,function()return an,b,d,r,G,a,o end))(...)end
local function ap(...)return(c.F[7086]or c.cold(7086,function()return c,an,b,d,r,G,a,o,fw,ei,y end))(...)end
c.reg('serv',{reset=function()r={l={}}end,week_end=au,extra=function()return r end,setExtra=function(x)r=x or{};r.l=r.l or{}end,deal_cards=function(am)am[#am+1]={#r.l>0 and b(false,'Houses: ')..#r.l..b(false,' · week ')..a.dollars(r.sum or 0)or b(false,'Open a café, a hotel, a cinema, a farm'),function()r.i,r.far=nil,nil;a.open('serv',#r.l>0 and 1 or 2)end}end,
screens={serv=ap},})
end
do
local a=c.V
local N,F,s,y,H=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local o,_,v,aE,Z,ai,aj,aB=a.World,a.EduLaw,a.Scene,a.Odds,a.Politics,a.Hero,a.Civic,a.Know
local t=v.dice
local function G(L)return b(L[1],L[2])end
local function u()return a.elapsed or 0 end
local E={next=120};a.Foe=E
local eS={n='?',f=false,by=1900,p='power',r=1,h=0,b=0,d=0,hist={}}local function r()return E.e or eS end
local eW={law={{false,'constable'},{false,'detective'},{false,'chief of police'},{false,'judge'}},
trade={{false,'shop assistant'},{false,'shopkeeper'},{false,'owner of three stores'},{false,'owner of factories'}},power={{false,'town hall clerk'},{false,'head of a town hall department'},{false,'deputy mayor'},{false,'deputy in the capital'}},
street={{false,'pickpocket'},{false,'bouncer'},{false,'gang leader'},{false,'night master of the town'}},}local eO={{false,'Arkady'},{false,'Victor'},{false,'Herman'},{false,'Zakhar'},{false,'Mark'},{false,'Roman'},{false,'Simon'},{false,'Edward'}}
local e4={{false,'Alla'},{false,'Victoria'},{false,'Zinaida'},{false,'Inga'},{false,'Margaret'},{false,'Raisa'},{false,'Stella'},{false,'Eleonora'}}local function cv(br,aV)if aV==nil then aV=t(3)==1 end
br=br or aj.mayor({originId=400+t(900)}):match('%S+$')or'Орлов'
return G((aV and e4 or eO)[t(8)])..' '..(aV and a.Family and a.Family.surname(br,true)or br),aV
end
E.somebody=cv
function E.title(k)k=k or r();return G(eW[k.p][k.r])end
function E.age(k)return a.year-(k or r()).by end
function E.alive()return E.e and not E.e.st end
local function fh(g)return(g:gsub('^[%z\1-\127\194-\244][\128-\191]*',a.upper))end
local function dc(g)local k=E.e;if not k then return end;k.hist[#k.hist+1]={a.year,g};if#k.hist>6 then table.remove(k.hist,1)end end
local function a_(f)local k=r();k.h=H(k.h+f,0,100);return f<0 and b(false,'The feud is cooling.')or b(false,'The feud grows.')end
v.ext.hate=function(K,L)return a_(L)end
local function aF(l,f)if l.cash<f then a.err=b(false,'Not enough money: ')..a.dollars(f);return true end end
local function cR(l,aI,bX)return s(bX,F(y(l.cash*aI),50000))end
local function aG(p,a6)return t(100)<=H(a6+((a.person.stats or{})[p]or 5)*6,8,92)end
local function bi()for K,q in ipairs(a.Biz and a.Biz.firms or{})do if not q.illegal and not q.conserved then return q end end end
local function bR(f)local w=o.S(a.hero);if w then Z.addFame(w,f)end end
local e3={post={false,'You got the post {he|she} had waited years for.'},till={false,'You saw {him|her} take money from a till and did not keep silent.'},
share={false,'You demanded a share of the stolen money. {He|She} remembered that.'},cards={false,'You took everything {he|she} had at a card table.'},
truth={false,'Your evidence sent {him|her} behind bars.'},lie={false,'You lied in court, and nobody answered for the brother\'s death.'},shop={false,'Your business ruined {his|her} shop.'},
love={false,'You are with the person {he|she} loved.'},blood={false,'The feud was inherited.'},bust={false,'You took {him|her} to court when your shared venture failed.'},
}local function c7(m,l,A,aX,br,b_)local w=o.S(a.hero)or a.person.home
E.e={n=m.n,f=m.f and true or false,by=a.year-H(ai.age(a.person)-4+t(9),17,60),p=l,r=b_ or 1,h=A,why=aX,b=u(),d=0,c=w,hist={}}E.next=u()+150+t(120)a.Past.add(b(false,'An enemy made: ')..m.n..'.',true)
return b(false,'You have made an enemy who will grow along with you: Affairs, Enemy.')end
E.make=c7
local function fN(m)local w=aB.addContact(m.n,b(false,'an old acquaintance'),o.S(a.hero)or 1,35);E.next=u()+300+t(200);return w.name..b(false,' is now among your contacts.')end
v.later('fo_post fo_till fo_cards fo_court fo_shop fo_love',128,function()return E,b,v,a,cR,t,bR,bi,fN,c7,s,F,u,cv,aG end)local function f_(l,f)f=F(s(0,l.cash),f);l.cash=l.cash-f;return b(false,'You lost ')..a.dollars(f)..'.'end
v.later('fo_news fo_rumor fo_boss fo_search fo_fine fo_price fo_master fo_owner fo_permit fo_vote fo_audit fo_night fo_burn fo_down fo_peace fo_kin fo_ally fo_end fo_dead:must',129,function()return E,ai,b,_,aE,Z,r,v,a,o,cR,H,t,bR,bi,N,a_,f_,s,F,aF,u,y,aG end)function E.burn()local q=bi();if q then q.cond=s(1,q.cond-3);return end
local A=a.Items.ownedHome[o.S(a.hero)or 0];if A then A.cond=s(1,(A.cond or 8)-3)end
end
function E.gone(gC)local k=E.e;if not k then return end;k.st=gC;k.end_=u();E.next=u()+1500+t(1200)end
function E.peace(...)return(c.F[7087]or c.cold(7087,function()return E,aB,b,a,o,s,u end))(...)end
local function av(i,m)local k=r();m=m or{};m.n,m.f,m.c=m.n or k.n,m.f==nil and k.f or m.f,o.S(a.hero);return v.push(i,m)end
local function da(aI,bX)local f=cR(a.person,aI,bX);return{m=a.dollars(f),v=f}end
function E.meet()local ae={'fo_till','fo_cards','fo_court'}if a.Jobs.current and(a.Jobs.current.weeksWorked or 0)>=6 then ae[#ae+1]='fo_post';ae[#ae+1]='fo_post'end
if bi()then ae[#ae+1]='fo_shop';ae[#ae+1]='fo_shop'end
if a.Family and a.Family.p and a.Family.p.st>=1 then ae[#ae+1]='fo_love'end
local f,q=cv()if v.push(ae[t(#ae)],{n=f,f=q,c=o.S(a.hero)})then E.next=u()+260+t(200)end
end
function E.options()
local k,l,ae=r(),a.person,{'fo_rumor'}local function aw(i,f)if i~=k.last then for K=1,f or 1 do ae[#ae+1]=i end end end
local Q,q,bC=a.Jobs.current,bi(),a.Items.ownedHome[o.S(a.hero)or 0]if Z.mayorCid>0 then aw('fo_audit',3)end
if Q and Z.mayorCid==0 then aw('fo_boss')end
if k.p=='law'then aw('fo_fine',2);if k.r>=2 then aw('fo_search',3)end
elseif k.p=='trade'then if q then if a.Biz.retail(q)then aw('fo_price',3)end;aw('fo_master',2)elseif Q and k.r>=3 then aw('fo_owner',3)end
elseif k.p=='power'then if q or bC then aw('fo_permit',3)end
else aw('fo_night',3);if(q or bC)and k.h>=55 then aw('fo_burn',2)end end
return ae
end
function E.act()local k,l=E.e,a.person
E.next=u()+280+t(220)-k.h
local co;for p,i in ipairs(a.Family and a.Family.kids or{})do if not k.kin and a.Family.kidAge(i)>=19 and not i.away then co=p end end
if co and t(3)==1 then k.kin=1;return av('fo_kin',{m=a.Family.kids[co].n,k=co})end
if k.h<=18 then return av('fo_peace')end
if k.r==4 and k.h>=60 and u()-k.b>=4000 and not k.fin then k.fin=1;k.used={};return av('fo_end')end
if k.weak then k.weak=nil;return av('fo_down',da(0.08,12))end
local ae,cz={},k.used or{};k.used=cz
for K,i in ipairs(E.options())do if(cz[i]or 0)<3 then ae[#ae+1]=i end end
if not ae[1]then k.used={};E.next=u()+700+t(400);return av(k.h>=50 and'fo_end'or'fo_peace')end
local i=ae[t(#ae)]cz[i]=(cz[i]or 0)+1;k.last=i;dc(G(v.defs[i].t))
local x=(i=='fo_fine'or i=='fo_permit')and da(0.03,8)or i=='fo_master'and da(0.05,20)or nil
return av(i,x)end
local function au(l)local e=o.S(a.hero)if not l.alive or a.noEvents or not e or v.q[1]or(_.prisonDays or 0)>0 or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local k=E.e
if E.heir and u()>=E.heir[3]and not E.alive()then
local A=E.heir;E.heir=nil;local f,q=cv(A[1]:match('%S+$'),false)c7({n=f,f=q},A[2],45,'blood',nil,2);E.e.by=a.year-26
av('fo_news',{m=E.title()});return
end
if not k or k.st then
if k and(k.st=='peace'or k.st=='kin')and u()>=(E.ally or 0)and t(4)==1 then E.ally=u()+700+t(500);av('fo_ally');return end
if u()>=E.next and ai.age(l)>=18 and ai.age(l)<68 then E.meet()end
return
end
if(k.away or 0)>u()or(k.quiet or 0)>u()then return end
local w=a.Mayor and a.Mayor.camp
if w and w.cid==e and k.p=='power'and k.voted~=w.day then k.voted=w.day;av('fo_vote');return end
if k.news then k.news=nil;if av('fo_news',{m=E.title()})then return end end
if u()>=E.next and o.C(a.hero)==(o.Cities()[k.c]or{}).country then E.act()end
end
local function gY()local k=E.e
if not k or k.st=='dead'or k.st=='shot'then return end
local m=E.age(k)if m>58 and t(100)<=(m-57)*1.3 then local fK=not k.st;E.gone('dead');a.Past.add(b(false,'The old enemy has died: ')..k.n..'.',true);if fK then av('fo_dead',{m=E.title(k)})end;return end
if k.st or(k.away or 0)>u()then return end
if k.r<4 and t(100)<=30 then k.r=k.r+1;if k.r>(k.top or 1)then k.top=k.r;k.news=1 end;a.log(b(false,'Enemy'),k.n..b(false,': now ')..E.title(k)..'.');dc(b(false,'A new post: ')..E.title(k))
elseif t(100)<=12 then k.weak=1;k.r=s(1,k.r-1)end
k.h=s(0,k.h-1)end
local c8=_.mercy
function _.mercy(S)local f,aX=c8(S);local k=E.e
if k and k.p=='law'and k.r>=3 and k.st~='dead'and k.st~='shot'and(o.Cities()[k.c]or{}).country==S.country then f=k.st and f+12 or(k.away or 0)<=u()and y(f*0.6)or f end
return f,aX
end
local function a7()return s(12,y(a.person.cash*0.02))*r().r end
E.DO={{{false,'Invite to a talk'},function(k)return H(38+a.person.stats[5]*5-N(k.h/2),5,90)end,nil,function(l,k,aa)return aa and b(false,'You talked until closing time. Nobody shouted.')..' '..a_(-16)or b(false,'The first ten minutes went well.')..' '..a_(5)end},
{{false,'Dig for dirt'},function()return H(40+a.person.stats[4]*5,20,92)end,a7,function(l,k,aa)local f=aa and 18+t(14)or 4;k.d=F(100,k.d+f);return(aa and b(false,'A person with a memory and an account book was found.')or b(false,'Nothing but gossip.'))..b(false,' Dirt +')..f..'.'end},
{{false,'Give the dirt to the papers'},function()return 100 end,nil,function(l,k)k.d=k.d-40;k.r=s(1,k.r-1);bR(4);return b(false,'The whole town read it aloud. Your enemy lost the post.')..' '..a_(14)end,40},
{{false,'Show the dirt and demand quiet'},function(k)return H(50+k.d/3,20,90)end,nil,function(l,k,aa)if aa then k.quiet=u()+730;return b(false,'You will be left alone for two years.')end;k.d=k.d-20;return b(false,'The folder was torn from your hands.')..' '..a_(10)end,40},
{{false,'Take the folder to the prosecutor'},function(k)return H(30+N(k.d/2),20,85)end,nil,function(l,k,aa)k.d=0;if aa then k.away=u()+1095;k.r=s(1,k.r-2);a.Past.add(b(false,'The enemy got three years: ')..k.n..'.',true);return b(false,'Three years in prison, to come out angrier.')..' '..a_(20)end;return b(false,'The folder was lost between two desks.')..' '..a_(15)end,80},
{{false,'Hire some thugs'},function(k)return H((aE.sneak(52))-k.r*4,10,85)end,a7,function(l,k,aa)if aa then k.r=s(1,k.r-1);return b(false,'Windows, teeth and reputation. Repairs will take long.')..' '..a_(20)end;_.openCase(o.S(a.hero)or 1,b(false,'Threats and extortion'),80,60,7);return b(false,'The thugs gave your name before they were asked. There will be a trial.')..' '..a_(12)end},
}function E.ready()return E.alive()and u()-(r().did or-99)>=28 end
function E.doit(...)return(c.F[7088]or c.cold(7088,function()return c,E,b,G,a,o,t,aF,dc,u end))(...)end
local function bE(k)return k.st=='dead'and b(false,'in the grave')or k.st=='shot'and b(false,'stayed on the bridge')or k.st=='kin'and b(false,'a relative now')or k.st and b(false,'a friend now')
or(k.away or 0)>u()and b(false,'in prison')or(k.quiet or 0)>u()and b(false,'lying low')or k.h>=75 and b(false,'hates you')or k.h>=45 and b(false,'has not forgiven')or k.h>=20 and b(false,'looks askance')or b(false,'has almost cooled')end
local function ap(...)return(c.F[7089]or c.cold(7089,function()return E,b,v,G,a,e3,fh,N,s,bE,u,y end))(...)end
c.reg('foe',{reset=function()E.e,E.next,E.heir,E.ally,E.say=nil,90+t(160),nil,nil,nil end,week_end=au,year_end=gY,extra=function()return{e=E.e,n=E.next,h=E.heir,a=E.ally}end,
setExtra=function(x)E.e,E.next,E.heir,E.ally,E.say=x.e,x.n or u()+120,x.h,x.a,nil;if E.e then E.e.hist=E.e.hist or{}end end,deal_cards=function(am)local k=E.e;if k then am[#am+1]={b(false,'Enemy: ')..k.n..' · '..bE(k),function()E.say=nil;a.screen='foe'end}end end,
screens={foe=ap},})
end
do
local a=c.V
local N,F,s,y,H=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local o,_,v,Z,ai,aB=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know
local t=v.dice
local function u()return a.elapsed or 0 end
local W={due={},next=150,sown={},n=0};a.Echo=W
local function aG(p,a6)return t(100)<=H(a6+((a.person.stats or{})[p]or 5)*6,8,92)end
local function aF(l,f)if l.cash<f then a.err=b(false,'Not enough money: ')..a.dollars(f);return true end end
local function aI(l,de,bX)return s(bX,F(y(l.cash*de),60000))end
local function fP(l,f)l.cash=l.cash+f;return a.dollars(f)end
local function bR(f)local w=o.S(a.hero);if w then Z.addFame(w,f)end end
local function go(i)local Q=a.Jobs.current;if not Q then return''end
Q.basePay=s(4,y((Q.basePay or Q.weeklyPay)*i));Q.weeklyPay=s(4,a.Jobs.effectivePay(a.person,Q.basePay,Q.craftId or 3))return b(false,'Your pay is now ')..a.dollars(Q.weeklyPay)..b(false,' a week.')end
local function gd(m,bo,bh,dk)aB.addContact(m.n,b(bo,bh),o.S(a.hero)or 1,dk or 40);return m.n..b(false,' is now among your contacts.')end
local function fi(bo,bh,c0,bQ,ck)_.openCase(o.S(a.hero)or 1,b(bo,bh),c0,bQ,ck or 14);return b(false,'There will be a trial.')end
local dn={b_river1={'ec_doctor',13,20,false},b_river2={'ec_doctor',14,22,false},b_river3={'ec_bank',10,18,false},
job_new1={'ec_pupil',5,11,false,job=true},job_new2={'ec_drill',5,11,false,job=true},m_bribe1={'ec_bridge',4,10},m_evict3={'ec_geranium',8,18},m_evict2={'ec_pot',3,9},m_evict1={'ec_pot',3,9},road_child1={'ec_driver',14,22,false},road_child2={'ec_driver',14,22,false},
d_wallet1={'ec_will',6,16},d_wallet2={'ec_pigeon',5,14},ring_fix1={'ec_film',5,12,false},st_kid1={'ec_school',12,20,false},st_kid2={'ec_boss',8,15,false},road_case1={'ec_violin',8,18,false},d_old1={'ec_books',3,10},d_strike1={'ec_union',6,14},d_invent2={'ec_method',7,15},g_land1={'ec_bench',5,14},
g_folder1={'ec_grid',5,10,false},d_dunce1={'ec_dunce',12,22,false},d_night1={'ec_born',16,24},d_case1={'ec_honest',6,14},sd_share1={'ec_fair',7,16},sd_share2={'ec_judge',7,16},sd_key1={'ec_key',5,12},sd_key2={'ec_keybad',5,12},sd_exam1={'ec_prof',9,17},sd_exam2={'ec_noexam',9,17},
}W.BACK=dn
function W.remember(X,ax,q)local C=dn[X]if not C or#W.due>=24 then return false end
for K,k in ipairs(W.due)do if k.k==C[1]then return false end end
if W.sown[C[1]]then return false end
if C[4]~=nil then q=C[4]end
if not ax or q==nil or C[4]~=nil then ax,q=a.Foe.somebody(nil,q)end
local I=C[2]+t(C[3]-C[2]+1)-1
W.due[#W.due+1]={k=C[1],d=u()+I*365+t(300),y=a.year,n=ax,f=q and true or false,j=C.job and 1 or nil}return true
end
local fl=v.choose
function v.choose(p)local k=v.q[1]local aa=fl(p)if aa and k then
k.i=p;W.remember(k.k..p,type(k.a.n)=='string'and k.a.n~=''and k.a.f~=nil and k.a.n or nil,k.a.f)
if a.Habit then a.Habit.scene(k,p)end
end
return aa
end
v.later('sd_share sd_key sd_exam ec_doctor ec_bank ec_pupil ec_drill ec_bridge ec_geranium ec_pot ec_driver ec_will ec_pigeon ec_film ec_school ec_boss ec_violin ec_books ec_union ec_method ec_bench ec_grid ec_dunce ec_born ec_honest ec_fair ec_judge ec_key ec_keybad ec_prof ec_noexam ec_theft ec_ledger',130,function()return W,ai,b,_,v,a,fi,t,bR,fP,s,F,aF,gd,go,y,aI,aG end)local e_={{'sd_share',20,45},{'sd_key',20,60},{'sd_exam',24,60}}local function au(l)local e=o.S(a.hero)if not l.alive or a.noEvents or not e or v.q[1]or(_.prisonDays or 0)>0 or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local w=a.Mayor and a.Mayor.camp
if w and W.voted~=w.day then
W.voted=w.day
local r=a.Street and a.Street.get and a.Street.get()local ae={}if(a.Mayor.took or 0)>0 then ae[#ae+1]='ec_ledger'end
if r and(r.rep or 0)>=6 or l.traits and l.traits.record then ae[#ae+1]='ec_theft'end
if ae[1]then local f,q=a.Foe.somebody();if v.push(ae[t(#ae)],{n=f,f=q,c=e})then return end end
end
for p,k in ipairs(W.due)do
if u()>=k.d then
if k.j and not a.Jobs.current then k.d=u()+180;k.w=(k.w or 0)+1;if k.w>12 then table.remove(W.due,p)end;return end
W.f=k.f
if v.push(k.k,{n=k.n,f=k.f,c=e,m=tostring(k.y)})then
table.remove(W.due,p);W.sown[k.k]=1;W.n=W.n+1
a.Past.add(v.say(v.defs[k.k].t,{})..b(false,': back came the year ')..k.y..b(false,'.'),true)end
return
end
end
if W.doc and u()>=(W.docDay or 0)then
W.docDay=u()+365
if l.health<85 or(l.illness or 0)>0 then l.illness=0;ai.heal(l,20);a.log(b(false,'Health'),W.doc..b(false,' called you in, examined and cured you. Free of charge.'))end
end
if u()>=W.next then
W.next=u()+260+t(300)local dL,ae=ai.age(l),{}for K,g in ipairs(e_)do if not W.sown[g[1]]and dL>=g[2]and dL<=g[3]then ae[#ae+1]=g[1]end end
local i=ae[1]and ae[t(#ae)]if i then local f,q=a.Foe.somebody();if v.push(i,{n=f,f=q,c=e})then W.sown[i]=1 end end
end
end
c.reg('echo',{reset=function()W.due,W.next,W.sown,W.n,W.doc,W.docDay,W.voted={},80+t(200),{},0,nil,nil,nil end,week_end=au,extra=function()return{d=W.due,n=W.next,s=W.sown,k=W.n,o=W.doc,p=W.docDay,v=W.voted}end,setExtra=function(x)W.due,W.next,W.sown,W.n,W.doc,W.docDay,W.voted=x.d or{},x.n or u()+100,x.s or{},x.k or 0,x.o,x.p,x.v end,
})
end
do
local a=c.V
local F,s,y,H=c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local o,v,ai,bc=a.World,a.Scene,a.Hero,a.Jobs
local t=v.dice
local function G(L)return b(L[1],L[2])end
local function u()return a.elapsed or 0 end
local M={on={},seen={},no={},lines={}};a.Habit=M
local e2=3
local be={newyear=3,thaw=3,labour=3,fires=3,fair=3,memory=3,kin_help=3,kin_parcel=3,job_boss=3,job_new=3,job_idea=3,job_feast=3,quarrel=3,peace=3,leak=2,mice=2,orchard=3,lodger=2,guests=3,k_letter=3,partner_day=3,hand_call=3,hand_thanks=3,trip_offer=2,trip_end=2,
wall=2,care_2=3,care_3=3,care_4=3,d_press=3,d_plan=3,d_hail=3,d_cow=3,d_case=3,d_mother=3,g_permit=3}for i=2,13 do be['fc_'..i]=2 end
for K,i in ipairs(v.names())do if i:match('^q_')or i:match('^d_')then be[i]=be[i]or 2 end end
M.ROUTINE=be
local e5={strike=1,epidemic=1,harvest=1,building=1,fair=1,flood=1,crisis=1,boom=1}local function X(k)return k.k=='trip_offer'and'trip_offer:'..k.a.k or k.k=='trip_end'and'trip_end:'..(k.a.g or 1)or k.k end
local function as(g)M.lines[#M.lines+1]={u(),g};if#M.lines>8 then table.remove(M.lines,1)end end
local function bz(g)return(g:gsub(' · .*$',''))end
function M.did(i,p,at,bl,gK)if M.off or M.no[i]or M.on[i]then return false end
local g=M.seen[i]if g and g[1]==p then g[2]=g[2]+1 else g={p,1};M.seen[i]=g end
if g[2]<(gK or e2)then return false end
M.on[i]={p,at,bz(bl)};M.seen[i]=nil;a.dirty=true
return true
end
local dE={false,'From now on this settles itself, in one line of the weekly report. To cancel: Affairs, Habits.'}local function et(k,p)return be[k.k]and not(k.k=='hand_call'and p==1)and not(k.k:match('^care_')and p==#v.options(k))end
function M.scene(k,p)if M.busy or not et(k,p)then return end
local j=v.options(k)[p]if M.did(X(k),p,v.say(v.defs[k.k].t,k.a),j and v.say(j[1],k.a)or'',be[k.k])then k.r=k.r..'\n'..G(dE)end
end
function M.button(k,I)if M.off or not k.i or not et(k,k.i)or M.on[X(k)]then return end
local i,g=X(k),v.options(k)[k.i]if not g then return end
a.btn(8,F(I,640),464,54,b(false,'Always decide this way, do not ask'),function()c.tx(function()M.no[i]=nil;M.on[i]={k.i,v.say(v.defs[k.k].t,k.a),bz(v.say(g[1],k.a))};M.seen[i]=nil;k.r=k.r..'\n'..G(dE);return true end)
end)end
function M.trip(...)return(c.F[7090]or c.cold(7090,function()return ai,bc,b,a,o,H,t,s,y end))(...)end
local av=v.push
local function gy(...)return(c.F[7091]or c.cold(7091,function()return M,v,a,as end))(...)end
function v.push(i,m)local A=not M.off and be[i]and M.on[X({k=i,a=m or{}})]if not A or M.busy then return av(i,m)end
local f=#v.q
if not av(i,m)then return false end
local k=v.q[f+1]if not k then return true end
if i=='trip_offer'and A[1]<=2 then local g=M.trip(k.a,A[1]==2);if g then table.remove(v.q,f+1);as(g);a.log(b(false,'Business trip'),g)end
else table.remove(v.q,f+1);if not gy(k,A)then table.insert(v.q,f+1,k)end end
return true
end
local gA=bc.workShift
function bc.workShift(gI)local m,C=gA(gI)local af=bc.pendingEvent
if af then
af.key='shift:'..(bc.lastEventIdx or 0)local A=not M.off and M.on[af.key];local j=A and af.opts[A[1]]if j then
local cZ=a.err
if j[2]then j[2]()end
bc.pendingEvent=nil;a.err=cZ;as(af.title..': '..a.lower(A[3]))end
end
return m,C
end
local gt=a.Week.resolveShiftChoice
function a.Week.resolveShiftChoice(bj)local af=bc.pendingEvent
if af and af.key then for p,j in ipairs(af.opts)do if j[2]==bj and bj then
if M.did(af.key,p,af.title,j[1]:gsub(' %(.*$',''))then as(af.title..b(false,': settles itself from now on'))end
end end end
return gt(bj)end
local gB=a.Events.spawn
function a.Events.spawn(aJ,e)local af=gB(aJ,e)local A=not M.off and M.on['world:'..aJ]
if A and a.Events.pending==af and af then
local i=a.Events.KINDS[aJ];local j=i.o[A[1]];local cZ=a.err
if j and j[2]and j[2](a.person,{cid=af.cid or af.seen or o.S(a.hero)or 1,left=af.left})==false then j=i.o[#i.o];if j[2]then j=nil end;A={0,'',j and G(j[1])or''}elseif j then j={j[1]}end
if j and(not j[2]or j[2](a.person,{cid=af.cid or af.seen or o.S(a.hero)or 1,left=af.left})~=false)then a.Events.pending=nil;as(G(i.t)..': '..a.lower(A[3]))end
a.err=cZ
end
return af
end
function M.world(aJ,p)if not e5[aJ]then return end
local i=a.Events.KINDS[aJ]
if M.did('world:'..aJ,p,G(i.t),(G(i.o[p][1]):gsub(' %(.*$','')))then as(G(i.t)..b(false,': settles itself from now on'))end
end
function M.friend(er,p,bl)local g=b(false,'A friend asks')..': '..G(a.Social.ASKS[er])
if M.did('friend:'..er,p,g,(bl:gsub(' %(.*$',''):gsub(' %-%$.*$','')))then as(g..b(false,': settles itself from now on'))end
end
function M.settleFriend()local n=a.Social.pendingReq;local A=not M.off and n and M.on['friend:'..n.tpl]
if not A then return false end
local ax=n.name
if not a.Social.settle(A[1])then return false end
a.screen=a.screen=='friend_req'and'place'or a.screen
as(ax..', '..G(a.Social.ASKS[n.tpl])..': '..a.lower(A[3]));return true
end
function M.line()local g={}for K,x in ipairs(M.lines)do if u()-x[1]<=8 then g[#g+1]=x[2]end end
M.lines={}return g[1]and b(false,'As usual. ')..table.concat(g,'; ')..'.'or nil
end
local function aq()local aA={};for i,A in pairs(M.on)do aA[#aA+1]={i,A}end;table.sort(aA,function(m,C)return m[1]<C[1]end);return aA end
local function ap(...)return(c.F[7092]or c.cold(7092,function()return c,M,b,a,aq end))(...)end
c.reg('habit',{reset=function()M.on,M.seen,M.no,M.lines,M.busy,M.off={},{},{},{},nil,nil end,extra=function()return{o=M.on,s=M.seen,n=M.no,x=M.off and 1 or nil}end,setExtra=function(x)M.on,M.seen,M.no,M.lines=x.o or{},x.s or{},x.n or{},{};M.off=x.x==1 or nil end,
deal_cards=function(am)local f=#aq();if f>0 or M.off then am[#am+1]={M.off and b(false,'Habits are off')or b(false,'Habits: settled for you · ')..f,a.go('habits')}end end,screens={habits=ap},})
end
do
local a=c.V
local N,F,s,y,H=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local o,_,v,Z,ai,aB=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know
local t=v.dice
local function G(L)return b(L[1],L[2])end
local function u()return a.elapsed or 0 end
local z={past={}};a.Dream=z
local function r()return z.s end
function z.on()local g=z.s;return g and not g.st and g or nil end
local function aK(l)local C=0;for K,L in pairs(l.crafts or{})do C=s(C,L)end;return C end
local function ge()local f=0;for K,w in ipairs(aB.contacts)do if(w.trust or 0)>=35 then f=f+1 end end;return f end
function z.towns()local f=0;for K,B in ipairs(o.Cities())do if not B.ghost then f=f+1 end end;return f end
local eC={fund=function(g,f)return b(false,'Saved for the dream'),g.fund,f,true end,fame=function(g,f)return b(false,'Fame in ')..o.title(o.Cities()[g.home]),s(0,Z.getFame(g.home)),f end,
pals=function(K,f)return b(false,'Contacts with trust 35+'),ge(),f end,craft=function(K,f)return b(false,'Your best craft'),aK(a.person),f end,fight=function(K,f)return b(false,'Fighting skill'),ai.craftLevel(a.person,24),f end,
wins=function(K,f)return b(false,'Wins in the ring'),a.Ring.get().w,f end,seen=function(K,f)return b(false,'Settlements seen'),#aB.visitedCityIds(),F(f,s(2,N(z.towns()*f/18)))end,here=function(g)return b(false,'Be in ')..o.title(o.Cities()[g.c]),o.S(a.hero)==g.c and 1 or 0,1 end,
home=function(g)return b(false,'Be in ')..o.title(o.Cities()[g.home]),o.S(a.hero)==g.home and 1 or 0,1 end,fit=function(K,f)return b(false,'Health'),y(a.person.health),f end,days=function(g,f)return b(false,'Days gone by'),F(f,u()-g.since),f end,
}local b6={{id='th',t={false,'A theatre of my own'},x={false,'Two hundred seats, a red curtain and a town that is no longer bored. It takes money, people and a name.'},cost=2500,
w={false,'Rehearse with the company'},b={{false,'Play right in the square'},5},ch={{{false,'A barn with a curtain'},{false,'The company rehearses in a barn. {n} plays the king, the goat and the weather.'},{{'pals',3},{'fund',80}}},
{{false,'Permission'},{false,'The town hall asks why a town needs a theatre when it has a bath house. People must know you.'},{{'fame',25},{'fund',220}}},{{false,'Walls'},{false,'The foundation is laid. Now every week eats bricks and money.'},{{'fund',1600}}},
{{false,'Opening night'},{false,'The hall is ready, the tickets are printed. For three days {n} has failed to remember the name of the hero {he|she} plays.'},{{'fund',600},{'home',1}}}}},
{id='br',t={false,'Find my brother'},x={false,'You were parted at a station when you were seven. You have half a photograph and a name. It takes travel and patience.'},cost=190,
w={false,'Write to archives and orphanages'},b={{false,'Ask around at stations'},5},ch={{{false,'Half a photograph'},{false,'There is a photographer\'s stamp on the back. The town can be read, the year cannot. Your brother\'s name is {n}.'},{{'here',1}}},
{{false,'The orphanage book'},{false,'A page is torn out of the orphanage book. The watchman remembers where the boys were taken.'},{{'fund',40},{'here',1}}},{{false,'Another surname'},{false,'Your brother was adopted and renamed. You are now looking not for a name but for a scar over an eyebrow.'},{{'pals',4},{'fund',60}}},
{{false,'The last address'},{false,'You have a street and a house. For three weeks you have not dared to buy the ticket.'},{{'fund',90},{'here',1}}}}},{id='ch',t={false,'Become champion'},x={false,'The belt you saw in a window as a child. The body will not wait: after forty-two it is too late.'},cost=330,last=42,
w={false,'Run in the mornings and hit the bag'},b={{false,'Spar with someone stronger'},2},ch={{{false,'A cellar with a bag'},{false,'The coach is called {n}. {He|She} looked at your hands and sighed.'},{{'fight',25},{'fund',20}}},
{{false,'First wins'},{false,'Your name is at the bottom of the posters, in small print. It should be at the top.'},{{'wins',5},{'fight',40}}},{{false,'The big hall'},{false,'A man in an expensive coat has come for you. The opponents are real now.'},{{'wins',14},{'fund',110}}},
{{false,'The belt'},{false,'The fight is set. Twelve rounds, a full house and the belt in a glass case.'},{{'fight',60},{'fit',70},{'fund',200}}}}},{id='ho',t={false,'Win back grandfather\'s house'},x={false,'The house with a turret was taken for a debt that never existed. It takes papers, money and stubbornness.'},cost=1350,
w={false,'Dig through old papers'},b={{false,'Go to the owner and ask outright'},5},ch={{{false,'A key without a door'},{false,'You have your grandfather\'s key. The lock was changed; the owner is called {n}.'},{{'fund',50},{'home',1}}},
{{false,'The receipt'},{false,'The debt was paid. Two people remember it, and neither likes courts.'},{{'pals',4},{'fund',150}}},{{false,'The buyout'},{false,'{n} agrees to sell, at a price as if the turret were gold.'},{{'fund',900}}},
{{false,'Roof and stove'},{false,'The house is yours, and it leaks. The pigeons refuse to leave.'},{{'fund',250},{'home',1}}}}},{id='ex',t={false,'A name on the map'},x={false,'There is a blank spot on the map. A mountain stands there that nobody has reached. It takes legs, health and equipment.'},cost=1250,
w={false,'Study maps and walk in the hills'},b={{false,'A winter march travelling light'},2},ch={{{false,'A blank spot'},{false,'The guide is called {n}. {He|She} has been there and speaks of it unwillingly.'},{{'seen',5},{'fund',60}}},
{{false,'Equipment'},{false,'Tents, ropes, rusks and two violins. Nobody admits to the second violin.'},{{'fund',390},{'fit',60}}},{{false,'The first attempt'},{false,'The weather will stop you, everybody knows that. The point is to see where.'},{{'seen',12},{'craft',35}}},
{{false,'The summit'},{false,'Six hundred metres are left that are on no map.'},{{'fund',800},{'fit',75}}}}},{id='fo',t={false,'Plant a forest'},x={false,'Outside the town lies a waste where nothing has grown for forty years. It takes hardly any money, but it takes years.'},cost=90,
w={false,'Plant and water'},b={{false,'Call the whole town to plant'},5},ch={{{false,'A hundred saplings'},{false,'The forester, {n}, gave you saplings and advice: "Do not talk to them in front of goats."'},{{'fund',10},{'home',1}}},
{{false,'The first winter'},{false,'Half of them froze. The other half pretend to have frozen.'},{{'days',300},{'fund',30}}},{{false,'Taller than a man'},{false,'The first woodpecker came. It inspected the work, knocked and stayed.'},{{'days',900},{'pals',3}}},
{{false,'Shade'},{false,'People walk in the forest and call it "ours". At the edge stands a peg with a plot number.'},{{'fame',15},{'days',900},{'fund',50}}}}},}z.LIST=b6
local function aL(g)g=g or r();return g and b6[g.k]end
function z.title(g)local J=aL(g);return J and G(J.t)end
function z.conds()local g,aA,ak=z.on(),{},true
if not g then return aA,false end
for K,w in ipairs(aL(g).ch[g.ch][3])do local al,m,C,ac=eC[w[1]](g,w[2]);aA[#aA+1]={al,m,C,ac};if m<C then ak=false end end
return aA,ak
end
local function fO(l,k,m)local g=r();local aA=''if k.fund then g.fund=s(0,g.fund+k.fund);aA=aA..(k.fund>0 and'+'or'-')..a.dollars(math.abs(k.fund))..b(false,' in the dream fund. ')end
if k.cut then g.cut=k.cut end
local n={};for i,L in pairs(k)do if i~='fund'and i~='cut'then n[i]=L end end
return aA..v.fx(l,n,m)end
local eg
local function es(X,B,x,bY)local j={}for p,h in ipairs(bY)do
local n=h[2]j[p]={h[1],function(l,m)local g=r();if not g then return''end
local aa=n[1]==0 or t(100)<=H(n[2]+(l.stats[n[1]]or 5)*6,8,92)g.q=H(g.q+(aa and n[3]or n[4]),0,100)
local gw=v.say((aa or not h[4])and h[3]or h[4],m)local k=aa and n[5]or n[6]return gw..(k and' '..fO(l,k,m)or'')..' '..eg()end}end
v.add({[X]={must=true,t=B,x=x,o=j}})end
v.later('dr_th1:? dr_th2:? dr_th3:? dr_th4:? dr_br1:? dr_br2:? dr_br3:? dr_br4:? dr_ch1:? dr_ch2:? dr_ch3:? dr_ch4:? dr_ho1:? dr_ho2:?',201,function()return es end)
v.later('dr_ho3:? dr_ho4:? dr_ex1:? dr_ex2:? dr_ex3:? dr_ex4:? dr_fo1:? dr_fo2:? dr_fo3:? dr_fo4:?',202,function()return es end)local dt={
th={{false,'The theatre went under in a season. The building is a salt store now. But the watchman recites monologues in the evenings, and the acoustics are good.'},{false,'The theatre plays on Saturdays. The house is half full, always with the same people, and they know all the parts.'},{false,'There were seven curtain calls. At the eighth the audience climbed onto the stage. The theatre took your name before you could refuse.'}},
br={{false,'Your brother listened, gave the photograph back and shut the gate. A year later a card came with no words, only a wooden horse.'},{false,'You write to each other once a month. You are learning to be family slowly, like a foreign language.'},{false,'He said, "You missed the train," and you both laughed, and then you did not. Now there are not enough chairs at holidays.'}},
ch={{false,'The belt stayed in its case. You took from the ring a broken nose and the habit of rising at six.'},{false,'The judges argued for an hour and called it a draw. You held the belt; it is heavier than it looks.'},{false,'The belt is yours. Your photograph is in that very window now, and a boy stands before it.'}},
ho={{false,'The turret came down in the first autumn. You live in what is left, and the key fits nothing.'},{false,'The house stands. You live in two rooms in winter and in all of them in summer, and the pigeons pay in music.'},{false,'A lamp burns in the turret window, and old people greet the house. The key fits the door again: you had the lock made for it.'}},
ex={{false,'The mountain was named, not by you and not for you: you fell short, and the next one got there in your footsteps.'},{false,'A brook with your name appeared on the map. It is small, but it flows into a real river.'},{false,'On the new maps the mountain bears your name. Schoolchildren misspell it, and that is what fame is.'}},
fo={{false,'The warehouse was built. One tree was left at the gate, and the lorries go round it without knowing why.'},{false,'It is a small forest, ten minutes to walk through. Everybody takes an hour.'},{false,'The forest was put on the map. There is a bench at its edge with no inscription: everybody knows whose it is.'}},
}local dr={{false,'Not as it was dreamed'},{false,'Almost as it was dreamed'},{false,'The dream came true'}}for aD,k in pairs(dt)do for ag=1,3 do
v.add({['dr_'..aD..'_'..ag]={must=true,quiet=true,t=dr[ag],x=k[ag],o=ag==1 and{
{{false,'It was worth trying all the same'},{stress=-10,mood=4},{false,'You said it aloud, and it began to sound true.'}},{{false,'Dream of nothing more'},{mood=-15,stress=-15},{false,'That night you dreamed that it was not so.'}}}or{
{{false,'Celebrate with everybody'},{mood=20,stress=-20,trust=8,satiety=20},{false,'They left towards morning. You stayed and looked for a long time.'}},{{false,'Be alone with it'},{mood=14,stress=-30},{false,'Quiet. So that is how it sounds.'}}}}})
end end
function z.another()if z.s and z.s.st and u()-(z.s.end_ or 0)>=365 then z.past[#z.past+1]={z.s.k,z.s.st};z.s=nil;return true end end
local function dZ(...)return(c.F[7093]or c.cold(7093,function()return z,aB,b,Z,r,v,a,aL,u end))(...)end
function eg()local g=r()local gc=g.need or 0
g.fund=s(0,g.fund-gc);g.need=nil
if g.ch>=4 then dZ();return b(false,'The last chapter is closed.')end
g.ch,g.pr,g.rest,g.since=g.ch+1,0,u()+(aL(g).last and 200+t(250)or 450+t(600)),u()
if aL(g).id=='br'then g.c=z.far(g.c)end
return b(false,'The chapter is closed. Next: "')..G(aL(g).ch[g.ch][1])..b(false,'".')end
function z.far(c2)local aq,gG={},o.Cities()[c2]for e,B in ipairs(o.Cities())do if e~=c2 and not B.ghost and B.country==gG.country then aq[#aq+1]=e end end
return aq[1]and aq[t(#aq)]or c2
end
function z.start(i)local bC=o.S(a.hero)or a.person.home
local f,q=a.Foe.somebody(nil,(i~=2)and t(2)==1);if i==2 then f=f:match('^%S+')end
z.s={k=i,ch=1,pr=0,fund=0,q=50,n=f,f=q and true or false,home=bC,c=bC,since=u(),rest=0,did=-99}
if i==2 then z.s.c=z.far(bC)end
z.say=nil
a.Past.add(b(false,'A dream was born: ')..z.title()..'.',true)a.log(b(false,'The dream'),z.title()..'.')end
function z.work(...)return(c.F[7094]or c.cold(7094,function()return c,z,b,a,aL,t,s,F,u end))(...)end
function z.odds()local J=aL();return H(28+(a.person.stats[J.b[2]]or 5)*6,10,90)end
function z.save(f)local g,l=z.on(),a.person
f=F(f,l.cash);if not g or f<=0 then return false end
return c.tx(function()l.cash=l.cash-f;g.fund=g.fund+f;return true end)
end
function z.drop()local g,l=z.on(),a.person;if not g then return end
c.tx(function()l.cash=l.cash+g.fund;g.fund=0;l.mood=s(0,(l.mood or 60)-10);a.Past.add(b(false,'A dream was given up: ')..z.title()..'.',true);z.s=nil;z.free=u()+365;return true end)
a.screen='deals'end
v.later('dr_ask dr_dust:must',203,function()return z,b,v,a,s,F,u end)local function au(l)local g=z.on()
if not l.alive then return end
if z.s and(z.s.st or 0)>1 then l.stress=s(0,(l.stress or 0)-(z.s.st==3 and 3 or 1))end
if(_.prisonDays or 0)>0 then return end
if not g then
if not z.s and not z.asked and not a.noEvents and ai.age(l)>=17 and u()>=60 and not v.q[1]and o.S(a.hero)then z.asked=1;v.push('dr_ask',{})end
return
end
if g.auto and l.energy>=40 then z.work(1,true)end
if v.q[1]or not o.S(a.hero)or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local d9=aL(g).last
if d9 and ai.age(l)>d9 then g.q=s(0,g.q-40);g.ch=4;a.log(b(false,'The dream'),b(false,'The time has passed.'));dZ();return end
if u()-g.since>1825+(g.ch==1 and 365 or 0)then v.push('dr_dust',{m=z.title()});return end
if g.pr>=100 and u()>=g.rest then z.ripe()end
end
function z.ripe()local g=z.on();if not g or g.pr<100 then return false end
local K,ak=z.conds();if not ak then return false end
local f=0;for K,w in ipairs(aL(g).ch[g.ch][3])do if w[1]=='fund'then f=w[2]end end
g.need=f
return v.push('dr_'..aL(g).id..g.ch,{n=g.n,f=g.f,c=aL(g).id=='br'and g.c or g.home})end
function z.heir()if z.s and(z.s.st or z.s.k==2)then z.s=nil;z.asked=nil end;z.past,z.free={},nil;if z.s then z.s.did=-99;z.s.since=u()end end
local function a3(...)return(c.F[7095]or c.cold(7095,function()return c,z,b6,ai,b,G,a,u end))(...)end
local function ap(...)return(c.F[7096]or c.cold(7096,function()return c,z,dr,dt,b,v,G,a,o,aL,N,s,u,a3 end))(...)end
c.reg('dream',{reset=function()z.s,z.asked,z.free,z.say,z.past=nil,nil,nil,nil,{}end,week_end=au,extra=function()return{s=z.s,a=z.asked,f=z.free,p=z.past}end,setExtra=function(x)z.s,z.asked,z.free,z.past,z.say=x.s,x.a,x.f,x.p or{},nil end,
deal_cards=function(am)local g=z.s
table.insert(am,F(#am+1,3),{g and b(false,'Dream: ')..z.title()..(g.st and''or b(false,' · chapter ')..g.ch)or b(false,'The big dream: choose'),function()z.say=nil;a.screen='dream'end})end,
screens={dream=ap},})local a1=a.Story.epitaphLine
function a.Story.epitaphLine()local m,g=a1(),z.s
for K,h in ipairs(z.past)do m=(m and m..' 'or'')..b(false,'The dream "')..G(b6[h[1]].t)..(h[2]==3 and b(false,'" came true.')or h[2]==2 and b(false,'" half came true.')or b(false,'" did not come true.'))end
if not g then return m end
local C=b(false,'The dream "')..z.title()..(g.st==3 and b(false,'" came true.')or g.st==2 and b(false,'" half came true.')or g.st and b(false,'" did not come true.')or b(false,'" stopped at chapter ')..g.ch..'.')
return m and m..' '..C or C
end
end
do
local a=c.V
local N,F,s,y,H=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local o,_,v,Z,aB,ay=a.World,a.EduLaw,a.Scene,a.Politics,a.Know,a.Biz
local t=v.dice
local function G(L)return b(L[1],L[2])end
local function u()return a.elapsed or 0 end
local d={r={}};a.Rival=d
local cf={{false,'keeps a promise'},{false,'a sly mind'},{false,'loves money'},{false,'looks for a fight'}}d.TEMPER=cf
function d.firm(aD)for K,q in ipairs(ay.firms)do if q.id==aD then return q end end end
function d.of(q)return q and d.r[q.id]end
function d.turn(q)return s(120,ay.weekNeed(q)*(q.sellPrice or 8))end
local function V(f)local g=f>=10000 and 500 or f>=1000 and 50 or f>=100 and 10 or 5;return s(5,y(f/g)*g)end
local function gl(q)return s(0,q.cash)+s(0,a.person.cash)end
local function aF(q,f)if gl(q)<f then a.err=b(false,'Not enough money: ')..a.dollars(f);return true end end
local function fL(q)return q and not q.illegal and(q.cond or 0)>0 and not q.conserved end
local function aP(p)return a.person.stats[p]or 5 end
local function aG(p,a6)return t(100)<=H(a6+aP(p)*6,8,92)end
local function aI(n,f)n.sh=H(n.sh+f,5,95);return b(false,' Your share ')..(f>0 and'+'or'')..f..'%.'end
local function di(n,f)n.s=H(n.s+f,5,95)end
local function cA(n)return n.s>=75 and b(false,'rich and calm')or n.s>=50 and b(false,'stands firm')or n.s>=28 and b(false,'counts every coin')or b(false,'barely holds on')end
d.word=cA
function d.make(q,cq)local k=a.Foe.e
local n
if k and k.p=='trade'and not k.st and not k.riv then
k.riv=q.id;n={n=k.n,f=k.f,t=4,s=60+t(15),foe=true}else local f,aV=a.Foe.somebody(nil,t(2)==1);n={n=f,f=aV and true or false,t=t(4),s=H(26+t(30)+(cq or 0)*8,20,85)}end
n.sh,n.l,n.d,n.old=50,u(),-99,cq or 0
d.r[q.id]=n
return n
end
function d.mult(q)local n=d.r[q.id]if not n then return 1,1 end
if n.m=='gone'then return 1,1.06 end
local x=n.sh
local fp=F(1.1,0.36+0.0106*x)local bZ=0.71+0.0033*x
if n.m=='war'then bZ=bZ*0.88 elseif n.m=='pact'then bZ=bZ*1.1 end
local i=q.fmt==1 and 0.5 or q.fmt==5 and 0.85 or 1
return 1-(1-fp)*i,1-(1-bZ)*i
end
function d.pull(q,n)local m=44+(54-n.s)*0.6+((q.cond or 5)-8)*3+(q.hasManager and({0,5,10})[q.mgrTier or 1]or 4)+(q.priceMode==1 and 14 or q.priceMode==3 and-14 or 0)if n.m=='war'then m=m+(n.mine and 20 or-14)end
if n.bw and n.bw>0 then m=m+(n.b or 0)end
return H(m,5,95)end
local function a2(q)return{n=d.r[q.id].n,f=d.r[q.id].f,c=q.cid,id=q.id,m=q.name}end
local function ff(m)local q=d.firm(m.id);return q,q and d.r[q.id]end
local function d0(q,n,gR)n.m,n.u='gone',u()+gR*7;n.sh=80;local k=a.Foe.e;if n.foe and k and not k.st then k.h=F(100,k.h+15);k.riv=nil end end
local function bG(X,B,x,bY,db)local j={}for p,h in ipairs(bY)do j[p]={h[1],function(l,m)local q,n=ff(m);if not q or not n then return b(false,'That business is no more.')end;local g=h[2](q,n,l,m);if g==false then return false end;return v.say(g,m)end}end
v.add({[X]={quiet=true,must=db,t=B,x=x,o=j}})end
local function r(bo,bh)return{bo,bh}end
local function ek(L,cw)return{L[1]..cw,L[2]..cw}end
v.later('rv_new:? rv_price:? rv_poach:? rv_pact:? rv_order:? rv_dirt:? rv_buy:? rv_fire:?',204,function()return ay,aB,b,_,d,Z,r,a,H,t,s,aF,u,bG,ek,aI,aP,di,V,aG end)
v.later('rv_fall:? rv_back:?',205,function()return ay,d,Z,r,a,t,d0,s,aF,u,bG,ek,y,aI,V end)
local function gq(...)return(c.F[7097]or c.cold(7097,function()return t,u end))(...)end
local function as(q,bo,bh)a.log(b(false,'The rival'),q.name..': '..v.say({bo,bh},a2(q)))end
local function au(l,ad)if not l.alive then return end
local bH=d.last and u()-d.last<28
for aD in pairs(d.r)do local q=d.firm(aD);if not q or(q.cond or 0)<=0 then if d.r[aD].foe and a.Foe.e then a.Foe.e.riv=nil end;d.r[aD]=nil end end
for K,q in ipairs(ay.firms)do if fL(q)then
local n=d.r[q.id]q.age=(q.age or 0)+1
if not n then
if q.age>=8 then d.make(q);if not bH and not v.q[1]and v.push('rv_new',a2(q))then d.last=u();bH=true end end
elseif n.m=='gone'then
if u()>=n.u then local f=(n.old or 0)+1;n=d.make(q,f);if not bH and not v.q[1]and v.push('rv_new',a2(q))then d.last=u();bH=true end end
else
if n.bw then n.bw=n.bw-1;if n.bw<=0 then n.b,n.bw=nil,nil end end
local b4=d.pull(q,n)n.sh=H(n.sh+H((b4-n.sh)*0.12,-4,4)+t(5)-3,5,95)n.s=H(n.s+(50-n.sh)*0.012+(n.m=='war'and-0.9 or 0)+(n.s<45 and 0.3 or n.s<64 and 0.16 or n.s>78 and-0.12 or 0),5,95)
if n.m=='war'and u()>=n.u then n.m,n.mine=nil,nil;as(q,'война цен кончилась. Оба выдохнули и посчитали убытки.','the price war is over. Both sides breathed out and counted their losses.')end
if n.m=='pact'then
if t(1000)<=11 then n.m=nil;n.sh=H(n.sh-4,5,95);_.openCase(q.cid,b(false,'Price fixing'),V(d.turn(q)*0.9),10,3);as(q,'о сговоре узнали. Кот молчал, заговорил бухгалтер.','the pact came out. The cat kept quiet; the bookkeeper did not.')
elseif n.t==2 and t(100)<=2 then n.m=nil;n.sh=H(n.sh-12,5,95);as(q,'{n} тайком {сбросил|сбросила} цену. Вот и весь сговор.','{n} quietly cut the price. So much for the pact.')elseif u()>=n.u then n.m=nil;as(q,'срок уговора вышел, цены снова у каждого свои.','the agreement has run out; each sets his own prices again.')end
end
if not bH and not v.q[1]and u()-(n.l or 0)>(n.s<=12 and 14 or 84)and t(5)==1 then
local i=gq(q,n)if i then local m=a2(q);if i=='rv_buy'then m.sum=V(d.value(q)*(0.8+n.s/200));m.m=a.dollars(m.sum)end
if v.push(i,m)then n.l,n.last,d.last=u(),i,u();bH=true end end
end
end
end end
end
function d.value(q)local J=ay.FORMATS[q.fmt];return J[4]*(q.cond or 5)/10*(0.6+0.2*(q.level or 1))+(q.stock or 0)*(q.unitCost or 0)end
d.DO={{{false,'Advertise all over town'},function(q)return V(d.turn(q)*0.2)end,function()return 100 end,
function(q,n)n.b,n.bw=10,10;return r('На каждом столбе ваше имя. Столбы довольны.','Your name is on every post. The posts are pleased.'),aI(n,7)end},{{false,'A price war, 8 weeks'},function()return 0 end,function()return 100 end,
function(q,n)n.m,n.u,n.mine='war',u()+56,true;return r('Вы уронили цены. Прибыли почти не будет, но и {n} теряет каждый день.','You dropped your prices. There will be hardly any profit, but {n} bleeds every day too.'),''end,function(n)return n.m~='war'end},
{{false,'Poach the foreman'},function(q)return V(d.turn(q)*0.3)end,function()return H(20+aP(5)*6,8,90)end,function(q,n)di(n,-13);n.b,n.bw=8,16;return r('Мастер перешёл улицу со своим молотком. {n} {смотрел|смотрела} из окна.','The foreman crossed the street with his hammer. {n} watched from the window.'),aI(n,6)end,
function(q,n)return r('Мастер взял задаток и купил на него велосипед. Ездит мимо вас на работу, туда.','The foreman took the advance and bought a bicycle. He rides past you to work, over there.'),''end},{{false,'Start a rumour'},function()return 0 end,function()return H(16+aP(4)*6,8,88)end,
function(q,n)di(n,-8);n.k=(n.k or 0)-1;return r('К вечеру город знал, что у {g} в муке мыши. К утру мыши носили фамилию {g}.','By evening the town knew there were mice in the flour opposite. By morning the mice had {n}\'s surname.'),aI(n,8)end,
function(q,n)Z.addFame(q.cid,-5);n.k=(n.k or 0)-1;return r('Слух обошёл город и вернулся с вашим именем. Мыши теперь у вас.','The rumour went round the town and came back with your name on it. The mice are yours now.'),aI(n,-7)end},{{false,'Offer one price for both'},function()return 0 end,function(q,n)return H(18+aP(5)*5+(n.k or 0)*8+(n.t==3 and 18 or n.t==4 and-20 or 0),4,92)end,
function(q,n)n.m,n.u,n.mine='pact',u()+364,nil;return r('{n} {закрыл|закрыла} ставни и {пожал|пожала} вам руку. Год вы берёте дороже. Если узнают, будет суд.','{n} closed the shutters and shook your hand. For a year you charge more. If it comes out, there will be a trial.'),''end,
function(q,n)return r('«Я подумаю», {сказал|сказала} {n} и {подумал|подумала} вслух, при покупателях.','"I will think about it," said {n}, and thought aloud, in front of the customers.'),aI(n,-2)end,function(n)return not n.m end},}function d.act(...)return(c.F[7098]or c.cold(7098,function()return c,ay,b,d,v,G,a,t,aF,u,a2 end))(...)end
function d.ask(q)local n=d.of(q);return d.turn(q)*(2.5+n.s/10)*({1,1.25,0.95,1.2})[n.t]*s(0.7,1-0.06*(n.k or 0))end
function d.bid(...)return(c.F[8001]or c.cold(8001,function()return c,ay,b,d,Z,r,v,a,t,d0,aF,u,a2 end))(...)end
local function ap(...)return(c.F[8002]or c.cold(8002,function()return ay,b,d,G,cf,a,H,N,s,u,y,V,cA end))(...)end
function d.show()d.say,d.sum=nil,nil;a.screen='rival'end
function d.button(q)local n=d.of(q);if q.illegal then return b(false,'No rivals')end
return n and n.m~='gone'and b(false,'The rival across the street: your share ')..y(n.sh)..'%'or b(false,'No rivals yet')end
c.reg('rival',{reset=function()d.r,d.last,d.say,d.sum={},nil,nil,nil end,week_end=au,
extra=function()local j={};for aD,n in pairs(d.r)do n.id=aD;j[#j+1]=n end;table.sort(j,function(m,C)return m.id<C.id end);return{r=j,l=d.last}end,setExtra=function(x)d.r={};for K,n in ipairs(x.r or{})do d.r[n.id]=n end;d.last,d.say,d.sum=x.l,nil,nil end,screens={rival=ap}})
end
do
local a=c.V
local N,F,s,y,H=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local o,_,v,Z,aB,aj=a.World,a.EduLaw,a.Scene,a.Politics,a.Know,a.Civic
local t=v.dice
local function G(L)return b(L[1],L[2])end
local function u()return a.elapsed or 0 end
local function at(e)return o.title(o.Cities()[e])end
local d={s={r={},n=1}};a.Mogul=d
d.BANK,d.PAPER,d.CHARTER=80000,25000,12000
local function V(f)local g=f>=1e6 and 50000 or f>=1e5 and 5000 or f>=1e4 and 500 or f>=1000 and 50 or 5;return s(5,y(f/g)*g)end
d.sum=V
local function bb(f)local l=a.person;if l.cash<f then a.err=b(false,'You need ')..a.dollars(f)..'.';return true end end
local function aH(f)a.person.cash=s(0,a.person.cash-f)end
local function aP(p)return a.person.stats[p]or 5 end
local function aG(p,a6)return t(100)<=H(a6+aP(p)*6,6,93)end
local function cl(e)return aj.econState(o.Cities()[e]).id end
local function a9(A,g)a.log(A,g)end
local function dj(f)return f>1000 and y(1000+(f-1000)*0.67)or f end
function d.worth()local g,f=d.s,0;if g.b then f=f+d.bankValue(g.b)end;if g.p then f=f+d.paperValue(g.p)end;for K,n in ipairs(g.r)do f=f+d.railValue(n)end;return f end
local cb={{{false,'with care'},0.5,0.135,0.4,2},{{false,'like everybody'},0.74,0.138,1,6},{{false,'greedily'},0.88,0.152,1.25,7}}d.LEND=cb
function d.loans(C)return s(0,y((C.cap+C.dep)*cb[C.lv][2])-(C.own or 0))end
function d.vault(C)return s(0,C.cap+C.dep-d.loans(C)-(C.own or 0))end
function d.bankValue(C)return s(0,y(C.cap*(0.75+C.tr/250)-(C.own or 0)))end
function d.openBank(...)return(c.F[8003]or c.cold(8003,function()return c,b,d,Z,a,o,H,N,a9,aH,bb,at end))(...)end
function d.depTarget(C)return F(C.cap*(0.6+0.085*C.tr),Z.flow(C.c).pay*2)end
function d.ruin(...)return(c.F[8004]or c.cold(8004,function()return b,_,d,Z,a,a9,s,F,aH,y,V,at end))(...)end
local function fe(...)return(c.F[8005]or c.cold(8005,function()return b,cb,d,v,a,H,t,cl,a9,s,y,dj end))(...)end
function d.run(C)local f=V(C.dep*(30+t(30))/100);return v.push('mg_run',{c=C.c,sum=f,m=a.dollars(f)})end
local function gg(...)return(c.F[8006]or c.cold(8006,function()return b,d,a,H,s,aH end))(...)end
function d.move(f)local C,l=d.s.b,a.person;if not C then return false end
if f>0 then if bb(f)then return false end elseif C.cap+f<s(20000,C.dep*0.08)or d.vault(C)<-f then a.err=b(false,'The law wants 8% of the deposits in your own money, and it must lie in the vault, not in loans.');return false end
return c.tx(function()l.cash=l.cash-f;C.cap=C.cap+f;return true end)end
function d.borrow(...)return(c.F[8007]or c.cold(8007,function()return c,b,d,a,F,bb end))(...)end
local function cu(e)return Z.flow(e).pay/1000 end
function d.railFull(m,C,fY)return 28*math.sqrt(cu(m)+cu(C))*(0.75+F(fY,14)/16)end
local function gm(m,C,ba)
local f=0
for i=2,#ba do local p=ba[i];f=f+(({1,1.45,2.3})[o.T(p)or 1]or 1)+(o.stream(p,ba[i-1])and 0.8 or 0)end
return V((f*21000+60000)*(0.55+math.sqrt(cu(m)+cu(C))/150))end
function d.find(aD)for i,n in ipairs(d.s.r)do if n.id==aD then return n,i end end end
function d.routes(...)return(c.F[8008]or c.cold(8008,function()return d,a,o,u,gm,y end))(...)end
local cD={[-1]={{false,'cheap'},0.82,1.14},[0]={{false,'usual'},1,1},[1]={{false,'dear'},1.22,0.79}}
d.FARE=cD
function d.take(n)local q=cD[n.fare or 0]local i=({boom=1.18,stable=1,stagnant=0.9,decline=0.66})local d_=n.full*((i[cl(n.a)]or 1)+(i[cl(n.b)]or 1))/2
return d_*q[2]*F(1.05,q[3])*(0.7+0.03*n.q),d_*0.34+n.cost*0.034/52
end
function d.railValue(n)return y(n.p<100 and(n.paid or 0)*0.45 or n.cost*(0.45+0.04*n.q))end
function d.railFix(n)return V(n.cost*0.009*(10-n.q))end
function d.lay(...)return(c.F[8009]or c.cold(8009,function()return c,b,d,a,o,a9,aH,y,bb,V end))(...)end
function d.line(n)return at(n.a)..' – '..at(n.b)end
local function gn(...)return(c.F[8010]or c.cold(8010,function()return aj,b,d,Z,v,o,t,a9,s,F,u,aH,y,dj end))(...)end
local dI={{{false,'honest'},1},{{false,'loud'},1},{{false,'as told'},1}}d.TONE=dI
function d.readers(e)local f,fn=0,o.Cities()[e].country;for p,B in ipairs(o.Cities())do if not B.ghost and B.d then f=f+(B.d.work or 0)^0.7*(p==e and 2.2 or B.country==fn and 1 or 0.25)end end;return 58*math.sqrt(f)end
function d.paperTarget(h)local f=h.reach or 3000;return f*(h.tone==1 and 0.25+h.cr/110 or h.tone==2 and 0.45+h.cr/130 or 0.4+h.cr/220)*(1+F(0.3,(h.star or 0)/100))end
function d.paperValue(h)return y(6000+h.circ*2.6*(0.5+h.cr/100))end
local function gf(...)return(c.F[8011]or c.cold(8011,function()return d,Z,v,H,t,cl,N,s,u,aH,y,dj end))(...)end
function d.suit(h,gT)local f=a.Foe.somebody(nil,t(2)==1);local ac=V(1500+h.circ*0.35);return v.push('mg_suit',{n=gT or f,c=h.c,sum=ac,m=a.dollars(ac)})end
function d.openPaper(...)return(c.F[8012]or c.cold(8012,function()return c,b,d,a,o,a9,aH,y,bb,at end))(...)end
local function cY()if not a.Rival then return end;for K,q in ipairs(a.Biz.firms)do local n=a.Rival.of(q);if n and n.m~='gone'then return q,n end end end
d.DO={{{false,'An investigation'},function()return H(28+aP(4)*6,10,92)end,function(h)h.cr=F(97,h.cr+9);h.circ=y(h.circ*1.08);Z.addFame(h.c,6);return b(false,'You found a bridge built twice, both times on paper. The issue was read aloud. Credit +9.')end,function(h)
d.suit(h);return b(false,'The bridge turned out to be there. The contractor came with a ruler and a lawyer.')end},{{false,'A sensation out of nothing'},function()return H(45+aP(5)*5,10,94)end,function(h)
h.circ=y(h.circ*1.16);h.cr=s(3,h.cr-8);return b(false,'"Fish foretells weather." Sold out by nine. The fish is asked for an interview. Credit -8.')end,function(h)
h.cr=s(3,h.cr-13);return b(false,'The fish was wrong and the whole town went out without umbrellas. Credit -13.')end},{{false,'The owner\'s portrait on page one'},function(h)return H(20+y(h.cr*0.6)+aP(5)*2,10,94)end,function(h)
for w,B in ipairs(o.Cities())do if not B.ghost and(w==h.c or B.country==o.Cities()[h.c].country)then Z.addFame(w,w==h.c and 12 or 6)end end;h.cr=s(3,h.cr-4);return b(false,'You are recognised in the street. It is a good portrait: the artist did not draw it from you. Your fame grew all over the country.')end,function(h)
h.cr=s(3,h.cr-7);Z.addFame(h.c,-4);return b(false,'By evening every portrait had a moustache drawn on, even those that already had one.')end},{{false,'Sink the rival'},function(h)return H(25+y(h.cr*0.4)+aP(4)*3,8,92)end,function(h)
local q,n=cY();n.s=s(5,n.s-18);n.sh=F(95,n.sh+9);h.cr=s(3,h.cr-5);return b(false,'The article was called "Who scrubs the floor at ')..n.n..b(false,'\'s". Nobody. The buyers crossed the street.')end,function(h)
local K,n=cY();h.cr=s(3,h.cr-9);d.suit(h,n.n);return b(false,'The floor was clean. You were invited to check it, and then sued.')end,function()return cY()~=nil end,{false,'no business rivals'}},
{{false,'Calm the bank\'s depositors'},function(h)return H(15+y(h.cr*0.8),8,95)end,function(h)local C=d.s.b;C.tr=F(95,C.tr+12);h.cr=s(3,h.cr-3);return b(false,'"Vault inspected: full, dry, free of mice." People brought their money back. Trust in the bank +12.')end,function(h)
local C=d.s.b;C.tr=s(2,C.tr-8);return b(false,'The town wondered why the paper should write about mice at all. Trust in the bank -8.')end,function()return d.s.b~=nil end,{false,'no bank of your own'}},
}function d.act(p)local h,J=d.s.p,d.DO[p]if not h or not J or u()-(h.d or-99)<14 then return false end
if J[5]and not J[5]()then a.err=b(false,'Not possible: ')..G(J[6])..'.';return false end
if not a.Week.spend(120)then return false end
return c.tx(function()h.d=u();local gV=t(100)<=J[2](h);d.say=(gV and J[3]or J[4])(h);a9(b(false,'The newspaper'),G(J[1])..'. '..d.say);return true end)
end
local function bG(X,B,x,bY,db)local j={}for p,h in ipairs(bY)do j[p]={h[1],function(l,m)local g=h[2](l,m);if g==false then return false end;return type(g)=='table'and v.say(g,m)or g end}end
v.add({[X]={quiet=true,must=db,t=B,x=x,o=j}})
end
local function fd()return d.s.b end
local function ej()return d.s.p end
local function cE()return b(false,'It is no longer your business. You listened and went to lunch.')end
local function dk(f)local C=d.s.b;C.tr=H(C.tr+f,2,95);return b(false,' Trust in the bank ')..(f>0 and'+'or'')..f..'.'end
local function dT(f)local h=d.s.p;h.cr=H(h.cr+f,3,97);return b(false,' Credit of the paper ')..(f>0 and'+'or'')..f..'.'end
v.later('mg_run:? mg_clerk:? mg_min:? mg_widow:?',206,function()return cE,b,_,d,Z,a,fd,t,s,bG,gg,y,V,dk,aG end)
local function a1(m)return d.find(m.id)end
v.later('mg_open:? mg_hill:? mg_gran:? mg_strike:? mg_snow:? mg_crash:? mg_suit:? mg_dirt:?',207,function()return cE,aB,b,_,d,Z,a,H,dT,t,a1,s,F,u,bG,ej,aH,y,bb,aP,V,aG end)v.later('mg_cens:? mg_star:?',208,function()return cE,aB,b,a,dT,s,F,bG,ej,aH,y,bb,V,aG end)
local function gv()local g,al=d.s,{}if g.b then for K,i in ipairs({'mg_clerk','mg_min','mg_widow'})do al[#al+1]={i,g.b.c}end end
if g.p then for K,i in ipairs({'mg_dirt','mg_cens','mg_star'})do al[#al+1]={i,g.p.c}end end
for K,n in ipairs(g.r)do
if n.p<100 then for K,i in ipairs({'mg_hill','mg_gran'})do al[#al+1]={i,n.a,n.id}end
else al[#al+1]={'mg_strike',n.a,n.id};if a.season==4 or a.season==1 and a.current and a.current()<=2 then al[#al+1]={'mg_snow',n.a,n.id}end end
end
for p=#al,1,-1 do if al[p][1]==g.last then table.remove(al,p)end end
return al[1]and al[t(#al)]end
local function au(l,ad)if not l.alive then return end
local g=d.s
if g.b then fe(g.b,ad)end
for K,n in ipairs(g.r)do gn(n,l,ad)end
if g.p then gf(g.p,l,ad)end
if u()-(g.day or-99)>=70 and not v.q[1]and t(5)==1 then
local i=gv()if i then
local f,q=a.Foe.somebody(nil,t(2)==1);local ac=g.b and V(g.b.cap*0.12)or 0
if v.push(i[1],{n=f,f=q and true or false,c=i[2],id=i[3],sum=ac,m=a.dollars(ac)})then g.day,g.last=u(),i[1]end
end
end
end
function d.heir()local g=d.s;if g.b then g.b.tr=s(15,g.b.tr-15);g.b.own=0 end;if g.p then g.p.cr=s(10,g.p.cr-10)end end
function d.sell(...)return(c.F[8013]or c.cold(8013,function()return c,b,d,a,a9 end))(...)end
local function ci(B,x,bj,gZ)return function()a.confirm(B,x,bj,gZ)end end
local function cP(I,ax,f,gM,cw)a.text(16,I,ax,200,18);a.box(216,I+4,180,14);a.ink(218,I+6,N(176*H(f/gM,0,1)),10);a.text(404,I,cw or tostring(y(f)),66,18)end
local function fA(...)return(c.F[8014]or c.cold(8014,function()return b,d,a,N,u,at end))(...)end
local function fu(...)return(c.F[8015]or c.cold(8015,function()return c,b,cb,d,G,a,ci,cP,at end))(...)end
local function fF(...)return(c.F[8016]or c.cold(8016,function()return b,d,a,o,ci,s,V,at end))(...)end
local function fz(...)return(c.F[8017]or c.cold(8017,function()return c,cD,b,d,G,a,ci,cP,N,u,aH,y,bb end))(...)end
local function fD(...)return(c.F[8018]or c.cold(8018,function()return c,b,d,G,dI,a,ci,cP,s,u,at end))(...)end
c.reg('mogul',{reset=function()d.s,d.cache,d.say,d.id={r={},n=1},nil,nil,nil end,week_end=au,extra=function()return{s=d.s}end,setExtra=function(x)d.s,d.cache,d.say=x.s or{},nil,nil;d.s.r,d.s.n=d.s.r or{},d.s.n or 1
if#o.Cities()>0 then for K,n in ipairs(d.s.r)do if n.p>=100 and n.path then o.layRail(n.path)end end;for K,h in ipairs(d.s.old or{})do o.layRail(h)end end end,city_mod=function(B)for K,n in ipairs(d.s.r)do if n.p>=100 and(n.a==B.id or n.b==B.id)then B.econMod=(B.econMod or 0)+6 end end end,
deal_cards=function(am)local g,l=d.s,a.person
local bB=g.b or g.p or g.r[1]if bB or l and l.cash>=12000 then table.insert(am,F(#am+1,4),{b(false,'Big stakes: ')..(bB and a.money(d.worth())or b(false,'a bank, a newspaper, a railway')),function()a.screen='mogul'end})end end,
screens={mogul=fA,mg_bank=fu,mg_rails=fF,mg_line=fz,mg_paper=fD},})
end

end