local K=L17
do
local a=K.V
local S,aj,Y,U,W,a2=K.math.fl,K.math.min,K.math.max,K.math.round,K.math.clamp,K.math.abs
local d=a.L
local B,V,X,ao=a.World,a.Hero,a.Scene,a.Jobs
local C=X.dice
local function L(M)return d(M[1],M[2])end
local function J()return a.elapsed or 0 end
local n={cur=nil,next=10,last=-9,n=0,three=0,log={}}a.Hands=n
local cf={'lathe','lathe','lathe','lathe','lathe','lathe','lathe','field','till','field','ledger','dx','ledger','truth','truth','ledger','pipes','pipes','lathe','order','lathe','pipes','order','truth','tune','seek'}
local cr={[96]='till',[98]='till',[99]='quiz',[100]='quiz',[106]='order',[112]='quiz',[16]='quiz',[80]='quiz',[81]='quiz',[84]='order',[87]='quiz',[92]='seek',[61]='seek',[62]='seek',[63]='seek',[82]='dx',[86]='tune',[90]='ledger',[77]='quiz',[14]='cut',[15]='cut',[13]='dx',[54]='scale',[55]='scale',[56]='scale',[42]='pipes',[64]='pipes',[50]='order',[34]='pipes',[53]='truth',[65]='order',[57]='ledger'}
n.BY,n.ROLE=cf,cr
function n.kind(E)return E and(cr[E.roleId]or cf[E.craftId or 3])end
function n.pick(E)local c=n.kind(E)if c=='cut'then return({'cut','dx','cut','scale'})[C(4)]elseif c=='dx'then return C(2)==1 and'dx'or'scale'elseif c=='scale'and E.roleId==55 then return C(2)==1 and'dx'or'scale'end
if c=='motor'or c=='wheel'then if a.year<1912 then return'load'end;return C(3)==1 and(c=='motor'and'wheel'or'motor')or c end
if c=='wire'and a.year<1890 then return'pipes'end
if n.more and n.more[c]then return n.more[c](E)end
return c
end
local function aK()local E=ao.current;local j=V.craftLevel(a.person,E and E.craftId or 3);return j<30 and 1 or j<60 and 2 or 3 end
local A={}n.G=A
local function ai(am,dD)local b,h,E=n.cur,a.person,ao.current
b.stars,b.text=am,dD
a.Odds.xp(2+am*3)if b.gig then b.gain=a.Gigs.done(b,am);return end
local bm=a.Runs and a.Runs.cur
if bm and bm.at and bm.todo then bm.todo,bm.stars=nil,am end
if#n.log<4 and(am==3 and C(2)==1 or am==0 and C(3)==1)then n.log[#n.log+1]={k=b.k,s=am,d=J()+15+C(40)}end
local o=''n.n=n.n+1;if am==3 then n.three=n.three+1 end
if E then
local av=am>0 and Y(1,U(E.weeklyPay*({0.04,0.09,0.16})[am]))or 0
if av>0 then h.cash=h.cash+av;o=d(false,'Extra pay ')..a.dollars(av)..'. 'end
local aA=({1,1,2,4})[am+1];V.gainCraft(h,E.craftId or 3,aA);o=o..V.craftName(E.craftId or 3)..' +'..aA..'. 'if am==0 then h.stress=aj(100,(h.stress or 0)+8);o=o..d(false,'Stress +8. ')end
if am==3 then
h.mood=aj(100,(h.mood or 60)+8)if a.Politics then a.Politics.addFame(E.cid,2)end
o=o..d(false,'People talk of you. ')if n.three%5==0 then h.hasRec=true;o=o..d(false,'The boss wrote you a reference. ')end
end
end
b.gain=o
a.log(d(false,'Work'),L(A[b.k].name)..': '..({d(false,'a failure'),d(false,'it will do'),d(false,'well done'),d(false,'brilliant')})[am+1]..'.')end
local function dH(g,e,T,ak)for c=-T,T,2 do local w=S(ak(c));if w>0 then a.ink(g-w,e+c,w*2+1,2)end end end
local function at(c9)return function()K.tx(function()c9(n.cur);return true end)end end
n.finish,n.act=ai,at
local cY={{{false,'clear'},{false,'rattling'},{false,'a murmur in the heart'}},{{'36,6','98.6'},{'37,5','99.5'},{'39,4','103'}},{{false,'soft'},{false,'sore on the right'},{false,'sore in the pit'}},
{{false,'normal'},{false,'inflammation'},{false,'low iron'}},{{false,'as usual'},{false,'red'},{false,'a white coating'}},{{false,'eats as everybody'},{false,'mushrooms yesterday'},{false,'nothing but rusks'}},
}local a9={{{false,'A cold'},1,2,1,1,2,1},{{false,'Pneumonia'},2,3,1,2,1,1},{{false,'Tonsillitis'},1,3,1,2,3,1},{{false,'Appendicitis'},1,2,2,2,1,1},{{false,'Poisoning'},1,2,3,1,1,2},{{false,'Anaemia'},3,1,1,3,1,3},{{false,'A stomach ulcer'},1,1,3,3,1,3},{{false,'A weak heart'},3,1,1,1,1,1},{{false,'Overwork'},1,1,1,1,1,1},{{false,'Bronchitis'},2,2,1,2,2,1},
}n.ILL=a9
A.dx={name={false,'Seeing a patient'}}function A.dx.new(b,ad)b.ill,b.seen,b.max,b.who=C(#a9),{},ad==1 and 4 or 3,C(900)local N,ar={b.ill},{[b.ill]=true}while#N<5 do local c=C(#a9);if not ar[c]then ar[c]=true;N[#N+1]=c end end
table.sort(N);b.o=N
end
local function c1(b)local e=72
for P,v in ipairs(b.o)do
local o=''for c=1,6 do local j=a9[v][c+1];if j>1 then o=o..(o~=''and', 'or'')..L(cY[c][j])end end
a.bold(16,e,L(a9[v][1]),448,20)e=a.wrap(o==''and d(false,'everything else is normal')or o,e+26,444,21,3)+12
end
a.btn(8,622,464,60,d(false,'Back to the patient'),at(function()b.book=nil end))end
local cj={{false,'soda'},{false,'aspirin'},{false,'quinine'},{false,'mint'},{false,'sulphur'},{false,'zinc'}}A.scale={name={false,'A medicine by prescription'}}
function A.scale.new(b,ad)b.w=ad==1 and{1,3,9}or{1,3,9,27}b.need,b.drug,b.i,b.l,b.r,b.miss={},{},1,{},{},0
for c=1,3 do b.need[c]=1+C(ad==1 and 12 or 39);b.drug[c]=(C(2)+(c-1)*2-1)%#cj+1 end
for c=1,#b.w do b.l[c],b.r[c]=false,false end
end
n.DRUG=cj
A.pipes={name={false,'The network'}}local bn,bo={0,1,0,-1},{-1,0,1,0}local function b4(r,j)for P=1,j do r=((r<<1)&15)|(r>>3)end;return r end
function A.pipes.new(b,ad)b.w,b.h=ad==1 and 4 or 5,ad==3 and 5 or 4
local w,y=b.w,b.h
local _
for P=1,60 do
local ag,ar,an=1,{[1]=true},{1}
while ag~=w*y do
local N={}for q=1,4 do local g,e=(ag-1)%w+bn[q],S((ag-1)/w)+bo[q];if g>=0 and g<w and e>=0 and e<y and not ar[1+g+e*w]then N[#N+1]=1+g+e*w end end
if#N==0 then break end
ag=N[C(#N)];ar[ag]=true;an[#an+1]=ag
end
if ag==w*y and(not _ or a2(#an-(w+y+1))<a2(#_-(w+y+1)))then _=an end
end
_=_ or(function()local u={};for g=1,w do u[g]=g end;for e=2,y do u[#u+1]=e*w end;return u end)()local r={}for v=1,w*y do r[v]=({5,3,3,7,5})[C(5)]end
local function bq(s,D)local Q=D-s;return Q==1 and 2 or Q==-1 and 4 or Q==w and 3 or 1 end
for c,v in ipairs(_)do
local s=c==1 and 4 or bq(v,_[c-1]);local D=c==#_ and 2 or bq(v,_[c+1])
r[v]=(1<<(s-1))|(1<<(D-1))end
local aT=0
for v=1,w*y do local j=C(4)-1;local dE=r[v];r[v]=b4(dE,j)end
for P,v in ipairs(_)do for j=0,3 do local s=r[v];local c=P;local dn=c==1 and 4 or bq(v,_[c-1]);local dp=c==#_ and 2 or bq(v,_[c+1]);if b4(s,j)==(1<<(dn-1))|(1<<(dp-1))then aT=aT+j;break end end end
b.m,b.need,b.n=r,aT,0
end
function A.pipes.lit(b)local w,y,aL,u,c=b.w,b.h,{},{},1
if b.m[1]&8~=0 then u[1]=1;aL[1]=true end
while c<=#u do
local v=u[c];c=c+1
for q=1,4 do if b.m[v]&(1<<(q-1))~=0 then
local g,e=(v-1)%w+bn[q],S((v-1)/w)+bo[q];local E=1+g+e*w
if g>=0 and g<w and e>=0 and e<y and not aL[E]and b.m[E]&(1<<((q+1)%4))~=0 then aL[E]=true;u[#u+1]=E end
end end
end
return aL,aL[w*y]and b.m[w*y]&2~=0
end
function A.pipes.draw(b,e)local aL=A.pipes.lit(b)local o=S(aj(420/b.w,440/b.h));local cd=S(240-o*b.w/2)a.text(16,e,d(false,'Turns: ')..b.n..d(false,' · a master needs ')..b.need,448,18);e=e+32
a.ink(cd-16,e+o/2-5,16,11);a.ink(cd+o*b.w,e+o*(b.h-0.5)-5,16,11)for v=1,b.w*b.h do
local g,by=cd+(v-1)%b.w*o,e+S((v-1)/b.w)*o
a.box(g,by,o,o)local bc,bd,p=g+o/2,by+o/2,7
for q=1,4 do if b.m[v]&(1<<(q-1))~=0 then
local bO,aF=q==4 and g or q==2 and bc or bc-p,q==1 and by or q==3 and bd or bd-p
local bN,bL=q%2==0 and o/2 or p*2,q%2==1 and o/2 or p*2
a.ink(bO,aF,bN,bL);if not aL[v]then if q%2==0 then a.cut(bO,aF+3,bN,bL-6)else a.cut(bO+3,aF,bN-6,bL)end end
end end
if aL[v]then a.ink(bc-10,bd-10,20,20)else a.ink(bc-10,bd-10,20,20);a.cut(bc-7,bd-7,14,14)end
a.hit(g,by,o,o,at(function()b.m[v]=b4(b.m[v],1);b.n=b.n+1
local P,Z=A.pipes.lit(b)if Z then ai(b.n<=b.need+3 and 3 or b.n<=b.need*2+4 and 2 or 1,d(false,'It runs! Somewhere in the house they gasped and thanked the wall.'))end
end),'piece')end
end
A.lathe={name={false,'An exact part'}}local c_={{{false,'Scraper'},{false,'Cutter'},{false,'Sandpaper'}},{{false,'Big shears'},{false,'Scissors'},{false,'A blade'}},{{false,'Roughing tool'},{false,'Finishing tool'},{false,'Grinding'}},{{false,'Axe'},{false,'Plane'},{false,'Sandpaper'}}}
local cX={1,2,3,4,3,3,3,[19]=3,[21]=4}function A.lathe.new(b,ad)b.over,b.size,b.n,b.max,b.a=26+C(22),40+C(50),0,9-ad,aK()end
function A.lathe.draw(b,e)local E=ao.current;local p=c_[cX[E and E.craftId or 3]or 3]a.bold(16,e,d(false,'Wanted ')..b.size..d(false,' mm, now ')..b.size+b.over,448,22)
a.text(16,e+30,d(false,'Passes left: ')..b.max-b.n,448,18);e=e+66
local N,w=a.oy,40+b.over*1.7
a.ink(20,e+20,34,170);a.cut(26,e+30,8,150);a.ink(54,e+78,14,54)a.box(68,e+105-w,300,w*2);a.box(69,e+106-w,298,w*2-2)for c=0,7 do a.line(80+c*36,e+105-w,72+c*36,e+105+w)end
for c=0,18 do a.ink(68+c*16,e+64,9,2);a.ink(68+c*16,e+145,9,2)end
a.g:polyline({368,e+105-S(w)+N,386,e+85-S(w)+N,440,e+85-S(w)+N,440,e+105-S(w)+N,368,e+105-S(w)+N})a.text(372,e+52,d(false,'to'),60,16)e=e+226
if b.msg then a.text(16,e,b.msg,448,19,true)end
e=e+34
local b3=({3,2,1})[b.a]local aP={{9,3+b3},{4,b3-1>0 and b3-1 or 1},{1,0}}for c=1,3 do
local g=8+(c-1)*156
a.btn(g,e,152,92,'',at(function()local s,D=aP[c][1],aP[c][2];local cy=Y(1,s-D+C(D*2+1)-1)b.over=b.over-cy;b.n=b.n+1;b.msg=d(false,'Taken off ')..cy..d(false,' mm')
if b.over<0 then
if b.over==-1 then ai(1,d(false,'A millimetre too thin. They took the part, but made a face.'))else ai(0,d(false,'Spoilt. The part was hung on the wall as an example.'))end
elseif b.over==0 then ai(3,d(false,'Size for size. The foreman tried the gauge, took off his glasses and shook hands with the machine.'))elseif b.n>=b.max then ai(b.over<=2 and 2 or b.over<=6 and 1 or 0,d(false,'The tool is blunt. Millimetres over: ')..b.over..'.')end
end))a.text(g+4,e+12,L(p[c]),144,16,true);a.bold(g+4,e+50,aP[c][2]==0 and'1'or Y(1,aP[c][1]-aP[c][2])..'-'..aP[c][1]+aP[c][2],144,22,true)end
a.btn(8,e+106,464,58,d(false,'Hand it in as it is'),at(function()ai(b.over<=1 and 3 or b.over<=3 and 2 or b.over<=8 and 1 or 0,d(false,'Handed in. Millimetres over: ')..b.over..'.')end))
end
local bz={1,5,10,25,50,100,200}local ce={{false,'A lady with a lapdog'},{false,'A boy with a note'},{false,'A sailor'},{false,'An old man who counts aloud'},{false,'A schoolmistress'}}
A.till={name={false,'The queue at the till'}}local function c8(j)local c=0;for v=#bz,1,-1 do c=c+j//bz[v];j=j%bz[v]end;return c end
local function dk(j)return'$'..j//100 ..'.'..(j%100<10 and'0'or'')..j%100 end
function A.till.new(b,ad)b.i,b.q,b.put,b.bad,b.more=1,{},{},0,0;for c=1,3 do local aW=ad==1 and C(38)*5 or C(380);b.q[c]={aW,aW<=100 and(C(2)==1 and 100 or 200)or aW<=200 and 200 or 500,C(#ce)}end end
n.BUYER=ce
function n.change(b,ae,j)local u=b.q[b.i];local aT=u[2]-u[1]if ae~=aT then b.bad=b.bad+1;b.note=d(false,'Last buyer: wrong, it should be ')..dk(aT)..'.'else b.more=b.more+j-c8(aT);b.note=d(false,'The last buyer is content.')end
b.put={};b.i=b.i+1
if b.i>3 then b.i=3;ai(b.bad==0 and(b.more<=1 and 3 or 2)or b.bad==1 and 1 or 0,b.bad==0 and d(false,'The queue melted away. Even the lapdog bowed.')or d(false,'You counted it together, aloud, with the whole shop.'))end
end
local cU={{false,'Borscht'},{false,'Cutlet'},{false,'Pancakes'},{false,'Fish soup'},{false,'Goulash'},{false,'Porridge'},{false,'Pie'},{false,'Tea'},{false,'Jelly'}}local bF={{false,'Titles'},{false,'The chase'},{false,'The kiss'},{false,'The duel'},{false,'The wedding'},{false,'The train'},{false,'The storm'},{false,'Tears'},{false,'The end'}}
A.order={name={false,'Everything in order'}}function A.order.new(b,ad)b.s,b.put={},{};local ar={};while#b.s<3+ad do local c=C(9);if not ar[c]then ar[c]=true;b.s[#b.s+1]=c end end end
function A.order.draw(b,e)local E=ao.current;local G=not b.gig and E and E.craftId==23 and bF or cU
if not b.go then
e=a.wrap(G==bF and d(false,'The film tore. Join the pieces like this:')or d(false,'The waiter said it in one breath:'),e,444,26)+12
for c,v in ipairs(b.s)do a.bold(60,e+(c-1)*46,c..'. '..L(G[v]),380,26)end
a.btn(8,600,464,70,d(false,'Got it'):gsub('<(.-)|(.-)>',a.person.sex==2 and'%2'or'%1')..'',at(function()b.go=1 end));return
end
a.text(16,e,d(false,'What was number ')..#b.put+1 ..'?',448,21);e=e+36
for c=1,#b.s do a.box(8+(c-1)*77,e,72,40);if b.put[c]then a.text(10+(c-1)*77,e+12,L(G[b.put[c]]),68,14,true)end end
e=e+60
for v=1,9 do a.btn(8+(v-1)%3*156,e+S((v-1)/3)*92,152,84,L(G[v]),at(function()b.put[#b.put+1]=v
if#b.put==#b.s then
local Z=0;for c=1,#b.s do if b.s[c]==b.put[c]then Z=Z+1 end end
local bV=#b.s-Z
ai(bV==0 and 3 or bV<=2 and 1 or 0,bV==0 and d(false,'Word for word. Somebody at the third table wept with pleasure.')or G==bF and d(false,'The wedding came before they met. The hall decided it was art.')or d(false,'The sailor was brought jelly. He ate it and asked for an explanation.'))
end
end))end
end
local bG={{false,'The cook'},{false,'The watchman'},{false,'The driver'},{false,'The seamstress'}}A.truth={name={false,'Testimonies'}}local function b8(b,aB)local j=0;for c=1,4 do local o=b.s[c];local M;if o[1]==1 then M=aB==o[2]elseif o[1]==2 then M=aB~=o[2]else M=aB==o[2]or aB==o[3]end;if M then j=j+1 end end;return j end
n.truths=b8
function A.truth.new(b,ad)for P=1,400 do
b.s={}for c=1,4 do local p=C(ad==1 and 2 or 3);local s=C(4);local D=s%4+1;if p==2 and C(2)==1 then s=c end;b.s[c]={p,s,D}end
b.n=C(2)==1 and 1 or ad==1 and 3 or C(3)local aJ,aB=0,0
for f=1,4 do if b8(b,f)==b.n then aJ=aJ+1;aB=f end end
if aJ==1 then b.who=aB;break end
end
if not b.who then b.s={{1,2,3},{2,2,3},{2,3,4},{1,1,2}};b.n=2;b.who=1;for f=1,4 do if b8(b,f)==2 then b.who=f end end end
b.lives=2;b.loot=C(4)end
local cT={{false,'the samovar'},{false,'the club\'s cash box'},{false,'a pedigree cock'},{false,'the Town Hall seal'}}
function A.truth.draw(b,e)e=a.wrap(d(false,'Missing: ')..L(cT[b.loot])..d(false,'. Told the truth: ')..b.n..d(false,' of 4.'),e,444,26,3)+14
for c=1,4 do
local o=b.s[c]a.card(8,e,464,92,at(function()if c==b.who then ai(b.lives==2 and 3 or 2,d(false,'It all fits. The guilty one sighed and asked where you had been before.'))
else b.lives=b.lives-1;if b.lives==0 then ai(0,d(false,'The innocent one took offence for ever, and the guilty one brought you flowers.'))else a.err=d(false,'It does not fit. One answer is left.')end end
end))a.bold(20,e+12,L(bG[c]),430,20)local s,D=L(bG[o[2]]),L(bG[o[3]])a.text(20,e+48,o[1]==1 and d(false,'"Guilty: ')..a.lower(s)..d(false,'"')or o[1]==2 and(o[2]==c and d(false,'"It was not me"')or d(false,'"Certainly not: ')..a.lower(s)..d(false,'"'))or d(false,'"Either ')..a.lower(s)..d(false,' or ')..a.lower(D)..d(false,'"'),440,19)
e=e+100
end
a.text(16,e+4,d(false,'Tap the guilty one.'),448,18,true)end
A.field={name={false,'In one pass'}}function A.field.new(b,ad)local w,y=5,ad==1 and 4 or 5
local _
for c=1,80 do
if c%10==0 then a.pause(3)end
local ag=C(w*y);local ar,an={[ag]=true},{ag}
while true do
local N,bQ={},9
for q=1,4 do
local g,e=(ag-1)%w+bn[q],S((ag-1)/w)+bo[q];local E=1+g+e*w
if g>=0 and g<w and e>=0 and e<y and not ar[E]then
local j=0;for Q=1,4 do local s,D=g+bn[Q],e+bo[Q];if s>=0 and s<w and D>=0 and D<y and not ar[1+s+D*w]then j=j+1 end end
if j<bQ then bQ,N=j,{E}elseif j==bQ then N[#N+1]=E end
end
end
if#N==0 then break end
ag=N[C(#N)];ar[ag]=true;an[#an+1]=ag
end
if#an>=w*y-5 and#an<=w*y-1 and(not _ or#an<#_)then _=an elseif not _ and#an==w*y then b.full=an end
end
_=_ or b.full or{1,2,3,4,5,10,9,8,7,6};b.full=nil
b.w,b.h,b.p,b.all,b.back=w,y,{_[1]},#_,0
b.free={};for v=1,w*y do b.free[v]=0 end;for P,v in ipairs(_)do b.free[v]=1 end
b.best=_
end
function n.pass(b,v,b5,c7)local bT=b.p[#b.p]if#b.p>1 and(v==b.p[#b.p-1]or v==bT)then b.p[#b.p]=nil;b.back=b.back+1;return end
if b5[v]then return end
local c4,c5=a2((v-1)%b.w-(bT-1)%b.w),a2(S((v-1)/b.w)-S((bT-1)/b.w))
if c4+c5~=1 then a.err=d(false,'Only to the next square.');return end
b.p[#b.p+1]=v
if#b.p==b.all then ai(b.back<=1 and 3 or b.back<=8 and 2 or 1,c7 and d(false,'The field lies as if combed. The rooks came to check and approved.')or d(false,'The block is done, and no dog was met twice.'))end
end
A.seek={name={false,'The search'}}function A.seek.new(b,ad)b.w=5+(ad>1 and 1 or 0);b.x,b.y,b.t,b.left,b.n=C(b.w),C(b.w),{},6-S(ad/3),0 end
function n.dig(b,s,D)local q=a2(s-b.x)+a2(D-b.y);b.t[s*10+D]=q;b.n=b.n+1;b.left=b.left-1
if q==0 then ai(b.n<=3 and 3 or b.left>=1 and 2 or 1,d(false,'Here it is. It lay and kept silent, as always.'))elseif b.left<=0 then ai(0,d(false,'Evening. It was where you had your lunch.'))end
end
function n.gig(c,f)if n.cur and not n.cur.stars then a.err=d(false,'First finish what you began.');a.screen='hands';return false end
local b={k=c,gig=f,day=J(),z=3}n.cur=b;A[c].new(b,f.lv or 1);a.screen='hands'return true
end
function n.start(c)
local E=ao.current
c=c or n.pick(E)if not c or n.cur and not n.cur.stars then return false end
local b={k=c,z=3}n.cur=b;A[c].new(b,aK());n.last=J();n.next=J()+14+C(14)a.screen='hands'return true
end
function n.ready()local E=ao.current;return E and n.kind(E)and B.S(a.hero)==E.cid and J()-n.last>=7 end
function n.take()if n.cur and not n.cur.stars then a.screen='hands';return true end
if not n.ready()then a.err=d(false,'A hard task is given once a week. The next one in days: ')..Y(1,7-(J()-n.last))..'.';return false end
if a.person.energy<20 then a.err=d(false,'Your hands do not obey: you need 20 energy.');return false end
return K.tx(function()a.person.energy=a.person.energy-8;return n.start()end)end
local function a5()local b=n.cur
if not b then a.screen=B.S(a.hero)and'place'or'map';return end
local f=A[b.k]a.header(L(f.name),b.gig and a.Gigs.title(b)or ao.current and ao.current.posTitle or nil)if b.stars then
a.Pen.seal(b.stars,b.quit and d(false,'You stepped back')or nil)local e=a.wrap(b.text,330,444,28,5)+12
a.wrap(b.gain,e,444,24,4)a.btn(8,560,464,70,d(false,'Go on'),function()local cB=b.gig;n.cur=nil;if cB then a.Gigs.leave(cB)elseif a.Runs and a.Runs.cur and a.Runs.cur.at then a.screen='run'elseif n.back=='week'then n.back=nil;X.close()else a.screen='jobs'end end)
return
end
if not b.seenHow then
a.Rules.page(b.k,78)a.btn(8,548,464,70,b.was and d(false,'Go on playing')or d(false,'Begin'),at(function()b.seenHow,b.was=1,1 end))if b.gig and not b.gig.dark and not b.gig.hard and not b.was then a.btn(8,624,464,54,d(false,'Do it like everybody, no game'),at(function()ai(1,d(false,'Done without shine, but done. Your back confirms it.'))end))end
return
end
if b.book then return c1(b)end
f.draw(b,72)if n.cur==b and not b.stars then a.Rules.mark(b.k,(f.at or{438,64})[1],(f.at or{438,64})[2],at(function()b.seenHow=nil end))end
end
n.drawing=a5
X.add({hand_call={t={false,'A hard task'},x={'{n}','{n}'},
o={{{false,'Do it yourself'},function(P,s)n.start(s.k);n.back='week';return d(false,'You rolled up your sleeves.')end,{'',''}},{{false,'Leave it to another'},{stress=-3},{false,'Somebody else managed. Now he tells it at lunch, each time with new details.'}}}}})
local cg={tune={false,'You play in an hour and the notes have just come. Wet.'},quiz={false,'Six guests stand in the doorway, each with a condition on where to sit.'},seek={false,'The plot is large and the day is short. Search with wit.'},
cut={false,'A patient was brought in. There is one surgeon, and it is you.'},dx={false,'A patient has sat in the corridor for two hours and nobody can tell what is wrong.'},scale={false,'The prescription is tricky, the chemist is on leave, the patient waits.'},
pipes={false,'There is a break somewhere, half the house is cut off. There is a plan, but a kettle stood on it.'},lathe={false,'One part is needed, but an exact one. There is also one blank.'},till={false,'The cashier is ill, the queue is not.'},
ledger={false,'Three sheets on the desk, and something is wrong in each. They are due by evening.'},order={false,'Rush hour, everybody talks at once, no time to write.'},truth={false,'Four people say four things, and all have honest eyes.'},field={false,'Everything must be covered before dark without a wasted step.'}}
local cw={tune={false,'That melody is whistled under your window. Almost right.'},quiz={false,'Two from that seating got married. You are invited to the wedding, to seat the guests.'},seek={false,'Your find stands under glass. Your name is smaller than the inventory number.'},
cut={false,'A man with a stick stands under the window. You sewed him up. He brought a fish and the scar, to show.'},dx={false,'A former patient met you in the street and breathed deep and clear for all to see.'},scale={false,'The old lady your powder helped now treats her neighbour, the cat and rheumatism with it.'},
pipes={false,'The tenants of the house you repaired named a tap after you. It does not drip.'},lathe={false,'Your piece was brought back. Not broken: they want another just like it, for the son.'},till={false,'The lady with the lapdog found you to say it was right to the cent, and she counted twice.'},
ledger={false,'The audit looked for a mistake for three days and found none. The auditor was hurt and shook your hand.'},order={false,'The guests still retell that evening. Each time you grow taller in it.'},truth={false,'The one you cleared sent a postcard. "Out walking. Thank you."'},field={false,'People came from the next district to see your work. They stood in silence, then asked to see it again.'}}
X.add({hand_thanks={t={false,'You are remembered'},x={'{n}','{n}'},o={{{false,'Sit together'},{mood=12,stress=-10,fame=2},{false,'The tea went cold twice.'}},{{false,'Ask to put in a good word'},{trust=4,rec=1},{false,'They put in a word. A long one, on two sheets.'}}}},
hand_claim={t={false,'A complaint'},x={false,'The boss lays a letter on the desk. It is about your work, with details and a blot.'},o={{{false,'Redo it at your own cost'},{cash=-8,energy=-15,trust=3,skl=2},{false,'You redid it. The same person wrote the next complaint about the weather.'}},
{{false,'Explain that such things happen'},{stress=8,fine=10},{false,'The boss agreed that it happens and docked you for it.'}}}}})n.CALL,n.THANKS=cg,cw
local function b9(h)
for c=#n.log,1,-1 do local Q=n.log[c]if J()>=Q.d and h.alive and not a.noEvents and not X.q[1]and(Q.s==3 or ao.current)then table.remove(n.log,c);X.push(Q.s==3 and'hand_thanks'or'hand_claim',{n=L(cw[Q.k])});break end
end
local E=ao.current
if not(n.cur and n.cur.gig)and(not E or n.cur and J()-n.last>13)then n.cur=nil end
if not h.alive or a.noEvents or not E or J()<n.next or X.q[1]or not n.ready()or(E.weeksWorked or 0)<1 or(h.illness or 0)>1 or a.Trip and a.Trip.away()or n.cur then return end
local c=n.pick(E)if c and X.push('hand_call',{k=c,n=L(cg[c])})then n.next=J()+28+C(21)end
end
K.reg('hands',{reset=function()n.cur,n.next,n.last,n.n,n.three,n.back,n.log,n.kept=nil,10,-9,0,0,nil,{},nil end,week_end=b9,extra=function()return{c=n.cur,n=n.next,l=n.last,k=n.n,t=n.three,g=n.log,kp=n.kept}end,setExtra=function(g)n.kept=g.kp;n.cur,n.next,n.last,n.n,n.three,n.log=g.c,g.n or J()+5,g.l or-9,g.k or 0,g.t or 0,g.g or{};local b=n.cur;if b and not b.stars and b.z~=3 and A[b.k]then local f=b.gig;n.cur={k=b.k,gig=f,day=b.day or J(),z=3};A[b.k].new(n.cur,f and f.lv or 1)end end,
deal_cards=function(aQ)if n.cur and not n.cur.stars then aQ[#aQ+1]={d(false,'Finish: ')..L(A[n.cur.k].name),a.go('hands')}elseif n.ready()then aQ[#aQ+1]={d(false,'Take a hard task at work'),n.take}end end,
screens={hands=a5},})
end
do
local a=K.V
local S,aj,Y,U,W=K.math.fl,K.math.min,K.math.max,K.math.round,K.math.clamp
local d,ah=a.L,a.roll
local B,aC,as,V,X,ap=a.World,a.Civic,a.Know,a.Hero,a.Scene,a.Social
local l={askDay={},seen={},known={},gift={},ask=nil,line=nil,said=nil,last={}}
a.Talk=l
local C=X.dice
local function L(M)return d(M[1],M[2])end
local function br(j)return tostring(j or''):match('^%S+')or''end
local function J()return a.elapsed or 0 end
local bB={winter=function(g)return g.m==12 or g.m<=2 end,summer=function(g)return g.m>=6 and g.m<=8 end,autumn=function(g)return g.m>=9 and g.m<=11 end,spring=function(g)return g.m>=3 and g.m<=5 end,
cold=function(g)return g.heat<=-8 end,hot=function(g)return g.heat>=30 end,evening=function(g)return(a.hour or 8)>=18 end,morning=function(g)return(a.hour or 8)<11 end,job=function(g)return g.job end,idle=function(g)return not g.job end,boss=function(g)return a.Biz and a.Biz.firms and#a.Biz.firms>0 end,mayor=function(g)return a.Politics and a.Politics.mayorCid==g.npc.cid end,
ill=function(g)return(g.p.illness or 0)>0 end,tired=function(g)return g.p.energy<30 end,rich=function(g)return g.p.cash>=800 end,poor=function(g)return g.p.cash<12 end,family=function()return a.Family and a.Family.p end,kids=function()return a.Family and#a.Family.kids>0 end,alone=function()return not(a.Family and a.Family.p)end,
plant=function(g)return g.t.now>0 end,small=function(g)return g.t.class==1 end,large=function(g)return g.t.class>=3 end,crisis=function(g)return g.eco<0.95 end,boom=function(g)return g.eco>1.05 end,old=function(g)return g.npc.age>=50 end,young=function(g)return g.npc.age<32 end,friend=function(g)return g.npc.trust>=55 end,new=function(g)return g.npc.trust<15 end,warm=function(g)return g.npc.trust>=30 end,
jail=function(g)return V.trait(g.p,'record')end,elder=function(g)return V.age(g.p)>=55 end,modern=function()return a.year>=1990 end,past=function()return a.year<1960 end,colleague=function(g)return g.npc.slot<=2 and g.job end,}local ck={{{false,'"{h}? We have heard. In {c} a new face is noticed sooner than a new puddle."'},'new'},
{{false,'"On business or just so? If just so, sit down. Standing we only quarrel."'},'new'},{{false,'Nods, but the handshake takes a while: the hand is wiped first.'},'new'},
{{false,'"Not from here, the shoes tell. Ours would be soaked by now."'},'new'},{{false,'"Ah, {h}! We were just talking of you. Do not worry, good things."'},'warm'},
{{false,'"{h}, come in! The kettle has just changed its mind about cooling."'},'friend'},{{false,'Waves from afar and nearly knocks off a hat.'},'friend'},
{{false,'"Sit down, {h}. We can be silent too. Silence with you is never dull."'},'friend'},{{false,'"You again! I mean, I am glad. It just slipped out."'},'warm'},
{{false,'"Good day. Unless somebody proves otherwise."'}},{{false,'"You are just in time. A minute ago I was busy, and in a minute I will be."'}},
{{false,'"Have a seat. This chair hardly rocks."'}},{{false,'"Hello, hello. How is life? Briefly, it is my lunch."'}},{{false,'"Shut the door, the warmth will escape! Firewood knows its worth these days."'},'cold'},
{{false,'"Hot. The shade on the square has been taken since six."'},'hot'},{{false,'"You are early. The town still pretends to sleep."'},'morning'},{{false,'"Good evening. It was a long day, let us not stretch it with business."'},'evening'},
{{false,'"You are pale. Go to bed, and I will wipe the chair later, no offence."'},'ill'},{{false,'"You look worn out. When did you sleep? Yesterday does not count."'},'tired'},
{{false,'"The mayor in person. Shall I stand up or will this do?"'},'mayor'},{{false,'"Oh, the boss! Your people say you count everything. Have you counted us?"'},'boss'},
{{false,'"No luck with work? It will come. Every town has a hole a person fits."'},'idle'},{{false,'"The shift is over and we are still here. This must be friendship."'},'colleague'},
{{false,'"How are the little ones? Mine ate soap at that age. They grew up clean."'},'kids'},{{false,'"It has been snowing for three days. Soon it will start going back."'},'winter'},
{{false,'"Spring. Two shovels and a galosh came out from under the snow."'},'spring'},}local cs={work={{{false,'"{r}: it sounds simple until you try. The first year I spoiled more than I made."'}},
{{false,'"A good tool is half the master. People look for the other half all their lives."'},nil,2},{{false,'"The boss said: do it as for yourself. I did. Now he wants it as for people."'}},
{{false,'"The main thing is not to hurry. Only lunch hurries here."'},nil,2},{{false,'"Work is not a wolf, true. A wolf rests sometimes."'}},
{{false,'"They say the plant ("{p}") is hiring. Go in the morning: by night the manager is kind but forgets why."'},'plant'},{{false,'"A recommendation weighs more than two diplomas. I put them on the scales."'},'idle'},
{{false,'"Without a job mornings are the worst: everybody goes somewhere and you are merely dressed."'},'idle'},{{false,'"Do not drive the crew. A tired man does the job twice: badly and again."'},'boss'},
{{false,'"The foreman walks about with an abacus again. Something will be cut by Friday."'},'colleague'},{{false,'"The other shift argued who was less tired. The winner fell asleep standing."'},'colleague'},
{{false,'"In a slump you hold on to a job like a handrail. All are shaken, those on one leg fall."'},'crisis'},{{false,'"There are so many orders that refusing is a pleasure. A pity it never lasts."'},'boom'},
{{false,'"Learn while you are paid. Later learning costs more, and those who can are paid anyway."'},'old'},{{false,'"I would go to {w}, they pay more. But they ask more as well."'},'young'},
{{false,'"Thirty years in the trade. The hands remember all, the head only the main thing: where the glasses are."'},'old'},{{false,'Shows a callus and tells its biography.'},nil,3},
{{false,'"I do it. It works. What is there to tell."'},nil,4},},town={{{false,'"Mayor {m} promises to pave the streets. They are waiting politely, without hope."'}},
{{false,'"{c} is small: sneeze at the market and they bless you at the station."'},'small'},{{false,'"In a big city everybody hurries. I once walked slowly and was taken for a monument."'},'large'},
{{false,'"The plant hoots at six. The roosters took offence and moved to seven."'},'plant'},{{false,'"We have everything: a school, a bathhouse and an argument which matters more."'}},
{{false,'"The shop on the square gives short weight fairly: the same to everybody."'}},{{false,'"There used to be a bog here. Now it is Bog Street. Progress is plain."'},'old'},
{{false,'"The town hall has a new door. The old one creaked and you could hear who left unhappy."'},nil,6},{{false,'"To understand {c}, stand in the morning bread queue. But do not argue."'}},
{{false,'"{w}? We have been there. Good food, bad pavement, and people the other way round."'}},{{false,'"The shops get new goods every month. The good things go by the tenth, the rest lie with dignity."'}},
{{false,'"Everything is getting dearer. Even free advice has grown longer."'},'crisis'},{{false,'"The town is growing. Yesterday I got lost on my way home and felt proud."'},'boom'},
{{false,'"No offence to the mayor, but the lamp by my house shines for its own people only."'},'mayor'},{{false,'"It is good here in summer. In winter too, but that takes skill."'},'summer'},
{{false,'"In autumn we have two roads: the washed-out one and the detour."'},'autumn'},{{false,'"Not a bad town. Quiet." That was a long speech.'},nil,4},
{{false,'Draws a town plan on a napkin, and half the houses are "where my aunt lived".'},nil,3},},gossip={{{false,'"They say {o} is saving for something big. A house or an escape."'}},
{{false,'"{o} mentioned you yesterday. With respect. I was surprised and remembered it."'},'warm'},{{false,'"Mayor {m} has a new hat. It is awkward to ask who paid, so everybody asks."'}},
{{false,'"The chemist and the baker are not speaking. Since then the syrups are bitter and the buns dry."'}},{{false,'"{o} gets letters from {w}. Thick ones. Love or bills, the weight is the same."'}},
{{false,'"The watchman saw a ghost. It asked for a light. Now they argue whose ghost it is."'}},{{false,'"The music teacher sold her piano. The neighbours would have chipped in earlier had they known."'}},
{{false,'"I do not like gossip. So listen once and carefully."'},nil,6},{{false,'"The postman knows everything and is silent. I know less, but I share."'},nil,3},
{{false,'"They say you have money. I said it was a lie. You are welcome."'},'rich'},{{false,'"They say you have been inside. I said: whoever sat has sat enough and walks."'},'jail'},
{{false,'"Elections soon. You can tell candidates by clean shoes and a sudden love of children."'}},{{false,'"{o} sold a cow and the cow came back. Now it is for the lawyers."'},'small'},
{{false,'"Two buckets of paint are missing at the plant. But the director has a green fence now."'},'plant'},},complain={{{false,'"I understand. I wish I had your troubles. No, wait, at least I know my own."'}},
{{false,'Listens without a word and at the end silently moves the sugar towards you.'},nil,4},{{false,'"It is nothing. The year before last was worse, and we had dinner even then."'},'old'},
{{false,'"Hold on. Nothing worse than Monday has been invented, and look how many we have survived."'}},{{false,'"Do you know what helps? Sleep, and prove nothing to anybody for three days."'},'tired'},
{{false,'"Money will come. It likes those who do not cry over it in public."'},'poor'},{{false,'"Now you are one of us. Visitors praise the place, locals complain."'}},
{{false,'You complained for twenty minutes. Then you were complained to for twenty. A draw.'},nil,3},{{false,'"It will get easier. Not at once, but by the way, when you forget to check."'}},
{{false,'"You need treatment, not talk. Talk when you are well."'},'ill'},},praise={{{false,'"Oh, come on", and straightens the collar.'}},
{{false,'"Really? Say it again in front of my boss."'}},{{false,'"Thank you. Nobody has said such a thing since I had a tooth out without a sound."'}},
{{false,'Blushes, drops a spoon, picks it up and drops it again.'}},{{false,'"Do you say it to everybody or am I the first today?" But the pleasure shows.'}},
{{false,'"Hands like hands." But now shows them from both sides.'},nil,2},{{false,'"At last a person with eyes!"'},nil,5},{{false,'"I will remember. I have about six such words, enough for the winter."'}},
},}local a7={work={{false,'"Let us not talk of work. I have just washed it off."'},{false,'Yawns so well that you both yawn.'}},town={{false,'"A town is a town. You might as well ask about the weather."'},{false,'"What is there to discuss? There is a window, look."'}},
gossip={{false,'"I do not talk behind backs. Nor should you: the back is broad."'},{false,'Gives you such a look that you remember urgent business.'}},
complain={{false,'"Oh, please. I came to have fun, not to a wake for your mood."'},{false,'"Everybody lives like that." The talk closed like a shop for lunch.'}},
praise={{false,'"What do you want?" The praise only made it worse.'},{false,'Narrows eyes: "You told the horse the same yesterday."'}},life={{false,'"It is too early for you to know. And too late: I must go."'},{false,'"I was born, I work. The details are for friends."'}},
}local cl={{false,'You told about a man who repaired a clock and had some time left over.'},{false,'You told how a horse sued the coachman and won the oats.'},
{false,'You played the mayor opening a bridge with nail scissors.'},{false,'You told of a fisherman whose fish grew faster than the neighbours could lie.'},
{false,'You told how a doctor prescribed rest, but rest was taken.'},{false,'You told of a baker who saved on the holes in bagels.'},
{false,'You told how two deaf men agreed on a price and both were pleased.'},{false,'You told of a watchman so quiet that he was carried out together with his chair.'},
{false,'You told how a recruit saluted a samovar. The samovar outranked him.'},{false,'You told of an accountant who counted sheep and found a shortage by morning.'},
{false,'You told of a tailor who made a suit to grow into, and the client grew the other way.'},{false,'You told how a train was a day late and arrived exactly on time.'},
}local cn={{false,'Laughs to tears and asks you to repeat it for the neighbour.'},{false,'Laughs so hard that a lid falls in the kitchen.'},{false,'"I will write it down! Where is the pencil? There, forgot it. Once more."'},{false,'Grunts. From such a person it is an ovation.'},{false,'Laughs a minute later, but with the whole body.'},
}local ct={{false,'Silence. You can hear the neighbours\' soup boiling.'},{false,'"And then?" There was no then. That was the end.'},{false,'"I know it. My grandfather told it. He could not either."'},{false,'Smiles politely with half the face.'},{false,'"That is how my uncle died." Awkward.'},
}local co={{{false,'"I was born here, behind the bathhouse. Never been farther than two days away, but I have a wide view: I live on a hill."'},
{false,'"I come from {w}. Came for a week, some ten years ago."'},{false,'"There were seven of us. Mother called the names in turn until she hit mine."'},
{false,'"Father wanted me to be a musician. The neighbours had other plans."'}},{{false,'"I kept pigeons when young. All flew away but one. A homebody like me, it seems."'},{false,'"I collect buttons. Do not laugh: I have an admiral\'s."'},
{false,'"On Sundays I go to the river. The fish know me and do not worry."'},{false,'"I sing in the choir. In the back row, at the request of the front."'}},
{{false,'"Once I could have gone overseas. The ticket in my pocket, the case in my hand. And it rained. I still do not know if I was a coward or wise."'},
{false,'"I had a friend who borrowed money and vanished. I do not mind the money. I mind that he thinks I do."'},{false,'"One year we ate nothing but turnips. I respect turnips since then, from a distance."'},
{false,'"I have been in a fire, in a flood and once spoke at a meeting. The meeting was worse."'}},{{false,'"There is someone I still write letters to. I do not send them. My handwriting has improved."'},{false,'"My brother has not spoken to me for nine years. Over a ladder. The ladder rotted long ago."'},
{false,'"I fear one thing: that it has all happened already and I slept through it."'},{false,'"The doctor told me to take care. I do: I do not go to him any more."'}},
{{false,'"I want a garden. A small one, where apples fall and nobody counts them."'},{false,'"I am saving for a house by the water. I have enough for the porch. I will sit on the porch for now."'},
{false,'"If anything happens to me, will you take the cat? He has already asked about you."'},{false,'"I tell you as a friend: I am happy. But quietly, or they will jinx it."'}},
}local cZ={0,18,32,46,60}local aZ={{{false,'"Honestly: money or peace?"'},{{{false,'Money. Then I will buy peace'},3,{false,'"Peace is not sold. But it is let by the day."'},nil,'56','1'},{{false,'Peace'},4,{false,'"So I thought. Then the roof leaked."'},{stress=-4},'14'},{{false,'And you?'},4,{false,'"Me? Nobody usually asks." And talks till evening.'},nil,'3'}}},
{{false,'"{o} wants me as a partner: breeding ducks. Shall I agree?"'},{{{false,'Agree, ducks never let you down'},4,{false,'A week later two ducks live in the hall. You are given an egg.'},{satiety=4,mood=3},'15'},{{false,'Count the feed first'},5,{false,'Counts. Turns pale. Thanks you.'},{craft={11,1}},'24'},{{false,'Never take partners'},1,{false,'"You live sadly. But perhaps well fed."'},nil,'4','15'}}},
{{false,'"Lend me an umbrella? I will return it when the rain is over. Or the umbrella."'},{{{false,'Take it'},7,{false,'The umbrella came back three days later, drier than before.'},nil,'12'},{{false,'Let me walk you home'},6,{false,'You both got soaked but finished the talk.'},{energy=-4,mood=5},'35'},{{false,'I need it myself'},-2,{false,'"Fair." Walks off into the rain beautifully and with reproach.'},nil,'4'}}},
{{false,'"What do you think, is {m} an honest mayor?"'},{{{false,'As honest as the budget allows'},5,{false,'Laughs and looks around.'},nil,'56'},{{false,'Steals like everybody'},2,{false,'"Hush! Our walls are thin and the ears are thick."'},{stress=2},'3','4'},{{false,'I do not discuss politics'},2,{false,'"Wise. Dull, but wise."'},nil,'24'}}},
{{false,'"I have a spare theatre ticket. A sad play, but a good buffet."'},{{{false,'I am coming!'},7,{false,'You both wept: you over the play, your friend over the prices.'},{mood=8,energy=-6,stress=-5},'15'},{{false,'I would go to the buffet and straight home'},5,{false,'So you did. The barmaid knows the ending.'},{satiety=12,mood=5},'35'},{{false,'I do not like theatre'},0,{false,'"And it seems to feel the same."'}}}},
{{false,'"My son wants to leave school for the factory. What shall I tell him?"'},{{{false,'Let him finish, the factory will wait'},6,{false,'A month later the son solves problems aloud and the whole house knows fractions.'},nil,'14'},{{false,'Let him try, hands are wiser'},4,{false,'Your friend ponders: "My father said so too. He was wrong, though."'},nil,'2'},{{false,'None of my business'},-3,{false,'"True. I was not asking about business."'}}}},
{{false,'"I have written a poem. Four lines. Shall I read it?"'},{{{false,'Do read it!'},6,{false,'There was only one rhyme, but a sincere one.'},{mood=4},'1345'},{{false,'Let me read it myself'},4,{false,'The handwriting saved the poem: unreadable but pretty.'},nil,'4'},{{false,'Anything but poems'},-4,{false,'The sheet is folded in four and vanishes for ever.'},nil,'2','15'}}},
{{false,'"I have lost my purse. Have you seen it? Brown, with a hole."'},{{{false,'Help to look'},8,{false,'The purse was in the bread bin. Why is not discussed.'},{energy=-6},'126'},{{false,'Give $2 for bread'},8,{false,'Takes it, blushes and writes the debt on the wall.'},{cash=-2},'1'},{{false,'No, I have not'},1,{false,'"With a hole, I say. Perhaps it left by itself."'}}}},
{{false,'"Tell me, why do you do it all? Get up, run, count."'},{{{false,'I want something to remain'},6,{false,'A long silence. "A good answer. I will steal it."'},{mood=3},'124'},{{false,'A habit'},4,{false,'"There! The heart does the same."'},nil,'26'},{{false,'I wonder myself'},5,{false,'You go on wondering together. Not easier, but merrier.'},{stress=-6},'35'}}},
{{false,'"Will you help me carry a wardrobe? It is small. On the second floor it will be big."'},{{{false,'Let us carry it'},9,{false,'The wardrobe arrived. The stairs suffered morally.'},{energy=-14,mood=3},'25'},{{false,'Let us hire a porter for $3'},6,{false,'The porter lifted it with one hand and looked at you both.'},{cash=-3},'6'},{{false,'My back aches'},-2,{false,'"So does the wardrobe\'s." Carries it alone.'}}}},
{{false,'"Is it true you are after a rich match? The town is arguing."'},{{{false,'I am looking for a wise heart'},5,{false,'By tomorrow the street knows. Three hearts are already offended.'},{mood=2},'16'},{{false,'I am fine as I am'},4,{false,'"They all say so. And then buy a second cup."'},nil,'4'},{{false,'Is that an offer?'},3,{false,'Coughs, laughs, coughs again.'},{mood=5},'35','4'}},'alone'},
{{false,'"You are a boss. What is the price of a conscience now?"'},{{{false,'Not for sale'},6,{false,'"We will remember." And indeed remembers.'},nil,'124'},{{false,'Low demand, I keep it for myself'},5,{false,'Laughs, and half the street repeats it.'},{mood=3},'356'},{{false,'You mean wages? Let us talk'},7,{false,'It was a useful talk. You learned where it hurts.'},{stress=3},'26'}},'boss'},
{{false,'"If you became mayor, what would you start with?"'},{{{false,'With street lamps'},5,{false,'"It is dark here, right. You have my vote."'},{fame=1},'126'},{{false,'With myself: a pay rise'},4,{false,'"At last an honest one!"'},{mood=3},'35'},{{false,'God forbid'},3,{false,'"Those are the ones we need. A pity they never agree."'},nil,'4'}}},
{{false,'"Doctors say quit smoking, the wife says quit doctors. Whom shall I obey?"'},{{{false,'The doctors'},4,{false,'"I was afraid you would say that." Puts out the cigarette.'},{craft={12,1}},'2'},{{false,'The wife: she is closer'},5,{false,'"And louder", your friend agrees.'},nil,'135'},{{false,'Both, in turn'},4,{false,'Health on even days, family on odd ones. A system.'},nil,'6'}}},
{{false,'"A game of draughts? For interest. The interest is half a dollar."'},{{{false,'Play to win'},3,{false,'The game took an hour. Both sides declared victory.'},{mood=5,energy=-3},'246'},{{false,'Let them win'},6,{false,'The victory is so sweet that you are given tea.'},{satiety=5},'135'},{{false,'I do not gamble'},1,{false,'"Draughts? Gambling?" Even the draughts take offence.'}}}},
{{false,'"They say the winter will be cold. Have you stocked firewood?"'},{{{false,'I have, I can share'},8,{false,'By evening you have less wood and more friends.'},{cash=-2},'12'},{{false,'I hope I will not freeze'},2,{false,'"Hope burns worse than birch." Gives you two logs.'},{mood=3},'35'},{{false,'I will go where it is warm'},2,{false,'"Send us a lemon."'}}},'autumn'},
{{false,'"I have decided to quit. Tomorrow. Or to take up running. Which is scarier?"'},{{{false,'Do not quit without savings'},5,{false,'Counts the savings. The savings look back. Running it is.'},nil,'24'},{{false,'Quit, you live once'},4,{false,'A week later at the same place, but with a proud look.'},nil,'15'},{{false,'Shall we run together?'},7,{false,'You ran as far as the bakery. And walked back.'},{energy=-8,health=1,satiety=6},'35'}}},
{{false,'"Guess how old I am."'},{{{false,'Take off ten years'},6,{false,'"You are a terrible liar. Come more often."'},nil,'1356'},{{false,'Say it as it is'},2,{false,'"Right." The room gets a degree colder.'},nil,'24'},{{false,'I am no judge'},3,{false,'"A wise answer. So you are married."'}}}},
{{false,'"What would you save from a burning house?"'},{{{false,'People, then papers'},5,{false,'"Right. I would save the jam and regret it all my life."'},nil,'126'},{{false,'The fire'},5,{false,'Thinks all evening. Says goodbye thoughtfully.'},{mood=2},'45'},{{false,'Money'},2,{false,'"And here is an honest man."'},nil,'6','1'}}},
{{false,'"I dreamt of you. You were selling me my own cat."'},{{{false,'And for how much?'},5,{false,'"Dear. I bargained till morning and got no sleep."'},{mood=4},'356'},{{false,'I am sorry'},4,{false,'"Never mind. The cat was pleased."'},nil,'14'},{{false,'Dreams mean money'},3,{false,'"Whose?"'},nil,'2'}}},
{{false,'"I hear it is hard for you. Take a couple of dollars, pay back some day."'},{{{false,'Take it with thanks'},2,{false,'"Just do not tell my mother."'},{cash=3,mood=2}},{{false,'Refuse'},6,{false,'"Proud. Then at least eat." And puts down a plate.'},{satiety=25},'24'},{{false,'I will work it off'},7,{false,'You chopped the wood. The dollars are honest.'},{cash=3,energy=-12},'2'}},'poor'},
{{false,'"Children ask where money comes from. What do you tell yours?"'},{{{false,'From work'},4,{false,'"So do I. They do not believe it: daddy works, but there is no money."'},nil,'2'},{{false,'From patience'},5,{false,'"I will write it down. I have patience but no interest on it."'},nil,'14'},{{false,'From Father Christmas'},5,{false,'"And who are the taxes from?"'},{mood=4},'35'}},'kids'},
}local cp={work={2,3,2,2,1,2},town={2,1,3,1,2,3},life={3,2,3,0,2,2},joke={2,1,2,1,3,2},gossip={1,0,3,0,2,3},complain={3,2,2,2,0,1},advice={2,3,2,2,1,3},praise={2,1,2,0,3,1},}l.LIKE=cp
local c0={{'work',{false,'About work'}},{'town',{false,'About the town'}},{'life',{false,'Ask about their life'}},{'joke',{false,'Tell a joke'}},
{'gossip',{false,'What do people say?'}},{'complain',{false,'Complain'}},{'advice',{false,'Ask for advice'}},{'praise',{false,'Pay a compliment'}}}local cV={{false,'in good spirits'},{false,'as usual'},{false,'weary'},{false,'out of sorts'}}
local function aR(k)return k.cid..':'..k.name end
function l.temper(k)return k.tr or 1 end
function l.moodOf(k)local T=ah(k.cid*31+#k.name*7+k.slot,J()+77,10);return T<=3 and 1 or T<=7 and 2 or T<=8 and 3 or 4 end
local function bJ(k)local p=B.Cities()[k.cid]
local Q=aC.econState and aC.econState(p)return{npc=k,p=a.person,t=p,m=a.current(),heat=a.heat(a.hero),job=a.Jobs and a.Jobs.current,eco=Q and Q.mult or 1}end
local function cH(p)local _,q=nil,1e9
local g,e=B.xy(p.cells[1])for v,N in ipairs(B.Cities())do
if N~=p and not N.ghost and N.cells[1]then local s,D=B.xy(N.cells[1]);local u=math.abs(s-g)+math.abs(D-e)+ah(v,J()+3,4);if u<q then _,q=N,u end end
end
return _
end
function l.fill(M,k)local o,p=L(M),B.Cities()[k.cid]if o:find('{o}',1,true)then
local N
for P,u in ipairs(ap.townPeople(k.cid))do if u.name~=k.name and(not N or C(2)==1)then N=u end end
l.other=N and N.name
o=o:gsub('{o} {([^{}|]*)|([^{}|]*)}',function(s,D)return'{o} '..(N and N.fem and D or s)end):gsub('{o}',(N and br(N.name)or d(false,'A neighbour')))
end
if o:find('{w}',1,true)then local N=cH(p);o=o:gsub('{w}',N and B.title(N)or d(false,'Faraway'))end
o=o:gsub('{h}',br(a.person.name)):gsub('{m}',(aC.mayor(p):gsub('%%',''))):gsub('{r}',V.craftName(k.craftId)):gsub('{p}',p.items and p.items[1]and B.product(p,1)or'')
return X.say({o,o},{f=k.fem,c=k.cid})end
local function aV(dq,k,dC)local g,aG,bI=bJ(k),{},{}for P,u in ipairs(dq)do
local M=type(u[1])=='table'and u[1]or u
local b=M~=u and u[2]if not(b and not bB[b](g))and not(M~=u and u[3]and u[3]~=dC)then
local w=M[1]or M[2]local y=#w*131+(w:byte(8)or 0)*7+(w:byte(-9)or 0)+(w:byte(14)or 0)local aN=false
for P,o in ipairs(l.seen)do if o==y then aN=true;break end end
bI[#bI+1]={M,y}if not aN then aG[#aG+1]={M,y};if b or(M~=u and u[3])then aG[#aG+1]=aG[#aG]end end
end
end
local z=#aG>0 and aG or bI
if#z==0 then return''end
local f=z[C(#z)]l.seen[#l.seen+1]=f[2]if#l.seen>60 then table.remove(l.seen,1)end
return l.fill(f[1],k)end
l.pick=aV
function l.advice(k)local h,g,p=a.person,bJ(k),B.Cities()[k.cid]
local z={}local function ax(dt,c6)z[#z+1]={dt,c6}end
if(h.illness or 0)>0 then ax('«Вы больны. Сначала врач или лекарство, потом геройство. В обратном порядке бывает один раз».','"You are ill. First a doctor or medicine, then heroics. The other order works only once."')end
if(h.stress or 0)>60 then ax('«Нервы у вас натянуты. Баня, прогулка, чай с травами. И ни одного подвига до субботы».','"Your nerves are tight. A bath, a walk, herbal tea. And no feats till Saturday."')end
if h.energy<30 then ax('«Ложитесь спать в десять. Открытие простое, а никто не пользуется».','"Go to bed at ten. A simple discovery, and nobody uses it."')end
if not g.job then ax('«Загляните в "Дела", потом "Работа", и не гордитесь первым местом: с него уходят, а не начинают с него жизнь».','"Look at Affairs, then Jobs, and do not be proud about the first place: people leave it, they do not start life there."')end
if g.m>=9 and a.Items and not a.Items.hasItem(17)and g.heat<12 then ax('«Купите тёплое пальто до морозов. В январе оно стоит столько же, но вы уже кашляете».','"Buy a warm coat before the frosts. In January it costs the same, but you are already coughing."')end
if h.housing=='none'then ax('«Снимите угол. Под звёздами красиво, но звёзды не запирают дверь».','"Rent a room. It is pretty under the stars, but stars do not lock the door."')end
if h.cash>600 and not bB.boss(g)then ax('«Деньги в кармане худеют. Положите в дело: ларёк небольшой, зато свой».','"Money in a pocket grows thin. Put it into business: a stall is small but your own."')end
if g.job and(h.tenure or 0)>=0 and not h.hasRec then ax('«Просите повышение после трёх месяцев и с рекомендацией. Без неё вас слушают вполуха».','"Ask for promotion after three months and with a recommendation. Without it they listen with half an ear."')end
if a.Goods then local f=a.Goods.tip(k.cid);if f then ax(f,f)end end
local w=cH(p)if w then
local av=U((aC.meanWeeklyWage(w)or 20)*(aC.econState(w).mult or 1))ax('«В городе '..w.ru..' платят около $'..av..' в неделю. '..(w.now>0 and'Делают там: '..a.lower(B.product(w,1))..'».'or'Заводов нет, зато тихо».'),'"In '..w.en..' they pay about $'..av..' a week."')
if ah(k.slot,J(),2)==1 then as.record(w.id,'jobs',d(false,'about $')..av..d(false,' a week'),k.name,false)end
end
local u=z[(J()+k.slot+#l.seen)%#z+1]l.seen[#l.seen+1]=-J()if#l.seen>60 then table.remove(l.seen,1)end
return d(u[1],u[2])end
function l.open(k)k.tr=k.tr or 1
ap.selectedNpc=k
l.ask,l.said,l.list=nil,nil,nil
l.line=aV(ck,k,k.tr)a.err=nil;a.screen='talk_npc'end
ap.openTalk=l.open
K.mods.social.openTalk=l.open
local function a6(h,bw,dz)h.mood=W((h.mood or 60)+bw,0,100);h.stress=W((h.stress or 0)+dz,0,100)end
local function dh(k,j)local b=as.addContact(k.name,k.role,k.cid,0);b.trust=W((b.trust or 14)-j,0,100)end
function l.say(k,aq)
local h=a.person
if h.energy<4 then a.err=d(false,'You are too tired to talk.');return false end
if not a.Week.spend(30)then return false end
h.energy=Y(0,h.energy-3)local aO,aM=k.tr,l.moodOf(k)local ac=cp[aq][aO]
local c=aR(k)if l.last[c]==aq and ac>0 then ac=ac-1 end
l.last[c]=aq
if aq=='complain'and aM==4 then ac=3 elseif aM==4 and ac>1 then ac=ac-1 elseif aM==1 and ac==1 then ac=2 end
local aE=({[0]=-2,4,7,10})[ac]l.said=nil
if aq=='joke'then
local Z=C(100)<=30+(h.stats[5]or 5)*4+ac*9+(a.Goods and a.Goods.bonus('joke')or 0)l.said=aV(cl,k)l.line=aV(Z and cn or ct,k)aE=Z and 6+ac*2 or(aM==4 or ac==1)and-2 or 1
a6(h,Z and 7 or-2,Z and-6 or 2)elseif aq=='life'then
local j=l.known[c]or 0
if j<5 and k.trust>=cZ[j+1]and(ac>0 or k.trust>=25)then
local cN=co[j+1]l.known[c]=j+1
l.line=l.fill(cN[(ah(k.cid*7+k.slot,40+j,#cN))],k)aE=9
elseif j>=5 then l.line=d(false,'You know this life almost by heart. It is still pleasant to listen.');aE=4
else l.line=aV(a7.life,k);aE=j==0 and 1 or 2 end
a6(h,3,-3)elseif aq=='advice'then l.line=l.advice(k);a6(h,2,-2)elseif ac==0 then l.line=aV(a7[aq],k);a6(h,-1,1)else
local cI=aq=='gossip'and a.Events and a.Events.news
if cI and C(4)==1 then l.line=d(false,'"Heard? ')..cI..d(false,'"')else l.line=aV(cs[aq],k,aO)end
if aq=='complain'then a6(h,2,-9)else a6(h,4,-3)end
end
if aE<0 then dh(k,-aE)else
local P,aH=ap.bond(k,U(aE*(1+(a.Goods and a.Goods.bonus('charm')or 0)/100)))
if not aH then a.err=d(false,'You have already grown closer today: the rest is just a pleasant talk.')end
end
if aq=='gossip'and ac>0 and l.other and C(8)==1 then
for P,b in ipairs(as.contacts)do if b.name==l.other and b.cid==k.cid then b.trust=Y(0,(b.trust or 14)-3);l.said=d(false,'Word reached the person you discussed: ')..br(b.name)..d(false,' -3 trust.')end end
end
l.other=nil
if C(5)<=2 and l.askDay[c]~=J()then l.askDay[c]=J();l.question(k)end
return aE
end
function l.question(k,j)local g,z=bJ(k),{}for v,u in ipairs(aZ)do
if not u[3]or bB[u[3]](g)then local aN;for P,o in ipairs(l.seen)do aN=aN or o==100000+v end;if not aN then z[#z+1]=v end end
end
if j==nil and#z==0 then return end
local v=j or z[C(#z)]l.seen[#l.seen+1]=100000+v
if#l.seen>60 then table.remove(l.seen,1)end
l.ask=v;l.askText=l.fill(aZ[v][1],k)end
l.questions=#aZ
function l.answer(k,c)local u=aZ[l.ask or 0];local s=u and u[2][c]
if not s then return false end
local h,be=a.person,s[4]if be and(be.cash or 0)<0 and h.cash<-be.cash then a.err=d(false,'Not enough money.');return false end
return K.tx(function()local j,aO=s[2],tostring(k.tr)if s[5]and s[5]:find(aO,1,true)then j=j+3 end
if s[6]and s[6]:find(aO,1,true)then j=j-4 end
local b=as.addContact(k.name,k.role,k.cid,0)b.trust=W((b.trust or 14)+j,0,100)local dB=be and X.fx(h,be,{n=k.name,f=k.fem,c=k.cid})or''l.said=nil
l.line=l.fill(s[3],k)..' '..d(false,'Trust ')..(j>0 and'+'or'')..j..'. '..dB
l.ask=nil
return true
end)end
local function df(k)local h=a.person
if h.energy<10 then a.err=d(false,'You need at least 10 energy.');return end
if h.learnDay==a.elapsed then a.err=d(false,'Enough lessons for today.');return end
if not a.Week.spend(60)then return end
h.learnDay=a.elapsed;h.energy=Y(0,h.energy-7)local dj=V.gainCraft(h,k.craftId,k.trust>=55 and 3 or 2)local E=a.Jobs and a.Jobs.current
if E and E.craftId==k.craftId then E.weeklyPay=a.Jobs.effectivePay(h,E.basePay,k.craftId)end
ap.bond(k,5)l.said=nil
l.line=V.craftName(k.craftId)..': '..(dj or V.craftLevel(h,k.craftId))..'/100. '..({d(false,'"Remember it with your hands, not your head."'),d(false,'"Again. And again. Now it is almost not a shame."'),d(false,'"Who taught you that? Oh, I did, yesterday."'),d(false,'"Spoiled it? Good. It is educational damage."')})[J()%4+1]
end
local function di(k)local h=a.person
if h.cash<4 then a.err=d(false,'You need $4.');return end
if not a.Week.spend(60)then return end
h.cash=h.cash-4;h.satiety=W((h.satiety or 50)+32,0,100);h.mood=W((h.mood or 60)+7,0,100)local P,aH=ap.bond(k,13)
local cL=a.Items and a.Items.weeklyRoomRent(B.Cities()[k.cid])if cL then as.record(k.cid,'rent','$'..cL..d(false,'/wk'),k.name,false)end
l.said=nil
l.line=not aH and d(false,'Another lunch. Nice, but friendship does not grow twice a day.')
or({d(false,'You ate the soup in silence and argued about the compote.'),d(false,'You shared lunch and talked about how the town lives.'),d(false,'The cutlets were of different sizes. You got the bigger one.'),d(false,'"You pay? Then a pie as well."')})[J()%3+1]
end
local function dc(k)local h=a.person
if J()-(ap.helpedDay[k.name]or-99)<14 then a.err=d(false,'This friend helped you recently. Wait a couple of weeks.');return end
K.tx(function()ap.helpedDay[k.name]=J();h.hasRec=true
if h.cash<15 then h.cash=h.cash+12 end
a.log(d(false,'Friends'),k.name..d(false,' gave a recommendation.'))l.said=nil;l.line=d(false,'"Anything for a friend. I will put in a word for you." You have a recommendation.')
end)end
function l.give(k,m)local A,h=a.Goods,a.person
local c=aR(k)if J()-(l.gift[c]or-99)<7 then a.err=d(false,'One present a week, or it looks like a bribe.');return false end
local ac,aW=A.liking(m,k.tr)
return K.tx(function()if not A.take(m)then return false end
l.gift[c]=J()local j=ac==0 and-2 or aj(18,U((5+aW^0.5*2)*(ac==2 and 1.4 or 0.8)))local b=as.addContact(k.name,k.role,k.cid,0)b.trust=W((b.trust or 14)+j,0,100)l.list,l.said=nil,nil
l.line=l.fill(ac==2 and{false,'"For me? How did you know!" The present goes to the best place, facing the guests.'}or ac==1 and{false,'"Thank you, you should not have." The eyes say: you should, but perhaps something else.'}
or{false,'"Oh... thank you." The present goes into a cupboard where others like it live.'},k)..' '..d(false,'Trust ')..(j>0 and'+'or'')..j..'.'if a.Family and a.Family.p and a.Family.p.n==k.name and j>0 then a.Family.p.love=W(a.Family.p.love+S(j/2),0,100)end
return true
end)end
local function a5()local k,h=ap.selectedNpc,a.person
if not k or not h then a.screen='place';return end
k.trust=ap.findTrust(k.cid,k.name);k.tr=k.tr or 1
local aM=l.moodOf(k)a.header(k.name,k.age..d(false,' y · ')..k.role)
a.card(8,68,116,132)a.Face.who(11,75,1.1,k,aM==1 and 1 or aM==4 and 2 or nil)a.bold(134,72,ap.friendTier(k.trust),220,20);a.text(360,75,k.trust..'/100',106,17,true)a.box(134,100,332,12);a.ink(136,102,S(328*W(k.trust,0,100)/100),8)a.text(134,120,k.trait,332,18);a.text(134,145,d(false,'Today ')..L(cV[aM]),332,17)
a.text(134,170,k.place..d(false,' · known of their life: ')..(l.known[aR(k)]or 0)..'/5',332,16)local e=210
if l.said then e=a.wrap(l.said,e,448,22,3)+4 end
if l.line then e=a.wrap(l.line,e,448,25,l.said and 4 or 6)+4 end
if l.ask then
e=a.wrap(l.askText,Y(e+4,300),448,26,5)+10
for c,s in ipairs(aZ[l.ask][2])do a.btn(8,e,464,58,L(s[1]),function()l.answer(k,c)end);e=e+64 end
a.bottom(function()l.ask=nil end);return
end
if l.list then
local z=a.Goods.gifts()
a.bold(16,366,d(false,'What to give?'),448,20)if#z==0 then a.wrap(d(false,'Nothing to give. Sweets, flowers, books and trifles are sold in shops, each town has its own.'),396,448,25)end
for c=1,aj(8,#z)do local q=a.Items.def(z[c]);a.btn(8+(c-1)%2*236,396+S((c-1)/2)*58,228,52,d(q[2],q[3]),function()l.give(k,z[c])end)end
a.bottom(function()l.list=nil end);return
end
e=366
a.text(16,e-2,d(false,'Talk, half an hour:'),448,16)
for c,u in ipairs(c0)do a.btn(8+(c-1)%2*236,e+19+S((c-1)/2)*49,228,44,L(u[2]),function()l.say(k,u[1])end)end
e=e+219
local au={{d(false,'Learn the trade'),df},{d(false,'Lunch · $4, 1 h'),di}}if a.Goods then au[#au+1]={d(false,'Give a present...'),function()l.list=true end}end
if k.trust>=55 then au[#au+1]={d(false,'Ask for help'),dc}end
local a_=a.Family
if a_ and a_.p and a_.p.n==k.name then au[#au+1]={d(false,'Family'),a.go('family')}elseif a_ and a_.canCourt(k)then au[#au+1]={d(false,'Date · 2 h, $4'),function()a_.court(k)end}end
local w=#au>4 and 152 or 228
local b_=#au>4 and 3 or 2
for c,s in ipairs(au)do a.btn(8+(c-1)%b_*(w+4+(b_==2 and 4 or 0)),e+S((c-1)/b_)*49,w,44,s[1],function()s[2](k)end)end
a.bottom(function()a.open('place',3)end)end
local cq={{{false,'"{h}, I am bad at asking, so quickly: I need ${a}. My daughter has coughed for three weeks and the doctor without money only sympathises. I will repay in two weeks."'},
{false,'Comes at night, crumpling a hat. "Teeth. All at once. ${a} and I am human again. I will pay back in two weeks, not in teeth."'},{false,'"The cow is ill, and she is our breadwinner. The vet wants ${a}, I will settle in two weeks."'}},
{{false,'"The landlord put my case on the stairs. The case does not complain, but I would rather not. I need a ${a} deposit for two weeks."'},
{false,'"The pawnshop holds my tools, and without them I am just a man in an apron. ${a} and I redeem them. Will you vouch?"'}},{{false,'"The roof slid off last night. Literally: it is in the garden. One day off, four hands and ${a} for nails."'},
{false,'"The stove fell apart, the children sleep in coats. There is brick and clay, I need hands and ${a} for the pipe."'}},{{false,'"My mother-in-law is moving. Three carts, and every pot is a memory. I need hands and ${a} for a cart."'},
{false,'"I bought a piano. Cheap, because of the fourth floor. ${a} for straps and the porters, and will you help carry it?"'}},{{false,'"My son has an exam tomorrow and I have a shift. Will you stand in? It costs you ${a}, me a son."'},
{false,'"I am to be a witness at a wedding, and the foreman says: marry on Sunday. Stand in for me? It is ${a} of yours."'}},{},}function l.request(b1,cz)
local z=cq[b1.tpl or 0]if not z or#z==0 then return cz end
local c=(#b1.name+(ap.lastReqDay or 0))%(#z+1)if c==0 then return cz end
local o=L(z[c]):gsub('{h}',br(a.person.name)):gsub('{a}',tostring(b1.amt))return X.say({o,o},{})end
l.pools={HELLO=ck,SAY=cs,BAD=a7,JOKE=cl,LAUGH=cn,SILENCE=ct,LIFE=co,ASK=aZ,REQ=cq}
local function bk()l.askDay={};l.seen,l.known,l.gift,l.last,l.ask,l.line,l.said,l.list={},{},{},{},nil,nil,nil,nil end
K.reg('talk',{reset=bk,week_end=function()for c,q in pairs(l.gift)do if J()-q>30 then l.gift[c]=nil end end;l.askDay={}end,
extra=function()return{s=l.seen,k=l.known,g=l.gift}end,setExtra=function(g)bk();l.seen,l.known,l.gift=g.s or{},g.k or{},g.g or{}end,screens={talk_npc=a5},})
end
do
local a=K.V
local S,aj,Y,U,W=K.math.fl,K.math.min,K.math.max,K.math.round,K.math.clamp
local d,ah=a.L,a.roll
local B,aC,as,V,X,O,a1=a.World,a.Civic,a.Know,a.Hero,a.Scene,a.Items,a.Store
local x={w={},sold={},line=nil}
a.Goods=x
local C=X.dice
local function L(M)return d(M[1],M[2])end
local function J()return a.elapsed or 0 end
local function bY()return a.year*12+a.current()end
local aa=O.catalog()local a0=#aa+1
local bD={{{false,'Market pies'},0.4,0.5,1,0,1,1,95,{false,'Food +24. Now and then with a surprise'},{k='now',fx={satiety=24,mood=3},risk={9,{health=-5,energy=-10},{false,'The filling was older than you. The stomach objects.'}}}},
{{false,'Smoked fish'},0.7,0.8,2,0,1,1,55,{false,'Food +38, then thirst: energy -3'},{k='now',sea=true,fx={satiety=38,energy=-3,mood=2}}},{{false,'Oranges'},1.0,1.4,4,1870,1,2,45,{false,'Health +2, mood +4. Dear in the north'},{k='now',south=true,g=1,like='136',fx={health=2,mood=4,satiety=8}}},
{{false,'Coffee beans'},0.2,0.3,3,0,1,2,70,{false,'Energy +16, stress +5'},{k='now',g=1,like='2456',fx={energy=16,stress=5}}},{{false,'Herbal tea'},0.1,0.2,2,0,1,1,70,{false,'Stress -9, makes you sleepy: energy -3'},{k='now',g=1,like='14',fx={stress=-9,energy=-3}}},
{{false,'Box of sweets'},0.4,0.8,4,1860,1,2,75,{false,'A present. Or for yourself: mood +7'},{k='now',g=1,like='1356',fx={mood=7,satiety=8},risk={12,{health=-2,stress=4},{false,'A tooth made itself known.'}}}},
{{false,'Pot of honey'},0.9,0.7,4,0,1,1,50,{false,'Health +3, food +10. A good present'},{k='now',g=1,like='1246',fx={health=3,satiety=10}}},{{false,'Bottle of wine'},1.2,1.0,5,0,1,2,65,{false,'Stress -12, mood +8, health -2'},{k='now',g=1,like='1356',fx={stress=-12,mood=8,health=-2,energy=-6}}},
{{false,'Strong bitters'},0.8,0.7,3,0,1,1,70,{false,'Stress -20, health -4. Shame in the morning'},{k='now',g=1,like='25',fx={stress=-20,mood=6,health=-4,energy=-14},risk={18,{cash=-3,fame=0,mood=-8},{false,'In the morning a hat and $3 were missing.'}}}},
{{false,'Tobacco and pipe'},0.2,0.3,3,0,1,1,80,{false,'Stress -10, health -3'},{k='now',g=1,like='26',fx={stress=-10,health=-3}}},{{false,'Sturdy boots'},1.6,3.0,14,0,2,1,70,{false,'Walking 15% easier. They pinch at first'},{k='keep',on='feet',n=45,start={stress=4,energy=-4},made={11}}},
{{false,'Warm underwear'},0.5,1.2,6,0,2,1,60,{false,'Fewer winter colds. Idle in summer'},{k='keep',on='under',n=30,made={8,9,28,29}}},{{false,'Fashionable hat'},0.3,4.0,9,0,2,2,55,{false,'Charm +10%. The wind takes it away'},{k='keep',on='head',n=40,g=1,like='56',charm=10,lose={5,{false,'The wind tried on your hat and left in it.'}},made={9}}},
{{false,'Silk scarf'},0.1,0.2,8,0,2,2,45,{false,'Charm +6%, a welcome present'},{k='keep',on='neck',n=50,g=1,like='1356',charm=6,made={28,9}}},{{false,'Umbrella'},0.6,1.5,4,0,2,1,75,{false,'Stress -1 a week. Likes to stay behind'},{k='keep',n=50,wk={stress=-1},lose={8,{false,'The umbrella stayed in somebody\'s hall. It is happier there.'}}}},
{{false,'White sun hat'},0.1,0.8,3,0,2,1,55,{false,'In the heat energy +4 a week'},{k='keep',on='head',n=24,hot=true,wk={energy=4},zone=3}},{{false,'Scent or cologne'},0.2,0.2,7,1860,2,2,60,{false,'Charm +12%, 10 weeks. Not everybody sneezes'},{k='keep',n=10,g=1,like='1356',charm=12}},
{{false,'Shaving set'},0.3,0.4,5,0,2,1,65,{false,'Job interviews +2. Cuts at times'},{k='keep',n=35,job=2,bad={8,{health=-1,mood=-2},{false,'You cut yourself hurrying to look better.'}}}},
{{false,'Guitar'},1.8,8.0,16,0,3,2,45,{false,'Mood +3 a week, good for a musician. The neighbours disagree'},{k='keep',music=true,n=200,wk={mood=3,stress=-2},bad={10,{stress=5},{false,'The neighbours knocked in time. Then out of time.'}},made={24}}},
{{false,'Gramophone'},7.0,20.0,34,1898,3,2,45,{false,'At home: mood +4, records $0.5'},{k='keep',n=250,home=true,wk={mood=4,stress=-2,cash=-0.5}},1965},{{false,'Radio set'},5.0,14.0,30,1926,3,1,55,{false,'At home: mood +3. The news: stress +1'},{k='keep',n=250,home=true,wk={mood=3,stress=1},made={7,2}}},
{{false,'Television'},14.0,60.0,85,1951,3,2,60,{false,'At home: mood +5, energy -3'},{k='keep',n=300,home=true,wk={mood=5,energy=-3}}},{{false,'Sewing machine'},9.0,25.0,38,1870,3,1,50,{false,'At home: $2.5 a week, energy -4'},{k='keep',n=260,home=true,wk={cash=2.5,energy=-4},craft={2,12},made={8,28}}},
{{false,'Chess set'},0.8,1.5,6,0,3,1,55,{false,'Stress -2 a week. Losing hurts'},{k='keep',n=150,g=1,like='246',wk={stress=-2},bad={10,{mood=-3},{false,'Mated in seven moves by the neighbour\'s child.'}},made={24}}},
{{false,'Camera'},1.1,1.6,32,1895,3,2,40,{false,'Photos: mood +2, $1 a week, film'},{k='keep',n=180,wk={mood=2,cash=1},craft={23,5},lose={1,{false,'The camera was stolen. The thief was in the picture, but he had the picture.'}}}},
{{false,'Paraffin stove'},2.0,5.0,8,1893,3,1,65,{false,'At home: $1 a week off food. It may flare'},{k='keep',n=120,home=true,wk={cash=1},bad={3,{health=-7,stress=8},{false,'The stove flared up. The eyebrow will grow back.'}},made={16,15}},1975},
{{false,'Potted fig'},3.0,10.0,4,0,3,1,55,{false,'At home: mood +1. Dries up without you'},{k='keep',n=120,home=true,g=1,like='14',wk={mood=1},lose={2,{false,'The fig shed its leaves. A draught, they say. Or you.'}}}},
{{false,'Cat in a basket'},3.2,9.0,2,0,3,1,40,{false,'Stress -3, mood +3. Eats $0.7 a week'},{k='keep',n=500,g=1,like='14',wk={stress=-3,mood=3,cash=-0.7},bad={9,{energy=-5,mood=1},{false,'At three in the morning the cat remembered something important.'}},lose={1,{false,'The cat left on business and did not say when he would be back.'}}}},
{{false,'Wrist watch'},0.1,0.1,24,1905,3,2,50,{false,'Interviews +3, stress -1. Thieves like them'},{k='keep',on='wrist',n=220,g=1,like='256',job=3,wk={stress=-1},lose={2,{false,'In the crowd somebody asked the time. The watch was gone.'},city=2},made={14}}},
{{false,'Fishing rod'},1.0,3.0,5,0,3,1,65,{false,'By water: food +12 a week, stress -2'},{k='keep',n=70,water=true,wk={satiety=12,stress=-2},bad={12,{mood=-2},{false,'You caught a boot. A left one. So was the last.'}}}},
{{false,'Novel in three volumes'},1.5,2.0,5,0,4,1,70,{false,'Mood +5 for three weeks, too little sleep'},{k='keep',n=3,g=1,like='134',wk={mood=5,stress=-3,energy=-4},made={23}}},{{false,'Book of jokes'},0.3,0.3,3,0,4,1,60,{false,'Jokes work more often: +20%. Stale in 12 weeks'},{k='keep',n=12,g=1,like='35',joke=20,made={23}}},
{{false,'Accounting self-taught'},0.6,0.8,7,0,4,1,55,{false,'Accounting +1 a week, 12 weeks. Energy -3'},{k='keep',n=12,wk={energy=-3},craft={11,1},made={23}}},{{false,'Home doctor'},0.9,1.0,8,0,4,1,55,{false,'Medicine +1, 12 weeks. You find everything in yourself'},{k='keep',n=12,wk={stress=2},craft={12,1},made={23}}},
{{false,'Code of laws'},1.4,1.5,12,0,4,2,45,{false,'Law +1 a week, 14 weeks. Sends you to sleep'},{k='keep',n=14,wk={mood=-1,stress=-1},craft={14,1},made={23}}},{{false,'Cookery book'},0.7,0.9,5,0,4,1,60,{false,'Cooking +1, food +4 a week. Experiments happen'},{k='keep',n=14,g=1,like='135',wk={satiety=4},craft={20,1},bad={10,{health=-2,satiety=-5},{false,'The soup from the new recipe had to be buried.'}}}},
{{false,'Electrician\'s manual'},0.8,1.0,9,1895,4,2,45,{false,'Electrics +1 a week, 12 weeks. Gives shocks'},{k='keep',n=12,craft={17,1},wk={energy=-2},bad={8,{health=-3},{false,'You checked the chapter on voltage in person.'}},made={23}}},
{{false,'Guidebook'},0.3,0.4,3,1850,4,1,65,{false,'Tells about two towns nearby'},{k='now',fx={mood=2},guide=true}},{{false,'Dr Flock\'s mixture'},0.3,0.3,4,0,5,1,70,{false,'Health +8 or -6. The doctor has not tried it'},{k='now',fx={health=8},risk={45,{health=-14,mood=-4},{false,'The mixture turned out to be paint. Good, lasting paint.'}}},1962},
{{false,'Vitamins'},0.1,0.1,6,1936,5,1,70,{false,'Health +1 a week, 6 weeks'},{k='keep',n=6,wk={health=1}}},{{false,'Cod-liver oil'},0.4,0.4,3,1840,5,1,65,{false,'Health +1, mood -2, 5 weeks'},{k='keep',n=5,wk={health=1,mood=-2},sea=true}},
{{false,'Calming drops'},0.1,0.1,5,1860,5,1,70,{false,'Stress -25, energy -12'},{k='now',fx={stress=-25,energy=-12}}},{{false,'Pep powder'},0.1,0.1,6,1890,5,2,45,{false,'Energy +35, then health -5, stress +10'},{k='now',fx={energy=35,health=-5,stress=10}}},
{{false,'Bandages and iodine'},0.3,0.6,4,1865,5,1,80,{false,'Health +5. Stings: mood -1'},{k='now',fx={health=5,mood=-1},made={10}}},{{false,'Work gloves'},0.2,0.3,2,0,6,1,80,{false,'Manual work: stress -2 a week, 12 weeks'},{k='keep',on='hands',n=12,hands=true,wk={stress=-2,energy=2}}},
{{false,'Pocket torch'},0.4,0.4,6,1900,6,1,60,{false,'Fewer robberies at night'},{k='keep',n=60,safe=true,made={7}}},{{false,'Vacuum flask'},0.8,1.3,7,1907,6,1,60,{false,'In frost energy +5 a week. It breaks'},{k='keep',n=80,cold=true,wk={energy=5},lose={4,{false,'The flask tinkled inside. Those were its last words.'}},made={22,16}}},
{{false,'Bunch of flowers'},0.3,2.0,2,0,7,1,70,{false,'A present. Withers in a week'},{k='gift',n=1,g=1,like='1356',warm=true}},{{false,'Toy'},0.5,1.2,4,0,7,1,60,{false,'Children at home: closeness +6. Others may like it too'},{k='now',g=1,like='15',kids=6,fx={mood=3},made={13,24}}},
{{false,'Porcelain cup'},0.3,0.6,7,0,7,2,45,{false,'A present for friends. Fragile'},{k='gift',n=150,g=1,like='146',lose={2,{false,'The cup broke for good luck. Whose, is not clear.'}},made={17,25,16}}},
{{false,'Silver brooch'},0.1,0.1,30,0,7,2,40,{false,'A dear present. Charm +8%. Thieves notice'},{k='keep',on='pin',n=400,g=1,like='1356',charm=8,keepPrice=true,lose={2,{false,'The brooch came undone. Or was undone.'},city=2},made={5}}},
{{false,'Lottery ticket'},0.0,0.0,2,1860,7,1,80,{false,'One in seven wins. Usually a neighbour'},{k='now',lottery=true,fx={}}},{{false,'Stamped gingerbread'},0.5,0.6,3,0,7,1,100,{false,'Local pride. Dearer elsewhere'},{k='now',g=1,like='135',here=0,fx={satiety=16,mood=6}}},
{{false,'Clay whistle'},0.2,0.3,2,0,7,1,100,{false,'Local pride. The neighbours hate it'},{k='gift',n=200,g=1,like='35',here=1}},{{false,'Wheel of cheese'},1.5,1.6,5,0,7,1,100,{false,'Local pride. Food +45, and the smell'},{k='now',g=1,like='126',here=2,fx={satiety=45,mood=-1,health=1}}},
{{false,'Lace collar'},0.1,0.2,9,0,7,1,100,{false,'Local pride. Charm +8%'},{k='keep',on='neck',n=60,g=1,like='1456',charm=8,here=3}},{{false,'Carved box'},0.6,1.0,8,0,7,1,100,{false,'Local pride. Masters like it'},{k='gift',n=300,g=1,like='246',here=4}},
{{false,'Mountain balm'},0.4,0.4,6,0,7,1,100,{false,'Local pride. Health +4, stress -8, tipsy'},{k='now',g=1,like='256',here=5,fx={health=4,stress=-8,energy=-5}}},{{false,'Knitted shawl'},0.5,1.2,10,0,7,1,100,{false,'Local pride. Warm in winter, charm +4%'},{k='keep',on='neck',n=80,g=1,like='14',charm=4,warmth=true,here=6}},
{{false,'Clasp knife'},0.2,0.2,7,0,7,1,100,{false,'Local pride. Commands respect'},{k='keep',n=200,g=1,like='25',safe=true,here=7}},{{false,'Cloudberry jam'},0.8,0.8,4,0,7,1,100,{false,'Local pride. Mood +8, food +12'},{k='now',g=1,like='13456',here=8,fx={mood=8,satiety=12}}},
{{false,'Crystal ball'},1.1,1.0,12,0,7,1,100,{false,'Local pride. The future is hazy'},{k='keep',n=300,g=1,like='36',here=9,wk={mood=1},bad={6,{stress=4},{false,'Your face appeared in the ball. A tired one.'}}}},
}local A,bE={},{}for P,j in ipairs(bD)do
local m=#aa+1
aa[m]={m,j[1][1],j[1][2],j[2],j[3],j[4],j[5],j[6]==1 and 1 or j[6]==5 and 7 or 3,nil,j[11]}j[10].dep,j[10].class,j[10].seen=j[6],j[7],j[8]A[m]=j[10];bE[m]=j[9];O.SLOT[m]=j[10].on
end
x.G,x.first=A,a0
local cW={1,5,2,2,3,4,6,6,6,3,6,6,6,6,5,5,2}local ch=#bD
bD=nil
local cR={{false,'Food'},{false,'Clothes'},{false,'Home'},{false,'Books'},{false,'Chemist'},{false,'Road'},{false,'Presents'},{false,'Used'}}function x.dep(m)return A[m]and A[m].dep or cW[m]end
local dl=O.note
function O.note(m)return bE[m]and L(bE[m])or dl(m)end
local function bW(p,f)if f.made and p.now>0 then for P,u in ipairs(p.items)do for P,r in ipairs(f.made)do if u==r then return true end end end end
end
local function ca(p)local cE=p.cells[1]
for q=1,6 do local E=B.near and B.near(cE,q)or nil;if E and B.W(E)~=nil then return true,B.W(E)==0 end;if E and B.stream and B.stream(cE,E)then return true end end
end
x.wet=ca
function x.stock(t,q,al)local p,f=B.Cities()[t],A[q[1]]if not p or p.ghost or a.year<q[7]or(q[10]and a.year>q[10])then return 0 end
if f.here then return t%10==f.here and 4 or 0 end
if bW(p,f)then return 6+t%4 end
if p.class<f.class then return 0 end
local ab=B.Z(p.cells[1])local az=f.seen-(p.class==1 and 22 or p.class==2 and 6 or 0)if f.south then az=az+(ab==3 and 45 or ab==1 and-22 or 0)end
if f.zone and ab~=f.zone then az=az-40 end
if f.sea then local w,o=ca(p);az=az+(o and 45 or w and 10 or-35)end
if f.warm then local r=al%12;az=az+((r>=4 and r<=9)and 25 or-35)end
if(ah(t*97+q[1]*13,5,100)+ah(t*89+q[1]*7,al,100))/2>az then return 0 end
return 1+ah(t+q[1],al+9,4)+(p.class>=3 and 2 or 0)
end
local cF,dI=O.initTownState,O.unpackTownState
function x.restock(R)local al=bY()if R.stock[0]==al then return R end
local aH=cF(R.cid)for P,q in ipairs(aa)do
local m=q[1]if A[m]then R.stock[m]=x.stock(R.cid,q,al)else R.stock[m]=Y(R.stock[m]or 0,aH.stock[m]or 0)end
end
R.cash=Y(R.cash or 0,aH.cash);R.stock[0]=al;R.dirty=true
return R
end
function O.initTownState(t)local R=cF(t);R.stock[0]=nil;x.restock(R);R.dirty=false;return R end
K.mods.items_housing.initTownState=O.initTownState
local aW=O.localPrice
function O.localPrice(p,q)local f=A[q[1]]if not f or not p then return aW(p,q)end
local r=1
if f.here then r=p.id and p.id%10==f.here and 0.8 or 1.45
else
r=bW(p,f)and 0.65 or 1+(ah((p.id or 1)*53+q[1],8,31)-16)/100
if p.class==1 and not bW(p,f)then r=r*1.12 end
if f.south then r=r*(B.Z(p.cells[1])==3 and 0.6 or B.Z(p.cells[1])==1 and 1.6 or 1)end
end
if a.Events and a.Events.priceMult then r=r*a.Events.priceMult(p,q[1])end
return Y(1,U(q[6]*r))end
function x.payout(p,m)local q,f=aa[m],A[m]local h=O.localPrice(p,q)
if not f then return Y(1,S(h*0.55))end
if f.here then return Y(1,S(h*0.8))end
local bu=f.n and x.w[m]and W(x.w[m]/f.n,0.2,1)or 1
return Y(1,S(h*(f.keepPrice and 0.75 or 0.5)*(f.keepPrice and 1 or bu)))end
function O.sell(t,m)local h,q,p=a.person,aa[m],B.Cities()[t]
if not h or not q or not p or p.ghost or not O.hasItem(m)then return false end
local R=a1.swapActiveTown(t)local av=x.payout(p,m)if(R.cash or 0)<av then return false,d(false,'Shop out of cash')end
return K.tx(function()if m==1 then h.rations=h.rations-1 elseif m==2 then h.meds=h.meds-1 elseif m==7 then h.tent=false
else x.take(m)end
h.cash=h.cash+av;R.cash=R.cash-av;R.stock[m]=(R.stock[m]or 0)+1;R.dirty=true
return true
end)end
local c2=O.buy
function O.buy(t,m,bK)local dr=not bK and O.canWear(m)local Z,aS=c2(t,m,bK)if Z and dr then O.tidy();a.err=d(aa[m][2],aa[m][3])..d(false,': bought and put on at once, the bag stays free.')end
local f=A[m]if Z and f and not bK and f.n and(O.bag[m]or 0)==1 then
x.w[m]=f.n
if f.start then X.fx(a.person,f.start,{})end
end
return Z,aS
end
function x.take(m)local j=O.bag[m]or 0
if j<=0 then return false end
O.bag[m]=j>1 and j-1 or nil
x.w[m]=j>1 and A[m]and A[m].n or nil
return true
end
function x.use(m)local h,f,q=a.person,A[m],aa[m]if not f or f.k~='now'or(O.bag[m]or 0)<=0 then return false end
if f.fx.satiety and h.satiety>=96 and not f.fx.mood then a.err=d(false,'You are full.');return false end
return K.tx(function()
x.take(m)local p=''if f.lottery then
local T=C(1000)local cc=T<=2 and 250 or T<=12 and 40 or T<=50 and 10 or T<=143 and 3 or 0
p=cc>0 and X.fx(h,{cash=cc,mood=cc>=10 and 12 or 5},{})..d(false,' The number matched!')or X.fx(h,{mood=-1},{})..' '..({d(false,'No luck. But the paper is good.'),d(false,'One digit short. As for everybody.'),d(false,'The ticket next to yours won.')})[C(3)]
else
p=X.fx(h,f.fx,{})if f.risk and C(100)<=f.risk[1]then p=p..' '..X.fx(h,f.risk[2],{})..' '..L(f.risk[3])end
if f.kids and a.Family then local j=0;for P,c in ipairs(a.Family.atHome())do c.bond=W(c.bond+f.kids,0,100);j=j+1 end;if j>0 then p=p..d(false,' The children are delighted.')end end
if f.guide then
local z,g,e={},B.xy(a.hero)for v,b in ipairs(B.Cities())do if not b.ghost and b.cells[1]and b.cells[1]~=a.hero and not as.visited[v]then local s,D=B.xy(b.cells[1]);z[#z+1]={math.abs(s-g)+math.abs(D-e),v}end end
table.sort(z,function(s,D)return s[1]==D[1]and s[2]<D[2]or s[1]<D[1]end)
for c=1,aj(2,#z)do
local b=B.Cities()[z[c][2]]as.record(z[c][2],'jobs',d(false,'about $')..U((aC.meanWeeklyWage(b)or 20)*(aC.econState(b).mult or 1))..d(false,' a week'),d(false,'guidebook'),false)as.record(z[c][2],'rent','$'..O.weeklyRoomRent(b)..d(false,'/wk'),d(false,'guidebook'),false)
p=p..(c==1 and d(false,' Noted: ')or', ')..B.title(b)end
if#z>0 then p=p..'.'end
end
end
x.line=d(q[2],q[3])..'. '..p
a.err=x.line
return true
end)end
local function dF(m,bh)if(O.bag[m]or 0)>0 then return'bag'end
if A[m].home and bh and(bh[m]or 0)>0 then return'home'end
end
local function dg()local b,h=B.S(a.hero),a.person
if not b or h.housing=='none'or h.homeCid~=b then return nil end
local R=a1.activeTownId==b and a1.activeTownData or a1.swapActiveTown(b)return R and R.locker
end
function x.bonus(bg)local j=0
for m,u in pairs(O.bag)do if u>0 and A[m]then j=j+(A[m][bg]or 0)end end
return aj(j,30)end
function x.has(bg)for m,u in pairs(O.bag)do if u>0 and A[m]and A[m][bg]then return true end end return false end
function x.liking(m,aO)local f=A[m]return f.like and f.like:find(tostring(aO),1,true)and 2 or(m+aO)%5==0 and 0 or 1,aa[m][6]
end
function x.gifts()local z={};for m,u in pairs(O.bag)do if u>0 and A[m]and A[m].g then z[#z+1]=m end end;table.sort(z,function(s,D)return aa[s][6]==aa[D][6]and s<D or aa[s][6]>aa[D][6]end);return z end
function x.tip(t)local p=B.Cities()[t]
for P,q in ipairs(aa)do
local f=A[q[1]]if f and f.here==t%10 then return d(false,'"Take our own: '..a.lower(q[3])..'. Elsewhere it goes for nearly twice as much."')end
end
end
local dG={}function x.week(h,cG)local bh,ae,bb=dg(),{mood=0,stress=0,health=0,energy=0,cash=0,satiety=0},{}local p=B.city(a.hero)local cD,r=a.heat(a.hero),a.current()local E=a.Jobs and a.Jobs.current
for m=a0,#aa do
local f=A[m]
local ag=f.k~='now'and dF(m,bh)if ag then
local dm=not(f.hot and cD<24)and not(f.cold and cD>0)and not(f.hands and not(E and(E.load or 1)>=2))and not(f.water and not(p and ca(p)))and not(f.home and not bh)if dm then
for c,M in pairs(f.wk or{})do ae[c]=ae[c]+M end
if f.craft and(f.craft[2]<=2 or J()%(f.craft[2]*7)<7)then bb[#bb+1]=f.craft[1]end
if f.bad and C(100)<=f.bad[1]then X.fx(h,f.bad[2],{});a.log(d(false,'Things'),L(f.bad[3]))end
end
if ag=='bag'then
local da=f.lose and C(100)<=f.lose[1]and not(f.lose.city and(not p or p.class<f.lose.city))and not(a.jailed and a.jailed())
if da then x.take(m);a.log(d(false,'Things'),L(f.lose[2]));if cG then cG.note=L(f.lose[2])end
else
x.w[m]=(x.w[m]or f.n or 50)-1
if x.w[m]<=0 then
x.take(m)a.log(d(false,'Things'),d(aa[m][2],aa[m][3])..(f.dep==4 and d(false,': read and given to the neighbours.')or m and f.warm and d(false,': withered.')or f.dep==5 and d(false,': used up.')or d(false,': has served its time.')))
end
end
end
end
end
h.mood=W((h.mood or 60)+W(ae.mood,-5,7),0,100);h.stress=W((h.stress or 0)+W(ae.stress,-7,5),0,100)if ae.health>0 then V.heal(h,aj(2,ae.health))end
h.energy=W(h.energy+W(ae.energy,-8,8),0,100);h.satiety=W((h.satiety or 50)+W(ae.satiety,0,14),0,100)
local b=ae.cash+(x.cents or 0)local cQ=b>=0 and S(b)or-S(-b)x.cents=b-cQ;h.cash=Y(0,h.cash+cQ)for c=1,aj(2,#bb)do if V.craftLevel(h,bb[c])<45 then V.gainCraft(h,bb[c],1)end end
local al=bY()for c in pairs(x.sold)do if tonumber(c:match('^%d+:(%d+)'))~=al then x.sold[c]=nil end end
end
local b5,ds=V.stepEnergy,V.illnessRisk
function V.stepEnergy(h,b)local Q=b5(h,b);if(O.bag[a0+10]or 0)>0 then Q=math.ceil(Q*0.85)end;return Q end
function V.illnessRisk(h,bg)local T,cb=ds(h,bg)local r=a.current()if(r==12 or r<=2)and((O.bag[a0+11]or 0)>0 or x.has('warmth'))then T=Y(1,T-2)end
return T,cb
end
function x.used(t)local z,p,al={},B.Cities()[t],bY()if not p or p.ghost then return z end
for c=1,p.class+1 do
local m=a0-1+ah(t*41+c*17,al+3,ch)for P=1,ch do local f,q=A[m],aa[m];if f.k=='keep'and f.n>=30 and not f.here and q[6]>=5 and a.year>=q[7]and not(q[10]and a.year>q[10]+25)then break end;m=m>=#aa and a0 or m+1 end
local aR=t..':'..al..':'..m
if not x.sold[aR]then x.sold[aR]=nil;local bP;for P,N in ipairs(z)do bP=bP or N.id==m end;if not bP then z[#z+1]={id=m,key=aR,pr=Y(1,U(aa[m][6]*(0.3+ah(m+t,al,20)/100))),dud=ah(m*3+t,al+1,100)<=22}end end
end
return z
end
function x.buyUsed(t,af)local h,q,f=a.person,aa[af.id],A[af.id]if h.cash<af.pr then return false,d(false,'Not enough money')end
if(O.bag[af.id]or 0)>0 then return false,d(false,'You already have one.')end
if not f.home and not O.canWear(af.id)and(V.curWeight(h)+q[4]>V.maxWeight(h)or V.curVolume(h)+q[5]>V.maxVolume(h))then return false,d(false,'Does not fit in your bag.')end
return K.tx(function()h.cash=h.cash-af.pr;x.sold[af.key]=1
if f.home then local R=a1.swapActiveTown(t);R.locker[af.id]=(R.locker[af.id]or 0)+(af.dud and 0 or 1);R.dirty=true
elseif not af.dud then O.bag[af.id]=1;x.w[af.id]=Y(4,S(f.n/2))end
a.err=af.dud and d(false,'At home it fell into parts, some of them spare. The seller is gone.')or f.home and d(false,'Bought and put in storage (Housing).')or d(false,'Lucky: it will serve a while.')
return true
end)end
local function dv()local t,p,h=B.S(a.hero),B.city(a.hero),a.person
if not t or not p then a.screen='place';return end
local R=x.restock(a1.swapActiveTown(t))a.header(d(false,'Shops'),d(false,'Bag ')..V.curWeight(h)..'/'..V.maxWeight(h)..d(false,' kg, ')..V.curVolume(h)..'/'..V.maxVolume(h)..d(false,' L · till $')..(R.cash or 0))
local aF={{},{},{},{},{},{},{},{}}for P,q in ipairs(aa)do
if a.year>=q[7]and((R.stock[q[1]]or 0)>0 or O.hasItem(q[1]))then local z=aF[x.dep(q[1])];z[#z+1]=q end
end
local du=x.used(t)aF[8]=du
x.d=x.d or 1
for c=1,8 do
local g,e=8+(c-1)%4*117,68+S((c-1)/4)*45
a.btn(g,e,113,41,L(cR[c])..' '..#aF[c],function()x.d=c;a.page=1 end)if c==x.d then a.ink(g+5,e+35,103,4)end
end
local bv=aF[x.d]if#bv==0 then
a.wrap(p.ghost and d(false,'Empty shelves: nothing gets delivered here.')or d(false,'Nothing here this month. New goods come on the first, and another town has other shelves.'),190,444,26)
end
local s,D=a.pager(634,#bv,5)for c=s,D do
local e=162+(c-s)*93
a.card(8,e,464,88)if x.d==8 then
local af=bv[c];local q=aa[af.id]a.bold(16,e+5,d(q[2],q[3]),300,19);a.text(318,e+7,d(false,'new $')..O.localPrice(p,q),146,16,true)a.text(16,e+28,O.note(af.id),446,16)
a.text(16,e+58,d(false,'used, no promises'),320,16)a.btn(344,e+46,126,40,d(false,'Buy $')..af.pr,function()local Z,r=x.buyUsed(t,af);if not Z then a.err=r end end)else
local q=bv[c];local m=q[1]local b0,bx,bs,f=O.localPrice(p,q),R.stock[m]or 0,O.hasItem(m),A[m]
local dA=f and(b0<=q[6]*0.8 and d(false,' · cheap')or b0>=q[6]*1.25 and d(false,' · dear'))or''a.bold(16,e+5,d(q[2],q[3]),270,19)a.text(288,e+7,q[4]..d(false,' kg · ')..q[5]..d(false,' L')..dA,178,16,true)a.text(16,e+28,O.note(m),446,16)
local bu=bs and f and f.n and x.w[m]a.text(16,e+58,(bx>0 and bx..d(false,' left')or'')..(bu and d(false,' wk ')..bu or bs and(O.worn(m)and d(false,' worn')or d(false,' owned'))or''),120,16)local cJ=f and f.k=='now'if bs and cJ then a.btn(138,e+46,100,40,d(false,'Use'),function()x.use(m)end)
elseif bx>0 and not q[9]and not cJ then
a.btn(138,e+46,100,40,d(false,'Store it'),function()local Z,aS=O.buy(t,m,true);a.err=Z and d(false,'Bought and put in storage (Housing).')or aS
end)end
if bs and not q[9]then a.btn(241,e+46,114,40,d(false,'Sell $')..x.payout(p,m),function()local Z,aS=O.sell(t,m);a.err=not Z and(aS or d(false,'Not bought here.'))or nil end)end
if bx>0 then a.btn(358,e+46,112,40,d(false,'Buy $')..b0,function()local Z,aS=O.buy(t,m,false);if not Z then a.err=aS end end)end
end
end
a.bottom(a.go('place'))end
local function bk()x.w,x.sold,x.cents,x.d,x.line={},{},0,1,nil end
K.reg('goods',{reset=bk,week_end=x.week,extra=function()local o={};for c in pairs(x.sold)do o[#o+1]=c end;return{w=x.w,s=o,c=U((x.cents or 0)*100)}end,setExtra=function(g)bk();x.w=g.w or{};for P,c in ipairs(g.s or{})do x.sold[c]=1 end;x.cents=(g.c or 0)/100 end,
screens={shop=dv},})
end
do
local a=K.V
local S,aj,Y,U,W=K.math.fl,K.math.min,K.math.max,K.math.round,K.math.clamp
local d,ah=a.L,a.roll
local B,as,V,X,bH,ao,cx=a.World,a.Know,a.Hero,a.Scene,a.Week,a.Jobs,a.Transit
local C=X.dice
local function L(M)return d(M[1],M[2])end
local function J()return a.elapsed or 0 end
local ay=25
local i
local function bM()return{on=false,st=1,m={},songs={},recs={},pop={},last={},tie=20,n=0,tour={},next=20,reh=-1,best=0}end
i=bM()local G={}a.Band=G
function G.get()return i end
local ba={{{false,'Folk songs'},0,2100},{{false,'Waltzes and romances'},0,1950},{{false,'Brass band'},1850,2100},{{false,'Jazz'},1917,2100},{{false,'Tango'},1905,2100},{{false,'Rock and roll'},1955,2100},{{false,'Songs with a guitar'},1955,2100},{{false,'Electronic music'},1980,2100},
}local bA={{false,'violin'},{false,'drums'},{false,'bass'},{false,'trumpet'},{false,'accordion'},{false,'piano'},{false,'voice'}}local cm={{false,'fast'},{false,'slow'},{false,'funny'}}local bC={{false,'Three Suitcases'},{false,'The Late Tram'},{false,'North Wind'},{false,'The Copper Kettle'},{false,'The Downstairs Neighbours'},{false,'Moon Carpenters'},{false,'Second Wind'},{false,'Emergency Exit'},{false,'The Ginger Cat'},{false,'A Full Carriage'}}
local cu={{false,'The last'},{false,'The wet'},{false,'The neighbour\'s'},{false,'The night'},{false,'The paper'},{false,'The old'},{false,'The loving'},{false,'Another\'s'},{false,'The blue'},{false,'The tipsy'}}
local cv={{false,'tram'},{false,'umbrella'},{false,'platform'},{false,'snow'},{false,'postman'},{false,'waltz'},{false,'lighthouse'},{false,'suitcase'},{false,'lantern'},{false,'rain'},{false,'address'},{false,'drum'}}
local aw={{{false,'In the street, by the fountain'},40,0,30,1,0},{{false,'A café'},70,3,90,1,0},{{false,'A club'},220,18,75,2,18},{{false,'The theatre'},700,80,50,3,40},{{false,'The stadium'},4000,350,25,3,70},}G.HALL=aw
function G.fame()local s,D=0,0
for c,p in ipairs(B.Cities())do if not p.ghost then s=s+(i.pop[c]or 0)*p.class;D=D+100*p.class end end
return D>0 and U(s/D*100)or 0
end
function G.rank(ak)ak=ak or G.fame()return ak>=60 and d(false,'a legend')or ak>=35 and d(false,'stars')or ak>=15 and d(false,'known in the region')or ak>=4 and d(false,'local favourites')or d(false,'nobody knows you yet')
end
local function a4(h,j)return W(U(h),0,j or 100)end
local function a3(t,j)if not t or not B.Cities()[t]then return end
i.pop[t]=a4((i.pop[t]or 0)+j)if i.pop[t]==0 then i.pop[t]=nil end
end
G.addPop=a3
local function dx(t,j)local g,e=B.xy(B.cityHex(t))
for c,p in ipairs(B.Cities())do if c~=t and not p.ghost then
local s,D=B.xy(B.cityHex(c))local cA=(s-g)^2+(D-e)^2>(a.year>=1925 and 144 or 64)if not cA or a.Great and a.Great.mast()then a3(c,j*(cA and 0.15 or 0.3))end
end end
end
local function bj(j)for P,r in ipairs(i.m)do r.h=a4(r.h+j)end end
local function aX()return V.craftLevel(a.person,ay)end
local function aK()local o=aX()*0.5;local j=0
for P,r in ipairs(i.m)do j=j+r.s end
if#i.m>0 then o=o+j/#i.m*0.3+i.tie*0.2 else o=o+aX()*0.15 end
if a.Goods and a.Goods.has('music')then o=o+4 end
return W(o/10,0,10)end
G.level=aK
local function aJ()local D;for P,o in ipairs(i.songs)do if not D or o.q*10+o.h>D.q*10+D.h then D=o end end;return D end
G.hit=aJ
local function b6(j)local h=a.person;if h.energy<j+5 then a.err=d(false,'No strength left. Rest first.');return true end end
function G.start(bZ,R)return K.tx(function()i.on=true;i.name=bZ;i.st=R;i.day=J()if aX()<8 then V.gainCraft(a.person,ay,8)end
a.log(d(false,'Music'),d(false,'You go on stage as '..bZ..'.'))
if a.Past then a.Past.add(d(false,'On stage for the first time: '..bZ..'.'))end
return true
end)end
function G.rehearse()if i.reh==J()then a.err=d(false,'Enough for today: the neighbours are knocking.');return false end
if b6(14)then return false end
if not bH.spend(120)then return false end
return K.tx(function()local h=a.person
i.reh=J();h.energy=h.energy-14
V.gainCraft(h,ay,aX()<50 and 2 or 1)i.tie=a4(i.tie+5+C(4));bj(1)for P,r in ipairs(i.m)do if C(3)==1 then r.s=a4(r.s+1)end end
a.err=#i.m==0 and d(false,'You played for two hours. The cat stayed to the end.')or d(false,'Harmony ')..i.tie..'.'return true
end)end
function G.compose(c)if b6(18)then return false end
if i.wr and J()-i.wr<6 then a.err=d(false,'No words come. A new song in days: ').. 6-(J()-i.wr)..'.';return false end
if not bH.spend(180)then return false end
return K.tx(function()local h=a.person
h.energy=h.energy-18;i.wr=J()local p=L(cu[C(#cu)])..' '..L(cv[C(#cv)])local dw=math.abs((h.mood or 60)-55)/15+(h.stress or 0)/40
local u=W(U(1+aX()/16+(h.stats[4]+h.stats[6])/6+dw+C(4)-3),1,10)
if#i.songs>=8 then local w=1;for v,o in ipairs(i.songs)do if o.q<i.songs[w].q then w=v end end;table.remove(i.songs,w)end
i.songs[#i.songs+1]={t=p,k=c,q=u,h=0}V.gainCraft(h,ay,1)a.err='«'..p..'»: '..(u>=9 and d(false,'everyone fell silent, then asked to hear it again.')or u>=6 and d(false,'a good song.')or u>=4 and d(false,'it can be sung.')or d(false,'only mother will understand it.'))
a.log(d(false,'Music'),d(false,'A new song ')..'«'..p..'».')return true
end)end
function G.people(t)local aU,bi={},a.year*12+a.current()for c=1,3 do
local o=t*71+c*13
local ak=ah(o,bi,2)==1
local j=L((ak and{{false,'Olga'},{false,'Nina'},{false,'Rita'},{false,'Vera'}}or{{false,'Gleb'},{false,'Anton'},{false,'Mark'},{false,'Boris'}})[ah(o,bi+3,4)])..' '..L(({{false,'Strauss'},{false,'Grom'},{false,'Lind'},{false,'Volt'},{false,'Bach'},{false,'Sokolik'}})[ah(o,bi+4,6)])
local cC;for P,r in ipairs(i.m)do if r.n==j then cC=true end end
if not cC then aU[#aU+1]={n=j,f=ak,i=ah(o,bi+1,#bA),s=15+ah(o,bi+2,60),h=70,c=t}end
end
return aU
end
function G.hire(r)if#i.m>=4 then a.err=d(false,'There are five of you. A sixth will not fit on the poster.');return false end
if r.s>35+G.fame()and r.s>aX()+25 then a.err=d(false,'"With you? Some day. When people have heard of you."');return false end
return K.tx(function()i.m[#i.m+1]=r;i.tie=Y(5,i.tie-12);a.err=r.n..d(false,' is with you now.');a.log(d(false,'Music'),a.err);return true end)
end
local function bU(c,cb)local r=table.remove(i.m,c);i.tie=Y(5,i.tie-10);a.log(d(false,'Music'),r.n..': '..cb);return r end
function G.fire(c)return K.tx(function()bU(c,d(false,'you parted.'));bj(-6);return true end)end
local a8={
{{false,'They are dancing in the aisle. Somebody took off his boots.'},1},{{false,'They stamp to the beat and the chandelier counts with them.'},1},{{false,'Couples moved closer. An old man in the third row took off his hat.'},2},
{{false,'The hall is quiet, rain can be heard on the roof.'},2},{{false,'Somebody looks at his watch. His neighbour looks at it too.'},3},{{false,'The public studies the ceiling. It is a good ceiling, but still.'},3},
{{false,'A shout from the gallery: "Where did you learn to play like that?" Laughter.'},4},{{false,'The lights went out. The hall hums and waits for a word from you.'},4},
{{false,'They want that one song. Nobody recalls its name, but they sing it.'},5},{{false,'The front row brought a banner with a line from your song.'},5},
}local ci={{false,'A fast one, and louder'},{false,'A slow one, under the breath'},{false,'A solo'},{false,'Talk to the hall'},{false,'The big song'}}local cS={{false,'The floor heaves. The barmaid dances with a fire extinguisher.'},{false,'Nobody claps at the last note: they fear to scare it off.'},{false,'The watch is forgotten. So is the ceiling.'},{false,'Laughter, then silence, then they are yours.'},{false,'Everyone sings. You merely hold on.'}}
local a7={{false,'The fast one was faster than the hall.'},{false,'Slow. Too slow. Somebody yawned in key.'},{false,'The solo pleased the one who played it.'},{false,'The joke reached the fifth row and stayed there.'},{false,'The big song was spent at the wrong time.'}}
function G.halls(t)local p=B.Cities()[t];local aU={}for c,y in ipairs(aw)do if p.class>=y[5]then aU[#aU+1]=c end end
return aU
end
function G.crowd(t,c)local y,h=aw[c],i.pop[t]or 0
local b2=c==1 and 0.5 or W(0.3+h/100*0.8-(c-2)*0.07,0.06,1)if i.last[t]and J()-i.last[t]<28 then b2=b2*0.45 end
local p=B.Cities()[t]return Y(3,aj(y[2],U(y[2]*b2),U((p.live or p.pop)*0.25)))end
function G.play(c)local h,t=a.person,B.S(a.hero)if not t or B.Cities()[t].ghost then return false end
local y=aw[c]if#i.songs<2 then a.err=d(false,'You need at least two songs of your own.');return false end
if i.last[t]and J()-i.last[t]<3 then a.err=d(false,'The posters are still wet. Give the town a couple of days or go to another.');return false end
if(i.pop[t]or 0)<y[6]then a.err=d(false,'This hall wants a name people know: you need ')..y[6]..d(false,', you have ')..S(i.pop[t]or 0)..'.';return false end
if h.cash<y[3]then a.err=d(false,'The rent is ')..a.dollars(y[3])..'.';return false end
if(a.hour or 8)>19 then a.err=d(false,'Too late: the public is asleep.');return false end
if b6(26)then return false end
return K.tx(function()
h.cash=h.cash-y[3]local u={};for v=1,5 do u[v]=C(#a8);for E=1,v-1 do if u[E]==u[v]then u[v]=u[v]%#a8+1 end end end
i.gig={c=t,k=c,i=1,q=u,p=0,n=G.crowd(t,c),hall=12+U(aK()),air=70}a.screen='gig';return true
end)end
function G.effect(s)local f,h=i.gig,a.person
if not f.hall then f.hall,f.air=W(20+f.p*5,5,70),60 end
local aY=a8[f.q[f.i]][2]==s
local y=({22,14,10+U(aK()),9+U(h.stats[5]*0.7),f.hall>=60 and 34 or 20})[s]local aD=({-28,16,-14,8,-26})[s]if not aY then y=U(y/3)-2 end
if s==1 and f.prev==2 then y=y+9 end
if s==f.prev then y=U(y/2)-2 end
if f.air+aD<0 then y=-8 end
return y,aD,aY
end
function G.number(s)local f,h=i.gig,a.person
if not f or f.done then return end
K.tx(function()if s==5 then if f.big then a.err=d(false,'The big song has been played tonight.');return false end;f.big=true end
local y,aD,aY=G.effect(s)if f.air+aD<0 then f.say=d(false,'No strength left: you lost it halfway and finished on your feet.')elseif aY then f.say=L(cS[s])elseif y>4 then f.say=d(false,'Polite applause.')else f.say=L(a7[s])end
y=y+C(5)-3
f.hall=W(f.hall+y,0,100);f.air=W(f.air+aD,0,100);f.prev=s;f.p=f.p+(aY and 3 or 0)f.i=f.i+1
if f.i>5 then
local y=aw[f.k]local aI=W(f.hall/100,0,1)local aN=i.last[f.c]and J()-i.last[f.c]<28
local db=U(f.n*y[4]/100*(f.k==1 and aI*1.6 or 1))
local bX=U(db/(1+#i.m*0.2))local aA=U(aI*(6+f.k*4)*(aN and 0.3 or 1)*(1-(i.pop[f.c]or 0)/160)-(aI<0.3 and 4 or 0))h.cash=h.cash+bX;h.energy=Y(3,h.energy-26);h.mood=W((h.mood or 60)+U(aI*16-4),0,100);h.stress=W((h.stress or 0)+U(6-aI*14),0,100)
a3(f.c,aA);if aA>0 then dx(f.c,aA)end
i.last[f.c]=J();i.n=i.n+1;i.best=Y(i.best,f.n);bj(aI>0.5 and 6 or-4)V.gainCraft(h,ay,2);for P,o in ipairs(i.songs)do o.h=a4(o.h+U(o.q*aI*y[2]^0.3/2))end
if a.Politics and aA>2 then a.Politics.addFame(f.c,S(aA/3))end
f.done,f.got,f.up,f.gr=true,bX,aA,aI
i.tour[f.c]=J()local j=0;for b,q in pairs(i.tour)do if J()-q>70 then i.tour[b]=nil else j=j+1 end end
if j>=5 then
i.tour={};i.tours=(i.tours or 0)+1
local cK=20+G.fame()*4;h.cash=h.cash+cK;f.tour=cK
for b in pairs(i.pop)do a3(b,5)end
if a.Past then a.Past.add(d(false,'A tour: five towns in one go.'))end
end
a.log(d(false,'Concert'),B.title(B.Cities()[f.c])..', '..a.lower(L(y[1]))..d(false,': public ')..f.n..', +'..a.dollars(bX)..'.')
bH.spend(180)end
return true
end)end
function G.record()local o,h=aJ(),a.person
if a.year<1900 then a.err=d(false,'Records are not invented yet. But songs are sung in the streets.');return false end
if#i.songs<4 then a.err=d(false,'A record needs four songs.');return false end
if i.rd and J()-i.rd<120 then a.err=d(false,'The last record is still warm. Days to the next: ').. 120-(J()-i.rd)..'.';return false end
if h.cash<60 then a.err=d(false,'The studio costs $60.');return false end
if B.city(a.hero).class<2 then a.err=d(false,'Only towns have a studio.');return false end
return K.tx(function()h.cash=h.cash-60;i.rd=J()local u=0;for P,g in ipairs(i.songs)do u=u+g.q end;u=u/#i.songs*0.5+aK()*0.5
i.recs[#i.recs+1]={t=o.t,q=U(u*10),w=40}
if#i.recs>4 then table.remove(i.recs,1)end
a.err=d(false,'The record ')..o.t..d(false,' is out. It pays every week while people remember it.')a.log(d(false,'Music'),a.err);return true
end)
end
local function aB()return i.m[1]and i.m[C(#i.m)]end
X.ext.pop=function(P,M)local b=B.S(a.hero);for c in pairs(i.pop)do a3(c,M)end;if b then a3(b,M)end;return d(false,'The group\'s fame ')..(M>0 and'+'or'')..M..'.'end
X.ext.band=function(P,M)bj(M);i.tie=a4(i.tie+S(M/2));return d(false,'The group\'s spirits ')..(M>0 and'+'or'')..M..'.'end
X.add({bd_fight={group=true,t={false,'A quarrel about the name'},x={false,'{n} thinks the names on the poster should go by the alphabet. The name of {n}, naturally, starts with the right letter.'},o={
{{false,'By the alphabet then'},{band=10,mood=-3},{false,'The poster got longer and the group got closer.'}},{{false,'Only the group\'s name'},{band=-8,pop=2},{false,'Everyone was equally hurt. That is unity too.'}}}},
bd_fan={t={false,'An admirer'},x={false,'He has followed you through three towns, knows every word and corrects you when you slip.'},o={{{false,'Let him carry the instruments'},{pop=3,energy=8},{false,'He carries them with care and tells every station about you.'}},
{{false,'Sign a photograph'},{pop=1,mood=8},{false,'He asked you to write: "The words of line two are correct."'}}}},bd_crit={t={false,'The critic'},x={false,'The paper says: "The musicians bravely did without talent." The signature cannot be read.'},o={
{{false,'Print it on the poster'},{pop=4,mood=10},{false,'People came to check in person.'}},{{false,'Rehearse out of spite'},{energy=-18,stress=5,muz=4},{false,'The critic came again and forgot his pencil.'}}}},
bd_lost={t={false,'The lost case'},x={false,'An instrument went off in the wrong luggage van. A telegram came: "Plays well, will return tomorrow."'},o={
{{false,'Play what is at hand'},{pop=3,energy=-12},{false,'The saucepan sounded honest. They asked for an encore with the saucepan.'}},{{false,'Hire another · $9'},{cash=-9,stress=-3},{false,'Somebody had scratched on it: "Cheer up."'}}}},
bd_radio={year=1924,t={false,'The radio calls'},x={false,'They give you six minutes live, between the weather and the price of grain.'},o={{{false,'Play something new'},function(h)local Z=C(10)<=aK()+2;return X.fx(h,Z and{pop=9,mood=10}or{pop=1,stress=6})..' '..(Z and d(false,'You were heard in every kitchen.')or d(false,'The grain was liked better.'))end},
{{false,'Play the sure thing'},{pop=5},{false,'The speaker forgot the prices and nobody noticed.'}}}},bd_twin={big=true,t={false,'The doubles'},x={false,'In the next town a group performs under your name. Out of tune, they say, but with soul.'},o={
{{false,'Come and join them on stage'},{pop=7,energy=-15,mood=12},{false,'The public guessed who was real and got it wrong. But it was fun.'}},{{false,'Go to court · $20'},{cash=-12,pop=2},{false,'The judge asked for a song. You won by ear.'}}}},
bd_offer={group=true,big=true,t={false,'Poached'},x={false,'{n} has an offer from a famous orchestra: a salary, tails and a personal hat peg.'},o={
{{false,'Pay $30 and put up a peg'},{cash=-30,band=14},{false,'It was the peg that settled it.'}},{{false,'Let the bird fly'},function(P,s)for c,r in ipairs(i.m)do if r.n==s.n then bU(c,d(false,'left for the big orchestra.'));break end end;return d(false,'You played a farewell duet. Then a place on the stage stood empty.')end}}},
bd_yard={t={false,'A song in the yard'},x={false,'Children are singing your song. Their words are different, about a goat, and it must be said: better.'},o={
{{false,'Take the goat verse'},{pop=4,mood=10},{false,'The authors were paid in ice cream. The next day there were twenty of them.'}},{{false,'Sing it the right way'},{mood=6,pop=1},{false,'They heard you out. "The goat is better."'}}}},
})X.ext.muz=function(h,M)V.gainCraft(h,ay,M);return V.craftName(ay)..' +'..M..'.'end
local function b9(h)if not i.on or not h.alive then return end
for b,M in pairs(i.pop)do local j=M>5 and M*0.985 or M-0.2;i.pop[b]=j>0.5 and j or nil end
local ak,ae=G.fame(),0
for c=#i.recs,1,-1 do local T=i.recs[c];ae=ae+T.q/100*(2+ak*0.9)*T.w/40;T.w=T.w-1;if T.w<=0 then table.remove(i.recs,c)end end
ae=U(ae);i.roy=ae;if ae>0 then h.cash=h.cash+ae end
for P,o in ipairs(i.songs)do o.h=Y(0,o.h-1)end
if#i.m>0 and J()-(i.gigDay or 0)>0 then
local bS=999;for P,q in pairs(i.last)do bS=aj(bS,J()-q)end
if bS>35 then bj(-4)end
for c=#i.m,1,-1 do if i.m[c].h<=10 then local r=bU(c,d(false,'bored without concerts, left the group.'));a.err=r.n..d(false,' is no longer with you: no concerts for too long.')end end
end
if i.n>0 and J()>=i.next and not a.noEvents and not X.q[1]and not(a.jailed and a.jailed())and B.S(a.hero)then
local z={}for c,q in pairs(X.defs)do if c:sub(1,3)=='bd_'and(not q.group or#i.m>0)and(not q.big or ak>=8)and(not q.year or a.year>=q.year)and c~=i.sc then z[#z+1]=c end end
table.sort(z)local c=z[C(#z)];local r=aB()if c and X.push(c,X.defs[c].group and{n=r.n,f=r.f,c=r.c}or{})then i.sc=c end
i.next=J()+21+C(21)end
end
a.Rules.add('gig',{false,'A concert'},{false,'Warm up the hall in five numbers: the bar "Hall" should come to its end.'},
{false,'The hall shows what it wants, and that number is marked by a black square. Please it and it warms three times as much. Fast songs take strength, slow ones and talking give it back. A fast one right after a slow one hits harder, a repeat is dull. Save the big song: when the hall is past 60 it thunders.'},
{false,'The warmer the hall at the end, the more money and fame. Without strength a number falls apart.'})local function dd(v)local F=a.Pen
return function(H,I,c)
if v==1 then F.limb(H(4),I(70),0.8*c,H(30),I(78),0.8*c,1);F.ball(H(6),I(70),6*c,4,4*c);F.path({H(0),I(84),H(28),I(62)})elseif v==2 then F.ball(H(-20),I(52),10*c,2,2.5*c);F.ball(H(20),I(56),12*c,2,2*c);F.ball(H(0),I(26),17*c,3);F.box(H(-30),I(52),20*c,22*c);F.path({H(20),I(56),H(20),I(4)})
elseif v==3 then F.limb(H(14),I(96),1.4*c,H(14),I(54),1.6*c,1);F.shape({H(4),I(58),H(24),I(58),H(22),I(42),H(30),I(22),H(22),I(4),H(6),I(4),H(-2),I(22),H(6),I(42)},3,2)elseif v==4 then F.shape({H(8),I(84),H(30),I(84),H(38),I(90),H(38),I(76),H(30),I(81),H(8),I(81)},1);F.box(H(14),I(82),10*c,6*c)
elseif v==5 then for u=-3,3 do F.path({H(u*3),I(72),H(u*3),I(50)})end;F.box(H(-12),I(73),24*c,24*c);F.box(H(-18),I(75),6*c,28*c);F.box(H(12),I(75),6*c,28*c)elseif v==6 then F.box(H(-26),I(44),52*c,5*c);for u=0,8 do F.path({H(-24+u*6),I(44),H(-24+u*6),I(39)})end;F.shape({H(-28),I(39),H(28),I(39),H(28),I(4),H(-28),I(4)},4)
elseif v==7 then F.ball(H(12),I(80),2.6*c,1);F.path({H(12),I(79),H(12),I(2)});F.path({H(13),I(79),H(13),I(2)});F.path({H(4),I(1),H(20),I(1)})else F.limb(H(6),I(54),1.2*c,H(34),I(72),1.2*c,1);F.ball(H(4),I(53),4*c,1);F.ball(H(-3),I(50),9*c,3);F.ball(H(8),I(56),7*c,3)end
end
end
local function cP(e,f)local F=a.Pen
local j=1+#i.m;local bw=f and S((f.hall or 0)/25)or 1
e=e+a.oy
local bp=W(U((f and f.n or 8)^0.5*1.3),4,17)F.show('stage'..j..bw..bp..(f and f.i or 0),8,e,471,e+200,function()for bl=0,1 do for c=1,bp-bl do
local g=240+(c-(bp-bl+1)/2)*448/bp;local ab=e+186-bl*13
if c*7%5<bw then local Q=c%2==0 and 1 or-1;F.limb(g+Q*8,ab+12,3,g+Q*13,ab-17,2.5,1);F.ball(g+Q*13,ab-20,3,2)end
local bR=(c*5+bl)%4
if bR==0 then F.shape({g-14,ab-3,g+14,ab-3,g+14,ab-5,g+8,ab-5,g+7,ab-12,g-7,ab-12,g-8,ab-5,g-14,ab-5},1)elseif bR==1 then F.ball(g,ab-9,4,1)end
F.ball(g,ab,8,bR==3 and 2 or 1);F.shape({g-14,ab+26,g-13,ab+13,g-5,ab+8,g+5,ab+8,g+13,ab+13,g+14,ab+26},bl==0 and 1 or 4)end end
F.lines(34,e+148,412,12,3);F.box(34,e+146,412,16);F.solid(30,e+143,420,4)for c=0,8 do local g=60+c*45;F.ball(g,e+141,6,2,4)end
for c=1,j do
local g=240+(c-(j+1)/2)*aj(86,330/j);local r=i.m[c-(c>(j+1)/2 and 1 or 0)];local bf=c==S((j+1)/2)local p=bf and a.person or r or i.m[1];if bf then r=nil else r=i.m[c<S((j+1)/2)and c or c-1]end
F.man(g,e+141,92,{coat=bf and 1 or c%2==0 and 3 or 2,legs=1,fem=bf and a.person.female or r and r.f,hat=bf and'bowler'or nil,arms=r and r.i==6 and{12,46,-14,46}or r and r.i==4 and{16,80,10,80}or{17,62,-4,54},hold=dd(r and r.i or 8),step=c%2==1})
end
for c=0,10 do F.path({90+c*30,e+122,46+c*39,e+143})end;F.path({80,e+122,400,e+122});F.mark({80,e+122,400,e+122,450,e+143,30,e+143})for Q=-1,1 do for u=0,1 do F.ball(240+Q*30,e+32+u+(Q==0 and 5 or 0),4,2,6)end end
F.shape({196,e+40,284,e+40,264,e+50,216,e+50},3);for c=0,6 do F.path({208+c*11,e+50,208+c*11,e+56})end;F.path({240,e+20,240,e+40});F.path({200,e+40,240,e+20,280,e+40})
for Q=-1,1,2 do local g=240+Q*232
local h={g,e+6,g-Q*96,e+6,g-Q*88,e+50,g-Q*62,e+92,g-Q*34,e+108,g-Q*52,e+143,g,e+143}for c=1,8 do F.path({g-Q*c*11,e+20,g-Q*c*9,e+56,g-Q*c*4.4,e+106});F.path({g-Q*c*4.4,e+110,g-Q*c*6,e+143})end
F.shape({g,e+103,g-Q*37,e+104,g-Q*35,e+111,g,e+110},1);F.shape(h,2)
end
for c=0,7 do local g=8+c*58;F.shape({g,e+5,g+58,e+5,g+50,e+18,g+29,e+25,g+8,e+18},3,1)end
F.solid(8,e,464,5)F.path({120,e+122,120,e+90,170,e+78,210,e+92,262,e+72,310,e+90,360,e+80,360,e+122})F.ball(318,e+66,12,4);F.box(8,e,463,200)end)
end
local function c3()local f=i.gig
if not f then a.screen='band';return end
if not f.done and a.Rules.gate('gig')then return end
if not f.done then G.effect(1)end
a.header(B.title(B.Cities()[f.c])..', '..a.lower(L(aw[f.k][1])),d(false,'public ')..f.n..(f.done and''or d(false,' · number ')..f.i..d(false,' of 5')))
cP(70,f)if a.dry then return end
if f.done then
a.bold(16,290,f.gr>0.75 and d(false,'They would not let you go')or f.gr>0.5 and d(false,'A good night')or f.gr>0.3 and d(false,'It went off')or d(false,'A flop'),448,28,true)local e=a.wrap((f.say or'')..' '..d(false,'Your share is ')..a.dollars(f.got)..d(false,'. Fame in town ')..(f.up>=0 and'+'or'')..f.up..d(false,', now ')..U(i.pop[f.c]or 0)..'.',340,444,28)
if f.tour then a.wrap(d(false,'Five towns in one go: the tour is a success. A bonus of ')..a.dollars(f.tour)..d(false,', people talk of you everywhere.'),e+8,444,28)end
a.btn(8,600,464,70,d(false,'Backstage'),function()K.tx(function()i.gig=nil end);a.screen='band'end)
return
end
a.bar(278,d(false,'Hall'),f.hall,100);a.bar(304,d(false,'Strength'),f.air,100)a.Rules.mark('gig',440,332)a.wrap(f.say or d(false,'The curtain is up. Five numbers, all yours.'),332,414,20,2)
a.wrap(L(a8[f.q[f.i]][1]),378,444,23,2)local cO=f.i<5 and a8[f.q[f.i+1]][2]if cO then a.text(16,428,d(false,'After that they seem to want: ')..a.lower(L(ci[cO]))..'.',448,16)end
for c,q in ipairs(ci)do
local de=c==5 and aJ()and'«'..aJ().t..'»'or L(q);local e=452+(c-1)*46
local y,aD,aY=G.effect(c)a.card(8,e,464,43,function()G.number(c)end)if aY then a.ink(16,e+15,12,12)end
a.bold(36,e+10,de,236,18)a.text(272,e+11,c==5 and f.big and d(false,'already played')or d(false,'hall ')..(y>=0 and'+'or'')..y..d(false,', strength ')..(aD>0 and'+'or'')..aD,190,16)
end
end
local function dy()a.header(d(false,'Music'),d(false,'your name on the poster'))i.pick=i.pick or{n=1,s=1}cP(72)local e=a.wrap(d(false,'Songs, rehearsals, concerts. One town tires of you soon, so musicians live on the road: more towns, a bigger name. You need not leave your job.'),278,444,24)+8
local R=ba[i.pick.s]a.btn(8,e,464,60,d(false,'Name: ')..L(bC[i.pick.n])..' ›',function()i.pick.n=i.pick.n%#bC+1 end)a.btn(8,e+68,464,60,d(false,'Play: ')..a.lower(L(R[1]))..' ›',function()repeat i.pick.s=i.pick.s%#ba+1 until a.year>=ba[i.pick.s][2]and a.year<=ba[i.pick.s][3]end)
a.btn(8,e+136,464,70,d(false,'Face the public'),function()G.start(L(bC[i.pick.n]),i.pick.s);i.pick=nil end)a.bottom(a.back)end
local function cM(t)local z={}for c,p in ipairs(B.Cities())do if c~=t and not p.ghost then
local D;for P,b7 in ipairs(cx.listTickets(t,c))do if b7.seats>0 and(not D or b7.fare<D.fare)then D=b7 end end
if D then
local aH=not i.last[c]or J()-i.last[c]>=28
local bt=1;for P,y in ipairs(G.halls(c))do if(i.pop[c]or 0)>=aw[y][6]then bt=y end end
z[#z+1]={c=c,tk=D,cost=U(D.fare*(1+#i.m*0.2)),fresh=aH,gain=U(G.crowd(c,bt)*aw[bt][4]/100/(1+#i.m*0.2))-aw[bt][3]}
end
end end
table.sort(z,function(s,D)if s.fresh~=D.fresh then return s.fresh end;local g,e=s.gain-s.cost,D.gain-D.cost;if g~=e then return g>e end;return s.c<D.c end)return z
end
G.routes=cM
function G.go(T)local h=a.person
if h.cash<T.cost then a.err=d(false,'The tickets cost ')..a.dollars(T.cost)..'.';return false end
ao.guardLeaveTown(B.cityHex(T.c),function()local Z,r=K.tx(function()h.cash=h.cash-(T.cost-T.tk.fare);return true end)Z,r=cx.buyTicket(T.tk)if Z then if a.person.alive and B.S(a.hero)==T.c and a.screen=='place'then a.screen='band';a.filter=1 end else a.err=r or a.err end
end)end
local function a5()if not i.on then return dy()end
if i.gig then a.screen='gig';return end
local t,h=B.S(a.hero),a.person
if t and B.Cities()[t].ghost then t=nil end
a.header('«'..i.name..'»',G.rank()..d(false,' · concerts ')..i.n)
a.text(16,78,L(ba[i.st][1])..d(false,' · mastery ')..aX()..(#i.m>0 and d(false,' · harmony ')..i.tie or''),448,18)a.bar(106,d(false,'Fame'),G.fame(),100)a.text(16,132,(i.roy or 0)>0 and d(false,'Records bring ')..a.dollars(i.roy)..d(false,' a week')or d(false,'A tour: five different towns in 70 days'),448,17)
a.tabs({d(false,'Concert'),d(false,'The road'),d(false,'Songs'),d(false,'Group')})if a.filter==1 then
if not t then a.wrap(d(false,'Only birds sing here. Get to a town.'),220,444,26)else
local e=a.wrap(d(false,'In this town you are known at ')..U(i.pop[t]or 0)..d(false,' of 100. ')..(i.last[t]and J()-i.last[t]<28 and d(false,'You have just played here: few will come.')or d(false,'You have not been heard here for a while.')),214,444,24,3)+8
for P,c in ipairs(G.halls(t))do local y=aw[c]a.btn(8,e,464,62,L(y[1])..((i.pop[t]or 0)<y[6]and d(false,' · fame needed ')..y[6]or d(false,' · public ')..G.crowd(t,c)..(y[3]>0 and d(false,' · rent ')..a.dollars(y[3])or'')),function()G.play(c)end);e=e+69 end
a.btn(8,620,464,60,d(false,'Rehearsal · 2 h'),G.rehearse)end
elseif a.filter==2 then
local z=t and cM(t)or{}if#z==0 then a.wrap(d(false,'No tickets from here. You can walk by the map or catch a lift.'),220,444,26)end
local s,D=a.pager(618,#z,5)for c=s,D do local T=z[c];local e=208+(c-s)*80
a.card(8,e,464,74,function()G.go(T)end)a.bold(20,e+11,B.title(B.Cities()[T.c]),250,20)a.text(20,e+42,d(false,'fame ')..U(i.pop[T.c]or 0)..(T.fresh and d(false,' · takings about ')..a.dollars(Y(1,T.gain))or d(false,' · played lately')),300,17)
a.bold(330,e+25,d(false,'Go · ')..a.dollars(T.cost),130,18)end
elseif a.filter==3 then
for c,o in ipairs(i.songs)do local e=206+(c-1)*37
a.text(16,e+6,'«'..o.t..'», '..L(cm[o.k]),290,18)for u=1,10 do if u<=o.q then a.ink(316+u*14,e+9,10,12)else a.box(316+u*14,e+9,10,12)end end end
if#i.songs==0 then a.wrap(d(false,'No songs yet. They come best in great joy and in great sorrow.'),220,444,26)end
for c=1,3 do a.btn(8+(c-1)*157,512,150,60,d(false,'New ')..a.lower(L(cm[c])),function()G.compose(c)end)end
a.btn(8,582,464,60,d(false,'Make a record · $60'),G.record)a.text(16,650,d(false,'A song takes 3 hours. Nobody keeps more than eight in mind.'),448,17)else
local e=206
for c,r in ipairs(i.m)do
a.card(8,e,464,66);a.Face.who(13,e+3,0.54,{name=r.n,cid=r.c or 1,fem=r.f,craftId=ay},r.h>70 and 1 or r.h<30 and 2 or nil)a.bold(80,e+8,r.n,240,19);a.text(80,e+36,L(bA[r.i])..' '..r.s..d(false,' · spirits ')..r.h,260,17)a.btn(352,e+10,112,46,d(false,'Part'),function()a.confirm(d(false,'Part ways?'),r.n..d(false,' will leave and the others will not like it.'),function()G.fire(c)end)end)
e=e+71
end
if t and#i.m<4 then
local z=G.people(t)a.bold(16,e+2,#z>0 and d(false,'Ready to play in this town:')or d(false,'No more musicians here until next month.'),448,18);e=e+28
for P,r in ipairs(z)do if e<620 then
a.card(8,e,464,60);a.Face.who(13,e+2,0.48,{name=r.n,cid=r.c,fem=r.f,craftId=ay})a.bold(80,e+7,r.n,240,19);a.text(80,e+33,L(bA[r.i])..d(false,', plays at ')..r.s..d(false,' of 100'),260,17)a.btn(352,e+8,112,44,d(false,'Invite'),function()G.hire(r)end);e=e+65 end end
elseif not t then a.text(16,e+8,d(false,'Musicians are found in towns.'),448,18)end
end
a.bottom(a.back)end
K.reg('band',{reset=function()i=bM()end,week_end=b9,extra=function()return i end,setExtra=function(g)i=bM();for c,M in pairs(g)do i[c]=M end end,
deal_cards=function(aQ)aQ[#aQ+1]={i.on and'«'..i.name..'»: '..G.rank()or d(false,'Music: form a group and tour'),function()a.open('band',1)end}end,screens={band=a5,gig=c3},})
end
