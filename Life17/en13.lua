local z=L17
do
local b=z.V
local ae,Z,H,S,ad=z.math.fl,z.math.min,z.math.max,z.math.round,z.math.clamp
local d,dm=b.L,b.roll
local Y,az,bb,cM,k,cN,af=b.World,b.Hero,b.House,b.Home,b.Pen,b.Iso,b.Odds
local v,aT=b.Street,b.EduLaw
local aH,r=v.kit,b.Scene.dice
local function E(u)return d(u[1],u[2])end
local function a1()return b.elapsed or 0 end
local bu={{{false,'A cottage on the outskirts'},{4,3},{{2,1},{3},{2,2},{4},{1,1,1}},{'kitchen','living','work','empty'},{'nursery','empty','living'}},
{{false,'A flat above a shop'},{6,5},{{3,2},{3,3},{4},{5},{2,2,1}},{'shop','kitchen','empty','living'},{'living','books','nursery','kitchen'}},{{false,'The doctor\'s house'},{4},{{3,3},{4,2},{4,3},{3,2,1}},{'office','kitchen','living','bath','garage'},{'books','office','nursery','living'}},
{{false,'The factory owner\'s mansion'},{7},{{4,4},{4,3,2},{5,4},{3,3,3},{5,3,1}},{'living','kitchen','garage','bath','gym','office'},{'office','books','living','nursery','gym','bed'}},}v.DWELL=bu
local b6={hall={3,{false,'an umbrella and change in a coat'},{false,'gloves, both for one hand'}},
kitchen={8,{false,'silver spoons, one bent'},{false,'a jar of grain with notes in it'}},living={12,{false,'a mantel clock'},{false,'a portrait in a frame: the frame is good'}},
bed={24,{false,'a box of rings'},{false,'a watch on the night table, next to an ear'}},books={14,{false,'an old atlas with gilt edges'},{false,'money between the pages, at the word "honesty"'}},
office={30,{false,'an envelope under the bills'},{false,'a signet ring and a wad of bonds'}},nursery={3,{false,'a piggy bank. You felt awkward'},{false,'a plush hare with a coin sewn in'}},
work={10,{false,'a set of chisels in velvet'},{false,'a micrometer, dear and exact'}},shop={18,{false,'the takings in a tea tin'},{false,'a box of the best gloves'}},
gym={6,{false,'a cup for the second place'},{false,'signed boxing gloves'}},bath={4,{false,'a bottle of scent, nearly full'},{false,'a silver soap dish'}},
garage={11,{false,'tools and a can of petrol'},{false,'a headlamp in its box, new'}},empty={9,{false,'a box of old letters, coins beneath'},{false,'a painting with its face to the wall'}},
}local function cy(c)return c=='hall'and d(false,'Hall')or cM.roomName(c)end
function v.plan(c,_,p)local L,dn,m=bu[c],611+ae(a1()/7)*4+p,0
local function an(ah)m=m+1;return dm(_*53+c*7+m,dn,ah)end
local bH,ai=L[2][an(#L[2])],L[3][an(#L[3])]
if bH==5 then ai={3+an(2)}end
local l,ao={},{}local function bk(j)local at=j==1 and L[4]or L[5]for C=1,12 do local o=at[an(#at)];if(not ao[o]or o=='empty'and an(3)==1)and not(o=='garage'and b.year<1905)and not(bH==5 and(o=='garage'or o=='bath'or o=='shop'))then ao[o]=true;return o end end
for C,o in ipairs(at)do if not ao[o]and not(o=='garage'and b.year<1905)then ao[o]=true;return o end end
return'empty'end
for j,a in ipairs(ai)do l[j]={};for q=1,a do l[j][q]='empty'end end
local dq=ai[1]>(ai[2]or 0)and 1 or an(2)local bM=dq==1 and 1 or ai[1];l[1][bM]='hall'
local aD=#ai==1 and 1 or#ai==2 and 2 or 1+an(2)local cX=aD==1 and(bM==1 and ai[1]or 1)or an(ai[aD]);l[aD][cX]='bed';ao.bed=c<4
local cu=c==2 and bH~=5 and{'shop','kitchen'}or{'kitchen','living'}for j,ay in ipairs(l)do for q,o in ipairs(ay)do if o=='empty'then
local ah=cu[1];if ah and(j==1 or#ai==1)and not ao[ah]then l[j][q]=ah;ao[ah]=true;table.remove(cu,1)else l[j][q]=bk(j)end
end end end
local bo={}for j=1,#ai-1 do local a=an(ai[j+1]);bo[j]={a};if ai[j+1]>=3 and c>=3 then bo[j][2]=(a+1+an(ai[j+1]-2)-1)%ai[j+1]+1;if bo[j][2]==a then bo[j][2]=nil end end end
local al={};if b.year>=1905 and an(3)>1 then al.power=1 end;if an(2)==1 then al.garden=1 end
return{tp=bH,r=l,st=bo,door=bM,up=al,cond=3+an(3)+c,rentRate=an(90),dog=c>=2 and an(5-c)==1 or nil,n=p}end
local function bB(l)local p=0;for C,ay in ipairs(l)do p=p+#ay end;return p end
local function aS(g,q)for j,ay in ipairs(g.b.r)do if q<=#ay then return j,q end;q=q-#ay end end
local function bX(g,j,a)local p=a;for c=1,j-1 do p=p+#g.b.r[c]end;return p end
function v.near(g,q)local j,a=aS(g,q);local T,ay={},g.b.r[j]if a>1 then T[#T+1]=q-1 end;if a<#ay then T[#T+1]=q+1 end
for C,e in ipairs(g.b.st[j]or{})do if e==a then T[#T+1]=bX(g,j+1,a)end end
for C,e in ipairs(g.b.st[j-1]or{})do if e==a then T[#T+1]=bX(g,j-1,a)end end
return T
end
local function a8(g,n,t)for C,c in ipairs(v.near(g,n))do if c==t then return true end end end
function v.onward(n,t,g)g=g or v.get().h
if n==t then return n end
local bi,m={[n]=n},{n}for C,l in ipairs(m)do for C,c in ipairs(v.near(g,l))do if not bi[c]then bi[c]=l;m[#m+1]=c end end end
if not bi[t]then return n end
while bi[t]~=n do t=bi[t]end
return t
end
local function bN(g,q)local j,a=aS(g,q);return g.b.r[j][a]end
b.Rules.add('burgle',{false,'A stranger\'s house'},{false,'Go through the rooms, take what is dear and leave by the hall before dawn.'},{false,'Tap a neighbouring room to go there: doors join the rooms and stairs join the floors. A quiet search takes two moves, a quick one takes one but is three times as loud. Keep still and the noise settles. The best things are in the bedroom and the office, and the owner sleeps in the bedroom.'},
{false,'Noise wakes the owner, who walks towards the sound with a lamp. If you meet you must run, hide or fight. From the ground floor you may also leave by a window, but it is heard. At dawn the whole house wakes.'})
function v.scout(c)local _=Y.S(b.hero)if not _ or c>Y.Cities()[_].class+1 then b.err=d(false,'There are no such houses here.');return false end
v.look=c;b.screen='houses';return true
end
function v.burgle(c,p)local _,f,aA=Y.S(b.hero),b.person,v.get()
if not _ or c>Y.Cities()[_].class+1 then b.err=d(false,'There are no such houses here.');return false end
if aA.h and not aA.h.over then b.screen='burgle';return false end
if not aH.can(20,150)then return false end
return z.tx(function()aA=v.get();aA.last=a1();aA.jobs=aA.jobs+1;f.energy=f.energy-20
return b.Hands.gig('lock',{id='burgle',c=_,k=c,n=p or 1,lv=c>=3 and 2 or 1,dark=1,back='street'})end)end
local function c4()local _,c=Y.S(b.hero),v.look or 1
local D=_ and Y.Cities()[_]if not D or D.ghost then b.screen='map';return end
b.header(E(bu[c][1]),d(false,'choose a house · a job of 2.5 h'))
local h=72
for p=1,3 do
local t=v.plan(c,_,p);local cG=b.Market.HOMES[t.tp][4]b.card(8,h,464,162,function()v.burgle(c,p)end)local ai={};for j,ay in ipairs(t.r)do ai[j]=#ay end
bb.facade(30,h+128,ai,cG)b.bold(150,h+12,E(({{false,'Opposite the pharmacy'},{false,'Round the corner'},{false,'At the end of the street'}})[p]),310,21)
b.text(150,h+44,d(false,'rooms ')..bB(t.r)..d(false,' · floors ')..#t.r..(cG and''or d(false,' · neighbours')),310,17)local i=t.dog and d(false,'There is a bowl marked "Count" in the yard. A large bowl.')or E(({
t.up.power and{false,'Lights go out early. There is a new grating on the office window.'}or{false,'One candle in the evening. They are saving, or hiding.'},
{false,'The postman says the owner is hard of hearing. He says so to everyone.'},t.up.garden and{false,'The garden is wild, but it reaches the windows.'}or{false,'The door says "Beware of repairs". It has said so for years.'}})[p])
b.wrapAt(i,150,h+72,312,22,3)h=h+169
end
b.text(16,h+4,d(false,'The houses change every week.'),448,17)b.btn(8,614,464,60,d(false,'Change your mind'),b.go('street'))end
function v.enter(c,_,K,p)return z.tx(function()
local t=v.plan(c,_,p or 1)local g={k=c,c=_,b=t,at=t.door,up=0,noise=0,wake=52-c*5+(K or 1)*7,left=8+S(bB(t.r)*1.75),got=0,n=0,seen={}}for q=1,bB(t.r)do if bN(g,q)=='bed'and not g.bed then g.bed=q end end
g.own,g.goal=g.bed,g.bed
if t.dog then repeat g.dog=r(bB(t.r))until g.dog~=g.at and g.dog~=g.bed end
g.note=d(false,'The lock gave way. You are in the hall. A clock ticks and somebody breathes.')v.get().h=g;b.screen='burgle';return true
end)end
local function aV(g,aL)local f=b.person
g.over=true;aH.warm(g.c,aL and 14 or 7);aH.take(f,g.got)if g.got>0 then aH.name(aL and 1 or 3)end
g.case=aH.caught(g.c,d(false,'Burglary'),40+g.got,12+g.k*4,aL and 35 or-12)b.log(d(false,'Night'),d(false,'A stranger\'s house. Taken: ')..b.dollars(g.got)..'.')
end
local function aG(g,aR)g.left,g.n=g.left-1,g.n+1
if aR>0 then g.noise=Z(100,g.noise+aR)else g.noise=H(0,g.noise-14)end
if g.up<2 then
if g.noise>=g.wake then g.up=2;g.calm=0;g.goal=g.at;g.say=d(false,'A light came on. The owner is coming to the sound.')
else g.up=g.noise>=g.wake*0.6 and 1 or 0 end
else
if aR>=6 then g.goal=g.at;g.calm=0 end
if g.own~=g.goal then g.own=v.onward(g.own,g.goal,g)else g.calm=(g.calm or 0)+1;if g.calm>=2 then g.goal=g.bed;if g.own==g.bed then g.up=0;g.noise=Z(g.noise,12);g.say=d(false,'The owner went back to bed. The springs sighed and all was quiet.')end end end
end
if g.up==2 and g.own==g.at then g.met=true;g.say=d(false,'The door opened and the lamp lit you both.')elseif g.left<=0 then g.met=true;g.own=g.at;g.up=2;g.say=d(false,'It is dawn. The owner came out to make coffee, and here you are.')end
end
local function cw()return S(af.s(3)*0.8+az.craftLevel(b.person,24)/16+(af.has('soft')and 4 or 0))end
local function bd(g)return not g or g.over or g.met end
function v.step(q)local g=v.get().h
if bd(g)or not a8(g,g.at,q)then return false end
return z.tx(function()
local j,y=aS(g,g.at),aS(g,q)local aR=H(2,9+r(5)-cw()+(j~=y and 4 or 0))g.note,g.say=(j~=y and d(false,'The third stair creaked. You are here: ')or d(false,'You moved to: '))..b.lower(cy(bN(g,q)))..'.',nil;g.at=q
if g.dog==q then
g.dog=nil;local f=b.person
if(f.rations or 0)>0 then f.rations=f.rations-1;g.note=d(false,'Two eyes opened in the dark. Count took your food and turned away.')else aR=aR+22;g.note=d(false,'Two eyes opened in the dark. Count barked. You had no food for him.')end
end
aG(g,aR);return true
end)end
function v.search(bC)local g=v.get().h
if bd(g)then return false end
if g.seen[g.at]then b.err=d(false,'You have searched this room.');return false end
return z.tx(function()local q=g.at;local m=b6[bN(g,q)]or b6.empty;g.seen[q]=true;g.say=nil
local u=H(1,S(m[1]*(0.5+g.k*0.5)*(40+r(80))/100*(bC and 0.8 or 1)))if r(8)==1 then g.note=d(false,'Nothing here, only a floorboard sighed.')else g.got=g.got+u;g.note=d(false,'Found: ')..E(m[1+r(2)])..', '..b.dollars(u)..'.'end
local aR=H(bC and 14 or 4,(bC and 30 or 11)+(q==g.own and 6 or 0)+r(5)-cw())aG(g,aR);if not bC and not g.met then aG(g,1)end
return true
end)end
function v.still()local g=v.get().h;if bd(g)then return false end;return z.tx(function()g.note,g.say=d(false,'You keep still and count someone\'s breaths.'),nil;aG(g,0);return true end)end
function v.out()local g=v.get().h;if bd(g)then return false end
local j=aS(g,g.at)if g.at~=g.b.door and j>1 then b.err=d(false,'No way out from here: go down to the ground floor.');return false end
return z.tx(function()
g.say=nil
if g.at==g.b.door then aV(g);g.note=d(false,'You closed the door behind you. Good manners.');return true end
local bF=af.hit((af.run(58)))if bF then g.note=d(false,'The frame sighed and a bush took you in like family.')
else b.person.health=H(5,b.person.health-6);g.note=d(false,'Glass, a cactus, a flower bed. In that order. Even the neighbours put on the light.')end
aV(g,not bF);return true
end)end
function v.awake(n)local g,f,aA=v.get().h,b.person,v.get()if not g or g.over or not g.met then return false end
z.tx(function()local l=r(100);g.say=nil
if n==1 then
if l<=af.run(aS(g,g.at)==1 and 72 or 52)then g.note=d(false,'A fence, a garden, somebody\'s washing on your shoulders. Away.');aV(g,r(2)==1)
else g.got=ae(g.got/2);f.health=H(5,f.health-12);g.note=d(false,'A bad jump from the window, half of the loot stayed in the flower bed.');aV(g,true)end
elseif n==2 then
if l<=af.sneak(52)and g.left>0 then
g.met,g.calm,g.goal,g.noise=nil,2,g.bed,H(0,g.noise-30)local p=v.near(g,g.at);g.own=g.at==g.bed and p[r(#p)]or v.onward(g.at,g.bed,g)g.note=d(false,'The owner stood two steps away with a lamp, yawned and went back.')
else g.note=d(false,'Your boots showed under the curtain. The owner politely asked them to come out.');g.got=0;aV(g,true)end
else
aH.warm(g.c,15)if l<=8+g.k*2 then
aA.kills=aA.kills+1;aA.ghost=a1()+10+r(20);aH.name(6);f.stress=ad(f.stress+35,0,100);f.mood=ad((f.mood or 60)-30,0,100);aH.warm(g.c,25)
g.note=d(false,'The lamp fell and went out. The owner lay still. A child began to cry.');aV(g,true)aT.openCase(g.c,d(false,'Murder'),150,60,5);g.case=true
elseif l<=50+aH.nerve(f)+aH.armed()then g.note=d(false,'A short struggle in the dark. You are stronger, the door is nearer.');aV(g,true)
else f.health=H(5,f.health-20);g.got=0;g.note=d(false,'The owner had a gun and steady hands. Only salt, but well aimed.');aV(g,true)end
end
return true
end)end
local bj
local function dk(g)
local cq=g.up==2 and not g.over and g.own
local aw=g.k..':'..g.b.n..':'..g.c..':'..g.at..':'..g.own..':'..g.up..(g.over and 1 or 0)..(g.got>0 and 1 or 0)..(g.dog or 0)if bj and bj.k==aw then return bj.out end
local b1=bb.BASE
local T=bb.build(g.b,g.c,function(l,M,ax,aM)
local function I(q)local j,a=aS(g,q);return aM+(a-1)*M,b1-(j-1)*ax end
local cA=Z(56,ax-10)if not g.over then
local e,y=I(g.at)k.man(e+M/2-(g.at==g.own and M*0.24 or 0),y-4,cA,{coat=1,hat='cap',arms={16,48,-15,40},hold=g.got>0 and function(V,bc)k.ball(V(-18),bc(44),7,3)end or nil})
end
local e,y=I(g.own)if cq then k.man(e+M/2+(g.at==g.own and M*0.2 or 4),y-4,cA,{coat=2,legs=2,hat='scarf',fem=true,face=-1,arms={24,62,-14,46},hold=function(V,bc)for c=0,7 do local n=c*0.785;k.path({V(26)+math.cos(n)*8,bc(60)+math.sin(n)*8,V(26)+math.cos(n)*16,bc(60)+math.sin(n)*16})end;k.ball(V(26),bc(60),5,2)end})
elseif not g.over then
k.ball(e+17,y-22,4,2)if g.up==1 then for c=0,2 do k.path({e+24+c*8,y-32-c*4,e+28+c*8,y-37-c*4,e+32+c*8,y-32-c*4})end
else for c=0,2 do local n,t=e+26+c*9,y-36-c*8;k.path({n,t,n+6,t,n,t+6,n+6,t+6})end end
end
if g.dog then local F,u=I(g.dog);k.shape({F+M-34,u-4,F+M-34,u-13,F+M-16,u-14,F+M-14,u-21,F+M-6,u-19,F+M-6,u-13,F+M-11,u-11,F+M-11,u-4},1)end
b.pause(3)for j,ay in ipairs(l)do for a=1,#ay do
local n,t=aM+(a-1)*M,b1-(j-1)*ax
if a<#ay then k.shape({n+M-4,t-42,n+M+4,t-42,n+M+4,t-3,n+M-4,t-3},2)end
for C,m in ipairs(g.b.st[j]or{})do if m==a then
local p=7;local G,D=Z(34,M*0.42),ax/p;local i=n+M*0.5
k.shape({i+G-12,t-ax-2,i+G+8,t-ax-2,i+G+8,t-ax+3,i+G-12,t-ax+3},2)local f={i,t-3};for c=1,p do f[#f+1]=i+(c-1)*G/p;f[#f+1]=t-c*D;f[#f+1]=i+c*G/p;f[#f+1]=t-c*D end
for c=p,1,-1 do f[#f+1]=i+c*G/p;f[#f+1]=t-c*D+D*1.7>t-3 and t-3 or t-c*D+D*1.7 end
k.shape(f,4)
end end
end end
end,function(e,h,M,ax,j,a)local q=bX(g,j,a)if not g.over and q~=cq and q~=g.at then k.slope(e+3,h+3,M-6,ax-6,8)end
end)bj={k=aw,out=T}return T
end
local function c2()local aA=v.get();local g=aA.h
if not g then b.screen='street';return end
if not g.b then local c,a=g.k,g.c;v.enter(c,a,1);g=v.get().h end
if b.Rules.gate('burgle')then return end
b.header(d(false,'A stranger\'s house'),E(bu[g.k][1])..(g.over and''or d(false,' · moves until dawn ')..g.left))local T=dk(g)
if b.dry then return end
local l,C,M,ax,aM=bb.layout(g.b)local di=b.oy;b.oy=0
cN.show(T)if not bd(g)then for C,q in ipairs(v.near(g,g.at))do
local j,a=aS(g,q);local e,h,i=aM+(a-1)*M,bb.BASE-j*ax,cy(l[j][a])local p=g.seen[q]and 13 or 15
b.cut(e+4,h+4,M-7,20);b.box(e+4,h+4,M-7,20);b.text(e+5,h+6,i,M-9,p,true)
b.hit(e,h,M,ax,function()v.step(q)end,i)end end
b.oy=di
b.bar(408,g.up==2 and d(false,'Owner is up')or g.up==1 and d(false,'He stirs')or d(false,'Noise'),Z(100,S(g.noise/g.wake*100)),100)b.bold(16,438,d(false,'In the bag: ')..b.dollars(g.got),400,20)
if not g.over then b.Rules.mark('burgle',440,438)end
local h=b.wrap((g.say and g.say..' 'or'')..g.note,468,444,22,3)+4
if g.over then
b.wrap(g.case and d(false,'You were recognised. Court in three days.')or d(false,'In the morning the paper will say "persons unknown". That is you.'),h,444,22)
b.btn(8,610,464,68,d(false,'Into the night'),function()z.tx(function()v.get().h=nil end);b.screen='street'end)elseif g.met then
for c,L in ipairs({{false,'Run'},{false,'Hide'},{false,'Fight'}})do b.btn(8+(c-1)*156,556,152,72,E(L),function()v.awake(c)end)end
else
local cf=g.seen[g.at]b.btn(8,546,228,60,cf and d(false,'Searched')or d(false,'Search quietly'),function()v.search()end)b.btn(244,546,228,60,cf and d(false,'Searched')or d(false,'Search quickly'),function()v.search(true)end)
b.btn(8,614,228,60,d(false,'Keep still'),v.still)b.btn(244,614,228,60,g.at==g.b.door and d(false,'Leave with the loot')or aS(g,g.at)==1 and d(false,'Out of the window')or d(false,'Way out: the hall'),v.out)
end
end
z.reg('night',{reset=function()bj,v.look=nil,nil end,screens={burgle=c2,houses=c4}})
end
do
local b=z.V
local ae,Z,H,S,ad,aq=z.math.fl,z.math.min,z.math.max,z.math.round,z.math.clamp,z.math.abs
local d,x,k,aO,af=b.L,b.Hands,b.Pen,b.Rules,b.Odds
local w,U,O,r=x.G,x.finish,x.act,b.Scene.dice
local Y,az,a6,N=b.World,b.Hero,b.Transit,b.Gigs
local aK,aI,aC=math.sin,math.cos,math.pi
local function E(u)return d(u[1],u[2])end
local function a1()return b.elapsed or 0 end
w.wire={name={false,'The circuit'},at={438,64}}aO.add('wire',w.wire.name,{false,'Join every device to the fuse with the same number.'},
{false,'Tap a device, then lead the wire: tap the next nail or a farther one in a straight line. Wires do not cross and do not go through beams. Tap your own wire to cut it back to that place, but a metre is lost.'},
{false,'The wire on the reel is counted. The less you relay, the higher the mark.'})local b2,b3={0,1,0,-1},{-1,0,1,0}function w.wire.new(a,R)local G,g,p=R==1 and 5 or 6,R==3 and 6 or 5,R==1 and 3 or 4
local ar
for W=1,60 do
if W%4==0 then b.pause(3)end
local ao,at,aQ={},{},0
for C=1,p do
local bn
for C=1,12 do
local I=r(G*g)if not ao[I]then
local f,bV,dr={I},{[I]=true},4+r(5)while#f<dr do
local aa={}for L=1,4 do local e,h=(I-1)%G+b2[L],ae((I-1)/G)+b3[L];local B=1+e+h*G
if e>=0 and e<G and h>=0 and h<g and not ao[B]and not bV[B]then
local bW=0;for s=1,4 do local n,t=e+b2[s],h+b3[s];if n>=0 and n<G and t>=0 and t<g and bV[1+n+t*G]then bW=bW+1 end end
if bW==1 then aa[#aa+1]=B end
end end
if#aa==0 then break end
I=aa[r(#aa)];bV[I]=true;f[#f+1]=I
end
local n,t=f[1],f[#f]if#f>=4 and aq((n-1)%G-(t-1)%G)+aq(ae((n-1)/G)-ae((t-1)/G))>=2 then bn=f;break end
end
end
if not bn then break end
for C,q in ipairs(bn)do ao[q]=true end
at[#at+1]=bn;aQ=aQ+#bn-1
end
if#at==p and(not ar or aQ>ar.all)then ar={list=at,used=ao,all=aQ};if aQ>=p*4.6 then break end end
end
if not ar then ar={list={{1,2,3,4},{G+1,G+2,G+3,G+4},{2*G+1,2*G+2,2*G+3,2*G+4}},used={},all=9}end
a.w,a.h,a.p,a.l,a.b,a.cut=G,g,{},{},{},0
for c,f in ipairs(ar.list)do a.p[c]={f[1],f[#f]};a.l[c]={}end
for q=1,G*g do if not ar.used[q]and r(5)<=2 and#ar.list==p then a.b[#a.b+1]=q end end
a.m=ar.all+7-R;a.look=r(99999);a.sol=ar.list
end
local function bm(a,q)for c,f in ipairs(a.p)do if f[1]==q or f[2]==q then return c,true end;for C,B in ipairs(a.l[c])do if B==q then return c,false end end end
for C,B in ipairs(a.b)do if B==q then return 0,true end end
end
function w.wire.left(a)local p=a.m-a.cut;for C,Q in ipairs(a.l)do p=p-H(0,#Q-1)end;return p end
local function a8(a,c)local Q,f=a.l[c],a.p[c];return#Q>1 and(Q[#Q]==f[1]or Q[#Q]==f[2])end
w.wire.joined=a8
function w.wire.tap(a,q)local c,cC=bm(a,q)
local I=a.at
local Q=I and a.l[I]if Q and#Q>0 and q~=Q[#Q]and(not c or c==I and cC and Q[1]~=q)and not a8(a,I)then
local n=Q[#Q];local e,h,F,u=(n-1)%a.w,ae((n-1)/a.w),(q-1)%a.w,ae((q-1)/a.w)if e~=F and h~=u then b.err=d(false,'A wire goes only straight: up, down or sideways.');return end
local p=H(aq(F-e),aq(u-h));local be,bf=(F>e and 1 or F<e and-1 or 0),(u>h and 1 or u<h and-1 or 0)for i=1,p do local B=1+e+be*i+(h+bf*i)*a.w;local aa,s=bm(a,B);if aa and not(B==q and aa==I and s)then b.err=d(false,'That place is taken. Wires must not touch.');return end end
if p>w.wire.left(a)then b.err=d(false,'The reel is empty. Take off what is too long.');return end
for i=1,p do Q[#Q+1]=1+e+be*i+(h+bf*i)*a.w end
if a8(a,I)then
a.at=nil
local aQ=true;for m=1,#a.p do aQ=aQ and a8(a,m)end
if aQ then U(a.cut<=1 and 3 or a.cut<=4 and 2 or 1,d(false,'The switch clicks: it glows, it rings and it turns. No sparks, and that is the best part.'))end
end
return
end
if not c or c==0 then b.err=not I and d(false,'First tap a device or a fuse.')or d(false,'The wire does not reach there.');return end
local aB=a.l[c]if cC then
if#aB==1 and aB[1]==q then a.l[c]={};a.at=nil;return end
if#aB>1 then a.cut=a.cut+1 end
a.l[c]={q};a.at=c
else for m,B in ipairs(aB)do if B==q then if m<#aB then for o=#aB,m+1,-1 do aB[o]=nil end;a.cut=a.cut+1 end;a.at=c;break end end end
if a.cut>=a.m-4 then U(0,d(false,'The whole reel went to scraps. The owner lit a candle without a word.'))end
end
local function c0(c,e,h)if c==1 then
k.path({e-5,h-2,e-2,h-10,e,h-3,e+2,h-10,e+5,h-2});k.box(e-5,h+8,10,9);k.path({e-5,h+12,e+5,h+12});k.ball(e,h-4,13,2)elseif c==2 then
k.ball(e,h+14,3,1);k.shape({e-15,h+10,e-10,h+2,e-9,h-8,e-3,h-15,e+3,h-15,e+9,h-8,e+10,h+2,e+15,h+10},3)
elseif c==3 then
k.ball(e,h-3,3,1);for m=0,2 do local n=m*2.094+0.4;k.shape(k.oval(e+aI(n)*8,h-3+aK(n)*8,6,5,8),4)end;k.ball(e,h-3,15,2);k.solid(e-9,h+13,18,4)else
k.ball(e-5,h-1,7,4);k.solid(e+6,h-7,8,3);k.ball(e+10,h+4,3,1);k.box(e-16,h-13,32,27)
end
end
local function c8(a)local i=ae(Z(438/a.w,400/a.h));return i,ae(240-i*a.w/2),130 end
local function du(c,aY,b_,aZ,b0)local bg=b_==b0;local n,t=Z(aY,aZ),Z(b_,b0);local p=H(aq(aY-aZ),aq(b_-b0))if c==1 then if bg then b.ink(n,t-3,p,7)else b.ink(n-3,t,7,p)end
elseif c==2 then if bg then b.ink(n,t-5,p,3);b.ink(n,t+3,p,3)else b.ink(n-5,t,3,p);b.ink(n+3,t,3,p)end
elseif c==3 then for m=0,p-8,14 do if bg then b.ink(n+m,t-4,9,9)else b.ink(n-4,t+m,9,9)end end
else if bg then b.ink(n,t-1,p,3)else b.ink(n-1,t,3,p)end;for m=4,p-4,14 do if bg then b.ink(n+m,t-6,3,13)else b.ink(n-6,t+m,13,3)end end end
end
function w.wire.draw(a,h)local i,aM,br=c8(a)local dc=w.wire.left(a)b.text(16,70,d(false,'Wire on the reel, m: ')..dc..d(false,' · scraps ')..a.cut,410,19)local function I(q)return aM+((q-1)%a.w+0.5)*i,br+(ae((q-1)/a.w)+0.5)*i end
k.show('wire'..a.look,8,116,471,548,function()for c,f in ipairs(a.p)do for s=1,2 do
local e,o=I(f[s]);local l=i/2-8
if s==1 then c0(c,e,o)else k.solid(e-4,o-16,8,5);k.solid(e-4,o+12,8,5);k.shape({e-9,o-11,e+9,o-11,e+9,o+12,e-9,o+12},2)end
k.box(e-l,o-l,l*2,l*2);k.box(e-l-3,o-l-3,l*2+6,l*2+6)
end end
for C,q in ipairs(a.b)do local e,o=I(q);local l=i/2-5
for m=0,2 do k.path({e-l,o-l+12+m*(l*0.6),e+l*0.2,o-l+9+m*(l*0.6),e+l,o-l+13+m*(l*0.6)})end
k.shape({e-l,o-l,e+l,o-l,e+l,o+l,e-l,o+l},4)end
for q=1,a.w*a.h do local e,o=I(q);k.ball(e,o,3,1)end
for s=0,3 do k.ball(s%2==0 and aM-4 or aM+i*a.w+4,s<2 and br-4 or br+i*a.h+4,4,2)end
k.box(aM-10,br-10,i*a.w+20,i*a.h+20);k.box(aM-13,br-13,i*a.w+26,i*a.h+26)end)b.oy=b.oy or 0;local aa=b.oy;b.oy=0
for c,Q in ipairs(a.l)do
for m=2,#Q do local aY,bs=I(Q[m-1]);local aZ,bt=I(Q[m]);local l=i/2-5
local C,c5=bm(a,Q[m-1]);local C,c6=bm(a,Q[m]);local be,bf=(aZ>aY and 1 or aZ<aY and-1 or 0),(bt>bs and 1 or bt<bs and-1 or 0)if c5 then aY,bs=aY+be*l,bs+bf*l end;if c6 then aZ,bt=aZ-be*l,bt-bf*l end
du(c,aY,bs,aZ,bt)end
for m,B in ipairs(Q)do local C,s=bm(a,B);if not s then local e,o=I(B);local cm=a.at==c and m==#Q;local l=cm and 11 or 6;b.ink(e-l,o-l,l*2+1,l*2+1);if cm then b.cut(e-6,o-6,13,13)end end end
end
for c,f in ipairs(a.p)do for s=1,2 do local e,o=I(f[s]);local l=i/2-8
b.cut(e+l-19,o-l+1,18,20);b.bold(e+l-20,o-l+1,tostring(c),18,17,true)if a.at==c and#a.l[c]>0 and a.l[c][1]==f[s]then for m=4,6 do b.box(e-l-m,o-l-m,(l+m)*2,(l+m)*2)end end
end end
for q=1,a.w*a.h do local e,o=I(q);b.hit(e-i/2,o-i/2,i,i,O(function()w.wire.tap(a,q)end),'nail '..q)end
b.oy=aa
b.wrap(a.at and d(false,'Lead wire ')..a.at..d(false,' to its pair with the same number.')or d(false,'Tap a device and lead the wire to the fuse with the same number.'),534,444,23,2)
b.btn(8,594,464,58,d(false,'Call another man'),O(function()a.quit=1;U(0,d(false,'Another man put in the light. You held the ladder.'))end))end
w.wheel={name={false,'Change the wheel'},at={438,64}}
aO.add('wheel',w.wheel.name,{false,'Take the wheel off, put the spare on, and be done before dark.'},{false,'First loosen all five nuts on the ground: choose a tool and tap a nut. Dots by a nut are rust. The wrench takes a clean one, oil removes a dot, the pipe takes any but may snap a stud. Look at the road: a slope needs stones, soft ground needs a board. Then the jack.'},
{false,'The spare is tightened crosswise, every other nut, or the wheel goes askew.'})local ca={{{false,'Wrench'},2},{{false,'Oil'},3},{{false,'Pipe'},2}}function w.wheel.new(a,R)
a.t,a.n,a.tool,a.bad,a.snap,a.skew,a.seq=29+R*4,{},1,0,0,0,{}for c=1,5 do a.n[c]=Z(3,r(R+2)-1)end;if R>1 then a.n[r(5)]=3 end
a.slope,a.soft=r(2)==1,r(2)==1
end
local function aW(a,p)a.t=a.t-p;if a.t<=0 and not a.stars then U(0,d(false,'It grew dark. The wheel lies beside you, looking like the moon.'))return true end end
function w.wheel.nut(a,c)if a.up then
for C,m in ipairs(a.seq)do if m==c then b.err=d(false,'This one is tight.');return end end
local bq=a.seq[#a.seq];a.seq[#a.seq+1]=c
if bq and(aq(bq-c)==1 or aq(bq-c)==4)and#a.seq<5 then a.skew=a.skew+1;a.msg=d(false,'A neighbour. The wheel went a little askew.')else a.msg=d(false,'It sits well.')end
if#a.seq==5 then
local s=a.bad+a.snap+(a.skew>0 and 1 or 0)U(s==0 and 3 or s==1 and 2 or 1,a.skew>0 and d(false,'It goes. It wags a little, like a happy dog.')or d(false,'Down, a tap, and off. The old wheel lies in the boot, thinking.'))
else aW(a,1)end
return
end
local l=a.n[c]if l<0 then b.err=d(false,'This one is loose already.');return end
if a.tool==2 then if l==0 then b.err=d(false,'It is clean here.');return end;a.n[c]=l-1;a.msg=d(false,'The oil hissed and crept into the thread.')
elseif a.tool==1 then
if r(100)<=({100,88,45,12})[l+1]+(af.s(1)-5)*4 then a.n[c]=-1;a.msg=d(false,'It turns!')else a.msg=d(false,'Not an inch. The wrench slipped and the knuckles will remember.')end
else
a.n[c]=-1
if r(100)<=l*15 then a.snap=a.snap+1;a.msg=d(false,'A crack. The nut came off together with the stud.')else a.msg=d(false,'The pipe is long and hard to argue with. It gave way.')end
if a.snap>=3 then U(0,d(false,'Three studs are gone. The wheel holds on respect alone; you cannot drive so.'));return end
end
aW(a,ca[a.tool][2])end
function w.wheel.jack(a)local bT=true;for c=1,5 do bT=bT and a.n[c]<0 end
if not bT then a.bad=a.bad+1;a.msg=d(false,'You lifted it, but the nuts hold and the wheel turns with the wrench. Down again.');aW(a,5);return end
if a.slope and not a.stones then a.bad=a.bad+1;a.stones=1;a.msg=d(false,'The car rolled quietly off the jack. You caught it and put stones under the wheels.');aW(a,8);return end
if a.soft and not a.board then a.bad=a.bad+1;a.board=1;a.msg=d(false,'The jack went down, the car did not go up. You found a board.');aW(a,6);return end
a.up=1;a.msg=d(false,'The spare is on. Now tighten the nuts, every other one.');aW(a,4)
end
function w.wheel.draw(a,h)local V,P,ab=240,290,128
b.text(16,70,d(false,'Until dark, min: ')..a.t,200,19)b.wrapAt((a.slope and d(false,'The road goes downhill. ')or d(false,'The place is level. '))..(a.soft and d(false,'The roadside is soft.')or d(false,'The ground is hard.')),16,94,410,20,2)
k.show('wheel'..(a.up or 0)..(a.slope and 1 or 0)..(a.stones or 0)..(a.board or 0),8,140,471,452,function()local y=440
if a.stones then k.ball(86,y-14,18,3,14);k.ball(400,y-12,16,3,12)end
if a.up then
k.solid(392,y-62,40,6);k.path({396,y-12,430,y-34,396,y-34,430,y-56});k.path({430,y-12,396,y-34});k.path({430,y-34,396,y-56});k.box(390,y-12,44,8)
end
if a.board then k.box(372,y-4,84,8);k.path({380,y,440,y+1})end
k.ball(V,P,15,1)for c=0,4 do local n=c*2*aC/5-aC/2;k.ball(V+aI(n)*52,P+aK(n)*52,20,2)end
k.ball(V,P,80,2);k.ball(V,P,86,a.up and 2 or 3)for c=0,23 do local n=c*aC/12;k.path({V+aI(n)*(ab-12),P+aK(n)*(ab-12),V+aI(n+0.07)*(ab-1),P+aK(n+0.07)*(ab-1)})end
if a.up then k.ball(V,P,ab-14,4);k.ball(V,P,ab,2)else k.ball(V,P,ab-14,4);k.shape(k.oval(V,P+4,ab+4,ab-3,40),2)end
k.slope(20,152,440,20,7)local f={8,172};for c=0,16 do local n=aC+c*aC/16;f[#f+1]=V+aI(n)*(ab+22);f[#f+1]=P+8+aK(n)*(ab+24)end
f[#f+1]=471;f[#f+1]=298;f[#f+1]=471;f[#f+1]=144;f[#f+1]=8;f[#f+1]=144;f[#f+1]=8;f[#f+1]=298
k.path({8,298,V-ab-22,298});k.path({V+ab+22,298,471,298});k.path({8,160,471,160})local m={};for c=0,24 do local n=aC+c*aC/24;m[#m+1]=V+aI(n)*(ab+22);m[#m+1]=P+8+aK(n)*(ab+24)end;k.path(m)
local cB=a.slope and 10 or 0
for s=0,2 do k.path({8,y-cB+s,471,y+cB*0.3+s})end
if a.soft then for c=0,12 do k.path({20+c*36,y+8,26+c*36,y+2,32+c*36,y+8})end end
end)local aa=b.oy;b.oy=0
for c=1,5 do
local n=(c-1)*2*aC/5-aC/2;local e,o=S(V+aI(n)*52),S(P+aK(n)*52)
local bY=false;for C,m in ipairs(a.seq)do bY=bY or m==c end
local f={};for s=0,6 do f[#f+1]=S(e+aI(s*aC/3)*12);f[#f+1]=S(o+aK(s*aC/3)*12)end
b.g:polyline(f)if(a.up and bY)or(not a.up and a.n[c]>=0)then b.ink(e-6,o-6,13,13)end
if not a.up and a.n[c]>0 then for s=1,a.n[c]do local t=n+(s-(a.n[c]+1)/2)*0.32;b.ink(S(V+aI(t)*79)-3,S(P+aK(t)*79)-3,7,7)end end
b.hit(e-25,o-25,50,50,O(function()w.wheel.nut(a,c)end),'nut '..c)end
b.oy=aa
if a.msg then b.wrap(a.msg,430,444,22,2)end
if a.up then b.text(16,492,d(false,'Nuts tightened: ')..#a.seq..d(false,' of 5'),448,20);b.wrap(d(false,'Tap every other nut, not the next one.'),522,444,24,2);return end
for c,D in ipairs(ca)do
local e=8+(c-1)*156
b.btn(e,480,152,54,E(D[1])..' · '..D[2]..d(false,' min'),O(function()a.tool=c end));if a.tool==c then for m=2,4 do b.box(e+m,480+m,152-m*2,54-m*2)end end
end
b.btn(8,540,228,50,a.stones and d(false,'Stones in place')or d(false,'Put stones · 2'),O(function()if not a.stones then a.stones=1;aW(a,2)end end))
b.btn(244,540,228,50,a.board and d(false,'Board in place')or d(false,'Put a board · 2'),O(function()if not a.board then a.board=1;aW(a,2)end end))b.btn(8,596,464,58,d(false,'Jack it up and change'),O(function()w.wheel.jack(a)end))
end
w.motor={name={false,'The engine is silent'},at={438,64}}aO.add('motor',w.motor.name,{false,'Find what broke, replace it and start the engine.'},{false,'The upper row is the way of petrol, the lower one the way of the spark. Tap a circle behind a part to see whether it reaches that place: a tick means yes, a cross means no. The broken part is the one it reaches but does not leave. Tap the part and replace it.'},
{false,'A check takes three minutes, a replacement eight. Begin in the middle, it is faster.'})local bw={{{false,'Tank'},{false,'Tap'},{false,'Pump'},{false,'Filter'},{false,'Carburettor'}},{{false,'Battery'},{false,'Cable'},{false,'Coil'},{false,'Distributor'},{false,'Plugs'}}}
function w.motor.new(a,R)local p=R==1 and 1 or R==2 and r(2)or 2
a.f,a.s={},{};while#a.f<p do local n,t=r(2),r(5);if not a.f[1]or a.f[1][1]~=n or a.f[1][2]~=t then a.f[#a.f+1]={n,t}end end
a.all,a.t,a.wrong,a.looks=p,14+p*21,0,0
end
local function cd(a,l,c)for q,j in ipairs(a.f)do if j[1]==l and j[2]==c then return q end end end
function w.motor.flows(a,l,c)for m=1,c do if cd(a,l,m)then return false end end;return true end
local function aw(l,c)return l*10+c end
local function bZ(a,p)a.t=a.t-p;if a.t<=0 and not a.stars then U(0,d(false,'The hour is gone, the engine is not. You closed the bonnet politely and sent for a mechanic.'));return true end end
function w.motor.look(a,l,c)if a.s[aw(l,c)]then return end;a.looks=a.looks+1;a.s[aw(l,c)]=w.motor.flows(a,l,c)and 1 or 2;a.msg=a.s[aw(l,c)]==1 and d(false,'It comes through. All is sound up to here.')or d(false,'Dry and dark. The fault is somewhere before.');bZ(a,3)end
function w.motor.swap(a)local l,c=a.pr,a.pk;if not l then return end
local q=cd(a,l,c);a.pr,a.pk=nil,nil
if q then
table.remove(a.f,q);for m=1,5 do if a.s[aw(l,m)]==2 then a.s[aw(l,m)]=nil end end
a.msg=d(false,'The old part fell to pieces in your hands. It was the one.')
else a.wrong=a.wrong+1;a.msg=d(false,'You took it off and held it to the light: sound. You put in a new one, a pity.')end
bZ(a,8)end
function w.motor.start(a)if#a.f==0 then U(a.wrong==0 and a.looks<=a.all*3 and 3 or a.wrong<=1 and 2 or 1,d(false,'It sneezed, thought and began to speak evenly. The birds flew up, and so nearly did you.'));return end
a.msg=w.motor.sign(a);bZ(a,2)end
function w.motor.sign(a)local n,t=not w.motor.flows(a,1,5),not w.motor.flows(a,2,5)return n and t and d(false,'It does not catch, the plugs are dry and dark: neither petrol nor spark.')or n and d(false,'There is a spark but the plugs are dry: no petrol comes.')or d(false,'It smells of petrol, but there is no spark.')
end
local function dj(l,c,e,h)if l==1 then
if c==1 then k.solid(e-5,h-24,10,5);k.path({e-20,h+4,e+20,h+4});k.shape({e-26,h-14,e-18,h-19,e+18,h-19,e+26,h-14,e+26,h+18,e-26,h+18},3)elseif c==2 then k.solid(e-14,h-20,28,6);k.solid(e-2,h-14,5,12);k.ball(e,h+4,10,2);k.box(e-26,h-2,52,12)
elseif c==3 then k.limb(e-8,h-4,3,e-24,h-22,3,2);k.ball(e,h,8,1);k.ball(e,h,20,3)elseif c==4 then for m=-2,2 do k.path({e+m*6,h-10,e+m*6,h+16})end;k.solid(e-18,h-18,36,6);k.shape({e-16,h-12,e+16,h-12,e+13,h+20,e-13,h+20},2)else k.ball(e,h-14,18,4,6);k.box(e-10,h-10,20,12);k.shape({e-20,h+2,e+20,h+2,e+14,h+20,e-14,h+20},3);k.solid(e-24,h-2,8,4)end
else
if c==1 then k.solid(e-18,h-22,8,7);k.solid(e+10,h-22,8,7);k.path({e-18,h,e-8,h});k.path({e+8,h,e+18,h});k.path({e+13,h-5,e+13,h+5});k.box(e-25,h-15,50,34)elseif c==2 then for s=0,2 do k.path({e-26,h+s,e-14,h-12+s,e-2,h+s,e+10,h+12+s,e+26,h-4+s})end;k.ball(e-25,h,4,1);k.ball(e+25,h-4,4,1)
elseif c==3 then for m=0,5 do k.path({e-15,h-12+m*5,e+15,h-9+m*5})end;k.solid(e-5,h-24,10,8);k.box(e-15,h-16,30,36)elseif c==4 then for m=-2,2 do k.solid(e+m*8-2,h-24+aq(m)*3,5,9)end;k.shape({e-22,h-8,e-14,h-16,e+14,h-16,e+22,h-8,e+22,h+4,e-22,h+4},1);k.box(e-10,h+4,20,16)
else for m=-1,1 do local n=e+m*16;k.solid(n-2,h-24,4,8);k.box(n-4,h-16,8,14);k.solid(n-6,h-2,12,7);k.path({n,h+5,n,h+16,n+5,h+18})end end
end
end
function w.motor.draw(a,h)b.text(16,70,d(false,'Minutes left: ')..a.t,400,19)local function I(l,c)return 46+(c-1)*79,l==1 and 196 or 346 end
k.show('motor',8,116,471,448,function()for l=1,2 do for c=1,5 do local e,o=I(l,c);dj(l,c,e,o)end end
k.ball(438,196,12,1);for c=0,3 do local n=c*aC/2+0.6;k.shape(k.oval(438+aI(n)*20,196+aK(n)*20,11,9,8),2)end
for c=0,2 do local t=250+c*46;for m=0,3 do k.path({412,t+8+m*8,464,t+8+m*8})end;k.box(410,t,56,40)end
k.shape({404,152,471,152,471,402,404,402},2);k.lines(404,402,67,14,3);k.box(404,402,67,14)for l=1,2 do local o=l==1 and 196 or 346;for s=0,l==1 and 5 or 1 do if l==2 or s==0 or s==5 then k.path({20,o+34+s,404,o+34+s})end end
for c=1,5 do local e=I(l,c);k.path({e,o+22,e,o+34})end end
end)local aa=b.oy;b.oy=0
for l=1,2 do
b.bold(14,l==1 and 132 or 282,l==1 and d(false,'Petrol')or d(false,'Spark'),200,17)for c=1,5 do
local e,o=I(l,c)if a.pr==l and a.pk==c then for m=0,2 do b.box(e-36+m,o-30+m,72-m*2,58-m*2)end end
local i=a.s[aw(l,c)];local am=e+26
b.cut(am-13,o+24,26,26);b.box(am-13,o+24,26,26);b.box(am-12,o+25,24,24)if i==1 then b.g:polyline({am-7,o+37,am-2,o+43,am+8,o+30});b.g:polyline({am-7,o+38,am-2,o+44,am+8,o+31})elseif i==2 then for s=0,1 do b.line(am-7+s,o+30,am+7+s,o+44);b.line(am+7+s,o+30,am-7+s,o+44)end
else b.ink(am-2,o+35,5,5)end
b.text(e-38,o+54,E(bw[l][c]),76,13,true)b.hit(e-38,o-32,76,54,O(function()a.pr,a.pk=l,c end),'part '..l..c)b.hit(am-22,o+22,44,34,O(function()w.motor.look(a,l,c)end),'look '..l..c)end
end
b.oy=aa
b.wrap(a.msg or w.motor.sign(a),424,444,25,3)
b.btn(8,512,464,62,a.pr and d(false,'Replace: ')..b.lower(E(bw[a.pr][a.pk]))..d(false,' · 8 min')or d(false,'Tap a part to replace it'),O(function()if a.pr then w.motor.swap(a)end end))b.btn(8,582,464,68,d(false,'Start it · 2 min'),O(function()w.motor.start(a)end))
end
local X={}b.Fix=X
local by={wheel={{false,'A bang, and the car began to limp. A flat tyre.'},{false,'A wheel quietly left the game. It says "everlasting" on it.'}},motor={{false,'The engine coughed and fell silent as if it remembered an insult.'},{false,'Something sighed under the bonnet, and one could hear the grasshoppers.'}}}
function X.breakdown(a,bk)a.broken=bk or(r(2)==1 and'wheel'or'motor');a.tried=nil
a.msg=(a.msg and a.msg..' 'or'')..E(by[a.broken][r(2)])end
local function cz()local f=b.person;local p=H(az.craftLevel(f,6),az.craftLevel(f,19));return p>=35 and 1 or p>=12 and 2 or 3 end
X.level=cz
function X.begin(bk,da,ac,de)if x.cur and not x.cur.stars then x.kept=x.cur end
x.cur=nil
local y={id=da,lv=cz(),back=ac,hard=1};for c,u in pairs(de or{})do y[c]=u end
return x.gig(bk,y)end
function X.price(a,ac)local B=b.Jobs.current;local u=ac=='way'and a6.getVehicle(a.v);return u and a6.fixCost(u)or H(2,S((B and B.weeklyPay or 30)*0.12))end
local function cn(a,ac,D)if ac=='run'then b.Runs.lose(a,D)else b.Way.apply(a,{t=D})end end
function X.self(a,ac)if a.tried then return false end;return z.tx(function()a.msg=nil;return X.begin(a.broken,'fix_'..ac,ac)end)end
function X.hire(a,ac)
local p=X.price(a,ac)if b.person.cash<p then b.err=d(false,'The mechanic asks for ')..b.dollars(p)..d(false,'. You do not have that much.');return false end
return z.tx(function()b.person.cash=b.person.cash-p;cn(a,ac,50);a.broken,a.tried=nil,nil;a.msg=d(false,'The mechanic came, hummed and struck once. He took the money for knowing where.');return true end)
end
function X.wait(a,ac)return z.tx(function()if ac=='way'and(b.hour or 8)>=19 then b.Way.night();a=b.Way.cur;if not a then return true end else cn(a,ac,150)end
a.broken,a.tried=nil,nil;a.msg=d(false,'Over two hours later a man with spanners drove by. He took no money, only your word that you will help the next one.');return true
end)end
function X.panel(a,h,ac)if a.tried then h=b.wrap(d(false,'You did not manage it yourself. The mechanic is left.'),h,444,22,2)+4 end
local aD=560
if not a.tried then b.btn(8,aD,464,56,a.broken=='wheel'and d(false,'Change the wheel yourself')or d(false,'Look for the fault yourself'),function()X.self(a,ac)end)end
b.btn(8,aD+62,464,56,d(false,'Call a mechanic · 50 min, ')..b.dollars(X.price(a,ac)),function()X.hire(a,ac)end)b.btn(8,aD+124,464,56,d(false,'Wait for a kind soul · 2.5 h'),function()X.wait(a,ac)end)
end
function X.service(u)local f,p=b.person,a6.fixCost(u)if u.cond>=9 then b.err=d(false,'Nothing to mend.');return false end
if f.cash<p then b.err=d(false,'You need ')..b.dollars(p)..'.';return false end
return z.tx(function()f.cash=f.cash-p;u.cond=Z(10,u.cond+4);a6.syncHere();b.err=d(false,'Mended. The bill is longer than the list of faults.');return true end)
end
function X.garage(u)local f=b.person
if u.cond>=9 then b.err=d(false,'Nothing to mend.');return false end
if X.day==a1()then b.err=d(false,'You have lain under the car today already.');return false end
if f.energy<22 then b.err=d(false,'You need 22 energy.');return false end
if not b.Week.spend(120)then return false end
return z.tx(function()X.day=a1();f.energy=f.energy-12;return X.begin(u.kind=='car'and r(3)>1 and'motor'or'wheel','fix_home','transit',{v=u.id})end)end
N.NAMES.fix_run,N.NAMES.fix_way,N.NAMES.fix_home={false,'By the roadside'},{false,'By the roadside'},{false,'With your own hands'}
local function bP(K)if K>0 then az.gainCraft(b.person,6,K);return az.craftName(6)..' +'..K..'. 'end;return''end
local bv={40,35,25,15}function N.ENDS.fix_run(a,K)local l=b.Runs.cur;if not l then return''end
b.Runs.lose(l,bv[K+1]);l.msg=nil
if K>0 then l.broken,l.tried=nil,nil;return bP(K)..d(false,'It took minutes: ')..bv[K+1]..'.'end
l.tried=1;return d(false,'A mechanic is needed, and he takes money.')end
function N.ENDS.fix_way(a,K)
local l=b.Way.cur;if not l then return''end
b.Way.apply(l,{t=bv[K+1],e=-5});l.msg=nil
if K>0 then l.broken,l.tried=nil,nil;return bP(K)..d(false,'It took minutes: ')..bv[K+1]..'.'end
l.tried=1;return d(false,'A mechanic is needed, and he takes money.')
end
function N.ENDS.fix_home(a,K,y)local u=a6.getVehicle(y.v);if not u then return''end
local p=({-1,2,4,6})[K+1];u.cond=ad(u.cond+p,1,10);a6.syncHere()return K==0 and d(false,'It got worse. Now only the garage can help.')or bP(K)..d(false,'Condition: ')..u.cond..'/10.'
end
x.ROLE[34],x.ROLE[31],x.ROLE[110],x.ROLE[32],x.ROLE[33],x.ROLE[85]='motor','load','load','wheel','wheel','wheel'x.BY[17]='wire'x.CALL.wire={false,'The new house is dark, and the tenants have moved in with bulbs in their hands.'}
x.CALL.wheel={false,'The wheel is on its rim, the run is in an hour, and the nuts remember the last century.'}x.CALL.motor={false,'The director\'s car is silent. The director is not.'}
x.THANKS.wire={false,'In the house you wired nothing has blown yet. The neighbours come to look.'}x.THANKS.wheel={false,'The driver you changed a wheel for came to say it is still round.'}
x.THANKS.motor={false,'The engine you revived now starts at a glance. They send you greetings and a can of oil.'}N.GAME.wire,N.GAME.wheel,N.GAME.motor={false,'a circuit'},{false,'a wheel'},{false,'an engine'}
N.JOB[#N.JOB+1]={'shed',{false,'Put light in a shed'},{false,'The owner fears the dark, the cow fears electricity.'},'wire',150,12,1.1,17,nil,nil,nil,1895}N.JOB[#N.JOB+1]={'flat',{false,'A wheel by the road'},{false,'The wedding car has stopped and the bride holds the lantern.'},'wheel',90,14,0.9,6,nil,nil,nil,1912}
N.JOB[#N.JOB+1]={'tractor',{false,'Revive a tractor'},{false,'It has stood since spring. There is a nest in the cab; please keep quiet.'},'motor',150,14,1.2,6,nil,nil,nil,1920}
z.reg('repair',{reset=function()X.day=nil end})
end
do
local b=z.V
local ae,Z,H,S,ad=z.math.fl,z.math.min,z.math.max,z.math.round,z.math.clamp
local d,x,k,aO,af=b.L,b.Hands,b.Pen,b.Rules,b.Odds
local w,U,O,r=x.G,x.finish,x.act,b.Scene.dice
local N,aT=b.Gigs,b.EduLaw
local function E(u)return d(u[1],u[2])end
local a_={{{false,'Fedor Kryazh'},false,52,1,{false,'Made off with the statue of a donkey from the square. It is bronze and weighs as much as a donkey.'},{
{{false,'The sweeper'},{false,'I saw a barrow at night, and ears in the barrow.'},{false,'That night he mended my roof until morning.'}},{{false,'The scrap dealer'},{false,'He brought a hoof and asked if I took the rest.'},{false,'Another man brought me bronze, one in a hat.'}},
{{false,'A neighbour'},{false,'Something stands under a sheet in the shed, and it shines.'},{false,'Under the sheet in the shed is a chest. I covered it myself.'}},
{{false,'The tracks'},{false,'The wheel marks lead from the square to his gate.'},{false,'The wheel marks end at another gate, across the street.'}}}},{{false,'Clara Muller'},true,44,2,{false,'Sold tickets for the end of the world. The end did not take place and the money was not returned.'},{
{{false,'A buyer'},{false,'I took two seats in the stalls. Here they are.'},{false,'The tickets were sold by a woman a head taller.'}},{{false,'The printer'},{false,'The order for the tickets is in her hand.'},{false,'A man placed the order and paid in small change.'}},
{{false,'Bank slips'},{false,'A deposit was made the day after the sale.'},{false,'Her account has held the same two dollars all year.'}},{{false,'An astronomer'},{false,'She asked me for a convenient date.'},{false,'All that evening she argued with me that there would be no end.'}}}},
{{false,'Semyon Dratva'},false,29,2,{false,'Stole a tram and took the passengers home, right to their doors.'},{{{false,'The driver'},{false,'I know him: he thanked me for the key.'},{false,'That one had a beard. This one was born shaven.'}},
{{false,'A passenger'},{false,'He took me right to the kitchen. I remember the face.'},{false,'It was another, he sang. This one cannot sing.'}},{{false,'The cap'},{false,'His cap was found on the stolen tram.'},{false,'The cap from the tram is three sizes too big for him.'}},
{{false,'The depot barmaid'},{false,'All evening he boasted that a tram is easier than a cart.'},{false,'He sat with me until closing time and cried about skates.'}}}},
{{false,'Vera Tikhaya'},true,61,1,{false,'Swapped the champion cat at a show for her own. The jury noticed in a week.'},{{{false,'The champion\'s owner'},{false,'My cat answers to Caesar. This one answers to soup.'},{false,'I think it is my cat after all. Fame has made him thin.'}},
{{false,'The show\'s guard'},{false,'She came in with one basket and left with another.'},{false,'I checked the basket. There was knitting in it.'}},{{false,'The vet'},{false,'The cat on show lacks the champion\'s scar.'},{false,'The scar is there. The cat has been washed, that is all.'}},
{{false,'A boy with a sweet'},{false,'Granny told the cat: "Bear it, you will be great."'},{false,'A man with glasses swapped the cats. He gave me a sweet.'}}}},
{{false,'Anton Rubets'},false,38,3,{false,'Set fire to his own shop for the insurance. The next one burned down too.'},{{{false,'The insurer'},{false,'He doubled the sum three days before the fire.'},{false,'The policy ran out last month, he forgot to renew it.'}},
{{false,'A fireman'},{false,'It caught in three corners at once. Fire cannot do that by itself.'},{false,'It began with the wiring. I would show you, but it burned.'}},
{{false,'The next shopkeeper'},{false,'The day before he carried his favourite chair out of the shop.'},{false,'He dragged my chest out of the fire and had no time for his own.'}},
{{false,'A train ticket'},{false,'The ticket was bought early, one way.'},{false,'By the ticket he was in another town all day.'}}}},{{false,'Jan Vetrov'},false,24,3,{false,'Robbed the circus till. The clowns gave chase but fell over, by habit.'},{
{{false,'The cashier'},{false,'The mask slipped. It is he, and the nose is the same.'},{false,'The robber was left-handed. This one crosses himself with the right.'}},
{{false,'The strongman'},{false,'I held him by the sleeve. The sleeve stayed with me, and it fits.'},{false,'The sleeve stayed with me. It is too small for him.'}},
{{false,'The landlady'},{false,'He paid half a year ahead, all in coins.'},{false,'All evening he washed my floor, I stood by.'}},{{false,'The fakir\'s parrot'},{false,'It keeps saying: "Quiet, Jan, quiet."'},{false,'It keeps saying: "Faster, Grisha."'}}}},
{{false,'Olga Zimina'},true,35,2,{false,'Treated townsfolk with sugar water under the name of elixir. The townsfolk felt splendid.'},{{{false,'The pharmacist'},{false,'She bought sugar from me by the sack.'},{false,'She bought herbs from me, dear and real.'}},
{{false,'A patient'},{false,'I drank twenty bottles. The illness is gone, and so are the teeth.'},{false,'She told me honestly: "This is syrup, go to a doctor."'}},
{{false,'The label'},{false,'The label says: "For everything. And for that too."'},{false,'The label says in small but honest print: "Syrup".'}},{{false,'Her assistant'},{false,'We bottled it singing. The recipe fitted on a fingernail.'},{false,'Her former partner brewed the elixir, and he left with the till.'}}}},
{{false,'Ilya Gromov'},false,47,1,{false,'For three years posed as the town clock, ringing the bell whenever he liked.'},{{{false,'The bell-ringer'},{false,'The rope is worn to his callus.'},{false,'His callus is from the violin, the bell has nothing to do with it.'}},
{{false,'A late bridegroom'},{false,'I saw him on the tower. He waved and struck five. It was three.'},{false,'There was a man with a ginger beard on the tower.'}},
{{false,'The tower book'},{false,'The signature is his, the time is any.'},{false,'By the book he lay in hospital on those days.'}},{{false,'The watchmaker'},{false,'He brought me the hands and asked me to "forget".'},{false,'The clock broke by itself. I reported it, the mayor has the paper.'}}}},
}x.CASES=a_
local cV={{false,'Three children at home and a granny with a temper. Nobody in the family has been in court before.'},{false,'The damage has been paid for, and a pie was added.'},{false,'The whole town signed a letter asking for mercy. One signature is a paw.'}}
local cK={{false,'It is the third time. The other two files lie here, in a thicker folder.'},{false,'The victim was left without winter wood or faith in people.'},{false,'There was laughter at the questioning. The record confirms it was loud.'}}
local cU={{false,'An ordinary life, an ordinary debt at the shop, an ordinary cat.'}}local b5={{false,'Let off with a warning'},{false,'A fine'},{false,'Corrective labour'},{false,'Prison'}}
local cJ={{false,'Repeats it word for word and looks straight at you.'},{false,'Takes offence but does not stumble.'},{false,'Adds a detail, and the detail fits.'}}
local cP={{false,'Mixes up the day, then the hour, then the courtroom.'},{false,'Blushes and asks for water. The third glass.'},{false,'Suddenly recalls having stood with his back turned.'}}
local cT={{false,'It is forged: the ink still smells.'},{false,'Genuine. The stamp, the date, the greasy spot, all in place.'}}local cW={['1:4']=1,['2:2']=1,['2:3']=1,['3:3']=1,['5:4']=1,['7:3']=1,['8:3']=1}
w.judge={name={false,'In court'},at={438,64}}aO.add('judge',w.judge.name,{false,'Decide whether the person is guilty and choose a fitting sentence.'},{false,'You have fewer moves than you would like. Hearing a witness takes a move, and so does pressing them. Some of the four are lying: pressed, they stumble. The fifth paper tells the circumstances.'},
{false,'The law suggests the usual sentence. Mitigating circumstances make it one step lighter, aggravating ones one step harsher. A mistake about guilt is the worst.'})
function w.judge.new(a,R)a.n=r(#a_);if x.lastCase==a.n then a.n=a.n%#a_+1 end;x.lastCase=a.n
a.g=r(100)<=55 and 1 or 0
a.lie,a.s={},{}local bR=R==1 and 1 or R==2 and r(2)or 2
while bR>0 do local c=r(4);if not a.lie[c]then a.lie[c]=1;bR=bR-1 end end
for c=1,4 do a.lie[c]=a.lie[c]or 0;a.s[c]=0 end;a.s[5]=0
a.cir=r(5);a.cir=a.cir<=2 and-1 or a.cir<=4 and 1 or 0;a.ct=r(3);a.left=6;a.lv=R;a.r=r(3)a.eye=r(100)<=20+af.s(6)*7 and 1 or 0
end
function w.judge.right(a)return ad(1+a_[a.n][4]+a.cir,1,4)end
function w.judge.ask(a,c)if a.s[c]>=(c==5 and 1 or 2)then return end
if a.left<=0 then b.err=d(false,'Time is up: you must decide.');return end
a.s[c]=a.s[c]+1;a.left=a.left-1
end
function w.judge.rule(a,u)if u==9 then U(1,d(false,'The case went back to the detective. The detective hung his hat up again and sighed.'));return end
local L=u>0 and math.abs(u-w.judge.right(a))or 0
if a.g==1 and u==0 then U(0,d(false,'You let the guilty one go. In the evening flowers came from them, and that is the worst part.'))
elseif a.g==0 and u>0 then U(0,d(false,'You convicted an innocent person. A week later the real one was found, but the letter from the family came first.'))elseif u==0 then U(3,d(false,'Not guilty. They looked for their hat a long time, though it was in their hands.'))
else U(L==0 and 3 or L==1 and 2 or 1,L==0 and d(false,'Guilty, and the sentence fits. The room rose in silence, even those who had slept.')or u>w.judge.right(a)and d(false,'Guilty, but you were too hard. The paper will write "an iron hand".')or d(false,'Guilty, but got off lightly. There was a wink for the stenographer.'))end
end
local function cb(m,h,dd)b.box(8,h,104,118);b.Face.who(10,h+2,1,{name=E(m[1]),fem=m[2],age=m[3]},dd)b.bold(122,h+2,E(m[1]),300,21)end
function w.judge.draw(a,h)local m=a_[a.n]cb(m,72,2)b.wrapAt(E(m[5]),122,102,346,22,4)if a.vote then
b.wrap(d(false,'The law usually suggests: ')..b.lower(E(b5[1+m[4]]))..'. '..(a.s[5]>0 and(a.cir<0 and d(false,'The circumstances are mitigating.')or a.cir>0 and d(false,'The circumstances are aggravating.')or d(false,'There are no special circumstances.'))or d(false,'You did not learn the circumstances.')),200,444,24,3)
b.btn(8,280,464,58,d(false,'Not guilty'),O(function()w.judge.rule(a,0)end))b.text(16,348,d(false,'Guilty:'),448,19)for c=1,4 do b.btn(8,374+(c-1)*56,464,50,E(b5[c]),O(function()w.judge.rule(a,c)end))end
b.btn(8,602,228,50,d(false,'Back to the police'),O(function()w.judge.rule(a,9)end))
b.btn(244,602,228,50,d(false,'Think again'),O(function()a.vote=nil end))return
end
local J=198
for c=1,5 do
local i,G=a.s[c],m[6][c]local bG=cW[a.n..':'..c]b.card(8,J,464,72,(i==0 or i==1 and c<5)and O(function()w.judge.ask(a,c)end)or nil)
if c==5 then
b.bold(18,J+6,d(false,'A note on circumstances'),330,18)b.wrapAt(i==0 and d(false,'Read it · 1 move')or E((a.cir<0 and cV or a.cir>0 and cK or cU)[a.cir==0 and 1 or a.ct]),18,J+29,444,20,2)else
b.bold(18,J+6,E(G[1]),300,18)
if i==0 then b.wrapAt(bG and d(false,'Examine · 1 move')or d(false,'Hear · 1 move'),18,J+29,444,20,2)elseif i==1 then
b.wrapAt(E(G[(a.g==1)==(a.lie[c]==0)and 2 or 3]),18,J+29,444,20,2)b.text(306,J+7,a.eye==1 and a.lie[c]==1 and not bG and d(false,'looks away · press')or bG and d(false,'check · 1 move')or d(false,'press · 1 move'),156,14,true)
else
b.text(306,J+7,(a.g==1)==(a.lie[c]==0)and d(false,'says: guilty')or d(false,'says: not guilty'),156,14,true)b.wrapAt(bG and E(cT[a.lie[c]==1 and 1 or 2])or E((a.lie[c]==1 and cP or cJ)[(a.r+c)%3+1]),18,J+29,444,20,2)
end
end
J=J+76
end
b.bold(16,584,d(false,'Moves: ')..a.left,110,20)b.text(126,586,a.lv==1 and d(false,'one of the four is lying')or a.lv==2 and d(false,'one or two of the four are lying')or d(false,'two of the four are lying'),340,17)
b.btn(8,612,464,52,d(false,'Give the verdict'),O(function()a.vote=1 end))end
local a3={{1,{false,'The witness saw it all from the window. The window, true, looks onto another street.'}},
{1,{false,'The witness knew the voice. She hears with the left ear and stood on the right.'}},{1,{false,'The watchman swears he was awake. The record was made from his words, after his sleep.'}},
{1,{false,'A neighbour saw the accused at night by the moon. No moon was due that night.'}},{1,{false,'The cabman remembered the face. He remembers everyone who owes him money.'}},
{2,{false,'A glove with the accused\'s initials was found on the spot.'}},{2,{false,'The day before the accused bought a rope, a sack and a lantern.'}},
{2,{false,'After the event the accused did not leave home for three days.'}},{2,{false,'In the pocket there was a plan of the building, drawn by hand.'}},
{2,{false,'At the questioning the accused twice named a different hour.'}},{3,{false,'The accused admits taking bread and a blanket. The law is one for all.'}},
{3,{false,'Yes, the accused went back for the dog and so was caught. It changes nothing.'}},{3,{false,'The family is crying in the third row. Please pay no attention.'}},
{3,{false,'The accused asks for forgiveness. The prosecution is not authorised to forgive.'}},{3,{false,'The accused is eighteen years and two days old. An adult, then.'}},
{4,{false,'At school the accused had a bad mark for conduct.'}},{4,{false,'The accused\'s uncle played cards and, they say, won.'}},{4,{false,'The accused does not like the opera. Draw your conclusions.'}},
{4,{false,'Look at that moustache. Honest people do not wear such a thing.'}},{4,{false,'There is too much crime in this town, and somebody must answer for it.'}},
}x.CLAIM=a3
local by={{false,'Question the witness'},{false,'Explain it simply'},{false,'Speak to the heart'},{false,'Object: not relevant'}}local cR={{false,'The witness gets lost in streets, windows and his own name.'},{false,'The explanation is so simple that the prosecutor wrote it down.'},{false,'The third juror took out a handkerchief, the seventh asked to borrow it.'},{false,'The judge agreed. The prosecutor missed his chair.'}}
local cQ={{false,'The witness proved firmer than you. The room noticed.'},{false,'The longer you explained, the guiltier it sounded.'},{false,'The jurors looked at the clock. All at once.'},{false,'Overruled. The judge asked you not to make a noise.'}}
local cO={{false,'The jurors are pedantic today: they like it when someone is caught out.'},{false,'The jurors are craftsmen today: they like a clear explanation.'},{false,'The jurors are soft today: half of them came with grandchildren.'},{false,'The jurors are in a hurry today: they like it when the needless is cut away.'}}
w.plead={name={false,'For the defence'},at={438,64}}aO.add('plead',w.plead.name,{false,'Win over at least seven of the twelve jurors.'},{false,'The prosecutor makes five points. Choose an answer to each: question a weak witness, explain a suspicious thing, answer cruelty with a word about the person, object to what is beside the point. A right answer brings two jurors, a wrong one loses one. Once you may confer: two wrong answers drop out.'},
{false,'The jurors have a taste, written above: the favourite answer, if right, brings three. Ten votes or more is a brilliant win.'})
function w.plead.new(a,R)a.c,a.j,a.i,a.like,a.n={},4-R,1,r(4),r(#a_)local ao,bO={},{}while#a.c<5 do local c=r(#a3);local D=a3[c][1];if not ao[c]and(bO[D]or 0)<2 then ao[c]=1;bO[D]=(bO[D]or 0)+1;a.c[#a.c+1]=c end end
end
function w.plead.reply(a,c)local cx=a3[a.c[a.i]][1]==c
local p=cx and(c==a.like and 3 or 2)or(r(100)<=af.s(5)*5 and 0 or-1)a.j=ad(a.j+p,0,12);a.msg=E((cx and cR or cQ)[c]);a.i=a.i+1;a.two=nil
if a.i>5 then
local G=a.j
U(G>=10 and 3 or G>=7 and 2 or G>=5 and 1 or 0,a.msg..' '..d(false,'Jurors for you: ')..G..'. '..(G>=7 and d(false,'Not guilty! The room roars, the judge looks for the hammer.')or G>=5 and d(false,'Guilty, but deserving mercy.')or d(false,'Guilty. You took a long time gathering your papers.')))
end
end
function w.plead.confer(a)if a.ask then return end
local D,at=a3[a.c[a.i]][1],{}for c=1,4 do if c~=D then at[#at+1]=c end end
table.remove(at,r(3));a.ask=1;a.two={at[1],at[2]}end
function w.plead.draw(a,h)local m=a_[a.n]cb(m,72,a.j>=7 and 1 or a.j>=4 and 2 or 3)
b.wrapAt(E(cO[a.like]),122,102,346,21,4)k.show('jury'..a.j,8,210,471,304,function()k.solid(8,297,463,5)for c=1,12 do
local e,o=48+(c-1)%6*76,c<=6 and 263 or 232;if c>6 then e=e+20 end
local ci=c<=a.j
if c<=6 then k.box(e-30,283,60,14)end
k.ball(e,o,13,ci and 1 or 2)
k.shape({e-20,o+34,e-15,o+17,e+15,o+17,e+20,o+34},ci and 1 or 2)end
end)b.text(16,302,d(false,'For you: ')..a.j..d(false,' of 12, seven are needed')..d(false,' · point ')..Z(5,a.i)..d(false,' of 5'),448,18)local J=328
if a.msg then J=b.wrap(a.msg,J,444,21,2)+6 end
b.bold(16,J,d(false,'The prosecutor:'),300,18)b.wrap(E(a3[a.c[Z(5,a.i)]][2]),J+24,444,23,3)for c=1,4 do
local dg=a.two and(a.two[1]==c or a.two[2]==c)local t=470+(c-1)*38
if dg then b.text(20,t+7,E(by[c])..d(false,': will not help'),440,17)else b.btn(8,t,464,35,E(by[c]),O(function()w.plead.reply(a,c)end))end
end
if not a.ask then b.btn(8,626,464,38,d(false,'Confer with your client · once'),O(function()w.plead.confer(a)end))end
end
x.ROLE[18],x.ROLE[114],x.ROLE[115],x.ROLE[19]='plead','plead','judge','judge'x.CALL.judge={false,'Today\'s case: four witnesses, and somebody will lie. The courtroom is full, and so is the buffet.'}
x.CALL.plead={false,'The jurors have sat down and your client holds you by the sleeve. The prosecutor sharpens his pencil.'}x.THANKS.judge={false,'Both bowed to you in the street: the one you convicted and the one you did not. They say it was fair.'}
x.THANKS.plead={false,'Your former client opened a shop and named a pie after you. A cabbage pie.'}N.GAME.judge,N.GAME.plead={false,'a trial'},{false,'a defence'}
N.JOB[#N.JOB+1]={'jury',{false,'Juror for a day'},{false,'Eleven people already agree. You are the twelfth, and they want their lunch.'},'judge',180,8,0.7,14}
N.NAMES.own_case={false,'Your own case'}function N.ENDS.own_case(a,K)local a0=aT.legalCase;if not a0 then return''end
a0.speech=({-6,6,16,26})[K+1]return K==0 and d(false,'The judge wrote "persists" and underlined it.')or d(false,'The speech was added to the file. It will help on the day of the hearing.')
end
function aT.defend()local a0=aT.legalCase
if not a0 or a0.speech then return false end
if b.person.energy<20 then b.err=d(false,'You need 20 energy.');return false end
if not b.Week.spend(120)then return false end
return z.tx(function()b.person.energy=b.person.energy-10;return x.gig('plead',{id='own_case',lv=a0.prisonDays>30 and 3 or a0.prisonDays>10 and 2 or 1,back='law',hard=1})end)
end
z.reg('court',{reset=function()x.lastCase=nil end})
end
do
local b=z.V
local ae,Z,H,S,ad,aq=z.math.fl,z.math.min,z.math.max,z.math.round,z.math.clamp,z.math.abs
local d,x,k,aO,af,av=b.L,b.Hands,b.Pen,b.Rules,b.Odds,b.Scene
local w,U,O,r=x.G,x.finish,x.act,av.dice
local Y,az,N,bx,aT=b.World,b.Hero,b.Gigs,b.Past,b.EduLaw
local function E(u)return d(u[1],u[2])end
local function a1()return b.elapsed or 0 end
local A,v={},{}b.Army,b.Maim=A,v
local a4={arm={{false,'A lost arm'},{false,'Strength and agility are lower by 2. Heavy work and the wheel are closed until there is an artificial arm.'},{{1,2},{3,2}}},
leg={{false,'A lost leg'},{false,'Agility and stamina are lower. Every step is twice as hard, easier with an artificial leg.'},{{3,2},{2,1}}},eye={{false,'A lost eye'},{false,'Perception is lower by 2. No driving for a living and no ranks.'},{{6,2}}},
blind={{false,'Blindness'},{false,'Perception is lower by 4. Only work where one listens and speaks: school, radio, telephone, music, the town hall. No driving.'},{{6,4}}},
}v.KIND=a4
for c,L in pairs(a4)do b.Story.TRAITS[c]={L[1],L[2]}end
function v.has(f,c)local D=f and f.traits;return D and D[c]or nil end
function v.any(f)for c in pairs(a4)do if v.has(f,c)then return true end end return false end
function v.give(f,c,aL,ds)local D=f.traits
if c=='eye'and D.eye then c='blind'end
if c=='deaf'or c=='shell'or c=='lame'then D[c]=D[c]or true
else
if D[c]then return nil end
D[c]=1
for C,m in ipairs(a4[c][3])do f.stats[m[1]]=H(1,f.stats[m[1]]-m[2])end
end
f.health=H(8,f.health-15);f.mood=ad((f.mood or 60)-25,0,100);f.stress=ad((f.stress or 0)+25,0,100)
if ds then f.pension=H(f.pension or 0,S((b.Civic.meanWeeklyWage(Y.Cities()[Y.S(b.hero)or f.startCid or 1])or 20)*0.35))end
local i=(aL and aL..' 'or'')..E(b.Story.TRAITS[c][1])..d(false,': this is for life.')bx.add(i,true);b.log(d(false,'Lasting injury'),i)
local B=b.Jobs.current
if B and not A.f then local ak=v.unfit(f,B.roleId,B.craftId,B.load);if ak then b.Jobs.quit();i=i..' '..d(false,'The job had to go.')end end
if not A.f then av.push('maimed',{n=i})end
return i
end
local cI={[91]=1,[112]=1,[94]=1,[72]=1,[73]=1,[92]=nil}
function v.unfit(f,aJ,a7,bS)local bA,bQ,cg,cc=v.has(f,'arm'),v.has(f,'leg'),v.has(f,'eye'),v.has(f,'blind')if cc and not(cI[aJ]or a7==25 or a7==13 or a7==16 or a7==15)then return d(false,'it needs eyesight')end
if cg and(a7==19 or aJ==60)then return d(false,'nobody with one eye is put at the wheel')end
if bA and(aJ==14 or aJ==15 or aJ==72 or aJ==50)then return d(false,'it needs both hands')end
if bA==1 and((bS or 1)>=2 or a7==19 or aJ==60)then return d(false,'it cannot be done without an artificial arm')end
if bQ==1 and(bS or 1)>=2 then return d(false,'nobody can stand all day without an artificial leg')end
if(bA or bQ)and(bS or 1)>=3 then return d(false,'too heavy')end
if(bA or bQ or cg or cc)and aJ and aJ>=116 and aJ<=118 then return d(false,'not taken into the ranks')end
end
function v.noWheel(f)return v.has(f,'blind')and d(false,'You cannot see the road. There are tickets, lifts and friends.')or v.has(f,'arm')==1 and d(false,'One hand cannot hold the wheel. You need an artificial arm.')or nil end
function v.step(f)return(v.has(f,'leg')==2 and 1.3 or v.has(f,'leg')and 2 or 1)*(v.has(f,'blind')and 1.4 or 1)end
function v.price()return H(12,S((b.Civic.meanWeeklyWage(Y.Cities()[Y.S(b.hero)or 1])or 20)*1.6))end
function v.aid(c)local f,p=b.person,v.price()
local bh=f.vet and true
if not bh and f.cash<p then b.err=d(false,'You need ')..b.dollars(p)..'.';return false end
if not b.Week.spend(180)then return false end
return z.tx(function()if not bh then f.cash=f.cash-p end
f.traits[c]=2;for C,m in ipairs(a4[c][3])do f.stats[m[1]]=Z(10,f.stats[m[1]]+1)end
b.Body.msg=c=='arm'and d(false,'The artificial arm creaks and is the first to shake hands. You will get used to it in a week.')or d(false,'The artificial leg knocks louder than a boot. But you walk by yourself.')
return true
end)end
function v.sight()local f,p=b.person,v.price()*2
if f.cash<p then b.err=d(false,'You need ')..b.dollars(p)..'.';return false end
if not b.Week.spend(300)then return false end
return z.tx(function()f.cash=f.cash-p
if r(100)<=(b.year>=1970 and 93 or 75)then f.traits.blind,f.cat=nil,nil;f.stats[6]=Z(10,f.stats[6]+3);b.Body.msg=d(false,'The bandage came off. The first thing you saw was a pair of glasses and a smile above them.');bx.add(d(false,'Sight came back.'),true)
else b.Body.msg=d(false,'It did not help. The doctor washed his hands for a long time in silence.')end
return true
end)end
function v.rows(f,h)for C,c in ipairs({'arm','leg'})do if v.has(f,c)==1 then
b.btn(8,h,464,52,(c=='arm'and d(false,'An artificial arm · ')or d(false,'An artificial leg · '))..(f.vet and d(false,'free for a veteran')or b.dollars(v.price())),function()v.aid(c)end);h=h+58
end end
if v.has(f,'blind')and f.cat and b.year>=1950 then b.btn(8,h,464,52,d(false,'Eye surgery · ')..b.dollars(v.price()*2),v.sight);h=h+58 end
return h
end
av.add({maimed={big=true,must=true,t={false,'Another life'},x={false,'{n} For the first week everybody whispers as if you were asleep. Then both they and you grow tired of it.'},o={
{{false,'Learn everything again'},{mood=8,stress=-8,energy=-12},{false,'On the third day you tied your shoelace. On the tenth, somebody else\'s.'}},{{false,'Find others like you and talk'},{mood=14,stress=-14},{false,'There was a whole café of them. Their jokes make the healthy blush.'}},
{{false,'Draw the curtains'},{mood=-8,stress=6},{false,'A week later a neighbour opened the curtains. Without knocking, with soup.'}}}},pension_first={t={false,'A pension'},x={false,'A paper with three stamps has come: you have a disability pension. In the box "cause" somebody wrote in a fine hand: "The country".'},o={{{false,'Sign for it'},{mood=5},{false,'The money will come every week.'}}}}})
local function dt(f)if not f.alive then return end
if f.pension then f.cash=f.cash+f.pension;if not f.pen1 then f.pen1=1;av.push('pension_first')end end
if b.noEvents then return end
if az.age(f)>=60 and not f.traits.blind and b.Body.lot(0.045)then
f.cat=1;v.give(f,'blind',d(false,'The world clouded year after year like an old mirror, and one morning it went out.'))
end
A.week(f)end
local aN,aE,aP,P,au,aj=64,44,16,96,7,8
w.soldier={name={false,'The battlefield'},at={440,480}}aO.add('soldier',w.soldier.name,{false,'Reach the enemy trench at the top. Preferably alive and not alone.'},
{false,'In a move you step to a neighbouring square. Hatching shows where the machine gun will fire this move, a circle where a shell will fall. In a crater bullets do not reach you, a shell does. Lying down you are harder to hit. Tap a machine gun: close up you throw a grenade, from afar you shoot and it falls silent for a move. Tap a wounded comrade beside you to bandage them. Wire takes a move to cut.'},
{false,'Three wounds and you are carried off the field. A bad wound may last for life. The attack ends at dusk.'})local function as(e,h)return e+(h-1)*au end
local function cv(a,e,h)for c,y in ipairs(a.ne)do if y[1]==e and h==1 and y[2]==1 then return c end end end
local function ct(a,e,h)for c,j in ipairs(a.fr)do if j[1]==e and j[2]==h then return c end end end
function w.soldier.aim(a)a.aim,a.sh={},{}for c,y in ipairs(a.ne)do
if y[2]==1 then
if y[3]>0 then y[3]=y[3]-1
else
local bp,cD=a.x,a.y
if r(5)<=2 and#a.fr>0 then local j=a.fr[r(#a.fr)];if j[3]==1 then bp,cD=j[1],j[2]end end
if r(2)==1 then for h=2,aj do a.aim[as(bp,h)]=c end;if a.lv>1 then local i=bp+(r(2)==1 and 1 or-1);if i>=1 and i<=au then for h=2,aj do a.aim[as(i,h)]=c end end end
else local l=ad(cD-r(2)+1,2,aj);for e=H(1,bp-2),Z(au,bp+2)do a.aim[as(e,l)]=c end end
end
end
end
for C=1,a.lv do if r(3)>1 then local e,h=ad(a.x+r(5)-3,1,au),ad(a.y+r(4)-3,2,aj-1);a.sh[#a.sh+1]=as(e,h)end end
end
function w.soldier.new(a,R)
a.lv,a.m,a.ne,a.fr,a.gr,a.t,a.hit,a.sv,a.low=R,{},{},{},2,17-R,0,0,nil
for h=1,aj do for e=1,au do a.m[as(e,h)]=h>1 and h<aj and(r(100)<=24 and 1 or r(100)<=13 and 2 or 0)or 0 end end
a.x,a.y=4,aj
local bh={1,2,3,4,5,6,7}for C=1,R+1 do local c=r(#bh);a.ne[#a.ne+1]={table.remove(bh,c),1,0}end
for c=1,3 do a.fr[c]={({2,3,6})[c],aj,1}end
w.soldier.aim(a)end
local function cF(a,aL)a.hit=a.hit+1
a.msg=aL
if a.hit>=3 then U(0,d(false,'After that you remember only the sky and somebody\'s hands under your arms.'));return true end
end
local cL={{false,'Something burned your shoulder. Bearable, and you can still fight.'},{false,'A blow in the side. The flask took half of it.'}}local function aG(a)
if a.stars then return end
local q=as(a.x,a.y)local cs=a.low
for C,i in ipairs(a.sh)do
if i==q and not a.stars then if r(100)<=(a.m[q]==1 and 55 or cs and 60 or 85)then if cF(a,d(false,'A shell fell close. The earth reared up and sat on you.'))then return end end end
for C,j in ipairs(a.fr)do if j[3]==1 and as(j[1],j[2])==i and r(100)<=65 then j[3]=0 end end
if i>au and i<=au*(aj-1)then a.m[i]=1 end
end
if a.aim[q]and a.m[q]~=1 and a.y<aj then
if r(100)<=ad((cs and 32 or 78)-(af.s(3)-5)*4,10,92)then if cF(a,E(cL[Z(2,a.hit+1)]))then return end else a.msg=a.msg or d(false,'The bullets passed close by, with great interest.')end
end
for C,j in ipairs(a.fr)do if j[3]==1 and j[2]>1 then
local n=as(j[1],j[2])if a.aim[n]and a.m[n]~=1 and j[2]<aj and r(100)<=45 then j[3]=0
else
local al=j[2]-1
if al==1 and cv(a,j[1],1)then
elseif not ct(a,j[1],al)and not(j[1]==a.x and al==a.y)and r(10)<=(a.m[n]==1 and 5 or 8)and a.m[as(j[1],al)]~=2 then j[2]=al
elseif a.m[as(j[1],al)]==2 and r(2)==1 then a.m[as(j[1],al)]=0 end
end
end end
a.low=nil;a.t=a.t-1
if a.y==1 then
local al=0;for C,j in ipairs(a.fr)do if j[3]==1 then al=al+1 end end
local p=(a.hit==0 and 2 or a.hit==1 and 1 or 0)+(al>=2 and 1 or 0)+(a.sv>0 and 1 or 0)U(p>=3 and 3 or p>=1 and 2 or 1,d(false,'The trench is taken. There was tea in it, still warm, and a letter in a foreign language. Comrades on their feet: ')..al..d(false,' of 3.'));return
end
if a.t<=0 then U(1,d(false,'It grew dark. Both sides went back to where they had begun, and both called it a success.'));return end
w.soldier.aim(a)end
function w.soldier.tap(a,e,h)
a.msg=nil
local y=cv(a,e,h)if y then
local m=a.ne[y]if H(aq(e-a.x),aq(h-a.y))<=2 and a.gr>0 then a.gr=a.gr-1
if r(100)<=70+af.s(3)*3 then m[2]=0;for q,c in pairs(a.aim)do if c==y then a.aim[q]=nil end end;a.msg=d(false,'The grenade fell true. The gun fell silent for good.')else a.msg=d(false,'The grenade went over. One could hear their surprise.')end
elseif r(100)<=42+af.s(6)*5 then m[3]=1;for q,c in pairs(a.aim)do if c==y then a.aim[q]=nil end end;a.msg=d(false,'The gunner ducked. A move of silence.')else a.msg=d(false,'Missed. The gunner waved.')end
return aG(a)end
local j=ct(a,e,h)if H(aq(e-a.x),aq(h-a.y))>1 then b.err=d(false,'Only to a neighbouring square.');return end
if j then
if a.fr[j][3]==0 then a.fr[j][3]=1;a.sv=a.sv+1;a.msg=d(false,'Bandaged. He said he owed you a beer.');return aG(a)end
b.err=d(false,'One of yours is there.');return
end
if e==a.x and h==a.y then a.low=1;return aG(a)end
if a.m[as(e,h)]==2 then a.m[as(e,h)]=0;a.msg=d(false,'The wire rang and parted.');return aG(a)end
a.x,a.y=e,h;aG(a)
end
local function cj(e,h,bL,c1)if c1 then b.ink(e-13,h+8,26,4);b.box(e-18,h+4,9,8);b.line(e-4,h-8,e+4,h-8);b.line(e,h-12,e,h-4);return end
local f={e-12,h-2,e-10,h-10,e-4,h-15,e+4,h-15,e+10,h-10,e+12,h-2,e-12,h-2}b.cut(e-12,h-15,24,32)if bL then b.ink(e-10,h-10,21,8);b.ink(e-5,h-14,11,4);b.ink(e-9,h+7,19,9)else b.box(e-9,h+7,19,9)end
b.g:polyline(f);b.box(e-6,h-2,13,9)end
function w.soldier.draw(a,h)local aa=b.oy;b.oy=0
b.box(aP-2,P-2,aN*au+4,aE*aj+4);b.box(aP-3,P-3,aN*au+6,aE*aj+6)for c,J in ipairs({P+aE-7,P+aE*(aj-1)+4})do
local f={};for m=0,14 do f[#f+1]=aP+m*32;f[#f+1]=J+(m%2)*4 end;b.g:polyline(f);for s=1,#f,2 do f[s+1]=f[s+1]+3 end;b.g:polyline(f)
end
for J=1,aj do for e=1,au do
local q=as(e,J);local F,u=aP+(e-0.5)*aN,P+ae((J-0.5)*aE)if a.aim[q]and J<aj then for m=0,5 do b.line(F-30+m*10,u+20,F-20+m*10,u-20)end end
if a.m[q]==1 then local f,l={},{};for m=0,10 do local n=m*0.6283;f[#f+1]=S(F+math.cos(n)*25);f[#f+1]=S(u+3+math.sin(n)*14);l[#l+1]=S(F+math.cos(n)*17);l[#l+1]=S(u+5+math.sin(n)*8)end;b.cut(F-17,u-6,34,18);b.g:polyline(f);b.g:polyline(l)
elseif a.m[q]==2 then for m=-1,1 do b.line(F+m*18-8,u-8,F+m*18+8,u+8);b.line(F+m*18+8,u-8,F+m*18-8,u+8)end;b.line(F-28,u,F+28,u)end
end end
for C,i in ipairs(a.sh)do local e,J=(i-1)%au+1,ae((i-1)/au)+1;local F,u=aP+(e-0.5)*aN,P+ae((J-0.5)*aE);for l=17,18 do local f={};for m=0,12 do f[#f+1]=S(F+math.cos(m*0.5236)*l);f[#f+1]=S(u+math.sin(m*0.5236)*l)end;b.g:polyline(f)end;b.ink(F-2,u-21,4,8);b.ink(F-2,u+14,4,8);b.ink(F-22,u-2,8,4);b.ink(F+14,u-2,8,4)end
for C,y in ipairs(a.ne)do local F,u=aP+(y[1]-0.5)*aN,P+aE/2
if y[2]==1 then b.ink(F-20,u-8,40,14);b.cut(F-12,u-3,24,4);b.ink(F-3,u+4,6,12);if y[3]>0 then b.cut(F-18,u-6,36,3)end else b.line(F-18,u-8,F+18,u+8);b.line(F+18,u-8,F-18,u+8)end
end
for C,j in ipairs(a.fr)do cj(aP+(j[1]-0.5)*aN,P+ae((j[2]-0.5)*aE),false,j[3]==0)end
cj(aP+(a.x-0.5)*aN,P+ae((a.y-0.5)*aE),true)for J=1,aj do for e=1,au do b.hit(aP+(e-1)*aN,P+(J-1)*aE,aN,aE,O(function()w.soldier.tap(a,e,J)end),e..':'..J)end end
b.oy=aa
b.bold(16,446,d(false,'Wounds: ')..a.hit..d(false,' of 3'),170,18);b.text(186,447,d(false,'until dusk ')..a.t..d(false,' · grenades ')..a.gr,240,17)
b.wrap(a.msg or d(false,'You wear the black helmet. Hatching: fire is coming here now. A circle: a shell will fall here.'),474,410,23,3)b.btn(8,552,228,56,d(false,'Lie down'),O(function()a.msg=nil;a.low=1;aG(a)end))
b.btn(244,552,228,56,d(false,'Crawl back'),O(function()U(0,d(false,'You went back to your own trench. Nobody said anything, and one could hear it.'))end))end
local bI={{{false,'field'},0},{{false,'wood'},1},{{false,'hill'},2},{{false,'river'},1},{{false,'town'},2}}w.command={name={false,'The staff map'},at={440,64}}aO.add('command',w.command.name,{false,'Break the front in one place, or push it back by the end of the sixth day.'},
{false,'The enemy is at the top, you are at the bottom. Choose a sector and give orders, three a day. The number on a flag is battalions; the enemy shows a question mark until you scout. Scouting shows the strength, and with an arrow where the enemy is about to strike. Defence is easier: a hill or a town gives two, a wood or a river one, trenches one more.'},
{false,'At night the orders are carried out. Strengths are compared, with a little luck. Three steps forward in one sector is a breakthrough and victory, three steps back a rout. Behind every battalion stand a thousand people.'})
function w.command.plan(a)local ar,aD
for c,i in ipairs(a.s)do i.hit=nil;local p=i.e-i.u-(i.p>0 and-1 or 0)-bI[i.t][2]*0.5+r(3);if i.e>=2 and(not aD or p>aD)then ar,aD=c,p end end
if ar and(aD>=1 or r(3)>1)then a.s[ar].hit=1 end
if a.lv==3 and r(2)==1 then local c=r(5);if a.s[c].e>=3 then a.s[c].hit=1 end end
end
function w.command.new(a,R)a.lv,a.s,a.r,a.o,a.d,a.gun,a.lost,a.sel,a.log=R,{},4,3,1,3,0,3,{}for c=1,5 do a.s[c]={u=2,e=2+(r(3)==1 and 1 or 0)-(r(4)==1 and 1 or 0),p=0,t=r(5)}end
for C=1,R do local i=a.s[r(5)];i.e=i.e+1 end
a.er=1+R
w.command.plan(a)
end
local cS={add=function(a,i)if a.r<1 then return d(false,'The reserve is empty.')end;if i.u>=6 then return d(false,'No room for more here.')end;a.r=a.r-1;i.u=i.u+1 end,back=function(a,i)if i.u<1 then return d(false,'Nobody is here.')end;a.r=a.r+1;i.u=i.u-1;i.atk=nil end,
see=function(a,i)if i.see then return d(false,'This has been scouted.')end;i.see=1 end,gun=function(a,i)if a.gun<1 then return d(false,'The shells have run out.')end;a.gun=a.gun-1;i.e=H(0,i.e-1);i.fire=1;i.see=1 end,dig=function(a,i)if i.dig then return d(false,'Trenches are dug here.')end;if i.u<1 then return d(false,'Nobody is here.')end;i.dig=1;i.atk=nil end,
atk=function(a,i)if i.atk then return d(false,'The order is given.')end;if i.u<1 then return d(false,'Nobody is here.')end;i.atk=1 end,}function w.command.order(a,aa)if a.o<1 then b.err=d(false,'No more orders today: let the night come.');return end
local ak=cS[aa](a,a.s[a.sel]);if ak then b.err=ak;return end
a.o=a.o-1
end
function w.command.night(a)local aF={}local function bl(c)return d(false,'Sector ')..c..': 'end
local co=S((af.s(4)-5)/3)for c,i in ipairs(a.s)do
local ck=bI[i.t][2]if i.atk then
local n,L=i.u+r(3)-1+(i.fire and 1 or 0)+H(0,co),i.e+(i.hit and 0 or ck)+r(3)-1
if i.e==0 or n>L then i.p=i.p+1;i.e=H(0,i.e-1);if i.e>0 and r(3)==1 then i.u=i.u-1;a.lost=a.lost+1 end;i.dig=nil;aF[#aF+1]=bl(c)..d(false,'moved forward.')
else local p=L-n>=3 and 2 or 1;p=Z(p,i.u);i.u=i.u-p;a.lost=a.lost+p;if n==L then i.e=H(0,i.e-1)end;aF[#aF+1]=bl(c)..d(false,'the attack failed.')end
elseif i.hit then
local n,L=i.e+r(3)-1,i.u>0 and i.u+ck+(i.dig and 1 or 0)+r(3)-1+H(0,co)or 0
if i.u==0 then i.p=i.p-2;aF[#aF+1]=bl(c)..d(false,'the enemy walked through an empty place.')elseif n>L then i.p=i.p-1;i.u=i.u-1;a.lost=a.lost+1;i.dig=nil;aF[#aF+1]=bl(c)..d(false,'fell back.')else i.e=H(0,i.e-1);aF[#aF+1]=bl(c)..d(false,'the blow was beaten off.')end
end
i.atk,i.fire=nil,nil
end
if a.er>0 and r(3)>1 then a.er=a.er-1;local a9=1;for c,i in ipairs(a.s)do if i.e<a.s[a9].e then a9=c end end;a.s[a9].e=a.s[a9].e+1;if a.s[a9].see then a.s[a9].see=nil end end
local aX,cE,cr=0,nil,nil
for C,i in ipairs(a.s)do aX=aX+i.p;if i.p>=3 then cE=1 elseif i.p<=-3 then cr=1 end end
local bK=d(false,' Battalions that did not return: ')..a.lost..'.'a.log=aF;a.d=a.d+1;a.o=3;a.sum=aX
if cr then U(0,d(false,'The front is broken. The staff left on carts, and the map was forgotten on the table.')..bK)
elseif cE then U(a.lost<=3 and 3 or 2,d(false,'A breakthrough! The enemy retreats leaving its kitchens. They are still hot.')..bK)elseif a.d>6 then U(aX>=3 and 3 or aX>=1 and 2 or aX>=-1 and 1 or 0,(aX>=1 and d(false,'The line moved forward. On the map it is the width of a pencil.')or aX>=-1 and d(false,'Everything stayed almost where it was. Except the people.')or d(false,'The line went back. A dry telegram came for you.'))..bK)
else w.command.plan(a)end
end
local ap,aU,b8,b9=91,12,250,26
local function db(D,e,h)if D==2 then for c=0,4 do local n,t=e+({-28,-10,8,26,-1})[c+1],h+({0,-5,2,-3,9})[c+1];k.shape({n-8,t+8,n,t-10,n+8,t+8},3)end
elseif D==3 then for c=0,2 do k.path({e-34+c*8,h+10-c*8,e-14+c*4,h-2-c*6,e+14-c*4,h-2-c*6,e+34-c*8,h+10-c*8})end
elseif D==4 then for s=-1,1,2 do k.path({e-45,h+s*5,e-22,h-5+s*5,e,h+3+s*5,e+22,h-5+s*5,e+45,h+s*5})end
elseif D==5 then k.house(e-18,h+10,18,14);k.house(e+14,h+10,22,16)end
end
local function cl(D,e,h)local bF=pcall(db,D,e,h);if not bF and D==5 then for c=0,1 do local n=e-24+c*28;k.shape({n,h+10,n,h-4,n+10,h-12,n+20,h-4,n+20,h+10},3);k.solid(n+7,h+2,6,8)end end end
local function ch(e,h,i,bL)b.cut(e-20,h-13,40,26);b.box(e-20,h-13,40,26);b.box(e-19,h-12,38,24)if bL then b.ink(e-17,h-10,10,20)else b.line(e-18,h-11,e-8,h+11);b.line(e-8,h-11,e-18,h+11);b.line(e-7,h-11,e-7,h+11)end
b.bold(e-6,h-11,i,24,18,true)
end
function w.command.draw(a,h)local aw='';for C,i in ipairs(a.s)do aw=aw..i.t..':'..i.p..','end
b.text(16,70,d(false,'Day ')..a.d..d(false,' of 6 · orders ')..a.o..d(false,' · reserve ')..a.r..d(false,' · salvoes ')..a.gun,420,17)
k.show('staff'..aw,8,112,471,392,function()local f,m={},{}for c,i in ipairs(a.s)do local e,o=aU+(c-1)*ap,b8-i.p*b9;f[#f+1]=e;f[#f+1]=o;f[#f+1]=e+ap;f[#f+1]=o
for s=0,7 do k.path({e+4+s*11,o-2,e+10+s*11,o-10})end
cl(i.t,e+ap/2,o-34);cl(i.t,e+ap/2,o+72)
end
for s=0,2 do local o={};for q=1,#f,2 do o[q],o[q+1]=f[q],f[q+1]+s end;k.path(o)end
for c=1,4 do for s=0,13 do k.path({aU+c*ap,116+s*20,aU+c*ap,124+s*20})end end
k.box(aU-3,113,ap*5+6,278);k.box(aU-1,115,ap*5+2,274)end)local aa=b.oy;b.oy=0
for c,i in ipairs(a.s)do
local e,o=aU+(c-1)*ap+ap/2,b8-i.p*b9
ch(e,ad(o-66,130,360),(i.see)and tostring(i.e)or'?',false)ch(e,ad(o+34,130,374),tostring(i.u),true)if i.dig then for s=0,4 do b.box(e-34+s*14,o+8,13,7)end end
if i.atk then for s=-2,2 do b.line(e+32+s,o+30,e+32+s,o-14)end;for s=0,9 do b.line(e+32-s,o-14+s,e+32+s,o-14+s)end end
if i.hit and i.see then for s=-1,1 do b.line(e-32+s,o-46,e-32+s,o+4)end;for s=0,9 do b.line(e-32-s,o+4-s,e-32+s,o+4-s)end end
if a.sel==c then for s=1,3 do b.box(aU+(c-1)*ap+s,115+s,ap-s*2,274-s*2)end end
b.hit(aU+(c-1)*ap,114,ap,276,O(function()a.sel=c end),'sector '..c)
end
b.oy=aa
local i=a.s[a.sel];local D=bI[i.t]local J=372
b.bold(16,J,d(false,'Sector ')..a.sel..': '..E(D[1])..(D[2]>0 and d(false,', defence +')..D[2]or''),250,18)b.text(266,J+1,i.see and(i.hit and d(false,'the enemy will strike!')or d(false,'the enemy is still'))or d(false,'the enemy is unknown'),200,16)
if#a.log>0 then b.wrap(table.concat(a.log,' '),J+26,444,20,3)else b.wrap(d(false,'Your flags are black, at the bottom. Choose a sector and give an order.'),J+26,444,20,3)end
local cH={{'add',d(false,'Reinforce')},{'back',d(false,'To reserve')},{'see',d(false,'Scout')},{'gun',d(false,'Artillery')},{'dig',d(false,'Dig in')},{'atk',d(false,'Attack')}}
for c,t in ipairs(cH)do b.btn(8+(c-1)%3*156,466+ae((c-1)/3)*52,152,46,t[2],O(function()w.command.order(a,t[1])end))end
b.btn(8,574,464,60,d(false,'Night: carry out the orders'),O(function()w.command.night(a)end))end
local bJ={[116]={false,'private'},[117]={false,'sergeant'},[118]={false,'lieutenant'},[119]={false,'colonel'},[120]={false,'general'}}
function A.war()local _=Y.S(b.hero);for C,ag in ipairs(b.Events.list)do if ag.k=='war'and(ag.co==nil or ag.co==Y.C(b.hero)or ag.cid==_)then return ag end end end
function A.inArmy()local B=b.Jobs.current;return B and B.roleId>=116 and B.roleId<=120 and B.roleId or nil end
function A.locked()return A.f~=nil end
local bw={{{false,'The first week: they teach you to dig. Digging turned out to be the chief military craft.'},{false,'The kitchen fell behind, but the band caught up. You march to music and hunger.'},{false,'There is a new map at headquarters. The old one went to the cook, with stains marking the supplies.'}},
{{false,'Rain for the third week. The boots lead a life of their own and walk by themselves.'},{false,'At night they sang on the other side. A known tune, foreign words.'},{false,'The mail came. Somebody was sent socks, and the whole company discusses them.'}},
{{false,'They say this is the last offensive. They said so last time too.'},{false,'It is spring and a lark sings over no man\'s land. Both sides listen.'},{false,'Somebody planted onions on the parapet. They came up before the order did.'}},
}function A.start(f)if(b.Politics and b.Politics.mayorCid or 0)>0 then b.err=d(false,'A mayor is not called up.');return false end
local aB=A.inArmy()local ak=not aB and v.unfit(f,116,24,3)or(v.has(f,'blind')or f.traits.lame)and d(false,'not taken into the ranks')
if ak then return d(false,'The medical board looked and sighed: ')..ak..d(false,'. You were sent home.')end
if A.f then return''end
local bE,dl=nil,f.cash
if not aB and b.Jobs.current then bE=b.Jobs.current;b.Jobs.quit();bE.shiftsDone,bE.owed=0,0;f.cash=dl end
A.f={r=aB or f.mil or(f.edu or 1)>=4 and 118 or 116,n=1,sum=0,got={},job=bE,debt=f.rentDebt,cid=Y.S(b.hero),q=r(3),was=aB}b.screen='front'return d(false,'You were given boots, a spoon and a number. The boots are small.')
end
local function df(f,c_)local j=A.f
local ag=b.noEvents;b.noEvents=true
local cp,B,cZ=b.Week.newLedger(f),b.Jobs.current,f.cash
if j.was then b.Jobs.current=nil end
for C=1,c_ do
f.satiety=H(f.satiety,60);f.energy=H(f.energy,60);f.illness=0;f.health=H(f.health,45)
cp.stopReason=nil;f.cash,f.rentDebt=H(f.cash,cZ),j.debt
if b.Week.passNight(cp,'dorm')=='dead'then break end
end
if j.was then b.Jobs.current=B end
b.noEvents=ag
end
function A.fighting()local a=x.cur;return a and not a.stars and a.gig and a.gig.id=='front'end
function A.battle()local j,f=A.f,b.person
if not j or j.over then return false end
if A.fighting()then b.screen='hands';return true end
return z.tx(function()df(f,19)if not f.alive then A.f=nil;b.screen='bio_end';return true end
f.energy,f.satiety=90,80
if x.cur and not x.cur.stars then x.cur=nil end
local dh=az.craftLevel(f,24)return x.gig(j.r>=119 and'command'or'soldier',{id='front',lv=ad(j.n-(dh>=45 and 1 or 0),1,3),back='front',hard=1})end)end
local function ce(f,aL)f.alive=false;f.health=0;f.deathCause='violence';f.deathNote=aL;A.f=nil;aT.checkDeathBio()end
local b7={{false,'a medal for bravery'},{false,'a medal for saving a comrade'},{false,'an order, heavy and on a pin'}}N.NAMES.front={false,'At the front'}function N.ENDS.front(a,K)
local j,f=A.f,b.person
if not j then return''end
local T={}j.sum=j.sum+K;j.n=j.n+1;j.q=r(3)f.stress=ad((f.stress or 0)+8,0,100);az.gainCraft(f,24,5+K*2)if a.k=='soldier'then
f.health=H(12,f.health-a.hit*14)if a.hit>=3 and r(100)<=(b.year<1943 and 14 or 9)then ce(f,d(false,'Did not come back from the battlefield.'));return d(false,'The doctors did what they could.')end
local ak=a.hit>=3 and 55 or a.hit==2 and 14 or a.hit==1 and 3 or 0
if r(100)<=ak then
local c=({'arm','leg','eye','lame','shell','deaf','arm','leg','eye','blind'})[r(10)]local i=v.give(f,c,d(false,'Wounded at the front.'),true);if i then T[#T+1]=i;j.home=1 end
elseif a.hit>=3 then T[#T+1]=d(false,'A month in hospital, and you are whole again.');b.Body.hurt(f,r(2)==1 and'cut'or'ribs','')end
if a.sv and a.sv>0 and K>0 then j.med=H(j.med or 0,2)end
if a.hit>=3 and not j.home and r(2)==1 then j.home=1 end
elseif K==0 and r(100)<=5 then ce(f,d(false,'A shell hit the headquarters.'));return d(false,'A shell hit the headquarters.')end
if K==3 then j.med=H(j.med or 0,j.r>=119 and 3 or 1)end
if K>=2 and j.r~=118 and j.r~=120 and r(100)<=(K==3 and 75 or 35)then j.r=j.r+1;T[#T+1]=d(false,'You are promoted: ')..E(bJ[j.r])..'.'elseif K==3 and j.r==118 and(f.edu or 1)>=3 and r(3)==1 then j.r=119;T[#T+1]=d(false,'You were given a regiment: you are a colonel.')end
if j.n>3 or j.home then j.over=1 end
local ag=A.war();if ag then ag.tilt=ad((ag.tilt or 0)+(K-1.5)*(j.r>=119 and 6 or 1.5),-25,25)end
return table.concat(T,' ')end
function A.home()local j,f=A.f,b.person;if not j then return false end
return z.tx(function()f.mil=H(f.mil or 0,j.r);f.cash=f.cash+30+(j.r-115)*15;f.rentDebt=j.debt
f.vet={y=b.year,w=f.vet and not A.war()and f.vet.w or 1,m=j.med and 1 or f.vet and f.vet.m or 0,live=A.war()and 1 or nil}if j.med then az.gainCraft(f,24,4);if j.cid then b.Politics.addFame(j.cid,j.med*5)end end
local i=d(false,'The front is behind you. Rank: ')..E(bJ[j.r])..(j.med and d(false,', award: ')..E(b7[j.med])or'')..'.'
bx.add(i,true);b.log(d(false,'The army'),i)if j.job and Y.S(b.hero)==j.job.cid and not b.Jobs.current and not v.unfit(f,j.job.roleId,j.job.craftId,j.job.load)then b.Jobs.current=j.job;f.job,f.jobTitle=j.job.roleId,j.job.posTitle..' · '..(j.job.employer or'');b.err=d(false,'Your post was kept for you.')
elseif j.was and b.Jobs.current then
if v.unfit(f,j.was,24,b.Jobs.current.load)then b.Jobs.quit();b.err=d(false,'You were seen off from the service with honours and a pension.')elseif j.r>j.was then A.promote(j.r)end
end
local ag=A.war();if ag then ag.served=1 end
A.f=nil;b.screen=Y.S(b.hero)and'place'or'map'local ak;for C,c in ipairs({'blind','leg','arm','eye'})do if not ak and v.has(f,c)and not f.seen1 then ak=c end end
if ak and f.pension then f.seen1=1;av.push('maimed',{n=E(a4[ak][1])..'.'})end
return true
end)end
function A.promote(l)local B=b.Jobs.current;local m=b.Jobs.role(l);if not B or not m then return end
local bq=b.Jobs.role(B.roleId);local c=m[6]/bq[6]B.roleId,B.posTitle,B.tier,B.load=l,d(m[4],m[5]),m[3],m[8];B.basePay=S((B.basePay or B.weeklyPay)*c);B.weeklyPay=S(B.weeklyPay*c)
b.person.job,b.person.jobTitle=l,B.posTitle..' · '..(B.employer or'')end
function A.desert()local j,f=A.f,b.person;if not j or j.over then return false end
return z.tx(function()local _=j.cid or f.startCid or 1
if j.was and b.Jobs.current then b.Jobs.quit()end
A.f=nil;b.screen=Y.S(b.hero)and'place'or'map'
bx.add(d(false,'Left the front without leave.'),true);f.mil=nil
if af.hit((af.sneak(48)))then b.err=d(false,'Three nights through woods and other people\'s barns. They did not find you, but better keep off the square.');b.Politics.addFame(_,-10)
else b.err=d(false,'A patrol met you at the second barn.');aT.openCase(_,d(false,'Desertion'),60,40,2)end
return true
end)end
local function c3()local j,f=A.f,b.person
if not j then b.screen=Y.S(b.hero)and'place'or'map';return end
b.header(d(false,'The front'),d(false,'rank: ')..E(bJ[j.r])..d(false,' · battles behind ')..j.n-1 ..d(false,' of 3'))k.show('front'..Z(3,j.n),8,88,471,330,function()k.man(150,300,92,{coat=1,hat='cap',arms={14,44,-14,44}});k.man(208,300,88,{coat=4,hat='cap',face=-1,arms={20,56,-16,40}})
for l=0,2 do for c=0,6 do k.shape(k.oval(276+c*30+l%2*14,292-l*17,17,9,12),l==1 and 3 or 2)end end
for c=0,3 do local e=262+c*64;k.path({e,246,e+20,206});k.path({e+20,246,e,206});k.path({e-8,232,e+60,222});k.path({e-8,218,e+60,234})end
k.solid(62,224,8,76);k.box(40,252,52,48);k.shape({20,252,66,218,112,252},3)
for c=0,2 do local e=330+c*46;for m=0,3 do k.ball(e+m*5,170-m*15-c*6,7+m*3,m%2==0 and 2 or 4,6+m*2)end end
k.path({8,196,90,182,180,190,280,178,380,188,471,180})k.path({120,120,128,112,136,118,144,112,152,120});k.path({176,138,182,132,188,137,194,132,200,138})
for s=0,2 do k.path({8,301+s,471,301+s})end;k.lines(8,304,463,22,5)end)local h=322
if j.over then
h=b.wrap(j.home and d(false,'The war is over for you: a stretcher, a train, white sheets.')or d(false,'Your term is over. A band plays at the station, and nobody knows how fast.'),h,444,26,4)+8
if j.med then h=b.wrap(d(false,'Going home with you: ')..E(b7[j.med])..'.',h,444,26,2)+6 end
b.btn(8,600,464,70,d(false,'Home'),A.home)return
end
h=b.wrap(E(bw[j.n][j.q]),h,444,26,4)+8
b.wrap(j.r>=119 and d(false,'A battle lies ahead. You command the troops.')or d(false,'The attack is in three weeks. Your part is to reach that trench.'),h,444,24,2)
b.text(16,520,d(false,'Health ')..f.health..d(false,' · drill ')..az.craftLevel(f,24),448,18)b.btn(8,552,464,70,A.fighting()and d(false,'Back to the battle')or d(false,'Into battle'),A.battle)if A.fighting()then return end
b.btn(8,632,464,54,d(false,'Slip away through the wood at night'),function()b.confirm(d(false,'Desert?'),d(false,'If you are caught there will be a trial. If not, you will remember it yourself.'),A.desert,d(false,'Leave'))end)
end
av.add({army_call={big=true,t={false,'The unit is called out'},x={false,'It is war. Your unit leaves today. The parade ground is unusually quiet, and even the sergeant major speaks in an ordinary voice.'},o={
{{false,'Go with the others'},function(f)return A.start(f)end},{{false,'Resign'},function(f)b.Jobs.quit();b.Politics.addFame(Y.S(b.hero)or f.startCid,-8);f.mil=nil;return d(false,'Your paper was taken in silence. They lent you the ink.')end}}}})
function A.week(f)local ag=A.war()if ag and A.inArmy()and not A.f and not ag.served and not av.q[1]and Y.S(b.hero)then ag.served=1;av.push('army_call',{})end
end
x.ROLE[116],x.ROLE[117],x.ROLE[118],x.ROLE[119],x.ROLE[120]='seek','seek','truth','truth','truth'
x.CALL.soldier,x.CALL.command={false,'The flare is up: it is time.'},{false,'The map is spread, the pencils are sharp.'}x.THANKS.soldier,x.THANKS.command={false,'A comrade found you three towns away. He brought that very flask.'},{false,'A soldier saluted you in the market with a cabbage under his arm.'}
N.GAME.soldier,N.GAME.command={false,'a battle'},{false,'command'}z.reg('army',{reset=function()A.f=nil end,week_end=dt,extra=function()return{f=A.f}end,setExtra=function(e)A.f=e.f end,screens={front=c3},})
end
do
local b=z.V
local d,av,ba=b.L,b.Scene,b.Days
local r,W,bD=av.dice,ba.try,av.fx
local function E(u)return d(u[1],u[2])end
local function bU(dp,c7,c9,ak,cY)return function(f,n)if r(100)<=dp then return E(c9)..' '..bD(f,c7,n)end;return E(cY)..' '..bD(f,ak,n)end end
av.add({q_circus={t={false,'An elephant at the corner'},x={false,'The circus has come, and the elephant does not want to get in the van. It blocks the street, and the tamer looks at you as at an expert.'},o={
{{false,'Offer the elephant a bun'},W(6,{mood=16,fame=4},{mood=4,satiety=-5},{false,'The elephant followed you as if you were a bakery.'},{false,'The elephant took the bun. And the hat.'})},
{{false,'Go round by the yards'},{energy=-4,mood=3},{false,'In the yard a giraffe overtook you.'}}}},q_petard={t={false,'The rocket did not fly'},x={false,'At the fair a neighbour\'s boy lit a rocket. It hissed and changed its mind. Everybody looks at you: you are the nearest.'},o={
{{false,'Go up and look'},function(f,n)local l=r(100)if l<=3 and b.Maim then return d(false,'The rocket changed its mind again.')..' '..(b.Maim.give(f,'eye',d(false,'A holiday firework.'))or'')end
if l<=25 then return d(false,'A bang. The eyebrows will grow back.')..' '..bD(f,{health=-7,mood=4,stress=5},n)end
return d(false,'The fuse was damp. The boy was disappointed, his mother hugged you.')..' '..bD(f,{fame=3,mood=6},n)end},
{{false,'Lead everyone away'},{mood=5,fame=3},{false,'It went off in a minute. Only a pumpkin was hurt.'}}}},q_twin={t={false,'Mistaken for someone'},x={false,'A stranger hugs you and weeps: "Stepan! Alive!" A crowd is gathering and somebody has run for wine.'},o={
{{false,'Be Stepan for the evening'},W(5,{satiety=35,mood=14,stress=-10},{stress=10,fame=-4},{false,'Stepan, it turns out, sang well. Now so do you.'},{false,'At the height of the party Stepan walked in.'})},
{{false,'Tell the truth'},{mood=4,fame=2},{false,'They hugged you again, for honesty. The wine was drunk all the same.'}}}},q_flat={t={false,'Somebody else\'s letter'},x={false,'A letter not for you has come to your box. The envelope is open. The first line: "If you are reading this, run."'},o={
{{false,'Take it to the address'},{energy=-5,mood=8,fame=2},{false,'It was a recipe for a cake. "Run" meant: for butter.'}},{{false,'Run'},{energy=-14,mood=10,stress=-6},{false,'Nobody knows where to, but the morning was fresh.'}}}},
q_bees={t={false,'A swarm on the balcony'},x={false,'A swarm of bees hangs on your windowsill. They hum in a businesslike way, as if viewing the flat.'},o={{{false,'Take them into a box yourself'},W(3,{cash=8,mood=12},{health=-7,stress=8},{false,'The beekeeper paid and bowed to you. To the bees as well.'},{false,'No agreement was reached. The nose is bigger than before.'})},
{{false,'Shut the window and wait'},{stress=3},{false,'By evening they left. The flat did not suit them.'}}}},q_piano={t={false,'A piano on the stairs'},x={false,'Four men are carrying a piano to the fifth floor. On the third they found out there were three of them.'},o={
{{false,'Lend a shoulder'},W(1,{cash=4,mood=10,energy=-14},{health=-6,energy=-18},{false,'You got it in. The owner played with one hand and paid with the other.'},{false,'The piano went down to the first floor by itself. With music.'})},
{{false,'Offer a saw'},{mood=7},{false,'Only the piano liked the joke.'}}}},q_chess={t={false,'Chess in the square'},x={false,'An old man is playing himself and losing. "Take white, they have worn me out."'},o={
{{false,'Play for two dollars'},W(4,{cash=2,mood=10},{cash=-2,mood=3},{false,'Mate on the thirtieth move. The old man asked for it in writing.'},{false,'He told you the moves and still won.'})},
{{false,'Just watch'},{stress=-8,mood=4},{false,'Black began to respect white. It was a good evening.'}}}},q_ring={t={false,'A ring in the bread'},x={false,'You took a bite and nearly broke a tooth: there is a gold ring in the bun, engraved "For ever. Do not eat".'},o={
{{false,'Give it back to the baker'},{fame=5,satiety=20,mood=8},{false,'The wedding is on. You get free bread, but you still hold it to the light.'}},{{false,'Sell it'},{cash=16,mood=-6},{false,'The baker married another. They say it is for the best. It is the baker who says so.'}}}},
q_vote={t={false,'An argument at the pump'},x={false,'Two men argue whose cock crows first. They want you as a judge at four in the morning.'},o={{{false,'Come at four'},{energy=-12,mood=10,fame=4},{false,'The first to cry out was a neighbour, for silence. A draw.'}},
{{false,'Decide now, by the voice'},W(5,{fame=3,mood=6},{fame=-2,mood=4},{false,'You called both of them tenors. Nobody was hurt.'},{false,'The cocks will remember you.'})}}},
q_ladder={t={false,'A painter and a bucket'},x={false,'Somebody shouted "mind your head" from above. When they shout that, it is usually too late.'},o={{{false,'Jump aside'},W(3,{mood=8},{mood=-6,stress=6},{false,'The bucket fell where you had been. There are green boot marks there now.'},{false,'You jumped exactly under the bucket. Green suits you.'})},
{{false,'Look up'},bU(50,{mood=6,cash=3},{false,'It was a brush. The painter apologised with three dollars.'},{health=-5,stress=4},{false,'It was the bucket.'})}}},q_film={t={false,'Passer-by number seven'},when=1910,x={false,'They are shooting a picture in the square. The director shouts through a horn: "You! Yes, you! Walk as usual, but better."'},o={
{{false,'Walk'},W(5,{cash=5,fame=6,mood=12},{cash=2,mood=5},{false,'You stayed in the picture. Four whole seconds, and all yours.'},{false,'Eighteen takes. They kept the dog.'})},
{{false,'Explain life to the director'},{mood=8,energy=-4},{false,'He wrote it all down and crossed it all out.'}}}},q_swap={t={false,'The wrong suitcase'},x={false,'The suitcase is yours, but inside are three tailcoats, a dove and a saw. The dove is calm, it has been here a while.'},o={
{{false,'Find the conjuror'},{mood=12,energy=-6,fame=2},{false,'He sawed your suitcase in half and gave it back whole. Everything in it was ironed.'}},{{false,'Try the trick yourself'},W(3,{cash=7,mood=12},{mood=4,stress=4},{false,'The dove vanished. The hat is full of coins.'},{false,'The dove vanished. Altogether.'})}}},
q_frost={t={false,'A coat on a snowman'},cold=1,x={false,'Somebody has put a good coat on a snowman with a note: "Take it if you are cold. He is used to it."'},o={
{{false,'Take it and leave your old one'},{health=3,mood=10},{false,'In your old coat the snowman looks like you.'}},{{false,'Hang a scarf beside it'},{mood=12,fame=3,cash=-1},{false,'By morning the snowman had boots, mittens and a kettle.'}}}},
q_heat={t={false,'The fountain is open'},hot=1,x={false,'It is so hot that the judge has allowed himself sandals. Children bathe in the fountain, older children envy them.'},o={
{{false,'Get in with your clothes on'},{stress=-16,mood=14,fame=-1},{false,'In a minute half the town hall stood in the fountain.'}},{{false,'Sell ice'},W(2,{cash=9,energy=-12},{energy=-14,cash=1},{false,'You sold everything, the water too.'},{false,'The ice melted before the demand.'})}}},
q_goat={t={false,'A goat in the shop'},x={false,'A goat walked into the stationer\'s and is eating the account books. For some reason the owner does not mind.'},o={
{{false,'Lead the goat out'},{fame=1,mood=3},{false,'The owner was upset. There is an audit tomorrow.'}},{{false,'Hand her another volume'},{cash=6,mood=8},{false,'The owner shook your hand in silence. There was money in the hand.'}}}},
q_ghost={t={false,'A knock in the wall'},x={false,'For three nights there has been a knock in the wall. At two exactly. Politely, with pauses.'},o={{{false,'Knock back'},{mood=10,stress=-4},{false,'It was the watchmaker next door, checking whether you slept. Now you have tea at two.'}},
{{false,'Call a priest, a plumber and a cat'},{cash=-4,stress=-8},{false,'The cat did it.'}}}},q_match={t={false,'The matchmaker'},x={false,'A lady you do not know looked you over, teeth and shoes, wrote in a little book and said: "You will do. Thursday, six."'},o={
{{false,'Come on Thursday'},bU(55,{mood=14,stress=-8,satiety=20},{false,'You did not suit the family but you suited the table. They gave you pies to take home.'},{mood=2,stress=6},{false,'It was the wrong address. For two hours they tried to marry you to a chimney.'})},
{{false,'Ask what she wrote'},{mood=8},{false,'"Good ears." That was all.'}}}},q_debtor={t={false,'An old debtor'},x={false,'A man ran across the street to pay you a debt. You never lent him anything.'},o={
{{false,'Take it'},{cash=11,mood=2,stress=4},{false,'For a week you expected another man who would come to collect.'}},{{false,'Refuse'},{fame=4,mood=8,rec=1},{false,'He told everyone. Now people trust you with money.'}}}},
q_lamp={t={false,'The lamp went out'},x={false,'The whole block is dark. Somebody feels for a door, somebody sings not to be afraid. Not a bad voice.'},o={
{{false,'Join in'},{mood=14,stress=-12},{false,'When the light came back nobody wanted to leave.'}},{{false,'Mend it yourself'},W(4,{fame=7,mood=8,craft={17,3}},{health=-6,stress=5},{false,'The block is lit. People waved from the windows.'},{false,'Something did light up, briefly, and it was you.'})}}},
q_lost={t={false,'A lost boy'},x={false,'A boy of about five took your hand and said: "I have found you. Now lead the way."'},o={{{false,'Look for his home'},{energy=-10,mood=14,fame=6},{false,'You found the house by the smell of pancakes. You got some too.'}},
{{false,'Take him to the police'},{mood=4,fame=2},{false,'By evening he commanded the whole station.'}}}},q_stamp={t={false,'The stamp is gone'},x={false,'The town hall stamp has vanished. Without it nobody can marry, die or open a bath house. The queue goes round the corner.'},o={
{{false,'Cut one from a potato'},W(0,{bonus=25,skl=3,mood=8},{fine=20,stress=8},{false,'The eagle came out fat, but nobody noticed.'},{false,'By the third wedding the stamp had sprouted.'})},
{{false,'Look for the real one'},W(6,{raise=4,skl=3},{energy=-12,stress=4},{false,'They were cracking nuts with it in the archive.'},{false,'You found three umbrellas, a set of teeth and a report about losing it. No stamp.'})}}},
q_paint={t={false,'A portrait of the mayor'},x={false,'The client likes the portrait but asks for one ear less and a gaze more.'},o={{{false,'Do as asked'},{bonus=25,mood=-3},{false,'Now he gazes with one ear.'}},
{{false,'Defend the ear'},W(5,{fame=7,skl=3,raise=3},{fine=20,mood=5},{false,'A critic called the ear the event of the season.'},{false,'They hung the portrait facing the wall. The wall looks better.'})}}},
q_guard={t={false,'Steps in the warehouse'},x={false,'Night, your shift, and somebody walks behind the crates. Walks and sighs.'},o={{{false,'Go with a lantern'},W(0,{bonus=30,skl=4},{health=-8,stress=8,skl=2},{false,'The thief was lost and was glad to see you like family.'},{false,'It was the circus bear. It did not expect you either.'})},
{{false,'Read the rule book aloud'},{skl=1,mood=8},{false,'On page three somebody surrendered.'}}}},q_parade={t={false,'The inspection'},x={false,'An inspector has come. He has a monocle and looks for dust on the horses.'},o={
{{false,'Answer loudly and beside the point'},W(5,{raise=5,fame=3},{fine=15,stress=6},{false,'He wrote: "Brisk. Foolish within limits." That is praise.'},{false,'He asked where north was. You pointed at the kitchen.'})},
{{false,'Stand in the back row'},{mood=4,skl=1},{false,'He praised the back row for modesty.'}}}},q_string={t={false,'A string snapped'},x={false,'The middle of a concert, silence, and a string snaps. Somebody in the hall said "oh" for you.'},o={
{{false,'Play on those that are left'},W(0,{fame=10,skl=5,mood=14},{fame=-2,stress=10,skl=2},{false,'They wrote it was a new school. Now people ask for it just like that.'},{false,'The tune reached the end, but not all of it, and not alone.'})},
{{false,'Tell a joke'},W(5,{fame=5,mood=10},{mood=-5,stress=6},{false,'They laughed so much that they forgot the music.'},{false,'Only the cloakroom man laughed. A minute later.'})}}},
q_find={t={false,'Something under the spade'},x={false,'The spade rang. There is a chest under your feet, and it belongs to nobody on paper.'},o={{{false,'Open it with everyone'},bU(50,{bonus=50,mood=10},{false,'Coins. You shared them equally, and the shouting lasted till evening.'},{mood=12},{false,'Inside was another spade and a note: "Dig deeper."'})},
{{false,'Bury it and come back at night'},W(6,{cash=25,stress=8},{health=-5,stress=12},{false,'You came first. The boss came second.'},{false,'At night eleven people were digging there already. Politely, in turn.'})}}},
q_defend={t={false,'The client confessed'},x={false,'A minute before the hearing your client whispers: "Actually, it was me." The judge is already coming in.'},o={
{{false,'Ask for a break'},W(0,{skl=4,raise=3},{stress=8,skl=2},{false,'During the break he gave back what he stole and got half a year instead of five.'},{false,'The judge had lunch and grew kinder. But not to you.'})},
{{false,'Pretend you did not hear'},{bonus=20,stress=12},{false,'You won. He sent you your own briefcase.'}}}},})for C,c in ipairs({'q_circus','q_petard','q_twin','q_flat','q_bees','q_piano','q_chess','q_ring','q_vote','q_ladder','q_film','q_swap','q_frost','q_heat','q_goat','q_ghost','q_match','q_debtor','q_lamp','q_lost'})do ba.STREET[#ba.STREET+1]=c end
local a5=ba.TRADE
a5[16],a5[23],a5[24],a5[25],a5[26]={'q_stamp'},{'q_paint'},{'q_guard','q_parade'},{'q_string'},{'q_find'}a5[14]={'d_case','q_defend'}function ba.fits(c)local L,g=av.defs[c],b.heat(b.hero)return not(L.cold and g>-1 or L.hot and g<22 or L.when and b.year<L.when or c=='q_parade'and not(b.Army and b.Army.inArmy()))
end
local ab=b.Runs.EV
local function bz(ah,s)if ab[ah]then ab[ah][#ab[ah]+1]=s end end
for C,ah in ipairs({'lorry','bus','call'})do
bz(ah,{{false,'Road menders ahead. They are digging to find where they dug yesterday.'},{{false,'Wait with them'},{t=20,m=3,z=-6},{false,'They gave you tea from a kettle found in the same hole.'}},{{false,'Drive round over the field'},{t=4,l=-6,z=4},{false,'The field was a vegetable garden. Whose, they shouted after you.'}}})
bz(ah,{{false,'At the crossing the traffic policeman is dancing. The traffic stands and watches.'},{{false,'Clap'},{t=12,m=10},{false,'He bowed and let you through first.'}},{{false,'Drive through to the music'},{t=1,z=2},{false,'You kept the beat.'}}})
bz(ah,{{false,'A car by the road with legs sticking out from under it. The legs are waving.'},{{false,'Stop and help'},{t=18,m=10},{false,'You lent a spanner. The legs said thank you.'}},{{false,'Hoot and drive on'},{m=-4},{false,'The legs replied with a gesture. You did not know legs could do that.'}}})
bz(ah,{{false,'Geese cross the road in formation. The last one stops and looks at your number plate.'},{{false,'Let them all pass'},{t=8,m=4},{false,'They passed. The last one nodded.'}},{{false,'Squeeze along the edge'},{t=2,l=-4},{false,'You passed side by side. The goose did not yield a feather.'}}})
end
local b4=b.Way.EV
local function a2(ah,s)b4[ah][#b4[ah]+1]=s end
a2('foot',{{false,'A door stands in the middle of the field. Just a door in its frame, no house.'},{{false,'Go in'},{m=10,st=-8},{false,'On the other side is the same field, but the mood is different.'}},{{false,'Knock'},{m=6,t=5},{false,'Nobody opened. Politeness costs nothing.'}}})
a2('foot',{{false,'Mowers are having lunch under a birch and wave a spoon at you.'},{{false,'Join them'},{t=40,s=35,m=8},{false,'Kvass, bacon, a cucumber and three years of news.'}},{{false,'Help with the mowing'},{t=90,e=-14,c=4,m=5},{false,'You did two rows. They paid you and taught you to whet a scythe.'}}})
a2('foot',{{false,'Boys are building a dam and ask a toll: one secret.'},{{false,'Tell a secret'},{m=10,st=-10},{false,'You feel lighter. The secret will go no farther than the brook.'}},{{false,'Wade across'},{t=10,h=-1},{false,'Wet feet, but the secret is still yours.'}}})
a2('foot',{{false,'A notice on a post: "Careful, it gets interesting further on."'},{{false,'Go carefully'},{t=20,m=5},{false,'It was interesting: a nest, a rainbow and somebody\'s dancing sheep.'}},{{false,'Add "very"'},{m=8},{false,'The next traveller stopped and straightened his hat.'}}})
a2('wheels',{{false,'Two carts met on the bridge. Neither has given way since morning. They already share a fire.'},{{false,'Make peace'},{t=15,m=8},{false,'They tossed a coin. It fell into the river and both went in after it.'}},{{false,'Look for a ford'},{t=35,k=-1},{false,'There was a ford. By the sign "no ford".'}}})
a2('wheels',{{false,'A village fair right on the road. You are surrounded by bread rings.'},{{false,'Buy a bit of everything'},{c=-3,s=30,m=10,t=25},{false,'They hung a string of bread rings on the mirror. It is an ornament now.'}},{{false,'Drive slowly through'},{t=15},{false,'On the way out you found two children and a cock in the back. You returned them.'}}})
a2('wheels',{{false,'An oven stands by the road. Just an oven, warm, with a smell coming from it.'},{{false,'Look inside'},{s=25,m=8,t=8},{false,'A pie and a note "one slice a person". You were honest.'}},{{false,'Put some wood in'},{m=10,t=5},{false,'The next one will have it hot.'}}})
z.reg('chance',{})
end
