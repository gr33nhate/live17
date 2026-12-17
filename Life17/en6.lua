return function()
local c=L17
do
local a=c.V
local Q,G,w,A,H,eR=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp,c.math.abs
local b,L,bF,dp,aB,u=a.L,a.Hands,a.Pen,a.Rules,a.Odds,a.Scene
local X,bt,b6,s=L.G,L.finish,L.act,u.dice
local n,ai,b1,ax,b0=a.World,a.Hero,a.Gigs,a.Past,a.EduLaw
local function E(J)return b(J[1],J[2])end
local function t()return a.elapsed or 0 end
local Y,d={},{}a.Army,a.Maim=Y,d
local al={arm={{false,'A lost arm'},{false,'Strength and agility are lower by 2. Heavy work and the wheel are closed until there is an artificial arm.'},{{1,2},{3,2}}},
leg={{false,'A lost leg'},{false,'Agility and stamina are lower. Every step is twice as hard, easier with an artificial leg.'},{{3,2},{2,1}}},eye={{false,'A lost eye'},{false,'Perception is lower by 2. No driving for a living and no ranks.'},{{6,2}}},
blind={{false,'Blindness'},{false,'Perception is lower by 4. Only work where one listens and speaks: school, radio, telephone, music, the town hall. No driving.'},{{6,4}}},
}d.KIND=al
for g,I in pairs(al)do a.Story.TRAITS[g]={I[1],I[2]}end
function d.has(j,g)local D=j and j.traits;return D and D[g]or nil end
function d.any(j)for g in pairs(al)do if d.has(j,g)then return true end end return false end
function d.give(...)return(c.F[7006]or c.cold(7006,function()return Y,al,b,d,ax,u,E,a,n,H,w,A end))(...)end
local ee={[91]=1,[112]=1,[94]=1,[72]=1,[73]=1,[92]=nil}
function d.unfit(j,a_,br,cT)local b7,cS,dG,dx=d.has(j,'arm'),d.has(j,'leg'),d.has(j,'eye'),d.has(j,'blind')if dx and not(ee[a_]or br==25 or br==13 or br==16 or br==15)then return b(false,'it needs eyesight')end
if dG and(br==19 or a_==60)then return b(false,'nobody with one eye is put at the wheel')end
if b7 and(a_==14 or a_==15 or a_==72 or a_==50)then return b(false,'it needs both hands')end
if b7==1 and((cT or 1)>=2 or br==19 or a_==60)then return b(false,'it cannot be done without an artificial arm')end
if cS==1 and(cT or 1)>=2 then return b(false,'nobody can stand all day without an artificial leg')end
if(b7 or cS)and(cT or 1)>=3 then return b(false,'too heavy')end
if(b7 or cS or dG or dx)and a_ and a_>=116 and a_<=118 then return b(false,'not taken into the ranks')end
end
function d.noWheel(j)return d.has(j,'blind')and b(false,'You cannot see the road. There are tickets, lifts and friends.')or d.has(j,'arm')==1 and b(false,'One hand cannot hold the wheel. You need an artificial arm.')or nil end
function d.step(j)return(d.has(j,'leg')==2 and 1.3 or d.has(j,'leg')and 2 or 1)*(d.has(j,'blind')and 1.4 or 1)end
function d.price()return w(12,A((a.Civic.meanWeeklyWage(n.Cities()[n.S(a.hero)or 1])or 20)*1.6))end
function d.aid(...)return(c.F[7007]or c.cold(7007,function()return c,al,b,d,a,G end))(...)end
function d.sight(...)return(c.F[7008]or c.cold(7008,function()return c,b,d,ax,a,s,G end))(...)end
function d.rows(j,F)for K,g in ipairs({'arm','leg'})do if d.has(j,g)==1 then
a.btn(8,F,464,52,(g=='arm'and b(false,'An artificial arm · ')or b(false,'An artificial leg · '))..(j.vet and b(false,'free for a veteran')or a.dollars(d.price())),function()d.aid(g)end);F=F+58
end end
if d.has(j,'blind')and j.cat and a.year>=1950 then a.btn(8,F,464,52,b(false,'Eye surgery · ')..a.dollars(d.price()*2),d.sight);F=F+58 end
return F
end
u.later('maimed:big:must pension_first',117,function()return u end)
local function au(j)if not j.alive then return end
if j.pension then j.cash=j.cash+j.pension;if not j.pen1 then j.pen1=1;u.push('pension_first')end end
if a.noEvents then return end
if ai.age(j)>=60 and not j.traits.blind and a.Body.lot(0.045)then
j.cat=1;d.give(j,'blind',b(false,'The world clouded year after year like an old mirror, and one morning it went out.'))
end
Y.week(j)end
local ek,eh,eP,eQ,bE,a5=64,44,16,96,7,8
X.soldier={name={false,'The battlefield'},at={440,480}}dp.add('soldier',X.soldier.name,{false,'Reach the enemy trench at the top. Preferably alive and not alone.'},
{false,'In a move you step to a neighbouring square. Hatching shows where the machine gun will fire this move, a circle where a shell will fall. In a crater bullets do not reach you, a shell does. Lying down you are harder to hit. Tap a machine gun: close up you throw a grenade, from afar you shoot and it falls silent for a move. Tap a wounded comrade beside you to bandage them. Wire takes a move to cut.'},
{false,'Three wounds and you are carried off the field. A bad wound may last for life. The attack ends at dusk.'})local function bM(x,F)return x+(F-1)*bE end
local function dX(v,x,F)for g,ad in ipairs(v.ne)do if ad[1]==x and F==1 and ad[2]==1 then return g end end end
local function dV(v,x,F)for g,p in ipairs(v.fr)do if p[1]==x and p[2]==F then return g end end end
function X.soldier.aim(...)return(c.F[7009]or c.cold(7009,function()return bE,a5,H,s,bM,w,G end))(...)end
function X.soldier.new(v,bf)
v.lv,v.m,v.ne,v.fr,v.gr,v.t,v.hit,v.sv,v.low=bf,{},{},{},2,17-bf,0,0,nil
for F=1,a5 do for x=1,bE do v.m[bM(x,F)]=F>1 and F<a5 and(s(100)<=24 and 1 or s(100)<=13 and 2 or 0)or 0 end end
v.x,v.y=4,a5
local a2={1,2,3,4,5,6,7}for K=1,bf+1 do local g=s(#a2);v.ne[#v.ne+1]={table.remove(a2,g),1,0}end
for g=1,3 do v.fr[g]={({2,3,6})[g],a5,1}end
X.soldier.aim(v)end
local function go(v,aU)v.hit=v.hit+1
v.msg=aU
if v.hit>=3 then bt(0,b(false,'After that you remember only the sky and somebody\'s hands under your arms.'));return true end
end
local et={{false,'Something burned your shoulder. Bearable, and you can still fight.'},{false,'A blow in the side. The flask took half of it.'}}local function d7(...)return(c.F[7010]or c.cold(7010,function()return X,et,b,bE,a5,aB,E,H,s,bt,bM,dV,G,dX,go end))(...)end
function X.soldier.tap(...)return(c.F[7011]or c.cold(7011,function()return b,aB,a,eR,s,bM,dV,w,dX,d7 end))(...)end
local function fr(x,F,cH,e5)if e5 then a.ink(x-13,F+8,26,4);a.box(x-18,F+4,9,8);a.line(x-4,F-8,x+4,F-8);a.line(x,F-12,x,F-4);return end
local j={x-12,F-2,x-10,F-10,x-4,F-15,x+4,F-15,x+10,F-10,x+12,F-2,x-12,F-2}a.cut(x-12,F-15,24,32)if cH then a.ink(x-10,F-10,21,8);a.ink(x-5,F-14,11,4);a.ink(x-9,F+7,19,9)else a.box(x-9,F+7,19,9)end
a.g:polyline(j);a.box(x-6,F-2,13,9)end
function X.soldier.draw(...)return(c.F[7012]or c.cold(7012,function()return eh,ek,X,b,bE,a5,a,eP,eQ,b6,bt,Q,fr,bM,A,d7 end))(...)end
local cs={{{false,'field'},0},{{false,'wood'},1},{{false,'hill'},2},{{false,'river'},1},{{false,'town'},2}}X.command={name={false,'The staff map'},at={440,64}}dp.add('command',X.command.name,{false,'Break the front in one place, or push it back by the end of the sixth day.'},
{false,'The enemy is at the top, you are at the bottom. Choose a sector and give orders, three a day. The number on a flag is battalions; the enemy shows a question mark until you scout. Scouting shows the strength, and with an arrow where the enemy is about to strike. Defence is easier: a hill or a town gives two, a wood or a river one, trenches one more.'},
{false,'At night the orders are carried out. Strengths are compared, with a little luck. Three steps forward in one sector is a breakthrough and victory, three steps back a rout. Behind every battalion stand a thousand people.'})
function X.command.plan(v)local aG,cl
for g,k in ipairs(v.s)do k.hit=nil;local i=k.e-k.u-(k.p>0 and-1 or 0)-cs[k.t][2]*0.5+s(3);if k.e>=2 and(not cl or i>cl)then aG,cl=g,i end end
if aG and(cl>=1 or s(3)>1)then v.s[aG].hit=1 end
if v.lv==3 and s(2)==1 then local g=s(5);if v.s[g].e>=3 then v.s[g].hit=1 end end
end
function X.command.new(v,bf)v.lv,v.s,v.r,v.o,v.d,v.gun,v.lost,v.sel,v.log=bf,{},4,3,1,3,0,3,{}for g=1,5 do v.s[g]={u=2,e=2+(s(3)==1 and 1 or 0)-(s(4)==1 and 1 or 0),p=0,t=s(5)}end
for K=1,bf do local k=v.s[s(5)];k.e=k.e+1 end
v.er=1+bf
X.command.plan(v)
end
local eB={add=function(v,k)if v.r<1 then return b(false,'The reserve is empty.')end;if k.u>=6 then return b(false,'No room for more here.')end;v.r=v.r-1;k.u=k.u+1 end,back=function(v,k)if k.u<1 then return b(false,'Nobody is here.')end;v.r=v.r+1;k.u=k.u-1;k.atk=nil end,
see=function(v,k)if k.see then return b(false,'This has been scouted.')end;k.see=1 end,gun=function(v,k)if v.gun<1 then return b(false,'The shells have run out.')end;v.gun=v.gun-1;k.e=w(0,k.e-1);k.fire=1;k.see=1 end,dig=function(v,k)if k.dig then return b(false,'Trenches are dug here.')end;if k.u<1 then return b(false,'Nobody is here.')end;k.dig=1;k.atk=nil end,
atk=function(v,k)if k.atk then return b(false,'The order is given.')end;if k.u<1 then return b(false,'Nobody is here.')end;k.atk=1 end,}function X.command.order(v,f)if v.o<1 then a.err=b(false,'No more orders today: let the night come.');return end
local bp=eB[f](v,v.s[v.sel]);if bp then a.err=bp;return end
v.o=v.o-1
end
function X.command.night(...)return(c.F[7013]or c.cold(7013,function()return X,b,cs,aB,s,bt,w,G,A end))(...)end
local eJ,ex,ew,eI=91,12,250,26
local function fu(...)return(c.F[7014]or c.cold(7014,function()return bF end))(...)end
local function fv(D,x,F)local ab=pcall(fu,D,x,F);if not ab and D==5 then for g=0,1 do local l=x-24+g*28;bF.shape({l,F+10,l,F-4,l+10,F-12,l+20,F-4,l+20,F+10},3);bF.solid(l+7,F+2,6,8)end end end
local function fk(x,F,k,cH)a.cut(x-20,F-13,40,26);a.box(x-20,F-13,40,26);a.box(x-19,F-12,38,24)if cH then a.ink(x-17,F-10,10,20)else a.line(x-18,F-11,x-8,F+11);a.line(x-8,F-11,x-18,F+11);a.line(x-7,F-11,x-7,F+11)end
a.bold(x-6,F-11,k,24,18,true)
end
function X.command.draw(...)return(c.F[7015]or c.cold(7015,function()return X,b,cs,ew,ex,bF,eI,eJ,E,a,b6,H,Q,fk,fv end))(...)end
local bG={[116]={false,'private'},[117]={false,'sergeant'},[118]={false,'lieutenant'},[119]={false,'colonel'},[120]={false,'general'}}
function Y.war()local e=n.S(a.hero);for K,ac in ipairs(a.Events.list)do if ac.k=='war'and(ac.co==nil or ac.co==n.C(a.hero)or ac.cid==e)then return ac end end end
function Y.inArmy()local P=a.Jobs.current;return P and P.roleId>=116 and P.roleId<=120 and P.roleId or nil end
function Y.locked()return Y.f~=nil end
local eC={{{false,'The first week: they teach you to dig. Digging turned out to be the chief military craft.'},{false,'The kitchen fell behind, but the band caught up. You march to music and hunger.'},{false,'There is a new map at headquarters. The old one went to the cook, with stains marking the supplies.'}},
{{false,'Rain for the third week. The boots lead a life of their own and walk by themselves.'},{false,'At night they sang on the other side. A known tune, foreign words.'},{false,'The mail came. Somebody was sent socks, and the whole company discusses them.'}},
{{false,'They say this is the last offensive. They said so last time too.'},{false,'It is spring and a lark sings over no man\'s land. Both sides listen.'},{false,'Somebody planted onions on the parapet. They came up before the order did.'}},
}function Y.start(...)return(c.F[7016]or c.cold(7016,function()return Y,b,d,a,n,s end))(...)end
local function fE(...)return(c.F[7017]or c.cold(7017,function()return Y,a,w end))(...)end
function Y.fighting()local v=L.cur;return v and not v.stars and v.gig and v.gig.id=='front'end
function Y.battle(...)return(c.F[7018]or c.cold(7018,function()return Y,c,L,ai,a,H,fE end))(...)end
local function e3(j,aU)j.alive=false;j.health=0;j.deathCause='violence';j.deathNote=aU;Y.f=nil;b0.checkDeathBio()end
local dj={{false,'a medal for bravery'},{false,'a medal for saving a comrade'},{false,'an order, heavy and on a pin'}}b1.NAMES.front={false,'At the front'}function b1.ENDS.front(...)return(c.F[7019]or c.cold(7019,function()return Y,ai,b,d,bG,E,a,H,s,e3,w end))(...)end
function Y.home(...)return(c.F[7020]or c.cold(7020,function()return Y,c,ai,al,b,d,dj,ax,bG,u,E,a,n,w end))(...)end
function Y.promote(q)local P=a.Jobs.current;local m=a.Jobs.role(q);if not P or not m then return end
local bY=a.Jobs.role(P.roleId);local g=m[6]/bY[6]P.roleId,P.posTitle,P.tier,P.load=q,b(m[4],m[5]),m[3],m[8];P.basePay=A((P.basePay or P.weeklyPay)*g);P.weeklyPay=A(P.weeklyPay*g)
a.person.job,a.person.jobTitle=q,P.posTitle..' · '..(P.employer or'')end
function Y.desert(...)return(c.F[7021]or c.cold(7021,function()return Y,c,b0,b,aB,ax,a,n end))(...)end
local function e9(...)return(c.F[7022]or c.cold(7022,function()return Y,ai,b,dj,eC,bF,bG,E,a,n,G end))(...)end
u.later('army_call:big',118,function()return Y,b,u,a,n end)
function Y.week(j)local ac=Y.war()if ac and Y.inArmy()and not Y.f and not ac.served and not u.q[1]and n.S(a.hero)then ac.served=1;u.push('army_call',{})end
end
L.ROLE[116],L.ROLE[117],L.ROLE[118],L.ROLE[119],L.ROLE[120]='seek','seek','truth','truth','truth'
L.CALL.soldier,L.CALL.command={false,'The flare is up: it is time.'},{false,'The map is spread, the pencils are sharp.'}L.THANKS.soldier,L.THANKS.command={false,'A comrade found you three towns away. He brought that very flask.'},{false,'A soldier saluted you in the market with a cabbage under his arm.'}
b1.GAME.soldier,b1.GAME.command={false,'a battle'},{false,'command'}c.reg('army',{reset=function()Y.f=nil end,week_end=au,extra=function()return{f=Y.f}end,setExtra=function(x)Y.f=x.f end,screens={front=e9},})
end
do
local a=c.V
local b,u,bB=a.L,a.Scene,a.Days
local s,aL,cP=u.dice,bB.try,u.fx
local function E(J)return b(J[1],J[2])end
local function fy(aD,cb,fp,bp,eV)return function(j,l)if s(100)<=aD then return E(fp)..' '..cP(j,cb,l)end;return E(eV)..' '..cP(j,bp,l)end end
u.later('q_circus q_petard q_twin q_flat q_bees q_piano q_chess q_ring q_vote q_ladder q_film:when=1910 q_swap q_frost:cold=1 q_heat:hot=1 q_goat q_ghost q_match q_debtor q_lamp q_lost q_stamp q_paint q_guard q_parade q_string q_find q_defend',119,function()return b,u,a,s,cP,fy,aL end)for K,g in ipairs({'q_circus','q_petard','q_twin','q_flat','q_bees','q_piano','q_chess','q_ring','q_vote','q_ladder','q_film','q_swap','q_frost','q_heat','q_goat','q_ghost','q_match','q_debtor','q_lamp','q_lost'})do bB.STREET[#bB.STREET+1]=g end
local bn=bB.TRADE
bn[16],bn[23],bn[24],bn[25],bn[26]={'q_stamp'},{'q_paint'},{'q_guard','q_parade'},{'q_string'},{'q_find'}bn[14]={'d_case','q_defend'}function bB.fits(g)local I,z=u.mark(g),a.heat(a.hero)return not(I.cold and z>-1 or I.hot and z<22 or I.when and a.year<I.when or g=='q_parade'and not(a.Army and a.Army.inArmy()))
end
local cw=a.Runs.EV
local function at(ag,h)if cw[ag]then cw[ag][#cw[ag]+1]=h end end
for K,ag in ipairs({'lorry','bus','call'})do
at(ag,{{false,'Road menders ahead. They are digging to find where they dug yesterday.'},{{false,'Wait with them'},{t=20,m=3,z=-6},{false,'They gave you tea from a kettle found in the same hole.'}},{{false,'Drive round over the field'},{t=4,l=-6,z=4},{false,'The field was a vegetable garden. Whose, they shouted after you.'}}})
at(ag,{{false,'At the crossing the traffic policeman is dancing. The traffic stands and watches.'},{{false,'Clap'},{t=12,m=10},{false,'He bowed and let you through first.'}},{{false,'Drive through to the music'},{t=1,z=2},{false,'You kept the beat.'}}})
at(ag,{{false,'A car by the road with legs sticking out from under it. The legs are waving.'},{{false,'Stop and help'},{t=18,m=10},{false,'You lent a spanner. The legs said thank you.'}},{{false,'Hoot and drive on'},{m=-4},{false,'The legs replied with a gesture. You did not know legs could do that.'}}})
at(ag,{{false,'Geese cross the road in formation. The last one stops and looks at your number plate.'},{{false,'Let them all pass'},{t=8,m=4},{false,'They passed. The last one nodded.'}},{{false,'Squeeze along the edge'},{t=2,l=-4},{false,'You passed side by side. The goose did not yield a feather.'}}})
end
local V=a.Way.EV
local function bl(ag,h)V[ag][#V[ag]+1]=h end
bl('foot',{{false,'A door stands in the middle of the field. Just a door in its frame, no house.'},{{false,'Go in'},{m=10,st=-8},{false,'On the other side is the same field, but the mood is different.'}},{{false,'Knock'},{m=6,t=5},{false,'Nobody opened. Politeness costs nothing.'}}})
bl('foot',{{false,'Mowers are having lunch under a birch and wave a spoon at you.'},{{false,'Join them'},{t=40,s=35,m=8},{false,'Kvass, bacon, a cucumber and three years of news.'}},{{false,'Help with the mowing'},{t=90,e=-14,c=4,m=5},{false,'You did two rows. They paid you and taught you to whet a scythe.'}}})
bl('foot',{{false,'Boys are building a dam and ask a toll: one secret.'},{{false,'Tell a secret'},{m=10,st=-10},{false,'You feel lighter. The secret will go no farther than the brook.'}},{{false,'Wade across'},{t=10,h=-1},{false,'Wet feet, but the secret is still yours.'}}})
bl('foot',{{false,'A notice on a post: "Careful, it gets interesting further on."'},{{false,'Go carefully'},{t=20,m=5},{false,'It was interesting: a nest, a rainbow and somebody\'s dancing sheep.'}},{{false,'Add "very"'},{m=8},{false,'The next traveller stopped and straightened his hat.'}}})
bl('wheels',{{false,'Two carts met on the bridge. Neither has given way since morning. They already share a fire.'},{{false,'Make peace'},{t=15,m=8},{false,'They tossed a coin. It fell into the river and both went in after it.'}},{{false,'Look for a ford'},{t=35,k=-1},{false,'There was a ford. By the sign "no ford".'}}})
bl('wheels',{{false,'A village fair right on the road. You are surrounded by bread rings.'},{{false,'Buy a bit of everything'},{c=-3,s=30,m=10,t=25},{false,'They hung a string of bread rings on the mirror. It is an ornament now.'}},{{false,'Drive slowly through'},{t=15},{false,'On the way out you found two children and a cock in the back. You returned them.'}}})
bl('wheels',{{false,'An oven stands by the road. Just an oven, warm, with a smell coming from it.'},{{false,'Look inside'},{s=25,m=8,t=8},{false,'A pie and a note "one slice a person". You were honest.'}},{{false,'Put some wood in'},{m=10,t=5},{false,'The next one will have it hot.'}}})
c.reg('chance',{})
end
do
local a=c.V
local Q,G,w,A,H=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,u=a.L,a.Scene
local n,ai,s=a.World,a.Hero,u.dice
local function t()return a.elapsed or 0 end
local N={last={}}a.Care=N
local dl={{false,'Health'},{false,'Energy'},{false,'Food'},{false,'Nerves'}}
local function E(J)return b(J[1],J[2])end
local function c6(j,g)return A(g==1 and j.health or g==2 and j.energy or g==3 and j.satiety or j.stress or 0)end
local function bp(j,g)local J=c6(j,g);if g==4 then return J>=70 end;return J<=({35,18,25})[g]end
local function b6(...)return(c.F[7023]or c.cold(7023,function()return c,ai,b,a,H end))(...)end
local function fo(bd,k,ga)return{bd,function()a.open(k,ga or 1)end}end
local function fZ(bd)return{bd,function()c.tx(function()a.Week.restDay()end)end}end
local function d1(...)return(c.F[7024]or c.cold(7024,function()return c,N,b,a,n,b6,H,fo,w,t,fZ end))(...)end
local function aU(...)return(c.F[7025]or c.cold(7025,function()return b,a end))(...)end
local function ao(...)return(c.F[7026]or c.cold(7026,function()return b,dl,E,a,H,Q,d1,c6,aU end))(...)end
local function ce()a.screen='care';a.filter=4;ao()end
local function ak(g)return{{false,'Show every way'},function()a.Scene.after=function()a.open('care',g)end;return b(false,'You took a sheet and wrote down what helps.')end}end
local function fh(g)return function(j)if s(3)>1 then return b(false,'It did not go away, but it did not get worse.')end
if g==4 then j.mood=H((j.mood or 60)-8,0,100);j.stress=G(100,j.stress+6);return b(false,'In the evening you shouted at the coat stand. It kept silent, the neighbours did not.')end
if g==1 then j.health=w(8,j.health-4);return b(false,'By evening it was worse. The body keeps a record.')end
j.health=w(8,j.health-3);return b(false,'It went dark before your eyes right on the stairs. You sat for a while and it passed.')end end
u.later('care_4 care_3 care_2 care_1',120,function()return u,ak,fh end)local function cI(j,af)if not j.alive or a.noEvents or a.Army and a.Army.f or not n.S(a.hero)or a.EduLaw.prisonDays>0 or u.q[1]or a.Way and a.Way.cur then return end
local D=n.city(a.hero);if not D or D.ghost then return end
for K,g in ipairs({1,4,3,2})do
if bp(j,g)and t()-(N.last[g]or-99)>=12 and t()-(N.any or-99)>=4 then
N.last[g],N.any=t(),t();u.push('care_'..g,{})if af and not af.stopReason then af.stopReason=E(dl[g])..': '..c6(j,g)..'.'end
return
end
end
end
N.remedies=d1
c.reg('care',{reset=function()N.last,N.any,N.guest,N.cup,N.walk={},nil,nil,nil,nil end,day_step=cI,extra=function()return{l=N.last,a=N.any,g=N.guest}end,setExtra=function(x)N.last,N.any,N.guest=x.l or{},x.a,x.g end,screens={care=ao,nerves=ce}})
end
do
local a=c.V
local Q,G,w,A,H=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local n,aj,aE,u,ah,R,aW,_=a.World,a.Civic,a.Know,a.Scene,a.Politics,a.Town,a.Mayor,a.EduLaw
local function E(J)return b(J[1],J[2])end
local function t()return a.elapsed or 0 end
local function s(i)return u.dice(i)end
local U={}a.Purse=U
local r
local function aQ()return{g={},t=0}end
r=aQ()U.short=a.money
local cx={care={{{false,'Doctors'},0.42,2.2},{{false,'Nurses, orderlies'},0.30,0.9},{{false,'Medicines, bandages'},0.16},{{false,'Repairs, heating, food'},0.12}},
edu={{{false,'Teachers'},0.62,1.3},{{false,'Caretakers'},0.12,0.6},{{false,'Books, heating, repairs'},0.26}},safe={{{false,'Policemen'},0.48,1.1},{{false,'Firemen'},0.26,1},{{false,'Cars, uniforms, radios'},0.26}},
clean={{{false,'Fitters, engineers'},0.28,1.1},{{false,'Sweepers, dustmen'},0.34,0.65},{{false,'Pipes, pumps, lorries'},0.38}},road={{{false,'Road workers'},0.46,0.9},{{false,'Gravel, asphalt, rollers'},0.54}},
social={{{false,'People on benefit'},0.72,0.25},{{false,'Carers, tutors'},0.16,0.8},{{false,'Food, coal for shelters'},0.12}},}U.STAFF=cx
local function a3(W)for K,bO in ipairs(aW.LINES)do if bO[1]==W then return bO end end end
function U.staff(e,W,g)local h,a1=cx[W][g],aW.cost(e,a3(W))local Z=a1*h[2]if not h[3]then return nil,nil,A(Z)end
local cg=w(1,A(ah.flow(e).wage*h[3]))return Z>0 and w(1,A(Z/cg))or 0,cg,A(Z)end
function U.doctors(e)
local D=n.Cities()[e]if(D.d and D.d.doctors or 0)<=0 then return 0 end
return(U.staff(e,'care',1))end
U.sum=0
local function c_(...)return(c.F[7027]or c.cold(7027,function()return b,U,a,H,Q,w,G end))(...)end
function U.noise(gi,i)return H(6+A(120*(i/w(1,gi))^0.7),7,100)end
function U.steal(...)return(c.F[7028]or c.cold(7028,function()return c,b,aW,U,ah,a,Q,w,G end))(...)end
function U.term(e,ge)return a.Code.term(e,ge)end
function U.owed()return r.back and r.back[2]or 0 end
function U.clear()r.back=nil end
function U.owe(e,i)if i>0 then r.back={e,i}end end
function U.seize()local M,j=r.back,a.person
if not M then return 0 end
r.back=nil
local i=G(w(0,j.cash),M[2])if i<1 then return 0 end
j.cash=j.cash-i
if n.Cities()[M[1]]then local K,gg=ah.ensureCityGov(M[1]);ah.treasury[M[1]]=gg+i end
a.log(b(false,'Court'),b(false,'What was stolen went back to the treasury: ')..a.dollars(i)..'.')return i
end
local cy={{{false,'A night train, a false passport'},66,{false,'The passport belongs to a man with a moustache. You will have to grow one.'}},
{{false,'A smugglers\' boat'},84,{false,'Reliable, but they take a sixth of all you carry.'}},{{false,'An official visit'},78,{false,'Free and with a band. If nobody suspects you yet.'}},
}U.WAY=cy
function U.fare(g,e)if g==1 then return(ah.flow(e).wage)*6 elseif g==2 then return w(50,Q(a.person.cash/6))end
return 0
end
function U.chance(g)return H(A((a.Odds.sneak(cy[g][2]))-aW.susp*(g==3 and 0.75 or g==1 and 0.35 or 0.2)),5,95)
end
function U.havens(...)return(c.F[7029]or c.cold(7029,function()return n end))(...)end
local function fB(bX)if a.Runs then a.Runs.cur=nil end;if a.Trip then a.Trip.cur=nil end
a.hero=n.cityHex(bX);a.sel,a.center=a.hero,a.hero
a.Items.onHexEnter(a.hero);a.Transit.syncHere();n.updateRoutes()aE.onArrive(bX);if a.Store.swapActiveTown then a.Store.swapActiveTown(bX)end
end
function U.flee(...)return(c.F[7030]or c.cold(7030,function()return c,b,_,aW,U,ah,r,a,n,s,Q,G,fB,t end))(...)end
u.later('p_hunt',121,function()return b,_,U,r,u,a,s,Q,w,G,t end)local er={0.8,1,1.3,1.7,2,2.5}local function gl(e,i)return 7*math.log(1+i/(2*ah.flow(e).wage))/(er[n.Cities()[e].class or 1]or 1)end
local bG={{50,{false,'your name on a plaque'}},{500,{false,'an honorary citizen'}},{5000,{false,'a street named after you'}}}
function U.given(e)return r.g[e]or 0 end
function U.rank(e,i)local q
for K,m in ipairs(bG)do if(i or U.given(e))>=m[1]*ah.flow(e).wage then q=m end end
return q
end
function U.note(...)return(c.F[7031]or c.cold(7031,function()return b,U,ah,r,E,a,n,w,G,A,gl end))(...)end
local dd={{'town',{false,'Treasury'},{false,'The town decides what to spend it on. The roads will show.'}},
{'care',{false,'Hospital'},{false,'Medicines, doctors, beds. Health care improves while the money lasts.'}},{'edu',{false,'Schools'},{false,'Books, stoves, teachers. Schools stay open while the money lasts.'}},
{'clean',{false,'Parks'},{false,'Trees, sweepers, clean water. The town is cleaner while the money lasts.'}},{'poor',{false,'The poor'},{false,'A soup kitchen and coal for winter. Not all say thanks, but all remember.'}},
}U.GIFT=dd
function U.weeks(e,W,i)local bO=a3(W);if not bO then return 0 end
local v=w(1,ah.base(e)*0.92*bO[3]*0.1)return G(104,Q(i/v))end
function U.give(...)return(c.F[7032]or c.cold(7032,function()return c,aj,b,aW,U,ah,E,R,a,n,Q,w,G,A end))(...)end
function U.go(fA,l)U.mode,U.arg,U.sum,U.way,U.to,U.from=fA,l,0,1,1,a.screen
U.back={a.screen,a.filter}a.err=nil;a.filter,a.page=1,1;a.screen='purse'end
local function dU()local M=U.back or{'politics'};a.screen=M[1];a.filter=M[2]end
local function aL(bL)return function()local ab,ag=bL();if not ab then a.err=ag or b(false,'Not now.')end end end
local function aK(F,l,M,v)a.text(16,F,l,292,18);if M then a.bold(312,F,M,152,19,true)end;if v then a.text(16,F+24,v,448,16)end end
local function ch(i)local k=string.format('%.1f',i):gsub('%.0$','');return b(false,k)..'%'end
local a9={}function a9.flow(...)return(c.F[7033]or c.cold(7033,function()return b,aW,U,ah,E,R,a,n,w,ch,aK end))(...)end
function a9.line(...)return(c.F[7034]or c.cold(7034,function()return b,aW,U,ah,cx,E,a,n,a3 end))(...)end
function a9.steal(...)return(c.F[7035]or c.cold(7035,function()return b,aW,U,ah,a,w,c_,aL end))(...)end
function a9.gift(...)return(c.F[7036]or c.cold(7036,function()return dd,b,U,E,a,a3,w,c_,aL end))(...)end
function a9.great(...)return(c.F[7037]or c.cold(7037,function()return b,U,a,dU,w,c_ end))(...)end
function a9.flee(...)return(c.F[7038]or c.cold(7038,function()return b,aW,U,E,a,n,cy,H,aL end))(...)end
local function ao(...)return(c.F[7039]or c.cold(7039,function()return U,ah,R,a,n,a9,dU end))(...)end
local function au(j)if r.back and not r.hunt and not _.legalCase and not a.jailed()then r.back=nil end
local z=r.hunt
if z and not a.noEvents and not a.jailed()and t()>=z[3]and n.S(a.hero)and n.Cities()[n.S(a.hero)].country~=z[1]then
if u.push('p_hunt',{c=n.S(a.hero),m=a.dollars(z[2]),s=z[2]})then z[3]=t()+45 end
end
end
c.reg('purse',{reset=function()r=aQ();U.mode,U.sum,U.up,U.back=nil,0,nil,nil end,week_end=au,extra=function()return r end,setExtra=function(x)r=aQ();for g,J in pairs(x)do r[g]=J end;local ad={};for g,J in pairs(r.g or{})do ad[tonumber(g)or g]=J end;r.g=ad end,
screens={purse=ao},})
end
do
local a=c.V
local Q,G,w,A,H=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local n,_,T,u,aB,ah=a.World,a.EduLaw,a.Prison,a.Scene,a.Odds,a.Politics
local s=u.dice
local function E(J)return b(J[1],J[2])end
local function t()return a.elapsed or 0 end
local N={};a.Code=N
local ae,b_=365,99999
N.YEAR,N.EVER=ae,b_
function N.law(...)return(c.F[7040]or c.cold(7040,function()return a end))(...)end
local function co(i,l,M,v)local ag,g=i%10,i%100;return i..' '..(ag==1 and g~=11 and l or ag>=2 and ag<=4 and(g<12 or g>14)and M or v)end
function N.span(I)if I>=90000 then return b(false,'for life')end
if I<60 then return I..b(false,' days')end
local F=Q(I/ae);local ag=Q((I-F*ae)/30.5)local k=F>0 and(a.ru and co(F,'год','года','лет')or F..(F==1 and' year'or' years'))or''if ag>0 and F<10 then k=k..(k~=''and' 'or'')..(a.ru and ag..' мес.'or ag..(ag==1 and' month'or' months'))end
return k
end
local al={{{false,'Murder'},15*ae,1},{{false,'Violent felony'},15*ae,1},{{false,'Armed raid'},6*ae},{{false,'Assault & raid'},2*ae},{{false,'An attempted raid'},300},{{false,'Robbery'},500},{{false,'Attempted robbery'},120},{{false,'Robbery and extortion'},4*ae},
{{false,'Extortion'},300},{{false,'Threats and extortion'},240},{{false,'Burglary'},270},{{false,'Illegal enterprise'},300},{{false,'Attempted bribery'},60},{{false,'Bribery'},150},{{false,'Corruption'},2*ae},
{{false,'Desertion'},2*ae,2},{{false,'Carrying stolen goods'},60},{{false,'Keeping stolen goods'},90},{{false,'Confession'},200},{{false,'A tip from a former partner'},ae},
}local function aF(k)for K,g in ipairs(al)do if E(g[1])==k then return g end end end
function N.theft(e,i)local D=n.Cities()[e]local cg=w(500,(a.Civic.meanWeeklyWage(D)or 40)*52)return A(1.2*ae*(w(0,i)/cg)^0.5)end
function N.term(e,i)return H(N.theft(e,i),45,30*ae)end
function N.grand(e,i)return i>=ah.base(e)*2 end
function N.threat(...)return(c.F[7041]or c.cold(7041,function()return N,b,a,n,ae,Q,G,A end))(...)end
function _.openCase(...)return(c.F[7042]or c.cold(7042,function()return _,T,a,n,Q,aF,w,G,t,A end))(...)end
function N.capital(S,ay)ay=ay or N.law(S.country)return ay.death and((S.kills or 0)>=2 or ay.harsh>=2 and(S.kills or 0)>=1 or S.war==1 or ay.harsh==3 and S.grand==1)or false
end
function N.range(S)local ay=N.law(S.country)local I=S.prisonDays*ay.k*N.soft(S)local l,M=A(I*0.75),A(I*1.25)local fK=M>ay.top*ae or(S.kills or 0)>=1
return G(l,ay.top*ae),G(M,ay.top*ae),N.capital(S,ay)and'death'or fK and ay.life and(M>ay.top*ae or(S.kills or 0)>=2 or ay.harsh>=2)and'life'or nil
end
function N.soft(S)local g=1
if S.hasLawyer then g=g*(S.star and 0.6 or 0.78)end
if S.speech then g=g*(S.speech>=26 and 0.6 or S.speech>=16 and 0.75 or S.speech>0 and 0.88 or 1.1)end
if S.plea=='guilty'then g=g*0.7 elseif S.plea=='back'then g=g*0.55 end
return g
end
function N.fee(S,bU)return A((35+G(S.prisonDays,25*ae)*0.25)/5)*5*(bU and 4 or 1)end
local cV=_.mercy
function _.mercy(S)local i,aU=cV(S)local ad=S.prisonDays>10*ae and 0.45 or S.prisonDays>2*ae and 0.65 or S.prisonDays>200 and 0.85 or 1
if S.plea then ad=0 end
return A((i+(S.star and 10 or 0))*ad),aU
end
local function ar(af,k)a.log(b(false,'Court'),k);if af then af.stopReason=k end;a.err=k end
local function dP(...)return(c.F[7043]or c.cold(7043,function()return N,_,T,u,a,s,aF,t end))(...)end
N.jail=dP
local function fw(S,ay)local i=S.kills or 0;return i>=2 and 50 or i==1 and(ay.harsh==3 and 35 or ay.harsh==2 and 14)or 0 end
function N.verdict(...)return(c.F[7044]or c.cold(7044,function()return N,b_,b,_,aB,T,a,ae,s,dP,fw,w,G,t,A,ar end))(...)end
function _.hearing(j,af)local S=_.legalCase
if not S or _.prisonDays>0 then return end
if n.C(a.hero)~=S.country then
if not S.absent and t()>=S.dueDay+30 then
S.absent=t();S.prisonDays=A(S.prisonDays*1.15)+7;S.fine=Q(S.fine*1.5)if af then af.stopReason=b(false,'Tried in absence: a harsher sentence waits if you return.')end
elseif S.absent and not S.kills and t()>(tonumber(S.absent)or S.dueDay)+N.limit(S)then
_.legalCase=nil
ar(af,b(false,'The case is too old now: nobody at home is looking for you. The detective even sent a postcard.'))
end
return
end
if t()<S.dueDay then return end
if S.prisonDays>60 and not S.asked and not a.noEvents then
S.asked=1
if u.push('law_day',{c=S.cid,m=S.charge})then return end
end
N.verdict(j,af)end
function N.limit(S)return H(S.prisonDays,3*ae,15*ae)end
u.later('law_day:must law_said:must:jail:quiet law_eve:must:jail:quiet',122,function()return b,_,aB,u,a,G end)local function bs(i,k)T.kind,T.kill=nil,nil
T.total=T.served+i;_.prisonDays=w(1,i)a.log(b(false,'Court'),k);a.err=k
end
function N.appeal(...)return(c.F[7045]or c.cold(7045,function()return c,N,b,_,aB,T,a,ae,bs,s,w,t,A end))(...)end
function N.appealFee(bU)return A((60+G(T.total,25*ae)*0.15)/5)*5*(bU and 4 or 1)end
function N.appealOdds(bU)return H(14+_.countryLaw(T.co).courtIndep*3+(bU and 22 or 0)+aB.s(4)*2,5,80)end
function N.begOdds()local j,F=a.person,T.served/ae
return H(A(6+F*3+aB.fame(n.S(a.hero))/8+(T.guard-50)/5+(j.vet and 8 or 0)-(T.kills or 0)*8+((j.mood or 50)>60 and 2 or 0)),2,70)
end
function N.beg(...)return(c.F[7046]or c.cold(7046,function()return c,N,b,_,aB,T,a,ae,bs,Q,w,t end))(...)end
function N.board()if T.kind=='death'then return b_ end
if T.kind=='life'then return N.law(T.co).board*ae end
return A(T.total*(T.total>8*ae and 0.66 or 0.5))end
function N.day(...)return(c.F[7047]or c.cold(7047,function()return b_,b,_,T,u,a,ae,bs,s,w,t,A,ar end))(...)end
function N.left()if T.kill then return b(false,'execution in days: ')..w(0,T.kill-t())end
if T.kind=='life'then return b(false,'for life · served ')..N.span(T.served)end
return b(false,'left ')..N.span(_.prisonDays)..b(false,' of ')..N.span(w(T.total,_.prisonDays+T.served))
end
local function dw()a.screen=a.jailed()and'prison'or'law'end
local function fP(...)return(c.F[7048]or c.cold(7048,function()return N,b,T,a,dw,t end))(...)end
local function e1(...)return(c.F[7049]or c.cold(7049,function()return N,b,E,a,n,ae,dw,w,G,A end))(...)end
function N.card(...)return(c.F[7050]or c.cold(7050,function()return c,N,b,_,aB,a,t end))(...)end
c.reg('code',{extra=function()return{k=T.kind,n=T.kills,c=T.crime,o=T.co,d=T.day,x=T.kill,a=T.app,b=T.beg,e=T.eve}end,
setExtra=function(x)T.kind,T.kills,T.crime,T.co,T.day,T.kill,T.app,T.beg,T.eve=x.k,x.n,x.c,x.o,x.d,x.x,x.a,x.b,x.e end,reset=function()T.kind,T.kills,T.crime,T.co,T.day,T.kill,T.app,T.beg,T.eve=nil,nil,nil,nil,nil,nil,nil,nil,nil end,
screens={plea=fP,law_code=e1},})
end
do
local a=c.V
local Q,G,w,A,H=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,aq=a.L,a.roll
local n,aj,ai,u,bm,bC,aN,aP,ax=a.World,a.Civic,a.Hero,a.Scene,a.Story,a.Events,a.Items,a.Week,a.Past
local s=u.dice
local function E(J)return b(J[1],J[2])end
local function t()return a.elapsed or 0 end
local function aT(e)return n.title(n.Cities()[e])end
local function bA(j,bx,f7)j.mood=H((j.mood or 60)+bx,0,100);j.stress=H((j.stress or 0)+f7,0,100)end
local function bw(e,i)if a.Politics then a.Politics.addFame(e,i)end end
local am
local function cE()return{hits={},plan=nil,met={}}end
am=cE()local y={}a.Doom=y
function y.hits()return am.hits end
local function bg(dM,ab,q)local bi,m={[dM]=0},{dM};local g=1
while m[g]do local o=m[g];g=g+1
if ab(o)then return o end
if bi[o]<(q or 1)then for I=1,6 do local P=n.near(o,I);if P and not bi[P]then bi[P]=bi[o]+1;m[#m+1]=P end end end
end
end
local al={tsunami={{false,'Tsunami'},{false,'First the sea went out and the children ran to gather fish. Then it came back higher than the roofs. The lower town of {c} is gone.'},150,0.55,45,function(z)return bg(z,function(o)return n.W(o)==0 end)end},
quake={{false,'Earthquake'},{false,'Forty seconds. First the dishes rang, then they fell silent. In {c} one wall of three still stands.'},130,0.62,40,function(z)return bg(z,function(o)return n.T(o)==3 end,2)end},
volcano={{false,'An eruption'},{false,'The mountain the tourists climbed has woken. Over {c} it has been night for three days and grey snow falls.'},170,0.5,35,function(z)return bg(z,function(o)return n.T(o)==3 end)end},
storm={{false,'Hurricane'},{false,'The wind took the roofs off {c} and put them down in the next field, almost in order.'},60,0.85,25,function()return true end},blaze={{false,'The great fire'},{false,'It began in a candle store. By morning half of {c} was gone, and the chimneys stand like a forest.'},100,0.75,30,function(K,D)return D.class>=2 end},
dam={{false,'A burst dam'},{false,'The dam above {c} did not survive the spring. The water came at night and took bridges, gardens and ground floors.'},110,0.7,35,function(z)return bg(z,function(o)return n.W(o)and n.W(o)~=0 or n.T(o)==2 end)end},
stone={{false,'A meteorite'},{false,'At noon there were two suns over {c}. One fell on the market square. Professors are coming from all over the world.'},80,0.8,20,function(z)return aq(z,771,4)==1 end},
}local ey={'tsunami','quake','volcano','storm','blaze','dam','stone'}y.KIND=al
local function d4(j,i)if j.energy<i+4 then a.err=b(false,'No strength left.');return false end;j.energy=j.energy-i;return true end
local eA={{{false,'Pull people out of the rubble (30 energy)'},function(j,ac)
if not d4(j,30)then return false end
local i=1+s(4);bw(ac.cid,14);bA(j,12,8);ai.gainCraft(j,12,3)if ax then ax.add(b(false,'Disaster in ')..aT(ac.cid)..b(false,'. People you pulled from the rubble: ')..i..'.')end
a.err=b(false,'People you pulled out: ')..i..b(false,'. One asked if the table was laid.')end},{{false,'Save your own things'},function(j)am.keep=t();bA(j,-6,4);a.err=b(false,'You carried out a suitcase, a cat and somebody\'s samovar.')end},
{{false,'Leave with the refugees'},function(j)j.satiety=w(10,(j.satiety or 50)-15);bA(j,-8,6);a.err=b(false,'The road is full of carts. Choose on the map where to go.')end},
}for g,I in pairs(al)do bC.KINDS[g]={weeks=4,care=-1,econ=-4,t=I[1],x=I[2],e={false,'The town lies in ruins for many months: half of the offices are closed, hands are needed, prices and people are angry.'},o=eA}end
function y.strike(aF,e)local I,D,j=al[aF],n.Cities()[e],a.person
if not I or not D or D.ghost then return false end
local dL=n.S(a.hero)==e and not(a.jailed and a.jailed())for o=#bm.mods,1,-1 do local ag=bm.mods[o];if ag.cid==e and ag.ruin then table.remove(bm.mods,o)end end
am.hits[e]={k=aF,d=t(),y=a.year,n=D.live or D.pop}bm.mods[#bm.mods+1]={cid=e,clean=-5,care=-5,safe=-3,econ=-26,left=I[3],total=I[3],ruin=1}D.basePop=D.basePop or D.pop;D.live=w(40,Q((D.live or D.pop)*I[4]));D.pop=D.live;D.children,D.seniors=nil,nil
local by=aN.ownedHome[e];local cd
if by then by.cond=w(1,(by.cond or 5)-3-s(4));by.tenant=false;cd=b(false,'Your house is damaged.')end
for K,p in ipairs(a.Biz.firms)do if p.cid==e then p.cond=w(1,p.cond-4);p.stock=Q(p.stock/3);p.idle=2;cd=b(false,'Your business has suffered.')end end
for K,v in ipairs(a.Know.contacts)do if v.cid==e then v.trust=H((v.trust or 20)+(dL and 8 or 0),0,100)end end
bC.spawn(aF,e)a.layerKey=nil
if cd then a.log(b(false,'Losses'),aT(e)..': '..cd)end
if dL then
if aN.lease and aN.lease.cid==e and s(2)==1 then aN.lease=nil;aN.syncHousing()end
local f2=a.Goods and a.Goods.has('safe')and 8 or 0
if s(100)<=I[5]-f2 then j.health=w(4,j.health-14-s(16));a.Body.hurt(j,({'ribs','arm','leg','head'})[s(4)],E(I[1])..'.')end
if j.alive and s(100)<=2 then a.Body.die('luck',E(I[1])..b(false,'. The town had taken two hundred years to build.'));return true end
if ax then ax.add(E(I[1])..': '..aT(e)..b(false,'. You were there.'),true)end
end
return true
end
function y.text(e)local z=am.hits[e]if not z or ax.ruinLevel(e)<=0 then return nil end
return E(al[z.k][1])..', '..z.y,u.say(al[z.k][2],{c=e})..b(false,' Before that ')..a.num(z.n)..b(false,' people lived here.')
end
local fI=ax.ruinText
function ax.ruinText(e)local l,M=y.text(e);if l then return l,M end;return fI(e)end
u.later('dm_omen:thing dm_come',123,function()return b,am,u,bm,a,n,s,bw,w,G,t,d4,bA end)local fH=aN.onHexEnter
function aN.onHexEnter(z)fH(z)
local v=n.S(z);local m=v and am.hits[v]if m and ax.ruinLevel(v)>25 and am.met[v]~=m.d and m.d<t()then am.met[v]=m.d;if u.push('dm_come',{c=v})then am.door=true end end
end
function y.door()if am.door then am.door=nil;return u.q[1]~=nil end end
local function e4(j)
local h=am.plan
if h then
if t()<h.d then return end
am.plan=nil
if h.c==n.S(a.hero)and am.warn then am.warn=nil;bw(h.c,15)end
local eY=j.cash
y.strike(h.k,h.c)if j.alive and h.c==n.S(a.hero)and not(am.keep and t()-am.keep<15)then local i=G(Q(eY*0.2),150);if i>0 then j.cash=j.cash-i;a.log(b(false,'Losses'),b(false,'Left under the rubble: ')..a.dollars(i))end end
return
end
if t()<60 or s(64)>1 or bC.pending then return end
local ak=n.Cities()local e=s(7)==1 and n.S(a.hero)or s(#ak)local D=ak[e]if D.ghost or ax.ruinLevel(e)>0 then return end
local ab={}for K,g in ipairs(ey)do if al[g][6](D.cells[1],D)then ab[#ab+1]=g end end
if#ab==0 then return end
am.plan={k=ab[s(#ab)],c=e,d=t()+7+s(7)}if e==n.S(a.hero)and s(3)>1 then u.push('dm_omen',{c=e})end
end
local X={list={},next=90}local d={}a.Great=d
local aO={rail={{false,'A railway'},90,{false,'trains to the very town'},1840},
road={{false,'A highway'},70,{false,'a highway: faster and cheaper travel'},1900},dam={{false,'A dam with a power station'},110,{false,'work and light for the land'},1890},
light={{false,'A lighthouse'},40,{false,'a safe shore and trade'},0},mast={{false,'A radio tower'},60,{false,'fame travels further'},1922},air={{false,'An airport'},100,{false,'planes to the wide world'},1925},
stat={{false,'A monument'},35,{false,'pride and visitors with cameras'},0},park={{false,'A nature reserve'},45,{false,'clean air and silence'},1880},star={{false,'An observatory'},55,{false,'scholars, schools and clear nights'},0},
}local cv={'rail','road','dam','light','mast','air','stat','park','star'}d.WORK=aO
local ep={dam={econ=14,clean=-1},light={econ=6,safe=1},mast={econ=4},air={econ=6},stat={econ=5},park={clean=3,econ=2},star={econ=4,care=1},rail={econ=8},road={econ=6}}
function d.mast()for K,B in ipairs(X.list)do if B.k=='mast'and B.e then return true end end end
local function b8(e,g)for K,B in ipairs(X.list)do if B.c==e and(not g or B.k==g)then return B end end end
d.of=b8
local function c3(e,g)local z=n.cityHex(e)if g=='rail'or g=='road'then return z end
local d6={};for K,B in ipairs(X.list)do d6[B.h]=true end
local function a2(o)if n.S(o)or n.W(o)~=nil or d6[o]then return false end;for I=1,6 do local P=n.near(o,I);if P and n.road(o,P)then return false end end;return true end
local eb={light=function(o)return bg(o,function(P)return n.W(P)==0 end)end,star=function(o)return n.T(o)>=2 end,dam=function(o)return n.T(o)>=2 or bg(o,function(P)return n.W(P)end)end,park=function(o)return n.B(o)==1 or n.T(o)==3 end,air=function(o)return n.T(o)==1 end}
return bg(z,function(o)return a2(o)and(not eb[g]or eb[g](o))end,2)end
local function cf(e,g)return n.roadPath(n.cityHex(e),g=='rail'and function(o)local v=n.S(o);return v and v~=e and n.Cities()[v].station end or function(o)local v=n.S(o);return v and v~=e and n.Cities()[v].class>=G(3,n.Cities()[e].class+1)end)end
function d.fits(e,g)local D,B=n.Cities()[e],aO[g]if D.ghost or a.year<B[4]or b8(e,g)then return false end
if g=='rail'then return not D.station and cf(e,g)~=nil end
if g=='air'then return not D.air and D.class>=2 and c3(e,g)~=nil end
if g=='road'then return cf(e,g)~=nil end
return c3(e,g)~=nil
end
local function aA(B)return aO[B.k][2]end
function d.start(e,g,fz)local B={k=g,c=e,h=c3(e,g),p=0,y=a.year,me=0,st=0,my=fz or nil}X.list[#X.list+1]=B;a.layerKey=nil
a.log(b(false,'Great works'),E(aO[g][1])..': '..aT(e)..b(false,'. The work has begun.'))
bC.news=E(aO[g][1])..': '..aT(e)return B
end
local function dv(B)local D=n.Cities()[B.c]if B.k=='rail'then local m=cf(B.c,'rail');if B.r then m=B.r elseif m then B.r=m end;if m then n.layRail(m)end
elseif B.k=='air'then D.air,D.futureAir=true,nil
elseif B.k=='road'and not B.r then B.r=cf(B.c,'road');if B.r then n.paveRoad(B.r,4)end end
end
function d.name(B)return E(aO[B.k][1])..(B.nm and' «'..B.nm..'»'or'')end
local function bt(...)return(c.F[7051]or c.cold(7051,function()return aj,bC,b,d,ax,u,E,a,n,aO,dv,bw,aT,bA end))(...)end
local function as(B,i)B.p=B.p+i;if B.p>=aA(B)and not B.e then bt(B)end end
function d.give(B,i)local j=a.person
if j.cash<i then a.err=b(false,'Not enough money.');return false end
return c.tx(function()j.cash=j.cash-i;B.me=B.me+Q(i/40);a.Purse.note(B.c,i);a.err=b(false,'The money went into concrete. You are in the book of donors.');as(B,i/d.point(B.c));return true end)
end
function d.point(e)return a.Politics.big(e,100)end
function d.total(e,g)return aO[g][2]*d.point(e)end
function d.work(...)return(c.F[7052]or c.cold(7052,function()return c,ai,b,u,E,a,n,aO,aP,s,t,as,aT end))(...)end
d.COST=600
function d.propose(...)return(c.F[7053]or c.cold(7053,function()return c,X,b,d,a,bw,as end))(...)end
local function cG()for K,B in ipairs(X.list)do if B.c==n.S(a.hero)and not B.e then return B end end end
local function gn(i)return function()local B=cG();if B then as(B,i)end end end
u.later('gw_open gw_find gw_risk gw_song',124,function()return b,u,a,n,s,bw,w,bA,gn end)local dq={dam={{-24,-12,-14,10,14,10,24,-12},{-20,-12,20,-12},{-12,-12,-9,9},{-4,-12,-3,9},{4,-12,3,9},{12,-12,9,9},{-18,15,-9,13,0,16,9,13,18,15},{-12,20,-4,18,4,20,12,18},{-6,-12,-6,-22,6,-22,6,-12}},light={{-6,14,-4,-12,4,-12,6,14,-6,14},{-6,-12,6,-12},{-4,-12,-4,-19,0,-24,4,-19,4,-12},{-5,4,5,4},{-5,-3,5,-3},{8,-16,24,-22},{8,-14,26,-13},{-8,-16,-24,-22},{-8,-14,-26,-13},{-16,16,-8,13,8,13,16,16}},
mast={{-12,16,0,-28,12,16},{-9,6,9,6},{-6,-5,6,-5},{-12,16,9,6,-6,-5,3,-15},{12,16,-9,6,6,-5,-3,-15},{7,-30,11,-25,7,-20},{-7,-30,-11,-25,-7,-20},{12,-34,18,-25,12,-16},{-12,-34,-18,-25,-12,-16}},air={{-26,12,26,12},{-26,17,26,17},{-18,14,-10,14},{-4,14,4,14},{10,14,18,14},{-20,-4,12,-10,20,-14,16,-6,-16,0,-20,-4},{2,-8,-8,-18,-4,-19,8,-9},{0,-4,-6,6,-2,6,7,-5}},
stat={{-12,16,12,16,12,11,-12,11,-12,16},{-7,11,-7,-2,7,-2,7,11},{-3,-2,-4,-14,-1,-18,3,-15,3,-2},{3,-14,12,-24},{-4,-12,-9,-5},{-2,-18,-2,-23,2,-23,2,-18}},park={{-20,14,20,14},{-14,14,-14,2},{-20,4,-14,-14,-8,4,-20,4},{14,14,14,4},{8,6,14,-10,20,6,8,6},{-4,14,-4,4,-8,0,-9,-5},{-4,4,4,3,5,14},{4,3,7,-2,11,-3},{7,-2,5,-8}},
star={{-14,14,-14,0,14,0,14,14,-14,14},{-13,0,-11,-9,-5,-15,5,-15,11,-9,13,0},{2,-14,12,-26,16,-22,7,-12},{-3,14,-3,6,3,6,3,14},{-20,-20,-20,-14},{-23,-17,-17,-17},{22,-34,22,-28},{19,-31,25,-31}},}local dr={dam={{-24,-14,48,4},{-6,-22,12,8},{-18,-10,3,12},{15,-10,3,12}},light={{-5,-19,10,3},{-5,-3,10,7},{-3,-26,6,3}},
mast={{-3,12,6,5},{-1,-31,3,6}},air={{-6,14,12,2},{-14,-4,20,3}},stat={{-12,12,24,4},{-3,-14,6,12},{-7,-1,3,12}},park={{-15,4,3,10},{13,6,3,8},{-4,3,9,3}},star={{-14,3,5,11},{9,3,5,11},{-13,-1,26,3}},crane={{-13,-24,3,40},{-18,-27,9,5},{8,-10,9,7},{8,5,10,5}},
}local c9={{-12,16,-12,-24,18,-24},{-12,-16,-4,-24},{-18,-24,-12,-24},{12,-24,12,-10},{8,-10,16,-10,16,-4,8,-4,8,-10},{-2,16,-2,4,18,4,18,16},{-2,10,18,10},{8,4,8,16},{-20,16,22,16}}local eO={{-22,-16,-18,-24,-20,-32,-14,-40},{-14,-18,-11,-26,-13,-34},{18,-14,21,-22,18,-30,22,-38}}
function d.sign(g,x,F,bj)for K,m in ipairs(dq[g]or c9)do bj(x,F,m)end
for K,m in ipairs(dr[g]or dr.crane)do a.ink(x+m[1],F+m[2],m[3],m[4])end
end
function d.busy(o)for K,B in ipairs(X.list)do if B.h==o then return true end end end
local function fO(x,F,m)for g=1,#m-3,2 do a.line(x+m[g],F+m[g+1],x+m[g+2],F+m[g+3])end end
function d.mark(o,x,F,bj)for K,B in ipairs(X.list)do if B.h==o then
local k=not B.e and c9 or dq[B.k]if k then
local dE,dF=0,0
if B.k=='rail'or B.k=='road'then dE,dF=-30,12 else a.cut(x-24,F-20,48,38)end
d.sign(not B.e and'crane'or B.k,x+dE,F+dF,bj)end
end end
local v=n.S(o)if v and ax.ruinLevel(v)>10 then
for K,m in ipairs(eO)do bj(x,F,m)end
a.cut(x+4,F-14,13,15);bj(x,F,{3,-14,6,-9,4,-5,9,-2,8,2,17,1,15,-6,18,-10});bj(x,F,{6,2,15,-9});bj(x,F,{8,-8,14,2})end
end
function d.note(o)for K,B in ipairs(X.list)do if B.h==o and not n.S(o)then return d.name(B)..', '..aT(B.c)..'. '..(B.e and b(false,'Opened in ')..B.e..b(false,'. Gives: ')..E(aO[B.k][3])or b(false,'Under construction, ready: ')..G(99,Q(B.p/aA(B)*100))..'%')..'.'end end
end
local function au(j)if not a.noEvents and j.alive then e4(j)end
for K,B in ipairs(X.list)do if not B.e then as(B,(0.5+n.Cities()[B.c].class*0.22)*(ax.ruinLevel(B.c)>30 and 0.3 or 1))end end
if a.noEvents or t()<X.next then return end
X.next=t()+420+s(420)
local aY=0;for K,B in ipairs(X.list)do if not B.e then aY=aY+1 end end
if aY>=3 or#X.list>=24 then return end
for K=1,12 do
local e=s(5)<=2 and n.S(a.hero)or s(#n.Cities());local g=cv[s(#cv)]if d.fits(e,g)and not(b8(e)and not b8(e).e)then d.start(e,g);return end
end
end
local function e0(D)for K,B in ipairs(X.list)do if B.c==D.id then
local ad=B.e and ep[B.k]or{econ=7}D.econMod=(D.econMod or 0)+ad.econ
for K,x in ipairs({'clean','care','safe'})do if ad[x]and D.d[x]then D.d[x]=H(D.d[x]+ad[x],1,10)end end
end end
end
local function ao(...)return(c.F[7054]or c.cold(7054,function()return X,b,d,cv,E,a,n,aO,Q,G,aA,t,fO,aT end))(...)end
c.reg('great',{reset=function()am=cE();X={list={},next=90};d.sel,d.c=nil,nil end,week_end=au,city_mod=e0,extra=function()return{q=am,g=X}end,setExtra=function(x)am=cE();for g,J in pairs(x.q or{})do am[g]=J end
X=x.g or{list={},next=t()+90};X.list=X.list or{};d.sel,d.c=nil,nil
if#n.Cities()>0 then for K,B in ipairs(X.list)do if B.e then dv(B)end end end
end,deal_cards=function(an)an[#an+1]={b(false,'Great works of the land'),function()d.sel=nil;a.open('great',1)end}end,screens={great=ao},})
end
do
local a=c.V
local Q,G,w,A,H=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local n,ai,u=a.World,a.Hero,a.Scene
local s=u.dice
local function E(J)return b(J[1],J[2])end
local cq={{false,'An octopus has three hearts and blue blood.'},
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
{false,'Smells bring back memories more strongly than pictures do.'},}local ae={{1826,'Во Франции сделали первый снимок светом. Выдержка несколько часов.','In France the first photograph was made. The exposure took hours.'},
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
}local C={n=0}local d={}a.Facts=d
local function fG(...)return(c.F[7055]or c.cold(7055,function()return b,a,n,s end))(...)end
function d.take()C.n=C.n%#cq+1;return C.n%4==0 and fG()or E(cq[(C.n*17+(a.seed or 1))%#cq+1])end
function d.line()local B=Q((a.elapsed or 0)/7);if C.w~=B or not C.s then C.w,C.s=B,d.take()end;return C.s end
local r={{{false,'A fellow traveller'},{false,'A stranger on the bench knows an odd thing: "{n}" He watches whether you believe it.'},true,
{{false,'Tell one of your own'},{mood=8,fame=1},{false,'He wrote it on his cuff.'}},{{false,'Bet $2 on it'},{cash=-2,mood=4},{false,'You went to the library. He was right.'}}},
{{false,'Somebody else\'s umbrella'},{false,'In the morning you took an umbrella in the hall. In the evening you saw it was not yours. A note in the handle: "Return it, it is used to me."'},nil,
{{false,'Return it'},{mood=8,fame=2},{false,'The owner gave you yours. It was used to you too.'}},{{false,'Keep it'},{mood=2,stress=3},{false,'It opens when it likes.'}}},
{{false,'The circus passed'},{false,'An elephant was led down the main street. It stopped at the bakery and stood until they brought a bun.'},nil,
{{false,'Buy it another · $1'},{cash=-1,mood=12},{false,'It put its trunk on your shoulder. The shoulder remembers.'}},{{false,'Go about your business'},{stress=-2},{false,'The elephant was going the same way on business.'}}},
{{false,'A bottle'},{false,'A bottle in a ditch, a map in the bottle: your town, a cross, the words "it was good here".'},nil,{{false,'Find the place'},{mood=12,energy=-10,stress=-8},{false,'A bench, a view of the river, nobody. It was good.'}},{{false,'Dig under the cross'},function(j)if s(3)==1 then j.cash=j.cash+22;return b(false,'A tin and $22. And one more map.')end;j.energy=w(0,j.energy-14);return b(false,'The worms watched with respect.')end}},
{{false,'The post office cat'},{false,'The cat lay down on your letter and will not move. The postmaster says: "He sorts. So it should not be sent."'},nil,
{{false,'Trust the cat'},{mood=7,stress=-6},{false,'A week later you were glad it was not sent.'}},{{false,'Send a telegram · $2'},{cash=-2,mood=3},{false,'The cat lay down on the operator.'}}},
{{false,'A raffle'},{false,'A drum turns in the square. First prize: a live goose. Second prize: two geese.'},nil,{{false,'A ticket for $2'},function(j)if j.cash<2 then a.err=b(false,'You have no $2.');return false end;j.cash=j.cash-2;local q=s(10);if q==1 then j.cash=j.cash+45;return b(false,'You won money, $45. The geese looked relieved.')elseif q<5 then j.rations=(j.rations or 0)+3;return b(false,'A goose. It became three dinners and a long regret.')end;return b(false,'Nothing. The goose winked.')end},{{false,'Just watch'},{mood=5},{false,'Second prize went to the man who had won the first.'}}},
{{false,'The night tuner'},{false,'At two in the night somebody tunes a piano in the empty house opposite. The same note, each time a little truer.'},nil,
{{false,'Go up to the window'},{mood=10,energy=-6},{false,'Nobody there, but the key was still going down.'}},{{false,'Listen and fall asleep'},{energy=12,stress=-10},{false,'In the morning you woke up in tune.'}}},
{{false,'The tower clock'},{false,'The tower clock struck thirteen. The town decided to call that hour a gift.'},nil,{{false,'Spend it asleep'},{energy=15},{false,'The best hour of the month.'}},{{false,'Spend it on a walk'},{mood=12,stress=-6},{false,'Everyone walked and said hello. Tomorrow they will pretend it never was.'}}},
{{false,'A photographer'},{false,'A photographer asks you to stand with a strange family: to make the number even.'},nil,{{false,'Stand with them'},{mood=9,fame=1},{false,'They sent the picture. On the back: "uncle, Peter, we think".'}},{{false,'Decline'},{stress=-1},{false,'They put a chair in your place. It came out best of all.'}}},
{{false,'A duel at chess'},{false,'An old man in the yard has waited for a rival since spring. The board is set, white to move, a nest on the rook.'},nil,
{{false,'Sit down to play'},function(j)if s(12)<=j.stats[4]then j.mood=H((j.mood or 60)+12,0,100);return b(false,'You won without moving the rook. He shook hands with you and the bird.')end;j.mood=H((j.mood or 60)+5,0,100);return b(false,'Mate. "Come in autumn, the chicks will be gone."')end},{{false,'Feed the bird'},{mood=6},{false,'The old man counted it as a move.'}}},
{{false,'A case at the station'},{false,'A porter handed you a case and ran off. Inside are forty left gloves.'},nil,{{false,'Take it to lost property'},{mood=5,fame=2},{false,'Forty right ones have lain there for three years.'}},{{false,'Sell them at the market'},{cash=11,stress=2},{false,'A one-armed man bought them without bargaining.'}}},
{{false,'A snowman'},{false,'At night a snowman appeared in the yard in your hat. The hat is on your head. Now there are two.'},'winter',{{false,'Say hello'},{mood=10},{false,'By spring he had lost weight but kept his bearing.'}},{{false,'Swap hats'},{mood=6,health=1},{false,'His hat is warmer.'}}},
{{false,'Falling stars'},{false,'August, the sky is falling. The neighbours sit on the roof and nobody says what they wished.'},'august',{{false,'Wish for money'},function(j)local i=s(12);j.cash=j.cash+i;return b(false,'In the morning an old coat gave up ')..a.dollars(i)..'.'end},{{false,'Wish for peace'},{stress=-20,mood=8},{false,'It came true at once and lasted until morning.'}}},
}for g,I in ipairs(r)do u.add({['fc_'..g]={thing=true,t=I[1],x=I[2],o={I[4],I[5]}}})end
local function au(j)if not j.alive then return end
if a.noEvents or u.q[1]or not n.S(a.hero)or a.jailed and a.jailed()or(a.elapsed or 0)<(C.next or 20)or a.Trip and a.Trip.away()then return end
C.next=(a.elapsed or 0)+28+s(30)C.seen=C.seen or{}for K=1,8 do
local g=s(#r);local B=r[g][3];local ag=a.current()if not C.seen[g]and(B~='winter'or(ag==12 or ag<=2)and a.heat(a.hero)<=2)and(B~='august'or ag==8)then
local i=0;C.seen[g]=true;for K in pairs(C.seen)do i=i+1 end;if i>=#r-2 then C.seen={[g]=true}end
u.push('fc_'..g,{n=B==true and d.take()or nil});return
end
end
end
local function cI()if C.y==a.year then return end
if not C.y then C.y=a.year;return end
if a.current()<3 then return end
C.y=a.year
for K,F in ipairs(ae)do if F[1]==a.year then a.log(b(false,'The world'),b(F[2],F[3]));if a.Events then a.Events.news=b(F[2],F[3])end end end
end
c.reg('facts',{reset=function()C={n=0}end,week_end=au,day_step=cI,extra=function()return C end,setExtra=function(x)C=x or{};C.n=C.n or 0 end})
end
do
local a=c.V
local Q,G,w,A,H=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,aq=a.L,a.roll
local n,aj,ai,u,aP=a.World,a.Civic,a.Hero,a.Scene,a.Week
local s=u.dice
local function E(J)return b(J[1],J[2])end
local function t()return a.elapsed or 0 end
local r
local function aQ()return{own={},ipo={}}end
r=aQ()local d={}a.Stock=d
function d.get()return r end
local ef={{false,'Dawn'},{false,'Progress'},{false,'Titan'},{false,'Lind Brothers'},{false,'North'},{false,'Phoenix'},{false,'Orion'},{false,'Hope'},{false,'Granite'},{false,'Mercury'},{false,'Atlas'},{false,'Sunrise'}}
local dk={{false,'crown'},{false,'lira'},{false,'thaler'},{false,'franc'},{false,'dinar'},{false,'peso'},{false,'ducat'},{false,'mark'}}local function dz(i)return'$'..Q(i/100)..'.'..string.format('%02d',i%100)end
function d.name(l)
if l.k=='co'then return'«'..E(ef[l.b])..'»'end
if l.k=='fx'then return E(dk[(l.c-1)%#dk+1])..' · '..n.title(n.Countries()[l.c])end
return l.k=='bond'and b(false,'State loan')or l.k=='fund'and b(false,'Whole market fund')or b(false,'Digital coin')
end
local function dt(l)if l.k=='co'then return n.product(n.Cities()[l.c],l.u)..', '..n.title(n.Cities()[l.c])end
return l.k=='fx'and b(false,'currency')or l.k=='bond'and b(false,'4% a year, a steady price')or l.k=='fund'and b(false,'a little of every plant')or b(false,'rests on a word of honour')
end
local function cL()if not r.a then
r.a={{k='bond',p=2500,v=2500,h={2500}}}local bi,i={},#n.Cities()for m=1,i do local v=(aq(m,901,i)+m*7)%i+1;local D=n.Cities()[v]if#r.a<11 and not bi[v]and not D.ghost and D.items and D.items[1]then
bi[v]=true;local J=800+aq(v,902,40)*100
r.a[#r.a+1]={k='co',c=v,u=1,b=#r.a,p=A(J*(70+aq(v,903,70))/100),v=J,h={}}end end
if#r.a>4 then r.a[4].x=t()+250+s(300)end
end
local function cQ(g)for K,l in ipairs(r.a)do if l.k==g then return true end end end
local function at(g,v,J)r.a[#r.a+1]={k=g,c=v,p=J,v=J,h={}}end
if a.year>=1971 and not cQ('fx')then for v=1,G(6,#n.Countries())do at('fx',v,40+aq(v,905,30)*12)end end
if a.year>=1976 and not cQ('fund')then at('fund',nil,5000)end
if a.year>=2010 and not cQ('coin')then at('coin',nil,900)end
end
function d.fee()local D=n.city(a.hero)
if a.year>=1998 then return 3 elseif D and not D.ghost and D.class>=3 then return 10 elseif a.year>=1905 and D and not D.ghost then return 25 end end
local eq={{false,'won an order from the navy'},{false,'hired a night shift'},{false,'made a novelty, sold out before noon'},{false,'paid off its debts'}}
local ed={{false,'a fire in the warehouse'},{false,'the director left no address'},{false,'a whole batch was sent back'},{false,'the workers stopped the machines'}}
local function f6(j)cL()local dB=s(420)==1
local Z,bq=0,0
for K,l in ipairs(r.a)do
local bY=l.p
if l.k=='co'then
local D=n.Cities()[l.c];local aC=aj.econState(D).id
l.v=w(60,A(l.v*(10000+({boom=l.v<20000 and 14 or 4,stable=6,stagnant=-3,decline=-25})[aC]+s(131)-66)/10000))
if a.Doom and a.Doom.hits()[l.c]and t()-a.Doom.hits()[l.c].d<7 then l.v=A(l.v*0.5);l.p=A(l.p*0.6)end
if s(60)==1 then local c5=s(2)==1;l.v=A(l.v*(c5 and 1.2 or 0.8));l.p=A(l.p*(c5 and 1.1 or 0.88));r.news={d=t(),s=d.name(l)..': '..E((c5 and eq or ed)[s(4)])}end
if l.x then l.p=A(l.p*1.008)+1
if t()>l.x then l.p,l.v,l.x,l.dead=4,60,nil,true;r.news={d=t(),s=d.name(l)..b(false,': there was no plant. Only a gate and a sign.')}end
else l.p=l.p+A((l.v-l.p)*0.05)end
l.p=w(4,A(l.p*(970+s(59))/1000));Z=Z+l.p;bq=bq+1
elseif l.k=='fx'then l.v=H(A(l.v*(995+s(9))/1000),10,4000);if s(220)==1 then l.v=A(l.v*0.6);r.news={d=t(),s=d.name(l)..b(false,': devalued by decree, on a Friday evening.')}end;l.p=w(5,l.p+A((l.v-l.p)*0.3)+s(5)-3)
elseif l.k=='coin'then l.p=H(A(l.p*(860+s(287))/1000),20,900000)end
if dB and l.k~='bond'and l.k~='fx'then l.p=w(4,A(l.p*0.62))end
l.h[#l.h+1]=bY;if#l.h>24 then table.remove(l.h,1)end
end
for K,l in ipairs(r.a)do if l.k=='fund'and bq>0 then local ag=Z/bq;if r.mean then l.p=w(50,A(l.p*H(ag/r.mean,0.5,1.5)))end end end
r.mean=bq>0 and A(Z/bq)or nil
if dB then r.news={d=t(),s=b(false,'The exchange has crashed. Brokers are counting what a pencil costs.')}end
if r.news and r.news.d==t()and next(r.own)then a.log(b(false,'Exchange'),r.news.s)end
r.q=(r.q or 0)+1
if r.q>=13 then r.q=0;local aI=0
for o,f in pairs(r.own)do local l=r.a[o];if l and f.n>0 then if l.k=='bond'then aI=aI+f.n*25 elseif l.k=='co'and not l.dead and not l.x then aI=aI+f.n*l.v*0.009 elseif l.k=='fund'then aI=aI+f.n*l.p*0.007 end end end
aI=A(aI/100);if aI>0 then j.cash=j.cash+aI;a.log(b(false,'Exchange'),b(false,'Dividends and interest: ')..a.dollars(aI)..'.')end
end
end
function d.buy(...)return(c.F[7056]or c.cold(7056,function()return c,ai,b,d,r,a,s,Q,G end))(...)end
function d.sell(...)return(c.F[7057]or c.cold(7057,function()return c,b,d,r,a,Q,w,A end))(...)end
function d.look(o)local l,j=r.a[o],a.person
if n.S(a.hero)~=l.c then a.err=b(false,'The plant is in ')..n.title(n.Cities()[l.c])..'.';return false end
if not aP.spend(120)then return false end
return c.tx(function()l.s=t();l.r=l.x and 0 or A(l.v*100/l.p);j.energy=w(0,j.energy-8);return true end)
end
function d.seen(...)return(c.F[7058]or c.cold(7058,function()return b,t end))(...)end
function d.expose(o)local l,j=r.a[o],a.person
if not(l.x and l.s and t()-l.s<=120)then return false end
return c.tx(function()l.p,l.v,l.x,l.dead=4,60,nil,true;j.cash=j.cash+60;a.Politics.addFame(n.S(a.hero)or l.c,10);a.err=b(false,'The paper printed the photo of the fence. You get $60 and fame +10.');if a.Past then a.Past.add(b(false,'You exposed a plant that never was: ')..d.name(l)..'.')end;return true end)
end
function d.worth(p)return w(0,a.Biz.liquidationValue(p))+w(0,A((r.avg and r.avg[p.id]or p.lastProfit or 0)*45))end
function d.issue(...)return(c.F[7059]or c.cold(7059,function()return c,b,d,r,a,A end))(...)end
function d.buyback(p)local m,j=r.ipo[p.id],a.person;local v=A(d.worth(p)*m.s/100*1.1)if j.cash<v then a.err=b(false,'You need ')..a.dollars(v)..'.';return false end
return c.tx(function()j.cash=j.cash-v;r.ipo[p.id]=nil;return true end)end
local f0=a.Biz.closeAndSellFirm
function a.Biz.closeAndSellFirm(dO)local p=a.Biz.firms[dO];local m=p and r.ipo[p.id];local B=m and a.Biz.liquidationValue(p)local ab,aI=f0(dO)if ab and m then a.person.cash=w(0,a.person.cash-A(B*m.s/100));r.ipo[p.id]=nil end
return ab,aI
end
local function fs(j,af)r.avg=r.avg or{}for g=#a.Biz.firms,1,-1 do local p=a.Biz.firms[g]r.avg[p.id]=A((r.avg[p.id]or p.lastProfit or 0)*0.85+(p.lastProfit or 0)*0.15)local m=r.ipo[p.id]if m then
local b9=A(w(0,p.lastProfit or 0)*m.s/100);local l=G(b9,w(0,p.cash));p.cash=p.cash-l;j.cash=w(0,j.cash-(b9-l))
m.m=H(m.m+((p.lastProfit or 0)>0 and 1 or-3),0,100)if m.s>50 and m.m<15 then
local k=p.name..b(false,': the shareholders removed you and paid you your part.');a.Biz.closeAndSellFirm(g);a.log(b(false,'Exchange'),k);if af then af.stopReason=k end
elseif not a.noEvents and not u.q[1]and s(40)==1 and n.S(a.hero)then u.push('sx_meet',{f=p.id,n=p.name})end
end
end
end
local function bx(l,i)local m=r.ipo[l.f];if m then m.m=H(m.m+i,0,100)end end
u.later('sx_meet sx_tip',125,function()return b,r,u,a,s,cL,Q,w,G,bx,A end)local function dA(l,x,F,B,z)local i=#l.h+1;local be,bu=l.p,l.p
for K,m in ipairs(l.h)do be,bu=G(be,m),w(bu,m)end
if bu-be<l.p*0.06 then be,bu=be-l.p*0.05,bu+l.p*0.05 end
local ci,c2
for g=1,i do local m=l.h[g]or l.p;local cz,cA=x+A((g-1)*B/w(1,i-1)),F+z-A((m-be)*z/w(1,bu-be));if ci then a.line(ci,c2,cz,cA);a.line(ci,c2+1,cz,cA+1)end;ci,c2=cz,cA end
end
local function ch(l)local f=l.h[w(1,#l.h-3)]or l.p;local i=A((l.p-f)*100/w(1,f));return(i>0 and'+'or'')..i..'%'end
local function fc(...)return(c.F[7060]or c.cold(7060,function()return b,d,r,a,n,dt,dz,dA,Q,t,ch end))(...)end
local function ao(...)return(c.F[7061]or c.cold(7061,function()return b,d,r,a,dt,dz,dA,fc,cL,Q,t,ch,A end))(...)end
c.reg('stock',{reset=function()r=aQ()end,week_end=function(j,af)
if not j.alive then return end
f6(j);fs(j,af)if next(r.own)and not a.noEvents and not u.q[1]and s(30)==1 and d.fee()and n.S(a.hero)then local o=1+s(G(9,#r.a-1));if r.a[o].k=='co'and not r.a[o].dead then u.push('sx_tip',{i=o,n=d.name(r.a[o])})end end
end,extra=function()return r end,setExtra=function(x)r=aQ();for g,J in pairs(x)do r[g]=J end end,deal_cards=function(an)an[#an+1]={b(false,'The exchange: shares, loans, currencies'),function()r.i=nil;a.open('stock',1)end}end,
screens={stock=ao},})
end
do
local a=c.V
local G,w,H=c.math.min,c.math.max,c.math.clamp
local b,aq=a.L,a.roll
local n,aj,R,bo,u=a.World,a.Civic,a.Town,a.Works,a.Scene
local s=u.dice
local function E(J)return b(J[1],J[2])end
local function t()return a.elapsed or 0 end
local Y={log={}}local d={}a.Alive=d
local cu={{false,'A monument to the station cat'},{false,'A monument to the unknown street sweeper'},{false,'A bronze rider without a horse'},{false,'A monument to the first tram'},
{false,'A girl with an umbrella'},{false,'A monument to the letter Yo'},{false,'The granite loaf'},{false,'A monument to those who wait'}}function d.monument(i)return E(cu[(i-1)%#cu+1])end
local dm={flat={false,'a block of flats'},bc={false,'a business centre'},['13']={false,'a new plant'},sq={false,'a square'},['9']={false,'a monument'}}local b4={[13]={false,'a plant'},[19]={false,'a shop'},[20]={false,'an office'}}
local function bS(e)local q=R.own[e];if not q then q={};R.own[e]=q end;return q end
local function aZ(e,cN)local aS=R.plan(e);local ap={}for o=1,aS.n do if cN(aS[o],o)then ap[#ap+1]=o end end
if#ap>0 then local o=ap[s(#ap)];return o,aS[o]end
end
local function ar(e,k)table.insert(Y.log,1,{c=e,d=t(),s=k});Y.log[13]=nil
if e==n.S(a.hero)then a.log(b(false,'The town'),k)end
end
local function cF(e,o,W)local cW=W=='9'and s(#cu)or nil
bS(e)[o]={k='m',s=W,w=({['9']=6,sq=5,flat=14,bc=20})[W]or 16,ci=1,mn=cW}
return cW and d.monument(cW)or E(dm[W])end
local function dJ(f)return f.t=='park'or f.t=='own'and f.o.k=='m'and not f.o.w and(f.o.s=='park'or f.o.s=='sq'or f.o.s=='9')or f.t=='obj'and f.k==9 and f.u>1 end
local function cC(f)return f.t=='free'or f.t=='ruin'or f.t=='field'or f.t=='wood'or f.t=='own'and f.o.k=='clear'end
local function ec(e)local v=n.Cities()[e].class
local aJ={'flat'}if v>=2 then aJ[2]='13'end
if v>=3 and a.year>=1925 then aJ[#aJ+1]='bc';aJ[#aJ+1]='bc'end
return aJ[s(#aJ)]end
function d.replace(e,o,W)local f=R.plan(e)[o]if not f or not dJ(f)then return end
local bY=a.lower(R.nameOf(e,o))bo.drop(e,f);local k=cF(e,o,W)ar(e,b(false,'Pulled down: ')..bY..b(false,'. In its place comes ')..k..'.')R.touch();aj.refresh()end
local aV={}function aV.fix(e)
local o,f=aZ(e,function(f)return f.t=='house'and(f.c or 5)<=6 end);if not o then return end
bS(e)[o]={k='alt',tt='house',cc=G(10,(f.c or 5)+3)}return b(false,'An old house was repaired. The tenants look for their windows.')
end
function aV.new(e)local o=aZ(e,cC);if o then return b(false,'Work began: ')..cF(e,o,ec(e))..'.'end end
function aV.mon(e)local o=aZ(e,cC);if o then return b(false,'Soon to open: ')..cF(e,o,s(2)==1 and'9'or'sq')..'.'end end
function aV.open(e)for g,I in pairs(bo.gone[e]or{})do local i=tonumber(g:match('^(%d+):'))if I~='x'and b4[i]then bo.gone[e][g]=nil;return b(false,'Open again: ')..E(b4[i])..'.'end end
end
function aV.green(e)local o,f=aZ(e,dJ);if not o then return end
local W=ec(e)if e==n.S(a.hero)and not a.noEvents and not u.q[1]and not(a.jailed and a.jailed())then u.push('al_green',{c=e,i=o,k=W,m=E(dm[W]),n=R.nameOf(e,o)});return end
d.replace(e,o,W)end
function aV.void(e)local o=aZ(e,function(f)return f.t=='house'and(f.c or 5)<=7 end);if not o then return end
bS(e)[o]={k='alt',tt='ruin'}return b(false,'One more house stands empty. Boards in the windows, a cat on the steps.')end
function aV.worn(e)local o,f=aZ(e,function(f)return f.t=='house'and(f.c or 5)>=4 end);if not o then return end
bS(e)[o]={k='alt',tt='house',cc=w(1,(f.c or 5)-2)}end
function aV.shut(e)local o,f=aZ(e,function(f)return f.t=='obj'and f.open and b4[f.k]and f.u>1 end);if not o then return end
bo.gone[e]=bo.gone[e]or{};bo.gone[e][f.k..':'..f.u]=t()
return b(false,'Abandoned: ')..E(b4[f.k])..b(false,'. The watchman stayed, out of habit.')end
function aV.lose(e)local o,f=aZ(e,function(f)return f.t=='own'and f.o.k=='m'and f.o.ci and not f.o.w and(f.o.s=='9'or f.o.s=='sq')end);if not o then return end
local k=a.lower(R.nameOf(e,o));bS(e)[o]={k='clear'}return b(false,'Taken apart for stone: ')..k..'.'end
local de,c8={'fix','fix','new','new','mon','open','green'},{'void','shut','worn','worn','lose'}function d.change(e,aM)
local D=n.Cities()[e]if not D or D.ghost then return end
local aC=aj.econState(D).id
local i=0;for K,f in pairs(R.own[e]or{})do if f.k=='alt'or f.ci then i=i+1 end end
local cb=aC=='boom'or aC=='stable'and s(3)>1 or aC=='stagnant'and s(4)==1
aM=aM or cb and de[s(#de)]or not cb and c8[s(#c8)]
if i>=16 and aM~='green'and aM~='lose'and aM~='open'then return end
if aM=='new'or aM=='mon'then
local a2,aS=0,R.plan(e);for o=1,aS.n do if cC(aS[o])then a2=a2+1 end end
if a2<5 then return end
end
local k=aV[aM](e)if k then ar(e,k)end
R.touch();if aM=='shut'or aM=='open'then aj.refresh()end
return k
end
function d.news()local h=Y.log[1];if h and t()-h.d<7 then return n.title(n.Cities()[h.c])..': '..h.s end end
function d.last(e)for K,h in ipairs(Y.log)do if h.c==e then return h.s end end end
local function fU(l)d.replace(l.c,l.i,l.k)end
u.later('al_green',126,function()return b,u,a,s,w,G,fU,ar end)c.reg('alive',{reset=function()Y={log={}}end,week_end=function(j)
if not j.alive then return end
local e,i=n.S(a.hero),#n.Cities()if e and s(3)==1 then d.change(e)end
for K=1,2 do local v=s(i);if v~=e then d.change(v)end end
end,extra=function()return Y end,setExtra=function(x)Y=x or{};Y.log=Y.log or{}end,})
end
do
local a=c.V
local Q,G,w,A,H=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local n,aj,R,aN=a.World,a.Civic,a.Town,a.Items
local function E(J)return b(J[1],J[2])end
local d={}a.Block=d
local bH={{{false,'Flats'},1,0.9,1,0,1},{{false,'Shop'},1.9,1.2,0.6,0.06,1},{{false,'Restaurant'},1.6,1.1,0.85,0.12,2},{{false,'Café, bakery'},1.7,1.2,0.6,0.03,1},
{{false,'Offices'},1.5,0.9,1.1,0.07,2},{{false,'Workshop'},1.6,1.1,0.4,0.08,1},{{false,'Hotel'},1.2,0.8,1.1,0.1,2},{{false,'Empty'},0,1,1,0,1},}d.USE=bH
local b2=9
local function cm(O)return O==b2 and b(false,'Your rooms')or E(bH[O][1])end
local cr={shop=2,rest=3,cafe=4,office=5,work=6,hotel=7}local function aK(O)return{O,O,O}end
local ds={0.62,1,1.1,1,1.2,0.9,1.25,0.5,0.62}local el=5
local function cJ(f)return f and f.k=='home'and 1.4 or el end
function d.large(bc)if bc.a=='build'then return bc.key=='rent'or tostring(bc.key):sub(1,2)=='g:'end
local f=bc.a=='floor'and R.own[bc.cid]and R.own[bc.cid][bc.i]return f and f.k~='home'or false
end
local function fW(e)return(aN.weeklyRoomRent(n.Cities()[e])or 6)/5 end
function d.fit(e,O)return(n.Cities()[e].class or 1)>=bH[O][6]end
function d.grid(e,o)
local f=R.own[e]and R.own[e][o]if not f or f.w then return nil end
if not f.g then
if f.k=='rent'then f.g={aK(1),aK(1),aK(1)}elseif f.k=='home'then local z=a.Works.homeAt(e,o);local i=z and a.Home.shape and#a.Home.shape(z)or 1;f.g={};for p=1,w(1,G(5,i))do f.g[p]=aK(b2)end
else return nil end
end
return f.g,f
end
local function dT(W)if W=='rent'then return{aK(1),aK(1),aK(1)}end
local O=cr[W:sub(3)]or 1
local ad={aK(O),aK(O==2 and 1 or O==4 and 1 or O==6 and 5 or O)}if O==5 or O==7 then ad[3]=aK(O)end
return ad
end
function d.made(f)f.g=dT(f.k);if f.k~='rent'then f.k='block'end;f.oc,f.q,f.z,f.pr=20,10,nil,nil end
local function cp(e)return aN.homePrice(n.Cities()[e])or 400 end
function d.cost(e,ad,f)local i=0
for p,q in ipairs(ad)do for K,O in ipairs(q)do i=i+(1+(p-1)*0.12)*(ds[math.abs(O)]or 1)/3 end end
return A(cp(e)*1.1*cJ(f)*i)end
function d.name(f)
if f.k~='block'then return b(false,'Building: ')..a.lower(cm(cr[f.k:sub(3)]or 1))end
local i,aG={},8
for K,q in ipairs(f.g)do for K,O in ipairs(q)do O=math.abs(O);i[O]=(i[O]or 0)+1;if O~=8 and i[O]>(i[aG]or 0)then aG=O end end end
return b(false,'Your building: ')..a.lower(cm(aG))
end
local function a8(ad)local i={};for K,q in ipairs(ad)do for K,O in ipairs(q)do O=math.abs(O);i[O]=(i[O]or 0)+1 end end return i end
d.count=a8
function d.where(e,f)for o,m in pairs(R.own[e]or{})do if m==f then return o end end end
local ct={[-1]={{false,'low'},0.8,12},[0]={{false,'usual'},1,0},[1]={{false,'high'},1.25,-19}}
function d.level(f,O)return ct[f.pr and f.pr[O]or f.rl or 0]or ct[0]end
function d.busy(f,O)return f.z and f.z[O]or f.oc or 70 end
local function gf(e,O)local i=0
for K,m in pairs(R.own[e]or{})do if m.g and not m.w then for K,q in ipairs(m.g)do for K,x in ipairs(q)do if math.abs(x)==O then i=i+1 end end end end end
return i
end
local eg={12,4,3,3,4,4,4}local eo={2.1,2.9,3.2,2.8,2.95,3.3,3.5}local bD={{{false,'Watchman with a notebook'},0.7,0,{false,'Keeps order while you are away. Sometimes mistakes your till for his own.'}},
{{false,'Seasoned manager'},1.2,5,{false,'Fuller rooms, and repairs are ordered without reminders, at your cost.'}},{{false,'Director from the capital'},2.2,10,{false,'Clearly more guests. Repairs the building and sets the best prices himself.'}},
}d.MGR=bD
local function gh(i)local g=0;for O=2,7 do g=g+(i[O]or 0)end return g end
function d.needsMan(f)return f.k~='home'and gh(a8(f.g))>3 end
function d.manPay(e,D)return w(5,A(a.Works.wage(e)*bD[D][2]))end
function d.fill(...)return(c.F[7062]or c.cold(7062,function()return eg,aj,b,d,bD,R,a,n,H,a8,G,gf end))(...)end
function d.take1(e,f,O,c0,i)if not d.fit(e,O)then return 0 end
local I,Z=bH[O],0
for p,q in ipairs(f.g)do for K,x in ipairs(q)do if x==O then Z=Z+I[2]*(p==1 and I[3]or I[4])end end end
if Z==0 then return 0 end
local o=d.where(e,f)return Z*eo[O]*(1+G(8,(i[O]or 1)-1)*I[5])*fW(e)*(aj.econState(n.Cities()[e]).mult or 1)*(o and R.address(e,o)or 1)*c0*(f.k=='home'and 0.5 or 1)end
function d.keep(e,f,i)i=i or a8(f.g)local ak=0;for O=1,7 do if i[O]then ak=ak+d.take1(e,f,O,1,i)end end
return A(ak*0.2),f.mg and f.mg.y or 0
end
function d.income(e,f)local i,Z=a8(f.g),0
for O=1,7 do if i[O]then Z=Z+d.take1(e,f,O,d.level(f,O)[2]*d.busy(f,O)/100,i)end end
local l,M=d.keep(e,f,i)return A(Z-l-M)end
function d.fixCost(e,f)return w(4,A(d.cost(e,f.g,f)*0.011*(10-(f.q or 8))))end
function d.fix(e,o)local ad,f=d.grid(e,o);local i,j=d.fixCost(e,f),a.person
if(f.q or 8)>=10 then return false end
if j.cash<i then a.err=b(false,'You need ')..a.dollars(i)..'.';return false end
return c.tx(function()j.cash=j.cash-i;f.q=10;R.touch();return true end)
end
function d.value(e,o)local f=R.own[e]and R.own[e][o];if not f then return 0 end
local dR=A(R.land(e,o))if not f.g then return w(6,A(w(f.c or 0,dR+(f.b=='bld'and cp(e)*0.3 or 0))*0.9))end
local h=aj.econState(n.Cities()[e]).id
local a7=w(f.c or 0,dR+d.cost(e,f.g,f)*0.55)return A(a7*(0.55+0.04*(f.q or 8))*(0.85+0.002*(f.oc or 70))*(h=='boom'and 1.1 or h=='decline'and 0.8 or 1))end
function d.live(...)return(c.F[7063]or c.cold(7063,function()return b,ct,d,a,H,a8,Q,w,G,A end))(...)end
function d.hire(e,o,D)local K,f=d.grid(e,o);if not f then return false end
return c.tx(function()f.mg=D and{t=D,n=d.man(e,o,D),y=d.manPay(e,D)}or nil;R.touch()if D then a.log(b(false,'Staff'),d.name(f)..': '..a.lower(E(bD[D][1]))..', '..f.mg.n..'.')end
return true
end)end
function d.man(e,o,D)return aj.mayor({originId=e*23+o*5+D})end
function d.week(j,af)local ak=0
for e,by in pairs(R.own)do for K,f in pairs(by)do if f.g and not f.w then
ak=ak+d.income(e,f)for K,q in ipairs(f.g)do for g,O in ipairs(q)do if O<0 then q[g]=-O end end end
d.live(e,f,j)local l=f.add
if l and a.Works.tick(e,l,af)then
f.g[#f.g+1]={8,8,8};f.c=(f.c or 0)+(l.c or 0);f.add=nil;R.touch()local k=d.name(f)..b(false,': the floor is ready, the rooms are empty so far.')a.log(b(false,'Building'),k);if af and not af.stopReason then af.stopReason=k end
end
end end end
ak=A(ak-w(0,ak-250)*0.4)if ak<0 and j.cash+ak<0 then ak=-w(0,j.cash)end
j.cash=j.cash+ak
if af and ak>0 then af.earned=(af.earned or 0)+ak end
end
function d.fitCost(e,O,f)return w(4,A(cp(e)*cJ(f)*(0.02+0.3*w(0,ds[O]-0.5))))end
function d.set(...)return(c.F[7064]or c.cold(7064,function()return c,b,d,b2,R,a,A end))(...)end
function d.floorCost(e,ad,f)return A(cp(e)*0.75*cJ(f)*(1+#ad*0.12))end
function d.maxFloors(e)return G(5,2+(n.Cities()[e].class or 1))end
function d.addFloor(e,o)local ad,f=d.grid(e,o)
if not ad then return false end
if f.add and f.add.ct then a.err=b(false,'The floor is being built already.');return false end
if#ad>=d.maxFloors(e)then a.err=b(false,'Nothing higher is allowed here.');return false end
a.Works.tender(a.Works.plan(e,o,'floor',nil,'me'));return true
end
local function d3(e,M)local ad={};for p=1,G(d.maxFloors(e),M=='bld'and 3 or 2)do ad[p]={-8,-8,-8}end;return ad end
function d.takeCost(e,M)return A(d.cost(e,d3(e,M))*0.4)end
function d.take(e,o)local f,j=R.own[e][o],a.person
if f.k~='lot'or f.b~='house'and f.b~='bld'then return false end
local a1=d.takeCost(e,f.b)if j.cash<a1 then a.err=b(false,'You need ')..a.dollars(a1)..'.';return false end
return c.tx(function()
j.cash=j.cash-a1
R.own[e][o]={k='block',g=d3(e,f.b),c=(f.c or 0)+a1,oc=10,q=7};R.touch();d.open(e,o);return true
end)end
function d.has(e)for K,f in pairs(R.own[e]or{})do if f.g and f.k~='home'and not f.w then return true end end return false end
function d.open(e,o)d.at={e,o};d.f,d.k,d.all=1,1,true;a.screen='block'end
local function eZ(...)return(c.F[7065]or c.cold(7065,function()return b2,a,cm end))(...)end
local function ao(...)return(c.F[7066]or c.cold(7066,function()return b,d,E,bH,a,n,eZ,Q,G end))(...)end
local db={{4,{false,'tenants '}},{40,{false,'buyers a day '}},{30,{false,'dinners a day '}},{70,{false,'guests a day '}},{3,{false,'firms '}},{7,{false,'orders a week '}},{6,{false,'guests '}}}
function d.figure(O,i,fF)return E(db[O][2])..A(db[O][1]*i*fF/100)end
local function fa(...)return(c.F[7067]or c.cold(7067,function()return c,aj,b,d,E,R,a,n,a8,w,G,A,cm end))(...)end
local function fb(...)return(c.F[7068]or c.cold(7068,function()return b,d,bD,E,a end))(...)end
local di={{'home',{false,'A house to live in'}},{'rent',{false,'Tenement'}},{'g:shop',{false,'Shop with flats above'}},{'g:rest',{false,'Restaurant on two floors'}},{'g:cafe',{false,'Café or bakery'}},
{'g:office',{false,'Office building'}},{'g:work',{false,'Workshop with an office'}},{'g:hotel',{false,'Hotel'}}}function d.label(W)for K,I in ipairs(di)do if I[1]==W then return a.lower(E(I[2]))end end return W end
function d.price(e,W)return d.cost(e,dT(W))end
function d.raise(e,o)d.at={e,o};a.screen='raise'end
local function fe(...)return(c.F[7069]or c.cold(7069,function()return cr,b,di,d,E,R,a end))(...)end
c.reg('block',{reset=function()d.at,d.want=nil,nil end,week_end=function(j,af)if j.alive then d.week(j,af)end end,screens={block=ao,raise=fe,lets=fa,letsman=fb}})
end
do
local a=c.V
local Q,G,w,A,H=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,aq=a.L,a.roll
local n,aj,R,u,aP,a0,b0,aE=a.World,a.Civic,a.Town,a.Scene,a.Week,a.Social,a.EduLaw,a.Know
local s=u.dice
local function E(J)return b(J[1],J[2])end
local function t()return a.elapsed or 0 end
local d={}a.Owner=d
local function aQ()return{o={},j={},v={},gone={}}end
local r=aQ()function d.get()return r end
local b5={{false,'greedy: loves figures'},{false,'stubborn: it was his grandfather\'s'},{false,'kind: listens to people'},{false,'timid: afraid of the dark'}}
local eu={{false,'Zachary'},{false,'Simon'},{false,'Ignatius'},{false,'Matthew'},{false,'Gleb'},{false,'Timur'},{false,'Stephen'},{false,'Macarius'}}local en={{false,'Barbara'},{false,'Lydia'},{false,'Tamara'},{false,'Agatha'},{false,'Pauline'},{false,'Raisa'},{false,'Zinaida'},{false,'Glafira'}}
local function c1(e,d2,ad)local z=aq(e*97+d2,951+ad,960)local aR=z%5<2
local bk=aj.mayor({originId=z}):match('%S+$')or''local az=E((aR and en or eu)[z%8+1])..' '..a.Family.surname(bk,aR)return{cid=e,name=az,trust=a0.findTrust(e,az),role='',fem=aR,age=30+z%41,slot=6+d2%50,tr=z%6+1,tm=Q(z/8)%4+1,craftId=9}
end
local function ft(f,o)return f.t=='obj'and f.k..':'..f.u or'h'..o end
local function fD(f)return f.t=='hall'or f.t=='obj'and(f.k>=5 and f.k<=8 or f.k==14)end
local function gm(e,o,f)if f.t=='own'then return(f.o.k=='m'or f.o.k=='clear')and not f.o.w and'm'or nil end
if f.t=='obj'then return aj.private(f.k)and'p'or'm'end
if f.t=='hall'or f.t=='park'then return'm'end
if f.t=='house'or f.t=='bank'or f.t=='club'or f.t=='church'then return'p'end
if f.t=='free'then return aq(e*31+o,955,2)==1 and'm'or'p'end
if R.LAND[f.t]then return aq(e*31+o,955,3)==1 and'm'or'p'end
end
function d.vacant(e)return w(0,(r.v[e]or 0)-t())end
function d.gone(az)return w(0,(r.gone[az]or 0)-t())end
function d.bury(az)r.gone[az]=t()+7 end
local df={bank={false,'the bank manager'},club={false,'runs the club'},church={false,'the dean'},field={false,'owns the allotments'},wood={false,'owns the grove'},ruin={false,'heir to the ruins'},free={false,'owns the plot'},house={false,'owns the house'}}
function d.mayor(e)local D=n.Cities()[e]if not D or D.ghost or a.Politics.mayorCid==e then return nil end
local h=a.Power.epoch(e);local W=e..':mayor';local k=r.o[W]or{}local m=c1(e,4000,h)local az=aj.mayor(D,true)m.name,m.fem,m.trust,m.craftId,m.slot=az,false,a0.findTrust(e,az),16,61
m.key,m.s,m.town,m.gone=W,k,true,d.vacant(e)m.role,m.place,m.trait=b(false,'mayor of the town'),b(false,'Town Hall'),a.Power.known(e)==nil and b(false,'takes bribes or not: unknown')or a.Power.known(e)and b(false,'takes bribes')or b(false,'takes no bribes')
return m
end
function d.of(e,o)local f=R.plan(e)[o];local B=f and gm(e,o,f)if not B or n.Cities()[e].ghost then return nil end
local m
if B=='m'then
m=d.mayor(e);if not m then return nil end
local W=e..':t'..o;m.deal=r.o[W]or{};m.dealKey=W
else
local W=e..':'..ft(f,o);local k=r.o[W]or{}
m=c1(e,f.t=='obj'and f.k*40+f.u or 2000+o,k.g or 0)m.key,m.s,m.deal,m.dealKey,m.gone=W,k,k,W,w(0,(k.v or 0)-t())m.role=df[f.t]and E(df[f.t])or b(false,'owner: ')..a.lower(aj.placeName(f.k))m.place,m.trait=b(false,'At home'),E(b5[m.tm]);if f.t~='obj'then m.craftId=aq(e+o,952,8)end
end
m.i,m.o,m.never=o,f,fD(f)return m
end
local function bN(m)r.o[m.key]=m.s;if m.dealKey then r.o[m.dealKey]=m.deal end;return m.s end
local eT=a.Market.homes
function d.notice(...)return(c.F[7070]or c.cold(7070,function()return aj,R,eT,Q,t,aq end))(...)end
function a.Market.homes(e)local aw={}for K,z in pairs(d.notice(e))do if z~=true then aw[#aw+1]=z end end
table.sort(aw,function(l,M)return l.price<M.price or l.price==M.price and l.tp<M.tp end)return aw
end
function d.ad(m)return m.o and not m.never and(m.o.t=='free'or m.o.t=='own'and m.o.o.k=='clear'or d.notice(m.cid)[m.i]~=nil)or false end
function d.sells(m)return m.o~=nil and m.gone==0 and(m.deal.a~=nil or d.ad(m))end
function d.worth(...)return(c.F[7071]or c.cold(7071,function()return d,R,a,n,w,A end))(...)end
function d.price(m)return m.deal.a or d.worth(m)end
function d.least(m)local g=d.ad(m)and 1 or m.town and 1.5 or({1.35,1.8,1.1,1.15})[m.tm]g=g*(1-(a.Odds.s(5)-5)*0.03)*(1-H(a.Odds.fame(m.cid),-60,60)/600)*(1-a0.findTrust(m.cid,m.name)/450)*(1-(m.deal.m or 0)/100)*(a.Odds.has('trade')and 0.9 or 1)
return w(3,A(d.worth(m)*g*(({0.55,0.3})[m.deal.f or 0]or 1)))end
local function eS(m,i)bN(m);m.deal.a=i;m.s.no=nil end
local function cj(m,bI)if m.key then bN(m).no=t()+bI end end
local function bT(...)return(c.F[7072]or c.cold(7072,function()return b,d,a,t end))(...)end
function d.bid(...)return(c.F[7073]or c.cold(7073,function()return c,b,d,a,aP,eS,bN,cj,bT end))(...)end
function d.coaxOdds(m)return a.Odds.talk(m.cid,({35,18,55,45})[m.tm]-(m.town and 5 or 0),a0.findTrust(m.cid,m.name))end
function d.coax(...)return(c.F[7074]or c.cold(7074,function()return c,b,d,a,aP,s,bN,G,t,cj,bT end))(...)end
local function dC(m,az,cM,bI,v)a.Politics.addFame(m.cid,-3)if a.Odds.hit((a.Odds.caught(m.cid,v)))then b0.openCase(m.cid,az,cM,bI,4);return true end
end
local function dK(m,i)local k=a.Street.get();local aJ=n.Cities()[m.cid].country;k.heat[aJ]=H((k.heat[aJ]or 0)+i,0,100)end
function d.pressOdds(m,fq)return a.Odds.scare(m.cid,22+(fq==2 and 25 or 0)+({0,-18,5,30})[m.tm]-(m.town and 12 or 0))end
function d.press(...)return(c.F[7075]or c.cold(7075,function()return c,b,d,a0,a,aP,dC,dK,bN,G,cj,bT end))(...)end
function d.kill(...)return(c.F[7076]or c.cold(7076,function()return c,aE,b,d,r,a,aP,H,dC,s,dK,w,G,t,cj,bT end))(...)end
function d.buy(...)return(c.F[7077]or c.cold(7077,function()return c,b,d,r,R,a end))(...)end
function d.go(e,o)d.at,d.line,d.sum={e,o},nil,nil;a.screen='owner'end
local es={{false,'"Another buyer? Sit down. We shall count aloud."'},{false,'"If it is about selling, goodbye. If it is about tea, good day."'},{false,'"Come in. Mind the cat."'},{false,'"Who sent you? Nobody? That is even worse."'}}
local function dy(ap)for g,M in ipairs(ap)do if M then a.btn(8+(g-1)%2*236,420+Q((g-1)/2)*62,228,56,M[1],M[2])end end end
local function cR(m,f8,gc)a.header(m.name,f8)a.card(8,72,116,132);a.Face.who(11,79,1.1,m,m.s and m.s.f and 2 or nil)a.bold(136,80,m.age..b(false,' years old'),330,19);a.text(136,108,m.trait,330,17)
a.text(136,134,b(false,'Trust ')..(m.r or a0.findTrust(m.cid,m.name))..b(false,' of 100'),330,17)a.wrap(d.line or gc,220,444,26,5)end
local function dQ(m,aM)return function()a.confirm(b(false,'Go for a killing?'),m.name..b(false,'. The police will search, and at night there will be dreams.'),function()d.kill(m,aM)end,b(false,'Go'))end end
local function dN(m)local l,M=a.Odds.guess(d.worth(m),m.cid*41+m.i)return l and b(false,'You would say it is worth ')..a.dollars(l)..b(false,' to ')..a.dollars(M)..'.'or b(false,'You do not know the real price: too few books read.')
end
local function dD()local m=d.at and d.of(d.at[1],d.at[2])if not m or n.S(a.hero)~=m.cid then a.screen=n.S(a.hero)and'town'or'map';return end
return m
end
local function ao(...)return(c.F[7078]or c.cold(7078,function()return es,b,d,a0,E,R,a,dy,dD,Q,cR,dN,dQ,w,G,bT end))(...)end
local function e7(...)return(c.F[7079]or c.cold(7079,function()return b,d,R,a,H,dD,Q,cR,dN,w end))(...)end
local function e6(...)return(c.F[7080]or c.cold(7080,function()return b,d,E,R,a,n end))(...)end
function d.reporter(e)local D=n.Cities()[e]if not D or D.ghost or D.class<2 then return nil end
local P=r.j[e]or{g=0,r=0}if(P.v or 0)>t()then return nil end
local m=c1(e,3000,P.g or 0);m.s,m.j,m.craftId,m.slot={},P,15,60
m.r=H(50+Q(P.r/2),0,100);m.honest=m.tm==2 or m.tm==3
m.role,m.place,m.trait=b(false,'journalist'),b(false,'The editors'),m.honest and b(false,'writes what is seen')or b(false,'writes what is ordered')return m
end
local eF={{false,'"{n}: the one who returned the umbrella"'},{false,'"The town rests on people like {n}"'},{false,'"{n} feeds the pigeons and, it seems, all of us"'},{false,'"{n} on bread, conscience and the weather"'}}
local ei={{false,'"Where is the money from, {n}?"'},{false,'"{n} and the shadow on the fence"'},{false,'"Seven questions {n} will not answer"'},{false,'"{n} did not greet the monument yesterday"'}}
local function cB(...)return(c.F[7081]or c.cold(7081,function()return ei,b,eF,r,E,a,n,H,s,G,t end))(...)end
local function fd(...)return(c.F[7082]or c.cold(7082,function()return c,b,d,r,a0,a,n,aP,cB,dy,s,cR,dQ,w,G,t end))(...)end
local function au(j)for g,k in pairs(r.o)do if not k.g and not k.a and not k.f and not k.m and(k.no or 0)<t()then r.o[g]=nil end end
for g,I in pairs(r.gone)do if I<t()-1 then r.gone[g]=nil end end
for g,I in pairs(r.v)do if I<=t()then r.v[g]=nil;if g==n.S(a.hero)then a.log(b(false,'Town Hall'),b(false,'The Town Hall has a new mayor: ')..aj.mayor(n.Cities()[g])..'.')end end end
local e=n.S(a.hero);local m=e and j.alive and d.reporter(e)
if not m then return end
local P=m.j
if a0.findTrust(e,m.name)>=55 and P.r<25 then P.r=25;r.j[e]=P end
if a.Street.get().rep>=25 and s(3)==1 then P.r=w(-100,P.r-3);r.j[e]=P end
if P.r~=0 and(P.hush or 0)<t()and s(6)==1 then
if(P.paid or 0)>t()or P.r>=25 then cB(e,P,true)elseif P.r<=-25 then cB(e,P,false)end end
end
function d.news()if r.last and t()-r.last.d<7 then return b(false,'The paper: ')..r.last.s end end
c.reg('owner',{reset=function()r=aQ();d.at,d.sum,d.line=nil,nil,nil end,week_end=au,extra=function()return r end,setExtra=function(x)r=aQ();for g,J in pairs(x or{})do r[g]=J end end,
deal_cards=function(an)local e=n.S(a.hero);local D=e and n.Cities()[e];if not D or D.ghost then return end
an[#an+1]={b(false,'Notices: houses, firms, land'),a.go('ads')}local m=d.reporter(e);if m then an[#an+1]={b(false,'Journalist: ')..m.name,function()d.line=nil;a.screen='press_man'end}end
end,screens={owner=ao,bid=e7,ads=e6,press_man=fd},})
end
do
local a=c.V
local Q,G,w,A,H=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,aq=a.L,a.roll
local n,aj,aN,R,av=a.World,a.Civic,a.Items,a.Town,a.Biz
local function E(J)return b(J[1],J[2])end
local b3=36
local y={pick=nil}a.Ward=y
local dh={{false,'the centre'},{false,'a suburb'},{false,'over the river'},{false,'the outskirts'}}local eG={{false,'Riverside'},{false,'The Limes'},{false,'The Hill'},{false,'Gardens'},{false,'Belleview'},{false,'The Oaks'}}
local eE={{false,'Old Row'},{false,'Backwater'},{false,'Far End'},{false,'Brickyard'},{false,'The Sands'},{false,'Gullies'}}local em={{false,'Cherry Row'},{false,'Newgate'},{false,'The Mills'},{false,'Northside'},{false,'Southside'},{false,'Coachway'}}
function y.count(e)return R.districts(n.Cities()[e])end
local function bR(e,I)local i=y.count(e)if i<2 then return 0 end
local q=aq(e*37,981,100)<=45 and 1 or 1+aq(e*41,982,i-1)local k=aq(e*43,983,i-1)local j=(q+k-1)%i+1
return I==q and 1 or I==j and-1 or 0
end
function y.name(e,I)local i=y.count(e)if i<2 then return b(false,'Village')end
if I==1 then return b(false,'Centre')end
local q=bR(e,I)local fQ=q>0 and eG or q<0 and eE or em
return E(fQ[(aq(e*47,984,6)+I)%6+1])end
function y.kind(I)return E(dh[I]or dh[4])end
function y.of(o)return Q((o-1)/b3)+1 end
function y.base(e,I)local D=n.Cities()[e]local fR=D.d and D.d.poor and D.d.poor/w(1,D.d.pop or 1)or 0.3
local J=4.2+(D.class or 1)*0.6-fR*3+bR(e,I)*3+aq(e*53+I,985,3)-2
return H(A(J),1,10)end
function y.shift(e,I)return bR(e,I)*3 end
local dW={}function y.info(...)return(c.F[7083]or c.cold(7083,function()return y,b3,R,n,H,w,dW,G,A end))(...)end
function y.word(B)return B>=9 and b(false,'very rich')or B>=7 and b(false,'rich')or B>=5 and b(false,'of modest means')or B>=3 and b(false,'poor')or b(false,'destitute')end
function y.land(e,o)local I=y.of(o);return(0.7+0.06*y.base(e,I))*(I==1 and y.count(e)>1 and 1.1 or 1)end
local function ca(p)for o,f in pairs(R.own[p.cid]or{})do if f.f==p.id and f.k=='firm'then return o end end
end
function y.firm(p)if not p.id then return p.d or 1 end
local o=ca(p)if not o then R.settle(p.cid);o=ca(p)end
return H(o and y.of(o)or 1,1,y.count(p.cid))
end
function y.trade(p)local I=y.firm(p);local o=p.id and ca(p)return(0.8+0.04*y.info(p.cid,I).wealth)*(o and 1+(R.address(p.cid,o)-1)/3 or 1)end
function y.raid(...)return(c.F[7084]or c.cold(7084,function()return y,a,n end))(...)end
function y.open(e,bK,I)local ab,p
if bK==6 and a.Under then ab,p=a.Under.openBookie(e,false,av.start(6))else ab,p=av.openNew(e,bK,av.start(bK))end
if not ab then return false,p end
a.Power.settle(av.firms[#av.firms],{d=I})return true
end
function y.moveCost(p)return w(20,A(av.FORMATS[p.fmt][4]*0.25))end
function y.move(...)return(c.F[7085]or c.cold(7085,function()return c,y,b,R,a,ca end))(...)end
local function bb()for i,p in ipairs(av.firms)do if y.pick and p.id==y.pick.id then return p,i end end end
local function ff(...)return(c.F[7086]or c.cold(7086,function()return av,y,b,a,n,bb end))(...)end
function y.choose(bK)y.pick={fmt=bK};a.screen='shady'end
function y.risk(p)y.pick={id=p.id};a.screen='shady'end
local function fJ(f)if f.t=='own'then return f.o.k=='m'and 3 or(f.o.k=='lot'or f.o.k=='clear')and 99 or 1 end
if f.t=='obj'then return aj.private(f.k)and 4 or 2 end
if f.t=='house'then return 5 end
if f.t=='free'or f.t=='wood'or f.t=='field'or f.t=='ruin'then return 99 end
return 2
end
function y.list(e,I)local aS,ap=R.plan(e),{}for o=(I-1)*b3+1,G(aS.n,I*b3)do
local k=fJ(aS[o])if k<99 then ap[#ap+1]={i=o,s=k,c=aS[o].c or 0,k=aS[o].k or 0}end
end
table.sort(ap,function(l,M)if l.s~=M.s then return l.s<M.s end;if l.k~=M.k then return l.k<M.k end;if l.c~=M.c then return l.c>M.c end;return l.i<M.i end)return ap
end
local function a3(...)return(c.F[7087]or c.cold(7087,function()return b,R,a end))(...)end
local function fg(...)return(c.F[7088]or c.cold(7088,function()return y,b,R,a,n,a3 end))(...)end
function y.show(e,I)R.cid=e;a.open('wards',I or 1)end
c.reg('ward',{reset=function()y.pick,dW=nil,{}end,screens={wards=fg,shady=ff}})
end
do
local a=c.V
local Q,G,w,A,H=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b,aq=a.L,a.roll
local n,ai,u,aP=a.World,a.Hero,a.Scene,a.Week
local s=u.dice
local function E(J)return b(J[1],J[2])end
local function t()return a.elapsed or 0 end
local al={{{false,'A café'},160,26,1,0,{{false,'Pies and tea'},{false,'Workers\' lunches'},{false,'Coffee and cakes'},{false,'A fish day'}},9},{{false,'A barber\'s shop'},90,15,1,0,{{false,'Short cuts'},{false,'Curls'},{false,'A shave and the news'},{false,'As in the magazine'}},2},
{{false,'A hotel'},700,92,2,0,{{false,'Cheap and clean'},{false,'Family rooms'},{false,'Rooms with a view'},{false,'For business guests'}},9},{{false,'A cinema'},900,120,2,1908,{{false,'A comedy'},{false,'A tearful drama'},{false,'Spies'},{false,'A fairy tale'}},23},
{{false,'Your own newspaper'},520,70,2,0,{{false,'Town news'},{false,'A serial novel'},{false,'Prices and notices'},{false,'Satire'}},15},{{false,'Haulage'},600,80,1,0,{{false,'Furniture and moving'},{false,'Morning milk'},{false,'Timber and brick'},{false,'Mail and parcels'}},19},
{{false,'A farm'},350,48,1,0,{{false,'Potatoes and onions'},{false,'Milk and cheese'},{false,'Apples and honey'},{false,'Flowers'}},8},{{false,'A restaurant'},1100,142,3,0,{{false,'Sea menu'},{false,'Old cooking'},{false,'Music and dancing'},{false,'Business lunches'}},20},
{{false,'A bakery'},140,23,1,0,{{false,'Black bread'},{false,'Buns'},{false,'Cakes to order'},{false,'Meat pie'}},20},{{false,'A coffee house'},240,37,2,0,{{false,'Strong and fast'},{false,'With milk and a paper'},{false,'Coffee and chess'},{false,'Hot chocolate'}},20},
{{false,'A shop'},320,45,1,0,{{false,'Bread, salt, matches'},{false,'Clothes and shoes'},{false,'Everything for the home'},{false,'Gifts and sweets'}},9},{{false,'A business centre'},1900,225,3,1925,{{false,'Lawyers and notaries'},{false,'Insurance societies'},{false,'Engineers and draughtsmen'},{false,'Small firms, a room each'}},11},
}local r={l={}}local d={}a.Serv=d
d.KIND=al
function d.list()return r.l end
local function bW(z,f)return(aq(z.c*13+z.k*7,861+a.year*12+a.current(),4)+f*(z.c%2==0 and 1 or 3))%4 end
local function dZ(z)local i=0;for K,x in ipairs(r.l)do if x~=z and x.k==z.k and x.c~=z.c then i=i+1 end end;return i end
function d.cost(z)return A(al[z.k][2]*0.6*z.v)end
function d.week(...)return(c.F[7089]or c.cold(7089,function()return ai,al,a,n,s,G,dZ,A,bW end))(...)end
function d.open(...)return(c.F[7090]or c.cold(7090,function()return c,al,b,r,E,a,n end))(...)end
function d.stand(...)return(c.F[7091]or c.cold(7091,function()return c,al,b,E,a,n,aP,G,t,bW end))(...)end
local function cG()return r.l[r.who or 1]end
local function fX(i)local z=cG();if z then z.r=H(z.r+i,5,100)end end
u.ext.hrep=function(K,J)fX(J);return b(false,'The good name of the house ')..(J>0 and'+'or'')..J..'.'end
u.later('sv_rat sv_debt sv_insp sv_star sv_flood sv_rival sv_wed',127,function()return u end)local dg={'sv_rat','sv_debt','sv_insp','sv_star','sv_flood','sv_rival','sv_wed'}local function au(j,af)if not j.alive then return end
local Z=0
for g=#r.l,1,-1 do local z=r.l[g]local l,M=d.week(z);z.last=l-M;Z=Z+l-M
z.same=(z.was==z.o)and G(5,(z.same or 0)+0.5)or 0;z.was=z.o
local cN=bW(z,z.o)z.r=H(z.r+({-2,0,1,2})[cN+1],5,(n.S(a.hero)==z.c or z.m)and 100 or w(45,z.r-2))if z.m and z.r<80 and s(3)==1 then local aG=1;for f=2,4 do if bW(z,f)>bW(z,aG)then aG=f end end;if s(3)>1 then z.o=aG end end
end
if Z>250 then Z=Z-A((Z-250)*0.35)end
r.sum=Z
if Z>=0 then j.cash=j.cash+Z;if af and Z>0 then af.earned=(af.earned or 0)+Z end
else
local aA=-Z
if j.cash>=aA then j.cash=j.cash-aA
else j.cash=0;local B=1;for g,z in ipairs(r.l)do if(z.last or 0)<(r.l[B].last or 0)then B=g end end
local z=table.remove(r.l,B);local k=E(al[z.k][1])..', '..n.title(n.Cities()[z.c])..b(false,': nothing to pay with, the house has closed.');a.log(b(false,'Business'),k);if af then af.stopReason=k end end
end
if a.noEvents or u.q[1]or t()<(r.next or 0)then return end
for g,z in ipairs(r.l)do if z.c==n.S(a.hero)and s(4)==1 then r.who=g;r.next=t()+28;u.push(dg[s(#dg)],{c=z.c});return end end
end
local function e8(...)return(c.F[7092]or c.cold(7092,function()return al,b,d,r,E,a,n end))(...)end
local function ao(...)return(c.F[7093]or c.cold(7093,function()return c,al,b,d,r,E,a,n,e8,dZ,A end))(...)end
c.reg('serv',{reset=function()r={l={}}end,week_end=au,extra=function()return r end,setExtra=function(x)r=x or{};r.l=r.l or{}end,deal_cards=function(an)an[#an+1]={#r.l>0 and b(false,'Houses: ')..#r.l..b(false,' · week ')..a.dollars(r.sum or 0)or b(false,'Open a café, a hotel, a cinema, a farm'),function()r.i,r.far=nil,nil;a.open('serv',#r.l>0 and 1 or 2)end}end,
screens={serv=ao},})
end
do
local a=c.V
local Q,G,w,A,H=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local n,_,u,aB,ah,ai,aj,aE=a.World,a.EduLaw,a.Scene,a.Odds,a.Politics,a.Hero,a.Civic,a.Know
local s=u.dice
local function E(J)return b(J[1],J[2])end
local function t()return a.elapsed or 0 end
local C={next=120};a.Foe=C
local ez={n='?',f=false,by=1900,p='power',r=1,h=0,b=0,d=0,hist={}}local function r()return C.e or ez end
local eD={law={{false,'constable'},{false,'detective'},{false,'chief of police'},{false,'judge'}},
trade={{false,'shop assistant'},{false,'shopkeeper'},{false,'owner of three stores'},{false,'owner of factories'}},power={{false,'town hall clerk'},{false,'head of a town hall department'},{false,'deputy mayor'},{false,'deputy in the capital'}},
street={{false,'pickpocket'},{false,'bouncer'},{false,'gang leader'},{false,'night master of the town'}},}local ev={{false,'Arkady'},{false,'Victor'},{false,'Herman'},{false,'Zakhar'},{false,'Mark'},{false,'Roman'},{false,'Simon'},{false,'Edward'}}
local eM={{false,'Alla'},{false,'Victoria'},{false,'Zinaida'},{false,'Inga'},{false,'Margaret'},{false,'Raisa'},{false,'Stella'},{false,'Eleonora'}}local function ck(bk,aR)if aR==nil then aR=s(3)==1 end
bk=bk or aj.mayor({originId=400+s(900)}):match('%S+$')or'Орлов'
return E((aR and eM or ev)[s(8)])..' '..(aR and a.Family and a.Family.surname(bk,true)or bk),aR
end
C.somebody=ck
function C.title(h)h=h or r();return E(eD[h.p][h.r])end
function C.age(h)return a.year-(h or r()).by end
function C.alive()return C.e and not C.e.st end
local function eW(k)return(k:gsub('^[%z\1-\127\194-\244][\128-\191]*',a.upper))end
local function cY(k)local h=C.e;if not h then return end;h.hist[#h.hist+1]={a.year,k};if#h.hist>6 then table.remove(h.hist,1)end end
local function aX(i)local h=r();h.h=H(h.h+i,0,100);return i<0 and b(false,'The feud is cooling.')or b(false,'The feud grows.')end
u.ext.hate=function(K,J)return aX(J)end
local function aA(j,i)if j.cash<i then a.err=b(false,'Not enough money: ')..a.dollars(i);return true end end
local function cD(j,aD,bP)return w(bP,G(A(j.cash*aD),50000))end
local function aL(o,a7)return s(100)<=H(a7+((a.person.stats or{})[o]or 5)*6,8,92)end
local function bb()for K,p in ipairs(a.Biz and a.Biz.firms or{})do if not p.illegal and not p.conserved then return p end end end
local function bJ(i)local v=n.S(a.hero);if v then ah.addFame(v,i)end end
local eL={post={false,'You got the post {he|she} had waited years for.'},till={false,'You saw {him|her} take money from a till and did not keep silent.'},
share={false,'You demanded a share of the stolen money. {He|She} remembered that.'},cards={false,'You took everything {he|she} had at a card table.'},
truth={false,'Your evidence sent {him|her} behind bars.'},lie={false,'You lied in court, and nobody answered for the brother\'s death.'},shop={false,'Your business ruined {his|her} shop.'},
love={false,'You are with the person {he|she} loved.'},blood={false,'The feud was inherited.'},}local function cU(l,j,z,aU,bk,bR)local v=n.S(a.hero)or a.person.home
C.e={n=l.n,f=l.f and true or false,by=a.year-H(ai.age(a.person)-4+s(9),17,60),p=j,r=bR or 1,h=z,why=aU,b=t(),d=0,c=v,hist={}}C.next=t()+150+s(120)a.Past.add(b(false,'An enemy made: ')..l.n..'.',true)return b(false,'You have made an enemy who will grow along with you: Affairs, Enemy.')
end
C.make=cU
local function fl(l)local v=aE.addContact(l.n,b(false,'an old acquaintance'),n.S(a.hero)or 1,35);C.next=t()+300+s(200);return v.name..b(false,' is now among your contacts.')end
u.later('fo_post fo_till fo_cards fo_court fo_shop fo_love',128,function()return C,b,u,a,cD,s,bJ,bb,fl,cU,w,G,t,ck,aL end)local function fx(j,i)i=G(w(0,j.cash),i);j.cash=j.cash-i;return b(false,'You lost ')..a.dollars(i)..'.'end
u.later('fo_news fo_rumor fo_boss fo_search fo_fine fo_price fo_master fo_owner fo_permit fo_vote fo_audit fo_night fo_burn fo_down fo_peace fo_kin fo_ally fo_end fo_dead:must',129,function()return C,ai,b,_,aB,ah,r,u,a,n,cD,H,s,bJ,bb,Q,aX,fx,w,G,aA,t,A,aL end)function C.burn()local p=bb();if p then p.cond=w(1,p.cond-3);return end
local z=a.Items.ownedHome[n.S(a.hero)or 0];if z then z.cond=w(1,(z.cond or 8)-3)end
end
function C.gone(f5)local h=C.e;if not h then return end;h.st=f5;h.end_=t();C.next=t()+1500+s(1200)end
function C.peace(...)return(c.F[7094]or c.cold(7094,function()return C,aE,b,a,n,w,t end))(...)end
local function as(g,l)local h=r();l=l or{};l.n,l.f,l.c=l.n or h.n,l.f==nil and h.f or l.f,n.S(a.hero);return u.push(g,l)end
local function cX(aD,bP)local i=cD(a.person,aD,bP);return{m=a.dollars(i),v=i}end
function C.meet()local aa={'fo_till','fo_cards','fo_court'}if a.Jobs.current and(a.Jobs.current.weeksWorked or 0)>=6 then aa[#aa+1]='fo_post';aa[#aa+1]='fo_post'end
if bb()then aa[#aa+1]='fo_shop';aa[#aa+1]='fo_shop'end
if a.Family and a.Family.p and a.Family.p.st>=1 then aa[#aa+1]='fo_love'end
local i,p=ck()if u.push(aa[s(#aa)],{n=i,f=p,c=n.S(a.hero)})then C.next=t()+260+s(200)end
end
function C.options()
local h,j,aa=r(),a.person,{'fo_rumor'}local function at(g,i)if g~=h.last then for K=1,i or 1 do aa[#aa+1]=g end end end
local P,p,bv=a.Jobs.current,bb(),a.Items.ownedHome[n.S(a.hero)or 0]if ah.mayorCid>0 then at('fo_audit',3)end
if P and ah.mayorCid==0 then at('fo_boss')end
if h.p=='law'then at('fo_fine',2);if h.r>=2 then at('fo_search',3)end
elseif h.p=='trade'then if p then if a.Biz.retail(p)then at('fo_price',3)end;at('fo_master',2)elseif P and h.r>=3 then at('fo_owner',3)end
elseif h.p=='power'then if p or bv then at('fo_permit',3)end
else at('fo_night',3);if(p or bv)and h.h>=55 then at('fo_burn',2)end end
return aa
end
function C.act()local h,j=C.e,a.person
C.next=t()+280+s(220)-h.h
local cc;for o,g in ipairs(a.Family and a.Family.kids or{})do if not h.kin and a.Family.kidAge(g)>=19 and not g.away then cc=o end end
if cc and s(3)==1 then h.kin=1;return as('fo_kin',{m=a.Family.kids[cc].n,k=cc})end
if h.h<=18 then return as('fo_peace')end
if h.r==4 and h.h>=60 and t()-h.b>=4000 and not h.fin then h.fin=1;h.used={};return as('fo_end')end
if h.weak then h.weak=nil;return as('fo_down',cX(0.08,12))end
local aa,cn={},h.used or{};h.used=cn
for K,g in ipairs(C.options())do if(cn[g]or 0)<3 then aa[#aa+1]=g end end
if not aa[1]then h.used={};C.next=t()+700+s(400);return as(h.h>=50 and'fo_end'or'fo_peace')end
local g=aa[s(#aa)]cn[g]=(cn[g]or 0)+1;h.last=g;cY(E(u.defs[g].t))
local x=(g=='fo_fine'or g=='fo_permit')and cX(0.03,8)or g=='fo_master'and cX(0.05,20)or nil
return as(g,x)end
local function au(j)local e=n.S(a.hero)if not j.alive or a.noEvents or not e or u.q[1]or(_.prisonDays or 0)>0 or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local h=C.e
if C.heir and t()>=C.heir[3]and not C.alive()then
local z=C.heir;C.heir=nil;local i,p=ck(z[1]:match('%S+$'),false)cU({n=i,f=p},z[2],45,'blood',nil,2);C.e.by=a.year-26
as('fo_news',{m=C.title()});return
end
if not h or h.st then
if h and(h.st=='peace'or h.st=='kin')and t()>=(C.ally or 0)and s(4)==1 then C.ally=t()+700+s(500);as('fo_ally');return end
if t()>=C.next and ai.age(j)>=18 and ai.age(j)<68 then C.meet()end
return
end
if(h.away or 0)>t()or(h.quiet or 0)>t()then return end
local v=a.Mayor and a.Mayor.camp
if v and v.cid==e and h.p=='power'and h.voted~=v.day then h.voted=v.day;as('fo_vote');return end
if h.news then h.news=nil;if as('fo_news',{m=C.title()})then return end end
if t()>=C.next and n.C(a.hero)==(n.Cities()[h.c]or{}).country then C.act()end
end
local function gp()local h=C.e
if not h or h.st=='dead'or h.st=='shot'then return end
local l=C.age(h)if l>58 and s(100)<=(l-57)*1.3 then local fi=not h.st;C.gone('dead');a.Past.add(b(false,'The old enemy has died: ')..h.n..'.',true);if fi then as('fo_dead',{m=C.title(h)})end;return end
if h.st or(h.away or 0)>t()then return end
if h.r<4 and s(100)<=30 then h.r=h.r+1;if h.r>(h.top or 1)then h.top=h.r;h.news=1 end;a.log(b(false,'Enemy'),h.n..b(false,': now ')..C.title(h)..'.');cY(b(false,'A new post: ')..C.title(h))
elseif s(100)<=12 then h.weak=1;h.r=w(1,h.r-1)end
h.h=w(0,h.h-1)end
local cV=_.mercy
function _.mercy(S)local i,aU=cV(S);local h=C.e
if h and h.p=='law'and h.r>=3 and h.st~='dead'and h.st~='shot'and(n.Cities()[h.c]or{}).country==S.country then i=h.st and i+12 or(h.away or 0)<=t()and A(i*0.6)or i end
return i,aU
end
local function a1()return w(12,A(a.person.cash*0.02))*r().r end
C.DO={{{false,'Invite to a talk'},function(h)return H(38+a.person.stats[5]*5-Q(h.h/2),5,90)end,nil,function(j,h,ab)return ab and b(false,'You talked until closing time. Nobody shouted.')..' '..aX(-16)or b(false,'The first ten minutes went well.')..' '..aX(5)end},
{{false,'Dig for dirt'},function()return H(40+a.person.stats[4]*5,20,92)end,a1,function(j,h,ab)local i=ab and 18+s(14)or 4;h.d=G(100,h.d+i);return(ab and b(false,'A person with a memory and an account book was found.')or b(false,'Nothing but gossip.'))..b(false,' Dirt +')..i..'.'end},
{{false,'Give the dirt to the papers'},function()return 100 end,nil,function(j,h)h.d=h.d-40;h.r=w(1,h.r-1);bJ(4);return b(false,'The whole town read it aloud. Your enemy lost the post.')..' '..aX(14)end,40},
{{false,'Show the dirt and demand quiet'},function(h)return H(50+h.d/3,20,90)end,nil,function(j,h,ab)if ab then h.quiet=t()+730;return b(false,'You will be left alone for two years.')end;h.d=h.d-20;return b(false,'The folder was torn from your hands.')..' '..aX(10)end,40},
{{false,'Take the folder to the prosecutor'},function(h)return H(30+Q(h.d/2),20,85)end,nil,function(j,h,ab)h.d=0;if ab then h.away=t()+1095;h.r=w(1,h.r-2);a.Past.add(b(false,'The enemy got three years: ')..h.n..'.',true);return b(false,'Three years in prison, to come out angrier.')..' '..aX(20)end;return b(false,'The folder was lost between two desks.')..' '..aX(15)end,80},
{{false,'Hire some thugs'},function(h)return H((aB.sneak(52))-h.r*4,10,85)end,a1,function(j,h,ab)if ab then h.r=w(1,h.r-1);return b(false,'Windows, teeth and reputation. Repairs will take long.')..' '..aX(20)end;_.openCase(n.S(a.hero)or 1,b(false,'Threats and extortion'),80,60,7);return b(false,'The thugs gave your name before they were asked. There will be a trial.')..' '..aX(12)end},
}function C.ready()return C.alive()and t()-(r().did or-99)>=28 end
function C.doit(...)return(c.F[7095]or c.cold(7095,function()return c,C,b,E,a,n,s,aA,cY,t end))(...)end
local function bx(h)return h.st=='dead'and b(false,'in the grave')or h.st=='shot'and b(false,'stayed on the bridge')or h.st=='kin'and b(false,'a relative now')or h.st and b(false,'a friend now')
or(h.away or 0)>t()and b(false,'in prison')or(h.quiet or 0)>t()and b(false,'lying low')or h.h>=75 and b(false,'hates you')or h.h>=45 and b(false,'has not forgiven')or h.h>=20 and b(false,'looks askance')or b(false,'has almost cooled')end
local function ao(...)return(c.F[7096]or c.cold(7096,function()return C,b,u,E,a,eL,eW,Q,w,bx,t,A end))(...)end
c.reg('foe',{reset=function()C.e,C.next,C.heir,C.ally,C.say=nil,90+s(160),nil,nil,nil end,week_end=au,year_end=gp,extra=function()return{e=C.e,n=C.next,h=C.heir,a=C.ally}end,
setExtra=function(x)C.e,C.next,C.heir,C.ally,C.say=x.e,x.n or t()+120,x.h,x.a,nil;if C.e then C.e.hist=C.e.hist or{}end end,deal_cards=function(an)local h=C.e;if h then an[#an+1]={b(false,'Enemy: ')..h.n..' · '..bx(h),function()C.say=nil;a.screen='foe'end}end end,
screens={foe=ao},})
end
do
local a=c.V
local Q,G,w,A,H=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local n,_,u,ah,ai,aE=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know
local s=u.dice
local function t()return a.elapsed or 0 end
local V={due={},next=150,sown={},n=0};a.Echo=V
local function aL(o,a7)return s(100)<=H(a7+((a.person.stats or{})[o]or 5)*6,8,92)end
local function aA(j,i)if j.cash<i then a.err=b(false,'Not enough money: ')..a.dollars(i);return true end end
local function aD(j,c0,bP)return w(bP,G(A(j.cash*c0),60000))end
local function fn(j,i)j.cash=j.cash+i;return a.dollars(i)end
local function bJ(i)local v=n.S(a.hero);if v then ah.addFame(v,i)end end
local function fT(g)local P=a.Jobs.current;if not P then return''end
P.basePay=w(4,A((P.basePay or P.weeklyPay)*g));P.weeklyPay=w(4,a.Jobs.effectivePay(a.person,P.basePay,P.craftId or 3))return b(false,'Your pay is now ')..a.dollars(P.weeklyPay)..b(false,' a week.')end
local function fM(l,bh,ba,gj)aE.addContact(l.n,b(bh,ba),n.S(a.hero)or 1,gj or 40);return l.n..b(false,' is now among your contacts.')end
local function eX(bh,ba,cM,bI,b9)_.openCase(n.S(a.hero)or 1,b(bh,ba),cM,bI,b9 or 14);return b(false,'There will be a trial.')end
local c7={b_river1={'ec_doctor',13,20,false},b_river2={'ec_doctor',14,22,false},b_river3={'ec_bank',10,18,false},
job_new1={'ec_pupil',5,11,false,job=true},job_new2={'ec_drill',5,11,false,job=true},m_bribe1={'ec_bridge',4,10},m_evict3={'ec_geranium',8,18},m_evict2={'ec_pot',3,9},m_evict1={'ec_pot',3,9},road_child1={'ec_driver',14,22,false},road_child2={'ec_driver',14,22,false},
d_wallet1={'ec_will',6,16},d_wallet2={'ec_pigeon',5,14},ring_fix1={'ec_film',5,12,false},st_kid1={'ec_school',12,20,false},st_kid2={'ec_boss',8,15,false},road_case1={'ec_violin',8,18,false},d_old1={'ec_books',3,10},d_strike1={'ec_union',6,14},d_invent2={'ec_method',7,15},g_land1={'ec_bench',5,14},
g_folder1={'ec_grid',5,10,false},d_dunce1={'ec_dunce',12,22,false},d_night1={'ec_born',16,24},d_case1={'ec_honest',6,14},sd_share1={'ec_fair',7,16},sd_share2={'ec_judge',7,16},sd_key1={'ec_key',5,12},sd_key2={'ec_keybad',5,12},sd_exam1={'ec_prof',9,17},sd_exam2={'ec_noexam',9,17},
}V.BACK=c7
function V.remember(W,az,p)local M=c7[W]if not M or#V.due>=24 then return false end
for K,h in ipairs(V.due)do if h.k==M[1]then return false end end
if V.sown[M[1]]then return false end
if M[4]~=nil then p=M[4]end
if not az or p==nil or M[4]~=nil then az,p=a.Foe.somebody(nil,p)end
local F=M[2]+s(M[3]-M[2]+1)-1
V.due[#V.due+1]={k=M[1],d=t()+F*365+s(300),y=a.year,n=az,f=p and true or false,j=M.job and 1 or nil}return true
end
local e_=u.choose
function u.choose(o)local h=u.q[1]local ab=e_(o)if ab and h then
h.i=o;V.remember(h.k..o,type(h.a.n)=='string'and h.a.n~=''and h.a.f~=nil and h.a.n or nil,h.a.f)
if a.Habit then a.Habit.scene(h,o)end
end
return ab
end
u.later('sd_share sd_key sd_exam ec_doctor ec_bank ec_pupil ec_drill ec_bridge ec_geranium ec_pot ec_driver ec_will ec_pigeon ec_film ec_school ec_boss ec_violin ec_books ec_union ec_method ec_bench ec_grid ec_dunce ec_born ec_honest ec_fair ec_judge ec_key ec_keybad ec_prof ec_noexam ec_theft ec_ledger',130,function()return V,ai,b,_,u,a,eX,s,bJ,fn,w,G,aA,fM,fT,A,aD,aL end)local eH={{'sd_share',20,45},{'sd_key',20,60},{'sd_exam',24,60}}local function au(j)local e=n.S(a.hero)if not j.alive or a.noEvents or not e or u.q[1]or(_.prisonDays or 0)>0 or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local v=a.Mayor and a.Mayor.camp
if v and V.voted~=v.day then
V.voted=v.day
local r=a.Street and a.Street.get and a.Street.get()local aa={}if(a.Mayor.took or 0)>0 then aa[#aa+1]='ec_ledger'end
if r and(r.rep or 0)>=6 or j.traits and j.traits.record then aa[#aa+1]='ec_theft'end
if aa[1]then local i,p=a.Foe.somebody();if u.push(aa[s(#aa)],{n=i,f=p,c=e})then return end end
end
for o,h in ipairs(V.due)do
if t()>=h.d then
if h.j and not a.Jobs.current then h.d=t()+180;h.w=(h.w or 0)+1;if h.w>12 then table.remove(V.due,o)end;return end
V.f=h.f
if u.push(h.k,{n=h.n,f=h.f,c=e,m=tostring(h.y)})then
table.remove(V.due,o);V.sown[h.k]=1;V.n=V.n+1
a.Past.add(u.say(u.defs[h.k].t,{})..b(false,': back came the year ')..h.y..b(false,'.'),true)end
return
end
end
if V.doc and t()>=(V.docDay or 0)then
V.docDay=t()+365
if j.health<85 or(j.illness or 0)>0 then j.illness=0;ai.heal(j,20);a.log(b(false,'Health'),V.doc..b(false,' called you in, examined and cured you. Free of charge.'))end
end
if t()>=V.next then
V.next=t()+260+s(300)local du,aa=ai.age(j),{}for K,k in ipairs(eH)do if not V.sown[k[1]]and du>=k[2]and du<=k[3]then aa[#aa+1]=k[1]end end
local g=aa[1]and aa[s(#aa)]if g then local i,p=a.Foe.somebody();if u.push(g,{n=i,f=p,c=e})then V.sown[g]=1 end end
end
end
c.reg('echo',{reset=function()V.due,V.next,V.sown,V.n,V.doc,V.docDay,V.voted={},80+s(200),{},0,nil,nil,nil end,week_end=au,extra=function()return{d=V.due,n=V.next,s=V.sown,k=V.n,o=V.doc,p=V.docDay,v=V.voted}end,setExtra=function(x)V.due,V.next,V.sown,V.n,V.doc,V.docDay,V.voted=x.d or{},x.n or t()+100,x.s or{},x.k or 0,x.o,x.p,x.v end,
})
end
do
local a=c.V
local G,w,A,H=c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local n,u,ai,a4=a.World,a.Scene,a.Hero,a.Jobs
local s=u.dice
local function E(J)return b(J[1],J[2])end
local function t()return a.elapsed or 0 end
local L={on={},seen={},no={},lines={}};a.Habit=L
local eK=3
local a6={newyear=3,thaw=3,labour=3,fires=3,fair=3,memory=3,kin_help=3,kin_parcel=3,job_boss=3,job_new=3,job_idea=3,job_feast=3,quarrel=3,peace=3,leak=2,mice=2,orchard=3,lodger=2,guests=3,k_letter=3,partner_day=3,hand_call=3,hand_thanks=3,trip_offer=2,trip_end=2,
wall=2,care_2=3,care_3=3,care_4=3,d_press=3,d_plan=3,d_hail=3,d_cow=3,d_case=3,d_mother=3,g_permit=3}for g=2,13 do a6['fc_'..g]=2 end
for K,g in ipairs(u.names())do if g:match('^q_')or g:match('^d_')then a6[g]=a6[g]or 2 end end
L.ROUTINE=a6
local eN={strike=1,epidemic=1,harvest=1,building=1,fair=1,flood=1,crisis=1,boom=1}local function W(h)return h.k=='trip_offer'and'trip_offer:'..h.a.k or h.k=='trip_end'and'trip_end:'..(h.a.g or 1)or h.k end
local function ar(k)L.lines[#L.lines+1]={t(),k};if#L.lines>8 then table.remove(L.lines,1)end end
local function bs(k)return(k:gsub(' · .*$',''))end
function L.did(g,o,aT,bd,gd)if L.off or L.no[g]or L.on[g]then return false end
local k=L.seen[g]if k and k[1]==o then k[2]=k[2]+1 else k={o,1};L.seen[g]=k end
if k[2]<(gd or eK)then return false end
L.on[g]={o,aT,bs(bd)};L.seen[g]=nil;a.dirty=true
return true
end
local dn={false,'From now on this settles itself, in one line of the weekly report. To cancel: Affairs, Habits.'}local function ea(h,o)return a6[h.k]and not(h.k=='hand_call'and o==1)and not(h.k:match('^care_')and o==#u.options(h))end
function L.scene(h,o)if L.busy or not ea(h,o)then return end
local f=u.options(h)[o]if L.did(W(h),o,u.say(u.defs[h.k].t,h.a),f and u.say(f[1],h.a)or'',a6[h.k])then h.r=h.r..'\n'..E(dn)end
end
function L.button(h,F)if L.off or not h.i or not ea(h,h.i)or L.on[W(h)]then return end
local g,k=W(h),u.options(h)[h.i]if not k then return end
a.btn(8,G(F,640),464,54,b(false,'Always decide this way, do not ask'),function()c.tx(function()L.no[g]=nil;L.on[g]={h.i,u.say(u.defs[h.k].t,h.a),bs(u.say(k[1],h.a))};L.seen[g]=nil;h.r=h.r..'\n'..E(dn);return true end)
end)end
function L.trip(...)return(c.F[7097]or c.cold(7097,function()return ai,a4,b,a,n,H,s,w,A end))(...)end
local as=u.push
local function f1(...)return(c.F[7098]or c.cold(7098,function()return L,u,a,ar end))(...)end
function u.push(g,l)local z=not L.off and a6[g]and L.on[W({k=g,a=l or{}})]if not z or L.busy then return as(g,l)end
local i=#u.q
if not as(g,l)then return false end
local h=u.q[i+1]if not h then return true end
if g=='trip_offer'and z[1]<=2 then local k=L.trip(h.a,z[1]==2);if k then table.remove(u.q,i+1);ar(k);a.log(b(false,'Business trip'),k)end
else table.remove(u.q,i+1);if not f1(h,z)then table.insert(u.q,i+1,h)end end
return true
end
local f3=a4.workShift
function a4.workShift(gb)local l,M=f3(gb)local ac=a4.pendingEvent
if ac then
ac.key='shift:'..(a4.lastEventIdx or 0)local z=not L.off and L.on[ac.key];local f=z and ac.opts[z[1]]if f then
local cK=a.err
if f[2]then f[2]()end
a4.pendingEvent=nil;a.err=cK;ar(ac.title..': '..a.lower(z[3]))end
end
return l,M
end
local fY=a.Week.resolveShiftChoice
function a.Week.resolveShiftChoice(bL)local ac=a4.pendingEvent
if ac and ac.key then for o,f in ipairs(ac.opts)do if f[2]==bL and bL then
if L.did(ac.key,o,ac.title,f[1]:gsub(' %(.*$',''))then ar(ac.title..b(false,': settles itself from now on'))end
end end end
return fY(bL)end
local f4=a.Events.spawn
function a.Events.spawn(aF,e)local ac=f4(aF,e)local z=not L.off and L.on['world:'..aF]
if z and a.Events.pending==ac and ac then
local g=a.Events.KINDS[aF];local f=g.o[z[1]];local cK=a.err
if f and f[2]and f[2](a.person,{cid=ac.cid or ac.seen or n.S(a.hero)or 1,left=ac.left})==false then f=g.o[#g.o];if f[2]then f=nil end;z={0,'',f and E(f[1])or''}elseif f then f={f[1]}end
if f and(not f[2]or f[2](a.person,{cid=ac.cid or ac.seen or n.S(a.hero)or 1,left=ac.left})~=false)then a.Events.pending=nil;ar(E(g.t)..': '..a.lower(z[3]))end
a.err=cK
end
return ac
end
function L.world(aF,o)if not eN[aF]then return end
local g=a.Events.KINDS[aF]
if L.did('world:'..aF,o,E(g.t),(E(g.o[o][1]):gsub(' %(.*$','')))then ar(E(g.t)..b(false,': settles itself from now on'))end
end
function L.friend(d8,o,bd)local k=b(false,'A friend asks')..': '..E(a.Social.ASKS[d8])
if L.did('friend:'..d8,o,k,(bd:gsub(' %(.*$',''):gsub(' %-%$.*$','')))then ar(k..b(false,': settles itself from now on'))end
end
function L.settleFriend()local q=a.Social.pendingReq;local z=not L.off and q and L.on['friend:'..q.tpl]
if not z then return false end
local az=q.name
if not a.Social.settle(z[1])then return false end
a.screen=a.screen=='friend_req'and'place'or a.screen
ar(az..', '..E(a.Social.ASKS[q.tpl])..': '..a.lower(z[3]));return true
end
function L.line()local k={}for K,x in ipairs(L.lines)do if t()-x[1]<=8 then k[#k+1]=x[2]end end
L.lines={}return k[1]and b(false,'As usual. ')..table.concat(k,'; ')..'.'or nil
end
local function ap()local aw={};for g,z in pairs(L.on)do aw[#aw+1]={g,z}end;table.sort(aw,function(l,M)return l[1]<M[1]end);return aw end
local function ao(...)return(c.F[7099]or c.cold(7099,function()return c,L,b,a,ap end))(...)end
c.reg('habit',{reset=function()L.on,L.seen,L.no,L.lines,L.busy,L.off={},{},{},{},nil,nil end,extra=function()return{o=L.on,s=L.seen,n=L.no,x=L.off and 1 or nil}end,setExtra=function(x)L.on,L.seen,L.no,L.lines=x.o or{},x.s or{},x.n or{},{};L.off=x.x==1 or nil end,
deal_cards=function(an)local i=#ap();if i>0 or L.off then an[#an+1]={L.off and b(false,'Habits are off')or b(false,'Habits: settled for you · ')..i,a.go('habits')}end end,screens={habits=ao},})
end
do
local a=c.V
local Q,G,w,A,H=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local n,_,u,ah,ai,aE=a.World,a.EduLaw,a.Scene,a.Politics,a.Hero,a.Know
local s=u.dice
local function E(J)return b(J[1],J[2])end
local function t()return a.elapsed or 0 end
local y={past={}};a.Dream=y
local function r()return y.s end
function y.on()local k=y.s;return k and not k.st and k or nil end
local function aG(j)local M=0;for K,J in pairs(j.crafts or{})do M=w(M,J)end;return M end
local function fN()local i=0;for K,v in ipairs(aE.contacts)do if(v.trust or 0)>=35 then i=i+1 end end;return i end
function y.towns()local i=0;for K,D in ipairs(n.Cities())do if not D.ghost then i=i+1 end end;return i end
local ej={fund=function(k,i)return b(false,'Saved for the dream'),k.fund,i,true end,fame=function(k,i)return b(false,'Fame in ')..n.title(n.Cities()[k.home]),w(0,ah.getFame(k.home)),i end,
pals=function(K,i)return b(false,'Contacts with trust 35+'),fN(),i end,craft=function(K,i)return b(false,'Your best craft'),aG(a.person),i end,fight=function(K,i)return b(false,'Fighting skill'),ai.craftLevel(a.person,24),i end,
wins=function(K,i)return b(false,'Wins in the ring'),a.Ring.get().w,i end,seen=function(K,i)return b(false,'Settlements seen'),#aE.visitedCityIds(),G(i,w(2,Q(y.towns()*i/18)))end,here=function(k)return b(false,'Be in ')..n.title(n.Cities()[k.c]),n.S(a.hero)==k.c and 1 or 0,1 end,
home=function(k)return b(false,'Be in ')..n.title(n.Cities()[k.home]),n.S(a.hero)==k.home and 1 or 0,1 end,fit=function(K,i)return b(false,'Health'),A(a.person.health),i end,days=function(k,i)return b(false,'Days gone by'),G(i,t()-k.since),i end,
}local bZ={{id='th',t={false,'A theatre of my own'},x={false,'Two hundred seats, a red curtain and a town that is no longer bored. It takes money, people and a name.'},cost=2500,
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
{{false,'Shade'},{false,'People walk in the forest and call it "ours". At the edge stands a peg with a plot number.'},{{'fame',15},{'days',900},{'fund',50}}}}},}y.LIST=bZ
local function aH(k)k=k or r();return k and bZ[k.k]end
function y.title(k)local I=aH(k);return I and E(I.t)end
function y.conds()local k,aw,ak=y.on(),{},true
if not k then return aw,false end
for K,v in ipairs(aH(k).ch[k.ch][3])do local aJ,l,M,ag=ej[v[1]](k,v[2]);aw[#aw+1]={aJ,l,M,ag};if l<M then ak=false end end
return aw,ak
end
local function fm(j,h,l)local k=r();local aw=''if h.fund then k.fund=w(0,k.fund+h.fund);aw=aw..(h.fund>0 and'+'or'-')..a.dollars(math.abs(h.fund))..b(false,' in the dream fund. ')end
if h.cut then k.cut=h.cut end
local q={};for g,J in pairs(h)do if g~='fund'and g~='cut'then q[g]=J end end
return aw..u.fx(j,q,l)end
local dY
local function d9(W,D,x,cZ)local f={}for o,m in ipairs(cZ)do
local q=m[2]f[o]={m[1],function(j,l)local k=r();if not k then return''end
local ab=q[1]==0 or s(100)<=H(q[2]+(j.stats[q[1]]or 5)*6,8,92)k.q=H(k.q+(ab and q[3]or q[4]),0,100)
local f_=u.say((ab or not m[4])and m[3]or m[4],l)local h=ab and q[5]or q[6]return f_..(h and' '..fm(j,h,l)or'')..' '..dY()end}end
u.add({[W]={must=true,t=D,x=x,o=f}})end
u.later('dr_th1:? dr_th2:? dr_th3:? dr_th4:? dr_br1:? dr_br2:? dr_br3:? dr_br4:? dr_ch1:? dr_ch2:? dr_ch3:? dr_ch4:? dr_ho1:? dr_ho2:?',201,function()return d9 end)
u.later('dr_ho3:? dr_ho4:? dr_ex1:? dr_ex2:? dr_ex3:? dr_ex4:? dr_fo1:? dr_fo2:? dr_fo3:? dr_fo4:?',202,function()return d9 end)local dc={
th={{false,'The theatre went under in a season. The building is a salt store now. But the watchman recites monologues in the evenings, and the acoustics are good.'},{false,'The theatre plays on Saturdays. The house is half full, always with the same people, and they know all the parts.'},{false,'There were seven curtain calls. At the eighth the audience climbed onto the stage. The theatre took your name before you could refuse.'}},
br={{false,'Your brother listened, gave the photograph back and shut the gate. A year later a card came with no words, only a wooden horse.'},{false,'You write to each other once a month. You are learning to be family slowly, like a foreign language.'},{false,'He said, "You missed the train," and you both laughed, and then you did not. Now there are not enough chairs at holidays.'}},
ch={{false,'The belt stayed in its case. You took from the ring a broken nose and the habit of rising at six.'},{false,'The judges argued for an hour and called it a draw. You held the belt; it is heavier than it looks.'},{false,'The belt is yours. Your photograph is in that very window now, and a boy stands before it.'}},
ho={{false,'The turret came down in the first autumn. You live in what is left, and the key fits nothing.'},{false,'The house stands. You live in two rooms in winter and in all of them in summer, and the pigeons pay in music.'},{false,'A lamp burns in the turret window, and old people greet the house. The key fits the door again: you had the lock made for it.'}},
ex={{false,'The mountain was named, not by you and not for you: you fell short, and the next one got there in your footsteps.'},{false,'A brook with your name appeared on the map. It is small, but it flows into a real river.'},{false,'On the new maps the mountain bears your name. Schoolchildren misspell it, and that is what fame is.'}},
fo={{false,'The warehouse was built. One tree was left at the gate, and the lorries go round it without knowing why.'},{false,'It is a small forest, ten minutes to walk through. Everybody takes an hour.'},{false,'The forest was put on the map. There is a bench at its edge with no inscription: everybody knows whose it is.'}},
}local da={{false,'Not as it was dreamed'},{false,'Almost as it was dreamed'},{false,'The dream came true'}}for aC,h in pairs(dc)do for ad=1,3 do
u.add({['dr_'..aC..'_'..ad]={must=true,quiet=true,t=da[ad],x=h[ad],o=ad==1 and{
{{false,'It was worth trying all the same'},{stress=-10,mood=4},{false,'You said it aloud, and it began to sound true.'}},{{false,'Dream of nothing more'},{mood=-15,stress=-15},{false,'That night you dreamed that it was not so.'}}}or{
{{false,'Celebrate with everybody'},{mood=20,stress=-20,trust=8,satiety=20},{false,'They left towards morning. You stayed and looked for a long time.'}},{{false,'Be alone with it'},{mood=14,stress=-30},{false,'Quiet. So that is how it sounds.'}}}}})
end end
function y.another()if y.s and y.s.st and t()-(y.s.end_ or 0)>=365 then y.past[#y.past+1]={y.s.k,y.s.st};y.s=nil;return true end end
local function dH(...)return(c.F[7100]or c.cold(7100,function()return y,aE,b,ah,r,u,a,aH,t end))(...)end
function dY()local k=r()local fL=k.need or 0
k.fund=w(0,k.fund-fL);k.need=nil
if k.ch>=4 then dH();return b(false,'The last chapter is closed.')end
k.ch,k.pr,k.rest,k.since=k.ch+1,0,t()+(aH(k).last and 200+s(250)or 450+s(600)),t()
if aH(k).id=='br'then k.c=y.far(k.c)end
return b(false,'The chapter is closed. Next: "')..E(aH(k).ch[k.ch][1])..b(false,'".')end
function y.far(cO)local ap,f9={},n.Cities()[cO]for e,D in ipairs(n.Cities())do if e~=cO and not D.ghost and D.country==f9.country then ap[#ap+1]=e end end
return ap[1]and ap[s(#ap)]or cO
end
function y.start(g)local bv=n.S(a.hero)or a.person.home
local i,p=a.Foe.somebody(nil,(g~=2)and s(2)==1);if g==2 then i=i:match('^%S+')end
y.s={k=g,ch=1,pr=0,fund=0,q=50,n=i,f=p and true or false,home=bv,c=bv,since=t(),rest=0,did=-99}
if g==2 then y.s.c=y.far(bv)end
y.say=nil
a.Past.add(b(false,'A dream was born: ')..y.title()..'.',true)a.log(b(false,'The dream'),y.title()..'.')end
function y.work(...)return(c.F[7101]or c.cold(7101,function()return c,y,b,a,aH,s,w,G,t end))(...)end
function y.odds()local I=aH();return H(28+(a.person.stats[I.b[2]]or 5)*6,10,90)end
function y.save(i)local k,j=y.on(),a.person
i=G(i,j.cash);if not k or i<=0 then return false end
return c.tx(function()j.cash=j.cash-i;k.fund=k.fund+i;return true end)
end
function y.drop()local k,j=y.on(),a.person;if not k then return end
c.tx(function()j.cash=j.cash+k.fund;k.fund=0;j.mood=w(0,(j.mood or 60)-10);a.Past.add(b(false,'A dream was given up: ')..y.title()..'.',true);y.s=nil;y.free=t()+365;return true end)
a.screen='deals'end
u.later('dr_ask dr_dust:must',203,function()return y,b,u,a,w,G,t end)local function au(j)local k=y.on()
if not j.alive then return end
if y.s and(y.s.st or 0)>1 then j.stress=w(0,(j.stress or 0)-(y.s.st==3 and 3 or 1))end
if(_.prisonDays or 0)>0 then return end
if not k then
if not y.s and not y.asked and not a.noEvents and ai.age(j)>=17 and t()>=60 and not u.q[1]and n.S(a.hero)then y.asked=1;u.push('dr_ask',{})end
return
end
if k.auto and j.energy>=40 then y.work(1,true)end
if u.q[1]or not n.S(a.hero)or a.Trip and a.Trip.away()or a.Army and a.Army.f then return end
local dS=aH(k).last
if dS and ai.age(j)>dS then k.q=w(0,k.q-40);k.ch=4;a.log(b(false,'The dream'),b(false,'The time has passed.'));dH();return end
if t()-k.since>1825+(k.ch==1 and 365 or 0)then u.push('dr_dust',{m=y.title()});return end
if k.pr>=100 and t()>=k.rest then y.ripe()end
end
function y.ripe()local k=y.on();if not k or k.pr<100 then return false end
local K,ak=y.conds();if not ak then return false end
local i=0;for K,v in ipairs(aH(k).ch[k.ch][3])do if v[1]=='fund'then i=v[2]end end
k.need=i
return u.push('dr_'..aH(k).id..k.ch,{n=k.n,f=k.f,c=aH(k).id=='br'and k.c or k.home})end
function y.heir()if y.s and(y.s.st or y.s.k==2)then y.s=nil;y.asked=nil end;y.past,y.free={},nil;if y.s then y.s.did=-99;y.s.since=t()end end
local function aZ(...)return(c.F[7102]or c.cold(7102,function()return c,y,bZ,ai,b,E,a,t end))(...)end
local function ao(...)return(c.F[8001]or c.cold(8001,function()return c,y,da,dc,b,u,E,a,n,aH,Q,w,t,aZ end))(...)end
c.reg('dream',{reset=function()y.s,y.asked,y.free,y.say,y.past=nil,nil,nil,nil,{}end,week_end=au,extra=function()return{s=y.s,a=y.asked,f=y.free,p=y.past}end,setExtra=function(x)y.s,y.asked,y.free,y.past,y.say=x.s,x.a,x.f,x.p or{},nil end,
deal_cards=function(an)local k=y.s
table.insert(an,G(#an+1,3),{k and b(false,'Dream: ')..y.title()..(k.st and''or b(false,' · chapter ')..k.ch)or b(false,'The big dream: choose'),function()y.say=nil;a.screen='dream'end})end,
screens={dream=ao},})local a3=a.Story.epitaphLine
function a.Story.epitaphLine(...)return(c.F[8002]or c.cold(8002,function()return y,bZ,b,E,a3 end))(...)end
end
do
local a=c.V
local Q,G,w,A,H=c.math.fl,c.math.min,c.math.max,c.math.round,c.math.clamp
local b=a.L
local n,_,u,ah,aE,av=a.World,a.EduLaw,a.Scene,a.Politics,a.Know,a.Biz
local s=u.dice
local function E(J)return b(J[1],J[2])end
local function t()return a.elapsed or 0 end
local d={r={}};a.Rival=d
local b5={{false,'keeps a promise'},{false,'a sly mind'},{false,'loves money'},{false,'looks for a fight'}}d.TEMPER=b5
function d.firm(aC)for K,p in ipairs(av.firms)do if p.id==aC then return p end end end
function d.of(p)return p and d.r[p.id]end
function d.turn(p)return w(120,av.weekNeed(p)*(p.sellPrice or 8))end
local function Z(i)local k=i>=10000 and 500 or i>=1000 and 50 or i>=100 and 10 or 5;return w(5,A(i/k)*k)end
local function fS(p)return w(0,p.cash)+w(0,a.person.cash)end
local function aA(p,i)if fS(p)<i then a.err=b(false,'Not enough money: ')..a.dollars(i);return true end end
local function fj(p)return p and not p.illegal and(p.cond or 0)>0 and not p.conserved end
local function bV(o)return a.person.stats[o]or 5 end
local function aL(o,a7)return s(100)<=H(a7+bV(o)*6,8,92)end
local function aD(q,i)q.sh=H(q.sh+i,5,95);return b(false,' Your share ')..(i>0 and'+'or'')..i..'%.'end
local function c4(q,i)q.s=H(q.s+i,5,95)end
local function co(q)return q.s>=75 and b(false,'rich and calm')or q.s>=50 and b(false,'stands firm')or q.s>=28 and b(false,'counts every coin')or b(false,'barely holds on')end
d.word=co
function d.make(p,ce)local h=a.Foe.e
local q
if h and h.p=='trade'and not h.st and not h.riv then
h.riv=p.id;q={n=h.n,f=h.f,t=4,s=60+s(15),foe=true}else local i,aR=a.Foe.somebody(nil,s(2)==1);q={n=i,f=aR and true or false,t=s(4),s=H(26+s(30)+(ce or 0)*8,20,85)}end
q.sh,q.l,q.d,q.old=50,t(),-99,ce or 0
d.r[p.id]=q
return q
end
function d.mult(p)local q=d.r[p.id]if not q then return 1,1 end
if q.m=='gone'then return 1,1.06 end
local x=q.sh
local e2=G(1.1,0.36+0.0106*x)local bQ=0.71+0.0033*x
if q.m=='war'then bQ=bQ*0.88 elseif q.m=='pact'then bQ=bQ*1.1 end
local g=p.fmt==1 and 0.5 or p.fmt==5 and 0.85 or 1
return 1-(1-e2)*g,1-(1-bQ)*g
end
function d.pull(p,q)local l=44+(54-q.s)*0.6+((p.cond or 5)-8)*3+(p.hasManager and({0,5,10})[p.mgrTier or 1]or 4)+(p.priceMode==1 and 14 or p.priceMode==3 and-14 or 0)if q.m=='war'then l=l+(q.mine and 20 or-14)end
if q.bw and q.bw>0 then l=l+(q.b or 0)end
return H(l,5,95)end
local function aY(p)return{n=d.r[p.id].n,f=d.r[p.id].f,c=p.cid,id=p.id,m=p.name}end
local function eU(l)local p=d.firm(l.id);return p,p and d.r[p.id]end
local function dI(p,q,gk)q.m,q.u='gone',t()+gk*7;q.sh=80;local h=a.Foe.e;if q.foe and h and not h.st then h.h=G(100,h.h+15);h.riv=nil end end
local function d_(W,D,x,cZ,fC)local f={}for o,m in ipairs(cZ)do f[o]={m[1],function(j,l)local p,q=eU(l);if not p or not q then return b(false,'That business is no more.')end;local k=m[2](p,q,j,l);if k==false then return false end;return u.say(k,l)end}end
u.add({[W]={quiet=true,must=fC,t=D,x=x,o=f}})end
local function r(bh,ba)return{bh,ba}end
local function d0(J,d5)return{J[1]..d5,J[2]..d5}end
u.later('rv_new:? rv_price:? rv_poach:? rv_pact:? rv_order:? rv_dirt:? rv_buy:? rv_fire:?',204,function()return av,aE,b,_,d,ah,r,a,H,s,w,aA,t,d_,d0,aD,bV,c4,Z,aL end)
u.later('rv_fall:? rv_back:?',205,function()return av,d,ah,r,a,s,dI,w,aA,t,d_,d0,A,aD,Z end)
local function fV(...)return(c.F[8003]or c.cold(8003,function()return s,t end))(...)end
local function ar(p,bh,ba)a.log(b(false,'The rival'),p.name..': '..u.say({bh,ba},aY(p)))end
local function au(j,af)if not j.alive then return end
local bz=d.last and t()-d.last<28
for aC in pairs(d.r)do local p=d.firm(aC);if not p or(p.cond or 0)<=0 then if d.r[aC].foe and a.Foe.e then a.Foe.e.riv=nil end;d.r[aC]=nil end end
for K,p in ipairs(av.firms)do if fj(p)then
local q=d.r[p.id]p.age=(p.age or 0)+1
if not q then
if p.age>=8 then d.make(p);if not bz and not u.q[1]and u.push('rv_new',aY(p))then d.last=t();bz=true end end
elseif q.m=='gone'then
if t()>=q.u then local i=(q.old or 0)+1;q=d.make(p,i);if not bz and not u.q[1]and u.push('rv_new',aY(p))then d.last=t();bz=true end end
else
if q.bw then q.bw=q.bw-1;if q.bw<=0 then q.b,q.bw=nil,nil end end
local bX=d.pull(p,q)q.sh=H(q.sh+H((bX-q.sh)*0.12,-4,4)+s(5)-3,5,95)q.s=H(q.s+(50-q.sh)*0.012+(q.m=='war'and-0.9 or 0)+(q.s<45 and 0.3 or q.s<64 and 0.16 or q.s>78 and-0.12 or 0),5,95)
if q.m=='war'and t()>=q.u then q.m,q.mine=nil,nil;ar(p,'война цен кончилась. Оба выдохнули и посчитали убытки.','the price war is over. Both sides breathed out and counted their losses.')end
if q.m=='pact'then
if s(1000)<=11 then q.m=nil;q.sh=H(q.sh-4,5,95);_.openCase(p.cid,b(false,'Price fixing'),Z(d.turn(p)*0.9),10,3);ar(p,'о сговоре узнали. Кот молчал, заговорил бухгалтер.','the pact came out. The cat kept quiet; the bookkeeper did not.')
elseif q.t==2 and s(100)<=2 then q.m=nil;q.sh=H(q.sh-12,5,95);ar(p,'{n} тайком {сбросил|сбросила} цену. Вот и весь сговор.','{n} quietly cut the price. So much for the pact.')elseif t()>=q.u then q.m=nil;ar(p,'срок уговора вышел, цены снова у каждого свои.','the agreement has run out; each sets his own prices again.')end
end
if not bz and not u.q[1]and t()-(q.l or 0)>(q.s<=12 and 14 or 84)and s(5)==1 then
local g=fV(p,q)if g then local l=aY(p);if g=='rv_buy'then l.sum=Z(d.value(p)*(0.8+q.s/200));l.m=a.dollars(l.sum)end
if u.push(g,l)then q.l,q.last,d.last=t(),g,t();bz=true end end
end
end
end end
end
function d.value(p)local I=av.FORMATS[p.fmt];return I[4]*(p.cond or 5)/10*(0.6+0.2*(p.level or 1))+(p.stock or 0)*(p.unitCost or 0)end
d.DO={{{false,'Advertise all over town'},function(p)return Z(d.turn(p)*0.2)end,function()return 100 end,
function(p,q)q.b,q.bw=10,10;return r('На каждом столбе ваше имя. Столбы довольны.','Your name is on every post. The posts are pleased.'),aD(q,7)end},{{false,'A price war, 8 weeks'},function()return 0 end,function()return 100 end,
function(p,q)q.m,q.u,q.mine='war',t()+56,true;return r('Вы уронили цены. Прибыли почти не будет, но и {n} теряет каждый день.','You dropped your prices. There will be hardly any profit, but {n} bleeds every day too.'),''end,function(q)return q.m~='war'end},
{{false,'Poach the foreman'},function(p)return Z(d.turn(p)*0.3)end,function()return H(20+bV(5)*6,8,90)end,function(p,q)c4(q,-13);q.b,q.bw=8,16;return r('Мастер перешёл улицу со своим молотком. {n} {смотрел|смотрела} из окна.','The foreman crossed the street with his hammer. {n} watched from the window.'),aD(q,6)end,
function(p,q)return r('Мастер взял задаток и купил на него велосипед. Ездит мимо вас на работу, туда.','The foreman took the advance and bought a bicycle. He rides past you to work, over there.'),''end},{{false,'Start a rumour'},function()return 0 end,function()return H(16+bV(4)*6,8,88)end,
function(p,q)c4(q,-8);q.k=(q.k or 0)-1;return r('К вечеру город знал, что у {g} в муке мыши. К утру мыши носили фамилию {g}.','By evening the town knew there were mice in the flour opposite. By morning the mice had {n}\'s surname.'),aD(q,8)end,
function(p,q)ah.addFame(p.cid,-5);q.k=(q.k or 0)-1;return r('Слух обошёл город и вернулся с вашим именем. Мыши теперь у вас.','The rumour went round the town and came back with your name on it. The mice are yours now.'),aD(q,-7)end},{{false,'Offer one price for both'},function()return 0 end,function(p,q)return H(18+bV(5)*5+(q.k or 0)*8+(q.t==3 and 18 or q.t==4 and-20 or 0),4,92)end,
function(p,q)q.m,q.u,q.mine='pact',t()+364,nil;return r('{n} {закрыл|закрыла} ставни и {пожал|пожала} вам руку. Год вы берёте дороже. Если узнают, будет суд.','{n} closed the shutters and shook your hand. For a year you charge more. If it comes out, there will be a trial.'),''end,
function(p,q)return r('«Я подумаю», {сказал|сказала} {n} и {подумал|подумала} вслух, при покупателях.','"I will think about it," said {n}, and thought aloud, in front of the customers.'),aD(q,-2)end,function(q)return not q.m end},}function d.act(...)return(c.F[8004]or c.cold(8004,function()return c,av,b,d,u,E,a,s,aA,t,aY end))(...)end
function d.ask(p)local q=d.of(p);return d.turn(p)*(2.5+q.s/10)*({1,1.25,0.95,1.2})[q.t]*w(0.7,1-0.06*(q.k or 0))end
function d.bid(...)return(c.F[8005]or c.cold(8005,function()return c,av,b,d,ah,r,u,a,s,dI,aA,t,aY end))(...)end
local function ao(...)return(c.F[8006]or c.cold(8006,function()return av,b,d,E,b5,a,H,Q,w,t,A,Z,co end))(...)end
function d.show()d.say,d.sum=nil,nil;a.screen='rival'end
function d.button(p)local q=d.of(p);if p.illegal then return b(false,'No rivals')end
return q and q.m~='gone'and b(false,'The rival across the street: your share ')..A(q.sh)..'%'or b(false,'No rivals yet')end
c.reg('rival',{reset=function()d.r,d.last,d.say,d.sum={},nil,nil,nil end,week_end=au,
extra=function()local f={};for aC,q in pairs(d.r)do q.id=aC;f[#f+1]=q end;table.sort(f,function(l,M)return l.id<M.id end);return{r=f,l=d.last}end,setExtra=function(x)d.r={};for K,q in ipairs(x.r or{})do d.r[q.id]=q end;d.last,d.say,d.sum=x.l,nil,nil end,screens={rival=ao}})
end

end