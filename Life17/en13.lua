local K=L17
do
local d=K.V
local D,ai,O,I,ah,R=K.math.fl,K.math.min,K.math.max,K.math.round,K.math.clamp,K.math.abs
local i=d.L
local G,bE,bi,ak,aa,f,C,N=d.World,d.Scene,d.Jobs,d.Odds,d.Hands,d.Pen,d.Iso,d.Rules
local w,H,J,A=aa.G,aa.act,aa.finish,bE.dice
local function L(m)return i(m[1],m[2])end
local ae,af,at=math.sin,math.cos,math.pi
w.cut={name={false,'An operation'},at={438,412}}N.add('cut',w.cut.name,{false,'Lead the patient through five steps: cut, open, remove the cause, sew, sew.'},
{false,'The big button does the next step. After a step vessels open: the more drops beside one, the more blood is lost each move. Tap a vessel to put a clamp on. Tap again to tie it, and the clamp is free. There are only two clamps.'},
{false,'No strength left: the patient gives in. No sleep left: they wake and weaken twice as fast. The more strength is left, the better.'})
local bY={{false,'the appendix'},{false,'the splinter'},{false,'the ulcer'},{false,'the stone'},{false,'the hernia'}}local cN={{false,'Cut the skin'},{false,'Open the muscle'},{false,'Remove '},{false,'Sew the muscle'},{false,'Sew the skin'}}
local aS={{-118,-44},{-44,-72},{44,-74},{118,-46},{-92,54},{0,76},{92,56}}function w.cut.new(a,Z)a.lv,a.case,a.blood,a.st,a.v,a.drip,a.ether,a.sleep,a.lost=Z,A(#bY),100,0,{},2,2,17+Z,0
for c=1,#aS do a.v[c]=0 end
a.s={}end
local function bM(a)local r=2;for c=1,#aS do if a.v[c]==2 then r=r-1 end end;return r end
w.cut.clamps=bM
local function ch(a)local r=0;for c=1,#aS do if a.v[c]==1 then r=r+a.s[c]*2 end end;return r+(a.sleep<=0 and 8 or 0)end
local function bu(a)local r=ch(a);a.blood=a.blood-r;a.lost=a.lost+r
if a.sleep>0 then a.sleep=a.sleep-1;if a.sleep==0 then a.msg=i(false,'The patient opened their eyes and asked how much longer.')end end
if a.blood>0 then return end
a.blood=0
if A(10)<=4 then if d.Politics then d.Politics.addFame(G.S(d.hero)or 1,-3)end;J(0,i(false,'The heart stopped. For a long time you sat in the corridor beside the patient\'s coat.'))
else J(0,i(false,'You had to close the wound and call the senior. The patient lived; so did you, but not at once.'))end
end
function w.cut.step(a)if a.st>=3 then for c=1,#aS do if a.v[c]==1 or a.v[c]==2 then d.err=i(false,'You cannot sew yet: first tie every vessel.');return end end end
a.st=a.st+1
if a.st==5 then J(a.blood>=70 and 3 or a.blood>=40 and 2 or 1,i(false,'The last stitch. The patient woke and asked for soup. No soup yet.'));return end
a.msg=nil
local r=({1,2,1,0})[a.st]+(a.st<4 and A(4)<a.lv and 1 or 0)
for Q=1,r do local a3={};for c=1,#aS do if a.v[c]==0 then a3[#a3+1]=c end end
if#a3>0 then local c=a3[A(#a3)];a.v[c]=1;a.s[c]=A(3)end end
bu(a)end
function w.cut.tap(a,c)if a.v[c]==1 then
if bM(a)==0 then d.err=i(false,'Both clamps are in use. Tie a vessel and one is free.');return end
a.v[c]=2;a.msg=i(false,'The clamp holds.')else a.v[c]=3;a.msg=i(false,'Tied.')end
bu(a)end
local function c6(a)local b,e=240,284;local j=a.st
local k,n=({[0]=0,122,140,140,122})[j],({[0]=0,26,62,62,24})[j]local function bS(o,g)local p={};for c=0,11 do local h=c/12*2*at;p[#p+1]=b+o*af(h);p[#p+1]=e+g*ae(h)*(R(af(h))>0.8 and 0.7 or 1)end;return f.soft(p,1)end
if j==2 or j==3 then
for h=-1,1,2 do for g=-1,1,2 do local aC=b+g*62
f.shape({aC-5,e+h*44,aC+5,e+h*44,aC+5,e+h*112,aC-5,e+h*112},2);f.shape({aC-15,e+h*112,aC+15,e+h*112,aC+15,e+h*119,aC-15,e+h*119},1)end end
if j==2 then
local c=a.case
if c==1 then f.shape({b-8,e+4,b+14,e-4,b+40,e+4,b+56,e+20,b+48,e+28,b+30,e+14,b+8,e+10,b-4,e+14},3,2)
elseif c==2 then f.shape({b-20,e+18,b-2,e-24,b+8,e-8,b+26,e-18,b+12,e+22},4)elseif c==3 then for g=0,4 do f.ball(b+af(g*1.26)*13,e+ae(g*1.26)*9,2)end;f.ball(b,e,24,2,17)elseif c==4 then f.ball(b+4,e+2,17,3);else f.shape({b-26,e+6,b-14,e-18,b+12,e-20,b+28,e-2,b+18,e+18,b-10,e+20},3,2)end
end
for g=-2,2 do local S=b+g*44;f.shape({S-30,e+26,S-26,e+2,S,e-10+g%2*8,S+26,e+4,S+30,e+28,S,e+38},3,2)end
for g=-1,1 do local S=b+g*50;f.shape({S-32,e-8,S-24,e-34,S+4,e-42,S+30,e-30,S+32,e-6,S,e+2},3,2)end
end
if j>0 then
if j==4 then for c=-4,4 do local S=b+c*24;f.path({S-5,e-13,S+5,e+13});f.path({S+5,e-13,S-5,e+13})end;f.path({b-110,e,b-40,e+2,b+40,e-2,b+110,e})end
f.shape(bS(k,n),j==1 and 4 or j==4 and 2 or 1)f.shape(bS(k+7,n+7),2);f.shape(bS(k+16,n+15),4)else for c=0,11 do local t=b-118+c*21;f.path({t,e+ae(c*0.6)*2,t+11,e+ae(c*0.6+0.3)*2})end end
for h=-1,1,2 do f.path({b+h*30,e-104,b+h*80,e-98,b+h*128,e-80,b+h*164,e-50});f.path({b+h*150,e+70,b+h*176,e+40,b+h*186,e+8})end
f.shape(f.oval(b,e,208,122,26),2)for c=0,43 do local h=c/44*2*at;local u=1.06+c%3*0.07;f.path({b+af(h)*212,e+ae(h)*126,b+af(h+0.04)*212*u,e+ae(h+0.04)*126*(u+0.03)})end
f.mark(f.oval(b,e,216,129,26))C.hatch(8,152,472,152,472,418,8,418,12);f.box(8,152,463,266)
end
function w.cut.draw(a,e)d.bar(e-4,i(false,'Strength'),a.blood,100);d.bar(e+26,i(false,'Sleeps, moves'),a.sleep,20)local E=d.oy
f.show('cut'..a.st..a.case,8,152,471,418,function()c6(a)end)d.oy=0
for c,j in ipairs(aS)do if a.v[c]>0 then
local b,s=240+j[1],284+j[2]for g=-20,20,2 do local q=I((1-(g/22)^2)^0.5*27);d.cut(b-q,s+g,q*2,2)end
for g=0,4 do d.g:polyline({b-25,s-7+g,b-8,s-3+g,b+6,s-1+g,b+25,s+5+g})end
for g=0,2 do d.g:polyline({b-4,s-2+g,b+4,s-11+g,b+12,s-15+g});d.g:polyline({b+4,s+2+g,b-3,s+10+g,b-10,s+13+g})end
if a.v[c]==1 then
for g=0,1 do local o={};for h=0,24 do o[#o+1]=I(b+af(h*at/12)*(29+g));o[#o+1]=I(s+ae(h*at/12)*(22+g))end;d.g:polyline(o)end
for g=1,a.s[c]do local k=b+(g-(a.s[c]+1)/2)*15;d.cut(k-7,s+23,14,20);for u=0,7 do local q=u<5 and 2+u*2 or 14-u;d.ink(k-D(q/2),s+25+u*2,q,2)end end
elseif a.v[c]==2 then
for g=0,2 do d.line(b-12+g,s-26,b+5+g,s+10);d.line(b+12+g,s-26,b-5+g,s+10)end
for h=-1,1,2 do local o={};for u=0,8 do o[#o+1]=I(b+h*15+af(u*0.7854)*7);o[#o+1]=I(s-32+ae(u*0.7854)*7)end;d.g:polyline(o)end
else for g=-2,2 do d.line(b+g*2-2,s-9,b+g*2+2,s+9)end end
if a.v[c]<3 then d.hit(b-34,s-30,68,62,H(function()w.cut.tap(a,c)end),'vessel '..c)end
end end
d.oy=E
e=408
local r=ch(a)d.wrap((a.msg and a.msg..' 'or'')..(r>0 and i(false,'Lost each move: ')..r..'. 'or'')..i(false,'Free clamps: ')..bM(a)..'.',e,412,22,2)
local j=cN[a.st+1]d.btn(8,462,464,66,a.st+1 ..i(false,' of 5. ')..L(j)..(a.st==2 and L(bY[a.case])or''),H(function()w.cut.step(a)end))d.btn(8,536,228,60,i(false,'Drip · ')..a.drip,H(function()if a.drip>0 then a.drip=a.drip-1;a.blood=ai(100,a.blood+20);a.msg=i(false,'The cheeks grew pink.');bu(a)else d.err=i(false,'No drips left.')end end))
d.btn(244,536,228,60,i(false,'Ether · ')..a.ether,H(function()if a.ether>0 then a.ether=a.ether-1;a.sleep=ai(20,a.sleep+5);a.blood=a.blood-4;a.msg=i(false,'Even breath, a fainter pulse.');bu(a)else d.err=i(false,'The ether has run out.')end end))
d.text(16,604,i(false,'Drip: strength +20. Ether: sleep +5 moves, strength -4.'),448,17)end
w.tune={name={false,'A melody'},at={440,67}}N.add('tune',w.tune.name,{false,'Repeat the melody. It grows: three notes at first, then the same ones and one more.'},
{false,'Numbered balls stand right above the keys: 1 is pressed first, 2 second. Remember and play. You may look again.'},
{false,'The fourth mistake ends the concert. No mistakes and no second looks make it brilliant.'})local bk={{false,'Do'},{false,'Re'},{false,'Mi'},{false,'Fa'},{false,'Sol'}}
function w.tune.new(a,Z)a.q,a.n,a.last,a.bad,a.peek,a.put,a.look={},3,({5,6,7})[Z],0,0,{},1
local c=A(5);for z=1,a.last do a.q[z]=c;local j=A(4)==1 and 2 or 1;c=c+(A(2)==1 and j or-j);if c<1 then c=1+j elseif c>5 then c=5-j end end
end
local function c7()
for h=-1,1,2 do local b=240+h*222
f.shape({b-3,128,b,118,b+3,128,b,133},1,1);f.solid(b-3,135,6,20);f.shape({b-9,151,b+9,151,b+5,158,b-5,158},3);f.path({b,158,b,168,b-h*6,172})end
for c=0,4 do local b=54+c*93;f.path({b,136,b,356})end
f.box(22,130,436,228);f.box(17,126,446,237)
f.lines(8,120,464,6,2);f.box(8,116,464,11)f.lines(8,364,464,12,2);f.box(8,363,464,14)end
function w.tune.draw(a,e)d.text(16,e-4,i(false,'Notes: ')..a.n..i(false,' of ')..a.last..i(false,' · mistakes ')..a.bad..i(false,' of 3'),400,19)
f.show('piano',8,114,471,380,c7)local E=d.oy;d.oy=0
local ab=a.look and a.q or a.put;local r=a.look and a.n or#a.put
local aw,a9
for c=1,r do
local b,s=54+(ab[c]-1)*93,152+D((c-1)*190/O(1,a.n-1))if aw then local v=O(1,((b-aw)^2+(s-a9)^2)^0.5);local k,n=(b-aw)/v,(s-a9)/v;for g=18,v-22,9 do d.line(aw+k*g,a9+n*g,aw+k*(g+4),a9+n*(g+4))end end
for g=-15,15 do local q=I((1-(g/16)^2)^0.5*16);d.ink(b-q,s+g,q*2,1)end
for g=-11,11 do local q=I((1-(g/12)^2)^0.5*12);d.cut(b-q,s+g,q*2,1)end
d.bold(b-15,s-12,tostring(c),30,20,true)aw,a9=b,s
end
d.oy=E
e=362
for c=1,5 do local b=8+(c-1)*93
d.box(b,e,92,178);d.box(b+1,e+1,90,176);if c>1 and c~=4 then d.ink(b-23,e,45,96)end
d.bold(b,e+140,L(bk[c]),92,21,true)if not a.look then d.hit(b,e,92,178,H(function()local z=#a.put+1
if a.q[z]~=c then
a.bad=a.bad+1;a.put,a.look={},1;a.note=i(false,'Wrong one: after number ')..z-1 ..i(false,' comes ')..L(bk[a.q[z]])..'.'
if a.bad>3 then J(0,i(false,'The public clapped before you had finished. Out of politeness.'))end
return
end
a.put[z]=c;a.note=nil
if z==a.n then
if a.n==a.last then local h=a.bad+a.peek;J(h==0 and 3 or h<=2 and 2 or 1,h<=2 and i(false,'The last note still hangs under the ceiling and listeners stand in the doorway.')or i(false,'The melody did not know itself at once. But it did.'))
else a.n,a.put,a.look,a.note=a.n+1,{},1,i(false,'Right! Now one note longer.')end
end
end),i(false,'key ')..c)end
end
d.text(16,546,a.note or a.look and i(false,'Remember the order by the numbers.')or i(false,'Notes played: ')..#a.put..i(false,' of ')..a.n,448,19)
if a.look then d.btn(8,578,464,70,i(false,'I have it, I play'),H(function()a.look,a.note=nil,nil end))else d.btn(8,578,464,70,i(false,'Look once more'),H(function()a.look,a.put,a.peek=1,{},a.peek+1 end))end
end
w.quiz={name={false,'The seating'},at={440,67}}
N.add('quiz',w.quiz.name,{false,'Seat six people so that every wish comes true.'},{false,'Tap one person, then another: they change places. Next to means beside, in front or behind, never across. A black mark by a wish: it has come true.'},
{false,'As soon as all are content the job is done. The fewer moves the better, and after the fourteenth patience runs out.'})local bD={{false,'Peter'},{false,'Vera'},{false,'Luke'},{false,'Nina'},{false,'Thomas'},{false,'Ada'}}
local function b4(k,n)local b,e,t,m=(k-1)%3,D((k-1)/3),(n-1)%3,D((n-1)/3);return R(b-t)+R(e-m)==1 end
local function bV(V,o)for c=1,6 do if V[c]==o then return c end end end
local function bt(V,q)local j=bV(V,q[1])if q[2]==1 then return b4(j,bV(V,q[3]))elseif q[2]==2 then return not b4(j,bV(V,q[3]))elseif q[2]==3 then return j<=3 elseif q[2]==4 then return j>3 elseif q[2]==5 then return j%3==1 else return j%3==0 end
end
local function bp(V,ab)local r=0;for Q,q in ipairs(ab)do if bt(V,q)then r=r+1 end end;return r end
w.quiz.content=bp
local function bO()local ab,E={1,2,3,4,5,6},{};for c=1,6 do E[c]=table.remove(ab,A(#ab))end;return E end
function w.quiz.new(a,Z)
local c9,ab=bO(),{}local dm=bO()for c=1,Z+3 do local o=dm[c]for Q=1,30 do
local p=A(6);if p>2 and A(2)==1 then p=A(2)end
local q={o,p,p<=2 and(o+A(5)-1)%6+1 or nil}local cx;for Q,g in ipairs(ab)do if g[2]<=2 and g[3]==o and g[1]==q[3]then cx=true end end
if not cx and bt(c9,q)then ab[#ab+1]=q;break end
end
end
a.w,a.n,a.seed=ab,0,A(900)for Q=1,60 do a.at=bO();if bp(a.at,ab)<=#ab-3 then break end end
end
function w.quiz.swap(a,c)if not a.pick then a.pick=c;return end
if a.pick==c then a.pick=nil;return end
a.at[c],a.at[a.pick]=a.at[a.pick],a.at[c];a.pick=nil;a.n=a.n+1
if bp(a.at,a.w)==#a.w then J(a.n<=5 and 3 or a.n<=9 and 2 or 1,i(false,'Everyone is seated and smiles at each other. Nobody looked away in the photograph.'))elseif a.n>=14 then J(0,i(false,'The guests got tired of changing seats and went to stand in the corridor. They are happy there.'))end
end
function w.quiz.draw(a,e)d.text(16,e-4,i(false,'Window'),90,18);d.text(110,e-4,i(false,'Moves: ')..a.n..i(false,' of 14'),220,18,true);d.text(340,e-4,i(false,'Door'),88,18,true)e=e+28
for c=1,6 do
d.pause(3)local o=a.at[c];local b,s=8+(c-1)%3*156,e+D((c-1)/3)*162
local cB,an=false,true
for Q,q in ipairs(a.w)do if q[1]==o then cB=true;if not bt(a.at,q)then an=false end end end
d.card(b,s,152,156);if a.pick==c then for g=2,5 do d.box(b+g,s+g,152-g*2,156-g*2)end end
d.Face.coarse=true;d.Face.who(b+30,s+12,0.951,{name='guest '..a.seed..' '..o,fem=o%2==0,age=20+(a.seed+o*37)%50,craftId=11},cB and(an and 1 or 2)or nil);d.Face.coarse=nil
d.cut(b+6,s+124,140,26);d.bold(b+6,s+125,L(bD[o]),140,19,true)d.hit(b,s,152,156,H(function()w.quiz.swap(a,c)end),'seat '..c)end
e=e+332
local cO={{false,'next to: '},{false,'not next to: '},{false,'in the front row'},{false,'in the back row'},{false,'by the window'},{false,'by the door'}}
for c,q in ipairs(a.w)do
local s=e+(c-1)*27;d.box(18,s+3,16,16);if bt(a.at,q)then d.ink(20,s+5,12,12)end
d.text(44,s,L(bD[q[1]])..': '..L(cO[q[2]])..(q[3]and L(bD[q[3]])or''),420,19)end
e=e+#a.w*27+8
d.btn(8,O(e,600),464,54,i(false,'Let them sit like this'),H(function()local ac=#a.w-bp(a.at,a.w);J(ac==1 and 1 or 0,ac==1 and i(false,'One guest sighed all evening. The rest were content.')or i(false,'In half an hour they all changed seats by themselves, loudly.'))end))
end
w.lock={name={false,'A lock'},at={440,67}}N.add('lock',w.lock.name,{false,'Lift every pin exactly to the line. Once in place it clicks and turns black.'},{false,'Choose a pin and push it by 1, 2 or 3. The word below tells how far it is: "tight" 1 or 2, "springy" 3 or 4, "easy" 5 and more. Push too far and the pin falls back.'},
{false,'If the moves run out before all the pins are set, you will be heard. The sooner it opens, the better.'})function w.lock.new(a,Z)local r=2+Z;a.a,a.s,a.on={},{},1
for c=1,r do a.a[c]=3+A(6);a.s[c]=0 end
a.left=r*3+4-Z+(ak.s(3)>=7 and 1 or 0)+(ak.has('pick')and 2 or 0)end
function w.lock.push(a,r)local c=a.on
if a.s[c]==a.a[c]then d.err=i(false,'This pin is set. Choose another.');return end
a.s[c]=a.s[c]+r;a.left=a.left-1
local aA=true
if a.s[c]>a.a[c]then a.s[c]=0;a.left=a.left-1;a.msg=i(false,'Too hard: the pin fell and it was heard.')elseif a.s[c]==a.a[c]then a.msg=i(false,'Click! The pin is set.')else a.msg=nil end
for g=1,#a.a do if a.s[g]~=a.a[g]then aA=false end end
if aA then J(a.left>=3 and 3 or a.left>=1 and 2 or 1,i(false,'A click, quiet and polite. It is open.'));return end
if a.left<=0 then J(0,i(false,'A light came on behind the door. The pick stayed in the lock, you in the lane.'));return end
if a.s[c]==a.a[c]then for g=1,#a.a do if a.s[g]~=a.a[g]then a.on=g;break end end end
end
function w.lock.word(a,c)local v=a.a[c]-a.s[c];return v==0 and i(false,'set')or v<=2 and i(false,'tight')or v<=4 and i(false,'springy')or i(false,'easy')end
local function cP(r)
local q=D(400/r)for c=1,r do local b=40+(c-0.5)*q;f.box(b-21,138,42,226)end
for h=-1,1,2 do f.ball(240+h*208,134,6,2);f.ball(240+h*208,366,6,2)end
f.shape({60,388,300,384,312,376,320,384,316,392,60,396},2);f.shape({320,380,440,376,462,384,462,396,440,402,320,398},4,1)
f.slope(20,122,440,252,7);f.box(20,122,440,252);f.box(14,116,452,264)end
function w.lock.draw(a,e)local r=#a.a;local q=D(400/r)d.text(16,e-4,i(false,'Moves left: ')..a.left,400,20)f.show('lock'..r,8,114,471,404,function()cP(r)end)
local E=d.oy;d.oy=0
for c=1,r do
local b=40+D((c-0.5)*q);local an=a.s[c]==a.a[c]local c4=346-D(a.s[c]*110/(an and a.a[c]or O(a.a[c]+1,10)))local W=c4-46
local o,bQ={},false
for g=0,7 do local s=142+(W-144)*g/7;o[#o+1]=b+(bQ and 13 or-13);o[#o+1]=I(s);bQ=not bQ end;d.g:polyline(o)
if an then d.ink(b-15,W,30,360-W);d.cut(b-15,234,30,2)else d.cut(b-15,W,30,360-W);for g=0,1 do d.box(b-15+g,W+g,30-g*2,360-W-g*2)end;for g=W+8,352,8 do d.line(b+2,g,b+12,g)end end
if a.on==c and not an then d.g:polyline({b-8,372,b,364,b+8,372,b-8,372});d.ink(b-2,370,4,12)end
d.hit(b-34,110,68,262,H(function()a.on=c end),'pin '..c)end
for g=0,1 do for b=24,452,12 do d.line(b,234+g,b+7,234+g)end end
d.oy=E
for c=1,r do local b=40+D((c-0.5)*q);if a.on==c then d.box(b-40,394,80,30)end;d.bold(b-42,398,w.lock.word(a,c),84,18,true)end
d.wrap(a.msg or(ak.has('eye')or ak.s(6)>=7)and a.a[a.on]>a.s[a.on]and i(false,'Your fingers tell you: left to go ')..(a.a[a.on]-a.s[a.on])..'.'or i(false,'The dashed line: lift the pin up to it.'),434,444,22,2)
for c,p in ipairs({{false,'Gently · 1'},{false,'Evenly · 2'},{false,'Hard · 3'}})do d.btn(8+(c-1)*156,486,152,76,L(p),H(function()w.lock.push(a,c)end))end
d.btn(8,572,464,56,i(false,'Give up'),H(function()a.quit=1;J(0,i(false,'The lock kept its opinion.'))end))
end
w.safe={name={false,'A safe'},at={440,67}}N.add('safe',w.safe.name,{false,'Find three numbers on the dial, then carry off as much as you dare.'},{false,'Tap the marks and listen. A sign stays by each mark: three arcs mean the right number is next to it, two mean near, one means rather far, a dot means silence. When the door opens take bags: every new one raises the risk of an alarm.'},
{false,'No tries left: the watchman comes. If the alarm rings, you fight your way out with what you hold.'})local ay=16
function w.safe.new(a,Z)a.left,a.i,a.t,a.bags=16-Z+(ak.has('pick')and 2 or 0),1,{},0;a.a=A(ay)end
local function b3(k,n)local v=R(k-n);return ai(v,ay-v)end
w.safe.away=b3
function w.safe.listen(a,c)if a.t[c]then return end
local v=b3(c,a.a);a.left=a.left-1
if v==0 then
a.i=a.i+1;a.t={};a.msg=a.i<=3 and i(false,'Click! The dial turns the other way. Find the next number.')
if a.i>3 then a.open=1;a.msg=i(false,'The door opened. Bags inside, silence outside.')else a.a=(a.a+2+A(ay-5))%ay+1 end
return
end
a.t[c]=v==1 and 3 or v<=3 and 2 or v<=5 and 1 or 4
a.msg=({i(false,'Dull, rather far.'),i(false,'Clear. Somewhere near.'),i(false,'It rings! Right beside.'),i(false,'Silence.')})[a.t[c]]
if a.left<=0 then a.msg=nil;J(0,i(false,'The watchman came to see who turns the dial so patiently.'))end
end
function w.safe.risk(a)return O(1,4+a.bags*9-ai(4,O(0,a.left)))end
local function cy(cq)
local b,e=240,294
if cq then
for c=0,5 do local k,n=176+c%3*62,372-D(c/3)*66;f.path({k-8,n-14,k+8,n-14});f.shape({k-22,n+20,k-26,n,k-14,n-20,k-8,n-28,k+8,n-28,k+14,n-20,k+26,n,k+22,n+20},c%2==0 and 3 or 2,1)end
f.lines(128,396,220,24,3);f.box(124,150,228,272)
f.ball(420,284,10,1,26);f.shape({360,128,452,150,452,424,360,444},4);f.box(112,138,252,296)else
f.ball(b,e,12,1);for c=0,3 do local k=c*at/2+0.4;f.limb(b,e,5,b+af(k)*46,e+ae(k)*46,4,2);end
f.ball(b,e,56,3);f.ball(b,e,62,2)for c=1,ay do local k=(c-1)/ay*2*at-at/2;f.path({b+af(k)*64,e+ae(k)*64,b+af(k)*76,e+ae(k)*76})end
f.ball(b,e,80,2);f.ball(b,e,148,2)for c=0,3 do f.ball(c%2==0 and 60 or 420,c<2 and 142 or 446,8,3)end
end
if not cq then f.slope(36,124,408,340,9)end
f.box(36,124,408,340);f.box(28,116,424,354)end
function w.safe.draw(a,e)local E=d.oy
if a.open then
d.text(16,e-4,i(false,'Bags in hand: ')..a.bags,400,20)
f.show('vault',8,114,471,472,function()cy(true)end)d.wrap(a.msg or i(false,'One more? It is still quiet outside.'),462,444,24,2)if a.bags<6 then d.btn(8,516,464,70,i(false,'Take a bag · alarm ')..w.safe.risk(a)..'%',H(function()
local u=w.safe.risk(a);a.bags=a.bags+1;a.msg=nil
if A(100)<=u then a.alarm=1;J(1,i(false,'The bell rang down the whole street. You had to run with what you held.'))end
end))end
d.btn(8,594,464,60,i(false,'Enough, we leave'),H(function()J(a.bags>=4 and 3 or a.bags>=2 and 2 or a.bags==1 and 1 or 0,a.bags>0 and i(false,'You closed the door behind you. In the morning the cashier long wondered what was wrong.')or i(false,'Opened, looked and closed. An excursion.'))end))
return
end
d.text(16,e-4,i(false,'Number ')..a.i..i(false,' of 3 · tries ')..a.left,400,20)f.show('safe',8,114,471,472,function()cy()end)d.oy=0
for c=1,ay do
local k=(c-1)/ay*2*at-at/2;local b,s=I(240+af(k)*114),I(294+ae(k)*114)
local p=a.t[c]if p then
d.cut(b-17,s-15,34,30)if p==4 then d.ink(b-3,s-3,6,6)else for g=1,p do for h=0,1 do local o={};for u=-3,3 do o[#o+1]=I(b-12+af(u*0.3)*(g*8+h));o[#o+1]=I(s+ae(u*0.3)*(g*8+h))end;d.g:polyline(o)end end;d.ink(b-14,s-2,4,4)end
else d.text(b-18,s-10,tostring(c*5),36,18,true)end
d.hit(b-21,s-21,42,42,H(function()w.safe.listen(a,c)end),'mark '..c)end
d.oy=E
d.wrap(a.msg or i(false,'Put your ear to it and turn: tap any mark.'),462,444,24,2)d.btn(8,594,464,60,i(false,'Leave while it is quiet'),H(function()a.quit=1;J(0,i(false,'The safe kept the money.'))end))
end
w.shelf={name={false,'The shop'},at={440,67}}N.add('shelf',w.shelf.name,{false,'Take the dearer things from the stands and leave by the door. You are in black, at the door.'},
{false,'Tap a neighbouring square. One step of yours, one of his. Shaded squares are those he sees; racks block his view. The line above tells what he will do next: walk, stand or turn round. A coin distracts him for three moves.'},
{false,'Seen a second time: you leave through the police station. The dearer the loot, the better.'})local bj={{'......','.##.#.','......','.#.##.','......','..D...'},{'......','.#.##.','......','.##.#.','......','...D..'}}
local bF={{{false,'cheese'},1},{{false,'a tin of coffee'},2},{{false,'a clock'},3},{{false,'a casket'},5}}local function bd(a,b,e)local u=bj[a.m][e];return not u or b<1 or b>6 or u:sub(b,b)=='#'or e==6 and u:sub(b,b)~='D'end
local function cA(z)z=(z-1)%18+1;if z<=5 then return z,1 elseif z<=9 then return 6,z-5 elseif z<=14 then return 6-(z-10),5 else return 1,5-(z-15)end end
local function by(a)local b,e=cA(a.o);local t,m=cA(a.o+a.d);local a1,a2=t-b,m-e;local a7={}if a.blind==0 then for c=1,3+a.seen do local k,n=b+a1*c,e+a2*c;if bd(a,k,n)or n>5 then break end;a7[k*10+n]=true end end
return a7,b,e,a1,a2
end
local function cv(a)
if a.blind>0 then a.blind=a.blind-1 elseif a.nx==1 then a.o=(a.o+a.d-1)%18+1 elseif a.nx==3 then a.d=-a.d end
local u=A(100);a.nx=u<=6+a.lv*4 and 3 or u<=16+a.lv*6 and 2 or 1
end
w.shelf.sees,w.shelf.wall,w.shelf.THING=by,bd,bF
function w.shelf.new(a,Z)a.lv,a.m,a.o,a.d,a.nx,a.blind,a.g,a.bag,a.sum,a.seen,a.coin,a.n=Z,A(2),5+A(3),1,1,0,{},0,0,0,2+(ak.has('soft')and 1 or 0),0
a.x,a.y=bj[a.m][6]:find('D'),6
local cp,ca={13,33,43,63,23,53},{11,61,31,41,21,51}for c=1,2 do a.g[table.remove(cp,A(#cp))]=c end
for c=3,4 do a.g[table.remove(ca,A(#ca))]=c end
end
local function cu(a)local m,b,e=by(a)if a.y==6 or not(m[a.x*10+a.y]or b==a.x and e==a.y)then return end
if ak.hit(ah(6+(ak.s(3)-5)*4+(ak.has('soft')and 12 or 0),0,40))then d.err=i(false,'He looked straight at you and thought of taxes.');return end
a.seen=a.seen+1;d.err=i(false,'"Looking for something?" You study the soap.')
if a.seen>=2 then d.err=nil;J(0,i(false,'"And now the pockets, please." The shop closed for stock-taking with you inside.'))end
end
function w.shelf.go(a,k,n)if R(k-a.x)+R(n-a.y)~=1 or bd(a,k,n)then return end
local Q,aW,av=by(a)if aW==k and av==n then d.err=i(false,'The owner stands there. Better not push.');return end
a.x,a.y,a.n=k,n,a.n+1
local T=k*10+n;local c=a.g[T]if c then a.g[T]=nil;a.bag=a.bag+1;a.sum=a.sum+bF[c][2];d.err=i(false,'In your pocket now: ')..L(bF[c][1])..'.'end
if n==6 and a.bag>0 then d.err=nil;J(a.sum>=9 and a.seen==0 and 3 or a.sum>=5 and 2 or 1,i(false,'The bell on the door rang, you held the door for a lady. Out.'));return end
cv(a);cu(a)
end
local function dk(c,t,m)local b,e=C.P(t,m,13)if c==1 then f.ball(b-2,e-4,1.4);f.ball(b+5,e-3,1.2);f.shape({b-11,e,b+10,e,b+10,e-8,b-11,e-1},2)elseif c==2 then f.lines(b-6,e-11,12,5,2);f.box(b-7,e-16,14,16);f.solid(b-8,e-18,16,2)elseif c==3 then f.path({b,e-11,b,e-16,b,e-11,b+4,e-10});f.ball(b,e-11,7,2);f.shape({b-11,e,b-10,e-14,b,e-23,b+10,e-14,b+11,e},1)
else f.ball(b,e-6,2);f.shape({b-12,e-9,b-9,e-16,b+9,e-16,b+12,e-9},4);f.box(b-12,e-9,24,9)end
C.flat(t-0.27,m-0.27,t+0.27,m+0.27,13,0);C.walls(t-0.27,m-0.27,t+0.27,m+0.27,0,13,{dark=3})end
local function dd(t,m)for c=1,5 do local p=c/6;C.line({t+p,m+0.08,0,t+p,m+0.92,0})end
end
function f.board(q,B,az)for c=0,q do C.line({c,0,0,c,B,0})end;for c=0,B do C.line({0,c,0,q,c,0})end
local k,n={C.P(0,0,0)},{C.P(q,0,0)};local h={C.P(0,B,0)}f.path({h[1],h[2],h[1],h[2]-az,k[1],k[2]-az,n[1],n[2]-az,n[1],n[2]});f.path({k[1],k[2],k[1],k[2]-az})
C.hatch(k[1],k[2]-az,n[1],n[2]-az,n[1],n[2]-az+6,k[1],k[2]-az+6,5)end
function w.shelf.draw(a,e)local db,aW,av,a1,a2=by(a)d.text(16,e-4,i(false,'Things in pocket: ')..a.bag..i(false,' · seen ')..a.seen..i(false,' of 2'),410,18)
d.bold(16,e+20,a.blind>0 and i(false,'The owner looks for the coin, moves: ')..a.blind or i(false,'The owner will ')..({i(false,'walk on.'),i(false,'stand still.'),i(false,'turn round!')})[a.nx],410,19)
local T='shop'..a.m..a.x..a.y..':'..a.o..a.d..a.blind..a.seen;for c in pairs(a.g)do T=T..','..c end
f.show('shop'..a.n..':'..#T..T:sub(1,22),4,134,475,492,function()local X={}for n=1,6 do for k=1,6 do local cQ=bj[a.m][n]:sub(k,k)local ce=k*10+n
if k==a.x and n==a.y then X[#X+1]={k+n+0.2,1,k,n}end
if k==aW and n==av then X[#X+1]={k+n+0.1,2,k,n}end
if n<6 and cQ=='#'then X[#X+1]={k+n,3,k,n}elseif a.g[ce]then X[#X+1]={k+n,4,k,n,a.g[ce]}end
end end
table.sort(X,function(o,g)if o[1]~=g[1]then return o[1]>g[1]end;return o[3]>g[3]end)
for Q,p in ipairs(X)do
local t,m=p[3]-0.5,p[4]-0.5;local b,l=C.P(t,m,0)if p[2]==1 then f.man(b,l+5,50,{coat=1,hat='cap'})elseif p[2]==2 then f.man(b,l+5,54,{coat=2,legs=1,belt=true,face=(a1-a2)<0 and-1 or 1,back=a1+a2<0,arms={22,60,-14,46}})elseif p[2]==3 then
for g=0,2 do C.round(t-0.28+g*0.28,m-0.1+g%2*0.2,5,g%2==0 and 4 or 3,34,44+g%2*5)end
C.flat(t-0.44,m-0.4,t+0.44,m+0.4,34,0)for g=1,2 do C.line({t-0.44,m+0.4,g*11,t+0.44,m+0.4,g*11});for h=0,4 do local k,n=C.P(t-0.36+h*0.18,m+0.4,g*11);f.box(k-2,n-6-h%2*2,4,5+h%2*2)end end
C.walls(t-0.44,m-0.4,t+0.44,m+0.4,0,34,{dark=3})else dk(p[5],t,m)end
end
for c in pairs(db)do dd(D(c/10)-1,c%10-1)end
local v=bj[a.m][6]:find('D');C.line({v-0.85,5.15,0,v-0.15,5.15,0,v-0.15,5.85,0,v-0.85,5.85,0,v-0.85,5.15,0});for g=1,4 do C.line({v-0.85+g*0.14,5.2,0,v-0.85+g*0.14,5.8,0})end
C.line({v-1,5,0,v-1,6,0,v,6,0,v,5,0})for g=0,2 do local k,n=C.P(1+g*1.8,0,26);local h,y=C.P(2.2+g*1.8,0,26);for u=0,4 do local j,s=k+(h-k)*(u+0.5)/5,n+(y-n)*(u+0.5)/5;f.box(j-3,s-9-u%2*3,6,9+u%2*3)end;f.path({k,n,h,y});f.path({k,n+2,h,y+2})end
for g=0,1 do local k,n=C.P(0,1+g*2.2,20);local h,y=C.P(0,2.3+g*2.2,20);f.path({k,n,h,y,h,y-30,k,n-30,k,n,(k+h)/2,(n+y)/2,(k+h)/2,(n+y)/2-30});f.path({k,n-15,h,y-15})end
f.board(6,5,62)end,{38,23,240,206})local E=d.oy;d.oy=0
for c=1,4 do local k,n=a.x+({1,-1,0,0})[c],a.y+({0,0,1,-1})[c]
if not bd(a,k,n)then local b,s=240+(k-n)*38,206+(k+n-1)*23;d.hit(b-37,s-22,74,44,function(o,g)if o then local j,p=(o-240)/38,(g-206)/23;local h,y=D((j+p)/2)+1,D((p-j)/2)+1;if R(h-a.x)+R(y-a.y)==1 and not bd(a,h,y)then k,n=h,y end end
H(function()w.shelf.go(a,k,n)end)()
end,k..':'..n);if not(k==aW and n==av)then d.g:polyline({b-30,s,b,s-18,b+30,s,b,s+18,b-30,s})end end
end
d.oy=E
d.text(16,480,i(false,'Diamonds show where you may step.'),448,17)d.btn(8,506,228,62,i(false,'Wait'),H(function()a.n=a.n+1;cv(a);cu(a)end))
d.btn(244,506,228,62,i(false,'Toss a coin · ')..a.coin,H(function()if a.coin>0 then a.coin,a.blind,a.n=a.coin-1,3,a.n+1;d.err=i(false,'The coin rolled under a counter. The owner went to listen to it.')else d.err=i(false,'No coins left.')end end))
d.btn(8,576,464,56,i(false,'Put it all back and leave'),H(function()a.quit=1;J(0,i(false,'You put everything back and bought matches.'))end))end
N.add('till',w.till.name,{false,'Give exact change to three buyers in a row.'},
{false,'Above are the price and what was given. Tap coins and notes, they go to the counter. The fewer, the better.'},{false,'One wrong change spoils the job, two ruin it.'})
w.till.at={440,67}local bC={{'1','1'},{'5','5'},{'10','10'},{'25','25'},{'50','50'},{'$1','$1'},{'$2','$2'}}local function b6(b,e,c,u)local E=d.oy
if c>=6 then local q,B=I(u*1.5),I(u*0.85);d.cut(b-q,e-B,q*2,B*2);d.box(b-q,e-B,q*2,B*2);d.box(b-q+4,e-B+4,q*2-8,B*2-8)
if u>16 then for h=-1,1,2 do for g=0,5 do d.line(b+h*(q-8)-3,e-B+10+g*4,b+h*(q-8)+3,e-B+8+g*4)end end end
d.bold(b-q,e-(u>16 and 13 or 9),bC[c][1],q*2,u>16 and 22 or 15,true);return end
for g=0,1 do local o={};for k=0,20 do o[#o+1]=I(b+af(k*0.31416)*(u-g));o[#o+1]=I(e+ae(k*0.31416)*(u-g)+E)end;d.g:polyline(o)end
if u>16 then
local o={};for k=0,35 do local h=k*at/18*1;local j=k%2==0 and u-4 or u-1;o[#o+1]=I(b+af(h)*j);o[#o+1]=I(e+ae(h)*j+E)end;d.g:polyline(o)end
d.bold(b-u,e-(u>16 and 12 or 8),bC[c][1],u*2,u>16 and 21 or 15,true)end
local function cR()for c=0,3 do for g=0,2 do f.box(384+c*17,168+g*13,11,8)end end
f.box(388,132,60,18);f.box(380,126,76,28);f.shape({374,220,380,158,456,158,464,220},2);f.lines(364,222,104,12,3);f.box(364,220,104,16)f.shape({182,236,190,222,226,218,234,236},3);f.path({196,221,200,208,216,206,220,219})f.lines(8,238,464,10,2);f.box(8,236,464,13)
for c=0,5 do f.box(16+c*76,340,68,14)end;f.box(8,334,464,26)end
function w.till.draw(a,e)local cG={1,5,10,25,50,100,200}local function bT(r)return'$'..r//100 ..'.'..(r%100<10 and'0'or'')..r%100 end
local g=a.q[a.i];local ad,r=0,#a.put
for Q,c in ipairs(a.put)do ad=ad+cG[c]end
f.show('till',8,92,471,362,cR)local E=d.oy;d.oy=0
d.Face.who(22,112,1.1,{name='buyer'..g[3],fem=g[3]==1 or g[3]==5,age=({45,12,33,74,38})[g[3]],craftId=9},a.bad>0 and 2 or nil)d.text(146,100,L(aa.BUYER[g[3]]),224,17)d.text(146,130,i(false,'Price ')..bT(g[1]),220,21);d.text(146,158,i(false,'Given ')..bT(g[2]),220,21)
d.text(16,254,i(false,'On the counter ')..bT(ad),330,19)for c,z in ipairs(a.put)do b6(30+(c-1)%14*32,304,z,z>=6 and 11 or 10+z)end
d.oy=E
e=352
for c=1,7 do local b,s=8+(c-1)%4*117,e+D((c-1)/4)*88;b6(b+56,s+40,c,c>=6 and 34 or 25+c*3);d.hit(b,s,112,82,H(function()if#a.put<14 then a.put[#a.put+1]=c end end),bC[c][1]..(c<6 and i(false,'c')or''))end
d.btn(359,e+92,113,74,i(false,'Undo'),H(function()a.put[#a.put]=nil end))d.btn(8,e+182,464,66,i(false,'Give the change'),H(function()aa.change(a,ad,r)end))if a.note then d.text(16,e+252,a.note,448,17,true)else d.text(16,e+252,i(false,'Buyer ')..a.i..i(false,' of 3'),448,17,true)end
end
local function cZ(b,e,j,c,u)local F=j/2;local S,l=b+F,e+j-10
if c==1 then for g=0,4 do f.tree(I(S+({-18,14,-2,-26,26})[g+1]*j/84),I(l-({0,3,14,22,26})[g+1]*j/84),I((34+(u+g)%3*4)*j/84),(u+g)%3>0)end
elseif c==2 then f.tree(I(b+j*0.82),I(e+j*0.62),I(j*0.3));f.water(S,e+F+4,j*0.38,j*0.24)
elseif c==3 then f.house(S-j*0.06,l,j*0.42);if u%2==0 then f.tree(I(b+j*0.86),I(l),I(j*0.34))end;if j>70 then f.house(S+j*0.08,l-j*0.36,j*0.3)end
elseif c==4 then f.hill(S-8,l,j*0.34,j*0.3);f.hill(S+j*0.14,l-j*0.22,j*0.28,j*0.26)
elseif c==5 then for g=0,5 do f.wheat(b+j*(0.22+g%3*0.28),e+j*(0.46+D(g/3)*0.42))end
else for g=0,2 do local k,n=b+j*(0.25+g*0.24),e+j*(0.4+(g+u)%3*0.2);f.path({k-6,n,k-3,n-7,k,n,k+3,n-8,k+6,n})end end
end
N.add('seek',w.seek.name,{false,'Find what you were sent for. It lies in one of the squares.'},
{false,'Tap a square and a board appears with a number: how many steps it is to the find, up, down and sideways, never across. A 1 means: it is in the next square. Compare two boards and few squares are left.'},
{false,'When the tries run out somebody else will find it. The fewer tries, the better.'})w.seek.at={440,67}function w.seek.draw(a,e)local j=D(460/a.w);local ax,W=240-D(j*a.w/2),118
local dl=a.gig==nil and bi.current and(bi.current.roleId==61 or bi.current.roleId==62 or bi.current.roleId==63)a.seed=a.seed or a.x*7+a.y*3+A(50)d.text(16,e-4,i(false,'Tries left: ')..a.left,410,20)f.show('seek'..a.w..':'..a.seed,4,W-2,475,W+a.w*j+2,function()
for n=a.w,1,-1 do for k=1,a.w do local u=(k*11+n*17+k*n*5+a.seed)%12
local c=dl and(u<7 and 3 or u<10 and 1 or 2)or({1,4,5,3,6,1,5,2,4,6,3,1})[u+1]cZ(ax+(k-1)*j,W+(n-1)*j,j,c,u)end end
for c=0,a.w do for g=0,a.w*4-1 do f.path({ax+c*j,W+g*j/4+3,ax+c*j,W+g*j/4+11});f.path({ax+g*j/4+3,W+c*j,ax+g*j/4+11,W+c*j})end end
end)local E=d.oy;d.oy=0
for n=1,a.w do for k=1,a.w do
local b,s=ax+(k-1)*j,W+(n-1)*j;local c=k*10+n;local m=a.t[c]if m then local F=b+D(j/2);local B=s+D(j/2)-24;d.cut(F-22,B-4,44,52);d.box(F-20,B,40,34);d.box(F-18,B+2,36,30);d.ink(F-2,B+34,4,14);d.bold(F-20,B+5,tostring(m),40,23,true)
else d.hit(b,s,j,j,H(function()aa.dig(a,k,n)end),k..':'..n)end
end end
d.oy=E
local V=W-18+a.w*j+12
d.wrap(a.n==0 and i(false,'Start near the middle: that rules out more.')or i(false,'The number on a board: that many steps to the find.'),V,444,22,2)
end
N.add('pipes',w.pipes.name,{false,'Lead the line from the inlet on the left to the outlet at the lower right.'},{false,'Tap a piece to turn it. Pieces join at their edges.'},{false,'When the line is whole, it is done. The fewer turns, the better.'})
N.add('lathe',w.lathe.name,{false,'Take off the blank exactly as much as is needed.'},{false,'A rough pass takes off a lot, a fine one a little, and both vary slightly. Rough at first, careful near the size.'},{false,'What is cut off cannot be put back.'})
N.add('order',w.order.name,{false,'Repeat the order from memory, in the same order.'},{false,'Read the list, tap "Got it", then choose the cards in order.'},{false,'Mistakes are counted. Without them it is brilliant.'})
N.add('truth',w.truth.name,{false,'Find the one who lies.'},{false,'The words of the honest agree. Look for the one whose words keep the rest from fitting, and tap them.'},{false,'Two stories in a row. Accuse the wrong one and the real one walks away.'})
N.add('purse',w.purse.name,{false,'Pull out the purse while the passer-by looks elsewhere.'},{false,'The eyes go round and the round repeats. Watch, remember the order and pull when he is not looking at you.'},{false,'Suspicion is full: you are caught. The tram comes first: the purse is gone.'})
N.add('escape',{false,'The escape'},{false,'Cross the yard, reach the rope at the wall and climb over. Climbing takes two moves.'},{false,'Tap a neighbouring square: you step, and the beams and the guard move at once. White is lit now. Crosses mark the squares that will be seen on the next move: do not step there. Behind crates a beam does not see you, but the guard does. He sees the square before him.'},
{false,'Caught by a beam or the guard, and the yard is alarmed. Thirty moves until dawn.'})local U={}d.Escape=U
local P=7
U.N=P
local function aP(k,n,p)local r=n-k;p=p%(2*r);return p<=r and k+p or n-(p-r),p<r and 1 or-1 end
function U.light(h,c,p)p=p+h.o[c]if c==1 then p=p%12;if p<3 then return 2+p,2 elseif p<6 then return 5,2+p-3 elseif p<9 then return 5-(p-6),5 else return 2,5-(p-9)end end
return(aP(2,6,p)),h.row
end
function U.guard(h,p)local b,v=aP(1,P,p+h.o[3]);return b,h.gr,v end
function U.seen(h,b,e,p)if not h.box[b*10+e]then for c=1,2 do local k,n=U.light(h,c,p);if R(k-b)+R(n-e)<=1 then return c end end end
local k,n,v=U.guard(h,p)return n==e and(k==b or k+v==b)and 3 or nil
end
function U.solve(h)local g,aA,c={{h.x,h.y,h.t,h.up or 0,0}},{},1
while g[c]do
local j=g[c];c=c+1
for v=1,6 do
local b,e,t=j[1]+({1,-1,0,0,0,0})[v],j[2]+({0,0,1,-1,0,0})[v],0
if v==6 then t=j[4]+1 end
if b>=1 and b<=P and e>=1 and e<=P and(v<6 or b==h.gx and e==1)and j[3]+1<=30 then
if t==2 then return j[5]+1 end
local T=((j[3]+1)*100+b*10+e)*2+t
if not aA[T]and not U.seen(h,b,e,j[3]+1)then aA[T]=true;g[#g+1]={b,e,j[3]+1,t,j[5]+1}end
end
end
end
end
function U.new()local h
for c=1,40 do
h={x=1+A(2),y=P,t=0,gx=2+A(4),o={A(12),A(8),A(12)},row=2+A(3),gr=3+A(2),box={},left=0+(ak.s(3)>=7 and 1 or 0)+(d.Hero.craftLevel(d.person,24)>=40 and 1 or 0)}
if h.row==h.gr then h.row=h.row==3 and 5 or 3 end
for Q=1,7-c//10 do local k,n=A(P),1+A(P-2);h.box[k*10+n]=1 end
if not U.seen(h,h.x,h.y,0)then local r=U.solve(h);if r and r>=9 then break end end
d.pause(1)end
return h
end
function U.go(b,e,bN)local h=d.Prison.e
if not h or h.over then return false end
if not bN and(R(b-h.x)+R(e-h.y)>1 or b<1 or b>P or e<1 or e>P)then return false end
if bN and not(h.x==h.gx and h.y==1)then d.err=i(false,'First reach the rope at the wall.');return false end
return K.tx(function()local c0=U.guard(h,h.t)
local aW,av=h.x,h.y
h.t=h.t+1;h.x,h.y=b,e;h.say=nil
if bN then h.up=(h.up or 0)+1 else h.up=nil end
if h.up==2 then h.over,h.win=true,true;h.say=i(false,'The barbed wire kept a sleeve to remember you by. On the far side it smelled of a river and of somebody\'s supper.');return true end
local j=U.seen(h,b,e,h.t)local l=U.guard(h,h.t)if av==h.gr and e==av and b==c0 and l==aW then j=3 end
if j then
if h.left>0 then h.left=h.left-1;h.up=nil;h.say=j==3 and i(false,'The guard stopped, listened and sneezed. Lucky. Not twice.')or i(false,'The beam passed over you. You became a post and were believed. Not twice.')
else h.over=true;h.say=j==3 and i(false,'"Going somewhere?" The guard sounded almost sorry.')or i(false,'The beam stopped, came back and stayed. The siren began to howl.')end
elseif h.t>=30 then h.over=true;h.say=i(false,'The sky turned grey, the bell rang for morning. You were counted in the middle of the yard.')end
return true
end)end
local aj,aq,b_,b0=32,19,240,198
local function dn(h)local X={}local c_,c1,cY=U.guard(h,h.t)for e=1,P do for b=1,P do
if b==h.x and e==h.y and not(h.over and h.win)then X[#X+1]={b+e+0.2,1,b,e}end
if b==c_ and e==c1 then X[#X+1]={b+e+0.1,2,b,e}end
if h.box[b*10+e]then X[#X+1]={b+e+(0.3),3,b,e}end
end end
table.sort(X,function(o,g)if o[1]~=g[1]then return o[1]>g[1]end;return o[3]>g[3]end)for Q,p in ipairs(X)do
local t,m=p[3]-0.5,p[4]-0.5;local b,l=C.P(t,m,0)if p[2]==1 then f.man(b,l-(h.up==1 and 26 or-4)-(h.box[p[3]*10+p[4]]and 4 or 0),42,{coat=4,legs=4,hat='cap',back=true,arms=h.up and{8,100,-8,92}or nil})
elseif p[2]==2 then local v=cY;f.man(b,l+4,48,{coat=1,hat='helm',face=v,belt=true,arms={14,60,-14,46},hold=function(M,x)f.limb(M(16*v),x(48),1,M(20*v),x(104),0.7,1)end})else C.line({t-0.1,m+0.42,0,t-0.1,m+0.42,15});C.flat(t-0.42,m+0.02,t+0.2,m+0.42,15,0);C.walls(t-0.42,m+0.02,t+0.2,m+0.42,0,15,{dark=3});C.flat(t+0.06,m-0.3,t+0.42,m+0.02,22,0);C.walls(t+0.06,m-0.3,t+0.42,m+0.02,0,22,{dark=3})end
end
local a6={}for c=1,2 do local k,n=U.light(h,c,h.t);a6[c]={k,n}end
local function a_(b,e)for c=1,2 do if R(a6[c][1]-b)+R(a6[c][2]-e)<=1 then return true end end end
for e=1,P do for b=1,P do if a_(b,e)then for g=0,1 do local v=0.03+g*0.04
if not a_(b+1,e)then C.line({b-v,e-1,0,b-v,e,0})end;if not a_(b-1,e)then C.line({b-1+v,e-1,0,b-1+v,e,0})end
if not a_(b,e+1)then C.line({b-1,e-v,0,b,e-v,0})end;if not a_(b,e-1)then C.line({b-1,e-1+v,0,b,e-1+v,0})end
end end end end
for e=1,P do for b=1,P do
local ck=false;for c=1,2 do if R(a6[c][1]-b)+R(a6[c][2]-e)<=1 then ck=true end end
if not ck then for g=0,3 do local p=g/4+0.1;C.line({b-1+p,e-1,0,b-1+p,e,0})end end
end end
local ba,bb=C.P(h.gx-0.5,0,0);for g=-1,1 do f.path({ba+g,bb,ba+g+2,bb-30,ba+g,bb-64})end;for g=1,5 do f.path({ba-3,bb-g*10,ba+5,bb-g*10-2})end
local aQ,aR=C.P(0,0,0)f.ball(aQ,aR-84,5,2);f.box(aQ-16,aR-92,32,20);f.shape({aQ-24,aR-92,aQ,aR-112,aQ+24,aR-92},4);f.lines(aQ-12,aR-72,24,80,4);f.box(aQ-12,aR-72,24,78)
for c=0,27 do for j=1,2 do local p=c/4;local b,e=C.P(j==1 and p or 0,j==1 and 0 or p,56);f.path({b-3,e-6,b+3,e-1});f.path({b+3,e-6,b-3,e-1})end end
for j=1,2 do for s=1,5 do C.line(j==1 and{0,0,s*9,P,0,s*9}or{0,0,s*9,0,P,s*9});for c=0,13 do local p=(c+s%2*0.5)/2;C.line(j==1 and{p,0,s*9-9,p,0,s*9}or{0,p,s*9-9,0,p,s*9})end end end
f.board(P,P,56)end
local function cU()local h=d.Prison.e
if not h then d.screen='prison';return end
if not h.over and N.gate('escape')then return end
d.header(i(false,'The prison yard'),h.over and(h.win and i(false,'freedom')or i(false,'alarm'))or i(false,'moves until dawn: ').. 30-h.t)
f.show('yard'..h.t..':'..h.x..h.y..h.o[1]..h.o[2]..h.gx..(h.up or 0)..(h.over and 1 or 0),8,88,471,486,function()dn(h)end,{aj,aq,b_,b0})if d.dry then return end
if not h.over then
local E=d.oy;d.oy=0
local function V(b,e)return b_+(b-e)*aj,b0+(b+e-1)*aq end
for n=1,P do for k=1,P do if U.seen(h,k,n,h.t+1)then local b,e=V(k,n);for g=0,1 do d.line(b-9,e-5+g,b+9,e+5+g);d.line(b+9,e-5+g,b-9,e+5+g)end end end end
for c=1,4 do local t,m=h.x+({1,-1,0,0})[c],h.y+({0,0,1,-1})[c]if t>=1 and t<=P and m>=1 and m<=P then local b,e=V(t,m);for g=0,1 do d.g:polyline({b-24+g,e,b,e-14+g,b+24-g,e,b,e+14-g,b-24+g,e})end;d.hit(b-31,e-18,62,36,function()U.go(t,m)end,t..':'..m)end end
d.oy=E
end
if h.over then d.wrap(h.say,470,444,28,4);d.btn(8,620,464,70,h.win and i(false,'Run for the river')or i(false,'Hands up'),function()d.Prison.escaped(h.win)end);return end
d.wrap(h.say or h.x==h.gx and h.y==1 and i(false,'The rope is in your hands. Two moves up the wall, if the beam does not come first.')or i(false,'Diamonds: where you may step. Crosses: there you will be seen on the next move.'),478,410,22,3)
N.mark('escape',440,478)d.btn(8,560,464,64,i(false,'Wait a move'),function()U.go(h.x,h.y)end)d.btn(8,632,464,64,(h.up==1 and i(false,'One more pull!')or i(false,'Climb the wall')),function()U.go(h.x,h.y,true)end)
end
K.reg('play',{screens={escape=cU}})N.add('fight',{false,'A fight'},{false,'Knock him down or be ahead after three rounds.'},{false,'His pose tells what he will do: a shoulder drawn back means a heavy blow, hands at the chest a guard. Dodge the heavy ones, be patient or quick against a guard. Heavy blows use up breath, and without it you hit weakly.'},
{false,'No strength left: a knockout. You may give up, but without the prize.'})function f.hall(cg)f.show('hall'..cg,8,172,471,432,function()if cg~=2 then
for h=-1,1,2 do local b=240+h*222;f.solid(b-9,206,18,12);for c=0,2 do f.box(b-12,224+c*40,24,16)end;f.lines(b-6,218,12,190,3);f.box(b-6,216,12,194)end
for c=0,2 do local e=230+c*40;f.shape({24,e,240,e+3,456,e,456,e+4,240,e+7,24,e+4},c==1 and 2 or 1)end
end
f.solid(8,410,464,4);for c=0,15 do f.path({8+c*31,432,60+c*24,414})end
local cI={'cap','bowler',false,'scarf','cap',false,'top'}for aD=0,1 do for c=0,8-aD%2 do
local b,s=24+c*54+aD%2*27,412-aD*44;local r=c*5+aD*3
f.man(b,s,128,{coat=r%3==0 and 4 or r%3==1 and 2 or 3,legs=2,hat=cI[r%7+1]or nil,fem=r%7==3,face=b<240 and 1 or-1,arms=r%4==0 and{18,104,-14,60}or{12,62,-10,60}})end end
for h=-1,1 do local b=240+h*150;f.ball(b,194,6,2);f.shape({b-24,192,b-8,180,b+8,180,b+24,192},1);for c=-2,2 do f.path({b+c*10,200,b+c*17,216})end end
f.mark({8,172,471,172,471,180,8,180})end)end
end
do
local d=K.V
local D,ai,O,I,ah,R=K.math.fl,K.math.min,K.math.max,K.math.round,K.math.clamp,K.math.abs
local i,aa,f,C,N=d.L,d.Hands,d.Pen,d.Iso,d.Rules
local w,J,H,A=aa.G,aa.finish,aa.act,d.Scene.dice
local function L(m)return i(m[1],m[2])end
local aZ={{{false,'Report on a fire in the bath-house'},{{false,'It caught fire on Thursday at nine in the evening.'},{false,'The bath-house stood by the river, there was water enough.'},{false,'It was fought all night, until dawn.'},{false,'The benches, the brooms and the roof burned.'},{false,'The stove is of brick and survived.'},{false,'Nobody was hurt: they had washed the day before.'}},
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
{2,{false,'Two wheels, one of them the third.'}},{4,{false,'No brake, it works perfectly.'}},{5,{false,'Not built yet, on the road for two years.'}}},}aa.DOC=aZ
local cH={{false,'Kegs'},{false,'Crates'},{false,'Sacks'},{false,'Bottles'},{false,'Clocks'},{false,'Hats'}}w.ledger={name={false,'Find the mistake'},at={440,67}}N.add('ledger',w.ledger.name,{false,'Find what is wrong at each of three desks.'},
{false,'A document: one line argues with the rest or with common sense. A store: count the things on the shelves, one line of the note lies. Stamps: five are alike and one is forged. Tap what is wrong.'},
{false,'One miss is forgiven, the second is not.'})local function cs(a)local c=a.kind[a.i]a.tip=nil
if c==1 then
local v;repeat v=A(#aZ)until v~=a.last;a.last=v
local q=2+A(#aZ[v]-2);a.doc,a.wr,a.bad=v,q,aZ[v][q][1]
elseif c==2 then
a.num,a.put={},{}local ao={}for g=1,6 do local r=1+A(a.lv==1 and 3 or 4);a.num[g]=r;for Q=1,r do ao[#ao+1]=g end end
while#ao>24 do local g=ao[#ao];if a.num[g]>1 then a.num[g]=a.num[g]-1 end;ao[#ao]=nil end
if a.lv==1 then a.put=ao else while#ao>0 do a.put[#a.put+1]=table.remove(ao,A(#ao))end end
a.bad=A(6);a.off=a.num[a.bad]<=1 and 1 or A(2)==1 and 1 or-1
else a.pic,a.dif,a.bad=A(2),A(5),A(6)end
end
function w.ledger.new(a,Z)local k={1,2,3};a.kind={}for c=1,3 do a.kind[c]=table.remove(k,A(#k))end
a.lv,a.i,a.miss,a.z=Z,1,0,a.z;cs(a)
end
local function bI(a,c)return H(function()if c==a.bad then
a.i=a.i+1
if a.i>3 then a.i=3;J(a.miss==0 and 3 or 2,i(false,'All the mistakes are found. One was so old that they wanted to keep it.'))else d.err=i(false,'Found. On to the next desk.');cs(a)end
else a.miss=a.miss+1;d.err=i(false,'Nothing is wrong here.');if a.miss>=2 then J(a.i>1 and 1 or 0,i(false,'You corrected what was right. Now there are two mistakes.'))end end
end)end
local function au(c,b,l)
if c==1 then f.path({b-13,l-9,b+13,l-9});f.path({b-13,l-25,b+13,l-25});f.shape({b-10,l,b-14,l-10,b-14,l-24,b-10,l-34,b+10,l-34,b+14,l-24,b+14,l-10,b+10,l},3)elseif c==2 then f.path({b-15,l-15,b+15,l-15});f.path({b-15,l-2,b+15,l-28});f.box(b-16,l-30,32,30)
elseif c==3 then f.shape({b-5,l-27,b-9,l-35,b,l-31,b+9,l-35,b+5,l-27},2);f.path({b-6,l-26,b+6,l-26});f.shape({b-15,l,b-16,l-14,b-5,l-27,b+5,l-27,b+16,l-14,b+15,l},4,1)elseif c==4 then f.solid(b-3,l-39,6,5);f.box(b-6,l-17,12,10);f.shape({b-10,l,b-11,l-20,b-4,l-27,b-4,l-35,b+4,l-35,b+4,l-27,b+11,l-20,b+10,l},3)
elseif c==5 then f.path({b,l-18,b,l-26,b,l-18,b+6,l-16});f.ball(b,l-18,12,2);f.ball(b-8,l-33,4);f.ball(b+8,l-33,4);f.ball(b,l-18,15,3);f.shape({b-12,l,b-8,l-7,b+8,l-7,b+12,l},1)else f.solid(b-10,l-12,20,4);f.shape({b-10,l-4,b-9,l-25,b+9,l-25,b+10,l-4},3);f.ball(b,l-4,18,2,4)end
end
local function dh(b,e,q,B,bx,ar)local l=e+B-22;local F=b+q/2
if bx==1 then
local M=F-4
if ar~=1 then f.path({M-50,l-26,M-50,l-52,M-34,l-46,M-50,l-41})else f.path({M-50,l-26,M-50,l-52})end
for c=0,ar==2 and 2 or 3 do f.ball(M-30+c*18,l-10,4,2)end
f.shape({M-60,l-22,M+58,l-22,M+46,l,M-46,l},4)
f.solid(M-4,l-56,14,5);if ar==3 then f.solid(M+18,l-52,12,5);f.box(M+18,l-52,12,18)end
f.box(M-4,l-56,14,22)f.lines(M-30,l-34,62,12,4);f.box(M-32,l-34,66,12)local j=ar==4 and-1 or 1
for c=0,2 do f.ball(M+4+j*(8+c*16),l-64-c*4,6+c*2,2,5+c)end
for c=0,ar==5 and 1 or 2 do local o={};for g=0,14 do o[#o+1]=b+14+g*(q-28)/14;o[#o+1]=l+4+c*5+(g%2)*3 end;f.path(o)end
else
local M=F+10
if ar~=1 then f.box(M+12,l-60,8,16)end
f.shape({M-34,l-38,M,l-62,M+34,l-38},4)for c=0,ar==2 and 1 or 2 do f.solid(M-22+c*17,l-30,9,12)end
f.box(M-28,l-38,56,34)f.path({F-60,l-4,F-60,l-18});if ar==3 then f.shape({F-74,l-16,F-60,l-48,F-46,l-16},3)else f.ball(F-60,l-30,15,3)end
f.shape(f.soft({b+8,e+B-12,b+30,l-6,F,l-10,b+q-30,l-4,b+q-8,e+B-12}),2)local k,n=b+q-36,e+30
f.ball(k,n,8,2);for c=0,ar==4 and 6 or 7 do local h=c*math.pi/4;f.path({k+math.cos(h)*12,n+math.sin(h)*12,k+math.cos(h)*19,n+math.sin(h)*19})end
for c=0,ar==5 and 0 or 1 do local t,m=b+30+c*26,e+26+c*10;f.path({t-8,m-4,t-4,m-7,t,m,t+4,m-7,t+8,m-4})end
end
f.path({b+7,e+7,b+q-7,e+7,b+q-7,e+B-7,b+7,e+B-7,b+7,e+7})local o={};local function bo(aG,aI,be,bf,r)for c=0,r-1 do for g=0,1 do local p=(c+g/2)/r;local E=g==0 and 0 or 3;o[#o+1]=aG+(be-aG)*p+(aI==bf and 0 or(aG>F and-E or E));o[#o+1]=aI+(bf-aI)*p+(aG==be and 0 or(aI>e+B/2 and-E or E))end end end
bo(b,e,b+q,e,18);bo(b+q,e,b+q,e+B,11);f.path(o);local h={o[#o-1],o[#o]};o={}bo(b+q,e+B,b,e+B,18);bo(b,e+B,b,e,11);o[#o+1]=b;o[#o+1]=e;f.path(o)end
function w.ledger.draw(a,e)local c=a.kind[a.i]d.text(16,e-4,i(false,'Desk ')..a.i..i(false,' of 3 · misses ')..a.miss..i(false,' of 2'),410,19)
local E=d.oy
if c==1 then
local v=aZ[a.doc];d.oy=0
f.show('desk',8,122,471,640,function()f.shape({36,118,36,142,44,146,50,140,50,124},2)f.shape({440,126,440,158,468,158},4);f.shape({12,126,440,126,468,158,468,636,12,636},2)end)d.bold(60,134,L(v[1]),370,23);d.line(28,172,452,172)
for g=1,6 do local ap=176+(g-1)*75
d.text(26,ap+12,g..'.',30,20);d.wrapAt(L(g==a.bad and v[a.wr][2]or v[2][g]),60,ap+12,392,26,2)if g<6 then d.line(28,ap+74,452,ap+74)end
d.hit(12,ap,456,74,bI(a,g),'line')end
elseif c==2 then
d.text(16,e+18,i(false,'Check the shelves against the note.'),410,18)
d.oy=0
local T='store';for Q,m in ipairs(a.put)do T=T..m end
f.show(T,8,134,471,400,function()for u=0,2 do local l=208+u*84
for g=1,8 do local m=a.put[u*8+g];if m then au(m,54+(g-1)*53,l)end end
f.lines(20,l,440,7,3);f.box(20,l,440,7)end
for h=0,1 do f.box(12+h*446,140,10,256)end
f.slope(22,142,436,250,34)end)for g=1,6 do local b,s=8+(g-1)%2*236,412+D((g-1)/2)*76
d.box(b,s,228,70);d.text(b+12,s+24,L(cH[g]),130,21);d.bold(b+150,s+18,tostring(a.num[g]+(g==a.bad and a.off or 0)),66,30,true)d.hit(b,s,228,70,bI(a,g),'line')
end
else
d.text(16,e+18,i(false,'Five are real and one is forged. Which?'),410,18)d.oy=0
f.show('stamps'..a.pic..a.dif..a.bad,4,136,475,620,function()for g=1,6 do dh(12+(g-1)%2*232,142+D((g-1)/2)*160,222,146,a.pic,g==a.bad and a.dif or nil)end end)
for g=1,6 do d.hit(12+(g-1)%2*232,142+D((g-1)/2)*160,222,146,bI(a,g),'line')end
end
d.oy=E
end
w.scale.at={440,67}N.add('scale',w.scale.name,{false,'Weigh out the right amount of powder, three times.'},{false,'The powder lies on the left pan. Below are two boxes of weights: from the left one a weight goes beside the powder and adds to it, from the right one it goes opposite. Tap a weight again to put it back.'},
{false,'The scales stand level: pour. The further from the prescription, the worse the medicine.'})local bG,b2={22,27,33,40},{24,31,39,48}local function cC(b,l,c,j)local q,B=bG[c]*j/2,b2[c]*j;local r=q*0.4
f.box(b-q*0.62,l-B*0.5,q*1.24,B*0.36)f.shape({b-q,l,b-q,l-B*0.58,b-r,l-B*0.68,b-r*0.7,l-B*0.8,b+r*0.7,l-B*0.8,b+r,l-B*0.68,b+q,l-B*0.58,b+q,l},1)f.ball(b,l-B*0.9,r,1,B*0.12)end
function w.scale.draw(a,e)if not a.l then a.l,a.r={},{};for c=1,#a.w do a.l[c],a.r[c]=a.at and a.at[c]==-1 or false,a.at and a.at[c]==1 or false end;a.at=nil end
local bv,ad=a.need[a.i],0
for c,q in ipairs(a.w)do ad=ad+(a.r[c]and q or 0)-(a.l[c]and q or 0)end
d.bold(16,e-6,i(false,'Powder ')..a.i..i(false,' of 3: ')..L(aa.DRUG[a.drug[a.i]])..', '..bv..i(false,' g'),410,22)local v=ad-bv;local aE=v==0 and 0 or ah(v*2,-24,24);if v~=0 and R(aE)<6 then aE=v>0 and 6 or-6 end
local E=d.oy;d.oy=0
local T,bz='scale'..aE..':'..bv,{}local function bw(j)return j<0 and 112 or 368,298+j*aE end
for j=-1,1,2 do
local b,l=bw(j);local bc=j<0 and a.l or a.r;local V=b-(j<0 and 26 or 74)for c=1,#a.w do if bc[c]then T=T..(j<0 and'l'or'r')..c;bz[#bz+1]={V+bG[c]/2,l,c};V=V+bG[c]+3 end end
end
f.show(T,8,122,471,432,function()for Q,p in ipairs(bz)do cC(p[1],p[2],p[3],1)end
do local b,l=bw(-1);local B=14+ai(bv,40)*0.5;for g=0,6 do f.path({b-72+g*6,l-3-g%3*3,b-71+g*6,l-3-g%3*3})end;f.shape(f.soft({b-80,l,b-62,l-B*0.7,b-54,l-B,b-46,l-B*0.8,b-30,l}),2)end
for j=-1,1,2 do local b,l=bw(j)f.shape({b-88,l,b+88,l,b+88,l+4,b-88,l+4},2)f.shape(f.soft({b-84,l+4,b+84,l+4,b+50,l+24,b-50,l+24}),3)f.ball(b,l+25,5)end
f.path({240,168,240-aE*1.1,246});f.ball(240,168,9,2);f.ball(240,168,14,3)for g=-4,4 do local h=g*0.1;f.path({240+math.sin(h)*82,168+math.cos(h)*82,240+math.sin(h)*(g==0 and 98 or 91),168+math.cos(h)*(g==0 and 98 or 91)})end
for j=-1,1,2 do local b,l=bw(j);local aJ=168+j*aE
f.ball(b,aJ,6,2)f.shape({240,160,240+j*60,160+j*aE*0.45,b,aJ-4,b,aJ+4,240+j*60,174+j*aE*0.45,240,178},3)for g=-1,1 do local b9=b+g*80;local r=10;for h=0,r-1,2 do f.path({b+(b9-b)*h/r,aJ+6+(l-aJ-6)*h/r,b+(b9-b)*(h+1.2)/r,aJ+6+(l-aJ-6)*(h+1.2)/r})end end
end
f.ball(240,148,7);f.shape({234,160,246,160,249,372,231,372},3);f.box(224,366,32,8);f.box(216,374,48,8)f.ball(240,402,4);f.box(196,390,88,24);f.lines(168,382,144,40,4);f.box(166,382,148,40)f.limb(66,352,4,88,388,6,2);f.shape({42,378,98,378,90,414,98,422,42,422,50,414},3)
for g=0,2 do local b=366+g*34;f.solid(b-5,360+g%2*8,10,6);f.box(b-9,392,18,14);f.shape({b-13,422,b-13,382+g%2*6,b-5,374+g%2*6,b-5,366+g%2*8,b+5,366+g%2*8,b+5,374+g%2*6,b+13,382+g%2*6,b+13,422},g==1 and 4 or 3)end
f.lines(8,422,463,8,3);f.path({8,422,471,422})
end)for Q,p in ipairs(bz)do local c=p[3];d.bold(p[1]-20,p[2]-b2[c]*0.32-8,tostring(a.w[c]),40,c==1 and 12 or 14,true)end
d.text(8,436,v==0 and i(false,'The scales stand level.')or v<0 and i(false,'The left pan is heavier.')or i(false,'The right pan is heavier.'),464,19,true)
local r=#a.w;local aK=D(224/r)f.show('weights'..r,8,486,471,560,function()for j=0,1 do for c=1,r do cC(8+j*236+(c-0.5)*aK,552,c,1.15)end end end)for j=0,1 do local bc=j==0 and a.l or a.r;local ax=8+j*236
d.text(ax,462,j==0 and i(false,'Beside the powder')or i(false,'Opposite'),228,17,true)
for c,q in ipairs(a.w)do local b=ax+(c-1)*aK+2
if bc[c]then d.cut(b,486,aK-4,70);d.text(b,512,i(false,'on pan'),aK-4,13,true)end
d.box(b,484,aK-4,108);d.bold(b,562,q..i(false,' g'),aK-4,19,true)d.hit(b,484,aK-4,108,H(function()bc[c]=not bc[c]end),(j==0 and'left 'or'right ')..c)
end
end
d.btn(8,604,464,62,i(false,'Pour it into the mortar'),H(function()a.miss=a.miss+R(v);a.i=a.i+1;for c=1,r do a.l[c],a.r[c]=false,false end
if a.i>3 then
a.i=3
if a.miss==0 then J(3,i(false,'The powder came out white, even and exactly as bitter as prescribed.'))
elseif a.miss<=2 then J(2,i(false,'A touch off the recipe. The patient got well a touch later.'))elseif a.miss<=7 then J(1,i(false,'You had to call it "a tonic".'))
else J(0,i(false,'The powder flared up in the mortar. No eyebrows, but the patient had no time to drink it.'))end
end
end))d.oy=E
end
N.add('field',w.field.name,{false,'Cover every free square without stepping on any of them twice.'},
{false,'Diamonds show where you may step. In a field the tall corn waits and furrows stay behind you. In town the letter boxes wait. Tapping the previous square takes a step back. Trees, ponds and houses are passed by.'},
{false,'Everything covered: done. The fewer steps back, the better. At a dead end go back, or leave it at that.'})local aj,aq=46,32
function w.field.draw(a,e)
local aB=d.Jobs.current and d.Jobs.current.craftId==8 or a.gig~=nil
d.text(16,e-4,i(false,'Covered ')..#a.p..i(false,' of ')..a.all..i(false,' · steps back ')..a.back,410,18)local bl,bm=240+(a.h-a.w)*D(aj/2),176
local bB={};for c,z in ipairs(a.p)do bB[z]=c end
local cd=a.p[#a.p]local T=(aB and'f'or's')..a.w..a.h..a.best[1]..a.best[#a.best]..':'..table.concat(a.p,'.')local function aH(z)return(z-1)%a.w,D((z-1)/a.w)end
f.show(T,4,116,475,520,function()local al={};for z=1,a.w*a.h do al[z]=z end
table.sort(al,function(k,n)local t,m=aH(k);local j,p=aH(n);if t+m~=j+p then return t+m>j+p end;return k>n end)
for Q,z in ipairs(al)do
local t,m=aH(z);local b,l=C.P(t+0.5,m+0.5,0);local u=(t*7+m*13+a.best[1])%11
if z==cd then f.man(b,l+8,56,{coat=1,hat=aB and'bowler'or'cap',legs=2})elseif a.free[z]==1 and not bB[z]then
if aB then for k=2,0,-1 do for n=2,0,-1 do local j,p=C.P(t+0.2+k*0.3,m+0.2+n*0.3,0);f.wheat(j,p+4)end end
else f.path({b-4,l-23,b+4,l-23});f.shape({b-8,l-14,b-8,l-27,b-4,l-31,b+4,l-31,b+8,l-27,b+8,l-14},3);f.solid(b-1,l-14,3,14)end
elseif a.free[z]==0 then
if not aB and u%4~=3 then
local s=24+u%3*9
if u%2==0 then C.gable(t+0.14,m+0.14,t+0.86,m+0.86,s,18,u%4==0 and'v'or'u')else C.hip(t+0.14,m+0.14,t+0.86,m+0.86,s,16)end
C.walls(t+0.14,m+0.14,t+0.86,m+0.86,0,s,{nl=3,nr=0,fl=s>30 and 2 or 1,w=3,dark=3})elseif u%3==0 then
for g=0,2 do local j,p=C.P(t+0.2+g*0.1,m+0.86-g*0.04,0);f.path({j-2,p,j-3,p-10,j,p,j+2,p-12})end
f.water(b,l,aj*0.62,aq*0.6)else for Q,g in ipairs({{0.66,0.66,40},{0.75,0.28,34},{0.28,0.72,36},{0.3,0.3,42}})do C.tree(t+g[1],m+g[2],g[3]+u%3*3,(u+g[3])%4~=0)end end
end
end
for c,z in ipairs(a.p)do
local t,m=aH(z);t,m=t+0.5,m+0.5
local k,n=a.p[c-1],a.p[c+1];local aL,aU,aM,aV
if k then local j,p=aH(k);aL,aU=t-0.5-j,m-0.5-p end
if n then local j,p=aH(n);aM,aV=j-t+0.5,p-m+0.5 end
if not aL then aL,aU=aM or 1,aV or 0 end;if not aM then aM,aV=aL,aU end
for g=-2,2 do if aB or R(g)==2 then
local p=g*(aB and 0.18 or 0.12);local cn,cl,co,cm=-aU*p,aL*p,-aV*p,aM*p
local aP=aL~=aM or aU~=aV
C.line({t+cn-aL*(k and 0.5 or 0.1),m+cl-aU*(k and 0.5 or 0.1),0,t+cn+(aP and co or 0),m+cl+(aP and cm or 0),0,t+co+aM*(n and 0.5 or 0.1),m+cm+aV*(n and 0.5 or 0.1),0})
end end
if not aB then C.line({t-0.08,m,0,t+0.08,m,0})end
end
for c=0,a.w do for g=0,a.h*3-1 do C.line({c,g/3+0.08,0,c,g/3+0.25,0})end end
for c=0,a.h do for g=0,a.w*3-1 do C.line({g/3+0.08,c,0,g/3+0.25,c,0})end end
C.line({0,a.h,0,0,0,0,a.w,0,0})C.walls(0,0,a.w,a.h,-14,0,{dark=3})
end,{aj,aq,bl,bm})local E=d.oy;d.oy=0
local function cb(z)return H(function()aa.pass(a,z,bB,aB)end)end
d.hit(bl-a.h*aj,bm,(a.w+a.h)*aj,(a.w+a.h)*aq,function(b,s)if not b then return end
local o,g=(b-bl)/aj,(s-bm)/aq;local k,n=D((o+g)/2),D((g-o)/2)if k>=0 and k<a.w and n>=0 and n<a.h and a.free[1+k+n*a.w]==1 then cb(1+k+n*a.w)()end
end,'board')for z=1,a.w*a.h do if a.free[z]==1 then
local t,m=aH(z);local b,s=bl+(t-m)*aj,bm+(t+m+1)*aq
d.hit(b-D(aj/2),s-aq/2,aj,aq,cb(z),'cell')local k,n=aH(cd);if not bB[z]and R(k-t)+R(n-m)==1 then for g=0,1 do d.g:polyline({b-34+g,s,b,s-24+g,b+34-g,s,b,s+24-g,b-34+g,s})end end
end end
d.oy=E
d.btn(8,560,464,60,i(false,'Leave it at that'),H(function()J(a.all-#a.p<=2 and 1 or 0,i(false,'Squares left: ')..a.all-#a.p..'. '..i(false,'Tomorrow they will say it was meant so.'))end))
end
w.load.at={440,67}N.add('load',w.load.name,{false,'Take all the crates away in the given number of trips.'},{false,'Tap a crate and it goes onto the cart. Tap it on the cart and it comes back to the yard. The cart takes no more than its limit, so choose the crates to leave hardly any room on each trip.'},
{false,'All gone in time: splendid. One trip more: good enough. What is left after that somebody else will take.'})function w.load.new(a,Z)a.trips,a.trip,a.w,a.on=Z==1 and 2 or 3,1,{},{}
a.cap=70+A(6)*5;local dg=({4,2,1})[Z]or 2
local al={}for Q=1,a.trips do
local r=2+A(2);local ac=a.cap-A(dg)+1
for c=r,2,-1 do local k=O(8,ai(ac-8*(c-1),I(ac/c*(60+A(80))/100)));al[#al+1]=k;ac=ac-k end
al[#al+1]=ac
end
while#al>0 do a.w[#a.w+1]=table.remove(al,A(#al));a.on[#a.w]=0 end
end
local function cS(b,l,j)local F=j/2;local h=O(4,I(j*0.12))f.box(b-j*0.3,l-j*0.66,j*0.6,j*0.32)f.path({b-F+h,l-h,b+F-h,l-j+h});f.path({b-F+h+5,l-h,b+F-h,l-j+h+5})
for c=1,3 do f.path({b-F+h+(j-2*h)*c/4,l-h,b-F+h+(j-2*h)*c/4,l-j+h})end
f.path({b-F+h,l-h,b+F-h,l-h,b+F-h,l-j+h,b-F+h,l-j+h,b-F+h,l-h})f.box(b-F,l-j,j,j)end
local function cD(b,e,u)f.ball(b,e,5)for c=0,9 do local k=c*math.pi/5;for g=-1,1,2 do f.path({b+math.cos(k+g*0.25)*6,e+math.sin(k+g*0.25)*6,b+math.cos(k+g*0.05)*(u-6),e+math.sin(k+g*0.05)*(u-6)})end end
for g=5,7 do local o=f.oval(b,e,u-g,u-g,30);o[#o+1]=o[1];o[#o+1]=o[2];f.path(o)end
f.ball(b,e,u,2)end
function w.load.draw(a,e)local bP=D(O(0,d.Odds.s(1)-5)/2)+(d.Odds.has('pack')and 2 or 0);local b5=a.cap+bP
local ad,ac,aO=0,0,{}for c=1,#a.w do if a.on[c]==1 then ad=ad+a.w[c]elseif a.on[c]==0 then ac=ac+1 end end
d.bold(16,e-6,a.trip>a.trips and i(false,'One trip more')or i(false,'Trip ')..a.trip..i(false,' of ')..a.trips,190,22)d.bold(200,e-6,ad..i(false,' of ')..b5..i(false,' kg'),220,22)d.text(16,e+20,(ac>0 and i(false,'Crates in the yard: ')..ac or i(false,'The yard is empty, send it off.'))..(bP>0 and i(false,' · you are strong, limit up by ')..bP or''),410,17)
local E=d.oy;d.oy=0
local function ct(q)return 34+D(q*0.72)end
local b,aD,bL=74,0,{}local T='load'for c=1,#a.w do T=T..a.on[c]..a.w[c];if a.on[c]==1 then local j=ct(a.w[c])if aD==0 and b+j>410 then aD,b=1,74 end
local l=290
if aD==1 then for Q,n in ipairs(bL)do if n[1]<b+j and n[1]+n[2]>b then l=ai(l,290-n[2])end end else bL[#bL+1]={b,j}end
aO[#aO+1]={b+j/2,l,j,c};b=b+j+3
elseif a.on[c]==0 then aO[#aO+1]={8+((c-1)%6+0.5)*77,476+D((c-1)/6)*88,ct(a.w[c]),c}end end
f.show(T,4,128,475,572,function()table.sort(aO,function(k,n)if k[2]~=n[2]then return k[2]<n[2]end;return k[4]<n[4]end)
for Q,p in ipairs(aO)do cS(p[1],p[2],p[3])end
cD(134,334,42);cD(350,334,42)for g=0,1 do f.box(64+g*350,246,8,46)end
f.lines(62,292,362,12,4);f.box(60,290,366,16);f.box(96,306,292,8)f.shape({426,294,470,338,466,342,424,304},2)f.lamp(34,374,150)
f.path({180,376,180,190,300,190,300,376});for c=0,5 do f.lines(184,194+c*30,112,27,9)end;f.mark({180,376,180,190,300,190,300,376})for c=0,18 do f.path({6+c*26,166,6+c*26,376})end
f.lines(4,134,471,30,5);f.box(4,164,471,6)f.path({4,376,475,376})
for u=0,6 do for c=0,11 do local k,n=14+c*40+u%2*20,392+u*27;f.path({k-9,n+2,k-4,n,k+5,n,k+9,n+2})end end
end)for Q,p in ipairs(aO)do local c,j=p[4],p[3]d.bold(p[1]-j/2,p[2]-j*0.5-(j>50 and 10 or 8),tostring(a.w[c]),j,j>50 and 18 or 14,true)local q=a.on[c]==1 and j or 76;local B=a.on[c]==1 and j or 86
d.hit(p[1]-q/2,p[2]-B,q,B,H(function()if a.on[c]==1 then a.on[c]=0 elseif ad+a.w[c]>b5 then d.err=i(false,'The axle creaked a warning: that makes ')..ad+a.w[c]..i(false,' kg.')else a.on[c]=1 end
end),(a.on[c]==1 and'off 'or'crate ')..c)
end
d.oy=E
d.btn(8,562,464,62,i(false,'Send the cart off'),H(function()if ad==0 then d.err=i(false,'The horse refused to carry air.');return end
for c=1,#a.w do if a.on[c]==1 then a.on[c]=2 end end
a.trip=a.trip+1
if ac==0 then J(a.trip-1<=a.trips and 3 or ad<=a.cap/2 and 2 or 1,a.trip-1<=a.trips and i(false,'The yard is empty, one could dance in it. The owner counted twice and silently shook your hand.')or i(false,'All gone, but the horse will remember the extra trip.'))
elseif a.trip>a.trips+1 then J(ac<=2 and 1 or 0,i(false,'Crates left: ')..ac..i(false,'. The watchman is sitting on them, having supper.'))elseif a.trip>a.trips then d.err=i(false,'No trips left. You talked the horse into one more.')end
end))end
w.dx.at={440,67}N.add('dx',w.dx.name,{false,'Hear the patient out and name the illness.'},{false,'The patient complains, you ask or examine. Every answer gives one sign, and it goes into your notes. The questions are few. The handbook tells which signs belong to which illness. When you know, tap "Give a diagnosis".'},
{false,'A diagnosis is given once. The fewer the questions, the greater the skill.'})local bX={{false,'Breathe deeply'},{false,'Let us take your temperature'},{false,'Where does the belly hurt?'},{false,'A drop of blood, please'},{false,'Say "ah"'},{false,'What did you eat?'}}
local cL={{{false,'I am breathing. It used to be free.'},{false,'Hear the whistle? It is not me, it is inside.'},{false,'It has been out of step since I was a child.'}},
{{false,'How cold. I think I have warmed it up.'},{false,'It tickles. Well, is that a lot?'},{false,'The thermometer is asking to be let out.'}},{{false,'Nowhere. It only tickles.'},{false,'Ow! Here, on the right, like a nail.'},{false,'In the pit of the stomach, like an ember.'}},
{{false,'Will you pour it back?'},{false,'It looks cloudy. Does that mean rain?'},{false,'Pale, it takes after me.'}},{{false,'A-a-ah. I can do it louder.'},{false,'A-ah... ow. It hurts to swallow.'},{false,'Ah... As if somebody wrote there with chalk.'}},
{{false,'Same as all: soup, porridge and reproaches.'},{false,'Mushrooms yesterday. Pretty ones, with spots.'},{false,'Only rusks. I fancy nothing else.'}},
}local bk={{{false,'chest clear'},{false,'rattling chest'},{false,'a heart murmur'}},{{false,'no fever'},{false,'a slight fever'},{false,'a high fever'}},{{false,'belly soft'},{false,'sore on the right'},{false,'sore in the pit'}},
{{false,'blood normal'},{false,'inflammation'},{false,'low iron'}},{{false,'throat normal'},{false,'throat red'},{false,'a white coating'}},{{false,'eats as usual'},{false,'ate mushrooms'},{false,'eats only rusks'}},
}local cK={{{false,'Doctor, for three days I am now in an oven, now in an ice hole.'},{false,'I sneeze and cough, the neighbours count aloud.'}},{{false,'My belly, doctor. As if they moved furniture in there.'},{false,'I did not sleep, I sat and listened to my belly.'}},
{{false,'No strength. I climb to the first floor in two goes.'},{false,'Nothing hurts, but somehow everywhere.'}},}local cM={1,1,1,2,2,3,2,3,3,1}function w.dx.draw(a,e)
local cf=aa.ILL[a.ill];a.who=a.who or A(900)local aA={};for Q,j in ipairs(a.seen)do aA[j]=true end
local bW=a.max-#a.seen
d.text(16,e-4,bW>0 and i(false,'Questions left: ')..bW or i(false,'No more questions, time to decide.'),410,19)
local E=d.oy;d.oy=0
f.show('office',8,116,471,322,function()f.mark(f.oval(113,226,76,94,24));f.mark({18,326,36,300,80,288,146,288,190,300,206,326})f.shape({206,168,190,184,206,186},2);f.shape(f.soft({204,124,464,124,464,232,204,232},2),2)
for c=0,2 do au(4,336+c*27,300)end
f.path({226,296,262,288});for c=0,2 do f.path({232,292+c*3,270,284+c*3})end;f.shape({214,300,226,278,288,278,282,300},2)f.solid(298,290,14,10);f.path({306,290,318,264})f.lines(200,302,271,5,2);f.box(198,300,276,8);f.slope(206,308,264,14,8)
for u=0,4 do for c=0,u do local k=11-u*1.6;f.solid(440-(u*(k+4))/2+c*(k+4)-k/2,242+u*10,k,O(3,k*0.7))end end;f.box(410,236,58,62)f.path({8,320,200,320});f.path({18,320,18,124,190,124,190,320});f.path({104,124,104,320})for u=0,2 do local l=178+u*62;for c=0,4 do au(c%3==1 and 5 or 4,36+c*33,l)end;f.box(18,l,172,4)end
end)d.rest()d.Face.who(22,136,1.82,{name='patient '..a.who,fem=a.who%2==0,age=22+a.who%52,craftId=11+a.who%9},2)d.cut(0,322,480,26);d.ink(8,322,464,2)local a5=a.seen[#a.seen]local cj=a.name and i(false,'Well, doctor? Tell me straight, I am sitting down.')or a5 and L(cL[a5][cf[a5+1]])or L(cK[cM[a.ill]][a.who%2+1])
if a5 and not a.name then d.text(220,132,L(bX[a5]),232,15);d.wrapAt(cj,220,154,238,24,3)else d.wrapAt(cj,220,140,238,25,4)end
local j='';for Q,c in ipairs(a.seen)do j=j..(j~=''and', 'or'')..L(bk[c][cf[c+1]])end
d.oy=E
d.wrap(i(false,'Notes: ')..(j==''and i(false,'nothing yet')or j)..'.',312,444,22,2)
local W=362
if not a.name then
for c,h in ipairs(bX)do local b,ap=8+(c-1)%2*236,W+D((c-1)/2)*60
if aA[c]then d.box(b+6,ap+4,216,46);d.text(b+6,ap+18,i(false,'asked'),216,16,true)else d.btn(b,ap,228,54,L(h),H(function()if bW>0 then a.seen[#a.seen+1]=c else d.err=i(false,'Time to decide.')end end))end
end
d.btn(8,548,300,66,i(false,'Give a diagnosis'),H(function()a.name=1 end))else
for c,z in ipairs(a.o)do local b,ap=8+(c-1)%2*236,W+D((c-1)/2)*60
d.btn(b,ap,c==5 and 464 or 228,54,L(aa.ILL[z][1]),H(function()if z==a.ill then J(#a.seen<=2 and 3 or#a.seen==3 and 2 or 1,i(false,'Right. A week later the patient came back well with a jar of jam.'))
else J(0,i(false,'You treated the wrong thing. It was: ')..d.lower(L(aa.ILL[a.ill][1]))..i(false,'. The patient came back in three days, grey and polite.'))end
end))end
d.btn(8,548,300,66,i(false,'Ask some more'),H(function()a.name=nil end))
end
d.btn(314,548,158,66,i(false,'Handbook'),H(function()a.book=1 end))end
end
do
local d=K.V
local D,ai,O,I,ah,R=K.math.fl,K.math.min,K.math.max,K.math.round,K.math.clamp,K.math.abs
local i=d.L
local G,bZ,bE,_,ak,N,bH=d.World,d.Hero,d.Scene,d.Transit,d.Odds,d.Rules,d.Week
local A=bE.dice
local function L(m)return i(m[1],m[2])end
local x={cur=nil,film=nil}d.Way=x
local bh={foot={{{false,'A cart has caught up with you. The carter moves over: "Get in, it is dull to be silent alone."'},{{false,'Get in'},{t=-20,e=8,m=5},{false,'He was silent all the way. But not alone.'}},{{false,'Walk on'},{m=2},{false,'The cart went round the bend. An hour later you overtook it.'}}},
{{false,'The footbridge has fallen in. One plank is left and a note: "it holds".'},{{false,'Across the plank'},{},{false,'It holds. Whoever wrote it knew.'},{3,62},{h=-4,st=5,t=20},{false,'It did hold. Until you. You are drying and thinking of the author.'}},{{false,'Look for a ford'},{t=40,e=-5},{false,'A cow found the ford. You followed her.'}}},
{{false,'Two men come towards you. They walk too much in step and look at your bag.'},{{false,'Walk straight and look them in the eye'},{m=6},{false,'They remembered they were going the other way.'},{5,50},{rob=30,st=12},{false,'They liked your eyes. They liked the purse better.'}},{{false,'Run across the field'},{e=-10,t=15},{false,'They did not follow over ploughed land: their boots were new.'},{2,68},{rob=30,h=-5,e=-10},{false,'They caught you at the second furrow. They gave the hat back.'}}},
{{false,'An apple tree by the road. Nobody\'s, apart from a sign "mine".'},{{false,'Fill your pockets'},{s=12,r=1},{false,'Sour. But plenty.'},{3,70},{s=6,h=-3,m=-3},{false,'The sign did not lie. The owner has a dog, too.'}},{{false,'Pass by'},{m=3},{false,'Somebody behind the tree praised you.'}}},
{{false,'A cloud lay down on the road, and the first drop went right down your collar.'},{{false,'Wait under a tree'},{t=45,e=4},{false,'A hare and a postman were there already. They moved over.'}},{{false,'Walk on, you are not sugar'},{h=-4,st=3},{false,'Not sugar. Yet you got soft.'}}},
{{false,'An old woman carries two baskets and pretends they are light.'},{{false,'Carry them'},{t=25,e=-6,s=25,m=8},{false,'There were bricks in the baskets. She gave you a pie, just as weighty.'}},{{false,'Say hello'},{},{false,'"Good health to you," she said with reproach.'}}},
{{false,'Fresh tracks on the road, with claws. The bushes ahead went quiet.'},{{false,'Sing loudly'},{m=5},{false,'The bushes left. Their ear was good.'},{5,64},{h=-10,st=12,hurt=1},{false,'The song was not liked. You fought it off with a stick.'}},{{false,'Go round by the field'},{t=35,e=-6},{false,'The field was calm, and had more tracks.'}}},
{{false,'A man sits on a stone mending his shoe. "I am walking round the world, three years so far to this county."'},{{false,'Share your food'},{r=-1,m=12,st=-8},{false,'He gave you a map. It shows every well and one bakery.'}},{{false,'Wish him luck'},{m=3},{false,'He wrote the wish down. He has a whole book of them.'}}},
{{false,'A purse lies in the ditch. A fine one. Suspiciously dry.'},{{false,'Pick it up'},{c=4,m=4},{false,'Four dollars inside and a note: "do not waste it".'},{6,60},{c=-3,st=6},{false,'A string, laughter in the bushes. You paid the boys for the lesson.'}},{{false,'Leave it'},{m=2},{false,'The bushes sighed, disappointed.'}}},
{{false,'A fork. The signpost has been turned, and not long ago.'},{{false,'Go by the sun'},{m=4},{false,'The sun did not let you down. You set the sign straight.'},{4,66},{t=50,e=-8},{false,'The sun went behind a cloud and you went into a bog.'}},{{false,'Wait for somebody'},{t=35,e=3},{false,'A passer-by showed the way and asked who had turned the sign.'}}},
},wheels={{{false,'A nail. One on the whole road, and you found it.'},{{false,'Mend it yourself'},{t=30,e=-8},{false,'Done. You kept the nail so nobody else would get it.'}},{{false,'Go on as it is'},{k=-2},{false,'You got there. The wheel now has a character.'}}},
{{false,'A herd is crossing. The herdsman sleeps on the last cow.'},{{false,'Wait'},{t=25,m=2},{false,'Sixty-two went by. One came back for another look.'}},{{false,'Squeeze through'},{t=5},{false,'You got through. A cow licked the glass.'},{3,58},{k=-1,t=15,m=-3},{false,'Horns left an autograph on the side.'}}},
{{false,'A man with a cello thumbs a lift. The cello is taller than he is.'},{{false,'Take him'},{c=2,m=8,t=8},{false,'He played all the way. It came out better on the bumps.'},{6,78},{rob=25,st=10},{false,'There was a gun in the case. And a very polite request.'}},{{false,'Drive past'},{m=-2},{false,'The cello watched you go.'}}},
{{false,'A knocking under the seat. Even, as if somebody wants to get out.'},{{false,'Stop and look'},{t=25,e=-4},{false,'The last owner\'s screwdriver. He must have looked for it.'}},{{false,'Sing louder than the knock'},{m=3},{false,'At the second verse the knock gave up.'},{6,50},{k=-2,t=20},{false,'At the second verse it fell off.'}}},
{{false,'The road is washed out. Some men with a horse are waiting and do not even hide it.'},{{false,'Pay and pass · $2'},{c=-2,t=10},{false,'They pulled you through. The horse got its share.'}},{{false,'At full speed'},{m=6},{false,'You flew over. The men clapped, the horse did not.'},{3,48},{k=-2,c=-3,t=40},{false,'You stuck halfway. The price went up.'}}},
{{false,'Someone comes out of the mist. He drives in the middle and seems to be reading.'},{{false,'Sound the horn and keep to the side'},{st=3},{false,'You passed each other. He waved the book.'},{3,74},{k=-2,h=-8,hurt=1},{false,'The book was more interesting. You are in the ditch.'}},{{false,'Stop and let him by'},{t=10},{false,'He stopped beside you and finished the chapter.'}}},
{{false,'Some boys sell water at a well that is free.'},{{false,'Buy · $1'},{c=-1,m=6,st=-4},{false,'Advice came with it: a pit beyond the hill. They did not lie.'}},{{false,'Draw it yourself'},{t=5},{false,'The bucket was theirs, too. You came to terms.'}}},
{{false,'A man in a cap takes a toll at the bridge. The cap belongs to another uniform.'},{{false,'Pay · $2'},{c=-2},{false,'He wrote a receipt. On the back was somebody\'s school test.'}},{{false,'Ask for his papers'},{m=8},{false,'He had none. The bridge opened by itself.'},{5,60},{c=-4,st=5},{false,'He had them. With the fine it cost more.'}}},
},}x.EV=bh
local function bJ(a,b)local o=d.person
local m=a.v and _.getVehicle(a.v)if b.t then
local F=(d.hour or 8)*60+(d.minute or 0)+b.t;F=ah(F,0,23*60+59);d.hour,d.minute=D(F/60),D(F%60)end
o.energy=ah(o.energy+(b.e or 0),0,100);o.health=ah(o.health+(b.h or 0),3,100);o.satiety=ah(o.satiety+(b.s or 0),0,100)
o.stress=ah((o.stress or 0)+(b.st or 0),0,100);o.mood=ah((o.mood or 60)+(b.m or 0),0,100)o.cash=O(0,o.cash+(b.c or 0));o.rations=O(0,(o.rations or 0)+(b.r or 0))local j=''if b.rob then local r=ai(o.cash,D(o.cash*b.rob/100)+1);o.cash=o.cash-r;if r>0 then j=' '..i(false,'Lost ')..d.dollars(r)..'.'end end
if m and b.k then m.cond=O(0,m.cond+b.k)end
if b.hurt and d.Body then j=j..' '..(d.Body.hurt(o,({'ribs','leg','arm','cut'})[A(4)],i(false,'An accident on the road.'))or'')end
return j
end
local function dj(b,a)local j={}local function q(m,da,cW)if m and m~=0 then j[#j+1]=i(da,cW)..' '..(m>0 and'+'or'')..m end end
q(b.t,'минут','minutes');q(b.e,'бодрость','energy');q(b.h,'здоровье','health');q(b.s,'сытость','food');q(b.c,'$','$');q(b.r,'пайки','rations');q(b.k,'состояние машины','vehicle')return j[1]and' ('..table.concat(j,', ')..')'or''end
function x.locked()return x.cur~=nil end
function x.start(F,bq)local o=d.person
if not o or x.cur or bq==d.hero then return false end
local m=F=='ride'and _.getVehicle(_.activeVid)or nil
if F=='ride'and(not m or m.hex~=d.hero or m.cond<=0)then return false,i(false,'No working vehicle here')end
if not G.routeSteps(bq)then return false,i(false,'No route')end
return K.tx(function()local Y,a0={},bq
while a0 and a0~=d.hero do table.insert(Y,1,a0);a0=G.routeParent(a0)end
table.insert(Y,1,d.hero)x.cur={m=F,v=m and m.id or nil,path=Y,i=1,to=bq,q=0,sp=1}
d.screen='way';return true
end)end
local function aF(a)return a.v and _.getVehicle(a.v)or nil end
function x.plan(a,c)local o,ag=d.person,a.path[a.i+1]if a.m=='foot'then
local b7=d.cost(d.hero,ag,d.boat)or 8
local h,as=bZ.stepEnergy(o,b7),O(10,b7*12)
if c==2 then return I(as*0.7),O(1,I(h*1.5)),3+(G.T(ag)==3 and 4 or 0)end
return as,h,0
end
local m=aF(a);local au=_.roadClass(ag)local c2=_.hexHours(m,au>=2)local h=O(1,D(bZ.stepEnergy(o,4)*(m.kind=='car'and 0.35 or 0.6)))
local aN=m.kind=='car'and(au==0 and _.spec(m)[9]or 2)or m.kind=='cart'and 2 or 1
return I(c2*60*({1,0.75,1.3})[c]),c==2 and h+1 or h,I(aN*({1,2.2,0.4})[c]+(m.cond<4 and 4 or 0)),m.kind=='car'and(c==2 and 2 or 1)or 0
end
function x.town(a)local j=G.S(d.hero);local p=j and G.Cities()[j];return p and not p.ghost and j or nil end
local function J(a,cE)x.cur=nil
d.sel,d.center=d.hero,d.hero
_.syncHere();G.updateRoutes()local j=G.S(d.hero)if j then d.Know.onArrive(j);d.Store.swapActiveTown(j);d.screen='place'else d.screen='map'end
if d.Story then d.Story.check()end
if cE then d.err=cE end
if d.Story and d.Story.pending then d.screen='story'end
end
function x.stop()local a=x.cur;if not a then return false end;return K.tx(function()J(a,a.msg);return true end)end
local function b8(o)if not o.alive and(o.deathCause==nil or o.deathCause=='exhaustion')then o.deathCause='road'end;if not o.alive then x.cur=nil end;return not o.alive end
function x.limit(a)return(a.m=='ride'and aF(a)and aF(a).kind=='car'and 24 or 22)*60 end
function x.go(c)local a,o=x.cur,d.person
if not a or a.ev then return false end
local m=aF(a);local ag=a.path[a.i+1]if a.m=='ride'then
if not m or m.cond<=0 then return x.stop()end
if m.kind=='car'and(m.fuel or 0)<=0 then d.err=i(false,'The tank is empty. Leave the car here and walk on, it will wait.');return false end
if m.kind=='boat'and not _.shore(ag)then return K.tx(function()J(a,i(false,'On foot from here: the boat stays by the water.'));return true end)end
end
local as,h,aN,cX=x.plan(a,c)local aT=(d.hour or 8)*60+(d.minute or 0)if aT+as>x.limit(a)then d.err=i(false,'It is too late. You need a place for the night.');return false end
if o.energy-h<K.cfg.energyStop then d.err=i(false,'No strength left. Rest or stay for the night.');return false end
return K.tx(function()a.msg,a.sp=nil,c
aT=aT+as;d.hour,d.minute=D(aT/60),D(aT%60)o.energy=O(0,o.energy-h)d.hero=ag;a.i=a.i+1
if m then m.hex=ag;if m.kind=='car'then m.fuel=O(0,m.fuel-cX)end end
d.Items.onHexEnter(ag);if m then _.activeVid=m.id end;_.syncHere()
if aN>0 and A(100)<=aN then
if m then m.cond=O(0,m.cond-2);a.msg=m.kind=='car'and i(false,'Something crunched and went its own way.')or i(false,'The axle creaked and sagged.')if m.cond==0 then a.msg=i(false,'It goes no further. You have arrived, but not there.')elseif c==2 and A(100)<=12 then a.msg=a.msg..bJ(a,{h=-6,hurt=1})end
else o.health=O(3,o.health-3);a.msg=i(false,'Haste, a stone, a knee. The stone is fine.')end
end
if a.i>=#a.path then J(a,a.msg);return true end
local j=x.town(a)if j and j~=a.seen then a.seen=j;a.msg=(a.msg and a.msg..' 'or'')..i(false,'You have entered the town of ')..G.title(G.Cities()[j])..'.'end
a.q=a.q+1
local c5=aT>=20*60 and 8 or 0
if not d.noEvents and not j and A(100)<=a.q*9+c5 then
local ab=bh[a.m=='foot'and'foot'or'wheels'];local r=A(#ab);if r==a.last then r=r%#ab+1 end
a.ev,a.last,a.q=r,r,0
end
return true
end)end
function x.answer(c)local a=x.cur;local h=a and a.ev and bh[a.m=='foot'and'foot'or'wheels'][a.ev]
if not h then return false end
local E=h[c+1]if(E[2].c or 0)<0 and d.person.cash<-E[2].c then d.err=i(false,'You do not have that much.');return false end
if(E[2].r or 0)<0 and(d.person.rations or 0)<1 then d.err=i(false,'You have no rations.');return false end
return K.tx(function()local au=not E[4]or A(100)<=ah(E[4][2]+(ak.s(E[4][1])-5)*6,8,95)local b=au and E[2]or E[5]a.ev=nil;a.msg=L(au and E[3]or E[6])..bJ(a,b)..dj(b,a)b8(d.person);return true
end)end
function x.rest()local a,o=x.cur,d.person
if not a or a.ev then return false end
if(d.hour or 8)>=21 then d.err=i(false,'Too late for a rest, time to sleep.');return false end
if o.energy>=96 and o.satiety>60 then d.err=i(false,'You are fresh and fed.');return false end
return K.tx(function()local bK=o.satiety<70 and(o.rations or 0)>0
if bK then o.rations=o.rations-1 end
bJ(a,{t=60,e=9,s=bK and 40 or 0,st=-3})a.msg=bK and i(false,'A fire, a ration and an hour of quiet.')or i(false,'An hour on the grass. A cloud looked like your boss.');return true
end)end
local function de(a)if x.town(a)then return nil,d.Trip and''or''end
if a.m=='ride'and aF(a)and aF(a).kind=='car'then return'ride'end
return d.person.tent and'tent'or'open'end
function x.night()local a,o=x.cur,d.person
if not a or a.ev then return false end
return K.tx(function()local ci=bH.newLedger(o)if(o.rations or 0)>0 and o.satiety<60 then o.rations=o.rations-1;o.satiety=ah(o.satiety+40,0,100)end
local bn=de(a)d.pause(4)bH.passNight(ci,bn)if b8(o)then d.screen='bio_end';return true end
d.hour,d.minute=8,0
a.q=ai(a.q+2,6)a.msg=bn=='open'and i(false,'A night under the sky. The stars were good, the ground was not.')or bn=='tent'and i(false,'A night in the tent. Somebody walked around it and sighed.')or bn=='ride'and i(false,'A night on the back seat. You now have its shape.')or i(false,'A night under a roof.')
if(o.illness or 0)>=2 then a.msg=i(false,'You have fallen ill on the road. Find a doctor in the next town.')end
if(d.Biz and d.Biz.pendingEvent)or(d.Social and d.Social.pendingReq)or d.Scene.q[1]or(d.Events and d.Events.pending)or(d.Story and d.Story.pending)then bH.afterTurn(ci,false)end
return true
end)end
function x.fuel()local a=x.cur;local m=a and aF(a)if not m then return false end
if m.kind=='car'and m.fuel<_.tank(m)then
if not x.town(a)then d.err=i(false,'Petrol is sold only in towns.');return false end
elseif m.cond>=9 then d.err=i(false,'Everything is in order.');return false
elseif not x.town(a)and not d.Items.hasItem(9)then d.err=i(false,'On the road you mend with your own parts, and you have none.');return false end
local an,F=_.refuelOrRepair(m);if not an then d.err=F else a.msg=i(false,'Done, you can go.')end
return an
end
function x.onward()local a=x.cur
if not a then return false end
local dc=a.seen
for Q=1,90 do
if not x.go(a.sp or 1)then break end
if x.cur~=a or a.ev or a.msg or a.seen~=dc then break end
d.pause(3)end
return true
end
local function c8(k,n)local g,aX,c={},{},1
local bR={};for Q,a in ipairs(G.Cities()[n].cells)do bR[a]=true end;if G.Cities()[n].stop then bR[G.Cities()[n].stop]=true end
for Q,a in ipairs(G.Cities()[k].cells)do g[#g+1]=a;aX[a]=0 end
local bA=G.Cities()[k].stop;if bA and not aX[bA]then g[#g+1]=bA;aX[bA]=0 end
while g[c]do
local z=g[c];c=c+1
if bR[z]then local a7={};while z~=0 do table.insert(a7,1,z);z=aX[z]end;return a7 end
for v=1,6 do local a4=G.near(z,v);if a4 and not aX[a4]and G.railed(z,a4)then aX[a4]=z;g[#g+1]=a4 end end
end
end
local function df(k,n)local aG,aI=G.xy(k);local be,bf=G.xy(n);local v=O(R(aG-be),R(aI-bf));local o={}
for c=0,v do o[c+1]=1+I(aG+(be-aG)*c/v)+I(aI+(bf-aI)*c/v)*d.cols end
return o
end
local cJ={rail='train',air='plane',bus='bus',lift='lorry'}function x.roll(am,br,aY,di)x.film=nil
if not d.canFilm or not d.person.alive or br==aY then return end
local k,n=G.S(br),G.S(aY);local Y
if am=='rail'or am==nil then Y=k and n and c8(k,n)end
if not Y and am~='air'then local p=n or-1;Y=G.roadPath(br,function(z)return z==aY or G.S(z)==p end);if Y and am==nil then am='bus'end end
if am=='air'or not Y then Y=df(br,aY);if am~='air'then am=am or'bus'end end
if#Y<3 then return end
local y={m=am or'rail',path=Y,at=1,step=am=='air'and 2 or 1,from=k,to=n,err=d.err,t0=di,t1=d.elapsed*24+(d.hour or 8),n=0}if#Y>40*y.step then y.step=math.ceil(#Y/40)end
y.ev=d.screen=='scene'and d.Scene.q[1]~=nil
x.film=y;d.err=nil
end
function x.tick()local y=x.film
if not y then return false end
y.wait=nil
local cc=D(#y.path/2)if y.ev and y.at+y.step>cc then y.ev=nil;y.at=O(1,cc);d.screen='scene';return true end
y.at=y.at+y.step
if y.at>=#y.path then return x.land()end
return true
end
function x.land()
local y=x.film;if not y then return false end
x.film=nil;d.err=y.err
local j=y.back or(G.S(d.hero)and'place'or'map')d.screen=y.ev and'scene'or j~='way'and j or G.S(d.hero)and'place'or'map'return true
end
function x.force(j)local y=x.film
if y then
if j=='way'then return nil end
if j=='scene'and not y.ev and d.Scene.q[1]then return nil end
if j~='scene'then y.back=j end
return'way'end
if x.cur and j~='way'then return'way'end
end
local function aP(y)if y.wait then return end
y.wait=true
local an,u=pcall(function()return ctx:after(y.m=='air'and 500 or 420,function()
if x.film~=y or not y.wait or d.task then y.wait=nil;return end
d.run(function()return d.ready(d.act(x.tick))end,false)end)end)y.hand=not an or u==false
end
local function cz(Y,V,a8,bx,aY)local av=d.oy;d.oy=0
local aw=G.travel(Y,V,a8);local b,e=aw(Y[V])
if a8 then local t,m=aw(aY or Y[#Y]);local v=O(1,((t-b)^2+(m-e)^2)^0.5)for c=34,ai(v,420),22 do local k,n=b+(t-b)*c/v,e+(m-e)*c/v;local h,y=k+(t-b)*12/v,n+(m-e)*12/v;if k>2 and k<478 and h>2 and h<478 and n>90 and n<425 then for g=-1,1 do d.line(k,n+g,h,y+g)end end end end
local cw=bx=='hero'local q,B=cw and 23 or 30,cw and 27 or 18
d.cut(b-q,e-B-2,q*2,B*2);d.box(b-q,e-B-2,q*2,B*2);d.box(b-q+1,e-B-1,q*2-2,B*2-2);d.pic(bx,b,e-2)d.cut(0,0,480,84);d.cut(0,428,480,372);d.ink(0,428,480,3)d.oy=av
end
local function bs(b,e,c3,m,F)
d.text(b,e,c3,130,15);d.box(b+120,e+2,98,12);local r=D(94*ah(m,0,F)/F);if r>0 then d.ink(b+122,e+4,r,8)end
end
N.add('way',{false,'The road'},{false,'Get there on foot or in your vehicle. Every move is one square of the map.'},
{false,'Choose a pace, calm or fast. Faster takes more strength, fuel and risk. "Rest" gives strength back in an hour, "Night" takes you to the morning. In a town on the way you may refuel, mend or stay. "Go on" keeps the pace until a decision is needed.'},
{false,'On the road you meet people, beasts and weather. How it ends depends on your traits.'})local function cV(y)local a8=y.m=='air'local V=ai(y.at,#y.path)cz(y.path,V,a8,cJ[y.m]or'bus')
local bU=(V-1)/O(1,#y.path-1)local B=D(y.t0+(y.t1-y.t0)*bU)%24
d.header((y.from and G.title(G.Cities()[y.from])or i(false,'The road'))..' - '..(y.to and G.title(G.Cities()[y.to])or''),i(false,'on the way, about ')..(B<10 and'0'or'')..B..':00')
d.box(16,440,448,18);d.ink(19,443,D(442*bU),12)local b1=a8 and{{false,'Below lie fields like a quilt sewn by different people.'},{false,'You went round a cloud. It took offence.'},{false,'The stewardess hands out sweets and calm.'}}
or{{false,'Poles walk past the window, all of them the other way.'},{false,'Your neighbour lays out food as if for a week.'},{false,'At a crossing somebody waves to everyone at once.'},{false,'The road turned and the sun changed seats.'}}
d.wrap(L(b1[D(bU*#b1*0.999)+1]),474,444,26,3)if y.hand then d.btn(8,600,464,70,i(false,'Further'),x.tick)end
d.btn(8,680,464,66,i(false,'Arrive at once'),x.land)if not d.dry and not d.hostFilm and not y.hand then aP(y)elseif d.hostFilm then y.wait=true end
end
local function cT()if x.film then return cV(x.film)end
local a,o=x.cur,d.person
if not a then d.screen=G.S(d.hero)and'place'or'map';return end
if not a.ev and N.gate('way')then return end
local m=aF(a)if a.m=='ride'and not m then a.m,a.v='foot',nil end
cz(a.path,a.i,false,a.m=='foot'and'hero'or m.kind=='car'and'call'or'lorry')d.header((a.m=='foot'and i(false,'On foot: ')or _.name(m)..': ')..G.shortPlace(a.to),i(false,'squares left ')..#a.path-a.i..' · '..(#a.path-a.i)*10 ..i(false,' km'))
bs(16,418,i(false,'Energy'),o.energy,100);bs(246,418,i(false,'Food'),o.satiety,100)if m and m.kind=='car'then bs(16,440,i(false,'Fuel'),m.fuel,_.tank(m))else d.text(16,440,i(false,'Rations: ')..(o.rations or 0),220,15)end
if m then bs(246,440,i(false,'Condition'),m.cond,10)else d.text(246,440,o.tent and i(false,'You have a tent')or i(false,'No tent'),220,15)end
d.line(14,462,466,462)local e=468
if a.ev then
local h=bh[a.m=='foot'and'foot'or'wheels'][a.ev]
d.wrap(L(h[1]),e,444,26,5)for c=1,2 do d.btn(8,630+(c-1)*66,464,60,L(h[c+1][1]),function()x.answer(c)end)end
return
end
N.mark('way',440,470)if a.msg then e=d.wrap(a.msg,e,414,20,3)+2 end
local ag=a.path[a.i+1]local k={}if G.W(ag)then k[#k+1]=i(false,'water')elseif G.T(ag)==3 then k[#k+1]=i(false,'hills')end
if G.B(ag)==1 then k[#k+1]=i(false,'forest')end
if _.roadClass(ag)>0 then k[#k+1]=i(false,'a road')else k[#k+1]=i(false,'no road')end
local j=G.S(ag);if j and not G.Cities()[j].ghost then k[#k+1]=G.title(G.Cities()[j])end
if e<532 then d.text(16,e,i(false,'Ahead: ')..table.concat(k,', ')..'.',414,18)end
local P=a.m=='foot'and{{false,'Walk'},{false,'Fast'}}or{{false,'Steady'},{false,'Fast'},{false,'Slow'}}local cr=a.m=='foot'and{1,2}or{3,1,2}local q=#cr==2 and 230 or 152
for r,c in ipairs(cr)do
local b=8+(r-1)*(q+4);local as,h,aN=x.plan(a,c)
d.card(b,556,q,78,function()x.go(c)end)d.bold(b+4,561,L(P[c]),q-8,20,true)d.text(b+4,587,(as>=60 and D(as/60)..i(false,' h ')or'')..(as%60>0 and as%60 ..i(false,' min')or'')..i(false,', energy ')..h,q-8,15,true)d.text(b+4,608,aN>0 and i(false,'risk ')..aN..'%'or i(false,'no risk'),q-8,15,true)
end
local cF=m and 113 or 152;local bg={{i(false,'Rest'),x.rest},{i(false,'Night'),x.night}}if m then bg[3]={m.kind=='car'and m.fuel<_.tank(m)and i(false,'Petrol')or i(false,'Repair'),x.fuel}end
bg[#bg+1]={m and i(false,'Go on')or i(false,'Go on'),x.onward}
for c,n in ipairs(bg)do d.btn(8+(c-1)*(cF+4),640,cF,52,n[1],n[2])end
local p=x.town(a)d.btn(8,698,464,50,p and i(false,'Stay in ')..G.title(G.Cities()[p])or a.m=='ride'and i(false,'Leave the vehicle and get off')or i(false,'Leave the way'),x.stop)
end
K.reg('way',{reset=function()x.cur,x.film=nil,nil end,extra=function()return{c=x.cur}end,setExtra=function(b)x.cur,x.film=b.c,nil end,screens={way=cT},})
end
