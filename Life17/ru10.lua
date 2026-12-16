local K=L17
do
local a=K.V
local S,ai,Y,U,W,a2=K.math.fl,K.math.min,K.math.max,K.math.round,K.math.clamp,K.math.abs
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
local function aj(am,dD)local b,h,E=n.cur,a.person,ao.current
b.stars,b.text=am,dD
a.Odds.xp(2+am*3)if b.gig then b.gain=a.Gigs.done(b,am);return end
local bm=a.Runs and a.Runs.cur
if bm and bm.at and bm.todo then bm.todo,bm.stars=nil,am end
if#n.log<4 and(am==3 and C(2)==1 or am==0 and C(3)==1)then n.log[#n.log+1]={k=b.k,s=am,d=J()+15+C(40)}end
local o=''n.n=n.n+1;if am==3 then n.three=n.three+1 end
if E then
local av=am>0 and Y(1,U(E.weeklyPay*({0.04,0.09,0.16})[am]))or 0
if av>0 then h.cash=h.cash+av;o=d('ş ')..a.dollars(av)..'. 'end
local aA=({1,1,2,4})[am+1];V.gainCraft(h,E.craftId or 3,aA);o=o..V.craftName(E.craftId or 3)..' +'..aA..'. 'if am==0 then h.stress=ai(100,(h.stress or 0)+8);o=o..d('ø +8. ')end
if am==3 then
h.mood=ai(100,(h.mood or 60)+8)if a.Politics then a.Politics.addFame(E.cid,2)end
o=o..d('úAuÔ]F')if n.three%5==0 then h.hasRec=true;o=o..d('ßå=U^A q~f[ùöF')end
end
end
b.gain=o
a.log(d('Ğ '),L(A[b.k].name)..': '..({d('ÜÉW'),d('Á'),d(''),d('ÿ')})[am+1]..'.')end
local function dH(g,e,T,ak)for c=-T,T,2 do local w=S(ak(c));if w>0 then a.ink(g-w,e+c,w*2+1,2)end end end
local function at(c9)return function()K.tx(function()c9(n.cur);return true end)end end
n.finish,n.act=aj,at
local cY={{{''},{''},{'  ù'}},{{'36,6','98.6'},{'37,5','99.5'},{'39,4','103'}},{{''},{'Ì=TCI@'},{'Ì=TO Wä~'}},
{{' '},{''},{'ÛW äyX'}},{{''},{''},{' Á'}},{{'Ròğ'},{'&AãI'},{' '}},
}local a9={{{'À'},1,2,1,1,2,1},{{'õyUZÁÈ'},2,3,1,2,1,1},{{'Ğ'},1,3,1,2,3,1},{{'Ğù'},1,2,2,2,1,1},{{'ú'},1,2,3,1,1,2},{{'Ğœ'},3,1,1,3,1,3},{{'Ğ¯ '},1,1,3,3,1,3},{{'Ğ‘=TCNù'},3,1,1,1,1,1},{{'ÀëGyU'},1,1,1,1,1,1},{{'Ğ‘'},2,2,1,2,2,1},
}n.ILL=a9
A.dx={name={'À&Ád=TS'}}function A.dx.new(b,ad)b.ill,b.seen,b.max,b.who=C(#a9),{},ad==1 and 4 or 3,C(900)local N,ar={b.ill},{[b.ill]=true}while#N<5 do local c=C(#a9);if not ar[c]then ar[c]=true;N[#N+1]=c end end
table.sort(N);b.o=N
end
local function c1(b)local e=72
for P,v in ipairs(b.o)do
local o=''for c=1,6 do local j=a9[v][c+1];if j>1 then o=o..(o~=''and', 'or'')..L(cY[c][j])end end
a.bold(16,e,L(a9[v][1]),448,20)e=a.wrap(o==''and d('ÁPØ=TAîï')or o,e+26,444,21,3)+12
end
a.btn(8,622,464,60,d('ı '),at(function()b.book=nil end))end
local cj={{''},{''},{''},{''},{''},{'ù'}}A.scale={name={'Ğ›MR]O qù'}}
function A.scale.new(b,ad)b.w=ad==1 and{1,3,9}or{1,3,9,27}b.need,b.drug,b.i,b.l,b.r,b.miss={},{},1,{},{},0
for c=1,3 do b.need[c]=1+C(ad==1 and 12 or 39);b.drug[c]=(C(2)+(c-1)*2-1)%#cj+1 end
for c=1,#b.w do b.l[c],b.r[c]=false,false end
end
n.DRUG=cj
A.pipes={name={'÷'}}local bn,bo={0,1,0,-1},{-1,0,1,0}local function b4(r,j)for P=1,j do r=((r<<1)&15)|(r>>3)end;return r end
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
function A.pipes.draw(b,e)local aL=A.pipes.lit(b)local o=S(ai(420/b.w,440/b.h));local cd=S(240-o*b.w/2)a.text(16,e,d('s]EGw')..b.n..d('zjRNiWoeA ')..b.need,448,18);e=e+32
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
local P,Z=A.pipes.lit(b)if Z then aj(b.n<=b.need+3 and 3 or b.n<=b.need*2+4 and 2 or 1,d('sW! Ğ“Ò-GAtZÎJLCMXJCuÌCf.'))end
end),'piece')end
end
A.lathe={name={'Ğ¢+KQ='}}local c_={{{'Ğ¨'},{'Ğ '},{'Ğ¨'}},{{'Ğ‘=îUù'},{'øù'},{'Ğ›'}},{{'ú ù'},{'Ğ§ ù'},{'Ğ¨Ñ„'}},{{'Ğ¢'},{'Ğ '},{'Ğ¨'}}}
local cX={1,2,3,4,3,3,3,[19]=3,[21]=4}function A.lathe.new(b,ad)b.over,b.size,b.n,b.max,b.a=26+C(22),40+C(50),0,9-ad,aK()end
function A.lathe.draw(b,e)local E=ao.current;local p=c_[cX[E and E.craftId or 3]or 3]a.bold(16,e,d('ø ')..b.size..d(' ,  ')..b.size+b.over,448,22)
a.text(16,e+30,d('ÀEÓÚPØWrw')..b.max-b.n,448,18);e=e+66
local N,w=a.oy,40+b.over*1.7
a.ink(20,e+20,34,170);a.cut(26,e+30,8,150);a.ink(54,e+78,14,54)a.box(68,e+105-w,300,w*2);a.box(69,e+106-w,298,w*2-2)for c=0,7 do a.line(80+c*36,e+105-w,72+c*36,e+105+w)end
for c=0,18 do a.ink(68+c*16,e+64,9,2);a.ink(68+c*16,e+145,9,2)end
a.g:polyline({368,e+105-S(w)+N,386,e+85-S(w)+N,440,e+85-S(w)+N,440,e+105-S(w)+N,368,e+105-S(w)+N})a.text(372,e+52,d(''),60,16)e=e+226
if b.msg then a.text(16,e,b.msg,448,19,true)end
e=e+34
local b3=({3,2,1})[b.a]local aP={{9,3+b3},{4,b3-1>0 and b3-1 or 1},{1,0}}for c=1,3 do
local g=8+(c-1)*156
a.btn(g,e,152,92,'',at(function()local s,D=aP[c][1],aP[c][2];local cy=Y(1,s-D+C(D*2+1)-1)b.over=b.over-cy;b.n=b.n+1;b.msg=d('÷ ')..cy..d(' ')
if b.over<0 then
if b.over==-1 then aj(1,d('ßjJQ GÍFşQ=AJ,îC Jù.'))else aj(0,d('ÃEJFşQ=OçJ^CfòèN.'))end
elseif b.over==0 then aj(3,d('Ğ NA×NFĞœRNèWjNÕ,CPÈLOó ÇÕC*Õ.'))elseif b.n>=b.max then aj(b.over<=2 and 2 or b.over<=6 and 1 or 0,d('Ğ˜RÇfCFúØWr JUjJQEw')..b.over..'.')end
end))a.text(g+4,e+12,L(p[c]),144,16,true);a.bold(g+4,e+50,aP[c][2]==0 and'1'or Y(1,aP[c][1]-aP[c][2])..'-'..aP[c][1]+aP[c][2],144,22,true)end
a.btn(8,e+106,464,58,d('÷[Hò H'),at(function()aj(b.over<=1 and 3 or b.over<=3 and 2 or b.over<=8 and 1 or 0,d('÷[JFĞ›UjJQEw')..b.over..'.')end))
end
local bz={1,5,10,25,50,100,200}local ce={{'şÛCñ~'},{'Ğœ=àCp~'},{'Ğœ'},{'÷*&,Cà*Qğ'},{'Ğ£ù'}}
A.till={name={'úNhiò'}}local function c8(j)local c=0;for v=#bz,1,-1 do c=c+j//bz[v];j=j%bz[v]end;return c end
local function dk(j)return'$'..j//100 ..'.'..(j%100<10 and'0'or'')..j%100 end
function A.till.new(b,ad)b.i,b.q,b.put,b.bad,b.more=1,{},{},0,0;for c=1,3 do local aW=ad==1 and C(38)*5 or C(380);b.q[c]={aW,aW<=100 and(C(2)==1 and 100 or 200)or aW<=200 and 200 or 500,C(#ce)}end end
n.BUYER=ce
function n.change(b,ae,j)local u=b.q[b.i];local aT=u[2]-u[1]if ae~=aT then b.bad=b.bad+1;b.note=d('ÀEOÕÊ=:PM,^ÚdW ')..dk(aT)..'.'else b.more=b.more+j-c8(aT);b.note=d('ÀEOÕÊ=t]f.')end
b.put={};b.i=b.i+1
if b.i>3 then b.i=3;aj(b.bad==0 and(b.more<=1 and 3 or 2)or b.bad==1 and 1 or 0,b.bad==0 and d('úNh×ØYF÷MKäOWUYr.')or d('÷à*JAïRVE~,ğjíT.'))end
end
local cU={{'Ğ‘ÿ'},{'ı'},{'Ğ‘'},{'Ğ£'},{'Ğ“'},{'ı'},{'À'},{'Ğ§'},{'ı'}}local bF={{'Ğ¢'},{'À'},{'Àù'},{'şÑ'},{'÷'},{'À'},{'Ğ‘'},{'÷Á'},{'ıù'}}
A.order={name={'õÁOOÕ'}}function A.order.new(b,ad)b.s,b.put={},{};local ar={};while#b.s<3+ad do local c=C(9);if not ar[c]then ar[c]=true;b.s[#b.s+1]=c end end end
function A.order.draw(b,e)local E=ao.current;local G=not b.gig and E and E.craftId==23 and bF or cU
if not b.go then
e=a.wrap(G==bF and d('ÀÁMO@YrF÷yZÕÈ *:')or d('úÑ„ùÉJ^PTKU:'),e,444,26)+12
for c,v in ipairs(b.s)do a.bold(60,e+(c-1)*46,c..'. '..L(G[v]),380,26)end
a.btn(8,600,464,70,d('Ğ—<|>'):gsub('<(.-)|(.-)>',a.person.sex==2 and'%2'or'%1')..'',at(function()b.go=1 end));return
end
a.text(16,e,d('Ğ§GdWOîïE ')..#b.put+1 ..'?',448,21);e=e+36
for c=1,#b.s do a.box(8+(c-1)*77,e,72,40);if b.put[c]then a.text(10+(c-1)*77,e+12,L(G[b.put[c]]),68,14,true)end end
e=e+60
for v=1,9 do a.btn(8+(v-1)%3*156,e+S((v-1)/3)*92,152,84,L(G[v]),at(function()b.put[#b.put+1]=v
if#b.put==#b.s then
local Z=0;for c=1,#b.s do if b.s[c]==b.put[c]then Z=Z+1 end end
local bV=#b.s-Z
aj(bV==0 and 3 or bV<=2 and 1 or 0,bV==0 and d('÷W]ACW]FıG-Gp qHCGWpYMŞiÚ]=Rô.')or G==bF and d('÷@PMXYr×Z+~R@FÃ qVGáGLÕR].')or d('ĞœÕèÜJ È=FúCÑŠLOEPÑŠÜU.'))
end
end))end
end
local bG={{'À'},{'÷'},{'Ğ¨Ñ„Á'},{'Ğ¨'}}A.truth={name={'sMXU'}}local function b8(b,aB)local j=0;for c=1,4 do local o=b.s[c];local M;if o[1]==1 then M=aB==o[2]elseif o[1]==2 then M=aB~=o[2]else M=aB==o[2]or aB==o[3]end;if M then j=j+1 end end;return j end
n.truths=b8
function A.truth.new(b,ad)for P=1,400 do
b.s={}for c=1,4 do local p=C(ad==1 and 2 or 3);local s=C(4);local D=s%4+1;if p==2 and C(2)==1 then s=c end;b.s[c]={p,s,D}end
b.n=C(2)==1 and 1 or ad==1 and 3 or C(3)local aJ,aB=0,0
for f=1,4 do if b8(b,f)==b.n then aJ=aJ+1;aB=f end end
if aJ==1 then b.who=aB;break end
end
if not b.who then b.s={{1,2,3},{2,2,3},{2,3,4},{1,1,2}};b.n=2;b.who=1;for f=1,4 do if b8(b,f)==2 then b.who=f end end end
b.lives=2;b.loot=C(4)end
local cT={{''},{' '},{'ERBQ'},{'åHiI'}}
function A.truth.draw(b,e)e=a.wrap(d('ÀEBhQw')..L(cT[b.loot])..d('FÀICMXJw')..b.n..d('  4.'),e,444,26,3)+14
for c=1,4 do
local o=b.s[c]a.card(8,e,464,92,at(function()if c==b.who then aj(b.lives==2 and 3 or 2,d('õÁñWrFõT@AÚÎLCEVÒÉdJ×Í.'))
else b.lives=b.lives-1;if b.lives==0 then aj(0,d('øôTËPÒe^[VAT@èÁA ùQ.'))else a.err=d('øCÓoeFúØePŞQ.')end end
end))a.bold(20,e+12,L(bG[c]),430,20)local s,D=L(bG[o[2]]),L(bG[o[3]])a.text(20,e+48,o[1]==1 and d('ûõ: ')..a.lower(s)..d('Â»')or o[1]==2 and(o[2]==c and d('ûĞ­  ü')or d('ûĞ¢TÆAT@w')..a.lower(s)..d('Â»'))or d('ûĞ˜ ')..a.lower(s)..d(',  ')..a.lower(D)..d('Â»'),440,19)
e=e+100
end
a.text(16,e+4,d('ßo^ GSVGAT@.'),448,18,true)end
A.field={name={'úUİÓÚ'}}function A.field.new(b,ad)local w,y=5,ad==1 and 4 or 5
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
if c4+c5~=1 then a.err=d('Ğ¢=~^ñhööæQÕ.');return end
b.p[#b.p+1]=v
if#b.p==b.all then aj(b.back<=1 and 3 or b.back<=8 and 2 or 1,c7 and d('sZyo ETVMèÁTFĞ“IàèJİNÙLPÚ&J.')or d('ı@*PÌÁ,LDPTñÈK@.'))end
end
A.seek={name={'À'}}function A.seek.new(b,ad)b.w=5+(ad>1 and 1 or 0);b.x,b.y,b.t,b.left,b.n=C(b.w),C(b.w),{},6-S(ad/3),0 end
function n.dig(b,s,D)local q=a2(s-b.x)+a2(D-b.y);b.t[s*10+D]=q;b.n=b.n+1;b.left=b.left-1
if q==0 then aj(b.n<=3 and 3 or b.left>=1 and 2 or 1,d('õPTFĞ›óWLjåWVMğ[.'))elseif b.left<=0 then aj(0,d('õNFĞ˜MH^ÚdW *VÒÉP[J.'))end
end
function n.gig(c,f)if n.cur and not n.cur.stars then a.err=d('÷+åYp~o^åG.');a.screen='hands';return false end
local b={k=c,gig=f,day=J(),z=3}n.cur=b;A[c].new(b,f.lv or 1);a.screen='hands'return true
end
function n.start(c)
local E=ao.current
c=c or n.pick(E)if not c or n.cur and not n.cur.stars then return false end
local b={k=c,z=3}n.cur=b;A[c].new(b,aK());n.last=J();n.next=J()+14+C(14)a.screen='hands'return true
end
function n.ready()local E=ao.current;return E and n.kind(E)and B.S(a.hero)==E.cid and J()-n.last>=7 end
function n.take()if n.cur and not n.cur.stars then a.screen='hands';return true end
if not n.ready()then a.err=d('Ğ¢ÇTKWKö×ADhöF÷höÿZëKÜw')..Y(1,7-(J()-n.last))..'.';return false end
if a.person.energy<20 then a.err=d('Ğ ÈÆCöe:DT 20dER.');return false end
return K.tx(function()a.person.energy=a.person.energy-8;return n.start()end)end
local function a5()local b=n.cur
if not b then a.screen=B.S(a.hero)and'place'or'map';return end
local f=A[b.k]a.header(L(f.name),b.gig and a.Gigs.title(b)or ao.current and ao.current.posTitle or nil)if b.stars then
a.Pen.seal(b.stars,b.quit and d('ìŞRJ')or nil)local e=a.wrap(b.text,330,444,28,5)+12
a.wrap(b.gain,e,444,24,4)a.btn(8,560,464,70,d('ş'),function()local cB=b.gig;n.cur=nil;if cB then a.Gigs.leave(cB)elseif a.Runs and a.Runs.cur and a.Runs.cur.at then a.screen='run'elseif n.back=='week'then n.back=nil;X.close()else a.screen='jobs'end end)
return
end
if not b.seenHow then
a.Rules.page(b.k,78)a.btn(8,548,464,70,b.was and d('ÀEÚÙ')or d('ø'),at(function()b.seenHow,b.was=1,1 end))if b.gig and not b.gig.dark and not b.gig.hard and not b.was then a.btn(8,624,464,54,d('÷ÒYHòğVLÖ'),at(function()aj(1,d('÷ÒYJddyM,îCÒYJF÷+ON[Q.'))end))end
return
end
if b.book then return c1(b)end
f.draw(b,72)if n.cur==b and not b.stars then a.Rules.mark(b.k,(f.at or{438,64})[1],(f.at or{438,64})[2],at(function()b.seenHow=nil end))end
end
n.drawing=a5
X.add({hand_call={t={'Ğ¢ÇTKW'},x={'{n}','{n}'},
o={{{'õHeCÅ'},function(P,s)n.start(s.k);n.back='week';return d('ìpàJ ÇM@.')end,{'',''}},{{'Ğ£RÙKÇS'},{stress=-3},{'şÇSCIôeFĞ¢N×M@QPáGpPhVM×CîéOETRé.'}}}}})
local cg={tune={'Ğ§ëÄuLIHVîtØôJ G=~ÄGFĞœÖ.'},quiz={'Ğ¨REÔRCGAKN,LiòÚSC]ÁiWôVÒCÒH.'},seek={'Ğ£uGd=,KfêEÈFĞ˜MH^ÚCiÅ.'},
cut={'À&çJd=TSFĞ¥ÇP,LáGÉ.'},dx={'Ğ‘=TCoAê&ÚqAGEÄu,LDGÆOUÛQVGCD.'},scale={'Ğ ùCWËVÊMAŞVÌ=T Á.'},
pipes={'Ğ“Ò-G×Ö,OÚÛdCQLAF÷Û H,î^ÆCGÄU.'},lathe={'ø+P+KQ=,î G+FÃSGM GäP+.'},till={'ıupÌyVPNhDQ.'},
ledger={'ßCGZ& JØ,LAòÚÄG-GDZ*Fú[H^ÚtAãI.'},order={'Ğ§uB,ğZS]CIVXHÆ~[.'},truth={'Ğ§QçEÔ]×T,LğCÅÄRËé YXé.'},field={'ßÚPÌÏğÁt ÊTLÆKYH JU S.'}}
local cw={tune={'sAPT^ôR@ö jWöFsÏANT.'},quiz={'ş]L G×ÈOäUJrFõu ^C@VI@H.'},seek={'õ^ÓÕOØôJOCÊWFõ Ñ„éJ *j=ãVãLf*ËîN.'},
cut={'Ğ§WçC EHöCGoOPTFì Sp@JFúèÁ ÖL I,OMXH.'},dx={'Ğ‘d=Ti+Au^iJùLèğp Ì~LÄG.'},scale={'÷*ÇMV~GEOÅAOEVÊN yoLñhÕV~*L qÛÏ.'},
pipes={'Ğ–=ùtÛVÒÉOàUJCH,^@JALfæIFúDZMQ.'},lathe={'õAÿèçJPITFøCWÛYr:İeAGÇö *Õö ä,KC+.'},till={'şÛCñ~^YAuVGCMXH:ñWrt ùf*,LP+Bëà*YK@.'},
ledger={'Ğ ôLMYPÕ &KLÆ^YFĞ ôPÒeLOóA ÇÕ.'},order={'Ğ“RtCOBëM@ö GANF÷ò×ÉADÁÉZEG.'},truth={'Ğ¢V~SÉPI[J,èYŞÖÕFûĞ“öF÷uÌü.'},field={'ßA×ÌèJCÅqHLñhÜS×+F÷GJjå,OGOEJAuOMXH ÿÁ×.'}}
X.add({hand_thanks={t={'õuğUJ'},x={'{n}','{n}'},o={{{'sÒHAïR'},{mood=12,stress=-10,fame=2},{'Ğ§PRK@.'}},{{'sEÙpÅÙCW]^å=R'},{trust=4,rec=1},{'÷W]pÅôJFşJT,^K JØ.'}}}},
hand_claim={t={'Ğ–'},x={'ßå=UæYÁ^CGBrÅFõDÁİA×Ì,COETRéLæ.'},o={{{'ÀNhYHpC]CÁ'},{cash=-8,energy=-15,trust=3,skl=2},{'ÀNhYJFõGÇö óW G ZãWç^^OS.'}},
{{'úÑŠUHVG *d@Q'},{stress=8,fine=10},{'ßå=UñYeVGd@Q,LiNópáG.'}}}}})n.CALL,n.THANKS=cg,cw
local function b9(h)
for c=#n.log,1,-1 do local Q=n.log[c]if J()>=Q.d and h.alive and not a.noEvents and not X.q[1]and(Q.s==3 or ao.current)then table.remove(n.log,c);X.push(Q.s==3 and'hand_thanks'or'hand_claim',{n=L(cw[Q.k])});break end
end
local E=ao.current
if not(n.cur and n.cur.gig)and(not E or n.cur and J()-n.last>13)then n.cur=nil end
if not h.alive or a.noEvents or not E or J()<n.next or X.q[1]or not n.ready()or(E.weeksWorked or 0)<1 or(h.illness or 0)>1 or a.Trip and a.Trip.away()or n.cur then return end
local c=n.pick(E)if c and X.push('hand_call',{k=c,n=L(cg[c])})then n.next=J()+U((28+C(21))*ai(3,1+n.n/15))end
end
K.reg('hands',{reset=function()n.cur,n.next,n.last,n.n,n.three,n.back,n.log,n.kept=nil,10,-9,0,0,nil,{},nil end,week_end=b9,extra=function()return{c=n.cur,n=n.next,l=n.last,k=n.n,t=n.three,g=n.log,kp=n.kept}end,setExtra=function(g)n.kept=g.kp;n.cur,n.next,n.last,n.n,n.three,n.log=g.c,g.n or J()+5,g.l or-9,g.k or 0,g.t or 0,g.g or{};local b=n.cur;if b and not b.stars and b.z~=3 and A[b.k]then local f=b.gig;n.cur={k=b.k,gig=f,day=b.day or J(),z=3};A[b.k].new(n.cur,f and f.lv or 1)end end,
deal_cards=function(aQ)if n.cur and not n.cur.stars then aQ[#aQ+1]={d('Ã~Ùw')..L(A[n.cur.k].name),a.go('hands')}elseif n.ready()then aQ[#aQ+1]={d('õH ÇTKW^×ÌÊ'),n.take}end end,
screens={hands=a5},})
end
do
local a=K.V
local S,ai,Y,U,W=K.math.fl,K.math.min,K.math.max,K.math.round,K.math.clamp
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
jail=function(g)return V.trait(g.p,'record')end,elder=function(g)return V.age(g.p)>=55 end,modern=function()return a.year>=1990 end,past=function()return a.year<1960 end,colleague=function(g)return g.npc.slot<=2 and g.job end,}local ck={{{'û{h}? ø. õ  {c}  ù ö ,  ö ü.'},'new'},
{{'ûìOKLJ *? Ğ•J *VGCor,CGi^ G=~ Çíöeü.'},'new'},{{'ı@Q,î ÇÕO[ÁÆCI:C+åYÉÏIQ.'},'new'},
{{'ûøZïRË,OdÏMATFßKTdİÅJü.'},'new'},{{'ûĞ, {h}! Ğ¢    . ø , ü.'},'warm'},
{{'û{h}, ! Ğ§    ü.'},'friend'},{{'Ğ˜[JjQ Ç~LÄHÆC@QİÓä .'},'friend'},
{{'û÷, {h}. Ğœ  . ÷     ü.'},'friend'},{{'ûúH ! Ğ¢ H  {I|I[}FÀEG *É@Wrü.'},'warm'},
{{'ûşÖKfFĞ•JV~ÜT,DGÆtMQPITü.'}},{{'ûõqÉFĞœÎG×Z {|Y} {X|X*}VéÎGOZü.'}},
{{'ûÀ&@ÊrFĞ­GCOÏDZMåQeü.'}},{{'ûĞ—IRÊVIRÊFı ? Ğ¢=~êE~VjfPhü.'}},{{'ûÃÖ@ÊKNVÊWio! şE@DZÜ^w+öCZùfü.'},'cold'},
{{'ûĞ–~FĞ¢f^BWÿp*C ÍRiIü.'},'hot'},{{'ûĞ TÉFĞ“E ÿÁè]QeVGCoü.'},'morning'},{{'ûõNtÖFşfdKJË,K@ZSÆİy@HKYéü.'},'evening'},
{{'ûìdhËFĞ›orVyor,LCOGİÇ,ÆPóÊrü.'},'ill'},{{'ûßAu JùDQFı[ÉCJ? õãIÆCà*Qeü.'},'tired'},
{{'ûĞ“jÑOóW@FĞœÜAØHLJ *ñÁ?ü'},'mayor'},{{'ûú,^å=R]! õ öÔ]VGÉ ÓoLğÁCà*QFøuOà*J?ü'},'boss'},
{{'ûøÉWC×ÌG? ìQFĞ“EDZKÈVÕ[ÄWçMAØÙü.'},'idle'},{{'û÷ï+êàYrVjğÁ ÿÁ FõÅVÑGL HKÇü.'},'colleague'},
{{'ûıj? ĞœAáGAIRCÑŠJjWFøãS,ÉEJÄRéü.'},'kids'},{{'û÷ÜLÁ QKfF÷~EOÁPITü.'},'winter'},
{{'ûõ+FĞ˜-CÜíÉJKZWLÄ-GòWü.'},'spring'},}local cs={work={{{'û{r}:  ,   . À    {|},  {|}ü.'}},
{{'ûĞ¥ELRÇfCGoOWôËjRIFõGÇöOWôÎLÿğö ü.'},nil,2},{{'ûßå=UCMXw"÷ÒYòKC"FĞ¯ {ÒY|ÒYY}FĞ¢NP ÓQòK öÒü.'}},
{{'ûõKZYTÆCÙF÷oi^ G=~Phü.'},nil,2},{{'ûĞ Ì*ÆAVÑGANTFõ ÓHLT[ŞQü.'}},
{{'û÷,   ("{p}")  ö. Ğ˜  :    ,     ü.'},'plant'},{{'ûĞ ~f[ùAod=ÍKKWÅFÀEëTw {Y|YY}L^Aü.'},'idle'},
{{'ûĞ‘×Ì äyğSiE:ğLV İGPQü.'},'idle'},{{'ûĞ¢d&íDZSUFĞ£ØÄWçKYQ×ÌK@×X:BWÓLpT]ü.'},'boss'},
{{'ûĞœRN^PH ÓoñCÁ*éFĞ—+oVBUùZG-Giqü.'},'colleague'},{{'ûõñhÜCfO&JVGjfZØFsho=iÎCGü.'},'colleague'},
{{'ûõæ&KNóepjGVMpOÇfFĞ¢Áğ,B[öCGÿ^PTîü.'},'crisis'},{{'û÷upMCG=~VGŞM@HèTFĞ–=VÑGÆ+ÚSü.'},'boom'},
{{'ûĞ£or,OMBYFsGiÙetEäVBYğÁ×T GVGiïQü.'},'old'},{{'ûĞ¯  {Á|}   {w},   . ø   ö ü.'},'young'},
{{'ûĞ¢&ùH QAKyFĞ ÈOğÁVSW@iZG=~ YTwÒPÈü.'},'old'},{{'sM@Qj=L×M@Q ÁdIÑ„ö.'},nil,3},
{{'ûşYöFsåQeFĞ§G ×M@Hü.'},nil,4},},town={{{'ûĞœÑ {m}PÿQjRÙiJùFĞ£Jù iäAJ]V^Òü.'}},
{{'û{c}ÔEÆÌ=wàÁ^ Ö,^AXZäYö ÚEü.'},'small'},{{'ûõd=ÔEÒğCFĞ¯P+ {Á|Y}jhfTVfèJpBUü.'},'large'},
{{'ûÃ] oA ÍHFÀQPÒJrLBëJ^Cü.'},'plant'},{{'ûĞ£^ğÁ Hw~YVLCVGAÜü.'}},
{{'ûĞ›MiBWÿPç@QÄRT:ğP+~]ü.'}},{{'ûĞ ZdWdWGFĞ¢NiJù Ğ‘W+FĞ o^Jùü.'},'old'},
{{'ûõ×Íî@KNF÷*IC&Y,LdWCTVGÉÓoDh]=Ëü.'},nil,6},{{'ûĞ•J ÓoOH {c},OGZEAPNhp yÌFĞ¢=~ÆCÊü.'}},
{{'ûĞ“ {w}? Ğ‘ . ı ,  , ö ü.'}},{{'ûõ YMòjeùKÇSè]FĞ¥EÍZIIöæKeGÄ,PØ=TZyoCtGR]ü.'}},
{{'û÷uğÁtEóQFşZYËñQC*JKJÜü.'},'crisis'},{{'ûĞ“E×RÁFõãI {Xe|XYr}OtEtÅL {Se|SYr}ü.'},'boom'},
{{'ûøAPÔÎjÑÇ,î Ñ„+ijStÛCQo G=~C]ü.'},'mayor'},{{'ûĞ›G  ÓEFĞ—Å GZÓE,îáG^ÚiïHü.'},'summer'},
{{'ûsPUi^KçtEwI*L *,OêGEğZAPÓü.'},'autumn'},{{'ûøãSÔEFĞ¢ÓüFĞ­GdYKJ+ q.'},nil,4},
{{'Ğ Q^CÑ„QBYÔE[,LOWô+tÅ^DÁ "]  Yj ÁM".'},nil,3},},gossip={{{'û{o}, ,   - . Ğ› ,  ü.'}},
{{'û{o} {|}  . ÷ . Ğ¯ {|}  {|}ü.'},'warm'},{{'ûĞ£jÑI {m}î@ FßòÈKf,CI@HÆW~,OÑGCI@öğü.'}},
{{'ûĞÊMLdWUDZIS@&@öF÷ ÊOiPTSCEÔÈViKÇSSdÈCü.'}},{{'û{o}     {w}. Ğ¢. Ğ›ö  ,  ü.'}},
{{'û÷GEAÒèôÒUFúTOEWpÕ&HFĞ¢NCVÁáGèôÒUü.'}},{{'ûĞ£o=UùjÈİ[Y E=F÷hCÈÎJrdL×ÍVJd +Jü.'}},
{{'ûĞ¯CQfDZööFsÑGCÊP×LAUÛÊ=Tü.'},nil,6},{{'ûs*= +QğÁ,îjoFĞ¯ {+ö|+ö}jfÍVXGKörü.'},nil,3},
{{'ûĞ“],ÉèKfíFĞ¯ {MX|MXY}VGAIFøZYS[&Êü.'},'rich'},{{'ûÀEAu ÓoCVGCÒJFĞ¯ŞQ{|Y}wGCÒVG^ÒeL Óoü.'},'jail'},
{{'û÷~EPHÉÌÖFı[GATOÄRdÏMLAÜXT öôæKQü.'}},{{'û{o} {|} ,   . Ğ¢ Ñ   öü.'},'small'},
{{'ûßp]ÒDhØå:K@AhIæIÈFÃGiKqGI ÊN ÁËpÌü.'},'plant'},},complain={{{'ûsUÛöFĞœZApÌFøQ,OÚo,C]  Ód +öü.'}},
{{'÷Q,ÆBë@FsêÜùjåOÚôíQAC.'},nil,4},{{'ûĞ­GDãSFõAOXEWÔdW äVjL G[P[Jü.'},'old'},
{{'ûşNorFĞ¥äOh=UM ÿÁDãSÆèÛJVLiäC~=~BëGü.'}},{{'ûĞ—+QVGOÅíQ? ìHeLD~DãSÆtM@H &Kü.'},'tired'},
{{'ûşfèFúU ö ÊVGdDÆBYQèOGEUü.'},'poor'},{{'ûõ ÊNÉjRËFÀ&Z^ @,C] óöeü.'}},
{{'ì óW@JrK@ùHjÎFsGK@ùHjÎ óW@JrAFø.'},nil,3},{{'û÷*Q yãFøCIVjKWV~[pÒİNÙü.'}},
{{'ûĞ›Ùe^ÚVDZIM@HFĞ uM@HdQV~[OIorü.'},'ill'},},praise={{{'ûşDAuüVC{|}OIQAEU.'}},
{{'ûÀI[? sG&ÊèjÁ^å=Uü.'}},{{'û÷uÌFĞœZ*~SDZS]&JC ÊOVM  {@|@Y} dæ&Mü.'}},
{{'ıIÜQVEQ WÕ,OUÛQVEQCT@.'}},{{'ûìáGğÔ]&ÊLJ CSBN{|}?ü øATVGèT.'}},
{{'ûĞ Èò ÇÈüFøOM@QLiäCPCGE.'},nil,2},{{'ûß~Üù-GÄWçC YXé!ü'},nil,5},{{'ûĞ¯ {Xö|Xö}FĞ£jf *ÈCW  ÍH,^  @*Qü.'}},
},}local a7={work={{'ûş@ÊÆP×ÌÊFĞ¯ŞÆÁ G=~ÄG {e|Yr}ü.'},{'Ğ—@Q *pIo=TVG @QP.'}},town={{'ûĞ“EòÔEFìd ÿÁİOSCEJü.'},{'ûĞ§G P[H? úT H,CÅ&Êü.'}},
gossip={{'ûĞ¯P öpCTDZS]öFĞ˜AÆñQö:C+ EMü.'},{'÷Å& *VGÉğé+QCETKW.'}},
complain={{'ûú,Æ^ÚFĞ¯Cö[ {&Á|&Y}AJHeVÆ^OéÈOAÍ^REUöü.'},{'ûõZ* üFĞ S]pÖeVM YM^Ph.'}},
praise={{'ûĞ§GADT?ü s@YCÒYY G=~ ä.'},{'À&ÿ&@QewûìAãI G äCÅZS]&J Wü.'}},life={{'ûĞ TA *~Z+HFĞ˜OT:jÜOIü.'},{'ûĞ {e|r}VIÌ*öFsETRKC]ü.'}},
}local cl={{'ì×MXJİjMV~GÖÄUÄuLPØeC JUAqf.'},{'ì×MXJVM WO[YAC^ ÕãILÉIYPÁ.'},
{'ìLIJjÑIV~GÖŞÖ@QjRîUùéKîÊ.'},{'ì×MXJİ ÖMVêGES Ö EYdRqVãAIJñh.'},
{'ì×MXJVMAIİd=TO~VO~PMXep.'},{'ì×MXJİdWUMV~GÖá~Té^KMAdJM.'},
{'ì×MXJVMK@ tS]&JrP ùfLPPØJrt]=Ë.'},{'ì×MXJİCGEóV~GÖPICY * ÏÓVG SÉÜJAïRñCW.'},
{'ì×MXJVMî]IÜùŞ[ÄHCÅ@ÇF÷Å@dC*ÍO @Uö.'},{'ì×MXJİdíÊIV~GÖCà*PçùLæiÇ^ÁDhØ.'},
{'ì×MXJİOTSV~GÖCêRö^ÉER,LæJfÉEDZ[.'},{'ì×MXJVMOP[^CÈLèÁ GTO×Uö.'},
}local cn={{'÷ïÁetCÁLİoOG&HKñ[.'},{'Ğ¥ÓQ *VG^ ÕÜB[QæÖM.'},{'ûÃ! Ğ“ZMI[? øAVX{|}Fş@ ÿÁ×ü.'},{'Ğ¥MQFú *~SÄWçMáGP@ù.'},{'÷ïÁeÄëjÎVXGğ ÊW.'},
}local ct={{'Ğ¢+F÷TVMiñh ÈoC.'},{'ûĞOG?ü sGDZWFĞ­GLdêÜù.'},{'ûĞ—+öFĞœZÑGKh×M@Fú GäDZïü.'},{'õJ]iQeOWôT Jù.'},{'ûĞ£jf *KiNüFøW~ÉW.'},
}local co={{{'û{Ğ e|Ğ Yr}  VXdÜFş=ÍKKÜBÏDZ{@|@Y},LDãSVÇS Hw^Ôü.'},
{'ûĞ¯   {w}. {À|À}  ö,   ü.'},{'ûøuijNdWCïEFĞœf @J qHLf,OMDZí[öü.'},
{'ûúÊù ÓÊVG  {Ø|ØY}jMGFĞ£ñhdJKÇBYËü.'}},{{'ûõjWÚR {Nó|NóY}ÔFĞ£QJğVEïPTSFĞ¢,AÅVGätÅhü.'},{'û{÷Iö|÷Iö}BSôùFøCïÊr:ijf H éI=Mü.'},
{'ûsAqf Ó^ qÕFĞ jf +QLDZq]oeü.'},{'û{sö|sö}A ÓqFõOhÜ ,OİrBN]Sü.'}},
{{'ûú+ {Å|ÅY}iHpjqFĞ‘QAòÛÜVãÅ[A ÇFĞ˜OÁtFşCODZ+öV{Ç|Ç} LJ {Ë|+}ü.'},
{'ûĞ‘ijfKÇ,PÚKfLİFşfDZó~FĞ–~VGPKÛQVG ó~ü.'},{'ûúÔj JPÎ qF÷ ÊO  {@óö|@óö} q,îL[Jü.'},
{'ûĞ¯ {Sq|SqY}V{GÎ|GÎY}LP× {R|RY}^ñIUF÷IUCIÜü.'}},{{'ûĞ•H {ãWç|ãWç}V~GE tCOBBrÛFøŞIöFsNC* ÓEü.'},{'ûĞ‘IDZIS@&@QñjTKH QFĞ˜-X yRUùFĞ›RUùKTCUYü.'},
{'û{Ğ‘ör|Ğ‘ör} PTSwGğÁiZWV  {E|EY}ü.'},{'ûõICMXdëeFĞ¯ {ër|ër}wÆd=ÍDZÓü.'}},
{{'ûĞ¥CFøÌ=VG WÈB[JLDGÆCà*ü.'},{'û{úY@ö|úY@ö}^tiAFß~yT^æÖ=ùFsOM^æÖ=ùü.'},
{'ûĞ•JÄGñjTCoeV~*AÁ? ú,BI[VäCI@İ Êü.'},{'û÷MòKÇw {åRJ|åRJ@}FĞ¢=~ ÏÓV GCYü.'}},
}local cZ={0,18,32,46,60}local aZ={{{'û÷MoZãRT:KfLJO~?ü'},{{{'şfFs~  G[ Õö'},3,{'ûs~Æİ[öFÃGC[öOGTü.'},nil,'56','1'},{{'À'},4,{'ûĞ˜  * {Û|ÛY}FsGİÊYæÖü.'},{stress=-4},'14'},{{'Ğ ?'},4,{'ûĞ¯? ĞœfPTÆCI@öüFĞ˜×M@QtAãI.'},nil,'3'}}},
{{'û{o} Á   ö:  . ÷?ü'},{{{'÷YÊrVÈÆOh'},4,{'Ğ§ëDhöKZÈ AèÓäFõBë[ö ù.'},{satiety=4,mood=3},'15'},{{'÷+åYOà*Z~'},5,{'÷à*QFĞ‘hÜQFĞ‘YS[&.'},{craft={11,1}},'24'},{{'÷BÁIéÆC@Êr'},1,{'ûĞ“ÇRTÉ ÁÊFøVÅQ,LCTü.'},nil,'4','15'}}},
{{'ûúÚoZ? õNÎV~[êoetFĞ˜Jê[êoe ü.'},{{{'Ğ‘'},7,{'Ğ—ANÎeÄë &K,CÍVãd.'},nil,'12'},{{'ş@Êİ]'},6,{'ÀEÅJPVXGtS]&J.'},{energy=-4,mood=5},'35'},{{'ĞœÜCÅDf'},-2,{'û÷IhJ]üFĞ£ÓoOtæI]LCi~E.'},nil,'4'}}},
{{'ûıO-@ÍV{m}ÄRËjÑ?ü'},{{{'Ğ§RË,^~=~döQO]Q'},5,{'÷ïÁeLP@Qe.'},nil,'56'},{{'õÇQVMğ'},2,{'ûĞ¢Í! ÷fi^ GÈVi GRü.'},{stress=2},'3','4'},{{'Ğ¯POJÏDZS]ö'},2,{'ûĞ£TF÷ÕT,îiTü.'},nil,'24'}}},
{{'ûĞ£jf JUdQA ÊFÀ ÇR+,îdÑ„Q ÓEü.'},{{{'Ğ˜!'},7,{'ÀYMJP:É^BV{|+}^ ù+é.'},{mood=8,energy=-6,stress=-5},'15'},{{'Ğ¯dAdÑ„QLCItÅ'},5,{'Ğ¢LCÒYJFĞ¤+ +QdÑ„Qàù.'},{satiety=12,mood=5},'35'},{{'ø öö '},0,{'ûĞ˜PAu,AÅVGäü.'}}}},
{{'û÷ ÓQdEÙ ~LOÏA ùFĞ§G CMXH?ü'},{{{'ÀHtoeVùDÕ[ÆKfQe'},6,{'Ğ§ëjeùC qQp[àğ,LArt +QKE.'},nil,'14'},{{'ÀHOEQVÇÈiÜ'},4,{'{ú|ú+}p@QewûõLPÊùj *Ô]&FÀI[,PPeü.'},nil,'2'},{{'øZÅÁKW'},-3,{'ûõNTFĞ¯LCI@{|}ÆİKWü.'}}}},
{{'ûĞ¯ CÏ {+|+Y}FĞ§QqCEÈFÀEãH?ü'},{{{'Ğ§!'},6,{'Ğ Ñ„ÛdYP+,îLf.'},{mood=4},'1345'},{{'Ğ›ÍKÊOà*HV YXé'},4,{'sNCuCÏ:DãSDZIIH,îæI].'},nil,'4'},{{'Ğ¢=~ÆCÏ'},-4,{'Ğ›GCY@QeAQçELLãXQ^[.'},nil,'2','15'}}},
{{'ûsN{|}êÍÁFìÆ^ÓJ? ı&Ü,CK~ü.'},{{{'sÅOMH'},8,{'ıÍÁ yóA yUùFsã,ÆP[Qe.'},{energy=-6},'126'},{{'şH $2^ y'},8,{'Ğ‘NÁVIÜQLp@Qt^Cf.'},{cash=-2},'1'},{{'ø '},1,{'û÷K~VS]öFĞœQ,PCiÁü.'}}}},
{{'ûõCMoVXãÉğÁáGKYQ? õØÁÊVo,Cà*Qü.'},{{{'Ğ¥VGÄG-GPØWr'},6,{'şSjoFûĞ¥EŞQFĞ¯ {I|I}ü.'},{mood=3},'124'},{{'À'},4,{'ûõ! Ğ˜CNùZ* äü.'},nil,'26'},{{'÷LT[KÛö'},5,{'ş=ÍKÛQAïRFĞ›ãÆC*W,îC*WAy.'},{stress=-6},'35'}}},
{{'ûsÅQtÜR MÑ„? újfÈFßAGEá*äC*Qd=ü.'},{{{'øÁ'},9,{'Ğ¨MÑ„tÜJFĞ›RUùORI[YjI=T.'},{energy=-14,mood=3},'25'},{{'ßÁ ÇàMp $3'},6,{'Ğ“ÇàO MÑ„PT Ç~LOÅq^AuPÌ.'},{cash=-3},'6'},{{'÷ '},-2,{'ûĞ£ MÑ„ GäüFøÁP{|}.'}}}},
{{'ûÀI[VGÉLÿQZÌíöÆçR? Ğ˜J äUFĞ“EC&ü.'},{{{'Ğ˜ÿ ö '},5,{'ÃIPáG +QAeiJùFĞ¢&KiäPÒJr.'},{mood=2},'16'},{{'ĞœÜL * ÓE'},4,{'ûõZ*Ô]FĞOGOÕöAGÇöÄÕü.'},nil,'4'},{{'Ğ­GÉBhYíQ?'},3,{'ıQ,CïÁe,CT@òQ.'},{mood=5},'35','4'}},'alone'},
{{'ûìAh^å=UFsÁDãñçH?ü'},{{{'øİ[ö'},6,{'ûÃUüFĞ˜BI[pé+Q.'},nil,'124'},{{'÷EjfÈ,KNKC'},5,{'÷ïÁe,LO-Jù ÊNOGQ.'},{mood=3},'356'},{{'ìPpY*? sS]&'},7,{'Ğ S]ÉÍK=ËFìi+JVZ öÒ Á.'},{stress=3},'26'}},'boss'},
{{'ûĞ•JdÉC*JjÑE,CÄSd^åJ?ü'},{{{'÷ Ñ„'},5,{'ûĞ¢Ti^VÑGÉANTFĞ“Wj Hü.'},{fame=1},'126'},{{'÷C:OdpY'},4,{'ûĞ¥HæG-GÄRT!ü'},{mood=3},'35'},{{'ø  '},3,{'ûõ *ÈLDËFĞ–=,D~[ÆñYöeü.'},nil,'4'}}},
{{'ûõIàAdEÙ Õ&HVä+AJdEÙAIãFıSCH?ü'},{{{'õ'},4,{'ûĞ¯ {Ìe|ÌYr}VGÉ *CMQüFĞ“uoBE.'},{craft={12,1}},'2'},{{'Ğ–f:P+dJä'},5,{'ûĞ˜ Eãü,ñYQe {|+}.'},nil,'135'},{{'úÌ,OPNh'},4,{'sÄÁË ÚE,OÆÁËCF÷RÛ.'},nil,'6'}}},
{{'û÷IA È? ßLëFĞ˜ë:OÚYIü.'},{{{'Ğ˜IğNÁ'},3,{'ÀÏ YÄuFúCGEËPÑŠôJCOhoé.'},{mood=5,energy=-3},'246'},{{'s[He'},6,{'s[ * ÓEVGA^J@öÄö.'},{satiety=5},'135'},{{'Ğ¯A XËÆLIö'},1,{'ûĞ¨È? ĞXË?ü úóöeKZÈ.'}}}},
{{'ûĞ“]VQ ÓW+ ÛFìKE@puJ?ü'},{{{'ÃuVÅOÒJHe'},8,{'õãEiAujfÍKELd=ÍKÇ.'},{cash=-2},'12'},{{'Ğ]rDZXÁÎ'},2,{'ûĞ]r qQ ZNÁüFşÁK@Oy+.'},{mood=3},'35'},{{'Ğ£  '},2,{'ûÀ&JÊŞ[ JÅü.'}}},'autumn'},
{{'ûĞ¯ {q|qY}i]JHeFÃIFĞ˜J^åHdíHFĞ§GCIÜ?ü'},{{{'øZ]=Êrdpu'},5,{'÷à*QpuFÃuCÅ&AŞQFĞ ÍTdíH.'},nil,'24'},{{'Ğ£]=ÊrVP+'},4,{'Ğ§ëDhö {|+}^ G ZïR,îCÔAÚ.'},nil,'15'},{{'Ğ‘íHAïR?'},7,{'şóJtBMUFúIT J.'},{energy=-8,health=1,satiety=6},'35'}}},
{{'ûĞ£í[Ê,C~=~jZQü.'},{{{'Ğ£ÙKeH'},6,{'ûìiuË äùFÃÓoZåÿü.'},nil,'1356'},{{'÷MXHò H'},2,{'ûĞ£í[JüFĞ¢IIAê+ÊB[Q^ I.'},nil,'24'},{{'Ğ¯AáGDZIIör'},3,{'ûĞ£ËŞQFìV+oVä+ü.'}}}},
{{'ûĞ§GdÉCuJLÔÿStÛ?ü'},{{{'Ğ›öÒ,OGtÕf'},5,{'ûÀIô=TFĞ¯d {u|uY}AfLğö  {óy|óyY}ü.'},nil,'126'},{{'ú'},5,{'şÛQArANFÀEÿQepà].'},{mood=2},'45'},{{'ş'},2,{'ûĞALÄRËÄWçü.'},nil,'6','1'}}},
{{'ûìjÜAãIèUJrFìİ[@JjZÅS Z~*ü.'},{{{'Ğ˜ Á?'},5,{'ûşESFĞ¯ {GS@e|GS@Yr}tiILDZ{e|Yr}ü.'},{mood=4},'356'},{{'À'},4,{'ûøãSFıPØet]fü.'},nil,'14'},{{'÷ËæKfí'},3,{'ûı ?ü'},nil,'2'}}},
{{'ûĞ¯C{|},AÆy~FõoBÇtYE,Ş[oZ~[-Uü.'},{{{'õHLOYS[&H'},2,{'ûĞ¢=~jZÅDZS]&Êü.'},{cash=3,mood=2}},{{'úMXHe'},6,{'ûĞ“FĞ¢[ ÓHOÊüFĞ˜C*o *qÕ.'},{satiety=25},'24'},{{'úö'},7,{'ìBë~WJKE@FşYÖÄRË.'},{cash=3,energy=-12},'2'}},'poor'},
{{'ûşQCI@ö,ŞÕ[dNeKfFĞ§GÉC]Ô]&Ê?ü'},{{{'Ğ˜ '},4,{'ûĞ¯ GäFúUÆAN:B×Ì*QVKfDQü.'},nil,'2'},{{'Ğ˜ '},5,{'û{Ã|Ã}FĞ¢NUZjf H,İùfGDQü.'},nil,'14'},{{'úKhÈ ĞœEX'},5,{'ûĞ^WŞêS?ü'},{mood=4},'35'}},'kids'},
}local cp={work={2,3,2,2,1,2},town={2,1,3,1,2,3},life={3,2,3,0,2,2},joke={2,1,2,1,3,2},gossip={1,0,3,0,2,3},complain={3,2,2,2,0,1},advice={2,3,2,2,1,3},praise={2,1,2,0,3,1},}l.LIKE=cp
local c0={{'work',{'ú×ÌÊ'}},{'town',{'úÔEÒ'}},{'life',{'Ğ uEÙP U'}},{'joke',{'À'}},
{'gossip',{'Ğ§GÔ] ö?'}},{'complain',{'sóW@He'}},{'advice',{'÷EÙñQ'}},{'praise',{'÷MXHèT'}}}local cV={{' ÓEÍK'},{' '},{'Á'},{'  '}}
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
o=o:gsub('{o} {([^{}|]*)|([^{}|]*)}',function(s,D)return'{o} '..(N and N.fem and D or s)end):gsub('{o}',(N and br(N.name)or d('÷')))
end
if o:find('{w}',1,true)then local N=cH(p);o=o:gsub('{w}',N and B.title(N)or d('ş'))end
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
if(h.illness or 0)>0 then ax('Â«Ğ’Ñ‹ Ğ±Ğ¾Ğ»ÑŒĞ½Ñ‹. Ğ¡Ğ½Ğ°Ñ‡Ğ°Ğ»Ğ° Ğ²Ñ€Ğ°Ñ‡ Ğ¸Ğ»Ğ¸ Ğ»ĞµĞºĞ°Ñ€ÑÑ‚Ğ²Ğ¾, Ğ¿Ğ¾Ñ‚Ğ¾Ğ¼ Ğ³ĞµÑ€Ğ¾Ğ¹ÑÑ‚Ğ²Ğ¾. Ğ’ Ğ¾Ğ±Ñ€Ğ°Ñ‚Ğ½Ğ¾Ğ¼ Ğ¿Ğ¾Ñ€ÑĞ´ĞºĞµ Ğ±Ñ‹Ğ²Ğ°ĞµÑ‚ Ğ¾Ğ´Ğ¸Ğ½ Ñ€Ğ°Ğ·Â».','"You are ill. First a doctor or medicine, then heroics. The other order works only once."')end
if(h.stress or 0)>60 then ax('Â«ĞĞµÑ€Ğ²Ñ‹ Ñƒ Ğ²Ğ°Ñ Ğ½Ğ°Ñ‚ÑĞ½ÑƒÑ‚Ñ‹. Ğ‘Ğ°Ğ½Ñ, Ğ¿Ñ€Ğ¾Ğ³ÑƒĞ»ĞºĞ°, Ñ‡Ğ°Ğ¹ Ñ Ñ‚Ñ€Ğ°Ğ²Ğ°Ğ¼Ğ¸. Ğ˜ Ğ½Ğ¸ Ğ¾Ğ´Ğ½Ğ¾Ğ³Ğ¾ Ğ¿Ğ¾Ğ´Ğ²Ğ¸Ğ³Ğ° Ğ´Ğ¾ ÑÑƒĞ±Ğ±Ğ¾Ñ‚Ñ‹Â».','"Your nerves are tight. A bath, a walk, herbal tea. And no feats till Saturday."')end
if h.energy<30 then ax('Â«Ğ›Ğ¾Ğ¶Ğ¸Ñ‚ĞµÑÑŒ ÑĞ¿Ğ°Ñ‚ÑŒ Ğ² Ğ´ĞµÑÑÑ‚ÑŒ. ĞÑ‚ĞºÑ€Ñ‹Ñ‚Ğ¸Ğµ Ğ¿Ñ€Ğ¾ÑÑ‚Ğ¾Ğµ, Ğ° Ğ½Ğ¸ĞºÑ‚Ğ¾ Ğ½Ğµ Ğ¿Ğ¾Ğ»ÑŒĞ·ÑƒĞµÑ‚ÑÑÂ».','"Go to bed at ten. A simple discovery, and nobody uses it."')end
if not g.job then ax('Â«Ğ—Ğ°Ğ³Ğ»ÑĞ½Ğ¸Ñ‚Ğµ Ğ² "Ğ”ĞµĞ»Ğ°", Ğ¿Ğ¾Ñ‚Ğ¾Ğ¼ "Ğ Ğ°Ğ±Ğ¾Ñ‚Ğ°", Ğ¸ Ğ½Ğµ Ğ³Ğ¾Ñ€Ğ´Ğ¸Ñ‚ĞµÑÑŒ Ğ¿ĞµÑ€Ğ²Ñ‹Ğ¼ Ğ¼ĞµÑÑ‚Ğ¾Ğ¼: Ñ Ğ½ĞµĞ³Ğ¾ ÑƒÑ…Ğ¾Ğ´ÑÑ‚, Ğ° Ğ½Ğµ Ğ½Ğ°Ñ‡Ğ¸Ğ½Ğ°ÑÑ‚ Ñ Ğ½ĞµĞ³Ğ¾ Ğ¶Ğ¸Ğ·Ğ½ÑŒÂ».','"Look at Affairs, then Jobs, and do not be proud about the first place: people leave it, they do not start life there."')end
if g.m>=9 and a.Items and not a.Items.hasItem(17)and g.heat<12 then ax('Â«ĞšÑƒĞ¿Ğ¸Ñ‚Ğµ Ñ‚Ñ‘Ğ¿Ğ»Ğ¾Ğµ Ğ¿Ğ°Ğ»ÑŒÑ‚Ğ¾ Ğ´Ğ¾ Ğ¼Ğ¾Ñ€Ğ¾Ğ·Ğ¾Ğ². Ğ’ ÑĞ½Ğ²Ğ°Ñ€Ğµ Ğ¾Ğ½Ğ¾ ÑÑ‚Ğ¾Ğ¸Ñ‚ ÑÑ‚Ğ¾Ğ»ÑŒĞºĞ¾ Ğ¶Ğµ, Ğ½Ğ¾ Ğ²Ñ‹ ÑƒĞ¶Ğµ ĞºĞ°ÑˆĞ»ÑĞµÑ‚ĞµÂ».','"Buy a warm coat before the frosts. In January it costs the same, but you are already coughing."')end
if h.housing=='none'then ax('Â«Ğ¡Ğ½Ğ¸Ğ¼Ğ¸Ñ‚Ğµ ÑƒĞ³Ğ¾Ğ». ĞŸĞ¾Ğ´ Ğ·Ğ²Ñ‘Ğ·Ğ´Ğ°Ğ¼Ğ¸ ĞºÑ€Ğ°ÑĞ¸Ğ²Ğ¾, Ğ½Ğ¾ Ğ·Ğ²Ñ‘Ğ·Ğ´Ñ‹ Ğ½Ğµ Ğ·Ğ°Ğ¿Ğ¸Ñ€Ğ°ÑÑ‚ Ğ´Ğ²ĞµÑ€ÑŒÂ».','"Rent a room. It is pretty under the stars, but stars do not lock the door."')end
if h.cash>600 and not bB.boss(g)then ax('Â«Ğ”ĞµĞ½ÑŒĞ³Ğ¸ Ğ² ĞºĞ°Ñ€Ğ¼Ğ°Ğ½Ğµ Ñ…ÑƒĞ´ĞµÑÑ‚. ĞŸĞ¾Ğ»Ğ¾Ğ¶Ğ¸Ñ‚Ğµ Ğ² Ğ´ĞµĞ»Ğ¾: Ğ»Ğ°Ñ€Ñ‘Ğº Ğ½ĞµĞ±Ğ¾Ğ»ÑŒÑˆĞ¾Ğ¹, Ğ·Ğ°Ñ‚Ğ¾ ÑĞ²Ğ¾Ğ¹Â».','"Money in a pocket grows thin. Put it into business: a stall is small but your own."')end
if g.job and(h.tenure or 0)>=0 and not h.hasRec then ax('Â«ĞŸÑ€Ğ¾ÑĞ¸Ñ‚Ğµ Ğ¿Ğ¾Ğ²Ñ‹ÑˆĞµĞ½Ğ¸Ğµ Ğ¿Ğ¾ÑĞ»Ğµ Ñ‚Ñ€Ñ‘Ñ… Ğ¼ĞµÑÑÑ†ĞµĞ² Ğ¸ Ñ Ñ€ĞµĞºĞ¾Ğ¼ĞµĞ½Ğ´Ğ°Ñ†Ğ¸ĞµĞ¹. Ğ‘ĞµĞ· Ğ½ĞµÑ‘ Ğ²Ğ°Ñ ÑĞ»ÑƒÑˆĞ°ÑÑ‚ Ğ²Ğ¿Ğ¾Ğ»ÑƒÑ…Ğ°Â».','"Ask for promotion after three months and with a recommendation. Without it they listen with half an ear."')end
if a.Goods then local f=a.Goods.tip(k.cid);if f then ax(f,f)end end
local w=cH(p)if w then
local av=U((aC.meanWeeklyWage(w)or 20)*(aC.econState(w).mult or 1))ax('Â«Ğ’ Ğ³Ğ¾Ñ€Ğ¾Ğ´Ğµ '..w.ru..' Ğ¿Ğ»Ğ°Ñ‚ÑÑ‚ Ğ¾ĞºĞ¾Ğ»Ğ¾ $'..av..' Ğ² Ğ½ĞµĞ´ĞµĞ»Ñ. '..(w.now>0 and'Ğ”ĞµĞ»Ğ°ÑÑ‚ Ñ‚Ğ°Ğ¼: '..a.lower(B.product(w,1))..'Â».'or'Ğ—Ğ°Ğ²Ğ¾Ğ´Ğ¾Ğ² Ğ½ĞµÑ‚, Ğ·Ğ°Ñ‚Ğ¾ Ñ‚Ğ¸Ñ…Ğ¾Â».'),'"In '..w.en..' they pay about $'..av..' a week."')
if ah(k.slot,J(),2)==1 then as.record(w.id,'jobs',d(' $')..av..d('  ö'),k.name,false)end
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
if h.energy<4 then a.err=d('ìCJ~iØJK×S]E.');return false end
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
elseif j>=5 then l.line=d('ìiZ+QZÑ OÏ^HF÷HğÁ×TèT.');aE=4
else l.line=aV(a7.life,k);aE=j==0 and 1 or 2 end
a6(h,3,-3)elseif aq=='advice'then l.line=l.advice(k);a6(h,2,-2)elseif ac==0 then l.line=aV(a7[aq],k);a6(h,-1,1)else
local cI=aq=='gossip'and a.Events and a.Events.news
if cI and C(4)==1 then l.line=d('û÷? ')..cI..d('Â».')else l.line=aV(cs[aq],k,aO)end
if aq=='complain'then a6(h,2,-9)else a6(h,4,-3)end
end
if aE<0 then dh(k,-aE)else
local P,aH=ap.bond(k,U(aE*(1+(a.Goods and a.Goods.bonus('charm')or 0)/100)))
if not aH then a.err=d('÷SÉiäCJJr:K=ÍİGèË×S].')end
end
if aq=='gossip'and ac>0 and l.other and C(8)==1 then
for P,b in ipairs(as.contacts)do if b.name==l.other and b.cid==k.cid then b.trust=Y(0,(b.trust or 14)-3);l.said=d('Ğ S]tÁt GS,PêÔ]&Jw')..br(b.name)..d(' -3ætNö.')end end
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
local h,be=a.person,s[4]if be and(be.cash or 0)<0 and h.cash<-be.cash then a.err=d('øZ@*QKf.');return false end
return K.tx(function()local j,aO=s[2],tostring(k.tr)if s[5]and s[5]:find(aO,1,true)then j=j+3 end
if s[6]and s[6]:find(aO,1,true)then j=j-4 end
local b=as.addContact(k.name,k.role,k.cid,0)b.trust=W((b.trust or 14)+j,0,100)local dB=be and X.fx(h,be,{n=k.name,f=k.fem,c=k.cid})or''l.said=nil
l.line=l.fill(s[3],k)..' '..d('ş ')..(j>0 and'+'or'')..j..'. '..dB
l.ask=nil
return true
end)end
local function df(k)local h=a.person
if h.energy<10 then a.err=d('øT Ód 10dER.');return end
if h.learnDay==a.elapsed then a.err=d('ßCSiE~ @o.');return end
if not a.Week.spend(60)then return end
h.learnDay=a.elapsed;h.energy=Y(0,h.energy-7)local dj=V.gainCraft(h,k.craftId,k.trust>=55 and 3 or 2)local E=a.Jobs and a.Jobs.current
if E and E.craftId==k.craftId then E.weeklyPay=a.Jobs.effectivePay(h,E.basePay,k.craftId)end
ap.bond(k,5)l.said=nil
l.line=V.craftName(k.craftId)..': '..(dj or V.craftLevel(h,k.craftId))..'/100. '..({d('ûĞ Mépé+,DZSW]ü.'),d('ûĞ•ÿÁ×FĞ˜ ÿÁFõ ÊNOÏÆCTü.'),d('ûıG Ê *ià? ĞVÑG AãIü.'),d('ûĞ˜Ï? Ğ¥EFĞ­Giã+Oå,P+Oy+ü.')})[J()%4+1]
end
local function di(k)local h=a.person
if h.cash<4 then a.err=d('ø $4.');return end
if not a.Week.spend(60)then return end
h.cash=h.cash-4;h.satiety=W((h.satiety or 50)+32,0,100);h.mood=W((h.mood or 60)+7,0,100)local P,aH=ap.bond(k,13)
local cL=a.Items and a.Items.weeklyRoomRent(B.Cities()[k.cid])if cL then as.record(k.cid,'rent','$'..cL..d('/'),k.name,false)end
l.said=nil
l.line=not aH and d('Ğ•ÿÁPPhFÀ&T,îKÇpKfÆÉIØQK@.')
or({d('÷ Jjå,PêÊC&J.'),d('sÒJpPhLPJVM ÁÔE.'),d('ıQPMXJr×TS×ïIFĞ‘=öiRJA.'),d('ûìBYo? Ğ¢[LBEü.')})[J()%3+1]
end
local function dc(k)local h=a.person
if J()-(ap.helpedDay[k.name]or-99)<14 then a.err=d('Ğ­GKÇÆ[TAOÅFsÚoBÇDh=.');return end
K.tx(function()ap.helpedDay[k.name]=J();h.hasRec=true
if h.cash<15 then h.cash=h.cash+12 end
a.log(d('ş'),k.name..d(':K+ q~f[ù.'))l.said=nil;l.line=d('ûşKÇíDZó~FÃÅöCWç~üFĞ ~f[ùiAu.')
end)end
function l.give(k,m)local A,h=a.Goods,a.person
local c=aR(k)if J()-(l.gift[c]or-99)<7 then a.err=d('úO[EADhö,L+ZÑGiäOÕ.');return false end
local ac,aW=A.liking(m,k.tr)
return K.tx(function()if not A.take(m)then return false end
l.gift[c]=J()local j=ac==0 and-2 or ai(18,U((5+aW^0.5*2)*(ac==2 and 1.4 or 0.8)))local b=as.addContact(k.name,k.role,k.cid,0)b.trust=W((b.trust or 14)+j,0,100)l.list,l.said=nil,nil
l.line=l.fill(ac==2 and{'ûĞ­GjÜ? úÕ[É {+J|+J}!ü s[EC*^ATZïGLO]Ià@öæÔR.'}or ac==1 and{'û÷uÌ,ÆCGWüFs YXAT:CGW,îjTdWLKÇS.'}
or{'ûĞ...CuÌüFs[EiIöA MÑ„VZZ *ÈZä.'},k)..' '..d('ş ')..(j>0 and'+'or'')..j..'.'if a.Family and a.Family.p and a.Family.p.n==k.name and j>0 then a.Family.p.love=W(a.Family.p.love+S(j/2),0,100)end
return true
end)end
local function a5()local k,h=ap.selectedNpc,a.person
if not k or not h then a.screen='place';return end
k.trust=ap.findTrust(k.cid,k.name);k.tr=k.tr or 1
local aM=l.moodOf(k)a.header(k.name,k.age..d(' . Â· ')..k.role)
a.card(8,68,116,132)a.Face.who(11,75,1.1,k,aM==1 and 1 or aM==4 and 2 or nil)a.bold(134,72,ap.friendTier(k.trust),220,20);a.text(360,75,k.trust..'/100',106,17,true)a.box(134,100,332,12);a.ink(136,102,S(328*W(k.trust,0,100)/100),8)a.text(134,120,k.trait,332,18);a.text(134,145,d('÷ ')..L(cV[aM]),332,17)
a.text(134,170,k.place..d('zi+JP Uw')..(l.known[aR(k)]or 0)..'/5',332,16)local e=210
if l.said then e=a.wrap(l.said,e,448,22,3)+4 end
if l.line then e=a.wrap(l.line,e,448,25,l.said and 4 or 6)+4 end
if l.ask then
e=a.wrap(l.askText,Y(e+4,300),448,26,5)+10
for c,s in ipairs(aZ[l.ask][2])do a.btn(8,e,464,58,L(s[1]),function()l.answer(k,c)end);e=e+64 end
a.bottom(function()l.ask=nil end);return
end
if l.list then
local z=a.Goods.gifts()
a.bold(16,366,d('Ğ§GO[&H?'),448,20)if#z==0 then a.wrap(d('ş&HÆãSFıÑ„QVùQVULdÒÈİ[öAjí+,AòÚÔEÒC].'),396,448,25)end
for c=1,ai(8,#z)do local q=a.Items.def(z[c]);a.btn(8+(c-1)%2*236,396+S((c-1)/2)*58,228,52,d(q[2],q[3]),function()l.give(k,z[c])end)end
a.bottom(function()l.list=nil end);return
end
e=366
a.text(16,e-2,d('Ğ S],Ou:'),448,16)
for c,u in ipairs(c0)do a.btn(8+(c-1)%2*236,e+19+S((c-1)/2)*49,228,44,L(u[2]),function()l.say(k,u[1])end)end
e=e+219
local au={{d('Ğ£Ùe qï'),df},{d('úhz $4V1Ä'),di}}if a.Goods then au[#au+1]={d('s[&H...'),function()l.list=true end}end
if k.trust>=55 then au[#au+1]={d('ÀEÙOÅÿ'),dc}end
local a_=a.Family
if a_ and a_.p and a_.p.n==k.name then au[#au+1]={d('÷'),a.go('family')}elseif a_ and a_.canCourt(k)then au[#au+1]={d('÷ô[UZÂ· 2ÄV$4'),function()a_.court(k)end}end
local w=#au>4 and 152 or 228
local b_=#au>4 and 3 or 2
for c,s in ipairs(au)do a.btn(8+(c-1)%b_*(w+4+(b_==2 and 4 or 0)),e+S((c-1)/b_)*49,w,44,s[1],function()s[2](k)end)end
a.bottom(function()a.open('place',3)end)end
local cq={{{'û{h},   ö , Ñ  :  ${a}. ş  ö ö,     . õ   ü.'},
{'À&ÁîöVÁ ÕFûĞ—FõCIF${a},L CT@ÄWçFú[ÄëKçDhJ,DZéü.'},{'ûıE@pÌyYVP+i^êéJùL INFßAQN+IDT ${a}VëKçDhJ×à*örü.'}},
{{'ûĞ¥ÉØôÄÅ[^ yRUùFĞ§Å[DZóQeV DZÓFøfpW ${a}^KçDhJü.'},
{'ûĞ›KNojLRÇfVD İGÄWçA Ñ„F${a},LÉÕöFsÇàe?ü'}},{{'ûøöCÑŠYæÖFõBÅCywyoAPSEÒFúÉÓTVQZÇÈL ${a}^ ]ü.'},
{'ûÀ×@JYr,KQCA Fı HVJ+ H,DË ÇÈL ${a}^ Çü.'}},{{'ûĞ¢ÁÿBëóQFõÿ &AX,LòÔ "GETVÑGBH"FøË ÇÈL ${a}^ Êyü.'},
{'ûıBUTFşÁÍ],OGÄGÄQÁá*F${a}^ qULAÕ ÇàM,LOÅäÆR?ü'}},{{'ûÃIiC+áXfVijfCï+FsGpjf? Ğ¢NH ÊZ${a}VÜC+ü.'},
{'ûĞœfO@JCôQy^C@VjRNÔ]&w"Ğ–UÊrAAqf"FsïUV? Ğ­G ${a} ]ü.'}},{},}function l.request(b1,cz)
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
local S,ai,Y,U,W=K.math.fl,K.math.min,K.math.max,K.math.round,K.math.clamp
local d,ah=a.L,a.roll
local B,aC,as,V,X,O,a1=a.World,a.Civic,a.Know,a.Hero,a.Scene,a.Items,a.Store
local x={w={},sold={},line=nil}
a.Goods=x
local C=X.dice
local function L(M)return d(M[1],M[2])end
local function J()return a.elapsed or 0 end
local function bY()return a.year*12+a.current()end
local aa=O.catalog()local a0=#aa+1
local bD={{{'ÀEÈC ÖM'},0.4,0.5,1,0,1,1,95,{'÷ +24. Ğ˜  ö'},{k='now',fx={satiety=24,mood=3},risk={9,{health=-5,energy=-10},{'ßàMdYC*ÍAuFĞ–]İÏ.'}}}},
{{'ıÁ '},0.7,0.8,2,0,1,1,55,{'÷ +38,  :  -3'},{k='now',sea=true,fx={satiety=38,energy=-3,mood=2}}},{{'Ğ'},1.0,1.4,4,1870,1,2,45,{'Ğ— +2,  +4. ø  '},{k='now',south=true,g=1,like='136',fx={health=2,mood=4,satiety=8}}},
{{'ıÑ„  Á'},0.2,0.3,3,0,1,2,70,{'Ğ‘ +16,  +5'},{k='now',g=1,like='2456',fx={energy=16,stress=5}}},{{'Ğ¢ '},0.1,0.2,2,0,1,1,70,{'øN -9VWUAñ:dEH -3'},{k='now',g=1,like='14',fx={stress=-9,energy=-3}}},
{{'ıEMêÑ„Q'},0.4,0.8,4,1860,1,2,75,{'ş . Ğ˜ :  +7'},{k='now',g=1,like='1356',fx={mood=7,satiety=8},risk={12,{health=-2,stress=4},{'Ğ—^UPC.'}}}},
{{'ĞœÁ  '},0.9,0.7,4,0,1,1,50,{'Ğ— +3,  +10. Ğ¥ '},{k='now',g=1,like='1246',fx={health=3,satiety=10}}},{{'Ğ‘ '},1.2,1.0,5,0,1,2,65,{'ø -12,  +8,  -2'},{k='now',g=1,like='1356',fx={stress=-12,mood=8,health=-2,energy=-6}}},
{{'ıqM^GM'},0.8,0.7,3,0,1,1,70,{'øN -20VÚEZ-4FĞ£ECT'},{k='now',g=1,like='25',fx={stress=-20,mood=6,health=-4,energy=-14},risk={18,{cash=-3,fame=0,mood=-8},{'ßEÆ^Wr L $3.'}}}},
{{'Ğ¢  '},0.2,0.3,3,0,1,1,80,{'øN -10VÚEZ-3'},{k='now',g=1,like='26',fx={stress=-10,health=-3}}},{{'ı '},1.6,3.0,14,0,2,1,70,{'À~ yã^ 15%FÀNöDhö '},{k='keep',on='feet',n=45,start={stress=4,energy=-4},made={11}}},
{{'Ğ¢Á Á'},0.5,1.2,6,0,2,1,60,{'Ğ—Å qZÌyQFĞ›G yodKY'},{k='keep',on='under',n=30,made={8,9,28,29}}},{{'Ğœ '},0.3,4.0,9,0,2,2,55,{'ú +10%. Ğ•Á  '},{k='keep',on='head',n=40,g=1,like='56',charm=10,lose={5,{'õQNèNA LiÁAÆ.'}},made={9}}},
{{'Ğ¨Á~BYG'},0.1,0.2,8,0,2,2,45,{'ú +6%,  '},{k='keep',on='neck',n=50,g=1,like='1356',charm=6,made={28,9}}},{{'Ğ—'},0.6,1.5,4,0,2,1,75,{'øN -1ADhöFĞ›öoPØ@HeAÔR'},{k='keep',n=50,wk={stress=-1},lose={8,{'Ğ—PØeAÄèÓäFĞ• * Í.'}}}},
{{'Ğ‘YB+Û'},0.1,0.8,3,0,2,1,55,{'õ   +4  ö'},{k='keep',on='head',n=24,hot=true,wk={energy=4},zone=3}},{{'şLJPÒ~W'},0.2,0.2,7,1860,2,2,60,{'ú +12%, 10 . Ğ§ö  '},{k='keep',n=10,g=1,like='1356',charm=12}},
{{'Ğ‘&fË^Ì'},0.3,0.4,5,0,2,1,65,{'÷ +2. Ğ˜ '},{k='keep',n=35,job=2,bad={8,{health=-1,mood=-2},{'sqXJr,OMCJÉÒH Í.'}}}},
{{'Ğ“'},1.8,8.0,16,0,3,2,45,{'ø +3  ö,  . ÷ '},{k='keep',music=true,n=200,wk={mood=3,stress=-2},bad={10,{stress=5},{'÷hORåJA *FsGÆA *.'}},made={24}}},
{{'Ğ“Ñ„'},7.0,20.0,34,1898,3,2,45,{'ş:  +4,  $0.5'},{k='keep',n=250,home=true,wk={mood=4,stress=-2,cash=-0.5}},1965},{{'Ğ Á'},5.0,14.0,30,1926,3,1,55,{'ş:  +3. ø:  +1'},{k='keep',n=250,home=true,wk={mood=3,stress=1},made={7,2}}},
{{'Ğ¢'},14.0,60.0,85,1951,3,2,60,{'ş:  +5,  -3'},{k='keep',n=300,home=true,wk={mood=5,energy=-3}}},{{'Ğ¨ç+jM'},9.0,25.0,38,1870,3,1,50,{'şÛw$2.5ADhöVÌEH -4'},{k='keep',n=260,home=true,wk={cash=2.5,energy=-4},craft={2,12},made={8,28}}},
{{'Ğ¨'},0.8,1.5,6,0,3,1,55,{'øN -2ADhöFÀEÖ@HPT'},{k='keep',n=150,g=1,like='246',wk={stress=-2},bad={10,{mood=-3},{'ĞœAC ÓÚŞ qÁMñ[.'}},made={24}}},
{{'Ğ¤'},1.1,1.6,32,1895,3,2,40,{'÷:  +2, $1  ö, Á'},{k='keep',n=180,wk={mood=2,cash=1},craft={23,5},lose={1,{'Ğ¤GIiIJFõOAò,îòdiAI.'}}}},
{{'À'},2.0,5.0,8,1893,3,1,65,{'şÛw[KÍy^ $1ADhöFĞ‘@Q,ğQ'},{k='keep',n=120,home=true,wk={cash=1},bad={3,{health=-7,stress=8},{'À&ğÎFĞ‘EŞIRÁ.'}},made={16,15}},1975},
{{'Ğ¤ÕAÔ'},3.0,10.0,4,0,3,1,55,{'ş:  +1. ÷  '},{k='keep',n=120,home=true,g=1,like='14',wk={mood=1},lose={2,{'Ğ¤ÕCE JHFĞ“],L-XC]MFĞ˜JL-XAu.'}}}},
{{'ı  '},3.2,9.0,2,0,3,1,40,{'ø -3,  +3. Ğ•  $0.7  ö'},{k='keep',n=500,g=1,like='14',wk={stress=-3,mood=3,cash=-0.7},bad={9,{energy=-5,mood=1},{'ıA &ÄuîàğUPAT.'}},lose={1,{'ıiÁOKYFı[ANÁe,ÆCMX.'}}}},
{{'ßÇËZu'},0.1,0.1,24,1905,3,2,50,{'÷ +3,  -1. Ğ›ö '},{k='keep',on='wrist',n=220,g=1,like='256',job=3,wk={stress=-1},lose={2,{'õ GCEJV~GÖÄuFĞ§uiäDZW.'},city=2},made={14}}},
{{'Ğ£'},1.0,3.0,5,0,3,1,65,{'Ğ£ :  +12  ö,  -2'},{k='keep',n=70,water=true,wk={satiety=12,stress=-2},bad={12,{mood=-2},{'sÛJCFĞ›FÀE GZ y.'}}}},
{{'Ğ ÛA Á GÛ'},1.5,2.0,5,0,4,1,70,{'ø +5  , '},{k='keep',n=3,g=1,like='134',wk={mood=5,stress=-3,energy=-4},made={23}}},{{'÷ÌU ÜÚG'},0.3,0.3,3,0,4,1,60,{'Ğ¨ ö ÿ: +20%. Ğ— 12  ö'},{k='keep',n=12,g=1,like='35',joke=20,made={23}}},
{{'÷Åo=CãG]['},0.6,0.8,7,0,4,1,55,{'Ğ£Á +1  ö, 12 . Ğ‘ -3'},{k='keep',n=12,wk={energy=-3},craft={11,1},made={23}}},{{'şÛU yãU'},0.9,1.0,8,0,4,1,55,{'Ğ›  +1, 12 . ø   Á'},{k='keep',n=12,wk={stress=2},craft={12,1},made={23}}},
{{'÷]p~T'},1.4,1.5,12,0,4,2,45,{'À +1  ö, 14 . Ğ£'},{k='keep',n=14,wk={mood=-1,stress=-1},craft={14,1},made={23}}},{{'s@f+æUí'},0.7,0.9,5,0,4,1,60,{'ı +1,  +4  ö. Ğ‘ö '},{k='keep',n=14,g=1,like='135',wk={satiety=4},craft={20,1},bad={10,{health=-2,satiety=-5},{'÷Oî] qùèWrOÓEUH.'}}}},
{{'Ğ£ãUáy&M'},0.8,1.0,9,1895,4,2,45,{'Ğ­ +1  ö, 12 . Ğ‘Á '},{k='keep',n=12,craft={17,1},wk={energy=-2},bad={8,{health=-3},{'ìİNJ YP^äU JT.'}},made={23}}},
{{'ÀÊ]o='},0.3,0.4,3,1850,4,1,65,{'Ğ uM@QPKñhUÔE['},{k='now',fx={mood=2},guide=true}},{{'ĞœRItGI Ğ¤WM'},0.3,0.3,4,0,5,1,70,{'Ğ— +8  -6. ş   '},{k='now',fx={health=8},risk={45,{health=-14,mood=-4},{'ĞœRIPMXYræI~FĞ¥EÍ,CG~.'}}},1962},
{{'õ'},0.1,0.1,6,1936,5,1,70,{'Ğ— +1  ö, 6 '},{k='keep',n=6,wk={health=1}}},{{'Ğ  '},0.4,0.4,3,1840,5,1,65,{'Ğ— +1,  -2, 5 '},{k='keep',n=5,wk={health=1,mood=-2},sea=true}},
{{'Ğ£~o=ËZMJ'},0.1,0.1,5,1860,5,1,70,{'øN -25VÌEH -12'},{k='now',fx={stress=-25,energy=-12}}},{{'sEdER'},0.1,0.1,6,1890,5,2,45,{'Ğ‘ +35,   -5,  +10'},{k='now',fx={energy=35,health=-5,stress=10}}},
{{'Ğ‘  '},0.3,0.6,4,1865,5,1,80,{'Ğ— +5. Ğ©:  -1'},{k='now',fx={health=5,mood=-1},made={10}}},{{'Ğ ÌàBNåÈ'},0.2,0.3,2,0,6,1,80,{'Ğ¤ãÈ Ç:DN -2ADhöV12Dh='},{k='keep',on='hands',n=12,hands=true,wk={stress=-2,energy=2}}},
{{'ı Ñ„'},0.4,0.4,6,1900,6,1,60,{'øö  '},{k='keep',n=60,safe=true,made={7}}},{{'Ğ¢'},0.8,1.3,7,1907,6,1,60,{'õ   +5  ö. Ğ‘Á'},{k='keep',n=80,cold=true,wk={energy=5},lose={4,{'Ğ¢NÅ ÎLÎ&FĞ­GdJ SOhUCW@.'}},made={22,16}}},
{{'Ğ‘ ù'},0.3,2.0,2,0,7,1,70,{'s[EFĞ§ëDhöpQ'},{k='gift',n=1,g=1,like='1356',warm=true}},{{'Ğ˜'},0.5,1.2,4,0,7,1,60,{'ş :  +6. õ   '},{k='now',g=1,like='15',kids=6,fx={mood=3},made={13,24}}},
{{'Ğ¤Ñ„E@ÄM'},0.3,0.6,7,0,7,2,45,{'s[EKC]FĞ¥ÇM'},{k='gift',n=150,g=1,like='146',lose={2,{'Ğ§M×Yr^CuHFĞ§Á,ÆT.'}},made={17,25,16}}},
{{'÷ë+dE'},0.1,0.1,30,0,7,2,40,{'ş . ú +8%. Ğ— '},{k='keep',on='pin',n=400,g=1,like='1356',charm=8,keepPrice=true,lose={2,{'Ğ‘E×RÎYrFĞ˜J Á×RÎJ.'},city=2},made={5}}},
{{'Ğ›ëËdQ'},0.0,0.0,2,1860,7,1,80,{'ìÖ@QòChÅFúTñh'},{k='now',lottery=true,fx={}}},{{'ÀåËBU'},0.5,0.6,3,0,7,1,100,{'ĞœR+ÔÚHFõKÇÔE[tEä'},{k='now',g=1,like='135',here=0,fx={satiety=16,mood=6}}},
{{'Ğ“J+CôR=M'},0.2,0.3,2,0,7,1,100,{'ĞœR+ÔÚHF÷h ÁDZö'},{k='gift',n=200,g=1,like='35',here=1}},{{'ı '},1.5,1.6,5,0,7,1,100,{'Ğœ . ÷ +45, '},{k='now',g=1,like='126',here=2,fx={satiety=45,mood=-1,health=1}}},
{{'ıÇäTAEU'},0.1,0.2,9,0,7,1,100,{'Ğœ . ú +8%'},{k='keep',on='neck',n=60,g=1,like='1456',charm=8,here=3}},{{'Ğ  '},0.6,1.0,8,0,7,1,100,{'ĞœR+ÔÚHFĞœRIDIoe'},{k='gift',n=300,g=1,like='246',here=4}},
{{'Ğ“Ëd=X'},0.4,0.4,6,0,7,1,100,{'Ğœ . Ğ— +4,  -8, '},{k='now',g=1,like='256',here=5,fx={health=4,stress=-8,energy=-5}}},{{'õ '},0.5,1.2,10,0,7,1,100,{'Ğœ . Ğ— ,  +4%'},{k='keep',on='neck',n=80,g=1,like='14',charm=4,warmth=true,here=6}},
{{'÷YTî'},0.2,0.2,7,0,7,1,100,{'ĞœR+ÔÚHF÷hUi@óQ'},{k='keep',n=200,g=1,like='25',safe=true,here=7}},{{'õfLjEÈ'},0.8,0.8,4,0,7,1,100,{'Ğœ . ø +8,  +12'},{k='now',g=1,like='13456',here=8,fx={mood=8,satiety=12}}},
{{'Ğ¥ÇØ=Ë '},1.1,1.0,12,0,7,1,100,{'ĞœR+ÔÚHFĞ‘ÿATBWÓ'},{k='keep',n=300,g=1,like='36',here=9,wk={mood=1},bad={6,{stress=4},{'õ qOMXWrAZJùFĞ£ØW.'}}}},
}local A,bE={},{}for P,j in ipairs(bD)do
local m=#aa+1
aa[m]={m,j[1][1],j[1][2],j[2],j[3],j[4],j[5],j[6]==1 and 1 or j[6]==5 and 7 or 3,nil,j[11]}j[10].dep,j[10].class,j[10].seen=j[6],j[7],j[8]A[m]=j[10];bE[m]=j[9];O.SLOT[m]=j[10].on
end
x.G,x.first=A,a0
local cW={1,5,2,2,3,4,6,6,6,3,6,6,6,6,5,5,2}local ch=#bD
bD=nil
local cR={{'Ğ•'},{'ú'},{'ş'},{'ı'},{'Ğ'},{'ş'},{'À'},{'÷ '}}function x.dep(m)return A[m]and A[m].dep or cW[m]end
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
local R=a1.swapActiveTown(t)local av=x.payout(p,m)if(R.cash or 0)<av then return false,d('õòZYÈDQKf')end
return K.tx(function()if m==1 then h.rations=h.rations-1 elseif m==2 then h.meds=h.meds-1 elseif m==7 then h.tent=false
else x.take(m)end
h.cash=h.cash+av;R.cash=R.cash-av;R.stock[m]=(R.stock[m]or 0)+1;R.dirty=true
return true
end)end
local c2=O.buy
function O.buy(t,m,bK)local dr=not bK and O.canWear(m)local Z,aS=c2(t,m,bK)if Z and dr then O.tidy();a.err=d(aa[m][2],aa[m][3])..d('wÕyTLCI^ÒG,CMC]Ì+.')end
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
if f.fx.satiety and h.satiety>=96 and not f.fx.mood then a.err=d('õ .');return false end
return K.tx(function()
x.take(m)local p=''if f.lottery then
local T=C(1000)local cc=T<=2 and 250 or T<=12 and 40 or T<=50 and 10 or T<=143 and 3 or 0
p=cc>0 and X.fx(h,{cash=cc,mood=cc>=10 and 12 or 5},{})..d(' ø !')or X.fx(h,{mood=-1},{})..' '..({d('ĞœÅFÃGdÛí ÓE.'),d('øZ@ÏWPT ùÑ„ÖFıLğ.'),d('ìIdQCI@ŞAÍS.')})[C(3)]
else
p=X.fx(h,f.fx,{})if f.risk and C(100)<=f.risk[1]then p=p..' '..X.fx(h,f.risk[2],{})..' '..L(f.risk[3])end
if f.kids and a.Family then local j=0;for P,c in ipairs(a.Family.atHome())do c.bond=W(c.bond+f.kids,0,100);j=j+1 end;if j>0 then p=p..d(' şQAAG.')end end
if f.guide then
local z,g,e={},B.xy(a.hero)for v,b in ipairs(B.Cities())do if not b.ghost and b.cells[1]and b.cells[1]~=a.hero and not as.visited[v]then local s,D=B.xy(b.cells[1]);z[#z+1]={math.abs(s-g)+math.abs(D-e),v}end end
table.sort(z,function(s,D)return s[1]==D[1]and s[2]<D[2]or s[1]<D[1]end)
for c=1,ai(2,#z)do
local b=B.Cities()[z[c][2]]as.record(z[c][2],'jobs',d(' $')..U((aC.meanWeeklyWage(b)or 20)*(aC.econState(b).mult or 1))..d('  ö'),d('Ê]o='),false)as.record(z[c][2],'rent','$'..O.weeklyRoomRent(b)..d('/'),d('Ê]o='),false)
p=p..(c==1 and d(' Ğ—: ')or', ')..B.title(b)end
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
return ai(j,30)end
function x.has(bg)for m,u in pairs(O.bag)do if u>0 and A[m]and A[m][bg]then return true end end return false end
function x.liking(m,aO)local f=A[m]return f.like and f.like:find(tostring(aO),1,true)and 2 or(m+aO)%5==0 and 0 or 1,aa[m][6]
end
function x.gifts()local z={};for m,u in pairs(O.bag)do if u>0 and A[m]and A[m].g then z[#z+1]=m end end;table.sort(z,function(s,D)return aa[s][6]==aa[D][6]and s<D or aa[s][6]>aa[D][6]end);return z end
function x.tip(t)local p=B.Cities()[t]
for P,q in ipairs(aa)do
local f=A[q[1]]if f and f.here==t%10 then return d('ûĞ‘ , : '..a.lower(q[2])..'. õ      ü.')end
end
end
local dG={}function x.week(h,cG)local bh,ae,bb=dg(),{mood=0,stress=0,health=0,energy=0,cash=0,satiety=0},{}local p=B.city(a.hero)local cD,r=a.heat(a.hero),a.current()local E=a.Jobs and a.Jobs.current
for m=a0,#aa do
local f=A[m]
local ag=f.k~='now'and dF(m,bh)if ag then
local dm=not(f.hot and cD<24)and not(f.cold and cD>0)and not(f.hands and not(E and(E.load or 1)>=2))and not(f.water and not(p and ca(p)))and not(f.home and not bh)if dm then
for c,M in pairs(f.wk or{})do ae[c]=ae[c]+M end
if f.craft and(f.craft[2]<=2 or J()%(f.craft[2]*7)<7)then bb[#bb+1]=f.craft[1]end
if f.bad and C(100)<=f.bad[1]then X.fx(h,f.bad[2],{});a.log(d('õÿ'),L(f.bad[3]))end
end
if ag=='bag'then
local da=f.lose and C(100)<=f.lose[1]and not(f.lose.city and(not p or p.class<f.lose.city))and not(a.jailed and a.jailed())
if da then x.take(m);a.log(d('õÿ'),L(f.lose[2]));if cG then cG.note=L(f.lose[2])end
else
x.w[m]=(x.w[m]or f.n or 50)-1
if x.w[m]<=0 then
x.take(m)a.log(d('õÿ'),d(aa[m][2],aa[m][3])..(f.dep==4 and d(':İà*TLŞ[Tñh.')or m and f.warm and d(': .')or f.dep==5 and d(':p~àWr.')or d(':ŞWC]Á.')))
end
end
end
end
end
h.mood=W((h.mood or 60)+W(ae.mood,-5,7),0,100);h.stress=W((h.stress or 0)+W(ae.stress,-7,5),0,100)if ae.health>0 then V.heal(h,ai(2,ae.health))end
h.energy=W(h.energy+W(ae.energy,-8,8),0,100);h.satiety=W((h.satiety or 50)+W(ae.satiety,0,14),0,100)
local b=ae.cash+(x.cents or 0)local cQ=b>=0 and S(b)or-S(-b)x.cents=b-cQ;h.cash=Y(0,h.cash+cQ)for c=1,ai(2,#bb)do if V.craftLevel(h,bb[c])<45 then V.gainCraft(h,bb[c],1)end end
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
function x.buyUsed(t,af)local h,q,f=a.person,aa[af.id],A[af.id]if h.cash<af.pr then return false,d('øZ@*QKf')end
if(O.bag[af.id]or 0)>0 then return false,d('Ğ¢MAÿiAuiZH.')end
if not f.home and not O.canWear(af.id)and(V.curWeight(h)+q[4]>V.maxWeight(h)or V.curVolume(h)+q[5]>V.maxVolume(h))then return false,d('øOïÿQeAdí.')end
return K.tx(function()h.cash=h.cash-af.pr;x.sold[af.key]=1
if f.home then local R=a1.swapActiveTown(t);R.locker[af.id]=(R.locker[af.id]or 0)+(af.dud and 0 or 1);R.dirty=true
elseif not af.dud then O.bag[af.id]=1;x.w[af.id]=Y(4,S(f.n/2))end
a.err=af.dud and d('şÛAÿ×@JYr^ÄR,èÁ^ JUFÀE[ùiäÆ^Ï.')or f.home and d('ıyTLŞIyT^ IÜUZ(ûĞ–=Áü).')or d('sçWwÿÁOo.')
return true
end)end
local function dv()local t,p,h=B.S(a.hero),B.city(a.hero),a.person
if not t or not p then a.screen='place';return end
local R=x.restock(a1.swapActiveTown(t))a.header(d('Ğœ'),d('Ğ‘ ')..V.curWeight(h)..'/'..V.maxWeight(h)..d(' , ')..V.curVolume(h)..'/'..V.maxVolume(h)..d('  Â·  $')..(R.cash or 0))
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
a.wrap(p.ghost and d('sÈBRwG@Cö[Æt].')or d('õáGjeùZÒrBGFøè]BN]SÄYVAKÇSÔEÒOÈKÇ.'),190,444,26)
end
local s,D=a.pager(634,#bv,5)for c=s,D do
local e=162+(c-s)*93
a.card(8,e,464,88)if x.d==8 then
local af=bv[c];local q=aa[af.id]a.bold(16,e+5,d(q[2],q[3]),300,19);a.text(318,e+7,d(' $')..O.localPrice(p,q),146,16,true)a.text(16,e+28,O.note(af.id),446,16)
a.text(16,e+58,d('Nó+V íIÏ'),320,16)a.btn(344,e+46,126,40,d('ı $')..af.pr,function()local Z,r=x.buyUsed(t,af);if not Z then a.err=r end end)else
local q=bv[c];local m=q[1]local b0,bx,bs,f=O.localPrice(p,q),R.stock[m]or 0,O.hasItem(m),A[m]
local dA=f and(b0<=q[6]*0.8 and d('zKÁÍ]')or b0>=q[6]*1.25 and d('ztES'))or''a.bold(16,e+5,d(q[2],q[3]),270,19)a.text(288,e+7,q[4]..d('  Â· ')..q[5]..d(' ')..dA,178,16,true)a.text(16,e+28,O.note(m),446,16)
local bu=bs and f and f.n and x.w[m]a.text(16,e+58,(bx>0 and bx..d(' .')or'')..(bu and d(' . ')..bu or bs and(O.worn(m)and d('^ÒG')or d(' '))or''),120,16)local cJ=f and f.k=='now'if bs and cJ then a.btn(138,e+46,100,40,d('À&ïUH'),function()x.use(m)end)
elseif bx>0 and not q[9]and not cJ then
a.btn(138,e+46,100,40,d('ø '),function()local Z,aS=O.buy(t,m,true);a.err=Z and d('ıyTLŞIyT^ IÜUZ(ûĞ–=Áü).')or aS
end)end
if bs and not q[9]then a.btn(241,e+46,114,40,d('À $')..x.payout(p,m),function()local Z,aS=O.sell(t,m);a.err=not Z and(aS or d('ø .'))or nil end)end
if bx>0 then a.btn(358,e+46,112,40,d('ı $')..b0,function()local Z,aS=O.buy(t,m,false);if not Z then a.err=aS end end)end
end
end
a.bottom(a.go('place'))end
local function bk()x.w,x.sold,x.cents,x.d,x.line={},{},0,1,nil end
K.reg('goods',{reset=bk,week_end=x.week,extra=function()local o={};for c in pairs(x.sold)do o[#o+1]=c end;return{w=x.w,s=o,c=U((x.cents or 0)*100)}end,setExtra=function(g)bk();x.w=g.w or{};for P,c in ipairs(g.s or{})do x.sold[c]=1 end;x.cents=(g.c or 0)/100 end,
screens={shop=dv},})
end
do
local a=K.V
local S,ai,Y,U,W=K.math.fl,K.math.min,K.math.max,K.math.round,K.math.clamp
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
local ba={{{'ßEËBU'},0,2100},{{'õ=L EÛ'},0,1950},{{'şÓ]PR'},1850,2100},{{'ş'},1917,2100},{{'Ğ¢'},1905,2100},{{'Ğ --'},1955,2100},{{'Ğ '},1955,2100},{{'Ğ­yE+jM'},1980,2100},
}local bA={{''},{''},{''},{''},{''},{''},{''}}local cm={{''},{''},{''}}local bC={{'Ğ¢&ÄÅ[+'},{'sU I@'},{'÷NËAQN'},{'ĞœhËÄU'},{'÷ '},{'Ğ›ËCGÖ'},{'õGEKU'},{'ÃuTÉÓ'},{'Ğ  '},{'sËAS'}}
local cu={{'À'},{'Ğœ'},{'÷'},{'ø'},{'Ğ‘'},{'÷'},{'õöÁ'},{'Ğ§'},{'÷'},{'À'}}
local cv={{''},{''},{''},{''},{''},{''},{''},{''},{'Ñ„'},{''},{''},{''}}
local aw={{{'ßiJùV Ñ„*+'},40,0,30,1,0},{{'ıÑ„'},70,3,90,1,0},{{'ı'},220,18,75,2,18},{{'Ğ¢'},700,80,50,3,40},{{'÷'},4000,350,25,3,70},}G.HALL=aw
function G.fame()local s,D=0,0
for c,p in ipairs(B.Cities())do if not p.ghost then s=s+(i.pop[c]or 0)*p.class;D=D+100*p.class end end
return D>0 and U(s/D*100)or 0
end
function G.rank(ak)ak=ak or G.fame()return ak>=60 and d('')or ak>=35 and d('Á')or ak>=15 and d('@ +öAæI')or ak>=4 and d('ïRËZöù')or d('@OMDZ+ö')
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
local function b6(j)local h=a.person;if h.energy<j+5 then a.err=d('øQCF÷+åYŞÚUÊ.');return true end end
function G.start(bZ,R)return K.tx(function()i.on=true;i.name=bZ;i.st=R;i.day=J()if aX()<8 then V.gainCraft(a.person,ay,8)end
a.log(d('Ğœ'),d('õ   ù   û'..bZ..'Â».'))
if a.Past then a.Past.add(d('À : û'..bZ..'Â».'))end
return true
end)end
function G.rehearse()if i.reh==J()then a.err=d('ßCS @o:ñhiäCå.');return false end
if b6(14)then return false end
if not bH.spend(120)then return false end
return K.tx(function()local h=a.person
i.reh=J();h.energy=h.energy-14
V.gainCraft(h,ay,aX()<50 and 2 or 1)i.tie=a4(i.tie+5+C(4));bj(1)for P,r in ipairs(i.m)do if C(3)==1 then r.s=a4(r.s+1)end end
a.err=#i.m==0 and d('ìLIJK@ÄuFıMPØYrtêù.')or d('÷ ')..i.tie..'.'return true
end)end
function G.compose(c)if b6(18)then return false end
if i.wr and J()-i.wr<6 then a.err=d('÷W@ÆLFø@BèÁÄëKÜw').. 6-(J()-i.wr)..'.';return false end
if not bH.spend(180)then return false end
return K.tx(function()local h=a.person
h.energy=h.energy-18;i.wr=J()local p=L(cu[C(#cu)])..' '..L(cv[C(#cv)])local dw=math.abs((h.mood or 60)-55)/15+(h.stress or 0)/40
local u=W(U(1+aX()/16+(h.stats[4]+h.stats[6])/6+dw+C(4)-3),1,10)
if#i.songs>=8 then local w=1;for v,o in ipairs(i.songs)do if o.q<i.songs[w].q then w=v end end;table.remove(i.songs,w)end
i.songs[#i.songs+1]={t=p,k=c,q=u,h=0}V.gainCraft(h,ay,1)a.err='Â«'..p..'Â»: '..(u>=9 and d('ZXÅåJVOGOEJ ÿÁ×.')or u>=6 and d(' .')or u>=4 and d(' .')or d('ÁOÁ G=~jÛ.'))
a.log(d('Ğœ'),d('ø  ')..'Â«'..p..'Â».')return true
end)end
function G.people(t)local aU,bi={},a.year*12+a.current()for c=1,3 do
local o=t*71+c*13
local ak=ah(o,bi,2)==1
local j=L((ak and{{'ú'},{'ø'},{'Ğ '},{'õ'}}or{{'Ğ“'},{'Ğ'},{'Ğœ'},{'Ğ‘'}})[ah(o,bi+3,4)])..' '..L(({{'Ğ¨'},{'Ğ“'},{'Ğ›'},{'õ'},{'Ğ‘'},{'÷'}})[ah(o,bi+4,6)])
local cC;for P,r in ipairs(i.m)do if r.n==j then cC=true end end
if not cC then aU[#aU+1]={n=j,f=ak,i=ah(o,bi+1,#bA),s=15+ah(o,bi+2,60),h=70,c=t}end
end
return aU
end
function G.hire(r)if#i.m>=4 then a.err=d('õuiäBÊEFĞ¨GÆAyQ^ Ñ„.');return false end
if r.s>35+G.fame()and r.s>aX()+25 then a.err=d('û÷Aé? ı[-UFı[PAuiü.');return false end
return K.tx(function()i.m[#i.m+1]=r;i.tie=Y(5,i.tie-12);a.err=r.n..d(' ÊNCAé.');a.log(d('Ğœ'),a.err);return true end)
end
local function bU(c,cb)local r=table.remove(i.m,c);i.tie=Y(5,i.tie-10);a.log(d('Ğœ'),r.n..': '..cb);return r end
function G.fire(c)return K.tx(function()bU(c,d('IØJr.'));bj(-6);return true end)end
local a8={
{{'õİÓZäBFıG-GCC.'},1},{{'Ğ¢öA *VöRICà*QAïRCDé.'},1},{{'ÀÖèôÎJrdJäF÷*&A qH C .'},2},
{{'ÃèÏ,CTtOæÖÍ.'},2},{{'ıG-GCÅ&^ÄuFĞ•SñhCÅ&^ SÄu.'},3},{{'ÀJM×@QOGWFsGWBI[ ÓE,îğÁ ä.'},3},
{{'÷ íÁÈæ&åwûĞ ÒÉ *^àJr?ü ÷ï.'},4},{{'suCQFÃ oL ÁVGÉCMQ.'},4},
{{'Ğ¢qö CöFß@UÆO,îOö.'},5},{{'ÀN èÁCBYMGFßDÁCEMLAÍBU.'},5},
}local ci={{'Ğ‘RÇö,L Eã'},{'ĞœhfÎö,ASW'},{'÷'},{'sS]&HCpW'},{'Ğ“ö ö'}}local cS={{'s Óo ÓTFĞ‘Ñ„Qàù *ùQCPQoy.'},{'ßOhÜîÊDGDZWQ:deCÎH.'},{'Ğ§upFsGW Gä.'},{'Ğ¥Ó,OG Ï+,OGPUA.'},{'söğFìİGKNoZéEÑ„.'}}
local a7={{'Ğ‘RIÉYdRqZXY.'},{'ĞœhfTF÷J~FıG-G ÎA G+=TR.'},{'÷WOIôWr GVG SLI.'},{'Ğ¨MtYtBGS [L *PØYr.'},{'Ğ“YÎöBöLRIÏJÆAq.'}}
function G.halls(t)local p=B.Cities()[t];local aU={}for c,y in ipairs(aw)do if p.class>=y[5]then aU[#aU+1]=c end end
return aU
end
function G.crowd(t,c)local y,h=aw[c],i.pop[t]or 0
local b2=c==1 and 0.5 or W(0.3+h/100*0.8-(c-2)*0.07,0.06,1)if i.last[t]and J()-i.last[t]<28 then b2=b2*0.45 end
local p=B.Cities()[t]return Y(3,ai(y[2],U(y[2]*b2),U((p.live or p.pop)*0.25)))end
function G.play(c)local h,t=a.person,B.S(a.hero)if not t or B.Cities()[t].ghost then return false end
local y=aw[c]if#i.songs<2 then a.err=d('øË ÓdKçC]BU.');return false end
if i.last[t]and J()-i.last[t]<3 then a.err=d('ĞÑ„ ÿÁÆÉJFşZSEBÇKÜLJ óÊAKÇS.');return false end
if(i.pop[t]or 0)<y[6]then a.err=d('÷ö[  ÊV~SAÔEZ+ö:DT ')..y[6]..d(',   ')..S(i.pop[t]or 0)..'.';return false end
if h.cash<y[3]then a.err=d('Ğf[CGo ')..a.dollars(y[3])..'.';return false end
if(a.hour or 8)>19 then a.err=d('sT:BJMiäCo.');return false end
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
K.tx(function()if s==5 then if f.big then a.err=d('Ğ“YÎöBöCSiäLIJ.');return false end;f.big=true end
local y,aD,aY=G.effect(s)if f.air+aD<0 then f.say=d('÷DZ@ÏW:CJr^CNhÜLtIJCG.')elseif aY then f.say=L(cS[s])elseif y>4 then f.say=d('Ğ¥WöAJ].')else f.say=L(a7[s])end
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
if a.Past then a.Past.add(d('Ğ“REJ:BHÔEÚpPÎOÕ.'))end
end
a.log(d('ıù'),B.title(B.Cities()[f.c])..', '..a.lower(L(y[1]))..d(':  ')..f.n..', +'..a.dollars(bX)..'.')
bH.spend(180)end
return true
end)end
function G.record()local o,h=aJ(),a.person
if a.year<1900 then a.err=d('ÀYRT ÿÁÆèÛJFÃGBUOö^iJù.');return false end
if#i.songs<4 then a.err=d('şBYRÈDËÄQqBU.');return false end
if i.rd and J()-i.rd<120 then a.err=d('ÀEYBYRM ÿÁÆPRYFşÜtî]w').. 120-(J()-i.rd)..'.';return false end
if h.cash<60 then a.err=d('÷  $60.');return false end
if B.city(a.hero).class<2 then a.err=d('÷ H G=~AÔE[.');return false end
return K.tx(function()h.cash=h.cash-60;i.rd=J()local u=0;for P,g in ipairs(i.songs)do u=u+g.q end;u=u/#i.songs*0.5+aK()*0.5
i.recs[#i.recs+1]={t=o.t,q=U(u*10),w=40}
if#i.recs>4 then table.remove(i.recs,1)end
a.err=d('À û')..o.t..d('üÉYFşÓLÁòöDhö,OM ÁO.')a.log(d('Ğœ'),a.err);return true
end)
end
local function aB()return i.m[1]and i.m[C(#i.m)]end
X.ext.pop=function(P,M)local b=B.S(a.hero);for c in pairs(i.pop)do a3(c,M)end;if b then a3(b,M)end;return d('Ğ˜çRTH Ç ')..(M>0 and'+'or'')..M..'.'end
X.ext.band=function(P,M)bj(M);i.tie=a4(i.tie+S(M/2));return d('ßRE Ç ')..(M>0 and'+'or'')..M..'.'end
X.add({bd_fight={group=true,t={'÷P^@U'},x={'{n}Cà*QVG^ Ñ„ZÑ„éJ^ÚBHO Ñ„oFĞ¤éJi {g}VIïQe,^DÎöd.'},o={
{{'ÀHO Ñ„o'},{band=10,mood=-3},{'ĞÑ„C*YKJÜV ÇKÇÜ.'}},{{'ÀH G=~^@U'},{band=-8,pop=2},{'úÒJrğOEÎFĞ­G GZhR].'}}}},
bd_fan={t={'À'},x={'ú ÓopAé QÔEOV+QğCW@LOIQVJÉPQr.'},o={{{'õHîÙLRÇf'},{pop=3,energy=8},{'úîodëTL×M@QPAuğAXY.'}},
{{'sHòGÕ'},{pop=1,mood=8},{'úOE^Hwû÷W@^AGECEANËü.'}}}},bd_crit={t={'ı'},x={'õ íQBwûĞœMCïWPÌJrd *Y*üFsrÆIÌà@.'},o={
{{'ßå*HáG^ Ñ„Í'},{pop=4,mood=10},{'ßEOÁİNÙ JT.'}},{{'Ğ QE@H^W'},{energy=-18,stress=5,muz=4},{'ı&ÏèÁCT@LpòI[.'}}}},
bd_lost={t={'Ğ§Å[d ÇÈ'},x={'Ğ˜RÇfiAdíTASÜDZ[FõŞQèY ÊyIÛwûĞ˜IQ ÓE,ANÁpIü.'},o={
{{'Ğ˜IH^ÄÁ H'},{pop=3,energy=-12},{'ıRö åYÄRTFÀEJOG&HCòRöy.'}},{{'õH^EMz $9'},{cash=-9,stress=-3},{'ßİMTæG-GÉùIwûøZË@ü.'}}}},
bd_radio={year=1924,t={'Ğ  Á'},x={'şö ÍHjÎABÅáÑ„qVïİTOSL ù+é^ NT.'},o={{{'÷IHî]'},function(h)local Z=C(10)<=aK()+2;return X.fx(h,Z and{pop=9,mood=10}or{pop=1,stress=6})..' '..(Z and d('õuCJAòÚ ÕÜ.')or d('Ğ—NTOIôWrd=Í.'))end},
{{'÷IHİNfT'},{pop=5},{'şGpPÑŠÙ ùfLDGDZXQ.'}}}},bd_twin={big=true,t={'ş'},x={'õñhÜÔEÒÉRQ ÇCA^@UFĞ¤=VS],îCK.'},o={
{{'À&HLÉÏAïRCDé'},{pop=7,energy=-15,mood=12},{'ÀJMÉIY^GÿLPYrFÃGAW.'}},{{'s[HACz $20'},{cash=-12,pop=2},{'÷OECHFìÉIJOC.'}}}},
bd_offer={group=true,big=true,t={'ÀëÛU@ö'},x={'{n} {à|àY}BhWäUŞ +ïUGSPRIwóW@VÑ„ILñRfËæöK .'},o={
{{'şYÏH $30LOçÙæö'},{cash=-30,band=14},{'ıö  Á.'}},{{'úRÙCPRE'},function(P,s)for c,r in ipairs(i.m)do if r.n==s.n then bU(c,d('ÁAd=PR.'));break end end;return d('ßİÿUCIJA]ÁFsGjGiCùfPRW.')end}}},
bd_yard={t={'ÀAK]q'},x={'şQOöABöF÷W@iDKÇ,İê,L^Úè+H:CYÜ.'},o={
{{'õH ÕQİê'},{pop=4,mood=10},{'ĞGIÉ[JjEäTFßChöÿKfLdWK@ùH.'}},{{'÷HLò^Ú'},{mood=6,pop=1},{'ìJFû÷ê Íü.'}}}},
})X.ext.muz=function(h,M)V.gainCraft(h,ay,M);return V.craftName(ay)..' +'..M..'.'end
local function b9(h)if not i.on or not h.alive then return end
for b,M in pairs(i.pop)do local j=M>5 and M*0.985 or M-0.2;i.pop[b]=j>0.5 and j or nil end
local ak,ae=G.fame(),0
for c=#i.recs,1,-1 do local T=i.recs[c];ae=ae+T.q/100*(2+ak*0.9)*T.w/40;T.w=T.w-1;if T.w<=0 then table.remove(i.recs,c)end end
ae=U(ae);i.roy=ae;if ae>0 then h.cash=h.cash+ae end
for P,o in ipairs(i.songs)do o.h=Y(0,o.h-1)end
if#i.m>0 and J()-(i.gigDay or 0)>0 then
local bS=999;for P,q in pairs(i.last)do bS=ai(bS,J()-q)end
if bS>35 then bj(-4)end
for c=#i.m,1,-1 do if i.m[c].h<=10 then local r=bU(c,d('êùNGCÕTFĞ£ÁL Ç.'));a.err=r.n..d('d=ÍÆCAé:KTDZWêùNG.')end end
end
if i.n>0 and J()>=i.next and not a.noEvents and not X.q[1]and not(a.jailed and a.jailed())and B.S(a.hero)then
local z={}for c,q in pairs(X.defs)do if c:sub(1,3)=='bd_'and(not q.group or#i.m>0)and(not q.big or ak>=8)and(not q.year or a.year>=q.year)and c~=i.sc then z[#z+1]=c end end
table.sort(z)local c=z[C(#z)];local r=aB()if c and X.push(c,X.defs[c].group and{n=r.n,f=r.f,c=r.c}or{})then i.sc=c end
i.next=J()+21+C(21)end
end
a.Rules.add('gig',{'ıù'},{'ÃBHîïE×qHp:OWM ûÃüt+OÚÏææIö.'},
{'ÃOM@QVãS ÓQ,LáGîNOïfÄÁËæ@IGFĞ£So,LP ÊyQAEC=ÜFĞ‘RÖBUŞUÛöCVhfËL×S]AIÿöFĞ‘RICIOZhfTdÁC=Ü,OGCÕfFĞ“YÎöBödëow~[piZX 60,P+ qo.'},
{'Ğ§ ÊyZXAêùVÊd=ÍKfLCYFıàJrC:îNñÁe.'})local function dd(v)local F=a.Pen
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
local g=240+(c-(j+1)/2)*ai(86,330/j);local r=i.m[c-(c>(j+1)/2 and 1 or 0)];local bf=c==S((j+1)/2)local p=bf and a.person or r or i.m[1];if bf then r=nil else r=i.m[c<S((j+1)/2)and c or c-1]end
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
a.header(B.title(B.Cities()[f.c])..', '..a.lower(L(aw[f.k][1])),d(' ')..f.n..(f.done and''or d('zîN ')..f.i..d('  5')))
cP(70,f)if a.dry then return end
if f.done then
a.bold(16,290,f.gr>0.75 and d('øŞMJÄu')or f.gr>0.5 and d('Ğ¥ ')or f.gr>0.3 and d('ú')or d('À'),448,28,true)local e=a.wrap((f.say or'')..' '..d('õ  ')..a.dollars(f.got)..d('FĞ˜çRTHAÔEZ')..(f.up>=0 and'+'or'')..f.up..d(',  ')..U(i.pop[f.c]or 0)..'.',340,444,28)
if f.tour then a.wrap(d('ÀHÔEÚpPÎOÕwíREJi[JrFÀqé ')..a.dollars(f.tour)..d(',PAuÔ]AÒ.'),e+8,444,28)end
a.btn(8,600,464,70,d('Ğ— '),function()K.tx(function()i.gig=nil end);a.screen='band'end)
return
end
a.bar(278,d('Ğ—'),f.hall,100);a.bar(304,d('÷ '),f.air,100)a.Rules.mark('gig',440,332)a.wrap(f.say or d('Ã+çOÁFÀHîïE,LğA.'),332,414,20,2)
a.wrap(L(a8[f.q[f.i]][1]),378,444,23,2)local cO=f.i<5 and a8[f.q[f.i+1]][2]if cO then a.text(16,428,d('ĞOG,OÓäVXÓw')..a.lower(L(ci[cO]))..'.',448,16)end
for c,q in ipairs(ci)do
local de=c==5 and aJ()and'Â«'..aJ().t..'Â»'or L(q);local e=452+(c-1)*46
local y,aD,aY=G.effect(c)a.card(8,e,464,43,function()G.number(c)end)if aY then a.ink(16,e+15,12,12)end
a.bold(36,e+10,de,236,18)a.text(272,e+11,c==5 and f.big and d(' ')or d(' ')..(y>=0 and'+'or'')..y..d(',  ')..(aD>0 and'+'or'')..aD,190,16)
end
end
local function dy()a.header(d('Ğœ'),d(']ÁL^ Ñ„Í'))i.pick=i.pick or{n=1,s=1}cP(72)local e=a.wrap(d('ÀUVqQùV~ùNFõPTÔEZRE^Ú[,OÑGjM AtEwãd=ZSEÚVÊ EãLFĞ ÌdEHÆPXÊ=T.'),278,444,24)+8
local R=ba[i.pick.s]a.btn(8,e,464,60,d('ß@Uw')..L(bC[i.pick.n])..' â€º',function()i.pick.n=i.pick.n%#bC+1 end)a.btn(8,e+68,464,60,d('Ğ˜: ')..a.lower(L(R[1]))..' â€º',function()repeat i.pick.s=i.pick.s%#ba+1 until a.year>=ba[i.pick.s][2]and a.year<=ba[i.pick.s][3]end)
a.btn(8,e+136,464,70,d('ìÏæBJ'),function()G.start(L(bC[i.pick.n]),i.pick.s);i.pick=nil end)a.bottom(a.back)end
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
if h.cash<T.cost then a.err=d('ßdQDT ')..a.dollars(T.cost)..'.';return false end
ao.guardLeaveTown(B.cityHex(T.c),function()local Z,r=K.tx(function()h.cash=h.cash-(T.cost-T.tk.fare);return true end)Z,r=cx.buyTicket(T.tk)if Z then if a.person.alive and B.S(a.hero)==T.c and a.screen=='place'then a.screen='band';a.filter=1 end else a.err=r or a.err end
end)end
local function a5()if not i.on then return dy()end
if i.gig then a.screen='gig';return end
local t,h=B.S(a.hero),a.person
if t and B.Cities()[t].ghost then t=nil end
a.header('Â«'..i.name..'Â»',G.rank()..d('zêùNG ')..i.n)
a.text(16,78,L(ba[i.st][1])..d('zjRNR] ')..aX()..(#i.m>0 and d('zCITH ')..i.tie or''),448,18)a.bar(106,d('Ğ˜çRTH'),G.fame(),100)a.text(16,132,(i.roy or 0)>0 and d('ÀYRÈèTe ')..a.dollars(i.roy)..d('  ö')or d('Ğ“REJ:BH×ËÔEÚp 70KÜ'),448,17)
a.tabs({d('ıù'),d('ş'),d('À'),d('Ğ“')})if a.filter==1 then
if not t then a.wrap(d('Ğ—ÒrOö G=~BÏùFşNortÔE[.'),220,444,26)else
local e=a.wrap(d('õáGÔEÒAu +ö^ ')..U(i.pop[t]or 0)..d('  100. ')..(i.last[t]and J()-i.last[t]<28 and d('ì ÒrÆ[TLIJ:èÆT.')or d('õu ÒrKTÆCJ.')),214,444,24,3)+8
for P,c in ipairs(G.halls(t))do local y=aw[c]a.btn(8,e,464,62,L(y[1])..((i.pop[t]or 0)<y[6]and d('zD+LçRTH ')..y[6]or d('zè ')..G.crowd(t,c)..(y[3]>0 and d(' Â·  ')..a.dollars(y[3])or'')),function()G.play(c)end);e=e+69 end
a.btn(8,620,464,60,d('Ğ ù Â· 2 '),G.rehearse)end
elseif a.filter==2 then
local z=t and cM(t)or{}if#z==0 then a.wrap(d('úö[dyGDQFsòZÅTtÏB~LJtH^O.'),220,444,26)end
local s,D=a.pager(618,#z,5)for c=s,D do local T=z[c];local e=208+(c-s)*80
a.card(8,e,464,74,function()G.go(T)end)a.bold(20,e+11,B.title(B.Cities()[T.c]),250,20)a.text(20,e+42,d('ö  ')..U(i.pop[T.c]or 0)..(T.fresh and d('zCÌP~W ')..a.dollars(Y(1,T.gain))or d('zÆ[TLIJ')),300,17)
a.bold(330,e+25,d('Ğ• Â· ')..a.dollars(T.cost),130,18)end
elseif a.filter==3 then
for c,o in ipairs(i.songs)do local e=206+(c-1)*37
a.text(16,e+6,'Â«'..o.t..'Â», '..L(cm[o.k]),290,18)for u=1,10 do if u<=o.q then a.ink(316+u*14,e+9,10,12)else a.box(316+u*14,e+9,10,12)end end end
if#i.songs==0 then a.wrap(d('ÀfOMDQFĞ›ÍğSBQeAC=T×ÚRLAC=TBåJ.'),220,444,26)end
for c=1,3 do a.btn(8+(c-1)*157,512,150,60,d('ø ')..a.lower(L(cm[c])),function()G.compose(c)end)end
a.btn(8,582,464,60,d('ÃHBYRÕz $60'),G.record)a.text(16,650,d('ÀpUÛQ 3ÄuFĞ‘=ÍAréÆKNóAÔWç.'),448,17)else
local e=206
for c,r in ipairs(i.m)do
a.card(8,e,464,66);a.Face.who(13,e+3,0.54,{name=r.n,cid=r.c or 1,fem=r.f,craftId=ay},r.h>70 and 1 or r.h<30 and 2 or nil)a.bold(80,e+8,r.n,240,19);a.text(80,e+36,L(bA[r.i])..' '..r.s..d('z^RE ')..r.h,260,17)a.btn(352,e+10,112,46,d('ÀERÙe'),function()a.confirm(d('Ğ uØHe?'),r.n..d('iÁ,PØ=ËáGÆOIoe.'),function()G.fire(c)end)end)
e=e+71
end
if t and#i.m<4 then
local z=G.people(t)a.bold(16,e+2,#z>0 and d('Ğ“GLIHAáGÔEÒ:')or d('Ğ‘=ZMG ÒrDQtChöÿSjeù.'),448,18);e=e+28
for P,r in ipairs(z)do if e<620 then
a.card(8,e,464,60);a.Face.who(13,e+2,0.48,{name=r.n,cid=r.c,fem=r.f,craftId=ay})a.bold(80,e+7,r.n,240,19);a.text(80,e+33,L(bA[r.i])..d(',LIQ^ ')..r.s..d('  100'),260,17)a.btn(352,e+8,112,44,d('À'),function()G.hire(r)end);e=e+65 end end
elseif not t then a.text(16,e+8,d('ĞœMGLÿAÔE[.'),448,18)end
end
a.bottom(a.back)end
K.reg('band',{reset=function()i=bM()end,week_end=b9,extra=function()return i end,setExtra=function(g)i=bM();for c,M in pairs(g)do i[c]=M end end,
deal_cards=function(aQ)aQ[#aQ+1]={i.on and'Â«'..i.name..'Â»: '..G.rank()or d('ĞœM:ñIH ÇL ÙCêùN*é'),function()a.open('band',1)end}end,screens={band=a5,gig=c3},})
end
