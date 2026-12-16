local G=L17
do
local c=G.V
local E,af,O,H,aj,V=G.math.fl,G.math.min,G.math.max,G.math.round,G.math.clamp,G.math.abs
local f=c.L
local D,b6,bI,ac,ai,h,C,R=c.World,c.Scene,c.Jobs,c.Odds,c.Hands,c.Pen,c.Iso,c.Rules
local A,L,Q,B=ai.G,ai.act,ai.finish,b6.dice
local function K(o)return f(o[1],o[2])end
local ao,ap,aI=math.sin,math.cos,math.pi
A.cut={name={false,'An operation'},at={438,412}}R.add('cut',A.cut.name,{false,'Lead the patient through five steps: cut, open, remove the cause, sew, sew.'},
{false,'The big button does the next step. After a step vessels open: the more drops beside one, the more blood is lost each move. Tap a vessel to put a clamp on. Tap again to tie it, and the clamp is free. There are only two clamps.'},
{false,'No strength left: the patient gives in. No sleep left: they wake and weaken twice as fast. The more strength is left, the better.'})
local cx={{false,'the appendix'},{false,'the splinter'},{false,'the ulcer'},{false,'the stone'},{false,'the hernia'}}local dp={{false,'Cut the skin'},{false,'Open the muscle'},{false,'Remove '},{false,'Sew the muscle'},{false,'Sew the skin'}}
local a8={{-118,-44},{-44,-72},{44,-74},{118,-46},{-92,54},{0,76},{92,56}}function A.cut.new(a,ae)a.lv,a.case,a.blood,a.st,a.v,a.drip,a.ether,a.sleep,a.lost=ae,B(#cx),100,0,{},2,2,17+ae,0
for d=1,#a8 do a.v[d]=0 end
a.s={}end
local function cd(a)local q=2;for d=1,#a8 do if a.v[d]==2 then q=q-1 end end;return q end
A.cut.clamps=cd
local function cR(a)local q=0;for d=1,#a8 do if a.v[d]==1 then q=q+a.s[d]*2 end end;return q+(a.sleep<=0 and 8 or 0)end
local function bV(a)local q=cR(a);a.blood=a.blood-q;a.lost=a.lost+q
if a.sleep>0 then a.sleep=a.sleep-1;if a.sleep==0 then a.msg=f(false,'The patient opened their eyes and asked how much longer.')end end
if a.blood>0 then return end
a.blood=0
if B(10)<=4 then if c.Politics then c.Politics.addFame(D.S(c.hero)or 1,-3)end;Q(0,f(false,'The heart stopped. For a long time you sat in the corridor beside the patient\'s coat.'))
else Q(0,f(false,'You had to close the wound and call the senior. The patient lived; so did you, but not at once.'))end
end
function A.cut.step(a)if a.st>=3 then for d=1,#a8 do if a.v[d]==1 or a.v[d]==2 then c.err=f(false,'You cannot sew yet: first tie every vessel.');return end end end
a.st=a.st+1
if a.st==5 then Q(a.blood>=70 and 3 or a.blood>=40 and 2 or 1,f(false,'The last stitch. The patient woke and asked for soup. No soup yet.'));return end
a.msg=nil
local q=({1,2,1,0})[a.st]+(a.st<4 and B(4)<a.lv and 1 or 0)
for M=1,q do local bq={};for d=1,#a8 do if a.v[d]==0 then bq[#bq+1]=d end end
if#bq>0 then local d=bq[B(#bq)];a.v[d]=1;a.s[d]=B(3)end end
bV(a)end
function A.cut.tap(a,d)if a.v[d]==1 then
if cd(a)==0 then c.err=f(false,'Both clamps are in use. Tie a vessel and one is free.');return end
a.v[d]=2;a.msg=f(false,'The clamp holds.')else a.v[d]=3;a.msg=f(false,'Tied.')end
bV(a)end
local function dK(a)local b,e=240,284;local k=a.st
local l,m=({[0]=0,122,140,140,122})[k],({[0]=0,26,62,62,24})[k]local function cn(p,i)local r={};for d=0,11 do local j=d/12*2*aI;r[#r+1]=b+p*ap(j);r[#r+1]=e+i*ao(j)*(V(ap(j))>0.8 and 0.7 or 1)end;return h.soft(r,1)end
if k==2 or k==3 then
for j=-1,1,2 do for i=-1,1,2 do local aV=b+i*62
h.shape({aV-5,e+j*44,aV+5,e+j*44,aV+5,e+j*112,aV-5,e+j*112},2);h.shape({aV-15,e+j*112,aV+15,e+j*112,aV+15,e+j*119,aV-15,e+j*119},1)end end
if k==2 then
local d=a.case
if d==1 then h.shape({b-8,e+4,b+14,e-4,b+40,e+4,b+56,e+20,b+48,e+28,b+30,e+14,b+8,e+10,b-4,e+14},3,2)
elseif d==2 then h.shape({b-20,e+18,b-2,e-24,b+8,e-8,b+26,e-18,b+12,e+22},4)elseif d==3 then for i=0,4 do h.ball(b+ap(i*1.26)*13,e+ao(i*1.26)*9,2)end;h.ball(b,e,24,2,17)elseif d==4 then h.ball(b+4,e+2,17,3);else h.shape({b-26,e+6,b-14,e-18,b+12,e-20,b+28,e-2,b+18,e+18,b-10,e+20},3,2)end
end
for i=-2,2 do local W=b+i*44;h.shape({W-30,e+26,W-26,e+2,W,e-10+i%2*8,W+26,e+4,W+30,e+28,W,e+38},3,2)end
for i=-1,1 do local W=b+i*50;h.shape({W-32,e-8,W-24,e-34,W+4,e-42,W+30,e-30,W+32,e-6,W,e+2},3,2)end
end
if k>0 then
if k==4 then for d=-4,4 do local W=b+d*24;h.path({W-5,e-13,W+5,e+13});h.path({W+5,e-13,W-5,e+13})end;h.path({b-110,e,b-40,e+2,b+40,e-2,b+110,e})end
h.shape(cn(l,m),k==1 and 4 or k==4 and 2 or 1)h.shape(cn(l+7,m+7),2);h.shape(cn(l+16,m+15),4)else for d=0,11 do local x=b-118+d*21;h.path({x,e+ao(d*0.6)*2,x+11,e+ao(d*0.6+0.3)*2})end end
for j=-1,1,2 do h.path({b+j*30,e-104,b+j*80,e-98,b+j*128,e-80,b+j*164,e-50});h.path({b+j*150,e+70,b+j*176,e+40,b+j*186,e+8})end
h.shape(h.oval(b,e,208,122,26),2)for d=0,43 do local j=d/44*2*aI;local v=1.06+d%3*0.07;h.path({b+ap(j)*212,e+ao(j)*126,b+ap(j+0.04)*212*v,e+ao(j+0.04)*126*(v+0.03)})end
h.mark(h.oval(b,e,216,129,26))C.hatch(8,152,472,152,472,418,8,418,12);h.box(8,152,463,266)
end
function A.cut.draw(a,e)c.bar(e-4,f(false,'Strength'),a.blood,100);c.bar(e+26,f(false,'Sleeps, moves'),a.sleep,20)local I=c.oy
h.show('cut'..a.st..a.case,8,152,471,418,function()dK(a)end)c.oy=0
for d,k in ipairs(a8)do if a.v[d]>0 then
local b,u=240+k[1],284+k[2]for i=-20,20,2 do local s=H((1-(i/22)^2)^0.5*27);c.cut(b-s,u+i,s*2,2)end
for i=0,4 do c.g:polyline({b-25,u-7+i,b-8,u-3+i,b+6,u-1+i,b+25,u+5+i})end
for i=0,2 do c.g:polyline({b-4,u-2+i,b+4,u-11+i,b+12,u-15+i});c.g:polyline({b+4,u+2+i,b-3,u+10+i,b-10,u+13+i})end
if a.v[d]==1 then
for i=0,1 do local p={};for j=0,24 do p[#p+1]=H(b+ap(j*aI/12)*(29+i));p[#p+1]=H(u+ao(j*aI/12)*(22+i))end;c.g:polyline(p)end
for i=1,a.s[d]do local l=b+(i-(a.s[d]+1)/2)*15;c.cut(l-7,u+23,14,20);for v=0,7 do local s=v<5 and 2+v*2 or 14-v;c.ink(l-E(s/2),u+25+v*2,s,2)end end
elseif a.v[d]==2 then
for i=0,2 do c.line(b-12+i,u-26,b+5+i,u+10);c.line(b+12+i,u-26,b-5+i,u+10)end
for j=-1,1,2 do local p={};for v=0,8 do p[#p+1]=H(b+j*15+ap(v*0.7854)*7);p[#p+1]=H(u-32+ao(v*0.7854)*7)end;c.g:polyline(p)end
else for i=-2,2 do c.line(b+i*2-2,u-9,b+i*2+2,u+9)end end
if a.v[d]<3 then c.hit(b-34,u-30,68,62,L(function()A.cut.tap(a,d)end),'vessel '..d)end
end end
c.oy=I
e=408
local q=cR(a)c.wrap((a.msg and a.msg..' 'or'')..(q>0 and f(false,'Lost each move: ')..q..'. 'or'')..f(false,'Free clamps: ')..cd(a)..'.',e,412,22,2)
local k=dp[a.st+1]c.btn(8,462,464,66,a.st+1 ..f(false,' of 5. ')..K(k)..(a.st==2 and K(cx[a.case])or''),L(function()A.cut.step(a)end))c.btn(8,536,228,60,f(false,'Drip · ')..a.drip,L(function()if a.drip>0 then a.drip=a.drip-1;a.blood=af(100,a.blood+20);a.msg=f(false,'The cheeks grew pink.');bV(a)else c.err=f(false,'No drips left.')end end))
c.btn(244,536,228,60,f(false,'Ether · ')..a.ether,L(function()if a.ether>0 then a.ether=a.ether-1;a.sleep=af(20,a.sleep+5);a.blood=a.blood-4;a.msg=f(false,'Even breath, a fainter pulse.');bV(a)else c.err=f(false,'The ether has run out.')end end))
c.text(16,604,f(false,'Drip: strength +20. Ether: sleep +5 moves, strength -4.'),448,17)end
A.tune={name={false,'A melody'},at={440,67}}R.add('tune',A.tune.name,{false,'Repeat the melody. It grows: three notes at first, then the same ones and one more.'},
{false,'Numbered balls stand right above the keys: 1 is pressed first, 2 second. Remember and play. You may look again.'},
{false,'The fourth mistake ends the concert. No mistakes and no second looks make it brilliant.'})local bK={{false,'Do'},{false,'Re'},{false,'Mi'},{false,'Fa'},{false,'Sol'}}
function A.tune.new(a,ae)a.q,a.n,a.last,a.bad,a.peek,a.put,a.look={},3,({5,6,7})[ae],0,0,{},1
local d=B(5);for w=1,a.last do a.q[w]=d;local k=B(4)==1 and 2 or 1;d=d+(B(2)==1 and k or-k);if d<1 then d=1+k elseif d>5 then d=5-k end end
end
local function dL()
for j=-1,1,2 do local b=240+j*222
h.shape({b-3,128,b,118,b+3,128,b,133},1,1);h.solid(b-3,135,6,20);h.shape({b-9,151,b+9,151,b+5,158,b-5,158},3);h.path({b,158,b,168,b-j*6,172})end
for d=0,4 do local b=54+d*93;h.path({b,136,b,356})end
h.box(22,130,436,228);h.box(17,126,446,237)
h.lines(8,120,464,6,2);h.box(8,116,464,11)h.lines(8,364,464,12,2);h.box(8,363,464,14)end
function A.tune.draw(a,e)c.text(16,e-4,f(false,'Notes: ')..a.n..f(false,' of ')..a.last..f(false,' · mistakes ')..a.bad..f(false,' of 3'),400,19)
h.show('piano',8,114,471,380,dL)local I=c.oy;c.oy=0
local ak=a.look and a.q or a.put;local q=a.look and a.n or#a.put
local aP,bw
for d=1,q do
local b,u=54+(ak[d]-1)*93,152+E((d-1)*190/O(1,a.n-1))if aP then local y=O(1,((b-aP)^2+(u-bw)^2)^0.5);local l,m=(b-aP)/y,(u-bw)/y;for i=18,y-22,9 do c.line(aP+l*i,bw+m*i,aP+l*(i+4),bw+m*(i+4))end end
for i=-15,15 do local s=H((1-(i/16)^2)^0.5*16);c.ink(b-s,u+i,s*2,1)end
for i=-11,11 do local s=H((1-(i/12)^2)^0.5*12);c.cut(b-s,u+i,s*2,1)end
c.bold(b-15,u-12,tostring(d),30,20,true)aP,bw=b,u
end
c.oy=I
e=362
for d=1,5 do local b=8+(d-1)*93
c.box(b,e,92,178);c.box(b+1,e+1,90,176);if d>1 and d~=4 then c.ink(b-23,e,45,96)end
c.bold(b,e+140,K(bK[d]),92,21,true)if not a.look then c.hit(b,e,92,178,L(function()local w=#a.put+1
if a.q[w]~=d then
a.bad=a.bad+1;a.put,a.look={},1;a.note=f(false,'Wrong one: after number ')..w-1 ..f(false,' comes ')..K(bK[a.q[w]])..'.'
if a.bad>3 then Q(0,f(false,'The public clapped before you had finished. Out of politeness.'))end
return
end
a.put[w]=d;a.note=nil
if w==a.n then
if a.n==a.last then local j=a.bad+a.peek;Q(j==0 and 3 or j<=2 and 2 or 1,j<=2 and f(false,'The last note still hangs under the ceiling and listeners stand in the doorway.')or f(false,'The melody did not know itself at once. But it did.'))
else a.n,a.put,a.look,a.note=a.n+1,{},1,f(false,'Right! Now one note longer.')end
end
end),f(false,'key ')..d)end
end
c.text(16,546,a.note or a.look and f(false,'Remember the order by the numbers.')or f(false,'Notes played: ')..#a.put..f(false,' of ')..a.n,448,19)
if a.look then c.btn(8,578,464,70,f(false,'I have it, I play'),L(function()a.look,a.note=nil,nil end))else c.btn(8,578,464,70,f(false,'Look once more'),L(function()a.look,a.put,a.peek=1,{},a.peek+1 end))end
end
A.quiz={name={false,'The seating'},at={440,67}}
R.add('quiz',A.quiz.name,{false,'Seat six people so that every wish comes true.'},{false,'Tap one person, then another: they change places. Next to means beside, in front or behind, never across. A black mark by a wish: it has come true.'},
{false,'As soon as all are content the job is done. The fewer moves the better, and after the fourteenth patience runs out.'})local b5={{false,'Peter'},{false,'Vera'},{false,'Luke'},{false,'Nina'},{false,'Thomas'},{false,'Ada'}}
local function cF(l,m)local b,e,x,o=(l-1)%3,E((l-1)/3),(m-1)%3,E((m-1)/3);return V(b-x)+V(e-o)==1 end
local function at(T,p)for d=1,6 do if T[d]==p then return d end end end
local function bT(T,s)local k=at(T,s[1])if s[2]==1 then return cF(k,at(T,s[3]))elseif s[2]==2 then return not cF(k,at(T,s[3]))elseif s[2]==3 then return k<=3 elseif s[2]==4 then return k>3 elseif s[2]==5 then return k%3==1 else return k%3==0 end
end
local function bP(T,ak)local q=0;for M,s in ipairs(ak)do if bT(T,s)then q=q+1 end end;return q end
A.quiz.content=bP
local function cf()local ak,I={1,2,3,4,5,6},{};for d=1,6 do I[d]=table.remove(ak,B(#ak))end;return I end
function A.quiz.new(a,ae)
local dO,ak=cf(),{}local d4=cf()for d=1,ae+3 do local p=d4[d]for M=1,30 do
local r=B(6);if r>2 and B(2)==1 then r=B(2)end
local s={p,r,r<=2 and(p+B(5)-1)%6+1 or nil}local c6;for M,i in ipairs(ak)do if i[2]<=2 and i[3]==p and i[1]==s[3]then c6=true end end
if not c6 and bT(dO,s)then ak[#ak+1]=s;break end
end
end
a.w,a.n,a.seed=ak,0,B(900)for M=1,60 do a.at=cf();if bP(a.at,ak)<=#ak-3 then break end end
end
function A.quiz.swap(a,d)if not a.pick then a.pick=d;return end
if a.pick==d then a.pick=nil;return end
a.at[d],a.at[a.pick]=a.at[a.pick],a.at[d];a.pick=nil;a.n=a.n+1
if bP(a.at,a.w)==#a.w then Q(a.n<=5 and 3 or a.n<=9 and 2 or 1,f(false,'Everyone is seated and smiles at each other. Nobody looked away in the photograph.'))elseif a.n>=14 then Q(0,f(false,'The guests got tired of changing seats and went to stand in the corridor. They are happy there.'))end
end
function A.quiz.draw(a,e)c.text(16,e-4,f(false,'Window'),90,18);c.text(110,e-4,f(false,'Moves: ')..a.n..f(false,' of 14'),220,18,true);c.text(340,e-4,f(false,'Door'),88,18,true)e=e+28
for d=1,6 do
c.pause(3)local p=a.at[d];local b,u=8+(d-1)%3*156,e+E((d-1)/3)*162
local db,ar=false,true
for M,s in ipairs(a.w)do if s[1]==p then db=true;if not bT(a.at,s)then ar=false end end end
c.card(b,u,152,156);if a.pick==d then for i=2,5 do c.box(b+i,u+i,152-i*2,156-i*2)end end
c.Face.coarse=true;c.Face.who(b+30,u+12,0.951,{name='guest '..a.seed..' '..p,fem=p%2==0,age=20+(a.seed+p*37)%50,craftId=11},db and(ar and 1 or 2)or nil);c.Face.coarse=nil
c.cut(b+6,u+124,140,26);c.bold(b+6,u+125,K(b5[p]),140,19,true)c.hit(b,u,152,156,L(function()A.quiz.swap(a,d)end),'seat '..d)end
e=e+332
local dq={{false,'next to: '},{false,'not next to: '},{false,'in the front row'},{false,'in the back row'},{false,'by the window'},{false,'by the door'}}
for d,s in ipairs(a.w)do
local u=e+(d-1)*27;c.box(18,u+3,16,16);if bT(a.at,s)then c.ink(20,u+5,12,12)end
c.text(44,u,K(b5[s[1]])..': '..K(dq[s[2]])..(s[3]and K(b5[s[3]])or''),420,19)end
e=e+#a.w*27+8
c.btn(8,O(e,600),464,54,f(false,'Let them sit like this'),L(function()local al=#a.w-bP(a.at,a.w);Q(al==1 and 1 or 0,al==1 and f(false,'One guest sighed all evening. The rest were content.')or f(false,'In half an hour they all changed seats by themselves, loudly.'))end))
end
A.lock={name={false,'A lock'},at={440,67}}R.add('lock',A.lock.name,{false,'Lift every pin exactly to the line. Once in place it clicks and turns black.'},{false,'Choose a pin and push it by 1, 2 or 3. The word below tells how far it is: "tight" 1 or 2, "springy" 3 or 4, "easy" 5 and more. Push too far and the pin falls back.'},
{false,'If the moves run out before all the pins are set, you will be heard. The sooner it opens, the better.'})function A.lock.new(a,ae)local q=2+ae;a.a,a.s,a.on={},{},1
for d=1,q do a.a[d]=3+B(6);a.s[d]=0 end
a.left=q*3+4-ae+(ac.s(3)>=7 and 1 or 0)+(ac.has('pick')and 2 or 0)end
function A.lock.push(a,q)local d=a.on
if a.s[d]==a.a[d]then c.err=f(false,'This pin is set. Choose another.');return end
a.s[d]=a.s[d]+q;a.left=a.left-1
local ay=true
if a.s[d]>a.a[d]then a.s[d]=0;a.left=a.left-1;a.msg=f(false,'Too hard: the pin fell and it was heard.')elseif a.s[d]==a.a[d]then a.msg=f(false,'Click! The pin is set.')else a.msg=nil end
for i=1,#a.a do if a.s[i]~=a.a[i]then ay=false end end
if ay then Q(a.left>=3 and 3 or a.left>=1 and 2 or 1,f(false,'A click, quiet and polite. It is open.'));return end
if a.left<=0 then Q(0,f(false,'A light came on behind the door. The pick stayed in the lock, you in the lane.'));return end
if a.s[d]==a.a[d]then for i=1,#a.a do if a.s[i]~=a.a[i]then a.on=i;break end end end
end
function A.lock.word(a,d)local y=a.a[d]-a.s[d];return y==0 and f(false,'set')or y<=2 and f(false,'tight')or y<=4 and f(false,'springy')or f(false,'easy')end
local function dr(q)
local s=E(400/q)for d=1,q do local b=40+(d-0.5)*s;h.box(b-21,138,42,226)end
for j=-1,1,2 do h.ball(240+j*208,134,6,2);h.ball(240+j*208,366,6,2)end
h.shape({60,388,300,384,312,376,320,384,316,392,60,396},2);h.shape({320,380,440,376,462,384,462,396,440,402,320,398},4,1)
h.slope(20,122,440,252,7);h.box(20,122,440,252);h.box(14,116,452,264)end
function A.lock.draw(a,e)local q=#a.a;local s=E(400/q)c.text(16,e-4,f(false,'Moves left: ')..a.left,400,20)h.show('lock'..q,8,114,471,404,function()dr(q)end)
local I=c.oy;c.oy=0
for d=1,q do
local b=40+E((d-0.5)*s);local ar=a.s[d]==a.a[d]local dI=346-E(a.s[d]*110/(ar and a.a[d]or O(a.a[d]+1,10)))local X=dI-46
local p,cj={},false
for i=0,7 do local u=142+(X-144)*i/7;p[#p+1]=b+(cj and 13 or-13);p[#p+1]=H(u);cj=not cj end;c.g:polyline(p)
if ar then c.ink(b-15,X,30,360-X);c.cut(b-15,234,30,2)else c.cut(b-15,X,30,360-X);for i=0,1 do c.box(b-15+i,X+i,30-i*2,360-X-i*2)end;for i=X+8,352,8 do c.line(b+2,i,b+12,i)end end
if a.on==d and not ar then c.g:polyline({b-8,372,b,364,b+8,372,b-8,372});c.ink(b-2,370,4,12)end
c.hit(b-34,110,68,262,L(function()a.on=d end),'pin '..d)end
for i=0,1 do for b=24,452,12 do c.line(b,234+i,b+7,234+i)end end
c.oy=I
for d=1,q do local b=40+E((d-0.5)*s);if a.on==d then c.box(b-40,394,80,30)end;c.bold(b-42,398,A.lock.word(a,d),84,18,true)end
c.wrap(a.msg or(ac.has('eye')or ac.s(6)>=7)and a.a[a.on]>a.s[a.on]and f(false,'Your fingers tell you: left to go ')..(a.a[a.on]-a.s[a.on])..'.'or f(false,'The dashed line: lift the pin up to it.'),434,444,22,2)
for d,r in ipairs({{false,'Gently · 1'},{false,'Evenly · 2'},{false,'Hard · 3'}})do c.btn(8+(d-1)*156,486,152,76,K(r),L(function()A.lock.push(a,d)end))end
c.btn(8,572,464,56,f(false,'Give up'),L(function()a.quit=1;Q(0,f(false,'The lock kept its opinion.'))end))
end
A.safe={name={false,'A safe'},at={440,67}}R.add('safe',A.safe.name,{false,'Find three numbers on the dial quickly and carry out as many bags as you can.'},{false,'Tap the marks and listen. A sign stays by each mark: three arcs mean the right number is next to it, two mean near, one means rather far, a dot means silence. Every try you have left is a bag you can still take: a bag costs a move too.'},
{false,'The moves are shared by the dial and the bags. If they run out before it opens, the watchman finds you at the safe.'})local aS,bF=16,6
function A.safe.new(a,ae)a.left,a.i,a.t,a.bags=16-ae+(ac.has('pick')and 2 or 0),1,{},0;a.a=B(aS)end
local function cE(l,m)local y=V(l-m);return af(y,aS-y)end
A.safe.away=cE
function A.safe.listen(a,d)if a.t[d]then return end
local y=cE(d,a.a);a.left=a.left-1
if y==0 then
a.i=a.i+1;a.t={};a.msg=a.i<=3 and f(false,'Click! The dial turns the other way. Find the next number.')
if a.i>3 then a.open=1;a.left=O(1,a.left);a.msg=f(false,'The door opened. Be quick while the watchman is far.')else a.a=(a.a+2+B(aS-5))%aS+1 end
return
end
a.t[d]=y==1 and 3 or y<=3 and 2 or y<=5 and 1 or 4
a.msg=({f(false,'Dull, rather far.'),f(false,'Clear. Somewhere near.'),f(false,'It rings! Right beside.'),f(false,'Silence.')})[a.t[d]]
if a.left<=0 then a.msg=nil;Q(0,f(false,'The watchman came to see who turns the dial so patiently.'))end
end
function A.safe.take(a)a.bags=a.bags+1;a.left=a.left-1;a.msg=nil
if a.bags>=bF or a.left<=0 then Q(a.bags>=4 and 3 or a.bags>=2 and 2 or 1,a.bags>=bF and f(false,'You carried out everything, even the sign "Till closed".')or f(false,'The watchman was jingling his keys as the last bag went out of the window.'))end
end
local function c7(cr)local b,e=240,294
if cr then
for d=6-cr,5 do local l,m=176+d%3*62,372-E(d/3)*66;h.path({l-8,m-14,l+8,m-14});h.shape({l-22,m+20,l-26,m,l-14,m-20,l-8,m-28,l+8,m-28,l+14,m-20,l+26,m,l+22,m+20},d%2==0 and 3 or 2,1)end
h.lines(128,396,220,24,3);h.box(124,150,228,272)
h.ball(420,284,10,1,26);h.shape({360,128,452,150,452,424,360,444},4);h.box(112,138,252,296)else
h.ball(b,e,12,1);for d=0,3 do local l=d*aI/2+0.4;h.limb(b,e,5,b+ap(l)*46,e+ao(l)*46,4,2);end
h.ball(b,e,56,3);h.ball(b,e,62,2)for d=1,aS do local l=(d-1)/aS*2*aI-aI/2;h.path({b+ap(l)*64,e+ao(l)*64,b+ap(l)*76,e+ao(l)*76})end
h.ball(b,e,80,2);h.ball(b,e,148,2)for d=0,3 do h.ball(d%2==0 and 60 or 420,d<2 and 142 or 446,8,3)end
end
if not cr then h.slope(36,124,408,340,9)end
h.box(36,124,408,340);h.box(28,116,424,354)end
function A.safe.draw(a,e)local I=c.oy
if a.open then
c.bold(16,e-4,f(false,'Bags taken: ')..a.bags..f(false,' of ')..bF,400,20)
h.show('vault'..a.bags,8,114,471,472,function()c7(bF-a.bags)end)c.wrap(a.msg or f(false,'Moves until the watchman comes: ')..a.left..'.',462,444,24,2)c.btn(8,516,464,70,f(false,'Take a bag · moves left ')..a.left,L(A.safe.take))
c.btn(8,594,464,60,f(false,'Enough, we leave'),L(function()Q(a.bags>=4 and 3 or a.bags>=2 and 2 or a.bags==1 and 1 or 0,a.bags>0 and f(false,'You closed the door behind you. In the morning the cashier long wondered what was wrong.')or f(false,'Opened, looked and closed. An excursion.'))end))
return
end
c.text(16,e-4,f(false,'Number ')..a.i..f(false,' of 3 · tries ')..a.left,400,20)h.show('safe',8,114,471,472,function()c7()end)c.oy=0
for d=1,aS do
local l=(d-1)/aS*2*aI-aI/2;local b,u=H(240+ap(l)*114),H(294+ao(l)*114)
local r=a.t[d]if r then
c.cut(b-17,u-15,34,30)if r==4 then c.ink(b-3,u-3,6,6)else for i=1,r do for j=0,1 do local p={};for v=-3,3 do p[#p+1]=H(b-12+ap(v*0.3)*(i*8+j));p[#p+1]=H(u+ao(v*0.3)*(i*8+j))end;c.g:polyline(p)end end;c.ink(b-14,u-2,4,4)end
else c.text(b-18,u-10,tostring(d*5),36,18,true)end
c.hit(b-21,u-21,42,42,L(function()A.safe.listen(a,d)end),'mark '..d)end
c.oy=I
c.wrap(a.msg or f(false,'Put your ear to it and turn: tap any mark.'),462,444,24,2)c.btn(8,594,464,60,f(false,'Leave while it is quiet'),L(function()a.quit=1;Q(0,f(false,'The safe kept the money.'))end))
end
A.shelf={name={false,'The shop'},at={440,67}}R.add('shelf',A.shelf.name,{false,'Take the dearer things from the stands and leave by the door. You are in black, at the door.'},
{false,'Tap a neighbouring square. One step of yours, one of his. Shaded squares are those he sees; racks block his view. The line above tells what he will do next: walk, stand or turn round. A coin distracts him for three moves.'},
{false,'Seen a second time: you leave through the police station. The dearer the loot, the better.'})local bJ={{'......','.##.#.','......','.#.##.','......','..D...'},{'......','.#.##.','......','.##.#.','......','...D..'}}
local b7={{{false,'cheese'},1},{{false,'a tin of coffee'},2},{{false,'a clock'},3},{{false,'a casket'},5}}local function bB(a,b,e)local v=bJ[a.m][e];return not v or b<1 or b>6 or v:sub(b,b)=='#'or e==6 and v:sub(b,b)~='D'end
local function da(w)w=(w-1)%18+1;if w<=5 then return w,1 elseif w<=9 then return 6,w-5 elseif w<=14 then return 6-(w-10),5 else return 1,5-(w-15)end end
local function bZ(a)local b,e=da(a.o);local x,o=da(a.o+a.d);local bo,bp=x-b,o-e;local aa={}if a.blind==0 then for d=1,3+a.seen do local l,m=b+bo*d,e+bp*d;if bB(a,l,m)or m>5 then break end;aa[l*10+m]=true end end
return aa,b,e,bo,bp
end
local function c5(a)
if a.blind>0 then a.blind=a.blind-1 elseif a.nx==1 then a.o=(a.o+a.d-1)%18+1 elseif a.nx==3 then a.d=-a.d end
local v=B(100);a.nx=v<=6+a.lv*4 and 3 or v<=16+a.lv*6 and 2 or 1
end
A.shelf.sees,A.shelf.wall,A.shelf.THING=bZ,bB,b7
function A.shelf.new(a,ae)a.lv,a.m,a.o,a.d,a.nx,a.blind,a.g,a.bag,a.sum,a.seen,a.coin,a.n=ae,B(2),5+B(3),1,1,0,{},0,0,0,2+(ac.has('soft')and 1 or 0),0
a.x,a.y=bJ[a.m][6]:find('D'),6
local cZ,cL={13,33,43,63,23,53},{11,61,31,41,21,51}for d=1,2 do a.g[table.remove(cZ,B(#cZ))]=d end
for d=3,4 do a.g[table.remove(cL,B(#cL))]=d end
end
local function c4(a)local o,b,e=bZ(a)if a.y==6 or not(o[a.x*10+a.y]or b==a.x and e==a.y)then return end
if ac.hit(aj(6+(ac.s(3)-5)*4+(ac.has('soft')and 12 or 0),0,40))then c.err=f(false,'He looked straight at you and thought of taxes.');return end
a.seen=a.seen+1;c.err=f(false,'"Looking for something?" You study the soap.')
if a.seen>=2 then c.err=nil;Q(0,f(false,'"And now the pockets, please." The shop closed for stock-taking with you inside.'))end
end
function A.shelf.go(a,l,m)if V(l-a.x)+V(m-a.y)~=1 or bB(a,l,m)then return end
local M,bd,aB=bZ(a)if bd==l and aB==m then c.err=f(false,'The owner stands there. Better not push.');return end
a.x,a.y,a.n=l,m,a.n+1
local S=l*10+m;local d=a.g[S]if d then a.g[S]=nil;a.bag=a.bag+1;a.sum=a.sum+b7[d][2];c.err=f(false,'In your pocket now: ')..K(b7[d][1])..'.'end
if m==6 and a.bag>0 then c.err=nil;Q(a.sum>=9 and a.seen==0 and 3 or a.sum>=5 and 2 or 1,f(false,'The bell on the door rang, you held the door for a lady. Out.'));return end
c5(a);c4(a)
end
local function d2(d,x,o)local b,e=C.P(x,o,13)if d==1 then h.ball(b-2,e-4,1.4);h.ball(b+5,e-3,1.2);h.shape({b-11,e,b+10,e,b+10,e-8,b-11,e-1},2)elseif d==2 then h.lines(b-6,e-11,12,5,2);h.box(b-7,e-16,14,16);h.solid(b-8,e-18,16,2)elseif d==3 then h.path({b,e-11,b,e-16,b,e-11,b+4,e-10});h.ball(b,e-11,7,2);h.shape({b-11,e,b-10,e-14,b,e-23,b+10,e-14,b+11,e},1)
else h.ball(b,e-6,2);h.shape({b-12,e-9,b-9,e-16,b+9,e-16,b+12,e-9},4);h.box(b-12,e-9,24,9)end
C.flat(x-0.27,o-0.27,x+0.27,o+0.27,13,0);C.walls(x-0.27,o-0.27,x+0.27,o+0.27,0,13,{dark=3})end
local function dU(x,o)for d=1,5 do local r=d/6;C.line({x+r,o+0.08,0,x+r,o+0.92,0})end
end
function h.board(s,g,aT)for d=0,s do C.line({d,0,0,d,g,0})end;for d=0,g do C.line({0,d,0,s,d,0})end
local l,m={C.P(0,0,0)},{C.P(s,0,0)};local j={C.P(0,g,0)}h.path({j[1],j[2],j[1],j[2]-aT,l[1],l[2]-aT,m[1],m[2]-aT,m[1],m[2]});h.path({l[1],l[2],l[1],l[2]-aT})
C.hatch(l[1],l[2]-aT,m[1],m[2]-aT,m[1],m[2]-aT+6,l[1],l[2]-aT+6,5)end
function A.shelf.draw(a,e)local dS,bd,aB,bo,bp=bZ(a)c.text(16,e-4,f(false,'Things in pocket: ')..a.bag..f(false,' · seen ')..a.seen..f(false,' of 2'),410,18)
c.bold(16,e+20,a.blind>0 and f(false,'The owner looks for the coin, moves: ')..a.blind or f(false,'The owner will ')..({f(false,'walk on.'),f(false,'stand still.'),f(false,'turn round!')})[a.nx],410,19)
local S='shop'..a.m..a.x..a.y..':'..a.o..a.d..a.blind..a.seen;for d in pairs(a.g)do S=S..','..d end
h.show('shop'..a.n..':'..#S..S:sub(1,22),4,134,475,492,function()local ad={}for m=1,6 do for l=1,6 do local ds=bJ[a.m][m]:sub(l,l)local cP=l*10+m
if l==a.x and m==a.y then ad[#ad+1]={l+m+0.2,1,l,m}end
if l==bd and m==aB then ad[#ad+1]={l+m+0.1,2,l,m}end
if m<6 and ds=='#'then ad[#ad+1]={l+m,3,l,m}elseif a.g[cP]then ad[#ad+1]={l+m,4,l,m,a.g[cP]}end
end end
table.sort(ad,function(p,i)if p[1]~=i[1]then return p[1]>i[1]end;return p[3]>i[3]end)
for M,r in ipairs(ad)do
local x,o=r[3]-0.5,r[4]-0.5;local b,n=C.P(x,o,0)if r[2]==1 then h.man(b,n+5,50,{coat=1,hat='cap'})elseif r[2]==2 then h.man(b,n+5,54,{coat=2,legs=1,belt=true,face=(bo-bp)<0 and-1 or 1,back=bo+bp<0,arms={22,60,-14,46}})elseif r[2]==3 then
for i=0,2 do C.round(x-0.28+i*0.28,o-0.1+i%2*0.2,5,i%2==0 and 4 or 3,34,44+i%2*5)end
C.flat(x-0.44,o-0.4,x+0.44,o+0.4,34,0)for i=1,2 do C.line({x-0.44,o+0.4,i*11,x+0.44,o+0.4,i*11});for j=0,4 do local l,m=C.P(x-0.36+j*0.18,o+0.4,i*11);h.box(l-2,m-6-j%2*2,4,5+j%2*2)end end
C.walls(x-0.44,o-0.4,x+0.44,o+0.4,0,34,{dark=3})else d2(r[5],x,o)end
end
for d in pairs(dS)do dU(E(d/10)-1,d%10-1)end
local y=bJ[a.m][6]:find('D');C.line({y-0.85,5.15,0,y-0.15,5.15,0,y-0.15,5.85,0,y-0.85,5.85,0,y-0.85,5.15,0});for i=1,4 do C.line({y-0.85+i*0.14,5.2,0,y-0.85+i*0.14,5.8,0})end
C.line({y-1,5,0,y-1,6,0,y,6,0,y,5,0})for i=0,2 do local l,m=C.P(1+i*1.8,0,26);local j,t=C.P(2.2+i*1.8,0,26);for v=0,4 do local k,u=l+(j-l)*(v+0.5)/5,m+(t-m)*(v+0.5)/5;h.box(k-3,u-9-v%2*3,6,9+v%2*3)end;h.path({l,m,j,t});h.path({l,m+2,j,t+2})end
for i=0,1 do local l,m=C.P(0,1+i*2.2,20);local j,t=C.P(0,2.3+i*2.2,20);h.path({l,m,j,t,j,t-30,l,m-30,l,m,(l+j)/2,(m+t)/2,(l+j)/2,(m+t)/2-30});h.path({l,m-15,j,t-15})end
h.board(6,5,62)end,{38,23,240,206})local I=c.oy;c.oy=0
for d=1,4 do local l,m=a.x+({1,-1,0,0})[d],a.y+({0,0,1,-1})[d]
if not bB(a,l,m)then local b,u=240+(l-m)*38,206+(l+m-1)*23;c.hit(b-37,u-22,74,44,function(p,i)if p then local k,r=(p-240)/38,(i-206)/23;local j,t=E((k+r)/2)+1,E((r-k)/2)+1;if V(j-a.x)+V(t-a.y)==1 and not bB(a,j,t)then l,m=j,t end end
L(function()A.shelf.go(a,l,m)end)()
end,l..':'..m);if not(l==bd and m==aB)then c.g:polyline({b-30,u,b,u-18,b+30,u,b,u+18,b-30,u})end end
end
c.oy=I
c.text(16,480,f(false,'Diamonds show where you may step.'),448,17)c.btn(8,506,228,62,f(false,'Wait'),L(function()a.n=a.n+1;c5(a);c4(a)end))
c.btn(244,506,228,62,f(false,'Toss a coin · ')..a.coin,L(function()if a.coin>0 then a.coin,a.blind,a.n=a.coin-1,3,a.n+1;c.err=f(false,'The coin rolled under a counter. The owner went to listen to it.')else c.err=f(false,'No coins left.')end end))
c.btn(8,576,464,56,f(false,'Put it all back and leave'),L(function()a.quit=1;Q(0,f(false,'You put everything back and bought matches.'))end))end
R.add('till',A.till.name,{false,'Give exact change to three buyers in a row.'},
{false,'Above are the price and what was given. Tap coins and notes, they go to the counter. The fewer, the better.'},{false,'One wrong change spoils the job, two ruin it.'})
A.till.at={440,67}local b4={{'1','1'},{'5','5'},{'10','10'},{'25','25'},{'50','50'},{'$1','$1'},{'$2','$2'}}local function cH(b,e,d,v)local I=c.oy
if d>=6 then local s,g=H(v*1.5),H(v*0.85);c.cut(b-s,e-g,s*2,g*2);c.box(b-s,e-g,s*2,g*2);c.box(b-s+4,e-g+4,s*2-8,g*2-8)
if v>16 then for j=-1,1,2 do for i=0,5 do c.line(b+j*(s-8)-3,e-g+10+i*4,b+j*(s-8)+3,e-g+8+i*4)end end end
c.bold(b-s,e-(v>16 and 13 or 9),b4[d][1],s*2,v>16 and 22 or 15,true);return end
for i=0,1 do local p={};for l=0,20 do p[#p+1]=H(b+ap(l*0.31416)*(v-i));p[#p+1]=H(e+ao(l*0.31416)*(v-i)+I)end;c.g:polyline(p)end
if v>16 then
local p={};for l=0,35 do local j=l*aI/18*1;local k=l%2==0 and v-4 or v-1;p[#p+1]=H(b+ap(j)*k);p[#p+1]=H(e+ao(j)*k+I)end;c.g:polyline(p)end
c.bold(b-v,e-(v>16 and 12 or 8),b4[d][1],v*2,v>16 and 21 or 15,true)end
local function dt()for d=0,3 do for i=0,2 do h.box(384+d*17,168+i*13,11,8)end end
h.box(388,132,60,18);h.box(380,126,76,28);h.shape({374,220,380,158,456,158,464,220},2);h.lines(364,222,104,12,3);h.box(364,220,104,16)h.shape({182,236,190,222,226,218,234,236},3);h.path({196,221,200,208,216,206,220,219})h.lines(8,238,464,10,2);h.box(8,236,464,13)
for d=0,5 do h.box(16+d*76,340,68,14)end;h.box(8,334,464,26)end
function A.till.draw(a,e)local df={1,5,10,25,50,100,200}local function cp(q)return'$'..q//100 ..'.'..(q%100<10 and'0'or'')..q%100 end
local i=a.q[a.i];local ab,q=0,#a.put
for M,d in ipairs(a.put)do ab=ab+df[d]end
h.show('till',8,92,471,362,dt)local I=c.oy;c.oy=0
c.Face.who(22,112,1.1,{name='buyer'..i[3],fem=i[3]==1 or i[3]==5,age=({45,12,33,74,38})[i[3]],craftId=9},a.bad>0 and 2 or nil)c.text(146,100,K(ai.BUYER[i[3]]),224,17)c.text(146,130,f(false,'Price ')..cp(i[1]),220,21);c.text(146,158,f(false,'Given ')..cp(i[2]),220,21)
c.text(16,254,f(false,'On the counter ')..cp(ab),330,19)for d,w in ipairs(a.put)do cH(30+(d-1)%14*32,304,w,w>=6 and 11 or 10+w)end
c.oy=I
e=352
for d=1,7 do local b,u=8+(d-1)%4*117,e+E((d-1)/4)*88;cH(b+56,u+40,d,d>=6 and 34 or 25+d*3);c.hit(b,u,112,82,L(function()if#a.put<14 then a.put[#a.put+1]=d end end),b4[d][1]..(d<6 and f(false,'c')or''))end
c.btn(359,e+92,113,74,f(false,'Undo'),L(function()a.put[#a.put]=nil end))c.btn(8,e+182,464,66,f(false,'Give the change'),L(function()ai.change(a,ab,q)end))if a.note then c.text(16,e+252,a.note,448,17,true)else c.text(16,e+252,f(false,'Buyer ')..a.i..f(false,' of 3'),448,17,true)end
end
local function dB(b,e,k,d,v)local F=k/2;local W,n=b+F,e+k-10
if d==1 then for i=0,4 do h.tree(H(W+({-18,14,-2,-26,26})[i+1]*k/84),H(n-({0,3,14,22,26})[i+1]*k/84),H((34+(v+i)%3*4)*k/84),(v+i)%3>0)end
elseif d==2 then h.tree(H(b+k*0.82),H(e+k*0.62),H(k*0.3));h.water(W,e+F+4,k*0.38,k*0.24)
elseif d==3 then h.house(W-k*0.06,n,k*0.42);if v%2==0 then h.tree(H(b+k*0.86),H(n),H(k*0.34))end;if k>70 then h.house(W+k*0.08,n-k*0.36,k*0.3)end
elseif d==4 then h.hill(W-8,n,k*0.34,k*0.3);h.hill(W+k*0.14,n-k*0.22,k*0.28,k*0.26)
elseif d==5 then for i=0,5 do h.wheat(b+k*(0.22+i%3*0.28),e+k*(0.46+E(i/3)*0.42))end
else for i=0,2 do local l,m=b+k*(0.25+i*0.24),e+k*(0.4+(i+v)%3*0.2);h.path({l-6,m,l-3,m-7,l,m,l+3,m-8,l+6,m})end end
end
R.add('seek',A.seek.name,{false,'Find what you were sent for. It lies in one of the squares.'},
{false,'Tap a square and a board appears with a number: how many steps it is to the find, up, down and sideways, never across. A 1 means: it is in the next square. Compare two boards and few squares are left.'},
{false,'When the tries run out somebody else will find it. The fewer tries, the better.'})A.seek.at={440,67}function A.seek.draw(a,e)local k=E(460/a.w);local as,X=240-E(k*a.w/2),118
local d3=a.gig==nil and bI.current and(bI.current.roleId==61 or bI.current.roleId==62 or bI.current.roleId==63)a.seed=a.seed or a.x*7+a.y*3+B(50)c.text(16,e-4,f(false,'Tries left: ')..a.left,410,20)h.show('seek'..a.w..':'..a.seed,4,X-2,475,X+a.w*k+2,function()
for m=a.w,1,-1 do for l=1,a.w do local v=(l*11+m*17+l*m*5+a.seed)%12
local d=d3 and(v<7 and 3 or v<10 and 1 or 2)or({1,4,5,3,6,1,5,2,4,6,3,1})[v+1]dB(as+(l-1)*k,X+(m-1)*k,k,d,v)end end
for d=0,a.w do for i=0,a.w*4-1 do h.path({as+d*k,X+i*k/4+3,as+d*k,X+i*k/4+11});h.path({as+i*k/4+3,X+d*k,as+i*k/4+11,X+d*k})end end
end)local I=c.oy;c.oy=0
for m=1,a.w do for l=1,a.w do
local b,u=as+(l-1)*k,X+(m-1)*k;local d=l*10+m;local o=a.t[d]if o then local F=b+E(k/2);local g=u+E(k/2)-24;c.cut(F-22,g-4,44,52);c.box(F-20,g,40,34);c.box(F-18,g+2,36,30);c.ink(F-2,g+34,4,14);c.bold(F-20,g+5,tostring(o),40,23,true)
else c.hit(b,u,k,k,L(function()ai.dig(a,l,m)end),l..':'..m)end
end end
c.oy=I
local T=X-18+a.w*k+12
c.wrap(a.n==0 and f(false,'Start near the middle: that rules out more.')or f(false,'The number on a board: that many steps to the find.'),T,444,22,2)
end
R.add('pipes',A.pipes.name,{false,'Lead the line from the inlet on the left to the outlet at the lower right.'},{false,'Tap a piece to turn it. Pieces join at their edges.'},{false,'When the line is whole, it is done. The fewer turns, the better.'})
R.add('lathe',A.lathe.name,{false,'Take off the blank exactly as much as is needed.'},{false,'A rough pass takes off a lot, a fine one a little, and both vary slightly. Rough at first, careful near the size.'},{false,'What is cut off cannot be put back.'})
R.add('order',A.order.name,{false,'Repeat the order from memory, in the same order.'},{false,'Read the list, tap "Got it", then choose the cards in order.'},{false,'Mistakes are counted. Without them it is brilliant.'})
R.add('truth',A.truth.name,{false,'Find the one who lies.'},{false,'The words of the honest agree. Look for the one whose words keep the rest from fitting, and tap them.'},{false,'Two stories in a row. Accuse the wrong one and the real one walks away.'})
R.add('purse',A.purse.name,{false,'Pull out the purse while the passer-by looks elsewhere.'},{false,'The eyes go round and the round repeats. Watch, remember the order and pull when he is not looking at you.'},{false,'Suspicion is full: you are caught. The tram comes first: the purse is gone.'})
R.add('escape',{false,'The escape'},{false,'Cross the yard, reach the rope at the wall and climb over. Climbing takes two moves.'},{false,'Tap a neighbouring square: you step, and the beams and the guard move at once. White is lit now. Crosses mark the squares that will be seen on the next move: do not step there. Behind crates a beam does not see you, but the guard does. He sees the square before him.'},
{false,'Caught by a beam or the guard, and the yard is alarmed. Thirty moves until dawn.'})local Z={}c.Escape=Z
local U=7
Z.N=U
local function a4(l,m,r)local q=m-l;r=r%(2*q);return r<=q and l+r or m-(r-q),r<q and 1 or-1 end
function Z.light(j,d,r)r=r+j.o[d]if d==1 then r=r%12;if r<3 then return 2+r,2 elseif r<6 then return 5,2+r-3 elseif r<9 then return 5-(r-6),5 else return 2,5-(r-9)end end
return(a4(2,6,r)),j.row
end
function Z.guard(j,r)local b,y=a4(1,U,r+j.o[3]);return b,j.gr,y end
function Z.seen(j,b,e,r)if not j.box[b*10+e]then for d=1,2 do local l,m=Z.light(j,d,r);if V(l-b)+V(m-e)<=1 then return d end end end
local l,m,y=Z.guard(j,r)return m==e and(l==b or l+y==b)and 3 or nil
end
function Z.solve(j)local i,ay,d={{j.x,j.y,j.t,j.up or 0,0}},{},1
while i[d]do
local k=i[d];d=d+1
for y=1,6 do
local b,e,x=k[1]+({1,-1,0,0,0,0})[y],k[2]+({0,0,1,-1,0,0})[y],0
if y==6 then x=k[4]+1 end
if b>=1 and b<=U and e>=1 and e<=U and(y<6 or b==j.gx and e==1)and k[3]+1<=30 then
if x==2 then return k[5]+1 end
local S=((k[3]+1)*100+b*10+e)*2+x
if not ay[S]and not Z.seen(j,b,e,k[3]+1)then ay[S]=true;i[#i+1]={b,e,k[3]+1,x,k[5]+1}end
end
end
end
end
function Z.new()local j
for d=1,40 do
j={x=1+B(2),y=U,t=0,gx=2+B(4),o={B(12),B(8),B(12)},row=2+B(3),gr=3+B(2),box={},left=0+(ac.s(3)>=7 and 1 or 0)+(c.Hero.craftLevel(c.person,24)>=40 and 1 or 0)}
if j.row==j.gr then j.row=j.row==3 and 5 or 3 end
for M=1,7-d//10 do local l,m=B(U),1+B(U-2);j.box[l*10+m]=1 end
if not Z.seen(j,j.x,j.y,0)then local q=Z.solve(j);if q and q>=9 then break end end
c.pause(1)end
return j
end
function Z.go(b,e,ce)local j=c.Prison.e
if not j or j.over then return false end
if not ce and(V(b-j.x)+V(e-j.y)>1 or b<1 or b>U or e<1 or e>U)then return false end
if ce and not(j.x==j.gx and j.y==1)then c.err=f(false,'First reach the rope at the wall.');return false end
return G.tx(function()local dD=Z.guard(j,j.t)
local bd,aB=j.x,j.y
j.t=j.t+1;j.x,j.y=b,e;j.say=nil
if ce then j.up=(j.up or 0)+1 else j.up=nil end
if j.up==2 then j.over,j.win=true,true;j.say=f(false,'The barbed wire kept a sleeve to remember you by. On the far side it smelled of a river and of somebody\'s supper.');return true end
local k=Z.seen(j,b,e,j.t)local n=Z.guard(j,j.t)if aB==j.gr and e==aB and b==dD and n==bd then k=3 end
if k then
if j.left>0 then j.left=j.left-1;j.up=nil;j.say=k==3 and f(false,'The guard stopped, listened and sneezed. Lucky. Not twice.')or f(false,'The beam passed over you. You became a post and were believed. Not twice.')
else j.over=true;j.say=k==3 and f(false,'"Going somewhere?" The guard sounded almost sorry.')or f(false,'The beam stopped, came back and stayed. The siren began to howl.')end
elseif j.t>=30 then j.over=true;j.say=f(false,'The sky turned grey, the bell rang for morning. You were counted in the middle of the yard.')end
return true
end)end
local av,aE,cz,cA=32,19,240,198
local function b3(j)local ad={}local dC,dE,dA=Z.guard(j,j.t)for e=1,U do for b=1,U do
if b==j.x and e==j.y and not(j.over and j.win)then ad[#ad+1]={b+e+0.2,1,b,e}end
if b==dC and e==dE then ad[#ad+1]={b+e+0.1,2,b,e}end
if j.box[b*10+e]then ad[#ad+1]={b+e+(0.3),3,b,e}end
end end
table.sort(ad,function(p,i)if p[1]~=i[1]then return p[1]>i[1]end;return p[3]>i[3]end)for M,r in ipairs(ad)do
local x,o=r[3]-0.5,r[4]-0.5;local b,n=C.P(x,o,0)if r[2]==1 then h.man(b,n-(j.up==1 and 26 or-4)-(j.box[r[3]*10+r[4]]and 4 or 0),42,{coat=4,legs=4,hat='cap',back=true,arms=j.up and{8,100,-8,92}or nil})
elseif r[2]==2 then local y=dA;h.man(b,n+4,48,{coat=1,hat='helm',face=y,belt=true,arms={14,60,-14,46},hold=function(P,z)h.limb(P(16*y),z(48),1,P(20*y),z(104),0.7,1)end})else C.line({x-0.1,o+0.42,0,x-0.1,o+0.42,15});C.flat(x-0.42,o+0.02,x+0.2,o+0.42,15,0);C.walls(x-0.42,o+0.02,x+0.2,o+0.42,0,15,{dark=3});C.flat(x+0.06,o-0.3,x+0.42,o+0.02,22,0);C.walls(x+0.06,o-0.3,x+0.42,o+0.02,0,22,{dark=3})end
end
local aO={}for d=1,2 do local l,m=Z.light(j,d,j.t);aO[d]={l,m}end
local function bk(b,e)for d=1,2 do if V(aO[d][1]-b)+V(aO[d][2]-e)<=1 then return true end end end
for e=1,U do for b=1,U do if bk(b,e)then for i=0,1 do local y=0.03+i*0.04
if not bk(b+1,e)then C.line({b-y,e-1,0,b-y,e,0})end;if not bk(b-1,e)then C.line({b-1+y,e-1,0,b-1+y,e,0})end
if not bk(b,e+1)then C.line({b-1,e-y,0,b,e-y,0})end;if not bk(b,e-1)then C.line({b-1,e-1+y,0,b,e-1+y,0})end
end end end end
for e=1,U do for b=1,U do
local bu=false;for d=1,2 do if V(aO[d][1]-b)+V(aO[d][2]-e)<=1 then bu=true end end
if not bu then for i=0,3 do local r=i/4+0.1;C.line({b-1+r,e-1,0,b-1+r,e,0})end end
end end
local bx,by=C.P(j.gx-0.5,0,0);for i=-1,1 do h.path({bx+i,by,bx+i+2,by-30,bx+i,by-64})end;for i=1,5 do h.path({bx-3,by-i*10,bx+5,by-i*10-2})end
local a5,a6=C.P(0,0,0)h.ball(a5,a6-84,5,2);h.box(a5-16,a6-92,32,20);h.shape({a5-24,a6-92,a5,a6-112,a5+24,a6-92},4);h.lines(a5-12,a6-72,24,80,4);h.box(a5-12,a6-72,24,78)
for d=0,27 do for k=1,2 do local r=d/4;local b,e=C.P(k==1 and r or 0,k==1 and 0 or r,56);h.path({b-3,e-6,b+3,e-1});h.path({b+3,e-6,b-3,e-1})end end
for k=1,2 do for u=1,5 do C.line(k==1 and{0,0,u*9,U,0,u*9}or{0,0,u*9,0,U,u*9});for d=0,13 do local r=(d+u%2*0.5)/2;C.line(k==1 and{r,0,u*9-9,r,0,u*9}or{0,r,u*9-9,0,r,u*9})end end end
h.board(U,U,56)end
local function dv()local j=c.Prison.e
if not j then c.screen='prison';return end
if not j.over and R.gate('escape')then return end
c.header(f(false,'The prison yard'),j.over and(j.win and f(false,'freedom')or f(false,'alarm'))or f(false,'moves until dawn: ').. 30-j.t)
h.show('yard'..j.t..':'..j.x..j.y..j.o[1]..j.o[2]..j.gx..(j.up or 0)..(j.over and 1 or 0),8,88,471,486,function()b3(j)end,{av,aE,cz,cA})if c.dry then return end
if not j.over then
local I=c.oy;c.oy=0
local function T(b,e)return cz+(b-e)*av,cA+(b+e-1)*aE end
for m=1,U do for l=1,U do if Z.seen(j,l,m,j.t+1)then local b,e=T(l,m);for i=0,1 do c.line(b-9,e-5+i,b+9,e+5+i);c.line(b+9,e-5+i,b-9,e+5+i)end end end end
for d=1,4 do local x,o=j.x+({1,-1,0,0})[d],j.y+({0,0,1,-1})[d]if x>=1 and x<=U and o>=1 and o<=U then local b,e=T(x,o);for i=0,1 do c.g:polyline({b-24+i,e,b,e-14+i,b+24-i,e,b,e+14-i,b-24+i,e})end;c.hit(b-31,e-18,62,36,function()Z.go(x,o)end,x..':'..o)end end
c.oy=I
end
if j.over then c.wrap(j.say,470,444,28,4);c.btn(8,620,464,70,j.win and f(false,'Run for the river')or f(false,'Hands up'),function()c.Prison.escaped(j.win)end);return end
c.wrap(j.say or j.x==j.gx and j.y==1 and f(false,'The rope is in your hands. Two moves up the wall, if the beam does not come first.')or f(false,'Diamonds: where you may step. Crosses: there you will be seen on the next move.'),478,410,22,3)
R.mark('escape',440,478)c.btn(8,560,464,64,f(false,'Wait a move'),function()Z.go(j.x,j.y)end)c.btn(8,632,464,64,(j.up==1 and f(false,'One more pull!')or f(false,'Climb the wall')),function()Z.go(j.x,j.y,true)end)
end
G.reg('play',{screens={escape=dv}})R.add('fight',{false,'A fight'},{false,'Knock him down or be ahead after three rounds.'},{false,'His pose tells what he will do: a shoulder drawn back means a heavy blow, hands at the chest a guard. Dodge the heavy ones, be patient or quick against a guard. Heavy blows use up breath, and without it you hit weakly.'},
{false,'No strength left: a knockout. You may give up, but without the prize.'})function h.hall(bU)h.show('hall'..bU,8,172,471,432,function()if bU~=2 then
for j=-1,1,2 do local b=240+j*222;h.solid(b-9,206,18,12);for d=0,2 do h.box(b-12,224+d*40,24,16)end;h.lines(b-6,218,12,190,3);h.box(b-6,216,12,194)end
for d=0,2 do local e=230+d*40;h.shape({24,e,240,e+3,456,e,456,e+4,240,e+7,24,e+4},d==1 and 2 or 1)end
end
h.solid(8,410,464,4);for d=0,15 do h.path({8+d*31,432,60+d*24,414})end
local di={'cap','bowler',false,'scarf','cap',false,'top'}for _=0,1 do for d=0,8-_%2 do
local b,u=24+d*54+_%2*27,412-_*44;local q=d*5+_*3
h.man(b,u,128,{coat=q%3==0 and 4 or q%3==1 and 2 or 3,legs=2,hat=di[q%7+1]or nil,fem=q%7==3,face=b<240 and 1 or-1,arms=q%4==0 and{18,104,-14,60}or{12,62,-10,60}})end end
for j=-1,1 do local b=240+j*150;h.ball(b,194,6,2);h.shape({b-24,192,b-8,180,b+8,180,b+24,192},1);for d=-2,2 do h.path({b+d*10,200,b+d*17,216})end end
h.mark({8,172,471,172,471,180,8,180})end)end
end
do
local c=G.V
local E,af,O,H,aj,V=G.math.fl,G.math.min,G.math.max,G.math.round,G.math.clamp,G.math.abs
local f,ai,h,C,R=c.L,c.Hands,c.Pen,c.Iso,c.Rules
local A,Q,L,B=ai.G,ai.finish,ai.act,c.Scene.dice
local function K(o)return f(o[1],o[2])end
local bh={{{false,'Report on a fire in the bath-house'},{{false,'It caught fire on Thursday at nine in the evening.'},{false,'The bath-house stood by the river, there was water enough.'},{false,'It was fought all night, until dawn.'},{false,'The benches, the brooms and the roof burned.'},{false,'The stove is of brick and survived.'},{false,'Nobody was hurt: they had washed the day before.'}},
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
{2,{false,'Two wheels, one of them the third.'}},{4,{false,'No brake, it works perfectly.'}},{5,{false,'Not built yet, on the road for two years.'}}},}ai.DOC=bh
local dh={{false,'Kegs'},{false,'Crates'},{false,'Sacks'},{false,'Bottles'},{false,'Clocks'},{false,'Hats'}}A.ledger={name={false,'Find the mistake'},at={440,67}}R.add('ledger',A.ledger.name,{false,'Find what is wrong at each of three desks.'},
{false,'A document: one line argues with the rest or with common sense. A store: count the things on the shelves, one line of the note lies. Stamps: five are alike and one is forged. Tap what is wrong.'},
{false,'One miss is forgiven, the second is not.'})local function c2(a)local d=a.kind[a.i]a.tip=nil
if d==1 then
local y;repeat y=B(#bh)until y~=a.last;a.last=y
local s=2+B(#bh[y]-2);a.doc,a.wr,a.bad=y,s,bh[y][s][1]
elseif d==2 then
a.num,a.put={},{}local aC={}for i=1,6 do local q=1+B(a.lv==1 and 3 or 4);a.num[i]=q;for M=1,q do aC[#aC+1]=i end end
while#aC>24 do local i=aC[#aC];if a.num[i]>1 then a.num[i]=a.num[i]-1 end;aC[#aC]=nil end
if a.lv==1 then a.put=aC else while#aC>0 do a.put[#a.put+1]=table.remove(aC,B(#aC))end end
a.bad=B(6);a.off=a.num[a.bad]<=1 and 1 or B(2)==1 and 1 or-1
else a.pic,a.dif,a.bad=B(2),B(5),B(6)end
end
function A.ledger.new(a,ae)local l={1,2,3};a.kind={}for d=1,3 do a.kind[d]=table.remove(l,B(#l))end
a.lv,a.i,a.miss,a.z=ae,1,0,a.z;c2(a)
end
local function ca(a,d)return L(function()if d==a.bad then
a.i=a.i+1
if a.i>3 then a.i=3;Q(a.miss==0 and 3 or 2,f(false,'All the mistakes are found. One was so old that they wanted to keep it.'))else c.err=f(false,'Found. On to the next desk.');c2(a)end
else a.miss=a.miss+1;c.err=f(false,'Nothing is wrong here.');if a.miss>=2 then Q(a.i>1 and 1 or 0,f(false,'You corrected what was right. Now there are two mistakes.'))end end
end)end
local function aM(d,b,n)
if d==1 then h.path({b-13,n-9,b+13,n-9});h.path({b-13,n-25,b+13,n-25});h.shape({b-10,n,b-14,n-10,b-14,n-24,b-10,n-34,b+10,n-34,b+14,n-24,b+14,n-10,b+10,n},3)elseif d==2 then h.path({b-15,n-15,b+15,n-15});h.path({b-15,n-2,b+15,n-28});h.box(b-16,n-30,32,30)
elseif d==3 then h.shape({b-5,n-27,b-9,n-35,b,n-31,b+9,n-35,b+5,n-27},2);h.path({b-6,n-26,b+6,n-26});h.shape({b-15,n,b-16,n-14,b-5,n-27,b+5,n-27,b+16,n-14,b+15,n},4,1)elseif d==4 then h.solid(b-3,n-39,6,5);h.box(b-6,n-17,12,10);h.shape({b-10,n,b-11,n-20,b-4,n-27,b-4,n-35,b+4,n-35,b+4,n-27,b+11,n-20,b+10,n},3)
elseif d==5 then h.path({b,n-18,b,n-26,b,n-18,b+6,n-16});h.ball(b,n-18,12,2);h.ball(b-8,n-33,4);h.ball(b+8,n-33,4);h.ball(b,n-18,15,3);h.shape({b-12,n,b-8,n-7,b+8,n-7,b+12,n},1)else h.solid(b-10,n-12,20,4);h.shape({b-10,n-4,b-9,n-25,b+9,n-25,b+10,n-4},3);h.ball(b,n-4,18,2,4)end
end
local function dZ(b,e,s,g,bY,aG)local n=e+g-22;local F=b+s/2
if bY==1 then
local P=F-4
if aG~=1 then h.path({P-50,n-26,P-50,n-52,P-34,n-46,P-50,n-41})else h.path({P-50,n-26,P-50,n-52})end
for d=0,aG==2 and 2 or 3 do h.ball(P-30+d*18,n-10,4,2)end
h.shape({P-60,n-22,P+58,n-22,P+46,n,P-46,n},4)
h.solid(P-4,n-56,14,5);if aG==3 then h.solid(P+18,n-52,12,5);h.box(P+18,n-52,12,18)end
h.box(P-4,n-56,14,22)h.lines(P-30,n-34,62,12,4);h.box(P-32,n-34,66,12)local k=aG==4 and-1 or 1
for d=0,2 do h.ball(P+4+k*(8+d*16),n-64-d*4,6+d*2,2,5+d)end
for d=0,aG==5 and 1 or 2 do local p={};for i=0,14 do p[#p+1]=b+14+i*(s-28)/14;p[#p+1]=n+4+d*5+(i%2)*3 end;h.path(p)end
else
local P=F+10
if aG~=1 then h.box(P+12,n-60,8,16)end
h.shape({P-34,n-38,P,n-62,P+34,n-38},4)for d=0,aG==2 and 1 or 2 do h.solid(P-22+d*17,n-30,9,12)end
h.box(P-28,n-38,56,34)h.path({F-60,n-4,F-60,n-18});if aG==3 then h.shape({F-74,n-16,F-60,n-48,F-46,n-16},3)else h.ball(F-60,n-30,15,3)end
h.shape(h.soft({b+8,e+g-12,b+30,n-6,F,n-10,b+s-30,n-4,b+s-8,e+g-12}),2)local l,m=b+s-36,e+30
h.ball(l,m,8,2);for d=0,aG==4 and 6 or 7 do local j=d*math.pi/4;h.path({l+math.cos(j)*12,m+math.sin(j)*12,l+math.cos(j)*19,m+math.sin(j)*19})end
for d=0,aG==5 and 0 or 1 do local x,o=b+30+d*26,e+26+d*10;h.path({x-8,o-4,x-4,o-7,x,o,x+4,o-7,x+8,o-4})end
end
h.path({b+7,e+7,b+s-7,e+7,b+s-7,e+g-7,b+7,e+g-7,b+7,e+7})local p={};local function bO(aY,a_,bC,bD,q)for d=0,q-1 do for i=0,1 do local r=(d+i/2)/q;local I=i==0 and 0 or 3;p[#p+1]=aY+(bC-aY)*r+(a_==bD and 0 or(aY>F and-I or I));p[#p+1]=a_+(bD-a_)*r+(aY==bC and 0 or(a_>e+g/2 and-I or I))end end end
bO(b,e,b+s,e,18);bO(b+s,e,b+s,e+g,11);h.path(p);local j={p[#p-1],p[#p]};p={}bO(b+s,e+g,b,e+g,18);bO(b,e+g,b,e,11);p[#p+1]=b;p[#p+1]=e;h.path(p)end
function A.ledger.draw(a,e)local d=a.kind[a.i]c.text(16,e-4,f(false,'Desk ')..a.i..f(false,' of 3 · misses ')..a.miss..f(false,' of 2'),410,19)
local I=c.oy
if d==1 then
local y=bh[a.doc];c.oy=0
h.show('desk',8,122,471,640,function()h.shape({36,118,36,142,44,146,50,140,50,124},2)h.shape({440,126,440,158,468,158},4);h.shape({12,126,440,126,468,158,468,636,12,636},2)end)c.bold(60,134,K(y[1]),370,23);c.line(28,172,452,172)
for i=1,6 do local aD=176+(i-1)*75
c.text(26,aD+12,i..'.',30,20);c.wrapAt(K(i==a.bad and y[a.wr][2]or y[2][i]),60,aD+12,392,26,2)if i<6 then c.line(28,aD+74,452,aD+74)end
c.hit(12,aD,456,74,ca(a,i),'line')end
elseif d==2 then
c.text(16,e+18,f(false,'Check the shelves against the note.'),410,18)
c.oy=0
local S='store';for M,o in ipairs(a.put)do S=S..o end
h.show(S,8,134,471,400,function()for v=0,2 do local n=208+v*84
for i=1,8 do local o=a.put[v*8+i];if o then aM(o,54+(i-1)*53,n)end end
h.lines(20,n,440,7,3);h.box(20,n,440,7)end
for j=0,1 do h.box(12+j*446,140,10,256)end
h.slope(22,142,436,250,34)end)for i=1,6 do local b,u=8+(i-1)%2*236,412+E((i-1)/2)*76
c.box(b,u,228,70);c.text(b+12,u+24,K(dh[i]),130,21);c.bold(b+150,u+18,tostring(a.num[i]+(i==a.bad and a.off or 0)),66,30,true)c.hit(b,u,228,70,ca(a,i),'line')
end
else
c.text(16,e+18,f(false,'Five are real and one is forged. Which?'),410,18)c.oy=0
h.show('stamps'..a.pic..a.dif..a.bad,4,136,475,620,function()for i=1,6 do dZ(12+(i-1)%2*232,142+E((i-1)/2)*160,222,146,a.pic,i==a.bad and a.dif or nil)end end)
for i=1,6 do c.hit(12+(i-1)%2*232,142+E((i-1)/2)*160,222,146,ca(a,i),'line')end
end
c.oy=I
end
A.scale.at={440,67}R.add('scale',A.scale.name,{false,'Weigh out the right amount of powder, three times.'},{false,'The powder lies on the left pan. Below are two boxes of weights: from the left one a weight goes beside the powder and adds to it, from the right one it goes opposite. Tap a weight again to put it back.'},
{false,'The scales stand level: pour. The further from the prescription, the worse the medicine.'})local b8,cD={22,27,33,40},{24,31,39,48}local function dc(b,n,d,k)local s,g=b8[d]*k/2,cD[d]*k;local q=s*0.4
h.box(b-s*0.62,n-g*0.5,s*1.24,g*0.36)h.shape({b-s,n,b-s,n-g*0.58,b-q,n-g*0.68,b-q*0.7,n-g*0.8,b+q*0.7,n-g*0.8,b+q,n-g*0.68,b+s,n-g*0.58,b+s,n},1)h.ball(b,n-g*0.9,q,1,g*0.12)end
function A.scale.draw(a,e)if not a.l then a.l,a.r={},{};for d=1,#a.w do a.l[d],a.r[d]=a.at and a.at[d]==-1 or false,a.at and a.at[d]==1 or false end;a.at=nil end
local bW,ab=a.need[a.i],0
for d,s in ipairs(a.w)do ab=ab+(a.r[d]and s or 0)-(a.l[d]and s or 0)end
c.bold(16,e-6,f(false,'Powder ')..a.i..f(false,' of 3: ')..K(ai.DRUG[a.drug[a.i]])..', '..bW..f(false,' g'),410,22)local y=ab-bW;local aX=y==0 and 0 or aj(y*2,-24,24);if y~=0 and V(aX)<6 then aX=y>0 and 6 or-6 end
local I=c.oy;c.oy=0
local S,b_='scale'..aX..':'..bW,{}local function bX(k)return k<0 and 112 or 368,298+k*aX end
for k=-1,1,2 do
local b,n=bX(k);local bz=k<0 and a.l or a.r;local T=b-(k<0 and 26 or 74)for d=1,#a.w do if bz[d]then S=S..(k<0 and'l'or'r')..d;b_[#b_+1]={T+b8[d]/2,n,d};T=T+b8[d]+3 end end
end
h.show(S,8,122,471,432,function()for M,r in ipairs(b_)do dc(r[1],r[2],r[3],1)end
do local b,n=bX(-1);local g=14+af(bW,40)*0.5;for i=0,6 do h.path({b-72+i*6,n-3-i%3*3,b-71+i*6,n-3-i%3*3})end;h.shape(h.soft({b-80,n,b-62,n-g*0.7,b-54,n-g,b-46,n-g*0.8,b-30,n}),2)end
for k=-1,1,2 do local b,n=bX(k)h.shape({b-88,n,b+88,n,b+88,n+4,b-88,n+4},2)h.shape(h.soft({b-84,n+4,b+84,n+4,b+50,n+24,b-50,n+24}),3)h.ball(b,n+25,5)end
h.path({240,168,240-aX*1.1,246});h.ball(240,168,9,2);h.ball(240,168,14,3)for i=-4,4 do local j=i*0.1;h.path({240+math.sin(j)*82,168+math.cos(j)*82,240+math.sin(j)*(i==0 and 98 or 91),168+math.cos(j)*(i==0 and 98 or 91)})end
for k=-1,1,2 do local b,n=bX(k);local a0=168+k*aX
h.ball(b,a0,6,2)h.shape({240,160,240+k*60,160+k*aX*0.45,b,a0-4,b,a0+4,240+k*60,174+k*aX*0.45,240,178},3)for i=-1,1 do local cK=b+i*80;local q=10;for j=0,q-1,2 do h.path({b+(cK-b)*j/q,a0+6+(n-a0-6)*j/q,b+(cK-b)*(j+1.2)/q,a0+6+(n-a0-6)*(j+1.2)/q})end end
end
h.ball(240,148,7);h.shape({234,160,246,160,249,372,231,372},3);h.box(224,366,32,8);h.box(216,374,48,8)h.ball(240,402,4);h.box(196,390,88,24);h.lines(168,382,144,40,4);h.box(166,382,148,40)h.limb(66,352,4,88,388,6,2);h.shape({42,378,98,378,90,414,98,422,42,422,50,414},3)
for i=0,2 do local b=366+i*34;h.solid(b-5,360+i%2*8,10,6);h.box(b-9,392,18,14);h.shape({b-13,422,b-13,382+i%2*6,b-5,374+i%2*6,b-5,366+i%2*8,b+5,366+i%2*8,b+5,374+i%2*6,b+13,382+i%2*6,b+13,422},i==1 and 4 or 3)end
h.lines(8,422,463,8,3);h.path({8,422,471,422})
end)for M,r in ipairs(b_)do local d=r[3];c.bold(r[1]-20,r[2]-cD[d]*0.32-8,tostring(a.w[d]),40,d==1 and 12 or 14,true)end
c.text(8,436,y==0 and f(false,'The scales stand level.')or y<0 and f(false,'The left pan is heavier.')or f(false,'The right pan is heavier.'),464,19,true)
local q=#a.w;local N=E(224/q)h.show('weights'..q,8,486,471,560,function()for k=0,1 do for d=1,q do dc(8+k*236+(d-0.5)*N,552,d,1.15)end end end)for k=0,1 do local bz=k==0 and a.l or a.r;local as=8+k*236
c.text(as,462,k==0 and f(false,'Beside the powder')or f(false,'Opposite'),228,17,true)
for d,s in ipairs(a.w)do local b=as+(d-1)*N+2
if bz[d]then c.cut(b,486,N-4,70);c.text(b,512,f(false,'on pan'),N-4,13,true)end
c.box(b,484,N-4,108);c.bold(b,562,s..f(false,' g'),N-4,19,true)c.hit(b,484,N-4,108,L(function()bz[d]=not bz[d]end),(k==0 and'left 'or'right ')..d)
end
end
c.btn(8,604,464,62,f(false,'Pour it into the mortar'),L(function()a.miss=a.miss+V(y);a.i=a.i+1;for d=1,q do a.l[d],a.r[d]=false,false end
if a.i>3 then
a.i=3
if a.miss==0 then Q(3,f(false,'The powder came out white, even and exactly as bitter as prescribed.'))
elseif a.miss<=2 then Q(2,f(false,'A touch off the recipe. The patient got well a touch later.'))elseif a.miss<=7 then Q(1,f(false,'You had to call it "a tonic".'))
else Q(0,f(false,'The powder flared up in the mortar. No eyebrows, but the patient had no time to drink it.'))end
end
end))c.oy=I
end
R.add('field',A.field.name,{false,'Cover every free square without stepping on any of them twice.'},
{false,'Diamonds show where you may step. In a field the tall corn waits and furrows stay behind you. In town the letter boxes wait. Tapping the previous square takes a step back. Trees, ponds and houses are passed by.'},
{false,'Everything covered: done. The fewer steps back, the better. At a dead end go back, or leave it at that.'})local av,aE=46,32
function A.field.draw(a,e)
local aU=c.Jobs.current and c.Jobs.current.craftId==8 or a.gig~=nil
c.text(16,e-4,f(false,'Covered ')..#a.p..f(false,' of ')..a.all..f(false,' · steps back ')..a.back,410,18)local bL,bM=240+(a.h-a.w)*E(av/2),176
local b0={};for d,w in ipairs(a.p)do b0[w]=d end
local cO=a.p[#a.p]local S=(aU and'f'or's')..a.w..a.h..a.best[1]..a.best[#a.best]..':'..table.concat(a.p,'.')local function aZ(w)return(w-1)%a.w,E((w-1)/a.w)end
h.show(S,4,116,475,520,function()local ax={};for w=1,a.w*a.h do ax[w]=w end
table.sort(ax,function(l,m)local x,o=aZ(l);local k,r=aZ(m);if x+o~=k+r then return x+o>k+r end;return l>m end)
for M,w in ipairs(ax)do
local x,o=aZ(w);local b,n=C.P(x+0.5,o+0.5,0);local v=(x*7+o*13+a.best[1])%11
if w==cO then h.man(b,n+8,56,{coat=1,hat=aU and'bowler'or'cap',legs=2})elseif a.free[w]==1 and not b0[w]then
if aU then for l=2,0,-1 do for m=2,0,-1 do local k,r=C.P(x+0.2+l*0.3,o+0.2+m*0.3,0);h.wheat(k,r+4)end end
else h.path({b-4,n-23,b+4,n-23});h.shape({b-8,n-14,b-8,n-27,b-4,n-31,b+4,n-31,b+8,n-27,b+8,n-14},3);h.solid(b-1,n-14,3,14)end
elseif a.free[w]==0 then
if not aU and v%4~=3 then
local u=24+v%3*9
if v%2==0 then C.gable(x+0.14,o+0.14,x+0.86,o+0.86,u,18,v%4==0 and'v'or'u')else C.hip(x+0.14,o+0.14,x+0.86,o+0.86,u,16)end
C.walls(x+0.14,o+0.14,x+0.86,o+0.86,0,u,{nl=3,nr=0,fl=u>30 and 2 or 1,w=3,dark=3})elseif v%3==0 then
for i=0,2 do local k,r=C.P(x+0.2+i*0.1,o+0.86-i*0.04,0);h.path({k-2,r,k-3,r-10,k,r,k+2,r-12})end
h.water(b,n,av*0.62,aE*0.6)else for M,i in ipairs({{0.66,0.66,40},{0.75,0.28,34},{0.28,0.72,36},{0.3,0.3,42}})do C.tree(x+i[1],o+i[2],i[3]+v%3*3,(v+i[3])%4~=0)end end
end
end
for d,w in ipairs(a.p)do
local x,o=aZ(w);x,o=x+0.5,o+0.5
local l,m=a.p[d-1],a.p[d+1];local a1,bb,a2,bc
if l then local k,r=aZ(l);a1,bb=x-0.5-k,o-0.5-r end
if m then local k,r=aZ(m);a2,bc=k-x+0.5,r-o+0.5 end
if not a1 then a1,bb=a2 or 1,bc or 0 end;if not a2 then a2,bc=a1,bb end
for i=-2,2 do if aU or V(i)==2 then
local r=i*(aU and 0.18 or 0.12);local cX,cU,cY,cV=-bb*r,a1*r,-bc*r,a2*r
local a4=a1~=a2 or bb~=bc
C.line({x+cX-a1*(l and 0.5 or 0.1),o+cU-bb*(l and 0.5 or 0.1),0,x+cX+(a4 and cY or 0),o+cU+(a4 and cV or 0),0,x+cY+a2*(m and 0.5 or 0.1),o+cV+bc*(m and 0.5 or 0.1),0})
end end
if not aU then C.line({x-0.08,o,0,x+0.08,o,0})end
end
for d=0,a.w do for i=0,a.h*3-1 do C.line({d,i/3+0.08,0,d,i/3+0.25,0})end end
for d=0,a.h do for i=0,a.w*3-1 do C.line({i/3+0.08,d,0,i/3+0.25,d,0})end end
C.line({0,a.h,0,0,0,0,a.w,0,0})C.walls(0,0,a.w,a.h,-14,0,{dark=3})
end,{av,aE,bL,bM})local I=c.oy;c.oy=0
local function cM(w)return L(function()ai.pass(a,w,b0,aU)end)end
c.hit(bL-a.h*av,bM,(a.w+a.h)*av,(a.w+a.h)*aE,function(b,u)if not b then return end
local p,i=(b-bL)/av,(u-bM)/aE;local l,m=E((p+i)/2),E((i-p)/2)if l>=0 and l<a.w and m>=0 and m<a.h and a.free[1+l+m*a.w]==1 then cM(1+l+m*a.w)()end
end,'board')for w=1,a.w*a.h do if a.free[w]==1 then
local x,o=aZ(w);local b,u=bL+(x-o)*av,bM+(x+o+1)*aE
c.hit(b-E(av/2),u-aE/2,av,aE,cM(w),'cell')local l,m=aZ(cO);if not b0[w]and V(l-x)+V(m-o)==1 then for i=0,1 do c.g:polyline({b-34+i,u,b,u-24+i,b+34-i,u,b,u+24-i,b-34+i,u})end end
end end
c.oy=I
c.btn(8,560,464,60,f(false,'Leave it at that'),L(function()Q(a.all-#a.p<=2 and 1 or 0,f(false,'Squares left: ')..a.all-#a.p..'. '..f(false,'Tomorrow they will say it was meant so.'))end))
end
A.load.at={440,67}R.add('load',A.load.name,{false,'Take all the crates away in the given number of trips.'},{false,'Tap a crate and it goes onto the trailer. Tap it on the trailer and it comes back to the yard. The trailer takes no more than its limit, so choose the crates to leave hardly any room on each trip.'},
{false,'All gone in time: splendid. One trip more: good enough. What is left after that somebody else will take.'})function A.load.new(a,ae)a.trips,a.trip,a.w,a.on=ae==1 and 2 or 3,1,{},{}
a.cap=70+B(6)*5;local dY=({4,2,1})[ae]or 2
local ax={}for M=1,a.trips do
local q=2+B(2);local al=a.cap-B(dY)+1
for d=q,2,-1 do local l=O(8,af(al-8*(d-1),H(al/d*(60+B(80))/100)));ax[#ax+1]=l;al=al-l end
ax[#ax+1]=al
end
while#ax>0 do a.w[#a.w+1]=table.remove(ax,B(#ax));a.on[#a.w]=0 end
end
local function du(b,n,k)local F=k/2;local j=O(4,H(k*0.12))h.box(b-k*0.3,n-k*0.66,k*0.6,k*0.32)h.path({b-F+j,n-j,b+F-j,n-k+j});h.path({b-F+j+5,n-j,b+F-j,n-k+j+5})
for d=1,3 do h.path({b-F+j+(k-2*j)*d/4,n-j,b-F+j+(k-2*j)*d/4,n-k+j})end
h.path({b-F+j,n-j,b+F-j,n-j,b+F-j,n-k+j,b-F+j,n-k+j,b-F+j,n-j})h.box(b-F,n-k,k,k)end
local function dd(b,e,v)h.ball(b,e,5);for d=0,5 do local l=d*math.pi/3;h.ball(b+math.cos(l)*11,e+math.sin(l)*11,2)end
h.ball(b,e,v*0.5,2);h.ball(b,e,v*0.6,2);h.ball(b,e,v,1)end
function A.load.draw(a,e)local ci=E(O(0,c.Odds.s(1)-5)/2)+(c.Odds.has('pack')and 2 or 0);local cG=a.cap+ci
local ab,al,a3=0,0,{}for d=1,#a.w do if a.on[d]==1 then ab=ab+a.w[d]elseif a.on[d]==0 then al=al+1 end end
c.bold(16,e-6,a.trip>a.trips and f(false,'One trip more')or f(false,'Trip ')..a.trip..f(false,' of ')..a.trips,190,22)c.bold(200,e-6,ab..f(false,' of ')..cG..f(false,' kg'),220,22)c.text(16,e+20,(al>0 and f(false,'Crates in the yard: ')..al or f(false,'The yard is empty, send it off.'))..(ci>0 and f(false,' · you are strong, limit up by ')..ci or''),410,17)
local I=c.oy;c.oy=0
local function c3(s)return 34+E(s*0.72)end
local b,_,cc=74,0,{}local S='load'for d=1,#a.w do S=S..a.on[d]..a.w[d];if a.on[d]==1 then local k=c3(a.w[d])if _==0 and b+k>410 then _,b=1,74 end
local n=290
if _==1 then for M,m in ipairs(cc)do if m[1]<b+k and m[1]+m[2]>b then n=af(n,290-m[2])end end else cc[#cc+1]={b,k}end
a3[#a3+1]={b+k/2,n,k,d};b=b+k+3
elseif a.on[d]==0 then a3[#a3+1]={8+((d-1)%6+0.5)*77,476+E((d-1)/6)*88,c3(a.w[d]),d}end end
h.show(S,4,128,475,572,function()table.sort(a3,function(l,m)if l[2]~=m[2]then return l[2]<m[2]end;return l[4]<m[4]end)
for M,r in ipairs(a3)do du(r[1],r[2],r[3])end
dd(196,341,34);dd(276,341,34)h.shape({152,326,162,306,310,306,320,326,312,326,304,313,168,313,160,326},1)for i=0,1 do h.box(62+i*354,240,8,50)end
h.solid(68,298,12,8);h.box(84,297,22,11)
h.solid(58,290,372,4);for d=1,5 do h.path({60+d*61,294,60+d*61,316})end;h.box(60,294,368,22)h.ball(466,312,6,1);h.shape({428,300,464,308,464,316,428,314},1)h.ball(446,367,8,1);h.solid(443,314,6,48);h.solid(74,316,6,59);h.solid(66,372,22,4)
h.lamp(34,374,150)h.path({180,376,180,190,300,190,300,376});for d=0,5 do h.lines(184,194+d*30,112,27,9)end;h.mark({180,376,180,190,300,190,300,376})for d=0,18 do h.path({6+d*26,166,6+d*26,376})end
h.lines(4,134,471,30,5);h.box(4,164,471,6)
h.path({4,376,475,376})for v=0,6 do for d=0,11 do local l,m=14+d*40+v%2*20,392+v*27;h.path({l-9,m+2,l-4,m,l+5,m,l+9,m+2})end end
end)for M,r in ipairs(a3)do local d,k=r[4],r[3]c.bold(r[1]-k/2,r[2]-k*0.5-(k>50 and 10 or 8),tostring(a.w[d]),k,k>50 and 18 or 14,true)
local s=a.on[d]==1 and k or 76;local g=a.on[d]==1 and k or 86
c.hit(r[1]-s/2,r[2]-g,s,g,L(function()if a.on[d]==1 then a.on[d]=0 elseif ab+a.w[d]>cG then c.err=f(false,'The axle creaked a warning: that makes ')..ab+a.w[d]..f(false,' kg.')else a.on[d]=1 end
end),(a.on[d]==1 and'off 'or'crate ')..d)end
c.oy=I
c.btn(8,562,464,62,f(false,'Send the trailer off'),L(function()if ab==0 then c.err=f(false,'The driver refused to carry air.');return end
for d=1,#a.w do if a.on[d]==1 then a.on[d]=2 end end
a.trip=a.trip+1
if al==0 then Q(a.trip-1<=a.trips and 3 or ab<=a.cap/2 and 2 or 1,a.trip-1<=a.trips and f(false,'The yard is empty, one could dance in it. The owner counted twice and silently shook your hand.')or f(false,'All gone, but the driver will remember the extra trip.'))
elseif a.trip>a.trips+1 then Q(al<=2 and 1 or 0,f(false,'Crates left: ')..al..f(false,'. The watchman is sitting on them, having supper.'))elseif a.trip>a.trips then c.err=f(false,'No trips left. You talked the driver into one more.')end
end))end
A.dx.at={440,67}R.add('dx',A.dx.name,{false,'Hear the patient out and name the illness.'},{false,'The patient complains, you ask or examine. Every answer gives one sign, and it goes into your notes. The questions are few. The handbook tells which signs belong to which illness. When you know, tap "Give a diagnosis".'},
{false,'A diagnosis is given once. The fewer the questions, the greater the skill.'})local cv={{false,'Breathe deeply'},{false,'Let us take your temperature'},{false,'Where does the belly hurt?'},{false,'A drop of blood, please'},{false,'Say "ah"'},{false,'What did you eat?'}}
local dm={{{false,'I am breathing. It used to be free.'},{false,'Hear the whistle? It is not me, it is inside.'},{false,'It has been out of step since I was a child.'}},
{{false,'How cold. I think I have warmed it up.'},{false,'It tickles. Well, is that a lot?'},{false,'The thermometer is asking to be let out.'}},{{false,'Nowhere. It only tickles.'},{false,'Ow! Here, on the right, like a nail.'},{false,'In the pit of the stomach, like an ember.'}},
{{false,'Will you pour it back?'},{false,'It looks cloudy. Does that mean rain?'},{false,'Pale, it takes after me.'}},{{false,'A-a-ah. I can do it louder.'},{false,'A-ah... ow. It hurts to swallow.'},{false,'Ah... As if somebody wrote there with chalk.'}},
{{false,'Same as all: soup, porridge and reproaches.'},{false,'Mushrooms yesterday. Pretty ones, with spots.'},{false,'Only rusks. I fancy nothing else.'}},
}local bK={{{false,'chest clear'},{false,'rattling chest'},{false,'a heart murmur'}},{{false,'no fever'},{false,'a slight fever'},{false,'a high fever'}},{{false,'belly soft'},{false,'sore on the right'},{false,'sore in the pit'}},
{{false,'blood normal'},{false,'inflammation'},{false,'low iron'}},{{false,'throat normal'},{false,'throat red'},{false,'a white coating'}},{{false,'eats as usual'},{false,'ate mushrooms'},{false,'eats only rusks'}},
}local dl={{{false,'Doctor, for three days I am now in an oven, now in an ice hole.'},{false,'I sneeze and cough, the neighbours count aloud.'}},{{false,'My belly, doctor. As if they moved furniture in there.'},{false,'I did not sleep, I sat and listened to my belly.'}},
{{false,'No strength. I climb to the first floor in two goes.'},{false,'Nothing hurts, but somehow everywhere.'}},}local dn={1,1,1,2,2,3,2,3,3,1}function A.dx.draw(a,e)
local cQ=ai.ILL[a.ill];a.who=a.who or B(900)local ay={};for M,k in ipairs(a.seen)do ay[k]=true end
local ct=a.max-#a.seen
c.text(16,e-4,ct>0 and f(false,'Questions left: ')..ct or f(false,'No more questions, time to decide.'),410,19)
local I=c.oy;c.oy=0
h.show('office',8,116,471,322,function()h.mark(h.oval(113,226,76,94,24));h.mark({18,326,36,300,80,288,146,288,190,300,206,326})h.shape({206,168,190,184,206,186},2);h.shape(h.soft({204,124,464,124,464,232,204,232},2),2)
for d=0,2 do aM(4,336+d*27,300)end
h.path({226,296,262,288});for d=0,2 do h.path({232,292+d*3,270,284+d*3})end;h.shape({214,300,226,278,288,278,282,300},2)h.solid(298,290,14,10);h.path({306,290,318,264})h.lines(200,302,271,5,2);h.box(198,300,276,8);h.slope(206,308,264,14,8)
for v=0,4 do for d=0,v do local l=11-v*1.6;h.solid(440-(v*(l+4))/2+d*(l+4)-l/2,242+v*10,l,O(3,l*0.7))end end;h.box(410,236,58,62)h.path({8,320,200,320});h.path({18,320,18,124,190,124,190,320});h.path({104,124,104,320})for v=0,2 do local n=178+v*62;for d=0,4 do aM(d%3==1 and 5 or 4,36+d*33,n)end;h.box(18,n,172,4)end
end)c.rest()c.Face.who(22,136,1.82,{name='patient '..a.who,fem=a.who%2==0,age=22+a.who%52,craftId=11+a.who%9},2)c.cut(0,322,480,26);c.ink(8,322,464,2)local bt=a.seen[#a.seen]local cT=a.name and f(false,'Well, doctor? Tell me straight, I am sitting down.')or bt and K(dm[bt][cQ[bt+1]])or K(dl[dn[a.ill]][a.who%2+1])
if bt and not a.name then c.text(220,132,K(cv[bt]),232,15);c.wrapAt(cT,220,154,238,24,3)else c.wrapAt(cT,220,140,238,25,4)end
local k='';for M,d in ipairs(a.seen)do k=k..(k~=''and', 'or'')..K(bK[d][cQ[d+1]])end
c.oy=I
c.wrap(f(false,'Notes: ')..(k==''and f(false,'nothing yet')or k)..'.',312,444,22,2)
local X=362
if not a.name then
for d,j in ipairs(cv)do local b,aD=8+(d-1)%2*236,X+E((d-1)/2)*60
if ay[d]then c.box(b+6,aD+4,216,46);c.text(b+6,aD+18,f(false,'asked'),216,16,true)else c.btn(b,aD,228,54,K(j),L(function()if ct>0 then a.seen[#a.seen+1]=d else c.err=f(false,'Time to decide.')end end))end
end
c.btn(8,548,300,66,f(false,'Give a diagnosis'),L(function()a.name=1 end))else
for d,w in ipairs(a.o)do local b,aD=8+(d-1)%2*236,X+E((d-1)/2)*60
c.btn(b,aD,d==5 and 464 or 228,54,K(ai.ILL[w][1]),L(function()if w==a.ill then Q(#a.seen<=2 and 3 or#a.seen==3 and 2 or 1,f(false,'Right. A week later the patient came back well with a jar of jam.'))
else Q(0,f(false,'You treated the wrong thing. It was: ')..c.lower(K(ai.ILL[a.ill][1]))..f(false,'. The patient came back in three days, grey and polite.'))end
end))end
c.btn(8,548,300,66,f(false,'Ask some more'),L(function()a.name=nil end))
end
c.btn(314,548,158,66,f(false,'Handbook'),L(function()a.book=1 end))end
end
do
local c=G.V
local E,af,O,H,aj,V=G.math.fl,G.math.min,G.math.max,G.math.round,G.math.clamp,G.math.abs
local f=c.L
local D,bH,b6,ah,ac,R,b9=c.World,c.Hero,c.Scene,c.Transit,c.Odds,c.Rules,c.Week
local B,aL=b6.dice,c.Sky
local function K(o)return f(o[1],o[2])end
local z={cur=nil,film=nil}c.Way=z
local bi={foot={{{false,'A cart has caught up with you. The carter moves over: "Get in, it is dull to be silent alone."'},{{false,'Get in'},{t=-20,e=8,m=5},{false,'He was silent all the way. But not alone.'}},{{false,'Walk on'},{m=2},{false,'The cart went round the bend. An hour later you overtook it.'}}},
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
},}z.EV=bi
z.EV=bi
local function bN(a,b)local p=c.person
local o=a.v and ah.getVehicle(a.v)if b.t then
a.road=(a.road or 0)+b.t
local F=(c.hour or 8)*60+(c.minute or 0)+b.t;F=aj(F,0,23*60+59);c.hour,c.minute=E(F/60),E(F%60)end
p.energy=aj(p.energy+(b.e or 0),0,100);p.health=aj(p.health+(b.h or 0),3,100);p.satiety=aj(p.satiety+(b.s or 0),0,100)
p.stress=aj((p.stress or 0)+(b.st or 0),0,100);p.mood=aj((p.mood or 60)+(b.m or 0),0,100)p.cash=O(0,p.cash+(b.c or 0));p.rations=O(0,(p.rations or 0)+(b.r or 0))local k=''if b.rob then local q=af(p.cash,E(p.cash*b.rob/100)+1);p.cash=p.cash-q;if q>0 then k=' '..f(false,'Lost ')..c.dollars(q)..'.'end end
if o and b.k then o.cond=O(0,o.cond+b.k)end
if b.hurt and c.Body then k=k..' '..(c.Body.hurt(p,({'ribs','leg','arm','cut'})[B(4)],f(false,'An accident on the road.'))or'')end
return k
end
local function d1(b,a)local k={}local function s(o,dQ,dy)if o and o~=0 then k[#k+1]=f(dQ,dy)..' '..(o>0 and'+'or'')..o end end
s(b.t,'минут','minutes');s(b.e,'бодрость','energy');s(b.h,'здоровье','health');s(b.s,'сытость','food');s(b.c,'$','$');s(b.r,'пайки','rations');s(b.k,'состояние машины','vehicle')return k[1]and' ('..table.concat(k,', ')..')'or''end
function z.locked()return z.cur~=nil end
function z.start(F,bn)local p=c.person
if not p or z.cur or bn==c.hero then return false end
local o=F=='ride'and ah.getVehicle(ah.activeVid)or nil
if F=='ride'and(not o or o.hex~=c.hero or o.cond<=0)then return false,f(false,'No working vehicle here')end
if o and c.Maim and c.Maim.noWheel(p)then return false,c.Maim.noWheel(p)end
if not D.routeSteps(bn)then return false,f(false,'No route')end
return G.tx(function()local Y,bm={},bn
while bm and bm~=c.hero do table.insert(Y,1,bm);bm=D.routeParent(bm)end
table.insert(Y,1,c.hero)local a={m=F,v=o and o.id or nil,path=Y,i=1,to=bn,q=0,sp=1,road=0,sky=aL.make(Y)}z.cur=a
local l,m=D.S(c.hero),D.S(bn)if o and o.kind~='boat'and l and m and l~=m and not D.Cities()[m].ghost and#Y>=4 then
local ab=0;for d=1,#Y-1 do a.i=d;ab=ab+(c.hero and z.plan(a,1))end;a.i=1
a.ask={pay=O(2,H((c.Civic.meanWeeklyWage(D.Cities()[l])or 20)*0.012*#Y)+B(2)),t=H(ab*1.04+10),k=B(5)}end
c.screen='way';return true
end)end
local function bg(a,w)if not a.sky then a.sky=aL.make(a.path)end;return a.sky[w or a.i+1]or 1 end
local function aK(a)return a.v and ah.getVehicle(a.v)or nil end
function z.plan(a,d)local p,aq=c.person,a.path[a.i+1]if a.m=='foot'then
local cI=c.cost(c.hero,aq,c.boat)or 8
local s=bg(a)local j,az=bH.stepEnergy(p,cI),O(10,cI*12)*aL.SLOW[s]
if s==4 then j=O(1,H(j*1.25))end
if d==2 then return H(az*0.7),O(1,H(j*1.5)),3+(D.T(aq)==3 and 4 or 0)+aL.ADD[s]end
return H(az),j,s==5 and 3 or 0
end
local o=aK(a);local aM=ah.roadClass(aq)local dF=ah.hexHours(o,aM>=2)
local j=O(1,E(bH.stepEnergy(p,4)*(o.kind=='car'and 0.35 or 0.6)))local aQ=o.kind=='car'and(aM==0 and ah.spec(o)[9]or 2)or o.kind=='cart'and 2 or 1
local s=bg(a);aQ=aQ+aL.ADD[s]*0.5
return H(dF*60*({1,0.75,1.3})[d]*aL.SLOW[s]),d==2 and j+1 or j,H(aQ*({1,0.8+aL.FAST[s],0.4})[d]+(o.cond<4 and 4 or 0)),o.kind=='car'and(d==2 and 2 or 1)or 0
end
function z.town(a)local k=D.S(c.hero);local r=k and D.Cities()[k];return r and not r.ghost and k or nil end
local cB={{false,'a jar with something alive'},{false,'a letter with three seals'},{false,'a cake that must not be tilted'},{false,'spectacles for somebody\'s granny'},{false,'a violin without a case'}}
local function Q(a,aR)z.cur=nil
if a.job and c.hero==a.to then
local cm=H(a.road-a.job.t);local q=cm<=0 and a.job.pay or cm<=60 and E(a.job.pay/2)or 0
c.person.cash=c.person.cash+q
local k=q==0 and f(false,'The parcel was so late that nobody waited for it. No pay.')or cm>0 and f(false,'The parcel was late. They paid half: ')..c.dollars(q)..'.'or f(false,'The parcel came on time: ')..c.dollars(q)..'.'
aR=(aR and aR..' 'or'')..k;c.log(f(false,'A parcel'),K(cB[a.job.k])..'. '..k)end
c.sel,c.center=c.hero,c.hero
ah.syncHere();D.updateRoutes()local k=D.S(c.hero)if k then c.Know.onArrive(k);c.Store.swapActiveTown(k);c.screen='place'else c.screen='map'end
if c.Story then c.Story.check()end
if aR then c.err=aR end
if c.Story and c.Story.pending then c.screen='story'end
end
function z.stop()local a=z.cur;if not a then return false end;return G.tx(function()Q(a,a.msg);return true end)end
local function cJ(p)if not p.alive and(p.deathCause==nil or p.deathCause=='exhaustion')then p.deathCause='road'end;if not p.alive then z.cur=nil end;return not p.alive end
function z.limit(a)return(a.m=='ride'and aK(a)and aK(a).kind=='car'and 24 or 22)*60 end
function z.go(d)local a,p=z.cur,c.person
if not a or a.ev then return false end
if a.broken then c.err=f(false,'First mend the vehicle.');return false end
local o=aK(a);local aq=a.path[a.i+1]if a.m=='ride'then
if not o or o.cond<=0 then return z.stop()end
if o.kind=='car'and(o.fuel or 0)<=0 then c.err=f(false,'The tank is empty. Leave the car here and walk on, it will wait.');return false end
if o.kind=='boat'and not ah.shore(aq)then return G.tx(function()Q(a,f(false,'On foot from here: the boat stays by the water.'));return true end)end
end
local az,j,aQ,dz=z.plan(a,d)local ba=(c.hour or 8)*60+(c.minute or 0)
if ba+az>z.limit(a)then c.err=f(false,'It is too late. You need a place for the night.');return false end
if p.energy-j<G.cfg.energyStop then c.err=f(false,'No strength left. Rest or stay for the night.');return false end
return G.tx(function()a.msg,a.sp,a.ask=nil,d,nil;a.road=(a.road or 0)+az
ba=ba+az;c.hour,c.minute=E(ba/60),E(ba%60)p.energy=O(0,p.energy-j)c.hero=aq;a.i=a.i+1
if o then o.hex=aq;if o.kind=='car'then o.fuel=O(0,o.fuel-dz)end end
c.Items.onHexEnter(aq);if o then ah.activeVid=o.id end;ah.syncHere()if aQ>0 and B(100)<=aQ then
if o and o.kind=='car'and o.cond>2 and c.Fix and a.i<#a.path and B(100)<=60 then c.Fix.breakdown(a)elseif o then o.cond=O(0,o.cond-2);a.msg=o.kind=='car'and f(false,'Something crunched and went its own way.')or f(false,'The axle creaked and sagged.')
if o.cond==0 then a.msg=f(false,'It goes no further. You have arrived, but not there.')elseif d==2 and B(100)<=12 then a.msg=a.msg..bN(a,{h=-6,hurt=1})end
else p.health=O(3,p.health-3);a.msg=f(false,'Haste, a stone, a knee. The stone is fine.')end
end
if a.i>=#a.path then Q(a,a.msg);return true end
local k=z.town(a)if k and k~=a.seen then a.seen=k;a.msg=(a.msg and a.msg..' 'or'')..f(false,'You have entered the town of ')..D.title(D.Cities()[k])..'.'end
a.q=a.q+1
local dJ=ba>=20*60 and 8 or 0
if not c.noEvents and not a.broken and not k and B(100)<=a.q*9+dJ then
local ak=bi[a.m=='foot'and'foot'or'wheels'];local q=B(#ak);if q==a.last then q=q%#ak+1 end
a.ev,a.last,a.q=q,q,0
end
return true
end)end
function z.answer(d)local a=z.cur;local j=a and a.ev and bi[a.m=='foot'and'foot'or'wheels'][a.ev]
if not j then return false end
local I=j[d+1]if(I[2].c or 0)<0 and c.person.cash<-I[2].c then c.err=f(false,'You do not have that much.');return false end
if(I[2].r or 0)<0 and(c.person.rations or 0)<1 then c.err=f(false,'You have no rations.');return false end
return G.tx(function()local aM=not I[4]or B(100)<=aj(I[4][2]+(ac.s(I[4][1])-5)*6,8,95)local b=aM and I[2]or I[5]a.ev=nil;a.msg=K(aM and I[3]or I[6])..bN(a,b)..d1(b,a)if b.fix and c.Fix and a.m=='ride'and aK(a)and aK(a).kind=='car'then c.Fix.breakdown(a,b.fix)end
cJ(c.person);return true
end)end
function z.rest()local a,p=z.cur,c.person
if not a or a.ev then return false end
if(c.hour or 8)>=21 then c.err=f(false,'Too late for a rest, time to sleep.');return false end
if p.energy>=96 and p.satiety>60 then c.err=f(false,'You are fresh and fed.');return false end
return G.tx(function()local cb=p.satiety<70 and(p.rations or 0)>0
if cb then p.rations=p.rations-1 end
bN(a,{t=60,e=9,s=cb and 40 or 0,st=-3})a.msg=cb and f(false,'A fire, a ration and an hour of quiet.')or f(false,'An hour on the grass. A cloud looked like your boss.');return true
end)end
local function dV(a)if z.town(a)then return nil,c.Trip and''or''end
if a.m=='ride'and aK(a)and aK(a).kind=='car'then return'ride'end
return c.person.tent and'tent'or'open'end
function z.night()local a,p=z.cur,c.person
if not a or a.ev then return false end
return G.tx(function()local cS=b9.newLedger(p)if(p.rations or 0)>0 and p.satiety<60 then p.rations=p.rations-1;p.satiety=aj(p.satiety+40,0,100)end
local a9=dV(a)c.pause(4)b9.passNight(cS,a9)if cJ(p)then c.screen='bio_end';return true end
c.hour,c.minute=8,0
a.q=af(a.q+2,6)a.msg=a9=='open'and f(false,'A night under the sky. The stars were good, the ground was not.')or a9=='tent'and f(false,'A night in the tent. Somebody walked around it and sighed.')or a9=='ride'and f(false,'A night on the back seat. You now have its shape.')or f(false,'A night under a roof.')
if(p.illness or 0)>=2 then a.msg=f(false,'You have fallen ill on the road. Find a doctor in the next town.')end
if(c.Biz and c.Biz.pendingEvent)or(c.Social and c.Social.pendingReq)or c.Scene.q[1]or(c.Events and c.Events.pending)or(c.Story and c.Story.pending)then b9.afterTurn(cS,false)end
return true
end)end
function z.fuel()local a=z.cur;local o=a and aK(a)if not o then return false end
if o.kind=='car'and o.fuel<ah.tank(o)then
if not z.town(a)then c.err=f(false,'Petrol is sold only in towns.');return false end
elseif o.cond>=9 then c.err=f(false,'Everything is in order.');return false
elseif not z.town(a)and not c.Items.hasItem(9)then c.err=f(false,'On the road you mend with your own parts, and you have none.');return false end
local ar,F=ah.refuelOrRepair(o);if not ar then c.err=F else a.msg=f(false,'Done, you can go.')end
return ar
end
function z.onward()local a=z.cur
if not a then return false end
local dT=a.seen
for M=1,90 do
if not z.go(a.sp or 1)then break end
if z.cur~=a or a.broken or a.ev or a.msg or a.seen~=dT or bg(a)~=bg(a,a.i)then break end
c.pause(3)end
return true
end
local function dN(l,m)
local i,be,d={},{},1
local ck={};for M,a in ipairs(D.Cities()[m].cells)do ck[a]=true end;if D.Cities()[m].stop then ck[D.Cities()[m].stop]=true end
for M,a in ipairs(D.Cities()[l].cells)do i[#i+1]=a;be[a]=0 end
local aJ=D.Cities()[l].stop;if aJ and not be[aJ]then i[#i+1]=aJ;be[aJ]=0 end
while i[d]do
local w=i[d];d=d+1
if ck[w]then local aa={};while w~=0 do table.insert(aa,1,w);w=be[w]end;return aa end
for y=1,6 do local br=D.near(w,y);if br and not be[br]and D.railed(w,br)then be[br]=w;i[#i+1]=br end end
end
end
local function dX(l,m)local aY,a_=D.xy(l);local bC,bD=D.xy(m);local y=O(V(aY-bC),V(a_-bD));local p={}
for d=0,y do p[d+1]=1+H(aY+(bC-aY)*d/y)+H(a_+(bD-a_)*d/y)*c.cols end
return p
end
local dk={rail='train',air='plane',bus='bus',lift='lorry'}function z.roll(aA,aH,bf,d0)z.film=nil
if not c.canFilm or not c.person.alive or aH==bf then return end
local l,m=D.S(aH),D.S(bf);local Y
if aA=='rail'or aA==nil then Y=l and m and dN(l,m)end
if not Y and aA~='air'then local r=m or-1;Y=D.roadPath(aH,function(w)return w==bf or D.S(w)==r end);if Y and aA==nil then aA='bus'end end
if aA=='air'or not Y then Y=dX(aH,bf);if aA~='air'then aA=aA or'bus'end end
if#Y<3 then return end
local t={m=aA or'rail',path=Y,at=1,step=aA=='air'and 2 or 1,from=l,to=m,err=c.err,t0=d0,t1=c.elapsed*24+(c.hour or 8),n=0}if#Y>40*t.step then t.step=math.ceil(#Y/40)end
t.ev=c.screen=='scene'and c.Scene.q[1]~=nil
z.film=t;c.err=nil
end
function z.tick()local t=z.film
if not t then return false end
t.wait=nil
local cN=E(#t.path/2)if t.ev and t.at+t.step>cN then t.ev=nil;t.at=O(1,cN);c.screen='scene';return true end
t.at=t.at+t.step
if t.at>=#t.path then return z.land()end
return true
end
function z.land()
local t=z.film;if not t then return false end
z.film=nil;c.err=t.err
local k=t.back or(D.S(c.hero)and'place'or'map')c.screen=t.ev and'scene'or k~='way'and k or D.S(c.hero)and'place'or'map'return true
end
function z.force(k)local t=z.film
if t then
if k=='way'then return nil end
if k=='scene'and not t.ev and c.Scene.q[1]then return nil end
if k~='scene'then t.back=k end
return'way'end
if z.cur and k~='way'and not(k=='hands'and z.cur.broken)then return'way'end
end
local function a4(t)if t.wait then return end
t.wait=true
local ar,v=pcall(function()return ctx:after(t.m=='air'and 500 or 420,function()
if z.film~=t or not t.wait or c.task then t.wait=nil;return end
c.run(function()return c.ready(c.act(z.tick))end,false)end)end)t.hand=not ar or v==false
end
local function c8(Y,T,bv,bY,bf,c9)local aB=c.oy;c.oy=0
local aP=D.travel(Y,T,bv);local b,e=aP(Y[T])
if bv then local x,o=aP(bf or Y[#Y]);local y=O(1,((x-b)^2+(o-e)^2)^0.5)for d=34,af(y,420),22 do local l,m=b+(x-b)*d/y,e+(o-e)*d/y;local j,t=l+(x-b)*12/y,m+(o-e)*12/y;if l>2 and l<478 and j>2 and j<478 and m>90 and m<425 then for i=-1,1 do c.line(l,m+i,j,t+i)end end end end
if c9 then aL.paint(c9,86,428)end
local bA=bY=='hero'local s,g=bA and 23 or 30,bA and 27 or 18
c.cut(b-s,e-g-2,s*2,g*2);c.box(b-s,e-g-2,s*2,g*2);c.box(b-s+1,e-g-1,s*2-2,g*2-2);c.pic(bY,b,e-2)c.cut(0,0,480,84);c.cut(0,428,480,372);c.ink(0,428,480,3)
c.oy=aB
end
local function bS(b,e,dH,o,F)c.text(b,e,dH,130,15);c.box(b+120,e+2,98,12);local q=E(94*aj(o,0,F)/F);if q>0 then c.ink(b+122,e+4,q,8)end
end
R.add('way',{false,'The road'},{false,'Get there on foot or in your vehicle. Every move is one square of the map.'},
{false,'Choose a pace, calm or fast. Faster takes more strength, fuel and risk. "Rest" gives strength back in an hour, "Night" takes you to the morning. The weather is seen ahead: snow and ice are slower and more dangerous. In a town on the way you may refuel, mend or stay. "Go on" keeps the pace until a decision is needed.'},
{false,'On the road you meet people, beasts and weather. How it ends depends on your traits.'})local function dw(t)local bv=t.m=='air'local T=af(t.at,#t.path)c8(t.path,T,bv,dk[t.m]or'bus')
local cs=(T-1)/O(1,#t.path-1)local g=E(t.t0+(t.t1-t.t0)*cs)%24
c.header((t.from and D.title(D.Cities()[t.from])or f(false,'The road'))..' - '..(t.to and D.title(D.Cities()[t.to])or''),f(false,'on the way, about ')..(g<10 and'0'or'')..g..':00')
c.box(16,440,448,18);c.ink(19,443,E(442*cs),12)local cC=bv and{{false,'Below lie fields like a quilt sewn by different people.'},{false,'You went round a cloud. It took offence.'},{false,'The stewardess hands out sweets and calm.'}}
or{{false,'Poles walk past the window, all of them the other way.'},{false,'Your neighbour lays out food as if for a week.'},{false,'At a crossing somebody waves to everyone at once.'},{false,'The road turned and the sun changed seats.'}}
c.wrap(K(cC[E(cs*#cC*0.999)+1]),474,444,26,3)if t.hand then c.btn(8,600,464,70,f(false,'Further'),z.tick)end
c.btn(8,680,464,66,f(false,'Arrive at once'),z.land)if not c.dry and not c.hostFilm and not t.hand then a4(t)elseif c.hostFilm then t.wait=true end
end
local function ch()if z.film then return dw(z.film)end
local a,p=z.cur,c.person
if not a then c.screen=D.S(c.hero)and'place'or'map';return end
if not a.ev and R.gate('way')then return end
local o=aK(a)if a.m=='ride'and not o then a.m,a.v='foot',nil end
c8(a.path,a.i,false,a.m=='foot'and'hero'or o.kind=='car'and'call'or'lorry',nil,bg(a))c.header((a.m=='foot'and f(false,'On foot: ')or ah.name(o)..': ')..D.shortPlace(a.to),f(false,'squares left ')..#a.path-a.i..' · '..(#a.path-a.i)*10 ..f(false,' km'))
bS(16,418,f(false,'Energy'),p.energy,100);bS(246,418,f(false,'Food'),p.satiety,100)if o and o.kind=='car'then bS(16,440,f(false,'Fuel'),o.fuel,ah.tank(o))else c.text(16,440,f(false,'Rations: ')..(p.rations or 0),220,15)end
if o then bS(246,440,f(false,'Condition'),o.cond,10)else c.text(246,440,p.tent and f(false,'You have a tent')or f(false,'No tent'),220,15)end
c.line(14,462,466,462)local e=468
if a.ev then
local j=bi[a.m=='foot'and'foot'or'wheels'][a.ev]
c.wrap(K(j[1]),e,444,26,5)for d=1,2 do c.btn(8,630+(d-1)*66,464,60,K(j[d+1][1]),function()z.answer(d)end)end
return
end
R.mark('way',440,470)if a.msg then e=c.wrap(a.msg,e,414,20,3)+2 end
if a.broken and c.Fix then return c.Fix.panel(a,e,'way')end
if a.job then local q=H(a.job.t-(a.road or 0));c.text(16,e,q>=0 and f(false,'Parcel: you have ')..(q>=60 and E(q/60)..f(false,' h ')or'')..q%60 ..f(false,' min left')or f(false,'The parcel is late, minutes: ')..-q,414,18);e=e+22 end
local aq=a.path[a.i+1]local l={}if D.W(aq)then l[#l+1]=f(false,'water')elseif D.T(aq)==3 then l[#l+1]=f(false,'hills')end
if D.B(aq)==1 then l[#l+1]=f(false,'forest')end
if ah.roadClass(aq)>0 then l[#l+1]=f(false,'a road')else l[#l+1]=f(false,'no road')end
local k=D.S(aq);if k and not D.Cities()[k].ghost then l[#l+1]=D.title(D.Cities()[k])end
if e<534 then c.text(16,e,f(false,'Weather: ')..aL.ahead(a.sky,a.i+1)..'.',414,18);e=e+22 end
if e<534 then c.text(16,e,f(false,'Ahead: ')..table.concat(l,', ')..'.',414,18)end
local U=a.m=='foot'and{{false,'Walk'},{false,'Fast'}}or{{false,'Steady'},{false,'Fast'},{false,'Slow'}}local c_=a.m=='foot'and{1,2}or{3,1,2}local s=#c_==2 and 230 or 152
for q,d in ipairs(c_)do
local b=8+(q-1)*(s+4);local az,j,aQ=z.plan(a,d)
c.card(b,556,s,78,function()z.go(d)end)c.bold(b+4,561,K(U[d]),s-8,20,true)c.text(b+4,587,(az>=60 and E(az/60)..f(false,' h ')or'')..(az%60>0 and az%60 ..f(false,' min')or'')..f(false,', energy ')..j,s-8,15,true)c.text(b+4,608,aQ>0 and f(false,'risk ')..aQ..'%'or f(false,'no risk'),s-8,15,true)
end
local de=o and 113 or 152;local bE={{f(false,'Rest'),z.rest},{f(false,'Night'),z.night}}if o then bE[3]={o.kind=='car'and o.fuel<ah.tank(o)and f(false,'Petrol')or f(false,'Repair'),z.fuel}end
bE[#bE+1]={o and f(false,'Go on')or f(false,'Go on'),z.onward}
for d,m in ipairs(bE)do c.btn(8+(d-1)*(de+4),640,de,52,m[1],m[2])end
local r=z.town(a)if a.ask then
if e<534 then c.text(16,e,f(false,'To take along: ')..K(cB[a.ask.k])..'.',448,17)end
c.btn(244,698,228,50,f(false,'Take the parcel · ')..c.dollars(a.ask.pay),function()G.tx(function()a.job,a.ask=a.ask,nil;return true end)end)
end
c.btn(8,698,a.ask and 232 or 464,50,r and f(false,'Stay in ')..D.title(D.Cities()[r])or a.m=='ride'and f(false,'Leave the vehicle and get off')or f(false,'Leave the way'),z.stop)end
z.wx,z.apply=bg,bN
G.reg('way',{
reset=function()z.cur,z.film=nil,nil end,extra=function()return{c=z.cur}end,setExtra=function(b)z.cur,z.film=b.c,nil end,screens={way=ch},})
end
do
local c=G.V
local E,af,O,H,aj=G.math.fl,G.math.min,G.math.max,G.math.round,G.math.clamp
local f,dP=c.L,c.roll
local D,bH,bj,dj,h,C,ac=c.World,c.Hero,c.House,c.Home,c.Pen,c.Iso,c.Odds
local J,dg=c.Street,c.EduLaw
local aF,B=J.kit,c.Scene.dice
local function K(o)return f(o[1],o[2])end
local function aO()return c.elapsed or 0 end
local bG={{{false,'A cottage on the outskirts'},{4,3},{{2,1},{3},{2,2},{4},{1,1,1}},{'kitchen','living','work','empty'},{'nursery','empty','living'}},
{{false,'A flat above a shop'},{6,5},{{3,2},{3,3},{4},{5},{2,2,1}},{'shop','kitchen','empty','living'},{'living','books','nursery','kitchen'}},{{false,'The doctor\'s house'},{4},{{3,3},{4,2},{4,3},{3,2,1}},{'office','kitchen','living','bath','garage'},{'books','office','nursery','living'}},
{{false,'The factory owner\'s mansion'},{7},{{4,4},{4,3,2},{5,4},{3,3,3},{5,3,1}},{'living','kitchen','garage','bath','gym','office'},{'office','books','living','nursery','gym','bed'}},}J.DWELL=bG
local cy={hall={3,{false,'an umbrella and change in a coat'},{false,'gloves, both for one hand'}},
kitchen={8,{false,'silver spoons, one bent'},{false,'a jar of grain with notes in it'}},living={12,{false,'a mantel clock'},{false,'a portrait in a frame: the frame is good'}},
bed={24,{false,'a box of rings'},{false,'a watch on the night table, next to an ear'}},books={14,{false,'an old atlas with gilt edges'},{false,'money between the pages, at the word "honesty"'}},
office={30,{false,'an envelope under the bills'},{false,'a signet ring and a wad of bonds'}},nursery={3,{false,'a piggy bank. You felt awkward'},{false,'a plush hare with a coin sewn in'}},
work={10,{false,'a set of chisels in velvet'},{false,'a micrometer, dear and exact'}},shop={18,{false,'the takings in a tea tin'},{false,'a box of the best gloves'}},
gym={6,{false,'a cup for the second place'},{false,'signed boxing gloves'}},bath={4,{false,'a bottle of scent, nearly full'},{false,'a silver soap dish'}},
garage={11,{false,'tools and a can of petrol'},{false,'a headlamp in its box, new'}},empty={9,{false,'a box of old letters, coins beneath'},{false,'a painting with its face to the wall'}},
}local function c1(d)return d=='hall'and f(false,'Hall')or dj.roomName(d)end
function J.plan(d,am,q)local y,dR,i=bG[d],611+E(aO()/7)*4+q,0
local function an(F)i=i+1;return dP(am*53+d*7+i,dR,F)end
local b2,ag=y[2][an(#y[2])],y[3][an(#y[3])]
if b2==5 then ag={3+an(2)}end
local v,a7={},{}local function bU(t)local co=t==1 and y[4]or y[5]for M=1,12 do local u=co[an(#co)];if(not a7[u]or u=='empty'and an(3)==1)and not(u=='garage'and c.year<1905)and not(b2==5 and(u=='garage'or u=='bath'or u=='shop'))then a7[u]=true;return u end end
for M,u in ipairs(co)do if not a7[u]and not(u=='garage'and c.year<1905)then a7[u]=true;return u end end
return'empty'end
for t,a in ipairs(ag)do v[t]={};for w=1,a do v[t][w]='empty'end end
local dW=ag[1]>(ag[2]or 0)and 1 or an(2)local cg=dW==1 and 1 or ag[1];v[1][cg]='hall'
local X=#ag==1 and 1 or#ag==2 and 2 or 1+an(2)local a9=X==1 and(cg==1 and ag[1]or 1)or an(ag[X]);v[X][a9]='bed';a7.bed=d<4
local cW=d==2 and b2~=5 and{'shop','kitchen'}or{'kitchen','living'}for t,_ in ipairs(v)do for w,u in ipairs(_)do if u=='empty'then
local F=cW[1];if F and(t==1 or#ag==1)and not a7[F]then v[t][w]=F;a7[F]=true;table.remove(cW,1)else v[t][w]=bU(t)end
end end end
local aJ={}for t=1,#ag-1 do local a=an(ag[t+1]);aJ[t]={a};if ag[t+1]>=3 and d>=3 then aJ[t][2]=(a+1+an(ag[t+1]-2)-1)%ag[t+1]+1;if aJ[t][2]==a then aJ[t][2]=nil end end end
local cu={};if c.year>=1905 and an(3)>1 then cu.power=1 end;if an(2)==1 then cu.garden=1 end
return{tp=b2,r=v,st=aJ,door=cg,up=cu,cond=3+an(3)+d,rentRate=an(90),dog=d>=2 and an(5-d)==1 or nil,n=q}end
local function bQ(v)local q=0;for M,_ in ipairs(v)do q=q+#_ end;return q end
local function at(g,w)for t,_ in ipairs(g.b.r)do if w<=#_ then return t,w end;w=w-#_ end end
local function cq(g,t,a)local q=a;for d=1,t-1 do q=q+#g.b.r[d]end;return q end
function J.near(g,w)local t,a=at(g,w);local aa,_={},g.b.r[t]if a>1 then aa[#aa+1]=w-1 end;if a<#_ then aa[#aa+1]=w+1 end
for M,b in ipairs(g.b.st[t]or{})do if b==a then aa[#aa+1]=cq(g,t+1,a)end end
for M,b in ipairs(g.b.st[t-1]or{})do if b==a then aa[#aa+1]=cq(g,t-1,a)end end
return aa
end
local function dG(g,l,m)for M,d in ipairs(J.near(g,l))do if d==m then return true end end end
function J.onward(l,m,g)g=g or J.get().h
if l==m then return l end
local aH,i={[l]=l},{l}for M,v in ipairs(i)do for M,d in ipairs(J.near(g,v))do if not aH[d]then aH[d]=v;i[#i+1]=d end end end
if not aH[m]then return l end
while aH[m]~=l do m=aH[m]end
return m
end
local function cl(g,w)local t,a=at(g,w);return g.b.r[t][a]end
c.Rules.add('burgle',{false,'A stranger\'s house'},{false,'Go through the rooms, take what is dear and leave by the hall before dawn.'},{false,'Tap a neighbouring room to go there: doors join the rooms and stairs join the floors. A quiet search takes two moves, a quick one takes one but is three times as loud. Keep still and the noise settles. The best things are in the bedroom and the office, and the owner sleeps in the bedroom.'},
{false,'Noise wakes the owner, who walks towards the sound with a lamp. If you meet you must run, hide or fight. From the ground floor you may also leave by a window, but it is heard. At dawn the whole house wakes.'})
function J.scout(d)local am=D.S(c.hero)if not am or d>D.Cities()[am].class+1 then c.err=f(false,'There are no such houses here.');return false end
J.look=d;c.screen='houses';return true
end
function J.burgle(d,q)local am,p,aw=D.S(c.hero),c.person,J.get()
if not am or d>D.Cities()[am].class+1 then c.err=f(false,'There are no such houses here.');return false end
if aw.h and not aw.h.over then c.screen='burgle';return false end
if not aF.can(20,150)then return false end
return G.tx(function()aw=J.get();aw.last=aO();aw.jobs=aw.jobs+1;p.energy=p.energy-20
return c.Hands.gig('lock',{id='burgle',c=am,k=d,n=q or 1,lv=d>=3 and 2 or 1,dark=1,back='street'})end)end
local function dx()local am,d=D.S(c.hero),J.look or 1
local r=am and D.Cities()[am]if not r or r.ghost then c.screen='map';return end
c.header(K(bG[d][1]),f(false,'choose a house · a job of 2.5 h'))
local e=72
for q=1,3 do
local m=J.plan(d,am,q);local b3=c.Market.HOMES[m.tp][4]c.card(8,e,464,162,function()J.burgle(d,q)end)local ag={};for t,_ in ipairs(m.r)do ag[t]=#_ end
bj.facade(30,e+128,ag,b3)c.bold(150,e+12,K(({{false,'Opposite the pharmacy'},{false,'Round the corner'},{false,'At the end of the street'}})[q]),310,21)
c.text(150,e+44,f(false,'rooms ')..bQ(m.r)..f(false,' · floors ')..#m.r..(b3 and''or f(false,' · neighbours')),310,17)local k=m.dog and f(false,'There is a bowl marked "Count" in the yard. A large bowl.')or K(({
m.up.power and{false,'Lights go out early. There is a new grating on the office window.'}or{false,'One candle in the evening. They are saving, or hiding.'},
{false,'The postman says the owner is hard of hearing. He says so to everyone.'},m.up.garden and{false,'The garden is wild, but it reaches the windows.'}or{false,'The door says "Beware of repairs". It has said so for years.'}})[q])
c.wrapAt(k,150,e+72,312,22,3)e=e+169
end
c.text(16,e+4,f(false,'The houses change every week.'),448,17)c.btn(8,614,464,60,f(false,'Change your mind'),c.go('street'))end
function J.enter(d,am,d_,q)return G.tx(function()
local m=J.plan(d,am,q or 1)local g={k=d,c=am,b=m,at=m.door,up=0,noise=0,wake=52-d*5+(d_ or 1)*7,left=8+H(bQ(m.r)*1.75),got=0,n=0,seen={}}for w=1,bQ(m.r)do if cl(g,w)=='bed'and not g.bed then g.bed=w end end
g.own,g.goal=g.bed,g.bed
if m.dog then repeat g.dog=B(bQ(m.r))until g.dog~=g.at and g.dog~=g.bed end
g.note=f(false,'The lock gave way. You are in the hall. A clock ticks and somebody breathes.')J.get().h=g;c.screen='burgle';return true
end)end
local function aW(g,aR)local p=c.person
g.over=true;aF.warm(g.c,aR and 14 or 7);aF.take(p,g.got)if g.got>0 then aF.name(aR and 1 or 3)end
g.case=aF.caught(g.c,f(false,'Burglary'),40+g.got,12+g.k*4,aR and 35 or-12)c.log(f(false,'Night'),f(false,'A stranger\'s house. Taken: ')..c.dollars(g.got)..'.')
end
local function b1(g,aN)g.left,g.n=g.left-1,g.n+1
if aN>0 then g.noise=af(100,g.noise+aN)else g.noise=O(0,g.noise-14)end
if g.up<2 then
if g.noise>=g.wake then g.up=2;g.calm=0;g.goal=g.at;g.say=f(false,'A light came on. The owner is coming to the sound.')
else g.up=g.noise>=g.wake*0.6 and 1 or 0 end
else
if aN>=6 then g.goal=g.at;g.calm=0 end
if g.own~=g.goal then g.own=J.onward(g.own,g.goal,g)else g.calm=(g.calm or 0)+1;if g.calm>=2 then g.goal=g.bed;if g.own==g.bed then g.up=0;g.noise=af(g.noise,12);g.say=f(false,'The owner went back to bed. The springs sighed and all was quiet.')end end end
end
if g.up==2 and g.own==g.at then g.met=true;g.say=f(false,'The door opened and the lamp lit you both.')elseif g.left<=0 then g.met=true;g.own=g.at;g.up=2;g.say=f(false,'It is dawn. The owner came out to make coffee, and here you are.')end
end
local function c0()return H(ac.s(3)*0.8+bH.craftLevel(c.person,24)/16+(ac.has('soft')and 4 or 0))end
local function bl(g)return not g or g.over or g.met end
function J.step(w)local g=J.get().h
if bl(g)or not dG(g,g.at,w)then return false end
return G.tx(function()
local t,n=at(g,g.at),at(g,w)local aN=O(2,9+B(5)-c0()+(t~=n and 4 or 0))g.note,g.say=(t~=n and f(false,'The third stair creaked. You are here: ')or f(false,'You moved to: '))..c.lower(c1(cl(g,w)))..'.',nil;g.at=w
if g.dog==w then
g.dog=nil;local p=c.person
if(p.rations or 0)>0 then p.rations=p.rations-1;g.note=f(false,'Two eyes opened in the dark. Count took your food and turned away.')else aN=aN+22;g.note=f(false,'Two eyes opened in the dark. Count barked. You had no food for him.')end
end
b1(g,aN);return true
end)end
function J.search(bR)local g=J.get().h
if bl(g)then return false end
if g.seen[g.at]then c.err=f(false,'You have searched this room.');return false end
return G.tx(function()local w=g.at;local i=cy[cl(g,w)]or cy.empty;g.seen[w]=true;g.say=nil
local o=O(1,H(i[1]*(0.5+g.k*0.5)*(40+B(80))/100*(bR and 0.8 or 1)))if B(8)==1 then g.note=f(false,'Nothing here, only a floorboard sighed.')else g.got=g.got+o;g.note=f(false,'Found: ')..K(i[1+B(2)])..', '..c.dollars(o)..'.'end
local aN=O(bR and 14 or 4,(bR and 30 or 11)+(w==g.own and 6 or 0)+B(5)-c0())b1(g,aN);if not bR and not g.met then b1(g,1)end
return true
end)end
function J.still()local g=J.get().h;if bl(g)then return false end;return G.tx(function()g.note,g.say=f(false,'You keep still and count someone\'s breaths.'),nil;b1(g,0);return true end)end
function J.out()local g=J.get().h;if bl(g)then return false end
local t=at(g,g.at)if g.at~=g.b.door and t>1 then c.err=f(false,'No way out from here: go down to the ground floor.');return false end
return G.tx(function()
g.say=nil
if g.at==g.b.door then aW(g);g.note=f(false,'You closed the door behind you. Good manners.');return true end
local ar=ac.hit((ac.run(58)))if ar then g.note=f(false,'The frame sighed and a bush took you in like family.')
else c.person.health=O(5,c.person.health-6);g.note=f(false,'Glass, a cactus, a flower bed. In that order. Even the neighbours put on the light.')end
aW(g,not ar);return true
end)end
function J.awake(l)local g,p,aw=J.get().h,c.person,J.get()if not g or g.over or not g.met then return false end
G.tx(function()local v=B(100);g.say=nil
if l==1 then
if v<=ac.run(at(g,g.at)==1 and 72 or 52)then g.note=f(false,'A fence, a garden, somebody\'s washing on your shoulders. Away.');aW(g,B(2)==1)
else g.got=E(g.got/2);p.health=O(5,p.health-12);g.note=f(false,'A bad jump from the window, half of the loot stayed in the flower bed.');aW(g,true)end
elseif l==2 then
if v<=ac.sneak(52)and g.left>0 then
g.met,g.calm,g.goal,g.noise=nil,2,g.bed,O(0,g.noise-30)local q=J.near(g,g.at);g.own=g.at==g.bed and q[B(#q)]or J.onward(g.at,g.bed,g)g.note=f(false,'The owner stood two steps away with a lamp, yawned and went back.')
else g.note=f(false,'Your boots showed under the curtain. The owner politely asked them to come out.');g.got=0;aW(g,true)end
else
aF.warm(g.c,15)if v<=8+g.k*2 then
aw.kills=aw.kills+1;aw.ghost=aO()+10+B(20);aF.name(6);p.stress=aj(p.stress+35,0,100);p.mood=aj((p.mood or 60)-30,0,100);aF.warm(g.c,25)
g.note=f(false,'The lamp fell and went out. The owner lay still. A child began to cry.');aW(g,true)dg.openCase(g.c,f(false,'Murder'),150,60,5);g.case=true
elseif v<=50+aF.nerve(p)+aF.armed()then g.note=f(false,'A short struggle in the dark. You are stronger, the door is nearer.');aW(g,true)
else p.health=O(5,p.health-20);g.got=0;g.note=f(false,'The owner had a gun and steady hands. Only salt, but well aimed.');aW(g,true)end
end
return true
end)end
local bs
local function dM(g)
local bu=g.up==2 and not g.over and g.own
local S=g.k..':'..g.b.n..':'..g.c..':'..g.at..':'..g.own..':'..g.up..(g.over and 1 or 0)..(g.got>0 and 1 or 0)..(g.dog or 0)if bs and bs.k==S then return bs.out end
local cw=bj.BASE
local aa=bj.build(g.b,g.c,function(v,N,au,as)
local function T(w)local t,a=at(g,w);return as+(a-1)*N,cw-(t-1)*au end
local bA=af(56,au-10)if not g.over then
local b,n=T(g.at)h.man(b+N/2-(g.at==g.own and N*0.24 or 0),n-4,bA,{coat=1,hat='cap',arms={16,48,-15,40},hold=g.got>0 and function(P,z)h.ball(P(-18),z(44),7,3)end or nil})
end
local b,n=T(g.own)if bu then h.man(b+N/2+(g.at==g.own and N*0.2 or 4),n-4,bA,{coat=2,legs=2,hat='scarf',fem=true,face=-1,arms={24,62,-14,46},hold=function(P,z)for d=0,7 do local l=d*0.785;h.path({P(26)+math.cos(l)*8,z(60)+math.sin(l)*8,P(26)+math.cos(l)*16,z(60)+math.sin(l)*16})end;h.ball(P(26),z(60),5,2)end})
elseif not g.over then
h.ball(b+17,n-22,4,2)if g.up==1 then for d=0,2 do h.path({b+24+d*8,n-32-d*4,b+28+d*8,n-37-d*4,b+32+d*8,n-32-d*4})end
else for d=0,2 do local l,m=b+26+d*9,n-36-d*8;h.path({l,m,l+6,m,l,m+6,l+6,m+6})end end
end
if g.dog then local x,o=T(g.dog);h.shape({x+N-34,o-4,x+N-34,o-13,x+N-16,o-14,x+N-14,o-21,x+N-6,o-19,x+N-6,o-13,x+N-11,o-11,x+N-11,o-4},1)end
c.pause(3)for t,_ in ipairs(v)do for a=1,#_ do
local l,m=as+(a-1)*N,cw-(t-1)*au
if a<#_ then h.shape({l+N-4,m-42,l+N+4,m-42,l+N+4,m-3,l+N-4,m-3},2)end
for M,i in ipairs(g.b.st[t]or{})do if i==a then
local q=7;local s,r=af(34,N*0.42),au/q;local k=l+N*0.5
h.shape({k+s-12,m-au-2,k+s+8,m-au-2,k+s+8,m-au+3,k+s-12,m-au+3},2)local p={k,m-3};for d=1,q do p[#p+1]=k+(d-1)*s/q;p[#p+1]=m-d*r;p[#p+1]=k+d*s/q;p[#p+1]=m-d*r end
for d=q,1,-1 do p[#p+1]=k+d*s/q;p[#p+1]=m-d*r+r*1.7>m-3 and m-3 or m-d*r+r*1.7 end
h.shape(p,4)
end end
end end
end,function(b,e,N,au,t,a)local w=cq(g,t,a)if not g.over and w~=bu and w~=g.at then h.slope(b+3,e+3,N-6,au-6,8)end
end)bs={k=S,out=aa}return aa
end
local function ch()local aw=J.get();local g=aw.h
if not g then c.screen='street';return end
if not g.b then local d,a=g.k,g.c;J.enter(d,a,1);g=J.get().h end
if c.Rules.gate('burgle')then return end
c.header(f(false,'A stranger\'s house'),K(bG[g.k][1])..(g.over and''or f(false,' · moves until dawn ')..g.left))local aa=dM(g)
if c.dry then return end
local v,M,N,au,as=bj.layout(g.b)local aB=c.oy;c.oy=0
C.show(aa)if not bl(g)then for M,w in ipairs(J.near(g,g.at))do
local t,a=at(g,w);local b,e,k=as+(a-1)*N,bj.BASE-t*au,c1(v[t][a])local q=g.seen[w]and 13 or 15
c.cut(b+4,e+4,N-7,20);c.box(b+4,e+4,N-7,20);c.text(b+5,e+6,k,N-9,q,true)
c.hit(b,e,N,au,function()J.step(w)end,k)end end
c.oy=aB
c.bar(408,g.up==2 and f(false,'Owner is up')or g.up==1 and f(false,'He stirs')or f(false,'Noise'),af(100,H(g.noise/g.wake*100)),100)c.bold(16,438,f(false,'In the bag: ')..c.dollars(g.got),400,20)
if not g.over then c.Rules.mark('burgle',440,438)end
local e=c.wrap((g.say and g.say..' 'or'')..g.note,468,444,22,3)+4
if g.over then
c.wrap(g.case and f(false,'You were recognised. Court in three days.')or f(false,'In the morning the paper will say "persons unknown". That is you.'),e,444,22)
c.btn(8,610,464,68,f(false,'Into the night'),function()G.tx(function()J.get().h=nil end);c.screen='street'end)elseif g.met then
for d,y in ipairs({{false,'Run'},{false,'Hide'},{false,'Fight'}})do c.btn(8+(d-1)*156,556,152,72,K(y),function()J.awake(d)end)end
else
local ay=g.seen[g.at]c.btn(8,546,228,60,ay and f(false,'Searched')or f(false,'Search quietly'),function()J.search()end)c.btn(244,546,228,60,ay and f(false,'Searched')or f(false,'Search quickly'),function()J.search(true)end)
c.btn(8,614,228,60,f(false,'Keep still'),J.still)c.btn(244,614,228,60,g.at==g.b.door and f(false,'Leave with the loot')or at(g,g.at)==1 and f(false,'Out of the window')or f(false,'Way out: the hall'),J.out)
end
end
G.reg('night',{reset=function()bs,J.look=nil,nil end,screens={burgle=ch,houses=dx}})
end
