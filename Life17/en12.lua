local K=L17
do
local c=K.V
local D,ak,O,H,ah,R=K.math.fl,K.math.min,K.math.max,K.math.round,K.math.clamp,K.math.abs
local h=c.L
local F,bJ,bn,aj,ab,f,C,N=c.World,c.Scene,c.Jobs,c.Odds,c.Hands,c.Pen,c.Iso,c.Rules
local x,I,J,A=ab.G,ab.act,ab.finish,bJ.dice
local function L(m)return h(m[1],m[2])end
local ae,af,at=math.sin,math.cos,math.pi
x.cut={name={false,'An operation'},at={438,412}}N.add('cut',x.cut.name,{false,'Lead the patient through five steps: cut, open, remove the cause, sew, sew.'},
{false,'The big button does the next step. After a step vessels open: the more drops beside one, the more blood is lost each move. Tap a vessel to put a clamp on. Tap again to tie it, and the clamp is free. There are only two clamps.'},
{false,'No strength left: the patient gives in. No sleep left: they wake and weaken twice as fast. The more strength is left, the better.'})
local b3={{false,'the appendix'},{false,'the splinter'},{false,'the ulcer'},{false,'the stone'},{false,'the hernia'}}local cT={{false,'Cut the skin'},{false,'Open the muscle'},{false,'Remove '},{false,'Sew the muscle'},{false,'Sew the skin'}}
local aT={{-118,-44},{-44,-72},{44,-74},{118,-46},{-92,54},{0,76},{92,56}}function x.cut.new(a,_)a.lv,a.case,a.blood,a.st,a.v,a.drip,a.ether,a.sleep,a.lost=_,A(#b3),100,0,{},2,2,17+_,0
for d=1,#aT do a.v[d]=0 end
a.s={}end
local function bQ(a)local r=2;for d=1,#aT do if a.v[d]==2 then r=r-1 end end;return r end
x.cut.clamps=bQ
local function co(a)local r=0;for d=1,#aT do if a.v[d]==1 then r=r+a.s[d]*2 end end;return r+(a.sleep<=0 and 8 or 0)end
local function bz(a)local r=co(a);a.blood=a.blood-r;a.lost=a.lost+r
if a.sleep>0 then a.sleep=a.sleep-1;if a.sleep==0 then a.msg=h(false,'The patient opened their eyes and asked how much longer.')end end
if a.blood>0 then return end
a.blood=0
if A(10)<=4 then if c.Politics then c.Politics.addFame(F.S(c.hero)or 1,-3)end;J(0,h(false,'The heart stopped. For a long time you sat in the corridor beside the patient\'s coat.'))
else J(0,h(false,'You had to close the wound and call the senior. The patient lived; so did you, but not at once.'))end
end
function x.cut.step(a)if a.st>=3 then for d=1,#aT do if a.v[d]==1 or a.v[d]==2 then c.err=h(false,'You cannot sew yet: first tie every vessel.');return end end end
a.st=a.st+1
if a.st==5 then J(a.blood>=70 and 3 or a.blood>=40 and 2 or 1,h(false,'The last stitch. The patient woke and asked for soup. No soup yet.'));return end
a.msg=nil
local r=({1,2,1,0})[a.st]+(a.st<4 and A(4)<a.lv and 1 or 0)
for Q=1,r do local a7={};for d=1,#aT do if a.v[d]==0 then a7[#a7+1]=d end end
if#a7>0 then local d=a7[A(#a7)];a.v[d]=1;a.s[d]=A(3)end end
bz(a)end
function x.cut.tap(a,d)if a.v[d]==1 then
if bQ(a)==0 then c.err=h(false,'Both clamps are in use. Tie a vessel and one is free.');return end
a.v[d]=2;a.msg=h(false,'The clamp holds.')else a.v[d]=3;a.msg=h(false,'Tied.')end
bz(a)end
local function dc(a)local b,e=240,284;local j=a.st
local k,n=({[0]=0,122,140,140,122})[j],({[0]=0,26,62,62,24})[j]local function bX(o,g)local p={};for d=0,11 do local i=d/12*2*at;p[#p+1]=b+o*af(i);p[#p+1]=e+g*ae(i)*(R(af(i))>0.8 and 0.7 or 1)end;return f.soft(p,1)end
if j==2 or j==3 then
for i=-1,1,2 do for g=-1,1,2 do local aF=b+g*62
f.shape({aF-5,e+i*44,aF+5,e+i*44,aF+5,e+i*112,aF-5,e+i*112},2);f.shape({aF-15,e+i*112,aF+15,e+i*112,aF+15,e+i*119,aF-15,e+i*119},1)end end
if j==2 then
local d=a.case
if d==1 then f.shape({b-8,e+4,b+14,e-4,b+40,e+4,b+56,e+20,b+48,e+28,b+30,e+14,b+8,e+10,b-4,e+14},3,2)
elseif d==2 then f.shape({b-20,e+18,b-2,e-24,b+8,e-8,b+26,e-18,b+12,e+22},4)elseif d==3 then for g=0,4 do f.ball(b+af(g*1.26)*13,e+ae(g*1.26)*9,2)end;f.ball(b,e,24,2,17)elseif d==4 then f.ball(b+4,e+2,17,3);else f.shape({b-26,e+6,b-14,e-18,b+12,e-20,b+28,e-2,b+18,e+18,b-10,e+20},3,2)end
end
for g=-2,2 do local S=b+g*44;f.shape({S-30,e+26,S-26,e+2,S,e-10+g%2*8,S+26,e+4,S+30,e+28,S,e+38},3,2)end
for g=-1,1 do local S=b+g*50;f.shape({S-32,e-8,S-24,e-34,S+4,e-42,S+30,e-30,S+32,e-6,S,e+2},3,2)end
end
if j>0 then
if j==4 then for d=-4,4 do local S=b+d*24;f.path({S-5,e-13,S+5,e+13});f.path({S+5,e-13,S-5,e+13})end;f.path({b-110,e,b-40,e+2,b+40,e-2,b+110,e})end
f.shape(bX(k,n),j==1 and 4 or j==4 and 2 or 1)f.shape(bX(k+7,n+7),2);f.shape(bX(k+16,n+15),4)else for d=0,11 do local t=b-118+d*21;f.path({t,e+ae(d*0.6)*2,t+11,e+ae(d*0.6+0.3)*2})end end
for i=-1,1,2 do f.path({b+i*30,e-104,b+i*80,e-98,b+i*128,e-80,b+i*164,e-50});f.path({b+i*150,e+70,b+i*176,e+40,b+i*186,e+8})end
f.shape(f.oval(b,e,208,122,26),2)for d=0,43 do local i=d/44*2*at;local v=1.06+d%3*0.07;f.path({b+af(i)*212,e+ae(i)*126,b+af(i+0.04)*212*v,e+ae(i+0.04)*126*(v+0.03)})end
f.mark(f.oval(b,e,216,129,26))C.hatch(8,152,472,152,472,418,8,418,12);f.box(8,152,463,266)
end
function x.cut.draw(a,e)c.bar(e-4,h(false,'Strength'),a.blood,100);c.bar(e+26,h(false,'Sleeps, moves'),a.sleep,20)local E=c.oy
f.show('cut'..a.st..a.case,8,152,471,418,function()dc(a)end)c.oy=0
for d,j in ipairs(aT)do if a.v[d]>0 then
local b,s=240+j[1],284+j[2]for g=-20,20,2 do local q=H((1-(g/22)^2)^0.5*27);c.cut(b-q,s+g,q*2,2)end
for g=0,4 do c.g:polyline({b-25,s-7+g,b-8,s-3+g,b+6,s-1+g,b+25,s+5+g})end
for g=0,2 do c.g:polyline({b-4,s-2+g,b+4,s-11+g,b+12,s-15+g});c.g:polyline({b+4,s+2+g,b-3,s+10+g,b-10,s+13+g})end
if a.v[d]==1 then
for g=0,1 do local o={};for i=0,24 do o[#o+1]=H(b+af(i*at/12)*(29+g));o[#o+1]=H(s+ae(i*at/12)*(22+g))end;c.g:polyline(o)end
for g=1,a.s[d]do local k=b+(g-(a.s[d]+1)/2)*15;c.cut(k-7,s+23,14,20);for v=0,7 do local q=v<5 and 2+v*2 or 14-v;c.ink(k-D(q/2),s+25+v*2,q,2)end end
elseif a.v[d]==2 then
for g=0,2 do c.line(b-12+g,s-26,b+5+g,s+10);c.line(b+12+g,s-26,b-5+g,s+10)end
for i=-1,1,2 do local o={};for v=0,8 do o[#o+1]=H(b+i*15+af(v*0.7854)*7);o[#o+1]=H(s-32+ae(v*0.7854)*7)end;c.g:polyline(o)end
else for g=-2,2 do c.line(b+g*2-2,s-9,b+g*2+2,s+9)end end
if a.v[d]<3 then c.hit(b-34,s-30,68,62,I(function()x.cut.tap(a,d)end),'vessel '..d)end
end end
c.oy=E
e=408
local r=co(a)c.wrap((a.msg and a.msg..' 'or'')..(r>0 and h(false,'Lost each move: ')..r..'. 'or'')..h(false,'Free clamps: ')..bQ(a)..'.',e,412,22,2)
local j=cT[a.st+1]c.btn(8,462,464,66,a.st+1 ..h(false,' of 5. ')..L(j)..(a.st==2 and L(b3[a.case])or''),I(function()x.cut.step(a)end))c.btn(8,536,228,60,h(false,'Drip · ')..a.drip,I(function()if a.drip>0 then a.drip=a.drip-1;a.blood=ak(100,a.blood+20);a.msg=h(false,'The cheeks grew pink.');bz(a)else c.err=h(false,'No drips left.')end end))
c.btn(244,536,228,60,h(false,'Ether · ')..a.ether,I(function()if a.ether>0 then a.ether=a.ether-1;a.sleep=ak(20,a.sleep+5);a.blood=a.blood-4;a.msg=h(false,'Even breath, a fainter pulse.');bz(a)else c.err=h(false,'The ether has run out.')end end))
c.text(16,604,h(false,'Drip: strength +20. Ether: sleep +5 moves, strength -4.'),448,17)end
x.tune={name={false,'A melody'},at={440,67}}N.add('tune',x.tune.name,{false,'Repeat the melody. It grows: three notes at first, then the same ones and one more.'},
{false,'Numbered balls stand right above the keys: 1 is pressed first, 2 second. Remember and play. You may look again.'},
{false,'The fourth mistake ends the concert. No mistakes and no second looks make it brilliant.'})local bp={{false,'Do'},{false,'Re'},{false,'Mi'},{false,'Fa'},{false,'Sol'}}
function x.tune.new(a,_)a.q,a.n,a.last,a.bad,a.peek,a.put,a.look={},3,({5,6,7})[_],0,0,{},1
local d=A(5);for z=1,a.last do a.q[z]=d;local j=A(4)==1 and 2 or 1;d=d+(A(2)==1 and j or-j);if d<1 then d=1+j elseif d>5 then d=5-j end end
end
local function dd()
for i=-1,1,2 do local b=240+i*222
f.shape({b-3,128,b,118,b+3,128,b,133},1,1);f.solid(b-3,135,6,20);f.shape({b-9,151,b+9,151,b+5,158,b-5,158},3);f.path({b,158,b,168,b-i*6,172})end
for d=0,4 do local b=54+d*93;f.path({b,136,b,356})end
f.box(22,130,436,228);f.box(17,126,446,237)
f.lines(8,120,464,6,2);f.box(8,116,464,11)f.lines(8,364,464,12,2);f.box(8,363,464,14)end
function x.tune.draw(a,e)c.text(16,e-4,h(false,'Notes: ')..a.n..h(false,' of ')..a.last..h(false,' · mistakes ')..a.bad..h(false,' of 3'),400,19)
f.show('piano',8,114,471,380,dd)local E=c.oy;c.oy=0
local ac=a.look and a.q or a.put;local r=a.look and a.n or#a.put
local ay,bd
for d=1,r do
local b,s=54+(ac[d]-1)*93,152+D((d-1)*190/O(1,a.n-1))if ay then local u=O(1,((b-ay)^2+(s-bd)^2)^0.5);local k,n=(b-ay)/u,(s-bd)/u;for g=18,u-22,9 do c.line(ay+k*g,bd+n*g,ay+k*(g+4),bd+n*(g+4))end end
for g=-15,15 do local q=H((1-(g/16)^2)^0.5*16);c.ink(b-q,s+g,q*2,1)end
for g=-11,11 do local q=H((1-(g/12)^2)^0.5*12);c.cut(b-q,s+g,q*2,1)end
c.bold(b-15,s-12,tostring(d),30,20,true)ay,bd=b,s
end
c.oy=E
e=362
for d=1,5 do local b=8+(d-1)*93
c.box(b,e,92,178);c.box(b+1,e+1,90,176);if d>1 and d~=4 then c.ink(b-23,e,45,96)end
c.bold(b,e+140,L(bp[d]),92,21,true)if not a.look then c.hit(b,e,92,178,I(function()local z=#a.put+1
if a.q[z]~=d then
a.bad=a.bad+1;a.put,a.look={},1;a.note=h(false,'Wrong one: after number ')..z-1 ..h(false,' comes ')..L(bp[a.q[z]])..'.'
if a.bad>3 then J(0,h(false,'The public clapped before you had finished. Out of politeness.'))end
return
end
a.put[z]=d;a.note=nil
if z==a.n then
if a.n==a.last then local i=a.bad+a.peek;J(i==0 and 3 or i<=2 and 2 or 1,i<=2 and h(false,'The last note still hangs under the ceiling and listeners stand in the doorway.')or h(false,'The melody did not know itself at once. But it did.'))
else a.n,a.put,a.look,a.note=a.n+1,{},1,h(false,'Right! Now one note longer.')end
end
end),h(false,'key ')..d)end
end
c.text(16,546,a.note or a.look and h(false,'Remember the order by the numbers.')or h(false,'Notes played: ')..#a.put..h(false,' of ')..a.n,448,19)
if a.look then c.btn(8,578,464,70,h(false,'I have it, I play'),I(function()a.look,a.note=nil,nil end))else c.btn(8,578,464,70,h(false,'Look once more'),I(function()a.look,a.put,a.peek=1,{},a.peek+1 end))end
end
x.quiz={name={false,'The seating'},at={440,67}}
N.add('quiz',x.quiz.name,{false,'Seat six people so that every wish comes true.'},{false,'Tap one person, then another: they change places. Next to means beside, in front or behind, never across. A black mark by a wish: it has come true.'},
{false,'As soon as all are content the job is done. The fewer moves the better, and after the fourteenth patience runs out.'})local bI={{false,'Peter'},{false,'Vera'},{false,'Luke'},{false,'Nina'},{false,'Thomas'},{false,'Ada'}}
local function cb(k,n)local b,e,t,m=(k-1)%3,D((k-1)/3),(n-1)%3,D((n-1)/3);return R(b-t)+R(e-m)==1 end
local function b0(W,o)for d=1,6 do if W[d]==o then return d end end end
local function by(W,q)local j=b0(W,q[1])if q[2]==1 then return cb(j,b0(W,q[3]))elseif q[2]==2 then return not cb(j,b0(W,q[3]))elseif q[2]==3 then return j<=3 elseif q[2]==4 then return j>3 elseif q[2]==5 then return j%3==1 else return j%3==0 end
end
local function bv(W,ac)local r=0;for Q,q in ipairs(ac)do if by(W,q)then r=r+1 end end;return r end
x.quiz.content=bv
local function bS()local ac,E={1,2,3,4,5,6},{};for d=1,6 do E[d]=table.remove(ac,A(#ac))end;return E end
function x.quiz.new(a,_)
local df,ac=bS(),{}local dt=bS()for d=1,_+3 do local o=dt[d]for Q=1,30 do
local p=A(6);if p>2 and A(2)==1 then p=A(2)end
local q={o,p,p<=2 and(o+A(5)-1)%6+1 or nil}local cD;for Q,g in ipairs(ac)do if g[2]<=2 and g[3]==o and g[1]==q[3]then cD=true end end
if not cD and by(df,q)then ac[#ac+1]=q;break end
end
end
a.w,a.n,a.seed=ac,0,A(900)for Q=1,60 do a.at=bS();if bv(a.at,ac)<=#ac-3 then break end end
end
function x.quiz.swap(a,d)if not a.pick then a.pick=d;return end
if a.pick==d then a.pick=nil;return end
a.at[d],a.at[a.pick]=a.at[a.pick],a.at[d];a.pick=nil;a.n=a.n+1
if bv(a.at,a.w)==#a.w then J(a.n<=5 and 3 or a.n<=9 and 2 or 1,h(false,'Everyone is seated and smiles at each other. Nobody looked away in the photograph.'))elseif a.n>=14 then J(0,h(false,'The guests got tired of changing seats and went to stand in the corridor. They are happy there.'))end
end
function x.quiz.draw(a,e)c.text(16,e-4,h(false,'Window'),90,18);c.text(110,e-4,h(false,'Moves: ')..a.n..h(false,' of 14'),220,18,true);c.text(340,e-4,h(false,'Door'),88,18,true)e=e+28
for d=1,6 do
c.pause(3)local o=a.at[d];local b,s=8+(d-1)%3*156,e+D((d-1)/3)*162
local cI,ao=false,true
for Q,q in ipairs(a.w)do if q[1]==o then cI=true;if not by(a.at,q)then ao=false end end end
c.card(b,s,152,156);if a.pick==d then for g=2,5 do c.box(b+g,s+g,152-g*2,156-g*2)end end
c.Face.coarse=true;c.Face.who(b+30,s+12,0.951,{name='guest '..a.seed..' '..o,fem=o%2==0,age=20+(a.seed+o*37)%50,craftId=11},cI and(ao and 1 or 2)or nil);c.Face.coarse=nil
c.cut(b+6,s+124,140,26);c.bold(b+6,s+125,L(bI[o]),140,19,true)c.hit(b,s,152,156,I(function()x.quiz.swap(a,d)end),'seat '..d)end
e=e+332
local cU={{false,'next to: '},{false,'not next to: '},{false,'in the front row'},{false,'in the back row'},{false,'by the window'},{false,'by the door'}}
for d,q in ipairs(a.w)do
local s=e+(d-1)*27;c.box(18,s+3,16,16);if by(a.at,q)then c.ink(20,s+5,12,12)end
c.text(44,s,L(bI[q[1]])..': '..L(cU[q[2]])..(q[3]and L(bI[q[3]])or''),420,19)end
e=e+#a.w*27+8
c.btn(8,O(e,600),464,54,h(false,'Let them sit like this'),I(function()local ad=#a.w-bv(a.at,a.w);J(ad==1 and 1 or 0,ad==1 and h(false,'One guest sighed all evening. The rest were content.')or h(false,'In half an hour they all changed seats by themselves, loudly.'))end))
end
x.lock={name={false,'A lock'},at={440,67}}N.add('lock',x.lock.name,{false,'Lift every pin exactly to the line. Once in place it clicks and turns black.'},{false,'Choose a pin and push it by 1, 2 or 3. The word below tells how far it is: "tight" 1 or 2, "springy" 3 or 4, "easy" 5 and more. Push too far and the pin falls back.'},
{false,'If the moves run out before all the pins are set, you will be heard. The sooner it opens, the better.'})function x.lock.new(a,_)local r=2+_;a.a,a.s,a.on={},{},1
for d=1,r do a.a[d]=3+A(6);a.s[d]=0 end
a.left=r*3+4-_+(aj.s(3)>=7 and 1 or 0)+(aj.has('pick')and 2 or 0)end
function x.lock.push(a,r)local d=a.on
if a.s[d]==a.a[d]then c.err=h(false,'This pin is set. Choose another.');return end
a.s[d]=a.s[d]+r;a.left=a.left-1
local aD=true
if a.s[d]>a.a[d]then a.s[d]=0;a.left=a.left-1;a.msg=h(false,'Too hard: the pin fell and it was heard.')elseif a.s[d]==a.a[d]then a.msg=h(false,'Click! The pin is set.')else a.msg=nil end
for g=1,#a.a do if a.s[g]~=a.a[g]then aD=false end end
if aD then J(a.left>=3 and 3 or a.left>=1 and 2 or 1,h(false,'A click, quiet and polite. It is open.'));return end
if a.left<=0 then J(0,h(false,'A light came on behind the door. The pick stayed in the lock, you in the lane.'));return end
if a.s[d]==a.a[d]then for g=1,#a.a do if a.s[g]~=a.a[g]then a.on=g;break end end end
end
function x.lock.word(a,d)local u=a.a[d]-a.s[d];return u==0 and h(false,'set')or u<=2 and h(false,'tight')or u<=4 and h(false,'springy')or h(false,'easy')end
local function cV(r)
local q=D(400/r)for d=1,r do local b=40+(d-0.5)*q;f.box(b-21,138,42,226)end
for i=-1,1,2 do f.ball(240+i*208,134,6,2);f.ball(240+i*208,366,6,2)end
f.shape({60,388,300,384,312,376,320,384,316,392,60,396},2);f.shape({320,380,440,376,462,384,462,396,440,402,320,398},4,1)
f.slope(20,122,440,252,7);f.box(20,122,440,252);f.box(14,116,452,264)end
function x.lock.draw(a,e)local r=#a.a;local q=D(400/r)c.text(16,e-4,h(false,'Moves left: ')..a.left,400,20)f.show('lock'..r,8,114,471,404,function()cV(r)end)
local E=c.oy;c.oy=0
for d=1,r do
local b=40+D((d-0.5)*q);local ao=a.s[d]==a.a[d]local da=346-D(a.s[d]*110/(ao and a.a[d]or O(a.a[d]+1,10)))local X=da-46
local o,bU={},false
for g=0,7 do local s=142+(X-144)*g/7;o[#o+1]=b+(bU and 13 or-13);o[#o+1]=H(s);bU=not bU end;c.g:polyline(o)
if ao then c.ink(b-15,X,30,360-X);c.cut(b-15,234,30,2)else c.cut(b-15,X,30,360-X);for g=0,1 do c.box(b-15+g,X+g,30-g*2,360-X-g*2)end;for g=X+8,352,8 do c.line(b+2,g,b+12,g)end end
if a.on==d and not ao then c.g:polyline({b-8,372,b,364,b+8,372,b-8,372});c.ink(b-2,370,4,12)end
c.hit(b-34,110,68,262,I(function()a.on=d end),'pin '..d)end
for g=0,1 do for b=24,452,12 do c.line(b,234+g,b+7,234+g)end end
c.oy=E
for d=1,r do local b=40+D((d-0.5)*q);if a.on==d then c.box(b-40,394,80,30)end;c.bold(b-42,398,x.lock.word(a,d),84,18,true)end
c.wrap(a.msg or(aj.has('eye')or aj.s(6)>=7)and a.a[a.on]>a.s[a.on]and h(false,'Your fingers tell you: left to go ')..(a.a[a.on]-a.s[a.on])..'.'or h(false,'The dashed line: lift the pin up to it.'),434,444,22,2)
for d,p in ipairs({{false,'Gently · 1'},{false,'Evenly · 2'},{false,'Hard · 3'}})do c.btn(8+(d-1)*156,486,152,76,L(p),I(function()x.lock.push(a,d)end))end
c.btn(8,572,464,56,h(false,'Give up'),I(function()a.quit=1;J(0,h(false,'The lock kept its opinion.'))end))
end
x.safe={name={false,'A safe'},at={440,67}}N.add('safe',x.safe.name,{false,'Find three numbers on the dial quickly and carry out as many bags as you can.'},{false,'Tap the marks and listen. A sign stays by each mark: three arcs mean the right number is next to it, two mean near, one means rather far, a dot means silence. Every try you have left is a bag you can still take: a bag costs a move too.'},
{false,'The moves are shared by the dial and the bags. If they run out before it opens, the watchman finds you at the safe.'})local aB,bm=16,6
function x.safe.new(a,_)a.left,a.i,a.t,a.bags=16-_+(aj.has('pick')and 2 or 0),1,{},0;a.a=A(aB)end
local function ca(k,n)local u=R(k-n);return ak(u,aB-u)end
x.safe.away=ca
function x.safe.listen(a,d)if a.t[d]then return end
local u=ca(d,a.a);a.left=a.left-1
if u==0 then
a.i=a.i+1;a.t={};a.msg=a.i<=3 and h(false,'Click! The dial turns the other way. Find the next number.')
if a.i>3 then a.open=1;a.left=O(1,a.left);a.msg=h(false,'The door opened. Be quick while the watchman is far.')else a.a=(a.a+2+A(aB-5))%aB+1 end
return
end
a.t[d]=u==1 and 3 or u<=3 and 2 or u<=5 and 1 or 4
a.msg=({h(false,'Dull, rather far.'),h(false,'Clear. Somewhere near.'),h(false,'It rings! Right beside.'),h(false,'Silence.')})[a.t[d]]
if a.left<=0 then a.msg=nil;J(0,h(false,'The watchman came to see who turns the dial so patiently.'))end
end
function x.safe.take(a)a.bags=a.bags+1;a.left=a.left-1;a.msg=nil
if a.bags>=bm or a.left<=0 then J(a.bags>=4 and 3 or a.bags>=2 and 2 or 1,a.bags>=bm and h(false,'You carried out everything, even the sign "Till closed".')or h(false,'The watchman was jingling his keys as the last bag went out of the window.'))end
end
local function cE(bZ)local b,e=240,294
if bZ then
for d=6-bZ,5 do local k,n=176+d%3*62,372-D(d/3)*66;f.path({k-8,n-14,k+8,n-14});f.shape({k-22,n+20,k-26,n,k-14,n-20,k-8,n-28,k+8,n-28,k+14,n-20,k+26,n,k+22,n+20},d%2==0 and 3 or 2,1)end
f.lines(128,396,220,24,3);f.box(124,150,228,272)
f.ball(420,284,10,1,26);f.shape({360,128,452,150,452,424,360,444},4);f.box(112,138,252,296)else
f.ball(b,e,12,1);for d=0,3 do local k=d*at/2+0.4;f.limb(b,e,5,b+af(k)*46,e+ae(k)*46,4,2);end
f.ball(b,e,56,3);f.ball(b,e,62,2)for d=1,aB do local k=(d-1)/aB*2*at-at/2;f.path({b+af(k)*64,e+ae(k)*64,b+af(k)*76,e+ae(k)*76})end
f.ball(b,e,80,2);f.ball(b,e,148,2)for d=0,3 do f.ball(d%2==0 and 60 or 420,d<2 and 142 or 446,8,3)end
end
if not bZ then f.slope(36,124,408,340,9)end
f.box(36,124,408,340);f.box(28,116,424,354)end
function x.safe.draw(a,e)local E=c.oy
if a.open then
c.bold(16,e-4,h(false,'Bags taken: ')..a.bags..h(false,' of ')..bm,400,20)
f.show('vault'..a.bags,8,114,471,472,function()cE(bm-a.bags)end)c.wrap(a.msg or h(false,'Moves until the watchman comes: ')..a.left..'.',462,444,24,2)c.btn(8,516,464,70,h(false,'Take a bag · moves left ')..a.left,I(x.safe.take))
c.btn(8,594,464,60,h(false,'Enough, we leave'),I(function()J(a.bags>=4 and 3 or a.bags>=2 and 2 or a.bags==1 and 1 or 0,a.bags>0 and h(false,'You closed the door behind you. In the morning the cashier long wondered what was wrong.')or h(false,'Opened, looked and closed. An excursion.'))end))
return
end
c.text(16,e-4,h(false,'Number ')..a.i..h(false,' of 3 · tries ')..a.left,400,20)f.show('safe',8,114,471,472,function()cE()end)c.oy=0
for d=1,aB do
local k=(d-1)/aB*2*at-at/2;local b,s=H(240+af(k)*114),H(294+ae(k)*114)
local p=a.t[d]if p then
c.cut(b-17,s-15,34,30)if p==4 then c.ink(b-3,s-3,6,6)else for g=1,p do for i=0,1 do local o={};for v=-3,3 do o[#o+1]=H(b-12+af(v*0.3)*(g*8+i));o[#o+1]=H(s+ae(v*0.3)*(g*8+i))end;c.g:polyline(o)end end;c.ink(b-14,s-2,4,4)end
else c.text(b-18,s-10,tostring(d*5),36,18,true)end
c.hit(b-21,s-21,42,42,I(function()x.safe.listen(a,d)end),'mark '..d)end
c.oy=E
c.wrap(a.msg or h(false,'Put your ear to it and turn: tap any mark.'),462,444,24,2)c.btn(8,594,464,60,h(false,'Leave while it is quiet'),I(function()a.quit=1;J(0,h(false,'The safe kept the money.'))end))
end
x.shelf={name={false,'The shop'},at={440,67}}N.add('shelf',x.shelf.name,{false,'Take the dearer things from the stands and leave by the door. You are in black, at the door.'},
{false,'Tap a neighbouring square. One step of yours, one of his. Shaded squares are those he sees; racks block his view. The line above tells what he will do next: walk, stand or turn round. A coin distracts him for three moves.'},
{false,'Seen a second time: you leave through the police station. The dearer the loot, the better.'})local bo={{'......','.##.#.','......','.#.##.','......','..D...'},{'......','.#.##.','......','.##.#.','......','...D..'}}
local bK={{{false,'cheese'},1},{{false,'a tin of coffee'},2},{{false,'a clock'},3},{{false,'a casket'},5}}local function bh(a,b,e)local v=bo[a.m][e];return not v or b<1 or b>6 or v:sub(b,b)=='#'or e==6 and v:sub(b,b)~='D'end
local function cH(z)z=(z-1)%18+1;if z<=5 then return z,1 elseif z<=9 then return 6,z-5 elseif z<=14 then return 6-(z-10),5 else return 1,5-(z-15)end end
local function bD(a)local b,e=cH(a.o);local t,m=cH(a.o+a.d);local a5,a6=t-b,m-e;local bb={}if a.blind==0 then for d=1,3+a.seen do local k,n=b+a5*d,e+a6*d;if bh(a,k,n)or n>5 then break end;bb[k*10+n]=true end end
return bb,b,e,a5,a6
end
local function cB(a)
if a.blind>0 then a.blind=a.blind-1 elseif a.nx==1 then a.o=(a.o+a.d-1)%18+1 elseif a.nx==3 then a.d=-a.d end
local v=A(100);a.nx=v<=6+a.lv*4 and 3 or v<=16+a.lv*6 and 2 or 1
end
x.shelf.sees,x.shelf.wall,x.shelf.THING=bD,bh,bK
function x.shelf.new(a,_)a.lv,a.m,a.o,a.d,a.nx,a.blind,a.g,a.bag,a.sum,a.seen,a.coin,a.n=_,A(2),5+A(3),1,1,0,{},0,0,0,2+(aj.has('soft')and 1 or 0),0
a.x,a.y=bo[a.m][6]:find('D'),6
local cw,ch={13,33,43,63,23,53},{11,61,31,41,21,51}for d=1,2 do a.g[table.remove(cw,A(#cw))]=d end
for d=3,4 do a.g[table.remove(ch,A(#ch))]=d end
end
local function cA(a)local m,b,e=bD(a)if a.y==6 or not(m[a.x*10+a.y]or b==a.x and e==a.y)then return end
if aj.hit(ah(6+(aj.s(3)-5)*4+(aj.has('soft')and 12 or 0),0,40))then c.err=h(false,'He looked straight at you and thought of taxes.');return end
a.seen=a.seen+1;c.err=h(false,'"Looking for something?" You study the soap.')
if a.seen>=2 then c.err=nil;J(0,h(false,'"And now the pockets, please." The shop closed for stock-taking with you inside.'))end
end
function x.shelf.go(a,k,n)if R(k-a.x)+R(n-a.y)~=1 or bh(a,k,n)then return end
local Q,aX,ax=bD(a)if aX==k and ax==n then c.err=h(false,'The owner stands there. Better not push.');return end
a.x,a.y,a.n=k,n,a.n+1
local T=k*10+n;local d=a.g[T]if d then a.g[T]=nil;a.bag=a.bag+1;a.sum=a.sum+bK[d][2];c.err=h(false,'In your pocket now: ')..L(bK[d][1])..'.'end
if n==6 and a.bag>0 then c.err=nil;J(a.sum>=9 and a.seen==0 and 3 or a.sum>=5 and 2 or 1,h(false,'The bell on the door rang, you held the door for a lady. Out.'));return end
cB(a);cA(a)
end
local function dr(d,t,m)local b,e=C.P(t,m,13)if d==1 then f.ball(b-2,e-4,1.4);f.ball(b+5,e-3,1.2);f.shape({b-11,e,b+10,e,b+10,e-8,b-11,e-1},2)elseif d==2 then f.lines(b-6,e-11,12,5,2);f.box(b-7,e-16,14,16);f.solid(b-8,e-18,16,2)elseif d==3 then f.path({b,e-11,b,e-16,b,e-11,b+4,e-10});f.ball(b,e-11,7,2);f.shape({b-11,e,b-10,e-14,b,e-23,b+10,e-14,b+11,e},1)
else f.ball(b,e-6,2);f.shape({b-12,e-9,b-9,e-16,b+9,e-16,b+12,e-9},4);f.box(b-12,e-9,24,9)end
C.flat(t-0.27,m-0.27,t+0.27,m+0.27,13,0);C.walls(t-0.27,m-0.27,t+0.27,m+0.27,0,13,{dark=3})end
local function dj(t,m)for d=1,5 do local p=d/6;C.line({t+p,m+0.08,0,t+p,m+0.92,0})end
end
function f.board(q,B,aC)for d=0,q do C.line({d,0,0,d,B,0})end;for d=0,B do C.line({0,d,0,q,d,0})end
local k,n={C.P(0,0,0)},{C.P(q,0,0)};local i={C.P(0,B,0)}f.path({i[1],i[2],i[1],i[2]-aC,k[1],k[2]-aC,n[1],n[2]-aC,n[1],n[2]});f.path({k[1],k[2],k[1],k[2]-aC})
C.hatch(k[1],k[2]-aC,n[1],n[2]-aC,n[1],n[2]-aC+6,k[1],k[2]-aC+6,5)end
function x.shelf.draw(a,e)local dh,aX,ax,a5,a6=bD(a)c.text(16,e-4,h(false,'Things in pocket: ')..a.bag..h(false,' · seen ')..a.seen..h(false,' of 2'),410,18)
c.bold(16,e+20,a.blind>0 and h(false,'The owner looks for the coin, moves: ')..a.blind or h(false,'The owner will ')..({h(false,'walk on.'),h(false,'stand still.'),h(false,'turn round!')})[a.nx],410,19)
local T='shop'..a.m..a.x..a.y..':'..a.o..a.d..a.blind..a.seen;for d in pairs(a.g)do T=T..','..d end
f.show('shop'..a.n..':'..#T..T:sub(1,22),4,134,475,492,function()local Z={}for n=1,6 do for k=1,6 do local cW=bo[a.m][n]:sub(k,k)local cl=k*10+n
if k==a.x and n==a.y then Z[#Z+1]={k+n+0.2,1,k,n}end
if k==aX and n==ax then Z[#Z+1]={k+n+0.1,2,k,n}end
if n<6 and cW=='#'then Z[#Z+1]={k+n,3,k,n}elseif a.g[cl]then Z[#Z+1]={k+n,4,k,n,a.g[cl]}end
end end
table.sort(Z,function(o,g)if o[1]~=g[1]then return o[1]>g[1]end;return o[3]>g[3]end)
for Q,p in ipairs(Z)do
local t,m=p[3]-0.5,p[4]-0.5;local b,l=C.P(t,m,0)if p[2]==1 then f.man(b,l+5,50,{coat=1,hat='cap'})elseif p[2]==2 then f.man(b,l+5,54,{coat=2,legs=1,belt=true,face=(a5-a6)<0 and-1 or 1,back=a5+a6<0,arms={22,60,-14,46}})elseif p[2]==3 then
for g=0,2 do C.round(t-0.28+g*0.28,m-0.1+g%2*0.2,5,g%2==0 and 4 or 3,34,44+g%2*5)end
C.flat(t-0.44,m-0.4,t+0.44,m+0.4,34,0)for g=1,2 do C.line({t-0.44,m+0.4,g*11,t+0.44,m+0.4,g*11});for i=0,4 do local k,n=C.P(t-0.36+i*0.18,m+0.4,g*11);f.box(k-2,n-6-i%2*2,4,5+i%2*2)end end
C.walls(t-0.44,m-0.4,t+0.44,m+0.4,0,34,{dark=3})else dr(p[5],t,m)end
end
for d in pairs(dh)do dj(D(d/10)-1,d%10-1)end
local u=bo[a.m][6]:find('D');C.line({u-0.85,5.15,0,u-0.15,5.15,0,u-0.15,5.85,0,u-0.85,5.85,0,u-0.85,5.15,0});for g=1,4 do C.line({u-0.85+g*0.14,5.2,0,u-0.85+g*0.14,5.8,0})end
C.line({u-1,5,0,u-1,6,0,u,6,0,u,5,0})for g=0,2 do local k,n=C.P(1+g*1.8,0,26);local i,y=C.P(2.2+g*1.8,0,26);for v=0,4 do local j,s=k+(i-k)*(v+0.5)/5,n+(y-n)*(v+0.5)/5;f.box(j-3,s-9-v%2*3,6,9+v%2*3)end;f.path({k,n,i,y});f.path({k,n+2,i,y+2})end
for g=0,1 do local k,n=C.P(0,1+g*2.2,20);local i,y=C.P(0,2.3+g*2.2,20);f.path({k,n,i,y,i,y-30,k,n-30,k,n,(k+i)/2,(n+y)/2,(k+i)/2,(n+y)/2-30});f.path({k,n-15,i,y-15})end
f.board(6,5,62)end,{38,23,240,206})local E=c.oy;c.oy=0
for d=1,4 do local k,n=a.x+({1,-1,0,0})[d],a.y+({0,0,1,-1})[d]
if not bh(a,k,n)then local b,s=240+(k-n)*38,206+(k+n-1)*23;c.hit(b-37,s-22,74,44,function(o,g)if o then local j,p=(o-240)/38,(g-206)/23;local i,y=D((j+p)/2)+1,D((p-j)/2)+1;if R(i-a.x)+R(y-a.y)==1 and not bh(a,i,y)then k,n=i,y end end
I(function()x.shelf.go(a,k,n)end)()
end,k..':'..n);if not(k==aX and n==ax)then c.g:polyline({b-30,s,b,s-18,b+30,s,b,s+18,b-30,s})end end
end
c.oy=E
c.text(16,480,h(false,'Diamonds show where you may step.'),448,17)c.btn(8,506,228,62,h(false,'Wait'),I(function()a.n=a.n+1;cB(a);cA(a)end))
c.btn(244,506,228,62,h(false,'Toss a coin · ')..a.coin,I(function()if a.coin>0 then a.coin,a.blind,a.n=a.coin-1,3,a.n+1;c.err=h(false,'The coin rolled under a counter. The owner went to listen to it.')else c.err=h(false,'No coins left.')end end))
c.btn(8,576,464,56,h(false,'Put it all back and leave'),I(function()a.quit=1;J(0,h(false,'You put everything back and bought matches.'))end))end
N.add('till',x.till.name,{false,'Give exact change to three buyers in a row.'},
{false,'Above are the price and what was given. Tap coins and notes, they go to the counter. The fewer, the better.'},{false,'One wrong change spoils the job, two ruin it.'})
x.till.at={440,67}local bH={{'1','1'},{'5','5'},{'10','10'},{'25','25'},{'50','50'},{'$1','$1'},{'$2','$2'}}local function cd(b,e,d,v)local E=c.oy
if d>=6 then local q,B=H(v*1.5),H(v*0.85);c.cut(b-q,e-B,q*2,B*2);c.box(b-q,e-B,q*2,B*2);c.box(b-q+4,e-B+4,q*2-8,B*2-8)
if v>16 then for i=-1,1,2 do for g=0,5 do c.line(b+i*(q-8)-3,e-B+10+g*4,b+i*(q-8)+3,e-B+8+g*4)end end end
c.bold(b-q,e-(v>16 and 13 or 9),bH[d][1],q*2,v>16 and 22 or 15,true);return end
for g=0,1 do local o={};for k=0,20 do o[#o+1]=H(b+af(k*0.31416)*(v-g));o[#o+1]=H(e+ae(k*0.31416)*(v-g)+E)end;c.g:polyline(o)end
if v>16 then
local o={};for k=0,35 do local i=k*at/18*1;local j=k%2==0 and v-4 or v-1;o[#o+1]=H(b+af(i)*j);o[#o+1]=H(e+ae(i)*j+E)end;c.g:polyline(o)end
c.bold(b-v,e-(v>16 and 12 or 8),bH[d][1],v*2,v>16 and 21 or 15,true)end
local function cX()for d=0,3 do for g=0,2 do f.box(384+d*17,168+g*13,11,8)end end
f.box(388,132,60,18);f.box(380,126,76,28);f.shape({374,220,380,158,456,158,464,220},2);f.lines(364,222,104,12,3);f.box(364,220,104,16)f.shape({182,236,190,222,226,218,234,236},3);f.path({196,221,200,208,216,206,220,219})f.lines(8,238,464,10,2);f.box(8,236,464,13)
for d=0,5 do f.box(16+d*76,340,68,14)end;f.box(8,334,464,26)end
function x.till.draw(a,e)local cM={1,5,10,25,50,100,200}local function bY(r)return'$'..r//100 ..'.'..(r%100<10 and'0'or'')..r%100 end
local g=a.q[a.i];local Y,r=0,#a.put
for Q,d in ipairs(a.put)do Y=Y+cM[d]end
f.show('till',8,92,471,362,cX)local E=c.oy;c.oy=0
c.Face.who(22,112,1.1,{name='buyer'..g[3],fem=g[3]==1 or g[3]==5,age=({45,12,33,74,38})[g[3]],craftId=9},a.bad>0 and 2 or nil)c.text(146,100,L(ab.BUYER[g[3]]),224,17)c.text(146,130,h(false,'Price ')..bY(g[1]),220,21);c.text(146,158,h(false,'Given ')..bY(g[2]),220,21)
c.text(16,254,h(false,'On the counter ')..bY(Y),330,19)for d,z in ipairs(a.put)do cd(30+(d-1)%14*32,304,z,z>=6 and 11 or 10+z)end
c.oy=E
e=352
for d=1,7 do local b,s=8+(d-1)%4*117,e+D((d-1)/4)*88;cd(b+56,s+40,d,d>=6 and 34 or 25+d*3);c.hit(b,s,112,82,I(function()if#a.put<14 then a.put[#a.put+1]=d end end),bH[d][1]..(d<6 and h(false,'c')or''))end
c.btn(359,e+92,113,74,h(false,'Undo'),I(function()a.put[#a.put]=nil end))c.btn(8,e+182,464,66,h(false,'Give the change'),I(function()ab.change(a,Y,r)end))if a.note then c.text(16,e+252,a.note,448,17,true)else c.text(16,e+252,h(false,'Buyer ')..a.i..h(false,' of 3'),448,17,true)end
end
local function c4(b,e,j,d,v)local G=j/2;local S,l=b+G,e+j-10
if d==1 then for g=0,4 do f.tree(H(S+({-18,14,-2,-26,26})[g+1]*j/84),H(l-({0,3,14,22,26})[g+1]*j/84),H((34+(v+g)%3*4)*j/84),(v+g)%3>0)end
elseif d==2 then f.tree(H(b+j*0.82),H(e+j*0.62),H(j*0.3));f.water(S,e+G+4,j*0.38,j*0.24)
elseif d==3 then f.house(S-j*0.06,l,j*0.42);if v%2==0 then f.tree(H(b+j*0.86),H(l),H(j*0.34))end;if j>70 then f.house(S+j*0.08,l-j*0.36,j*0.3)end
elseif d==4 then f.hill(S-8,l,j*0.34,j*0.3);f.hill(S+j*0.14,l-j*0.22,j*0.28,j*0.26)
elseif d==5 then for g=0,5 do f.wheat(b+j*(0.22+g%3*0.28),e+j*(0.46+D(g/3)*0.42))end
else for g=0,2 do local k,n=b+j*(0.25+g*0.24),e+j*(0.4+(g+v)%3*0.2);f.path({k-6,n,k-3,n-7,k,n,k+3,n-8,k+6,n})end end
end
N.add('seek',x.seek.name,{false,'Find what you were sent for. It lies in one of the squares.'},
{false,'Tap a square and a board appears with a number: how many steps it is to the find, up, down and sideways, never across. A 1 means: it is in the next square. Compare two boards and few squares are left.'},
{false,'When the tries run out somebody else will find it. The fewer tries, the better.'})x.seek.at={440,67}function x.seek.draw(a,e)local j=D(460/a.w);local aA,X=240-D(j*a.w/2),118
local ds=a.gig==nil and bn.current and(bn.current.roleId==61 or bn.current.roleId==62 or bn.current.roleId==63)a.seed=a.seed or a.x*7+a.y*3+A(50)c.text(16,e-4,h(false,'Tries left: ')..a.left,410,20)f.show('seek'..a.w..':'..a.seed,4,X-2,475,X+a.w*j+2,function()
for n=a.w,1,-1 do for k=1,a.w do local v=(k*11+n*17+k*n*5+a.seed)%12
local d=ds and(v<7 and 3 or v<10 and 1 or 2)or({1,4,5,3,6,1,5,2,4,6,3,1})[v+1]c4(aA+(k-1)*j,X+(n-1)*j,j,d,v)end end
for d=0,a.w do for g=0,a.w*4-1 do f.path({aA+d*j,X+g*j/4+3,aA+d*j,X+g*j/4+11});f.path({aA+g*j/4+3,X+d*j,aA+g*j/4+11,X+d*j})end end
end)local E=c.oy;c.oy=0
for n=1,a.w do for k=1,a.w do
local b,s=aA+(k-1)*j,X+(n-1)*j;local d=k*10+n;local m=a.t[d]if m then local G=b+D(j/2);local B=s+D(j/2)-24;c.cut(G-22,B-4,44,52);c.box(G-20,B,40,34);c.box(G-18,B+2,36,30);c.ink(G-2,B+34,4,14);c.bold(G-20,B+5,tostring(m),40,23,true)
else c.hit(b,s,j,j,I(function()ab.dig(a,k,n)end),k..':'..n)end
end end
c.oy=E
local W=X-18+a.w*j+12
c.wrap(a.n==0 and h(false,'Start near the middle: that rules out more.')or h(false,'The number on a board: that many steps to the find.'),W,444,22,2)
end
N.add('pipes',x.pipes.name,{false,'Lead the line from the inlet on the left to the outlet at the lower right.'},{false,'Tap a piece to turn it. Pieces join at their edges.'},{false,'When the line is whole, it is done. The fewer turns, the better.'})
N.add('lathe',x.lathe.name,{false,'Take off the blank exactly as much as is needed.'},{false,'A rough pass takes off a lot, a fine one a little, and both vary slightly. Rough at first, careful near the size.'},{false,'What is cut off cannot be put back.'})
N.add('order',x.order.name,{false,'Repeat the order from memory, in the same order.'},{false,'Read the list, tap "Got it", then choose the cards in order.'},{false,'Mistakes are counted. Without them it is brilliant.'})
N.add('truth',x.truth.name,{false,'Find the one who lies.'},{false,'The words of the honest agree. Look for the one whose words keep the rest from fitting, and tap them.'},{false,'Two stories in a row. Accuse the wrong one and the real one walks away.'})
N.add('purse',x.purse.name,{false,'Pull out the purse while the passer-by looks elsewhere.'},{false,'The eyes go round and the round repeats. Watch, remember the order and pull when he is not looking at you.'},{false,'Suspicion is full: you are caught. The tram comes first: the purse is gone.'})
N.add('escape',{false,'The escape'},{false,'Cross the yard, reach the rope at the wall and climb over. Climbing takes two moves.'},{false,'Tap a neighbouring square: you step, and the beams and the guard move at once. White is lit now. Crosses mark the squares that will be seen on the next move: do not step there. Behind crates a beam does not see you, but the guard does. He sees the square before him.'},
{false,'Caught by a beam or the guard, and the yard is alarmed. Thirty moves until dawn.'})local V={}c.Escape=V
local P=7
V.N=P
local function aQ(k,n,p)local r=n-k;p=p%(2*r);return p<=r and k+p or n-(p-r),p<r and 1 or-1 end
function V.light(i,d,p)p=p+i.o[d]if d==1 then p=p%12;if p<3 then return 2+p,2 elseif p<6 then return 5,2+p-3 elseif p<9 then return 5-(p-6),5 else return 2,5-(p-9)end end
return(aQ(2,6,p)),i.row
end
function V.guard(i,p)local b,u=aQ(1,P,p+i.o[3]);return b,i.gr,u end
function V.seen(i,b,e,p)if not i.box[b*10+e]then for d=1,2 do local k,n=V.light(i,d,p);if R(k-b)+R(n-e)<=1 then return d end end end
local k,n,u=V.guard(i,p)return n==e and(k==b or k+u==b)and 3 or nil
end
function V.solve(i)local g,aD,d={{i.x,i.y,i.t,i.up or 0,0}},{},1
while g[d]do
local j=g[d];d=d+1
for u=1,6 do
local b,e,t=j[1]+({1,-1,0,0,0,0})[u],j[2]+({0,0,1,-1,0,0})[u],0
if u==6 then t=j[4]+1 end
if b>=1 and b<=P and e>=1 and e<=P and(u<6 or b==i.gx and e==1)and j[3]+1<=30 then
if t==2 then return j[5]+1 end
local T=((j[3]+1)*100+b*10+e)*2+t
if not aD[T]and not V.seen(i,b,e,j[3]+1)then aD[T]=true;g[#g+1]={b,e,j[3]+1,t,j[5]+1}end
end
end
end
end
function V.new()local i
for d=1,40 do
i={x=1+A(2),y=P,t=0,gx=2+A(4),o={A(12),A(8),A(12)},row=2+A(3),gr=3+A(2),box={},left=0+(aj.s(3)>=7 and 1 or 0)+(c.Hero.craftLevel(c.person,24)>=40 and 1 or 0)}
if i.row==i.gr then i.row=i.row==3 and 5 or 3 end
for Q=1,7-d//10 do local k,n=A(P),1+A(P-2);i.box[k*10+n]=1 end
if not V.seen(i,i.x,i.y,0)then local r=V.solve(i);if r and r>=9 then break end end
c.pause(1)end
return i
end
function V.go(b,e,bR)local i=c.Prison.e
if not i or i.over then return false end
if not bR and(R(b-i.x)+R(e-i.y)>1 or b<1 or b>P or e<1 or e>P)then return false end
if bR and not(i.x==i.gx and i.y==1)then c.err=h(false,'First reach the rope at the wall.');return false end
return K.tx(function()local c6=V.guard(i,i.t)
local aX,ax=i.x,i.y
i.t=i.t+1;i.x,i.y=b,e;i.say=nil
if bR then i.up=(i.up or 0)+1 else i.up=nil end
if i.up==2 then i.over,i.win=true,true;i.say=h(false,'The barbed wire kept a sleeve to remember you by. On the far side it smelled of a river and of somebody\'s supper.');return true end
local j=V.seen(i,b,e,i.t)local l=V.guard(i,i.t)if ax==i.gr and e==ax and b==c6 and l==aX then j=3 end
if j then
if i.left>0 then i.left=i.left-1;i.up=nil;i.say=j==3 and h(false,'The guard stopped, listened and sneezed. Lucky. Not twice.')or h(false,'The beam passed over you. You became a post and were believed. Not twice.')
else i.over=true;i.say=j==3 and h(false,'"Going somewhere?" The guard sounded almost sorry.')or h(false,'The beam stopped, came back and stayed. The siren began to howl.')end
elseif i.t>=30 then i.over=true;i.say=h(false,'The sky turned grey, the bell rang for morning. You were counted in the middle of the yard.')end
return true
end)end
local ai,ar,b5,b6=32,19,240,198
local function du(i)local Z={}local c5,c7,c3=V.guard(i,i.t)for e=1,P do for b=1,P do
if b==i.x and e==i.y and not(i.over and i.win)then Z[#Z+1]={b+e+0.2,1,b,e}end
if b==c5 and e==c7 then Z[#Z+1]={b+e+0.1,2,b,e}end
if i.box[b*10+e]then Z[#Z+1]={b+e+(0.3),3,b,e}end
end end
table.sort(Z,function(o,g)if o[1]~=g[1]then return o[1]>g[1]end;return o[3]>g[3]end)for Q,p in ipairs(Z)do
local t,m=p[3]-0.5,p[4]-0.5;local b,l=C.P(t,m,0)if p[2]==1 then f.man(b,l-(i.up==1 and 26 or-4)-(i.box[p[3]*10+p[4]]and 4 or 0),42,{coat=4,legs=4,hat='cap',back=true,arms=i.up and{8,100,-8,92}or nil})
elseif p[2]==2 then local u=c3;f.man(b,l+4,48,{coat=1,hat='helm',face=u,belt=true,arms={14,60,-14,46},hold=function(M,w)f.limb(M(16*u),w(48),1,M(20*u),w(104),0.7,1)end})else C.line({t-0.1,m+0.42,0,t-0.1,m+0.42,15});C.flat(t-0.42,m+0.02,t+0.2,m+0.42,15,0);C.walls(t-0.42,m+0.02,t+0.2,m+0.42,0,15,{dark=3});C.flat(t+0.06,m-0.3,t+0.42,m+0.02,22,0);C.walls(t+0.06,m-0.3,t+0.42,m+0.02,0,22,{dark=3})end
end
local ba={}for d=1,2 do local k,n=V.light(i,d,i.t);ba[d]={k,n}end
local function a2(b,e)for d=1,2 do if R(ba[d][1]-b)+R(ba[d][2]-e)<=1 then return true end end end
for e=1,P do for b=1,P do if a2(b,e)then for g=0,1 do local u=0.03+g*0.04
if not a2(b+1,e)then C.line({b-u,e-1,0,b-u,e,0})end;if not a2(b-1,e)then C.line({b-1+u,e-1,0,b-1+u,e,0})end
if not a2(b,e+1)then C.line({b-1,e-u,0,b,e-u,0})end;if not a2(b,e-1)then C.line({b-1,e-1+u,0,b,e-1+u,0})end
end end end end
for e=1,P do for b=1,P do
local cr=false;for d=1,2 do if R(ba[d][1]-b)+R(ba[d][2]-e)<=1 then cr=true end end
if not cr then for g=0,3 do local p=g/4+0.1;C.line({b-1+p,e-1,0,b-1+p,e,0})end end
end end
local be,bf=C.P(i.gx-0.5,0,0);for g=-1,1 do f.path({be+g,bf,be+g+2,bf-30,be+g,bf-64})end;for g=1,5 do f.path({be-3,bf-g*10,be+5,bf-g*10-2})end
local aR,aS=C.P(0,0,0)f.ball(aR,aS-84,5,2);f.box(aR-16,aS-92,32,20);f.shape({aR-24,aS-92,aR,aS-112,aR+24,aS-92},4);f.lines(aR-12,aS-72,24,80,4);f.box(aR-12,aS-72,24,78)
for d=0,27 do for j=1,2 do local p=d/4;local b,e=C.P(j==1 and p or 0,j==1 and 0 or p,56);f.path({b-3,e-6,b+3,e-1});f.path({b+3,e-6,b-3,e-1})end end
for j=1,2 do for s=1,5 do C.line(j==1 and{0,0,s*9,P,0,s*9}or{0,0,s*9,0,P,s*9});for d=0,13 do local p=(d+s%2*0.5)/2;C.line(j==1 and{p,0,s*9-9,p,0,s*9}or{0,p,s*9-9,0,p,s*9})end end end
f.board(P,P,56)end
local function c_()local i=c.Prison.e
if not i then c.screen='prison';return end
if not i.over and N.gate('escape')then return end
c.header(h(false,'The prison yard'),i.over and(i.win and h(false,'freedom')or h(false,'alarm'))or h(false,'moves until dawn: ').. 30-i.t)
f.show('yard'..i.t..':'..i.x..i.y..i.o[1]..i.o[2]..i.gx..(i.up or 0)..(i.over and 1 or 0),8,88,471,486,function()du(i)end,{ai,ar,b5,b6})if c.dry then return end
if not i.over then
local E=c.oy;c.oy=0
local function W(b,e)return b5+(b-e)*ai,b6+(b+e-1)*ar end
for n=1,P do for k=1,P do if V.seen(i,k,n,i.t+1)then local b,e=W(k,n);for g=0,1 do c.line(b-9,e-5+g,b+9,e+5+g);c.line(b+9,e-5+g,b-9,e+5+g)end end end end
for d=1,4 do local t,m=i.x+({1,-1,0,0})[d],i.y+({0,0,1,-1})[d]if t>=1 and t<=P and m>=1 and m<=P then local b,e=W(t,m);for g=0,1 do c.g:polyline({b-24+g,e,b,e-14+g,b+24-g,e,b,e+14-g,b-24+g,e})end;c.hit(b-31,e-18,62,36,function()V.go(t,m)end,t..':'..m)end end
c.oy=E
end
if i.over then c.wrap(i.say,470,444,28,4);c.btn(8,620,464,70,i.win and h(false,'Run for the river')or h(false,'Hands up'),function()c.Prison.escaped(i.win)end);return end
c.wrap(i.say or i.x==i.gx and i.y==1 and h(false,'The rope is in your hands. Two moves up the wall, if the beam does not come first.')or h(false,'Diamonds: where you may step. Crosses: there you will be seen on the next move.'),478,410,22,3)
N.mark('escape',440,478)c.btn(8,560,464,64,h(false,'Wait a move'),function()V.go(i.x,i.y)end)c.btn(8,632,464,64,(i.up==1 and h(false,'One more pull!')or h(false,'Climb the wall')),function()V.go(i.x,i.y,true)end)
end
K.reg('play',{screens={escape=c_}})N.add('fight',{false,'A fight'},{false,'Knock him down or be ahead after three rounds.'},{false,'His pose tells what he will do: a shoulder drawn back means a heavy blow, hands at the chest a guard. Dodge the heavy ones, be patient or quick against a guard. Heavy blows use up breath, and without it you hit weakly.'},
{false,'No strength left: a knockout. You may give up, but without the prize.'})function f.hall(cn)f.show('hall'..cn,8,172,471,432,function()if cn~=2 then
for i=-1,1,2 do local b=240+i*222;f.solid(b-9,206,18,12);for d=0,2 do f.box(b-12,224+d*40,24,16)end;f.lines(b-6,218,12,190,3);f.box(b-6,216,12,194)end
for d=0,2 do local e=230+d*40;f.shape({24,e,240,e+3,456,e,456,e+4,240,e+7,24,e+4},d==1 and 2 or 1)end
end
f.solid(8,410,464,4);for d=0,15 do f.path({8+d*31,432,60+d*24,414})end
local cO={'cap','bowler',false,'scarf','cap',false,'top'}for aG=0,1 do for d=0,8-aG%2 do
local b,s=24+d*54+aG%2*27,412-aG*44;local r=d*5+aG*3
f.man(b,s,128,{coat=r%3==0 and 4 or r%3==1 and 2 or 3,legs=2,hat=cO[r%7+1]or nil,fem=r%7==3,face=b<240 and 1 or-1,arms=r%4==0 and{18,104,-14,60}or{12,62,-10,60}})end end
for i=-1,1 do local b=240+i*150;f.ball(b,194,6,2);f.shape({b-24,192,b-8,180,b+8,180,b+24,192},1);for d=-2,2 do f.path({b+d*10,200,b+d*17,216})end end
f.mark({8,172,471,172,471,180,8,180})end)end
end
do
local c=K.V
local D,ak,O,H,ah,R=K.math.fl,K.math.min,K.math.max,K.math.round,K.math.clamp,K.math.abs
local h,ab,f,C,N=c.L,c.Hands,c.Pen,c.Iso,c.Rules
local x,J,I,A=ab.G,ab.finish,ab.act,c.Scene.dice
local function L(m)return h(m[1],m[2])end
local a0={{{false,'Report on a fire in the bath-house'},{{false,'It caught fire on Thursday at nine in the evening.'},{false,'The bath-house stood by the river, there was water enough.'},{false,'It was fought all night, until dawn.'},{false,'The benches, the brooms and the roof burned.'},{false,'The stove is of brick and survived.'},{false,'Nobody was hurt: they had washed the day before.'}},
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
{2,{false,'Two wheels, one of them the third.'}},{4,{false,'No brake, it works perfectly.'}},{5,{false,'Not built yet, on the road for two years.'}}},}ab.DOC=a0
local cN={{false,'Kegs'},{false,'Crates'},{false,'Sacks'},{false,'Bottles'},{false,'Clocks'},{false,'Hats'}}x.ledger={name={false,'Find the mistake'},at={440,67}}N.add('ledger',x.ledger.name,{false,'Find what is wrong at each of three desks.'},
{false,'A document: one line argues with the rest or with common sense. A store: count the things on the shelves, one line of the note lies. Stamps: five are alike and one is forged. Tap what is wrong.'},
{false,'One miss is forgiven, the second is not.'})local function cy(a)local d=a.kind[a.i]a.tip=nil
if d==1 then
local u;repeat u=A(#a0)until u~=a.last;a.last=u
local q=2+A(#a0[u]-2);a.doc,a.wr,a.bad=u,q,a0[u][q][1]
elseif d==2 then
a.num,a.put={},{}local ap={}for g=1,6 do local r=1+A(a.lv==1 and 3 or 4);a.num[g]=r;for Q=1,r do ap[#ap+1]=g end end
while#ap>24 do local g=ap[#ap];if a.num[g]>1 then a.num[g]=a.num[g]-1 end;ap[#ap]=nil end
if a.lv==1 then a.put=ap else while#ap>0 do a.put[#a.put+1]=table.remove(ap,A(#ap))end end
a.bad=A(6);a.off=a.num[a.bad]<=1 and 1 or A(2)==1 and 1 or-1
else a.pic,a.dif,a.bad=A(2),A(5),A(6)end
end
function x.ledger.new(a,_)local k={1,2,3};a.kind={}for d=1,3 do a.kind[d]=table.remove(k,A(#k))end
a.lv,a.i,a.miss,a.z=_,1,0,a.z;cy(a)
end
local function bN(a,d)return I(function()if d==a.bad then
a.i=a.i+1
if a.i>3 then a.i=3;J(a.miss==0 and 3 or 2,h(false,'All the mistakes are found. One was so old that they wanted to keep it.'))else c.err=h(false,'Found. On to the next desk.');cy(a)end
else a.miss=a.miss+1;c.err=h(false,'Nothing is wrong here.');if a.miss>=2 then J(a.i>1 and 1 or 0,h(false,'You corrected what was right. Now there are two mistakes.'))end end
end)end
local function aw(d,b,l)
if d==1 then f.path({b-13,l-9,b+13,l-9});f.path({b-13,l-25,b+13,l-25});f.shape({b-10,l,b-14,l-10,b-14,l-24,b-10,l-34,b+10,l-34,b+14,l-24,b+14,l-10,b+10,l},3)elseif d==2 then f.path({b-15,l-15,b+15,l-15});f.path({b-15,l-2,b+15,l-28});f.box(b-16,l-30,32,30)
elseif d==3 then f.shape({b-5,l-27,b-9,l-35,b,l-31,b+9,l-35,b+5,l-27},2);f.path({b-6,l-26,b+6,l-26});f.shape({b-15,l,b-16,l-14,b-5,l-27,b+5,l-27,b+16,l-14,b+15,l},4,1)elseif d==4 then f.solid(b-3,l-39,6,5);f.box(b-6,l-17,12,10);f.shape({b-10,l,b-11,l-20,b-4,l-27,b-4,l-35,b+4,l-35,b+4,l-27,b+11,l-20,b+10,l},3)
elseif d==5 then f.path({b,l-18,b,l-26,b,l-18,b+6,l-16});f.ball(b,l-18,12,2);f.ball(b-8,l-33,4);f.ball(b+8,l-33,4);f.ball(b,l-18,15,3);f.shape({b-12,l,b-8,l-7,b+8,l-7,b+12,l},1)else f.solid(b-10,l-12,20,4);f.shape({b-10,l-4,b-9,l-25,b+9,l-25,b+10,l-4},3);f.ball(b,l-4,18,2,4)end
end
local function dn(b,e,q,B,bC,as)local l=e+B-22;local G=b+q/2
if bC==1 then
local M=G-4
if as~=1 then f.path({M-50,l-26,M-50,l-52,M-34,l-46,M-50,l-41})else f.path({M-50,l-26,M-50,l-52})end
for d=0,as==2 and 2 or 3 do f.ball(M-30+d*18,l-10,4,2)end
f.shape({M-60,l-22,M+58,l-22,M+46,l,M-46,l},4)
f.solid(M-4,l-56,14,5);if as==3 then f.solid(M+18,l-52,12,5);f.box(M+18,l-52,12,18)end
f.box(M-4,l-56,14,22)f.lines(M-30,l-34,62,12,4);f.box(M-32,l-34,66,12)local j=as==4 and-1 or 1
for d=0,2 do f.ball(M+4+j*(8+d*16),l-64-d*4,6+d*2,2,5+d)end
for d=0,as==5 and 1 or 2 do local o={};for g=0,14 do o[#o+1]=b+14+g*(q-28)/14;o[#o+1]=l+4+d*5+(g%2)*3 end;f.path(o)end
else
local M=G+10
if as~=1 then f.box(M+12,l-60,8,16)end
f.shape({M-34,l-38,M,l-62,M+34,l-38},4)for d=0,as==2 and 1 or 2 do f.solid(M-22+d*17,l-30,9,12)end
f.box(M-28,l-38,56,34)f.path({G-60,l-4,G-60,l-18});if as==3 then f.shape({G-74,l-16,G-60,l-48,G-46,l-16},3)else f.ball(G-60,l-30,15,3)end
f.shape(f.soft({b+8,e+B-12,b+30,l-6,G,l-10,b+q-30,l-4,b+q-8,e+B-12}),2)local k,n=b+q-36,e+30
f.ball(k,n,8,2);for d=0,as==4 and 6 or 7 do local i=d*math.pi/4;f.path({k+math.cos(i)*12,n+math.sin(i)*12,k+math.cos(i)*19,n+math.sin(i)*19})end
for d=0,as==5 and 0 or 1 do local t,m=b+30+d*26,e+26+d*10;f.path({t-8,m-4,t-4,m-7,t,m,t+4,m-7,t+8,m-4})end
end
f.path({b+7,e+7,b+q-7,e+7,b+q-7,e+B-7,b+7,e+B-7,b+7,e+7})local o={};local function bu(aI,aK,bj,bk,r)for d=0,r-1 do for g=0,1 do local p=(d+g/2)/r;local E=g==0 and 0 or 3;o[#o+1]=aI+(bj-aI)*p+(aK==bk and 0 or(aI>G and-E or E));o[#o+1]=aK+(bk-aK)*p+(aI==bj and 0 or(aK>e+B/2 and-E or E))end end end
bu(b,e,b+q,e,18);bu(b+q,e,b+q,e+B,11);f.path(o);local i={o[#o-1],o[#o]};o={}bu(b+q,e+B,b,e+B,18);bu(b,e+B,b,e,11);o[#o+1]=b;o[#o+1]=e;f.path(o)end
function x.ledger.draw(a,e)local d=a.kind[a.i]c.text(16,e-4,h(false,'Desk ')..a.i..h(false,' of 3 · misses ')..a.miss..h(false,' of 2'),410,19)
local E=c.oy
if d==1 then
local u=a0[a.doc];c.oy=0
f.show('desk',8,122,471,640,function()f.shape({36,118,36,142,44,146,50,140,50,124},2)f.shape({440,126,440,158,468,158},4);f.shape({12,126,440,126,468,158,468,636,12,636},2)end)c.bold(60,134,L(u[1]),370,23);c.line(28,172,452,172)
for g=1,6 do local aq=176+(g-1)*75
c.text(26,aq+12,g..'.',30,20);c.wrapAt(L(g==a.bad and u[a.wr][2]or u[2][g]),60,aq+12,392,26,2)if g<6 then c.line(28,aq+74,452,aq+74)end
c.hit(12,aq,456,74,bN(a,g),'line')end
elseif d==2 then
c.text(16,e+18,h(false,'Check the shelves against the note.'),410,18)
c.oy=0
local T='store';for Q,m in ipairs(a.put)do T=T..m end
f.show(T,8,134,471,400,function()for v=0,2 do local l=208+v*84
for g=1,8 do local m=a.put[v*8+g];if m then aw(m,54+(g-1)*53,l)end end
f.lines(20,l,440,7,3);f.box(20,l,440,7)end
for i=0,1 do f.box(12+i*446,140,10,256)end
f.slope(22,142,436,250,34)end)for g=1,6 do local b,s=8+(g-1)%2*236,412+D((g-1)/2)*76
c.box(b,s,228,70);c.text(b+12,s+24,L(cN[g]),130,21);c.bold(b+150,s+18,tostring(a.num[g]+(g==a.bad and a.off or 0)),66,30,true)c.hit(b,s,228,70,bN(a,g),'line')
end
else
c.text(16,e+18,h(false,'Five are real and one is forged. Which?'),410,18)c.oy=0
f.show('stamps'..a.pic..a.dif..a.bad,4,136,475,620,function()for g=1,6 do dn(12+(g-1)%2*232,142+D((g-1)/2)*160,222,146,a.pic,g==a.bad and a.dif or nil)end end)
for g=1,6 do c.hit(12+(g-1)%2*232,142+D((g-1)/2)*160,222,146,bN(a,g),'line')end
end
c.oy=E
end
x.scale.at={440,67}N.add('scale',x.scale.name,{false,'Weigh out the right amount of powder, three times.'},{false,'The powder lies on the left pan. Below are two boxes of weights: from the left one a weight goes beside the powder and adds to it, from the right one it goes opposite. Tap a weight again to put it back.'},
{false,'The scales stand level: pour. The further from the prescription, the worse the medicine.'})local bL,b9={22,27,33,40},{24,31,39,48}local function cJ(b,l,d,j)local q,B=bL[d]*j/2,b9[d]*j;local r=q*0.4
f.box(b-q*0.62,l-B*0.5,q*1.24,B*0.36)f.shape({b-q,l,b-q,l-B*0.58,b-r,l-B*0.68,b-r*0.7,l-B*0.8,b+r*0.7,l-B*0.8,b+r,l-B*0.68,b+q,l-B*0.58,b+q,l},1)f.ball(b,l-B*0.9,r,1,B*0.12)end
function x.scale.draw(a,e)if not a.l then a.l,a.r={},{};for d=1,#a.w do a.l[d],a.r[d]=a.at and a.at[d]==-1 or false,a.at and a.at[d]==1 or false end;a.at=nil end
local bA,Y=a.need[a.i],0
for d,q in ipairs(a.w)do Y=Y+(a.r[d]and q or 0)-(a.l[d]and q or 0)end
c.bold(16,e-6,h(false,'Powder ')..a.i..h(false,' of 3: ')..L(ab.DRUG[a.drug[a.i]])..', '..bA..h(false,' g'),410,22)local u=Y-bA;local aH=u==0 and 0 or ah(u*2,-24,24);if u~=0 and R(aH)<6 then aH=u>0 and 6 or-6 end
local E=c.oy;c.oy=0
local T,bE='scale'..aH..':'..bA,{}local function bB(j)return j<0 and 112 or 368,298+j*aH end
for j=-1,1,2 do
local b,l=bB(j);local bg=j<0 and a.l or a.r;local W=b-(j<0 and 26 or 74)for d=1,#a.w do if bg[d]then T=T..(j<0 and'l'or'r')..d;bE[#bE+1]={W+bL[d]/2,l,d};W=W+bL[d]+3 end end
end
f.show(T,8,122,471,432,function()for Q,p in ipairs(bE)do cJ(p[1],p[2],p[3],1)end
do local b,l=bB(-1);local B=14+ak(bA,40)*0.5;for g=0,6 do f.path({b-72+g*6,l-3-g%3*3,b-71+g*6,l-3-g%3*3})end;f.shape(f.soft({b-80,l,b-62,l-B*0.7,b-54,l-B,b-46,l-B*0.8,b-30,l}),2)end
for j=-1,1,2 do local b,l=bB(j)f.shape({b-88,l,b+88,l,b+88,l+4,b-88,l+4},2)f.shape(f.soft({b-84,l+4,b+84,l+4,b+50,l+24,b-50,l+24}),3)f.ball(b,l+25,5)end
f.path({240,168,240-aH*1.1,246});f.ball(240,168,9,2);f.ball(240,168,14,3)for g=-4,4 do local i=g*0.1;f.path({240+math.sin(i)*82,168+math.cos(i)*82,240+math.sin(i)*(g==0 and 98 or 91),168+math.cos(i)*(g==0 and 98 or 91)})end
for j=-1,1,2 do local b,l=bB(j);local aL=168+j*aH
f.ball(b,aL,6,2)f.shape({240,160,240+j*60,160+j*aH*0.45,b,aL-4,b,aL+4,240+j*60,174+j*aH*0.45,240,178},3)for g=-1,1 do local cg=b+g*80;local r=10;for i=0,r-1,2 do f.path({b+(cg-b)*i/r,aL+6+(l-aL-6)*i/r,b+(cg-b)*(i+1.2)/r,aL+6+(l-aL-6)*(i+1.2)/r})end end
end
f.ball(240,148,7);f.shape({234,160,246,160,249,372,231,372},3);f.box(224,366,32,8);f.box(216,374,48,8)f.ball(240,402,4);f.box(196,390,88,24);f.lines(168,382,144,40,4);f.box(166,382,148,40)f.limb(66,352,4,88,388,6,2);f.shape({42,378,98,378,90,414,98,422,42,422,50,414},3)
for g=0,2 do local b=366+g*34;f.solid(b-5,360+g%2*8,10,6);f.box(b-9,392,18,14);f.shape({b-13,422,b-13,382+g%2*6,b-5,374+g%2*6,b-5,366+g%2*8,b+5,366+g%2*8,b+5,374+g%2*6,b+13,382+g%2*6,b+13,422},g==1 and 4 or 3)end
f.lines(8,422,463,8,3);f.path({8,422,471,422})
end)for Q,p in ipairs(bE)do local d=p[3];c.bold(p[1]-20,p[2]-b9[d]*0.32-8,tostring(a.w[d]),40,d==1 and 12 or 14,true)end
c.text(8,436,u==0 and h(false,'The scales stand level.')or u<0 and h(false,'The left pan is heavier.')or h(false,'The right pan is heavier.'),464,19,true)
local r=#a.w;local aM=D(224/r)f.show('weights'..r,8,486,471,560,function()for j=0,1 do for d=1,r do cJ(8+j*236+(d-0.5)*aM,552,d,1.15)end end end)for j=0,1 do local bg=j==0 and a.l or a.r;local aA=8+j*236
c.text(aA,462,j==0 and h(false,'Beside the powder')or h(false,'Opposite'),228,17,true)
for d,q in ipairs(a.w)do local b=aA+(d-1)*aM+2
if bg[d]then c.cut(b,486,aM-4,70);c.text(b,512,h(false,'on pan'),aM-4,13,true)end
c.box(b,484,aM-4,108);c.bold(b,562,q..h(false,' g'),aM-4,19,true)c.hit(b,484,aM-4,108,I(function()bg[d]=not bg[d]end),(j==0 and'left 'or'right ')..d)
end
end
c.btn(8,604,464,62,h(false,'Pour it into the mortar'),I(function()a.miss=a.miss+R(u);a.i=a.i+1;for d=1,r do a.l[d],a.r[d]=false,false end
if a.i>3 then
a.i=3
if a.miss==0 then J(3,h(false,'The powder came out white, even and exactly as bitter as prescribed.'))
elseif a.miss<=2 then J(2,h(false,'A touch off the recipe. The patient got well a touch later.'))elseif a.miss<=7 then J(1,h(false,'You had to call it "a tonic".'))
else J(0,h(false,'The powder flared up in the mortar. No eyebrows, but the patient had no time to drink it.'))end
end
end))c.oy=E
end
N.add('field',x.field.name,{false,'Cover every free square without stepping on any of them twice.'},
{false,'Diamonds show where you may step. In a field the tall corn waits and furrows stay behind you. In town the letter boxes wait. Tapping the previous square takes a step back. Trees, ponds and houses are passed by.'},
{false,'Everything covered: done. The fewer steps back, the better. At a dead end go back, or leave it at that.'})local ai,ar=46,32
function x.field.draw(a,e)
local aE=c.Jobs.current and c.Jobs.current.craftId==8 or a.gig~=nil
c.text(16,e-4,h(false,'Covered ')..#a.p..h(false,' of ')..a.all..h(false,' · steps back ')..a.back,410,18)local bq,br=240+(a.h-a.w)*D(ai/2),176
local bG={};for d,z in ipairs(a.p)do bG[z]=d end
local ck=a.p[#a.p]local T=(aE and'f'or's')..a.w..a.h..a.best[1]..a.best[#a.best]..':'..table.concat(a.p,'.')local function aJ(z)return(z-1)%a.w,D((z-1)/a.w)end
f.show(T,4,116,475,520,function()local al={};for z=1,a.w*a.h do al[z]=z end
table.sort(al,function(k,n)local t,m=aJ(k);local j,p=aJ(n);if t+m~=j+p then return t+m>j+p end;return k>n end)
for Q,z in ipairs(al)do
local t,m=aJ(z);local b,l=C.P(t+0.5,m+0.5,0);local v=(t*7+m*13+a.best[1])%11
if z==ck then f.man(b,l+8,56,{coat=1,hat=aE and'bowler'or'cap',legs=2})elseif a.free[z]==1 and not bG[z]then
if aE then for k=2,0,-1 do for n=2,0,-1 do local j,p=C.P(t+0.2+k*0.3,m+0.2+n*0.3,0);f.wheat(j,p+4)end end
else f.path({b-4,l-23,b+4,l-23});f.shape({b-8,l-14,b-8,l-27,b-4,l-31,b+4,l-31,b+8,l-27,b+8,l-14},3);f.solid(b-1,l-14,3,14)end
elseif a.free[z]==0 then
if not aE and v%4~=3 then
local s=24+v%3*9
if v%2==0 then C.gable(t+0.14,m+0.14,t+0.86,m+0.86,s,18,v%4==0 and'v'or'u')else C.hip(t+0.14,m+0.14,t+0.86,m+0.86,s,16)end
C.walls(t+0.14,m+0.14,t+0.86,m+0.86,0,s,{nl=3,nr=0,fl=s>30 and 2 or 1,w=3,dark=3})elseif v%3==0 then
for g=0,2 do local j,p=C.P(t+0.2+g*0.1,m+0.86-g*0.04,0);f.path({j-2,p,j-3,p-10,j,p,j+2,p-12})end
f.water(b,l,ai*0.62,ar*0.6)else for Q,g in ipairs({{0.66,0.66,40},{0.75,0.28,34},{0.28,0.72,36},{0.3,0.3,42}})do C.tree(t+g[1],m+g[2],g[3]+v%3*3,(v+g[3])%4~=0)end end
end
end
for d,z in ipairs(a.p)do
local t,m=aJ(z);t,m=t+0.5,m+0.5
local k,n=a.p[d-1],a.p[d+1];local aN,aV,aO,aW
if k then local j,p=aJ(k);aN,aV=t-0.5-j,m-0.5-p end
if n then local j,p=aJ(n);aO,aW=j-t+0.5,p-m+0.5 end
if not aN then aN,aV=aO or 1,aW or 0 end;if not aO then aO,aW=aN,aV end
for g=-2,2 do if aE or R(g)==2 then
local p=g*(aE and 0.18 or 0.12);local cu,cs,cv,ct=-aV*p,aN*p,-aW*p,aO*p
local aQ=aN~=aO or aV~=aW
C.line({t+cu-aN*(k and 0.5 or 0.1),m+cs-aV*(k and 0.5 or 0.1),0,t+cu+(aQ and cv or 0),m+cs+(aQ and ct or 0),0,t+cv+aO*(n and 0.5 or 0.1),m+ct+aW*(n and 0.5 or 0.1),0})
end end
if not aE then C.line({t-0.08,m,0,t+0.08,m,0})end
end
for d=0,a.w do for g=0,a.h*3-1 do C.line({d,g/3+0.08,0,d,g/3+0.25,0})end end
for d=0,a.h do for g=0,a.w*3-1 do C.line({g/3+0.08,d,0,g/3+0.25,d,0})end end
C.line({0,a.h,0,0,0,0,a.w,0,0})C.walls(0,0,a.w,a.h,-14,0,{dark=3})
end,{ai,ar,bq,br})local E=c.oy;c.oy=0
local function ci(z)return I(function()ab.pass(a,z,bG,aE)end)end
c.hit(bq-a.h*ai,br,(a.w+a.h)*ai,(a.w+a.h)*ar,function(b,s)if not b then return end
local o,g=(b-bq)/ai,(s-br)/ar;local k,n=D((o+g)/2),D((g-o)/2)if k>=0 and k<a.w and n>=0 and n<a.h and a.free[1+k+n*a.w]==1 then ci(1+k+n*a.w)()end
end,'board')for z=1,a.w*a.h do if a.free[z]==1 then
local t,m=aJ(z);local b,s=bq+(t-m)*ai,br+(t+m+1)*ar
c.hit(b-D(ai/2),s-ar/2,ai,ar,ci(z),'cell')local k,n=aJ(ck);if not bG[z]and R(k-t)+R(n-m)==1 then for g=0,1 do c.g:polyline({b-34+g,s,b,s-24+g,b+34-g,s,b,s+24-g,b-34+g,s})end end
end end
c.oy=E
c.btn(8,560,464,60,h(false,'Leave it at that'),I(function()J(a.all-#a.p<=2 and 1 or 0,h(false,'Squares left: ')..a.all-#a.p..'. '..h(false,'Tomorrow they will say it was meant so.'))end))
end
x.load.at={440,67}N.add('load',x.load.name,{false,'Take all the crates away in the given number of trips.'},{false,'Tap a crate and it goes onto the cart. Tap it on the cart and it comes back to the yard. The cart takes no more than its limit, so choose the crates to leave hardly any room on each trip.'},
{false,'All gone in time: splendid. One trip more: good enough. What is left after that somebody else will take.'})function x.load.new(a,_)a.trips,a.trip,a.w,a.on=_==1 and 2 or 3,1,{},{}
a.cap=70+A(6)*5;local dm=({4,2,1})[_]or 2
local al={}for Q=1,a.trips do
local r=2+A(2);local ad=a.cap-A(dm)+1
for d=r,2,-1 do local k=O(8,ak(ad-8*(d-1),H(ad/d*(60+A(80))/100)));al[#al+1]=k;ad=ad-k end
al[#al+1]=ad
end
while#al>0 do a.w[#a.w+1]=table.remove(al,A(#al));a.on[#a.w]=0 end
end
local function cY(b,l,j)local G=j/2;local i=O(4,H(j*0.12))f.box(b-j*0.3,l-j*0.66,j*0.6,j*0.32)f.path({b-G+i,l-i,b+G-i,l-j+i});f.path({b-G+i+5,l-i,b+G-i,l-j+i+5})
for d=1,3 do f.path({b-G+i+(j-2*i)*d/4,l-i,b-G+i+(j-2*i)*d/4,l-j+i})end
f.path({b-G+i,l-i,b+G-i,l-i,b+G-i,l-j+i,b-G+i,l-j+i,b-G+i,l-i})f.box(b-G,l-j,j,j)end
local function cK(b,e,v)f.ball(b,e,5)for d=0,9 do local k=d*math.pi/5;for g=-1,1,2 do f.path({b+math.cos(k+g*0.25)*6,e+math.sin(k+g*0.25)*6,b+math.cos(k+g*0.05)*(v-6),e+math.sin(k+g*0.05)*(v-6)})end end
for g=5,7 do local o=f.oval(b,e,v-g,v-g,30);o[#o+1]=o[1];o[#o+1]=o[2];f.path(o)end
f.ball(b,e,v,2)end
function x.load.draw(a,e)local bT=D(O(0,c.Odds.s(1)-5)/2)+(c.Odds.has('pack')and 2 or 0);local cc=a.cap+bT
local Y,ad,aP=0,0,{}for d=1,#a.w do if a.on[d]==1 then Y=Y+a.w[d]elseif a.on[d]==0 then ad=ad+1 end end
c.bold(16,e-6,a.trip>a.trips and h(false,'One trip more')or h(false,'Trip ')..a.trip..h(false,' of ')..a.trips,190,22)c.bold(200,e-6,Y..h(false,' of ')..cc..h(false,' kg'),220,22)c.text(16,e+20,(ad>0 and h(false,'Crates in the yard: ')..ad or h(false,'The yard is empty, send it off.'))..(bT>0 and h(false,' · you are strong, limit up by ')..bT or''),410,17)
local E=c.oy;c.oy=0
local function cz(q)return 34+D(q*0.72)end
local b,aG,bP=74,0,{}local T='load'for d=1,#a.w do T=T..a.on[d]..a.w[d];if a.on[d]==1 then local j=cz(a.w[d])if aG==0 and b+j>410 then aG,b=1,74 end
local l=290
if aG==1 then for Q,n in ipairs(bP)do if n[1]<b+j and n[1]+n[2]>b then l=ak(l,290-n[2])end end else bP[#bP+1]={b,j}end
aP[#aP+1]={b+j/2,l,j,d};b=b+j+3
elseif a.on[d]==0 then aP[#aP+1]={8+((d-1)%6+0.5)*77,476+D((d-1)/6)*88,cz(a.w[d]),d}end end
f.show(T,4,128,475,572,function()table.sort(aP,function(k,n)if k[2]~=n[2]then return k[2]<n[2]end;return k[4]<n[4]end)
for Q,p in ipairs(aP)do cY(p[1],p[2],p[3])end
cK(134,334,42);cK(350,334,42)for g=0,1 do f.box(64+g*350,246,8,46)end
f.lines(62,292,362,12,4);f.box(60,290,366,16);f.box(96,306,292,8)f.shape({426,294,470,338,466,342,424,304},2)f.lamp(34,374,150)
f.path({180,376,180,190,300,190,300,376});for d=0,5 do f.lines(184,194+d*30,112,27,9)end;f.mark({180,376,180,190,300,190,300,376})for d=0,18 do f.path({6+d*26,166,6+d*26,376})end
f.lines(4,134,471,30,5);f.box(4,164,471,6)f.path({4,376,475,376})
for v=0,6 do for d=0,11 do local k,n=14+d*40+v%2*20,392+v*27;f.path({k-9,n+2,k-4,n,k+5,n,k+9,n+2})end end
end)for Q,p in ipairs(aP)do local d,j=p[4],p[3]c.bold(p[1]-j/2,p[2]-j*0.5-(j>50 and 10 or 8),tostring(a.w[d]),j,j>50 and 18 or 14,true)local q=a.on[d]==1 and j or 76;local B=a.on[d]==1 and j or 86
c.hit(p[1]-q/2,p[2]-B,q,B,I(function()if a.on[d]==1 then a.on[d]=0 elseif Y+a.w[d]>cc then c.err=h(false,'The axle creaked a warning: that makes ')..Y+a.w[d]..h(false,' kg.')else a.on[d]=1 end
end),(a.on[d]==1 and'off 'or'crate ')..d)
end
c.oy=E
c.btn(8,562,464,62,h(false,'Send the cart off'),I(function()if Y==0 then c.err=h(false,'The horse refused to carry air.');return end
for d=1,#a.w do if a.on[d]==1 then a.on[d]=2 end end
a.trip=a.trip+1
if ad==0 then J(a.trip-1<=a.trips and 3 or Y<=a.cap/2 and 2 or 1,a.trip-1<=a.trips and h(false,'The yard is empty, one could dance in it. The owner counted twice and silently shook your hand.')or h(false,'All gone, but the horse will remember the extra trip.'))
elseif a.trip>a.trips+1 then J(ad<=2 and 1 or 0,h(false,'Crates left: ')..ad..h(false,'. The watchman is sitting on them, having supper.'))elseif a.trip>a.trips then c.err=h(false,'No trips left. You talked the horse into one more.')end
end))end
x.dx.at={440,67}N.add('dx',x.dx.name,{false,'Hear the patient out and name the illness.'},{false,'The patient complains, you ask or examine. Every answer gives one sign, and it goes into your notes. The questions are few. The handbook tells which signs belong to which illness. When you know, tap "Give a diagnosis".'},
{false,'A diagnosis is given once. The fewer the questions, the greater the skill.'})local b2={{false,'Breathe deeply'},{false,'Let us take your temperature'},{false,'Where does the belly hurt?'},{false,'A drop of blood, please'},{false,'Say "ah"'},{false,'What did you eat?'}}
local cR={{{false,'I am breathing. It used to be free.'},{false,'Hear the whistle? It is not me, it is inside.'},{false,'It has been out of step since I was a child.'}},
{{false,'How cold. I think I have warmed it up.'},{false,'It tickles. Well, is that a lot?'},{false,'The thermometer is asking to be let out.'}},{{false,'Nowhere. It only tickles.'},{false,'Ow! Here, on the right, like a nail.'},{false,'In the pit of the stomach, like an ember.'}},
{{false,'Will you pour it back?'},{false,'It looks cloudy. Does that mean rain?'},{false,'Pale, it takes after me.'}},{{false,'A-a-ah. I can do it louder.'},{false,'A-ah... ow. It hurts to swallow.'},{false,'Ah... As if somebody wrote there with chalk.'}},
{{false,'Same as all: soup, porridge and reproaches.'},{false,'Mushrooms yesterday. Pretty ones, with spots.'},{false,'Only rusks. I fancy nothing else.'}},
}local bp={{{false,'chest clear'},{false,'rattling chest'},{false,'a heart murmur'}},{{false,'no fever'},{false,'a slight fever'},{false,'a high fever'}},{{false,'belly soft'},{false,'sore on the right'},{false,'sore in the pit'}},
{{false,'blood normal'},{false,'inflammation'},{false,'low iron'}},{{false,'throat normal'},{false,'throat red'},{false,'a white coating'}},{{false,'eats as usual'},{false,'ate mushrooms'},{false,'eats only rusks'}},
}local cQ={{{false,'Doctor, for three days I am now in an oven, now in an ice hole.'},{false,'I sneeze and cough, the neighbours count aloud.'}},{{false,'My belly, doctor. As if they moved furniture in there.'},{false,'I did not sleep, I sat and listened to my belly.'}},
{{false,'No strength. I climb to the first floor in two goes.'},{false,'Nothing hurts, but somehow everywhere.'}},}local cS={1,1,1,2,2,3,2,3,3,1}function x.dx.draw(a,e)
local cm=ab.ILL[a.ill];a.who=a.who or A(900)local aD={};for Q,j in ipairs(a.seen)do aD[j]=true end
local b1=a.max-#a.seen
c.text(16,e-4,b1>0 and h(false,'Questions left: ')..b1 or h(false,'No more questions, time to decide.'),410,19)
local E=c.oy;c.oy=0
f.show('office',8,116,471,322,function()f.mark(f.oval(113,226,76,94,24));f.mark({18,326,36,300,80,288,146,288,190,300,206,326})f.shape({206,168,190,184,206,186},2);f.shape(f.soft({204,124,464,124,464,232,204,232},2),2)
for d=0,2 do aw(4,336+d*27,300)end
f.path({226,296,262,288});for d=0,2 do f.path({232,292+d*3,270,284+d*3})end;f.shape({214,300,226,278,288,278,282,300},2)f.solid(298,290,14,10);f.path({306,290,318,264})f.lines(200,302,271,5,2);f.box(198,300,276,8);f.slope(206,308,264,14,8)
for v=0,4 do for d=0,v do local k=11-v*1.6;f.solid(440-(v*(k+4))/2+d*(k+4)-k/2,242+v*10,k,O(3,k*0.7))end end;f.box(410,236,58,62)f.path({8,320,200,320});f.path({18,320,18,124,190,124,190,320});f.path({104,124,104,320})for v=0,2 do local l=178+v*62;for d=0,4 do aw(d%3==1 and 5 or 4,36+d*33,l)end;f.box(18,l,172,4)end
end)c.rest()c.Face.who(22,136,1.82,{name='patient '..a.who,fem=a.who%2==0,age=22+a.who%52,craftId=11+a.who%9},2)c.cut(0,322,480,26);c.ink(8,322,464,2)local a9=a.seen[#a.seen]local cq=a.name and h(false,'Well, doctor? Tell me straight, I am sitting down.')or a9 and L(cR[a9][cm[a9+1]])or L(cQ[cS[a.ill]][a.who%2+1])
if a9 and not a.name then c.text(220,132,L(b2[a9]),232,15);c.wrapAt(cq,220,154,238,24,3)else c.wrapAt(cq,220,140,238,25,4)end
local j='';for Q,d in ipairs(a.seen)do j=j..(j~=''and', 'or'')..L(bp[d][cm[d+1]])end
c.oy=E
c.wrap(h(false,'Notes: ')..(j==''and h(false,'nothing yet')or j)..'.',312,444,22,2)
local X=362
if not a.name then
for d,i in ipairs(b2)do local b,aq=8+(d-1)%2*236,X+D((d-1)/2)*60
if aD[d]then c.box(b+6,aq+4,216,46);c.text(b+6,aq+18,h(false,'asked'),216,16,true)else c.btn(b,aq,228,54,L(i),I(function()if b1>0 then a.seen[#a.seen+1]=d else c.err=h(false,'Time to decide.')end end))end
end
c.btn(8,548,300,66,h(false,'Give a diagnosis'),I(function()a.name=1 end))else
for d,z in ipairs(a.o)do local b,aq=8+(d-1)%2*236,X+D((d-1)/2)*60
c.btn(b,aq,d==5 and 464 or 228,54,L(ab.ILL[z][1]),I(function()if z==a.ill then J(#a.seen<=2 and 3 or#a.seen==3 and 2 or 1,h(false,'Right. A week later the patient came back well with a jar of jam.'))
else J(0,h(false,'You treated the wrong thing. It was: ')..c.lower(L(ab.ILL[a.ill][1]))..h(false,'. The patient came back in three days, grey and polite.'))end
end))end
c.btn(8,548,300,66,h(false,'Ask some more'),I(function()a.name=nil end))
end
c.btn(314,548,158,66,h(false,'Handbook'),I(function()a.book=1 end))end
end
do
local c=K.V
local D,ak,O,H,ah,R=K.math.fl,K.math.min,K.math.max,K.math.round,K.math.clamp,K.math.abs
local h=c.L
local F,b4,bJ,aa,aj,N,bM=c.World,c.Hero,c.Scene,c.Transit,c.Odds,c.Rules,c.Week
local A,av=bJ.dice,c.Sky
local function L(m)return h(m[1],m[2])end
local w={cur=nil,film=nil}c.Way=w
local a1={foot={{{false,'A cart has caught up with you. The carter moves over: "Get in, it is dull to be silent alone."'},{{false,'Get in'},{t=-20,e=8,m=5},{false,'He was silent all the way. But not alone.'}},{{false,'Walk on'},{m=2},{false,'The cart went round the bend. An hour later you overtook it.'}}},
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
},}w.EV=a1
w.EV=a1
local function bs(a,b)local o=c.person
local m=a.v and aa.getVehicle(a.v)if b.t then
a.road=(a.road or 0)+b.t
local G=(c.hour or 8)*60+(c.minute or 0)+b.t;G=ah(G,0,23*60+59);c.hour,c.minute=D(G/60),D(G%60)end
o.energy=ah(o.energy+(b.e or 0),0,100);o.health=ah(o.health+(b.h or 0),3,100);o.satiety=ah(o.satiety+(b.s or 0),0,100)
o.stress=ah((o.stress or 0)+(b.st or 0),0,100);o.mood=ah((o.mood or 60)+(b.m or 0),0,100)o.cash=O(0,o.cash+(b.c or 0));o.rations=O(0,(o.rations or 0)+(b.r or 0))local j=''if b.rob then local r=ak(o.cash,D(o.cash*b.rob/100)+1);o.cash=o.cash-r;if r>0 then j=' '..h(false,'Lost ')..c.dollars(r)..'.'end end
if m and b.k then m.cond=O(0,m.cond+b.k)end
if b.hurt and c.Body then j=j..' '..(c.Body.hurt(o,({'ribs','leg','arm','cut'})[A(4)],h(false,'An accident on the road.'))or'')end
return j
end
local function dq(b,a)local j={}local function q(m,dg,c1)if m and m~=0 then j[#j+1]=h(dg,c1)..' '..(m>0 and'+'or'')..m end end
q(b.t,'минут','minutes');q(b.e,'бодрость','energy');q(b.h,'здоровье','health');q(b.s,'сытость','food');q(b.c,'$','$');q(b.r,'пайки','rations');q(b.k,'состояние машины','vehicle')return j[1]and' ('..table.concat(j,', ')..')'or''end
function w.locked()return w.cur~=nil end
function w.start(G,a4)local o=c.person
if not o or w.cur or a4==c.hero then return false end
local m=G=='ride'and aa.getVehicle(aa.activeVid)or nil
if G=='ride'and(not m or m.hex~=c.hero or m.cond<=0)then return false,h(false,'No working vehicle here')end
if m and c.Maim and c.Maim.noWheel(o)then return false,c.Maim.noWheel(o)end
if not F.routeSteps(a4)then return false,h(false,'No route')end
return K.tx(function()local U,a3={},a4
while a3 and a3~=c.hero do table.insert(U,1,a3);a3=F.routeParent(a3)end
table.insert(U,1,c.hero)local a={m=G,v=m and m.id or nil,path=U,i=1,to=a4,q=0,sp=1,road=0,sky=av.make(U)}w.cur=a
local k,n=F.S(c.hero),F.S(a4)if m and m.kind~='boat'and k and n and k~=n and not F.Cities()[n].ghost and#U>=4 then
local Y=0;for d=1,#U-1 do a.i=d;Y=Y+(c.hero and w.plan(a,1))end;a.i=1
a.ask={pay=O(2,H((c.Civic.meanWeeklyWage(F.Cities()[k])or 20)*0.012*#U)+A(2)),t=H(Y*1.04+10),k=A(5)}end
c.screen='way';return true
end)end
local function a_(a,z)if not a.sky then a.sky=av.make(a.path)end;return a.sky[z or a.i+1]or 1 end
local function au(a)return a.v and aa.getVehicle(a.v)or nil end
function w.plan(a,d)local o,ag=c.person,a.path[a.i+1]if a.m=='foot'then
local ce=c.cost(c.hero,ag,c.boat)or 8
local q=a_(a)local i,am=b4.stepEnergy(o,ce),O(10,ce*12)*av.SLOW[q]
if q==4 then i=O(1,H(i*1.25))end
if d==2 then return H(am*0.7),O(1,H(i*1.5)),3+(F.T(ag)==3 and 4 or 0)+av.ADD[q]end
return H(am),i,q==5 and 3 or 0
end
local m=au(a);local aw=aa.roadClass(ag)local c8=aa.hexHours(m,aw>=2)
local i=O(1,D(b4.stepEnergy(o,4)*(m.kind=='car'and 0.35 or 0.6)))local az=m.kind=='car'and(aw==0 and aa.spec(m)[9]or 2)or m.kind=='cart'and 2 or 1
local q=a_(a);az=az+av.ADD[q]*0.5
return H(c8*60*({1,0.75,1.3})[d]*av.SLOW[q]),d==2 and i+1 or i,H(az*({1,0.8+av.FAST[q],0.4})[d]+(m.cond<4 and 4 or 0)),m.kind=='car'and(d==2 and 2 or 1)or 0
end
function w.town(a)local j=F.S(c.hero);local p=j and F.Cities()[j];return p and not p.ghost and j or nil end
local b7={{false,'a jar with something alive'},{false,'a letter with three seals'},{false,'a cake that must not be tilted'},{false,'spectacles for somebody\'s granny'},{false,'a violin without a case'}}
local function J(a,bi)w.cur=nil
if a.job and c.hero==a.to then
local bW=H(a.road-a.job.t);local r=bW<=0 and a.job.pay or bW<=60 and D(a.job.pay/2)or 0
c.person.cash=c.person.cash+r
local j=r==0 and h(false,'The parcel was so late that nobody waited for it. No pay.')or bW>0 and h(false,'The parcel was late. They paid half: ')..c.dollars(r)..'.'or h(false,'The parcel came on time: ')..c.dollars(r)..'.'
bi=(bi and bi..' 'or'')..j;c.log(h(false,'A parcel'),L(b7[a.job.k])..'. '..j)end
c.sel,c.center=c.hero,c.hero
aa.syncHere();F.updateRoutes()local j=F.S(c.hero)if j then c.Know.onArrive(j);c.Store.swapActiveTown(j);c.screen='place'else c.screen='map'end
if c.Story then c.Story.check()end
if bi then c.err=bi end
if c.Story and c.Story.pending then c.screen='story'end
end
function w.stop()local a=w.cur;if not a then return false end;return K.tx(function()J(a,a.msg);return true end)end
local function cf(o)if not o.alive and(o.deathCause==nil or o.deathCause=='exhaustion')then o.deathCause='road'end;if not o.alive then w.cur=nil end;return not o.alive end
function w.limit(a)return(a.m=='ride'and au(a)and au(a).kind=='car'and 24 or 22)*60 end
function w.go(d)local a,o=w.cur,c.person
if not a or a.ev then return false end
if a.broken then c.err=h(false,'First mend the vehicle.');return false end
local m=au(a);local ag=a.path[a.i+1]if a.m=='ride'then
if not m or m.cond<=0 then return w.stop()end
if m.kind=='car'and(m.fuel or 0)<=0 then c.err=h(false,'The tank is empty. Leave the car here and walk on, it will wait.');return false end
if m.kind=='boat'and not aa.shore(ag)then return K.tx(function()J(a,h(false,'On foot from here: the boat stays by the water.'));return true end)end
end
local am,i,az,c2=w.plan(a,d)local aU=(c.hour or 8)*60+(c.minute or 0)
if aU+am>w.limit(a)then c.err=h(false,'It is too late. You need a place for the night.');return false end
if o.energy-i<K.cfg.energyStop then c.err=h(false,'No strength left. Rest or stay for the night.');return false end
return K.tx(function()a.msg,a.sp,a.ask=nil,d,nil;a.road=(a.road or 0)+am
aU=aU+am;c.hour,c.minute=D(aU/60),D(aU%60)o.energy=O(0,o.energy-i)c.hero=ag;a.i=a.i+1
if m then m.hex=ag;if m.kind=='car'then m.fuel=O(0,m.fuel-c2)end end
c.Items.onHexEnter(ag);if m then aa.activeVid=m.id end;aa.syncHere()if az>0 and A(100)<=az then
if m and m.kind=='car'and m.cond>2 and c.Fix and a.i<#a.path and A(100)<=60 then c.Fix.breakdown(a)elseif m then m.cond=O(0,m.cond-2);a.msg=m.kind=='car'and h(false,'Something crunched and went its own way.')or h(false,'The axle creaked and sagged.')
if m.cond==0 then a.msg=h(false,'It goes no further. You have arrived, but not there.')elseif d==2 and A(100)<=12 then a.msg=a.msg..bs(a,{h=-6,hurt=1})end
else o.health=O(3,o.health-3);a.msg=h(false,'Haste, a stone, a knee. The stone is fine.')end
end
if a.i>=#a.path then J(a,a.msg);return true end
local j=w.town(a)if j and j~=a.seen then a.seen=j;a.msg=(a.msg and a.msg..' 'or'')..h(false,'You have entered the town of ')..F.title(F.Cities()[j])..'.'end
a.q=a.q+1
local db=aU>=20*60 and 8 or 0
if not c.noEvents and not a.broken and not j and A(100)<=a.q*9+db then
local ac=a1[a.m=='foot'and'foot'or'wheels'];local r=A(#ac);if r==a.last then r=r%#ac+1 end
a.ev,a.last,a.q=r,r,0
end
return true
end)end
function w.answer(d)local a=w.cur;local i=a and a.ev and a1[a.m=='foot'and'foot'or'wheels'][a.ev]
if not i then return false end
local E=i[d+1]if(E[2].c or 0)<0 and c.person.cash<-E[2].c then c.err=h(false,'You do not have that much.');return false end
if(E[2].r or 0)<0 and(c.person.rations or 0)<1 then c.err=h(false,'You have no rations.');return false end
return K.tx(function()local aw=not E[4]or A(100)<=ah(E[4][2]+(aj.s(E[4][1])-5)*6,8,95)local b=aw and E[2]or E[5]a.ev=nil;a.msg=L(aw and E[3]or E[6])..bs(a,b)..dq(b,a)if b.fix and c.Fix and a.m=='ride'and au(a)and au(a).kind=='car'then c.Fix.breakdown(a,b.fix)end
cf(c.person);return true
end)end
function w.rest()local a,o=w.cur,c.person
if not a or a.ev then return false end
if(c.hour or 8)>=21 then c.err=h(false,'Too late for a rest, time to sleep.');return false end
if o.energy>=96 and o.satiety>60 then c.err=h(false,'You are fresh and fed.');return false end
return K.tx(function()local bO=o.satiety<70 and(o.rations or 0)>0
if bO then o.rations=o.rations-1 end
bs(a,{t=60,e=9,s=bO and 40 or 0,st=-3})a.msg=bO and h(false,'A fire, a ration and an hour of quiet.')or h(false,'An hour on the grass. A cloud looked like your boss.');return true
end)end
local function dk(a)if w.town(a)then return nil,c.Trip and''or''end
if a.m=='ride'and au(a)and au(a).kind=='car'then return'ride'end
return c.person.tent and'tent'or'open'end
function w.night()local a,o=w.cur,c.person
if not a or a.ev then return false end
return K.tx(function()local cp=bM.newLedger(o)if(o.rations or 0)>0 and o.satiety<60 then o.rations=o.rations-1;o.satiety=ah(o.satiety+40,0,100)end
local bt=dk(a)c.pause(4)bM.passNight(cp,bt)if cf(o)then c.screen='bio_end';return true end
c.hour,c.minute=8,0
a.q=ak(a.q+2,6)a.msg=bt=='open'and h(false,'A night under the sky. The stars were good, the ground was not.')or bt=='tent'and h(false,'A night in the tent. Somebody walked around it and sighed.')or bt=='ride'and h(false,'A night on the back seat. You now have its shape.')or h(false,'A night under a roof.')
if(o.illness or 0)>=2 then a.msg=h(false,'You have fallen ill on the road. Find a doctor in the next town.')end
if(c.Biz and c.Biz.pendingEvent)or(c.Social and c.Social.pendingReq)or c.Scene.q[1]or(c.Events and c.Events.pending)or(c.Story and c.Story.pending)then bM.afterTurn(cp,false)end
return true
end)end
function w.fuel()local a=w.cur;local m=a and au(a)if not m then return false end
if m.kind=='car'and m.fuel<aa.tank(m)then
if not w.town(a)then c.err=h(false,'Petrol is sold only in towns.');return false end
elseif m.cond>=9 then c.err=h(false,'Everything is in order.');return false
elseif not w.town(a)and not c.Items.hasItem(9)then c.err=h(false,'On the road you mend with your own parts, and you have none.');return false end
local ao,G=aa.refuelOrRepair(m);if not ao then c.err=G else a.msg=h(false,'Done, you can go.')end
return ao
end
function w.onward()local a=w.cur
if not a then return false end
local di=a.seen
for Q=1,90 do
if not w.go(a.sp or 1)then break end
if w.cur~=a or a.broken or a.ev or a.msg or a.seen~=di or a_(a)~=a_(a,a.i)then break end
c.pause(3)end
return true
end
local function de(k,n)
local g,aY,d={},{},1
local bV={};for Q,a in ipairs(F.Cities()[n].cells)do bV[a]=true end;if F.Cities()[n].stop then bV[F.Cities()[n].stop]=true end
for Q,a in ipairs(F.Cities()[k].cells)do g[#g+1]=a;aY[a]=0 end
local bF=F.Cities()[k].stop;if bF and not aY[bF]then g[#g+1]=bF;aY[bF]=0 end
while g[d]do
local z=g[d];d=d+1
if bV[z]then local bb={};while z~=0 do table.insert(bb,1,z);z=aY[z]end;return bb end
for u=1,6 do local a8=F.near(z,u);if a8 and not aY[a8]and F.railed(z,a8)then aY[a8]=z;g[#g+1]=a8 end end
end
end
local function dl(k,n)local aI,aK=F.xy(k);local bj,bk=F.xy(n);local u=O(R(aI-bj),R(aK-bk));local o={}
for d=0,u do o[d+1]=1+H(aI+(bj-aI)*d/u)+H(aK+(bk-aK)*d/u)*c.cols end
return o
end
local cP={rail='train',air='plane',bus='bus',lift='lorry'}function w.roll(an,bw,aZ,dp)w.film=nil
if not c.canFilm or not c.person.alive or bw==aZ then return end
local k,n=F.S(bw),F.S(aZ);local U
if an=='rail'or an==nil then U=k and n and de(k,n)end
if not U and an~='air'then local p=n or-1;U=F.roadPath(bw,function(z)return z==aZ or F.S(z)==p end);if U and an==nil then an='bus'end end
if an=='air'or not U then U=dl(bw,aZ);if an~='air'then an=an or'bus'end end
if#U<3 then return end
local y={m=an or'rail',path=U,at=1,step=an=='air'and 2 or 1,from=k,to=n,err=c.err,t0=dp,t1=c.elapsed*24+(c.hour or 8),n=0}if#U>40*y.step then y.step=math.ceil(#U/40)end
y.ev=c.screen=='scene'and c.Scene.q[1]~=nil
w.film=y;c.err=nil
end
function w.tick()local y=w.film
if not y then return false end
y.wait=nil
local cj=D(#y.path/2)if y.ev and y.at+y.step>cj then y.ev=nil;y.at=O(1,cj);c.screen='scene';return true end
y.at=y.at+y.step
if y.at>=#y.path then return w.land()end
return true
end
function w.land()
local y=w.film;if not y then return false end
w.film=nil;c.err=y.err
local j=y.back or(F.S(c.hero)and'place'or'map')c.screen=y.ev and'scene'or j~='way'and j or F.S(c.hero)and'place'or'map'return true
end
function w.force(j)local y=w.film
if y then
if j=='way'then return nil end
if j=='scene'and not y.ev and c.Scene.q[1]then return nil end
if j~='scene'then y.back=j end
return'way'end
if w.cur and j~='way'and not(j=='hands'and w.cur.broken)then return'way'end
end
local function aQ(y)if y.wait then return end
y.wait=true
local ao,v=pcall(function()return ctx:after(y.m=='air'and 500 or 420,function()
if w.film~=y or not y.wait or c.task then y.wait=nil;return end
c.run(function()return c.ready(c.act(w.tick))end,false)end)end)y.hand=not ao or v==false
end
local function cF(U,W,bc,bC,aZ,cG)local ax=c.oy;c.oy=0
local ay=F.travel(U,W,bc);local b,e=ay(U[W])
if bc then local t,m=ay(aZ or U[#U]);local u=O(1,((t-b)^2+(m-e)^2)^0.5)for d=34,ak(u,420),22 do local k,n=b+(t-b)*d/u,e+(m-e)*d/u;local i,y=k+(t-b)*12/u,n+(m-e)*12/u;if k>2 and k<478 and i>2 and i<478 and n>90 and n<425 then for g=-1,1 do c.line(k,n+g,i,y+g)end end end end
if cG then av.paint(cG,86,428)end
local cC=bC=='hero'local q,B=cC and 23 or 30,cC and 27 or 18
c.cut(b-q,e-B-2,q*2,B*2);c.box(b-q,e-B-2,q*2,B*2);c.box(b-q+1,e-B-1,q*2-2,B*2-2);c.pic(bC,b,e-2)c.cut(0,0,480,84);c.cut(0,428,480,372);c.ink(0,428,480,3)
c.oy=ax
end
local function bx(b,e,c9,m,G)c.text(b,e,c9,130,15);c.box(b+120,e+2,98,12);local r=D(94*ah(m,0,G)/G);if r>0 then c.ink(b+122,e+4,r,8)end
end
N.add('way',{false,'The road'},{false,'Get there on foot or in your vehicle. Every move is one square of the map.'},
{false,'Choose a pace, calm or fast. Faster takes more strength, fuel and risk. "Rest" gives strength back in an hour, "Night" takes you to the morning. The weather is seen ahead: snow and ice are slower and more dangerous. In a town on the way you may refuel, mend or stay. "Go on" keeps the pace until a decision is needed.'},
{false,'On the road you meet people, beasts and weather. How it ends depends on your traits.'})local function c0(y)local bc=y.m=='air'local W=ak(y.at,#y.path)cF(y.path,W,bc,cP[y.m]or'bus')
local b_=(W-1)/O(1,#y.path-1)local B=D(y.t0+(y.t1-y.t0)*b_)%24
c.header((y.from and F.title(F.Cities()[y.from])or h(false,'The road'))..' - '..(y.to and F.title(F.Cities()[y.to])or''),h(false,'on the way, about ')..(B<10 and'0'or'')..B..':00')
c.box(16,440,448,18);c.ink(19,443,D(442*b_),12)local b8=bc and{{false,'Below lie fields like a quilt sewn by different people.'},{false,'You went round a cloud. It took offence.'},{false,'The stewardess hands out sweets and calm.'}}
or{{false,'Poles walk past the window, all of them the other way.'},{false,'Your neighbour lays out food as if for a week.'},{false,'At a crossing somebody waves to everyone at once.'},{false,'The road turned and the sun changed seats.'}}
c.wrap(L(b8[D(b_*#b8*0.999)+1]),474,444,26,3)if y.hand then c.btn(8,600,464,70,h(false,'Further'),w.tick)end
c.btn(8,680,464,66,h(false,'Arrive at once'),w.land)if not c.dry and not c.hostFilm and not y.hand then aQ(y)elseif c.hostFilm then y.wait=true end
end
local function cZ()if w.film then return c0(w.film)end
local a,o=w.cur,c.person
if not a then c.screen=F.S(c.hero)and'place'or'map';return end
if not a.ev and N.gate('way')then return end
local m=au(a)if a.m=='ride'and not m then a.m,a.v='foot',nil end
cF(a.path,a.i,false,a.m=='foot'and'hero'or m.kind=='car'and'call'or'lorry',nil,a_(a))c.header((a.m=='foot'and h(false,'On foot: ')or aa.name(m)..': ')..F.shortPlace(a.to),h(false,'squares left ')..#a.path-a.i..' · '..(#a.path-a.i)*10 ..h(false,' km'))
bx(16,418,h(false,'Energy'),o.energy,100);bx(246,418,h(false,'Food'),o.satiety,100)if m and m.kind=='car'then bx(16,440,h(false,'Fuel'),m.fuel,aa.tank(m))else c.text(16,440,h(false,'Rations: ')..(o.rations or 0),220,15)end
if m then bx(246,440,h(false,'Condition'),m.cond,10)else c.text(246,440,o.tent and h(false,'You have a tent')or h(false,'No tent'),220,15)end
c.line(14,462,466,462)local e=468
if a.ev then
local i=a1[a.m=='foot'and'foot'or'wheels'][a.ev]
c.wrap(L(i[1]),e,444,26,5)for d=1,2 do c.btn(8,630+(d-1)*66,464,60,L(i[d+1][1]),function()w.answer(d)end)end
return
end
N.mark('way',440,470)if a.msg then e=c.wrap(a.msg,e,414,20,3)+2 end
if a.broken and c.Fix then return c.Fix.panel(a,e,'way')end
if a.job then local r=H(a.job.t-(a.road or 0));c.text(16,e,r>=0 and h(false,'Parcel: you have ')..(r>=60 and D(r/60)..h(false,' h ')or'')..r%60 ..h(false,' min left')or h(false,'The parcel is late, minutes: ')..-r,414,18);e=e+22 end
local ag=a.path[a.i+1]local k={}if F.W(ag)then k[#k+1]=h(false,'water')elseif F.T(ag)==3 then k[#k+1]=h(false,'hills')end
if F.B(ag)==1 then k[#k+1]=h(false,'forest')end
if aa.roadClass(ag)>0 then k[#k+1]=h(false,'a road')else k[#k+1]=h(false,'no road')end
local j=F.S(ag);if j and not F.Cities()[j].ghost then k[#k+1]=F.title(F.Cities()[j])end
if e<534 then c.text(16,e,h(false,'Weather: ')..av.ahead(a.sky,a.i+1)..'.',414,18);e=e+22 end
if e<534 then c.text(16,e,h(false,'Ahead: ')..table.concat(k,', ')..'.',414,18)end
local P=a.m=='foot'and{{false,'Walk'},{false,'Fast'}}or{{false,'Steady'},{false,'Fast'},{false,'Slow'}}local cx=a.m=='foot'and{1,2}or{3,1,2}local q=#cx==2 and 230 or 152
for r,d in ipairs(cx)do
local b=8+(r-1)*(q+4);local am,i,az=w.plan(a,d)
c.card(b,556,q,78,function()w.go(d)end)c.bold(b+4,561,L(P[d]),q-8,20,true)c.text(b+4,587,(am>=60 and D(am/60)..h(false,' h ')or'')..(am%60>0 and am%60 ..h(false,' min')or'')..h(false,', energy ')..i,q-8,15,true)c.text(b+4,608,az>0 and h(false,'risk ')..az..'%'or h(false,'no risk'),q-8,15,true)
end
local cL=m and 113 or 152;local bl={{h(false,'Rest'),w.rest},{h(false,'Night'),w.night}}if m then bl[3]={m.kind=='car'and m.fuel<aa.tank(m)and h(false,'Petrol')or h(false,'Repair'),w.fuel}end
bl[#bl+1]={m and h(false,'Go on')or h(false,'Go on'),w.onward}
for d,n in ipairs(bl)do c.btn(8+(d-1)*(cL+4),640,cL,52,n[1],n[2])end
local p=w.town(a)if a.ask then
if e<534 then c.text(16,e,h(false,'To take along: ')..L(b7[a.ask.k])..'.',448,17)end
c.btn(244,698,228,50,h(false,'Take the parcel · ')..c.dollars(a.ask.pay),function()K.tx(function()a.job,a.ask=a.ask,nil;return true end)end)
end
c.btn(8,698,a.ask and 232 or 464,50,p and h(false,'Stay in ')..F.title(F.Cities()[p])or a.m=='ride'and h(false,'Leave the vehicle and get off')or h(false,'Leave the way'),w.stop)end
w.wx,w.apply=a_,bs
K.reg('way',{
reset=function()w.cur,w.film=nil,nil end,extra=function()return{c=w.cur}end,setExtra=function(b)w.cur,w.film=b.c,nil end,screens={way=cZ},})
end
