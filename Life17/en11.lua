local E=L17
do
local b=E.V
local H,aj,V,ap,R,aJ=E.math.fl,E.math.min,E.math.max,E.math.round,E.math.clamp,E.math.abs
local c=b.L
local B,L,Q,am=b.World,b.Hero,b.Scene,b.Jobs
local x=Q.dice
local function J(O)return c(O[1],O[2])end
local function I()return b.elapsed or 0 end
local l={cur=nil,next=10,last=-9,n=0,three=0,log={}}b.Hands=l
local b1={'lathe','lathe','lathe','lathe','lathe','lathe','lathe','field','till','field','ledger','dx','ledger','truth','truth','ledger','pipes','pipes','lathe','order','lathe','pipes','order','truth','tune','seek'}
local b8={[96]='till',[98]='till',[99]='quiz',[100]='quiz',[106]='order',[112]='quiz',[16]='quiz',[80]='quiz',[81]='quiz',[84]='order',[87]='quiz',[92]='seek',[61]='seek',[62]='seek',[63]='seek',[82]='dx',[86]='tune',[90]='ledger',[77]='quiz',[14]='cut',[15]='cut',[13]='dx',[54]='scale',[55]='scale',[56]='scale',[42]='pipes',[64]='pipes',[50]='order',[34]='pipes',[53]='truth',[65]='order',[57]='ledger'}
function l.kind(v)return v and(b8[v.roleId]or b1[v.craftId or 3])end
function l.pick(v)local d=l.kind(v)if d=='cut'then return({'cut','dx','cut','scale'})[x(4)]elseif d=='dx'then return x(2)==1 and'dx'or'scale'elseif d=='scale'and v.roleId==55 then return x(2)==1 and'dx'or'scale'end
return d
end
local function bU()local v=am.current;local m=L.craftLevel(b.person,v and v.craftId or 3);return m<30 and 1 or m<60 and 2 or 3 end
local s={}l.G=s
local function Z(ab,cK)local a,h,v=l.cur,b.person,am.current
a.stars,a.text=ab,cK
b.Odds.xp(2+ab*3)
if a.gig then a.gain=b.Gigs.done(a,ab);return end
local aW=b.Runs and b.Runs.cur
if aW and aW.at and aW.todo then aW.todo,aW.stars=nil,ab end
if#l.log<4 and(ab==3 and x(2)==1 or ab==0 and x(3)==1)then l.log[#l.log+1]={k=a.k,s=ab,d=I()+15+x(40)}end
local r=''l.n=l.n+1;if ab==3 then l.three=l.three+1 end
if v then
local ak=ab>0 and V(1,ap(v.weeklyPay*({0.04,0.09,0.16})[ab]))or 0
if ak>0 then h.cash=h.cash+ak;r=c(false,'Extra pay ')..b.dollars(ak)..'. 'end
local b_=({1,1,2,4})[ab+1];L.gainCraft(h,v.craftId or 3,b_);r=r..L.craftName(v.craftId or 3)..' +'..b_..'. '
if ab==0 then h.stress=aj(100,(h.stress or 0)+8);r=r..c(false,'Stress +8. ')end
if ab==3 then
h.mood=aj(100,(h.mood or 60)+8)if b.Politics then b.Politics.addFame(v.cid,2)end
r=r..c(false,'People talk of you. ')if l.three%5==0 then h.hasRec=true;r=r..c(false,'The boss wrote you a reference. ')end
end
end
a.gain=r
b.log(c(false,'Work'),J(s[a.k].name)..': '..({c(false,'a failure'),c(false,'it will do'),c(false,'well done'),c(false,'brilliant')})[ab+1]..'.')end
local function cQ(g,i,_,ck)for d=-_,_,2 do local p=H(ck(d));if p>0 then b.ink(g-p,i+d,p*2+1,2)end end end
local function ah(cn)return function()E.tx(function()cn(l.cur);return true end)end end
l.finish,l.act=Z,ah
local ca={{{false,'clear'},{false,'rattling'},{false,'a murmur in the heart'}},{{'36,6','98.6'},{'37,5','99.5'},{'39,4','103'}},{{false,'soft'},{false,'sore on the right'},{false,'sore in the pit'}},
{{false,'normal'},{false,'inflammation'},{false,'low iron'}},{{false,'as usual'},{false,'red'},{false,'a white coating'}},{{false,'eats as everybody'},{false,'mushrooms yesterday'},{false,'nothing but rusks'}},
}local aN={{{false,'A cold'},1,2,1,1,2,1},{{false,'Pneumonia'},2,3,1,2,1,1},{{false,'Tonsillitis'},1,3,1,2,3,1},{{false,'Appendicitis'},1,2,2,2,1,1},{{false,'Poisoning'},1,2,3,1,1,2},{{false,'Anaemia'},3,1,1,3,1,3},{{false,'A stomach ulcer'},1,1,3,3,1,3},{{false,'A weak heart'},3,1,1,1,1,1},{{false,'Overwork'},1,1,1,1,1,1},{{false,'Bronchitis'},2,2,1,2,2,1},
}l.ILL=aN
s.dx={name={false,'Seeing a patient'}}function s.dx.new(a,T)a.ill,a.seen,a.max,a.who=x(#aN),{},T==1 and 4 or 3,x(900)local z,ag={a.ill},{[a.ill]=true}while#z<5 do local d=x(#aN);if not ag[d]then ag[d]=true;z[#z+1]=d end end
table.sort(z);a.o=z
end
local function cf(a)local i=72
for M,t in ipairs(a.o)do
local r=''for d=1,6 do local m=aN[t][d+1];if m>1 then r=r..(r~=''and', 'or'')..J(ca[d][m])end end
b.bold(16,i,J(aN[t][1]),448,20)i=b.wrap(r==''and c(false,'everything else is normal')or r,i+26,444,21,3)+12
end
b.btn(8,622,464,60,c(false,'Back to the patient'),ah(function()a.book=nil end))end
local bD={{false,'soda'},{false,'aspirin'},{false,'quinine'},{false,'mint'},{false,'sulphur'},{false,'zinc'}}s.scale={name={false,'A medicine by prescription'}}
function s.scale.new(a,T)a.w=T==1 and{1,3,9}or{1,3,9,27}a.need,a.drug,a.i,a.l,a.r,a.miss={},{},1,{},{},0
for d=1,3 do a.need[d]=1+x(T==1 and 12 or 39);a.drug[d]=(x(2)+(d-1)*2-1)%#bD+1 end
for d=1,#a.w do a.l[d],a.r[d]=false,false end
end
l.DRUG=bD
s.pipes={name={false,'The network'}}local aX,aY={0,1,0,-1},{-1,0,1,0}local function bu(G,m)for M=1,m do G=((G<<1)&15)|(G>>3)end;return G end
function s.pipes.new(a,T)a.w,a.h=T==1 and 4 or 5,T==3 and 5 or 4
local p,N=a.w,a.h
local K
for M=1,60 do
local W,ag,ac=1,{[1]=true},{1}
while W~=p*N do
local z={}for n=1,4 do local g,i=(W-1)%p+aX[n],H((W-1)/p)+aY[n];if g>=0 and g<p and i>=0 and i<N and not ag[1+g+i*p]then z[#z+1]=1+g+i*p end end
if#z==0 then break end
W=z[x(#z)];ag[W]=true;ac[#ac+1]=W
end
if W==p*N and(not K or aJ(#ac-(p+N+1))<aJ(#K-(p+N+1)))then K=ac end
end
K=K or(function()local w={};for g=1,p do w[g]=g end;for i=2,N do w[#w+1]=i*p end;return w end)()local G={}for t=1,p*N do G[t]=({5,3,3,7,5})[x(5)]end
local function a_(u,D)local X=D-u;return X==1 and 2 or X==-1 and 4 or X==p and 3 or 1 end
for d,t in ipairs(K)do
local u=d==1 and 4 or a_(t,K[d-1]);local D=d==#K and 2 or a_(t,K[d+1])
G[t]=(1<<(u-1))|(1<<(D-1))end
local aB=0
for t=1,p*N do local m=x(4)-1;local cL=G[t];G[t]=bu(cL,m)end
for M,t in ipairs(K)do for m=0,3 do local u=G[t];local d=M;local cz=d==1 and 4 or a_(t,K[d-1]);local cA=d==#K and 2 or a_(t,K[d+1]);if bu(u,m)==(1<<(cz-1))|(1<<(cA-1))then aB=aB+m;break end end end
a.m,a.need,a.n=G,aB,0
end
function s.pipes.lit(a)local p,N,av,w,d=a.w,a.h,{},{},1
if a.m[1]&8~=0 then w[1]=1;av[1]=true end
while d<=#w do
local t=w[d];d=d+1
for n=1,4 do if a.m[t]&(1<<(n-1))~=0 then
local g,i=(t-1)%p+aX[n],H((t-1)/p)+aY[n];local v=1+g+i*p
if g>=0 and g<p and i>=0 and i<N and not av[v]and a.m[v]&(1<<((n+1)%4))~=0 then av[v]=true;w[#w+1]=v end
end end
end
return av,av[p*N]and a.m[p*N]&2~=0
end
function s.pipes.draw(a,i)local av=s.pipes.lit(a)local r=H(aj(420/a.w,440/a.h));local bz=H(240-r*a.w/2)b.text(16,i,c(false,'Turns: ')..a.n..c(false,' · a master needs ')..a.need,448,18);i=i+32
b.ink(bz-16,i+r/2-5,16,11);b.ink(bz+r*a.w,i+r*(a.h-0.5)-5,16,11)for t=1,a.w*a.h do
local g,a6=bz+(t-1)%a.w*r,i+H((t-1)/a.w)*r
b.box(g,a6,r,r)local aQ,aR,o=g+r/2,a6+r/2,7
for n=1,4 do if a.m[t]&(1<<(n-1))~=0 then
local bi,at=n==4 and g or n==2 and aQ or aQ-o,n==1 and a6 or n==3 and aR or aR-o
local bh,bg=n%2==0 and r/2 or o*2,n%2==1 and r/2 or o*2
b.ink(bi,at,bh,bg);if not av[t]then if n%2==0 then b.cut(bi,at+3,bh,bg-6)else b.cut(bi+3,at,bh-6,bg)end end
end end
if av[t]then b.ink(aQ-10,aR-10,20,20)else b.ink(aQ-10,aR-10,20,20);b.cut(aQ-7,aR-7,14,14)end
b.hit(g,a6,r,r,ah(function()a.m[t]=bu(a.m[t],1);a.n=a.n+1
local M,U=s.pipes.lit(a)if U then Z(a.n<=a.need+3 and 3 or a.n<=a.need*2+4 and 2 or 1,c(false,'It runs! Somewhere in the house they gasped and thanked the wall.'))end
end),'piece')end
end
s.lathe={name={false,'An exact part'}}local cd={{{false,'Scraper'},{false,'Cutter'},{false,'Sandpaper'}},{{false,'Big shears'},{false,'Scissors'},{false,'A blade'}},{{false,'Roughing tool'},{false,'Finishing tool'},{false,'Grinding'}},{{false,'Axe'},{false,'Plane'},{false,'Sandpaper'}}}
local b9={1,2,3,4,3,3,3,[19]=3,[21]=4}function s.lathe.new(a,T)a.over,a.size,a.n,a.max,a.a=26+x(22),40+x(50),0,9-T,bU()end
function s.lathe.draw(a,i)local v=am.current;local o=cd[b9[v and v.craftId or 3]or 3]b.bold(16,i,c(false,'Wanted ')..a.size..c(false,' mm, now ')..a.size+a.over,448,22)
b.text(16,i+30,c(false,'Passes left: ')..a.max-a.n,448,18);i=i+66
local z,p=b.oy,40+a.over*1.7
b.ink(20,i+20,34,170);b.cut(26,i+30,8,150);b.ink(54,i+78,14,54)b.box(68,i+105-p,300,p*2);b.box(69,i+106-p,298,p*2-2)for d=0,7 do b.line(80+d*36,i+105-p,72+d*36,i+105+p)end
for d=0,18 do b.ink(68+d*16,i+64,9,2);b.ink(68+d*16,i+145,9,2)end
b.g:polyline({368,i+105-H(p)+z,386,i+85-H(p)+z,440,i+85-H(p)+z,440,i+105-H(p)+z,368,i+105-H(p)+z})b.text(372,i+52,c(false,'to'),60,16)i=i+226
if a.msg then b.text(16,i,a.msg,448,19,true)end
i=i+34
local bt=({3,2,1})[a.a]local ay={{9,3+bt},{4,bt-1>0 and bt-1 or 1},{1,0}}for d=1,3 do
local g=8+(d-1)*156
b.btn(g,i,152,92,'',ah(function()local u,D=ay[d][1],ay[d][2];local bN=V(1,u-D+x(D*2+1)-1)a.over=a.over-bN;a.n=a.n+1;a.msg=c(false,'Taken off ')..bN..c(false,' mm')
if a.over<0 then
if a.over==-1 then Z(1,c(false,'A millimetre too thin. They took the part, but made a face.'))else Z(0,c(false,'Spoilt. The part was hung on the wall as an example.'))end
elseif a.over==0 then Z(3,c(false,'Size for size. The foreman tried the gauge, took off his glasses and shook hands with the machine.'))elseif a.n>=a.max then Z(a.over<=2 and 2 or a.over<=6 and 1 or 0,c(false,'The tool is blunt. Millimetres over: ')..a.over..'.')end
end))b.text(g+4,i+12,J(o[d]),144,16,true);b.bold(g+4,i+50,ay[d][2]==0 and'1'or V(1,ay[d][1]-ay[d][2])..'-'..ay[d][1]+ay[d][2],144,22,true)end
b.btn(8,i+106,464,58,c(false,'Hand it in as it is'),ah(function()Z(a.over<=1 and 3 or a.over<=3 and 2 or a.over<=8 and 1 or 0,c(false,'Handed in. Millimetres over: ')..a.over..'.')end))
end
local a8={1,5,10,25,50,100,200}local bB={{false,'A lady with a lapdog'},{false,'A boy with a note'},{false,'A sailor'},{false,'An old man who counts aloud'},{false,'A schoolmistress'}}
s.till={name={false,'The queue at the till'}}local function cm(m)local d=0;for t=#a8,1,-1 do d=d+m//a8[t];m=m%a8[t]end;return d end
local function cv(m)return'$'..m//100 ..'.'..(m%100<10 and'0'or'')..m%100 end
function s.till.new(a,T)a.i,a.q,a.put,a.bad,a.more=1,{},{},0,0;for d=1,3 do local aD=T==1 and x(38)*5 or x(380);a.q[d]={aD,aD<=100 and(x(2)==1 and 100 or 200)or aD<=200 and 200 or 500,x(#bB)}end end
l.BUYER=bB
function l.change(a,al,m)local w=a.q[a.i];local aB=w[2]-w[1]if al~=aB then a.bad=a.bad+1;a.note=c(false,'Last buyer: wrong, it should be ')..cv(aB)..'.'else a.more=a.more+m-cm(aB);a.note=c(false,'The last buyer is content.')end
a.put={};a.i=a.i+1
if a.i>3 then a.i=3;Z(a.bad==0 and(a.more<=1 and 3 or 2)or a.bad==1 and 1 or 0,a.bad==0 and c(false,'The queue melted away. Even the lapdog bowed.')or c(false,'You counted it together, aloud, with the whole shop.'))end
end
local b5={{false,'Borscht'},{false,'Cutlet'},{false,'Pancakes'},{false,'Fish soup'},{false,'Goulash'},{false,'Porridge'},{false,'Pie'},{false,'Tea'},{false,'Jelly'}}local bc={{false,'Titles'},{false,'The chase'},{false,'The kiss'},{false,'The duel'},{false,'The wedding'},{false,'The train'},{false,'The storm'},{false,'Tears'},{false,'The end'}}
s.order={name={false,'Everything in order'}}function s.order.new(a,T)a.s,a.put={},{};local ag={};while#a.s<3+T do local d=x(9);if not ag[d]then ag[d]=true;a.s[#a.s+1]=d end end end
function s.order.draw(a,i)local v=am.current;local aO=not a.gig and v and v.craftId==23 and bc or b5
if not a.go then
i=b.wrap(aO==bc and c(false,'The film tore. Join the pieces like this:')or c(false,'The waiter said it in one breath:'),i,444,26)+12
for d,t in ipairs(a.s)do b.bold(60,i+(d-1)*46,d..'. '..J(aO[t]),380,26)end
b.btn(8,600,464,70,c(false,'Got it'):gsub('<(.-)|(.-)>',b.person.sex==2 and'%2'or'%1')..'',ah(function()a.go=1 end));return
end
b.text(16,i,c(false,'What was number ')..#a.put+1 ..'?',448,21);i=i+36
for d=1,#a.s do b.box(8+(d-1)*77,i,72,40);if a.put[d]then b.text(10+(d-1)*77,i+12,J(aO[a.put[d]]),68,14,true)end end
i=i+60
for t=1,9 do b.btn(8+(t-1)%3*156,i+H((t-1)/3)*92,152,84,J(aO[t]),ah(function()a.put[#a.put+1]=t
if#a.put==#a.s then
local U=0;for d=1,#a.s do if a.s[d]==a.put[d]then U=U+1 end end
local bn=#a.s-U
Z(bn==0 and 3 or bn<=2 and 1 or 0,bn==0 and c(false,'Word for word. Somebody at the third table wept with pleasure.')or aO==bc and c(false,'The wedding came before they met. The hall decided it was art.')or c(false,'The sailor was brought jelly. He ate it and asked for an explanation.'))
end
end))end
end
local bd={{false,'The cook'},{false,'The watchman'},{false,'The driver'},{false,'The seamstress'}}s.truth={name={false,'Testimonies'}}local function bw(a,aE)local m=0;for d=1,4 do local r=a.s[d];local O;if r[1]==1 then O=aE==r[2]elseif r[1]==2 then O=aE~=r[2]else O=aE==r[2]or aE==r[3]end;if O then m=m+1 end end;return m end
l.truths=bw
function s.truth.new(a,T)for M=1,400 do
a.s={}for d=1,4 do local o=x(T==1 and 2 or 3);local u=x(4);local D=u%4+1;if o==2 and x(2)==1 then u=d end;a.s[d]={o,u,D}end
a.n=x(2)==1 and 1 or T==1 and 3 or x(3)local bl,aE=0,0
for f=1,4 do if bw(a,f)==a.n then bl=bl+1;aE=f end end
if bl==1 then a.who=aE;break end
end
if not a.who then a.s={{1,2,3},{2,2,3},{2,3,4},{1,1,2}};a.n=2;a.who=1;for f=1,4 do if bw(a,f)==2 then a.who=f end end end
a.lives=2;a.loot=x(4)end
local b4={{false,'the samovar'},{false,'the club\'s cash box'},{false,'a pedigree cock'},{false,'the Town Hall seal'}}
function s.truth.draw(a,i)i=b.wrap(c(false,'Missing: ')..J(b4[a.loot])..c(false,'. Told the truth: ')..a.n..c(false,' of 4.'),i,444,26,3)+14
for d=1,4 do
local r=a.s[d]b.card(8,i,464,92,ah(function()if d==a.who then Z(a.lives==2 and 3 or 2,c(false,'It all fits. The guilty one sighed and asked where you had been before.'))
else a.lives=a.lives-1;if a.lives==0 then Z(0,c(false,'The innocent one took offence for ever, and the guilty one brought you flowers.'))else b.err=c(false,'It does not fit. One answer is left.')end end
end))b.bold(20,i+12,J(bd[d]),430,20)local u,D=J(bd[r[2]]),J(bd[r[3]])b.text(20,i+48,r[1]==1 and c(false,'"Guilty: ')..b.lower(u)..c(false,'"')or r[1]==2 and(r[2]==d and c(false,'"It was not me"')or c(false,'"Certainly not: ')..b.lower(u)..c(false,'"'))or c(false,'"Either ')..b.lower(u)..c(false,' or ')..b.lower(D)..c(false,'"'),440,19)
i=i+100
end
b.text(16,i+4,c(false,'Tap the guilty one.'),448,18,true)end
s.field={name={false,'In one pass'}}function s.field.new(a,T)local p,N=5,T==1 and 4 or 5
local K
for d=1,80 do
if d%10==0 then b.pause(3)end
local W=x(p*N);local ag,ac={[W]=true},{W}
while true do
local z,bk={},9
for n=1,4 do
local g,i=(W-1)%p+aX[n],H((W-1)/p)+aY[n];local v=1+g+i*p
if g>=0 and g<p and i>=0 and i<N and not ag[v]then
local m=0;for X=1,4 do local u,D=g+aX[X],i+aY[X];if u>=0 and u<p and D>=0 and D<N and not ag[1+u+D*p]then m=m+1 end end
if m<bk then bk,z=m,{v}elseif m==bk then z[#z+1]=v end
end
end
if#z==0 then break end
W=z[x(#z)];ag[W]=true;ac[#ac+1]=W
end
if#ac>=p*N-5 and#ac<=p*N-1 and(not K or#ac<#K)then K=ac elseif not K and#ac==p*N then a.full=ac end
end
K=K or a.full or{1,2,3,4,5,10,9,8,7,6};a.full=nil
a.w,a.h,a.p,a.all,a.back=p,N,{K[1]},#K,0
a.free={};for t=1,p*N do a.free[t]=0 end;for M,t in ipairs(K)do a.free[t]=1 end
a.best=K
end
function l.pass(a,t,bv,cl)local bm=a.p[#a.p]if#a.p>1 and(t==a.p[#a.p-1]or t==bm)then a.p[#a.p]=nil;a.back=a.back+1;return end
if bv[t]then return end
local ch,ci=aJ((t-1)%a.w-(bm-1)%a.w),aJ(H((t-1)/a.w)-H((bm-1)/a.w))
if ch+ci~=1 then b.err=c(false,'Only to the next square.');return end
a.p[#a.p+1]=t
if#a.p==a.all then Z(a.back<=1 and 3 or a.back<=8 and 2 or 1,cl and c(false,'The field lies as if combed. The rooks came to check and approved.')or c(false,'The block is done, and no dog was met twice.'))end
end
s.seek={name={false,'The search'}}function s.seek.new(a,T)a.w=5+(T>1 and 1 or 0);a.x,a.y,a.t,a.left,a.n=x(a.w),x(a.w),{},6-H(T/3),0 end
function l.dig(a,u,D)local n=aJ(u-a.x)+aJ(D-a.y);a.t[u*10+D]=n;a.n=a.n+1;a.left=a.left-1
if n==0 then Z(a.n<=3 and 3 or a.left>=1 and 2 or 1,c(false,'Here it is. It lay and kept silent, as always.'))elseif a.left<=0 then Z(0,c(false,'Evening. It was where you had your lunch.'))end
end
function l.gig(d,f)if l.cur and not l.cur.stars then b.err=c(false,'First finish what you began.');b.screen='hands';return false end
local a={k=d,gig=f,day=I(),z=3}l.cur=a;s[d].new(a,f.lv or 1);b.screen='hands'return true
end
function l.start(d)
local v=am.current
d=d or l.pick(v)if not d or l.cur and not l.cur.stars then return false end
local a={k=d,z=3}l.cur=a;s[d].new(a,bU());l.last=I();l.next=I()+14+x(14)b.screen='hands'return true
end
function l.ready()local v=am.current;return v and l.kind(v)and B.S(b.hero)==v.cid and I()-l.last>=7 end
function l.take()if l.cur and not l.cur.stars then b.screen='hands';return true end
if not l.ready()then b.err=c(false,'A hard task is given once a week. The next one in days: ')..V(1,7-(I()-l.last))..'.';return false end
if b.person.energy<20 then b.err=c(false,'Your hands do not obey: you need 20 energy.');return false end
return E.tx(function()b.person.energy=b.person.energy-8;return l.start()end)end
local function a0()local a=l.cur
if not a then b.screen=B.S(b.hero)and'place'or'map';return end
local f=s[a.k]b.header(J(f.name),a.gig and b.Gigs.title(a)or am.current and am.current.posTitle or nil)if a.stars then
b.Pen.seal(a.stars,a.quit and c(false,'You stepped back')or nil)local i=b.wrap(a.text,330,444,28,5)+12
b.wrap(a.gain,i,444,24,4)b.btn(8,560,464,70,c(false,'Go on'),function()local bP=a.gig;l.cur=nil;if bP then b.Gigs.leave(bP)elseif b.Runs and b.Runs.cur and b.Runs.cur.at then b.screen='run'elseif l.back=='week'then l.back=nil;Q.close()else b.screen='jobs'end end)
return
end
if not a.seenHow then
b.Rules.page(a.k,78)b.btn(8,548,464,70,a.was and c(false,'Go on playing')or c(false,'Begin'),ah(function()a.seenHow,a.was=1,1 end))if a.gig and not a.gig.dark and not a.was then b.btn(8,624,464,54,c(false,'Do it like everybody, no game'),ah(function()Z(1,c(false,'Done without shine, but done. Your back confirms it.'))end))end
return
end
if a.book then return cf(a)end
f.draw(a,72)if l.cur==a and not a.stars then b.Rules.mark(a.k,(f.at or{438,64})[1],(f.at or{438,64})[2],ah(function()a.seenHow=nil end))end
end
l.drawing=a0
Q.add({hand_call={t={false,'A hard task'},x={'{n}','{n}'},
o={{{false,'Do it yourself'},function(M,u)l.start(u.k);l.back='week';return c(false,'You rolled up your sleeves.')end,{'',''}},{{false,'Leave it to another'},{stress=-3},{false,'Somebody else managed. Now he tells it at lunch, each time with new details.'}}}}})
local b2={tune={false,'You play in an hour and the notes have just come. Wet.'},quiz={false,'Six guests stand in the doorway, each with a condition on where to sit.'},seek={false,'The plot is large and the day is short. Search with wit.'},
cut={false,'A patient was brought in. There is one surgeon, and it is you.'},dx={false,'A patient has sat in the corridor for two hours and nobody can tell what is wrong.'},scale={false,'The prescription is tricky, the chemist is on leave, the patient waits.'},
pipes={false,'There is a break somewhere, half the house is cut off. There is a plan, but a kettle stood on it.'},lathe={false,'One part is needed, but an exact one. There is also one blank.'},till={false,'The cashier is ill, the queue is not.'},
ledger={false,'Three sheets on the desk, and something is wrong in each. They are due by evening.'},order={false,'Rush hour, everybody talks at once, no time to write.'},truth={false,'Four people say four things, and all have honest eyes.'},field={false,'Everything must be covered before dark without a wasted step.'}}
local cc={tune={false,'That melody is whistled under your window. Almost right.'},quiz={false,'Two from that seating got married. You are invited to the wedding, to seat the guests.'},seek={false,'Your find stands under glass. Your name is smaller than the inventory number.'},
cut={false,'A man with a stick stands under the window. You sewed him up. He brought a fish and the scar, to show.'},dx={false,'A former patient met you in the street and breathed deep and clear for all to see.'},scale={false,'The old lady your powder helped now treats her neighbour, the cat and rheumatism with it.'},
pipes={false,'The tenants of the house you repaired named a tap after you. It does not drip.'},lathe={false,'Your piece was brought back. Not broken: they want another just like it, for the son.'},till={false,'The lady with the lapdog found you to say it was right to the cent, and she counted twice.'},
ledger={false,'The audit looked for a mistake for three days and found none. The auditor was hurt and shook your hand.'},order={false,'The guests still retell that evening. Each time you grow taller in it.'},truth={false,'The one you cleared sent a postcard. "Out walking. Thank you."'},field={false,'People came from the next district to see your work. They stood in silence, then asked to see it again.'}}
Q.add({hand_thanks={t={false,'You are remembered'},x={'{n}','{n}'},o={{{false,'Sit together'},{mood=12,stress=-10,fame=2},{false,'The tea went cold twice.'}},{{false,'Ask to put in a good word'},{trust=4,rec=1},{false,'They put in a word. A long one, on two sheets.'}}}},
hand_claim={t={false,'A complaint'},x={false,'The boss lays a letter on the desk. It is about your work, with details and a blot.'},o={{{false,'Redo it at your own cost'},{cash=-8,energy=-15,trust=3,skl=2},{false,'You redid it. The same person wrote the next complaint about the weather.'}},
{{false,'Explain that such things happen'},{stress=8,fine=10},{false,'The boss agreed that it happens and docked you for it.'}}}}})local function cM(h)for d=#l.log,1,-1 do local X=l.log[d]
if I()>=X.d and h.alive and not b.noEvents and not Q.q[1]and(X.s==3 or am.current)then table.remove(l.log,d);Q.push(X.s==3 and'hand_thanks'or'hand_claim',{n=J(cc[X.k])});break end
end
local v=am.current
if not(l.cur and l.cur.gig)and(not v or l.cur and I()-l.last>13)then l.cur=nil end
if not h.alive or b.noEvents or not v or I()<l.next or Q.q[1]or not l.ready()or(v.weeksWorked or 0)<1 or(h.illness or 0)>1 or b.Trip and b.Trip.away()or l.cur then return end
local d=l.pick(v)if d and Q.push('hand_call',{k=d,n=J(b2[d])})then l.next=I()+28+x(21)end
end
E.reg('hands',{reset=function()l.cur,l.next,l.last,l.n,l.three,l.back,l.log=nil,10,-9,0,0,nil,{}end,week_end=cM,extra=function()return{c=l.cur,n=l.next,l=l.last,k=l.n,t=l.three,g=l.log}end,setExtra=function(g)l.cur,l.next,l.last,l.n,l.three,l.log=g.c,g.n or I()+5,g.l or-9,g.k or 0,g.t or 0,g.g or{};local a=l.cur;if a and not a.stars and a.z~=3 and s[a.k]then local f=a.gig;l.cur={k=a.k,gig=f,day=a.day or I(),z=3};s[a.k].new(l.cur,f and f.lv or 1)end end,
deal_cards=function(aZ)if l.cur and not l.cur.stars then aZ[#aZ+1]={c(false,'Finish: ')..J(s[l.cur.k].name),b.go('hands')}elseif l.ready()then aZ[#aZ+1]={c(false,'Take a hard task at work'),l.take}end end,
screens={hands=a0},})
end
do
local b=E.V
local H,aj,V,ap,R=E.math.fl,E.math.min,E.math.max,E.math.round,E.math.clamp
local c,ae=b.L,b.roll
local B,ar,an,L,Q,ad=b.World,b.Civic,b.Know,b.Hero,b.Scene,b.Social
local j={askDay={},seen={},known={},gift={},ask=nil,line=nil,said=nil,last={}}
b.Talk=j
local x=Q.dice
local function J(O)return c(O[1],O[2])end
local function a1(m)return tostring(m or''):match('^%S+')or''end
local function I()return b.elapsed or 0 end
local a9={winter=function(g)return g.m==12 or g.m<=2 end,summer=function(g)return g.m>=6 and g.m<=8 end,autumn=function(g)return g.m>=9 and g.m<=11 end,spring=function(g)return g.m>=3 and g.m<=5 end,
cold=function(g)return g.heat<=-8 end,hot=function(g)return g.heat>=30 end,evening=function(g)return(b.hour or 8)>=18 end,morning=function(g)return(b.hour or 8)<11 end,job=function(g)return g.job end,idle=function(g)return not g.job end,boss=function(g)return b.Biz and b.Biz.firms and#b.Biz.firms>0 end,mayor=function(g)return b.Politics and b.Politics.mayorCid==g.npc.cid end,
ill=function(g)return(g.p.illness or 0)>0 end,tired=function(g)return g.p.energy<30 end,rich=function(g)return g.p.cash>=800 end,poor=function(g)return g.p.cash<12 end,family=function()return b.Family and b.Family.p end,kids=function()return b.Family and#b.Family.kids>0 end,alone=function()return not(b.Family and b.Family.p)end,
plant=function(g)return g.t.now>0 end,small=function(g)return g.t.class==1 end,large=function(g)return g.t.class>=3 end,crisis=function(g)return g.eco<0.95 end,boom=function(g)return g.eco>1.05 end,old=function(g)return g.npc.age>=50 end,young=function(g)return g.npc.age<32 end,friend=function(g)return g.npc.trust>=55 end,new=function(g)return g.npc.trust<15 end,warm=function(g)return g.npc.trust>=30 end,
jail=function(g)return L.trait(g.p,'record')end,elder=function(g)return L.age(g.p)>=55 end,modern=function()return b.year>=1990 end,past=function()return b.year<1960 end,colleague=function(g)return g.npc.slot<=2 and g.job end,}local bE={{{false,'"{h}? We have heard. In {c} a new face is noticed sooner than a new puddle."'},'new'},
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
{{false,'"Spring. Two shovels and a galosh came out from under the snow."'},'spring'},}local bK={work={{{false,'"{r}: it sounds simple until you try. The first year I spoiled more than I made."'}},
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
}local bF={{false,'You told about a man who repaired a clock and had some time left over.'},{false,'You told how a horse sued the coachman and won the oats.'},
{false,'You played the mayor opening a bridge with nail scissors.'},{false,'You told of a fisherman whose fish grew faster than the neighbours could lie.'},
{false,'You told how a doctor prescribed rest, but rest was taken.'},{false,'You told of a baker who saved on the holes in bagels.'},
{false,'You told how two deaf men agreed on a price and both were pleased.'},{false,'You told of a watchman so quiet that he was carried out together with his chair.'},
{false,'You told how a recruit saluted a samovar. The samovar outranked him.'},{false,'You told of an accountant who counted sheep and found a shortage by morning.'},
{false,'You told of a tailor who made a suit to grow into, and the client grew the other way.'},{false,'You told how a train was a day late and arrived exactly on time.'},
}local bG={{false,'Laughs to tears and asks you to repeat it for the neighbour.'},{false,'Laughs so hard that a lid falls in the kitchen.'},{false,'"I will write it down! Where is the pencil? There, forgot it. Once more."'},{false,'Grunts. From such a person it is an ovation.'},{false,'Laughs a minute later, but with the whole body.'},
}local bL={{false,'Silence. You can hear the neighbours\' soup boiling.'},{false,'"And then?" There was no then. That was the end.'},{false,'"I know it. My grandfather told it. He could not either."'},{false,'Smiles politely with half the face.'},{false,'"That is how my uncle died." Awkward.'},
}local bH={{{false,'"I was born here, behind the bathhouse. Never been farther than two days away, but I have a wide view: I live on a hill."'},
{false,'"I come from {w}. Came for a week, some ten years ago."'},{false,'"There were seven of us. Mother called the names in turn until she hit mine."'},
{false,'"Father wanted me to be a musician. The neighbours had other plans."'}},{{false,'"I kept pigeons when young. All flew away but one. A homebody like me, it seems."'},{false,'"I collect buttons. Do not laugh: I have an admiral\'s."'},
{false,'"On Sundays I go to the river. The fish know me and do not worry."'},{false,'"I sing in the choir. In the back row, at the request of the front."'}},
{{false,'"Once I could have gone overseas. The ticket in my pocket, the case in my hand. And it rained. I still do not know if I was a coward or wise."'},
{false,'"I had a friend who borrowed money and vanished. I do not mind the money. I mind that he thinks I do."'},{false,'"One year we ate nothing but turnips. I respect turnips since then, from a distance."'},
{false,'"I have been in a fire, in a flood and once spoke at a meeting. The meeting was worse."'}},{{false,'"There is someone I still write letters to. I do not send them. My handwriting has improved."'},{false,'"My brother has not spoken to me for nine years. Over a ladder. The ladder rotted long ago."'},
{false,'"I fear one thing: that it has all happened already and I slept through it."'},{false,'"The doctor told me to take care. I do: I do not go to him any more."'}},
{{false,'"I want a garden. A small one, where apples fall and nobody counts them."'},{false,'"I am saving for a house by the water. I have enough for the porch. I will sit on the porch for now."'},
{false,'"If anything happens to me, will you take the cat? He has already asked about you."'},{false,'"I tell you as a friend: I am happy. But quietly, or they will jinx it."'}},
}local cb={0,18,32,46,60}local aF={{{false,'"Honestly: money or peace?"'},{{{false,'Money. Then I will buy peace'},3,{false,'"Peace is not sold. But it is let by the day."'},nil,'56','1'},{{false,'Peace'},4,{false,'"So I thought. Then the roof leaked."'},{stress=-4},'14'},{{false,'And you?'},4,{false,'"Me? Nobody usually asks." And talks till evening.'},nil,'3'}}},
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
}local bI={work={2,3,2,2,1,2},town={2,1,3,1,2,3},life={3,2,3,0,2,2},joke={2,1,2,1,3,2},gossip={1,0,3,0,2,3},complain={3,2,2,2,0,1},advice={2,3,2,2,1,3},praise={2,1,2,0,3,1},}j.LIKE=bI
local ce={{'work',{false,'About work'}},{'town',{false,'About the town'}},{'life',{false,'Ask about their life'}},{'joke',{false,'Tell a joke'}},
{'gossip',{false,'What do people say?'}},{'complain',{false,'Complain'}},{'advice',{false,'Ask for advice'}},{'praise',{false,'Pay a compliment'}}}local b6={{false,'in good spirits'},{false,'as usual'},{false,'weary'},{false,'out of sorts'}}
local function az(e)return e.cid..':'..e.name end
function j.temper(e)return e.tr or 1 end
function j.moodOf(e)local _=ae(e.cid*31+#e.name*7+e.slot,I()+77,10);return _<=3 and 1 or _<=7 and 2 or _<=8 and 3 or 4 end
local function bf(e)local o=B.Cities()[e.cid]
local X=ar.econState and ar.econState(o)return{npc=e,p=b.person,t=o,m=b.current(),heat=b.heat(b.hero),job=b.Jobs and b.Jobs.current,eco=X and X.mult or 1}end
local function bV(o)local K,n=nil,1e9
local g,i=B.xy(o.cells[1])for t,z in ipairs(B.Cities())do
if z~=o and not z.ghost and z.cells[1]then local u,D=B.xy(z.cells[1]);local w=math.abs(u-g)+math.abs(D-i)+ae(t,I()+3,4);if w<n then K,n=z,w end end
end
return K
end
function j.fill(O,e)local r,o=J(O),B.Cities()[e.cid]if r:find('{o}',1,true)then
local z
for M,w in ipairs(ad.townPeople(e.cid))do if w.name~=e.name and(not z or x(2)==1)then z=w end end
j.other=z and z.name
r=r:gsub('{o} {([^{}|]*)|([^{}|]*)}',function(u,D)return'{o} '..(z and z.fem and D or u)end):gsub('{o}',(z and a1(z.name)or c(false,'A neighbour')))
end
if r:find('{w}',1,true)then local z=bV(o);r=r:gsub('{w}',z and B.title(z)or c(false,'Faraway'))end
r=r:gsub('{h}',a1(b.person.name)):gsub('{m}',(ar.mayor(o):gsub('%%',''))):gsub('{r}',L.craftName(e.craftId)):gsub('{p}',o.items and o.items[1]and B.product(o,1)or'')
return Q.say({r,r},{f=e.fem,c=e.cid})end
local function aC(cB,e,cJ)local g,au,be=bf(e),{},{}for M,w in ipairs(cB)do
local O=type(w[1])=='table'and w[1]or w
local a=O~=w and w[2]if not(a and not a9[a](g))and not(O~=w and w[3]and w[3]~=cJ)then
local p=O[1]or O[2]local N=#p*131+(p:byte(8)or 0)*7+(p:byte(-9)or 0)+(p:byte(14)or 0)local aM=false
for M,r in ipairs(j.seen)do if r==N then aM=true;break end end
be[#be+1]={O,N}if not aM then au[#au+1]={O,N};if a or(O~=w and w[3])then au[#au+1]=au[#au]end end
end
end
local y=#au>0 and au or be
if#y==0 then return''end
local f=y[x(#y)]j.seen[#j.seen+1]=f[2]if#j.seen>60 then table.remove(j.seen,1)end
return j.fill(f[1],e)end
j.pick=aC
function j.advice(e)local h,g,o=b.person,bf(e),B.Cities()[e.cid]
local y={}local function ao(cD,cj)y[#y+1]={cD,cj}end
if(h.illness or 0)>0 then ao('«Вы больны. Сначала врач или лекарство, потом геройство. В обратном порядке бывает один раз».','"You are ill. First a doctor or medicine, then heroics. The other order works only once."')end
if(h.stress or 0)>60 then ao('«Нервы у вас натянуты. Баня, прогулка, чай с травами. И ни одного подвига до субботы».','"Your nerves are tight. A bath, a walk, herbal tea. And no feats till Saturday."')end
if h.energy<30 then ao('«Ложитесь спать в десять. Открытие простое, а никто не пользуется».','"Go to bed at ten. A simple discovery, and nobody uses it."')end
if not g.job then ao('«Загляните в "Дела", потом "Работа", и не гордитесь первым местом: с него уходят, а не начинают с него жизнь».','"Look at Affairs, then Jobs, and do not be proud about the first place: people leave it, they do not start life there."')end
if g.m>=9 and b.Items and not b.Items.hasItem(17)and g.heat<12 then ao('«Купите тёплое пальто до морозов. В январе оно стоит столько же, но вы уже кашляете».','"Buy a warm coat before the frosts. In January it costs the same, but you are already coughing."')end
if h.housing=='none'then ao('«Снимите угол. Под звёздами красиво, но звёзды не запирают дверь».','"Rent a room. It is pretty under the stars, but stars do not lock the door."')end
if h.cash>600 and not a9.boss(g)then ao('«Деньги в кармане худеют. Положите в дело: ларёк небольшой, зато свой».','"Money in a pocket grows thin. Put it into business: a stall is small but your own."')end
if g.job and(h.tenure or 0)>=0 and not h.hasRec then ao('«Просите повышение после трёх месяцев и с рекомендацией. Без неё вас слушают вполуха».','"Ask for promotion after three months and with a recommendation. Without it they listen with half an ear."')end
if b.Goods then local f=b.Goods.tip(e.cid);if f then ao(f,f)end end
local p=bV(o)if p then
local ak=ap((ar.meanWeeklyWage(p)or 20)*(ar.econState(p).mult or 1))ao('«В городе '..p.ru..' платят около $'..ak..' в неделю. '..(p.now>0 and'Делают там: '..b.lower(B.product(p,1))..'».'or'Заводов нет, зато тихо».'),'"In '..p.en..' they pay about $'..ak..' a week."')
if ae(e.slot,I(),2)==1 then an.record(p.id,'jobs',c(false,'about $')..ak..c(false,' a week'),e.name,false)end
end
local w=y[(I()+e.slot+#j.seen)%#y+1]j.seen[#j.seen+1]=-I()if#j.seen>60 then table.remove(j.seen,1)end
return c(w[1],w[2])end
function j.open(e)e.tr=e.tr or 1
ad.selectedNpc=e
j.ask,j.said,j.list=nil,nil,nil
j.line=aC(bE,e,e.tr)b.err=nil;b.screen='talk_npc'end
ad.openTalk=j.open
E.mods.social.openTalk=j.open
local function aK(h,cw,cG)h.mood=R((h.mood or 60)+cw,0,100);h.stress=R((h.stress or 0)+cG,0,100)end
local function cs(e,m)local a=an.addContact(e.name,e.role,e.cid,0);a.trust=R((a.trust or 14)-m,0,100)end
function j.say(e,af)
local h=b.person
if h.energy<4 then b.err=c(false,'You are too tired to talk.');return false end
if not b.Week.spend(30)then return false end
h.energy=V(0,h.energy-3)local ax,aw=e.tr,j.moodOf(e)local S=bI[af][ax]
local d=az(e)if j.last[d]==af and S>0 then S=S-1 end
j.last[d]=af
if af=='complain'and aw==4 then S=3 elseif aw==4 and S>1 then S=S-1 elseif aw==1 and S==1 then S=2 end
local as=({[0]=-2,4,7,10})[S]j.said=nil
if af=='joke'then
local U=x(100)<=30+(h.stats[5]or 5)*4+S*9+(b.Goods and b.Goods.bonus('joke')or 0)j.said=aC(bF,e)j.line=aC(U and bG or bL,e)as=U and 6+S*2 or(aw==4 or S==1)and-2 or 1
aK(h,U and 7 or-2,U and-6 or 2)elseif af=='life'then
local m=j.known[d]or 0
if m<5 and e.trust>=cb[m+1]and(S>0 or e.trust>=25)then
local bZ=bH[m+1]j.known[d]=m+1
j.line=j.fill(bZ[(ae(e.cid*7+e.slot,40+m,#bZ))],e)as=9
elseif m>=5 then j.line=c(false,'You know this life almost by heart. It is still pleasant to listen.');as=4
else j.line=aC(a7.life,e);as=m==0 and 1 or 2 end
aK(h,3,-3)elseif af=='advice'then j.line=j.advice(e);aK(h,2,-2)elseif S==0 then j.line=aC(a7[af],e);aK(h,-1,1)else
local bW=af=='gossip'and b.Events and b.Events.news
if bW and x(4)==1 then j.line=c(false,'"Heard? ')..bW..c(false,'"')else j.line=aC(bK[af],e,ax)end
if af=='complain'then aK(h,2,-9)else aK(h,4,-3)end
end
if as<0 then cs(e,-as)else
local M,aL=ad.bond(e,ap(as*(1+(b.Goods and b.Goods.bonus('charm')or 0)/100)))
if not aL then b.err=c(false,'You have already grown closer today: the rest is just a pleasant talk.')end
end
if af=='gossip'and S>0 and j.other and x(8)==1 then
for M,a in ipairs(an.contacts)do if a.name==j.other and a.cid==e.cid then a.trust=V(0,(a.trust or 14)-3);j.said=c(false,'Word reached the person you discussed: ')..a1(a.name)..c(false,' -3 trust.')end end
end
j.other=nil
if x(5)<=2 and j.askDay[d]~=I()then j.askDay[d]=I();j.question(e)end
return as
end
function j.question(e,m)local g,y=bf(e),{}for t,w in ipairs(aF)do
if not w[3]or a9[w[3]](g)then local aM;for M,r in ipairs(j.seen)do aM=aM or r==100000+t end;if not aM then y[#y+1]=t end end
end
if m==nil and#y==0 then return end
local t=m or y[x(#y)]j.seen[#j.seen+1]=100000+t
if#j.seen>60 then table.remove(j.seen,1)end
j.ask=t;j.askText=j.fill(aF[t][1],e)end
j.questions=#aF
function j.answer(e,d)local w=aF[j.ask or 0];local u=w and w[2][d]
if not u then return false end
local h,aS=b.person,u[4]if aS and(aS.cash or 0)<0 and h.cash<-aS.cash then b.err=c(false,'Not enough money.');return false end
return E.tx(function()local m,ax=u[2],tostring(e.tr)if u[5]and u[5]:find(ax,1,true)then m=m+3 end
if u[6]and u[6]:find(ax,1,true)then m=m-4 end
local a=an.addContact(e.name,e.role,e.cid,0)a.trust=R((a.trust or 14)+m,0,100)local cI=aS and Q.fx(h,aS,{n=e.name,f=e.fem,c=e.cid})or''j.said=nil
j.line=j.fill(u[3],e)..' '..c(false,'Trust ')..(m>0 and'+'or'')..m..'. '..cI
j.ask=nil
return true
end)end
local function cq(e)local h=b.person
if h.energy<10 then b.err=c(false,'You need at least 10 energy.');return end
if h.learnDay==b.elapsed then b.err=c(false,'Enough lessons for today.');return end
if not b.Week.spend(60)then return end
h.learnDay=b.elapsed;h.energy=V(0,h.energy-7)local cu=L.gainCraft(h,e.craftId,e.trust>=55 and 3 or 2)local v=b.Jobs and b.Jobs.current
if v and v.craftId==e.craftId then v.weeklyPay=b.Jobs.effectivePay(h,v.basePay,e.craftId)end
ad.bond(e,5)j.said=nil
j.line=L.craftName(e.craftId)..': '..(cu or L.craftLevel(h,e.craftId))..'/100. '..({c(false,'"Remember it with your hands, not your head."'),c(false,'"Again. And again. Now it is almost not a shame."'),c(false,'"Who taught you that? Oh, I did, yesterday."'),c(false,'"Spoiled it? Good. It is educational damage."')})[I()%4+1]
end
local function ct(e)local h=b.person
if h.cash<4 then b.err=c(false,'You need $4.');return end
if not b.Week.spend(60)then return end
h.cash=h.cash-4;h.satiety=R((h.satiety or 50)+32,0,100);h.mood=R((h.mood or 60)+7,0,100)local M,aL=ad.bond(e,13)
local bY=b.Items and b.Items.weeklyRoomRent(B.Cities()[e.cid])if bY then an.record(e.cid,'rent','$'..bY..c(false,'/wk'),e.name,false)end
j.said=nil
j.line=not aL and c(false,'Another lunch. Nice, but friendship does not grow twice a day.')
or({c(false,'You ate the soup in silence and argued about the compote.'),c(false,'You shared lunch and talked about how the town lives.'),c(false,'The cutlets were of different sizes. You got the bigger one.'),c(false,'"You pay? Then a pie as well."')})[I()%3+1]
end
local function cp(e)local h=b.person
if I()-(ad.helpedDay[e.name]or-99)<14 then b.err=c(false,'This friend helped you recently. Wait a couple of weeks.');return end
E.tx(function()ad.helpedDay[e.name]=I();h.hasRec=true
if h.cash<15 then h.cash=h.cash+12 end
b.log(c(false,'Friends'),e.name..c(false,' gave a recommendation.'))j.said=nil;j.line=c(false,'"Anything for a friend. I will put in a word for you." You have a recommendation.')
end)end
function j.give(e,k)local s,h=b.Goods,b.person
local d=az(e)if I()-(j.gift[d]or-99)<7 then b.err=c(false,'One present a week, or it looks like a bribe.');return false end
local S,aD=s.liking(k,e.tr)
return E.tx(function()if not s.take(k)then return false end
j.gift[d]=I()local m=S==0 and-2 or aj(18,ap((5+aD^0.5*2)*(S==2 and 1.4 or 0.8)))local a=an.addContact(e.name,e.role,e.cid,0)a.trust=R((a.trust or 14)+m,0,100)j.list,j.said=nil,nil
j.line=j.fill(S==2 and{false,'"For me? How did you know!" The present goes to the best place, facing the guests.'}or S==1 and{false,'"Thank you, you should not have." The eyes say: you should, but perhaps something else.'}
or{false,'"Oh... thank you." The present goes into a cupboard where others like it live.'},e)..' '..c(false,'Trust ')..(m>0 and'+'or'')..m..'.'if b.Family and b.Family.p and b.Family.p.n==e.name and m>0 then b.Family.p.love=R(b.Family.p.love+H(m/2),0,100)end
return true
end)end
local function a0()local e,h=ad.selectedNpc,b.person
if not e or not h then b.screen='place';return end
e.trust=ad.findTrust(e.cid,e.name);e.tr=e.tr or 1
local aw=j.moodOf(e)b.header(e.name,e.age..c(false,' y · ')..e.role)
b.card(8,68,116,132)b.Face.who(11,75,1.1,e,aw==1 and 1 or aw==4 and 2 or nil)b.bold(134,72,ad.friendTier(e.trust),220,20);b.text(360,75,e.trust..'/100',106,17,true)b.box(134,100,332,12);b.ink(136,102,H(328*R(e.trust,0,100)/100),8)b.text(134,120,e.trait,332,18);b.text(134,145,c(false,'Today ')..J(b6[aw]),332,17)
b.text(134,170,e.place..c(false,' · known of their life: ')..(j.known[az(e)]or 0)..'/5',332,16)local i=210
if j.said then i=b.wrap(j.said,i,448,22,3)+4 end
if j.line then i=b.wrap(j.line,i,448,25,j.said and 4 or 6)+4 end
if j.ask then
i=b.wrap(j.askText,V(i+4,300),448,26,5)+10
for d,u in ipairs(aF[j.ask][2])do b.btn(8,i,464,58,J(u[1]),function()j.answer(e,d)end);i=i+64 end
b.bottom(function()j.ask=nil end);return
end
if j.list then
local y=b.Goods.gifts()
b.bold(16,366,c(false,'What to give?'),448,20)if#y==0 then b.wrap(c(false,'Nothing to give. Sweets, flowers, books and trifles are sold in shops, each town has its own.'),396,448,25)end
for d=1,aj(8,#y)do local n=b.Items.def(y[d]);b.btn(8+(d-1)%2*236,396+H((d-1)/2)*58,228,52,c(n[2],n[3]),function()j.give(e,y[d])end)end
b.bottom(function()j.list=nil end);return
end
i=366
b.text(16,i-2,c(false,'Talk, half an hour:'),448,16)
for d,w in ipairs(ce)do b.btn(8+(d-1)%2*236,i+19+H((d-1)/2)*49,228,44,J(w[2]),function()j.say(e,w[1])end)end
i=i+219
local ai={{c(false,'Learn the trade'),cq},{c(false,'Lunch · $4, 1 h'),ct}}if b.Goods then ai[#ai+1]={c(false,'Give a present...'),function()j.list=true end}end
if e.trust>=55 then ai[#ai+1]={c(false,'Ask for help'),cp}end
local aG=b.Family
if aG and aG.p and aG.p.n==e.name then ai[#ai+1]={c(false,'Family'),b.go('family')}elseif aG and aG.canCourt(e)then ai[#ai+1]={c(false,'Date · 2 h, $4'),function()aG.court(e)end}end
local p=#ai>4 and 152 or 228
local bq=#ai>4 and 3 or 2
for d,u in ipairs(ai)do b.btn(8+(d-1)%bq*(p+4+(bq==2 and 4 or 0)),i+H((d-1)/bq)*49,p,44,u[1],function()u[2](e)end)end
b.bottom(function()b.open('place',3)end)end
local bJ={{{false,'"{h}, I am bad at asking, so quickly: I need ${a}. My daughter has coughed for three weeks and the doctor without money only sympathises. I will repay in two weeks."'},
{false,'Comes at night, crumpling a hat. "Teeth. All at once. ${a} and I am human again. I will pay back in two weeks, not in teeth."'},{false,'"The cow is ill, and she is our breadwinner. The vet wants ${a}, I will settle in two weeks."'}},
{{false,'"The landlord put my case on the stairs. The case does not complain, but I would rather not. I need a ${a} deposit for two weeks."'},
{false,'"The pawnshop holds my tools, and without them I am just a man in an apron. ${a} and I redeem them. Will you vouch?"'}},{{false,'"The roof slid off last night. Literally: it is in the garden. One day off, four hands and ${a} for nails."'},
{false,'"The stove fell apart, the children sleep in coats. There is brick and clay, I need hands and ${a} for the pipe."'}},{{false,'"My mother-in-law is moving. Three carts, and every pot is a memory. I need hands and ${a} for a cart."'},
{false,'"I bought a piano. Cheap, because of the fourth floor. ${a} for straps and the porters, and will you help carry it?"'}},{{false,'"My son has an exam tomorrow and I have a shift. Will you stand in? It costs you ${a}, me a son."'},
{false,'"I am to be a witness at a wedding, and the foreman says: marry on Sunday. Stand in for me? It is ${a} of yours."'}},{},}function j.request(bs,bO)
local y=bJ[bs.tpl or 0]if not y or#y==0 then return bO end
local d=(#bs.name+(ad.lastReqDay or 0))%(#y+1)if d==0 then return bO end
local r=J(y[d]):gsub('{h}',a1(b.person.name)):gsub('{a}',tostring(bs.amt))return Q.say({r,r},{})end
j.pools={HELLO=bE,SAY=bK,BAD=a7,JOKE=bF,LAUGH=bG,SILENCE=bL,LIFE=bH,ASK=aF,REQ=bJ}
local function aV()j.askDay={};j.seen,j.known,j.gift,j.last,j.ask,j.line,j.said,j.list={},{},{},{},nil,nil,nil,nil end
E.reg('talk',{reset=aV,week_end=function()for d,n in pairs(j.gift)do if I()-n>30 then j.gift[d]=nil end end;j.askDay={}end,
extra=function()return{s=j.seen,k=j.known,g=j.gift}end,setExtra=function(g)aV();j.seen,j.known,j.gift=g.s or{},g.k or{},g.g or{}end,screens={talk_npc=a0},})
end
do
local b=E.V
local H,aj,V,ap,R=E.math.fl,E.math.min,E.math.max,E.math.round,E.math.clamp
local c,ae=b.L,b.roll
local B,ar,an,L,Q,A,aI=b.World,b.Civic,b.Know,b.Hero,b.Scene,b.Items,b.Store
local q={w={},sold={},line=nil}
b.Goods=q
local x=Q.dice
local function J(O)return c(O[1],O[2])end
local function I()return b.elapsed or 0 end
local function bp()return b.year*12+b.current()end
local P=A.catalog()local aH=#P+1
local ba={{{false,'Market pies'},0.4,0.5,1,0,1,1,95,{false,'Food +24. Now and then with a surprise'},{k='now',fx={satiety=24,mood=3},risk={9,{health=-5,energy=-10},{false,'The filling was older than you. The stomach objects.'}}}},
{{false,'Smoked fish'},0.7,0.8,2,0,1,1,55,{false,'Food +38, then thirst: energy -3'},{k='now',sea=true,fx={satiety=38,energy=-3,mood=2}}},{{false,'Oranges'},1.0,1.4,4,1870,1,2,45,{false,'Health +2, mood +4. Dear in the north'},{k='now',south=true,g=1,like='136',fx={health=2,mood=4,satiety=8}}},
{{false,'Coffee beans'},0.2,0.3,3,0,1,2,70,{false,'Energy +16, stress +5'},{k='now',g=1,like='2456',fx={energy=16,stress=5}}},{{false,'Herbal tea'},0.1,0.2,2,0,1,1,70,{false,'Stress -9, makes you sleepy: energy -3'},{k='now',g=1,like='14',fx={stress=-9,energy=-3}}},
{{false,'Box of sweets'},0.4,0.8,4,1860,1,2,75,{false,'A present. Or for yourself: mood +7'},{k='now',g=1,like='1356',fx={mood=7,satiety=8},risk={12,{health=-2,stress=4},{false,'A tooth made itself known.'}}}},
{{false,'Pot of honey'},0.9,0.7,4,0,1,1,50,{false,'Health +3, food +10. A good present'},{k='now',g=1,like='1246',fx={health=3,satiety=10}}},{{false,'Bottle of wine'},1.2,1.0,5,0,1,2,65,{false,'Stress -12, mood +8, health -2'},{k='now',g=1,like='1356',fx={stress=-12,mood=8,health=-2,energy=-6}}},
{{false,'Strong bitters'},0.8,0.7,3,0,1,1,70,{false,'Stress -20, health -4. Shame in the morning'},{k='now',g=1,like='25',fx={stress=-20,mood=6,health=-4,energy=-14},risk={18,{cash=-3,fame=0,mood=-8},{false,'In the morning a hat and $3 were missing.'}}}},
{{false,'Tobacco and pipe'},0.2,0.3,3,0,1,1,80,{false,'Stress -10, health -3'},{k='now',g=1,like='26',fx={stress=-10,health=-3}}},{{false,'Sturdy boots'},1.6,3.0,14,0,2,1,70,{false,'Walking 15% easier. They pinch at first'},{k='keep',n=45,start={stress=4,energy=-4},made={11}}},
{{false,'Warm underwear'},0.5,1.2,6,0,2,1,60,{false,'Fewer winter colds. Idle in summer'},{k='keep',n=30,made={8,9,28,29}}},{{false,'Fashionable hat'},0.3,4.0,9,0,2,2,55,{false,'Charm +10%. The wind takes it away'},{k='keep',n=40,g=1,like='56',charm=10,lose={5,{false,'The wind tried on your hat and left in it.'}},made={9}}},
{{false,'Silk scarf'},0.1,0.2,8,0,2,2,45,{false,'Charm +6%, a welcome present'},{k='keep',n=50,g=1,like='1356',charm=6,made={28,9}}},{{false,'Umbrella'},0.6,1.5,4,0,2,1,75,{false,'Stress -1 a week. Likes to stay behind'},{k='keep',n=50,wk={stress=-1},lose={8,{false,'The umbrella stayed in somebody\'s hall. It is happier there.'}}}},
{{false,'White sun hat'},0.1,0.8,3,0,2,1,55,{false,'In the heat energy +4 a week'},{k='keep',n=24,hot=true,wk={energy=4},zone=3}},{{false,'Scent or cologne'},0.2,0.2,7,1860,2,2,60,{false,'Charm +12%, 10 weeks. Not everybody sneezes'},{k='keep',n=10,g=1,like='1356',charm=12}},
{{false,'Shaving set'},0.3,0.4,5,0,2,1,65,{false,'Job interviews +2. Cuts at times'},{k='keep',n=35,job=2,bad={8,{health=-1,mood=-2},{false,'You cut yourself hurrying to look better.'}}}},
{{false,'Guitar'},1.8,8.0,16,0,3,2,45,{false,'Mood +3 a week, good for a musician. The neighbours disagree'},{k='keep',music=true,n=200,wk={mood=3,stress=-2},bad={10,{stress=5},{false,'The neighbours knocked in time. Then out of time.'}},made={24}}},
{{false,'Gramophone'},7.0,20.0,34,1898,3,2,45,{false,'At home: mood +4, records $0.5'},{k='keep',n=250,home=true,wk={mood=4,stress=-2,cash=-0.5}},1965},{{false,'Radio set'},5.0,14.0,30,1926,3,1,55,{false,'At home: mood +3. The news: stress +1'},{k='keep',n=250,home=true,wk={mood=3,stress=1},made={7,2}}},
{{false,'Television'},14.0,60.0,85,1951,3,2,60,{false,'At home: mood +5, energy -3'},{k='keep',n=300,home=true,wk={mood=5,energy=-3}}},{{false,'Sewing machine'},9.0,25.0,38,1870,3,1,50,{false,'At home: $2.5 a week, energy -4'},{k='keep',n=260,home=true,wk={cash=2.5,energy=-4},craft={2,12},made={8,28}}},
{{false,'Chess set'},0.8,1.5,6,0,3,1,55,{false,'Stress -2 a week. Losing hurts'},{k='keep',n=150,g=1,like='246',wk={stress=-2},bad={10,{mood=-3},{false,'Mated in seven moves by the neighbour\'s child.'}},made={24}}},
{{false,'Camera'},1.1,1.6,32,1895,3,2,40,{false,'Photos: mood +2, $1 a week, film'},{k='keep',n=180,wk={mood=2,cash=1},craft={23,5},lose={1,{false,'The camera was stolen. The thief was in the picture, but he had the picture.'}}}},
{{false,'Paraffin stove'},2.0,5.0,8,1893,3,1,65,{false,'At home: $1 a week off food. It may flare'},{k='keep',n=120,home=true,wk={cash=1},bad={3,{health=-7,stress=8},{false,'The stove flared up. The eyebrow will grow back.'}},made={16,15}},1975},
{{false,'Potted fig'},3.0,10.0,4,0,3,1,55,{false,'At home: mood +1. Dries up without you'},{k='keep',n=120,home=true,g=1,like='14',wk={mood=1},lose={2,{false,'The fig shed its leaves. A draught, they say. Or you.'}}}},
{{false,'Cat in a basket'},3.2,9.0,2,0,3,1,40,{false,'Stress -3, mood +3. Eats $0.7 a week'},{k='keep',n=500,g=1,like='14',wk={stress=-3,mood=3,cash=-0.7},bad={9,{energy=-5,mood=1},{false,'At three in the morning the cat remembered something important.'}},lose={1,{false,'The cat left on business and did not say when he would be back.'}}}},
{{false,'Wrist watch'},0.1,0.1,24,1905,3,2,50,{false,'Interviews +3, stress -1. Thieves like them'},{k='keep',n=220,g=1,like='256',job=3,wk={stress=-1},lose={2,{false,'In the crowd somebody asked the time. The watch was gone.'},city=2},made={14}}},
{{false,'Fishing rod'},1.0,3.0,5,0,3,1,65,{false,'By water: food +12 a week, stress -2'},{k='keep',n=70,water=true,wk={satiety=12,stress=-2},bad={12,{mood=-2},{false,'You caught a boot. A left one. So was the last.'}}}},
{{false,'Novel in three volumes'},1.5,2.0,5,0,4,1,70,{false,'Mood +5 for three weeks, too little sleep'},{k='keep',n=3,g=1,like='134',wk={mood=5,stress=-3,energy=-4},made={23}}},{{false,'Book of jokes'},0.3,0.3,3,0,4,1,60,{false,'Jokes work more often: +20%. Stale in 12 weeks'},{k='keep',n=12,g=1,like='35',joke=20,made={23}}},
{{false,'Accounting self-taught'},0.6,0.8,7,0,4,1,55,{false,'Accounting +1 a week, 12 weeks. Energy -3'},{k='keep',n=12,wk={energy=-3},craft={11,1},made={23}}},{{false,'Home doctor'},0.9,1.0,8,0,4,1,55,{false,'Medicine +1, 12 weeks. You find everything in yourself'},{k='keep',n=12,wk={stress=2},craft={12,1},made={23}}},
{{false,'Code of laws'},1.4,1.5,12,0,4,2,45,{false,'Law +1 a week, 14 weeks. Sends you to sleep'},{k='keep',n=14,wk={mood=-1,stress=-1},craft={14,1},made={23}}},{{false,'Cookery book'},0.7,0.9,5,0,4,1,60,{false,'Cooking +1, food +4 a week. Experiments happen'},{k='keep',n=14,g=1,like='135',wk={satiety=4},craft={20,1},bad={10,{health=-2,satiety=-5},{false,'The soup from the new recipe had to be buried.'}}}},
{{false,'Electrician\'s manual'},0.8,1.0,9,1895,4,2,45,{false,'Electrics +1 a week, 12 weeks. Gives shocks'},{k='keep',n=12,craft={17,1},wk={energy=-2},bad={8,{health=-3},{false,'You checked the chapter on voltage in person.'}},made={23}}},
{{false,'Guidebook'},0.3,0.4,3,1850,4,1,65,{false,'Tells about two towns nearby'},{k='now',fx={mood=2},guide=true}},{{false,'Dr Flock\'s mixture'},0.3,0.3,4,0,5,1,70,{false,'Health +8 or -6. The doctor has not tried it'},{k='now',fx={health=8},risk={45,{health=-14,mood=-4},{false,'The mixture turned out to be paint. Good, lasting paint.'}}},1962},
{{false,'Vitamins'},0.1,0.1,6,1936,5,1,70,{false,'Health +1 a week, 6 weeks'},{k='keep',n=6,wk={health=1}}},{{false,'Cod-liver oil'},0.4,0.4,3,1840,5,1,65,{false,'Health +1, mood -2, 5 weeks'},{k='keep',n=5,wk={health=1,mood=-2},sea=true}},
{{false,'Calming drops'},0.1,0.1,5,1860,5,1,70,{false,'Stress -25, energy -12'},{k='now',fx={stress=-25,energy=-12}}},{{false,'Pep powder'},0.1,0.1,6,1890,5,2,45,{false,'Energy +35, then health -5, stress +10'},{k='now',fx={energy=35,health=-5,stress=10}}},
{{false,'Bandages and iodine'},0.3,0.6,4,1865,5,1,80,{false,'Health +5. Stings: mood -1'},{k='now',fx={health=5,mood=-1},made={10}}},{{false,'Work gloves'},0.2,0.3,2,0,6,1,80,{false,'Manual work: stress -2 a week, 12 weeks'},{k='keep',n=12,hands=true,wk={stress=-2,energy=2}}},
{{false,'Pocket torch'},0.4,0.4,6,1900,6,1,60,{false,'Fewer robberies at night'},{k='keep',n=60,safe=true,made={7}}},{{false,'Vacuum flask'},0.8,1.3,7,1907,6,1,60,{false,'In frost energy +5 a week. It breaks'},{k='keep',n=80,cold=true,wk={energy=5},lose={4,{false,'The flask tinkled inside. Those were its last words.'}},made={22,16}}},
{{false,'Bunch of flowers'},0.3,2.0,2,0,7,1,70,{false,'A present. Withers in a week'},{k='gift',n=1,g=1,like='1356',warm=true}},{{false,'Toy'},0.5,1.2,4,0,7,1,60,{false,'Children at home: closeness +6. Others may like it too'},{k='now',g=1,like='15',kids=6,fx={mood=3},made={13,24}}},
{{false,'Porcelain cup'},0.3,0.6,7,0,7,2,45,{false,'A present for friends. Fragile'},{k='gift',n=150,g=1,like='146',lose={2,{false,'The cup broke for good luck. Whose, is not clear.'}},made={17,25,16}}},
{{false,'Silver brooch'},0.1,0.1,30,0,7,2,40,{false,'A dear present. Charm +8%. Thieves notice'},{k='keep',n=400,g=1,like='1356',charm=8,keepPrice=true,lose={2,{false,'The brooch came undone. Or was undone.'},city=2},made={5}}},
{{false,'Lottery ticket'},0.0,0.0,2,1860,7,1,80,{false,'One in seven wins. Usually a neighbour'},{k='now',lottery=true,fx={}}},{{false,'Stamped gingerbread'},0.5,0.6,3,0,7,1,100,{false,'Local pride. Dearer elsewhere'},{k='now',g=1,like='135',here=0,fx={satiety=16,mood=6}}},
{{false,'Clay whistle'},0.2,0.3,2,0,7,1,100,{false,'Local pride. The neighbours hate it'},{k='gift',n=200,g=1,like='35',here=1}},{{false,'Wheel of cheese'},1.5,1.6,5,0,7,1,100,{false,'Local pride. Food +45, and the smell'},{k='now',g=1,like='126',here=2,fx={satiety=45,mood=-1,health=1}}},
{{false,'Lace collar'},0.1,0.2,9,0,7,1,100,{false,'Local pride. Charm +8%'},{k='keep',n=60,g=1,like='1456',charm=8,here=3}},{{false,'Carved box'},0.6,1.0,8,0,7,1,100,{false,'Local pride. Masters like it'},{k='gift',n=300,g=1,like='246',here=4}},
{{false,'Mountain balm'},0.4,0.4,6,0,7,1,100,{false,'Local pride. Health +4, stress -8, tipsy'},{k='now',g=1,like='256',here=5,fx={health=4,stress=-8,energy=-5}}},{{false,'Knitted shawl'},0.5,1.2,10,0,7,1,100,{false,'Local pride. Warm in winter, charm +4%'},{k='keep',n=80,g=1,like='14',charm=4,warmth=true,here=6}},
{{false,'Clasp knife'},0.2,0.2,7,0,7,1,100,{false,'Local pride. Commands respect'},{k='keep',n=200,g=1,like='25',safe=true,here=7}},{{false,'Cloudberry jam'},0.8,0.8,4,0,7,1,100,{false,'Local pride. Mood +8, food +12'},{k='now',g=1,like='13456',here=8,fx={mood=8,satiety=12}}},
{{false,'Crystal ball'},1.1,1.0,12,0,7,1,100,{false,'Local pride. The future is hazy'},{k='keep',n=300,g=1,like='36',here=9,wk={mood=1},bad={6,{stress=4},{false,'Your face appeared in the ball. A tired one.'}}}},
}local s,bb={},{}for M,m in ipairs(ba)do
local k=#P+1
P[k]={k,m[1][1],m[1][2],m[2],m[3],m[4],m[5],m[6]==1 and 1 or m[6]==5 and 7 or 3,nil,m[11]}m[10].dep,m[10].class,m[10].seen=m[6],m[7],m[8]s[k]=m[10];bb[k]=m[9]end
q.G,q.first=s,aH
local b7={1,5,2,2,3,4,6,6,6,3,6,6,6,6,5,5,2}local bC=#ba
ba=nil
local b3={{false,'Food'},{false,'Clothes'},{false,'Home'},{false,'Books'},{false,'Chemist'},{false,'Road'},{false,'Presents'},{false,'Used'}}function q.dep(k)return s[k]and s[k].dep or b7[k]end
local cx=A.note
function A.note(k)return bb[k]and J(bb[k])or cx(k)end
local function bo(o,f)if f.made and o.now>0 then for M,w in ipairs(o.items)do for M,G in ipairs(f.made)do if w==G then return true end end end end
end
local function bx(o)local bR=o.cells[1]
for n=1,6 do local v=B.near and B.near(bR,n)or nil;if v and B.W(v)~=nil then return true,B.W(v)==0 end;if v and B.stream and B.stream(bR,v)then return true end end
end
q.wet=bx
function q.stock(F,n,aa)local o,f=B.Cities()[F],s[n[1]]if not o or o.ghost or b.year<n[7]or(n[10]and b.year>n[10])then return 0 end
if f.here then return F%10==f.here and 4 or 0 end
if bo(o,f)then return 6+F%4 end
if o.class<f.class then return 0 end
local bA=B.Z(o.cells[1])local aq=f.seen-(o.class==1 and 22 or o.class==2 and 6 or 0)if f.south then aq=aq+(bA==3 and 45 or bA==1 and-22 or 0)end
if f.zone and bA~=f.zone then aq=aq-40 end
if f.sea then local p,r=bx(o);aq=aq+(r and 45 or p and 10 or-35)end
if f.warm then local G=aa%12;aq=aq+((G>=4 and G<=9)and 25 or-35)end
if(ae(F*97+n[1]*13,5,100)+ae(F*89+n[1]*7,aa,100))/2>aq then return 0 end
return 1+ae(F+n[1],aa+9,4)+(o.class>=3 and 2 or 0)
end
local bS,cR=A.initTownState,A.unpackTownState
function q.restock(C)local aa=bp()if C.stock[0]==aa then return C end
local aL=bS(C.cid)for M,n in ipairs(P)do
local k=n[1]if s[k]then C.stock[k]=q.stock(C.cid,n,aa)else C.stock[k]=V(C.stock[k]or 0,aL.stock[k]or 0)end
end
C.cash=V(C.cash or 0,aL.cash);C.stock[0]=aa;C.dirty=true
return C
end
function A.initTownState(F)local C=bS(F);C.stock[0]=nil;q.restock(C);C.dirty=false;return C end
E.mods.items_housing.initTownState=A.initTownState
local aD=A.localPrice
function A.localPrice(o,n)local f=s[n[1]]if not f or not o then return aD(o,n)end
local G=1
if f.here then G=o.id and o.id%10==f.here and 0.8 or 1.45
else
G=bo(o,f)and 0.65 or 1+(ae((o.id or 1)*53+n[1],8,31)-16)/100
if o.class==1 and not bo(o,f)then G=G*1.12 end
if f.south then G=G*(B.Z(o.cells[1])==3 and 0.6 or B.Z(o.cells[1])==1 and 1.6 or 1)end
end
if b.Events and b.Events.priceMult then G=G*b.Events.priceMult(o,n[1])end
return V(1,ap(n[6]*G))end
function q.payout(o,k)local n,f=P[k],s[k]local h=A.localPrice(o,n)
if not f then return V(1,H(h*0.55))end
if f.here then return V(1,H(h*0.8))end
local a3=f.n and q.w[k]and R(q.w[k]/f.n,0.2,1)or 1
return V(1,H(h*(f.keepPrice and 0.75 or 0.5)*(f.keepPrice and 1 or a3)))end
function A.sell(F,k)local h,n,o=b.person,P[k],B.Cities()[F]
if not h or not n or not o or o.ghost or not A.hasItem(k)then return false end
local C=aI.swapActiveTown(F)local ak=q.payout(o,k)if(C.cash or 0)<ak then return false,c(false,'Shop out of cash')end
return E.tx(function()if k==1 then h.rations=h.rations-1 elseif k==2 then h.meds=h.meds-1 elseif k==7 then h.tent=false
else q.take(k)end
h.cash=h.cash+ak;C.cash=C.cash-ak;C.stock[k]=(C.stock[k]or 0)+1;C.dirty=true
return true
end)end
local cg=A.buy
function A.buy(F,k,bM)local U,aA=cg(F,k,bM)local f=s[k]if U and f and not bM and f.n and(A.bag[k]or 0)==1 then
q.w[k]=f.n
if f.start then Q.fx(b.person,f.start,{})end
end
return U,aA
end
function q.take(k)local m=A.bag[k]or 0
if m<=0 then return false end
A.bag[k]=m>1 and m-1 or nil
q.w[k]=m>1 and s[k]and s[k].n or nil
return true
end
function q.use(k)
local h,f,n=b.person,s[k],P[k]if not f or f.k~='now'or(A.bag[k]or 0)<=0 then return false end
if f.fx.satiety and h.satiety>=96 and not f.fx.mood then b.err=c(false,'You are full.');return false end
return E.tx(function()q.take(k)local o=''if f.lottery then
local _=x(1000)local by=_<=2 and 250 or _<=12 and 40 or _<=50 and 10 or _<=143 and 3 or 0
o=by>0 and Q.fx(h,{cash=by,mood=by>=10 and 12 or 5},{})..c(false,' The number matched!')or Q.fx(h,{mood=-1},{})..' '..({c(false,'No luck. But the paper is good.'),c(false,'One digit short. As for everybody.'),c(false,'The ticket next to yours won.')})[x(3)]
else
o=Q.fx(h,f.fx,{})if f.risk and x(100)<=f.risk[1]then o=o..' '..Q.fx(h,f.risk[2],{})..' '..J(f.risk[3])end
if f.kids and b.Family then local m=0;for M,d in ipairs(b.Family.atHome())do d.bond=R(d.bond+f.kids,0,100);m=m+1 end;if m>0 then o=o..c(false,' The children are delighted.')end end
if f.guide then
local y,g,i={},B.xy(b.hero)for t,a in ipairs(B.Cities())do if not a.ghost and a.cells[1]and a.cells[1]~=b.hero and not an.visited[t]then local u,D=B.xy(a.cells[1]);y[#y+1]={math.abs(u-g)+math.abs(D-i),t}end end
table.sort(y,function(u,D)return u[1]==D[1]and u[2]<D[2]or u[1]<D[1]end)
for d=1,aj(2,#y)do
local a=B.Cities()[y[d][2]]an.record(y[d][2],'jobs',c(false,'about $')..ap((ar.meanWeeklyWage(a)or 20)*(ar.econState(a).mult or 1))..c(false,' a week'),c(false,'guidebook'),false)an.record(y[d][2],'rent','$'..A.weeklyRoomRent(a)..c(false,'/wk'),c(false,'guidebook'),false)
o=o..(d==1 and c(false,' Noted: ')or', ')..B.title(a)end
if#y>0 then o=o..'.'end
end
end
q.line=c(n[2],n[3])..'. '..o
b.err=q.line
return true
end)end
local function cO(k,aU)if(A.bag[k]or 0)>0 then return'bag'end
if s[k].home and aU and(aU[k]or 0)>0 then return'home'end
end
local function cr()local a,h=B.S(b.hero),b.person
if not a or h.housing=='none'or h.homeCid~=a then return nil end
local C=aI.activeTownId==a and aI.activeTownData or aI.swapActiveTown(a)return C and C.locker
end
function q.bonus(aT)local m=0
for k,w in pairs(A.bag)do if w>0 and s[k]then m=m+(s[k][aT]or 0)end end
return aj(m,30)end
function q.has(aT)for k,w in pairs(A.bag)do if w>0 and s[k]and s[k][aT]then return true end end return false end
function q.liking(k,ax)local f=s[k]return f.like and f.like:find(tostring(ax),1,true)and 2 or(k+ax)%5==0 and 0 or 1,P[k][6]
end
function q.gifts()local y={};for k,w in pairs(A.bag)do if w>0 and s[k]and s[k].g then y[#y+1]=k end end;table.sort(y,function(u,D)return P[u][6]==P[D][6]and u<D or P[u][6]>P[D][6]end);return y end
function q.tip(F)local o=B.Cities()[F]
for M,n in ipairs(P)do
local f=s[n[1]]if f and f.here==F%10 then return c(false,'"Take our own: '..b.lower(n[3])..'. Elsewhere it goes for nearly twice as much."')end
end
end
local cP={}function q.week(h,bT)local aU,al,aP=cr(),{mood=0,stress=0,health=0,energy=0,cash=0,satiety=0},{}local o=B.city(b.hero)local bQ,G=b.heat(b.hero),b.current()local v=b.Jobs and b.Jobs.current
for k=aH,#P do
local f=s[k]
local W=f.k~='now'and cO(k,aU)if W then
local cy=not(f.hot and bQ<24)and not(f.cold and bQ>0)and not(f.hands and not(v and(v.load or 1)>=2))and not(f.water and not(o and bx(o)))and not(f.home and not aU)if cy then
for d,O in pairs(f.wk or{})do al[d]=al[d]+O end
if f.craft and(f.craft[2]<=2 or I()%(f.craft[2]*7)<7)then aP[#aP+1]=f.craft[1]end
if f.bad and x(100)<=f.bad[1]then Q.fx(h,f.bad[2],{});b.log(c(false,'Things'),J(f.bad[3]))end
end
if W=='bag'then
local co=f.lose and x(100)<=f.lose[1]and not(f.lose.city and(not o or o.class<f.lose.city))and not(b.jailed and b.jailed())
if co then q.take(k);b.log(c(false,'Things'),J(f.lose[2]));if bT then bT.note=J(f.lose[2])end
else
q.w[k]=(q.w[k]or f.n or 50)-1
if q.w[k]<=0 then
q.take(k)b.log(c(false,'Things'),c(P[k][2],P[k][3])..(f.dep==4 and c(false,': read and given to the neighbours.')or k and f.warm and c(false,': withered.')or f.dep==5 and c(false,': used up.')or c(false,': has served its time.')))
end
end
end
end
end
h.mood=R((h.mood or 60)+R(al.mood,-5,7),0,100);h.stress=R((h.stress or 0)+R(al.stress,-7,5),0,100)if al.health>0 then L.heal(h,aj(2,al.health))end
h.energy=R(h.energy+R(al.energy,-8,8),0,100);h.satiety=R((h.satiety or 50)+R(al.satiety,0,14),0,100)
local a=al.cash+(q.cents or 0)local b0=a>=0 and H(a)or-H(-a)q.cents=a-b0;h.cash=V(0,h.cash+b0)for d=1,aj(2,#aP)do if L.craftLevel(h,aP[d])<45 then L.gainCraft(h,aP[d],1)end end
local aa=bp()for d in pairs(q.sold)do if tonumber(d:match('^%d+:(%d+)'))~=aa then q.sold[d]=nil end end
end
local bv,cC=L.stepEnergy,L.illnessRisk
function L.stepEnergy(h,a)local X=bv(h,a);if(A.bag[aH+10]or 0)>0 then X=math.ceil(X*0.85)end;return X end
function L.illnessRisk(h,aT)local _,cN=cC(h,aT)local G=b.current()if(G==12 or G<=2)and((A.bag[aH+11]or 0)>0 or q.has('warmth'))then _=V(1,_-2)end
return _,cN
end
function q.used(F)local y,o,aa={},B.Cities()[F],bp()if not o or o.ghost then return y end
for d=1,o.class+1 do
local k=aH-1+ae(F*41+d*17,aa+3,bC)for M=1,bC do local f,n=s[k],P[k];if f.k=='keep'and f.n>=30 and not f.here and n[6]>=5 and b.year>=n[7]and not(n[10]and b.year>n[10]+25)then break end;k=k>=#P and aH or k+1 end
local az=F..':'..aa..':'..k
if not q.sold[az]then q.sold[az]=nil;local bj;for M,z in ipairs(y)do bj=bj or z.id==k end;if not bj then y[#y+1]={id=k,key=az,pr=V(1,ap(P[k][6]*(0.3+ae(k+F,aa,20)/100))),dud=ae(k*3+F,aa+1,100)<=22}end end
end
return y
end
function q.buyUsed(F,Y)local h,n,f=b.person,P[Y.id],s[Y.id]if h.cash<Y.pr then return false,c(false,'Not enough money')end
if(A.bag[Y.id]or 0)>0 then return false,c(false,'You already have one.')end
if not f.home and(L.curWeight(h)+n[4]>L.maxWeight(h)or L.curVolume(h)+n[5]>L.maxVolume(h))then return false,c(false,'Does not fit in your bag.')end
return E.tx(function()h.cash=h.cash-Y.pr;q.sold[Y.key]=1
if f.home then local C=aI.swapActiveTown(F);C.locker[Y.id]=(C.locker[Y.id]or 0)+(Y.dud and 0 or 1);C.dirty=true
elseif not Y.dud then A.bag[Y.id]=1;q.w[Y.id]=V(4,H(f.n/2))end
b.err=Y.dud and c(false,'At home it fell into parts, some of them spare. The seller is gone.')or f.home and c(false,'Bought and put in storage (Housing).')or c(false,'Lucky: it will serve a while.')
return true
end)end
local function cF()local F,o,h=B.S(b.hero),B.city(b.hero),b.person
if not F or not o then b.screen='place';return end
local C=q.restock(aI.swapActiveTown(F))b.header(c(false,'Shops'),c(false,'Bag ')..L.curWeight(h)..'/'..L.maxWeight(h)..c(false,' kg, ')..L.curVolume(h)..'/'..L.maxVolume(h)..c(false,' L · till $')..(C.cash or 0))
local at={{},{},{},{},{},{},{},{}}for M,n in ipairs(P)do
if b.year>=n[7]and((C.stock[n[1]]or 0)>0 or A.hasItem(n[1]))then local y=at[q.dep(n[1])];y[#y+1]=n end
end
local cE=q.used(F)at[8]=cE
q.d=q.d or 1
for d=1,8 do
local g,i=8+(d-1)%4*117,68+H((d-1)/4)*45
b.btn(g,i,113,41,J(b3[d])..' '..#at[d],function()q.d=d;b.page=1 end)if d==q.d then b.ink(g+5,i+35,103,4)end
end
local a4=at[q.d]if#a4==0 then
b.wrap(o.ghost and c(false,'Empty shelves: nothing gets delivered here.')or c(false,'Nothing here this month. New goods come on the first, and another town has other shelves.'),190,444,26)
end
local u,D=b.pager(634,#a4,5)for d=u,D do
local i=162+(d-u)*93
b.card(8,i,464,88)if q.d==8 then
local Y=a4[d];local n=P[Y.id]b.bold(16,i+5,c(n[2],n[3]),300,19);b.text(318,i+7,c(false,'new $')..A.localPrice(o,n),146,16,true)b.text(16,i+28,A.note(Y.id),446,16)
b.text(16,i+58,c(false,'used, no promises'),320,16)b.btn(344,i+46,126,40,c(false,'Buy $')..Y.pr,function()local U,G=q.buyUsed(F,Y);if not U then b.err=G end end)else
local n=a4[d];local k=n[1]local br,a5,a2,f=A.localPrice(o,n),C.stock[k]or 0,A.hasItem(k),s[k]
local cH=f and(br<=n[6]*0.8 and c(false,' · cheap')or br>=n[6]*1.25 and c(false,' · dear'))or''b.bold(16,i+5,c(n[2],n[3]),270,19)b.text(288,i+7,n[4]..c(false,' kg · ')..n[5]..c(false,' L')..cH,178,16,true)b.text(16,i+28,A.note(k),446,16)
local a3=a2 and f and f.n and q.w[k]b.text(16,i+58,(a5>0 and a5..c(false,' left')or'')..(a3 and c(false,' wk ')..a3 or a2 and c(false,' owned')or''),120,16)local bX=f and f.k=='now'if a2 and bX then b.btn(138,i+46,100,40,c(false,'Use'),function()q.use(k)end)
elseif a5>0 and not n[9]and not bX then
b.btn(138,i+46,100,40,c(false,'Store it'),function()local U,aA=A.buy(F,k,true);b.err=U and c(false,'Bought and put in storage (Housing).')or aA
end)end
if a2 and not n[9]then b.btn(241,i+46,114,40,c(false,'Sell $')..q.payout(o,k),function()local U,aA=A.sell(F,k);b.err=not U and(aA or c(false,'Not bought here.'))or nil end)end
if a5>0 then b.btn(358,i+46,112,40,c(false,'Buy $')..br,function()local U,aA=A.buy(F,k,false);b.err=not U and aA or nil end)end
end
end
b.bottom(b.go('place'))end
local function aV()q.w,q.sold,q.cents,q.d,q.line={},{},0,1,nil end
E.reg('goods',{reset=aV,week_end=q.week,extra=function()local r={};for d in pairs(q.sold)do r[#r+1]=d end;return{w=q.w,s=r,c=ap((q.cents or 0)*100)}end,setExtra=function(g)aV();q.w=g.w or{};for M,d in ipairs(g.s or{})do q.sold[d]=1 end;q.cents=(g.c or 0)/100 end,
screens={shop=cF},})
end
