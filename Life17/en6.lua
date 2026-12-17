return function()
local c=L17
do
local a=c.V
local N,H,s,y,G,e7=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local b,M,bN,dE,aG,v=a.L,a.Hands,a.Pen,a.Rules,a.Odds,a.Scene
local Z,bz,ce,t=M.G,M.finish,M.act,v.dice
local o,ai,b8,aB,b7=a.World,a.Hero,a.Gigs,a.Past,a.EduLaw
local function F(L)return b(L[1],L[2])end
local function u()return a.elapsed or 0 end
local aa,d={},{}a.Army,a.Maim=aa,d
local an={arm={{false,'A lost arm'},{false,'Strength and agility are lower by 2. Heavy work and the wheel are closed until there is an artificial arm.'},{{1,2},{3,2}}},
leg={{false,'A lost leg'},{false,'Agility and stamina are lower. Every step is twice as hard, easier with an artificial leg.'},{{3,2},{2,1}}},eye={{false,'A lost eye'},{false,'Perception is lower by 2. No driving for a living and no ranks.'},{{6,2}}},
blind={{false,'Blindness'},{false,'Perception is lower by 4. Only work where one listens and speaks: school, radio, telephone, music, the town hall. No driving.'},{{6,4}}},
}d.KIND=an
for h,J in pairs(an)do a.Story.TRAITS[h]={J[1],J[2]}end
function d.has(k,h)local B=k and k.traits;return B and B[h]or nil end
function d.any(k)for h in pairs(an)do if d.has(k,h)then return true end end return false end
function d.give(...)return(c.F[6087]or c.cold(6087,function()return aa,an,b,d,aB,v,F,a,o,G,s,y end))(...)end
local ev={[91]=1,[112]=1,[94]=1,[72]=1,[73]=1,[92]=nil}
function d.unfit(k,a2,bx,c5)local cf,c4,dX,dN=d.has(k,'arm'),d.has(k,'leg'),d.has(k,'eye'),d.has(k,'blind')if dN and not(ev[a2]or bx==25 or bx==13 or bx==16 or bx==15)then return b(false,'it needs eyesight')end
if dX and(bx==19 or a2==60)then return b(false,'nobody with one eye is put at the wheel')end
if cf and(a2==14 or a2==15 or a2==72 or a2==50)then return b(false,'it needs both hands')end
if cf==1 and((c5 or 1)>=2 or bx==19 or a2==60)then return b(false,'it cannot be done without an artificial arm')end
if c4==1 and(c5 or 1)>=2 then return b(false,'nobody can stand all day without an artificial leg')end
if(cf or c4)and(c5 or 1)>=3 then return b(false,'too heavy')end
if(cf or c4 or dX or dN)and a2 and a2>=116 and a2<=118 then return b(false,'not taken into the ranks')end
end
function d.noWheel(k)return d.has(k,'blind')and b(false,'You cannot see the road. There are tickets, lifts and friends.')or d.has(k,'arm')==1 and b(false,'One hand cannot hold the wheel. You need an artificial arm.')or nil end
function d.step(k)return(d.has(k,'leg')==2 and 1.3 or d.has(k,'leg')and 2 or 1)*(d.has(k,'blind')and 1.4 or 1)end
function d.price()return s(12,y((a.Civic.meanWeeklyWage(o.Cities()[o.S(a.hero)or 1])or 20)*1.6))end
function d.aid(...)return(c.F[6088]or c.cold(6088,function()return c,an,b,d,a,H end))(...)end
function d.sight(...)return(c.F[6089]or c.cold(6089,function()return c,b,d,aB,a,t,H end))(...)end
function d.rows(k,I)for K,h in ipairs({'arm','leg'})do if d.has(k,h)==1 then
a.btn(8,I,464,52,(h=='arm'and b(false,'An artificial arm · ')or b(false,'An artificial leg · '))..(k.vet and b(false,'free for a veteran')or a.dollars(d.price())),function()d.aid(h)end);I=I+58
end end
if d.has(k,'blind')and k.cat and a.year>=1950 then a.btn(8,I,464,52,b(false,'Eye surgery · ')..a.dollars(d.price()*2),d.sight);I=I+58 end
return I
end
v.later('maimed:big:must pension_first',117,function()return v end)
local function au(k)if not k.alive then return end
if k.pension then k.cash=k.cash+k.pension;if not k.pen1 then k.pen1=1;v.push('pension_first')end end
if a.noEvents then return end
if ai.age(k)>=60 and not k.traits.blind and a.Body.lot(0.045)then
k.cat=1;d.give(k,'blind',b(false,'The world clouded year after year like an old mirror, and one morning it went out.'))
end
aa.week(k)end
local eB,ey,e5,e6,bM,bb=64,44,16,96,7,8
Z.soldier={name={false,'The battlefield'},at={440,480}}dE.add('soldier',Z.soldier.name,{false,'Reach the enemy trench at the top. Preferably alive and not alone.'},
{false,'In a move you step to a neighbouring square. Hatching shows where the machine gun will fire this move, a circle where a shell will fall. In a crater bullets do not reach you, a shell does. Lying down you are harder to hit. Tap a machine gun: close up you throw a grenade, from afar you shoot and it falls silent for a move. Tap a wounded comrade beside you to bandage them. Wire takes a move to cut.'},
{false,'Three wounds and you are carried off the field. A bad wound may last for life. The attack ends at dusk.'})local function bT(x,I)return x+(I-1)*bM end
local function ee(w,x,I)for h,ag in ipairs(w.ne)do if ag[1]==x and I==1 and ag[2]==1 then return h end end end
local function ec(w,x,I)for h,q in ipairs(w.fr)do if q[1]==x and q[2]==I then return h end end end
function Z.soldier.aim(...)return(c.F[7001]or c.cold(7001,function()return bM,bb,G,t,bT,s,H end))(...)end
function Z.soldier.new(w,bl)
w.lv,w.m,w.ne,w.fr,w.gr,w.t,w.hit,w.sv,w.low=bl,{},{},{},2,17-bl,0,0,nil
for I=1,bb do for x=1,bM do w.m[bT(x,I)]=I>1 and I<bb and(t(100)<=24 and 1 or t(100)<=13 and 2 or 0)or 0 end end
w.x,w.y=4,bb
local a6={1,2,3,4,5,6,7}for K=1,bl+1 do local h=t(#a6);w.ne[#w.ne+1]={table.remove(a6,h),1,0}end
for h=1,3 do w.fr[h]={({2,3,6})[h],bb,1}end
Z.soldier.aim(w)end
local function gU(w,aW)w.hit=w.hit+1
w.msg=aW
if w.hit>=3 then bz(0,b(false,'After that you remember only the sky and somebody\'s hands under your arms.'));return true end
end
local eK={{false,'Something burned your shoulder. Bearable, and you can still fight.'},{false,'A blow in the side. The flask took half of it.'}}local function eo(...)return(c.F[7002]or c.cold(7002,function()return Z,eK,b,bM,bb,aG,F,G,t,bz,bT,ec,H,ee,gU end))(...)end
function Z.soldier.tap(...)return(c.F[7003]or c.cold(7003,function()return b,aG,a,e7,t,bT,ec,s,ee,eo end))(...)end
local function fQ(x,I,cU,fp)if fp then a.ink(x-13,I+8,26,4);a.box(x-18,I+4,9,8);a.line(x-4,I-8,x+4,I-8);a.line(x,I-12,x,I-4);return end
local k={x-12,I-2,x-10,I-10,x-4,I-15,x+4,I-15,x+10,I-10,x+12,I-2,x-12,I-2}a.cut(x-12,I-15,24,32)if cU then a.ink(x-10,I-10,21,8);a.ink(x-5,I-14,11,4);a.ink(x-9,I+7,19,9)else a.box(x-9,I+7,19,9)end
a.g:polyline(k);a.box(x-6,I-2,13,9)end
function Z.soldier.draw(...)return(c.F[7004]or c.cold(7004,function()return ey,eB,Z,b,bM,bb,a,e5,e6,ce,bz,N,fQ,bT,y,eo end))(...)end
local cE={{{false,'field'},0},{{false,'wood'},1},{{false,'hill'},2},{{false,'river'},1},{{false,'town'},2}}Z.command={name={false,'The staff map'},at={440,64}}dE.add('command',Z.command.name,{false,'Break the front in one place, or push it back by the end of the sixth day.'},
{false,'The enemy is at the top, you are at the bottom. Choose a sector and give orders, three a day. The number on a flag is battalions; the enemy shows a question mark until you scout. Scouting shows the strength, and with an arrow where the enemy is about to strike. Defence is easier: a hill or a town gives two, a wood or a river one, trenches one more.'},
{false,'At night the orders are carried out. Strengths are compared, with a little luck. Three steps forward in one sector is a breakthrough and victory, three steps back a rout. Behind every battalion stand a thousand people.'})
function Z.command.plan(w)local aK,cv
for h,i in ipairs(w.s)do i.hit=nil;local f=i.e-i.u-(i.p>0 and-1 or 0)-cE[i.t][2]*0.5+t(3);if i.e>=2 and(not cv or f>cv)then aK,cv=h,f end end
if aK and(cv>=1 or t(3)>1)then w.s[aK].hit=1 end
if w.lv==3 and t(2)==1 then local h=t(5);if w.s[h].e>=3 then w.s[h].hit=1 end end
end
function Z.command.new(w,bl)w.lv,w.s,w.r,w.o,w.d,w.gun,w.lost,w.sel,w.log=bl,{},4,3,1,3,0,3,{}for h=1,5 do w.s[h]={u=2,e=2+(t(3)==1 and 1 or 0)-(t(4)==1 and 1 or 0),p=0,t=t(5)}end
for K=1,bl do local i=w.s[t(5)];i.e=i.e+1 end
w.er=1+bl
Z.command.plan(w)
end
local eS={add=function(w,i)if w.r<1 then return b(false,'The reserve is empty.')end;if i.u>=6 then return b(false,'No room for more here.')end;w.r=w.r-1;i.u=i.u+1 end,back=function(w,i)if i.u<1 then return b(false,'Nobody is here.')end;w.r=w.r+1;i.u=i.u-1;i.atk=nil end,
see=function(w,i)if i.see then return b(false,'This has been scouted.')end;i.see=1 end,gun=function(w,i)if w.gun<1 then return b(false,'The shells have run out.')end;w.gun=w.gun-1;i.e=s(0,i.e-1);i.fire=1;i.see=1 end,dig=function(w,i)if i.dig then return b(false,'Trenches are dug here.')end;if i.u<1 then return b(false,'Nobody is here.')end;i.dig=1;i.atk=nil end,
atk=function(w,i)if i.atk then return b(false,'The order is given.')end;if i.u<1 then return b(false,'Nobody is here.')end;i.atk=1 end,}function Z.command.order(w,j)if w.o<1 then a.err=b(false,'No more orders today: let the night come.');return end
local bv=eS[j](w,w.s[w.sel]);if bv then a.err=bv;return end
w.o=w.o-1
end
function Z.command.night(...)return(c.F[7005]or c.cold(7005,function()return Z,b,cE,aG,t,bz,s,H,y end))(...)end
local e_,eO,eN,eZ=91,12,250,26
local function fT(...)return(c.F[7006]or c.cold(7006,function()return bN end))(...)end
local function fU(B,x,I)local ae=pcall(fT,B,x,I);if not ae and B==5 then for h=0,1 do local m=x-24+h*28;bN.shape({m,I+10,m,I-4,m+10,I-12,m+20,I-4,m+20,I+10},3);bN.solid(m+7,I+2,6,8)end end end
local function fJ(x,I,i,cU)a.cut(x-20,I-13,40,26);a.box(x-20,I-13,40,26);a.box(x-19,I-12,38,24)if cU then a.ink(x-17,I-10,10,20)else a.line(x-18,I-11,x-8,I+11);a.line(x-8,I-11,x-18,I+11);a.line(x-7,I-11,x-7,I+11)end
a.bold(x-6,I-11,i,24,18,true)
end
function Z.command.draw(...)return(c.F[7007]or c.cold(7007,function()return Z,b,cE,eN,eO,bN,eZ,e_,F,a,ce,G,N,fJ,fU end))(...)end
local bO={[116]={false,'private'},[117]={false,'sergeant'},[118]={false,'lieutenant'},[119]={false,'colonel'},[120]={false,'general'}}
function aa.war()local e=o.S(a.hero);for K,af in ipairs(a.Events.list)do if af.k=='war'and(af.co==nil or af.co==o.C(a.hero)or af.cid==e)then return af end end end
function aa.inArmy()local Q=a.Jobs.current;return Q and Q.roleId>=116 and Q.roleId<=120 and Q.roleId or nil end
function aa.locked()return aa.f~=nil end
local eT={{{false,'The first week: they teach you to dig. Digging turned out to be the chief military craft.'},{false,'The kitchen fell behind, but the band caught up. You march to music and hunger.'},{false,'There is a new map at headquarters. The old one went to the cook, with stains marking the supplies.'}},
{{false,'Rain for the third week. The boots lead a life of their own and walk by themselves.'},{false,'At night they sang on the other side. A known tune, foreign words.'},{false,'The mail came. Somebody was sent socks, and the whole company discusses them.'}},
{{false,'They say this is the last offensive. They said so last time too.'},{false,'It is spring and a lark sings over no man\'s land. Both sides listen.'},{false,'Somebody planted onions on the parapet. They came up before the order did.'}},
}function aa.start(...)return(c.F[7008]or c.cold(7008,function()return aa,b,d,a,o,t end))(...)end
local function f2(...)return(c.F[7009]or c.cold(7009,function()return aa,a,s end))(...)end
function aa.fighting()local w=M.cur;return w and not w.stars and w.gig and w.gig.id=='front'end
function aa.battle(...)return(c.F[7010]or c.cold(7010,function()return aa,c,M,ai,a,G,f2 end))(...)end
local function fn(k,aW)k.alive=false;k.health=0;k.deathCause='violence';k.deathNote=aW;aa.f=nil;b7.checkDeathBio()end
local dz={{false,'a medal for bravery'},{false,'a medal for saving a comrade'},{false,'an order, heavy and on a pin'}}b8.NAMES.front={false,'At the front'}function b8.ENDS.front(...)return(c.F[7011]or c.cold(7011,function()return aa,ai,b,d,bO,F,a,G,t,fn,s end))(...)end
function aa.home(...)return(c.F[7012]or c.cold(7012,function()return aa,c,ai,an,b,d,dz,aB,bO,v,F,a,o,s end))(...)end
function aa.promote(n)local Q=a.Jobs.current;local g=a.Jobs.role(n);if not Q or not g then return end
local b4=a.Jobs.role(Q.roleId);local h=g[6]/b4[6]Q.roleId,Q.posTitle,Q.tier,Q.load=n,b(g[4],g[5]),g[3],g[8];Q.basePay=y((Q.basePay or Q.weeklyPay)*h);Q.weeklyPay=y(Q.weeklyPay*h)
a.person.job,a.person.jobTitle=n,Q.posTitle..' · '..(Q.employer or'')end
function aa.desert(...)return(c.F[7013]or c.cold(7013,function()return aa,c,b7,b,aG,aB,a,o end))(...)end
local function fu(...)return(c.F[7014]or c.cold(7014,function()return aa,ai,b,dz,eT,bN,bO,F,a,o,H end))(...)end
v.later('army_call:big',118,function()return aa,b,v,a,o end)
function aa.week(k)local af=aa.war()if af and aa.inArmy()and not aa.f and not af.served and not v.q[1]and o.S(a.hero)then af.served=1;v.push('army_call',{})end
end
M.ROLE[116],M.ROLE[117],M.ROLE[118],M.ROLE[119],M.ROLE[120]='seek','seek','truth','truth','truth'
M.CALL.soldier,M.CALL.command={false,'The flare is up: it is time.'},{false,'The map is spread, the pencils are sharp.'}M.THANKS.soldier,M.THANKS.command={false,'A comrade found you three towns away. He brought that very flask.'},{false,'A soldier saluted you in the market with a cabbage under his arm.'}
b8.GAME.soldier,b8.GAME.command={false,'a battle'},{false,'command'}c.reg('army',{reset=function()aa.f=nil end,week_end=au,extra=function()return{f=aa.f}end,setExtra=function(x)aa.f=x.f end,screens={front=fu},})
end
do
local a=c.V
local b,v,bJ=a.L,a.Scene,a.Days
local t,aF,c2=v.dice,bJ.try,v.fx
local function F(L)return b(L[1],L[2])end
local function fY(aI,cl,fO,bv,fd)return function(k,m)if t(100)<=aI then return F(fO)..' '..c2(k,cl,m)end;return F(fd)..' '..c2(k,bv,m)end end
v.later('q_circus q_petard q_twin q_flat q_bees q_piano q_chess q_ring q_vote q_ladder q_film:when=1910 q_swap q_frost:cold=1 q_heat:hot=1 q_goat q_ghost q_match q_debtor q_lamp q_lost q_stamp q_paint q_guard q_parade q_string q_find q_defend',119,function()return b,v,a,t,c2,fY,aF end)for K,h in ipairs({'q_circus','q_petard','q_twin','q_flat','q_bees','q_piano','q_chess','q_ring','q_vote','q_ladder','q_film','q_swap','q_frost','q_heat','q_goat','q_ghost','q_match','q_debtor','q_lamp','q_lost'})do bJ.STREET[#bJ.STREET+1]=h end
local bt=bJ.TRADE
bt[16],bt[23],bt[24],bt[25],bt[26]={'q_stamp'},{'q_paint'},{'q_guard','q_parade'},{'q_string'},{'q_find'}bt[14]={'d_case','q_defend'}function bJ.fits(h)local J,A=v.mark(h),a.heat(a.hero)return not(J.cold and A>-1 or J.hot and A<22 or J.when and a.year<J.when or h=='q_parade'and not(a.Army and a.Army.inArmy()))
end
local cI=a.Runs.EV
local function aw(ab,l)if cI[ab]then cI[ab][#cI[ab]+1]=l end end
for K,ab in ipairs({'lorry','bus','call'})do
aw(ab,{{false,'Road menders ahead. They are digging to find where they dug yesterday.'},{{false,'Wait with them'},{t=20,m=3,z=-6},{false,'They gave you tea from a kettle found in the same hole.'}},{{false,'Drive round over the field'},{t=4,l=-6,z=4},{false,'The field was a vegetable garden. Whose, they shouted after you.'}}})
aw(ab,{{false,'At the crossing the traffic policeman is dancing. The traffic stands and watches.'},{{false,'Clap'},{t=12,m=10},{false,'He bowed and let you through first.'}},{{false,'Drive through to the music'},{t=1,z=2},{false,'You kept the beat.'}}})
aw(ab,{{false,'A car by the road with legs sticking out from under it. The legs are waving.'},{{false,'Stop and help'},{t=18,m=10},{false,'You lent a spanner. The legs said thank you.'}},{{false,'Hoot and drive on'},{m=-4},{false,'The legs replied with a gesture. You did not know legs could do that.'}}})
aw(ab,{{false,'Geese cross the road in formation. The last one stops and looks at your number plate.'},{{false,'Let them all pass'},{t=8,m=4},{false,'They passed. The last one nodded.'}},{{false,'Squeeze along the edge'},{t=2,l=-4},{false,'You passed side by side. The goose did not yield a feather.'}}})
end
local W=a.Way.EV
local function br(ab,l)W[ab][#W[ab]+1]=l end
br('foot',{{false,'A door stands in the middle of the field. Just a door in its frame, no house.'},{{false,'Go in'},{m=10,st=-8},{false,'On the other side is the same field, but the mood is different.'}},{{false,'Knock'},{m=6,t=5},{false,'Nobody opened. Politeness costs nothing.'}}})
br('foot',{{false,'Mowers are having lunch under a birch and wave a spoon at you.'},{{false,'Join them'},{t=40,s=35,m=8},{false,'Kvass, bacon, a cucumber and three years of news.'}},{{false,'Help with the mowing'},{t=90,e=-14,c=4,m=5},{false,'You did two rows. They paid you and taught you to whet a scythe.'}}})
br('foot',{{false,'Boys are building a dam and ask a toll: one secret.'},{{false,'Tell a secret'},{m=10,st=-10},{false,'You feel lighter. The secret will go no farther than the brook.'}},{{false,'Wade across'},{t=10,h=-1},{false,'Wet feet, but the secret is still yours.'}}})
br('foot',{{false,'A notice on a post: "Careful, it gets interesting further on."'},{{false,'Go carefully'},{t=20,m=5},{false,'It was interesting: a nest, a rainbow and somebody\'s dancing sheep.'}},{{false,'Add "very"'},{m=8},{false,'The next traveller stopped and straightened his hat.'}}})
br('wheels',{{false,'Two carts met on the bridge. Neither has given way since morning. They already share a fire.'},{{false,'Make peace'},{t=15,m=8},{false,'They tossed a coin. It fell into the river and both went in after it.'}},{{false,'Look for a ford'},{t=35,k=-1},{false,'There was a ford. By the sign "no ford".'}}})
br('wheels',{{false,'A village fair right on the road. You are surrounded by bread rings.'},{{false,'Buy a bit of everything'},{c=-3,s=30,m=10,t=25},{false,'They hung a string of bread rings on the mirror. It is an ornament now.'}},{{false,'Drive slowly through'},{t=15},{false,'On the way out you found two children and a cock in the back. You returned them.'}}})
br('wheels',{{false,'An oven stands by the road. Just an oven, warm, with a smell coming from it.'},{{false,'Look inside'},{s=25,m=8,t=8},{false,'A pie and a note "one slice a person". You were honest.'}},{{false,'Put some wood in'},{m=10,t=5},{false,'The next one will have it hot.'}}})
c.reg('chance',{})
end
do
local a=c.V
local N,H,s,y,G=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,v=a.L,a.Scene
local o,ai,t=a.World,a.Hero,v.dice
local function u()return a.elapsed or 0 end
local O={last={}}a.Care=O
local dB={{false,'Health'},{false,'Energy'},{false,'Food'},{false,'Nerves'}}
local function F(L)return b(L[1],L[2])end
local function dl(k,h)return y(h==1 and k.health or h==2 and k.energy or h==3 and k.satiety or k.stress or 0)end
local function bv(k,h)local L=dl(k,h);if h==4 then return L>=70 end;return L<=({35,18,25})[h]end
local function ce(...)return(c.F[7015]or c.cold(7015,function()return c,ai,b,a,G end))(...)end
local function fN(bj,i,gE)return{bj,function()a.open(i,gE or 1)end}end
local function gr(bj)return{bj,function()c.tx(function()a.Week.restDay()end)end}end
local function ej(...)return(c.F[7016]or c.cold(7016,function()return c,O,b,a,o,ce,G,fN,s,u,gr end))(...)end
local function aW(...)return(c.F[7017]or c.cold(7017,function()return b,a end))(...)end
local function ap(...)return(c.F[7018]or c.cold(7018,function()return b,dB,F,a,G,N,ej,dl,aW end))(...)end
local function co()a.screen='care';a.filter=4;ap()end
local function al(h)return{{false,'Show every way'},function()a.Scene.after=function()a.open('care',h)end;return b(false,'You took a sheet and wrote down what helps.')end}end
local function fG(h)return function(k)if t(3)>1 then return b(false,'It did not go away, but it did not get worse.')end
if h==4 then k.mood=G((k.mood or 60)-8,0,100);k.stress=H(100,k.stress+6);return b(false,'In the evening you shouted at the coat stand. It kept silent, the neighbours did not.')end
if h==1 then k.health=s(8,k.health-4);return b(false,'By evening it was worse. The body keeps a record.')end
k.health=s(8,k.health-3);return b(false,'It went dark before your eyes right on the stairs. You sat for a while and it passed.')end end
v.later('care_4 care_3 care_2 care_1',120,function()return v,al,fG end)local function cV(k,ac)if not k.alive or a.noEvents or a.Army and a.Army.f or not o.S(a.hero)or a.EduLaw.prisonDays>0 or v.q[1]or a.Way and a.Way.cur then return end
local B=o.city(a.hero);if not B or B.ghost then return end
for K,h in ipairs({1,4,3,2})do
if bv(k,h)and u()-(O.last[h]or-99)>=12 and u()-(O.any or-99)>=4 then
O.last[h],O.any=u(),u();v.push('care_'..h,{})if ac and not ac.stopReason then ac.stopReason=F(dB[h])..': '..dl(k,h)..'.'end
return
end
end
end
O.remedies=ej
c.reg('care',{reset=function()O.last,O.any,O.guest,O.cup,O.walk={},nil,nil,nil,nil end,day_step=cV,extra=function()return{l=O.last,a=O.any,g=O.guest}end,setExtra=function(x)O.last,O.any,O.guest=x.l or{},x.a,x.g end,screens={care=ap,nerves=co}})
end
do
local a=c.V
local N,H,s,y,G=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local o,aj,aA,v,Y,R,aY,_=a.World,a.Civic,a.Know,a.Scene,a.Politics,a.Town,a.Mayor,a.EduLaw
local function F(L)return b(L[1],L[2])end
local function u()return a.elapsed or 0 end
local function t(f)return v.dice(f)end
local U={}a.Purse=U
local r
local function aT()return{g={},t=0}end
r=aT()U.short=a.money
local cJ={care={{{false,'Doctors'},0.42,2.2},{{false,'Nurses, orderlies'},0.30,0.9},{{false,'Medicines, bandages'},0.16},{{false,'Repairs, heating, food'},0.12}},
edu={{{false,'Teachers'},0.62,1.3},{{false,'Caretakers'},0.12,0.6},{{false,'Books, heating, repairs'},0.26}},safe={{{false,'Policemen'},0.48,1.1},{{false,'Firemen'},0.26,1},{{false,'Cars, uniforms, radios'},0.26}},
clean={{{false,'Fitters, engineers'},0.28,1.1},{{false,'Sweepers, dustmen'},0.34,0.65},{{false,'Pipes, pumps, lorries'},0.38}},road={{{false,'Road workers'},0.46,0.9},{{false,'Gravel, asphalt, rollers'},0.54}},
social={{{false,'People on benefit'},0.72,0.25},{{false,'Carers, tutors'},0.16,0.8},{{false,'Food, coal for shelters'},0.12}},}U.STAFF=cJ
local function a_(X)for K,bV in ipairs(aY.LINES)do if bV[1]==X then return bV end end end
function U.staff(e,X,h)local l,a5=cJ[X][h],aY.cost(e,a_(X))local V=a5*l[2]if not l[3]then return nil,nil,y(V)end
local aH=s(1,y(Y.flow(e).wage*l[3]))return V>0 and s(1,y(V/aH))or 0,aH,y(V)end
function U.doctors(e)
local B=o.Cities()[e]if(B.d and B.d.doctors or 0)<=0 then return 0 end
return(U.staff(e,'care',1))end
U.sum=0
local function dc(...)return(c.F[7019]or c.cold(7019,function()return b,U,a,G,N,s,H end))(...)end
function U.noise(gN,f)return G(6+y(120*(f/s(1,gN))^0.7),7,100)end
function U.steal(...)return(c.F[7020]or c.cold(7020,function()return c,b,aY,U,Y,a,N,s,H end))(...)end
function U.term(e,gI)return a.Code.term(e,gI)end
function U.owed()return r.back and r.back[2]or 0 end
function U.clear()r.back=nil end
function U.owe(e,f)if f>0 then r.back={e,f}end end
function U.seize()local C,k=r.back,a.person
if not C then return 0 end
r.back=nil
local f=H(s(0,k.cash),C[2])if f<1 then return 0 end
k.cash=k.cash-f
if o.Cities()[C[1]]then local K,gL=Y.ensureCityGov(C[1]);Y.treasury[C[1]]=gL+f end
a.log(b(false,'Court'),b(false,'What was stolen went back to the treasury: ')..a.dollars(f)..'.')return f
end
local cK={{{false,'A night train, a false passport'},66,{false,'The passport belongs to a man with a moustache. You will have to grow one.'}},
{{false,'A smugglers\' boat'},84,{false,'Reliable, but they take a sixth of all you carry.'}},{{false,'An official visit'},78,{false,'Free and with a band. If nobody suspects you yet.'}},
}U.WAY=cK
function U.fare(h,e)if h==1 then return(Y.flow(e).wage)*6 elseif h==2 then return s(50,N(a.person.cash/6))end
return 0
end
function U.chance(h)return G(y((a.Odds.sneak(cK[h][2]))-aY.susp*(h==3 and 0.75 or h==1 and 0.35 or 0.2)),5,95)
end
function U.havens(...)return(c.F[7021]or c.cold(7021,function()return o end))(...)end
local function f0(b3)if a.Runs then a.Runs.cur=nil end;if a.Trip then a.Trip.cur=nil end
a.hero=o.cityHex(b3);a.sel,a.center=a.hero,a.hero
a.Items.onHexEnter(a.hero);a.Transit.syncHere();o.updateRoutes()aA.onArrive(b3);if a.Store.swapActiveTown then a.Store.swapActiveTown(b3)end
end
function U.flee(...)return(c.F[7022]or c.cold(7022,function()return c,b,_,aY,U,Y,r,a,o,t,N,H,f0,u end))(...)end
v.later('p_hunt',121,function()return b,_,U,r,v,a,t,N,s,H,u end)local eI={0.8,1,1.3,1.7,2,2.5}local function gP(e,f)return 7*math.log(1+f/(2*Y.flow(e).wage))/(eI[o.Cities()[e].class or 1]or 1)end
local bO={{50,{false,'your name on a plaque'}},{500,{false,'an honorary citizen'}},{5000,{false,'a street named after you'}}}
function U.given(e)return r.g[e]or 0 end
function U.rank(e,f)local n
for K,g in ipairs(bO)do if(f or U.given(e))>=g[1]*Y.flow(e).wage then n=g end end
return n
end
function U.note(...)return(c.F[7023]or c.cold(7023,function()return b,U,Y,r,F,a,o,s,H,y,gP end))(...)end
local dt={{'town',{false,'Treasury'},{false,'The town decides what to spend it on. The roads will show.'}},
{'care',{false,'Hospital'},{false,'Medicines, doctors, beds. Health care improves while the money lasts.'}},{'edu',{false,'Schools'},{false,'Books, stoves, teachers. Schools stay open while the money lasts.'}},
{'clean',{false,'Parks'},{false,'Trees, sweepers, clean water. The town is cleaner while the money lasts.'}},{'poor',{false,'The poor'},{false,'A soup kitchen and coal for winter. Not all say thanks, but all remember.'}},
}U.GIFT=dt
function U.weeks(e,X,f)local bV=a_(X);if not bV then return 0 end
local w=s(1,Y.base(e)*0.92*bV[3]*0.1)return H(104,N(f/w))end
function U.give(...)return(c.F[7024]or c.cold(7024,function()return c,aj,b,aY,U,Y,F,R,a,o,N,s,H,y end))(...)end
function U.go(f_,m)U.mode,U.arg,U.sum,U.way,U.to,U.from=f_,m,0,1,1,a.screen
U.back={a.screen,a.filter}a.err=nil;a.filter,a.page=1,1;a.screen='purse'end
local function eb()local C=U.back or{'politics'};a.screen=C[1];a.filter=C[2]end
local function aF(bh)return function()local ae,ab=bh();if not ae then a.err=ab or b(false,'Not now.')end end end
local function aN(I,m,C,w)a.text(16,I,m,292,18);if C then a.bold(312,I,C,152,19,true)end;if w then a.text(16,I+24,w,448,16)end end
local function cp(f)local i=string.format('%.1f',f):gsub('%.0$','');return b(false,i)..'%'end
local be={}function be.flow(...)return(c.F[7025]or c.cold(7025,function()return b,aY,U,Y,F,R,a,o,s,cp,aN end))(...)end
function be.line(...)return(c.F[7026]or c.cold(7026,function()return b,aY,U,Y,cJ,F,a,o,a_ end))(...)end
function be.steal(...)return(c.F[7027]or c.cold(7027,function()return b,aY,U,Y,a,s,dc,aF end))(...)end
function be.gift(...)return(c.F[7028]or c.cold(7028,function()return dt,b,U,F,a,a_,s,dc,aF end))(...)end
function be.great(...)return(c.F[7029]or c.cold(7029,function()return b,U,a,eb,s,dc end))(...)end
function be.flee(...)return(c.F[7030]or c.cold(7030,function()return b,aY,U,F,a,o,cK,G,aF end))(...)end
local function ap(...)return(c.F[7031]or c.cold(7031,function()return U,Y,R,a,o,be,eb end))(...)end
local function au(k)if r.back and not r.hunt and not _.legalCase and not a.jailed()then r.back=nil end
local A=r.hunt
if A and not a.noEvents and not a.jailed()and u()>=A[3]and o.S(a.hero)and o.Cities()[o.S(a.hero)].country~=A[1]then
if v.push('p_hunt',{c=o.S(a.hero),m=a.dollars(A[2]),s=A[2]})then A[3]=u()+45 end
end
end
c.reg('purse',{reset=function()r=aT();U.mode,U.sum,U.up,U.back=nil,0,nil,nil end,week_end=au,extra=function()return r end,setExtra=function(x)r=aT();for h,L in pairs(x)do r[h]=L end;local ag={};for h,L in pairs(r.g or{})do ag[tonumber(h)or h]=L end;r.g=ag end,
screens={purse=ap},})
end
do
local a=c.V
local N,H,s,y,G=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local o,_,T,v,aG,Y=a.World,a.EduLaw,a.Prison,a.Scene,a.Odds,a.Politics
local t=v.dice
local function F(L)return b(L[1],L[2])end
local function u()return a.elapsed or 0 end
local O={};a.Code=O
local ah,b6=365,99999
O.YEAR,O.EVER=ah,b6
function O.law(...)return(c.F[7032]or c.cold(7032,function()return a end))(...)end
local function cy(f,m,C,w)local ab,h=f%10,f%100;return f..' '..(ab==1 and h~=11 and m or ab>=2 and ab<=4 and(h<12 or h>14)and C or w)end
function O.span(J)if J>=90000 then return b(false,'for life')end
if J<60 then return J..b(false,' days')end
local I=N(J/ah);local ab=N((J-I*ah)/30.5)local i=I>0 and(a.ru and cy(I,'год','года','лет')or I..(I==1 and' year'or' years'))or''if ab>0 and I<10 then i=i..(i~=''and' 'or'')..(a.ru and ab..' мес.'or ab..(ab==1 and' month'or' months'))end
return i
end
local an={{{false,'Murder'},15*ah,1},{{false,'Violent felony'},15*ah,1},{{false,'Armed raid'},6*ah},{{false,'Assault & raid'},2*ah},{{false,'An attempted raid'},300},{{false,'Robbery'},500},{{false,'Attempted robbery'},120},{{false,'Robbery and extortion'},4*ah},
{{false,'Extortion'},300},{{false,'Threats and extortion'},240},{{false,'Burglary'},270},{{false,'Illegal enterprise'},300},{{false,'Attempted bribery'},60},{{false,'Bribery'},150},{{false,'Corruption'},2*ah},
{{false,'Desertion'},2*ah,2},{{false,'Carrying stolen goods'},60},{{false,'Keeping stolen goods'},90},{{false,'Confession'},200},{{false,'A tip from a former partner'},ah},
}local function aJ(i)for K,h in ipairs(an)do if F(h[1])==i then return h end end end
function O.theft(e,f)local B=o.Cities()[e]local aH=s(500,(a.Civic.meanWeeklyWage(B)or 40)*52)return y(1.2*ah*(s(0,f)/aH)^0.5)end
function O.term(e,f)return G(O.theft(e,f),45,30*ah)end
function O.grand(e,f)return f>=Y.base(e)*2 end
function O.threat(...)return(c.F[7033]or c.cold(7033,function()return O,b,a,o,ah,N,H,y end))(...)end
function _.openCase(...)return(c.F[7034]or c.cold(7034,function()return _,T,a,o,N,aJ,s,H,u,y end))(...)end
function O.capital(S,aD)aD=aD or O.law(S.country)return aD.death and((S.kills or 0)>=2 or aD.harsh>=2 and(S.kills or 0)>=1 or S.war==1 or aD.harsh==3 and S.grand==1)or false
end
function O.range(S)local aD=O.law(S.country)local J=S.prisonDays*aD.k*O.soft(S)local m,C=y(J*0.75),y(J*1.25)local f8=C>aD.top*ah or(S.kills or 0)>=1
return H(m,aD.top*ah),H(C,aD.top*ah),O.capital(S,aD)and'death'or f8 and aD.life and(C>aD.top*ah or(S.kills or 0)>=2 or aD.harsh>=2)and'life'or nil
end
function O.soft(S)local h=1
if S.hasLawyer then h=h*(S.star and 0.6 or 0.78)end
if S.speech then h=h*(S.speech>=26 and 0.6 or S.speech>=16 and 0.75 or S.speech>0 and 0.88 or 1.1)end
if S.plea=='guilty'then h=h*0.7 elseif S.plea=='back'then h=h*0.55 end
return h
end
function O.fee(S,b1)return y((35+H(S.prisonDays,25*ah)*0.25)/5)*5*(b1 and 4 or 1)end
local c7=_.mercy
function _.mercy(S)local f,aW=c7(S)local ag=S.prisonDays>10*ah and 0.45 or S.prisonDays>2*ah and 0.65 or S.prisonDays>200 and 0.85 or 1
if S.plea then ag=0 end
return y((f+(S.star and 10 or 0))*ag),aW
end
local function as(ac,i)a.log(b(false,'Court'),i);if ac then ac.stopReason=i end;a.err=i end
local function d6(...)return(c.F[7035]or c.cold(7035,function()return O,_,T,v,a,t,aJ,u end))(...)end
O.jail=d6
local function fW(S,aD)local f=S.kills or 0;return f>=2 and 50 or f==1 and(aD.harsh==3 and 35 or aD.harsh==2 and 14)or 0 end
function O.verdict(...)return(c.F[7036]or c.cold(7036,function()return O,b6,b,_,aG,T,a,ah,t,d6,fW,s,H,u,y,as end))(...)end
function _.hearing(k,ac)local S=_.legalCase
if not S or _.prisonDays>0 then return end
if o.C(a.hero)~=S.country then
if not S.absent and u()>=S.dueDay+30 then
S.absent=u();S.prisonDays=y(S.prisonDays*1.15)+7;S.fine=N(S.fine*1.5)if ac then ac.stopReason=b(false,'Tried in absence: a harsher sentence waits if you return.')end
elseif S.absent and not S.kills and u()>(tonumber(S.absent)or S.dueDay)+O.limit(S)then
_.legalCase=nil
as(ac,b(false,'The case is too old now: nobody at home is looking for you. The detective even sent a postcard.'))
end
return
end
if u()<S.dueDay then return end
if S.prisonDays>60 and not S.asked and not a.noEvents then
S.asked=1
if v.push('law_day',{c=S.cid,m=S.charge})then return end
end
O.verdict(k,ac)end
function O.limit(S)return G(S.prisonDays,3*ah,15*ah)end
v.later('law_day:must law_said:must:jail:quiet law_eve:must:jail:quiet',122,function()return b,_,aG,v,a,H end)local function by(f,i)T.kind,T.kill=nil,nil
T.total=T.served+f;_.prisonDays=s(1,f)a.log(b(false,'Court'),i);a.err=i
end
function O.appeal(...)return(c.F[7037]or c.cold(7037,function()return c,O,b,_,aG,T,a,ah,by,t,s,u,y end))(...)end
function O.appealFee(b1)return y((60+H(T.total,25*ah)*0.15)/5)*5*(b1 and 4 or 1)end
function O.appealOdds(b1)return G(14+_.countryLaw(T.co).courtIndep*3+(b1 and 22 or 0)+aG.s(4)*2,5,80)end
function O.begOdds()local k,I=a.person,T.served/ah
return G(y(6+I*3+aG.fame(o.S(a.hero))/8+(T.guard-50)/5+(k.vet and 8 or 0)-(T.kills or 0)*8+((k.mood or 50)>60 and 2 or 0)),2,70)
end
function O.beg(...)return(c.F[7038]or c.cold(7038,function()return c,O,b,_,aG,T,a,ah,by,N,s,u end))(...)end
function O.board()if T.kind=='death'then return b6 end
if T.kind=='life'then return O.law(T.co).board*ah end
return y(T.total*(T.total>8*ah and 0.66 or 0.5))end
function O.day(...)return(c.F[7039]or c.cold(7039,function()return b6,b,_,T,v,a,ah,by,t,s,u,y,as end))(...)end
function O.left()if T.kill then return b(false,'execution in days: ')..s(0,T.kill-u())end
if T.kind=='life'then return b(false,'for life · served ')..O.span(T.served)end
return b(false,'left ')..O.span(_.prisonDays)..b(false,' of ')..O.span(s(T.total,_.prisonDays+T.served))
end
local function dM()a.screen=a.jailed()and'prison'or'law'end
local function gf(...)return(c.F[7040]or c.cold(7040,function()return O,b,T,a,dM,u end))(...)end
local function fl(...)return(c.F[7041]or c.cold(7041,function()return O,b,F,a,o,ah,dM,s,H,y end))(...)end
function O.card(...)return(c.F[7042]or c.cold(7042,function()return c,O,b,_,aG,a,u end))(...)end
c.reg('code',{extra=function()return{k=T.kind,n=T.kills,c=T.crime,o=T.co,d=T.day,x=T.kill,a=T.app,b=T.beg,e=T.eve}end,
setExtra=function(x)T.kind,T.kills,T.crime,T.co,T.day,T.kill,T.app,T.beg,T.eve=x.k,x.n,x.c,x.o,x.d,x.x,x.a,x.b,x.e end,reset=function()T.kind,T.kills,T.crime,T.co,T.day,T.kill,T.app,T.beg,T.eve=nil,nil,nil,nil,nil,nil,nil,nil,nil end,
screens={plea=gf,law_code=fl},})
end
do
local a=c.V
local N,H,s,y,G=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,ar=a.L,a.roll
local o,aj,ai,v,bs,bK,aQ,aS,aB=a.World,a.Civic,a.Hero,a.Scene,a.Story,a.Events,a.Items,a.Week,a.Past
local t=v.dice
local function F(L)return b(L[1],L[2])end
local function u()return a.elapsed or 0 end
local function at(e)return o.title(o.Cities()[e])end
local function bI(k,bE,gB)k.mood=G((k.mood or 60)+bE,0,100);k.stress=G((k.stress or 0)+gB,0,100)end
local function bD(e,f)if a.Politics then a.Politics.addFame(e,f)end end
local ao
local function cR()return{hits={},plan=nil,met={}}end
ao=cR()local z={}a.Doom=z
function z.hits()return ao.hits end
local function bm(d3,ae,n)local bo,g={[d3]=0},{d3};local h=1
while g[h]do local p=g[h];h=h+1
if ae(p)then return p end
if bo[p]<(n or 1)then for J=1,6 do local Q=o.near(p,J);if Q and not bo[Q]then bo[Q]=bo[p]+1;g[#g+1]=Q end end end
end
end
local an={tsunami={{false,'Tsunami'},{false,'First the sea went out and the children ran to gather fish. Then it came back higher than the roofs. The lower town of {c} is gone.'},150,0.55,45,function(A)return bm(A,function(p)return o.W(p)==0 end)end},
quake={{false,'Earthquake'},{false,'Forty seconds. First the dishes rang, then they fell silent. In {c} one wall of three still stands.'},130,0.62,40,function(A)return bm(A,function(p)return o.T(p)==3 end,2)end},
volcano={{false,'An eruption'},{false,'The mountain the tourists climbed has woken. Over {c} it has been night for three days and grey snow falls.'},170,0.5,35,function(A)return bm(A,function(p)return o.T(p)==3 end)end},
storm={{false,'Hurricane'},{false,'The wind took the roofs off {c} and put them down in the next field, almost in order.'},60,0.85,25,function()return true end},blaze={{false,'The great fire'},{false,'It began in a candle store. By morning half of {c} was gone, and the chimneys stand like a forest.'},100,0.75,30,function(K,B)return B.class>=2 end},
dam={{false,'A burst dam'},{false,'The dam above {c} did not survive the spring. The water came at night and took bridges, gardens and ground floors.'},110,0.7,35,function(A)return bm(A,function(p)return o.W(p)and o.W(p)~=0 or o.T(p)==2 end)end},
stone={{false,'A meteorite'},{false,'At noon there were two suns over {c}. One fell on the market square. Professors are coming from all over the world.'},80,0.8,20,function(A)return ar(A,771,4)==1 end},
}local eP={'tsunami','quake','volcano','storm','blaze','dam','stone'}z.KIND=an
local function em(k,f)if k.energy<f+4 then a.err=b(false,'No strength left.');return false end;k.energy=k.energy-f;return true end
local eR={{{false,'Pull people out of the rubble (30 energy)'},function(k,af)
if not em(k,30)then return false end
local f=1+t(4);bD(af.cid,14);bI(k,12,8);ai.gainCraft(k,12,3)if aB then aB.add(b(false,'Disaster in ')..at(af.cid)..b(false,'. People you pulled from the rubble: ')..f..'.')end
a.err=b(false,'People you pulled out: ')..f..b(false,'. One asked if the table was laid.')end},{{false,'Save your own things'},function(k)ao.keep=u();bI(k,-6,4);a.err=b(false,'You carried out a suitcase, a cat and somebody\'s samovar.')end},
{{false,'Leave with the refugees'},function(k)k.satiety=s(10,(k.satiety or 50)-15);bI(k,-8,6);a.err=b(false,'The road is full of carts. Choose on the map where to go.')end},
}for h,J in pairs(an)do bK.KINDS[h]={weeks=4,care=-1,econ=-4,t=J[1],x=J[2],e={false,'The town lies in ruins for many months: half of the offices are closed, hands are needed, prices and people are angry.'},o=eR}end
function z.strike(aJ,e)local J,B,k=an[aJ],o.Cities()[e],a.person
if not J or not B or B.ghost then return false end
local d2=o.S(a.hero)==e and not(a.jailed and a.jailed())for p=#bs.mods,1,-1 do local ab=bs.mods[p];if ab.cid==e and ab.ruin then table.remove(bs.mods,p)end end
ao.hits[e]={k=aJ,d=u(),y=a.year,n=B.live or B.pop}bs.mods[#bs.mods+1]={cid=e,clean=-5,care=-5,safe=-3,econ=-26,left=J[3],total=J[3],ruin=1}B.basePop=B.basePop or B.pop;B.live=s(40,N((B.live or B.pop)*J[4]));B.pop=B.live;B.children,B.seniors=nil,nil
local bF=aQ.ownedHome[e];local cn
if bF then bF.cond=s(1,(bF.cond or 5)-3-t(4));bF.tenant=false;cn=b(false,'Your house is damaged.')end
for K,q in ipairs(a.Biz.firms)do if q.cid==e then q.cond=s(1,q.cond-4);q.stock=N(q.stock/3);q.idle=2;cn=b(false,'Your business has suffered.')end end
for K,w in ipairs(a.Know.contacts)do if w.cid==e then w.trust=G((w.trust or 20)+(d2 and 8 or 0),0,100)end end
bK.spawn(aJ,e)a.layerKey=nil
if cn then a.log(b(false,'Losses'),at(e)..': '..cn)end
if d2 then
if aQ.lease and aQ.lease.cid==e and t(2)==1 then aQ.lease=nil;aQ.syncHousing()end
local gw=a.Goods and a.Goods.has('safe')and 8 or 0
if t(100)<=J[5]-gw then k.health=s(4,k.health-14-t(16));a.Body.hurt(k,({'ribs','arm','leg','head'})[t(4)],F(J[1])..'.')end
if k.alive and t(100)<=2 then a.Body.die('luck',F(J[1])..b(false,'. The town had taken two hundred years to build.'));return true end
if aB then aB.add(F(J[1])..': '..at(e)..b(false,'. You were there.'),true)end
end
return true
end
function z.text(e)local A=ao.hits[e]if not A or aB.ruinLevel(e)<=0 then return nil end
return F(an[A.k][1])..', '..A.y,v.say(an[A.k][2],{c=e})..b(false,' Before that ')..a.num(A.n)..b(false,' people lived here.')
end
local f6=aB.ruinText
function aB.ruinText(e)local m,C=z.text(e);if m then return m,C end;return f6(e)end
v.later('dm_omen:thing dm_come',123,function()return b,ao,v,bs,a,o,t,bD,s,H,u,em,bI end)local f5=aQ.onHexEnter
function aQ.onHexEnter(A)f5(A)
local w=o.S(A);local g=w and ao.hits[w]if g and aB.ruinLevel(w)>25 and ao.met[w]~=g.d and g.d<u()then ao.met[w]=g.d;if v.push('dm_come',{c=w})then ao.door=true end end
end
function z.door()if ao.door then ao.door=nil;return v.q[1]~=nil end end
local function fo(k)
local l=ao.plan
if l then
if u()<l.d then return end
ao.plan=nil
if l.c==o.S(a.hero)and ao.warn then ao.warn=nil;bD(l.c,15)end
local fg=k.cash
z.strike(l.k,l.c)if k.alive and l.c==o.S(a.hero)and not(ao.keep and u()-ao.keep<15)then local f=H(N(fg*0.2),150);if f>0 then k.cash=k.cash-f;a.log(b(false,'Losses'),b(false,'Left under the rubble: ')..a.dollars(f))end end
return
end
if u()<60 or t(64)>1 or bK.pending then return end
local al=o.Cities()local e=t(7)==1 and o.S(a.hero)or t(#al)local B=al[e]if B.ghost or aB.ruinLevel(e)>0 then return end
local ae={}for K,h in ipairs(eP)do if an[h][6](B.cells[1],B)then ae[#ae+1]=h end end
if#ae==0 then return end
ao.plan={k=ae[t(#ae)],c=e,d=u()+7+t(7)}if e==o.S(a.hero)and t(3)>1 then v.push('dm_omen',{c=e})end
end
local Z={list={},next=90}local d={}a.Great=d
local aR={rail={{false,'A railway'},90,{false,'trains to the very town'},1840},
road={{false,'A highway'},70,{false,'a highway: faster and cheaper travel'},1900},dam={{false,'A dam with a power station'},110,{false,'work and light for the land'},1890},
light={{false,'A lighthouse'},40,{false,'a safe shore and trade'},0},mast={{false,'A radio tower'},60,{false,'fame travels further'},1922},air={{false,'An airport'},100,{false,'planes to the wide world'},1925},
stat={{false,'A monument'},35,{false,'pride and visitors with cameras'},0},park={{false,'A nature reserve'},45,{false,'clean air and silence'},1880},star={{false,'An observatory'},55,{false,'scholars, schools and clear nights'},0},
}local cH={'rail','road','dam','light','mast','air','stat','park','star'}d.WORK=aR
local eG={dam={econ=14,clean=-1},light={econ=6,safe=1},mast={econ=4},air={econ=6},stat={econ=5},park={clean=3,econ=2},star={econ=4,care=1},rail={econ=8},road={econ=6}}
function d.mast()for K,D in ipairs(Z.list)do if D.k=='mast'and D.e then return true end end end
local function ch(e,h)for K,D in ipairs(Z.list)do if D.c==e and(not h or D.k==h)then return D end end end
d.of=ch
local function dg(e,h)local A=o.cityHex(e)if h=='rail'or h=='road'then return A end
local en={};for K,D in ipairs(Z.list)do en[D.h]=true end
local function a6(p)if o.S(p)or o.W(p)~=nil or en[p]then return false end;for J=1,6 do local Q=o.near(p,J);if Q and o.road(p,Q)then return false end end;return true end
local es={light=function(p)return bm(p,function(Q)return o.W(Q)==0 end)end,star=function(p)return o.T(p)>=2 end,dam=function(p)return o.T(p)>=2 or bm(p,function(Q)return o.W(Q)end)end,park=function(p)return o.B(p)==1 or o.T(p)==3 end,air=function(p)return o.T(p)==1 end}
return bm(A,function(p)return a6(p)and(not es[h]or es[h](p))end,2)end
local function a8(e,h)return o.roadPath(o.cityHex(e),h=='rail'and function(p)local w=o.S(p);return w and w~=e and o.Cities()[w].station end or function(p)local w=o.S(p);return w and w~=e and o.Cities()[w].class>=H(3,o.Cities()[e].class+1)end)end
function d.fits(e,h)local B,D=o.Cities()[e],aR[h]if B.ghost or a.year<D[4]or ch(e,h)then return false end
if h=='rail'then return not B.station and a8(e,h)~=nil end
if h=='air'then return not B.air and B.class>=2 and dg(e,h)~=nil end
if h=='road'then return a8(e,h)~=nil end
return dg(e,h)~=nil
end
local function aE(D)return aR[D.k][2]end
function d.start(e,h,fZ)local D={k=h,c=e,h=dg(e,h),p=0,y=a.year,me=0,st=0,my=fZ or nil}Z.list[#Z.list+1]=D;a.layerKey=nil
a.log(b(false,'Great works'),F(aR[h][1])..': '..at(e)..b(false,'. The work has begun.'))
bK.news=F(aR[h][1])..': '..at(e)return D
end
local function dL(D)local B=o.Cities()[D.c]if D.k=='rail'then local g=a8(D.c,'rail');if D.r then g=D.r elseif g then D.r=g end;if g then o.layRail(g)end
elseif D.k=='air'then B.air,B.futureAir=true,nil
elseif D.k=='road'and not D.r then D.r=a8(D.c,'road');if D.r then o.paveRoad(D.r,4)end end
end
function d.name(D)return F(aR[D.k][1])..(D.nm and' «'..D.nm..'»'or'')end
local function bz(...)return(c.F[7043]or c.cold(7043,function()return aj,bK,b,d,aB,v,F,a,o,aR,dL,bD,at,bI end))(...)end
local function av(D,f)D.p=D.p+f;if D.p>=aE(D)and not D.e then bz(D)end end
function d.give(D,f)local k=a.person
if k.cash<f then a.err=b(false,'Not enough money.');return false end
return c.tx(function()k.cash=k.cash-f;D.me=D.me+N(f/40);a.Purse.note(D.c,f);a.err=b(false,'The money went into concrete. You are in the book of donors.');av(D,f/d.point(D.c));return true end)
end
function d.point(e)return a.Politics.big(e,100)end
function d.total(e,h)return aR[h][2]*d.point(e)end
function d.work(...)return(c.F[7044]or c.cold(7044,function()return c,ai,b,v,F,a,o,aR,aS,t,u,av,at end))(...)end
d.COST=600
function d.propose(...)return(c.F[7045]or c.cold(7045,function()return c,Z,b,d,a,bD,av end))(...)end
local function cT()for K,D in ipairs(Z.list)do if D.c==o.S(a.hero)and not D.e then return D end end end
local function gT(f)return function()local D=cT();if D then av(D,f)end end end
v.later('gw_open gw_find gw_risk gw_song',124,function()return b,v,a,o,t,bD,s,bI,gT end)local dF={dam={{-24,-12,-14,10,14,10,24,-12},{-20,-12,20,-12},{-12,-12,-9,9},{-4,-12,-3,9},{4,-12,3,9},{12,-12,9,9},{-18,15,-9,13,0,16,9,13,18,15},{-12,20,-4,18,4,20,12,18},{-6,-12,-6,-22,6,-22,6,-12}},light={{-6,14,-4,-12,4,-12,6,14,-6,14},{-6,-12,6,-12},{-4,-12,-4,-19,0,-24,4,-19,4,-12},{-5,4,5,4},{-5,-3,5,-3},{8,-16,24,-22},{8,-14,26,-13},{-8,-16,-24,-22},{-8,-14,-26,-13},{-16,16,-8,13,8,13,16,16}},
mast={{-12,16,0,-28,12,16},{-9,6,9,6},{-6,-5,6,-5},{-12,16,9,6,-6,-5,3,-15},{12,16,-9,6,6,-5,-3,-15},{7,-30,11,-25,7,-20},{-7,-30,-11,-25,-7,-20},{12,-34,18,-25,12,-16},{-12,-34,-18,-25,-12,-16}},air={{-26,12,26,12},{-26,17,26,17},{-18,14,-10,14},{-4,14,4,14},{10,14,18,14},{-20,-4,12,-10,20,-14,16,-6,-16,0,-20,-4},{2,-8,-8,-18,-4,-19,8,-9},{0,-4,-6,6,-2,6,7,-5}},
stat={{-12,16,12,16,12,11,-12,11,-12,16},{-7,11,-7,-2,7,-2,7,11},{-3,-2,-4,-14,-1,-18,3,-15,3,-2},{3,-14,12,-24},{-4,-12,-9,-5},{-2,-18,-2,-23,2,-23,2,-18}},park={{-20,14,20,14},{-14,14,-14,2},{-20,4,-14,-14,-8,4,-20,4},{14,14,14,4},{8,6,14,-10,20,6,8,6},{-4,14,-4,4,-8,0,-9,-5},{-4,4,4,3,5,14},{4,3,7,-2,11,-3},{7,-2,5,-8}},
star={{-14,14,-14,0,14,0,14,14,-14,14},{-13,0,-11,-9,-5,-15,5,-15,11,-9,13,0},{2,-14,12,-26,16,-22,7,-12},{-3,14,-3,6,3,6,3,14},{-20,-20,-20,-14},{-23,-17,-17,-17},{22,-34,22,-28},{19,-31,25,-31}},}local dG={dam={{-24,-14,48,4},{-6,-22,12,8},{-18,-10,3,12},{15,-10,3,12}},light={{-5,-19,10,3},{-5,-3,10,7},{-3,-26,6,3}},
mast={{-3,12,6,5},{-1,-31,3,6}},air={{-6,14,12,2},{-14,-4,20,3}},stat={{-12,12,24,4},{-3,-14,6,12},{-7,-1,3,12}},park={{-15,4,3,10},{13,6,3,8},{-4,3,9,3}},star={{-14,3,5,11},{9,3,5,11},{-13,-1,26,3}},crane={{-13,-24,3,40},{-18,-27,9,5},{8,-10,9,7},{8,5,10,5}},
}local dp={{-12,16,-12,-24,18,-24},{-12,-16,-4,-24},{-18,-24,-12,-24},{12,-24,12,-10},{8,-10,16,-10,16,-4,8,-4,8,-10},{-2,16,-2,4,18,4,18,16},{-2,10,18,10},{8,4,8,16},{-20,16,22,16}}local e4={{-22,-16,-18,-24,-20,-32,-14,-40},{-14,-18,-11,-26,-13,-34},{18,-14,21,-22,18,-30,22,-38}}
function d.sign(h,x,I,bp)for K,g in ipairs(dF[h]or dp)do bp(x,I,g)end
for K,g in ipairs(dG[h]or dG.crane)do a.ink(x+g[1],I+g[2],g[3],g[4])end
end
function d.busy(p)for K,D in ipairs(Z.list)do if D.h==p then return true end end end
local function ge(x,I,g)for h=1,#g-3,2 do a.line(x+g[h],I+g[h+1],x+g[h+2],I+g[h+3])end end
function d.mark(p,x,I,bp)for K,D in ipairs(Z.list)do if D.h==p then
local i=not D.e and dp or dF[D.k]if i then
local dV,dW=0,0
if D.k=='rail'or D.k=='road'then dV,dW=-30,12 else a.cut(x-24,I-20,48,38)end
d.sign(not D.e and'crane'or D.k,x+dV,I+dW,bp)end
end end
local w=o.S(p)if w and aB.ruinLevel(w)>10 then
for K,g in ipairs(e4)do bp(x,I,g)end
a.cut(x+4,I-14,13,15);bp(x,I,{3,-14,6,-9,4,-5,9,-2,8,2,17,1,15,-6,18,-10});bp(x,I,{6,2,15,-9});bp(x,I,{8,-8,14,2})end
end
function d.note(p)for K,D in ipairs(Z.list)do if D.h==p and not o.S(p)then return d.name(D)..', '..at(D.c)..'. '..(D.e and b(false,'Opened in ')..D.e..b(false,'. Gives: ')..F(aR[D.k][3])or b(false,'Under construction, ready: ')..H(99,N(D.p/aE(D)*100))..'%')..'.'end end
end
local function au(k)if not a.noEvents and k.alive then fo(k)end
for K,D in ipairs(Z.list)do if not D.e then av(D,(0.5+o.Cities()[D.c].class*0.22)*(aB.ruinLevel(D.c)>30 and 0.3 or 1))end end
if a.noEvents or u()<Z.next then return end
Z.next=u()+420+t(420)
local a0=0;for K,D in ipairs(Z.list)do if not D.e then a0=a0+1 end end
if a0>=3 or#Z.list>=24 then return end
for K=1,12 do
local e=t(5)<=2 and o.S(a.hero)or t(#o.Cities());local h=cH[t(#cH)]if d.fits(e,h)and not(ch(e)and not ch(e).e)then d.start(e,h);return end
end
end
local function fj(B)for K,D in ipairs(Z.list)do if D.c==B.id then
local ag=D.e and eG[D.k]or{econ=7}B.econMod=(B.econMod or 0)+ag.econ
for K,x in ipairs({'clean','care','safe'})do if ag[x]and B.d[x]then B.d[x]=G(B.d[x]+ag[x],1,10)end end
end end
end
local function ap(...)return(c.F[7046]or c.cold(7046,function()return Z,b,d,cH,F,a,o,aR,N,H,aE,u,ge,at end))(...)end
c.reg('great',{reset=function()ao=cR();Z={list={},next=90};d.sel,d.c=nil,nil end,week_end=au,city_mod=fj,extra=function()return{q=ao,g=Z}end,setExtra=function(x)ao=cR();for h,L in pairs(x.q or{})do ao[h]=L end
Z=x.g or{list={},next=u()+90};Z.list=Z.list or{};d.sel,d.c=nil,nil
if#o.Cities()>0 then for K,D in ipairs(Z.list)do if D.e then dL(D)end end end
end,deal_cards=function(am)am[#am+1]={b(false,'Great works of the land'),function()d.sel=nil;a.open('great',1)end}end,screens={great=ap},})
end
do
local a=c.V
local N,H,s,y,G=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local o,ai,v=a.World,a.Hero,a.Scene
local t=v.dice
local function F(L)return b(L[1],L[2])end
local cA={{false,'An octopus has three hearts and blue blood.'},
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
local function f4(...)return(c.F[7047]or c.cold(7047,function()return b,a,o,t end))(...)end
function d.take()E.n=E.n%#cA+1;return E.n%4==0 and f4()or F(cA[(E.n*17+(a.seed or 1))%#cA+1])end
function d.line()local D=N((a.elapsed or 0)/7);if E.w~=D or not E.s then E.w,E.s=D,d.take()end;return E.s end
local r={{{false,'A fellow traveller'},{false,'A stranger on the bench knows an odd thing: "{n}" He watches whether you believe it.'},true,
{{false,'Tell one of your own'},{mood=8,fame=1},{false,'He wrote it on his cuff.'}},{{false,'Bet $2 on it'},{cash=-2,mood=4},{false,'You went to the library. He was right.'}}},
{{false,'Somebody else\'s umbrella'},{false,'In the morning you took an umbrella in the hall. In the evening you saw it was not yours. A note in the handle: "Return it, it is used to me."'},nil,
{{false,'Return it'},{mood=8,fame=2},{false,'The owner gave you yours. It was used to you too.'}},{{false,'Keep it'},{mood=2,stress=3},{false,'It opens when it likes.'}}},
{{false,'The circus passed'},{false,'An elephant was led down the main street. It stopped at the bakery and stood until they brought a bun.'},nil,
{{false,'Buy it another · $1'},{cash=-1,mood=12},{false,'It put its trunk on your shoulder. The shoulder remembers.'}},{{false,'Go about your business'},{stress=-2},{false,'The elephant was going the same way on business.'}}},
{{false,'A bottle'},{false,'A bottle in a ditch, a map in the bottle: your town, a cross, the words "it was good here".'},nil,{{false,'Find the place'},{mood=12,energy=-10,stress=-8},{false,'A bench, a view of the river, nobody. It was good.'}},{{false,'Dig under the cross'},function(k)if t(3)==1 then k.cash=k.cash+22;return b(false,'A tin and $22. And one more map.')end;k.energy=s(0,k.energy-14);return b(false,'The worms watched with respect.')end}},
{{false,'The post office cat'},{false,'The cat lay down on your letter and will not move. The postmaster says: "He sorts. So it should not be sent."'},nil,
{{false,'Trust the cat'},{mood=7,stress=-6},{false,'A week later you were glad it was not sent.'}},{{false,'Send a telegram · $2'},{cash=-2,mood=3},{false,'The cat lay down on the operator.'}}},
{{false,'A raffle'},{false,'A drum turns in the square. First prize: a live goose. Second prize: two geese.'},nil,{{false,'A ticket for $2'},function(k)if k.cash<2 then a.err=b(false,'You have no $2.');return false end;k.cash=k.cash-2;local n=t(10);if n==1 then k.cash=k.cash+45;return b(false,'You won money, $45. The geese looked relieved.')elseif n<5 then k.rations=(k.rations or 0)+3;return b(false,'A goose. It became three dinners and a long regret.')end;return b(false,'Nothing. The goose winked.')end},{{false,'Just watch'},{mood=5},{false,'Second prize went to the man who had won the first.'}}},
{{false,'The night tuner'},{false,'At two in the night somebody tunes a piano in the empty house opposite. The same note, each time a little truer.'},nil,
{{false,'Go up to the window'},{mood=10,energy=-6},{false,'Nobody there, but the key was still going down.'}},{{false,'Listen and fall asleep'},{energy=12,stress=-10},{false,'In the morning you woke up in tune.'}}},
{{false,'The tower clock'},{false,'The tower clock struck thirteen. The town decided to call that hour a gift.'},nil,{{false,'Spend it asleep'},{energy=15},{false,'The best hour of the month.'}},{{false,'Spend it on a walk'},{mood=12,stress=-6},{false,'Everyone walked and said hello. Tomorrow they will pretend it never was.'}}},
{{false,'A photographer'},{false,'A photographer asks you to stand with a strange family: to make the number even.'},nil,{{false,'Stand with them'},{mood=9,fame=1},{false,'They sent the picture. On the back: "uncle, Peter, we think".'}},{{false,'Decline'},{stress=-1},{false,'They put a chair in your place. It came out best of all.'}}},
{{false,'A duel at chess'},{false,'An old man in the yard has waited for a rival since spring. The board is set, white to move, a nest on the rook.'},nil,
{{false,'Sit down to play'},function(k)if t(12)<=k.stats[4]then k.mood=G((k.mood or 60)+12,0,100);return b(false,'You won without moving the rook. He shook hands with you and the bird.')end;k.mood=G((k.mood or 60)+5,0,100);return b(false,'Mate. "Come in autumn, the chicks will be gone."')end},{{false,'Feed the bird'},{mood=6},{false,'The old man counted it as a move.'}}},
{{false,'A case at the station'},{false,'A porter handed you a case and ran off. Inside are forty left gloves.'},nil,{{false,'Take it to lost property'},{mood=5,fame=2},{false,'Forty right ones have lain there for three years.'}},{{false,'Sell them at the market'},{cash=11,stress=2},{false,'A one-armed man bought them without bargaining.'}}},
{{false,'A snowman'},{false,'At night a snowman appeared in the yard in your hat. The hat is on your head. Now there are two.'},'winter',{{false,'Say hello'},{mood=10},{false,'By spring he had lost weight but kept his bearing.'}},{{false,'Swap hats'},{mood=6,health=1},{false,'His hat is warmer.'}}},
{{false,'Falling stars'},{false,'August, the sky is falling. The neighbours sit on the roof and nobody says what they wished.'},'august',{{false,'Wish for money'},function(k)local f=t(12);k.cash=k.cash+f;return b(false,'In the morning an old coat gave up ')..a.dollars(f)..'.'end},{{false,'Wish for peace'},{stress=-20,mood=8},{false,'It came true at once and lasted until morning.'}}},
}for h,J in ipairs(r)do v.add({['fc_'..h]={thing=true,t=J[1],x=J[2],o={J[4],J[5]}}})end
local function au(k)if not k.alive then return end
if a.noEvents or v.q[1]or not o.S(a.hero)or a.jailed and a.jailed()or(a.elapsed or 0)<(E.next or 20)or a.Trip and a.Trip.away()then return end
E.next=(a.elapsed or 0)+28+t(30)E.seen=E.seen or{}for K=1,8 do
local h=t(#r);local D=r[h][3];local ab=a.current()if not E.seen[h]and(D~='winter'or(ab==12 or ab<=2)and a.heat(a.hero)<=2)and(D~='august'or ab==8)then
local f=0;E.seen[h]=true;for K in pairs(E.seen)do f=f+1 end;if f>=#r-2 then E.seen={[h]=true}end
v.push('fc_'..h,{n=D==true and d.take()or nil});return
end
end
end
local function cV()if E.y==a.year then return end
if not E.y then E.y=a.year;return end
if a.current()<3 then return end
E.y=a.year
for K,I in ipairs(ah)do if I[1]==a.year then a.log(b(false,'The world'),b(I[2],I[3]));if a.Events then a.Events.news=b(I[2],I[3])end end end
end
c.reg('facts',{reset=function()E={n=0}end,week_end=au,day_step=cV,extra=function()return E end,setExtra=function(x)E=x or{};E.n=E.n or 0 end})
end
do
local a=c.V
local N,H,s,y,G=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,ar=a.L,a.roll
local o,aj,ai,v,aS=a.World,a.Civic,a.Hero,a.Scene,a.Week
local t=v.dice
local function F(L)return b(L[1],L[2])end
local function u()return a.elapsed or 0 end
local r
local function aT()return{own={},ipo={}}end
r=aT()local d={}a.Stock=d
function d.get()return r end
local ew={{false,'Dawn'},{false,'Progress'},{false,'Titan'},{false,'Lind Brothers'},{false,'North'},{false,'Phoenix'},{false,'Orion'},{false,'Hope'},{false,'Granite'},{false,'Mercury'},{false,'Atlas'},{false,'Sunrise'}}
local dA={{false,'crown'},{false,'lira'},{false,'thaler'},{false,'franc'},{false,'dinar'},{false,'peso'},{false,'ducat'},{false,'mark'}}local function dP(f)return'$'..N(f/100)..'.'..string.format('%02d',f%100)end
function d.name(m)
if m.k=='co'then return'«'..F(ew[m.b])..'»'end
if m.k=='fx'then return F(dA[(m.c-1)%#dA+1])..' · '..o.title(o.Countries()[m.c])end
return m.k=='bond'and b(false,'State loan')or m.k=='fund'and b(false,'Whole market fund')or b(false,'Digital coin')
end
local function dJ(m)if m.k=='co'then return o.product(o.Cities()[m.c],m.u)..', '..o.title(o.Cities()[m.c])end
return m.k=='fx'and b(false,'currency')or m.k=='bond'and b(false,'4% a year, a steady price')or m.k=='fund'and b(false,'a little of every plant')or b(false,'rests on a word of honour')
end
local function cZ()if not r.a then
r.a={{k='bond',p=2500,v=2500,h={2500}}}local bo,f={},#o.Cities()for g=1,f do local w=(ar(g,901,f)+g*7)%f+1;local B=o.Cities()[w]if#r.a<11 and not bo[w]and not B.ghost and B.items and B.items[1]then
bo[w]=true;local L=800+ar(w,902,40)*100
r.a[#r.a+1]={k='co',c=w,u=1,b=#r.a,p=y(L*(70+ar(w,903,70))/100),v=L,h={}}end end
if#r.a>4 then r.a[4].x=u()+250+t(300)end
end
local function bA(h)for K,m in ipairs(r.a)do if m.k==h then return true end end end
local function aw(h,w,L)r.a[#r.a+1]={k=h,c=w,p=L,v=L,h={}}end
if a.year>=1971 and not bA('fx')then for w=1,H(6,#o.Countries())do aw('fx',w,40+ar(w,905,30)*12)end end
if a.year>=1976 and not bA('fund')then aw('fund',nil,5000)end
if a.year>=2010 and not bA('coin')then aw('coin',nil,900)end
end
function d.fee()local B=o.city(a.hero)
if a.year>=1998 then return 3 elseif B and not B.ghost and B.class>=3 then return 10 elseif a.year>=1905 and B and not B.ghost then return 25 end end
local eH={{false,'won an order from the navy'},{false,'hired a night shift'},{false,'made a novelty, sold out before noon'},{false,'paid off its debts'}}
local eu={{false,'a fire in the warehouse'},{false,'the director left no address'},{false,'a whole batch was sent back'},{false,'the workers stopped the machines'}}
local function gA(k)cZ()local dR=t(420)==1
local V,bw=0,0
for K,m in ipairs(r.a)do
local b4=m.p
if m.k=='co'then
local B=o.Cities()[m.c];local aC=aj.econState(B).id
m.v=s(60,y(m.v*(10000+({boom=m.v<20000 and 14 or 4,stable=6,stagnant=-3,decline=-25})[aC]+t(131)-66)/10000))
if a.Doom and a.Doom.hits()[m.c]and u()-a.Doom.hits()[m.c].d<7 then m.v=y(m.v*0.5);m.p=y(m.p*0.6)end
if t(60)==1 then local dk=t(2)==1;m.v=y(m.v*(dk and 1.2 or 0.8));m.p=y(m.p*(dk and 1.1 or 0.88));r.news={d=u(),s=d.name(m)..': '..F((dk and eH or eu)[t(4)])}end
if m.x then m.p=y(m.p*1.008)+1
if u()>m.x then m.p,m.v,m.x,m.dead=4,60,nil,true;r.news={d=u(),s=d.name(m)..b(false,': there was no plant. Only a gate and a sign.')}end
else m.p=m.p+y((m.v-m.p)*0.05)end
m.p=s(4,y(m.p*(970+t(59))/1000));V=V+m.p;bw=bw+1
elseif m.k=='fx'then m.v=G(y(m.v*(995+t(9))/1000),10,4000);if t(220)==1 then m.v=y(m.v*0.6);r.news={d=u(),s=d.name(m)..b(false,': devalued by decree, on a Friday evening.')}end;m.p=s(5,m.p+y((m.v-m.p)*0.3)+t(5)-3)
elseif m.k=='coin'then m.p=G(y(m.p*(860+t(287))/1000),20,900000)end
if dR and m.k~='bond'and m.k~='fx'then m.p=s(4,y(m.p*0.62))end
m.h[#m.h+1]=b4;if#m.h>24 then table.remove(m.h,1)end
end
for K,m in ipairs(r.a)do if m.k=='fund'and bw>0 then local ab=V/bw;if r.mean then m.p=s(50,y(m.p*G(ab/r.mean,0.5,1.5)))end end end
r.mean=bw>0 and y(V/bw)or nil
if dR then r.news={d=u(),s=b(false,'The exchange has crashed. Brokers are counting what a pencil costs.')}end
if r.news and r.news.d==u()and next(r.own)then a.log(b(false,'Exchange'),r.news.s)end
r.q=(r.q or 0)+1
if r.q>=13 then r.q=0;local aM=0
for p,j in pairs(r.own)do local m=r.a[p];if m and j.n>0 then if m.k=='bond'then aM=aM+j.n*25 elseif m.k=='co'and not m.dead and not m.x then aM=aM+j.n*m.v*0.009 elseif m.k=='fund'then aM=aM+j.n*m.p*0.007 end end end
aM=y(aM/100);if aM>0 then k.cash=k.cash+aM;a.log(b(false,'Exchange'),b(false,'Dividends and interest: ')..a.dollars(aM)..'.')end
end
end
function d.buy(...)return(c.F[7048]or c.cold(7048,function()return c,ai,b,d,r,a,t,N,H end))(...)end
function d.sell(...)return(c.F[7049]or c.cold(7049,function()return c,b,d,r,a,N,s,y end))(...)end
function d.look(p)local m,k=r.a[p],a.person
if o.S(a.hero)~=m.c then a.err=b(false,'The plant is in ')..o.title(o.Cities()[m.c])..'.';return false end
if not aS.spend(120)then return false end
return c.tx(function()m.s=u();m.r=m.x and 0 or y(m.v*100/m.p);k.energy=s(0,k.energy-8);return true end)
end
function d.seen(...)return(c.F[7050]or c.cold(7050,function()return b,u end))(...)end
function d.expose(p)local m,k=r.a[p],a.person
if not(m.x and m.s and u()-m.s<=120)then return false end
return c.tx(function()m.p,m.v,m.x,m.dead=4,60,nil,true;k.cash=k.cash+60;a.Politics.addFame(o.S(a.hero)or m.c,10);a.err=b(false,'The paper printed the photo of the fence. You get $60 and fame +10.');if a.Past then a.Past.add(b(false,'You exposed a plant that never was: ')..d.name(m)..'.')end;return true end)
end
function d.worth(q)return s(0,a.Biz.liquidationValue(q))+s(0,y((r.avg and r.avg[q.id]or q.lastProfit or 0)*45))end
function d.issue(...)return(c.F[7051]or c.cold(7051,function()return c,b,d,r,a,y end))(...)end
function d.buyback(q)local g,k=r.ipo[q.id],a.person;local w=y(d.worth(q)*g.s/100*1.1)if k.cash<w then a.err=b(false,'You need ')..a.dollars(w)..'.';return false end
return c.tx(function()k.cash=k.cash-w;r.ipo[q.id]=nil;return true end)end
local gu=a.Biz.closeAndSellFirm
function a.Biz.closeAndSellFirm(d5)local q=a.Biz.firms[d5];local g=q and r.ipo[q.id];local D=g and a.Biz.liquidationValue(q)local ae,aM=gu(d5)if ae and g then a.person.cash=s(0,a.person.cash-y(D*g.s/100));r.ipo[q.id]=nil end
return ae,aM
end
local function fR(k,ac)r.avg=r.avg or{}for h=#a.Biz.firms,1,-1 do local q=a.Biz.firms[h]r.avg[q.id]=y((r.avg[q.id]or q.lastProfit or 0)*0.85+(q.lastProfit or 0)*0.15)local g=r.ipo[q.id]if g then
local ci=y(s(0,q.lastProfit or 0)*g.s/100);local m=H(ci,s(0,q.cash));q.cash=q.cash-m;k.cash=s(0,k.cash-(ci-m))
g.m=G(g.m+((q.lastProfit or 0)>0 and 1 or-3),0,100)if g.s>50 and g.m<15 then
local i=q.name..b(false,': the shareholders removed you and paid you your part.');a.Biz.closeAndSellFirm(h);a.log(b(false,'Exchange'),i);if ac then ac.stopReason=i end
elseif not a.noEvents and not v.q[1]and t(40)==1 and o.S(a.hero)then v.push('sx_meet',{f=q.id,n=q.name})end
end
end
end
local function bE(m,f)local g=r.ipo[m.f];if g then g.m=G(g.m+f,0,100)end end
v.later('sx_meet sx_tip',125,function()return b,r,v,a,t,cZ,N,s,H,bE,y end)local function dQ(m,x,I,D,A)local f=#m.h+1;local bk,bB=m.p,m.p
for K,g in ipairs(m.h)do bk,bB=H(bk,g),s(bB,g)end
if bB-bk<m.p*0.06 then bk,bB=bk-m.p*0.05,bB+m.p*0.05 end
local cq,df
for h=1,f do local g=m.h[h]or m.p;local cL,cM=x+y((h-1)*D/s(1,f-1)),I+A-y((g-bk)*A/s(1,bB-bk));if cq then a.line(cq,df,cL,cM);a.line(cq,df+1,cL,cM+1)end;cq,df=cL,cM end
end
local function cp(m)local j=m.h[s(1,#m.h-3)]or m.p;local f=y((m.p-j)*100/s(1,j));return(f>0 and'+'or'')..f..'%'end
local function fz(...)return(c.F[7052]or c.cold(7052,function()return b,d,r,a,o,dJ,dP,dQ,N,u,cp end))(...)end
local function ap(...)return(c.F[7053]or c.cold(7053,function()return b,d,r,a,dJ,dP,dQ,fz,cZ,N,u,cp,y end))(...)end
c.reg('stock',{reset=function()r=aT()end,week_end=function(k,ac)
if not k.alive then return end
gA(k);fR(k,ac)if next(r.own)and not a.noEvents and not v.q[1]and t(30)==1 and d.fee()and o.S(a.hero)then local p=1+t(H(9,#r.a-1));if r.a[p].k=='co'and not r.a[p].dead then v.push('sx_tip',{i=p,n=d.name(r.a[p])})end end
end,extra=function()return r end,setExtra=function(x)r=aT();for h,L in pairs(x)do r[h]=L end end,deal_cards=function(am)am[#am+1]={b(false,'The exchange: shares, loans, currencies'),function()r.i=nil;a.open('stock',1)end}end,
screens={stock=ap},})
end
do
local a=c.V
local H,s,G=c.math.min,c.math.max,c.math.clamp
local b,ar=a.L,a.roll
local o,aj,R,bu,v=a.World,a.Civic,a.Town,a.Works,a.Scene
local t=v.dice
local function F(L)return b(L[1],L[2])end
local function u()return a.elapsed or 0 end
local aa={log={}}local d={}a.Alive=d
local cG={{false,'A monument to the station cat'},{false,'A monument to the unknown street sweeper'},{false,'A bronze rider without a horse'},{false,'A monument to the first tram'},
{false,'A girl with an umbrella'},{false,'A monument to the letter Yo'},{false,'The granite loaf'},{false,'A monument to those who wait'}}function d.monument(f)return F(cG[(f-1)%#cG+1])end
local dC={flat={false,'a block of flats'},bc={false,'a business centre'},['13']={false,'a new plant'},sq={false,'a square'},['9']={false,'a monument'}}local cc={[13]={false,'a plant'},[19]={false,'a shop'},[20]={false,'an office'}}
local function b_(e)local n=R.own[e];if not n then n={};R.own[e]=n end;return n end
local function a1(e,c0)local aV=R.plan(e);local aq={}for p=1,aV.n do if c0(aV[p],p)then aq[#aq+1]=p end end
if#aq>0 then local p=aq[t(#aq)];return p,aV[p]end
end
local function as(e,i)table.insert(aa.log,1,{c=e,d=u(),s=i});aa.log[13]=nil
if e==o.S(a.hero)then a.log(b(false,'The town'),i)end
end
local function cS(e,p,X)local c8=X=='9'and t(#cG)or nil
b_(e)[p]={k='m',s=X,w=({['9']=6,sq=5,flat=14,bc=20})[X]or 16,ci=1,mn=c8}
return c8 and d.monument(c8)or F(dC[X])end
local function d0(j)return j.t=='park'or j.t=='own'and j.o.k=='m'and not j.o.w and(j.o.s=='park'or j.o.s=='sq'or j.o.s=='9')or j.t=='obj'and j.k==9 and j.u>1 end
local function cP(j)return j.t=='free'or j.t=='ruin'or j.t=='field'or j.t=='wood'or j.t=='own'and j.o.k=='clear'end
local function et(e)local w=o.Cities()[e].class
local ak={'flat'}if w>=2 then ak[2]='13'end
if w>=3 and a.year>=1925 then ak[#ak+1]='bc';ak[#ak+1]='bc'end
return ak[t(#ak)]end
function d.replace(e,p,X)local j=R.plan(e)[p]if not j or not d0(j)then return end
local b4=a.lower(R.nameOf(e,p))bu.drop(e,j);local i=cS(e,p,X)as(e,b(false,'Pulled down: ')..b4..b(false,'. In its place comes ')..i..'.')R.touch();aj.refresh()end
local aX={}function aX.fix(e)
local p,j=a1(e,function(j)return j.t=='house'and(j.c or 5)<=6 end);if not p then return end
b_(e)[p]={k='alt',tt='house',cc=H(10,(j.c or 5)+3)}return b(false,'An old house was repaired. The tenants look for their windows.')
end
function aX.new(e)local p=a1(e,cP);if p then return b(false,'Work began: ')..cS(e,p,et(e))..'.'end end
function aX.mon(e)local p=a1(e,cP);if p then return b(false,'Soon to open: ')..cS(e,p,t(2)==1 and'9'or'sq')..'.'end end
function aX.open(e)for h,J in pairs(bu.gone[e]or{})do local f=tonumber(h:match('^(%d+):'))if J~='x'and cc[f]then bu.gone[e][h]=nil;return b(false,'Open again: ')..F(cc[f])..'.'end end
end
function aX.green(e)local p,j=a1(e,d0);if not p then return end
local X=et(e)if e==o.S(a.hero)and not a.noEvents and not v.q[1]and not(a.jailed and a.jailed())then v.push('al_green',{c=e,i=p,k=X,m=F(dC[X]),n=R.nameOf(e,p)});return end
d.replace(e,p,X)end
function aX.void(e)local p=a1(e,function(j)return j.t=='house'and(j.c or 5)<=7 end);if not p then return end
b_(e)[p]={k='alt',tt='ruin'}return b(false,'One more house stands empty. Boards in the windows, a cat on the steps.')end
function aX.worn(e)local p,j=a1(e,function(j)return j.t=='house'and(j.c or 5)>=4 end);if not p then return end
b_(e)[p]={k='alt',tt='house',cc=s(1,(j.c or 5)-2)}end
function aX.shut(e)local p,j=a1(e,function(j)return j.t=='obj'and j.open and cc[j.k]and j.u>1 end);if not p then return end
bu.gone[e]=bu.gone[e]or{};bu.gone[e][j.k..':'..j.u]=u()
return b(false,'Abandoned: ')..F(cc[j.k])..b(false,'. The watchman stayed, out of habit.')end
function aX.lose(e)local p,j=a1(e,function(j)return j.t=='own'and j.o.k=='m'and j.o.ci and not j.o.w and(j.o.s=='9'or j.o.s=='sq')end);if not p then return end
local i=a.lower(R.nameOf(e,p));b_(e)[p]={k='clear'}return b(false,'Taken apart for stone: ')..i..'.'end
local du,dn={'fix','fix','new','new','mon','open','green'},{'void','shut','worn','worn','lose'}function d.change(e,aP)
local B=o.Cities()[e]if not B or B.ghost then return end
local aC=aj.econState(B).id
local f=0;for K,j in pairs(R.own[e]or{})do if j.k=='alt'or j.ci then f=f+1 end end
local cl=aC=='boom'or aC=='stable'and t(3)>1 or aC=='stagnant'and t(4)==1
aP=aP or cl and du[t(#du)]or not cl and dn[t(#dn)]
if f>=16 and aP~='green'and aP~='lose'and aP~='open'then return end
if aP=='new'or aP=='mon'then
local a6,aV=0,R.plan(e);for p=1,aV.n do if cP(aV[p])then a6=a6+1 end end
if a6<5 then return end
end
local i=aX[aP](e)if i then as(e,i)end
R.touch();if aP=='shut'or aP=='open'then aj.refresh()end
return i
end
function d.news()local l=aa.log[1];if l and u()-l.d<7 then return o.title(o.Cities()[l.c])..': '..l.s end end
function d.last(e)for K,l in ipairs(aa.log)do if l.c==e then return l.s end end end
local function gm(m)d.replace(m.c,m.i,m.k)end
v.later('al_green',126,function()return b,v,a,t,s,H,gm,as end)c.reg('alive',{reset=function()aa={log={}}end,week_end=function(k)
if not k.alive then return end
local e,f=o.S(a.hero),#o.Cities()if e and t(3)==1 then d.change(e)end
for K=1,2 do local w=t(f);if w~=e then d.change(w)end end
end,extra=function()return aa end,setExtra=function(x)aa=x or{};aa.log=aa.log or{}end,})
end
do
local a=c.V
local N,H,s,y,G=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local o,aj,R,aQ=a.World,a.Civic,a.Town,a.Items
local function F(L)return b(L[1],L[2])end
local d={}a.Block=d
local bP={{{false,'Flats'},1,0.9,1,0,1},{{false,'Shop'},1.9,1.2,0.6,0.06,1},{{false,'Restaurant'},1.6,1.1,0.85,0.12,2},{{false,'Café, bakery'},1.7,1.2,0.6,0.03,1},
{{false,'Offices'},1.5,0.9,1.1,0.07,2},{{false,'Workshop'},1.6,1.1,0.4,0.08,1},{{false,'Hotel'},1.2,0.8,1.1,0.1,2},{{false,'Empty'},0,1,1,0,1},}d.USE=bP
local ca=9
local function cw(P)return P==ca and b(false,'Your rooms')or F(bP[P][1])end
local cD={shop=2,rest=3,cafe=4,office=5,work=6,hotel=7}local function aN(P)return{P,P,P}end
local dI={0.62,1,1.1,1,1.2,0.9,1.25,0.5,0.62}local eC=5
local function cW(j)return j and j.k=='home'and 1.4 or eC end
function d.large(bi)if bi.a=='build'then return bi.key=='rent'or tostring(bi.key):sub(1,2)=='g:'end
local j=bi.a=='floor'and R.own[bi.cid]and R.own[bi.cid][bi.i]return j and j.k~='home'or false
end
local function go(e)return(aQ.weeklyRoomRent(o.Cities()[e])or 6)/5 end
function d.fit(e,P)return(o.Cities()[e].class or 1)>=bP[P][6]end
function d.grid(e,p)
local j=R.own[e]and R.own[e][p]if not j or j.w then return nil end
if not j.g then
if j.k=='rent'then j.g={aN(1),aN(1),aN(1)}elseif j.k=='home'then local A=a.Works.homeAt(e,p);local f=A and a.Home.shape and#a.Home.shape(A)or 1;j.g={};for q=1,s(1,H(5,f))do j.g[q]=aN(ca)end
else return nil end
end
return j.g,j
end
local function ea(X)if X=='rent'then return{aN(1),aN(1),aN(1)}end
local P=cD[X:sub(3)]or 1
local ag={aN(P),aN(P==2 and 1 or P==4 and 1 or P==6 and 5 or P)}if P==5 or P==7 then ag[3]=aN(P)end
return ag
end
function d.made(j)j.g=ea(j.k);if j.k~='rent'then j.k='block'end;j.oc,j.q,j.z,j.pr=20,10,nil,nil end
local function cz(e)return aQ.homePrice(o.Cities()[e])or 400 end
function d.cost(e,ag,j)local f=0
for q,n in ipairs(ag)do for K,P in ipairs(n)do f=f+(1+(q-1)*0.12)*(dI[math.abs(P)]or 1)/3 end end
return y(cz(e)*1.1*cW(j)*f)end
function d.name(j)
if j.k~='block'then return b(false,'Building: ')..a.lower(cw(cD[j.k:sub(3)]or 1))end
local f,aK={},8
for K,n in ipairs(j.g)do for K,P in ipairs(n)do P=math.abs(P);f[P]=(f[P]or 0)+1;if P~=8 and f[P]>(f[aK]or 0)then aK=P end end end
return b(false,'Your building: ')..a.lower(cw(aK))
end
local function bd(ag)local f={};for K,n in ipairs(ag)do for K,P in ipairs(n)do P=math.abs(P);f[P]=(f[P]or 0)+1 end end return f end
d.count=bd
function d.where(e,j)for p,g in pairs(R.own[e]or{})do if g==j then return p end end end
local cF={[-1]={{false,'low'},0.8,12},[0]={{false,'usual'},1,0},[1]={{false,'high'},1.25,-19}}
function d.level(j,P)return cF[j.pr and j.pr[P]or j.rl or 0]or cF[0]end
function d.busy(j,P)return j.z and j.z[P]or j.oc or 70 end
local function gK(e,P)local f=0
for K,g in pairs(R.own[e]or{})do if g.g and not g.w then for K,n in ipairs(g.g)do for K,x in ipairs(n)do if math.abs(x)==P then f=f+1 end end end end end
return f
end
local ex={12,4,3,3,4,4,4}local eF={2.1,2.9,3.2,2.8,2.95,3.3,3.5}local bL={{{false,'Watchman with a notebook'},0.7,0,{false,'Keeps order while you are away. Sometimes mistakes your till for his own.'}},
{{false,'Seasoned manager'},1.2,5,{false,'Fuller rooms, and repairs are ordered without reminders, at your cost.'}},{{false,'Director from the capital'},2.2,10,{false,'Clearly more guests. Repairs the building and sets the best prices himself.'}},
}d.MGR=bL
local function gM(f)local h=0;for P=2,7 do h=h+(f[P]or 0)end return h end
function d.needsMan(j)return j.k~='home'and gM(bd(j.g))>3 end
function d.manPay(e,B)return s(5,y(a.Works.wage(e)*bL[B][2]))end
function d.fill(...)return(c.F[7054]or c.cold(7054,function()return ex,aj,b,d,bL,R,a,o,G,bd,H,gK end))(...)end
function d.take1(e,j,P,dd,f)if not d.fit(e,P)then return 0 end
local J,V=bP[P],0
for q,n in ipairs(j.g)do for K,x in ipairs(n)do if x==P then V=V+J[2]*(q==1 and J[3]or J[4])end end end
if V==0 then return 0 end
local p=d.where(e,j)return V*eF[P]*(1+H(8,(f[P]or 1)-1)*J[5])*go(e)*(aj.econState(o.Cities()[e]).mult or 1)*(p and R.address(e,p)or 1)*dd*(j.k=='home'and 0.5 or 1)end
function d.keep(e,j,f)f=f or bd(j.g)local al=0;for P=1,7 do if f[P]then al=al+d.take1(e,j,P,1,f)end end
return y(al*0.2),j.mg and j.mg.y or 0
end
function d.income(e,j)local f,V=bd(j.g),0
for P=1,7 do if f[P]then V=V+d.take1(e,j,P,d.level(j,P)[2]*d.busy(j,P)/100,f)end end
local m,C=d.keep(e,j,f)return y(V-m-C)end
function d.fixCost(e,j)return s(4,y(d.cost(e,j.g,j)*0.011*(10-(j.q or 8))))end
function d.fix(e,p)local ag,j=d.grid(e,p);local f,k=d.fixCost(e,j),a.person
if(j.q or 8)>=10 then return false end
if k.cash<f then a.err=b(false,'You need ')..a.dollars(f)..'.';return false end
return c.tx(function()k.cash=k.cash-f;j.q=10;R.touch();return true end)
end
function d.value(e,p)local j=R.own[e]and R.own[e][p];if not j then return 0 end
local d8=y(R.land(e,p))if not j.g then return s(6,y(s(j.c or 0,d8+(j.b=='bld'and cz(e)*0.3 or 0))*0.9))end
local l=aj.econState(o.Cities()[e]).id
local a4=s(j.c or 0,d8+d.cost(e,j.g,j)*0.55)return y(a4*(0.55+0.04*(j.q or 8))*(0.85+0.002*(j.oc or 70))*(l=='boom'and 1.1 or l=='decline'and 0.8 or 1))end
function d.live(...)return(c.F[7055]or c.cold(7055,function()return b,cF,d,a,G,bd,N,s,H,y end))(...)end
function d.hire(e,p,B)local K,j=d.grid(e,p);if not j then return false end
return c.tx(function()j.mg=B and{t=B,n=d.man(e,p,B),y=d.manPay(e,B)}or nil;R.touch()if B then a.log(b(false,'Staff'),d.name(j)..': '..a.lower(F(bL[B][1]))..', '..j.mg.n..'.')end
return true
end)end
function d.man(e,p,B)return aj.mayor({originId=e*23+p*5+B})end
function d.week(k,ac)local al=0
for e,bF in pairs(R.own)do for K,j in pairs(bF)do if j.g and not j.w then
al=al+d.income(e,j)for K,n in ipairs(j.g)do for h,P in ipairs(n)do if P<0 then n[h]=-P end end end
d.live(e,j,k)local m=j.add
if m and a.Works.tick(e,m,ac)then
j.g[#j.g+1]={8,8,8};j.c=(j.c or 0)+(m.c or 0);j.add=nil;R.touch()local i=d.name(j)..b(false,': the floor is ready, the rooms are empty so far.')a.log(b(false,'Building'),i);if ac and not ac.stopReason then ac.stopReason=i end
end
end end end
al=y(al-s(0,al-250)*0.4)if al<0 and k.cash+al<0 then al=-s(0,k.cash)end
k.cash=k.cash+al
if ac and al>0 then ac.earned=(ac.earned or 0)+al end
end
function d.fitCost(e,P,j)return s(4,y(cz(e)*cW(j)*(0.02+0.3*s(0,dI[P]-0.5))))end
function d.set(...)return(c.F[7056]or c.cold(7056,function()return c,b,d,ca,R,a,y end))(...)end
function d.floorCost(e,ag,j)return y(cz(e)*0.75*cW(j)*(1+#ag*0.12))end
function d.maxFloors(e)return H(5,2+(o.Cities()[e].class or 1))end
function d.addFloor(e,p)local ag,j=d.grid(e,p)
if not ag then return false end
if j.add and j.add.ct then a.err=b(false,'The floor is being built already.');return false end
if#ag>=d.maxFloors(e)then a.err=b(false,'Nothing higher is allowed here.');return false end
a.Works.tender(a.Works.plan(e,p,'floor',nil,'me'));return true
end
local function el(e,C)local ag={};for q=1,H(d.maxFloors(e),C=='bld'and 3 or 2)do ag[q]={-8,-8,-8}end;return ag end
function d.takeCost(e,C)return y(d.cost(e,el(e,C))*0.4)end
function d.take(e,p)local j,k=R.own[e][p],a.person
if j.k~='lot'or j.b~='house'and j.b~='bld'then return false end
local a5=d.takeCost(e,j.b)if k.cash<a5 then a.err=b(false,'You need ')..a.dollars(a5)..'.';return false end
return c.tx(function()
k.cash=k.cash-a5
R.own[e][p]={k='block',g=el(e,j.b),c=(j.c or 0)+a5,oc=10,q=7};R.touch();d.open(e,p);return true
end)end
function d.has(e)for K,j in pairs(R.own[e]or{})do if j.g and j.k~='home'and not j.w then return true end end return false end
function d.open(e,p)d.at={e,p};d.f,d.k,d.all=1,1,true;a.screen='block'end
local function fh(...)return(c.F[7057]or c.cold(7057,function()return ca,a,cw end))(...)end
local function ap(...)return(c.F[7058]or c.cold(7058,function()return b,d,F,bP,a,o,fh,N,H end))(...)end
local dr={{4,{false,'tenants '}},{40,{false,'buyers a day '}},{30,{false,'dinners a day '}},{70,{false,'guests a day '}},{3,{false,'firms '}},{7,{false,'orders a week '}},{6,{false,'guests '}}}
function d.figure(P,f,f3)return F(dr[P][2])..y(dr[P][1]*f*f3/100)end
local function fv(...)return(c.F[7059]or c.cold(7059,function()return c,aj,b,d,F,R,a,o,bd,s,H,y,cw end))(...)end
local function fy(...)return(c.F[7060]or c.cold(7060,function()return b,d,bL,F,a end))(...)end
local dy={{'home',{false,'A house to live in'}},{'rent',{false,'Tenement'}},{'g:shop',{false,'Shop with flats above'}},{'g:rest',{false,'Restaurant on two floors'}},{'g:cafe',{false,'Café or bakery'}},
{'g:office',{false,'Office building'}},{'g:work',{false,'Workshop with an office'}},{'g:hotel',{false,'Hotel'}}}function d.label(X)for K,J in ipairs(dy)do if J[1]==X then return a.lower(F(J[2]))end end return X end
function d.price(e,X)return d.cost(e,ea(X))end
function d.raise(e,p)d.at={e,p};a.screen='raise'end
local function fD(...)return(c.F[7061]or c.cold(7061,function()return cD,b,dy,d,F,R,a end))(...)end
c.reg('block',{reset=function()d.at,d.want=nil,nil end,week_end=function(k,ac)if k.alive then d.week(k,ac)end end,screens={block=ap,raise=fD,lets=fv,letsman=fy}})
end
do
local a=c.V
local N,H,s,y,G=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,ar=a.L,a.roll
local o,aj,R,v,aS,a3,b7,aA=a.World,a.Civic,a.Town,a.Scene,a.Week,a.Social,a.EduLaw,a.Know
local t=v.dice
local function F(L)return b(L[1],L[2])end
local function u()return a.elapsed or 0 end
local d={}a.Owner=d
local function aT()return{o={},j={},v={},gone={}}end
local r=aT()function d.get()return r end
local cd={{false,'greedy: loves figures'},{false,'stubborn: it was his grandfather\'s'},{false,'kind: listens to people'},{false,'timid: afraid of the dark'}}
local eL={{false,'Zachary'},{false,'Simon'},{false,'Ignatius'},{false,'Matthew'},{false,'Gleb'},{false,'Timur'},{false,'Stephen'},{false,'Macarius'}}local eE={{false,'Barbara'},{false,'Lydia'},{false,'Tamara'},{false,'Agatha'},{false,'Pauline'},{false,'Raisa'},{false,'Zinaida'},{false,'Glafira'}}
local function de(e,ek,ag)local A=ar(e*97+ek,951+ag,960)local aU=A%5<2
local bq=aj.mayor({originId=A}):match('%S+$')or''local ax=F((aU and eE or eL)[A%8+1])..' '..a.Family.surname(bq,aU)return{cid=e,name=ax,trust=a3.findTrust(e,ax),role='',fem=aU,age=30+A%41,slot=6+ek%50,tr=A%6+1,tm=N(A/8)%4+1,craftId=9}
end
local function fS(j,p)return j.t=='obj'and j.k..':'..j.u or'h'..p end
local function f1(j)return j.t=='hall'or j.t=='obj'and(j.k>=5 and j.k<=8 or j.k==14)end
local function gR(e,p,j)if j.t=='own'then return(j.o.k=='m'or j.o.k=='clear')and not j.o.w and'm'or nil end
if j.t=='obj'then return aj.private(j.k)and'p'or'm'end
if j.t=='hall'or j.t=='park'then return'm'end
if j.t=='house'or j.t=='bank'or j.t=='club'or j.t=='church'then return'p'end
if j.t=='free'then return ar(e*31+p,955,2)==1 and'm'or'p'end
if R.LAND[j.t]then return ar(e*31+p,955,3)==1 and'm'or'p'end
end
function d.vacant(e)return s(0,(r.v[e]or 0)-u())end
function d.gone(ax)return s(0,(r.gone[ax]or 0)-u())end
function d.bury(ax)r.gone[ax]=u()+7 end
local dv={bank={false,'the bank manager'},club={false,'runs the club'},church={false,'the dean'},field={false,'owns the allotments'},wood={false,'owns the grove'},ruin={false,'heir to the ruins'},free={false,'owns the plot'},house={false,'owns the house'}}
function d.mayor(e)local B=o.Cities()[e]if not B or B.ghost or a.Politics.mayorCid==e then return nil end
local l=a.Power.epoch(e);local X=e..':mayor';local i=r.o[X]or{}local g=de(e,4000,l)local ax=aj.mayor(B,true)g.name,g.fem,g.trust,g.craftId,g.slot=ax,false,a3.findTrust(e,ax),16,61
g.key,g.s,g.town,g.gone=X,i,true,d.vacant(e)g.role,g.place,g.trait=b(false,'mayor of the town'),b(false,'Town Hall'),a.Power.known(e)==nil and b(false,'takes bribes or not: unknown')or a.Power.known(e)and b(false,'takes bribes')or b(false,'takes no bribes')
return g
end
function d.of(e,p)local j=R.plan(e)[p];local D=j and gR(e,p,j)if not D or o.Cities()[e].ghost then return nil end
local g
if D=='m'then
g=d.mayor(e);if not g then return nil end
local X=e..':t'..p;g.deal=r.o[X]or{};g.dealKey=X
else
local X=e..':'..fS(j,p);local i=r.o[X]or{}
g=de(e,j.t=='obj'and j.k*40+j.u or 2000+p,i.g or 0)g.key,g.s,g.deal,g.dealKey,g.gone=X,i,i,X,s(0,(i.v or 0)-u())g.role=dv[j.t]and F(dv[j.t])or b(false,'owner: ')..a.lower(aj.placeName(j.k))g.place,g.trait=b(false,'At home'),F(cd[g.tm]);if j.t~='obj'then g.craftId=ar(e+p,952,8)end
end
g.i,g.o,g.never=p,j,f1(j)return g
end
local function bU(g)r.o[g.key]=g.s;if g.dealKey then r.o[g.dealKey]=g.deal end;return g.s end
local e9=a.Market.homes
function d.notice(...)return(c.F[7062]or c.cold(7062,function()return aj,R,e9,N,u,ar end))(...)end
function a.Market.homes(e)local az={}for K,A in pairs(d.notice(e))do if A~=true then az[#az+1]=A end end
table.sort(az,function(m,C)return m.price<C.price or m.price==C.price and m.tp<C.tp end)return az
end
function d.ad(g)return g.o and not g.never and(g.o.t=='free'or g.o.t=='own'and g.o.o.k=='clear'or d.notice(g.cid)[g.i]~=nil)or false end
function d.sells(g)return g.o~=nil and g.gone==0 and(g.deal.a~=nil or d.ad(g))end
function d.worth(...)return(c.F[7063]or c.cold(7063,function()return d,R,a,o,s,y end))(...)end
function d.price(g)return g.deal.a or d.worth(g)end
function d.least(g)local h=d.ad(g)and 1 or g.town and 1.5 or({1.35,1.8,1.1,1.15})[g.tm]h=h*(1-(a.Odds.s(5)-5)*0.03)*(1-G(a.Odds.fame(g.cid),-60,60)/600)*(1-a3.findTrust(g.cid,g.name)/450)*(1-(g.deal.m or 0)/100)*(a.Odds.has('trade')and 0.9 or 1)
return s(3,y(d.worth(g)*h*(({0.55,0.3})[g.deal.f or 0]or 1)))end
local function e8(g,f)bU(g);g.deal.a=f;g.s.no=nil end
local function cr(g,bQ)if g.key then bU(g).no=u()+bQ end end
local function b0(...)return(c.F[7064]or c.cold(7064,function()return b,d,a,u end))(...)end
function d.bid(...)return(c.F[7065]or c.cold(7065,function()return c,b,d,a,aS,e8,bU,cr,b0 end))(...)end
function d.coaxOdds(g)return a.Odds.talk(g.cid,({35,18,55,45})[g.tm]-(g.town and 5 or 0),a3.findTrust(g.cid,g.name))end
function d.coax(...)return(c.F[7066]or c.cold(7066,function()return c,b,d,a,aS,t,bU,H,u,cr,b0 end))(...)end
local function dT(g,ax,c_,bQ,w)a.Politics.addFame(g.cid,-3)if a.Odds.hit((a.Odds.caught(g.cid,w)))then b7.openCase(g.cid,ax,c_,bQ,4);return true end
end
local function d1(g,f)local i=a.Street.get();local ak=o.Cities()[g.cid].country;i.heat[ak]=G((i.heat[ak]or 0)+f,0,100)end
function d.pressOdds(g,fP)return a.Odds.scare(g.cid,22+(fP==2 and 25 or 0)+({0,-18,5,30})[g.tm]-(g.town and 12 or 0))end
function d.press(...)return(c.F[7067]or c.cold(7067,function()return c,b,d,a3,a,aS,dT,d1,bU,H,cr,b0 end))(...)end
function d.kill(...)return(c.F[7068]or c.cold(7068,function()return c,aA,b,d,r,a,aS,G,dT,t,d1,s,H,u,cr,b0 end))(...)end
function d.buy(...)return(c.F[7069]or c.cold(7069,function()return c,b,d,r,R,a end))(...)end
function d.go(e,p)d.at,d.line,d.sum={e,p},nil,nil;a.screen='owner'end
local eJ={{false,'"Another buyer? Sit down. We shall count aloud."'},{false,'"If it is about selling, goodbye. If it is about tea, good day."'},{false,'"Come in. Mind the cat."'},{false,'"Who sent you? Nobody? That is even worse."'}}
local function dO(aq)for h,C in ipairs(aq)do if C then a.btn(8+(h-1)%2*236,420+N((h-1)/2)*62,228,56,C[1],C[2])end end end
local function c3(g,gC,gG)a.header(g.name,gC)a.card(8,72,116,132);a.Face.who(11,79,1.1,g,g.s and g.s.f and 2 or nil)a.bold(136,80,g.age..b(false,' years old'),330,19);a.text(136,108,g.trait,330,17)
a.text(136,134,b(false,'Trust ')..(g.r or a3.findTrust(g.cid,g.name))..b(false,' of 100'),330,17)a.wrap(d.line or gG,220,444,26,5)end
local function d7(g,aP)return function()a.confirm(b(false,'Go for a killing?'),g.name..b(false,'. The police will search, and at night there will be dreams.'),function()d.kill(g,aP)end,b(false,'Go'))end end
local function d4(g)local m,C=a.Odds.guess(d.worth(g),g.cid*41+g.i)return m and b(false,'You would say it is worth ')..a.dollars(m)..b(false,' to ')..a.dollars(C)..'.'or b(false,'You do not know the real price: too few books read.')
end
local function dU()local g=d.at and d.of(d.at[1],d.at[2])if not g or o.S(a.hero)~=g.cid then a.screen=o.S(a.hero)and'town'or'map';return end
return g
end
local function ap(...)return(c.F[7070]or c.cold(7070,function()return eJ,b,d,a3,F,R,a,dO,dU,N,c3,d4,d7,s,H,b0 end))(...)end
local function fs(...)return(c.F[7071]or c.cold(7071,function()return b,d,R,a,G,dU,N,c3,d4,s end))(...)end
local function fq(...)return(c.F[7072]or c.cold(7072,function()return b,d,F,R,a,o end))(...)end
function d.reporter(e)local B=o.Cities()[e]if not B or B.ghost or B.class<2 then return nil end
local Q=r.j[e]or{g=0,r=0}if(Q.v or 0)>u()then return nil end
local g=de(e,3000,Q.g or 0);g.s,g.j,g.craftId,g.slot={},Q,15,60
g.r=G(50+N(Q.r/2),0,100);g.honest=g.tm==2 or g.tm==3
g.role,g.place,g.trait=b(false,'journalist'),b(false,'The editors'),g.honest and b(false,'writes what is seen')or b(false,'writes what is ordered')return g
end
local eW={{false,'"{n}: the one who returned the umbrella"'},{false,'"The town rests on people like {n}"'},{false,'"{n} feeds the pigeons and, it seems, all of us"'},{false,'"{n} on bread, conscience and the weather"'}}
local ez={{false,'"Where is the money from, {n}?"'},{false,'"{n} and the shadow on the fence"'},{false,'"Seven questions {n} will not answer"'},{false,'"{n} did not greet the monument yesterday"'}}
local function cN(...)return(c.F[7073]or c.cold(7073,function()return ez,b,eW,r,F,a,o,G,t,H,u end))(...)end
local function fB(...)return(c.F[7074]or c.cold(7074,function()return c,b,d,r,a3,a,o,aS,cN,dO,t,c3,d7,s,H,u end))(...)end
local function au(k)for h,i in pairs(r.o)do if not i.g and not i.a and not i.f and not i.m and(i.no or 0)<u()then r.o[h]=nil end end
for h,J in pairs(r.gone)do if J<u()-1 then r.gone[h]=nil end end
for h,J in pairs(r.v)do if J<=u()then r.v[h]=nil;if h==o.S(a.hero)then a.log(b(false,'Town Hall'),b(false,'The Town Hall has a new mayor: ')..aj.mayor(o.Cities()[h])..'.')end end end
local e=o.S(a.hero);local g=e and k.alive and d.reporter(e)
if not g then return end
local Q=g.j
if a3.findTrust(e,g.name)>=55 and Q.r<25 then Q.r=25;r.j[e]=Q end
if a.Street.get().rep>=25 and t(3)==1 then Q.r=s(-100,Q.r-3);r.j[e]=Q end
if Q.r~=0 and(Q.hush or 0)<u()and t(6)==1 then
if(Q.paid or 0)>u()or Q.r>=25 then cN(e,Q,true)elseif Q.r<=-25 then cN(e,Q,false)end end
end
function d.news()if r.last and u()-r.last.d<7 then return b(false,'The paper: ')..r.last.s end end
c.reg('owner',{reset=function()r=aT();d.at,d.sum,d.line=nil,nil,nil end,week_end=au,extra=function()return r end,setExtra=function(x)r=aT();for h,L in pairs(x or{})do r[h]=L end end,
deal_cards=function(am)local e=o.S(a.hero);local B=e and o.Cities()[e];if not B or B.ghost then return end
am[#am+1]={b(false,'Notices: houses, firms, land'),a.go('ads')}local g=d.reporter(e);if g then am[#am+1]={b(false,'Journalist: ')..g.name,function()d.line=nil;a.screen='press_man'end}end
end,screens={owner=ap,bid=fs,ads=fq,press_man=fB},})
end
do
local a=c.V
local N,H,s,y,G=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,ar=a.L,a.roll
local o,aj,aQ,R,ay=a.World,a.Civic,a.Items,a.Town,a.Biz
local function F(L)return b(L[1],L[2])end
local cb=36
local z={pick=nil}a.Ward=z
local dx={{false,'the centre'},{false,'a suburb'},{false,'over the river'},{false,'the outskirts'}}local eX={{false,'Riverside'},{false,'The Limes'},{false,'The Hill'},{false,'Gardens'},{false,'Belleview'},{false,'The Oaks'}}
local eV={{false,'Old Row'},{false,'Backwater'},{false,'Far End'},{false,'Brickyard'},{false,'The Sands'},{false,'Gullies'}}local eD={{false,'Cherry Row'},{false,'Newgate'},{false,'The Mills'},{false,'Northside'},{false,'Southside'},{false,'Coachway'}}
function z.count(e)return R.districts(o.Cities()[e])end
local function bZ(e,J)local f=z.count(e)if f<2 then return 0 end
local n=ar(e*37,981,100)<=45 and 1 or 1+ar(e*41,982,f-1)local i=ar(e*43,983,f-1)local k=(n+i-1)%f+1
return J==n and 1 or J==k and-1 or 0
end
function z.name(e,J)local f=z.count(e)if f<2 then return b(false,'Village')end
if J==1 then return b(false,'Centre')end
local n=bZ(e,J)local gg=n>0 and eX or n<0 and eV or eD
return F(gg[(ar(e*47,984,6)+J)%6+1])end
function z.kind(J)return F(dx[J]or dx[4])end
function z.of(p)return N((p-1)/cb)+1 end
function z.base(e,J)local B=o.Cities()[e]local gh=B.d and B.d.poor and B.d.poor/s(1,B.d.pop or 1)or 0.3
local L=4.2+(B.class or 1)*0.6-gh*3+bZ(e,J)*3+ar(e*53+J,985,3)-2
return G(y(L),1,10)end
function z.shift(e,J)return bZ(e,J)*3 end
local ed={}function z.info(...)return(c.F[7075]or c.cold(7075,function()return z,cb,R,o,G,s,ed,H,y end))(...)end
function z.word(D)return D>=9 and b(false,'very rich')or D>=7 and b(false,'rich')or D>=5 and b(false,'of modest means')or D>=3 and b(false,'poor')or b(false,'destitute')end
function z.land(e,p)local J=z.of(p);return(0.7+0.06*z.base(e,J))*(J==1 and z.count(e)>1 and 1.1 or 1)end
local function ck(q)for p,j in pairs(R.own[q.cid]or{})do if j.f==q.id and j.k=='firm'then return p end end
end
function z.firm(q)if not q.id then return q.d or 1 end
local p=ck(q)if not p then R.settle(q.cid);p=ck(q)end
return G(p and z.of(p)or 1,1,z.count(q.cid))
end
function z.trade(q)local J=z.firm(q);local p=q.id and ck(q)return(0.8+0.04*z.info(q.cid,J).wealth)*(p and 1+(R.address(q.cid,p)-1)/3 or 1)end
function z.raid(...)return(c.F[7076]or c.cold(7076,function()return z,a,o end))(...)end
function z.open(e,bS,J)local ae,q
if bS==6 and a.Under then ae,q=a.Under.openBookie(e,false,ay.start(6))else ae,q=ay.openNew(e,bS,ay.start(bS))end
if not ae then return false,q end
a.Power.settle(ay.firms[#ay.firms],{d=J})return true
end
function z.moveCost(q)return s(20,y(ay.FORMATS[q.fmt][4]*0.25))end
function z.move(...)return(c.F[7077]or c.cold(7077,function()return c,z,b,R,a,ck end))(...)end
local function bg()for f,q in ipairs(ay.firms)do if z.pick and q.id==z.pick.id then return q,f end end end
local function fE(...)return(c.F[7078]or c.cold(7078,function()return ay,z,b,a,o,bg end))(...)end
function z.choose(bS)z.pick={fmt=bS};a.screen='shady'end
function z.risk(q)z.pick={id=q.id};a.screen='shady'end
local function f7(j)if j.t=='own'then return j.o.k=='m'and 3 or(j.o.k=='lot'or j.o.k=='clear')and 99 or 1 end
if j.t=='obj'then return aj.private(j.k)and 4 or 2 end
if j.t=='house'then return 5 end
if j.t=='free'or j.t=='wood'or j.t=='field'or j.t=='ruin'then return 99 end
return 2
end
function z.list(e,J)local aV,aq=R.plan(e),{}for p=(J-1)*cb+1,H(aV.n,J*cb)do
local i=f7(aV[p])if i<99 then aq[#aq+1]={i=p,s=i,c=aV[p].c or 0,k=aV[p].k or 0}end
end
table.sort(aq,function(m,C)if m.s~=C.s then return m.s<C.s end;if m.k~=C.k then return m.k<C.k end;if m.c~=C.c then return m.c>C.c end;return m.i<C.i end)return aq
end
local function a_(...)return(c.F[7079]or c.cold(7079,function()return b,R,a end))(...)end
local function fF(...)return(c.F[7080]or c.cold(7080,function()return z,b,R,a,o,a_ end))(...)end
function z.show(e,J)R.cid=e;a.open('wards',J or 1)end
c.reg('ward',{reset=function()z.pick,ed=nil,{}end,screens={wards=fF,shady=fE}})
end
do
local a=c.V
local N,H,s,y,G=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,ar=a.L,a.roll
local o,ai,v,aS=a.World,a.Hero,a.Scene,a.Week
local t=v.dice
local function F(L)return b(L[1],L[2])end
local function u()return a.elapsed or 0 end
local an={{{false,'A café'},160,26,1,0,{{false,'Pies and tea'},{false,'Workers\' lunches'},{false,'Coffee and cakes'},{false,'A fish day'}},9},{{false,'A barber\'s shop'},90,15,1,0,{{false,'Short cuts'},{false,'Curls'},{false,'A shave and the news'},{false,'As in the magazine'}},2},
{{false,'A hotel'},700,92,2,0,{{false,'Cheap and clean'},{false,'Family rooms'},{false,'Rooms with a view'},{false,'For business guests'}},9},{{false,'A cinema'},900,120,2,1908,{{false,'A comedy'},{false,'A tearful drama'},{false,'Spies'},{false,'A fairy tale'}},23},
{{false,'Your own newspaper'},520,70,2,0,{{false,'Town news'},{false,'A serial novel'},{false,'Prices and notices'},{false,'Satire'}},15},{{false,'Haulage'},600,80,1,0,{{false,'Furniture and moving'},{false,'Morning milk'},{false,'Timber and brick'},{false,'Mail and parcels'}},19},
{{false,'A farm'},350,48,1,0,{{false,'Potatoes and onions'},{false,'Milk and cheese'},{false,'Apples and honey'},{false,'Flowers'}},8},{{false,'A restaurant'},1100,142,3,0,{{false,'Sea menu'},{false,'Old cooking'},{false,'Music and dancing'},{false,'Business lunches'}},20},
{{false,'A bakery'},140,23,1,0,{{false,'Black bread'},{false,'Buns'},{false,'Cakes to order'},{false,'Meat pie'}},20},{{false,'A coffee house'},240,37,2,0,{{false,'Strong and fast'},{false,'With milk and a paper'},{false,'Coffee and chess'},{false,'Hot chocolate'}},20},
{{false,'A shop'},320,45,1,0,{{false,'Bread, salt, matches'},{false,'Clothes and shoes'},{false,'Everything for the home'},{false,'Gifts and sweets'}},9},{{false,'A business centre'},1900,225,3,1925,{{false,'Lawyers and notaries'},{false,'Insurance societies'},{false,'Engineers and draughtsmen'},{false,'Small firms, a room each'}},11},
}local r={l={}}local d={}a.Serv=d
d.KIND=an
function d.list()return r.l end
local function b2(A,j)return(ar(A.c*13+A.k*7,861+a.year*12+a.current(),4)+j*(A.c%2==0 and 1 or 3))%4 end
local function eg(A)local f=0;for K,x in ipairs(r.l)do if x~=A and x.k==A.k and x.c~=A.c then f=f+1 end end;return f end
function d.cost(A)return y(an[A.k][2]*0.6*A.v)end
function d.week(...)return(c.F[7081]or c.cold(7081,function()return ai,an,a,o,t,H,eg,y,b2 end))(...)end
function d.open(...)return(c.F[7082]or c.cold(7082,function()return c,an,b,r,F,a,o end))(...)end
function d.stand(...)return(c.F[7083]or c.cold(7083,function()return c,an,b,F,a,o,aS,H,u,b2 end))(...)end
local function cT()return r.l[r.who or 1]end
local function gp(f)local A=cT();if A then A.r=G(A.r+f,5,100)end end
v.ext.hrep=function(K,L)gp(L);return b(false,'The good name of the house ')..(L>0 and'+'or'')..L..'.'end
v.later('sv_rat sv_debt sv_insp sv_star sv_flood sv_rival sv_wed',127,function()return v end)local dw={'sv_rat','sv_debt','sv_insp','sv_star','sv_flood','sv_rival','sv_wed'}local function au(k,ac)if not k.alive then return end
local V=0
for h=#r.l,1,-1 do local A=r.l[h]local m,C=d.week(A);A.last=m-C;V=V+m-C
A.same=(A.was==A.o)and H(5,(A.same or 0)+0.5)or 0;A.was=A.o
local c0=b2(A,A.o)A.r=G(A.r+({-2,0,1,2})[c0+1],5,(o.S(a.hero)==A.c or A.m)and 100 or s(45,A.r-2))if A.m and A.r<80 and t(3)==1 then local aK=1;for j=2,4 do if b2(A,j)>b2(A,aK)then aK=j end end;if t(3)>1 then A.o=aK end end
end
if V>250 then V=V-y((V-250)*0.35)end
r.sum=V
if V>=0 then k.cash=k.cash+V;if ac and V>0 then ac.earned=(ac.earned or 0)+V end
else
local aE=-V
if k.cash>=aE then k.cash=k.cash-aE
else k.cash=0;local D=1;for h,A in ipairs(r.l)do if(A.last or 0)<(r.l[D].last or 0)then D=h end end
local A=table.remove(r.l,D);local i=F(an[A.k][1])..', '..o.title(o.Cities()[A.c])..b(false,': nothing to pay with, the house has closed.');a.log(b(false,'Business'),i);if ac then ac.stopReason=i end end
end
if a.noEvents or v.q[1]or u()<(r.next or 0)then return end
for h,A in ipairs(r.l)do if A.c==o.S(a.hero)and t(4)==1 then r.who=h;r.next=u()+28;v.push(dw[t(#dw)],{c=A.c});return end end
end
local function ft(...)return(c.F[7084]or c.cold(7084,function()return an,b,d,r,F,a,o end))(...)end
local function ap(...)return(c.F[7085]or c.cold(7085,function()return c,an,b,d,r,F,a,o,ft,eg,y end))(...)end
c.reg('serv',{reset=function()r={l={}}end,week_end=au,extra=function()return r end,setExtra=function(x)r=x or{};r.l=r.l or{}end,deal_cards=function(am)am[#am+1]={#r.l>0 and b(false,'Houses: ')..#r.l..b(false,' · week ')..a.dollars(r.sum or 0)or b(false,'Open a café, a hotel, a cinema, a farm'),function()r.i,r.far=nil,nil;a.open('serv',#r.l>0 and 1 or 2)end}end,
screens={serv=ap},})
end
do
local a=c.V
local N,H,s,y,G=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local o,_,v,aG,Y,ai,aj,aA=a.World,a.EduLaw,a.Scene,a.Odds,a.Politics,a.Hero,a.Civic,a.Know
local t=v.dice
local function F(L)return b(L[1],L[2])end
local function u()return a.elapsed or 0 end
local E={next=120};a.Foe=E
local eQ={n='?',f=false,by=1900,p='power',r=1,h=0,b=0,d=0,hist={}}local function r()return E.e or eQ end
local eU={law={{false,'constable'},{false,'detective'},{false,'chief of police'},{false,'judge'}},
trade={{false,'shop assistant'},{false,'shopkeeper'},{false,'owner of three stores'},{false,'owner of factories'}},power={{false,'town hall clerk'},{false,'head of a town hall department'},{false,'deputy mayor'},{false,'deputy in the capital'}},
street={{false,'pickpocket'},{false,'bouncer'},{false,'gang leader'},{false,'night master of the town'}},}local eM={{false,'Arkady'},{false,'Victor'},{false,'Herman'},{false,'Zakhar'},{false,'Mark'},{false,'Roman'},{false,'Simon'},{false,'Edward'}}
local e2={{false,'Alla'},{false,'Victoria'},{false,'Zinaida'},{false,'Inga'},{false,'Margaret'},{false,'Raisa'},{false,'Stella'},{false,'Eleonora'}}local function ct(bq,aU)if aU==nil then aU=t(3)==1 end
bq=bq or aj.mayor({originId=400+t(900)}):match('%S+$')or'Орлов'
return F((aU and e2 or eM)[t(8)])..' '..(aU and a.Family and a.Family.surname(bq,true)or bq),aU
end
E.somebody=ct
function E.title(l)l=l or r();return F(eU[l.p][l.r])end
function E.age(l)return a.year-(l or r()).by end
function E.alive()return E.e and not E.e.st end
local function fe(i)return(i:gsub('^[%z\1-\127\194-\244][\128-\191]*',a.upper))end
local function db(i)local l=E.e;if not l then return end;l.hist[#l.hist+1]={a.year,i};if#l.hist>6 then table.remove(l.hist,1)end end
local function aZ(f)local l=r();l.h=G(l.h+f,0,100);return f<0 and b(false,'The feud is cooling.')or b(false,'The feud grows.')end
v.ext.hate=function(K,L)return aZ(L)end
local function aE(k,f)if k.cash<f then a.err=b(false,'Not enough money: ')..a.dollars(f);return true end end
local function cQ(k,aI,bW)return s(bW,H(y(k.cash*aI),50000))end
local function aF(p,a4)return t(100)<=G(a4+((a.person.stats or{})[p]or 5)*6,8,92)end
local function bg()for K,q in ipairs(a.Biz and a.Biz.firms or{})do if not q.illegal and not q.conserved then return q end end end
local function bR(f)local w=o.S(a.hero);if w then Y.addFame(w,f)end end
local e1={post={false,'You got the post {he|she} had waited years for.'},till={false,'You saw {him|her} take money from a till and did not keep silent.'},
share={false,'You demanded a share of the stolen money. {He|She} remembered that.'},cards={false,'You took everything {he|she} had at a card table.'},
truth={false,'Your evidence sent {him|her} behind bars.'},lie={false,'You lied in court, and nobody answered for the brother\'s death.'},shop={false,'Your business ruined {his|her} shop.'},
love={false,'You are with the person {he|she} loved.'},blood={false,'The feud was inherited.'},bust={false,'You took {him|her} to court when your shared venture failed.'},
}local function c6(m,k,A,aW,bq,bZ)local w=o.S(a.hero)or a.person.home
E.e={n=m.n,f=m.f and true or false,by=a.year-G(ai.age(a.person)-4+t(9),17,60),p=k,r=bZ or 1,h=A,why=aW,b=u(),d=0,c=w,hist={}}E.next=u()+150+t(120)a.Past.add(b(false,'An enemy made: ')..m.n..'.',true)
return b(false,'You have made an enemy who will grow along with you: Affairs, Enemy.')end
E.make=c6
local function fK(m)local w=aA.addContact(m.n,b(false,'an old acquaintance'),o.S(a.hero)or 1,35);E.next=u()+300+t(200);return w.name..b(false,' is now among your contacts.')end
v.later('fo_post fo_till fo_cards fo_court fo_shop fo_love',128,function()return E,b,v,a,cQ,t,bR,bg,fK,c6,s,H,u,ct,aF end)local function fX(k,f)f=H(s(0,k.cash),f);k.cash=k.cash-f;return b(false,'You lost ')..a.dollars(f)..'.'end
v.later('fo_news fo_rumor fo_boss fo_search fo_fine fo_price fo_master fo_owner fo_permit fo_vote fo_audit fo_night fo_burn fo_down fo_peace fo_kin fo_ally fo_end fo_dead:must',129,function()return E,ai,b,_,aG,Y,r,v,a,o,cQ,G,t,bR,bg,N,aZ,fX,s,H,aE,u,y,aF end)function E.burn()local q=bg();if q then q.cond=s(1,q.cond-3);return end
local A=a.Items.ownedHome[o.S(a.hero)or 0];if A then A.cond=s(1,(A.cond or 8)-3)end
end
function E.gone(gz)local l=E.e;if not l then return end;l.st=gz;l.end_=u();E.next=u()+1500+t(1200)end
function E.peace(...)return(c.F[7086]or c.cold(7086,function()return E,aA,b,a,o,s,u end))(...)end
local function av(h,m)local l=r();m=m or{};m.n,m.f,m.c=m.n or l.n,m.f==nil and l.f or m.f,o.S(a.hero);return v.push(h,m)end
local function c9(aI,bW)local f=cQ(a.person,aI,bW);return{m=a.dollars(f),v=f}end
function E.meet()local ad={'fo_till','fo_cards','fo_court'}if a.Jobs.current and(a.Jobs.current.weeksWorked or 0)>=6 then ad[#ad+1]='fo_post';ad[#ad+1]='fo_post'end
if bg()then ad[#ad+1]='fo_shop';ad[#ad+1]='fo_shop'end
if a.Family and a.Family.p and a.Family.p.st>=1 then ad[#ad+1]='fo_love'end
local f,q=ct()if v.push(ad[t(#ad)],{n=f,f=q,c=o.S(a.hero)})then E.next=u()+260+t(200)end
end
function E.options()
local l,k,ad=r(),a.person,{'fo_rumor'}local function aw(h,f)if h~=l.last then for K=1,f or 1 do ad[#ad+1]=h end end end
local Q,q,bC=a.Jobs.current,bg(),a.Items.ownedHome[o.S(a.hero)or 0]if Y.mayorCid>0 then aw('fo_audit',3)end
if Q and Y.mayorCid==0 then aw('fo_boss')end
if l.p=='law'then aw('fo_fine',2);if l.r>=2 then aw('fo_search',3)end
elseif l.p=='trade'then if q then if a.Biz.retail(q)then aw('fo_price',3)end;aw('fo_master',2)elseif Q and l.r>=3 then aw('fo_owner',3)end
elseif l.p=='power'then if q or bC then aw('fo_permit',3)end
else aw('fo_night',3);if(q or bC)and l.h>=55 then aw('fo_burn',2)end end
return ad
end
function E.act()local l,k=E.e,a.person
E.next=u()+280+t(220)-l.h
local cm;for p,h in ipairs(a.Family and a.Family.kids or{})do if not l.kin and a.Family.kidAge(h)>=19 and not h.away then cm=p end end
if cm and t(3)==1 then l.kin=1;return av('fo_kin',{m=a.Family.kids[cm].n,k=cm})end
if l.h<=18 then return av('fo_peace')end
if l.r==4 and l.h>=60 and u()-l.b>=4000 and not l.fin then l.fin=1;l.used={};return av('fo_end')end
if l.weak then l.weak=nil;return av('fo_down',c9(0.08,12))end
local ad,cx={},l.used or{};l.used=cx
for K,h in ipairs(E.options())do if(cx[h]or 0)<3 then ad[#ad+1]=h end end
if not ad[1]then l.used={};E.next=u()+700+t(400);return av(l.h>=50 and'fo_end'or'fo_peace')end
local h=ad[t(#ad)]cx[h]=(cx[h]or 0)+1;l.last=h;db(F(v.defs[h].t))
local x=(h=='fo_fine'or h=='fo_permit')and c9(0.03,8)or h=='fo_master'and c9(0.05,20)or nil
return av(h,x)end
local function au(k)local e=o.S(a.hero)if not k.alive or a.noEvents or not e or v.q[1]or(_.prisonDays or 0)>0 or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local l=E.e
if E.heir and u()>=E.heir[3]and not E.alive()then
local A=E.heir;E.heir=nil;local f,q=ct(A[1]:match('%S+$'),false)c6({n=f,f=q},A[2],45,'blood',nil,2);E.e.by=a.year-26
av('fo_news',{m=E.title()});return
end
if not l or l.st then
if l and(l.st=='peace'or l.st=='kin')and u()>=(E.ally or 0)and t(4)==1 then E.ally=u()+700+t(500);av('fo_ally');return end
if u()>=E.next and ai.age(k)>=18 and ai.age(k)<68 then E.meet()end
return
end
if(l.away or 0)>u()or(l.quiet or 0)>u()then return end
local w=a.Mayor and a.Mayor.camp
if w and w.cid==e and l.p=='power'and l.voted~=w.day then l.voted=w.day;av('fo_vote');return end
if l.news then l.news=nil;if av('fo_news',{m=E.title()})then return end end
if u()>=E.next and o.C(a.hero)==(o.Cities()[l.c]or{}).country then E.act()end
end
local function gV()local l=E.e
if not l or l.st=='dead'or l.st=='shot'then return end
local m=E.age(l)if m>58 and t(100)<=(m-57)*1.3 then local fH=not l.st;E.gone('dead');a.Past.add(b(false,'The old enemy has died: ')..l.n..'.',true);if fH then av('fo_dead',{m=E.title(l)})end;return end
if l.st or(l.away or 0)>u()then return end
if l.r<4 and t(100)<=30 then l.r=l.r+1;if l.r>(l.top or 1)then l.top=l.r;l.news=1 end;a.log(b(false,'Enemy'),l.n..b(false,': now ')..E.title(l)..'.');db(b(false,'A new post: ')..E.title(l))
elseif t(100)<=12 then l.weak=1;l.r=s(1,l.r-1)end
l.h=s(0,l.h-1)end
local c7=_.mercy
function _.mercy(S)local f,aW=c7(S);local l=E.e
if l and l.p=='law'and l.r>=3 and l.st~='dead'and l.st~='shot'and(o.Cities()[l.c]or{}).country==S.country then f=l.st and f+12 or(l.away or 0)<=u()and y(f*0.6)or f end
return f,aW
end
local function a5()return s(12,y(a.person.cash*0.02))*r().r end
E.DO={{{false,'Invite to a talk'},function(l)return G(38+a.person.stats[5]*5-N(l.h/2),5,90)end,nil,function(k,l,ae)return ae and b(false,'You talked until closing time. Nobody shouted.')..' '..aZ(-16)or b(false,'The first ten minutes went well.')..' '..aZ(5)end},
{{false,'Dig for dirt'},function()return G(40+a.person.stats[4]*5,20,92)end,a5,function(k,l,ae)local f=ae and 18+t(14)or 4;l.d=H(100,l.d+f);return(ae and b(false,'A person with a memory and an account book was found.')or b(false,'Nothing but gossip.'))..b(false,' Dirt +')..f..'.'end},
{{false,'Give the dirt to the papers'},function()return 100 end,nil,function(k,l)l.d=l.d-40;l.r=s(1,l.r-1);bR(4);return b(false,'The whole town read it aloud. Your enemy lost the post.')..' '..aZ(14)end,40},
{{false,'Show the dirt and demand quiet'},function(l)return G(50+l.d/3,20,90)end,nil,function(k,l,ae)if ae then l.quiet=u()+730;return b(false,'You will be left alone for two years.')end;l.d=l.d-20;return b(false,'The folder was torn from your hands.')..' '..aZ(10)end,40},
{{false,'Take the folder to the prosecutor'},function(l)return G(30+N(l.d/2),20,85)end,nil,function(k,l,ae)l.d=0;if ae then l.away=u()+1095;l.r=s(1,l.r-2);a.Past.add(b(false,'The enemy got three years: ')..l.n..'.',true);return b(false,'Three years in prison, to come out angrier.')..' '..aZ(20)end;return b(false,'The folder was lost between two desks.')..' '..aZ(15)end,80},
{{false,'Hire some thugs'},function(l)return G((aG.sneak(52))-l.r*4,10,85)end,a5,function(k,l,ae)if ae then l.r=s(1,l.r-1);return b(false,'Windows, teeth and reputation. Repairs will take long.')..' '..aZ(20)end;_.openCase(o.S(a.hero)or 1,b(false,'Threats and extortion'),80,60,7);return b(false,'The thugs gave your name before they were asked. There will be a trial.')..' '..aZ(12)end},
}function E.ready()return E.alive()and u()-(r().did or-99)>=28 end
function E.doit(...)return(c.F[7087]or c.cold(7087,function()return c,E,b,F,a,o,t,aE,db,u end))(...)end
local function bE(l)return l.st=='dead'and b(false,'in the grave')or l.st=='shot'and b(false,'stayed on the bridge')or l.st=='kin'and b(false,'a relative now')or l.st and b(false,'a friend now')
or(l.away or 0)>u()and b(false,'in prison')or(l.quiet or 0)>u()and b(false,'lying low')or l.h>=75 and b(false,'hates you')or l.h>=45 and b(false,'has not forgiven')or l.h>=20 and b(false,'looks askance')or b(false,'has almost cooled')end
local function ap(...)return(c.F[7088]or c.cold(7088,function()return E,b,v,F,a,e1,fe,N,s,bE,u,y end))(...)end
c.reg('foe',{reset=function()E.e,E.next,E.heir,E.ally,E.say=nil,90+t(160),nil,nil,nil end,week_end=au,year_end=gV,extra=function()return{e=E.e,n=E.next,h=E.heir,a=E.ally}end,
setExtra=function(x)E.e,E.next,E.heir,E.ally,E.say=x.e,x.n or u()+120,x.h,x.a,nil;if E.e then E.e.hist=E.e.hist or{}end end,deal_cards=function(am)local l=E.e;if l then am[#am+1]={b(false,'Enemy: ')..l.n..' · '..bE(l),function()E.say=nil;a.screen='foe'end}end end,
screens={foe=ap},})
end
do
local a=c.V
local N,H,s,y,G=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local o,_,v,Y,ai,aA=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know
local t=v.dice
local function u()return a.elapsed or 0 end
local W={due={},next=150,sown={},n=0};a.Echo=W
local function aF(p,a4)return t(100)<=G(a4+((a.person.stats or{})[p]or 5)*6,8,92)end
local function aE(k,f)if k.cash<f then a.err=b(false,'Not enough money: ')..a.dollars(f);return true end end
local function aI(k,dd,bW)return s(bW,H(y(k.cash*dd),60000))end
local function fM(k,f)k.cash=k.cash+f;return a.dollars(f)end
local function bR(f)local w=o.S(a.hero);if w then Y.addFame(w,f)end end
local function gl(h)local Q=a.Jobs.current;if not Q then return''end
Q.basePay=s(4,y((Q.basePay or Q.weeklyPay)*h));Q.weeklyPay=s(4,a.Jobs.effectivePay(a.person,Q.basePay,Q.craftId or 3))return b(false,'Your pay is now ')..a.dollars(Q.weeklyPay)..b(false,' a week.')end
local function ga(m,bn,bf,dj)aA.addContact(m.n,b(bn,bf),o.S(a.hero)or 1,dj or 40);return m.n..b(false,' is now among your contacts.')end
local function ff(bn,bf,c_,bQ,ci)_.openCase(o.S(a.hero)or 1,b(bn,bf),c_,bQ,ci or 14);return b(false,'There will be a trial.')end
local dm={b_river1={'ec_doctor',13,20,false},b_river2={'ec_doctor',14,22,false},b_river3={'ec_bank',10,18,false},
job_new1={'ec_pupil',5,11,false,job=true},job_new2={'ec_drill',5,11,false,job=true},m_bribe1={'ec_bridge',4,10},m_evict3={'ec_geranium',8,18},m_evict2={'ec_pot',3,9},m_evict1={'ec_pot',3,9},road_child1={'ec_driver',14,22,false},road_child2={'ec_driver',14,22,false},
d_wallet1={'ec_will',6,16},d_wallet2={'ec_pigeon',5,14},ring_fix1={'ec_film',5,12,false},st_kid1={'ec_school',12,20,false},st_kid2={'ec_boss',8,15,false},road_case1={'ec_violin',8,18,false},d_old1={'ec_books',3,10},d_strike1={'ec_union',6,14},d_invent2={'ec_method',7,15},g_land1={'ec_bench',5,14},
g_folder1={'ec_grid',5,10,false},d_dunce1={'ec_dunce',12,22,false},d_night1={'ec_born',16,24},d_case1={'ec_honest',6,14},sd_share1={'ec_fair',7,16},sd_share2={'ec_judge',7,16},sd_key1={'ec_key',5,12},sd_key2={'ec_keybad',5,12},sd_exam1={'ec_prof',9,17},sd_exam2={'ec_noexam',9,17},
}W.BACK=dm
function W.remember(X,ax,q)local C=dm[X]if not C or#W.due>=24 then return false end
for K,l in ipairs(W.due)do if l.k==C[1]then return false end end
if W.sown[C[1]]then return false end
if C[4]~=nil then q=C[4]end
if not ax or q==nil or C[4]~=nil then ax,q=a.Foe.somebody(nil,q)end
local I=C[2]+t(C[3]-C[2]+1)-1
W.due[#W.due+1]={k=C[1],d=u()+I*365+t(300),y=a.year,n=ax,f=q and true or false,j=C.job and 1 or nil}return true
end
local fi=v.choose
function v.choose(p)local l=v.q[1]local ae=fi(p)if ae and l then
l.i=p;W.remember(l.k..p,type(l.a.n)=='string'and l.a.n~=''and l.a.f~=nil and l.a.n or nil,l.a.f)
if a.Habit then a.Habit.scene(l,p)end
end
return ae
end
v.later('sd_share sd_key sd_exam ec_doctor ec_bank ec_pupil ec_drill ec_bridge ec_geranium ec_pot ec_driver ec_will ec_pigeon ec_film ec_school ec_boss ec_violin ec_books ec_union ec_method ec_bench ec_grid ec_dunce ec_born ec_honest ec_fair ec_judge ec_key ec_keybad ec_prof ec_noexam ec_theft ec_ledger',130,function()return W,ai,b,_,v,a,ff,t,bR,fM,s,H,aE,ga,gl,y,aI,aF end)local eY={{'sd_share',20,45},{'sd_key',20,60},{'sd_exam',24,60}}local function au(k)local e=o.S(a.hero)if not k.alive or a.noEvents or not e or v.q[1]or(_.prisonDays or 0)>0 or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local w=a.Mayor and a.Mayor.camp
if w and W.voted~=w.day then
W.voted=w.day
local r=a.Street and a.Street.get and a.Street.get()local ad={}if(a.Mayor.took or 0)>0 then ad[#ad+1]='ec_ledger'end
if r and(r.rep or 0)>=6 or k.traits and k.traits.record then ad[#ad+1]='ec_theft'end
if ad[1]then local f,q=a.Foe.somebody();if v.push(ad[t(#ad)],{n=f,f=q,c=e})then return end end
end
for p,l in ipairs(W.due)do
if u()>=l.d then
if l.j and not a.Jobs.current then l.d=u()+180;l.w=(l.w or 0)+1;if l.w>12 then table.remove(W.due,p)end;return end
W.f=l.f
if v.push(l.k,{n=l.n,f=l.f,c=e,m=tostring(l.y)})then
table.remove(W.due,p);W.sown[l.k]=1;W.n=W.n+1
a.Past.add(v.say(v.defs[l.k].t,{})..b(false,': back came the year ')..l.y..b(false,'.'),true)end
return
end
end
if W.doc and u()>=(W.docDay or 0)then
W.docDay=u()+365
if k.health<85 or(k.illness or 0)>0 then k.illness=0;ai.heal(k,20);a.log(b(false,'Health'),W.doc..b(false,' called you in, examined and cured you. Free of charge.'))end
end
if u()>=W.next then
W.next=u()+260+t(300)local dK,ad=ai.age(k),{}for K,i in ipairs(eY)do if not W.sown[i[1]]and dK>=i[2]and dK<=i[3]then ad[#ad+1]=i[1]end end
local h=ad[1]and ad[t(#ad)]if h then local f,q=a.Foe.somebody();if v.push(h,{n=f,f=q,c=e})then W.sown[h]=1 end end
end
end
c.reg('echo',{reset=function()W.due,W.next,W.sown,W.n,W.doc,W.docDay,W.voted={},80+t(200),{},0,nil,nil,nil end,week_end=au,extra=function()return{d=W.due,n=W.next,s=W.sown,k=W.n,o=W.doc,p=W.docDay,v=W.voted}end,setExtra=function(x)W.due,W.next,W.sown,W.n,W.doc,W.docDay,W.voted=x.d or{},x.n or u()+100,x.s or{},x.k or 0,x.o,x.p,x.v end,
})
end
do
local a=c.V
local H,s,y,G=c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local o,v,ai,ba=a.World,a.Scene,a.Hero,a.Jobs
local t=v.dice
local function F(L)return b(L[1],L[2])end
local function u()return a.elapsed or 0 end
local M={on={},seen={},no={},lines={}};a.Habit=M
local e0=3
local bc={newyear=3,thaw=3,labour=3,fires=3,fair=3,memory=3,kin_help=3,kin_parcel=3,job_boss=3,job_new=3,job_idea=3,job_feast=3,quarrel=3,peace=3,leak=2,mice=2,orchard=3,lodger=2,guests=3,k_letter=3,partner_day=3,hand_call=3,hand_thanks=3,trip_offer=2,trip_end=2,
wall=2,care_2=3,care_3=3,care_4=3,d_press=3,d_plan=3,d_hail=3,d_cow=3,d_case=3,d_mother=3,g_permit=3}for h=2,13 do bc['fc_'..h]=2 end
for K,h in ipairs(v.names())do if h:match('^q_')or h:match('^d_')then bc[h]=bc[h]or 2 end end
M.ROUTINE=bc
local e3={strike=1,epidemic=1,harvest=1,building=1,fair=1,flood=1,crisis=1,boom=1}local function X(l)return l.k=='trip_offer'and'trip_offer:'..l.a.k or l.k=='trip_end'and'trip_end:'..(l.a.g or 1)or l.k end
local function as(i)M.lines[#M.lines+1]={u(),i};if#M.lines>8 then table.remove(M.lines,1)end end
local function by(i)return(i:gsub(' · .*$',''))end
function M.did(h,p,at,bj,gH)if M.off or M.no[h]or M.on[h]then return false end
local i=M.seen[h]if i and i[1]==p then i[2]=i[2]+1 else i={p,1};M.seen[h]=i end
if i[2]<(gH or e0)then return false end
M.on[h]={p,at,by(bj)};M.seen[h]=nil;a.dirty=true
return true
end
local dD={false,'From now on this settles itself, in one line of the weekly report. To cancel: Affairs, Habits.'}local function er(l,p)return bc[l.k]and not(l.k=='hand_call'and p==1)and not(l.k:match('^care_')and p==#v.options(l))end
function M.scene(l,p)if M.busy or not er(l,p)then return end
local j=v.options(l)[p]if M.did(X(l),p,v.say(v.defs[l.k].t,l.a),j and v.say(j[1],l.a)or'',bc[l.k])then l.r=l.r..'\n'..F(dD)end
end
function M.button(l,I)if M.off or not l.i or not er(l,l.i)or M.on[X(l)]then return end
local h,i=X(l),v.options(l)[l.i]if not i then return end
a.btn(8,H(I,640),464,54,b(false,'Always decide this way, do not ask'),function()c.tx(function()M.no[h]=nil;M.on[h]={l.i,v.say(v.defs[l.k].t,l.a),by(v.say(i[1],l.a))};M.seen[h]=nil;l.r=l.r..'\n'..F(dD);return true end)
end)end
function M.trip(...)return(c.F[7089]or c.cold(7089,function()return ai,ba,b,a,o,G,t,s,y end))(...)end
local av=v.push
local function gv(...)return(c.F[7090]or c.cold(7090,function()return M,v,a,as end))(...)end
function v.push(h,m)local A=not M.off and bc[h]and M.on[X({k=h,a=m or{}})]if not A or M.busy then return av(h,m)end
local f=#v.q
if not av(h,m)then return false end
local l=v.q[f+1]if not l then return true end
if h=='trip_offer'and A[1]<=2 then local i=M.trip(l.a,A[1]==2);if i then table.remove(v.q,f+1);as(i);a.log(b(false,'Business trip'),i)end
else table.remove(v.q,f+1);if not gv(l,A)then table.insert(v.q,f+1,l)end end
return true
end
local gx=ba.workShift
function ba.workShift(gF)local m,C=gx(gF)local af=ba.pendingEvent
if af then
af.key='shift:'..(ba.lastEventIdx or 0)local A=not M.off and M.on[af.key];local j=A and af.opts[A[1]]if j then
local cY=a.err
if j[2]then j[2]()end
ba.pendingEvent=nil;a.err=cY;as(af.title..': '..a.lower(A[3]))end
end
return m,C
end
local gq=a.Week.resolveShiftChoice
function a.Week.resolveShiftChoice(bh)local af=ba.pendingEvent
if af and af.key then for p,j in ipairs(af.opts)do if j[2]==bh and bh then
if M.did(af.key,p,af.title,j[1]:gsub(' %(.*$',''))then as(af.title..b(false,': settles itself from now on'))end
end end end
return gq(bh)end
local gy=a.Events.spawn
function a.Events.spawn(aJ,e)local af=gy(aJ,e)local A=not M.off and M.on['world:'..aJ]
if A and a.Events.pending==af and af then
local h=a.Events.KINDS[aJ];local j=h.o[A[1]];local cY=a.err
if j and j[2]and j[2](a.person,{cid=af.cid or af.seen or o.S(a.hero)or 1,left=af.left})==false then j=h.o[#h.o];if j[2]then j=nil end;A={0,'',j and F(j[1])or''}elseif j then j={j[1]}end
if j and(not j[2]or j[2](a.person,{cid=af.cid or af.seen or o.S(a.hero)or 1,left=af.left})~=false)then a.Events.pending=nil;as(F(h.t)..': '..a.lower(A[3]))end
a.err=cY
end
return af
end
function M.world(aJ,p)if not e3[aJ]then return end
local h=a.Events.KINDS[aJ]
if M.did('world:'..aJ,p,F(h.t),(F(h.o[p][1]):gsub(' %(.*$','')))then as(F(h.t)..b(false,': settles itself from now on'))end
end
function M.friend(ep,p,bj)local i=b(false,'A friend asks')..': '..F(a.Social.ASKS[ep])
if M.did('friend:'..ep,p,i,(bj:gsub(' %(.*$',''):gsub(' %-%$.*$','')))then as(i..b(false,': settles itself from now on'))end
end
function M.settleFriend()local n=a.Social.pendingReq;local A=not M.off and n and M.on['friend:'..n.tpl]
if not A then return false end
local ax=n.name
if not a.Social.settle(A[1])then return false end
a.screen=a.screen=='friend_req'and'place'or a.screen
as(ax..', '..F(a.Social.ASKS[n.tpl])..': '..a.lower(A[3]));return true
end
function M.line()local i={}for K,x in ipairs(M.lines)do if u()-x[1]<=8 then i[#i+1]=x[2]end end
M.lines={}return i[1]and b(false,'As usual. ')..table.concat(i,'; ')..'.'or nil
end
local function aq()local az={};for h,A in pairs(M.on)do az[#az+1]={h,A}end;table.sort(az,function(m,C)return m[1]<C[1]end);return az end
local function ap(...)return(c.F[7091]or c.cold(7091,function()return c,M,b,a,aq end))(...)end
c.reg('habit',{reset=function()M.on,M.seen,M.no,M.lines,M.busy,M.off={},{},{},{},nil,nil end,extra=function()return{o=M.on,s=M.seen,n=M.no,x=M.off and 1 or nil}end,setExtra=function(x)M.on,M.seen,M.no,M.lines=x.o or{},x.s or{},x.n or{},{};M.off=x.x==1 or nil end,
deal_cards=function(am)local f=#aq();if f>0 or M.off then am[#am+1]={M.off and b(false,'Habits are off')or b(false,'Habits: settled for you · ')..f,a.go('habits')}end end,screens={habits=ap},})
end
do
local a=c.V
local N,H,s,y,G=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local o,_,v,Y,ai,aA=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know
local t=v.dice
local function F(L)return b(L[1],L[2])end
local function u()return a.elapsed or 0 end
local z={past={}};a.Dream=z
local function r()return z.s end
function z.on()local i=z.s;return i and not i.st and i or nil end
local function aK(k)local C=0;for K,L in pairs(k.crafts or{})do C=s(C,L)end;return C end
local function gb()local f=0;for K,w in ipairs(aA.contacts)do if(w.trust or 0)>=35 then f=f+1 end end;return f end
function z.towns()local f=0;for K,B in ipairs(o.Cities())do if not B.ghost then f=f+1 end end;return f end
local eA={fund=function(i,f)return b(false,'Saved for the dream'),i.fund,f,true end,fame=function(i,f)return b(false,'Fame in ')..o.title(o.Cities()[i.home]),s(0,Y.getFame(i.home)),f end,
pals=function(K,f)return b(false,'Contacts with trust 35+'),gb(),f end,craft=function(K,f)return b(false,'Your best craft'),aK(a.person),f end,fight=function(K,f)return b(false,'Fighting skill'),ai.craftLevel(a.person,24),f end,
wins=function(K,f)return b(false,'Wins in the ring'),a.Ring.get().w,f end,seen=function(K,f)return b(false,'Settlements seen'),#aA.visitedCityIds(),H(f,s(2,N(z.towns()*f/18)))end,here=function(i)return b(false,'Be in ')..o.title(o.Cities()[i.c]),o.S(a.hero)==i.c and 1 or 0,1 end,
home=function(i)return b(false,'Be in ')..o.title(o.Cities()[i.home]),o.S(a.hero)==i.home and 1 or 0,1 end,fit=function(K,f)return b(false,'Health'),y(a.person.health),f end,days=function(i,f)return b(false,'Days gone by'),H(f,u()-i.since),f end,
}local b5={{id='th',t={false,'A theatre of my own'},x={false,'Two hundred seats, a red curtain and a town that is no longer bored. It takes money, people and a name.'},cost=2500,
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
{{false,'Shade'},{false,'People walk in the forest and call it "ours". At the edge stands a peg with a plot number.'},{{'fame',15},{'days',900},{'fund',50}}}}},}z.LIST=b5
local function aL(i)i=i or r();return i and b5[i.k]end
function z.title(i)local J=aL(i);return J and F(J.t)end
function z.conds()local i,az,al=z.on(),{},true
if not i then return az,false end
for K,w in ipairs(aL(i).ch[i.ch][3])do local ak,m,C,ab=eA[w[1]](i,w[2]);az[#az+1]={ak,m,C,ab};if m<C then al=false end end
return az,al
end
local function fL(k,l,m)local i=r();local az=''if l.fund then i.fund=s(0,i.fund+l.fund);az=az..(l.fund>0 and'+'or'-')..a.dollars(math.abs(l.fund))..b(false,' in the dream fund. ')end
if l.cut then i.cut=l.cut end
local n={};for h,L in pairs(l)do if h~='fund'and h~='cut'then n[h]=L end end
return az..v.fx(k,n,m)end
local ef
local function eq(X,B,x,bX)local j={}for p,g in ipairs(bX)do
local n=g[2]j[p]={g[1],function(k,m)local i=r();if not i then return''end
local ae=n[1]==0 or t(100)<=G(n[2]+(k.stats[n[1]]or 5)*6,8,92)i.q=G(i.q+(ae and n[3]or n[4]),0,100)
local gt=v.say((ae or not g[4])and g[3]or g[4],m)local l=ae and n[5]or n[6]return gt..(l and' '..fL(k,l,m)or'')..' '..ef()end}end
v.add({[X]={must=true,t=B,x=x,o=j}})end
v.later('dr_th1:? dr_th2:? dr_th3:? dr_th4:? dr_br1:? dr_br2:? dr_br3:? dr_br4:? dr_ch1:? dr_ch2:? dr_ch3:? dr_ch4:? dr_ho1:? dr_ho2:?',201,function()return eq end)
v.later('dr_ho3:? dr_ho4:? dr_ex1:? dr_ex2:? dr_ex3:? dr_ex4:? dr_fo1:? dr_fo2:? dr_fo3:? dr_fo4:?',202,function()return eq end)local ds={
th={{false,'The theatre went under in a season. The building is a salt store now. But the watchman recites monologues in the evenings, and the acoustics are good.'},{false,'The theatre plays on Saturdays. The house is half full, always with the same people, and they know all the parts.'},{false,'There were seven curtain calls. At the eighth the audience climbed onto the stage. The theatre took your name before you could refuse.'}},
br={{false,'Your brother listened, gave the photograph back and shut the gate. A year later a card came with no words, only a wooden horse.'},{false,'You write to each other once a month. You are learning to be family slowly, like a foreign language.'},{false,'He said, "You missed the train," and you both laughed, and then you did not. Now there are not enough chairs at holidays.'}},
ch={{false,'The belt stayed in its case. You took from the ring a broken nose and the habit of rising at six.'},{false,'The judges argued for an hour and called it a draw. You held the belt; it is heavier than it looks.'},{false,'The belt is yours. Your photograph is in that very window now, and a boy stands before it.'}},
ho={{false,'The turret came down in the first autumn. You live in what is left, and the key fits nothing.'},{false,'The house stands. You live in two rooms in winter and in all of them in summer, and the pigeons pay in music.'},{false,'A lamp burns in the turret window, and old people greet the house. The key fits the door again: you had the lock made for it.'}},
ex={{false,'The mountain was named, not by you and not for you: you fell short, and the next one got there in your footsteps.'},{false,'A brook with your name appeared on the map. It is small, but it flows into a real river.'},{false,'On the new maps the mountain bears your name. Schoolchildren misspell it, and that is what fame is.'}},
fo={{false,'The warehouse was built. One tree was left at the gate, and the lorries go round it without knowing why.'},{false,'It is a small forest, ten minutes to walk through. Everybody takes an hour.'},{false,'The forest was put on the map. There is a bench at its edge with no inscription: everybody knows whose it is.'}},
}local dq={{false,'Not as it was dreamed'},{false,'Almost as it was dreamed'},{false,'The dream came true'}}for aC,l in pairs(ds)do for ag=1,3 do
v.add({['dr_'..aC..'_'..ag]={must=true,quiet=true,t=dq[ag],x=l[ag],o=ag==1 and{
{{false,'It was worth trying all the same'},{stress=-10,mood=4},{false,'You said it aloud, and it began to sound true.'}},{{false,'Dream of nothing more'},{mood=-15,stress=-15},{false,'That night you dreamed that it was not so.'}}}or{
{{false,'Celebrate with everybody'},{mood=20,stress=-20,trust=8,satiety=20},{false,'They left towards morning. You stayed and looked for a long time.'}},{{false,'Be alone with it'},{mood=14,stress=-30},{false,'Quiet. So that is how it sounds.'}}}}})
end end
function z.another()if z.s and z.s.st and u()-(z.s.end_ or 0)>=365 then z.past[#z.past+1]={z.s.k,z.s.st};z.s=nil;return true end end
local function dY(...)return(c.F[7092]or c.cold(7092,function()return z,aA,b,Y,r,v,a,aL,u end))(...)end
function ef()local i=r()local f9=i.need or 0
i.fund=s(0,i.fund-f9);i.need=nil
if i.ch>=4 then dY();return b(false,'The last chapter is closed.')end
i.ch,i.pr,i.rest,i.since=i.ch+1,0,u()+(aL(i).last and 200+t(250)or 450+t(600)),u()
if aL(i).id=='br'then i.c=z.far(i.c)end
return b(false,'The chapter is closed. Next: "')..F(aL(i).ch[i.ch][1])..b(false,'".')end
function z.far(c1)local aq,gD={},o.Cities()[c1]for e,B in ipairs(o.Cities())do if e~=c1 and not B.ghost and B.country==gD.country then aq[#aq+1]=e end end
return aq[1]and aq[t(#aq)]or c1
end
function z.start(h)local bC=o.S(a.hero)or a.person.home
local f,q=a.Foe.somebody(nil,(h~=2)and t(2)==1);if h==2 then f=f:match('^%S+')end
z.s={k=h,ch=1,pr=0,fund=0,q=50,n=f,f=q and true or false,home=bC,c=bC,since=u(),rest=0,did=-99}
if h==2 then z.s.c=z.far(bC)end
z.say=nil
a.Past.add(b(false,'A dream was born: ')..z.title()..'.',true)a.log(b(false,'The dream'),z.title()..'.')end
function z.work(...)return(c.F[7093]or c.cold(7093,function()return c,z,b,a,aL,t,s,H,u end))(...)end
function z.odds()local J=aL();return G(28+(a.person.stats[J.b[2]]or 5)*6,10,90)end
function z.save(f)local i,k=z.on(),a.person
f=H(f,k.cash);if not i or f<=0 then return false end
return c.tx(function()k.cash=k.cash-f;i.fund=i.fund+f;return true end)
end
function z.drop()local i,k=z.on(),a.person;if not i then return end
c.tx(function()k.cash=k.cash+i.fund;i.fund=0;k.mood=s(0,(k.mood or 60)-10);a.Past.add(b(false,'A dream was given up: ')..z.title()..'.',true);z.s=nil;z.free=u()+365;return true end)
a.screen='deals'end
v.later('dr_ask dr_dust:must',203,function()return z,b,v,a,s,H,u end)local function au(k)local i=z.on()
if not k.alive then return end
if z.s and(z.s.st or 0)>1 then k.stress=s(0,(k.stress or 0)-(z.s.st==3 and 3 or 1))end
if(_.prisonDays or 0)>0 then return end
if not i then
if not z.s and not z.asked and not a.noEvents and ai.age(k)>=17 and u()>=60 and not v.q[1]and o.S(a.hero)then z.asked=1;v.push('dr_ask',{})end
return
end
if i.auto and k.energy>=40 then z.work(1,true)end
if v.q[1]or not o.S(a.hero)or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local d9=aL(i).last
if d9 and ai.age(k)>d9 then i.q=s(0,i.q-40);i.ch=4;a.log(b(false,'The dream'),b(false,'The time has passed.'));dY();return end
if u()-i.since>1825+(i.ch==1 and 365 or 0)then v.push('dr_dust',{m=z.title()});return end
if i.pr>=100 and u()>=i.rest then z.ripe()end
end
function z.ripe()local i=z.on();if not i or i.pr<100 then return false end
local K,al=z.conds();if not al then return false end
local f=0;for K,w in ipairs(aL(i).ch[i.ch][3])do if w[1]=='fund'then f=w[2]end end
i.need=f
return v.push('dr_'..aL(i).id..i.ch,{n=i.n,f=i.f,c=aL(i).id=='br'and i.c or i.home})end
function z.heir()if z.s and(z.s.st or z.s.k==2)then z.s=nil;z.asked=nil end;z.past,z.free={},nil;if z.s then z.s.did=-99;z.s.since=u()end end
local function a1(...)return(c.F[7094]or c.cold(7094,function()return c,z,b5,ai,b,F,a,u end))(...)end
local function ap(...)return(c.F[7095]or c.cold(7095,function()return c,z,dq,ds,b,v,F,a,o,aL,N,s,u,a1 end))(...)end
c.reg('dream',{reset=function()z.s,z.asked,z.free,z.say,z.past=nil,nil,nil,nil,{}end,week_end=au,extra=function()return{s=z.s,a=z.asked,f=z.free,p=z.past}end,setExtra=function(x)z.s,z.asked,z.free,z.past,z.say=x.s,x.a,x.f,x.p or{},nil end,
deal_cards=function(am)local i=z.s
table.insert(am,H(#am+1,3),{i and b(false,'Dream: ')..z.title()..(i.st and''or b(false,' · chapter ')..i.ch)or b(false,'The big dream: choose'),function()z.say=nil;a.screen='dream'end})end,
screens={dream=ap},})local a_=a.Story.epitaphLine
function a.Story.epitaphLine()local m,i=a_(),z.s
for K,g in ipairs(z.past)do m=(m and m..' 'or'')..b(false,'The dream "')..F(b5[g[1]].t)..(g[2]==3 and b(false,'" came true.')or g[2]==2 and b(false,'" half came true.')or b(false,'" did not come true.'))end
if not i then return m end
local C=b(false,'The dream "')..z.title()..(i.st==3 and b(false,'" came true.')or i.st==2 and b(false,'" half came true.')or i.st and b(false,'" did not come true.')or b(false,'" stopped at chapter ')..i.ch..'.')
return m and m..' '..C or C
end
end
do
local a=c.V
local N,H,s,y,G=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local o,_,v,Y,aA,ay=a.World,a.EduLaw,a.Scene,a.Politics,a.Know,a.Biz
local t=v.dice
local function F(L)return b(L[1],L[2])end
local function u()return a.elapsed or 0 end
local d={r={}};a.Rival=d
local cd={{false,'keeps a promise'},{false,'a sly mind'},{false,'loves money'},{false,'looks for a fight'}}d.TEMPER=cd
function d.firm(aC)for K,q in ipairs(ay.firms)do if q.id==aC then return q end end end
function d.of(q)return q and d.r[q.id]end
function d.turn(q)return s(120,ay.weekNeed(q)*(q.sellPrice or 8))end
local function V(f)local i=f>=10000 and 500 or f>=1000 and 50 or f>=100 and 10 or 5;return s(5,y(f/i)*i)end
local function gi(q)return s(0,q.cash)+s(0,a.person.cash)end
local function aE(q,f)if gi(q)<f then a.err=b(false,'Not enough money: ')..a.dollars(f);return true end end
local function fI(q)return q and not q.illegal and(q.cond or 0)>0 and not q.conserved end
local function aO(p)return a.person.stats[p]or 5 end
local function aF(p,a4)return t(100)<=G(a4+aO(p)*6,8,92)end
local function aI(n,f)n.sh=G(n.sh+f,5,95);return b(false,' Your share ')..(f>0 and'+'or'')..f..'%.'end
local function dh(n,f)n.s=G(n.s+f,5,95)end
local function cy(n)return n.s>=75 and b(false,'rich and calm')or n.s>=50 and b(false,'stands firm')or n.s>=28 and b(false,'counts every coin')or b(false,'barely holds on')end
d.word=cy
function d.make(q,co)local l=a.Foe.e
local n
if l and l.p=='trade'and not l.st and not l.riv then
l.riv=q.id;n={n=l.n,f=l.f,t=4,s=60+t(15),foe=true}else local f,aU=a.Foe.somebody(nil,t(2)==1);n={n=f,f=aU and true or false,t=t(4),s=G(26+t(30)+(co or 0)*8,20,85)}end
n.sh,n.l,n.d,n.old=50,u(),-99,co or 0
d.r[q.id]=n
return n
end
function d.mult(q)local n=d.r[q.id]if not n then return 1,1 end
if n.m=='gone'then return 1,1.06 end
local x=n.sh
local fm=H(1.1,0.36+0.0106*x)local bY=0.71+0.0033*x
if n.m=='war'then bY=bY*0.88 elseif n.m=='pact'then bY=bY*1.1 end
local h=q.fmt==1 and 0.5 or q.fmt==5 and 0.85 or 1
return 1-(1-fm)*h,1-(1-bY)*h
end
function d.pull(q,n)local m=44+(54-n.s)*0.6+((q.cond or 5)-8)*3+(q.hasManager and({0,5,10})[q.mgrTier or 1]or 4)+(q.priceMode==1 and 14 or q.priceMode==3 and-14 or 0)if n.m=='war'then m=m+(n.mine and 20 or-14)end
if n.bw and n.bw>0 then m=m+(n.b or 0)end
return G(m,5,95)end
local function a0(q)return{n=d.r[q.id].n,f=d.r[q.id].f,c=q.cid,id=q.id,m=q.name}end
local function fc(m)local q=d.firm(m.id);return q,q and d.r[q.id]end
local function d_(q,n,gO)n.m,n.u='gone',u()+gO*7;n.sh=80;local l=a.Foe.e;if n.foe and l and not l.st then l.h=H(100,l.h+15);l.riv=nil end end
local function bG(X,B,x,bX,da)local j={}for p,g in ipairs(bX)do j[p]={g[1],function(k,m)local q,n=fc(m);if not q or not n then return b(false,'That business is no more.')end;local i=g[2](q,n,k,m);if i==false then return false end;return v.say(i,m)end}end
v.add({[X]={quiet=true,must=da,t=B,x=x,o=j}})end
local function r(bn,bf)return{bn,bf}end
local function ei(L,cu)return{L[1]..cu,L[2]..cu}end
v.later('rv_new:? rv_price:? rv_poach:? rv_pact:? rv_order:? rv_dirt:? rv_buy:? rv_fire:?',204,function()return ay,aA,b,_,d,Y,r,a,G,t,s,aE,u,bG,ei,aI,aO,dh,V,aF end)
v.later('rv_fall:? rv_back:?',205,function()return ay,d,Y,r,a,t,d_,s,aE,u,bG,ei,y,aI,V end)
local function gn(...)return(c.F[7096]or c.cold(7096,function()return t,u end))(...)end
local function as(q,bn,bf)a.log(b(false,'The rival'),q.name..': '..v.say({bn,bf},a0(q)))end
local function au(k,ac)if not k.alive then return end
local bH=d.last and u()-d.last<28
for aC in pairs(d.r)do local q=d.firm(aC);if not q or(q.cond or 0)<=0 then if d.r[aC].foe and a.Foe.e then a.Foe.e.riv=nil end;d.r[aC]=nil end end
for K,q in ipairs(ay.firms)do if fI(q)then
local n=d.r[q.id]q.age=(q.age or 0)+1
if not n then
if q.age>=8 then d.make(q);if not bH and not v.q[1]and v.push('rv_new',a0(q))then d.last=u();bH=true end end
elseif n.m=='gone'then
if u()>=n.u then local f=(n.old or 0)+1;n=d.make(q,f);if not bH and not v.q[1]and v.push('rv_new',a0(q))then d.last=u();bH=true end end
else
if n.bw then n.bw=n.bw-1;if n.bw<=0 then n.b,n.bw=nil,nil end end
local b3=d.pull(q,n)n.sh=G(n.sh+G((b3-n.sh)*0.12,-4,4)+t(5)-3,5,95)n.s=G(n.s+(50-n.sh)*0.012+(n.m=='war'and-0.9 or 0)+(n.s<45 and 0.3 or n.s<64 and 0.16 or n.s>78 and-0.12 or 0),5,95)
if n.m=='war'and u()>=n.u then n.m,n.mine=nil,nil;as(q,'война цен кончилась. Оба выдохнули и посчитали убытки.','the price war is over. Both sides breathed out and counted their losses.')end
if n.m=='pact'then
if t(1000)<=11 then n.m=nil;n.sh=G(n.sh-4,5,95);_.openCase(q.cid,b(false,'Price fixing'),V(d.turn(q)*0.9),10,3);as(q,'о сговоре узнали. Кот молчал, заговорил бухгалтер.','the pact came out. The cat kept quiet; the bookkeeper did not.')
elseif n.t==2 and t(100)<=2 then n.m=nil;n.sh=G(n.sh-12,5,95);as(q,'{n} тайком {сбросил|сбросила} цену. Вот и весь сговор.','{n} quietly cut the price. So much for the pact.')elseif u()>=n.u then n.m=nil;as(q,'срок уговора вышел, цены снова у каждого свои.','the agreement has run out; each sets his own prices again.')end
end
if not bH and not v.q[1]and u()-(n.l or 0)>(n.s<=12 and 14 or 84)and t(5)==1 then
local h=gn(q,n)if h then local m=a0(q);if h=='rv_buy'then m.sum=V(d.value(q)*(0.8+n.s/200));m.m=a.dollars(m.sum)end
if v.push(h,m)then n.l,n.last,d.last=u(),h,u();bH=true end end
end
end
end end
end
function d.value(q)local J=ay.FORMATS[q.fmt];return J[4]*(q.cond or 5)/10*(0.6+0.2*(q.level or 1))+(q.stock or 0)*(q.unitCost or 0)end
d.DO={{{false,'Advertise all over town'},function(q)return V(d.turn(q)*0.2)end,function()return 100 end,
function(q,n)n.b,n.bw=10,10;return r('На каждом столбе ваше имя. Столбы довольны.','Your name is on every post. The posts are pleased.'),aI(n,7)end},{{false,'A price war, 8 weeks'},function()return 0 end,function()return 100 end,
function(q,n)n.m,n.u,n.mine='war',u()+56,true;return r('Вы уронили цены. Прибыли почти не будет, но и {n} теряет каждый день.','You dropped your prices. There will be hardly any profit, but {n} bleeds every day too.'),''end,function(n)return n.m~='war'end},
{{false,'Poach the foreman'},function(q)return V(d.turn(q)*0.3)end,function()return G(20+aO(5)*6,8,90)end,function(q,n)dh(n,-13);n.b,n.bw=8,16;return r('Мастер перешёл улицу со своим молотком. {n} {смотрел|смотрела} из окна.','The foreman crossed the street with his hammer. {n} watched from the window.'),aI(n,6)end,
function(q,n)return r('Мастер взял задаток и купил на него велосипед. Ездит мимо вас на работу, туда.','The foreman took the advance and bought a bicycle. He rides past you to work, over there.'),''end},{{false,'Start a rumour'},function()return 0 end,function()return G(16+aO(4)*6,8,88)end,
function(q,n)dh(n,-8);n.k=(n.k or 0)-1;return r('К вечеру город знал, что у {g} в муке мыши. К утру мыши носили фамилию {g}.','By evening the town knew there were mice in the flour opposite. By morning the mice had {n}\'s surname.'),aI(n,8)end,
function(q,n)Y.addFame(q.cid,-5);n.k=(n.k or 0)-1;return r('Слух обошёл город и вернулся с вашим именем. Мыши теперь у вас.','The rumour went round the town and came back with your name on it. The mice are yours now.'),aI(n,-7)end},{{false,'Offer one price for both'},function()return 0 end,function(q,n)return G(18+aO(5)*5+(n.k or 0)*8+(n.t==3 and 18 or n.t==4 and-20 or 0),4,92)end,
function(q,n)n.m,n.u,n.mine='pact',u()+364,nil;return r('{n} {закрыл|закрыла} ставни и {пожал|пожала} вам руку. Год вы берёте дороже. Если узнают, будет суд.','{n} closed the shutters and shook your hand. For a year you charge more. If it comes out, there will be a trial.'),''end,
function(q,n)return r('«Я подумаю», {сказал|сказала} {n} и {подумал|подумала} вслух, при покупателях.','"I will think about it," said {n}, and thought aloud, in front of the customers.'),aI(n,-2)end,function(n)return not n.m end},}function d.act(...)return(c.F[7097]or c.cold(7097,function()return c,ay,b,d,v,F,a,t,aE,u,a0 end))(...)end
function d.ask(q)local n=d.of(q);return d.turn(q)*(2.5+n.s/10)*({1,1.25,0.95,1.2})[n.t]*s(0.7,1-0.06*(n.k or 0))end
function d.bid(...)return(c.F[7098]or c.cold(7098,function()return c,ay,b,d,Y,r,v,a,t,d_,aE,u,a0 end))(...)end
local function ap(...)return(c.F[8001]or c.cold(8001,function()return ay,b,d,F,cd,a,G,N,s,u,y,V,cy end))(...)end
function d.show()d.say,d.sum=nil,nil;a.screen='rival'end
function d.button(q)local n=d.of(q);if q.illegal then return b(false,'No rivals')end
return n and n.m~='gone'and b(false,'The rival across the street: your share ')..y(n.sh)..'%'or b(false,'No rivals yet')end
c.reg('rival',{reset=function()d.r,d.last,d.say,d.sum={},nil,nil,nil end,week_end=au,
extra=function()local j={};for aC,n in pairs(d.r)do n.id=aC;j[#j+1]=n end;table.sort(j,function(m,C)return m.id<C.id end);return{r=j,l=d.last}end,setExtra=function(x)d.r={};for K,n in ipairs(x.r or{})do d.r[n.id]=n end;d.last,d.say,d.sum=x.l,nil,nil end,screens={rival=ap}})
end
do
local a=c.V
local N,H,s,y,G=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local o,_,v,Y,aA,aj=a.World,a.EduLaw,a.Scene,a.Politics,a.Know,a.Civic
local t=v.dice
local function F(L)return b(L[1],L[2])end
local function u()return a.elapsed or 0 end
local function at(e)return o.title(o.Cities()[e])end
local d={s={r={},n=1}};a.Mogul=d
d.BANK,d.PAPER,d.CHARTER=80000,25000,12000
local function V(f)local i=f>=1e6 and 50000 or f>=1e5 and 5000 or f>=1e4 and 500 or f>=1000 and 50 or 5;return s(5,y(f/i)*i)end
d.sum=V
local function a9(f)local k=a.person;if k.cash<f then a.err=b(false,'You need ')..a.dollars(f)..'.';return true end end
local function aH(f)a.person.cash=s(0,a.person.cash-f)end
local function aO(p)return a.person.stats[p]or 5 end
local function aF(p,a4)return t(100)<=G(a4+aO(p)*6,6,93)end
local function cj(e)return aj.econState(o.Cities()[e]).id end
local function a7(A,i)a.log(A,i)end
local function di(f)return f>1000 and y(1000+(f-1000)*0.67)or f end
function d.worth()local i,f=d.s,0;if i.b then f=f+d.bankValue(i.b)end;if i.p then f=f+d.paperValue(i.p)end;for K,n in ipairs(i.r)do f=f+d.railValue(n)end;return f end
local b9={{{false,'with care'},0.5,0.135,0.4,2},{{false,'like everybody'},0.74,0.138,1,6},{{false,'greedily'},0.88,0.152,1.25,7}}d.LEND=b9
function d.loans(C)return s(0,y((C.cap+C.dep)*b9[C.lv][2])-(C.own or 0))end
function d.vault(C)return s(0,C.cap+C.dep-d.loans(C)-(C.own or 0))end
function d.bankValue(C)return s(0,y(C.cap*(0.75+C.tr/250)-(C.own or 0)))end
function d.openBank(...)return(c.F[8002]or c.cold(8002,function()return c,b,d,Y,a,o,G,N,a7,aH,a9,at end))(...)end
function d.depTarget(C)return H(C.cap*(0.6+0.085*C.tr),Y.flow(C.c).pay*2)end
function d.ruin(...)return(c.F[8003]or c.cold(8003,function()return b,_,d,Y,a,a7,s,H,aH,y,V,at end))(...)end
local function fb(...)return(c.F[8004]or c.cold(8004,function()return b,b9,d,v,a,G,t,cj,a7,s,y,di end))(...)end
function d.run(C)local f=V(C.dep*(30+t(30))/100);return v.push('mg_run',{c=C.c,sum=f,m=a.dollars(f)})end
local function gd(...)return(c.F[8005]or c.cold(8005,function()return b,d,a,G,s,aH end))(...)end
function d.move(f)local C,k=d.s.b,a.person;if not C then return false end
if f>0 then if a9(f)then return false end elseif C.cap+f<s(20000,C.dep*0.08)or d.vault(C)<-f then a.err=b(false,'The law wants 8% of the deposits in your own money, and it must lie in the vault, not in loans.');return false end
return c.tx(function()k.cash=k.cash-f;C.cap=C.cap+f;return true end)end
function d.borrow(...)return(c.F[8006]or c.cold(8006,function()return c,b,d,a,H,a9 end))(...)end
local function cs(e)return Y.flow(e).pay/1000 end
function d.railFull(m,C,fV)return 28*math.sqrt(cs(m)+cs(C))*(0.75+H(fV,14)/16)end
local function gj(m,C,a8)
local f=0
for h=2,#a8 do local p=a8[h];f=f+(({1,1.45,2.3})[o.T(p)or 1]or 1)+(o.stream(p,a8[h-1])and 0.8 or 0)end
return V((f*21000+60000)*(0.55+math.sqrt(cs(m)+cs(C))/150))end
function d.find(aC)for h,n in ipairs(d.s.r)do if n.id==aC then return n,h end end end
function d.routes(...)return(c.F[8007]or c.cold(8007,function()return d,a,o,u,gj,y end))(...)end
local cB={[-1]={{false,'cheap'},0.82,1.14},[0]={{false,'usual'},1,1},[1]={{false,'dear'},1.22,0.79}}
d.FARE=cB
function d.take(n)local q=cB[n.fare or 0]local h=({boom=1.18,stable=1,stagnant=0.9,decline=0.66})local dZ=n.full*((h[cj(n.a)]or 1)+(h[cj(n.b)]or 1))/2
return dZ*q[2]*H(1.05,q[3])*(0.7+0.03*n.q),dZ*0.34+n.cost*0.034/52
end
function d.railValue(n)return y(n.p<100 and(n.paid or 0)*0.45 or n.cost*(0.45+0.04*n.q))end
function d.railFix(n)return V(n.cost*0.009*(10-n.q))end
function d.lay(...)return(c.F[8008]or c.cold(8008,function()return c,b,d,a,o,a7,aH,y,a9,V end))(...)end
function d.line(n)return at(n.a)..' – '..at(n.b)end
local function gk(...)return(c.F[8009]or c.cold(8009,function()return aj,b,d,Y,v,o,t,a7,s,H,u,aH,y,di end))(...)end
local dH={{{false,'honest'},1},{{false,'loud'},1},{{false,'as told'},1}}d.TONE=dH
function d.readers(e)local f,fk=0,o.Cities()[e].country;for p,B in ipairs(o.Cities())do if not B.ghost and B.d then f=f+(B.d.work or 0)^0.7*(p==e and 2.2 or B.country==fk and 1 or 0.25)end end;return 58*math.sqrt(f)end
function d.paperTarget(g)local f=g.reach or 3000;return f*(g.tone==1 and 0.25+g.cr/110 or g.tone==2 and 0.45+g.cr/130 or 0.4+g.cr/220)*(1+H(0.3,(g.star or 0)/100))end
function d.paperValue(g)return y(6000+g.circ*2.6*(0.5+g.cr/100))end
local function gc(...)return(c.F[8010]or c.cold(8010,function()return d,Y,v,G,t,cj,N,s,u,aH,y,di end))(...)end
function d.suit(g,gQ)local f=a.Foe.somebody(nil,t(2)==1);local ab=V(1500+g.circ*0.35);return v.push('mg_suit',{n=gQ or f,c=g.c,sum=ab,m=a.dollars(ab)})end
function d.openPaper(...)return(c.F[8011]or c.cold(8011,function()return c,b,d,a,o,a7,aH,y,a9,at end))(...)end
local function cX()if not a.Rival then return end;for K,q in ipairs(a.Biz.firms)do local n=a.Rival.of(q);if n and n.m~='gone'then return q,n end end end
d.DO={{{false,'An investigation'},function()return G(28+aO(4)*6,10,92)end,function(g)g.cr=H(97,g.cr+9);g.circ=y(g.circ*1.08);Y.addFame(g.c,6);return b(false,'You found a bridge built twice, both times on paper. The issue was read aloud. Credit +9.')end,function(g)
d.suit(g);return b(false,'The bridge turned out to be there. The contractor came with a ruler and a lawyer.')end},{{false,'A sensation out of nothing'},function()return G(45+aO(5)*5,10,94)end,function(g)
g.circ=y(g.circ*1.16);g.cr=s(3,g.cr-8);return b(false,'"Fish foretells weather." Sold out by nine. The fish is asked for an interview. Credit -8.')end,function(g)
g.cr=s(3,g.cr-13);return b(false,'The fish was wrong and the whole town went out without umbrellas. Credit -13.')end},{{false,'The owner\'s portrait on page one'},function(g)return G(20+y(g.cr*0.6)+aO(5)*2,10,94)end,function(g)
for w,B in ipairs(o.Cities())do if not B.ghost and(w==g.c or B.country==o.Cities()[g.c].country)then Y.addFame(w,w==g.c and 12 or 6)end end;g.cr=s(3,g.cr-4);return b(false,'You are recognised in the street. It is a good portrait: the artist did not draw it from you. Your fame grew all over the country.')end,function(g)
g.cr=s(3,g.cr-7);Y.addFame(g.c,-4);return b(false,'By evening every portrait had a moustache drawn on, even those that already had one.')end},{{false,'Sink the rival'},function(g)return G(25+y(g.cr*0.4)+aO(4)*3,8,92)end,function(g)
local q,n=cX();n.s=s(5,n.s-18);n.sh=H(95,n.sh+9);g.cr=s(3,g.cr-5);return b(false,'The article was called "Who scrubs the floor at ')..n.n..b(false,'\'s". Nobody. The buyers crossed the street.')end,function(g)
local K,n=cX();g.cr=s(3,g.cr-9);d.suit(g,n.n);return b(false,'The floor was clean. You were invited to check it, and then sued.')end,function()return cX()~=nil end,{false,'no business rivals'}},
{{false,'Calm the bank\'s depositors'},function(g)return G(15+y(g.cr*0.8),8,95)end,function(g)local C=d.s.b;C.tr=H(95,C.tr+12);g.cr=s(3,g.cr-3);return b(false,'"Vault inspected: full, dry, free of mice." People brought their money back. Trust in the bank +12.')end,function(g)
local C=d.s.b;C.tr=s(2,C.tr-8);return b(false,'The town wondered why the paper should write about mice at all. Trust in the bank -8.')end,function()return d.s.b~=nil end,{false,'no bank of your own'}},
}function d.act(p)local g,J=d.s.p,d.DO[p]if not g or not J or u()-(g.d or-99)<14 then return false end
if J[5]and not J[5]()then a.err=b(false,'Not possible: ')..F(J[6])..'.';return false end
if not a.Week.spend(120)then return false end
return c.tx(function()g.d=u();local gS=t(100)<=J[2](g);d.say=(gS and J[3]or J[4])(g);a7(b(false,'The newspaper'),F(J[1])..'. '..d.say);return true end)
end
local function bG(X,B,x,bX,da)local j={}for p,g in ipairs(bX)do j[p]={g[1],function(k,m)local i=g[2](k,m);if i==false then return false end;return type(i)=='table'and v.say(i,m)or i end}end
v.add({[X]={quiet=true,must=da,t=B,x=x,o=j}})
end
local function fa()return d.s.b end
local function eh()return d.s.p end
local function cC()return b(false,'It is no longer your business. You listened and went to lunch.')end
local function dj(f)local C=d.s.b;C.tr=G(C.tr+f,2,95);return b(false,' Trust in the bank ')..(f>0 and'+'or'')..f..'.'end
local function dS(f)local g=d.s.p;g.cr=G(g.cr+f,3,97);return b(false,' Credit of the paper ')..(f>0 and'+'or'')..f..'.'end
v.later('mg_run:? mg_clerk:? mg_min:? mg_widow:?',206,function()return cC,b,_,d,Y,a,fa,t,s,bG,gd,y,V,dj,aF end)
local function a_(m)return d.find(m.id)end
v.later('mg_open:? mg_hill:? mg_gran:? mg_strike:? mg_snow:? mg_crash:? mg_suit:? mg_dirt:?',207,function()return cC,aA,b,_,d,Y,a,G,dS,t,a_,s,H,u,bG,eh,aH,y,a9,aO,V,aF end)v.later('mg_cens:? mg_star:?',208,function()return cC,aA,b,a,dS,s,H,bG,eh,aH,y,a9,V,aF end)
local function gs()local i,ak=d.s,{}if i.b then for K,h in ipairs({'mg_clerk','mg_min','mg_widow'})do ak[#ak+1]={h,i.b.c}end end
if i.p then for K,h in ipairs({'mg_dirt','mg_cens','mg_star'})do ak[#ak+1]={h,i.p.c}end end
for K,n in ipairs(i.r)do
if n.p<100 then for K,h in ipairs({'mg_hill','mg_gran'})do ak[#ak+1]={h,n.a,n.id}end
else ak[#ak+1]={'mg_strike',n.a,n.id};if a.season==4 or a.season==1 and a.current and a.current()<=2 then ak[#ak+1]={'mg_snow',n.a,n.id}end end
end
for p=#ak,1,-1 do if ak[p][1]==i.last then table.remove(ak,p)end end
return ak[1]and ak[t(#ak)]end
local function au(k,ac)if not k.alive then return end
local i=d.s
if i.b then fb(i.b,ac)end
for K,n in ipairs(i.r)do gk(n,k,ac)end
if i.p then gc(i.p,k,ac)end
if u()-(i.day or-99)>=70 and not v.q[1]and t(5)==1 then
local h=gs()if h then
local f,q=a.Foe.somebody(nil,t(2)==1);local ab=i.b and V(i.b.cap*0.12)or 0
if v.push(h[1],{n=f,f=q and true or false,c=h[2],id=h[3],sum=ab,m=a.dollars(ab)})then i.day,i.last=u(),h[1]end
end
end
end
function d.heir()local i=d.s;if i.b then i.b.tr=s(15,i.b.tr-15);i.b.own=0 end;if i.p then i.p.cr=s(10,i.p.cr-10)end end
function d.sell(...)return(c.F[8012]or c.cold(8012,function()return c,b,d,a,a7 end))(...)end
local function cg(B,x,bh,gW)return function()a.confirm(B,x,bh,gW)end end
local function cO(I,ax,f,gJ,cu)a.text(16,I,ax,200,18);a.box(216,I+4,180,14);a.ink(218,I+6,N(176*G(f/gJ,0,1)),10);a.text(404,I,cu or tostring(y(f)),66,18)end
local function fx(...)return(c.F[8013]or c.cold(8013,function()return b,d,a,N,u,at end))(...)end
local function fr(...)return(c.F[8014]or c.cold(8014,function()return c,b,b9,d,F,a,cg,cO,at end))(...)end
local function fC(...)return(c.F[8015]or c.cold(8015,function()return b,d,a,o,cg,s,V,at end))(...)end
local function fw(...)return(c.F[8016]or c.cold(8016,function()return c,cB,b,d,F,a,cg,cO,N,u,aH,y,a9 end))(...)end
local function fA(...)return(c.F[8017]or c.cold(8017,function()return c,b,d,F,dH,a,cg,cO,s,u,at end))(...)end
c.reg('mogul',{reset=function()d.s,d.cache,d.say,d.id={r={},n=1},nil,nil,nil end,week_end=au,extra=function()return{s=d.s}end,setExtra=function(x)d.s,d.cache,d.say=x.s or{},nil,nil;d.s.r,d.s.n=d.s.r or{},d.s.n or 1
if#o.Cities()>0 then for K,n in ipairs(d.s.r)do if n.p>=100 and n.path then o.layRail(n.path)end end;for K,g in ipairs(d.s.old or{})do o.layRail(g)end end end,city_mod=function(B)for K,n in ipairs(d.s.r)do if n.p>=100 and(n.a==B.id or n.b==B.id)then B.econMod=(B.econMod or 0)+6 end end end,
deal_cards=function(am)local i,k=d.s,a.person
local bA=i.b or i.p or i.r[1]if bA or k and k.cash>=12000 then table.insert(am,H(#am+1,4),{b(false,'Big stakes: ')..(bA and a.money(d.worth())or b(false,'a bank, a newspaper, a railway')),function()a.screen='mogul'end})end end,
screens={mogul=fx,mg_bank=fr,mg_rails=fC,mg_line=fw,mg_paper=fA},})
end

end