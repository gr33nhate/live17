local y=L17
do
local b=y.V
local N,O,B,S,T,aE=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp,y.math.abs
local c,z,i,aT,aL=b.L,b.Hands,b.Pen,b.Rules,b.Odds
local s,ah,L,u=z.G,z.finish,z.act,b.Scene.dice
local x,aD,be,Z=b.World,b.Hero,b.Transit,b.Gigs
local aQ,aN,aG=math.sin,math.cos,math.pi
local function A(t)return c(t[1],t[2])end
local function ai()return b.elapsed or 0 end
s.wire={name={'÷ ù'},at={438,64}}aT.add('wire',s.wire.name,{'÷sOIT^ëã qsJOP]ZECUJ.'},
{'øSC*ëãFLZRsSCÆX&YáC*İsO^wu@BJr*MO^EÒHÀGXAhğÎTõíBhÆXKwIMæHøMB*w^ÆX&ÚWJoVíEÑZEÉFÔV ÆÓV.'},
{'ÀGXéQCSHĞ§]eCğËMFôRCùeT.'})local cr,cs={0,1,0,-1},{-1,0,1,0}function s.wire.new(a,af)local D,ao,l=af==1 and 5 or 6,af==3 and 6 or 5,af==1 and 3 or 4
local am
for ab=1,60 do
if ab%4==0 then b.pause(3)end
local a4,at,ax={},{},0
for G=1,l do
local bD
for G=1,12 do
local K=u(D*ao)if not a4[K]then
local g,ci,dV={K},{[K]=true},4+u(5)while#g<dV do
local V={}for _=1,4 do local f,e=(K-1)%D+cr[_],N((K-1)/D)+cs[_];local H=1+f+e*D
if f>=0 and f<D and e>=0 and e<ao and not a4[H]and not ci[H]then
local cj=0;for q=1,4 do local o,w=f+cr[q],e+cs[q];if o>=0 and o<D and w>=0 and w<ao and ci[1+o+w*D]then cj=cj+1 end end
if cj==1 then V[#V+1]=H end
end end
if#V==0 then break end
K=V[u(#V)];ci[K]=true;g[#g+1]=K
end
local o,w=g[1],g[#g]if#g>=4 and aE((o-1)%D-(w-1)%D)+aE(N((o-1)/D)-N((w-1)/D))>=2 then bD=g;break end
end
end
if not bD then break end
for G,C in ipairs(bD)do a4[C]=true end
at[#at+1]=bD;ax=ax+#bD-1
end
if#at==l and(not am or ax>am.all)then am={list=at,used=a4,all=ax};if ax>=l*4.6 then break end end
end
if not am then am={list={{1,2,3,4},{D+1,D+2,D+3,D+4},{2*D+1,2*D+2,2*D+3,2*D+4}},used={},all=9}end
a.w,a.h,a.p,a.l,a.b,a.cut=D,ao,{},{},{},0
for d,g in ipairs(am.list)do a.p[d]={g[1],g[#g]};a.l[d]={}end
for C=1,D*ao do if not am.used[C]and u(5)<=2 and#am.list==l then a.b[#a.b+1]=C end end
a.m=am.all+7-af;a.look=u(99999);a.sol=am.list
end
local function bC(a,C)for d,g in ipairs(a.p)do if g[1]==C or g[2]==C then return d,true end;for G,H in ipairs(a.l[d])do if H==C then return d,false end end end
for G,H in ipairs(a.b)do if H==C then return 0,true end end
end
function s.wire.left(a)local l=a.m-a.cut;for G,Y in ipairs(a.l)do l=l-B(0,#Y-1)end;return l end
local function bY(a,d)local Y,g=a.l[d],a.p[d];return#Y>1 and(Y[#Y]==g[1]or Y[#Y]==g[2])end
s.wire.joined=bY
function s.wire.tap(a,C)local d,c2=bC(a,C)
local K=a.at
local Y=K and a.l[K]if Y and#Y>0 and C~=Y[#Y]and(not d or d==K and c2 and Y[1]~=C)and not bY(a,K)then
local o=Y[#Y];local f,e,P,t=(o-1)%a.w,N((o-1)/a.w),(C-1)%a.w,N((C-1)/a.w)if f~=P and e~=t then b.err=c('ÀGX ÁKZEÒ:RòFO @B.');return end
local l=B(aE(P-f),aE(t-e));local bu,bv=(P>f and 1 or P<f and-1 or 0),(t>e and 1 or t<e and-1 or 0)for h=1,l do local H=1+f+bu*h+(e+bv*h)*a.w;local V,q=bC(a,H);if V and not(H==C and V==K and q)then b.err=c('Ğ¢]pZHÀGXAh[dTQß.');return end end
if l>s.wire.left(a)then b.err=c('ÀGXéQCW@ßH÷OSCÏ+ñ');return end
for h=1,l do Y[#Y+1]=1+f+bu*h+(e+bv*h)*a.w end
if bY(a,K)then
a.at=nil
local ax=true;for m=1,#a.p do ax=ax and bY(a,m)end
if ax then ah(a.cut<=1 and 3 or a.cut<=4 and 2 or 1,c('Ğ©Áuz@OW&ãSFwOKBzSßHĞ˜ VFBÑÄ~äD.'))end
end
return
end
if not d or d==0 then b.err=not K and c('÷YMAYSC*ëã @BsJOP.')or c('÷õAÆX hfÌ.');return end
local ap=a.l[d]if c2 then
if#ap==1 and ap[1]==C then a.l[d]={};a.at=nil;return end
if#ap>1 then a.cut=a.cut+1 end
a.l[d]={C};a.at=d
else for m,H in ipairs(ap)do if H==C then if m<#ap then for r=#ap,m+1,-1 do ap[r]=nil end;a.cut=a.cut+1 end;a.at=d;break end end end
if a.cut>=a.m-4 then ah(0,c('üQêAyÈÅæHĞ¥ÚpÁ F[ä.'))end
end
local function du(d,f,e)if d==1 then
i.path({f-5,e-2,f-2,e-10,f,e-3,f+2,e-10,f+5,e-2});i.box(f-5,e+8,10,9);i.path({f-5,e+12,f+5,e+12});i.ball(f,e-4,13,2)elseif d==2 then
i.ball(f,e+14,3,1);i.shape({f-15,e+10,f-10,e+2,f-9,e-8,f-3,e-15,f+3,e-15,f+9,e-8,f+10,e+2,f+15,e+10},3)
elseif d==3 then
i.ball(f,e-3,3,1);for m=0,2 do local o=m*2.094+0.4;i.shape(i.oval(f+aN(o)*8,e-3+aQ(o)*8,6,5,8),4)end;i.ball(f,e-3,15,2);i.solid(f-9,e+13,18,4)else
i.ball(f-5,e-1,7,4);i.solid(f+6,e-7,8,3);i.ball(f+10,e+4,3,1);i.box(f-16,e-13,32,27)
end
end
local function dA(a)local h=N(O(438/a.w,400/a.h));return h,N(240-h*a.w/2),130 end
local function dX(d,aZ,cp,a_,cq)local a0=cp==cq;local o,w=O(aZ,a_),O(cp,cq);local l=B(aE(aZ-a_),aE(cp-cq))if d==1 then if a0 then b.ink(o,w-3,l,7)else b.ink(o-3,w,7,l)end
elseif d==2 then if a0 then b.ink(o,w-5,l,3);b.ink(o,w+3,l,3)else b.ink(o-5,w,3,l);b.ink(o+3,w,3,l)end
elseif d==3 then for m=0,l-8,14 do if a0 then b.ink(o+m,w-4,9,9)else b.ink(o-4,w+m,9,9)end end
else if a0 then b.ink(o,w-1,l,3)else b.ink(o-1,w,3,l)end;for m=4,l-4,14 do if a0 then b.ink(o+m,w-6,3,13)else b.ink(o-6,w+m,13,3)end end end
end
function s.wire.draw(a,e)local h,bG,bH=dA(a)local bz=s.wire.left(a)b.text(16,70,c('ÀGXAyQF&')..bz..c(' tÈÅWy')..a.cut,410,19)local function K(C)return bG+((C-1)%a.w+0.5)*h,bH+(N((C-1)/a.w)+0.5)*h end
i.show('wire'..a.look,8,116,471,548,function()for d,g in ipairs(a.p)do for q=1,2 do
local f,r=K(g[q]);local j=h/2-8
if q==1 then du(d,f,r)else i.solid(f-4,r-16,8,5);i.solid(f-4,r+12,8,5);i.shape({f-9,r-11,f+9,r-11,f+9,r+12,f-9,r+12},2)end
i.box(f-j,r-j,j*2,j*2);i.box(f-j-3,r-j-3,j*2+6,j*2+6)
end end
for G,C in ipairs(a.b)do local f,r=K(C);local j=h/2-5
for m=0,2 do i.path({f-j,r-j+12+m*(j*0.6),f+j*0.2,r-j+9+m*(j*0.6),f+j,r-j+13+m*(j*0.6)})end
i.shape({f-j,r-j,f+j,r-j,f+j,r+j,f-j,r+j},4)end
for C=1,a.w*a.h do local f,r=K(C);i.ball(f,r,3,1)end
for q=0,3 do i.ball(q%2==0 and bG-4 or bG+h*a.w+4,q<2 and bH-4 or bH+h*a.h+4,4,2)end
i.box(bG-10,bH-10,h*a.w+20,h*a.h+20);i.box(bG-13,bH-13,h*a.w+26,h*a.h+26)end)b.oy=b.oy or 0;local V=b.oy;b.oy=0
for d,Y in ipairs(a.l)do
for m=2,#Y do local aZ,bI=K(Y[m-1]);local a_,bJ=K(Y[m]);local j=h/2-5
local G,dx=bC(a,Y[m-1]);local G,dy=bC(a,Y[m]);local bu,bv=(a_>aZ and 1 or a_<aZ and-1 or 0),(bJ>bI and 1 or bJ<bI and-1 or 0)if dx then aZ,bI=aZ+bu*j,bI+bv*j end;if dy then a_,bJ=a_-bu*j,bJ-bv*j end
dX(d,aZ,bI,a_,bJ)end
for m,H in ipairs(Y)do local G,q=bC(a,H);if not q then local f,r=K(H);local cM=a.at==d and m==#Y;local j=cM and 11 or 6;b.ink(f-j,r-j,j*2+1,j*2+1);if cM then b.cut(f-6,r-6,13,13)end end end
end
for d,g in ipairs(a.p)do for q=1,2 do local f,r=K(g[q]);local j=h/2-8
b.cut(f+j-19,r-j+1,18,20);b.bold(f+j-20,r-j+1,tostring(d),18,17,true)if a.at==d and#a.l[d]>0 and a.l[d][1]==g[q]then for m=4,6 do b.box(f-j-m,r-j-m,(j+m)*2,(j+m)*2)end end
end end
for C=1,a.w*a.h do local f,r=K(C);b.hit(f-h/2,r-h/2,h,h,L(function()s.wire.tap(a,C)end),'nail '..C)end
b.oy=V
b.wrap(a.at and c('ösSCÆX ')..a.at..c(' uCq]CUG.')or c('øSC*ëã BsSCÆX usJOPõ q]CUG.'),534,444,23,2)
b.btn(8,594,464,58,c('óÊzEáDJ'),L(function()a.quit=1;ah(0,c('÷ÖÆÁ zHödLNMBDÅå.'))end))end
s.wheel={name={'÷OIWÎ'},at={438,64}}
aT.add('wheel',s.wheel.name,{'÷ŞIÿeUCWÎEBLçìpUHúu[ÔIeCVÁ.'},{'÷YMAÅSFÌ*BáhLJHóZ]fzoCæ&ÃE*CÑÄWEJ Á ÿÁ LòÌHÀİCTÕELjANSCrNÛ XÌFhİsõõ Bhr&XÇCÈseHşáCYğÁFZdhpDŞ.'},
{'ü~áîAXY&LîC+Á ÒÔŞIõõ åHĞ‘Û uBÛFqTÕ^W^eñ'})local bP={{'ú'},{'ú'},{'À'},{'Ğ—'}}
local cw={{{'Ğ‘ê OêALQ@IEjCBÜËIALjZ.'},{'Ğœ*LMAîs AWHóMBrTY×.'}},
{{'øõ Á ÕHüuÁéÈrE^ÌG.'},{'şJKÁéôõFá*DMI*ÉHúWM.'}},
{{'÷~GY~jFfIÙùHü+BïCYM.'},{'ÀX@FLDÏFJÏHĞ—ÎIBÙRÁ D.'}}}
function s.wheel.new(a,af)a.st,a.where,a.n,a.err,a.oil,a.last=1,u(3),{0,0,0,0,0},0,1,nil
local d=u(5)local function aO(_)d=(d-1+_)%5+1;a.n[d]=a.n[d]+1 end
for G=1,5 do aO(2)end
for G=1,1+af*2 do aO(u(2)==1 and 2 or 3)end
end
local function ak(a,aR)a.err=a.err+1;a.msg=aR
if a.err>=4 then ah(0,c('ü[ÎEğW@EYNwHĞ“BKyJFBC O å+æ.'));return true end
end
function s.wheel.prop(a,d)a.put=d~=3 and a.where==d and d or nil
if a.where==d then a.msg=d==3 and c('öNU&ÎIBÙuGU.')or d==1 and c('üBL WÁHĞœ*ğsMAQ.')or c('şİêL ÕJHĞ¢ğIÚhZV.')
else if ak(a,A(cw[a.where][2]))then return end;a.put=a.where~=3 and a.where or nil end
a.st=2
end
function s.wheel.across(a,d)return not a.last or(d-a.last)%5==2 or(d-a.last)%5==3 end
function s.wheel.nut(a,d)if a.st~=2 and a.st~=4 then return end
if a.n[d]<1 then b.err=a.st==2 and c('Ğ­AïCfzY.')or c('Ğ­AïCQÌÙ.');return end
local bW=s.wheel.across(a,d)or a.free
a.n[d]=a.n[d]-1;a.msg=nil
if not bW and ak(a,a.last==d and c('Ğ¢ACêAJALHü[ÎEiÌEBLòÌİIW.')or c('÷İs~THü[ÎEğW@.'))then return end
a.free=nil;a.last=d
local bz=0;for m=1,5 do bz=bz+a.n[m]end
if bz>0 then return end
if a.st==2 then a.st,a.last,a.msg=3,nil,nil;return end
ah(a.err==0 and 3 or a.err==1 and 2 or 1,a.err==0 and c('ü[ÎEDMETuGUH÷ÙGCàEyOuQ.')or c('Ğ•VH÷àê@VFTuÈTFWZJ~JÓ.'))
end
function s.wheel.lift(a)a.st,a.last,a.msg=4,nil,nil;for m=1,5 do a.n[m]=1 end end
local function cn(f,e,j,a0)if a0 then i.ball(f,e,5,1);i.ball(f,e,j*0.5,2);i.ball(f,e+3,j+5,1,j-5);return end
i.ball(f,e,5,1);for d=0,4 do local o=d*2*aG/5;i.ball(f+aN(o)*j*0.36,e+aQ(o)*j*0.36,2.5,1)end
i.ball(f,e,j*0.58,2);i.ball(f,e,j,1)end
local function dP(a)local a3,ad,bE=b.year<1948,a.st==3,a.where==1 and 0.085 or 0
local dq,dr=128,372
local function K(o,f,e)return dq+f*aN(o)-e*aQ(o),dr+f*aQ(o)+e*aN(o)end
local bf=bE-(ad and 0.075 or 0)
local function k(...)local m,V={...},{};for d=1,#m,2 do V[d],V[d+1]=K(bf,m[d],m[d+1])end;return V end
local function F(a1,...)i.shape(k(...),a1)end
local function a9(f,e,j,a1,w)local o,_=K(bf,f,e);i.ball(o,_,j,a1,w)end
local j=a3 and 37 or 34
local function bp(f,e)return K(bE,f,e)end
if a.put==1 then for G,m in ipairs({{46,0},{-46,0}})do local f,e=bp(m[1],m[2]-9);i.shape(i.soft({f-13,e+9,f-10,e-8,f+4,e-12,f+13,e-3,f+13,e+9},1),3)end end
if ad then
local f,e=bp(150,0);local G,v=K(bf,150,a3 and-42 or-26)i.solid(f-18,v,36,5);local ao=e-v-12
for d=0,1 do local o,w=v+5+ao*d/2,v+5+ao*(d+1)/2;i.path({f-14,o,f+14,w});i.path({f+14,o,f-14,w});i.path({f-11,o,f+17,w});i.path({f+11,o,f-17,w})end
i.solid(f-22,e-8,44,8)if a.put==2 then i.box(f-40,e,80,9)end
local o,w=K(bf,210,-j);i.ball(o,w,5,1);i.ball(o,w,15,2)
local P,t=bp(304,0);cn(P,t-j,j)elseif a.put==2 then local f,e=bp(150,0);i.box(f-40,e-2,80,9)end
local c0=a.where==2 and 6 or 0
do local f,e=K(bf,0,-j+c0);cn(f,e,j)end
if not ad then local f,e=K(bf,210,-j+c0);cn(f,e,j,true)end
local function bR(f,aM,br)local g={};for d=0,12 do local q=aG+d*aG/12;g[#g+1]=f+aN(q)*aM;g[#g+1]=br+aQ(q)*aM end;return k(table.unpack(g))end
if a3 then
i.shape(bR(0,50,-38),4);i.shape(bR(210,50,-38),4);F(1,44,-34,166,-34,166,-27,44,-27)a9(250,-98,12,2);a9(250,-98,5,1);F(1,244,-86,250,-86,250,-60,244,-60)F(3,-24,-92,-24,-126,24,-126,24,-92);F(3,34,-92,34,-126,84,-126,90,-92)i.path(k(29,-130,29,-40));i.path(k(94,-86,94,-40));F(1,68,-78,84,-78,84,-74,68,-74)
for d=0,5 do i.path(k(124+d*13,-82,124+d*13,-52))end
F(1,232,-96,240,-96,240,-40,232,-40)F(1,-44,-140,104,-140,108,-132,-44,-132)F(2,-38,-34,-38,-134,92,-134,100,-96,236,-92,236,-34)else
i.shape(bR(0,42,-26),2);i.shape(bR(210,42,-26),2)
a9(256,-56,8,2,9);F(1,-66,-62,-58,-62,-58,-50,-66,-50)F(1,236,-36,270,-36,270,-27,236,-27);F(1,-74,-36,-44,-36,-44,-27,-74,-27)F(3,12,-82,30,-112,72,-112,72,-82);F(3,79,-82,79,-112,116,-112,150,-82)i.path(k(76,-116,76,-30));i.path(k(154,-78,150,-30));F(1,84,-70,100,-70,100,-66,84,-66);F(1,12,-70,28,-70,28,-66,12,-66)
i.path(k(-60,-58,250,-56))F(2,-66,-26,-68,-66,-56,-78,-6,-84,20,-116,34,-122,112,-122,124,-116,162,-80,246,-72,264,-58,266,-26)end
local cx,cz=K(bE,-124,0)for q=0,3 do i.path({8,cz+q+(8-cx)*bE,471,cz+q+(471-cx)*bE})end
if a.where==1 then local f,e=bp(318,0);i.solid(f-3,e-62,5,62);i.shape({f-22,e-62,f,e-100,f+22,e-62},2);i.shape({f-9,e-68,f+9,e-68,f+9,e-80},1)
elseif a.where==2 then for d,m in ipairs({{58,390,34},{190,398,44},{330,392,50},{424,400,30}})do i.ball(m[1],m[2],m[3],d%2==0 and 4 or 3,7)end
for d=0,14 do local f,e=20+d*31,146+d*47%90;i.path({f,e,f-7,e+16})end
else for d=0,3 do i.solid(40+d*120,396,56,5)end end
for d=0,2 do local f=28+d*170;local e=158+d*47%30;i.path({f,e,f+10,e-8,f+20,e})end
i.hill(150,340,130,70);i.hill(370,340,150,96)end
local aB,aa,aM=240,280,140
local function ds(a)i.show('wheel_n'..(a.st==2 and 1 or 2),8,128,471,432,function()if a.st==4 then i.ball(aB,aa,20,2)else i.ball(aB,aa,20,3)end
for d=0,4 do local o=(d+0.5)*2*aG/5-aG/2;i.ball(aB+aN(o)*82,aa+aQ(o)*82,11,1)end
i.ball(aB,aa,100,2);i.ball(aB,aa,106,2);i.ball(aB,aa,121,1);i.ball(aB,aa,124,2)if a.st==2 then i.ball(aB,aa+6,aM+8,1,aM-2)else i.ball(aB,aa,aM,1)end
local g={};for d=0,24 do local o=aG+d*aG/24;g[#g+1]=aB+aN(o)*168;g[#g+1]=aa+16+aQ(o)*160 end
i.path(g);for q=1,2 do local m={};for d=1,#g,2 do m[d],m[d+1]=g[d],g[d+1]-q end;i.path(m)end;i.mark(g)i.path({8,aa+16,aB-168,aa+16});i.path({aB+168,aa+16,471,aa+16});i.lines(8,150,463,9,4)for q=0,3 do i.path({8,(a.st==2 and 422 or 427)+q,471,(a.st==2 and 422 or 427)+q})end
end)local function bx(f,e,j)local g={};for q=0,6 do g[#g+1]=S(f+aN(q*aG/3)*j);g[#g+1]=S(e+aQ(q*aG/3)*j)end;b.g:polyline(g)end
for d=1,5 do
local o=(d-1)*2*aG/5-aG/2;local f,r=S(aB+aN(o)*58),S(aa+aQ(o)*58)local l=a.n[d]if a.st==2 and l==0 then b.ink(f-4,r-4,9,9);bx(f,r,10)
elseif a.st==4 and l==0 then for j=1,18 do bx(f,r,j)end
else
bx(f,r,19);bx(f,r,18)if a.st==2 then b.bold(f-18,r-12,tostring(l),36,22,true)else b.ink(f-3,r-3,7,7)end
if a.last and(a.free or s.wheel.across(a,d))then for j=23,26 do bx(f,r,j)end end
end
b.hit(f-32,r-32,64,64,L(function()s.wheel.nut(a,d)end),'nut '..d)
end
end
function s.wheel.draw(a,e)if not a.st then s.wheel.new(a,2)end
for d,v in ipairs(bP)do local f=8+(d-1)*106
if d==a.st then b.bold(f,68,d..'. '..A(v),106,16);b.line(f,90,f+92,90);b.line(f,91,f+92,91);b.line(f,92,f+92,92)else b.text(f,68,d..'. '..A(v),106,16)end end
local V=b.oy;b.oy=0
if a.st==1 or a.st==3 then i.show('wheel_c'..a.st..a.where..(a.put or 0)..(b.year<1948 and 1 or 2),8,128,471,412,function()dP(a)end)else ds(a)end
b.oy=V
local q=c('ú: ')..a.err..c('  4')if a.st==1 then
local I=b.wrap(A(cw[a.where][1]),402,444,24,3)
b.bold(16,I+4,c('Ğ§ÄLS?'),440,20)for d,v in ipairs({c('ü  Á'),c('şİrL ÕJ'),c('øàFBÙuDS')})do b.btn(8,490+(d-1)*56,464,50,v,L(function()s.wheel.prop(a,d)end))end
elseif a.st==3 then
b.wrap(c('Ğ“BŞFá**ÕJHØUCWÎEÁKÕ.'),406,444,24,2)b.text(16,462,q,440,18)b.btn(8,500,464,62,c('óçìpU'),L(function()s.wheel.lift(a)end))
else
b.bold(16,424,q,440,19)local I=452;if a.msg then I=b.wrap(a.msg,I,444,24,2)end
if not a.msg or not a.last then b.wrap((a.free and c('ĞœîETÌH÷äqÒÔŞIõõ å.'))or(not a.last and(a.st==2 and c('úzoCæHĞ§ÃEÑÄWELjZyDMİHøOCqõ.')or c('Ğ¢ğIpzSCTõ EJHøOCqõ.')))
or c('÷sõÿ~NÛ XÌ&XÇCÈse.'),I,444,24,3)end
if a.st==2 then b.btn(8,548,464,56,a.free and c('üÌÏ&NSCõõ')or a.oil>0 and c('üÌIáîAtXÚJ')or c('ĞœîEW@İ'),L(function()if a.oil>0 and a.last then a.oil,a.free,a.msg=0,1,nil elseif a.oil>0 then b.err=c('óêhÌU&YÊÒÔqõ.')end end))end
end
end
s.motor={name={'Ğœ '},at={438,64}}aT.add('motor',s.motor.name,{'øFÄîMİFpOIBpÉ.'},{'÷òrIeYFOrIÃÜHøSC*zuAVMõ&SFÕEBEÑZEÉHĞ“MêYKÕFÅDuVH÷á*AVMFEWZG^ÕFALîC+Á ïCVHøSC*VMIBpOCÁ.'},
{'ÀGòêBÌFp*wôHøYCqNsÇ&ÙuDÅñ'})local bM={{{'Ğ‘'},{'ü'},{'ø'},{'Ğ¤'},{'üõ'}},{{'Ğ‘'},{'À'},{'ü'},{'Ğ¢Á'},{'÷'}}}
function s.motor.new(a,af)local l=af==1 and 1 or af==2 and u(2)or 2
a.f,a.s={},{};while#a.f<l do local o,w=u(2),u(5);if not a.f[1]or a.f[1][1]~=o or a.f[1][2]~=w then a.f[#a.f+1]={o,w}end end
a.all,a.t,a.wrong,a.looks=l,14+l*21,0,0
end
local function cB(a,j,d)for C,n in ipairs(a.f)do if n[1]==j and n[2]==d then return C end end end
function s.motor.flows(a,j,d)for m=1,d do if cB(a,j,m)then return false end end;return true end
local function U(j,d)return j*10+d end
local function cm(a,l)a.t=a.t-l;if a.t<=0 and not a.stars then ah(0,c('Ğ§qÆÁFÒZ VHüLKpÜBÏEBLMBáDJ.'));return true end end
function s.motor.look(a,j,d)if a.s[U(j,d)]then return end;a.looks=a.looks+1;a.s[U(j,d)]=s.motor.flows(a,j,d)and 1 or 2;a.msg=a.s[U(j,d)]==1 and c('şHĞ—YSFEÑZEÉAÁ ùP.')or c('÷EBôUHÀ[ê-ÄJñ');cm(a,3)end
function s.motor.swap(a)local j,d=a.pr,a.pk;if not j then return end
local C=cB(a,j,d);a.pr,a.pk=nil,nil
if C then
table.remove(a.f,C);for m=1,5 do if a.s[U(j,m)]==2 then a.s[U(j,m)]=nil end end
a.msg=c('÷ÙJ~VMIJMIyzTHú*BAUQ.')
else a.wrong=a.wrong+1;a.msg=c('÷ÏFLfPB*V&ùPHóç@BUõFMW.')end
cm(a,8)end
function s.motor.start(a)if#a.f==0 then ah(a.wrong==0 and a.looks<=a.all*3 and 3 or a.wrong<=1 and 2 or 1,c('Ğ§ÌFLM Bp=ã@ GUHÀùRVPFdZCL.'));return end
a.msg=s.motor.sign(a);cm(a,2)end
function s.motor.sign(a)local o,w=not s.motor.flows(a,1,5),not s.motor.flows(a,2,5)return o and w and c('øCQoVFBCBÁÇ&+KBeYFBÃÜ.')or o and c('Ğ˜AÉFAB&eÚhÕXS.')or c('Ğ‘eU]VFAÃdV.')
end
local function aF(j,d,f,e)if j==1 then
if d==1 then i.solid(f-5,e-24,10,5);i.path({f-20,e+4,f+20,e+4});i.shape({f-26,e-14,f-18,e-19,f+18,e-19,f+26,e-14,f+26,e+18,f-26,e+18},3)elseif d==2 then i.solid(f-14,e-20,28,6);i.solid(f-2,e-14,5,12);i.ball(f,e+4,10,2);i.box(f-26,e-2,52,12)
elseif d==3 then i.limb(f-8,e-4,3,f-24,e-22,3,2);i.ball(f,e,8,1);i.ball(f,e,20,3)elseif d==4 then for m=-2,2 do i.path({f+m*6,e-10,f+m*6,e+16})end;i.solid(f-18,e-18,36,6);i.shape({f-16,e-12,f+16,e-12,f+13,e+20,f-13,e+20},2)else i.ball(f,e-14,18,4,6);i.box(f-10,e-10,20,12);i.shape({f-20,e+2,f+20,e+2,f+14,e+20,f-14,e+20},3);i.solid(f-24,e-2,8,4)end
else
if d==1 then i.solid(f-18,e-22,8,7);i.solid(f+10,e-22,8,7);i.path({f-18,e,f-8,e});i.path({f+8,e,f+18,e});i.path({f+13,e-5,f+13,e+5});i.box(f-25,e-15,50,34)elseif d==2 then for q=0,2 do i.path({f-26,e+q,f-14,e-12+q,f-2,e+q,f+10,e+12+q,f+26,e-4+q})end;i.ball(f-25,e,4,1);i.ball(f+25,e-4,4,1)
elseif d==3 then for m=0,5 do i.path({f-15,e-12+m*5,f+15,e-9+m*5})end;i.solid(f-5,e-24,10,8);i.box(f-15,e-16,30,36)elseif d==4 then for m=-2,2 do i.solid(f+m*8-2,e-24+aE(m)*3,5,9)end;i.shape({f-22,e-8,f-14,e-16,f+14,e-16,f+22,e-8,f+22,e+4,f-22,e+4},1);i.box(f-10,e+4,20,16)
else for m=-1,1 do local o=f+m*16;i.solid(o-2,e-24,4,8);i.box(o-4,e-16,8,14);i.solid(o-6,e-2,12,7);i.path({o,e+5,o,e+16,o+5,e+18})end end
end
end
function s.motor.draw(a,e)b.text(16,70,c('úDMİIÌ&')..a.t,400,19)local function K(j,d)return 46+(d-1)*79,j==1 and 196 or 346 end
i.show('motor',8,116,471,448,function()for j=1,2 do for d=1,5 do local f,r=K(j,d);aF(j,d,f,r)end end
i.ball(438,196,12,1);for d=0,3 do local o=d*aG/2+0.6;i.shape(i.oval(438+aN(o)*20,196+aQ(o)*20,11,9,8),2)end
for d=0,2 do local w=250+d*46;for m=0,3 do i.path({412,w+8+m*8,464,w+8+m*8})end;i.box(410,w,56,40)end
i.shape({404,152,471,152,471,402,404,402},2);i.lines(404,402,67,14,3);i.box(404,402,67,14)for j=1,2 do local r=j==1 and 196 or 346;for q=0,j==1 and 5 or 1 do if j==2 or q==0 or q==5 then i.path({20,r+34+q,404,r+34+q})end end
for d=1,5 do local f=K(j,d);i.path({f,r+22,f,r+34})end end
end)local V=b.oy;b.oy=0
for j=1,2 do
b.bold(14,j==1 and 132 or 282,j==1 and c('Ğ‘')or c('Ğ˜'),200,17)for d=1,5 do
local f,r=K(j,d)if a.pr==j and a.pk==d then for m=0,2 do b.box(f-36+m,r-30+m,72-m*2,58-m*2)end end
local h=a.s[U(j,d)];local as=f+26
b.cut(as-13,r+24,26,26);b.box(as-13,r+24,26,26);b.box(as-12,r+25,24,24)if h==1 then b.g:polyline({as-7,r+37,as-2,r+43,as+8,r+30});b.g:polyline({as-7,r+38,as-2,r+44,as+8,r+31})elseif h==2 then for q=0,1 do b.line(as-7+q,r+30,as+7+q,r+44);b.line(as+7+q,r+30,as-7+q,r+44)end
else b.ink(as-2,r+35,5,5)end
b.text(f-38,r+54,A(bM[j][d]),76,13,true)b.hit(f-38,r-32,76,54,L(function()a.pr,a.pk=j,d end),'part '..j..d)b.hit(as-22,r+22,44,34,L(function()s.motor.look(a,j,d)end),'look '..j..d)end
end
b.oy=V
b.wrap(a.msg or s.motor.sign(a),424,444,25,3)
b.btn(8,512,464,62,a.pr and c('Ğ—: ')..b.lower(A(bM[a.pr][a.pk]))..c(' Â· 8 ')or c('Ğ§ZdpOFYSC*VM'),L(function()if a.pr then s.motor.swap(a)end end))b.btn(8,582,464,68,c('ØÉBt2 '),L(function()s.motor.start(a)end))
end
local aj={}b.Fix=aj
local bO={wheel={{'Ğ¥LFBá*pGMHü[ÎED@.'},{'ü[ÎEE×E ÜHøAÁ]YÃÔûUı.'}},motor={{'ĞœZ TÌ Bp[MFÄLO È.'},{'ÀX TLZRÕÌFBDMEîÔå+W.'}}}
function aj.breakdown(a,a1)a.broken=a1 or(u(2)==1 and'wheel'or'motor');a.tried=nil
a.msg=(a.msg and a.msg..' 'or'')..A(bO[a.broken][u(2)])end
local function cZ()local g=b.person;local l=B(aD.craftLevel(g,6),aD.craftLevel(g,19));return l>=35 and 1 or l>=12 and 2 or 3 end
aj.level=cZ
function aj.begin(a1,dC,al,dI)if z.cur and not z.cur.stars then z.kept=z.cur end
z.cur=nil
local R={id=dC,lv=cZ(),back=al,hard=1};for d,t in pairs(dI or{})do R[d]=t end
return z.gig(a1,R)end
function aj.price(a,al)local H=b.Jobs.current;local t=al=='way'and be.getVehicle(a.v);return t and be.fixCost(t)or B(2,S((H and H.weeklyPay or 30)*0.12))end
local function cN(a,al,v)if al=='run'then b.Runs.lose(a,v)else b.Way.apply(a,{t=v})end end
function aj.self(a,al)if a.tried then return false end;return y.tx(function()a.msg=nil;return aj.begin(a.broken,'fix_'..al,al)end)end
function aj.hire(a,al)
local l=aj.price(a,al)if b.person.cash<l then b.err=c('ĞœDN ÆK')..b.dollars(l)..c('H÷ZERqV.');return false end
return y.tx(function()b.person.cash=b.person.cash-l;cN(a,al,50);a.broken,a.tried=nil,nil;a.msg=c('ĞœDN ëMFÌFDÌ XÚJHşeB AZFÄM åÓ.');return true end)
end
function aj.wait(a,al)return y.tx(function()if al=='way'and(b.hour or 8)>=19 then b.Way.night();a=b.Way.cur;if not a then return true end else cN(a,al,150)end
a.broken,a.tried=nil,nil;a.msg=c('Ğ§NÛ AqÏO]äAEM P=uqõäHş+ hF î=FÄLÒVCîsõÿô.');return true
end)end
function aj.panel(a,e,al)if a.tried then e=b.wrap(c('÷BhJ@ÃHúçÁíáDN.'),e,444,22,2)+4 end
local aY=560
if not a.tried then b.btn(8,aY,464,56,a.broken=='wheel'and c('÷OIWÎEÒ')or c('Ğ˜ÊLrÒ'),function()aj.self(a,al)end)end
b.btn(8,aY+62,464,56,c('öÊáDNAt50 F')..b.dollars(aj.price(a,al)),function()aj.hire(a,al)end)b.btn(8,aY+124,464,56,c('Ğ–ÊLU^LÒÿBt2,5 '),function()aj.wait(a,al)end)
end
function aj.service(t)local g,l=b.person,be.fixCost(t)if t.cond>=9 then b.err=c('Ğ§OI+à.');return false end
if g.cash<l then b.err=c('ø ')..b.dollars(l)..'.';return false end
return y.tx(function()g.cash=g.cash-l;t.cond=O(10,t.cond+4);be.syncHere();b.err=c('óOÏH÷ÁKÏ+CÃêLÒ.');return true end)
end
function aj.garage(t)local g=b.person
if t.cond>=9 then b.err=c('Ğ§OI+à.');return false end
if aj.day==ai()then b.err=c('÷àXRdïCMBL áU.');return false end
if g.energy<22 then b.err=c('øïÔ22 XGD.');return false end
if not b.Week.spend(120)then return false end
return y.tx(function()aj.day=ai();g.energy=g.energy-12;return aj.begin(t.kind=='car'and u(3)>1 and'motor'or'wheel','fix_home','transit',{v=t.id})end)end
Z.NAMES.fix_run,Z.NAMES.fix_way,Z.NAMES.fix_home={'ø '},{'ø '},{'÷wBzT'}
local function cc(W)if W>0 then aD.gainCraft(b.person,6,W);return aD.craftName(6)..' +'..W..'. 'end;return''end
local bL={40,35,25,15}function Z.ENDS.fix_run(a,W)local j=b.Runs.cur;if not j then return''end
b.Runs.lose(j,bL[W+1]);j.msg=nil
if W>0 then j.broken,j.tried=nil,nil;return cc(W)..c('Ğ£ : ')..bL[W+1]..'.'end
j.tried=1;return c('øïe áDNFAÚNÁKe.')end
function Z.ENDS.fix_way(a,W)
local j=b.Way.cur;if not j then return''end
b.Way.apply(j,{t=bL[W+1],e=-5});j.msg=nil
if W>0 then j.broken,j.tried=nil,nil;return cc(W)..c('Ğ£ : ')..bL[W+1]..'.'end
j.tried=1;return c('øïe áDNFAÚNÁKe.')
end
function Z.ENDS.fix_home(a,W,R)local t=be.getVehicle(R.v);if not t then return''end
local l=({-1,2,4,6})[W+1];t.cond=T(t.cond+l,1,10);be.syncHere()return W==0 and c('÷MEïHĞ¢ğIZEZNÃ.')or cc(W)..c('÷: ')..t.cond..'/10.'
end
z.ROLE[34],z.ROLE[31],z.ROLE[110],z.ROLE[32],z.ROLE[33],z.ROLE[85]='motor','load','load','wheel','wheel','wheel'z.BY[17]='wire'z.CALL.wire={'ö Uw]ÕCôUFA@ùdïCÑŠMBBNKËLByzT.'}
z.CALL.wheel={'ü[ÎE*ÈXFÅqNÛ äFBLKÆR.'}z.CALL.motor={'Ğœ*ÅZA[SHşÅZ LêV.'}
z.THANKS.wire={'ö ÕFCdÌBÆXFE L BJrhğàãPH÷İsBXKfV.'}z.THANKS.wheel={'Ğ¨Ñ„ÁFWZGRdç@BWÎFëM TQFÄÔÿÁ zñ'}
z.THANKS.motor={'ĞœZFWZÜRdLÏFğIpXSíKÓHö]ğsMBëÖBráË.'}Z.GAME.wire,Z.GAME.wheel,Z.GAME.motor={'ÑiÎT~ù'},{''},{''}
Z.JOB[#Z.JOB+1]={'shed',{'ÀGÉBÖyJ'},{'Ğ¥ÚSíôUFWGAÑiÉo.'},'wire',150,12,1.1,17,nil,nil,nil,1895}Z.JOB[#Z.JOB+1]={'flat',{'ü[ÎErÈÇ'},{'÷oY~á*DSF+ÉANKÑ„Y.'},'wheel',90,14,0.9,6,nil,nil,nil,1912}
Z.JOB[#Z.JOB+1]={'tractor',{'úìJZ'},{'÷ZKRÎÇHö ThïC@B+ÕFÆ@BhV.'},'motor',150,14,1.2,6,nil,nil,nil,1920}
y.reg('repair',{reset=function()aj.day=nil end})
end
do
local b=y.V
local N,O,B,S,T=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp
local c,z,i,aT,aL=b.L,b.Hands,b.Pen,b.Rules,b.Odds
local s,ah,L,u=z.G,z.finish,z.act,b.Scene.dice
local Z,ba=b.Gigs,b.EduLaw
local function A(t)return c(t[1],t[2])end
local aV={{{'Ğ¤Á ü'},false,52,1,{'Ğ£Á qÿBŞOuİËHÀŞOuG=FÎKTuİÁ.'},{
{{'ş'},{'öÍ Uõ ÙåFAyÙC.'},{'Ğ¢^Uõ ÚO hÜrEJ.'}},{{'÷åÿuVMË'},{'ÀiU@ WZH÷JMFNrBDMUñ'},{'Ğ‘GrhëÁqzFyñ'}},
{{'÷'},{'ö JCDKZ-ÄL ÆDÁ^BÉS.'},{'ÀX ÆDÁéJCWXHĞ¯ AYÜM.'}},
{{'÷'},{'ü[~KÿBsÁKuàEjÙ.'},{'ü[~WäVírïRjFNÛ Ïù.'}}}},{{'ü Ğœõ'},true,44,2,{'ÀGÓMASP]@Vd*W+ù VHü+ù VAhDßFeBhòÌË.'},{
{{'óåQP'},{'ö A@VAyNHöKO.'},{'Ğ‘@VdÆÓMAeÿ*×C*[=.'}},{{'Ğ¢Ñ„'},{'ØT *@VdLÃÚÁ zW.'},{'ØTM ïYFQ@ Põ.'}},
{{'üù '},{'öËR+ÁÚ*z^eILîCÆÓ.'},{'øAÁ ÁCÎIX XBBCCA[ËJ.'}},{{'Ğ'},{'ú*JMAre~ÈÌõ Q.'},{'öÎIZKN *L@AEUFÄWùAhV.'}}}},
{{'÷ôÁÚşJo'},false,29,2,{'Ğ£M Jo^BJÁ GyEÕáFEÒELÑŠÛÓ.'},{{{'ö'},{'Ğ£Yõ à&ÚÿÁ LËX@ Aõ.'},{'Ğ£ ZEAjÓHĞ­ZKÅVíqGO.'}},
{{'À'},{'ş=Á EEåOHĞ›ùEpLOË.'},{'öÁ zFÚPHĞ­ZKVIhV.'}},{{'Ğ¤'},{'øAYU]JoCYBàEÑ„Jå.'},{'Ğ¤JêqJo~ôr*BJNAPT.'}},
{{'Ğ‘Ñ„ù '},{'úRÎIN oDMßFÄJo^ÆÿCPà.'},{'şEpÜ~Í re~BËM EWT.'}}}},
{{'ö Ğ¢'},true,61,1,{'ÀXOA*×çCWÙ-ô*wHĞ–õBpV@ENÛ +Íõ.'},{{{'Ğ¥êôY'},{'Ğœ^WKfoVí*Ğ¦pHĞ­ZKfoVí*.'},{'üfFTVßFÁ-ÙBÒHúÚLÍ KË×.'}},
{{'÷ZGRçæ'},{'ú*wAqXU^WUF×Aqz.'},{'üãr~Æò@HĞ¢]EpOñ'}},{{'ö'},{'Ğ£ WA*×çC+KJAôY.'},{'Ğ¨J]*ÉHÀGDEWALÏ.'}},
{{'ĞœMuqseù'},{'Ğ‘êTMAW&ûĞ¢NFç+IPæı.'},{'üZye éTHúÚM hs+ù.'}}}},
{{'Ğ Ğ ù'},false,38,3,{'ÀX ÈDeÌõ ËåFZdLìDJ=åH÷ãPABİs.'},{{{'÷J=^e'},{'÷rÚw@ AB~ELJ.'},{'÷J=êW@IyÆ]ÎùFÚp ÆS.'}},
{{'À'},{'ØãPİIyÁ Ë JH÷EÙuhV.'},{'øMİIqÆXæHĞ¯ LTM FÔ*ãP.'}},
{{'÷İs-ËwO'},{'øTÌhR+q ËBõÒCÅî.'},{'úRÙÿ@  ~Ò^FAw^hP.'}},
{{'Ğ‘@Ö*LÛ'},{'Ğ‘@Öåe pJ+FyXÚW+ù.'},{'ÀE@VrÚéz]jCÎIe.'}}}},{{'Ğ¯ ö'},false,24,3,{'úJ@ TrùTHüdÅîs=MBJSPFÔMFEë×ñ'},{
{{'ü'},{'ĞœêLËHĞ­ÄFBUqZKñ'},{'Ğ“JSPI HĞ­ZKÅDSíJw.'}},
{{'÷'},{'Ğ¯ NM àEAzTHĞ TyDMíreFLXS.'},{'Ğ TyDMíreHĞ•rÚM.'}},
{{'Ğ¥êWQ'},{'ØQ@ ALXAğÁFÎIPõ.'},{'öÎIN Ú re~LF~DAÕ.'}},{{'ó^Ñ„æJ'},{'À=ZV&ûĞ¢FĞ¯Fı.'},{'À=ZV&ûĞ‘DÅFĞ“iı.'}}}},
{{'ú Ğ—'},true,35,2,{'Ğ›@AjÚURX^LRÕ]ÑÏJHĞ“jhD=MB~ÅJU.'},{{{'Ğ'},{'÷ *JAre~T.'},{'Ğ¢Jd*JAreFjCBYDÿñ'}},
{{'Ğ‘'},{'ö@ oùÊHĞ‘[VIğÉMF= V.'},{'Ğœh*ÉÔTM&ûĞ­ÄGFSCRJı.'}},
{{'Ğ­'},{'øAÑV&ûúKàHĞ˜ KÑZEZı.'},{'øAÑVCPWFÔÉU&û÷Gı.'}},{{'Àÿù'},{'ĞœdJÏMBL ÎOHĞ ùKÿMí*Uñ'},{'Ğ­ÏR@ Á ^ÁFÚBM qT.'}}}},
{{'Ğ˜ Ğ“'},false,47,1,{'Ğ¢BXA×ÓM ~AjæCä&wOéWWFWAáVß.'},{{{'Ğ—'},{'öNÁêDÁAL àEÒ[.'},{'Ğœ[Ir+EKiæFWW KBBÁ.'}},
{{'úLÓ^O'},{'Ğ¯RÍ àE*+HúÚáÌ BÆ@ ŞHĞ‘Ei.'},{'øAh P=uqÜ^jÕ.'}},
{{'Ğ– '},{'ÀXÃIàFÅ~õñ'},{'ÀEMéCBÚMé[Oùñ'}},{{'Ğ§ÿ'},{'úÚëU@ DPBBÆ@ ûpı.'},{'Ğ§dîMÃIHĞ¯ ÕËMFáArÑJ.'}}}},
{{'Ğ“NzAö[Ñ„'},true,58,4,{'úJ@AÁ ï^LHöCGCM@BÁ iU^.'},{{{'Ğ'},{'Ğœu*JAKHĞœ^r+Á V.'},{'ĞœuJAİsTHĞ¯ ğM Õá.'}},
{{'ü'},{'÷A hPAOWÓHĞ“=ã@FNÁKÑ„z.'},{'÷ PB]ÕÒHşÈBÆ@AB.'}},{{'÷J=CLÃ'},{'Ğ¢BLÃFXÚLNFX*+Í.'},{'À[ÃdÑ„ã ÚğwEïF*.'}},
{{'ö'},{'Ğ£R G XÔBÄHĞ˜ X*BACÙPT.'},{'÷ÙGDFÆDABÉOùHĞ¯ ]ÃM põO.'}}}},
{{'Ğ  ÷'},false,33,4,{'úJ@ uBpDP@ DjHö GÔ*Uõ .'},{{{'ü'},{'úÚ FWAwÁHĞ›ùERÍ U.'},{'Ğ“JSPI OC@THĞ­ZK×Cò.'}},
{{'Ğ¨'},{'ÀQ@ U×BåõJFUNAL.'},{'Ğ¨rÚpTM BQ@ AÎù.'}},{{'Ğ '},{'øe r+EL L=ùFXU^BV.'},{'Ğ ×^YwHĞ˜ +EhDPBEÅÁÚs.'}},
{{'÷'},{'úRNÌíUõ BPP [QHĞ¯ hõ.'},{'ö ZKN Ú@ Ò GH÷ÆSC.'}}}},}
z.CASES=aV
local dm={{'şAGCV^BêqJGHèCurhëMíOÄyG.'},{'Ğ£ÿN ïCwÉ@FÓCqG.'},{'öÎIj LÃM ÃEqÆ^EOOHĞ•DIX*Ë.'}}
local db={{'Ğ­ÄïCV^JHÀGCAÍAKÎIFyCLZÿñ'},{'óDJÓ~DMIÛ O GyBÛRNéõ.'},{'øAÕÆCÃHÀGZW LòÓV&ÃIGW.'}}
local dl={{'úY~FÈÇ^[éËFÈÇ^W.'}}local ct={{'úDìqsÅOô'},{'Ğ¨Ñ„'},{'Ğ˜JSPÇCJf'},{'Ğ¢õ'},{'ö '}}
local c9={{'À=ZÖî=Eyî=EBfiKÒ.'},{'úVßFÔByÁ]hoVß.'},{'şÈÖPFBPIXSß.'}}
local dg={{'ÀÙÖeFLZ]äFLZ]M Ó.'},{'üJ+ÖBÆKXHĞ¢V^çT.'},{'özRLYVFZFÈDeUFD U.'}}
local dk={{'Ğ‘árLÍM&NOAÿÁ Ì.'},{'øDÿHÀQFQFUCŞUFÁ *Éñ'}}local dn={['9:3']=1,['10:3']=1,['1:4']=1,['2:2']=1,['2:3']=1,['3:3']=1,['5:4']=1,['7:3']=1,['8:3']=1}
s.judge={name={'÷UCpsO'},at={438,64}}aT.add('judge',s.judge.name,{'Ğ SFUe BP=FBYYìLXÿCYTpOñ'},{'Ğ¥X= eF]VßHöîÊVP~DKXFYÊ*+EwÆBZH÷sBVò ÉIù&ÎBYÓSFBÈõßHÀÙ~áAJTÖÈ ÈDŞPDo.'},
{'ØWÚ=VÖÈUCYTpOH÷äõÿCÈDŞPDAÍõKàE*DeIàFfäõÿC*DeIDGHúSßRRhïCà.'})
function s.judge.new(a,af)a.n=u(#aV);if z.lastCase==a.n then a.n=a.n%#aV+1 end;z.lastCase=a.n
a.g=u(100)<=55 and 1 or 0
a.lie,a.s={},{}local cf=af==1 and 1 or af==2 and u(2)or 2
while cf>0 do local d=u(4);if not a.lie[d]then a.lie[d]=1;cf=cf-1 end end
for d=1,4 do a.lie[d]=a.lie[d]or 0;a.s[d]=0 end;a.s[5]=0
a.cir=u(5);a.cir=a.cir<=2 and-1 or a.cir<=4 and 1 or 0;a.ct=u(3);a.left=6;a.lv=af;a.r=u(3)a.eye=u(100)<=20+aL.s(6)*7 and 1 or 0
end
function s.judge.right(a)return T(1+aV[a.n][4]+a.cir,1,aV[a.n][4]==4 and 5 or 4)end
function s.judge.top()local Y=b.Code.law(b.World.C(b.hero));return Y.death and c('÷NY~T')or Y.life and c('ó+UCpõO')or c('÷^[^G&')..b.Code.span(Y.top*365)end
function s.judge.ask(a,d)if a.s[d]>=(d==5 and 1 or 2)then return end
if a.left<=0 then b.err=c('öÅR&LAÅQ.');return end
a.s[d]=a.s[d]+1;a.left=a.left-1
end
function s.judge.rule(a,t)if t==9 then ah(1,c('şPEòÌBîs=QPõH÷s=QPIòÌ r*MrBÕÌ.'));return end
local _=t>0 and math.abs(t-s.judge.right(a))or 0
if a.g==1 and t==0 then ah(0,c('úD@BUUHöG]ÚëîMR]ùVFBÑÄïCà.'))
elseif a.g==0 and t>0 then ah(0,c('ú@B+UUHĞ§NÛ +Íõ YÁíYDÿFAÃEKôBëEJñ'))elseif t==0 then ah(3,c('øUeHĞ§P=u[EÃM åFf~*Ar+EyzT.'))
else ah(_==0 and 3 or _==1 and 2 or 1,_==0 and c('öUeFBYTpOCENHĞ—M [ADMFÓCFÄM.')or t>s.judge.right(a)and c('öUeFÔdLã@ÃHö VCYKûPÛY~zTı.')or c('öUeFÔfÍMíàWHÀXÌ DUJÑ„Dñ'))end
end
local function cy(m,e,dH)b.box(8,e,104,118);b.Face.who(10,e+2,1,{name=A(m[1]),fem=m[2],age=m[3]},dH)b.bold(122,e+2,A(m[1]),300,21)end
function s.judge.draw(a,e)local m=aV[a.n]cy(m,72,2)b.wrapAt(A(m[5]),122,102,346,22,4)if a.vote then
b.wrap(c('ØWÚÈÔ=VV&')..b.lower(A(ct[1+m[4]]))..'. '..(a.s[5]>0 and(a.cir<0 and c('úDŞPDAäõ.')or a.cir>0 and c('úDŞPDAfäõ.')or c('úÈ ÈDŞPDyV.'))or c('úDŞPDRdhM.')),200,444,24,3)
b.btn(8,280,464,58,c('ø'),L(function()s.judge.rule(a,0)end))b.text(16,348,c('ö:'),448,19)for d=1,5 do b.btn(8,372+(d-1)*46,464,42,d==5 and s.judge.top()or A(ct[d]),L(function()s.judge.rule(a,d)end))end
b.btn(8,602,228,50,c('øAÕîs=O'),L(function()s.judge.rule(a,9)end))
b.btn(244,602,228,50,c('Ğ•ÿÁ '),L(function()a.vote=nil end))return
end
local I=198
for d=1,5 do
local h,D=a.s[d],m[6][d]local b_=dn[a.n..':'..d]b.card(8,I,464,72,(h==0 or h==1 and d<5)and L(function()s.judge.ask(a,d)end)or nil)
if d==5 then
b.bold(18,I+6,c('÷JêÈ ÈDŞPDo'),330,18)b.wrapAt(h==0 and c('ÀGSÊt1 X')or A((a.cir<0 and dm or a.cir>0 and db or dl)[a.cir==0 and 1 or a.ct]),18,I+29,444,20,2)else
b.bold(18,I+6,A(D[1]),300,18)
if h==0 then b.wrapAt(b_ and c('Ğ˜ìt1 X')or c('öîÊt1 X'),18,I+29,444,20,2)elseif h==1 then
b.wrapAt(A(D[(a.g==1)==(a.lie[d]==0)and 2 or 3]),18,I+29,444,20,2)b.text(306,I+7,a.eye==1 and a.lie[d]==1 and not b_ and c('fXKËAtYQ')or b_ and c('Æòìt1 X')or c('YÊt1 X'),156,14,true)
else
b.text(306,I+7,(a.g==1)==(a.lie[d]==0)and c('=ãS:RUe')or c('=ãS&+Ue'),156,14,true)b.wrapAt(b_ and A(dk[a.lie[d]==1 and 1 or 2])or A((a.lie[d]==1 and dg or c9)[(a.r+d)%3+1]),18,I+29,444,20,2)
end
end
I=I+76
end
b.bold(16,584,c('Ğ¥: ')..a.left,110,20)b.text(126,586,a.lv==1 and c('ÁKZ-ÄXÚ Vò')or a.lv==2 and c('KXÚ@BwC Vò')or c('KwC Vò'),340,17)
b.btn(8,612,464,52,c('ö+DBë=ã'),L(function()a.vote=1 end))end
local a8={{1,{'÷VPIÍRÁ  YHúUFJÓF×XK*zõ Ïù.'}},
{1,{'÷VPOùAMA[İHú*îK×]FADAJo.'}},{1,{'÷ZG ÁßFÄhMHÀGZW çe qàEî=FLîCY.'}},
{1,{'÷İsRÍ LÒEUõFB+HĞ›ÇérUIhÈÿM.'}},{1,{'Ğ˜wupLO ÏùHúÚpLYÖFÄ[e ôre.'}},
{2,{'øAÉCYBğQrqOùMBLÒ.'}},{2,{'øTÌhL^å@RNÁåFuBÑ„Y.'}},
{2,{'ÀİCîàİ~L^B~h×X@  Õá.'}},{2,{'ö TáhM ËÚÓOFYi=Ç^Kzæ.'}},
{2,{'øAÕÆCL^odYM JUCÅ.'}},{3,{'ÀX^ëYÁ:R  BXHØWÚXÚR.'}},
{3,{'şFLRNÌíAÈW^BLZrLMßHĞ­ÄOàEheV.'}},{3,{'÷ô~LÒEËÖyV]HÀGrhÈJÿÊOáO.'}},
{3,{'ÀX^ÆKÆDSHú+OCÆÿÊhLUÒU.'}},{3,{'ÀXÒRİôYùÊÖBAHĞ—YSFGî.'}},
{4,{'ö WCL^L@ wrALsOñ'}},{4,{'ş~LÒEJéTdF=ãŞF×ÜM.'}},{4,{'ÀX^hõKğHşPC×X.'}},
{4,{'ÀGRÌI*ÑBHĞ§ÉÇCõBÙæ hUŞ.'}},{4,{'ö ÑZ]jCÏW]UEÅDOFBZ-Ä[e fVS.'}},
}z.CLAIM=a8
local bO={{'şÆìVP'},{'úÑŠOIL-ÆD'},{'úJSíuNù'},{'ÀGÉ&uÍrhfUSß'}}local di={{'÷VPIÙVßéÏùFY BÈDeU]O.'},{'úÑŠ+OCÙWCÆDFÄÈOPIpÃM àEñ'},{'Ğ¢V^ëßÇ^ÕDM QFsÒ^LÆ@ rVà.'},{'÷~Ë@ßHúOPIP EDË.'}}
local dh={{'÷VPITMíÁCoHĞ—M ÑÄpV@.'},{'Ğ§][CdÈÑŠÏFôRU+CM.'},{'ÀißÇCLfPB*äHúUÅeU.'},{'ÀGÉ fÁH÷~LÆ@ hV.'}}
local df={{'ÀißÇCàX~ÕZÇ&õŞFWA=K*î=ñ'},{'ÀißÇCàX~ÅÎeOæ&õKUCÈÑŠ+Oñ'},{'ÀißÇCàX~æ&L=*ëARÌT.'},{'ÀißÇCàX~ZGŞß&õŞFWAfTõKÏ+ñ'}}
s.plead={name={'Ğ  ÿ'},at={438,64}}aT.add('plead',s.plead.name,{'Ğ£sìf~dôIëßÇ  YùQ.'},{'úOPIësÁKŞI=X=HøATRNSCfV&ËEVP~ÕÆSFLÕSPÌõRÿIÈÑŠOF*ÉWCfVCEP=F*LDj+CÆÉHöNÇ^fÖëXK ëßÇF+òÇ^XKXUHúÚJ ÒÔL=ÿQß&A+òÇ fVAf.'},
{'Ğ£ ëßÇ wRåFÚYÃÚò&õ^fVFÎBòeFëXKGHşÎŞI[İ= B[CÑÄÉÿ~Ls.'})
function s.plead.new(a,af)a.c,a.j,a.i,a.like,a.n={},4-af,1,u(4),u(#aV)local a4,cb={},{}while#a.c<5 do local d=u(#a8);local v=a8[d][1];if not a4[d]and(cb[v]or 0)<2 then a4[d]=1;cb[v]=(cb[v]or 0)+1;a.c[#a.c+1]=d end end
end
function s.plead.reply(a,d)local cY=a8[a.c[a.i]][1]==d
local l=cY and(d==a.like and 3 or 2)or(u(100)<=aL.s(5)*5 and 0 or-1)a.j=T(a.j+l,0,12);a.msg=A((cY and di or dh)[d]);a.i=a.i+1;a.two=nil
if a.i>5 then
local D=a.j
ah(D>=10 and 3 or D>=7 and 2 or D>=5 and 1 or 0,a.msg..' '..c('Ğ—AoqëßÇ&')..D..'. '..(D>=7 and c('øCUe! Ğ—M SF~ÿÖ[Z.')or D>=5 and c('öUeFÔpîïoÖOO.')or c('öUeHöd[EÈJBá.')))
end
end
function s.plead.confer(a)if a.ask then return end
local v,at=a8[a.c[a.i]][1],{}for d=1,4 do if d~=v then at[#at+1]=d end end
table.remove(at,u(3));a.ask=1;a.two={at[1],at[2]}end
function s.plead.draw(a,e)local m=aV[a.n]cy(m,72,a.j>=7 and 1 or a.j>=4 and 2 or 3)
b.wrapAt(A(df[a.like]),122,102,346,21,4)i.show('jury'..a.j,8,210,471,304,function()i.solid(8,297,463,5)for d=1,12 do
local f,r=48+(d-1)%6*76,d<=6 and 263 or 232;if d>6 then f=f+20 end
local cH=d<=a.j
if d<=6 then i.box(f-30,283,60,14)end
i.ball(f,r,13,cH and 1 or 2)
i.shape({f-20,r+34,f-15,r+17,f+15,r+17,f+20,r+34},cH and 1 or 2)end
end)b.text(16,302,c('Ğ— : ')..a.j..c('  12FÌÔô')..c(' Â·  ')..O(5,a.i)..c('  5'),448,18)local I=328
if a.msg then I=b.wrap(a.msg,I,444,21,2)+6 end
b.bold(16,I,c('ú:'),300,18)b.wrap(A(a8[a.c[O(5,a.i)]][2]),I+24,444,23,3)for d=1,4 do
local dM=a.two and(a.two[1]==d or a.two[2]==d)local w=470+(d-1)*38
if dM then b.text(20,w+7,A(bO[d])..c('&hLÒV'),440,17)else b.btn(8,w,464,35,A(bO[d]),L(function()s.plead.reply(a,d)end))end
end
if not a.ask then b.btn(8,626,464,38,c('Àİ=ÿQíqLpÿSÇ]tXÚJ'),L(function()s.plead.confer(a)end))end
end
z.ROLE[18],z.ROLE[114],z.ROLE[115],z.ROLE[19]='plead','plead','judge','judge'z.CALL.judge={'şPE*àX&VCVPFBZ-Ä O ëÁHĞ—M ïCLFÑ„ÖZñ'}
z.CALL.plead={'ÀißÇCïCPFLpÿSÇ^NKoqAzTHúOPIZKTJÓ.'}z.THANKS.judge={'øAÏùCo]LOÃIÈ&BZFWEdİ@FBZFWEVHĞ“=ãŞF×EJsÏw.'}
z.THANKS.plead={'ö ^LpÿSÇ^fÜ ËrBYM GR]+HÀG qTD.'}Z.GAME.judge,Z.GAME.plead={''},{'ÿ'}
Z.JOB[#Z.JOB+1]={'jury',{'ÀißÇ^*XÚe'},{'úYùÊP=uïCËÇHödYùQFBoqKuÈs.'},'judge',180,8,0.7,14}
Z.NAMES.own_case={'öCÈDeUCÍ'}function Z.ENDS.own_case(a,W)local aI=ba.legalCase;if not aI then return''end
aI.speech=({-6,6,16,26})[W+1]return W==0 and c('÷~pÃM ûYçoÖ*wÁı BLNÌ.')or c('Ğ IëÈÿ@BuÍHú*LÒÖyeIÓ.')
end
function ba.defend()local aI=ba.legalCase
if not aI or aI.speech then return false end
if b.person.energy<20 then b.err=c('øïÔ20 XGD.');return false end
if not b.Week.spend(120)then return false end
return y.tx(function()b.person.energy=b.person.energy-10;return z.gig('plead',{id='own_case',lv=aI.prisonDays>1500 and 3 or aI.prisonDays>120 and 2 or 1,back='law',hard=1})end)
end
y.reg('court',{reset=function()z.lastCase=nil end})
end
do
local b=y.V
local N,O,B,S,T,aE=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp,y.math.abs
local c,z,i,aT,aL,ag=b.L,b.Hands,b.Pen,b.Rules,b.Odds,b.Scene
local s,ah,L,u=z.G,z.finish,z.act,ag.dice
local x,aD,Z,bN,ba=b.World,b.Hero,b.Gigs,b.Past,b.EduLaw
local function A(t)return c(t[1],t[2])end
local function ai()return b.elapsed or 0 end
local E,J={},{}b.Army,b.Maim=E,J
local bb={arm={{'øÖzæ'},{'÷@AB=WDIeC*2HĞ¢ÁË~JfABzIpÜFLê+KÆp.'},{{1,2},{3,2}}},
leg={{'ø '},{'Ğ›=WDIB×UÏwDIeHĞ¨RwCPFqÆÛ]àñ'},{{3,2},{2,1}}},eye={{'øÖËp'},{'öİëŞCeC*2HöXSP]ByDG^hw.'},{{6,2}}},
blind={{'÷'},{'öİëŞCeC*4HèfAZEÙFCîõKB=ãŞ&WËFJFPÑ„FTFJoH÷ÒrAzIP.'},{{6,4}}},
}J.KIND=bb
for d,_ in pairs(bb)do b.Story.TRAITS[d]={_[1],_[2]}end
function J.has(g,d)local v=g and g.traits;return v and v[d]or nil end
function J.any(g)for d in pairs(bb)do if J.has(g,d)then return true end end return false end
function J.give(g,d,aR,dW)local v=g.traits
if d=='eye'and v.eye then d='blind'end
if d=='deaf'or d=='shell'or d=='lame'then v[d]=v[d]or true
else
if v[d]then return nil end
v[d]=1
for G,m in ipairs(bb[d][3])do g.stats[m[1]]=B(1,g.stats[m[1]]-m[2])end
end
g.health=B(8,g.health-15);g.mood=T((g.mood or 60)-25,0,100);g.stress=T((g.stress or 0)+25,0,100)
if dW then g.pension=B(g.pension or 0,S((b.Civic.meanWeeklyWage(x.Cities()[x.S(b.hero)or g.startCid or 1])or 20)*0.35))end
local h=(aR and aR..' 'or'')..A(b.Story.TRAITS[d][1])..c('&ÑÄYàÓ.')bN.add(h,true);b.log(c('Ğ£'),h)
local H=b.Jobs.current
if H and not E.f then local ak=J.unfit(g,H.roleId,H.craftId,H.load);if ak then b.Jobs.quit();h=h..' '..c('÷ JZ^ëİIÆDSß.')end end
if not E.f then ag.push('maimed',{n=h})end
return h
end
local c8={[91]=1,[112]=1,[94]=1,[72]=1,[73]=1,[92]=nil}
function J.unfit(g,aP,bg,cg)local bS,ce,cF,cA=J.has(g,'arm'),J.has(g,'leg'),J.has(g,'eye'),J.has(g,'blind')if cA and not(c8[aP]or bg==25 or bg==13 or bg==16 or bg==15)then return c('ÌdËp')end
if cF and(bg==19 or aP==60)then return c('qXO]Ë]AzIhõ')end
if bS and(aP==14 or aP==15 or aP==72 or aP==50)then return c('ÌdÈCzæ')end
if bS==1 and((cg or 1)>=2 or bg==19 or aP==60)then return c('Û ÆÛAqÑ]hJSß')end
if ce==1 and(cg or 1)>=2 then return c('Û ÆÛAÎIeI*U hÆDŞ')end
if(bS or ce)and(cg or 1)>=3 then return c('ÏW]P')end
if(bS or ce or cF or cA)and aP and aP>=116 and aP<=118 then return c('yDG^hN')end
end
function J.noWheel(g)return J.has(g,'blind')and c('ödhSCjHĞ•DI@VFLBBz.')or J.has(g,'arm')==1 and c('úU^zW^zIhNQHøïe ÆÛ.')or nil end
function J.step(g)return(J.has(g,'leg')==2 and 1.3 or J.has(g,'leg')and 2 or 1)*(J.has(g,'blind')and 1.4 or 1)end
function J.price()return B(12,S((b.Civic.meanWeeklyWage(x.Cities()[x.S(b.hero)or 1])or 20)*1.6))end
function J.aid(d)local g,l=b.person,J.price()
local bw=g.vet and true
if not bw and g.cash<l then b.err=c('ø ')..b.dollars(l)..'.';return false end
if not b.Week.spend(180)then return false end
return y.tx(function()if not bw then g.cash=g.cash-l end
g.traits[d]=2;for G,m in ipairs(bb[d][3])do g.stats[m[1]]=O(10,g.stats[m[1]]+1)end
b.Body.msg=d=='arm'and c('ÀGÛ iKBjoVíAzrğ×HÀi×VCA+Íõ.')or c('ÀGÛ DKEÒD=^GCLHĞ—QEdÁC.')
return true
end)end
function J.sight()local g,l=b.person,J.price()*2
if g.cash<l then b.err=c('ø ')..b.dollars(l)..'.';return false end
if not b.Week.spend(300)then return false end
return y.tx(function()g.cash=g.cash-l
if u(100)<=(b.year>=1970 and 93 or 75)then g.traits.blind,g.cat=nil,nil;g.stats[6]=O(10,g.stats[6]+3);b.Body.msg=c('À=rÏHÀNwFÄdÍF-ÄBBêY O.');bN.add(c('Ğ—ÅOCòÌİ.'),true)
else b.Body.msg=c('øCLÒHöJ [E zBB[M.')end
return true
end)end
function J.rows(g,e)for G,d in ipairs({'arm','leg'})do if J.has(g,d)==1 then
b.btn(8,e,464,52,(d=='arm'and c('ÀGÛ zBt')or c('ÀGÛ UBt'))..(g.vet and c('VJrÎQU')or b.dollars(J.price())),function()J.aid(d)end);e=e+58
end end
if J.has(g,'blind')and g.cat and b.year>=1950 then b.btn(8,e,464,52,c('úJù~*Ëp t')..b.dollars(J.price()*2),J.sight);e=e+58 end
return e
end
ag.add({maimed={big=true,must=true,t={'ş '},x={'{n} ÀNõ +ÍõRC=ãKÁLZFTuÄdSHóZ]YÕsÖBFBo.'},o={
{{'Ğ£SßRôrpUw'},{mood=8,stress=-8,energy=-12},{'øAV^eIdpMBÌGHøAÎŞ^ï.'}},{{'øBÙæ CBL=ãS'},{mood=14,stress=-14},{'Ğ˜ TMİIùPCTÑ„HĞ¨KÙFÄj×CJ+õ.'}},
{{'ØÜIZÜ'},{mood=-8,stress=6},{'Ğ§NÛ +Íõ ZdfÜAİsTHĞ‘Û DTFqL.'}}}},pension_first={t={'À'},x={'ÀiAáAqÅ~Q:R]YY*e~EõHö JÑ„CûëYı Z-Ä×P J×]LNW&ûĞ XYı.'},o={{{'èÃQß'},{mood=5},{'şeBKëXìTõ +Íõ.'}}}}})
local function co(g)if not g.alive then return end
if g.pension then g.cash=g.cash+g.pension;if not g.pen1 then g.pen1=1;ag.push('pension_first')end end
if b.noEvents then return end
if aD.age(g)>=60 and not g.traits.blind and b.Body.lot(0.045)then
g.cat=1;J.give(g,'blind',c('Ğœ P X AXFTuçGCNMFBXYdG]L.'))
end
E.week(g)end
local aS,aH,aU,aa,aA,aq=64,44,16,96,7,8
s.soldier={name={'À '},at={440,480}}aT.add('soldier',s.soldier.name,{'şBEJÎW^JBYòHĞ›C×]BhyXUå.'},
{'Ğ—AXRdÍVC *İsõõ VåHĞ¨i=W^LTpUFåAÖìôÁKyÑZ]XFz]fUFåAÁKYHöRjCBhÕçõFY ÕçÁHĞ›ÁALDIz+HøSC*ôÁ:RÏBLVKJQFMB×DPFBÚ*X p[SHøSC*J+UEÕFZdğQHÀG[rÅKXÚX.'},
{'Ğ¢BJÇ:RRUßKqLHĞ¢ÁË~J*ÒÖDQí*õ H÷ ôUZ^QêWäVß.'})local function ay(f,e)return f+(e-1)*aA end
local function cT(a,f,e)for d,R in ipairs(a.ne)do if R[1]==f and e==1 and R[2]==1 then return d end end end
local function cR(a,f,e)for d,n in ipairs(a.fr)do if n[1]==f and n[2]==e then return d end end end
function s.soldier.aim(a)a.aim,a.sh={},{}for d,R in ipairs(a.ne)do
if R[2]==1 then
if R[3]>0 then R[3]=R[3]-1
else
local bF,c3=a.x,a.y
if u(5)<=2 and#a.fr>0 then local n=a.fr[u(#a.fr)];if n[3]==1 then bF,c3=n[1],n[2]end end
if u(2)==1 then for e=2,aq do a.aim[ay(bF,e)]=d end;if a.lv>1 then local h=bF+(u(2)==1 and 1 or-1);if h>=1 and h<=aA then for e=2,aq do a.aim[ay(h,e)]=d end end end
else local j=T(c3-u(2)+1,2,aq);for f=B(1,bF-2),O(aA,bF+2)do a.aim[ay(f,j)]=d end end
end
end
end
for G=1,a.lv do if u(3)>1 then local f,e=T(a.x+u(5)-3,1,aA),T(a.y+u(4)-3,2,aq-1);a.sh[#a.sh+1]=ay(f,e)end end
end
function s.soldier.new(a,af)
a.lv,a.m,a.ne,a.fr,a.gr,a.t,a.hit,a.sv,a.low=af,{},{},{},2,17-af,0,0,nil
for e=1,aq do for f=1,aA do a.m[ay(f,e)]=e>1 and e<aq and(u(100)<=24 and 1 or u(100)<=13 and 2 or 0)or 0 end end
a.x,a.y=4,aq
local bw={1,2,3,4,5,6,7}for G=1,af+1 do local d=u(#bw);a.ne[#a.ne+1]={table.remove(bw,d),1,0}end
for d=1,3 do a.fr[d]={({2,3,6})[d],aq,1}end
s.soldier.aim(a)end
local function c6(a,aR)a.hit=a.hit+1
a.msg=aR
if a.hit>=3 then ah(0,c('şMCdLOCZE+EB-ÄzBL T.'));return true end
end
local dd={{'úEHĞ¢NVIÒUFwÊZñ'},{'Ğ£Ó@EyHĞ¤AëAL=r*.'}}local function bn(a)
if a.stars then return end
local C=ay(a.x,a.y)local cQ=a.low
for G,h in ipairs(a.sh)do
if h==C and not a.stars then if u(100)<=(a.m[C]==1 and 55 or cQ and 60 or 85)then if c6(a,c('÷Y Á ÕHĞ—ôRDMA]BPA*o.'))then return end end end
for G,n in ipairs(a.fr)do if n[3]==1 and ay(n[1],n[2])==h and u(100)<=65 then n[3]=0 end end
if h>aA and h<=aA*(aq-1)then a.m[h]=1 end
end
if a.aim[C]and a.m[C]~=1 and a.y<aq then
if u(100)<=T((cQ and 32 or 78)-(aL.s(3)-5)*4,10,92)then if c6(a,A(dd[O(2,a.hit+1)]))then return end else a.msg=a.msg or c('ÀBÆBÕFq[]NÎ.')end
end
for G,n in ipairs(a.fr)do if n[3]==1 and n[2]>1 then
local o=ay(n[1],n[2])if a.aim[o]and a.m[o]~=1 and n[2]<aq and u(100)<=45 then n[3]=0
else
local ad=n[2]-1
if ad==1 and cT(a,n[1],1)then
elseif not cR(a,n[1],ad)and not(n[1]==a.x and ad==a.y)and u(10)<=(a.m[o]==1 and 5 or 8)and a.m[ay(n[1],ad)]~=2 then n[2]=ad
elseif a.m[ay(n[1],ad)]==2 and u(2)==1 then a.m[ay(n[1],ad)]=0 end
end
end end
a.low=nil;a.t=a.t-1
if a.y==1 then
local ad=0;for G,n in ipairs(a.fr)do if n[3]==1 then ad=ad+1 end end
local l=(a.hit==0 and 2 or a.hit==1 and 1 or 0)+(ad>=2 and 1 or 0)+(a.sv>0 and 1 or 0)ah(l>=3 and 3 or l>=1 and 2 or 1,c('Ğ¢JRÙHö +^YÃIäFÿÁ ÁFBÃE*ï]HøAU Zoiÿ&')..ad..c('  3.'));return
end
if a.t<=0 then ah(1,c('÷ôPHúCDjÇRNÌÃIÓFfåAYMFBÈCYMBÑÄ.'));return end
s.soldier.aim(a)end
function s.soldier.tap(a,f,e)
a.msg=nil
local R=cT(a,f,e)if R then
local m=a.ne[R]if B(aE(f-a.x),aE(e-a.y))<=2 and a.gr>0 then a.gr=a.gr-1
if u(100)<=70+aL.s(3)*3 then m[2]=0;for C,d in pairs(a.aim)do if d==R then a.aim[C]=nil end end;a.msg=c('Ğ“JQAàAZUHÀôÁKp[M YàÓ.')else a.msg=c('Ğ“JQAğPVPH÷UFTuÙ]@Ã.')end
elseif u(100)<=42+aL.s(6)*5 then m[3]=1;for C,d in pairs(a.aim)do if d==R then a.aim[C]=nil end end;a.msg=c('ÀôÁuëÌßHĞ¥X Ç.')else a.msg=c('ĞœÒHÀôÁuLáM.')end
return bn(a)end
local n=cR(a,f,e)if B(aE(f-a.x),aE(e-a.y))>1 then b.err=c('Ğ¢[E*İsõõ Vå.');return end
if n then
if a.fr[n][3]==0 then a.fr[n][3]=1;a.sv=a.sv+1;a.msg=c('ÀNMHúÚTMFÄ[eR]w.');return bn(a)end
b.err=c('Ğ¢ .');return
end
if f==a.x and e==a.y then a.low=1;return bn(a)end
if a.m[ay(f,e)]==2 then a.m[ay(f,e)]=0;a.msg=c('ÀG[êÌABJË.');return bn(a)end
a.x,a.y=f,e;bn(a)
end
local function cJ(f,e,b7,dv)if dv then b.ink(f-13,e+8,26,4);b.box(f-18,e+4,9,8);b.line(f-4,e-8,f+4,e-8);b.line(f,e-12,f,e-4);return end
local g={f-12,e-2,f-10,e-10,f-4,e-15,f+4,e-15,f+10,e-10,f+12,e-2,f-12,e-2}b.cut(f-12,e-15,24,32)if b7 then b.ink(f-10,e-10,21,8);b.ink(f-5,e-14,11,4);b.ink(f-9,e+7,19,9)else b.box(f-9,e+7,19,9)end
b.g:polyline(g);b.box(f-6,e-2,13,9)end
function s.soldier.draw(a,e)local V=b.oy;b.oy=0
b.box(aU-2,aa-2,aS*aA+4,aH*aq+4);b.box(aU-3,aa-3,aS*aA+6,aH*aq+6)for d,I in ipairs({aa+aH-7,aa+aH*(aq-1)+4})do
local g={};for m=0,14 do g[#g+1]=aU+m*32;g[#g+1]=I+(m%2)*4 end;b.g:polyline(g);for q=1,#g,2 do g[q+1]=g[q+1]+3 end;b.g:polyline(g)
end
for I=1,aq do for f=1,aA do
local C=ay(f,I);local P,t=aU+(f-0.5)*aS,aa+N((I-0.5)*aH)if a.aim[C]and I<aq then for m=0,5 do b.line(P-30+m*10,t+20,P-20+m*10,t-20)end end
if a.m[C]==1 then local g,j={},{};for m=0,10 do local o=m*0.6283;g[#g+1]=S(P+math.cos(o)*25);g[#g+1]=S(t+3+math.sin(o)*14);j[#j+1]=S(P+math.cos(o)*17);j[#j+1]=S(t+5+math.sin(o)*8)end;b.cut(P-17,t-6,34,18);b.g:polyline(g);b.g:polyline(j)
elseif a.m[C]==2 then for m=-1,1 do b.line(P+m*18-8,t-8,P+m*18+8,t+8);b.line(P+m*18+8,t-8,P+m*18-8,t+8)end;b.line(P-28,t,P+28,t)end
end end
for G,h in ipairs(a.sh)do local f,I=(h-1)%aA+1,N((h-1)/aA)+1;local P,t=aU+(f-0.5)*aS,aa+N((I-0.5)*aH);for j=17,18 do local g={};for m=0,12 do g[#g+1]=S(P+math.cos(m*0.5236)*j);g[#g+1]=S(t+math.sin(m*0.5236)*j)end;b.g:polyline(g)end;b.ink(P-2,t-21,4,8);b.ink(P-2,t+14,4,8);b.ink(P-22,t-2,8,4);b.ink(P+14,t-2,8,4)end
for G,R in ipairs(a.ne)do local P,t=aU+(R[1]-0.5)*aS,aa+aH/2
if R[2]==1 then b.ink(P-20,t-8,40,14);b.cut(P-12,t-3,24,4);b.ink(P-3,t+4,6,12);if R[3]>0 then b.cut(P-18,t-6,36,3)end else b.line(P-18,t-8,P+18,t+8);b.line(P+18,t-8,P-18,t+8)end
end
for G,n in ipairs(a.fr)do cJ(aU+(n[1]-0.5)*aS,aa+N((n[2]-0.5)*aH),false,n[3]==0)end
cJ(aU+(a.x-0.5)*aS,aa+N((a.y-0.5)*aH),true)for I=1,aq do for f=1,aA do b.hit(aU+(f-1)*aS,aa+(I-1)*aH,aS,aH,L(function()s.soldier.tap(a,f,I)end),f..':'..I)end end
b.oy=V
b.bold(16,446,c('Ğ : ')..a.hit..c('  3'),170,18);b.text(186,447,c('EôUd')..a.t..c(' tJYK')..a.gr,240,17)
b.wrap(a.msg or c('öéÁU^THĞ¨i=T&õAäqKDPŞHüz&õAÁKY.'),474,410,23,3)b.btn(8,552,228,56,c('Ğ—'),L(function()a.msg=nil;a.low=1;bn(a)end))
b.btn(244,552,228,56,c('úLBYp'),L(function()ah(0,c('öRNÌÃIywõ JõHøÄOàEhTMFBÑÄEîU.'))end))end
local b3={{{''},0},{{''},1},{{''},2},{{''},1},{{''},2}}s.command={name={'ü '},at={440,64}}aT.add('command',s.command.name,{'ÀGÊÑ„GKf~éXU]ÉC@BfXÌIàEuWùrÉE.'},
{'öJ YòF×ROHöNSCäDuBfÓoCëT&ByeHĞ§ÃE*Ñ„ËCÑÄQMÇFRJAÉEÃAwÆFLê+KJsæHèsêLTÖB@FBCJ ZKÓFDPWHújŞíà&[]Bj ÓõKoFqBÅêXFWdÿÁ X.'},
{'øõ ëTdÃLõßH÷JOoõí@dB+UEÓHĞ¢BAğÁ *XU]äDCÑÄÆÜyBLsFBAYp JGHĞ—AT]QMU]ßAP=.'})
function s.command.plan(a)local am,aY
for d,h in ipairs(a.s)do h.hit=nil;local l=h.e-h.u-(h.p>0 and-1 or 0)-b3[h.t][2]*0.5+u(3);if h.e>=2 and(not aY or l>aY)then am,aY=d,l end end
if am and(aY>=1 or u(3)>1)then a.s[am].hit=1 end
if a.lv==3 and u(2)==1 then local d=u(5);if a.s[d].e>=3 then a.s[d].hit=1 end end
end
function s.command.new(a,af)a.lv,a.s,a.r,a.o,a.d,a.gun,a.lost,a.sel,a.log=af,{},4,3,1,3,0,3,{}for d=1,5 do a.s[d]={u=2,e=2+(u(3)==1 and 1 or 0)-(u(4)==1 and 1 or 0),p=0,t=u(5)}end
for G=1,af do local h=a.s[u(5)];h.e=h.e+1 end
a.er=1+af
s.command.plan(a)
end
local dj={add=function(a,h)if a.r<1 then return c('Ğ ÛNyD.')end;if h.u>=6 then return c('Ğ‘[CÎIhLÉSß.')end;a.r=a.r-1;h.u=h.u+1 end,back=function(a,h)if h.u<1 then return c('Ğ—ÎIOWEV.')end;a.r=a.r+1;h.u=h.u-1;h.atk=nil end,
see=function(a,h)if h.see then return c('Ğ—ÎIïCfP.')end;h.see=1 end,gun=function(a,h)if a.gun<1 then return c('÷YdW@Ã.')end;a.gun=a.gun-1;h.e=B(0,h.e-1);h.fire=1;h.see=1 end,dig=function(a,h)if h.dig then return c('Ğ—ÎIïCWMÃ.')end;if h.u<1 then return c('Ğ—ÎIOWEV.')end;h.dig=1;h.atk=nil end,
atk=function(a,h)if h.atk then return c('ÀiT ïCfÓ.')end;if h.u<1 then return c('Ğ—ÎIOWEV.')end;h.atk=1 end,}function s.command.order(a,V)if a.o<1 then b.err=c('øAàX~ëT= [CV&ÓCwT]U.');return end
local ak=dj[V](a,a.s[a.sel]);if ak then b.err=ak;return end
a.o=a.o-1
end
function s.command.night(a)local aJ={}local function bB(d)return c('Ğ£ ')..d..': 'end
local cO=S((aL.s(4)-5)/3)for d,h in ipairs(a.s)do
local cK=b3[h.t][2]if h.atk then
local o,_=h.u+u(3)-1+(h.fire and 1 or 0)+B(0,cO),h.e+(h.hit and 0 or cK)+u(3)-1
if h.e==0 or o>_ then h.p=h.p+1;h.e=B(0,h.e-1);if h.e>0 and u(3)==1 then h.u=h.u-1;a.lost=a.lost+1 end;h.dig=nil;aJ[#aJ+1]=bB(d)..c('ÆÌÃ.')
else local l=_-o>=3 and 2 or 1;l=O(l,h.u);h.u=h.u-l;a.lost=a.lost+l;if o==_ then h.e=B(0,h.e-1)end;aJ[#aJ+1]=bB(d)..c('QêpÌË.')end
elseif h.hit then
local o,_=h.e+u(3)-1,h.u>0 and h.u+cK+(h.dig and 1 or 0)+u(3)-1+B(0,cO)or 0
if h.u==0 then h.p=h.p-2;aJ[#aJ+1]=bB(d)..c('J ÆÁ EDrÉ.')elseif o>_ then h.p=h.p-1;h.u=h.u-1;a.lost=a.lost+1;h.dig=nil;aJ[#aJ+1]=bB(d)..c('.')else h.e=B(0,h.e-1);aJ[#aJ+1]=bB(d)..c(' .')end
end
h.atk,h.fire=nil,nil
end
if a.er>0 and u(3)>1 then a.er=a.er-1;local bk=1;for d,h in ipairs(a.s)do if h.e<a.s[bk].e then bk=d end end;a.s[bk].e=a.s[bk].e+1;if a.s[bk].see then a.s[bk].see=nil end end
local av,c5,cP=0,nil,nil
for G,h in ipairs(a.s)do av=av+h.p;if h.p>=3 then c5=1 elseif h.p<=-3 then cP=1 end end
local bt=c(' øCòÌÃIQMU&')..a.lost..'.'a.log=aJ;a.d=a.d+1;a.o=3;a.sum=av
if cP then ah(0,c('Ğ¤GKÆoHĞ¨Ù ÛM *PàFTrpB*D[ñ')..bt)
elseif c5 then ah(a.lost<=3 and 3 or 2,c('ÀGÜ! öJ fXSFG~åOHüBãñ')..bt)elseif a.d>6 then ah(av>=3 and 3 or av>=1 and 2 or av>=-1 and 1 or 0,(av>=1 and c('Ğ›O~ÌËIğÁHøATCÑÄZÿ*TJÓ.')or av>=-1 and c('öÁ DMİILBÙ]HüGCõ.')or c('Ğ›O~ZËHö]ëîMBõ PàJ.'))..bt)
else s.command.plan(a)end
end
local aw,aW,cv,bP=91,12,250,26
local function dD(v,f,e)if v==2 then for d=0,4 do local o,w=f+({-28,-10,8,26,-1})[d+1],e+({0,-5,2,-3,9})[d+1];i.shape({o-8,w+8,o,w-10,o+8,w+8},3)end
elseif v==3 then for d=0,2 do i.path({f-34+d*8,e+10-d*8,f-14+d*4,e-2-d*6,f+14-d*4,e-2-d*6,f+34-d*8,e+10-d*8})end
elseif v==4 then for q=-1,1,2 do i.path({f-45,e+q*5,f-22,e-5+q*5,f,e+3+q*5,f+22,e-5+q*5,f+45,e+q*5})end
elseif v==5 then i.house(f-18,e+10,18,14);i.house(f+14,e+10,22,16)end
end
local function cL(v,f,e)local bl=pcall(dD,v,f,e);if not bl and v==5 then for d=0,1 do local o=f-24+d*28;i.shape({o,e+10,o,e-4,o+10,e-12,o+20,e-4,o+20,e+10},3);i.solid(o+7,e+2,6,8)end end end
local function cG(f,e,h,b7)b.cut(f-20,e-13,40,26);b.box(f-20,e-13,40,26);b.box(f-19,e-12,38,24)if b7 then b.ink(f-17,e-10,10,20)else b.line(f-18,e-11,f-8,e+11);b.line(f-8,e-11,f-18,e+11);b.line(f-7,e-11,f-7,e+11)end
b.bold(f-6,e-11,h,24,18,true)
end
function s.command.draw(a,e)local U='';for G,h in ipairs(a.s)do U=U..h.t..':'..h.p..','end
b.text(16,70,c('ş ')..a.d..c('  6 tëT= ')..a.o..c(' tÅNy')..a.r..c(' tMLy')..a.gun,420,17)
i.show('staff'..U,8,112,471,392,function()local g,m={},{}for d,h in ipairs(a.s)do local f,r=aW+(d-1)*aw,cv-h.p*bP;g[#g+1]=f;g[#g+1]=r;g[#g+1]=f+aw;g[#g+1]=r
for q=0,7 do i.path({f+4+q*11,r-2,f+10+q*11,r-10})end
cL(h.t,f+aw/2,r-34);cL(h.t,f+aw/2,r+72)
end
for q=0,2 do local r={};for C=1,#g,2 do r[C],r[C+1]=g[C],g[C+1]+q end;i.path(r)end
for d=1,4 do for q=0,13 do i.path({aW+d*aw,116+q*20,aW+d*aw,124+q*20})end end
i.box(aW-3,113,aw*5+6,278);i.box(aW-1,115,aw*5+2,274)end)local V=b.oy;b.oy=0
for d,h in ipairs(a.s)do
local f,r=aW+(d-1)*aw+aw/2,cv-h.p*bP
cG(f,T(r-66,130,360),(h.see)and tostring(h.e)or'?',false)cG(f,T(r+34,130,374),tostring(h.u),true)if h.dig then for q=0,4 do b.box(f-34+q*14,r+8,13,7)end end
if h.atk then for q=-2,2 do b.line(f+32+q,r+30,f+32+q,r-14)end;for q=0,9 do b.line(f+32-q,r-14+q,f+32+q,r-14+q)end end
if h.hit and h.see then for q=-1,1 do b.line(f-32+q,r-46,f-32+q,r+4)end;for q=0,9 do b.line(f-32-q,r+4-q,f-32+q,r+4-q)end end
if a.sel==d then for q=1,3 do b.box(aW+(d-1)*aw+q,115+q,aw-q*2,274-q*2)end end
b.hit(aW+(d-1)*aw,114,aw,276,L(function()a.sel=d end),'sector '..d)
end
b.oy=V
local h=a.s[a.sel];local v=b3[h.t]local I=372
b.bold(16,I,c('Ğ£ ')..a.sel..': '..A(v[1])..(v[2]>0 and c(',  +')..v[2]or''),250,18)b.text(266,I+1,h.see and(h.hit and c('J ZKÓ!')or c(' '))or c('ÄRJF+ÉU'),200,16)
if#a.log>0 then b.wrap(table.concat(a.log,' '),I+26,444,20,3)else b.wrap(c('öBÑ„ËBÁÇFOHöNSCäDuBfÓCëT.'),I+26,444,20,3)end
local c7={{'add',c('À')},{'back',c('ö ')},{'see',c('Ğ ')},{'gun',c('Ğ')},{'dig',c('ú')},{'atk',c('Ğ')}}
for d,w in ipairs(c7)do b.btn(8+(d-1)%3*156,466+N((d-1)/3)*52,152,46,w[2],L(function()s.command.order(a,w[1])end))end
b.btn(8,574,464,60,c('ø&ÃLOIëT'),L(function()s.command.night(a)end))end
local bq={[116]={''},[117]={''},[118]={''},[119]={''},[120]={''}}
function E.war()local p=x.S(b.hero);for G,an in ipairs(b.Events.list)do if an.k=='war'and(an.co==nil or an.co==x.C(b.hero)or an.cid==p)then return an end end end
function E.inArmy()local H=b.Jobs.current;return H and H.roleId>=116 and H.roleId<=120 and H.roleId or nil end
function E.locked()return E.f~=nil end
local bM={{{'ÀNo~+Í&äKWQHüÊTMİIËÇReÇ]ÅÎ.'},{'ü~fDMFQEãÉ ÕMHĞœzVCL á B[X.'},{'ö ÙCUo~TÙH÷Ùzõ fMBLozF*+^DMÃIŞ*YO.'}},
{{'şIVõ +ÍõH÷LBKw^õ BXKfÍU.'},{'øõ qZ^DjdPHĞœPX~YWáFî=Aïñ'},{'ÀiALÙHü-ÄëîMBUæFBíGA ÈïÓV.'}},
{{'Ğ“=ãŞFÑÄLîs+CYDOHö Æ^J ZC=ã@.'},{'öÎYFBY O^ôÁ^LÁKjUHúCDjdîõ.'},{'üZ-ÄL@ *zDòCHúRÁ JCëTp.'}},
}function E.start(g)if(b.Politics and b.Politics.mayorCid or 0)>0 then b.err=c('ĞœÑAhëoõ.');return false end
local ap=E.inArmy()local ak=not ap and J.unfit(g,116,24,3)or(J.has(g,'blind')or g.traits.lame)and c('yDG^hN')
if ak then return c('üÃ~LfPABÕÌË&')..ak..c('HöqfD@BÕÒ.')end
if E.f then return''end
local by,dN=nil,g.cash
if not ap and b.Jobs.current then by=b.Jobs.current;b.Jobs.quit();by.shiftsDone,by.owed=0,0;g.cash=dN end
E.f={r=ap or g.mil or(g.edu or 1)>=4 and 118 or 116,n=1,sum=0,got={},job=by,debt=g.rentDebt,cid=x.S(b.hero),q=u(3),was=ap}b.screen='front'return c('öRMBLFrBUNH÷LBM.')
end
local function dK(g,bT)local n=E.f
local an=b.noEvents;b.noEvents=true
local bj,H,bs=b.Week.newLedger(g),b.Jobs.current,g.cash
if n.was then b.Jobs.current=nil end
for G=1,bT do
g.satiety=B(g.satiety,60);g.energy=B(g.energy,60);g.illness=0;g.health=B(g.health,45)
bj.stopReason=nil;g.cash,g.rentDebt=B(g.cash,bs),n.debt
if b.Week.passNight(bj,'dorm')=='dead'then break end
end
if n.was then b.Jobs.current=H end
b.noEvents=an
end
function E.fighting()local a=z.cur;return a and not a.stars and a.gig and a.gig.id=='front'end
function E.battle()local n,g=E.f,b.person
if not n or n.over then return false end
if E.fighting()then b.screen='hands';return true end
return y.tx(function()dK(g,19)if not g.alive then E.f=nil;b.screen='bio_end';return true end
g.energy,g.satiety=90,80
if z.cur and not z.cur.stars then z.cur=nil end
local a3=aD.craftLevel(g,24)return z.gig(n.r>=119 and'command'or'soldier',{id='front',lv=T(n.n-(a3>=45 and 1 or 0),1,3),back='front',hard=1})end)end
local function cD(g,aR)g.alive=false;g.health=0;g.deathCause='violence';g.deathNote=aR;E.f=nil;ba.checkDeathBio()end
local cu={{'sMIûĞ—AJGDı'},{'sMIAOCZoiÿ'},{'ãeFÁ^B*Ë'}}Z.NAMES.front={'ø Ñ„'}function Z.ENDS.front(a,W)
local n,g=E.f,b.person
if not n then return''end
local ac={}n.sum=n.sum+W;n.n=n.n+1;n.q=u(3)g.stress=T((g.stress or 0)+8,0,100);aD.gainCraft(g,24,5+W*2)if a.k=='soldier'then
g.health=B(12,g.health-a.hit*14)if a.hit>=3 and u(100)<=(b.year<1943 and 14 or 9)then cD(g,c('øCòÌíqL~.'));return c('öJBÍMBÄÒÏ.')end
local ak=a.hit>=3 and 55 or a.hit==2 and 14 or a.hit==1 and 3 or 0
if u(100)<=ak then
local d=({'arm','leg','eye','lame','shell','deaf','arm','leg','eye','blind'})[u(10)]local h=J.give(g,d,c('è+OC*Ñ„Gñ'),true);if h then ac[#ac+1]=h;n.home=1 end
elseif a.hit>=3 then ac[#ac+1]=c('ĞœÎù İSMFBUAùP.');b.Body.hurt(g,u(2)==1 and'cut'or'ribs','')end
if a.sv and a.sv>0 and W>0 then n.med=B(n.med or 0,2)end
if a.hit>=3 and not n.home and u(2)==1 then n.home=1 end
elseif W==0 and u(100)<=5 then cD(g,c('÷Y LMéÙ.'));return c('÷Y LMéÙ.')end
if W==3 then n.med=B(n.med or 0,n.r>=119 and 3 or 1)end
if W>=2 and n.r~=118 and n.r~=120 and u(100)<=(W==3 and 75 or 35)then n.r=n.r+1;ac[#ac+1]=c('öqL×@&')..A(bq[n.r])..'.'elseif W==3 and n.r==118 and(g.edu or 1)>=3 and u(3)==1 then n.r=119;ac[#ac+1]=c('ö]MBL:RdLWO.')end
if n.n>3 or n.home then n.over=1 end
local an=E.war();if an then an.tilt=T((an.tilt or 0)+(W-1.5)*(n.r>=119 and 6 or 1.5),-25,25)end
return table.concat(ac,' ')end
function E.home()local n,g=E.f,b.person;if not n then return false end
return y.tx(function()g.mil=B(g.mil or 0,n.r);g.cash=g.cash+30+(n.r-115)*15;g.rentDebt=n.debt
g.vet={y=b.year,w=g.vet and not E.war()and g.vet.w or 1,m=n.med and 1 or g.vet and g.vet.m or 0,live=E.war()and 1 or nil}if n.med then aD.gainCraft(g,24,4);if n.cid then b.Politics.addFame(n.cid,n.med*5)end end
local h=c('Ğ¤GKLpHĞ§&')..A(bq[n.r])..(n.med and c('FYJÓ&')..A(cu[n.med])or'')..'.'
bN.add(h,true);b.log(c('Ğ'),h)if n.job and x.S(b.hero)==n.job.cid and not b.Jobs.current and not J.unfit(g,n.job.roleId,n.job.craftId,n.job.load)then b.Jobs.current=n.job;g.job,g.jobTitle=n.job.roleId,n.job.posTitle..' Â· '..(n.job.employer or'');b.err=c('ĞœÉE*JfCJOÏ.')
elseif n.was and b.Jobs.current then
if J.unfit(g,n.was,24,b.Jobs.current.load)then b.Jobs.quit();b.err=c('öqÆX@BEîïdqLÁZ]Be.')elseif n.r>n.was then E.promote(n.r)end
end
local an=E.war();if an then an.served=1 end
E.f=nil;b.screen=x.S(b.hero)and'place'or'map'local ak;for G,d in ipairs({'blind','leg','arm','eye'})do if not ak and J.has(g,d)and not g.seen1 then ak=d end end
if ak and g.pension then g.seen1=1;ag.push('maimed',{n=A(bb[ak][1])..'.'})end
return true
end)end
function E.promote(j)local H=b.Jobs.current;local m=b.Jobs.role(j);if not H or not m then return end
local a5=b.Jobs.role(H.roleId);local d=m[6]/a5[6]H.roleId,H.posTitle,H.tier,H.load=j,c(m[4],m[5]),m[3],m[8];H.basePay=S((H.basePay or H.weeklyPay)*d);H.weeklyPay=S(H.weeklyPay*d)
b.person.job,b.person.jobTitle=j,H.posTitle..' Â· '..(H.employer or'')end
function E.desert()local n,g=E.f,b.person;if not n or n.over then return false end
return y.tx(function()local p=n.cid or g.startCid or 1
if n.was and b.Jobs.current then b.Jobs.quit()end
E.f=nil;b.screen=x.S(b.hero)and'place'or'map'
bN.add(c('Ğ£Á qÑ„GAÛ JÅO.'),true);g.mil=nil
if aL.hit((aL.sneak(48)))then b.err=c('Ğ¢BUBÎ]BïBJHöqhYÏFÔ*ÿIChXS.');b.Politics.addFame(p,-10)
else b.err=c('ÀQzIDV@RqRZGEJ.');ba.openCase(p,c('şÛNDw'),60,40,2)end
return true
end)end
local function dw()local n,g=E.f,b.person
if not n then b.screen=x.S(b.hero)and'place'or'map';return end
b.header(c('Ğ¤'),c(': ')..A(bq[n.r])..c(' tÁyLpB')..n.n-1 ..c('  3'))i.show('front'..O(3,n.n),8,88,471,330,function()i.man(150,300,92,{coat=1,hat='cap',arms={14,44,-14,44}});i.man(208,300,88,{coat=4,hat='cap',face=-1,arms={20,56,-16,40}})
for j=0,2 do for d=0,6 do i.shape(i.oval(276+d*30+j%2*14,292-j*17,17,9,12),j==1 and 3 or 2)end end
for d=0,3 do local f=262+d*64;i.path({f,246,f+20,206});i.path({f+20,246,f,206});i.path({f-8,232,f+60,222});i.path({f-8,218,f+60,234})end
i.solid(62,224,8,76);i.box(40,252,52,48);i.shape({20,252,66,218,112,252},3)
for d=0,2 do local f=330+d*46;for m=0,3 do i.ball(f+m*5,170-m*15-d*6,7+m*3,m%2==0 and 2 or 4,6+m*2)end end
i.path({8,196,90,182,180,190,280,178,380,188,471,180})i.path({120,120,128,112,136,118,144,112,152,120});i.path({176,138,182,132,188,137,194,132,200,138})
for q=0,2 do i.path({8,301+q,471,301+q})end;i.lines(8,304,463,22,5)end)local e=322
if n.over then
e=b.wrap(n.home and c('şRR*W@&U@æFLÛFPCÆDO.')or c('ö GRPHøAwMCJÖãÉFBOÄhYVFyTW]ôñ'),e,444,26,4)+8
if n.med then e=b.wrap(c('÷RBÕÒ^sÖ')..A(cu[n.med])..'.',e,444,26,2)+6 end
b.btn(8,600,464,70,c('ş'),E.home)return
end
e=b.wrap(A(bM[n.n][n.q]),e,444,26,4)+8
b.wrap(n.r>=119 and c('öğsBJOHöTBWáVC×.')or c('Ğ§NÛ B+ÍBQTHöCÍEÕBEZ^J.'),e,444,24,2)
b.text(16,520,c('Ğ— ')..g.health..c(' Â·  ')..aD.craftLevel(g,24),448,18)b.btn(8,552,464,70,E.fighting()and c('öNÌßé')or c('ö '),E.battle)if E.fighting()then return end
b.btn(8,632,464,54,c('Ğ£BUõ NÛ Î'),function()b.confirm(c('şÛNGQ?'),c('Ğ•îBLáõFÖHĞ•îBhLáõFLOIVC.'),E.desert,c('Ğ£'))end)
end
ag.add({army_call={big=true,t={'Ğ§DILŞAEÅw'},x={'öYHöAäDIXKàXHøAËùr+ë×ÔFÓCç*=iKÈÇ][İ.'},o={
{{'Ğ˜BÉCEô'},function(g)return E.start(g)end},{{'ÀXÊyfçå'},function(g)b.Jobs.quit();b.Politics.addFame(x.S(b.hero)or g.startCid,-8);g.mil=nil;return c('èLKëB[äHĞ§NOAX[@Bw.')end}}}})
function E.week(g)local an=E.war()if an and E.inArmy()and not E.f and not an.served and not ag.q[1]and x.S(b.hero)then an.served=1;ag.push('army_call',{})end
end
z.ROLE[116],z.ROLE[117],z.ROLE[118],z.ROLE[119],z.ROLE[120]='seek','seek','truth','truth','truth'
z.CALL.soldier,z.CALL.command={'èVAVP&LJ.'},{'üAJYFTJÓBDÜ.'}z.THANKS.soldier,z.THANKS.command={'úULäOÚYÁRqNÛ BjÓHÀiÁqrõ Ñ„å.'},{'÷[ÓKfMR]ÉI*ÜFqTD^L W.'}
Z.GAME.soldier,Z.GAME.command={''},{'Wá=O'}y.reg('army',{reset=function()E.f=nil end,week_end=co,extra=function()return{f=E.f}end,setExtra=function(f)E.f=f.f end,screens={front=dw},})
end
do
local b=y.V
local c,ag,bo=b.L,b.Scene,b.Days
local u,ab,bX=ag.dice,bo.try,ag.fx
local function A(t)return c(t[1],t[2])end
local function ch(dR,dz,dB,ak,dp)return function(g,o)if u(100)<=dR then return A(dB)..' '..bX(g,dz,o)end;return A(dp)..' '..bX(g,ak,o)end end
ag.add({q_circus={t={'÷  '},x={'Ğ¦uëMFAîÚhÖyÑ„HúÚğàj@ ÏùFBGSPIfiK*oqTu*ùMç.'},o={
{{'Àsìîrå'},ab(6,{mood=16,fame=4},{mood=4,satiety=-5},{'÷ÚLÁ AoFTuAT+.'},{'Ğ‘rîRHĞ˜ .'})},
{{'ú '},{energy=-4,mood=3},{'öEwCoqÈM JÑ„.'}}}},q_petard={t={'èVAhVP'},x={'øAJOCİsæ^MuLÁ JVHú*pPABğsMHöCfK*o:RdÏñ'},o={
{{'ÀXBBLfV'},function(g,o)local j=u(100)if j<=3 and b.Maim then return c('èVAğsMAÈJU.')..' '..(b.Maim.give(g,'eye',c('ÀJOÇ^Ñ„Nò.'))or'')end
if j<=25 then return c('Ğ‘ÌHĞ‘GBfJD.')..' '..bX(g,{health=-7,mood=4,stress=5},o)end
return c('Ğ¤S@IfPHĞœMuJäGoFàEÊoqÈË.')..' '..bX(g,{fame=3,mood=6},o)end},
{{'úÉB LM'},{mood=5,fame=3},{'Ğ‘ÌENÛ ÌHóDJMAZEo.'}}}},q_twin={t={'öqëBAz'},x={'øÛYWù ÈOáÖoqBËV&û÷! Ğ–w!ı öz ïCÈJVíYGFZ-ÄLM AU.'},o={
{{'ÀÈI÷URN'},ab(5,{satiety=35,mood=14,stress=-10},{stress=10,fame=-4},{'÷FToVßFjEPHĞ¢ğIB×.'},{'ö JRÎPRÁ ÷.'})},
{{'÷TÊJ'},{mood=4,fame=2},{'úBÿÁ JFAÉUDHöÔÁ JÔ×@.'}}}},q_flat={t={'Ğ§ïCÃÒ'},x={'öR ÿuLMEÃEhoHüòKfÜHÀNo~DGT&ûĞ•îBdÑÄSFàı.'},o={
{{'ú+DBEÅ'},{energy=-5,mood=8,fame=2},{'Ğ­Ä ÅùKZÙHûĞ‘àı Y@&Aáî.'}},{{'À'},{energy=-14,mood=10,stress=-6},{'üÓF+ÉUFQEE×Eñ'}}}},
q_bees={t={'Ğ ^*MW+'},x={'øAo]LÕWOCLqG^ÁHĞ“KÍ=SFLFfK@Á.'},o={{{'÷ŞIyWGrÒ'},ab(3,{cash=8,mood=12},{health=-7,stress=8},{'ÀOupQ@ BLOßRHÀÁË]Zñ'},{'ş=ãSíh×HøqğI[F].'})},
{{'ØÜIÔBQ'},{stress=3},{'üRNrVPHüoA hDG@.'}}}},q_piano={t={'Ğ I*ÉOù'},x={'Ğ§VòE+KGI*Ş^ÑÙHøAV]BLÏFÄ Gñ'},o={
{{'ÀXçì'},ab(1,{cash=4,mood=10,energy=-14},{health=-6,energy=-18},{'Ø+ÏHĞ¥êJAXU^zWFz^Q@.'},{'Ğ IÕM EğwEÑÙAH÷ W.'})},
{{'Àsì@'},{mood=7},{'Ğ¨rùO ZEG.'}}}},q_chess={t={'Ğ¨Qéò'},x={'÷ÙiuJÖ]qÈ^BÆÜoVHû÷SÎIAPFBe~p@ı.'},o={
{{'÷JI*A[ËJ'},ab(4,{cash=2,mood=10},{cash=-2,mood=3},{'ĞœK*iùQ]XH÷ÙiuLÆ@ pÃQ.'},{'úÚLTMR]XdBÁ JÔ×J.'})},
{{'ÀGDELfV'},{stress=-8,mood=4},{'Ğ§ÁÇCYMBoÊPHöNRP j.'}}}},q_ring={t={'üù  '},x={'ödfå@BBIhîMB:éC[ZCWùEqYÃõ ûøàÓHøCÉı.'},o={
{{'öNÌITõ'},{fame=5,satiety=20,mood=8},{'÷oADSßHö]ÓõK ÓGFÔ×RÁ JÔàEÆoVñ'}},{{'À'},{cash=16,mood=-6},{'ÀTIOí*zHĞ“=ãŞFuôHĞ“=iKÑÄT.'}}}},
q_vote={t={'÷L rWæ'},x={'şwCLŞF^V iKJHöq=KyB*VCJ.'},o={{{'ÀiByVÅ'},{energy=-12,mood=10,fame=4},{'ÀN×]iÌ İsFZdp[MHø.'}},
{{'Ğ ìäFE[İ'},ab(5,{fame=3,mood=6},{fame=-2,mood=4},{'ödYMBÈ UJHúeÇ V.'},{'ÀVBoqpLOÏ.'})}}},
q_ladder={t={'ĞœM BsG'},x={'÷òriÌBûNàÃıHüAòriäKûNàÃıFÈÔïCLU.'},o={{{'ÀÜÌIyDjÌ'},ab(3,{mood=8},{mood=-6,stress=6},{'ösEMEÓFCdÏHĞ¢ğIÙ]DKPÁÇ^îs L.'},{'ÀÜÌBZÔLRsGHĞ—PÁÇR]Á.'})},
{{'ÀİfVIò'},ch(50,{mood=6,cash=3},{'Ğ­ÄAæDHĞœM OíÅ~[ËJ.'},{health=-5,stress=4},{'Ğ­ÄEsG.'})}}},q_film={t={'ÀG^UN ô'},when=1910,x={'øAÿBOáõKTÌHĞ ÃÁ iKyzL&ûö! şF×! Ğ˜SCTuÈUFÔı.'},o={
{{'À'},ab(5,{cash=5,fame=6,mood=12},{cash=2,mood=5},{'öqç@ByT+HĞ¦P VCåFBCo.'},{'÷BwôYùÊJHúç@BÈå.'})},
{{'úÑŠOIÅÃÁr'},{mood=8,energy=-4},{'úÚpÃMRÁ B×NÌRÁ.'}}}},q_swap={t={'Ğ§ï^ôX'},x={'Ğ§ôXRFAÌBBÑ„JTF[IB@HĞ“[ILWeFÚKÓU.'},o={
{{'øBÑ„åOT'},{mood=12,energy=-6,fame=2},{'úÚJ@@R ôXÚBòÌ ùPHöÌBÁRËU.'}},{{'óÆ=ÊÑ„åqÒ'},ab(3,{cash=7,mood=12},{mood=4,stress=4},{'Ğ“[IÃÛHĞ¨AL*ÒV.'},{'Ğ“[IÃÛH÷=ô.'})}}},
q_frost={t={'ÀMÄ*+='},cold=1,x={'üZ-ÄYÍ *+=êjCMÄqpÃW&ûür[XUFNSHúÚë×ı.'},o={
{{'öŞIBçìwÁ çG'},{health=3,mood=10},{'÷+=RR]çG]MÄDM L *o.'}},{{'À=ÎìÕ]Ñ„'},{mood=12,fame=3,cash=-1},{'ü r*+=CÃPBLFoÅBBäO.'}}}},
q_heat={t={'Ğ¤ÙÚfÜ'},hot=1,x={'Ğ–AÙTFÄ~JÅ@ CMHşVBåõßéÑ„Ù+FVBLçCpõ.'},o={
{{'Ğ—MÛIEyX'},{stress=-16,mood=14,fame=-1},{'Ğ§NÛ ÌéÑ„ÙhDAL=*J×.'}},{{'ÀGÓÊÁ'},ab(2,{cash=9,energy=-12},{energy=-14,cash=1},{'èÆMBÁFõäRX.'},{'Ğ›Á Jç JCÆ.'})}}},
q_goat={t={'ü  '},x={'üApAyTùPåõ ËrBÉ MNæCOHĞ¥ÚLô-ÄhV.'},o={
{{'öÉBW'},{fame=1,mood=3},{'Ğ¥ÚJDG@ßHØAÅ.'}},{{'ÀXÊ^ÿÁ Z'},{cash=6,mood=8},{'Ğ¥Ú[ALMR]zåHö zCBe.'}}}},
q_ghost={t={'÷éD+'},x={'Ğ¢Võ UIyDeCDQHĞ =ÔyoHöÏwFqp.'},o={{{'óDÊyfV'},{mood=10,stress=-4},{'úTMíİs-ä=ÿ&ÆòFSCB×HĞ¢ğIÁCäéo.'}},
{{'öÊLFîÎ~BWÙ'},{cash=-4,stress=-8},{'À .'}}}},q_match={t={'÷'},x={'øÛYWá~ÓAİfPAoFdBÈFpÃMAyOrBTM&ûĞ“XSÎHĞ§VòFÉIä=ı.'},o={
{{'ÀiByVò'},ch(55,{mood=14,stress=-8,satiety=20},{'ödëÃIhEwzFQEuD[HÀG= MBqÈ.'},{mood=2,stress=6},{'úÃIÅHşAäAoqQMBuzñ'})},
{{'÷ÆSFÄpÃM'},{mood=8},{'ûĞ£BjıHĞ­ÄÁ.'}}}},q_debtor={t={'÷ÙÜ^[O'},x={'Ğ§P=uğM ÏùFZRNÌIo][HödôrOàEhXMM.'},o={
{{'ö'},{cash=11,mood=2,stress=4},{'øsPõRdMBZGFWZÜ^ëÁKA[.'}},{{'ú'},{fame=4,mood=8,rec=1},{'úÚJTM È ÑZRôHĞ¢ğIoRNKy[.'}}}},
q_lamp={t={'Ğ¤ '},x={'öEÁ]oMCôUHüZ-Ä*ÿIÿÖòFZ-ÄLÁFZdhEDJUHóõK+.'},o={
{{'À'},{mood=14,stress=-12},{'üAÖMFOÄhfP JXSß.'}},{{'óOIÒ'},ab(4,{fame=7,mood=8,craft={17,3}},{health=-6,stress=5},{'üoM VSßHö]áMB W.'},{'÷V@ÃI+[FBZE×.'})}}},
q_lost={t={'ÀfNÇ^M'},x={'ĞœMuÖŞBRqAzrBTM&ûĞ¯RqYÁHĞ¢ğIsSı.'},o={{{'Ğ˜ÊàEÕ'},{energy=-10,mood=14,fame=6},{'ş]YÁíEprÏUHĞ‘ÏUyMBBo.'}},
{{'úÉByäD'},{mood=4,fame=2},{'üRNrÚWá=MR]äDW.'}}}},q_stamp={t={'ÀÊÆM'},x={'ö JCÃÛAQHĞ‘Û +Á P~OßFNVIBfÜIõHúNsIEË.'},o={
{{'öÅÊ TZæ'},ab(0,{bonus=25,skl=3,mood=8},{fine=20,stress=8},{'úÁRP ZDFÔOÄhpV@.'},{'øAV^oCÊÆGË.'})},
{{'Ğ˜ÊYDÿõ'},ab(6,{raise=4,skl=3},{energy=-12,stress=4},{'Ğ•õ W[BÅByñ'},{'øBBÙFPõDIBpOCEÁ ÆHÀQBV.'})}}},
q_paint={t={'ÀãÅKÑJ'},x={'ØTu=[e LVFÔÆKJIXÔEBÈì.'},o={{{'÷ÍQFTuÆŞ'},{bonus=25,mood=-3},{'Ğ¢ğIÚfiKXO].'}},
{{'ú '},ab(5,{fame=7,skl=3,raise=3},{fine=20,mood=5},{'üSuYM EËÇ]È]ÛY.'},{'ÀãÅKLÎ@BÏù]uD+H÷*LjP.'})}}},
q_guard={t={'Ğ¨B*Ë'},x={'øFYFBZ-ÄXKAÿTHĞ¥XKBV.'},o={{{'óBqÑ„YÁ'},ab(0,{bonus=30,skl=4},{health=-8,stress=8,skl=2},{'öã p@íBÈJ=MßR]TuGU.'},{'Ğ­Ä ssI ùTHúÚZChM.'})},
{{'Ğ“GESÊç'},{skl=1,mood=8},{'øAV^DJOùCZ-ÄMß.'}}}},q_parade={t={'÷'},x={'ÀiM ÆòõÿHĞ£ +EÒUFBÚÿÖI*.'},o={
{{'úÊGEBhEÍ'},ab(5,{raise=5,fame=3},{fine=15,stress=6},{'úÚpÃM&ûĞ‘XHĞ“éNıHĞ­ÄLM.'},{'úÚÆ@FCòHödLTMB*åõ.'})},
{{'öDÊypO^'},{mood=4,skl=1},{'úÚLM@ pO^ AGUD.'}}}},q_string={t={'Ğ›ÌADzY'},x={'÷Ns*WùNÙFYFBVíDzYHö MCZ-ÄTM ûıRÉEo.'},o={
{{'Ğ˜JI*çß'},ab(0,{fame=10,skl=5,mood=14},{fame=-2,stress=10,skl=2},{'øÃMFÄÑÄUo~WËHĞ¢ğIRqÆßKeÔÙ.'},{'ĞœPX~ÕAEWùFÔhíBhXY.'})},
{{'èTÊ+f'},ab(5,{fame=5,mood=10},{mood=-5,stress=6},{'÷ÃIÙFÄErpÏ.'},{'ØíZEGÿHĞ§NÛ Ì.'})}}},
q_find={t={'Ğ§Z-ÄL Q'},x={'Ğ›QAÌËHÀX UBFBÚhpÃÚB*W.'},o={{{'úÜIÉCEô'},ch(50,{bonus=50,mood=10},{'ĞœVHèÍ@BLGÌFiuD EJ.'},{mood=12},{'öÌBÿÁ X*QABpÃT&ûüCı.'})},
{{'ØWÊBëBUõ'},ab(6,{cash=25,stress=8},{health=-5,stress=12},{'ÀiBğ×HöZÜ]ëÁ YMO.'},{'øõ Ù]WMBïCXYùÊP=HöÏwFyNs.'})}}},
q_defend={t={'ÀXpÿSÇ^ëMß'},x={'Ğ—AÌrEpsO~LpÿSÇ^V&ûöÈÿ-ÄÑÄıH÷~ïCXS.'},o={
{{'óÆìğN'},ab(0,{skl=4,raise=3},{stress=8,skl=2},{'Ğ—AğNyRNÌ JeUCBL@ LXAÉEŞBV.'},{'÷éğNCLÈsM BLÈPHøEhR.'})},
{{'÷ÍÊFÄhJîM'},{bonus=20,stress=12},{'öJÏHúÚëîMRR CLÑ„P.'}}}},})for G,d in ipairs({'q_circus','q_petard','q_twin','q_flat','q_bees','q_piano','q_chess','q_ring','q_vote','q_ladder','q_film','q_swap','q_frost','q_heat','q_goat','q_ghost','q_match','q_debtor','q_lamp','q_lost'})do bo.STREET[#bo.STREET+1]=d end
local bd=bo.TRADE
bd[16],bd[23],bd[24],bd[25],bd[26]={'q_stamp'},{'q_paint'},{'q_guard','q_parade'},{'q_string'},{'q_find'}bd[14]={'d_case','q_defend'}function bo.fits(d)local _,ao=ag.defs[d],b.heat(b.hero)return not(_.cold and ao>-1 or _.hot and ao<22 or _.when and b.year<_.when or d=='q_parade'and not(b.Army and b.Army.inArmy()))
end
local aM=b.Runs.EV
local function M(au,q)if aM[au]then aM[au][#aM[au]+1]=q end end
for G,au in ipairs({'lorry','bus','call'})do
M(au,{{'öğsBjÇCJHúBWõFZdYFCWMBJ.'},{{'Ğ–ÊqO'},{t=20,m=3,z=-6},{'Ğ£D@Bä] äOTFYeUEÙ]ñ'}},{{'úÑŠÊELõ'},{t=4,l=-6,z=4},{'À[CTMİIjÕHĞ§Fo]iÌÏ.'}}})
M(au,{{'øAğÁDCÅÏGÿuÙùVHşOCDKBfS.'},{{'À'},{t=12,m=10},{'úÚLOíBÆD@Rqğ×.'}},{{'ÀGÊL å'},{t=1,z=2},{'ödLMByÙ.'}}})
M(au,{{'øAÈháYF-L +Á ZäKUHøBá.'},{{'úçUSíBLÒ'},{t=18,m=10},{'ú[@Bõ *ÎŞHøBTMB.'}},{{'ÀİMìBQ'},{m=-4},{'øBfV@BÉHödhMFÄUBÙuõ.'}}})
M(au,{{'Ğ“BKNÛ jrDGôHÀİsO^çU@íBfiK*o UN.'},{{'ÀGDì'},{t=8,m=4},{'ÀGÏHÀİsO^æÌ.'}},{{'ÀiQíuJõ'},{t=2,l=-4},{'èÃIãÙHĞ“IhD@ BJ.'}}})
end
local a9=b.Way.EV
local function a6(au,q)a9[au][#a9[au]+1]=q end
a6('foot',{{'ÀİsBL~DKòHÀGDEòIyJFÛ Õá.'},{{'ö'},{m=10,st=-8},{'÷ Z^DjdÙWCCLFÔYDGOCzñ'}},{{'À'},{m=6,t=5},{'øÄhfÜHöÏwDIOàEhDS.'}}})
a6('foot',{{'üİBÈsõKL NÁ^BáKo]W.'},{{'÷ÉIqO'},{t=40,s=35,m=8},{'üoFMFÅù BUwDBABX.'}},{{'óÒIWS'},{t=90,e=-14,c=4,m=5},{'ÀGBAÓHØQ@BBY@BZìW.'}}})
a6('foot',{{'ĞœMBDGKpzrBÅõKQrAÆX&XrÙÌ.'},{{'èTÊÙÌ'},{m=10,st=-10},{'Ğ›àCDMEoHĞ¢*ÁKhMCz.'}},{{'À '},{t=10,h=-1},{'ĞœÜCUFQEÙ*Bo.'}}})
a6('foot',{{'øAD[CÈÑŠO&ûúDjUFMCNÎUı.'},{{'óBDjU'},{t=20,m=5},{'Ğ‘ENÎU&+ÕFJAB-ÄÙùõÿC=ù.'}},{{'şÃÊûeı'},{m=8},{'÷sõÿ^OuçU@íBLJ@ .'}}})
a6('wheels',{{'øAÒDRDV@ÃICPàHøBX*hDÖqJHĞ£ O ïCÈÿ^WDÁ.'},{{'À'},{t=15,m=8},{'Ğ‘G@BÒVHú*MAyÅåFBÈALÛBÕçQ.'}},{{'Ğ˜ÊG'},{t=35,k=-1},{'Ğ‘G HĞ Õ]qÙÏW^ûGAVı.'}}})
a6('wheels',{{'şNeT~áêE*jHöqz@BJæ.'},{{'üìàEL+U'},{c=-3,s=30,m=10,t=25},{'÷rJUuLÎ@B*NMHĞ¢ğIÑÄJOñ'}},{{'ĞœseÔÊYw'},{t=15},{'øA×ÛCyå=CYÃIwCV^BVHöNÌÏ.'}}})
a6('wheels',{{'Ğ£ jBDKHÀGDEFÁËFB +Á V.'},{{'Ğ—'},{s=25,m=8,t=8},{'ÀG BpÃêûXÚåuqP=TıHödLD@BÉU.'}},{{'ÀXGìG'},{m=10,t=5},{'üZ-Äîsõÿ^LÉ ãà.'}}})
y.reg('chance',{})
end
do
local b=y.V
local N,O,B,S,T=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp
local c,ag=b.L,b.Scene
local x,aD,u=b.World,b.Hero,ag.dice
local function ai()return b.elapsed or 0 end
local ae={last={}}b.Care=ae
local bc={{'Ğ—'},{'Ğ‘'},{'÷'},{'ø'}}
local function A(t)return c(t[1],t[2])end
local function b1(g,d)return S(d==1 and g.health or d==2 and g.energy or d==3 and g.satiety or g.stress or 0)end
local function ak(g,d)local t=b1(g,d);if d==4 then return t>=70 end;return t<=({35,18,25})[d]end
local function L(a2,dF,bs,bi,cE)
return{a2,function()local g=b.person
if g.cash<bs then b.err=c('ø ')..b.dollars(bs)..'.';return end
if not b.Week.spend(dF)then return end
y.tx(function()g.cash=g.cash-bs
g.stress=T((g.stress or 0)-(bi.n or 0),0,100);g.satiety=T(g.satiety+(bi.s or 0),0,100)
g.energy=T(g.energy+(bi.e or 0),0,100);g.mood=T((g.mood or 60)+(bi.m or 0),0,100)if bi.h then aD.heal(g,bi.h)end
if cE then cE(g)end
b.err=b.err or c('÷MEàñ')end)end}end
local function aO(a2,h,dT)return{a2,function()b.open(h,dT or 1)end}end
local function cl(a2)return{a2,function()y.tx(function()b.Week.restDay()end)end}end
local function cW(d)local g,p=b.person,x.S(b.hero)local v=p and x.Cities()[p];if v and v.ghost then p,v=nil,nil end
local ac={}local function M(f)if f and#ac<7 then ac[#ac+1]=f end end
local c_=b.Week.tempo=='hard'and{c('÷ìô Jf'),function()y.tx(function()b.Week.tempo='normal';b.weekTempo='normal'end);b.err=c('Ğ¢ğIJfVCyÈU]ôñ')end}local by=b.Jobs.current
if d==4 then
M(c_)if v then
M(L(c('Àut1  tNd-10'),60,0,{n=10,m=6,s=-2}))M(L(c('Ğ‘ t1  30 F$4 tNd-18'),90,4,{n=18,m=10,s=12}))M(L(c('Ğ‘ Â· 2 , $3 Â·  -15,  +5'),120,3,{n=15,m=8,e=5,s=-6}))
if v.class>=2 then M(L(c('Ğ ÉJÚt1  30 F$9 tNd-14'),90,9,{n=14,m=14,s=65}))end
M(aO(c('ü õ&ÎsAtNd-3'),'place',3))else M(L(c('ÀİVIr~t1  tNd-7'),60,0,{n=7,m=4}))end
M(cl(c('şeIfAtNd-12')))elseif d==3 then
if(g.rations or 0)>0 then M({c('÷ÑŠÉIÁutÉI')..g.rations,function()b.UI.eatRation()end})end
if v then
M(L(c('÷ Â· 45 , $2 Â·  +42'),45,2,{s=42,m=5}))
if v.class>=2 then M(L(c('Ğ  Â· 1  30 , $9 Â·  +65'),90,9,{s=65,m=14,n=14}))end
M(L(c('ø   Â· 2  Â·  +25'),120,0,{s=25,n=-3},function()if ae.guest and ai()-ae.guest<6 then b.person.satiety=B(0,b.person.satiety-25);b.err=c('öqïCW@B*ÑZ^+ÍHşMBIBLfPB*ä.')else b.err=c('øW@HĞ˜ JTMBECwB[ÛO.')end;ae.guest=ai()end))
M(aO(c('üìséj'),'shop'))end
M(aO(c('Ğ•DI[CT^e&ËÚs'),'week_plan'))elseif d==2 then
M(c_)if g.napDay~=ai()then M({c('À Â· 2  Â·  +')..(y.cfg.napEnergy or 12),function()if not b.Week.spend(120)then return end;y.tx(function()g.napDay=ai();g.energy=T(g.energy+(y.cfg.napEnergy or 12),0,100)end);b.err=c('şAäATuCÌ.')end})end
if v and ae.cup~=ai()then M(L(c('ü Ñ„ Â· 15 , $1 Â·  +8,  +4'),15,1,{e=8,n=-4},function()ae.cup=ai()end))end
M({c('Ğ›IÊEä'),function()b.Week.advanceTurn(1)end})
M(cl(c('şeIfAÛ e')))if p and g.housing~='own'then M(aO(c('Ğ–@Á L&Ú'),'housing'))end
else
if(g.meds or 0)>0 and(g.illness or 0)>0 then M({c('ÀiŞITDEtÉI')..g.meds,function()b.UI.takeMeds()end})end
M(aO(c('Ğ§Ä[KBTuS'),'body'))if v then M(aO(c('ü '),'clinic'))end
if v and ae.walk~=ai()then M(L(c('À   Â· 1  Â·  +2'),60,0,{h=2,n=4},function()ae.walk=ai()end))end
M(cl(c('şeIyLDP')))M(aO(c('ÀSQí&ËÚs'),'week_plan'))end
return ac
end
local function aR(g,d)local G,dQ,cI=b.Week.shelterInfo(g)if d==4 then
local l=(g.housing=='own'or g.housing=='relatives')and 8 or g.housing=='rent'and 5 or 2
return c('Ğ§][F]ïHÀİC70 ÅÎEJDÁKwCse+CBàCp[VHøIAOáÖ')..l..c('FYzõKÁ^ôF[FãdBi.')..(g.traits and g.traits.shell and c(' ü~ÈÖ2ée.')or'')
elseif d==3 then return c('÷ZDIJSíT^eHĞœeC35&ÚïCBjCXSHø[IÑÄ[X.')elseif d==2 then return c('Ğ‘XGDIwJÿÖH÷äRdUVCÙ&')..b.lower(tostring(dQ))..(type(cI)=='number'and', +'..cI or'')..c('H÷*fOáÖK32 E56.')end
return c('Ğ—jCJK[ÛOF[XFJdBUB*ÏùHèDÁKÔseU&FsFJ.')end
local function bU()local g=b.person
local d=T(b.filter or 4,1,4)b.header(c('üu~ëÉByLÕ'),A(bc[d])..': '..b1(g,d)..c('  100'))b.tabs({A(bc[1]),A(bc[2]),A(bc[3]),A(bc[4])})b.box(8,206,464,18);b.ink(10,208,N(460*T(b1(g,d),0,100)/100),14)
local e=b.wrap(aR(g,d),232,444,22,4)+8
b.bold(16,e,c('Ğ§ÄLÒÖä:'),448,19);e=e+27
for G,j in ipairs(cW(d))do if e+48<=700 then b.btn(8,e,464,48,j[1],j[2]);e=e+53 end end
b.bottom(b.go('hero'))end
local function a3()b.screen='care';b.filter=4;bU()end
local function ax(d)return{{'óTÊCLÈ'},function()b.Scene.after=function()b.open('care',d)end;return c('ödÕDMBÏDuB×ÃMFÄLÒV.')end}end
local function bV(d)return function(g)if u(3)>1 then return c('÷EhÆFÔBïChDM.')end
if d==4 then g.mood=T((g.mood or 60)-8,0,100);g.stress=O(100,g.stress+6);return c('öGRdYiMB*MåHöMêÆ[MFİsBV.')end
if d==1 then g.health=B(8,g.health-4);return c('üRNrDMEïHúORsÁKpÃ.')end
g.health=B(8,g.health-3);return c('ö Ëp LôPEE*ÉOùHÀİÍFfD@.')end end
ag.add({care_4={t={'øNd*sP'},x={'Ğ§OuDÌFBdLÜÌÏHĞ›êOKEçTÚáHÀãAZ-ÄÍQFLêhÍMİIÒ.'},o={
{{'ö Fuõ]t$4'},{cash=-4,stress=-20,mood=10,satiety=8},{'Ğ¢V^ZD  AÌHĞ•EiM.'}},{{'Ğ‘~BOut$3'},{cash=-3,stress=-18,energy=4},{'öRBJÇFÁæ^BOWrOàEh[Ç.'}},
{{'ĞœÌIzW'},bV(4)},ax(4)}},care_3={t={'Ğ–wKYLYÖE'},x={'ödLMB~*ZFÄSVCeõéï]+HöîH÷RJOô.'},o={
{{'÷Z=~t$2'},{cash=-2,satiety=45,mood=5},{'Ğ©FTFWLHĞ–IòÌËI*É.'}},{{'ØBuYW]û*Ìåı'},{satiety=26,stress=3},{'ĞœÌêpABÙPæ.'}},
{{'Ğ—QÌIÅe'},bV(3)},ax(3)}},care_2={t={'÷@ hDMİ'},x={'ödPBpÊÌGuBLÏFÄÆEoùÊÌHĞ¨ÌGuhpp.'},o={
{{'úÆSíB×Qß'},{energy=34,stress=-6,trust=-2},{'÷MBÙFÄİsBDMBÆòS.'}},{{'üÑ„FÿÁ WÑ„Ct$1'},{cash=-1,energy=14,stress=8},{'Ğ BGQFQEDG.'}},
{{'Ğ¢'},bV(2)},ax(2)}},care_1={t={'Ğ—jCÓÁ'},x={'øAZG^DeCdçU@ÃILõ=QßRÕHöA*ÉOùCV.'},o={
{{'şZ *Õ]t$8'},{cash=-8,health=12},{'şZ LîMFÕÌ BÆÃM ZFÄdBÙuM.'}},{{'şAéLDPBqU'},{health=7,energy=12,mood=-3,trust=-2},{'Ğ‘Úë+îAİsTHúÚKBKXUÉo.'}},
{{'÷ Á'},bV(1)},ax(1)}},})local function dt(g,bj)if not g.alive or b.noEvents or b.Army and b.Army.f or not x.S(b.hero)or b.EduLaw.prisonDays>0 or ag.q[1]or b.Way and b.Way.cur then return end
local v=x.city(b.hero);if not v or v.ghost then return end
for G,d in ipairs({1,4,3,2})do
if ak(g,d)and ai()-(ae.last[d]or-99)>=12 and ai()-(ae.any or-99)>=4 then
ae.last[d],ae.any=ai(),ai();ag.push('care_'..d,{})if bj and not bj.stopReason then bj.stopReason=A(bc[d])..': '..b1(g,d)..'.'end
return
end
end
end
ae.remedies=cW
y.reg('care',{reset=function()ae.last,ae.any,ae.guest,ae.cup,ae.walk={},nil,nil,nil,nil end,day_step=dt,extra=function()return{l=ae.last,a=ae.any,g=ae.guest}end,setExtra=function(f)ae.last,ae.any,ae.guest=f.l or{},f.a,f.g end,screens={care=bU,nerves=a3}})
end
do
local b=y.V
local N,O,B,S,T=y.math.fl,y.math.min,y.math.max,y.math.round,y.math.clamp
local c=b.L
local x,da,de,ag,Q,bQ,X,bK=b.World,b.Civic,b.Know,b.Scene,b.Politics,b.Town,b.Mayor,b.EduLaw
local function A(t)return c(t[1],t[2])end
local function ai()return b.elapsed or 0 end
local function u(l)return ag.dice(l)end
local k={}b.Purse=k
local F
local function b6()return{g={},t=0}end
F=b6()k.short=b.money
local b4={care={{{'ö'},0.42,2.2},{{'ĞœsÁDÜFOÙÜ'},0.30,0.9},{{'Ğ›TDAB'},0.16},{{'Ğ ÒFZOFs'},0.12}},
edu={{{'Ğ£'},0.62,1.3},{{'÷ZGFãT'},0.12,0.6},{{'üOFZOFÅÒ'},0.26}},safe={{{'Àù'},0.48,1.1},{{'À'},0.26,1},{{'ĞœÇFÑ„ãáFJù'},0.26}},
clean={{{'÷ÎiFeN'},0.28,1.1},{{'şwOæFãÿæ'},0.34,0.65},{{'Ğ¢zFYİFz=æ'},0.38}},road={{{'şjÇCJ'},0.46,0.9},{{'Ğ©eFÑ„MFQæ'},0.54}},
social={{{'À[äõKLÈ'},0.72,0.25},{{'÷ÍæFwSQP'},0.16,0.8},{{'Ğ•AB[IëõÙ'},0.12}},}k.STAFF=b4
local function bZ(U)for G,az in ipairs(X.LINES)do if az[1]==U then return az end end end
function k.staff(p,U,d)local q,bt=b4[U][d],X.cost(p,bZ(U))local av=bt*q[2]if not q[3]then return nil,nil,S(av)end
local b0=B(1,S(Q.flow(p).wage*q[3]))return av>0 and B(1,S(av/b0))or 0,b0,S(av)end
function k.doctors(p)
local v=x.Cities()[p]if(v.d and v.d.doctors or 0)<=0 then return 0 end
return(k.staff(p,'care',1))end
k.sum=0
local function ck(e,bA)k.sum=T(k.sum,0,B(0,bA))b.box(8,e,464,56);b.bold(16,e+12,b.dollars(k.sum),448,30,true)local function U(a,j,D,a2,b8)b.btn(8+a*93,e+62+j*54,D,50,a2,b8)end
local function M(m)return function()k.sum=O(bA,k.sum*(m=='00'and 100 or 10)+(tonumber(m)or 0))end end
for j=0,2 do for a=0,2 do local m=tostring(j*3+a+1);U(a,j,89,m,M(m))end end
U(0,3,89,'0',M('0'));U(1,3,89,'00',M('00'));U(2,3,89,c('÷'),function()k.sum=N(k.sum/10)end)
U(3,0,182,c('öÁ'),function()k.sum=bA end)U(3,1,182,c('À'),function()k.sum=N(bA/2)end)U(3,2,182,c('şÎÙ~äD'),function()k.sum=N(bA/10)end)U(3,3,182,c('÷'),function()k.sum=0 end)
return e+62+4*54+4
end
function k.noise(ar,l)return T(6+S(120*(l/B(1,ar))^0.7),7,100)end
function k.steal(p,l)local g=b.person
local G,ar=Q.ensureCityGov(p)l=N(l)if Q.mayorCid~=p or l<1 then return false,c('ø .')end
if l>ar then return false,c('ö ThD[EV.')end
return y.tx(function()local aF=l/B(1,ar)Q.treasury[p]=ar-l;g.cash=g.cash+l
X.took=X.took+l;X.susp=O(100,X.susp+k.noise(ar,l))
g.stress=O(100,(g.stress or 0)+4+N(aF*14))if aF>=0.3 then Q.changeApproval(p,-N(aF*20))end
b.err=aF>=0.8 and c('ö Ñ„CDMIÅTHĞ‘MN fiK*+Á B[SHşEÅBSÇCO.')
or aF>=0.3 and c('Ğ§ôXÚPCpÜßHĞ£SP]pNKpQFBBÈ ÑZ]ÆŞ.')or aF>=0.05 and c('ÀGPBTuûÅÒKÑ„ÙYıHĞ¤Ù*yjCV.')
or c('øÄhpV@HüVß.')b.log(c('ü'),c('ö : ')..b.dollars(l)..'.')return true
end)end
function k.term(p,aC)return b.Code.term(p,aC)end
function k.owed()return F.back and F.back[2]or 0 end
function k.clear()F.back=nil end
function k.owe(p,l)if l>0 then F.back={p,l}end end
function k.seize()local w,g=F.back,b.person
if not w then return 0 end
F.back=nil
local l=O(B(0,g.cash),w[2])if l<1 then return 0 end
g.cash=g.cash-l
if x.Cities()[w[1]]then local G,dU=Q.ensureCityGov(w[1]);Q.treasury[w[1]]=dU+l end
b.log(c('÷'),c('Ğ£JeUCòÌByTÌ&')..b.dollars(l)..'.')return l
end
local b5={{{'øU^LÛFï^L'},66,{'ÀLK*~P=êqHĞ£dëÁífJDS.'}},
{{'Ğ›XêWJD='},84,{'øÁUFÔwKÉõ äDIàFÄBo.'}},{{'úÑ„ùMÇRS'},78,{'Ğ‘ÎQÔBqãÉGHĞ•îBoqÿÁ ByÁ]hLÕÅoõ.'}},
}k.WAY=b5
function k.fare(d,p)if d==1 then return(Q.flow(p).wage)*6 elseif d==2 then return B(50,N(b.person.cash/6))end
return 0
end
function k.chance(d)return T(S((b.Odds.sneak(b5[d][2]))-X.susp*(d==3 and 0.75 or d==1 and 0.35 or 0.2)),5,95)
end
function k.havens(p)local ca,f,e=x.Cities()[p].country,x.xy(x.cityHex(p))local am={}for d,v in ipairs(x.Cities())do
if v.country~=ca and not v.ghost then
local o,w=x.xy(x.cityHex(d));local _=(o-f)^2+(w-e)^2
local m=am[v.country]if not m or _<m[2]then am[v.country]={d,_}end
end
end
local ac={}for G,m in pairs(am)do ac[#ac+1]=m end
table.sort(ac,function(o,w)return o[2]<w[2]or o[2]==w[2]and o[1]<w[1]end)for d=1,#ac do ac[d]=ac[d][1]end
while#ac>3 do ac[#ac]=nil end
return ac
end
local function dJ(aK)if b.Runs then b.Runs.cur=nil end;if b.Trip then b.Trip.cur=nil end
b.hero=x.cityHex(aK);b.sel,b.center=b.hero,b.hero
b.Items.onHexEnter(b.hero);b.Transit.syncHere();x.updateRoutes()de.onArrive(aK);if b.Store.swapActiveTown then b.Store.swapActiveTown(aK)end
end
function k.flee(p,d,aK)local g=b.person
if Q.mayorCid~=p or x.S(b.hero)~=p then return false,c('Ğ‘ÊYE wàEjÓ.')end
if not x.Cities()[aK or 0]then return false,c('Ğ‘Ê+åÓ&z DJÚV.')end
local bh,dL,aC=k.fare(d,p),k.chance(d),X.took
if g.cash<bh then return false,c('ø ')..b.dollars(bh)..'.'end
if not b.Week.spend(240)then return false,b.err end
return y.tx(function()g.cash=g.cash-bh;g.stress=O(100,(g.stress or 0)+15)local cC=aC>0 and c('üUJDw')or c('Ğ‘àDEqLç')local bW,bT=120+N(O(aC,4000000)/4),aC>0 and k.term(p,aC)or 14
local ca=x.Cities()[p].country
if b.Odds.hit(dL)then
k.owe(p,aC)dJ(aK)local aI=bK.openCase(p,cC,bW,bT,7);if b.Code.grand(p,aC)then aI.grand=1 end
X.fall(c('ĞœÑ M BhòÌßHøAD[CDMÃIõBB+ÕS^ä.'))
Q.addFame(p,-60)if aC>0 then F.hunt={ca,aC,ai()+25+u(40)}end
if b.Past then b.Past.add(c('ÀÈà AJOùrqTU&')..x.title(x.Cities()[aK])..', '..b.dollars(aC)..'.',true)end
b.err=c('Ğ“JOùALpH')..x.title(x.Cities()[aK])..c('&U×^jFçÜ^ôXHşÒ^ğIPFÙ].')
b.log(c('À'),b.err)b.screen='place'else
k.owe(p,aC);k.seize()local aI=bK.openCase(p,cC,bW,bT,3);if b.Code.grand(p,aC)then aI.grand=1 end
X.fall(c('ĞœÑABqJOùRÉCqôXU.'))
Q.addFame(p,-40)b.err=d==1 and c('óJOOuLfP *LF*oqBÆ@FCHşeBpJÏFNÛ B~.')
or d==2 and c('Ğ›XêPA*PIL ÆZGHşeBpJÏFNÛ B~.')or c('úÉ JFLêôXÚfÜMHşeBpJÏFNÛ B~.')
b.log(c('À'),b.err)b.screen='place'end
return true
end)end
ag.add({p_hunt={t={'Ğ§P=éG]Ëÿ'},x={'úÚSíYÆyBËÁK*D[RrÑ„ZJÑ„õHûĞ“j ÆKòÌI{m}HĞ¯ Æreı.'},
o={{{'úåSíZ^äDõ'},function(g,o)local l=O(B(0,g.cash),N((tonumber(o.s)or 0)/5));g.cash=g.cash-l;if l>=N((tonumber(o.s)or 0)/10)then F.hunt=nil end
if F.hunt then F.hunt[3]=ai()+30 end
return b.dollars(l)..(F.hunt and c('HúÚğÎSM BLÒÿ@ß&ûĞ¯ ÿÁ pı.')or c('HĞ¤ZJÑ„õ ÚLMHúÜBpJ qÈ.'))end},
{{'Ğ£BNÛ åõ'},function(g)g.energy=B(0,g.energy-15)if b.Odds.hit((b.Odds.sneak(62)))then if F.hunt then F.hunt[3]=ai()+60+u(60)end;return c('À= LTM ÁÇ^X BLÆ@ ÅùKHĞ§NÛ rÎùRqYKUo.')end
local l=k.seize();F.hunt=nil;g.stress=O(100,(g.stress or 0)+25)return c('Ğ£ ÁUEXAMRZGHØJBÁFÄYÏ&')..b.dollars(l)..'.'end},{{'öNÌIÁFÄDMİ'},function(g)
local l=k.seize();F.hunt=nil;bK.legalCase=nil;g.stress=B(0,(g.stress or 0)-20)return c('öRNÌB')..b.dollars(l)..c('HşPEpÜÏH÷ÊDMEàFìjñ')end}}},
})local dc={0.8,1,1.3,1.7,2,2.5}local function c4(p,l)return 7*math.log(1+l/(2*Q.flow(p).wage))/(dc[x.Cities()[p].class or 1]or 1)end
local bq={{50,{'~*ÙÏ'}},{500,{'LÁÇ^JÓO'}},{5000,{'ÏùAoàEO'}}}
function k.given(p)return F.g[p]or 0 end
function k.rank(p,l)local j
for G,m in ipairs(bq)do if(l or k.given(p))>=m[1]*Q.flow(p).wage then j=m end end
return j
end
function k.note(p,l)local a5=k.given(p)local ad=B(l>=20 and 1 or 0,S(c4(p,a5+l))-S(c4(p,a5)))
if a5>0 and l<20 then ad=0 end
local dO=k.rank(p,a5)F.g[p]=a5+l
Q.addFame(p,ad)if Q.mayorCid==p then Q.changeApproval(p,O(15,S(ad/2)))end
local j=k.rank(p)if j and j~=dO then
b.log(c('Ğ‘ËXUD'),x.title(x.Cities()[p])..': '..A(j[2])..'.')
if b.Past then b.Past.add(c('Ğœù, ')..x.title(x.Cities()[p])..': '..A(j[2])..'.')end
return ad,j
end
return ad
end
local b2={{'town',{'ü'},{'Ğ“j ÅKF*ÄLJSHĞ­ÄÔEj.'}},
{'care',{'Ğ‘ù'},{'Ğ›TDoFJFWæHĞœsù*yjCç+KFLêQK+.'}},{'edu',{'Ğ¨'},{'üOFFSPHĞ¨WdKfÜFLêQK+.'}},
{'clean',{'À'},{'şNFwOæFçRXHĞ“j ç+KÿFLêQK+.'}},{'poor',{'Ğ‘'},{'÷Y~å~B[I*HĞ‘ËXKhFÔLKñ'}},
}k.GIFT=b2
function k.weeks(p,U,l)local az=bZ(U);if not az then return 0 end
local a=B(1,Q.base(p)*0.92*az[3]*0.1)return O(104,N(l/a))end
function k.give(p,a7,l)local g=b.person
l=N(l)if l<1 then return false,c('ø .')end
if l>g.cash then return false,c('øCQÖ+.')end
local G,ar=Q.ensureCityGov(p)return y.tx(function()g.cash=g.cash-l
local h
if a7=='town'then
Q.treasury[p]=ar+l
if Q.mayorCid==p and X.took>0 then
local w=O(l,X.took);X.susp=B(0,X.susp-S(40*w/X.took));X.took=X.took-w
h=c('şeBòÌÃIyÑ„HĞ‘MNRÕÌ BLÁ ìä.')else h=c('ö TràE')..b.dollars(l)..'.'end
elseif a7=='poor'then
if b.Power then b.Power.honor=b.Power.honor+O(5,1+N(l/200))end
g.mood=O(100,(g.mood or 60)+O(15,3+N(l/100)));g.stress=B(0,(g.stress or 0)-O(12,2+N(l/100)))local dE=N(l/B(0.2,Q.flow(p).wage/60))h=c('ús= QK*')..b.num(dE)..c('HúNsIÏoF D.')
else
local D=k.weeks(p,a7,l)if D>=1 then
local o=Q.acts[p]or{};Q.acts[p]=o
local V=o[a7]o[a7]={B(V and V[1]or 0,D>=26 and 2 or 1),O(104,(V and V[1]>0 and V[2]or 0)+D)}da.refresh();bQ.touch()h=c('Ğ¥QKY[F+Í&')..o[a7][2]..'.'
else h=({care=c('ü@BdBJOHĞ“JOuLÃMBo]+.'),edu=c('ü@BÈHøAÁ]ïCÿFfåA×.'),clean=c('Àİ@BÏHÀNo~ÈêïCXÈ@.')})[a7]end
end
local ad,j=k.note(p,l)b.err=h..(ad>0 and c(' Ğ˜ +')..ad..'.'or'')..(j and c(' Ğ¢ğI×&')..A(j[2])..'.'or'')b.log(c('Ğœù'),x.title(x.Cities()[p])..': '..b.dollars(l)..'. '..h)k.sum=0
return true
end)end
function k.go(dG,o)k.mode,k.arg,k.sum,k.way,k.to,k.from=dG,o,0,1,1,b.screen
k.back={b.screen,b.filter}b.err=nil;b.filter,b.page=1,1;b.screen='purse'end
local function cd()local w=k.back or{'politics'};b.screen=w[1];b.filter=w[2]end
local function ab(b8)return function()local bl,au=b8();if not bl then b.err=au or c('÷ .')end end end
local function bm(e,o,w,a)b.text(16,e,o,292,18);if w then b.bold(312,e,w,152,19,true)end;if a then b.text(16,e+24,a,448,16)end end
local function cV(l)local h=string.format('%.1f',l):gsub('%.0$','');return c((h:gsub('%.',',')),h)..'%'end
local aX={}function aX.flow(p,v)
local n=Q.flow(p)local c1,ar=Q.ensureCityGov(p)local cX,dS,cU=Q.cityBudgetNumbers(p)local ap=bQ.revenue(p)local b9=cX-B(0,ap)local br=n.people+n.firms+n.land
b.header(c('şeBjÓ'),x.title(v)..c(' tT*')..k.short(ar))
local e=78
b.bold(16,e,c('ÀiXKA+Íõ ')..k.short(cX),448,21);e=e+32
bm(e,c('÷ , ')..cV(c1*0.6),k.short(b9*n.people/br),b.num(n.work)..c(' PHLäõKys+]')..b.dollars(n.wage));e=e+50
bm(e,c('÷ sëŞF')..cV(c1*0.25),k.short(b9*n.firms/br),c('sëŞ^')..b.num(v.firms or 0)..c('FÆÓõK*')..k.short(n.sales));e=e+50
bm(e,c('÷ ôBBÕ='),k.short(b9*n.land/br));e=e+28
if ap>0 then bm(e,c('óDGBjÓ'),k.short(ap));e=e+28 end
b.line(16,e+2,464,e+2);e=e+12
b.bold(16,e,c('Ğ£XKA+Íõ ')..k.short(dS),448,21);e=e+32
for G,az in ipairs(X.LINES)do
b.card(8,e-4,464,38,function()k.mode,k.arg,k.up='line',az[1],'flow'end)
b.text(18,e+4,A(az[2]),270,18);b.bold(300,e+4,k.short(X.cost(p,az)),130,19,true);b.bold(448,e+2,'â€º',20,22)e=e+42
end
if ap<0 then bm(e,c('óDGBjÓ'),k.short(-ap));e=e+28 end
if X.debt>0 and Q.mayorCid==p then bm(e,c('Ğ—Á'),k.short(X.debtWk or 0));e=e+28 end
b.bold(16,e+4,c('Ğ˜Z +ÍB')..(cU>=0 and'+'or'')..k.short(cU),448,20)end
function aX.line(p,v)local az=bZ(k.arg)or X.LINES[1]local U=az[1]b.header(A(az[2]),x.title(v)..c(' Â·  ')..X.level(p,U)..'%')
b.bold(16,80,c('ö õ ')..b.dollars(X.cost(p,az)),448,24)local e=124
if X.cost(p,az)==0 then e=b.wrap(c('÷äqj AÑÄhQS&Ùæ ÅO^+K@BeBçUe.'),e,444,24)
else for d,q in ipairs(b4[U])do
local l,b0,av=k.staff(p,U,d)b.card(8,e,464,74)b.bold(18,e+9,A(q[1]),300,20);b.bold(322,e+9,k.short(av),140,20,true)b.text(18,e+42,l and(b.num(l)..c(' PHtE')..b.dollars(b0)..c('é+Íõ'))or c('ÿFAhõ'),440,18)
e=e+82
end end
b.wrap(c('÷s~pQAyjC')..b.dollars(Q.flow(p).wage)..c('é+ÍõHĞ£ÅVCeFBõ^ç+Keñ'),e+8,444,24)end
function aX.steal(p,v)
local G,ar=Q.ensureCityGov(p)ar=B(0,ar)b.header(c('öŞI TÇ'),c('yTh')..b.dollars(ar))local e=b.wrap(X.took>0 and c('ödïCB')..b.dollars(X.took)..'. '..c('÷ ÿÁ?')or c('÷WW? Ğ§][C[~TÇF]DÅCÁ QŞß.'),80,444,25,3)+8
e=ck(e,ar)local l=k.sum
local aF=l/B(1,ar)b.bold(16,e+6,l<1 and' 'or aF>=0.5 and c('ØVKLBJHĞ•DIåAQ?')or aF>=0.15 and c('ØVKWG')or aF>=0.03 and c('ĞœKpVS')or c('ÀfNVßéá'),448,19)
b.btn(8,e+38,464,64,l>0 and c('ö ')..b.dollars(l)or c('ø '),function()if l<1 then b.err=c('ø .');return end
b.confirm(c('ö ')..b.dollars(l)..'?',c('şeBoFLêhëAÅHóZ]FE')..b.Code.threat(p,X.took+l)..c('FAJeUCpN.'),ab(function()local bl,au=k.steal(p,l);if bl then k.sum=0 end;return bl,au end),c('ö'))
end)end
function aX.gift(p,v)local g=b.person
local j=k.rank(p)b.header(c('óN=Êj'),c('  ')..b.dollars(g.cash)..(k.given(p)>0 and c(' tïCMB')..k.short(k.given(p))or''))
if j then b.text(16,112,c('Ğ“j LO&')..A(j[2]),448,19)else b.text(16,112,c('Ğ¥fIDFfIÎŞIß&rYoVC×.'),448,19)end
local cS={}for d,R in ipairs(b2)do cS[d]=A(R[2])end
b.tabs(cS)local R=b2[b.filter]local e=b.wrap(A(R[3]),210,444,24,2)+8
e=ck(e,B(0,g.cash))local D=k.weeks(p,R[1],k.sum)if bZ(R[1])and k.sum>0 then b.text(16,e+2,D>=1 and c('Ğ¥QK*+Í&')..D or c('øAÙW^j ÑÄPFÔET.'),448,18)end
b.btn(8,e+30,464,62,k.sum>0 and c('óN=Ê')..b.dollars(k.sum)or c('ø '),ab(function()return k.give(p,R[1],k.sum)end))end
function aX.great(p,v)local D,g=k.arg,b.person
if not D or D.e then cd();return end
b.header(b.Great.name(D),c('  ')..b.dollars(g.cash))local e=b.wrap(c('öíDGêDK')..b.dollars(b.Great.total(D.c,D.k))..c('HöBeBWKÁFA~pKyOrÓSP.'),80,444,25,3)+8
e=ck(e,B(0,g.cash))b.btn(8,e+20,464,64,k.sum>0 and c('ş ')..b.dollars(k.sum)or c('ø '),function()if k.sum<1 then b.err=c('ø .')elseif b.Great.give(D,k.sum)then cd()end
end)end
function aX.flee(p,v)
local g=b.person
b.header(c('Ğ‘ÊAJOù'),c('  ')..b.dollars(g.cash)..c(' Â·   ')..k.short(X.took))local e=78
local at=k.havens(p)if#at==0 then b.wrap(c('şz DJéÑZ]ChDMİHĞ‘Ê+åÓ.'),e,444,26);return end
k.to=T(k.to or 1,1,#at)b.bold(16,e,c('ü'),448,20);e=e+30
for d,a in ipairs(at)do
b.card(8,e,464,54,function()k.to=d end)if k.to==d then b.ink(8,e,8,54)end
b.bold(26,e+5,x.title(x.Cities()[a]),430,19);b.text(26,e+29,x.title(x.Countries()[x.Cities()[a].country]),430,16)
e=e+60
end
b.bold(16,e+4,c('ü'),448,20);e=e+34
for d,m in ipairs(b5)do
b.card(8,e,464,92,function()k.way=d end)if k.way==d then b.ink(8,e,8,92)end
local bh=k.fare(d,p)b.bold(26,e+6,A(m[1]),430,19)b.wrapAt(A(m[3]),26,e+29,430,19,2)b.text(26,e+69,c(' ')..k.chance(d)..'% Â· '..(bh>0 and b.dollars(bh)or c('')),430,16)
e=e+98
end
b.btn(8,e+2,464,56,c('Ğ‘'),function()local aK=at[k.to]b.confirm(c('Ğ‘?'),x.title(x.Cities()[aK])..'. '..c('Ğ£ ')..k.chance(k.way)..c('%HşÒRNÌíÖP&Ù]HĞ•îBLáõFeBpN.'),ab(function()return k.flee(p,k.way,aK)end),c('Ğ‘'))
end)end
local function bU()local p=k.mode=='great'and k.arg and k.arg.c or(k.mode=='flow'or k.mode=='line')and(Q.mayorCid>0 and Q.mayorCid or bQ.cid)or x.S(b.hero)if k.mode=='flow'and k.back and k.back[1]=='town_sum'then p=bQ.cid or p end
local v=p and x.Cities()[p]
if not v or v.ghost or not aX[k.mode or'']or(k.mode=='steal'or k.mode=='flee')and Q.mayorCid~=p then b.screen=b.hero and x.S(b.hero)and'place'or'map';return end
aX[k.mode](p,v)if b.screen~='purse'then return end
b.bottom(function()if k.mode=='line'and k.up then k.mode,k.up=k.up,nil else cd()end end)
end
local function co(g)if F.back and not F.hunt and not bK.legalCase and not b.jailed()then F.back=nil end
local ao=F.hunt
if ao and not b.noEvents and not b.jailed()and ai()>=ao[3]and x.S(b.hero)and x.Cities()[x.S(b.hero)].country~=ao[1]then
if ag.push('p_hunt',{c=x.S(b.hero),m=b.dollars(ao[2]),s=ao[2]})then ao[3]=ai()+45 end
end
end
y.reg('purse',{reset=function()F=b6();k.mode,k.sum,k.up,k.back=nil,0,nil,nil end,week_end=co,extra=function()return F end,setExtra=function(f)F=b6();for d,t in pairs(f)do F[d]=t end;local R={};for d,t in pairs(F.g or{})do R[tonumber(d)or d]=t end;F.g=R end,
screens={purse=bU},})
end
