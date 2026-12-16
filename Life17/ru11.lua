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
if ak>0 then h.cash=h.cash+ak;r=c('˛ ')..b.dollars(ak)..'. 'end
local b_=({1,1,2,4})[ab+1];L.gainCraft(h,v.craftId or 3,b_);r=r..L.craftName(v.craftId or 3)..' +'..b_..'. '
if ab==0 then h.stress=aj(100,(h.stress or 0)+8);r=r..c('˘ +8. ')end
if ab==3 then
h.mood=aj(100,(h.mood or 60)+8)if b.Politics then b.Politics.addFame(v.cid,2)end
r=r..c('˙RfÊVh›H')if l.three%5==0 then h.hasRec=true;r=r..c('˘MOWƒMRÀ ËZ@ÿ¯ıH')end
end
end
a.gain=r
b.log(c('–†'),J(s[a.k].name)..': '..({c(' '),c('¡'),c(''),c('ˇ')})[ab+1]..'.')end
local function cQ(g,i,_,ck)for d=-_,_,2 do local p=H(ck(d));if p>0 then b.ink(g-p,i+d,p*2+1,2)end end end
local function ah(cn)return function()E.tx(function()cn(l.cur);return true end)end end
l.finish,l.act=Z,ah
local ca={{{''},{''},{'  ¯'}},{{'36,6','98.6'},{'37,5','99.5'},{'39,4','103'}},{{''},{'ﬂ”Jq'},{'ﬂ”L Í'}},
{{' '},{''},{'MEQj'}},{{''},{''},{' ¡'}},{{'t TR'},{' '},{' '}},
}local aN={{{'¿'},1,2,1,1,2,1},{{'ˆŒMOC¡Á'},2,3,1,2,1,1},{{'–ê'},1,3,1,2,3,1},{{'–ê¯'},1,2,2,2,1,1},{{'˙'},1,2,3,1,1,2},{{'–ú'},3,1,1,3,1,3},{{'–Ø '},1,1,3,3,1,3},{{'–ëﬂeCN¯'},3,1,1,1,1,1},{{'¿'},1,1,1,1,1,1},{{'–ë'},2,2,1,2,2,1},
}l.ILL=aN
s.dx={name={'¿o¡ﬂe'}}function s.dx.new(a,T)a.ill,a.seen,a.max,a.who=x(#aN),{},T==1 and 4 or 3,x(900)local z,ag={a.ill},{[a.ill]=true}while#z<5 do local d=x(#aN);if not ag[d]then ag[d]=true;z[#z+1]=d end end
table.sort(z);a.o=z
end
local function cf(a)local i=72
for M,t in ipairs(a.o)do
local r=''for d=1,6 do local m=aN[t][d+1];if m>1 then r=r..(r~=''and', 'or'')..J(ca[d][m])end end
b.bold(16,i,J(aN[t][1]),448,20)i=b.wrap(r==''and c('¡ ‹MeCWh')or r,i+26,444,21,3)+12
end
b.btn(8,622,464,60,c('˝ﬂZ'),ah(function()a.book=nil end))end
local bD={{''},{''},{''},{''},{''},{'¯'}}s.scale={name={'–õTDEEË¯'}}
function s.scale.new(a,T)a.w=T==1 and{1,3,9}or{1,3,9,27}a.need,a.drug,a.i,a.l,a.r,a.miss={},{},1,{},{},0
for d=1,3 do a.need[d]=1+x(T==1 and 12 or 39);a.drug[d]=(x(2)+(d-1)*2-1)%#bD+1 end
for d=1,#a.w do a.l[d],a.r[d]=false,false end
end
l.DRUG=bD
s.pipes={name={'˜'}}local aX,aY={0,1,0,-1},{-1,0,1,0}local function bu(G,m)for M=1,m do G=((G<<1)&15)|(G>>3)end;return G end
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
function s.pipes.draw(a,i)local av=s.pipes.lit(a)local r=H(aj(420/a.w,440/a.h));local bz=H(240-r*a.w/2)b.text(16,i,c('¿V*V[')..a.n..c(' «DN ÍS“R ')..a.need,448,18);i=i+32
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
local M,U=s.pipes.lit(a)if U then Z(a.n<=a.need+3 and 3 or a.n<=a.need*2+4 and 2 or 1,c('¿! –ì-∆sZCœÚATMAfED@Î'))end
end),'piece')end
end
s.lathe={name={'–¢Ò]dUM'}}local cd={{{'–®'},{'–†'},{'–®'}},{{'–ëﬂCeO¯'},{'˘¯'},{'–õ'}},{{'˙G»+÷¯'},{'–ßDV+÷¯'},{'–®—Ñ'}},{{'–¢'},{'–†'},{'–®'}}}
local b9={1,2,3,4,3,3,3,[19]=3,[21]=4}function s.lathe.new(a,T)a.over,a.size,a.n,a.max,a.a=26+x(22),40+x(50),0,9-T,bU()end
function s.lathe.draw(a,i)local v=am.current;local o=cd[b9[v and v.craftId or 3]or 3]b.bold(16,i,c('˘ ')..a.size..c(' ,  ')..a.size+a.over,448,22)
b.text(16,i+30,c('¿GYV ‹MŒ[')..a.max-a.n,448,18);i=i+66
local z,p=b.oy,40+a.over*1.7
b.ink(20,i+20,34,170);b.cut(26,i+30,8,150);b.ink(54,i+78,14,54)b.box(68,i+105-p,300,p*2);b.box(69,i+106-p,298,p*2-2)for d=0,7 do b.line(80+d*36,i+105-p,72+d*36,i+105+p)end
for d=0,18 do b.ink(68+d*16,i+64,9,2);b.ink(68+d*16,i+145,9,2)end
b.g:polyline({368,i+105-H(p)+z,386,i+85-H(p)+z,440,i+85-H(p)+z,440,i+105-H(p)+z,368,i+105-H(p)+z})b.text(372,i+52,c(''),60,16)i=i+226
if a.msg then b.text(16,i,a.msg,448,19,true)end
i=i+34
local bt=({3,2,1})[a.a]local ay={{9,3+bt},{4,bt-1>0 and bt-1 or 1},{1,0}}for d=1,3 do
local g=8+(d-1)*156
b.btn(g,i,152,92,'',ah(function()local u,D=ay[d][1],ay[d][2];local bN=V(1,u-D+x(D*2+1)-1)a.over=a.over-bN;a.n=a.n+1;a.msg=c('˜ ')..bN..c(' ')
if a.over<0 then
if a.over==-1 then Z(1,c('˘B^ÃU yH˛UMIÃF” Ã¯Z.'))else Z(0,c('ŸLGÃH˛UMILw^ApD@ T≈oN.'))end
elseif a.over==0 then Z(3,c('–†NR JNH–úDN≈^Í^ N’F ÒAALM √’ DÙ’.'))elseif a.n>=a.max then Z(a.over<=2 and 2 or a.over<=6 and 1 or 0,c('–òD√@KQH˙DMŒIÃO ^ÃUG[')..a.over..'.')end
end))b.text(g+4,i+12,J(o[d]),144,16,true);b.bold(g+4,i+50,ay[d][2]==0 and'1'or V(1,ay[d][1]-ay[d][2])..'-'..ay[d][1]+ay[d][2],144,22,true)end
b.btn(8,i+106,464,58,c('˜ T t'),ah(function()Z(a.over<=1 and 3 or a.over<=3 and 2 or a.over<=8 and 1 or 0,c('˜MH–õO ^ÃUG[')..a.over..'.')end))
end
local a8={1,5,10,25,50,100,200}local bB={{'˛ÀB&u'},{'–úM& jƒ'},{'–ú'},{'˜ÏoFSz'},{'–£¯'}}
s.till={name={'˙N=I T'}}local function cm(m)local d=0;for t=#a8,1,-1 do d=d+m//a8[t];m=m%a8[t]end;return d end
local function cv(m)return'$'..m//100 ..'.'..(m%100<10 and'0'or'')..m%100 end
function s.till.new(a,T)a.i,a.q,a.put,a.bad,a.more=1,{},{},0,0;for d=1,3 do local aD=T==1 and x(38)*5 or x(380);a.q[d]={aD,aD<=100 and(x(2)==1 and 100 or 200)or aD<=200 and 200 or 500,x(#bB)}end end
l.BUYER=bB
function l.change(a,al,m)local w=a.q[a.i];local aB=w[2]-w[1]if al~=aB then a.bad=a.bad+1;a.note=c('¿G+L’PQ[TF]EE')..cv(aB)..'.'else a.more=a.more+m-cm(aB);a.note=c('¿G+L’PQIVX@.')end
a.put={};a.i=a.i+1
if a.i>3 then a.i=3;Z(a.bad==0 and(a.more<=1 and 3 or 2)or a.bad==1 and 1 or 0,a.bad==0 and c('˙N=IJD€H˜uÌÿCLOf.')or c('˜SMAtFGFr ÛZ.'))end
end
local b5={{'–ëˇ'},{'˝'},{'–ë'},{'–£'},{'–ì'},{'˝'},{'¿'},{'–ß'},{'˝'}}local bc={{'–¢'},{'¿'},{'¿¯'},{'˛—ç'},{'˜'},{'¿'},{'–ë'},{'˜¡'},{'˝¯'}}
s.order={name={'ˆ¡≈EL’'}}function s.order.new(a,T)a.s,a.put={},{};local ag={};while#a.s<3+T do local d=x(9);if not ag[d]then ag[d]=true;a.s[#a.s+1]=d end end end
function s.order.draw(a,i)local v=am.current;local aO=not a.gig and v and v.craftId==23 and bc or b5
if not a.go then
i=b.wrap(aO==bc and c('¿¡ÌLMfH˜C’AÏ:')or c('˙—Ñ¯ÙK‘M^WBYZsO:'),i,444,26)+12
for d,t in ipairs(a.s)do b.bold(60,i+(d-1)*46,d..'. '..J(aO[t]),380,26)end
b.btn(8,600,464,70,c('–ó<|>'):gsub('<(.-)|(.-)>',b.person.sex==2 and'%2'or'%1')..'',ah(function()a.go=1 end));return
end
b.text(16,i,c('–ß∆ELWZG ')..#a.put+1 ..'?',448,21);i=i+36
for d=1,#a.s do b.box(8+(d-1)*77,i,72,40);if a.put[d]then b.text(10+(d-1)*77,i+12,J(aO[a.put[d]]),68,14,true)end end
i=i+60
for t=1,9 do b.btn(8+(t-1)%3*156,i+H((t-1)/3)*92,152,84,J(aO[t]),ah(function()a.put[#a.put+1]=t
if#a.put==#a.s then
local U=0;for d=1,#a.s do if a.s[d]==a.put[d]then U=U+1 end end
local bn=#a.s-U
Z(bn==0 and 3 or bn<=2 and 1 or 0,bn==0 and c('˜VE&VH˝-∆BU DXZ j€M KVﬂD.')or aO==bc and c('˜qBTMfIJC]ZDqH–óM Ë^F∆—ç∆ƒ’D◊.')or c('–úh’≈owÚƒQH˙&—äQ‰Lﬁ^ u—äO.'))
end
end))end
end
local bd={{'¿'},{'˜'},{'–®—Ñ¡'},{'–®'}}s.truth={name={'¿'}}local function bw(a,aE)local m=0;for d=1,4 do local r=a.s[d];local O;if r[1]==1 then O=aE==r[2]elseif r[1]==2 then O=aE~=r[2]else O=aE==r[2]or aE==r[3]end;if O then m=m+1 end end;return m end
l.truths=bw
function s.truth.new(a,T)for M=1,400 do
a.s={}for d=1,4 do local o=x(T==1 and 2 or 3);local u=x(4);local D=u%4+1;if o==2 and x(2)==1 then u=d end;a.s[d]={o,u,D}end
a.n=x(2)==1 and 1 or T==1 and 3 or x(3)local bl,aE=0,0
for f=1,4 do if bw(a,f)==a.n then bl=bl+1;aE=f end end
if bl==1 then a.who=aE;break end
end
if not a.who then a.s={{1,2,3},{2,2,3},{2,3,4},{1,1,2}};a.n=2;a.who=1;for f=1,4 do if bw(a,f)==2 then a.who=f end end end
a.lives=2;a.loot=x(4)end
local b4={{''},{' '},{'LGD+U'},{' J‘'}}
function s.truth.draw(a,i)i=b.wrap(c('¿GM≈=U[')..J(b4[a.loot])..c('H¿J&TM[')..a.n..c('  4.'),i,444,26,3)+14
for d=1,4 do
local r=a.s[d]b.card(8,i,464,92,ah(function()if d==a.who then Z(a.lives==2 and 3 or 2,c('ˆ¡&ŒHˆÛVPRœ‰ﬁ^FCiÚJÎ'))
else a.lives=a.lives-1;if a.lives==0 then Z(0,c('˘ÛV»+uQ“WÕÿFBÛVP+o¡RÀ ¯U.'))else b.err=c('˘CYS“H˙DMdYÛ ~U.')end end
end))b.bold(20,i+12,J(bd[d]),430,20)local u,D=J(bd[r[2]]),J(bd[r[3]])b.text(20,i+48,r[1]==1 and c('˚ˆÛVP[')..b.lower(u)..c('¬ª')or r[1]==2 and(r[2]==d and c('˚–≠∆…¸')or c('˚–¢Ò”…ÛVP[')..b.lower(u)..c('¬ª'))or c('˚–ò ')..b.lower(u)..c(',  ')..b.lower(D)..c('¬ª'),440,19)
i=i+100
end
b.text(16,i+4,c('˘SCp‡F∆ÛVP.'),448,18,true)end
s.field={name={'˙O≈GYZ'}}function s.field.new(a,T)local p,N=5,T==1 and 4 or 5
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
if ch+ci~=1 then b.err=c('–¢ﬂEpŒ=ıı U’.');return end
a.p[#a.p+1]=t
if#a.p==a.all then Z(a.back<=1 and 3 or a.back<=8 and 2 or 1,cl and c('¿XCKGeFT≈o¡ÙeH–ìJAoÚﬁÔÂAYu^.')or c('˝qM u¡FAAYe&uAq.'))end
end
s.seek={name={'¿'}}function s.seek.new(a,T)a.w=5+(T>1 and 1 or 0);a.x,a.y,a.t,a.left,a.n=x(a.w),x(a.w),{},6-H(T/3),0 end
function l.dig(a,u,D)local n=aJ(u-a.x)+aJ(D-a.y);a.t[u*10+D]=n;a.n=a.n+1;a.left=a.left-1
if n==0 then Z(a.n<=3 and 3 or a.left>=1 and 2 or 1,c('ˆKeH–õMEAXMFTRÕÿ.'))elseif a.left<=0 then Z(0,c('ˆNH–ò ]EEÀFCiu=M.'))end
end
function l.gig(d,f)if l.cur and not l.cur.stars then b.err=c('˜]MBjySC]PÎ');b.screen='hands';return false end
local a={k=d,gig=f,day=I(),z=3}l.cur=a;s[d].new(a,f.lv or 1);b.screen='hands'return true
end
function l.start(d)
local v=am.current
d=d or l.pick(v)if not d or l.cur and not l.cur.stars then return false end
local a={k=d,z=3}l.cur=a;s[d].new(a,bU());l.last=I();l.next=I()+14+x(14)b.screen='hands'return true
end
function l.ready()local v=am.current;return v and l.kind(v)and B.S(b.hero)==v.cid and I()-l.last>=7 end
function l.take()if l.cur and not l.cur.stars then b.screen='hands';return true end
if not l.ready()then b.err=c('–¢√eCQEÿıKJRW=QıH˜=ıˇCN÷s[')..V(1,7-(I()-l.last))..'.';return false end
if b.person.energy<20 then b.err=c('–†A…ı“:WÈ”20YGD.');return false end
return E.tx(function()b.person.energy=b.person.energy-8;return l.start()end)end
local function a0()local a=l.cur
if not a then b.screen=B.S(b.hero)and'place'or'map';return end
local f=s[a.k]b.header(J(f.name),a.gig and b.Gigs.title(a)or am.current and am.current.posTitle or nil)if a.stars then
b.Pen.seal(a.stars,a.quit and c('ˆi~D^')or nil)local i=b.wrap(a.text,330,444,28,5)+12
b.wrap(a.gain,i,444,24,4)b.btn(8,560,464,70,c('˛'),function()local bP=a.gig;l.cur=nil;if bP then b.Gigs.leave(bP)elseif b.Runs and b.Runs.cur and b.Runs.cur.at then b.screen='run'elseif l.back=='week'then l.back=nil;Q.close()else b.screen='jobs'end end)
return
end
if not a.seenHow then
b.Rules.page(a.k,78)b.btn(8,548,464,70,a.was and c('¿')or c('˘'),ah(function()a.seenHow,a.was=1,1 end))if a.gig and not a.gig.dark and not a.was then b.btn(8,624,464,54,c('˜Q TRF÷ ·'),ah(function()Z(1,c('˜QMA÷wTF”QMH˜pLÔÿU.'))end))end
return
end
if a.book then return cf(a)end
f.draw(a,72)if l.cur==a and not a.stars then b.Rules.mark(a.k,(f.at or{438,64})[1],(f.at or{438,64})[2],ah(function()a.seenHow=nil end))end
end
l.drawing=a0
Q.add({hand_call={t={'–¢√eCQ'},x={'{n}','{n}'},
o={{{'ˆ›“&ÀZ'},function(M,u)l.start(u.k);l.back='week';return c('ˆif^A√Tq.')end,{'',''}},{{'–£DÂ√Z'},{stress=-3},{'˛√&J^“H–¢NIJTqzu —çZ Bu=ZFT+J&WVALGeD.'}}}}})
local b2={tune={'–ßN÷ f JFB~i‹^AﬂEH–ú„·Î'},quiz={'–®tNE‹+DKsÔFA T‡E◊¡ VFCU.'},seek={'–£D„ﬂF@I*ÁH–ò ]E Z.'},
cut={'¿o÷ÚﬂeH–•√ YÛFA—ç∆‘.'},dx={'–ëﬂe&K hhC*+fFAO∆…LOUF∆ O.'},scale={'–†¯KÍ»FTI ~Fﬂe+¡.'},
pipes={'–ì-∆J·FLZB÷&UBAYH˜rBtF”p+D O.'},lathe={'˘ÈpYpUMF”Ò]HŸ~VÌÍCY].'},till={'˝f jXQFBÒN=IU.'},
ledger={'˘BDXCAÃDFA TZ -∆…ÏH˙ ]EEJ.'},order={'–ßf≈FCVhKJFjƒ ‡ÿ.'},truth={'–ßUÔEVhKJeFAC~Kt»A€j.'},field={'˘EuA¡sEr~iA…Q ÃO V.'}}
local cc={tune={'¿YR „ZWfDqıK QYıH¿ÒAÔe.'},quiz={'˛◊C +JALOƒHˆf VKpqFJP.'},seek={'ˆWY’⁄D^AL DHˆB—ÑÀ^dÀ QFr Û@Ï»WZN.'},
cut={'–ßQV& GDı DKL „ZHˆiÕEjMH˙≈o¡ ·‰JFLTP.'},dx={'–ë+ﬂe+MRfWBÃ¯CAA jMÊ„EAD.'},scale={'˜Ï√TF~*+L‡R⁄G„FNIK&Œ=’F~BAËP.'},
pipes={'–ñ^¯iZFCiLOÚUF]MAq @r JH˙WCTU.'},lathe={'ˆRˇIo÷ÚuJeH˘CZMf[ﬁ“Khı Ï’ı F&].'},till={'˛ÀB&uWBfFu&TP:&ŒIE¯@ÏFApNwSMBq.'},
ledger={'–†dƒMB’ AdA…]€H–†h uQdALMRÀ √’.'},order={'–ì‹AE⁄≈NwTqıKKNH˜ T JZRRW¡RCGDZ.'},truth={'–¢~F‡EiJMFoM ~·’H˚–ìıH˜f¸.'},field={'˘Bq J~≈oMA~UI&Œ=ÕEJ]H˜ÚXFLZ⁄ﬁ^Af⁄T ˇ¡ J.'}}
Q.add({hand_thanks={t={'ˆfRLOÃ'},x={'{n}','{n}'},o={{{'¿ŒUIt'},{mood=12,stress=-10,fame=2},{'–ß+‹sq.'}},{{'¿ﬁÂjXÂVE]MD'},{trust=4,rec=1},{'˜VEjX^H˛ÃeFp ÃD.'}}}},
hand_claim={t={'–ñ'},x={'˘MO €¡KpDX≈ƒHˆW¡≈Eq J~F⁄GeDAA.'},o={{{'¿N=Q B◊&¡'},{cash=-8,energy=-15,trust=3,skl=2},{'¿N=QMHˆhı Mu KCQVWƒMWBLY.'}},
{{'˙—äOF∆ÏqU'},{stress=8,fine=10},{'˘MO&‡f^“F∆qUFANM B—ç.'}}}}})local function cM(h)for d=#l.log,1,-1 do local X=l.log[d]
if I()>=X.d and h.alive and not b.noEvents and not Q.q[1]and(X.s==3 or am.current)then table.remove(l.log,d);Q.push(X.s==3 and'hand_thanks'or'hand_claim',{n=J(cc[X.k])});break end
end
local v=am.current
if not(l.cur and l.cur.gig)and(not v or l.cur and I()-l.last>13)then l.cur=nil end
if not h.alive or b.noEvents or not v or I()<l.next or Q.q[1]or not l.ready()or(v.weeksWorked or 0)<1 or(h.illness or 0)>1 or b.Trip and b.Trip.away()or l.cur then return end
local d=l.pick(v)if d and Q.push('hand_call',{k=d,n=J(b2[d])})then l.next=I()+28+x(21)end
end
E.reg('hands',{reset=function()l.cur,l.next,l.last,l.n,l.three,l.back,l.log=nil,10,-9,0,0,nil,{}end,week_end=cM,extra=function()return{c=l.cur,n=l.next,l=l.last,k=l.n,t=l.three,g=l.log}end,setExtra=function(g)l.cur,l.next,l.last,l.n,l.three,l.log=g.c,g.n or I()+5,g.l or-9,g.k or 0,g.t or 0,g.g or{};local a=l.cur;if a and not a.stars and a.z~=3 and s[a.k]then local f=a.gig;l.cur={k=a.k,gig=f,day=a.day or I(),z=3};s[a.k].new(l.cur,f and f.lv or 1)end end,
deal_cards=function(aZ)if l.cur and not l.cur.stars then aZ[#aZ+1]={c('ŸyS[')..J(s[l.cur.k].name),b.go('hands')}elseif l.ready()then aZ[#aZ+1]={c('ˆ›I√eCQEpJ~'),l.take}end end,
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
jail=function(g)return L.trait(g.p,'record')end,elder=function(g)return L.age(g.p)>=55 end,modern=function()return b.year>=1990 end,past=function()return b.year<1960 end,colleague=function(g)return g.npc.slot<=2 and g.job end,}local bE={{{'˚{h}? ˘. ˆ  {c}  ¯ ı ,  ı ¸.'},'new'},
{{'˚ˆiEQ ^AÏ? –ïÚÏF∆SwFDdWf ﬂE√ı“¸.'},'new'},{{'˝qUF”√’⁄ÿ¡K…J:&]MB‘JU.'},'new'},
{{'˚˘Ct»FE~ÛTReH˘Aÿ”iﬁ„Ã¸.'},'new'},{{'˚–ê, {h}! –¢    . ˘ , ¸.'},'warm'},
{{'˚{h}, ! –ß    ¸.'},'friend'},{{'–òMAz√+AI…qzﬁÍr .'},'friend'},
{{'˚˜, {h}. –ú  . ˜     ¸.'},'friend'},{{'˚˙›I! –¢EtId{J|Jÿ}H¿GDEÏRMŒ¸.'},'warm'},
{{'˚˛u·+@H–ïÃFyeFO∆…TzuJe¸.'}},{{'˚ˆVrRH–úœ+JCd{|€} {j›|j›}Fœ+LC¸.'}},
{{'˚¿oqwH–≠KD⁄A…TU“¸.'}},{{'˚–óJDFJDH˝ ? –¢ﬂE*F @du=¸.'}},{{'˚Ÿ·qCÔFES! ˛GB»CC][]ıKC¯@¸.'},'cold'},
{{'˚–ñH–¢@IpˇAj›B tAJ¸.'},'hot'},{{'˚–†”‘H–ìÓ ˇ¡≈ShU“F∆S¸.'},'morning'},{{'˚ˆNsu·H˛@IsÃ»FÿqCÕE…ﬁ QÀ¸.'},'evening'},
{{'˚ˆi=»H–õÍSwFSwFAD⁄Z≈G√F…uw¸.'},'ill'},{{'˚˘Bf Ã¯BUH˝‡B‘&M? ˆNB…SU“¸.'},'tired'},
{{'˚–ìŒLÛ —ç⁄MVMH–ú…D ^AÏ&¡?¸'},'mayor'},{{'˚˙F]MD◊! ˆAıAVh›F∆iYSCA¡&SUH˘f⁄SM?¸'},'boss'},
{{'˚˘C‘E J~? ˆUH–ìÓWC÷sÁF’BQVÌDS¸.'},'idle'},{{'˚˜@By^fFBR¡ ˇ¡ HˆF—ç∆AtI√¸.'},'colleague'},
{{'˚˝ M? –úA —çZRJDC—äQAH˘ÕF‘GÚD¸.'},'kids'},{{'˚˜Õ ¡KU+@H˜hEL¡KuJe¸.'},'winter'},
{{'˚ˆw]H–ò-L&ÕB‘ÚCPiA-∆M¸.'},'spring'},}local bK={work={{{'˚{r}:  ,   . ¿    {|},  {|}¸.'}},
{{'˚–•*+ÛD√@KDKLVÛiDJHˆhı⁄Vœ ˇKı ¸.'},nil,2},{{'˚˘MO&TM["˜Q+Ts&"H–Ø {QM|QM}H–¢NIy ÒzTsdı¸.'}},
{{'˚ˆsQC€eC…SH˜KWf ﬂEu=¸.'},nil,2},{{'˚–†~B…XF—ç∆ÔeHˆX ~IeB~U¸.'}},
{{'˚˜,   ("{p}")  ı. –ò  :    ,     ¸.'},'plant'},{{'˚–†Z@ÿ¯RwKﬂCsZVH¿GÔ@[d{M|M} WBw¸.'},'idle'},
{{'˚–ë÷ J~iQCÕEG:RCFBiﬁDEYU¸.'},'idle'},{{'˚–¢ioWCOH–£D+QVsQzJ~sBJj[EAjV¸.'},'boss'},
{{'˚–úDNW ›IYKE¡ÀH–ó]SF≈›O¯C-∆Ë¸.'},'colleague'},{{'˚ˆ&Œ=&@CLL^F∆@CDMH¿u=SQIœ D¸.'},'colleague'},
{{'˚ˆ oƒsNPdBtFT BL√@H–¢¡KFÿıKDˇCpYeW‡¸.'},'crisis'},{{'˚˜f jTV DﬂF∆~T o›eH–ñMF—ç∆@X¸.'},'boom'},
{{'˚–£SwFLÌP›H¿~Z Sd*FBPK¡ J”ZF∆U¸.'},'old'},{{'˚–Ø  {¡|}   {w},   . ˘   ı ¸.'},'young'},
{{'˚–¢o¯ zsQH–†ALK¡FXVBÈCﬂE€e[CÒÁ¸.'},'old'},{{'¿TqzXIAJTqz¡‡J—Ñı.'},nil,3},
{{'˚˛QıH¿XU“H–ß∆KJTP¸.'},nil,4},},town={{{'˚–ú—ç {m} uˇz‹ÂÃ¯H–£Ã¯iKÈCÃ◊F÷W¸.'}},
{{'˚{c}ÊÓWﬂ[¡Ip·Fp◊MCQıK*¸.'},'small'},{{'˚ˆﬂZÊÓCCPH–Ø Y]i{L¡|L€} =@eF@doÚBÀ›O¸.'},'large'},
{{'˚ŸYÊK tH¿UAuQƒIANÚpr¸.'},'plant'},{{'˚–£WfR¡ t[XFÙdALF∆q¸.'}},
{{'˚–õÌ≈ˇAuqzte:R Y]V¸.'}},{{'˚–†ÙCKEX~H–¢NIÃ¯B–ëX~]H–†SCM¯¸.'},'old'},
{{'˚ˆ JCVdÔH˜ÏJ&oQFAEeF∆‘YK=Vﬂ»¸.'},nil,6},{{'˚–ïÚ~SCL›I{c}FLDCGR ÒN=ABZH–¢ﬂE…L¸.'}},
{{'˚–ì {w}? –ë . ˝ ,  , ı ¸.'}},{{'˚ˆ €T T+w¯s√+o◊H–•*CJJıKsw›Z ƒF‹MeCKs‹ÛDZ¸.'}},
{{'˚˜fR¡s*UH˛CwP»CVUiDMAÃ¸.'},'crisis'},{{'˚–ìÓ JD¡HˆNB{j^“|j^f}≈E*CZ+A{h^“|h^f}¸.'},'boom'},
{{'˚˘C uÊŒLœ —ç√F”—Ñ]I ÕEZBUKﬂE◊¸.'},'mayor'},{{'˚–õUZ K*H–ó+ÍC*F”—ç∆]EU¸.'},'summer'},
{{'˚¿EŒ@AWfsC*[JÏdAÏFE~*RC÷K uY¸.'},'autumn'},{{'˚˘ÕEÓH–¢¸H–≠∆BÃ]dË.'},nil,4},
{{'–†ƒzpM—ÑUC€Ê*ÿFALVpZVWB¡ "◊KK^Bd¡T".'},nil,3},},gossip={{{'˚{o}, ,   - . –õ ,  ¸.'}},
{{'˚{o} {|}  . ˜ . –Ø {|}  {|}¸.'},'warm'},{{'˚–£ —çB{m}WVdH˘BTÁC@FJ QVFL—çZ&JqıK¸.'}},
{{'˚–êTIAÒOWCJVoqıH˜ ⁄  YeEGihÁFBs√‡EA¸.'}},{{'˚{o}     {w}. –¢. –õı  ,  ¸.'}},
{{'˚˜*RQ≈oOH˙”Lﬁ^Ej’SH–¢NIL›F¡ —ç∆oO¸.'}},{{'˚–£SQO¯BAﬁMBGH˜Œ=AÁœƒIiAJFwÚiM¸.'}},
{{'˚–Ø&U@WCııH¿—çZ&CYÛ J‰OPQe¸.'},nil,6},{{'˚¿ÒMy ]z¡F”XSH–Ø {]ı|]ı} @FPEQı¸.'},nil,3},
{{'˚–ìVh›FiA@H–Ø {TM|TM}F∆JH˘C€YS¸.'},'rich'},{{'˚¿Ef YKF∆QH–Ø ~U{^|^}[∆QFK]QdAYS¸.'},'jail'},
{{'˚˜hE›I‘hH˝ÙPVR”ED~ÛT‰je+ıAsU¸.'}},{{'˚{o} {|} ,   . –¢ —ç   ı¸.'},'small'},
{{'˚˘BjYC=‹[B=BJÁH–óPEsËhBNIQ¡»+jh¸.'},'plant'},},complain={{{'˚¿OıH–ú…RAj~H˘UFLÍSF◊Ad~di]ı¸.'}},
{{'˜UF…NqH¿Y y¯ XBLYzq&.'},nil,4},{{'˚–≠∆OÕHˆK⁄jﬁZÊYEÈFBiA‡Bu=M¸.'},'old'},
{{'˚˛NSwH–•ÈCL=QOÌˇ¡ OÕE…oMFB ÈCﬂENS¸.'}},{{'˚–ó]UF∆L‡U? ˆPdAOZ OÕE…T A¸.'},'tired'},
{{'˚˛@AoH˙AıKF∆÷ OWC€zALD*O¸.'},'poor'},{{'˚ˆKNIit»H¿o÷CWf M›F◊AMı“¸.'}},
{{'ˆiMVMƒIq¯ œH¿~Zsq¯ œKMVMƒIqH˘.'},nil,3},{{'˚˜ÏzÕH˘CJFBsQZF‡BjIﬁÔS¸.'}},
{{'˚–õS“WFB…JTPH–†fT UF‡BLJSw¸.'},'ill'},},praise={{{'˚˛BœRf¸FBÀ{|}⁄Jz*O.'}},
{{'˚¿Jÿ? ¿VhSCA¡WMO¸.'}},{{'˚˜fH–ú…Ï‡E…Vh^A ⁄FT d{‘M|‘M} ÷ oT¸.'}},
{{'˝JUFGzÍ’FLOUFGzV.'}},{{'˚ˆi—ç∆rÊVhSC^A&ÕYdN‘{|}?¸ ˘EeF∆o›e.'}},
{{'˚–†AT √Á¸H˘ELTqz ÈC u D*.'},nil,2},{{'˚˘y¯-∆QV&Ê€j!¸'},nil,5},{{'˚–Ø {jLı|jLı}H–£ @dÏÁ&V  tFp PU¸.'}},
},}local a7={work={{'˚˛qC…EJ~H–Ø K¡ ﬂE∆{~“|~f}¸.'},{'–óqzÏ jJSQeF∆qUCu.'}},town={{'˚–ìÓ TÊÓHˆiiˇ¡≈ELY&ﬁ^¸.'},{'˚–ß∆KuÈP? ˙”tF~S¸.'}},
gossip={{'˚–Ø Eı BeWCVhıH–òRÀWCVUı:&pGT¸.'},{'˜~oKÏF∆‘RL]UCGeCQ.'}},
complain={{'˚˙F…]H–Ø&ıB{o¡|o€}RwQS“FB…pLÛAEqrWDGOı¸.'},{'˚ˆCÏ ¸H–†Vh j·“FT €Ìpu=.'}},
praise={{'˚–ß∆qWÈe?¸ ¿MBQMBﬂEÈÎ'},{'¿oˇoqU“[˚ˆRNB∆CÀCVh^A¸.'}},life={{'˚–†”q ÏCPH–ò⁄e[…LJ¸.'},{'˚–†Y^{“|f}FJ~ıH¿YGeDA&◊¸.'}},
}local bF={{'ˆiJTMAEÈTF~h+O fiA‹M“& ÃORr@r.'},{'ˆiJTMFT ILMB&WB’NBA‘JBV¡.'},
{'ˆiuJ^A—çJF~h+~·qz‹WÍO¯ÀAW‡.'},{'ˆiJTMAE·TF ~*E·BGBDËFrRJÚŒ=.'},
{'ˆiJTMFTRJ≈GƒMﬂZ⁄FBL+TMdj›.'},{'ˆiJTMAEÒOTF~h+—çyZ^WBTRÃT.'},
{'ˆiJTMFTsBs‡Vh^ƒIE¯@CAuB‹MƒIVﬂ».'},{'ˆiJTMAED*F~h+J&€ Ï F∆ÕE‘wÚtCEDZ.'},
{'ˆiJTMFTWVuJ¯ ~M tIÀV√H˜ÀV DCEqOı.'},{'ˆiJTMAEMJF~h&SM V¯‰ √W¡W=‹.'},
{'ˆiJTMAELeF~h&^ ‹ıWB‘GDFAÃ@K‘GWCÿ.'},{'ˆiJTMFT⁄÷ LMWBAAo¡ Ò”EJƒOı.'},
}local bG={{'˜¡dE¡‰ﬁKLhÂ&Œ=.'},{'–•ÒzÏF∆p’…ÿz·T.'},{'˚Ÿ! –ìCTJÿ? ˘R~Fj{|}H˛q+ˇ¡ J¸.'},{'–•TUH˙KÏ‡EQVÌ—ç∆V¯.'},{'˜¡dN÷ œFPEr QZ.'},
}local bL={{'–¢]H˜eFT &Œ=+ÁK.'},{'˚–ê⁄Z?¸ ¿~ZWCH–≠∆A y¯.'},{'˚–ó]ıH–ú…—ç∆= JTMH˙ ÍC…Q¸.'},{'ˆÃEUdLVe+Ã¯.'},{'˚–£ @dÏsdN¸H˘QVE‘.'},
}local bH={{{'˚{–†Y^“|–†Y^f} dFBÙH˛MCs+A…{M|M}FAOÕF√h t[WBh¸.'},
{'˚–Ø   {w}. {¿|¿}  ı,   ¸.'},{'˚˘f  PNAErGH–ú@dMAU @rFLÌ…ÿı¸.'},
{'˚˙¯ ~QFuid{DM|DM} TZH–£&Œ=+Ú√C€»¸.'}},{{'˚ˆ XY‹A{NM|NM}ÊXH–£UQAFGCYeH–¢~FFÍCZŒ=¸.'},{'˚{˜uJı|˜uJı}≈V¯H˘Cw[ @dtIJT¸.'},
{'˚¿EŒw@ ÍWBË’H–†B@d]zA…Ë◊S“¸.'},{'˚{¿ı|¿ı}R hHˆ⁄=r FEﬁCN◊¸.'}},
{{'˚˙]i{‡|‡€}  BhH–ë^z TÙFrYÙR √H–ò⁄¡sÍH˛E⁄WC]ıF{√|√} d^A{»|]}¸.'},
{'˚–ë  @d√FYX^s@Õ‰ﬁMH˛@ÕWCMH–ñMF∆ysUF∆M¸.'},{'˚˙ÛÊY iQAYœ ËH˜ ⁄ d{qı|qı} ËF”M¸.'},
{'˚–Ø {hQ|hQ}F{y|y€}‰YÛ J {‘DM|‘DM}WBuJOH˜uJOCDJ¸.'}},{{'˚–ïDI{QV|QV}F~* dE⁄≈≈ƒH˘C~JıH¿ÒN DM *¸.'},{'˚–ëJK…JVoqzEe+›IUH–ò-BtO¯H–õtO¯Bÿ”O€¸.'},
{'˚{–ëı|–ëı} dYe[∆¡ ÈCFBd{ﬁM|ﬁM}¸.'},{'˚ˆJ&TMN“H–Ø {NÕ|NÕ}[WrﬂC…Í¸.'}},
{{'˚–•Ò&H˘ﬂFui„AMAAO∆…SM¸.'},{'˚{˙€qı|˙€qı}WBZ RYH˘@Ep·¯H¿Œ⁄Ìp·¯¸.'},
{'˚–ïÚ∆Ee&S“F~B◊¡? ˙FJÿFÈCJM≈E¸.'},{'˚˜T Ts√[d{DÃ|DÃq}H–¢ﬂEFB∆€›¸.'}},
}local cb={0,18,32,46,60}local aF={{{'˚˜TSCte[@A^AL?¸'},{{{'˛@H¿„+d‡B’ı'},3,{'˚¿„WCﬁÿıH–óPEÿıKLÒe¸.'},nil,'56','1'},{{'¿'},4,{'˚–ò dÏ {M|M}H¿~Z≈GB·¸.'},{stress=-4},'14'},{{'–ê ?'},4,{'˚–Ø? –ú@du”…Jqı¸H–ò JTqzEJ.'},nil,'3'}}},
{{'˚{o} ¡   ı:  . ˜?¸'},{{{'˜‡€wFA…L='},4,{'–ßN÷W=QısCAK≈oÍHˆÀ≈N=ıK¯.'},{satiety=4,mood=3},'15'},{{'˜]MBLSCh'},5,{'˜SUH–ë=UH–ë€YS.'},{craft={11,1}},'24'},{{'˜≈¡JA…qw'},1,{'˚–ì√D”i¡H˘FÍUFAe¸.'},nil,'4','15'}}},
{{'˚˙XSCy? ˆNœF‡BySdÍH–òÚ‡BySdy¸.'},{{{'–ë'},7,{'–óyKÔœdN÷ AFFr.'},nil,'12'},{{'˛qCﬁ◊'},6,{'¿G„ÚuFPE‡Vh^.'},{energy=-4,mood=5},'35'},{{'–ú…ÀZWÈ@'},-2,{'˚˜J=Ã◊¸H–£YKLsÍIJEA *.'},nil,'4'}}},
{{'˚˝⁄-qrF{m} t»+—ç?¸'},{{{'–ßt»F]ﬂEızLXU'},5,{'˜¡dA‡qU“.'},nil,'56'},{{'ˆhUFTR'},2,{'˚–¢! ˜@iWf yÁFBAXD¸.'},{stress=2},'3','4'},{{'–Ø ELSC…Vhı'},2,{'˚–£eH˜’eF”e¸.'},nil,'24'}}},
{{'˚–£ @dÃO+^z PH¿wB√D]F”—Ñz*¸.'},{{{'–ò!'},7,{'¿€MAu:RW≈wF{y|]}W ¯@À.'},{mood=8,energy=-6,stress=-5},'15'},{{'–ØR—ÑzAJsZ'},5,{'–¢‰QMH–§ÛM ]z—ÑU¯.'},{satiety=12,mood=5},'35'},{{'˘ ıı '},0,{'˚–ò yRfFFÍ¸.'}}}},
{{'˚˜ ÒzGÂX‰LA ¯H–ß∆r&TP?¸'},{{{'¿DIS“F¯ O’B…@U“'},6,{'–ßN÷ w¯& ËzjÿAFAwIZ ]zG.'},nil,'14'},{{'¿DILﬁUF√A'},4,{'{˙|˙]} jqU“[˚ˆKA~¯ +ÏÊVh^H¿JÿFy M“¸.'},nil,'2'},{{'˘ ¡ '},-3,{'˚ˆNeH–Ø‰JM{|}WCEQ¸.'}}}},
{{'˚–Ø KDA{]ƒM|]ƒM}H–ßUCDGÁH¿Gt?¸'},{{{'–ß!'},6,{'–†—ÑBBY]F”ƒ@.'},{mood=4},'1345'},{{'–õCÿCLSPFd€j'},4,{'¿ÒN&f D[OÕE…JuJF”J◊.'},nil,'4'},{{'–¢ﬂE…D'},-4,{'–õD„&€qU“RUÔEAƒjz]Õÿ.'},nil,'2','15'}}},
{{'˚¿~N{|} Q¡HˆWC]Y^? ˝h‘Fs¸.'},{{{'¿ZÒILƒP'},8,{'˝Q¡ MR O¯H¿ÒrF…uÈÿU“.'},{energy=-6},'126'},{{'˛ $2WB'},8,{'–ëN¡FJzAjƒqzXWBD@Î'},{cash=-2},'1'},{{'˘C]Y^'},1,{'˚˜sFVhıH–úÍUFy&À ¡¸.'}}}},
{{'˚ˆKTSFjrRR¡ —ç∆QU? ˆD¡FSFSU¸.'},{{{'–•ÒFui-∆‹MŒ'},6,{'˛XEXSH˚–•*+~UH–Ø {J|J}¸.'},{mood=3},'124'},{{'¿'},4,{'˚ˆ~! –ò&N¯CÏ ¸.'},nil,'26'},{{'˜  ı'},5,{'˛MCUCtH–õÕC…DMF”DMEwQÎ'},{stress=-6},'35'}}},
{{'˚¿ZÍUCytAT—Ñ? ˙ M@ÁH˘B* —çÏCDÙzﬂ¸.'},{{{'˘¡'},9,{'–®T—ÑsywÃH–õtO¯BLDJMBJe.'},{energy=-14,mood=3},'25'},{{'˘¡Ê√ÌB$3'},6,{'–ì√⁄ T—Ñ Ye+√+AL~QWBf u.'},{cash=-3},'6'},{{'˜pXS'},-2,{'˚–£ T—ÑBÍ¸H˘w¡KYÛ{|}.'}}}},
{{'˚¿JÿF∆iˇUC‡PıWt? –òÚOH–ìÓ&LS¸.'},{{{'–òˇ ı '},5,{'ŸBu —çZ ]zdÃ¯H–¢AAÈCuQƒ.'},{mood=2},'16'},{{'–ú…AÏ *'},4,{'˚ˆCÏÊVh›H–ê⁄Z⁄’ıKhı ’¸.'},nil,'4'},{{'–≠∆i=€U?'},3,{'˝UF¡“FVBTU.'},{mood=5},'35','4'}},'alone'},
{{'˚ˆR=I]MOH¿Ò¡WCVt?¸'},{{{'˘Cﬁÿı'},6,{'˚ŸLO¸H–ò≈JBjL]U.'},nil,'124'},{{'˜ﬁ M@ÁFNs&'},5,{'˜¡“FAL-Ã¯iNILhU.'},{mood=3},'356'},{{'ˆiEjP? ¿‡Vh'},7,{'–†VhRQsQ»HˆiMFC ı+¡.'},{stress=3},'26'}},'boss'},
{{'˚–ïÚRiDMA—çGF ÕEWM?¸'},{{{'˜ —Ñ'},5,{'˚–¢r”WfF—ç∆‘RNeH–ìXŒ +t¸.'},{fame=1},'126'},{{'˜&[LijP'},4,{'˚–•~I-∆te!¸'},{mood=3},'35'},{{'˘Cÿ+‡'},3,{'˚ˆKÏÁCAœ»H–ñMFO‡B…‡€ı“¸.'},nil,'4'}}},
{{'˚ˆJAQKGÂ’SF@BQKGÂJH˝‡EP?¸'},{{{'ˆ'},4,{'˚–Ø {“|f}F∆iÏ&TU¸H–ìfKG.'},{craft={12,1}},'2'},{{'–ñ@[pÃ'},5,{'˚–òÊG¸F‡€Ud{y|]}.'},nil,'135'},{{'˙FEÒN='},4,{'¿E¡» *FE¡»&rH˜Dr.'},nil,'6'}}},
{{'˚˜JrR Á? ˘BÛNwH–òNw[LX€J¸.'},{{{'–òJrRN¡'},3,{'¿dBfH˙CD*iu—ä^AdL=SQ.'},{mood=5,energy=-3},'246'},{{'¿'},6,{'¿u=BÏ *F∆qWMqıKı.'},{satiety=5},'135'},{{'–ØR j»C…Jı'},1,{'˚–®Á? –êj»?¸ ˙ıdÿCÁ.'}}}},
{{'˚–ìVh›FzXY]dHˆiGBjfÃ?¸'},{{{'ŸfF‡⁄QS“'},8,{'ˆG Rf @CG‰ﬂC√.'},{cash=-2},'12'},{{'–êŒI…j¡œ'},2,{'˚–êŒIËzÈCN¡¸H˛¡KBL@.'},{mood=3},'35'},{{'–£  '},2,{'˚¿oSC~BÃy¸.'}}},'autumn'},
{{'˚–Ø {Ë^|Ë^} XS“HŸJH–òÚ] ÕPH–ß∆DJ?¸'},{{{'˘CﬂwI÷ jf'},5,{'˜SzjfHŸf&~oK ~UH–†@EÕP.'},nil,'24'},{{'–£ﬂwFIY]'},4,{'–ßN÷W=Qı {y|]}WBZ CtF”ÊhRZ.'},nil,'15'},{{'–ëÕ t?'},7,{'˛uMAETOH˙J”Ã.'},{energy=-8,health=1,satiety=6},'35'}}},
{{'˚–£ÿFﬂE…U¸.'},{{{'–£Âw›'},6,{'˚ˆiÈf»+¯HŸYSCˇ¸.'},nil,'1356'},{{'˜T T t'},2,{'˚–£M¸H–¢rJB ZPCÿzpJ.'},nil,'24'},{{'–ØR —çZWCJJı'},3,{'˚–£»+~UHˆF]SF@P¸.'}}}},
{{'˚–ß∆R&fÚÊhˇÕEZ?¸'},{{{'–õıFLZs’@'},5,{'˚¿J^eH–Øi{f|f€}R@CAı I{MQ|MQ}¸.'},nil,'126'},{{'˙'},5,{'˛zwINH¿GˇUdj◊.'},{mood=2},'45'},{{'˛'},2,{'˚–êRKAt»+QV¸.'},nil,'6','1'}}},
{{'˚ˆi…NBoOƒHˆiﬁÿMA…ÕEC~¸.'},{{{'–ò ¡?'},5,{'˚˛*H–Ø {hVM“|hVMf}sEBA…{‘M“|‘Mf}¸.'},{mood=4},'356'},{{'¿'},4,{'˚˘ÕH˝K‹MdVX@¸.'},nil,'14'},{{'˜is@À'},3,{'˚˝ ?¸'},nil,'2'}}},
{{'˚–Ø&M{|}FqWQÕHˆSC√sX€GF~ÿSC‡ÿ-O¸.'},{{{'ˆ›IAL€YS'},2,{'˚–¢ﬂEÀCWCVhS¸.'},{cash=3,mood=2}},{{'˙'},6,{'˚–ìhH–¢‡B~IL¸H–ò DKÏQ’.'},{satiety=25},'24'},{{'˙ı'},7,{'ˆiNXXAGqH˛X€it»Î'},{cash=3,energy=-12},'2'}},'poor'},
{{'˚˛UAJqıF~’BNd@H–ß∆‘&◊ÊVhS?¸'},{{{'–ò '},4,{'˚–Ø ÍH˙A…Ô›[BJ~UFB@ÕWU¸.'},nil,'2'},{{'–ò '},5,{'˚{Ÿ|Ÿ}H–¢NOC @dtFﬁ¯@VWU¸.'},nil,'14'},{{'˙K=A–ú*j'},5,{'˚–êWM‡AK‡?¸'},{mood=4},'35'}},'kids'},
}local bI={work={2,3,2,2,1,2},town={2,1,3,1,2,3},life={3,2,3,0,2,2},joke={2,1,2,1,3,2},gossip={1,0,3,0,2,3},complain={3,2,2,2,0,1},advice={2,3,2,2,1,3},praise={2,1,2,0,3,1},}j.LIKE=bI
local ce={{'work',{'˙ '}},{'town',{'˙ÊÓ'}},{'life',{'–†fﬁÂEO'}},{'joke',{'¿'}},
{'gossip',{'–ß∆VhKı?'}},{'complain',{'¿ÍMVP“'}},{'advice',{'˜ﬁÂVU'}},{'praise',{'˜T o›e'}}}local b6={{' *rs'},{' '},{'¡'},{'  '}}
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
r=r:gsub('{o} {([^{}|]*)|([^{}|]*)}',function(u,D)return'{o} '..(z and z.fem and D or u)end):gsub('{o}',(z and a1(z.name)or c('˜')))
end
if r:find('{w}',1,true)then local z=bV(o);r=r:gsub('{w}',z and B.title(z)or c('˛'))end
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
if(h.illness or 0)>0 then ao('¬´–í—ã –±–æ–ª—å–Ω—ã. –°–Ω–∞—á–∞–ª–∞ –≤—Ä–∞—á –∏–ª–∏ –ª–µ–∫–∞—Ä—Å—Ç–≤–æ, –ø–æ—Ç–æ–º –≥–µ—Ä–æ–π—Å—Ç–≤–æ. –í –æ–±—Ä–∞—Ç–Ω–æ–º –ø–æ—Ä—è–¥–∫–µ –±—ã–≤–∞–µ—Ç –æ–¥–∏–Ω —Ä–∞–∑¬ª.','"You are ill. First a doctor or medicine, then heroics. The other order works only once."')end
if(h.stress or 0)>60 then ao('¬´–ù–µ—Ä–≤—ã —É –≤–∞—Å –Ω–∞—Ç—è–Ω—É—Ç—ã. –ë–∞–Ω—è, –ø—Ä–æ–≥—É–ª–∫–∞, —á–∞–π —Å —Ç—Ä–∞–≤–∞–º–∏. –ò –Ω–∏ –æ–¥–Ω–æ–≥–æ –ø–æ–¥–≤–∏–≥–∞ –¥–æ —Å—É–±–±–æ—Ç—ã¬ª.','"Your nerves are tight. A bath, a walk, herbal tea. And no feats till Saturday."')end
if h.energy<30 then ao('¬´–õ–æ–∂–∏—Ç–µ—Å—å —Å–ø–∞—Ç—å –≤ –¥–µ—Å—è—Ç—å. –û—Ç–∫—Ä—ã—Ç–∏–µ –ø—Ä–æ—Å—Ç–æ–µ, –∞ –Ω–∏–∫—Ç–æ –Ω–µ –ø–æ–ª—å–∑—É–µ—Ç—Å—è¬ª.','"Go to bed at ten. A simple discovery, and nobody uses it."')end
if not g.job then ao('¬´–ó–∞–≥–ª—è–Ω–∏—Ç–µ –≤ "–î–µ–ª–∞", –ø–æ—Ç–æ–º "–†–∞–±–æ—Ç–∞", –∏ –Ω–µ –≥–æ—Ä–¥–∏—Ç–µ—Å—å –ø–µ—Ä–≤—ã–º –º–µ—Å—Ç–æ–º: —Å –Ω–µ–≥–æ —É—Ö–æ–¥—è—Ç, –∞ –Ω–µ –Ω–∞—á–∏–Ω–∞—é—Ç —Å –Ω–µ–≥–æ –∂–∏–∑–Ω—å¬ª.','"Look at Affairs, then Jobs, and do not be proud about the first place: people leave it, they do not start life there."')end
if g.m>=9 and b.Items and not b.Items.hasItem(17)and g.heat<12 then ao('¬´–ö—É–ø–∏—Ç–µ —Ç—ë–ø–ª–æ–µ –ø–∞–ª—å—Ç–æ –¥–æ –º–æ—Ä–æ–∑–æ–≤. –í —è–Ω–≤–∞—Ä–µ –æ–Ω–æ —Å—Ç–æ–∏—Ç —Å—Ç–æ–ª—å–∫–æ –∂–µ, –Ω–æ –≤—ã —É–∂–µ –∫–∞—à–ª—è–µ—Ç–µ¬ª.','"Buy a warm coat before the frosts. In January it costs the same, but you are already coughing."')end
if h.housing=='none'then ao('¬´–°–Ω–∏–º–∏—Ç–µ —É–≥–æ–ª. –ü–æ–¥ –∑–≤—ë–∑–¥–∞–º–∏ –∫—Ä–∞—Å–∏–≤–æ, –Ω–æ –∑–≤—ë–∑–¥—ã –Ω–µ –∑–∞–ø–∏—Ä–∞—é—Ç –¥–≤–µ—Ä—å¬ª.','"Rent a room. It is pretty under the stars, but stars do not lock the door."')end
if h.cash>600 and not a9.boss(g)then ao('¬´–î–µ–Ω—å–≥–∏ –≤ –∫–∞—Ä–º–∞–Ω–µ —Ö—É–¥–µ—é—Ç. –ü–æ–ª–æ–∂–∏—Ç–µ –≤ –¥–µ–ª–æ: –ª–∞—Ä—ë–∫ –Ω–µ–±–æ–ª—å—à–æ–π, –∑–∞—Ç–æ —Å–≤–æ–π¬ª.','"Money in a pocket grows thin. Put it into business: a stall is small but your own."')end
if g.job and(h.tenure or 0)>=0 and not h.hasRec then ao('¬´–ü—Ä–æ—Å–∏—Ç–µ –ø–æ–≤—ã—à–µ–Ω–∏–µ –ø–æ—Å–ª–µ —Ç—Ä—ë—Ö –º–µ—Å—è—Ü–µ–≤ –∏ —Å —Ä–µ–∫–æ–º–µ–Ω–¥–∞—Ü–∏–µ–π. –ë–µ–∑ –Ω–µ—ë –≤–∞—Å —Å–ª—É—à–∞—é—Ç –≤–ø–æ–ª—É—Ö–∞¬ª.','"Ask for promotion after three months and with a recommendation. Without it they listen with half an ear."')end
if b.Goods then local f=b.Goods.tip(e.cid);if f then ao(f,f)end end
local p=bV(o)if p then
local ak=ap((ar.meanWeeklyWage(p)or 20)*(ar.econState(p).mult or 1))ao('¬´–í –≥–æ—Ä–æ–¥–µ '..p.ru..' –ø–ª–∞—Ç—è—Ç –æ–∫–æ–ª–æ $'..ak..' –≤ –Ω–µ–¥–µ–ª—é. '..(p.now>0 and'–î–µ–ª–∞—é—Ç —Ç–∞–º: '..b.lower(B.product(p,1))..'¬ª.'or'–ó–∞–≤–æ–¥–æ–≤ –Ω–µ—Ç, –∑–∞—Ç–æ —Ç–∏—Ö–æ¬ª.'),'"In '..p.en..' they pay about $'..ak..' a week."')
if ae(e.slot,I(),2)==1 then an.record(p.id,'jobs',c(' $')..ak..c('RW=Qı'),e.name,false)end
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
if h.energy<4 then b.err=c('ˆ&ÃZ DMAdJV*.');return false end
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
elseif m>=5 then j.line=c('ˆiÈC]UC—ç ILA]DH˜ ¡ J”o›e.');as=4
else j.line=aC(a7.life,e);as=m==0 and 1 or 2 end
aK(h,3,-3)elseif af=='advice'then j.line=j.advice(e);aK(h,2,-2)elseif S==0 then j.line=aC(a7[af],e);aK(h,-1,1)else
local bW=af=='gossip'and b.Events and b.Events.news
if bW and x(4)==1 then j.line=c('˚˜? ')..bW..c('¬ª.')else j.line=aC(bK[af],e,ax)end
if af=='complain'then aK(h,2,-9)else aK(h,4,-3)end
end
if as<0 then cs(e,-as)else
local M,aL=ad.bond(e,ap(as*(1+(b.Goods and b.Goods.bonus('charm')or 0)/100)))
if not aL then b.err=c('˜ÕYRiÈCÃ^ƒ[MCﬁDEo›»+JVh.')end
end
if af=='gossip'and S>0 and j.other and x(8)==1 then
for M,a in ipairs(an.contacts)do if a.name==j.other and a.cid==e.cid then a.trust=V(0,(a.trust or 14)-3);j.said=c('–†Vhs¡sE‡FEZÊVh^[')..a1(a.name)..c(' -3  ı.')end end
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
local h,aS=b.person,u[4]if aS and(aS.cash or 0)<0 and h.cash<-aS.cash then b.err=c('˘CPz@Õ.');return false end
return E.tx(function()local m,ax=u[2],tostring(e.tr)if u[5]and u[5]:find(ax,1,true)then m=m+3 end
if u[6]and u[6]:find(ax,1,true)then m=m-4 end
local a=an.addContact(e.name,e.role,e.cid,0)a.trust=R((a.trust or 14)+m,0,100)local cI=aS and Q.fx(h,aS,{n=e.name,f=e.fem,c=e.cid})or''j.said=nil
j.line=j.fill(u[3],e)..' '..c('˛ ')..(m>0 and'+'or'')..m..'. '..cI
j.ask=nil
return true
end)end
local function cq(e)local h=b.person
if h.energy<10 then b.err=c('˘È”~di10YGD.');return end
if h.learnDay==b.elapsed then b.err=c('˘BÕYdGV PS.');return end
if not b.Week.spend(60)then return end
h.learnDay=b.elapsed;h.energy=V(0,h.energy-7)local cu=L.gainCraft(h,e.craftId,e.trust>=55 and 3 or 2)local v=b.Jobs and b.Jobs.current
if v and v.craftId==e.craftId then v.weeklyPay=b.Jobs.effectivePay(h,v.basePay,e.craftId)end
ad.bond(e,5)j.said=nil
j.line=L.craftName(e.craftId)..': '..(cu or L.craftLevel(h,e.craftId))..'/100. '..({c('˚–†TAjL]F…XV¸.'),c('˚–ïˇ¡ JH–ò ˇ¡HˆKNILA…De¸.'),c('˚˝∆dÏ ^? –êF—ç∆RJ¸.'),c('˚–òL^? –•*H–≠∆]dLFpL÷]¸.')})[I()%4+1]
end
local function ct(e)local h=b.person
if h.cash<4 then b.err=c('˘ $4.');return end
if not b.Week.spend(60)then return end
h.cash=h.cash-4;h.satiety=R((h.satiety or 50)+32,0,100);h.mood=R((h.mood or 60)+7,0,100)local M,aL=ad.bond(e,13)
local bY=b.Items and b.Items.weeklyRoomRent(B.Cities()[e.cid])if bY then an.record(e.cid,'rent','$'..bY..c('/'),e.name,false)end
j.said=nil
j.line=not aL and c('–ïˇ¡ YÛ u=H¿o›eF”√BB@I…‘JDzq.')
or({c('˜ QAXFEZLCL^.'),c('¿ŒQABu=Z‰u^FT ¡KÓ.'),c('˝~UiTMƒIJeEJJH–ëﬂı D^Aq.'),c('˚ˆiPS? –¢‡BAG¸.')})[I()%3+1]
end
local function cp(e)local h=b.person
if I()-(ad.helpedDay[e.name]or-99)<14 then b.err=c('–≠K√W=”q⁄‡H¿YÍSC√W=Q.');return end
E.tx(function()ad.helpedDay[e.name]=I();h.hasRec=true
if h.cash<15 then h.cash=h.cash+12 end
b.log(c('˛'),e.name..c('[ÿpËZ@ÿ¯.'))j.said=nil;j.line=c('˚˛d√B…MH–óÀXı&V¸H–†Z@ÿ¯dRf.')
end)end
function j.give(e,k)local s,h=b.Goods,b.person
local d=az(e)if I()-(j.gift[d]or-99)<7 then b.err=c('˙Û⁄ÿGRW=QıF]C—ç∆ÈCL’.');return false end
local S,aD=s.liking(k,e.tr)
return E.tx(function()if not s.take(k)then return false end
j.gift[d]=I()local m=S==0 and-2 or aj(18,ap((5+aD^0.5*2)*(S==2 and 1.4 or 0.8)))local a=an.addContact(e.name,e.role,e.cid,0)a.trust=R((a.trust or 14)+m,0,100)j.list,j.said=nil,nil
j.line=j.fill(S==2 and{'˚–≠∆? ˙’Bi{M|M}!¸ ¿YG DKpeCtEAL◊JqıKÊ‹.'}or S==1 and{'˚˜fF…D^¸H¿E€jRe[D^F”Í”EA√Î'}
or{'˚–ê..Hf¸H¿YG JıK T—ÑFCÈCKÏÁCÎ'},e)..' '..c('˛ ')..(m>0 and'+'or'')..m..'.'if b.Family and b.Family.p and b.Family.p.n==e.name and m>0 then b.Family.p.love=R(b.Family.p.love+H(m/2),0,100)end
return true
end)end
local function a0()local e,h=ad.selectedNpc,b.person
if not e or not h then b.screen='place';return end
e.trust=ad.findTrust(e.cid,e.name);e.tr=e.tr or 1
local aw=j.moodOf(e)b.header(e.name,e.age..c(' . ¬∑ ')..e.role)
b.card(8,68,116,132)b.Face.who(11,75,1.1,e,aw==1 and 1 or aw==4 and 2 or nil)b.bold(134,72,ad.friendTier(e.trust),220,20);b.text(360,75,e.trust..'/100',106,17,true)b.box(134,100,332,12);b.ink(136,102,H(328*R(e.trust,0,100)/100),8)b.text(134,120,e.trait,332,18);b.text(134,145,c('˜ ')..J(b6[aw]),332,17)
b.text(134,170,e.place..c(' «MAEO[')..(j.known[az(e)]or 0)..'/5',332,16)local i=210
if j.said then i=b.wrap(j.said,i,448,22,3)+4 end
if j.line then i=b.wrap(j.line,i,448,25,j.said and 4 or 6)+4 end
if j.ask then
i=b.wrap(j.askText,V(i+4,300),448,26,5)+10
for d,u in ipairs(aF[j.ask][2])do b.btn(8,i,464,58,J(u[1]),function()j.answer(e,d)end);i=i+64 end
b.bottom(function()j.ask=nil end);return
end
if j.list then
local y=b.Goods.gifts()
b.bold(16,366,c('–ß∆LÿS?'),448,20)if#y==0 then b.wrap(c('˛ÂÕH˝y—ÑUF¯UFOAA÷QAﬁÿıK ]F TZÊÓC◊.'),396,448,25)end
for d=1,aj(8,#y)do local n=b.Items.def(y[d]);b.btn(8+(d-1)%2*236,396+H((d-1)/2)*58,228,52,c(n[2],n[3]),function()j.give(e,y[d])end)end
b.bottom(function()j.list=nil end);return
end
i=366
b.text(16,i-2,c('–†VhFLf:'),448,16)
for d,w in ipairs(ce)do b.btn(8+(d-1)%2*236,i+19+H((d-1)/2)*49,228,44,J(w[2]),function()j.say(e,w[1])end)end
i=i+219
local ai={{c('–£Sdrw'),cq},{c('˙ ¬∑ $4, 1 '),ct}}if b.Goods then ai[#ai+1]={c('¿...'),function()j.list=true end}end
if e.trust>=55 then ai[#ai+1]={c('¿GÂLˇ'),cp}end
local aG=b.Family
if aG and aG.p and aG.p.n==e.name then ai[#ai+1]={c('˜'),b.go('family')}elseif aG and aG.canCourt(e)then ai[#ai+1]={c('˜ÿOC«2 F$4'),function()aG.court(e)end}end
local p=#ai>4 and 152 or 228
local bq=#ai>4 and 3 or 2
for d,u in ipairs(ai)do b.btn(8+(d-1)%bq*(p+4+(bq==2 and 4 or 0)),i+H((d-1)/bq)*49,p,44,u[1],function()u[2](e)end)end
b.bottom(function()b.open('place',3)end)end
local bJ={{{'˚{h},   ı , —ç  :  ${a}. ˛  ı ı,     . ˆ   ¸.'},
{'¿o¡WÒıF¡K’H˚–óHˆCJH${a}FA&VBQVH˙À N÷sC=QF…À¸.'},{'˚˝*BjXQFBpWf h^¯BAJNH˘BUN]Bœ”${a}FN÷sC=QAJSı¸.'}},
{{'˚–•ÛRD^ rYÙWBtO¯H–ßrYÙWCMU“FBWCÒH˘È@ M‡ ${a}WBC=Q¸.'},
{'˚–õZsNKAÛD√@F÷ O dﬁDEQVR —ÑH${a}FA‘’ıH¿h“?¸'}},{{'˚˘Òı&—äMB·Hˆ≈Z&[K ‡ÓH˙ÛRYeFUC√AA${a}WB◊¸.'},
{'˚¿IJM^fFUAK H˝ tFÃptFœi√AA${a}WB√¸.'}},{{'˚–¢¡ˇBN÷UHˆˇ+A◊jFAT+h„ "‹*eF—ç∆À›"H˘Èi√AA${a}WBQÕ¸.'},
{'˚˝^≈OeH˛¡◊FLZ ∆U¡+—çÏH${a}WBrAAY’Ê√TFALÍIt?¸'}},{{'˚ŸB&p—çj@FB @&@H¿‹IB@? –¢N›IC${a}F…]¸.'},
{'˚–ú@dLMAUQrWBqFBDNÊVhS["–ñOwIRŒw@"H¿YOF? –≠∆${a} ◊¸.'}},{},}function j.request(bs,bO)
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
local ba={{{'¿GA ·T'},0.4,0.5,1,0,1,1,95,{'˜ +24. –ò  ı'},{k='now',fx={satiety=24,mood=3},risk={9,{health=-5,energy=-10},{'˘ÛÌBDCfH–ñ◊Kﬁ.'}}}},
{{'˝¡ '},0.7,0.8,2,0,1,1,55,{'˜ +38,  :  -3'},{k='now',sea=true,fx={satiety=38,energy=-3,mood=2}}},{{'–ê'},1.0,1.4,4,1870,1,2,45,{'–ó +2,  +4. ˘  '},{k='now',south=true,g=1,like='136',fx={health=2,mood=4,satiety=8}}},
{{'˝—Ñ  ¡'},0.2,0.3,3,0,1,2,70,{'–ë +16,  +5'},{k='now',g=1,like='2456',fx={energy=16,stress=5}}},{{'–¢ '},0.1,0.2,2,0,1,1,70,{'˘Ni-9FOK&y[YGDI-3'},{k='now',g=1,like='14',fx={stress=-9,energy=-3}}},
{{'˝*Ìy—ÑU'},0.4,0.8,4,1860,1,2,75,{'˛ . –ò :  +7'},{k='now',g=1,like='1356',fx={mood=7,satiety=8},risk={12,{health=-2,stress=4},{'–óWLO EÎ'}}}},
{{'–ú¡RÊhÒ'},0.9,0.7,4,0,1,1,50,{'–ó +3,  +10. –• '},{k='now',g=1,like='1246',fx={health=3,satiety=10}}},{{'–ë '},1.2,1.0,5,0,1,2,65,{'˘ -12,  +8,  -2'},{k='now',g=1,like='1356',fx={stress=-12,mood=8,health=-2,energy=-6}}},
{{'˝ËTWDT'},0.8,0.7,3,0,1,1,70,{'˘Ni-20F*C-4H–£G De'},{k='now',g=1,like='25',fx={stress=-20,mood=6,health=-4,energy=-14},risk={18,{cash=-3,fame=0,mood=-8},{'˘E…]ŒIiA$3.'}}}},
{{'–¢‰√T'},0.2,0.3,3,0,1,1,80,{'˘Ni-10F*C-3'},{k='now',g=1,like='26',fx={stress=-10,health=-3}}},{{'˝ËÁCL'},1.6,3.0,14,0,2,1,70,{'¿Z ÕCp15%H¿NıW=Qı '},{k='keep',n=45,start={stress=4,energy=-4},made={11}}},
{{'–¢¡ ¡'},0.5,1.2,6,0,2,1,60,{'–ó+ËCXUH–õUZ K÷sQ'},{k='keep',n=30,made={8,9,28,29}}},{{'–ú '},0.3,4.0,9,0,2,2,55,{'˙ +10%. –ï¡  '},{k='keep',n=40,g=1,like='56',charm=10,lose={5,{'ˆUN≈oN^R ‰¡RW.'}},made={9}}},
{{'–®¡V+P„'},0.1,0.2,8,0,2,2,45,{'˙ +6%,  '},{k='keep',n=50,g=1,like='1356',charm=6,made={28,9}}},{{'–ó'},0.6,1.5,4,0,2,1,75,{'˘Ni-1RW=QıH–õıK‹P“RÊ‹'},{k='keep',n=50,wk={stress=-1},lose={8,{'–óyK‹M“R È+oÍH–ï À Î'}}}},
{{'–ë '},0.1,0.8,3,0,2,1,55,{'ˆ   +4  ı'},{k='keep',n=24,hot=true,wk={energy=4},zone=3}},{{'˛A^AYXy'},0.2,0.2,7,1860,2,2,60,{'˙ +12%, 10 . –ßı  '},{k='keep',n=10,g=1,like='1356',charm=12}},
{{'–ëS@»Wh'},0.3,0.4,5,0,2,1,65,{'˜ +2. –ò '},{k='keep',n=35,job=2,bad={8,{health=-1,mood=-2},{'¿h÷MƒFLÌ^A‘UIÎ'}}}},
{{'–ì'},1.8,8.0,16,0,3,2,45,{'˘ +3  ı,  . ˜ '},{k='keep',music=true,n=200,wk={mood=3,stress=-2},bad={10,{stress=5},{'˜Œ=ALDMA ÏH¿~ZWC Ï.'}},made={24}}},
{{'–ì—Ñ'},7.0,20.0,34,1898,3,2,45,{'˛:  +4,  $0.5'},{k='keep',n=250,home=true,wk={mood=4,stress=-2,cash=-0.5}},1965},{{'–†¡'},5.0,14.0,30,1926,3,1,55,{'˛:  +3. ˘:  +1'},{k='keep',n=250,home=true,wk={mood=3,stress=1},made={7,2}}},
{{'–¢'},14.0,60.0,85,1951,3,2,60,{'˛:  +5,  -3'},{k='keep',n=300,home=true,wk={mood=5,energy=-3}}},{{'–®]dÛT'},9.0,25.0,38,1870,3,1,50,{'˛Z[$2.5RW=QıFYGDI-4'},{k='keep',n=260,home=true,wk={cash=2.5,energy=-4},craft={2,12},made={8,28}}},
{{'–®'},0.8,1.5,6,0,3,1,55,{'˘Ni-2RW=QıH¿G· ue'},{k='keep',n=150,g=1,like='246',wk={stress=-2},bad={10,{mood=-3},{'–úK&rIYV KË¡ÌŒ=.'}},made={24}}},
{{'–§'},1.1,1.6,32,1895,3,2,40,{'˜:  +2, $1  ı, ¡'},{k='keep',n=180,wk={mood=2,cash=1},craft={23,5},lose={1,{'–§~JKJÃHˆh⁄MR TF”T RJ.'}}}},
{{'¿'},2.0,5.0,8,1893,3,1,65,{'˛Z[=BCp$1RW=QıH–ëqUFU'},{k='keep',n=120,home=true,wk={cash=1},bad={3,{health=-7,stress=8},{'¿oRœH–ëGI~JD¡.'}},made={16,15}},1975},
{{'–§’RÊh'},3.0,10.0,4,0,3,1,55,{'˛:  +1. ˜  '},{k='keep',n=120,home=true,g=1,like='14',wk={mood=1},lose={2,{'–§’&G^ ÃDH–ìVh›F-B◊TH–òÚ-Bf.'}}}},
{{'˝  '},3.2,9.0,2,0,3,1,40,{'˘ -3,  +3. –ï  $0.7  ı'},{k='keep',n=500,g=1,like='14',wk={stress=-3,mood=3,cash=-0.7},bad={9,{energy=-5,mood=1},{'˝K AfBeALO EqZ.'}},lose={1,{'˝K¡≈EQÀH˝‡BÔ¡“F…TM.'}}}},
{{'˘√»Cf'},0.1,0.1,24,1905,3,2,50,{'˜ +3,  -1. –õı '},{k='keep',n=220,g=1,like='256',job=3,wk={stress=-1},lose={2,{'ˆ XCﬁ^F~h+fH–ßfV ÈC….'},city=2},made={14}}},
{{'–£'},1.0,3.0,5,0,3,1,65,{'–£ :  +12  ı,  -2'},{k='keep',n=70,water=true,wk={satiety=12,stress=-2},bad={12,{mood=-2},{'¿MALH–õ‘H¿G+ÍC ‘.'}}}},
{{'–†ZÙR ¡ Z'},1.5,2.0,5,0,4,1,70,{'˘ +5  , '},{k='keep',n=3,g=1,like='134',wk={mood=5,stress=-3,energy=-4},made={23}}},{{'˜hO Ù~V'},0.3,0.3,3,0,4,1,60,{'–® ı ˇ: +20%. –ó 12  ı'},{k='keep',n=12,g=1,like='35',joke=20,made={23}}},
{{'˜ÀSQIUVY'},0.6,0.8,7,0,4,1,55,{'–£¡ +1  ı, 12 . –ë -3'},{k='keep',n=12,wk={energy=-3},craft={11,1},made={23}}},{{'˛ZO+O'},0.9,1.0,8,0,4,1,55,{'–õ  +1, 12 . ˘   ¡'},{k='keep',n=12,wk={stress=2},craft={12,1},made={23}}},
{{'˜Y jyV'},1.4,1.5,12,0,4,2,45,{'¿ +1  ı, 14 . –£'},{k='keep',n=14,wk={mood=-1,stress=-1},craft={14,1},made={23}}},{{'¿V@]dO'},0.7,0.9,5,0,4,1,60,{'˝ +1,  +4  ı. –ëı '},{k='keep',n=14,g=1,like='135',wk={satiety=4},craft={20,1},bad={10,{health=-2,satiety=-5},{'˜≈EVZ Ë¯≈oŒIL*O.'}}}},
{{'–£ —ç'},0.8,1.0,9,1895,4,2,45,{'–≠ +1  ı, 12 . –ë¡ '},{k='keep',n=12,craft={17,1},wk={energy=-2},bad={8,{health=-3},{'ˆiﬁÔ^A€ E]OAÃe.'}},made={23}}},
{{'¿'},0.3,0.4,3,1850,4,1,65,{'–†fTqzE&Œ=OÊ*ÿ'},{k='now',fx={mood=2},guide=true}},{{'–úDB„hB–§T'},0.3,0.3,4,0,5,1,70,{'–ó +8  -6. ˛   '},{k='now',fx={health=8},risk={45,{health=-14,mood=-4},{'–úDBTMfIJH–•*FD.'}}},1962},
{{'ˆ'},0.1,0.1,6,1936,5,1,70,{'–ó +1  ı, 6 '},{k='keep',n=6,wk={health=1}}},{{'–† '},0.4,0.4,3,1840,5,1,65,{'–ó +1,  -2, 5 '},{k='keep',n=5,wk={health=1,mood=-2},sea=true}},
{{'–£LSQ»CTÃ'},0.1,0.1,5,1860,5,1,70,{'˘Ni-25FYGDI-12'},{k='now',fx={stress=-25,energy=-12}}},{{'¿*„YGD'},0.1,0.1,6,1890,5,2,45,{'–ë +35,   -5,  +10'},{k='now',fx={energy=35,health=-5,stress=10}}},
{{'–ëÛiAY'},0.3,0.6,4,1865,5,1,80,{'–ó +5. –©:  -1'},{k='now',fx={health=5,mood=-1},made={10}}},{{'–†ÒCNPÁ'},0.2,0.3,2,0,6,1,80,{'–§wÁ+√:WNi-2RW=QıF12W=Q'},{k='keep',n=12,hands=true,wk={stress=-2,energy=2}}},
{{'˝Ù»+—Ñ]'},0.4,0.4,6,1900,6,1,60,{'˘Òı ËCJ›'},{k='keep',n=60,safe=true,made={7}}},{{'–¢'},0.8,1.3,7,1907,6,1,60,{'ˆ   +5  ı. –ë¡'},{k='keep',n=80,cold=true,wk={energy=5},lose={4,{'–¢NŒ œ œoH–≠∆ÚÕEL=OCV.'}},made={22,16}}},
{{'–ëz¯UV'},0.3,2.0,2,0,7,1,70,{'¿YGH–ßN÷W=Qı jU'},{k='gift',n=1,g=1,like='1356',warm=true}},{{'–ò'},0.5,1.2,4,0,7,1,60,{'˛ :  +6. ˆ   '},{k='now',g=1,like='15',kids=6,fx={mood=3},made={13,24}}},
{{'–§—Ñ*qdT'},0.3,0.6,7,0,7,2,45,{'¿YGs&◊H–•√T'},{k='gift',n=150,g=1,like='146',lose={2,{'–ßÌJ^fIpDH–ß¡Fe.'}},made={17,25,16}}},
{{'˜N]dG'},0.1,0.1,30,0,7,2,40,{'˛ . ˙ +8%. –ó '},{k='keep',n=400,g=1,like='1356',charm=8,keepPrice=true,lose={2,{'–ëGIJDÕœfH–òÚ¡ JDÕœÃ.'},city=2},made={5}}},
{{'–õ~N»+^U'},0.0,0.0,2,1860,7,1,80,{'ˆ·qzT&=H˙”Œ='},{k='now',lottery=true,fx={}}},{{'¿P»+O'},0.5,0.6,3,0,7,1,100,{'–út]dh‹Hˆs√Ê*ÿs*'},{k='now',g=1,like='135',here=0,fx={satiety=16,mood=6}}},
{{'–ìÃ]&DT'},0.2,0.3,2,0,7,1,100,{'–út]dh‹H˜Œ=A¡WCı›'},{k='gift',n=200,g=1,like='35',here=1}},{{'˝ '},1.5,1.6,5,0,7,1,100,{'–ú . ˜ +45, '},{k='now',g=1,like='126',here=2,fx={satiety=45,mood=-1,health=1}}},
{{'˝√eR*O'},0.1,0.2,9,0,7,1,100,{'–ú . ˙ +8%'},{k='keep',n=60,g=1,like='1456',charm=8,here=3}},{{'–†÷]dPT'},0.6,1.0,8,0,7,1,100,{'–út]dh‹H–úDJWJS“'},{k='gift',n=300,g=1,like='246',here=4}},
{{'–ìh»+Mj'},0.4,0.4,6,0,7,1,100,{'–ú . –ó +4,  -8, '},{k='now',g=1,like='256',here=5,fx={health=4,stress=-8,energy=-5}}},{{'ˆj]dM'},0.5,1.2,10,0,7,1,100,{'–ú . –ó ,  +4%'},{k='keep',n=80,g=1,like='14',charm=4,warmth=true,here=6}},
{{'˜€eWÍ'},0.2,0.2,7,0,7,1,100,{'–út]dh‹H˜uw=O qU'},{k='keep',n=200,g=1,like='25',safe=true,here=7}},{{'ˆ@C *Á'},0.8,0.8,4,0,7,1,100,{'–ú . ˘ +8,  +12'},{k='now',g=1,like='13456',here=8,fx={mood=8,satiety=12}}},
{{'–•√DM»+'},1.1,1.0,12,0,7,1,100,{'–út]dh‹H–ëˇC”'},{k='keep',n=300,g=1,like='36',here=9,wk={mood=1},bad={6,{stress=4},{'ˆ CLTMŒIqCÃ¯H–£DMÎ'}}}},
}local s,bb={},{}for M,m in ipairs(ba)do
local k=#P+1
P[k]={k,m[1][1],m[1][2],m[2],m[3],m[4],m[5],m[6]==1 and 1 or m[6]==5 and 7 or 3,nil,m[11]}m[10].dep,m[10].class,m[10].seen=m[6],m[7],m[8]s[k]=m[10];bb[k]=m[9]end
q.G,q.first=s,aH
local b7={1,5,2,2,3,4,6,6,6,3,6,6,6,6,5,5,2}local bC=#ba
ba=nil
local b3={{'–ï'},{'˙'},{'˛'},{'˝'},{'–ê'},{'˛'},{'¿'},{'˜ '}}function q.dep(k)return s[k]and s[k].dep or b7[k]end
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
local C=aI.swapActiveTown(F)local ak=q.payout(o,k)if(C.cash or 0)<ak then return false,c('ˆ TC€Az@Õ')end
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
if f.fx.satiety and h.satiety>=96 and not f.fx.mood then b.err=c('ˆ .');return false end
return E.tx(function()q.take(k)local o=''if f.lottery then
local _=x(1000)local by=_<=2 and 250 or _<=12 and 40 or _<=50 and 10 or _<=143 and 3 or 0
o=by>0 and Q.fx(h,{cash=by,mood=by>=10 and 12 or 5},{})..c(' ˘ZN&VM!')or Q.fx(h,{mood=-1},{})..' '..({c('–úH–óPEB*.'),c('˘CP^EYe+¯—Ñ·H˝‰r.'),c('ˆJ^zJBKqÕ.')})[x(3)]
else
o=Q.fx(h,f.fx,{})if f.risk and x(100)<=f.risk[1]then o=o..' '..Q.fx(h,f.risk[2],{})..' '..J(f.risk[3])end
if f.kids and b.Family then local m=0;for M,d in ipairs(b.Family.atHome())do d.bond=R(d.bond+f.kids,0,100);m=m+1 end;if m>0 then o=o..c(' ˛UAR‹hÎ')end end
if f.guide then
local y,g,i={},B.xy(b.hero)for t,a in ipairs(B.Cities())do if not a.ghost and a.cells[1]and a.cells[1]~=b.hero and not an.visited[t]then local u,D=B.xy(a.cells[1]);y[#y+1]={math.abs(u-g)+math.abs(D-i),t}end end
table.sort(y,function(u,D)return u[1]==D[1]and u[2]<D[2]or u[1]<D[1]end)
for d=1,aj(2,#y)do
local a=B.Cities()[y[d][2]]an.record(y[d][2],'jobs',c(' $')..ap((ar.meanWeeklyWage(a)or 20)*(ar.econState(a).mult or 1))..c('RW=Qı'),c(''),false)an.record(y[d][2],'rent','$'..A.weeklyRoomRent(a)..c('/'),c(''),false)
o=o..(d==1 and c(' Ÿƒe[')or', ')..B.title(a)end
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
local f=s[n[1]]if f and f.here==F%10 then return c('˚–ë , : '..b.lower(n[2])..'. ˆ      ¸.')end
end
end
local cP={}function q.week(h,bT)local aU,al,aP=cr(),{mood=0,stress=0,health=0,energy=0,cash=0,satiety=0},{}local o=B.city(b.hero)local bQ,G=b.heat(b.hero),b.current()local v=b.Jobs and b.Jobs.current
for k=aH,#P do
local f=s[k]
local W=f.k~='now'and cO(k,aU)if W then
local cy=not(f.hot and bQ<24)and not(f.cold and bQ>0)and not(f.hands and not(v and(v.load or 1)>=2))and not(f.water and not(o and bx(o)))and not(f.home and not aU)if cy then
for d,O in pairs(f.wk or{})do al[d]=al[d]+O end
if f.craft and(f.craft[2]<=2 or I()%(f.craft[2]*7)<7)then aP[#aP+1]=f.craft[1]end
if f.bad and x(100)<=f.bad[1]then Q.fx(h,f.bad[2],{});b.log(c('ˆˇ'),J(f.bad[3]))end
end
if W=='bag'then
local co=f.lose and x(100)<=f.lose[1]and not(f.lose.city and(not o or o.class<f.lose.city))and not(b.jailed and b.jailed())
if co then q.take(k);b.log(c('ˆˇ'),J(f.lose[2]));if bT then bT.note=J(f.lose[2])end
else
q.w[k]=(q.w[k]or f.n or 50)-1
if q.w[k]<=0 then
q.take(k)b.log(c('ˆˇ'),c(P[k][2],P[k][3])..(f.dep==4 and c('[ﬁS”A~ÿ”Œ=.')or k and f.warm and c(': .')or f.dep==5 and c('[jy^Œ.')or c('[~È^E◊¡.')))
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
function q.buyUsed(F,Y)local h,n,f=b.person,P[Y.id],s[Y.id]if h.cash<Y.pr then return false,c('˘CPz@Õ')end
if(A.bag[Y.id]or 0)>0 then return false,c('–¢TRˇIRf ÈCt.')end
if not f.home and(L.curWeight(h)+n[4]>L.maxWeight(h)or L.curVolume(h)+n[5]>L.maxVolume(h))then return false,c('˘CLˇU“R.')end
return E.tx(function()h.cash=h.cash-Y.pr;q.sold[Y.key]=1
if f.home then local C=aI.swapActiveTown(F);C.locker[Y.id]=(C.locker[Y.id]or 0)+(Y.dud and 0 or 1);C.dirty=true
elseif not Y.dud then A.bag[Y.id]=1;q.w[Y.id]=V(4,H(f.n/2))end
b.err=Y.dud and c('˛ZBˇIJM^fIpDFo¡WBÃOH¿Gÿ¯BÈC…].')or f.home and c('˝@EA~J@EpJOC(˚–ñ^¡¸).')or c('¿V÷[ˇ¡⁄ÈS.')
return true
end)end
local function cF()local F,o,h=B.S(b.hero),B.city(b.hero),b.person
if not F or not o then b.screen='place';return end
local C=q.restock(aI.swapActiveTown(F))b.header(c('–ú'),c('–ë ')..L.curWeight(h)..'/'..L.maxWeight(h)..c(' , ')..L.curVolume(h)..'/'..L.maxVolume(h)..c('  ¬∑  $')..(C.cash or 0))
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
b.wrap(o.ghost and c('¿XAD[V&ıB…V›.')or c('ˆ —çZ w¯CwIDH˘V+o◊≈N◊Eƒ€FBs√ZÊÓCLA√Î'),190,444,26)
end
local u,D=b.pager(634,#a4,5)for d=u,D do
local i=162+(d-u)*93
b.card(8,i,464,88)if q.d==8 then
local Y=a4[d];local n=P[Y.id]b.bold(16,i+5,c(n[2],n[3]),300,19);b.text(318,i+7,c(' $')..A.localPrice(o,n),146,16,true)b.text(16,i+28,A.note(Y.id),446,16)
b.text(16,i+58,c('LNÙ]F÷ÊJ'),320,16)b.btn(344,i+46,126,40,c('˝ $')..Y.pr,function()local U,G=q.buyUsed(F,Y);if not U then b.err=G end end)else
local n=a4[d];local k=n[1]local br,a5,a2,f=A.localPrice(o,n),C.stock[k]or 0,A.hasItem(k),s[k]
local cH=f and(br<=n[6]*0.8 and c(' ¬∑ ¡')or br>=n[6]*1.25 and c(' ¬∑ '))or''b.bold(16,i+5,c(n[2],n[3]),270,19)b.text(288,i+7,n[4]..c('  ¬∑ ')..n[5]..c(' ')..cH,178,16,true)b.text(16,i+28,A.note(k),446,16)
local a3=a2 and f and f.n and q.w[k]b.text(16,i+58,(a5>0 and a5..c(' .')or'')..(a3 and c(' . ')..a3 or a2 and c(' ')or''),120,16)local bX=f and f.k=='now'if a2 and bX then b.btn(138,i+46,100,40,c('¿'),function()q.use(k)end)
elseif a5>0 and not n[9]and not bX then
b.btn(138,i+46,100,40,c('˘ '),function()local U,aA=A.buy(F,k,true);b.err=U and c('˝@EA~J@EpJOC(˚–ñ^¡¸).')or aA
end)end
if a2 and not n[9]then b.btn(241,i+46,114,40,c('¿G $')..q.payout(o,k),function()local U,aA=A.sell(F,k);b.err=not U and(aA or c('˘ .'))or nil end)end
if a5>0 then b.btn(358,i+46,112,40,c('˝ $')..br,function()local U,aA=A.buy(F,k,false);b.err=not U and aA or nil end)end
end
end
b.bottom(b.go('place'))end
local function aV()q.w,q.sold,q.cents,q.d,q.line={},{},0,1,nil end
E.reg('goods',{reset=aV,week_end=q.week,extra=function()local r={};for d in pairs(q.sold)do r[#r+1]=d end;return{w=q.w,s=r,c=ap((q.cents or 0)*100)}end,setExtra=function(g)aV();q.w=g.w or{};for M,d in ipairs(g.s or{})do q.sold[d]=1 end;q.cents=(g.c or 0)/100 end,
screens={shop=cF},})
end
