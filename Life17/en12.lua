local A=L17
do
local b=A.V
local L,_,N,V,ag,an=A.math.fl,A.math.min,A.math.max,A.math.round,A.math.clamp,A.math.abs
local e,E,f,ao,am=b.L,b.Hands,b.Pen,b.Iso,b.Rules
local w,S,Q,z=E.G,E.finish,E.act,b.Scene.dice
local function F(l)return e(l[1],l[2])end
local bs={{{false,'Report on a fire in the bath-house'},{{false,'It caught fire on Thursday at nine in the evening.'},{false,'The bath-house stood by the river, there was water enough.'},{false,'It was fought all night, until dawn.'},{false,'The benches, the brooms and the roof burned.'},{false,'The stove is of brick and survived.'},{false,'Nobody was hurt: they had washed the day before.'}},
{3,{false,'It was out the same evening, by six.'}},{4,{false,'The benches, the brooms and the well of water burned.'}},{5,{false,'The stove is of wood and was lit every day.'}}},
{{false,'A jubilee, a note for the paper'},{{false,'Born in 1890, a miller\'s child.'},{false,'Went to school at seven.'},{false,'Left to study in 1908, aged eighteen.'},{false,'Married a teacher in 1914.'},{false,'Their daughter was born in 1920.'},{false,'Turned forty in 1930.'}},
{2,{false,'Took a university degree at seven.'}},{5,{false,'Their daughter got married in 1920.'}},{6,{false,'Turned a hundred in 1930.'}}},{{false,'Delivery note for fish'},{{false,'The fish is fresh, caught this morning.'},{false,'Carried on ice, the ice did not melt.'},{false,'Twelve barrels, all sound.'},{false,'Pike on top, carp below.'},{false,'Received by Fomin the storekeeper, sober.'},{false,'The smell is decent.'}},
{1,{false,'The fish is fresh, caught last summer.'}},{2,{false,'Carried on ice, the ice was boiling.'}},{3,{false,'Twelve barrels, all thirteen sound.'}}},
{{false,'Minutes of the meeting about the fence'},{{false,'Opened at noon, nine people came.'},{false,'For the new fence: seven.'},{false,'Against: two, they live by the fence.'},{false,'Nobody abstained.'},{false,'It was decided to paint it green.'},{false,'Closed at one in the afternoon, all alive.'}},
{2,{false,'For the new fence: fifteen.'}},{4,{false,'All nine abstained.'}},{6,{false,'Closed the same day, at ten in the morning.'}}},{{false,'A horse\'s papers'},{{false,'A mare, five years old.'},{false,'Black, without a spot.'},{false,'Four legs, all shod.'},{false,'Had a foal last year.'},{false,'Afraid of geese and music.'},{false,'Carries milk and knows the way herself.'}},
{2,{false,'Black, white all over.'}},{3,{false,'Four legs, all six shod.'}},{4,{false,'Carried the mail twenty years ago.'}}},{{false,'Timetable of a steamer'},{{false,'Leaves at eight in the morning.'},{false,'First stop at ten, half an hour.'},{false,'Second at noon, dinner.'},{false,'Third at three in the afternoon.'},{false,'Last stop at six in the evening.'},{false,'At night the steamer sleeps at the pier.'}},
{2,{false,'First stop at seven in the morning, half an hour.'}},{4,{false,'Third at eleven in the morning.'}},{6,{false,'At night the steamer stands in a forest.'}}},
{{false,'Cabbage soup for the canteen'},{{false,'Cut up cabbage and onion.'},{false,'Cover with water and put on the fire.'},{false,'Add salt when it boils.'},{false,'Cook for an hour on a low fire.'},{false,'Take it off and let it stand.'},{false,'Serve hot, with sour cream.'}},
{2,{false,'Cover with water, do not light the stove.'}},{3,{false,'Add salt when it freezes.'}},{6,{false,'Serve an hour before cooking.'}}},{{false,'Report of the night watchman'},{{false,'Came on at ten in the evening.'},{false,'Heard an owl at midnight, wrote it down.'},{false,'Walked round the store at two, the locks are whole.'},{false,'Drank tea at four, alone.'},{false,'It grew light at six.'},{false,'Went off at seven in the morning.'}},
{3,{false,'Walked round the store at two without leaving the chair.'}},{4,{false,'Drank tea at four, alone, the three of us.'}},{5,{false,'The sun set at three in the night.'}}},
{{false,'A last will'},{{false,'I, Matthew Ellis, of sound mind.'},{false,'I leave the house to my elder daughter.'},{false,'The garden to the younger: she planted it.'},{false,'The watch to my grandson, it still goes.'},{false,'The dog to nobody: she will decide herself.'},{false,'Signed before two witnesses.'}},
{1,{false,'I, the late Matthew Ellis, write this myself.'}},{3,{false,'The garden to the younger: I never had one.'}},{6,{false,'Signed before two witnesses, all alone.'}}},
{{false,'An application for a patent'},{{false,'A bicycle for two.'},{false,'Two wheels, and two saddles.'},{false,'The front one steers, the back one pedals.'},{false,'One brake, but a good one.'},{false,'Tested on a hill with a neighbour.'},{false,'The neighbour is well and asks for more.'}},
{2,{false,'Two wheels, one of them the third.'}},{4,{false,'No brake, it works perfectly.'}},{5,{false,'Not built yet, on the road for two years.'}}},}E.DOC=bs
local de={{false,'Kegs'},{false,'Crates'},{false,'Sacks'},{false,'Bottles'},{false,'Clocks'},{false,'Hats'}}w.ledger={name={false,'Find the mistake'},at={440,67}}am.add('ledger',w.ledger.name,{false,'Find what is wrong at each of three desks.'},
{false,'A document: one line argues with the rest or with common sense. A store: count the things on the shelves, one line of the note lies. Stamps: five are alike and one is forged. Tap what is wrong.'},
{false,'One miss is forgiven, the second is not.'})local function c2(a)local d=a.kind[a.i]a.tip=nil
if d==1 then
local G;repeat G=z(#bs)until G~=a.last;a.last=G
local v=2+z(#bs[G]-2);a.doc,a.wr,a.bad=G,v,bs[G][v][1]
elseif d==2 then
a.num,a.put={},{}local aF={}for i=1,6 do local q=1+z(a.lv==1 and 3 or 4);a.num[i]=q;for M=1,q do aF[#aF+1]=i end end
while#aF>24 do local i=aF[#aF];if a.num[i]>1 then a.num[i]=a.num[i]-1 end;aF[#aF]=nil end
if a.lv==1 then a.put=aF else while#aF>0 do a.put[#a.put+1]=table.remove(aF,z(#aF))end end
a.bad=z(6);a.off=a.num[a.bad]<=1 and 1 or z(2)==1 and 1 or-1
else a.pic,a.dif,a.bad=z(2),z(5),z(6)end
end
function w.ledger.new(a,ae)local m={1,2,3};a.kind={}for d=1,3 do a.kind[d]=table.remove(m,z(#m))end
a.lv,a.i,a.miss,a.z=ae,1,0,a.z;c2(a)
end
local function cb(a,d)return Q(function()if d==a.bad then
a.i=a.i+1
if a.i>3 then a.i=3;S(a.miss==0 and 3 or 2,e(false,'All the mistakes are found. One was so old that they wanted to keep it.'))else b.err=e(false,'Found. On to the next desk.');c2(a)end
else a.miss=a.miss+1;b.err=e(false,'Nothing is wrong here.');if a.miss>=2 then S(a.i>1 and 1 or 0,e(false,'You corrected what was right. Now there are two mistakes.'))end end
end)end
local function aT(d,c,j)
if d==1 then f.path({c-13,j-9,c+13,j-9});f.path({c-13,j-25,c+13,j-25});f.shape({c-10,j,c-14,j-10,c-14,j-24,c-10,j-34,c+10,j-34,c+14,j-24,c+14,j-10,c+10,j},3)elseif d==2 then f.path({c-15,j-15,c+15,j-15});f.path({c-15,j-2,c+15,j-28});f.box(c-16,j-30,32,30)
elseif d==3 then f.shape({c-5,j-27,c-9,j-35,c,j-31,c+9,j-35,c+5,j-27},2);f.path({c-6,j-26,c+6,j-26});f.shape({c-15,j,c-16,j-14,c-5,j-27,c+5,j-27,c+16,j-14,c+15,j},4,1)elseif d==4 then f.solid(c-3,j-39,6,5);f.box(c-6,j-17,12,10);f.shape({c-10,j,c-11,j-20,c-4,j-27,c-4,j-35,c+4,j-35,c+4,j-27,c+11,j-20,c+10,j},3)
elseif d==5 then f.path({c,j-18,c,j-26,c,j-18,c+6,j-16});f.ball(c,j-18,12,2);f.ball(c-8,j-33,4);f.ball(c+8,j-33,4);f.ball(c,j-18,15,3);f.shape({c-12,j,c-8,j-7,c+8,j-7,c+12,j},1)else f.solid(c-10,j-12,20,4);f.shape({c-10,j-4,c-9,j-25,c+9,j-25,c+10,j-4},3);f.ball(c,j-4,18,2,4)end
end
local function d0(c,h,v,g,b2,ax)local j=h+g-22;local J=c+v/2
if b2==1 then
local I=J-4
if ax~=1 then f.path({I-50,j-26,I-50,j-52,I-34,j-46,I-50,j-41})else f.path({I-50,j-26,I-50,j-52})end
for d=0,ax==2 and 2 or 3 do f.ball(I-30+d*18,j-10,4,2)end
f.shape({I-60,j-22,I+58,j-22,I+46,j,I-46,j},4)
f.solid(I-4,j-56,14,5);if ax==3 then f.solid(I+18,j-52,12,5);f.box(I+18,j-52,12,18)end
f.box(I-4,j-56,14,22)f.lines(I-30,j-34,62,12,4);f.box(I-32,j-34,66,12)local o=ax==4 and-1 or 1
for d=0,2 do f.ball(I+4+o*(8+d*16),j-64-d*4,6+d*2,2,5+d)end
for d=0,ax==5 and 1 or 2 do local k={};for i=0,14 do k[#k+1]=c+14+i*(v-28)/14;k[#k+1]=j+4+d*5+(i%2)*3 end;f.path(k)end
else
local I=J+10
if ax~=1 then f.box(I+12,j-60,8,16)end
f.shape({I-34,j-38,I,j-62,I+34,j-38},4)for d=0,ax==2 and 1 or 2 do f.solid(I-22+d*17,j-30,9,12)end
f.box(I-28,j-38,56,34)f.path({J-60,j-4,J-60,j-18});if ax==3 then f.shape({J-74,j-16,J-60,j-48,J-46,j-16},3)else f.ball(J-60,j-30,15,3)end
f.shape(f.soft({c+8,h+g-12,c+30,j-6,J,j-10,c+v-30,j-4,c+v-8,h+g-12}),2)local m,p=c+v-36,h+30
f.ball(m,p,8,2);for d=0,ax==4 and 6 or 7 do local r=d*math.pi/4;f.path({m+math.cos(r)*12,p+math.sin(r)*12,m+math.cos(r)*19,p+math.sin(r)*19})end
for d=0,ax==5 and 0 or 1 do local B,l=c+30+d*26,h+26+d*10;f.path({B-8,l-4,B-4,l-7,B,l,B+4,l-7,B+8,l-4})end
end
f.path({c+7,h+7,c+v-7,h+7,c+v-7,h+g-7,c+7,h+g-7,c+7,h+7})local k={};local function bW(al,aC,aw,aY,q)for d=0,q-1 do for i=0,1 do local y=(d+i/2)/q;local K=i==0 and 0 or 3;k[#k+1]=al+(aw-al)*y+(aC==aY and 0 or(al>J and-K or K));k[#k+1]=aC+(aY-aC)*y+(al==aw and 0 or(aC>h+g/2 and-K or K))end end end
bW(c,h,c+v,h,18);bW(c+v,h,c+v,h+g,11);f.path(k);local r={k[#k-1],k[#k]};k={}bW(c+v,h+g,c,h+g,18);bW(c,h+g,c,h,11);k[#k+1]=c;k[#k+1]=h;f.path(k)end
function w.ledger.draw(a,h)local d=a.kind[a.i]b.text(16,h-4,e(false,'Desk ')..a.i..e(false,' of 3 · misses ')..a.miss..e(false,' of 2'),410,19)
local K=b.oy
if d==1 then
local G=bs[a.doc];b.oy=0
f.show('desk',8,122,471,640,function()f.shape({36,118,36,142,44,146,50,140,50,124},2)f.shape({440,126,440,158,468,158},4);f.shape({12,126,440,126,468,158,468,636,12,636},2)end)b.bold(60,134,F(G[1]),370,23);b.line(28,172,452,172)
for i=1,6 do local P=176+(i-1)*75
b.text(26,P+12,i..'.',30,20);b.wrapAt(F(i==a.bad and G[a.wr][2]or G[2][i]),60,P+12,392,26,2)if i<6 then b.line(28,P+74,452,P+74)end
b.hit(12,P,456,74,cb(a,i),'line')end
elseif d==2 then
b.text(16,h+18,e(false,'Check the shelves against the note.'),410,18)
b.oy=0
local Y='store';for M,l in ipairs(a.put)do Y=Y..l end
f.show(Y,8,134,471,400,function()for n=0,2 do local j=208+n*84
for i=1,8 do local l=a.put[n*8+i];if l then aT(l,54+(i-1)*53,j)end end
f.lines(20,j,440,7,3);f.box(20,j,440,7)end
for r=0,1 do f.box(12+r*446,140,10,256)end
f.slope(22,142,436,250,34)end)for i=1,6 do local c,t=8+(i-1)%2*236,412+L((i-1)/2)*76
b.box(c,t,228,70);b.text(c+12,t+24,F(de[i]),130,21);b.bold(c+150,t+18,tostring(a.num[i]+(i==a.bad and a.off or 0)),66,30,true)b.hit(c,t,228,70,cb(a,i),'line')
end
else
b.text(16,h+18,e(false,'Five are real and one is forged. Which?'),410,18)b.oy=0
f.show('stamps'..a.pic..a.dif..a.bad,4,136,475,620,function()for i=1,6 do d0(12+(i-1)%2*232,142+L((i-1)/2)*160,222,146,a.pic,i==a.bad and a.dif or nil)end end)
for i=1,6 do b.hit(12+(i-1)%2*232,142+L((i-1)/2)*160,222,146,cb(a,i),'line')end
end
b.oy=K
end
w.scale.at={440,67}am.add('scale',w.scale.name,{false,'Weigh out the right amount of powder, three times.'},{false,'The powder lies on the left pan. Below are two boxes of weights: from the left one a weight goes beside the powder and adds to it, from the right one it goes opposite. Tap a weight again to put it back.'},
{false,'The scales stand level: pour. The further from the prescription, the worse the medicine.'})local b9,cD={22,27,33,40},{24,31,39,48}local function c9(c,j,d,o)local v,g=b9[d]*o/2,cD[d]*o;local q=v*0.4
f.box(c-v*0.62,j-g*0.5,v*1.24,g*0.36)f.shape({c-v,j,c-v,j-g*0.58,c-q,j-g*0.68,c-q*0.7,j-g*0.8,c+q*0.7,j-g*0.8,c+q,j-g*0.68,c+v,j-g*0.58,c+v,j},1)f.ball(c,j-g*0.9,q,1,g*0.12)end
function w.scale.draw(a,h)if not a.l then a.l,a.r={},{};for d=1,#a.w do a.l[d],a.r[d]=a.at and a.at[d]==-1 or false,a.at and a.at[d]==1 or false end;a.at=nil end
local b_,as=a.need[a.i],0
for d,v in ipairs(a.w)do as=as+(a.r[d]and v or 0)-(a.l[d]and v or 0)end
b.bold(16,h-6,e(false,'Powder ')..a.i..e(false,' of 3: ')..F(E.DRUG[a.drug[a.i]])..', '..b_..e(false,' g'),410,22)local G=as-b_;local a3=G==0 and 0 or ag(G*2,-24,24);if G~=0 and an(a3)<6 then a3=G>0 and 6 or-6 end
local K=b.oy;b.oy=0
local Y,b3='scale'..a3..':'..b_,{}local function b0(o)return o<0 and 112 or 368,298+o*a3 end
for o=-1,1,2 do
local c,j=b0(o);local bK=o<0 and a.l or a.r;local D=c-(o<0 and 26 or 74)for d=1,#a.w do if bK[d]then Y=Y..(o<0 and'l'or'r')..d;b3[#b3+1]={D+b9[d]/2,j,d};D=D+b9[d]+3 end end
end
f.show(Y,8,122,471,432,function()for M,y in ipairs(b3)do c9(y[1],y[2],y[3],1)end
do local c,j=b0(-1);local g=14+_(b_,40)*0.5;for i=0,6 do f.path({c-72+i*6,j-3-i%3*3,c-71+i*6,j-3-i%3*3})end;f.shape(f.soft({c-80,j,c-62,j-g*0.7,c-54,j-g,c-46,j-g*0.8,c-30,j}),2)end
for o=-1,1,2 do local c,j=b0(o)f.shape({c-88,j,c+88,j,c+88,j+4,c-88,j+4},2)f.shape(f.soft({c-84,j+4,c+84,j+4,c+50,j+24,c-50,j+24}),3)f.ball(c,j+25,5)end
f.path({240,168,240-a3*1.1,246});f.ball(240,168,9,2);f.ball(240,168,14,3)for i=-4,4 do local r=i*0.1;f.path({240+math.sin(r)*82,168+math.cos(r)*82,240+math.sin(r)*(i==0 and 98 or 91),168+math.cos(r)*(i==0 and 98 or 91)})end
for o=-1,1,2 do local c,j=b0(o);local aS=168+o*a3
f.ball(c,aS,6,2)f.shape({240,160,240+o*60,160+o*a3*0.45,c,aS-4,c,aS+4,240+o*60,174+o*a3*0.45,240,178},3)for i=-1,1 do local cL=c+i*80;local q=10;for r=0,q-1,2 do f.path({c+(cL-c)*r/q,aS+6+(j-aS-6)*r/q,c+(cL-c)*(r+1.2)/q,aS+6+(j-aS-6)*(r+1.2)/q})end end
end
f.ball(240,148,7);f.shape({234,160,246,160,249,372,231,372},3);f.box(224,366,32,8);f.box(216,374,48,8)f.ball(240,402,4);f.box(196,390,88,24);f.lines(168,382,144,40,4);f.box(166,382,148,40)f.limb(66,352,4,88,388,6,2);f.shape({42,378,98,378,90,414,98,422,42,422,50,414},3)
for i=0,2 do local c=366+i*34;f.solid(c-5,360+i%2*8,10,6);f.box(c-9,392,18,14);f.shape({c-13,422,c-13,382+i%2*6,c-5,374+i%2*6,c-5,366+i%2*8,c+5,366+i%2*8,c+5,374+i%2*6,c+13,382+i%2*6,c+13,422},i==1 and 4 or 3)end
f.lines(8,422,463,8,3);f.path({8,422,471,422})
end)for M,y in ipairs(b3)do local d=y[3];b.bold(y[1]-20,y[2]-cD[d]*0.32-8,tostring(a.w[d]),40,d==1 and 12 or 14,true)end
b.text(8,436,G==0 and e(false,'The scales stand level.')or G<0 and e(false,'The left pan is heavier.')or e(false,'The right pan is heavier.'),464,19,true)
local q=#a.w;local O=L(224/q)f.show('weights'..q,8,486,471,560,function()for o=0,1 do for d=1,q do c9(8+o*236+(d-0.5)*O,552,d,1.15)end end end)for o=0,1 do local bK=o==0 and a.l or a.r;local az=8+o*236
b.text(az,462,o==0 and e(false,'Beside the powder')or e(false,'Opposite'),228,17,true)
for d,v in ipairs(a.w)do local c=az+(d-1)*O+2
if bK[d]then b.cut(c,486,O-4,70);b.text(c,512,e(false,'on pan'),O-4,13,true)end
b.box(c,484,O-4,108);b.bold(c,562,v..e(false,' g'),O-4,19,true)b.hit(c,484,O-4,108,Q(function()bK[d]=not bK[d]end),(o==0 and'left 'or'right ')..d)
end
end
b.btn(8,604,464,62,e(false,'Pour it into the mortar'),Q(function()a.miss=a.miss+an(G);a.i=a.i+1;for d=1,q do a.l[d],a.r[d]=false,false end
if a.i>3 then
a.i=3
if a.miss==0 then S(3,e(false,'The powder came out white, even and exactly as bitter as prescribed.'))
elseif a.miss<=2 then S(2,e(false,'A touch off the recipe. The patient got well a touch later.'))elseif a.miss<=7 then S(1,e(false,'You had to call it "a tonic".'))
else S(0,e(false,'The powder flared up in the mortar. No eyebrows, but the patient had no time to drink it.'))end
end
end))b.oy=K
end
am.add('field',w.field.name,{false,'Cover every free square without stepping on any of them twice.'},
{false,'Diamonds show where you may step. In a field the tall corn waits and furrows stay behind you. In town the letter boxes wait. Tapping the previous square takes a step back. Trees, ponds and houses are passed by.'},
{false,'Everything covered: done. The fewer steps back, the better. At a dead end go back, or leave it at that.'})local aP,a5=46,32
function w.field.draw(a,h)
local a0=b.Jobs.current and b.Jobs.current.craftId==8 or a.gig~=nil
b.text(16,h-4,e(false,'Covered ')..#a.p..e(false,' of ')..a.all..e(false,' · steps back ')..a.back,410,18)local bT,ad=240+(a.h-a.w)*L(aP/2),176
local b4={};for d,s in ipairs(a.p)do b4[s]=d end
local cO=a.p[#a.p]local Y=(a0 and'f'or's')..a.w..a.h..a.best[1]..a.best[#a.best]..':'..table.concat(a.p,'.')local function a4(s)return(s-1)%a.w,L((s-1)/a.w)end
f.show(Y,4,116,475,520,function()local ac={};for s=1,a.w*a.h do ac[s]=s end
table.sort(ac,function(m,p)local B,l=a4(m);local o,y=a4(p);if B+l~=o+y then return B+l>o+y end;return m>p end)
for M,s in ipairs(ac)do
local B,l=a4(s);local c,j=ao.P(B+0.5,l+0.5,0);local n=(B*7+l*13+a.best[1])%11
if s==cO then f.man(c,j+8,56,{coat=1,hat=a0 and'bowler'or'cap',legs=2})elseif a.free[s]==1 and not b4[s]then
if a0 then for m=2,0,-1 do for p=2,0,-1 do local o,y=ao.P(B+0.2+m*0.3,l+0.2+p*0.3,0);f.wheat(o,y+4)end end
else f.path({c-4,j-23,c+4,j-23});f.shape({c-8,j-14,c-8,j-27,c-4,j-31,c+4,j-31,c+8,j-27,c+8,j-14},3);f.solid(c-1,j-14,3,14)end
elseif a.free[s]==0 then
if not a0 and n%4~=3 then
local t=24+n%3*9
if n%2==0 then ao.gable(B+0.14,l+0.14,B+0.86,l+0.86,t,18,n%4==0 and'v'or'u')else ao.hip(B+0.14,l+0.14,B+0.86,l+0.86,t,16)end
ao.walls(B+0.14,l+0.14,B+0.86,l+0.86,0,t,{nl=3,nr=0,fl=t>30 and 2 or 1,w=3,dark=3})elseif n%3==0 then
for i=0,2 do local o,y=ao.P(B+0.2+i*0.1,l+0.86-i*0.04,0);f.path({o-2,y,o-3,y-10,o,y,o+2,y-12})end
f.water(c,j,aP*0.62,a5*0.6)else for M,i in ipairs({{0.66,0.66,40},{0.75,0.28,34},{0.28,0.72,36},{0.3,0.3,42}})do ao.tree(B+i[1],l+i[2],i[3]+n%3*3,(n+i[3])%4~=0)end end
end
end
for d,s in ipairs(a.p)do
local B,l=a4(s);B,l=B+0.5,l+0.5
local m,p=a.p[d-1],a.p[d+1];local a6,bk,a7,bl
if m then local o,y=a4(m);a6,bk=B-0.5-o,l-0.5-y end
if p then local o,y=a4(p);a7,bl=o-B+0.5,y-l+0.5 end
if not a6 then a6,bk=a7 or 1,bl or 0 end;if not a7 then a7,bl=a6,bk end
for i=-2,2 do if a0 or an(i)==2 then
local y=i*(a0 and 0.18 or 0.12);local cW,cT,cX,cU=-bk*y,a6*y,-bl*y,a7*y
local b7=a6~=a7 or bk~=bl
ao.line({B+cW-a6*(m and 0.5 or 0.1),l+cT-bk*(m and 0.5 or 0.1),0,B+cW+(b7 and cX or 0),l+cT+(b7 and cU or 0),0,B+cX+a7*(p and 0.5 or 0.1),l+cU+bl*(p and 0.5 or 0.1),0})
end end
if not a0 then ao.line({B-0.08,l,0,B+0.08,l,0})end
end
for d=0,a.w do for i=0,a.h*3-1 do ao.line({d,i/3+0.08,0,d,i/3+0.25,0})end end
for d=0,a.h do for i=0,a.w*3-1 do ao.line({i/3+0.08,d,0,i/3+0.25,d,0})end end
ao.line({0,a.h,0,0,0,0,a.w,0,0})ao.walls(0,0,a.w,a.h,-14,0,{dark=3})
end,{aP,a5,bT,ad})local K=b.oy;b.oy=0
local function bE(s)return Q(function()E.pass(a,s,b4,a0)end)end
b.hit(bT-a.h*aP,ad,(a.w+a.h)*aP,(a.w+a.h)*a5,function(c,t)if not c then return end
local k,i=(c-bT)/aP,(t-ad)/a5;local m,p=L((k+i)/2),L((i-k)/2)if m>=0 and m<a.w and p>=0 and p<a.h and a.free[1+m+p*a.w]==1 then bE(1+m+p*a.w)()end
end,'board')for s=1,a.w*a.h do if a.free[s]==1 then
local B,l=a4(s);local c,t=bT+(B-l)*aP,ad+(B+l+1)*a5
b.hit(c-L(aP/2),t-a5/2,aP,a5,bE(s),'cell')local m,p=a4(cO);if not b4[s]and an(m-B)+an(p-l)==1 then for i=0,1 do b.g:polyline({c-34+i,t,c,t-24+i,c+34-i,t,c,t+24-i,c-34+i,t})end end
end end
b.oy=K
b.btn(8,560,464,60,e(false,'Leave it at that'),Q(function()S(a.all-#a.p<=2 and 1 or 0,e(false,'Squares left: ')..a.all-#a.p..'. '..e(false,'Tomorrow they will say it was meant so.'))end))
end
w.load.at={440,67}am.add('load',w.load.name,{false,'Take all the crates away in the given number of trips.'},{false,'Tap a crate and it goes onto the trailer. Tap it on the trailer and it comes back to the yard. The trailer takes no more than its limit, so choose the crates to leave hardly any room on each trip.'},
{false,'All gone in time: splendid. One trip more: good enough. What is left after that somebody else will take.'})function w.load.new(a,ae)a.trips,a.trip,a.w,a.on=ae==1 and 2 or 3,1,{},{}
a.cap=70+z(6)*5;local d_=({4,2,1})[ae]or 2
local ac={}for M=1,a.trips do
local q=2+z(2);local ah=a.cap-z(d_)+1
for d=q,2,-1 do local m=N(8,_(ah-8*(d-1),V(ah/d*(60+z(80))/100)));ac[#ac+1]=m;ah=ah-m end
ac[#ac+1]=ah
end
while#ac>0 do a.w[#a.w+1]=table.remove(ac,z(#ac));a.on[#a.w]=0 end
end
local function dz(c,j,o)local J=o/2;local r=N(4,V(o*0.12))f.box(c-o*0.3,j-o*0.66,o*0.6,o*0.32)f.path({c-J+r,j-r,c+J-r,j-o+r});f.path({c-J+r+5,j-r,c+J-r,j-o+r+5})
for d=1,3 do f.path({c-J+r+(o-2*r)*d/4,j-r,c-J+r+(o-2*r)*d/4,j-o+r})end
f.path({c-J+r,j-r,c+J-r,j-r,c+J-r,j-o+r,c-J+r,j-o+r,c-J+r,j-r})f.box(c-J,j-o,o,o)end
local function da(c,h,n)f.ball(c,h,5);for d=0,5 do local m=d*math.pi/3;f.ball(c+math.cos(m)*11,h+math.sin(m)*11,2)end
f.ball(c,h,n*0.5,2);f.ball(c,h,n*0.6,2);f.ball(c,h,n,1)end
function w.load.draw(a,h)local cf=L(N(0,b.Odds.s(1)-5)/2)+(b.Odds.has('pack')and 2 or 0);local cI=a.cap+cf
local as,ah,bc=0,0,{}for d=1,#a.w do if a.on[d]==1 then as=as+a.w[d]elseif a.on[d]==0 then ah=ah+1 end end
b.bold(16,h-6,a.trip>a.trips and e(false,'One trip more')or e(false,'Trip ')..a.trip..e(false,' of ')..a.trips,190,22)b.bold(200,h-6,as..e(false,' of ')..cI..e(false,' kg'),220,22)b.text(16,h+20,(ah>0 and e(false,'Crates in the yard: ')..ah or e(false,'The yard is empty, send it off.'))..(cf>0 and e(false,' · you are strong, limit up by ')..cf or''),410,17)
local K=b.oy;b.oy=0
local function c3(v)return 34+L(v*0.72)end
local c,ak,bx=74,0,{}local Y='load'for d=1,#a.w do Y=Y..a.on[d]..a.w[d];if a.on[d]==1 then local o=c3(a.w[d])if ak==0 and c+o>410 then ak,c=1,74 end
local j=290
if ak==1 then for M,p in ipairs(bx)do if p[1]<c+o and p[1]+p[2]>c then j=_(j,290-p[2])end end else bx[#bx+1]={c,o}end
bc[#bc+1]={c+o/2,j,o,d};c=c+o+3
elseif a.on[d]==0 then bc[#bc+1]={8+((d-1)%6+0.5)*77,476+L((d-1)/6)*88,c3(a.w[d]),d}end end
f.show(Y,4,128,475,572,function()table.sort(bc,function(m,p)if m[2]~=p[2]then return m[2]<p[2]end;return m[4]<p[4]end)
for M,y in ipairs(bc)do dz(y[1],y[2],y[3])end
da(196,341,34);da(276,341,34)f.shape({152,326,162,306,310,306,320,326,312,326,304,313,168,313,160,326},1)for i=0,1 do f.box(62+i*354,240,8,50)end
f.solid(68,298,12,8);f.box(84,297,22,11)
f.solid(58,290,372,4);for d=1,5 do f.path({60+d*61,294,60+d*61,316})end;f.box(60,294,368,22)f.ball(466,312,6,1);f.shape({428,300,464,308,464,316,428,314},1)f.ball(446,367,8,1);f.solid(443,314,6,48);f.solid(74,316,6,59);f.solid(66,372,22,4)
f.lamp(34,374,150)f.path({180,376,180,190,300,190,300,376});for d=0,5 do f.lines(184,194+d*30,112,27,9)end;f.mark({180,376,180,190,300,190,300,376})for d=0,18 do f.path({6+d*26,166,6+d*26,376})end
f.lines(4,134,471,30,5);f.box(4,164,471,6)
f.path({4,376,475,376})for n=0,6 do for d=0,11 do local m,p=14+d*40+n%2*20,392+n*27;f.path({m-9,p+2,m-4,p,m+5,p,m+9,p+2})end end
end)for M,y in ipairs(bc)do local d,o=y[4],y[3]b.bold(y[1]-o/2,y[2]-o*0.5-(o>50 and 10 or 8),tostring(a.w[d]),o,o>50 and 18 or 14,true)
local v=a.on[d]==1 and o or 76;local g=a.on[d]==1 and o or 86
b.hit(y[1]-v/2,y[2]-g,v,g,Q(function()if a.on[d]==1 then a.on[d]=0 elseif as+a.w[d]>cI then b.err=e(false,'The axle creaked a warning: that makes ')..as+a.w[d]..e(false,' kg.')else a.on[d]=1 end
end),(a.on[d]==1 and'off 'or'crate ')..d)end
b.oy=K
b.btn(8,562,464,62,e(false,'Send the trailer off'),Q(function()if as==0 then b.err=e(false,'The driver refused to carry air.');return end
for d=1,#a.w do if a.on[d]==1 then a.on[d]=2 end end
a.trip=a.trip+1
if ah==0 then S(a.trip-1<=a.trips and 3 or as<=a.cap/2 and 2 or 1,a.trip-1<=a.trips and e(false,'The yard is empty, one could dance in it. The owner counted twice and silently shook your hand.')or e(false,'All gone, but the driver will remember the extra trip.'))
elseif a.trip>a.trips+1 then S(ah<=2 and 1 or 0,e(false,'Crates left: ')..ah..e(false,'. The watchman is sitting on them, having supper.'))elseif a.trip>a.trips then b.err=e(false,'No trips left. You talked the driver into one more.')end
end))end
w.dx.at={440,67}am.add('dx',w.dx.name,{false,'Hear the patient out and name the illness.'},{false,'The patient complains, you ask or examine. Every answer gives one sign, and it goes into your notes. The questions are few. The handbook tells which signs belong to which illness. When you know, tap "Give a diagnosis".'},
{false,'A diagnosis is given once. The fewer the questions, the greater the skill.'})local ct={{false,'Breathe deeply'},{false,'Let us take your temperature'},{false,'Where does the belly hurt?'},{false,'A drop of blood, please'},{false,'Say "ah"'},{false,'What did you eat?'}}
local bg={{{false,'I am breathing. It used to be free.'},{false,'Hear the whistle? It is not me, it is inside.'},{false,'It has been out of step since I was a child.'}},
{{false,'How cold. I think I have warmed it up.'},{false,'It tickles. Well, is that a lot?'},{false,'The thermometer is asking to be let out.'}},{{false,'Nowhere. It only tickles.'},{false,'Ow! Here, on the right, like a nail.'},{false,'In the pit of the stomach, like an ember.'}},
{{false,'Will you pour it back?'},{false,'It looks cloudy. Does that mean rain?'},{false,'Pale, it takes after me.'}},{{false,'A-a-ah. I can do it louder.'},{false,'A-ah... ow. It hurts to swallow.'},{false,'Ah... As if somebody wrote there with chalk.'}},
{{false,'Same as all: soup, porridge and reproaches.'},{false,'Mushrooms yesterday. Pretty ones, with spots.'},{false,'Only rusks. I fancy nothing else.'}},
}local dl={{{false,'chest clear'},{false,'rattling chest'},{false,'a heart murmur'}},{{false,'no fever'},{false,'a slight fever'},{false,'a high fever'}},{{false,'belly soft'},{false,'sore on the right'},{false,'sore in the pit'}},
{{false,'blood normal'},{false,'inflammation'},{false,'low iron'}},{{false,'throat normal'},{false,'throat red'},{false,'a white coating'}},{{false,'eats as usual'},{false,'ate mushrooms'},{false,'eats only rusks'}},
}local dr={{{false,'Doctor, for three days I am now in an oven, now in an ice hole.'},{false,'I sneeze and cough, the neighbours count aloud.'}},{{false,'My belly, doctor. As if they moved furniture in there.'},{false,'I did not sleep, I sat and listened to my belly.'}},
{{false,'No strength. I climb to the first floor in two goes.'},{false,'Nothing hurts, but somehow everywhere.'}},}local ds={1,1,1,2,2,3,2,3,3,1}function w.dx.draw(a,h)
local cP=E.ILL[a.ill];a.who=a.who or z(900)local bB={};for M,o in ipairs(a.seen)do bB[o]=true end
local cq=a.max-#a.seen
b.text(16,h-4,cq>0 and e(false,'Questions left: ')..cq or e(false,'No more questions, time to decide.'),410,19)
local K=b.oy;b.oy=0
f.show('office',8,116,471,322,function()f.mark(f.oval(113,226,76,94,24));f.mark({18,326,36,300,80,288,146,288,190,300,206,326})f.shape({206,168,190,184,206,186},2);f.shape(f.soft({204,124,464,124,464,232,204,232},2),2)
for d=0,2 do aT(4,336+d*27,300)end
f.path({226,296,262,288});for d=0,2 do f.path({232,292+d*3,270,284+d*3})end;f.shape({214,300,226,278,288,278,282,300},2)f.solid(298,290,14,10);f.path({306,290,318,264})f.lines(200,302,271,5,2);f.box(198,300,276,8);f.slope(206,308,264,14,8)
for n=0,4 do for d=0,n do local m=11-n*1.6;f.solid(440-(n*(m+4))/2+d*(m+4)-m/2,242+n*10,m,N(3,m*0.7))end end;f.box(410,236,58,62)f.path({8,320,200,320});f.path({18,320,18,124,190,124,190,320});f.path({104,124,104,320})for n=0,2 do local j=178+n*62;for d=0,4 do aT(d%3==1 and 5 or 4,36+d*33,j)end;f.box(18,j,172,4)end
end)b.rest()b.Face.who(22,136,1.82,{name='patient '..a.who,fem=a.who%2==0,age=22+a.who%52,craftId=11+a.who%9},2)b.cut(0,322,480,26);b.ink(8,322,464,2)local a1=a.seen[#a.seen]local cR=a.name and e(false,'Well, doctor? Tell me straight, I am sitting down.')or a1 and F(bg[a1][cP[a1+1]])or F(dr[ds[a.ill]][a.who%2+1])
if a1 and not a.name then b.text(220,132,F(ct[a1]),232,15);b.wrapAt(cR,220,154,238,24,3)else b.wrapAt(cR,220,140,238,25,4)end
local o='';for M,d in ipairs(a.seen)do o=o..(o~=''and', 'or'')..F(dl[d][cP[d+1]])end
b.oy=K
b.wrap(e(false,'Notes: ')..(o==''and e(false,'nothing yet')or o)..'.',312,444,22,2)
local aN=362
if not a.name then
for d,r in ipairs(ct)do local c,P=8+(d-1)%2*236,aN+L((d-1)/2)*60
if bB[d]then b.box(c+6,P+4,216,46);b.text(c+6,P+18,e(false,'asked'),216,16,true)else b.btn(c,P,228,54,F(r),Q(function()if cq>0 then a.seen[#a.seen+1]=d else b.err=e(false,'Time to decide.')end end))end
end
b.btn(8,548,300,66,e(false,'Give a diagnosis'),Q(function()a.name=1 end))else
for d,s in ipairs(a.o)do local c,P=8+(d-1)%2*236,aN+L((d-1)/2)*60
b.btn(c,P,d==5 and 464 or 228,54,F(E.ILL[s][1]),Q(function()if s==a.ill then S(#a.seen<=2 and 3 or#a.seen==3 and 2 or 1,e(false,'Right. A week later the patient came back well with a jar of jam.'))
else S(0,e(false,'You treated the wrong thing. It was: ')..b.lower(F(E.ILL[a.ill][1]))..e(false,'. The patient came back in three days, grey and polite.'))end
end))end
b.btn(8,548,300,66,e(false,'Ask some more'),Q(function()a.name=nil end))
end
b.btn(314,548,158,66,e(false,'Handbook'),Q(function()a.book=1 end))end
end
do
local b=A.V
local L,_,N,V,ag,an=A.math.fl,A.math.min,A.math.max,A.math.round,A.math.clamp,A.math.abs
local e=b.L
local C,aQ,dv,W,aA,am,ca=b.World,b.Hero,b.Scene,b.Transit,b.Odds,b.Rules,b.Week
local z,aR=dv.dice,b.Sky
local function F(l)return e(l[1],l[2])end
local x={cur=nil,film=nil}b.Way=x
local bt={foot={{{false,'A cart has caught up with you. The carter moves over: "Get in, it is dull to be silent alone."'},{{false,'Get in'},{t=-20,e=8,m=5},{false,'He was silent all the way. But not alone.'}},{{false,'Walk on'},{m=2},{false,'The cart went round the bend. An hour later you overtook it.'}}},
{{false,'The footbridge has fallen in. One plank is left and a note: "it holds".'},{{false,'Across the plank'},{},{false,'It holds. Whoever wrote it knew.'},{3,62},{h=-4,st=5,t=20},{false,'It did hold. Until you. You are drying and thinking of the author.'}},{{false,'Look for a ford'},{t=40,e=-5},{false,'A cow found the ford. You followed her.'}}},
{{false,'Two men come towards you. They walk too much in step and look at your bag.'},{{false,'Walk straight and look them in the eye'},{m=6},{false,'They remembered they were going the other way.'},{5,50},{rob=30,st=12},{false,'They liked your eyes. They liked the purse better.'}},{{false,'Run across the field'},{e=-10,t=15},{false,'They did not follow over ploughed land: their boots were new.'},{2,68},{rob=30,h=-5,e=-10},{false,'They caught you at the second furrow. They gave the hat back.'}}},
{{false,'An apple tree by the road. Nobody\'s, apart from a sign "mine".'},{{false,'Fill your pockets'},{s=12,r=1},{false,'Sour. But plenty.'},{3,70},{s=6,h=-3,m=-3},{false,'The sign did not lie. The owner has a dog, too.'}},{{false,'Pass by'},{m=3},{false,'Somebody behind the tree praised you.'}}},
{{false,'A cloud lay down on the road, and the first drop went right down your collar.'},{{false,'Wait under a tree'},{t=45,e=4},{false,'A hare and a postman were there already. They moved over.'}},{{false,'Walk on, you are not sugar'},{h=-4,st=3},{false,'Not sugar. Yet you got soft.'}}},
{{false,'An old woman carries two baskets and pretends they are light.'},{{false,'Carry them'},{t=25,e=-6,s=25,m=8},{false,'There were bricks in the baskets. She gave you a pie, just as weighty.'}},{{false,'Say hello'},{},{false,'"Good health to you," she said with reproach.'}}},
{{false,'Fresh tracks on the road, with claws. The bushes ahead went quiet.'},{{false,'Sing loudly'},{m=5},{false,'The bushes left. Their ear was good.'},{5,64},{h=-10,st=12,hurt=1},{false,'The song was not liked. You fought it off with a stick.'}},{{false,'Go round by the field'},{t=35,e=-6},{false,'The field was calm, and had more tracks.'}}},
{{false,'A man sits on a stone mending his shoe. "I am walking round the world, three years so far to this county."'},{{false,'Share your food'},{r=-1,m=12,st=-8},{false,'He gave you a map. It shows every well and one bakery.'}},{{false,'Wish him luck'},{m=3},{false,'He wrote the wish down. He has a whole book of them.'}}},
{{false,'A purse lies in the ditch. A fine one. Suspiciously dry.'},{{false,'Pick it up'},{c=4,m=4},{false,'Four dollars inside and a note: "do not waste it".'},{6,60},{c=-3,st=6},{false,'A string, laughter in the bushes. You paid the boys for the lesson.'}},{{false,'Leave it'},{m=2},{false,'The bushes sighed, disappointed.'}}},
{{false,'A fork. The signpost has been turned, and not long ago.'},{{false,'Go by the sun'},{m=4},{false,'The sun did not let you down. You set the sign straight.'},{4,66},{t=50,e=-8},{false,'The sun went behind a cloud and you went into a bog.'}},{{false,'Wait for somebody'},{t=35,e=3},{false,'A passer-by showed the way and asked who had turned the sign.'}}},
},wheels={{{false,'A nail. One on the whole road, and you found it.'},{{false,'Stop and change the wheel'},{t=5,fix='wheel'},{false,'You kept the nail so nobody else would get it.'}},{{false,'Go on as it is'},{k=-2},{false,'You got there. The wheel now has a character.'}}},
{{false,'A herd is crossing. The herdsman sleeps on the last cow.'},{{false,'Wait'},{t=25,m=2},{false,'Sixty-two went by. One came back for another look.'}},{{false,'Squeeze through'},{t=5},{false,'You got through. A cow licked the glass.'},{3,58},{k=-1,t=15,m=-3},{false,'Horns left an autograph on the side.'}}},
{{false,'A man with a cello thumbs a lift. The cello is taller than he is.'},{{false,'Take him'},{c=2,m=8,t=8},{false,'He played all the way. It came out better on the bumps.'},{6,78},{rob=25,st=10},{false,'There was a gun in the case. And a very polite request.'}},{{false,'Drive past'},{m=-2},{false,'The cello watched you go.'}}},
{{false,'A knocking under the seat. Even, as if somebody wants to get out.'},{{false,'Stop and look'},{t=25,e=-4},{false,'The last owner\'s screwdriver. He must have looked for it.'}},{{false,'Sing louder than the knock'},{m=3},{false,'At the second verse the knock gave up.'},{6,50},{k=-2,t=20},{false,'At the second verse it fell off.'}}},
{{false,'The road is washed out. Some men with a horse are waiting and do not even hide it.'},{{false,'Pay and pass · $2'},{c=-2,t=10},{false,'They pulled you through. The horse got its share.'}},{{false,'At full speed'},{m=6},{false,'You flew over. The men clapped, the horse did not.'},{3,48},{k=-2,c=-3,t=40},{false,'You stuck halfway. The price went up.'}}},
{{false,'Someone comes out of the mist. He drives in the middle and seems to be reading.'},{{false,'Sound the horn and keep to the side'},{st=3},{false,'You passed each other. He waved the book.'},{3,74},{k=-2,h=-8,hurt=1},{false,'The book was more interesting. You are in the ditch.'}},{{false,'Stop and let him by'},{t=10},{false,'He stopped beside you and finished the chapter.'}}},
{{false,'Some boys sell water at a well that is free.'},{{false,'Buy · $1'},{c=-1,m=6,st=-4},{false,'Advice came with it: a pit beyond the hill. They did not lie.'}},{{false,'Draw it yourself'},{t=5},{false,'The bucket was theirs, too. You came to terms.'}}},
{{false,'A man in a cap takes a toll at the bridge. The cap belongs to another uniform.'},{{false,'Pay · $2'},{c=-2},{false,'He wrote a receipt. On the back was somebody\'s school test.'}},{{false,'Ask for his papers'},{m=8},{false,'He had none. The bridge opened by itself.'},{5,60},{c=-4,st=5},{false,'He had them. With the fine it cost more.'}}},
},}x.EV=bt
x.EV=bt
local function bU(a,c)local k=b.person
local l=a.v and W.getVehicle(a.v)if c.t then
a.road=(a.road or 0)+c.t
local J=(b.hour or 8)*60+(b.minute or 0)+c.t;J=ag(J,0,23*60+59);b.hour,b.minute=L(J/60),L(J%60)end
k.energy=ag(k.energy+(c.e or 0),0,100);k.health=ag(k.health+(c.h or 0),3,100);k.satiety=ag(k.satiety+(c.s or 0),0,100)
k.stress=ag((k.stress or 0)+(c.st or 0),0,100);k.mood=ag((k.mood or 60)+(c.m or 0),0,100)k.cash=N(0,k.cash+(c.c or 0));k.rations=N(0,(k.rations or 0)+(c.r or 0))local o=''if c.rob then local q=_(k.cash,L(k.cash*c.rob/100)+1);k.cash=k.cash-q;if q>0 then o=' '..e(false,'Lost ')..b.dollars(q)..'.'end end
if l and c.k then l.cond=N(0,l.cond+c.k)end
if c.hurt and b.Body then o=o..' '..(b.Body.hurt(k,({'ribs','leg','arm','cut'})[z(4)],e(false,'An accident on the road.'))or'')end
return o
end
local function d2(c,a)local o={}local function v(l,dT,dF)if l and l~=0 then o[#o+1]=e(dT,dF)..' '..(l>0 and'+'or'')..l end end
v(c.t,'минут','minutes');v(c.e,'бодрость','energy');v(c.h,'здоровье','health');v(c.s,'сытость','food');v(c.c,'$','$');v(c.r,'пайки','rations');v(c.k,'состояние машины','vehicle')return o[1]and' ('..table.concat(o,', ')..')'or''end
function x.locked()return x.cur~=nil end
function x.start(J,bA)local k=b.person
if not k or x.cur or bA==b.hero then return false end
local l=J=='ride'and W.getVehicle(W.activeVid)or nil
if J=='ride'and(not l or l.hex~=b.hero or l.cond<=0)then return false,e(false,'No working vehicle here')end
if l and b.Maim and b.Maim.noWheel(k)then return false,b.Maim.noWheel(k)end
if not C.routeSteps(bA)then return false,e(false,'No route')end
return A.tx(function()local U,bz={},bA
while bz and bz~=b.hero do table.insert(U,1,bz);bz=C.routeParent(bz)end
table.insert(U,1,b.hero)local a={m=J,v=l and l.id or nil,path=U,i=1,to=bA,q=0,sp=1,road=0,sky=aR.make(U)}x.cur=a
local m,p=C.S(b.hero),C.S(bA)if l and l.kind~='boat'and m and p and m~=p and not C.Cities()[p].ghost and#U>=4 then
local as=0;for d=1,#U-1 do a.i=d;as=as+(b.hero and x.plan(a,1))end;a.i=1
a.ask={pay=N(2,V((b.Civic.meanWeeklyWage(C.Cities()[m])or 20)*0.012*#U)+z(2)),t=V(as*1.04+10),k=z(5)}end
b.screen='way';return true
end)end
local function br(a,s)if not a.sky then a.sky=aR.make(a.path)end;return a.sky[s or a.i+1]or 1 end
local function aO(a)return a.v and W.getVehicle(a.v)or nil end
function x.plan(a,d)local k,av=b.person,a.path[a.i+1]if a.m=='foot'then
local cJ=b.cost(b.hero,av,b.boat)or 8
local v=br(a)local r,aD=aQ.stepEnergy(k,cJ),N(10,cJ*12)*aR.SLOW[v]
if v==4 then r=N(1,V(r*1.25))end
if d==2 then return V(aD*0.7),N(1,V(r*1.5)),3+(C.T(av)==3 and 4 or 0)+aR.ADD[v]end
return V(aD),r,v==5 and 3 or 0
end
local l=aO(a);local aT=W.roadClass(av)local dJ=W.hexHours(l,aT>=2)
local r=N(1,L(aQ.stepEnergy(k,4)*(l.kind=='car'and 0.35 or 0.6)))local aX=l.kind=='car'and(aT==0 and W.spec(l)[9]or 2)or l.kind=='cart'and 2 or 1
local v=br(a);aX=aX+aR.ADD[v]*0.5
return V(dJ*60*({1,0.75,1.3})[d]*aR.SLOW[v]),d==2 and r+1 or r,V(aX*({1,0.8+aR.FAST[v],0.4})[d]+(l.cond<4 and 4 or 0)),l.kind=='car'and(d==2 and 2 or 1)or 0
end
function x.town(a)local o=C.S(b.hero);local y=o and C.Cities()[o];return y and not y.ghost and o or nil end
local cz={{false,'a jar with something alive'},{false,'a letter with three seals'},{false,'a cake that must not be tilted'},{false,'spectacles for somebody\'s granny'},{false,'a violin without a case'}}
local function S(a,aG)x.cur=nil
if a.job and b.hero==a.to then
local bn=V(a.road-a.job.t);local q=bn<=0 and a.job.pay or bn<=60 and L(a.job.pay/2)or 0
b.person.cash=b.person.cash+q
local o=q==0 and e(false,'The parcel was so late that nobody waited for it. No pay.')or bn>0 and e(false,'The parcel was late. They paid half: ')..b.dollars(q)..'.'or e(false,'The parcel came on time: ')..b.dollars(q)..'.'
aG=(aG and aG..' 'or'')..o;b.log(e(false,'A parcel'),F(cz[a.job.k])..'. '..o)end
b.sel,b.center=b.hero,b.hero
W.syncHere();C.updateRoutes()local o=C.S(b.hero)if o then b.Know.onArrive(o);b.Store.swapActiveTown(o);b.screen='place'else b.screen='map'end
if b.Story then b.Story.check()end
if aG then b.err=aG end
if b.Story and b.Story.pending then b.screen='story'end
end
function x.stop()local a=x.cur;if not a then return false end;return A.tx(function()S(a,a.msg);return true end)end
local function cK(k)if not k.alive and(k.deathCause==nil or k.deathCause=='exhaustion')then k.deathCause='road'end;if not k.alive then x.cur=nil end;return not k.alive end
function x.limit(a)return(a.m=='ride'and aO(a)and aO(a).kind=='car'and 24 or 22)*60 end
function x.go(d)local a,k=x.cur,b.person
if not a or a.ev then return false end
if a.broken then b.err=e(false,'First mend the vehicle.');return false end
local l=aO(a);local av=a.path[a.i+1]if a.m=='ride'then
if not l or l.cond<=0 then return x.stop()end
if l.kind=='car'and(l.fuel or 0)<=0 then b.err=e(false,'The tank is empty. Leave the car here and walk on, it will wait.');return false end
if l.kind=='boat'and not W.shore(av)then return A.tx(function()S(a,e(false,'On foot from here: the boat stays by the water.'));return true end)end
end
local aD,r,aX,dH=x.plan(a,d)local bj=(b.hour or 8)*60+(b.minute or 0)
if bj+aD>x.limit(a)then b.err=e(false,'It is too late. You need a place for the night.');return false end
if k.energy-r<A.cfg.energyStop then b.err=e(false,'No strength left. Rest or stay for the night.');return false end
return A.tx(function()a.msg,a.sp,a.ask=nil,d,nil;a.road=(a.road or 0)+aD
bj=bj+aD;b.hour,b.minute=L(bj/60),L(bj%60)k.energy=N(0,k.energy-r)b.hero=av;a.i=a.i+1
if l then l.hex=av;if l.kind=='car'then l.fuel=N(0,l.fuel-dH)end end
b.Items.onHexEnter(av);if l then W.activeVid=l.id end;W.syncHere()if aX>0 and z(100)<=aX then
if l and l.kind=='car'and l.cond>2 and b.Fix and a.i<#a.path and z(100)<=60 then b.Fix.breakdown(a)elseif l then l.cond=N(0,l.cond-2);a.msg=l.kind=='car'and e(false,'Something crunched and went its own way.')or e(false,'The axle creaked and sagged.')
if l.cond==0 then a.msg=e(false,'It goes no further. You have arrived, but not there.')elseif d==2 and z(100)<=12 then a.msg=a.msg..bU(a,{h=-6,hurt=1})end
else k.health=N(3,k.health-3);a.msg=e(false,'Haste, a stone, a knee. The stone is fine.')end
end
if a.i>=#a.path then S(a,a.msg);return true end
local o=x.town(a)if o and o~=a.seen then a.seen=o;a.msg=(a.msg and a.msg..' 'or'')..e(false,'You have entered the town of ')..C.title(C.Cities()[o])..'.'end
a.q=a.q+1
local dO=bj>=20*60 and 8 or 0
if not b.noEvents and not a.broken and not o and z(100)<=a.q*9+dO then
local R=bt[a.m=='foot'and'foot'or'wheels'];local q=z(#R);if q==a.last then q=q%#R+1 end
a.ev,a.last,a.q=q,q,0
end
return true
end)end
function x.answer(d)local a=x.cur;local r=a and a.ev and bt[a.m=='foot'and'foot'or'wheels'][a.ev]
if not r then return false end
local K=r[d+1]if(K[2].c or 0)<0 and b.person.cash<-K[2].c then b.err=e(false,'You do not have that much.');return false end
if(K[2].r or 0)<0 and(b.person.rations or 0)<1 then b.err=e(false,'You have no rations.');return false end
return A.tx(function()local aT=not K[4]or z(100)<=ag(K[4][2]+(aA.s(K[4][1])-5)*6,8,95)local c=aT and K[2]or K[5]a.ev=nil;a.msg=F(aT and K[3]or K[6])..bU(a,c)..d2(c,a)if c.fix and b.Fix and a.m=='ride'and aO(a)and aO(a).kind=='car'then b.Fix.breakdown(a,c.fix)end
cK(b.person);return true
end)end
function x.rest()local a,k=x.cur,b.person
if not a or a.ev then return false end
if(b.hour or 8)>=21 then b.err=e(false,'Too late for a rest, time to sleep.');return false end
if k.energy>=96 and k.satiety>60 then b.err=e(false,'You are fresh and fed.');return false end
return A.tx(function()local cc=k.satiety<70 and(k.rations or 0)>0
if cc then k.rations=k.rations-1 end
bU(a,{t=60,e=9,s=cc and 40 or 0,st=-3})a.msg=cc and e(false,'A fire, a ration and an hour of quiet.')or e(false,'An hour on the grass. A cloud looked like your boss.');return true
end)end
local function dX(a)if x.town(a)then return nil,b.Trip and''or''end
if a.m=='ride'and aO(a)and aO(a).kind=='car'then return'ride'end
return b.person.tent and'tent'or'open'end
function x.night()local a,k=x.cur,b.person
if not a or a.ev then return false end
return A.tx(function()local cQ=ca.newLedger(k)if(k.rations or 0)>0 and k.satiety<60 then k.rations=k.rations-1;k.satiety=ag(k.satiety+40,0,100)end
local bi=dX(a)b.pause(4)ca.passNight(cQ,bi)if cK(k)then b.screen='bio_end';return true end
b.hour,b.minute=8,0
a.q=_(a.q+2,6)a.msg=bi=='open'and e(false,'A night under the sky. The stars were good, the ground was not.')or bi=='tent'and e(false,'A night in the tent. Somebody walked around it and sighed.')or bi=='ride'and e(false,'A night on the back seat. You now have its shape.')or e(false,'A night under a roof.')
if(k.illness or 0)>=2 then a.msg=e(false,'You have fallen ill on the road. Find a doctor in the next town.')end
if(b.Biz and b.Biz.pendingEvent)or(b.Social and b.Social.pendingReq)or b.Scene.q[1]or(b.Events and b.Events.pending)or(b.Story and b.Story.pending)then ca.afterTurn(cQ,false)end
return true
end)end
function x.fuel()local a=x.cur;local l=a and aO(a)if not l then return false end
if l.kind=='car'and l.fuel<W.tank(l)then
if not x.town(a)then b.err=e(false,'Petrol is sold only in towns.');return false end
elseif l.cond>=9 then b.err=e(false,'Everything is in order.');return false
elseif not x.town(a)and not b.Items.hasItem(9)then b.err=e(false,'On the road you mend with your own parts, and you have none.');return false end
local ba,J=W.refuelOrRepair(l);if not ba then b.err=J else a.msg=e(false,'Done, you can go.')end
return ba
end
function x.onward()local a=x.cur
if not a then return false end
local dW=a.seen
for M=1,90 do
if not x.go(a.sp or 1)then break end
if x.cur~=a or a.broken or a.ev or a.msg or a.seen~=dW or br(a)~=br(a,a.i)then break end
b.pause(3)end
return true
end
local function dR(m,p)
local i,bp,d={},{},1
local cg={};for M,a in ipairs(C.Cities()[p].cells)do cg[a]=true end;if C.Cities()[p].stop then cg[C.Cities()[p].stop]=true end
for M,a in ipairs(C.Cities()[m].cells)do i[#i+1]=a;bp[a]=0 end
local aM=C.Cities()[m].stop;if aM and not bp[aM]then i[#i+1]=aM;bp[aM]=0 end
while i[d]do
local s=i[d];d=d+1
if cg[s]then local aj={};while s~=0 do table.insert(aj,1,s);s=bp[s]end;return aj end
for G=1,6 do local X=C.near(s,G);if X and not bp[X]and C.railed(s,X)then bp[X]=s;i[#i+1]=X end end
end
end
local function dZ(m,p)local al,aC=C.xy(m);local aw,aY=C.xy(p);local G=N(an(al-aw),an(aC-aY));local k={}
for d=0,G do k[d+1]=1+V(al+(aw-al)*d/G)+V(aC+(aY-aC)*d/G)*b.cols end
return k
end
local dp={rail='train',air='plane',bus='bus',lift='lorry'}function x.roll(aE,aK,bq,d1)x.film=nil
if not b.canFilm or not b.person.alive or aK==bq then return end
local m,p=C.S(aK),C.S(bq);local U
if aE=='rail'or aE==nil then U=m and p and dR(m,p)end
if not U and aE~='air'then local y=p or-1;U=C.roadPath(aK,function(s)return s==bq or C.S(s)==y end);if U and aE==nil then aE='bus'end end
if aE=='air'or not U then U=dZ(aK,bq);if aE~='air'then aE=aE or'bus'end end
if#U<3 then return end
local u={m=aE or'rail',path=U,at=1,step=aE=='air'and 2 or 1,from=m,to=p,err=b.err,t0=d1,t1=b.elapsed*24+(b.hour or 8),n=0}if#U>40*u.step then u.step=math.ceil(#U/40)end
u.ev=b.screen=='scene'and b.Scene.q[1]~=nil
x.film=u;b.err=nil
end
function x.tick()local u=x.film
if not u then return false end
u.wait=nil
local cN=L(#u.path/2)if u.ev and u.at+u.step>cN then u.ev=nil;u.at=N(1,cN);b.screen='scene';return true end
u.at=u.at+u.step
if u.at>=#u.path then return x.land()end
return true
end
function x.land()
local u=x.film;if not u then return false end
x.film=nil;b.err=u.err
local o=u.back or(C.S(b.hero)and'place'or'map')b.screen=u.ev and'scene'or o~='way'and o or C.S(b.hero)and'place'or'map'return true
end
function x.force(o)local u=x.film
if u then
if o=='way'then return nil end
if o=='scene'and not u.ev and b.Scene.q[1]then return nil end
if o~='scene'then u.back=o end
return'way'end
if x.cur and o~='way'and not(o=='hands'and x.cur.broken)then return'way'end
end
local function b7(u)if u.wait then return end
u.wait=true
local ba,n=pcall(function()return ctx:after(u.m=='air'and 500 or 420,function()
if x.film~=u or not u.wait or b.task then u.wait=nil;return end
b.run(function()return b.ready(b.act(x.tick))end,false)end)end)u.hand=not ba or n==false
end
local function c7(U,D,bJ,b2,bq,c8)local cp=b.oy;b.oy=0
local cZ=C.travel(U,D,bJ);local c,h=cZ(U[D])
if bJ then local B,l=cZ(bq or U[#U]);local G=N(1,((B-c)^2+(l-h)^2)^0.5)for d=34,_(G,420),22 do local m,p=c+(B-c)*d/G,h+(l-h)*d/G;local r,u=m+(B-c)*12/G,p+(l-h)*12/G;if m>2 and m<478 and r>2 and r<478 and p>90 and p<425 then for i=-1,1 do b.line(m,p+i,r,u+i)end end end end
if c8 then aR.paint(c8,86,428)end
local bM=b2=='hero'local v,g=bM and 23 or 30,bM and 27 or 18
b.cut(c-v,h-g-2,v*2,g*2);b.box(c-v,h-g-2,v*2,g*2);b.box(c-v+1,h-g-1,v*2-2,g*2-2);b.pic(b2,c,h-2)b.cut(0,0,480,84);b.cut(0,428,480,372);b.ink(0,428,480,3)
b.oy=cp
end
local function bZ(c,h,dL,l,J)b.text(c,h,dL,130,15);b.box(c+120,h+2,98,12);local q=L(94*ag(l,0,J)/J);if q>0 then b.ink(c+122,h+4,q,8)end
end
am.add('way',{false,'The road'},{false,'Get there on foot or in your vehicle. Every move is one square of the map.'},
{false,'Choose a pace, calm or fast. Faster takes more strength, fuel and risk. "Rest" gives strength back in an hour, "Night" takes you to the morning. The weather is seen ahead: snow and ice are slower and more dangerous. In a town on the way you may refuel, mend or stay. "Go on" keeps the pace until a decision is needed.'},
{false,'On the road you meet people, beasts and weather. How it ends depends on your traits.'})local function dB(u)local bJ=u.m=='air'local D=_(u.at,#u.path)c7(u.path,D,bJ,dp[u.m]or'bus')
local bI=(D-1)/N(1,#u.path-1)local g=L(u.t0+(u.t1-u.t0)*bI)%24
b.header((u.from and C.title(C.Cities()[u.from])or e(false,'The road'))..' - '..(u.to and C.title(C.Cities()[u.to])or''),e(false,'on the way, about ')..(g<10 and'0'or'')..g..':00')
b.box(16,440,448,18);b.ink(19,443,L(442*bI),12)local cC=bJ and{{false,'Below lie fields like a quilt sewn by different people.'},{false,'You went round a cloud. It took offence.'},{false,'The stewardess hands out sweets and calm.'}}
or{{false,'Poles walk past the window, all of them the other way.'},{false,'Your neighbour lays out food as if for a week.'},{false,'At a crossing somebody waves to everyone at once.'},{false,'The road turned and the sun changed seats.'}}
b.wrap(F(cC[L(bI*#cC*0.999)+1]),474,444,26,3)if u.hand then b.btn(8,600,464,70,e(false,'Further'),x.tick)end
b.btn(8,680,464,66,e(false,'Arrive at once'),x.land)if not b.dry and not b.hostFilm and not u.hand then b7(u)elseif b.hostFilm then u.wait=true end
end
local function ce()if x.film then return dB(x.film)end
local a,k=x.cur,b.person
if not a then b.screen=C.S(b.hero)and'place'or'map';return end
if not a.ev and am.gate('way')then return end
local l=aO(a)if a.m=='ride'and not l then a.m,a.v='foot',nil end
c7(a.path,a.i,false,a.m=='foot'and'hero'or l.kind=='car'and'call'or'lorry',nil,br(a))b.header((a.m=='foot'and e(false,'On foot: ')or W.name(l)..': ')..C.shortPlace(a.to),e(false,'squares left ')..#a.path-a.i..' · '..(#a.path-a.i)*10 ..e(false,' km'))
bZ(16,418,e(false,'Energy'),k.energy,100);bZ(246,418,e(false,'Food'),k.satiety,100)if l and l.kind=='car'then bZ(16,440,e(false,'Fuel'),l.fuel,W.tank(l))else b.text(16,440,e(false,'Rations: ')..(k.rations or 0),220,15)end
if l then bZ(246,440,e(false,'Condition'),l.cond,10)else b.text(246,440,k.tent and e(false,'You have a tent')or e(false,'No tent'),220,15)end
b.line(14,462,466,462)local h=468
if a.ev then
local r=bt[a.m=='foot'and'foot'or'wheels'][a.ev]
b.wrap(F(r[1]),h,444,26,5)for d=1,2 do b.btn(8,630+(d-1)*66,464,60,F(r[d+1][1]),function()x.answer(d)end)end
return
end
am.mark('way',440,470)if a.msg then h=b.wrap(a.msg,h,414,20,3)+2 end
if a.broken and b.Fix then return b.Fix.panel(a,h,'way')end
if a.job then local q=V(a.job.t-(a.road or 0));b.text(16,h,q>=0 and e(false,'Parcel: you have ')..(q>=60 and L(q/60)..e(false,' h ')or'')..q%60 ..e(false,' min left')or e(false,'The parcel is late, minutes: ')..-q,414,18);h=h+22 end
local av=a.path[a.i+1]local m={}if C.W(av)then m[#m+1]=e(false,'water')elseif C.T(av)==3 then m[#m+1]=e(false,'hills')end
if C.B(av)==1 then m[#m+1]=e(false,'forest')end
if W.roadClass(av)>0 then m[#m+1]=e(false,'a road')else m[#m+1]=e(false,'no road')end
local o=C.S(av);if o and not C.Cities()[o].ghost then m[#m+1]=C.title(C.Cities()[o])end
if h<534 then b.text(16,h,e(false,'Weather: ')..aR.ahead(a.sky,a.i+1)..'.',414,18);h=h+22 end
if h<534 then b.text(16,h,e(false,'Ahead: ')..table.concat(m,', ')..'.',414,18)end
local dj=a.m=='foot'and{{false,'Walk'},{false,'Fast'}}or{{false,'Steady'},{false,'Fast'},{false,'Slow'}}local cY=a.m=='foot'and{1,2}or{3,1,2}local v=#cY==2 and 230 or 152
for q,d in ipairs(cY)do
local c=8+(q-1)*(v+4);local aD,r,aX=x.plan(a,d)
b.card(c,556,v,78,function()x.go(d)end)b.bold(c+4,561,F(dj[d]),v-8,20,true)b.text(c+4,587,(aD>=60 and L(aD/60)..e(false,' h ')or'')..(aD%60>0 and aD%60 ..e(false,' min')or'')..e(false,', energy ')..r,v-8,15,true)b.text(c+4,608,aX>0 and e(false,'risk ')..aX..'%'or e(false,'no risk'),v-8,15,true)
end
local db=l and 113 or 152;local bQ={{e(false,'Rest'),x.rest},{e(false,'Night'),x.night}}if l then bQ[3]={l.kind=='car'and l.fuel<W.tank(l)and e(false,'Petrol')or e(false,'Repair'),x.fuel}end
bQ[#bQ+1]={l and e(false,'Go on')or e(false,'Go on'),x.onward}
for d,p in ipairs(bQ)do b.btn(8+(d-1)*(db+4),640,db,52,p[1],p[2])end
local y=x.town(a)if a.ask then
if h<534 then b.text(16,h,e(false,'To take along: ')..F(cz[a.ask.k])..'.',448,17)end
b.btn(244,698,228,50,e(false,'Take the parcel · ')..b.dollars(a.ask.pay),function()A.tx(function()a.job,a.ask=a.ask,nil;return true end)end)
end
b.btn(8,698,a.ask and 232 or 464,50,y and e(false,'Stay in ')..C.title(C.Cities()[y])or a.m=='ride'and e(false,'Leave the vehicle and get off')or e(false,'Leave the way'),x.stop)end
x.wx,x.apply=br,bU
A.reg('way',{
reset=function()x.cur,x.film=nil,nil end,extra=function()return{c=x.cur}end,setExtra=function(c)x.cur,x.film=c.c,nil end,screens={way=ce},})
end
do
local b=A.V
local L,_,N,V,ag=A.math.fl,A.math.min,A.math.max,A.math.round,A.math.clamp
local e,dS=b.L,b.roll
local C,aQ,bw,dg,f,ao,aA=b.World,b.Hero,b.House,b.Home,b.Pen,b.Iso,b.Odds
local H,bu=b.Street,b.EduLaw
local aH,z=H.kit,b.Scene.dice
local function F(l)return e(l[1],l[2])end
local function bo()return b.elapsed or 0 end
local bR={{{false,'A cottage on the outskirts'},{4,3},{{2,1},{3},{2,2},{4},{1,1,1}},{'kitchen','living','work','empty'},{'nursery','empty','living'}},
{{false,'A flat above a shop'},{6,5},{{3,2},{3,3},{4},{5},{2,2,1}},{'shop','kitchen','empty','living'},{'living','books','nursery','kitchen'}},{{false,'The doctor\'s house'},{4},{{3,3},{4,2},{4,3},{3,2,1}},{'office','kitchen','living','bath','garage'},{'books','office','nursery','living'}},
{{false,'The factory owner\'s mansion'},{7},{{4,4},{4,3,2},{5,4},{3,3,3},{5,3,1}},{'living','kitchen','garage','bath','gym','office'},{'office','books','living','nursery','gym','bed'}},}H.DWELL=bR
local cy={hall={3,{false,'an umbrella and change in a coat'},{false,'gloves, both for one hand'}},
kitchen={8,{false,'silver spoons, one bent'},{false,'a jar of grain with notes in it'}},living={12,{false,'a mantel clock'},{false,'a portrait in a frame: the frame is good'}},
bed={24,{false,'a box of rings'},{false,'a watch on the night table, next to an ear'}},books={14,{false,'an old atlas with gilt edges'},{false,'money between the pages, at the word "honesty"'}},
office={30,{false,'an envelope under the bills'},{false,'a signet ring and a wad of bonds'}},nursery={3,{false,'a piggy bank. You felt awkward'},{false,'a plush hare with a coin sewn in'}},
work={10,{false,'a set of chisels in velvet'},{false,'a micrometer, dear and exact'}},shop={18,{false,'the takings in a tea tin'},{false,'a box of the best gloves'}},
gym={6,{false,'a cup for the second place'},{false,'signed boxing gloves'}},bath={4,{false,'a bottle of scent, nearly full'},{false,'a silver soap dish'}},
garage={11,{false,'tools and a can of petrol'},{false,'a headlamp in its box, new'}},empty={9,{false,'a box of old letters, coins beneath'},{false,'a painting with its face to the wall'}},
}local function c1(d)return d=='hall'and e(false,'Hall')or dg.roomName(d)end
function H.plan(d,ap,q)local G,dU,i=bR[d],611+L(bo()/7)*4+q,0
local function ar(J)i=i+1;return dS(ap*53+d*7+i,dU,J)end
local b6,ai=G[2][ar(#G[2])],G[3][ar(#G[3])]
if b6==5 then ai={3+ar(2)}end
local n,at={},{}local function aU(u)local au=u==1 and G[4]or G[5]for M=1,12 do local t=au[ar(#au)];if(not at[t]or t=='empty'and ar(3)==1)and not(t=='garage'and b.year<1905)and not(b6==5 and(t=='garage'or t=='bath'or t=='shop'))then at[t]=true;return t end end
for M,t in ipairs(au)do if not at[t]and not(t=='garage'and b.year<1905)then at[t]=true;return t end end
return'empty'end
for u,a in ipairs(ai)do n[u]={};for s=1,a do n[u][s]='empty'end end
local dY=ai[1]>(ai[2]or 0)and 1 or ar(2)local cd=dY==1 and 1 or ai[1];n[1][cd]='hall'
local aN=#ai==1 and 1 or#ai==2 and 2 or 1+ar(2)local bi=aN==1 and(cd==1 and ai[1]or 1)or ar(ai[aN]);n[aN][bi]='bed';at.bed=d<4
local cV=d==2 and b6~=5 and{'shop','kitchen'}or{'kitchen','living'}for u,ak in ipairs(n)do for s,t in ipairs(ak)do if t=='empty'then
local J=cV[1];if J and(u==1 or#ai==1)and not at[J]then n[u][s]=J;at[J]=true;table.remove(cV,1)else n[u][s]=aU(u)end
end end end
local aM={}for u=1,#ai-1 do local a=ar(ai[u+1]);aM[u]={a};if ai[u+1]>=3 and d>=3 then aM[u][2]=(a+1+ar(ai[u+1]-2)-1)%ai[u+1]+1;if aM[u][2]==a then aM[u][2]=nil end end end
local bd={};if b.year>=1905 and ar(3)>1 then bd.power=1 end;if ar(2)==1 then bd.garden=1 end
return{tp=b6,r=n,st=aM,door=cd,up=bd,cond=3+ar(3)+d,rentRate=ar(90),dog=d>=2 and ar(5-d)==1 or nil,n=q}end
local function bX(n)local q=0;for M,ak in ipairs(n)do q=q+#ak end;return q end
local function aW(g,s)for u,ak in ipairs(g.b.r)do if s<=#ak then return u,s end;s=s-#ak end end
local function cn(g,u,a)local q=a;for d=1,u-1 do q=q+#g.b.r[d]end;return q end
function H.near(g,s)local u,a=aW(g,s);local aj,ak={},g.b.r[u]if a>1 then aj[#aj+1]=s-1 end;if a<#ak then aj[#aj+1]=s+1 end
for M,c in ipairs(g.b.st[u]or{})do if c==a then aj[#aj+1]=cn(g,u+1,a)end end
for M,c in ipairs(g.b.st[u-1]or{})do if c==a then aj[#aj+1]=cn(g,u-1,a)end end
return aj
end
local function bm(g,m,p)for M,d in ipairs(H.near(g,m))do if d==p then return true end end end
function H.onward(m,p,g)g=g or H.get().h
if m==p then return m end
local aK,i={[m]=m},{m}for M,n in ipairs(i)do for M,d in ipairs(H.near(g,n))do if not aK[d]then aK[d]=n;i[#i+1]=d end end end
if not aK[p]then return m end
while aK[p]~=m do p=aK[p]end
return p
end
local function ch(g,s)local u,a=aW(g,s);return g.b.r[u][a]end
b.Rules.add('burgle',{false,'A stranger\'s house'},{false,'Go through the rooms, take what is dear and leave by the hall before dawn.'},{false,'Tap a neighbouring room to go there: doors join the rooms and stairs join the floors. A quiet search takes two moves, a quick one takes one but is three times as loud. Keep still and the noise settles. The best things are in the bedroom and the office, and the owner sleeps in the bedroom.'},
{false,'Noise wakes the owner, who walks towards the sound with a lamp. If you meet you must run, hide or fight. From the ground floor you may also leave by a window, but it is heard. At dawn the whole house wakes.'})
function H.scout(d)local ap=C.S(b.hero)if not ap or d>C.Cities()[ap].class+1 then b.err=e(false,'There are no such houses here.');return false end
H.look=d;b.screen='houses';return true
end
function H.burgle(d,q)local ap,k,T=C.S(b.hero),b.person,H.get()
if not ap or d>C.Cities()[ap].class+1 then b.err=e(false,'There are no such houses here.');return false end
if T.h and not T.h.over then b.screen='burgle';return false end
if not aH.can(20,150)then return false end
return A.tx(function()T=H.get();T.last=bo();T.jobs=T.jobs+1;k.energy=k.energy-20
return b.Hands.gig('lock',{id='burgle',c=ap,k=d,n=q or 1,lv=d>=3 and 2 or 1,dark=1,back='street'})end)end
local function dC()local ap,d=C.S(b.hero),H.look or 1
local y=ap and C.Cities()[ap]if not y or y.ghost then b.screen='map';return end
b.header(F(bR[d][1]),e(false,'choose a house · a job of 2.5 h'))
local h=72
for q=1,3 do
local p=H.plan(d,ap,q);local dc=b.Market.HOMES[p.tp][4]b.card(8,h,464,162,function()H.burgle(d,q)end)local ai={};for u,ak in ipairs(p.r)do ai[u]=#ak end
bw.facade(30,h+128,ai,dc)b.bold(150,h+12,F(({{false,'Opposite the pharmacy'},{false,'Round the corner'},{false,'At the end of the street'}})[q]),310,21)
b.text(150,h+44,e(false,'rooms ')..bX(p.r)..e(false,' · floors ')..#p.r..(dc and''or e(false,' · neighbours')),310,17)local o=p.dog and e(false,'There is a bowl marked "Count" in the yard. A large bowl.')or F(({
p.up.power and{false,'Lights go out early. There is a new grating on the office window.'}or{false,'One candle in the evening. They are saving, or hiding.'},
{false,'The postman says the owner is hard of hearing. He says so to everyone.'},p.up.garden and{false,'The garden is wild, but it reaches the windows.'}or{false,'The door says "Beware of repairs". It has said so for years.'}})[q])
b.wrapAt(o,150,h+72,312,22,3)h=h+169
end
b.text(16,h+4,e(false,'The houses change every week.'),448,17)b.btn(8,614,464,60,e(false,'Change your mind'),b.go('street'))end
function H.enter(d,ap,aa,q)return A.tx(function()
local p=H.plan(d,ap,q or 1)local g={k=d,c=ap,b=p,at=p.door,up=0,noise=0,wake=52-d*5+(aa or 1)*7,left=8+V(bX(p.r)*1.75),got=0,n=0,seen={}}for s=1,bX(p.r)do if ch(g,s)=='bed'and not g.bed then g.bed=s end end
g.own,g.goal=g.bed,g.bed
if p.dog then repeat g.dog=z(bX(p.r))until g.dog~=g.at and g.dog~=g.bed end
g.note=e(false,'The lock gave way. You are in the hall. A clock ticks and somebody breathes.')H.get().h=g;b.screen='burgle';return true
end)end
local function a2(g,aG)local k=b.person
g.over=true;aH.warm(g.c,aG and 14 or 7);aH.take(k,g.got)if g.got>0 then aH.name(aG and 1 or 3)end
g.case=aH.caught(g.c,e(false,'Burglary'),40+g.got,12+g.k*4,aG and 35 or-12)b.log(e(false,'Night'),e(false,'A stranger\'s house. Taken: ')..b.dollars(g.got)..'.')
end
local function b5(g,aV)g.left,g.n=g.left-1,g.n+1
if aV>0 then g.noise=_(100,g.noise+aV)else g.noise=N(0,g.noise-14)end
if g.up<2 then
if g.noise>=g.wake then g.up=2;g.calm=0;g.goal=g.at;g.say=e(false,'A light came on. The owner is coming to the sound.')
else g.up=g.noise>=g.wake*0.6 and 1 or 0 end
else
if aV>=6 then g.goal=g.at;g.calm=0 end
if g.own~=g.goal then g.own=H.onward(g.own,g.goal,g)else g.calm=(g.calm or 0)+1;if g.calm>=2 then g.goal=g.bed;if g.own==g.bed then g.up=0;g.noise=_(g.noise,12);g.say=e(false,'The owner went back to bed. The springs sighed and all was quiet.')end end end
end
if g.up==2 and g.own==g.at then g.met=true;g.say=e(false,'The door opened and the lamp lit you both.')elseif g.left<=0 then g.met=true;g.own=g.at;g.up=2;g.say=e(false,'It is dawn. The owner came out to make coffee, and here you are.')end
end
local function c_()return V(aA.s(3)*0.8+aQ.craftLevel(b.person,24)/16+(aA.has('soft')and 4 or 0))end
local function by(g)return not g or g.over or g.met end
function H.step(s)local g=H.get().h
if by(g)or not bm(g,g.at,s)then return false end
return A.tx(function()
local u,j=aW(g,g.at),aW(g,s)local aV=N(2,9+z(5)-c_()+(u~=j and 4 or 0))g.note,g.say=(u~=j and e(false,'The third stair creaked. You are here: ')or e(false,'You moved to: '))..b.lower(c1(ch(g,s)))..'.',nil;g.at=s
if g.dog==s then
g.dog=nil;local k=b.person
if(k.rations or 0)>0 then k.rations=k.rations-1;g.note=e(false,'Two eyes opened in the dark. Count took your food and turned away.')else aV=aV+22;g.note=e(false,'Two eyes opened in the dark. Count barked. You had no food for him.')end
end
b5(g,aV);return true
end)end
function H.search(bY)local g=H.get().h
if by(g)then return false end
if g.seen[g.at]then b.err=e(false,'You have searched this room.');return false end
return A.tx(function()local s=g.at;local i=cy[ch(g,s)]or cy.empty;g.seen[s]=true;g.say=nil
local l=N(1,V(i[1]*(0.5+g.k*0.5)*(40+z(80))/100*(bY and 0.8 or 1)))if z(8)==1 then g.note=e(false,'Nothing here, only a floorboard sighed.')else g.got=g.got+l;g.note=e(false,'Found: ')..F(i[1+z(2)])..', '..b.dollars(l)..'.'end
local aV=N(bY and 14 or 4,(bY and 30 or 11)+(s==g.own and 6 or 0)+z(5)-c_())b5(g,aV);if not bY and not g.met then b5(g,1)end
return true
end)end
function H.still()local g=H.get().h;if by(g)then return false end;return A.tx(function()g.note,g.say=e(false,'You keep still and count someone\'s breaths.'),nil;b5(g,0);return true end)end
function H.out()local g=H.get().h;if by(g)then return false end
local u=aW(g,g.at)if g.at~=g.b.door and u>1 then b.err=e(false,'No way out from here: go down to the ground floor.');return false end
return A.tx(function()
g.say=nil
if g.at==g.b.door then a2(g);g.note=e(false,'You closed the door behind you. Good manners.');return true end
local ba=aA.hit((aA.run(58)))if ba then g.note=e(false,'The frame sighed and a bush took you in like family.')
else b.person.health=N(5,b.person.health-6);g.note=e(false,'Glass, a cactus, a flower bed. In that order. Even the neighbours put on the light.')end
a2(g,not ba);return true
end)end
function H.awake(m)local g,k,T=H.get().h,b.person,H.get()if not g or g.over or not g.met then return false end
A.tx(function()local n=z(100);g.say=nil
if m==1 then
if n<=aA.run(aW(g,g.at)==1 and 72 or 52)then g.note=e(false,'A fence, a garden, somebody\'s washing on your shoulders. Away.');a2(g,z(2)==1)
else g.got=L(g.got/2);k.health=N(5,k.health-12);g.note=e(false,'A bad jump from the window, half of the loot stayed in the flower bed.');a2(g,true)end
elseif m==2 then
if n<=aA.sneak(52)and g.left>0 then
g.met,g.calm,g.goal,g.noise=nil,2,g.bed,N(0,g.noise-30)local q=H.near(g,g.at);g.own=g.at==g.bed and q[z(#q)]or H.onward(g.at,g.bed,g)g.note=e(false,'The owner stood two steps away with a lamp, yawned and went back.')
else g.note=e(false,'Your boots showed under the curtain. The owner politely asked them to come out.');g.got=0;a2(g,true)end
else
aH.warm(g.c,15)if n<=8+g.k*2 then
T.kills=T.kills+1;T.ghost=bo()+10+z(20);aH.name(6);k.stress=ag(k.stress+35,0,100);k.mood=ag((k.mood or 60)-30,0,100);aH.warm(g.c,25)
g.note=e(false,'The lamp fell and went out. The owner lay still. A child began to cry.');a2(g,true)bu.openCase(g.c,e(false,'Murder'),150,60,5);g.case=true
elseif n<=50+aH.nerve(k)+aH.armed()then g.note=e(false,'A short struggle in the dark. You are stronger, the door is nearer.');a2(g,true)
else k.health=N(5,k.health-20);g.got=0;g.note=e(false,'The owner had a gun and steady hands. Only salt, but well aimed.');a2(g,true)end
end
return true
end)end
local bG
local function dQ(g)
local cS=g.up==2 and not g.over and g.own
local Y=g.k..':'..g.b.n..':'..g.c..':'..g.at..':'..g.own..':'..g.up..(g.over and 1 or 0)..(g.got>0 and 1 or 0)..(g.dog or 0)if bG and bG.k==Y then return bG.out end
local cu=bw.BASE
local aj=bw.build(g.b,g.c,function(n,O,ay,az)
local function D(s)local u,a=aW(g,s);return az+(a-1)*O,cu-(u-1)*ay end
local bM=_(56,ay-10)if not g.over then
local c,j=D(g.at)f.man(c+O/2-(g.at==g.own and O*0.24 or 0),j-4,bM,{coat=1,hat='cap',arms={16,48,-15,40},hold=g.got>0 and function(I,x)f.ball(I(-18),x(44),7,3)end or nil})
end
local c,j=D(g.own)if cS then f.man(c+O/2+(g.at==g.own and O*0.2 or 4),j-4,bM,{coat=2,legs=2,hat='scarf',fem=true,face=-1,arms={24,62,-14,46},hold=function(I,x)for d=0,7 do local m=d*0.785;f.path({I(26)+math.cos(m)*8,x(60)+math.sin(m)*8,I(26)+math.cos(m)*16,x(60)+math.sin(m)*16})end;f.ball(I(26),x(60),5,2)end})
elseif not g.over then
f.ball(c+17,j-22,4,2)if g.up==1 then for d=0,2 do f.path({c+24+d*8,j-32-d*4,c+28+d*8,j-37-d*4,c+32+d*8,j-32-d*4})end
else for d=0,2 do local m,p=c+26+d*9,j-36-d*8;f.path({m,p,m+6,p,m,p+6,m+6,p+6})end end
end
if g.dog then local B,l=D(g.dog);f.shape({B+O-34,l-4,B+O-34,l-13,B+O-16,l-14,B+O-14,l-21,B+O-6,l-19,B+O-6,l-13,B+O-11,l-11,B+O-11,l-4},1)end
b.pause(3)for u,ak in ipairs(n)do for a=1,#ak do
local m,p=az+(a-1)*O,cu-(u-1)*ay
if a<#ak then f.shape({m+O-4,p-42,m+O+4,p-42,m+O+4,p-3,m+O-4,p-3},2)end
for M,i in ipairs(g.b.st[u]or{})do if i==a then
local q=7;local v,y=_(34,O*0.42),ay/q;local o=m+O*0.5
f.shape({o+v-12,p-ay-2,o+v+8,p-ay-2,o+v+8,p-ay+3,o+v-12,p-ay+3},2)local k={o,p-3};for d=1,q do k[#k+1]=o+(d-1)*v/q;k[#k+1]=p-d*y;k[#k+1]=o+d*v/q;k[#k+1]=p-d*y end
for d=q,1,-1 do k[#k+1]=o+d*v/q;k[#k+1]=p-d*y+y*1.7>p-3 and p-3 or p-d*y+y*1.7 end
f.shape(k,4)
end end
end end
end,function(c,h,O,ay,u,a)local s=cn(g,u,a)if not g.over and s~=cS and s~=g.at then f.slope(c+3,h+3,O-6,ay-6,8)end
end)bG={k=Y,out=aj}return aj
end
local function ce()local T=H.get();local g=T.h
if not g then b.screen='street';return end
if not g.b then local d,a=g.k,g.c;H.enter(d,a,1);g=H.get().h end
if b.Rules.gate('burgle')then return end
b.header(e(false,'A stranger\'s house'),F(bR[g.k][1])..(g.over and''or e(false,' · moves until dawn ')..g.left))local aj=dQ(g)
if b.dry then return end
local n,M,O,ay,az=bw.layout(g.b)local cp=b.oy;b.oy=0
ao.show(aj)if not by(g)then for M,s in ipairs(H.near(g,g.at))do
local u,a=aW(g,s);local c,h,o=az+(a-1)*O,bw.BASE-u*ay,c1(n[u][a])local q=g.seen[s]and 13 or 15
b.cut(c+4,h+4,O-7,20);b.box(c+4,h+4,O-7,20);b.text(c+5,h+6,o,O-9,q,true)
b.hit(c,h,O,ay,function()H.step(s)end,o)end end
b.oy=cp
b.bar(408,g.up==2 and e(false,'Owner is up')or g.up==1 and e(false,'He stirs')or e(false,'Noise'),_(100,V(g.noise/g.wake*100)),100)b.bold(16,438,e(false,'In the bag: ')..b.dollars(g.got),400,20)
if not g.over then b.Rules.mark('burgle',440,438)end
local h=b.wrap((g.say and g.say..' 'or'')..g.note,468,444,22,3)+4
if g.over then
b.wrap(g.case and e(false,'You were recognised. Court in three days.')or e(false,'In the morning the paper will say "persons unknown". That is you.'),h,444,22)
b.btn(8,610,464,68,e(false,'Into the night'),function()A.tx(function()H.get().h=nil end);b.screen='street'end)elseif g.met then
for d,G in ipairs({{false,'Run'},{false,'Hide'},{false,'Fight'}})do b.btn(8+(d-1)*156,556,152,72,F(G),function()H.awake(d)end)end
else
local bB=g.seen[g.at]b.btn(8,546,228,60,bB and e(false,'Searched')or e(false,'Search quietly'),function()H.search()end)b.btn(244,546,228,60,bB and e(false,'Searched')or e(false,'Search quickly'),function()H.search(true)end)
b.btn(8,614,228,60,e(false,'Keep still'),H.still)b.btn(244,614,228,60,g.at==g.b.door and e(false,'Leave with the loot')or aW(g,g.at)==1 and e(false,'Out of the window')or e(false,'Way out: the hall'),H.out)
end
end
A.reg('night',{reset=function()bG,H.look=nil,nil end,screens={burgle=ce,houses=dC}})
end
do
local b=A.V
local L,_,N,V,ag,an=A.math.fl,A.math.min,A.math.max,A.math.round,A.math.clamp,A.math.abs
local e,E,f,am,aA=b.L,b.Hands,b.Pen,b.Rules,b.Odds
local w,S,Q,z=E.G,E.finish,E.act,b.Scene.dice
local C,aQ,W,Z=b.World,b.Hero,b.Transit,b.Gigs
local aL,aJ,aB=math.sin,math.cos,math.pi
local function F(l)return e(l[1],l[2])end
local function bo()return b.elapsed or 0 end
w.wire={name={false,'The circuit'},at={438,64}}am.add('wire',w.wire.name,{false,'Join every device to the fuse with the same number.'},
{false,'Tap a device, then lead the wire: tap the next nail or a farther one in a straight line. Wires do not cross and do not go through beams. Tap your own wire to cut it back to that place, but a metre is lost.'},
{false,'The wire on the reel is counted. The less you relay, the higher the mark.'})local cv,cw={0,1,0,-1},{-1,0,1,0}function w.wire.new(a,ae)local v,g,q=ae==1 and 5 or 6,ae==3 and 6 or 5,ae==1 and 3 or 4
local aI
for d3=1,60 do
if d3%4==0 then b.pause(3)end
local at,au,ac={},{},0
for M=1,q do
local U
for M=1,12 do
local D=z(v*g)if not at[D]then
local k,cl,d4={D},{[D]=true},4+z(5)while#k<d4 do
local K={}for G=1,4 do local c,h=(D-1)%v+cv[G],L((D-1)/v)+cw[G];local X=1+c+h*v
if c>=0 and c<v and h>=0 and h<g and not at[X]and not cl[X]then
local cm=0;for r=1,4 do local m,p=c+cv[r],h+cw[r];if m>=0 and m<v and p>=0 and p<g and cl[1+m+p*v]then cm=cm+1 end end
if cm==1 then K[#K+1]=X end
end end
if#K==0 then break end
D=K[z(#K)];cl[D]=true;k[#k+1]=D
end
local m,p=k[1],k[#k]if#k>=4 and an((m-1)%v-(p-1)%v)+an(L((m-1)/v)-L((p-1)/v))>=2 then U=k;break end
end
end
if not U then break end
for M,s in ipairs(U)do at[s]=true end
au[#au+1]=U;ac=ac+#U-1
end
if#au==q and(not aI or ac>aI.all)then aI={list=au,used=at,all=ac};if ac>=q*4.6 then break end end
end
if not aI then aI={list={{1,2,3,4},{v+1,v+2,v+3,v+4},{2*v+1,2*v+2,2*v+3,2*v+4}},used={},all=9}end
a.w,a.h,a.p,a.l,a.b,a.cut=v,g,{},{},{},0
for d,k in ipairs(aI.list)do a.p[d]={k[1],k[#k]};a.l[d]={}end
for s=1,v*g do if not aI.used[s]and z(5)<=2 and#aI.list==q then a.b[#a.b+1]=s end end
a.m=aI.all+7-ae;a.look=z(99999);a.sol=aI.list
end
local function bH(a,s)for d,k in ipairs(a.p)do if k[1]==s or k[2]==s then return d,true end;for M,X in ipairs(a.l[d])do if X==s then return d,false end end end
for M,X in ipairs(a.b)do if X==s then return 0,true end end
end
function w.wire.left(a)local q=a.m-a.cut;for M,R in ipairs(a.l)do q=q-N(0,#R-1)end;return q end
local function bm(a,d)local R,k=a.l[d],a.p[d];return#R>1 and(R[#R]==k[1]or R[#R]==k[2])end
w.wire.joined=bm
function w.wire.tap(a,s)local d,c6=bH(a,s)
local D=a.at
local R=D and a.l[D]if R and#R>0 and s~=R[#R]and(not d or d==D and c6 and R[1]~=s)and not bm(a,D)then
local m=R[#R];local c,h,B,l=(m-1)%a.w,L((m-1)/a.w),(s-1)%a.w,L((s-1)/a.w)if c~=B and h~=l then b.err=e(false,'A wire goes only straight: up, down or sideways.');return end
local q=N(an(B-c),an(l-h));local bC,bD=(B>c and 1 or B<c and-1 or 0),(l>h and 1 or l<h and-1 or 0)for o=1,q do local X=1+c+bC*o+(h+bD*o)*a.w;local K,r=bH(a,X);if K and not(X==s and K==D and r)then b.err=e(false,'That place is taken. Wires must not touch.');return end end
if q>w.wire.left(a)then b.err=e(false,'The reel is empty. Take off what is too long.');return end
for o=1,q do R[#R+1]=1+c+bC*o+(h+bD*o)*a.w end
if bm(a,D)then
a.at=nil
local ac=true;for i=1,#a.p do ac=ac and bm(a,i)end
if ac then S(a.cut<=1 and 3 or a.cut<=4 and 2 or 1,e(false,'The switch clicks: it glows, it rings and it turns. No sparks, and that is the best part.'))end
end
return
end
if not d or d==0 then b.err=not D and e(false,'First tap a device or a fuse.')or e(false,'The wire does not reach there.');return end
local bb=a.l[d]if c6 then
if#bb==1 and bb[1]==s then a.l[d]={};a.at=nil;return end
if#bb>1 then a.cut=a.cut+1 end
a.l[d]={s};a.at=d
else for i,X in ipairs(bb)do if X==s then if i<#bb then for t=#bb,i+1,-1 do bb[t]=nil end;a.cut=a.cut+1 end;a.at=d;break end end end
if a.cut>=a.m-4 then S(0,e(false,'The whole reel went to scraps. The owner lit a candle without a word.'))end
end
local function dA(d,c,h)if d==1 then
f.path({c-5,h-2,c-2,h-10,c,h-3,c+2,h-10,c+5,h-2});f.box(c-5,h+8,10,9);f.path({c-5,h+12,c+5,h+12});f.ball(c,h-4,13,2)elseif d==2 then
f.ball(c,h+14,3,1);f.shape({c-15,h+10,c-10,h+2,c-9,h-8,c-3,h-15,c+3,h-15,c+9,h-8,c+10,h+2,c+15,h+10},3)
elseif d==3 then
f.ball(c,h-3,3,1);for i=0,2 do local m=i*2.094+0.4;f.shape(f.oval(c+aJ(m)*8,h-3+aL(m)*8,6,5,8),4)end;f.ball(c,h-3,15,2);f.solid(c-9,h+13,18,4)else
f.ball(c-5,h-1,7,4);f.solid(c+6,h-7,8,3);f.ball(c+10,h+4,3,1);f.box(c-16,h-13,32,27)
end
end
local function dI(a)local o=L(_(438/a.w,400/a.h));return o,L(240-o*a.w/2),130 end
local function d5(d,al,aC,aw,aY)local a8=aC==aY;local m,p=_(al,aw),_(aC,aY);local q=N(an(al-aw),an(aC-aY))if d==1 then if a8 then b.ink(m,p-3,q,7)else b.ink(m-3,p,7,q)end
elseif d==2 then if a8 then b.ink(m,p-5,q,3);b.ink(m,p+3,q,3)else b.ink(m-5,p,3,q);b.ink(m+3,p,3,q)end
elseif d==3 then for i=0,q-8,14 do if a8 then b.ink(m+i,p-4,9,9)else b.ink(m-4,p+i,9,9)end end
else if a8 then b.ink(m,p-1,q,3)else b.ink(m-1,p,3,q)end;for i=4,q-4,14 do if a8 then b.ink(m+i,p-6,3,13)else b.ink(m-6,p+i,13,3)end end end
end
function w.wire.draw(a,h)local o,az,bN=dI(a)local ah=w.wire.left(a)b.text(16,70,e(false,'Wire on the reel, m: ')..ah..e(false,' · scraps ')..a.cut,410,19)local function D(s)return az+((s-1)%a.w+0.5)*o,bN+(L((s-1)/a.w)+0.5)*o end
f.show('wire'..a.look,8,116,471,548,function()for d,k in ipairs(a.p)do for r=1,2 do
local c,t=D(k[r]);local n=o/2-8
if r==1 then dA(d,c,t)else f.solid(c-4,t-16,8,5);f.solid(c-4,t+12,8,5);f.shape({c-9,t-11,c+9,t-11,c+9,t+12,c-9,t+12},2)end
f.box(c-n,t-n,n*2,n*2);f.box(c-n-3,t-n-3,n*2+6,n*2+6)
end end
for M,s in ipairs(a.b)do local c,t=D(s);local n=o/2-5
for i=0,2 do f.path({c-n,t-n+12+i*(n*0.6),c+n*0.2,t-n+9+i*(n*0.6),c+n,t-n+13+i*(n*0.6)})end
f.shape({c-n,t-n,c+n,t-n,c+n,t+n,c-n,t+n},4)end
for s=1,a.w*a.h do local c,t=D(s);f.ball(c,t,3,1)end
for r=0,3 do f.ball(r%2==0 and az-4 or az+o*a.w+4,r<2 and bN-4 or bN+o*a.h+4,4,2)end
f.box(az-10,bN-10,o*a.w+20,o*a.h+20);f.box(az-13,bN-13,o*a.w+26,o*a.h+26)end)b.oy=b.oy or 0;local K=b.oy;b.oy=0
for d,R in ipairs(a.l)do
for i=2,#R do local al,bO=D(R[i-1]);local aw,bP=D(R[i]);local n=o/2-5
local M,dD=bH(a,R[i-1]);local M,dE=bH(a,R[i]);local bC,bD=(aw>al and 1 or aw<al and-1 or 0),(bP>bO and 1 or bP<bO and-1 or 0)if dD then al,bO=al+bC*n,bO+bD*n end;if dE then aw,bP=aw-bC*n,bP-bD*n end
d5(d,al,bO,aw,bP)end
for i,X in ipairs(R)do local M,r=bH(a,X);if not r then local c,t=D(X);local a1=a.at==d and i==#R;local n=a1 and 11 or 6;b.ink(c-n,t-n,n*2+1,n*2+1);if a1 then b.cut(c-6,t-6,13,13)end end end
end
for d,k in ipairs(a.p)do for r=1,2 do local c,t=D(k[r]);local n=o/2-8
b.cut(c+n-19,t-n+1,18,20);b.bold(c+n-20,t-n+1,tostring(d),18,17,true)if a.at==d and#a.l[d]>0 and a.l[d][1]==k[r]then for i=4,6 do b.box(c-n-i,t-n-i,(n+i)*2,(n+i)*2)end end
end end
for s=1,a.w*a.h do local c,t=D(s);b.hit(c-o/2,t-o/2,o,o,Q(function()w.wire.tap(a,s)end),'nail '..s)end
b.oy=K
b.wrap(a.at and e(false,'Lead wire ')..a.at..e(false,' to its pair with the same number.')or e(false,'Tap a device and lead the wire to the fuse with the same number.'),534,444,23,2)
b.btn(8,594,464,58,e(false,'Call another man'),Q(function()a.quit=1;S(0,e(false,'Another man put in the light. You held the ladder.'))end))end
w.wheel={name={false,'Change the wheel'},at={438,64}}
am.add('wheel',w.wheel.name,{false,'Take off the flat wheel and put on the spare. Make fewer than four mistakes.'},{false,'First decide whether the car needs a support. Then undo the nuts: the number on a nut is how many turns it still needs. After each turn take the next nut but one, not a neighbour and not the same one: the good ones are ringed. Think ahead so as not to get stuck.'},
{false,'There is one drop of oil: after it any nut may be taken. No mistakes is three stars, each mistake costs.'})local du={{false,'Support'},{false,'Undo'},{false,'Lift'},{false,'Tighten'}}
local cB={{{false,'A bottle from the boot rolled off down the road by itself and vanished round the bend.'},{false,'The car went after the bottle. You caught it by the ditch.'}},
{{false,'It rained at night. Your heel sank into the roadside up to the lace.'},{false,'The jack went down, the car stayed where it was. You dug it out.'}},
{{false,'A dry level road, fit for dancing. The grasshoppers have begun.'},{false,'You put it there, stood a while and took it away. All was steady anyway.'}}}
function w.wheel.new(a,ae)a.st,a.where,a.n,a.err,a.oil,a.last=1,z(3),{0,0,0,0,0},0,1,nil
local d=z(5)local function bE(G)d=(d-1+G)%5+1;a.n[d]=a.n[d]+1 end
for M=1,5 do bE(2)end
for M=1,1+ae*2 do bE(z(2)==1 and 2 or 3)end
end
local function ax(a,aG)a.err=a.err+1;a.msg=aG
if a.err>=4 then S(0,e(false,'The wheel is jammed askew. The nuts lie in the grass, and two of them are grasshoppers.'));return true end
end
function w.wheel.prop(a,d)a.put=d~=3 and a.where==d and d or nil
if a.where==d then a.msg=d==3 and e(false,'Right: it is level here.')or d==1 and e(false,'Stones under the wheels. The car thought better of leaving.')or e(false,'A board under the jack. It will not sink now.')
else if ax(a,F(cB[a.where][2]))then return end;a.put=a.where~=3 and a.where or nil end
a.st=2
end
function w.wheel.across(a,d)return not a.last or(d-a.last)%5==2 or(d-a.last)%5==3 end
function w.wheel.nut(a,d)if a.st~=2 and a.st~=4 then return end
if a.n[d]<1 then b.err=a.st==2 and e(false,'This one is off already.')or e(false,'This one is tight already.');return end
local dG=w.wheel.across(a,d)or a.free
a.n[d]=a.n[d]-1;a.msg=nil
if not dG and ax(a,a.last==d and e(false,'The same nut twice in a row. The wheel creaked and turned sideways.')or e(false,'A neighbouring nut. The wheel went askew.'))then return end
a.free=nil;a.last=d
local ah=0;for i=1,5 do ah=ah+a.n[i]end
if ah>0 then return end
if a.st==2 then a.st,a.last,a.msg=3,nil,nil;return end
S(a.err==0 and 3 or a.err==1 and 2 or 1,a.err==0 and e(false,'The wheel sits as if born there. The old one lies in the boot, thinking.')or e(false,'It goes. It wags a little, like a happy dog.'))
end
function w.wheel.lift(a)a.st,a.last,a.msg=4,nil,nil;for i=1,5 do a.n[i]=1 end end
local function cs(c,h,n,a8)if a8 then f.ball(c,h,5,1);f.ball(c,h,n*0.5,2);f.ball(c,h+3,n+5,1,n-5);return end
f.ball(c,h,5,1);for d=0,4 do local m=d*2*aB/5;f.ball(c+aJ(m)*n*0.36,h+aL(m)*n*0.36,2.5,1)end
f.ball(c,h,n*0.58,2);f.ball(c,h,n,1)end
local function dV(a)local co,bd,bL=b.year<1948,a.st==3,a.where==1 and 0.085 or 0
local dx,aS=128,372
local function D(m,c,h)return dx+c*aJ(m)-h*aL(m),aS+c*aL(m)+h*aJ(m)end
local bh=bL-(bd and 0.075 or 0)
local function a_(...)local i,K={...},{};for d=1,#i,2 do K[d],K[d+1]=D(bh,i[d],i[d+1])end;return K end
local function T(aU,...)f.shape(a_(...),aU)end
local function b8(c,h,n,aU,p)local m,G=D(bh,c,h);f.ball(m,G,n,aU,p)end
local n=co and 37 or 34
local function bv(c,h)return D(bL,c,h)end
if a.put==1 then for M,i in ipairs({{46,0},{-46,0}})do local c,h=bv(i[1],i[2]-9);f.shape(f.soft({c-13,h+9,c-10,h-8,c+4,h-12,c+13,h-3,c+13,h+9},1),3)end end
if bd then
local c,h=bv(150,0);local M,y=D(bh,150,co and-42 or-26)f.solid(c-18,y,36,5);local g=h-y-12
for d=0,1 do local m,p=y+5+g*d/2,y+5+g*(d+1)/2;f.path({c-14,m,c+14,p});f.path({c+14,m,c-14,p});f.path({c-11,m,c+17,p});f.path({c+11,m,c-17,p})end
f.solid(c-22,h-8,44,8)if a.put==2 then f.box(c-40,h,80,9)end
local m,p=D(bh,210,-n);f.ball(m,p,5,1);f.ball(m,p,15,2)
local B,l=bv(304,0);cs(B,l-n,n)elseif a.put==2 then local c,h=bv(150,0);f.box(c-40,h-2,80,9)end
local c5=a.where==2 and 6 or 0
do local c,h=D(bh,0,-n+c5);cs(c,h,n)end
if not bd then local c,h=D(bh,210,-n+c5);cs(c,h,n,true)end
local function bV(c,bf,bx)local k={};for d=0,12 do local r=aB+d*aB/12;k[#k+1]=c+aJ(r)*bf;k[#k+1]=bx+aL(r)*bf end;return a_(table.unpack(k))end
if co then
f.shape(bV(0,50,-38),4);f.shape(bV(210,50,-38),4);T(1,44,-34,166,-34,166,-27,44,-27)b8(250,-98,12,2);b8(250,-98,5,1);T(1,244,-86,250,-86,250,-60,244,-60)T(3,-24,-92,-24,-126,24,-126,24,-92);T(3,34,-92,34,-126,84,-126,90,-92)f.path(a_(29,-130,29,-40));f.path(a_(94,-86,94,-40));T(1,68,-78,84,-78,84,-74,68,-74)
for d=0,5 do f.path(a_(124+d*13,-82,124+d*13,-52))end
T(1,232,-96,240,-96,240,-40,232,-40)T(1,-44,-140,104,-140,108,-132,-44,-132)T(2,-38,-34,-38,-134,92,-134,100,-96,236,-92,236,-34)else
f.shape(bV(0,42,-26),2);f.shape(bV(210,42,-26),2)
b8(256,-56,8,2,9);T(1,-66,-62,-58,-62,-58,-50,-66,-50)T(1,236,-36,270,-36,270,-27,236,-27);T(1,-74,-36,-44,-36,-44,-27,-74,-27)T(3,12,-82,30,-112,72,-112,72,-82);T(3,79,-82,79,-112,116,-112,150,-82)f.path(a_(76,-116,76,-30));f.path(a_(154,-78,150,-30));T(1,84,-70,100,-70,100,-66,84,-66);T(1,12,-70,28,-70,28,-66,12,-66)
f.path(a_(-60,-58,250,-56))T(2,-66,-26,-68,-66,-56,-78,-6,-84,20,-116,34,-122,112,-122,124,-116,162,-80,246,-72,264,-58,266,-26)end
local cE,cG=D(bL,-124,0)for r=0,3 do f.path({8,cG+r+(8-cE)*bL,471,cG+r+(471-cE)*bL})end
if a.where==1 then local c,h=bv(318,0);f.solid(c-3,h-62,5,62);f.shape({c-22,h-62,c,h-100,c+22,h-62},2);f.shape({c-9,h-68,c+9,h-68,c+9,h-80},1)
elseif a.where==2 then for d,i in ipairs({{58,390,34},{190,398,44},{330,392,50},{424,400,30}})do f.ball(i[1],i[2],i[3],d%2==0 and 4 or 3,7)end
for d=0,14 do local c,h=20+d*31,146+d*47%90;f.path({c,h,c-7,h+16})end
else for d=0,3 do f.solid(40+d*120,396,56,5)end end
for d=0,2 do local c=28+d*170;local h=158+d*47%30;f.path({c,h,c+10,h-8,c+20,h})end
f.hill(150,340,130,70);f.hill(370,340,150,96)end
local I,ad,bf=240,280,140
local function dy(a)f.show('wheel_n'..(a.st==2 and 1 or 2),8,128,471,432,function()if a.st==4 then f.ball(I,ad,20,2)else f.ball(I,ad,20,3)end
for d=0,4 do local m=(d+0.5)*2*aB/5-aB/2;f.ball(I+aJ(m)*82,ad+aL(m)*82,11,1)end
f.ball(I,ad,100,2);f.ball(I,ad,106,2);f.ball(I,ad,121,1);f.ball(I,ad,124,2)if a.st==2 then f.ball(I,ad+6,bf+8,1,bf-2)else f.ball(I,ad,bf,1)end
local k={};for d=0,24 do local m=aB+d*aB/24;k[#k+1]=I+aJ(m)*168;k[#k+1]=ad+16+aL(m)*160 end
f.path(k);for r=1,2 do local i={};for d=1,#k,2 do i[d],i[d+1]=k[d],k[d+1]-r end;f.path(i)end;f.mark(k)f.path({8,ad+16,I-168,ad+16});f.path({I+168,ad+16,471,ad+16});f.lines(8,150,463,9,4)for r=0,3 do f.path({8,(a.st==2 and 422 or 427)+r,471,(a.st==2 and 422 or 427)+r})end
end)local function bF(c,h,n)local k={};for r=0,6 do k[#k+1]=V(c+aJ(r*aB/3)*n);k[#k+1]=V(h+aL(r*aB/3)*n)end;b.g:polyline(k)end
for d=1,5 do
local m=(d-1)*2*aB/5-aB/2;local c,t=V(I+aJ(m)*58),V(ad+aL(m)*58)local q=a.n[d]if a.st==2 and q==0 then b.ink(c-4,t-4,9,9);bF(c,t,10)
elseif a.st==4 and q==0 then for n=1,18 do bF(c,t,n)end
else
bF(c,t,19);bF(c,t,18)if a.st==2 then b.bold(c-18,t-12,tostring(q),36,22,true)else b.ink(c-3,t-3,7,7)end
if a.last and(a.free or w.wheel.across(a,d))then for n=23,26 do bF(c,t,n)end end
end
b.hit(c-32,t-32,64,64,Q(function()w.wheel.nut(a,d)end),'nut '..d)
end
end
function w.wheel.draw(a,h)if not a.st then w.wheel.new(a,2)end
for d,y in ipairs(du)do local c=8+(d-1)*106
if d==a.st then b.bold(c,68,d..'. '..F(y),106,16);b.line(c,90,c+92,90);b.line(c,91,c+92,91);b.line(c,92,c+92,92)else b.text(c,68,d..'. '..F(y),106,16)end end
local K=b.oy;b.oy=0
if a.st==1 or a.st==3 then f.show('wheel_c'..a.st..a.where..(a.put or 0)..(b.year<1948 and 1 or 2),8,128,471,412,function()dV(a)end)else dy(a)end
b.oy=K
local r=e(false,'Mistakes: ')..a.err..e(false,' of 4')if a.st==1 then
local P=b.wrap(F(cB[a.where][1]),402,444,24,3)
b.bold(16,P+4,e(false,'What goes under?'),440,20)for d,y in ipairs({e(false,'Stones under the wheels'),e(false,'A board under the jack'),e(false,'Nothing, it stands well')})do b.btn(8,490+(d-1)*56,464,50,y,Q(function()w.wheel.prop(a,d)end))end
elseif a.st==3 then
b.wrap(e(false,'The nuts are off and the car is on the jack. The spare is waiting.'),406,444,24,2)b.text(16,462,r,440,18)b.btn(8,500,464,62,e(false,'Put on the spare'),Q(function()w.wheel.lift(a)end))
else
b.bold(16,424,r,440,19)local P=452;if a.msg then P=b.wrap(a.msg,P,444,24,2)end
if not a.msg or not a.last then b.wrap((a.free and e(false,'The oil has dripped. Any nut will do now.'))or(not a.last and(a.st==2 and e(false,'Undo the nuts. The number is how many turns are left. Begin with any.')or e(false,'Now tighten each one once. Begin with any.')))
or e(false,'Next but one: the good ones are ringed.'),P,444,24,3)end
if a.st==2 then b.btn(8,548,464,56,a.free and e(false,'Dripped: take any')or a.oil>0 and e(false,'A drop of oil · once')or e(false,'The oil is gone'),Q(function()if a.oil>0 and a.last then a.oil,a.free,a.msg=0,1,nil elseif a.oil>0 then b.err=e(false,'Not needed yet: begin with any.')end end))end
end
end
w.motor={name={false,'The engine is silent'},at={438,64}}am.add('motor',w.motor.name,{false,'Find what broke, replace it and start the engine.'},{false,'The upper row is the way of petrol, the lower one the way of the spark. Tap a circle behind a part to see whether it reaches that place: a tick means yes, a cross means no. The broken part is the one it reaches but does not leave. Tap the part and replace it.'},
{false,'A check takes three minutes, a replacement eight. Begin in the middle, it is faster.'})local cA={{{false,'Tank'},{false,'Tap'},{false,'Pump'},{false,'Filter'},{false,'Carburettor'}},{{false,'Battery'},{false,'Cable'},{false,'Coil'},{false,'Distributor'},{false,'Plugs'}}}
function w.motor.new(a,ae)local q=ae==1 and 1 or ae==2 and z(2)or 2
a.f,a.s={},{};while#a.f<q do local m,p=z(2),z(5);if not a.f[1]or a.f[1][1]~=m or a.f[1][2]~=p then a.f[#a.f+1]={m,p}end end
a.all,a.t,a.wrong,a.looks=q,14+q*21,0,0
end
local function cH(a,n,d)for s,u in ipairs(a.f)do if u[1]==n and u[2]==d then return s end end end
function w.motor.flows(a,n,d)for i=1,d do if cH(a,n,i)then return false end end;return true end
local function Y(n,d)return n*10+d end
local function cr(a,q)a.t=a.t-q;if a.t<=0 and not a.stars then S(0,e(false,'The hour is gone, the engine is not. You closed the bonnet politely and sent for a mechanic.'));return true end end
function w.motor.look(a,n,d)if a.s[Y(n,d)]then return end;a.looks=a.looks+1;a.s[Y(n,d)]=w.motor.flows(a,n,d)and 1 or 2;a.msg=a.s[Y(n,d)]==1 and e(false,'It comes through. All is sound up to here.')or e(false,'Dry and dark. The fault is somewhere before.');cr(a,3)end
function w.motor.swap(a)local n,d=a.pr,a.pk;if not n then return end
local s=cH(a,n,d);a.pr,a.pk=nil,nil
if s then
table.remove(a.f,s);for i=1,5 do if a.s[Y(n,i)]==2 then a.s[Y(n,i)]=nil end end
a.msg=e(false,'The old part fell to pieces in your hands. It was the one.')
else a.wrong=a.wrong+1;a.msg=e(false,'You took it off and held it to the light: sound. You put in a new one, a pity.')end
cr(a,8)end
function w.motor.start(a)if#a.f==0 then S(a.wrong==0 and a.looks<=a.all*3 and 3 or a.wrong<=1 and 2 or 1,e(false,'It sneezed, thought and began to speak evenly. The birds flew up, and so nearly did you.'));return end
a.msg=w.motor.sign(a);cr(a,2)end
function w.motor.sign(a)local m,p=not w.motor.flows(a,1,5),not w.motor.flows(a,2,5)return m and p and e(false,'It does not catch, the plugs are dry and dark: neither petrol nor spark.')or m and e(false,'There is a spark but the plugs are dry: no petrol comes.')or e(false,'It smells of petrol, but there is no spark.')
end
local function bI(n,d,c,h)if n==1 then
if d==1 then f.solid(c-5,h-24,10,5);f.path({c-20,h+4,c+20,h+4});f.shape({c-26,h-14,c-18,h-19,c+18,h-19,c+26,h-14,c+26,h+18,c-26,h+18},3)elseif d==2 then f.solid(c-14,h-20,28,6);f.solid(c-2,h-14,5,12);f.ball(c,h+4,10,2);f.box(c-26,h-2,52,12)
elseif d==3 then f.limb(c-8,h-4,3,c-24,h-22,3,2);f.ball(c,h,8,1);f.ball(c,h,20,3)elseif d==4 then for i=-2,2 do f.path({c+i*6,h-10,c+i*6,h+16})end;f.solid(c-18,h-18,36,6);f.shape({c-16,h-12,c+16,h-12,c+13,h+20,c-13,h+20},2)else f.ball(c,h-14,18,4,6);f.box(c-10,h-10,20,12);f.shape({c-20,h+2,c+20,h+2,c+14,h+20,c-14,h+20},3);f.solid(c-24,h-2,8,4)end
else
if d==1 then f.solid(c-18,h-22,8,7);f.solid(c+10,h-22,8,7);f.path({c-18,h,c-8,h});f.path({c+8,h,c+18,h});f.path({c+13,h-5,c+13,h+5});f.box(c-25,h-15,50,34)elseif d==2 then for r=0,2 do f.path({c-26,h+r,c-14,h-12+r,c-2,h+r,c+10,h+12+r,c+26,h-4+r})end;f.ball(c-25,h,4,1);f.ball(c+25,h-4,4,1)
elseif d==3 then for i=0,5 do f.path({c-15,h-12+i*5,c+15,h-9+i*5})end;f.solid(c-5,h-24,10,8);f.box(c-15,h-16,30,36)elseif d==4 then for i=-2,2 do f.solid(c+i*8-2,h-24+an(i)*3,5,9)end;f.shape({c-22,h-8,c-14,h-16,c+14,h-16,c+22,h-8,c+22,h+4,c-22,h+4},1);f.box(c-10,h+4,20,16)
else for i=-1,1 do local m=c+i*16;f.solid(m-2,h-24,4,8);f.box(m-4,h-16,8,14);f.solid(m-6,h-2,12,7);f.path({m,h+5,m,h+16,m+5,h+18})end end
end
end
function w.motor.draw(a,h)b.text(16,70,e(false,'Minutes left: ')..a.t,400,19)local function D(n,d)return 46+(d-1)*79,n==1 and 196 or 346 end
f.show('motor',8,116,471,448,function()for n=1,2 do for d=1,5 do local c,t=D(n,d);bI(n,d,c,t)end end
f.ball(438,196,12,1);for d=0,3 do local m=d*aB/2+0.6;f.shape(f.oval(438+aJ(m)*20,196+aL(m)*20,11,9,8),2)end
for d=0,2 do local p=250+d*46;for i=0,3 do f.path({412,p+8+i*8,464,p+8+i*8})end;f.box(410,p,56,40)end
f.shape({404,152,471,152,471,402,404,402},2);f.lines(404,402,67,14,3);f.box(404,402,67,14)for n=1,2 do local t=n==1 and 196 or 346;for r=0,n==1 and 5 or 1 do if n==2 or r==0 or r==5 then f.path({20,t+34+r,404,t+34+r})end end
for d=1,5 do local c=D(n,d);f.path({c,t+22,c,t+34})end end
end)local K=b.oy;b.oy=0
for n=1,2 do
b.bold(14,n==1 and 132 or 282,n==1 and e(false,'Petrol')or e(false,'Spark'),200,17)for d=1,5 do
local c,t=D(n,d)if a.pr==n and a.pk==d then for i=0,2 do b.box(c-36+i,t-30+i,72-i*2,58-i*2)end end
local o=a.s[Y(n,d)];local aq=c+26
b.cut(aq-13,t+24,26,26);b.box(aq-13,t+24,26,26);b.box(aq-12,t+25,24,24)if o==1 then b.g:polyline({aq-7,t+37,aq-2,t+43,aq+8,t+30});b.g:polyline({aq-7,t+38,aq-2,t+44,aq+8,t+31})elseif o==2 then for r=0,1 do b.line(aq-7+r,t+30,aq+7+r,t+44);b.line(aq+7+r,t+30,aq-7+r,t+44)end
else b.ink(aq-2,t+35,5,5)end
b.text(c-38,t+54,F(cA[n][d]),76,13,true)b.hit(c-38,t-32,76,54,Q(function()a.pr,a.pk=n,d end),'part '..n..d)b.hit(aq-22,t+22,44,34,Q(function()w.motor.look(a,n,d)end),'look '..n..d)end
end
b.oy=K
b.wrap(a.msg or w.motor.sign(a),424,444,25,3)
b.btn(8,512,464,62,a.pr and e(false,'Replace: ')..b.lower(F(cA[a.pr][a.pk]))..e(false,' · 8 min')or e(false,'Tap a part to replace it'),Q(function()if a.pr then w.motor.swap(a)end end))b.btn(8,582,464,68,e(false,'Start it · 2 min'),Q(function()w.motor.start(a)end))
end
local ab={}b.Fix=ab
local bg={wheel={{false,'A bang, and the car began to limp. A flat tyre.'},{false,'A wheel quietly left the game. It says "everlasting" on it.'}},motor={{false,'The engine coughed and fell silent as if it remembered an insult.'},{false,'Something sighed under the bonnet, and one could hear the grasshoppers.'}}}
function ab.breakdown(a,aU)a.broken=aU or(z(2)==1 and'wheel'or'motor');a.tried=nil
a.msg=(a.msg and a.msg..' 'or'')..F(bg[a.broken][z(2)])end
local function c4()local k=b.person;local q=N(aQ.craftLevel(k,6),aQ.craftLevel(k,19));return q>=35 and 1 or q>=12 and 2 or 3 end
ab.level=c4
function ab.begin(aU,dK,af,dN)if E.cur and not E.cur.stars then E.kept=E.cur end
E.cur=nil
local j={id=dK,lv=c4(),back=af,hard=1};for d,l in pairs(dN or{})do j[d]=l end
return E.gig(aU,j)end
function ab.price(a,af)local X=b.Jobs.current;local l=af=='way'and W.getVehicle(a.v);return l and W.fixCost(l)or N(2,V((X and X.weeklyPay or 30)*0.12))end
local function bn(a,af,y)if af=='run'then b.Runs.lose(a,y)else b.Way.apply(a,{t=y})end end
function ab.self(a,af)if a.tried then return false end;return A.tx(function()a.msg=nil;return ab.begin(a.broken,'fix_'..af,af)end)end
function ab.hire(a,af)
local q=ab.price(a,af)if b.person.cash<q then b.err=e(false,'The mechanic asks for ')..b.dollars(q)..e(false,'. You do not have that much.');return false end
return A.tx(function()b.person.cash=b.person.cash-q;bn(a,af,50);a.broken,a.tried=nil,nil;a.msg=e(false,'The mechanic came, hummed and struck once. He took the money for knowing where.');return true end)
end
function ab.wait(a,af)return A.tx(function()if af=='way'and(b.hour or 8)>=19 then b.Way.night();a=b.Way.cur;if not a then return true end else bn(a,af,150)end
a.broken,a.tried=nil,nil;a.msg=e(false,'Over two hours later a man with spanners drove by. He took no money, only your word that you will help the next one.');return true
end)end
function ab.panel(a,h,af)if a.tried then h=b.wrap(e(false,'You did not manage it yourself. The mechanic is left.'),h,444,22,2)+4 end
local aN=560
if not a.tried then b.btn(8,aN,464,56,a.broken=='wheel'and e(false,'Change the wheel yourself')or e(false,'Look for the fault yourself'),function()ab.self(a,af)end)end
b.btn(8,aN+62,464,56,e(false,'Call a mechanic · 50 min, ')..b.dollars(ab.price(a,af)),function()ab.hire(a,af)end)b.btn(8,aN+124,464,56,e(false,'Wait for a kind soul · 2.5 h'),function()ab.wait(a,af)end)
end
function ab.service(l)local k,q=b.person,W.fixCost(l)if l.cond>=9 then b.err=e(false,'Nothing to mend.');return false end
if k.cash<q then b.err=e(false,'You need ')..b.dollars(q)..'.';return false end
return A.tx(function()k.cash=k.cash-q;l.cond=_(10,l.cond+4);W.syncHere();b.err=e(false,'Mended. The bill is longer than the list of faults.');return true end)
end
function ab.garage(l)local k=b.person
if l.cond>=9 then b.err=e(false,'Nothing to mend.');return false end
if ab.day==bo()then b.err=e(false,'You have lain under the car today already.');return false end
if k.energy<22 then b.err=e(false,'You need 22 energy.');return false end
if not b.Week.spend(120)then return false end
return A.tx(function()ab.day=bo();k.energy=k.energy-12;return ab.begin(l.kind=='car'and z(3)>1 and'motor'or'wheel','fix_home','transit',{v=l.id})end)end
Z.NAMES.fix_run,Z.NAMES.fix_way,Z.NAMES.fix_home={false,'By the roadside'},{false,'By the roadside'},{false,'With your own hands'}
local function cj(aa)if aa>0 then aQ.gainCraft(b.person,6,aa);return aQ.craftName(6)..' +'..aa..'. 'end;return''end
local bS={40,35,25,15}function Z.ENDS.fix_run(a,aa)local n=b.Runs.cur;if not n then return''end
b.Runs.lose(n,bS[aa+1]);n.msg=nil
if aa>0 then n.broken,n.tried=nil,nil;return cj(aa)..e(false,'It took minutes: ')..bS[aa+1]..'.'end
n.tried=1;return e(false,'A mechanic is needed, and he takes money.')end
function Z.ENDS.fix_way(a,aa)
local n=b.Way.cur;if not n then return''end
b.Way.apply(n,{t=bS[aa+1],e=-5});n.msg=nil
if aa>0 then n.broken,n.tried=nil,nil;return cj(aa)..e(false,'It took minutes: ')..bS[aa+1]..'.'end
n.tried=1;return e(false,'A mechanic is needed, and he takes money.')
end
function Z.ENDS.fix_home(a,aa,j)local l=W.getVehicle(j.v);if not l then return''end
local q=({-1,2,4,6})[aa+1];l.cond=ag(l.cond+q,1,10);W.syncHere()return aa==0 and e(false,'It got worse. Now only the garage can help.')or cj(aa)..e(false,'Condition: ')..l.cond..'/10.'
end
E.ROLE[34],E.ROLE[31],E.ROLE[110],E.ROLE[32],E.ROLE[33],E.ROLE[85]='motor','load','load','wheel','wheel','wheel'E.BY[17]='wire'E.CALL.wire={false,'The new house is dark, and the tenants have moved in with bulbs in their hands.'}
E.CALL.wheel={false,'The wheel is on its rim, the run is in an hour, and the nuts remember the last century.'}E.CALL.motor={false,'The director\'s car is silent. The director is not.'}
E.THANKS.wire={false,'In the house you wired nothing has blown yet. The neighbours come to look.'}E.THANKS.wheel={false,'The driver you changed a wheel for came to say it is still round.'}
E.THANKS.motor={false,'The engine you revived now starts at a glance. They send you greetings and a can of oil.'}Z.GAME.wire,Z.GAME.wheel,Z.GAME.motor={false,'a circuit'},{false,'a wheel'},{false,'an engine'}
Z.JOB[#Z.JOB+1]={'shed',{false,'Put light in a shed'},{false,'The owner fears the dark, the cow fears electricity.'},'wire',150,12,1.1,17,nil,nil,nil,1895}Z.JOB[#Z.JOB+1]={'flat',{false,'A wheel by the road'},{false,'The wedding car has stopped and the bride holds the lantern.'},'wheel',90,14,0.9,6,nil,nil,nil,1912}
Z.JOB[#Z.JOB+1]={'tractor',{false,'Revive a tractor'},{false,'It has stood since spring. There is a nest in the cab; please keep quiet.'},'motor',150,14,1.2,6,nil,nil,nil,1920}
A.reg('repair',{reset=function()ab.day=nil end})
end
do
local b=A.V
local L,_,N,V,ag=A.math.fl,A.math.min,A.math.max,A.math.round,A.math.clamp
local e,E,f,am,aA=b.L,b.Hands,b.Pen,b.Rules,b.Odds
local w,S,Q,z=E.G,E.finish,E.act,b.Scene.dice
local Z,bu=b.Gigs,b.EduLaw
local function F(l)return e(l[1],l[2])end
local aZ={{{false,'Fedor Kryazh'},false,52,1,{false,'Made off with the statue of a donkey from the square. It is bronze and weighs as much as a donkey.'},{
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
{{false,'Gertrude Wolf'},true,58,4,{false,'Poisoned three husbands in a row. All three had praised her mushroom soup.'},{{{false,'The pharmacist'},{false,'She bought arsenic for mice. She has no mice.'},{false,'The neighbour bought the arsenic. I mixed up the houses.'}},
{{false,'The cook'},{false,'She never ate the soup. She said she was keeping her figure.'},{false,'The whole house ate the soup. I had seconds too.'}},{{false,'The insurance papers'},{false,'Three policies, one hand, one week.'},{false,'The first husband\'s son took them out, for himself.'}},
{{false,'The doctor'},{false,'All three had the same thing. And the same plate.'},{false,'Old age, a cold and a staircase. I wrote the papers myself.'}}}},
{{false,'Roman Strigun'},false,33,4,{false,'Robbed a bank and shot the watchman. He took just enough for a new hat.'},{{{false,'The cashier'},{false,'He took his hat off when he came in. I saw the face clearly.'},{false,'The robber was lower than the counter. This one is taller than the door.'}},
{{false,'The hatter'},{false,'He paid in new notes, the numbers in a row.'},{false,'He ordered and paid for the hat a month before.'}},{{false,'The revolver'},{false,'Found under his floorboard, one round missing.'},{false,'Rusted through. Nobody has fired it since grandfather\'s day.'}},
{{false,'His sister'},{false,'He came back at night and told me to keep quiet. I cannot.'},{false,'That evening he was minding my three. Ask them.'}}}},}
E.CASES=aZ
local dt={{false,'Three children at home and a granny with a temper. Nobody in the family has been in court before.'},{false,'The damage has been paid for, and a pie was added.'},{false,'The whole town signed a letter asking for mercy. One signature is a paw.'}}
local df={{false,'It is the third time. The other two files lie here, in a thicker folder.'},{false,'The victim was left without winter wood or faith in people.'},{false,'There was laughter at the questioning. The record confirms it was loud.'}}
local dq={{false,'An ordinary life, an ordinary debt at the shop, an ordinary cat.'}}local cx={{false,'Let off with a warning'},{false,'A fine'},{false,'Corrective labour'},{false,'Prison'},{false,'The highest measure'}}
local dd={{false,'Repeats it word for word and looks straight at you.'},{false,'Takes offence but does not stumble.'},{false,'Adds a detail, and the detail fits.'}}
local di={{false,'Mixes up the day, then the hour, then the courtroom.'},{false,'Blushes and asks for water. The third glass.'},{false,'Suddenly recalls having stood with his back turned.'}}
local dn={{false,'It is forged: the ink still smells.'},{false,'Genuine. The stamp, the date, the greasy spot, all in place.'}}local dw={['9:3']=1,['10:3']=1,['1:4']=1,['2:2']=1,['2:3']=1,['3:3']=1,['5:4']=1,['7:3']=1,['8:3']=1}
w.judge={name={false,'In court'},at={438,64}}am.add('judge',w.judge.name,{false,'Decide whether the person is guilty and choose a fitting sentence.'},{false,'You have fewer moves than you would like. Hearing a witness takes a move, and so does pressing them. Some of the four are lying: pressed, they stumble. The fifth paper tells the circumstances.'},
{false,'The law suggests the usual sentence. Mitigating circumstances make it one step lighter, aggravating ones one step harsher. A mistake about guilt is the worst.'})
function w.judge.new(a,ae)a.n=z(#aZ);if E.lastCase==a.n then a.n=a.n%#aZ+1 end;E.lastCase=a.n
a.g=z(100)<=55 and 1 or 0
a.lie,a.s={},{}local ck=ae==1 and 1 or ae==2 and z(2)or 2
while ck>0 do local d=z(4);if not a.lie[d]then a.lie[d]=1;ck=ck-1 end end
for d=1,4 do a.lie[d]=a.lie[d]or 0;a.s[d]=0 end;a.s[5]=0
a.cir=z(5);a.cir=a.cir<=2 and-1 or a.cir<=4 and 1 or 0;a.ct=z(3);a.left=6;a.lv=ae;a.r=z(3)a.eye=z(100)<=20+aA.s(6)*7 and 1 or 0
end
function w.judge.right(a)return ag(1+aZ[a.n][4]+a.cir,1,aZ[a.n][4]==4 and 5 or 4)end
function w.judge.top()local R=b.Code.law(b.World.C(b.hero));return R.death and e(false,'The death penalty')or R.life and e(false,'Prison for life')or e(false,'The longest term: ')..b.Code.span(R.top*365)end
function w.judge.ask(a,d)if a.s[d]>=(d==5 and 1 or 2)then return end
if a.left<=0 then b.err=e(false,'Time is up: you must decide.');return end
a.s[d]=a.s[d]+1;a.left=a.left-1
end
function w.judge.rule(a,l)if l==9 then S(1,e(false,'The case went back to the detective. The detective hung his hat up again and sighed.'));return end
local G=l>0 and math.abs(l-w.judge.right(a))or 0
if a.g==1 and l==0 then S(0,e(false,'You let the guilty one go. In the evening flowers came from them, and that is the worst part.'))
elseif a.g==0 and l>0 then S(0,e(false,'You convicted an innocent person. A week later the real one was found, but the letter from the family came first.'))elseif l==0 then S(3,e(false,'Not guilty. They looked for their hat a long time, though it was in their hands.'))
else S(G==0 and 3 or G==1 and 2 or 1,G==0 and e(false,'Guilty, and the sentence fits. The room rose in silence, even those who had slept.')or l>w.judge.right(a)and e(false,'Guilty, but you were too hard. The paper will write "an iron hand".')or e(false,'Guilty, but got off lightly. There was a wink for the stenographer.'))end
end
local function cF(i,h,dM)b.box(8,h,104,118);b.Face.who(10,h+2,1,{name=F(i[1]),fem=i[2],age=i[3]},dM)b.bold(122,h+2,F(i[1]),300,21)end
function w.judge.draw(a,h)local i=aZ[a.n]cF(i,72,2)b.wrapAt(F(i[5]),122,102,346,22,4)if a.vote then
b.wrap(e(false,'The law usually suggests: ')..b.lower(F(cx[1+i[4]]))..'. '..(a.s[5]>0 and(a.cir<0 and e(false,'The circumstances are mitigating.')or a.cir>0 and e(false,'The circumstances are aggravating.')or e(false,'There are no special circumstances.'))or e(false,'You did not learn the circumstances.')),200,444,24,3)
b.btn(8,280,464,58,e(false,'Not guilty'),Q(function()w.judge.rule(a,0)end))b.text(16,348,e(false,'Guilty:'),448,19)for d=1,5 do b.btn(8,372+(d-1)*46,464,42,d==5 and w.judge.top()or F(cx[d]),Q(function()w.judge.rule(a,d)end))end
b.btn(8,602,228,50,e(false,'Back to the police'),Q(function()w.judge.rule(a,9)end))
b.btn(244,602,228,50,e(false,'Think again'),Q(function()a.vote=nil end))return
end
local P=198
for d=1,5 do
local o,v=a.s[d],i[6][d]local b1=dw[a.n..':'..d]b.card(8,P,464,72,(o==0 or o==1 and d<5)and Q(function()w.judge.ask(a,d)end)or nil)
if d==5 then
b.bold(18,P+6,e(false,'A note on circumstances'),330,18)b.wrapAt(o==0 and e(false,'Read it · 1 move')or F((a.cir<0 and dt or a.cir>0 and df or dq)[a.cir==0 and 1 or a.ct]),18,P+29,444,20,2)else
b.bold(18,P+6,F(v[1]),300,18)
if o==0 then b.wrapAt(b1 and e(false,'Examine · 1 move')or e(false,'Hear · 1 move'),18,P+29,444,20,2)elseif o==1 then
b.wrapAt(F(v[(a.g==1)==(a.lie[d]==0)and 2 or 3]),18,P+29,444,20,2)b.text(306,P+7,a.eye==1 and a.lie[d]==1 and not b1 and e(false,'looks away · press')or b1 and e(false,'check · 1 move')or e(false,'press · 1 move'),156,14,true)
else
b.text(306,P+7,(a.g==1)==(a.lie[d]==0)and e(false,'says: guilty')or e(false,'says: not guilty'),156,14,true)b.wrapAt(b1 and F(dn[a.lie[d]==1 and 1 or 2])or F((a.lie[d]==1 and di or dd)[(a.r+d)%3+1]),18,P+29,444,20,2)
end
end
P=P+76
end
b.bold(16,584,e(false,'Moves: ')..a.left,110,20)b.text(126,586,a.lv==1 and e(false,'one of the four is lying')or a.lv==2 and e(false,'one or two of the four are lying')or e(false,'two of the four are lying'),340,17)
b.btn(8,612,464,52,e(false,'Give the verdict'),Q(function()a.vote=1 end))end
local be={{1,{false,'The witness saw it all from the window. The window, true, looks onto another street.'}},
{1,{false,'The witness knew the voice. She hears with the left ear and stood on the right.'}},{1,{false,'The watchman swears he was awake. The record was made from his words, after his sleep.'}},
{1,{false,'A neighbour saw the accused at night by the moon. No moon was due that night.'}},{1,{false,'The cabman remembered the face. He remembers everyone who owes him money.'}},
{2,{false,'A glove with the accused\'s initials was found on the spot.'}},{2,{false,'The day before the accused bought a rope, a sack and a lantern.'}},
{2,{false,'After the event the accused did not leave home for three days.'}},{2,{false,'In the pocket there was a plan of the building, drawn by hand.'}},
{2,{false,'At the questioning the accused twice named a different hour.'}},{3,{false,'The accused admits taking bread and a blanket. The law is one for all.'}},
{3,{false,'Yes, the accused went back for the dog and so was caught. It changes nothing.'}},{3,{false,'The family is crying in the third row. Please pay no attention.'}},
{3,{false,'The accused asks for forgiveness. The prosecution is not authorised to forgive.'}},{3,{false,'The accused is eighteen years and two days old. An adult, then.'}},
{4,{false,'At school the accused had a bad mark for conduct.'}},{4,{false,'The accused\'s uncle played cards and, they say, won.'}},{4,{false,'The accused does not like the opera. Draw your conclusions.'}},
{4,{false,'Look at that moustache. Honest people do not wear such a thing.'}},{4,{false,'There is too much crime in this town, and somebody must answer for it.'}},
}E.CLAIM=be
local bg={{false,'Question the witness'},{false,'Explain it simply'},{false,'Speak to the heart'},{false,'Object: not relevant'}}local dm={{false,'The witness gets lost in streets, windows and his own name.'},{false,'The explanation is so simple that the prosecutor wrote it down.'},{false,'The third juror took out a handkerchief, the seventh asked to borrow it.'},{false,'The judge agreed. The prosecutor missed his chair.'}}
local dk={{false,'The witness proved firmer than you. The room noticed.'},{false,'The longer you explained, the guiltier it sounded.'},{false,'The jurors looked at the clock. All at once.'},{false,'Overruled. The judge asked you not to make a noise.'}}
local dh={{false,'The jurors are pedantic today: they like it when someone is caught out.'},{false,'The jurors are craftsmen today: they like a clear explanation.'},{false,'The jurors are soft today: half of them came with grandchildren.'},{false,'The jurors are in a hurry today: they like it when the needless is cut away.'}}
w.plead={name={false,'For the defence'},at={438,64}}am.add('plead',w.plead.name,{false,'Win over at least seven of the twelve jurors.'},{false,'The prosecutor makes five points. Choose an answer to each: question a weak witness, explain a suspicious thing, answer cruelty with a word about the person, object to what is beside the point. A right answer brings two jurors, a wrong one loses one. Once you may confer: two wrong answers drop out.'},
{false,'The jurors have a taste, written above: the favourite answer, if right, brings three. Ten votes or more is a brilliant win.'})
function w.plead.new(a,ae)a.c,a.j,a.i,a.like,a.n={},4-ae,1,z(4),z(#aZ)local at,ci={},{}while#a.c<5 do local d=z(#be);local y=be[d][1];if not at[d]and(ci[y]or 0)<2 then at[d]=1;ci[y]=(ci[y]or 0)+1;a.c[#a.c+1]=d end end
end
function w.plead.reply(a,d)local c0=be[a.c[a.i]][1]==d
local q=c0 and(d==a.like and 3 or 2)or(z(100)<=aA.s(5)*5 and 0 or-1)a.j=ag(a.j+q,0,12);a.msg=F((c0 and dm or dk)[d]);a.i=a.i+1;a.two=nil
if a.i>5 then
local v=a.j
S(v>=10 and 3 or v>=7 and 2 or v>=5 and 1 or 0,a.msg..' '..e(false,'Jurors for you: ')..v..'. '..(v>=7 and e(false,'Not guilty! The room roars, the judge looks for the hammer.')or v>=5 and e(false,'Guilty, but deserving mercy.')or e(false,'Guilty. You took a long time gathering your papers.')))
end
end
function w.plead.confer(a)if a.ask then return end
local y,au=be[a.c[a.i]][1],{}for d=1,4 do if d~=y then au[#au+1]=d end end
table.remove(au,z(3));a.ask=1;a.two={au[1],au[2]}end
function w.plead.draw(a,h)local i=aZ[a.n]cF(i,72,a.j>=7 and 1 or a.j>=4 and 2 or 3)
b.wrapAt(F(dh[a.like]),122,102,346,21,4)f.show('jury'..a.j,8,210,471,304,function()f.solid(8,297,463,5)for d=1,12 do
local c,t=48+(d-1)%6*76,d<=6 and 263 or 232;if d>6 then c=c+20 end
local cM=d<=a.j
if d<=6 then f.box(c-30,283,60,14)end
f.ball(c,t,13,cM and 1 or 2)
f.shape({c-20,t+34,c-15,t+17,c+15,t+17,c+20,t+34},cM and 1 or 2)end
end)b.text(16,302,e(false,'For you: ')..a.j..e(false,' of 12, seven are needed')..e(false,' · point ').._(5,a.i)..e(false,' of 5'),448,18)local P=328
if a.msg then P=b.wrap(a.msg,P,444,21,2)+6 end
b.bold(16,P,e(false,'The prosecutor:'),300,18)b.wrap(F(be[a.c[_(5,a.i)]][2]),P+24,444,23,3)for d=1,4 do
local dP=a.two and(a.two[1]==d or a.two[2]==d)local p=470+(d-1)*38
if dP then b.text(20,p+7,F(bg[d])..e(false,': will not help'),440,17)else b.btn(8,p,464,35,F(bg[d]),Q(function()w.plead.reply(a,d)end))end
end
if not a.ask then b.btn(8,626,464,38,e(false,'Confer with your client · once'),Q(function()w.plead.confer(a)end))end
end
E.ROLE[18],E.ROLE[114],E.ROLE[115],E.ROLE[19]='plead','plead','judge','judge'E.CALL.judge={false,'Today\'s case: four witnesses, and somebody will lie. The courtroom is full, and so is the buffet.'}
E.CALL.plead={false,'The jurors have sat down and your client holds you by the sleeve. The prosecutor sharpens his pencil.'}E.THANKS.judge={false,'Both bowed to you in the street: the one you convicted and the one you did not. They say it was fair.'}
E.THANKS.plead={false,'Your former client opened a shop and named a pie after you. A cabbage pie.'}Z.GAME.judge,Z.GAME.plead={false,'a trial'},{false,'a defence'}
Z.JOB[#Z.JOB+1]={'jury',{false,'Juror for a day'},{false,'Eleven people already agree. You are the twelfth, and they want their lunch.'},'judge',180,8,0.7,14}
Z.NAMES.own_case={false,'Your own case'}function Z.ENDS.own_case(a,aa)local a9=bu.legalCase;if not a9 then return''end
a9.speech=({-6,6,16,26})[aa+1]return aa==0 and e(false,'The judge wrote "persists" and underlined it.')or e(false,'The speech was added to the file. It will help on the day of the hearing.')
end
function bu.defend()local a9=bu.legalCase
if not a9 or a9.speech then return false end
if b.person.energy<20 then b.err=e(false,'You need 20 energy.');return false end
if not b.Week.spend(120)then return false end
return A.tx(function()b.person.energy=b.person.energy-10;return E.gig('plead',{id='own_case',lv=a9.prisonDays>1500 and 3 or a9.prisonDays>120 and 2 or 1,back='law',hard=1})end)
end
A.reg('court',{reset=function()E.lastCase=nil end})
end
