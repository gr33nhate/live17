return{[1]=function(L,dO,c2,dU,b,i,x,a,ef,D,eI,du,eM,O)
return function()local F=i.get();local C=F.h
if not C then a.screen='street';return end
if not C.b then local e,c=C.k,C.c;i.enter(e,c,1);C=i.get().h end
if a.Rules.gate('burgle')then return end
a.header(b('–ß '),x(dO[C.k][1])..(C.over and''or b(' ¬∑zENVBXU ')..C.left))local ad=eI(C)
if a.dry then return end
local q,V,bQ,dx,bw=c2.layout(C.b)local eG=a.oy;a.oy=0
dU.show(ad)if not ef(C)then for V,r in ipairs(i.near(C,C.at))do
local m,c=du(C,r);local f,d,o=bw+(c-1)*bQ,c2.BASE-m*dx,eM(q[m][c])local l=C.seen[r]and 13 or 15
a.cut(f+4,d+4,bQ-7,20);a.box(f+4,d+4,bQ-7,20);a.text(f+5,d+6,o,bQ-9,l,true)
a.hit(f,d,bQ,dx,function()i.step(r)end,o)end end
a.oy=eG
a.bar(408,C.up==2 and b('–• ¡')or C.up==1 and b('ıeVÃ')or b('–®'),D(100,O(C.noise/C.wake*100)),100)a.bold(16,438,b('ı : ')..a.dollars(C.got),400,20)
if not C.over then a.Rules.mark('burgle',440,438)end
local d=a.wrap((C.say and C.say..' 'or'')..C.note,468,444,22,3)+4
if C.over then
a.wrap(C.case and b('ıf JG–ßL’ A^.')or b('–£HP VC+M˚∆Õ¸G–≠t÷.'),d,444,22)
a.btn(8,610,464,68,b('–£  '),function()L.tx(function()i.get().h=nil end);a.screen='street'end)elseif C.met then
for e,M in ipairs({{'–ë'},{'˜'},{'˝'}})do a.btn(8+(e-1)*156,556,152,72,x(M),function()i.awake(e)end)end
else
local c9=C.seen[C.at]a.btn(8,546,228,60,c9 and b('˙')or b('˙Ó»'),function()i.search()end)a.btn(244,546,228,60,c9 and b('˙')or b('˙Ó»ÓDH'),function()i.search(true)end)
a.btn(8,614,228,60,b('–ó'),i.still)a.btn(244,614,228,60,C.at==C.b.door and b('–£  ')or du(C,C.at)==1 and b('ı’AÂd')or b('ı: '),i.out)
end
end
end,
[2]=function(cZ,c_,a,av,A,G)
return function(c,aQ)local s,C,l=aQ==1 and 5 or 6,aQ==3 and 6 or 5,aQ==1 and 3 or 4
local aq
for aL=1,60 do
if aL%4==0 then a.pause(3)end
local aT,Z,aj={},{},0
for V=1,l do
local b3
for V=1,12 do
local X=A(s*C)if not aT[X]then
local h,bs,aU={X},{[X]=true},4+A(5)while#h<aU do
local n={}for M=1,4 do local f,d=(X-1)%s+cZ[M],G((X-1)/s)+c_[M];local H=1+f+d*s
if f>=0 and f<s and d>=0 and d<C and not aT[H]and not bs[H]then
local a6=0;for u=1,4 do local p,E=f+cZ[u],d+c_[u];if p>=0 and p<s and E>=0 and E<C and bs[1+p+E*s]then a6=a6+1 end end
if a6==1 then n[#n+1]=H end
end end
if#n==0 then break end
X=n[A(#n)];bs[X]=true;h[#h+1]=X
end
local p,E=h[1],h[#h]if#h>=4 and av((p-1)%s-(E-1)%s)+av(G((p-1)/s)-G((E-1)/s))>=2 then b3=h;break end
end
end
if not b3 then break end
for V,r in ipairs(b3)do aT[r]=true end
Z[#Z+1]=b3;aj=aj+#b3-1
end
if#Z==l and(not aq or aj>aq.all)then aq={list=Z,used=aT,all=aj};if aj>=l*4.6 then break end end
end
if not aq then aq={list={{1,2,3,4},{s+1,s+2,s+3,s+4},{2*s+1,2*s+2,2*s+3,2*s+4}},used={},all=9}end
c.w,c.h,c.p,c.l,c.b,c.cut=s,C,{},{},{},0
for e,h in ipairs(aq.list)do c.p[e]={h[1],h[#h]};c.l[e]={}end
for r=1,s*C do if not aq.used[r]and A(5)<=2 and#aq.list==l then c.b[#c.b+1]=r end end
c.m=aq.all+7-aQ;c.look=A(99999);c.sol=aq.list
end
end,
[3]=function(P,b,a,av,ah,G,cH,y,bE)
return function(c,r)local e,dD=bE(c,r)
local X=c.at
local ae=X and c.l[X]if ae and#ae>0 and r~=ae[#ae]and(not e or e==X and dD and ae[1]~=r)and not cH(c,X)then
local p=ae[#ae];local f,d,z,S=(p-1)%c.w,G((p-1)/c.w),(r-1)%c.w,G((r-1)/c.w)if f~=z and d~=S then a.err=b('¿HX ¡M„E:PÍFO ~A.');return end
local l=y(av(z-f),av(S-d));local bR,bS=(z>f and 1 or z<f and-1 or 0),(S>d and 1 or S<d and-1 or 0)for o=1,l do local H=1+f+bR*o+(d+bS*o)*c.w;local n,u=bE(c,H);if n and not(H==r and n==X and u)then a.err=b('–¢j q⁄G¿HXB≈YiSQÃ.');return end end
if l>P.wire.left(c)then a.err=b('¿HXP QC√~ÃG˜OTC“Ù');return end
for o=1,l do ae[#ae+1]=1+f+bR*o+(d+bS*o)*c.w end
if cH(c,X)then
c.at=nil
local aj=true;for g=1,#c.p do aj=aj and cH(c,g)end
if aj then ah(c.cut<=1 and 3 or c.cut<=4 and 2 or 1,b('–©¡Ì«~OZ]pTFœOMA«TÃG–òWVFA—çt[D.'))end
end
return
end
if not e or e==0 then a.err=not X and b('˜+JB+TCohp ~A=NOR.')or b('˜ˆB”XWC&ƒ.');return end
local an=c.l[e]if dD then
if#an==1 and an[1]==r then c.l[e]={};c.at=nil;return end
if#an>1 then c.cut=c.cut+1 end
c.l[e]={r};c.at=e
else for g,H in ipairs(an)do if H==r then if g<#an then for w=#an,g+1,-1 do an[w]=nil end;c.cut=c.cut+1 end;c.at=e;break end end end
if c.cut>=c.m-4 then ah(0,b('˛QËBÂw’ÁG–• q¡^FY.'))end
end
end,
[4]=function(k,aI,aK)
return function(e,f,d)if e==1 then
k.path({f-5,d-2,f-2,d-10,f,d-3,f+2,d-10,f+5,d-2});k.box(f-5,d+8,10,9);k.path({f-5,d+12,f+5,d+12});k.ball(f,d-4,13,2)elseif e==2 then
k.ball(f,d+14,3,1);k.shape({f-15,d+10,f-10,d+2,f-9,d-8,f-3,d-15,f+3,d-15,f+9,d-8,f+10,d+2,f+15,d+10},3)
elseif e==3 then
k.ball(f,d-3,3,1);for g=0,2 do local p=g*2.094+0.4;k.shape(k.oval(f+aI(p)*8,d-3+aK(p)*8,6,5,8),4)end;k.ball(f,d-3,15,2);k.solid(f-9,d+13,18,4)else
k.ball(f-5,d-1,7,4);k.solid(f+6,d-7,8,3);k.ball(f+10,d+4,3,1);k.box(f-16,d-13,32,27)
end
end
end,
[5]=function(a,av,y,D)
return function(e,bl,cX,bm,cY)local bT=cX==cY;local p,E=D(bl,bm),D(cX,cY);local l=y(av(bl-bm),av(cX-cY))if e==1 then if bT then a.ink(p,E-3,l,7)else a.ink(p-3,E,7,l)end
elseif e==2 then if bT then a.ink(p,E-5,l,3);a.ink(p,E+3,l,3)else a.ink(p-5,E,3,l);a.ink(p+3,E,3,l)end
elseif e==3 then for g=0,l-8,14 do if bT then a.ink(p+g,E-4,9,9)else a.ink(p-4,E+g,9,9)end end
else if bT then a.ink(p,E-1,l,3)else a.ink(p-1,E,3,l)end;for g=4,l-4,14 do if bT then a.ink(p+g,E-6,3,13)else a.ink(p-6,E+g,13,3)end end end
end
end,
[6]=function(P,b,k,a,R,el,ah,G,ev,bE,eX)
return function(c,d)local o,bw,b9=ev(c)local aZ=P.wire.left(c)a.text(16,70,b('¿HXBÂQF]')..aZ..b(' ›w’U ')..c.cut,410,19)local function X(r)return bw+((r-1)%c.w+0.5)*o,b9+(G((r-1)/c.w)+0.5)*o end
k.show('wire'..c.look,8,116,471,548,function()for e,h in ipairs(c.p)do for u=1,2 do
local f,w=X(h[u]);local q=o/2-8
if u==1 then el(e,f,w)else k.solid(f-4,w-16,8,5);k.solid(f-4,w+12,8,5);k.shape({f-9,w-11,f+9,w-11,f+9,w+12,f-9,w+12},2)end
k.box(f-q,w-q,q*2,q*2);k.box(f-q-3,w-q-3,q*2+6,q*2+6)
end end
for V,r in ipairs(c.b)do local f,w=X(r);local q=o/2-5
for g=0,2 do k.path({f-q,w-q+12+g*(q*0.6),f+q*0.2,w-q+9+g*(q*0.6),f+q,w-q+13+g*(q*0.6)})end
k.shape({f-q,w-q,f+q,w-q,f+q,w+q,f-q,w+q},4)end
for r=1,c.w*c.h do local f,w=X(r);k.ball(f,w,3,1)end
for u=0,3 do k.ball(u%2==0 and bw-4 or bw+o*c.w+4,u<2 and b9-4 or b9+o*c.h+4,4,2)end
k.box(bw-10,b9-10,o*c.w+20,o*c.h+20);k.box(bw-13,b9-13,o*c.w+26,o*c.h+26)end)a.oy=a.oy or 0;local n=a.oy;a.oy=0
for e,ae in ipairs(c.l)do
for g=2,#ae do local bl,ca=X(ae[g-1]);local bm,cb=X(ae[g]);local q=o/2-5
local V,eo=bE(c,ae[g-1]);local V,ep=bE(c,ae[g]);local bR,bS=(bm>bl and 1 or bm<bl and-1 or 0),(cb>ca and 1 or cb<ca and-1 or 0)if eo then bl,ca=bl+bR*q,ca+bS*q end;if ep then bm,cb=bm-bR*q,cb-bS*q end
eX(e,bl,ca,bm,cb)end
for g,H in ipairs(ae)do local V,u=bE(c,H);if not u then local f,w=X(H);local dl=c.at==e and g==#ae;local q=dl and 11 or 6;a.ink(f-q,w-q,q*2+1,q*2+1);if dl then a.cut(f-6,w-6,13,13)end end end
end
for e,h in ipairs(c.p)do for u=1,2 do local f,w=X(h[u]);local q=o/2-8
a.cut(f+q-19,w-q+1,18,20);a.bold(f+q-20,w-q+1,tostring(e),18,17,true)if c.at==e and#c.l[e]>0 and c.l[e][1]==h[u]then for g=4,6 do a.box(f-q-g,w-q-g,(q+g)*2,(q+g)*2)end end
end end
for r=1,c.w*c.h do local f,w=X(r);a.hit(f-o/2,w-o/2,o,o,R(function()P.wire.tap(c,r)end),'nail '..r)end
a.oy=n
a.wrap(c.at and b('ı=TC”X ')..c.at..b(' uC s CZH.')or b('¯TCohp‹=TC”X u=NORˆ^ s CZH.'),534,444,23,2)
a.btn(8,594,464,58,b('¿»«EDL'),R(function()c.quit=1;ah(0,b('˜ ”¡z«ÔiKLÛDsÀ.'))end))end
end,
[7]=function(P,b,a,aE,ah)
return function(c,e)if c.st~=2 and c.st~=4 then return end
if c.n[e]<1 then a.err=c.st==2 and b('–≠BÏC&«@.')or b('–≠BÏCQƒ·.');return end
local bo=P.wheel.across(c,e)or c.free
c.n[e]=c.n[e]-1;c.msg=nil
if not bo and aE(c,c.last==e and b('–¢BCËBNBKG˛YyEhƒEAKÍƒŸIZ.')or b('˜Ÿ=[SG˛YyEL√~.'))then return end
c.free=nil;c.last=e
local aZ=0;for g=1,5 do aZ=aZ+c.n[g]end
if aZ>0 then return end
if c.st==2 then c.st,c.last,c.msg=3,nil,nil;return end
ah(c.err==0 and 3 or c.err==1 and 2 or 1,c.err==0 and b('˛YyEDJESÌHdG˜·HCŒEÂOzQ.')or b('–ïVG˜ŒË~VFS^wSF&N[Nﬁ.'))
end
end,
[8]=function(k,a,aI,aG,aK,cV)
return function(c)local b1,ag,b4=a.year<1948,c.st==3,c.where==1 and 0.085 or 0
local eg,eh=128,372
local function X(p,f,d)return eg+f*aI(p)-d*aK(p),eh+f*aK(p)+d*aI(p)end
local bz=b4-(ag and 0.075 or 0)
local function t(...)local g,n={...},{};for e=1,#g,2 do n[e],n[e+1]=X(bz,g[e],g[e+1])end;return n end
local function F(aY,...)k.shape(t(...),aY)end
local function cr(f,d,q,aY,E)local p,M=X(bz,f,d);k.ball(p,M,q,aY,E)end
local q=b1 and 37 or 34
local function bI(f,d)return X(b4,f,d)end
if c.put==1 then for V,g in ipairs({{46,0},{-46,0}})do local f,d=bI(g[1],g[2]-9);k.shape(k.soft({f-13,d+9,f-10,d-8,f+4,d-12,f+13,d-3,f+13,d+9},1),3)end end
if ag then
local f,d=bI(150,0);local V,B=X(bz,150,b1 and-42 or-26)k.solid(f-18,B,36,5);local C=d-B-12
for e=0,1 do local p,E=B+5+C*e/2,B+5+C*(e+1)/2;k.path({f-14,p,f+14,E});k.path({f+14,p,f-14,E});k.path({f-11,p,f+17,E});k.path({f+11,p,f-17,E})end
k.solid(f-22,d-8,44,8)if c.put==2 then k.box(f-40,d,80,9)end
local p,E=X(bz,210,-q);k.ball(p,E,5,1);k.ball(p,E,15,2)
local z,S=bI(304,0);cV(z,S-q,q)elseif c.put==2 then local f,d=bI(150,0);k.box(f-40,d-2,80,9)end
local dB=c.where==2 and 6 or 0
do local f,d=X(bz,0,-q+dB);cV(f,d,q)end
if not ag then local f,d=X(bz,210,-q+dB);cV(f,d,q,true)end
local function cg(f,by,a3)local h={};for e=0,12 do local u=aG+e*aG/12;h[#h+1]=f+aI(u)*by;h[#h+1]=a3+aK(u)*by end;return t(table.unpack(h))end
if b1 then
k.shape(cg(0,50,-38),4);k.shape(cg(210,50,-38),4);F(1,44,-34,166,-34,166,-27,44,-27)cr(250,-98,12,2);cr(250,-98,5,1);F(1,244,-86,250,-86,250,-60,244,-60)F(3,-24,-92,-24,-126,24,-126,24,-92);F(3,34,-92,34,-126,84,-126,90,-92)k.path(t(29,-130,29,-40));k.path(t(94,-86,94,-40));F(1,68,-78,84,-78,84,-74,68,-74)
for e=0,5 do k.path(t(124+e*13,-82,124+e*13,-52))end
F(1,232,-96,240,-96,240,-40,232,-40)F(1,-44,-140,104,-140,108,-132,-44,-132)F(2,-38,-34,-38,-134,92,-134,100,-96,236,-92,236,-34)else
k.shape(cg(0,42,-26),2);k.shape(cg(210,42,-26),2)
cr(256,-56,8,2,9);F(1,-66,-62,-58,-62,-58,-50,-66,-50)F(1,236,-36,270,-36,270,-27,236,-27);F(1,-74,-36,-44,-36,-44,-27,-74,-27)F(3,12,-82,30,-112,72,-112,72,-82);F(3,79,-82,79,-112,116,-112,150,-82)k.path(t(76,-116,76,-30));k.path(t(154,-78,150,-30));F(1,84,-70,100,-70,100,-66,84,-66);F(1,12,-70,28,-70,28,-66,12,-66)
k.path(t(-60,-58,250,-56))F(2,-66,-26,-68,-66,-56,-78,-6,-84,20,-116,34,-122,112,-122,124,-116,162,-80,246,-72,264,-58,266,-26)end
local c5,c7=X(b4,-124,0)for u=0,3 do k.path({8,c7+u+(8-c5)*b4,471,c7+u+(471-c5)*b4})end
if c.where==1 then local f,d=bI(318,0);k.solid(f-3,d-62,5,62);k.shape({f-22,d-62,f,d-100,f+22,d-62},2);k.shape({f-9,d-68,f+9,d-68,f+9,d-80},1)
elseif c.where==2 then for e,g in ipairs({{58,390,34},{190,398,44},{330,392,50},{424,400,30}})do k.ball(g[1],g[2],g[3],e%2==0 and 4 or 3,7)end
for e=0,14 do local f,d=20+e*31,146+e*47%90;k.path({f,d,f-7,d+16})end
else for e=0,3 do k.solid(40+e*120,396,56,5)end end
for e=0,2 do local f=28+e*170;local d=158+e*47%30;k.path({f,d,f+10,d-8,f+20,d})end
k.hill(150,340,130,70);k.hill(370,340,150,96)end
end,
[9]=function(P,k,by,a,aD,af,R,aI,aG,O,aK)
return function(c)k.show('wheel_n'..(c.st==2 and 1 or 2),8,128,471,432,function()if c.st==4 then k.ball(aD,af,20,2)else k.ball(aD,af,20,3)end
for e=0,4 do local p=(e+0.5)*2*aG/5-aG/2;k.ball(aD+aI(p)*82,af+aK(p)*82,11,1)end
k.ball(aD,af,100,2);k.ball(aD,af,106,2);k.ball(aD,af,121,1);k.ball(aD,af,124,2)if c.st==2 then k.ball(aD,af+6,by+8,1,by-2)else k.ball(aD,af,by,1)end
local h={};for e=0,24 do local p=aG+e*aG/24;h[#h+1]=aD+aI(p)*168;h[#h+1]=af+16+aK(p)*160 end
k.path(h);for u=1,2 do local g={};for e=1,#h,2 do g[e],g[e+1]=h[e],h[e+1]-u end;k.path(g)end;k.mark(h)k.path({8,af+16,aD-168,af+16});k.path({aD+168,af+16,471,af+16});k.lines(8,150,463,9,4)for u=0,3 do k.path({8,(c.st==2 and 422 or 427)+u,471,(c.st==2 and 422 or 427)+u})end
end)local function bW(f,d,q)local h={};for u=0,6 do h[#h+1]=O(f+aI(u*aG/3)*q);h[#h+1]=O(d+aK(u*aG/3)*q)end;a.g:polyline(h)end
for e=1,5 do
local p=(e-1)*2*aG/5-aG/2;local f,w=O(aD+aI(p)*58),O(af+aK(p)*58)local l=c.n[e]if c.st==2 and l==0 then a.ink(f-4,w-4,9,9);bW(f,w,10)
elseif c.st==4 and l==0 then for q=1,18 do bW(f,w,q)end
else
bW(f,w,19);bW(f,w,18)if c.st==2 then a.bold(f-18,w-12,tostring(l),36,22,true)else a.ink(f-3,w-3,7,7)end
if c.last and(c.free or P.wheel.across(c,e))then for q=23,26 do bW(f,w,q)end end
end
a.hit(f-32,w-32,64,64,R(function()P.wheel.nut(c,e)end),'nut '..e)
end
end
end,
[10]=function(P,b,d3,k,cf,x,a,R,ek,eQ)
return function(c,d)if not c.st then P.wheel.new(c,2)end
for e,B in ipairs(cf)do local f=8+(e-1)*106
if e==c.st then a.bold(f,68,e..'. '..x(B),106,16);a.line(f,90,f+92,90);a.line(f,91,f+92,91);a.line(f,92,f+92,92)else a.text(f,68,e..'. '..x(B),106,16)end end
local n=a.oy;a.oy=0
if c.st==1 or c.st==3 then k.show('wheel_c'..c.st..c.where..(c.put or 0)..(a.year<1948 and 1 or 2),8,128,471,412,function()eQ(c)end)else ek(c)end
a.oy=n
local u=b('˙: ')..c.err..b('  4')if c.st==1 then
local W=a.wrap(x(d3[c.where][1]),402,444,24,3)
a.bold(16,W+4,b('–ßtKT?'),440,20)for e,B in ipairs({b('˛jAK Y¡'),b('˝ŸÀ‘zZN'),b('¯ŒFA·ÌDT')})do a.btn(8,490+(e-1)*56,464,50,B,R(function()P.wheel.prop(c,e)end))end
elseif c.st==3 then
a.wrap(b('–ìA⁄FooZNG‰fdCYyE¡MZ.'),406,444,24,2)a.text(16,462,u,440,18)a.btn(8,500,464,62,b('¿‡ﬂqfd'),R(function()P.wheel.lift(c)end))
else
a.bold(16,424,u,440,19)local W=452;if c.msg then W=a.wrap(c.msg,W,444,24,2)end
if not c.msg or not c.last then a.wrap((c.free and b('–úfESƒG˜f ÿ⁄Iˆˆ À.'))or(not c.last and(c.st==2 and b('˙«…CÁG–ßrE—çt„EKeU ‡JŸG¯OC ˆ.')or b('–¢LIq«TCSˆuENG¯OC ˆ.')))
or b('˜=ˆˇ[L’ Xƒ]XÕCw=@.'),W,444,24,3)end
if c.st==2 then a.btn(8,548,464,56,c.free and b('˛ƒ“]LTCˆˆ')or c.oil>0 and b('˛ƒIfB›X N')or b('–úfE√~Ÿ'),R(function()if c.oil>0 and c.last then c.oil,c.free,c.msg=0,1,nil elseif c.oil>0 then a.err=b('¿Ë≈ƒd:W»ÿ ˆ.')end end))end
end
end
end,
[11]=function(k,av)
return function(q,e,f,d)if q==1 then
if e==1 then k.solid(f-5,d-24,10,5);k.path({f-20,d+4,f+20,d+4});k.shape({f-26,d-14,f-18,d-19,f+18,d-19,f+26,d-14,f+26,d+18,f-26,d+18},3)elseif e==2 then k.solid(f-14,d-20,28,6);k.solid(f-2,d-14,5,12);k.ball(f,d+4,10,2);k.box(f-26,d-2,52,12)
elseif e==3 then k.limb(f-8,d-4,3,f-24,d-22,3,2);k.ball(f,d,8,1);k.ball(f,d,20,3)elseif e==4 then for g=-2,2 do k.path({f+g*6,d-10,f+g*6,d+16})end;k.solid(f-18,d-18,36,6);k.shape({f-16,d-12,f+16,d-12,f+13,d+20,f-13,d+20},2)else k.ball(f,d-14,18,4,6);k.box(f-10,d-10,20,12);k.shape({f-20,d+2,f+20,d+2,f+14,d+20,f-14,d+20},3);k.solid(f-24,d-2,8,4)end
else
if e==1 then k.solid(f-18,d-22,8,7);k.solid(f+10,d-22,8,7);k.path({f-18,d,f-8,d});k.path({f+8,d,f+18,d});k.path({f+13,d-5,f+13,d+5});k.box(f-25,d-15,50,34)elseif e==2 then for u=0,2 do k.path({f-26,d+u,f-14,d-12+u,f-2,d+u,f+10,d+12+u,f+26,d-4+u})end;k.ball(f-25,d,4,1);k.ball(f+25,d-4,4,1)
elseif e==3 then for g=0,5 do k.path({f-15,d-12+g*5,f+15,d-9+g*5})end;k.solid(f-5,d-24,10,8);k.box(f-15,d-16,30,36)elseif e==4 then for g=-2,2 do k.solid(f+g*8-2,d-24+av(g)*3,5,9)end;k.shape({f-22,d-8,f-14,d-16,f+14,d-16,f+22,d-8,f+22,d+4,f-22,d+4},1);k.box(f-10,d+4,20,16)
else for g=-1,1 do local p=f+g*16;k.solid(p-2,d-24,4,8);k.box(p-4,d-16,8,14);k.solid(p-6,d-2,12,7);k.path({p,d+5,p,d+16,p+5,d+18})end end
end
end
end,
[12]=function(P,b,ce,k,x,a,R,aI,am,ax,aG,aK)
return function(c,d)a.text(16,70,b('˙DJŸIƒ]')..c.t,400,19)local function X(q,e)return 46+(e-1)*79,q==1 and 196 or 346 end
k.show('motor',8,116,471,448,function()for q=1,2 do for e=1,5 do local f,w=X(q,e);ax(q,e,f,w)end end
k.ball(438,196,12,1);for e=0,3 do local p=e*aG/2+0.6;k.shape(k.oval(438+aI(p)*20,196+aK(p)*20,11,9,8),2)end
for e=0,2 do local E=250+e*46;for g=0,3 do k.path({412,E+8+g*8,464,E+8+g*8})end;k.box(410,E,56,40)end
k.shape({404,152,471,152,471,402,404,402},2);k.lines(404,402,67,14,3);k.box(404,402,67,14)for q=1,2 do local w=q==1 and 196 or 346;for u=0,q==1 and 5 or 1 do if q==2 or u==0 or u==5 then k.path({20,w+34+u,404,w+34+u})end end
for e=1,5 do local f=X(q,e);k.path({f,w+22,f,w+34})end end
end)local n=a.oy;a.oy=0
for q=1,2 do
a.bold(14,q==1 and 132 or 282,q==1 and b('–ë')or b('–ò'),200,17)for e=1,5 do
local f,w=X(q,e)if c.pr==q and c.pk==e then for g=0,2 do a.box(f-36+g,w-30+g,72-g*2,58-g*2)end end
local o=c.s[am(q,e)];local aw=f+26
a.cut(aw-13,w+24,26,26);a.box(aw-13,w+24,26,26);a.box(aw-12,w+25,24,24)if o==1 then a.g:polyline({aw-7,w+37,aw-2,w+43,aw+8,w+30});a.g:polyline({aw-7,w+38,aw-2,w+44,aw+8,w+31})elseif o==2 then for u=0,1 do a.line(aw-7+u,w+30,aw+7+u,w+44);a.line(aw+7+u,w+30,aw-7+u,w+44)end
else a.ink(aw-2,w+35,5,5)end
a.text(f-38,w+54,x(ce[q][e]),76,13,true)a.hit(f-38,w-32,76,54,R(function()c.pr,c.pk=q,e end),'part '..q..e)a.hit(aw-22,w+22,44,34,R(function()P.motor.look(c,q,e)end),'look '..q..e)end
end
a.oy=n
a.wrap(c.msg or P.motor.sign(c),424,444,25,3)
a.btn(8,512,464,62,c.pr and b('–ó: ')..a.lower(x(ce[c.pr][c.pk]))..b(' ¬∑ 8 ')or b('–ßwijOF+TCoVJ'),R(function()if c.pr then P.motor.swap(c)end end))a.btn(8,582,464,68,b('‰∆A›2 '),R(function()P.motor.start(c)end))
end
end,
[13]=function(bx,bn,ai,A)
return function(c,aQ)c.n=A(#bx);if bn.lastCase==c.n then c.n=c.n%#bx+1 end;bn.lastCase=c.n
c.g=A(100)<=55 and 1 or 0
c.lie,c.s={},{}local cM=aQ==1 and 1 or aQ==2 and A(2)or 2
while cM>0 do local e=A(4);if not c.lie[e]then c.lie[e]=1;cM=cM-1 end end
for e=1,4 do c.lie[e]=c.lie[e]or 0;c.s[e]=0 end;c.s[5]=0
c.cir=A(5);c.cir=c.cir<=2 and-1 or c.cir<=4 and 1 or 0;c.ct=A(3);c.left=6;c.lv=aQ;c.r=A(3)c.eye=A(100)<=20+ai.s(6)*7 and 1 or 0
end
end,
[14]=function(P,b,ah)
return function(c,S)if S==9 then ah(1,b('˝REÍƒÚ=UQRˆG˜=UQRIÍƒ WBJÀ‹ƒ.'));return end
local M=S>0 and math.abs(S-P.judge.right(c))or 0
if c.g==1 and S==0 then ah(0,b('˙D~AUdÔH ÈuhJPj ˘VFA—çtÏCŒ.'))
elseif c.g==0 and S>0 then ah(0,b('˙~AUdG–ßL’W=RˆW¡ÃWDˇFBrEMsAhENÙ'))elseif S==0 then ah(3,b('¯U@G–ßRUzYErJ ÀF&[oÓBWŒEÂ«S.'))
else ah(M==0 and 3 or M==1 and 2 or 1,M==0 and b('ıU@FA+SqOCELG–óJ YBDJFﬁCFtJ.')or S>P.judge.right(c)and b('ıU@FÿiKp~rÔ VC+M˚R’+[«S¸.')or b('ıU@Fÿ&RJ[Œ√G¿Xƒ D@N—ÑDÙ'))end
end
end,
[15]=function(dL,bx,c0,P,dR,b,dZ,d2,d4,d6,x,d8,a,cx,R)
return function(c,d)local g=bx[c.n]cx(g,72,2)a.wrapAt(x(g[5]),122,102,346,22,4)if c.vote then
a.wrap(b('‰√ wÿUVV]')..a.lower(x(c0[1+g[4]]))..'. '..(c.s[5]>0 and(c.cir<0 and b('˙D⁄RDBˆ.')or c.cir>0 and b('˙D⁄RDB&ˆ.')or b('˙w wD⁄RDWV.'))or b('˙D⁄RDPWCJ.')),200,444,24,3)
a.btn(8,280,464,58,b('¯'),R(function()P.judge.rule(c,0)end))a.text(16,348,b('ı:'),448,19)for e=1,5 do a.btn(8,372+(e-1)*46,464,42,e==5 and P.judge.top()or x(c0[e]),R(function()P.judge.rule(c,e)end))end
a.btn(8,602,228,50,b('¯BŸ=UO'),R(function()P.judge.rule(c,9)end))
a.btn(244,602,228,50,b('–ïˇ¡ '),R(function()c.vote=nil end))return
end
local W=198
for e=1,5 do
local o,s=c.s[e],g[6][e]local cn=d8[c.n..':'..e]a.card(8,W,464,72,(o==0 or o==1 and e<5)and R(function()P.judge.ask(c,e)end)or nil)
if e==5 then
a.bold(18,W+6,b('˜NËw wD⁄RD…'),330,18)a.wrapAt(o==0 and b('¿HT»›1 X')or x((c.cir<0 and d6 or c.cir>0 and dR or d4)[c.cir==0 and 1 or c.ct]),18,W+29,444,20,2)else
a.bold(18,W+6,x(s[1]),300,18)
if o==0 then a.wrapAt(cn and b('–òﬂ›1 X')or b('ı»›1 X'),18,W+29,444,20,2)elseif o==1 then
a.wrapAt(x(s[(c.g==1)==(c.lie[e]==0)and 2 or 3]),18,W+29,444,20,2)a.text(306,W+7,c.eye==1 and c.lie[e]==1 and not cn and b('&XM◊B¬∑WQ')or cn and b('”Íﬂ›1 X')or b('+»›1 X'),156,14,true)
else
a.text(306,W+7,(c.g==1)==(c.lie[e]==0)and b('UpT:PU@')or b('UpT:WU@'),156,14,true)a.wrapAt(cn and x(d2[c.lie[e]==1 and 1 or 2])or x((c.lie[e]==1 and dZ or dL)[(c.r+e)%3+1]),18,W+29,444,20,2)
end
end
W=W+76
end
a.bold(16,584,b('–•: ')..c.left,110,20)a.text(126,586,c.lv==1 and b('¡M€-tX  VÍ')or c.lv==2 and b('MX ~AœC VÍ')or b('MœC VÍ'),340,17)
a.btn(8,612,464,52,b('ı∆AhUp'),R(function()c.vote=1 end))end
end,
[16]=function(cq,b,d_,ai,d0,x,U,A,ah)
return function(c,e)local dy=cq[c.c[c.i]][1]==e
local l=dy and(e==c.like and 3 or 2)or(A(100)<=ai.s(5)*5 and 0 or-1)c.j=U(c.j+l,0,12);c.msg=x((dy and d0 or d_)[e]);c.i=c.i+1;c.two=nil
if c.i>5 then
local s=c.j
ah(s>=10 and 3 or s>=7 and 2 or s>=5 and 1 or 0,c.msg..' '..b('–óBfuhÃÕ]')..s..'. '..(s>=7 and b('¯CU@! –óJ TF[ˇ Y&.')or s>=5 and b('ıU@FÿfÏ… OO.')or b('ıU@ÔiYEwÛ.')))
end
end
end,
[17]=function(bx,cq,P,b,dX,k,c4,x,a,cx,R,D)
return function(c,d)local g=bx[c.n]cx(g,72,c.j>=7 and 1 or c.j>=4 and 2 or 3)
a.wrapAt(x(dX[c.like]),122,102,346,21,4)k.show('jury'..c.j,8,210,471,304,function()k.solid(8,297,463,5)for e=1,12 do
local f,w=48+(e-1)%6*76,e<=6 and 263 or 232;if e>6 then f=f+20 end
local de=e<=c.j
if e<=6 then k.box(f-30,283,60,14)end
k.ball(f,w,13,de and 1 or 2)
k.shape({f-20,w+34,f-15,w+17,f+15,w+17,f+20,w+34},de and 1 or 2)end
end)a.text(16,302,b('–ó : ')..c.j..b('  12Fƒÿs')..b(' ¬∑  ')..D(5,c.i)..b('  5'),448,18)local W=328
if c.msg then W=a.wrap(c.msg,W,444,21,2)+6 end
a.bold(16,W,b('˙:'),300,18)a.wrap(x(cq[c.c[D(5,c.i)]][2]),W+24,444,23,3)for e=1,4 do
local eF=c.two and(c.two[1]==e or c.two[2]==e)local E=470+(e-1)*38
if eF then a.text(20,E+7,x(c4[e])..b(':WCKV'),440,17)else a.btn(8,E,464,35,x(c4[e]),R(function()P.plead.reply(c,e)end))end
end
if not c.ask then a.btn(8,626,464,38,b('¿ŸUˇQÃ^‘qˇTÕ ›X N'),R(function()P.plead.confer(c)end))end
end
end,
[18]=function(_,bJ,b,i,aV,ar,x,a,v,U,y,O)
return function(h,e,ay,eW)local B=h.traits
if e=='eye'and B.eye then e='blind'end
if e=='deaf'or e=='shell'or e=='lame'then B[e]=B[e]or true
else
if B[e]then return nil end
B[e]=1
for V,g in ipairs(bJ[e][3])do h.stats[g[1]]=y(1,h.stats[g[1]]-g[2])end
end
h.health=y(8,h.health-15);h.mood=U((h.mood or 60)-25,0,100);h.stress=U((h.stress or 0)+25,0,100)
if eW then h.pension=y(h.pension or 0,O((a.Civic.meanWeeklyWage(v.Cities()[v.S(a.hero)or h.startCid or 1])or 20)*0.35))end
local o=(ay and ay..' 'or'')..x(a.Story.TRAITS[e][1])..b(']—çt+Œﬁ.')aV.add(o,true);a.log(b('–£'),o)
local H=a.Jobs.current
if H and not _.f then local aE=i.unfit(h,H.roleId,H.craftId,H.load);if aE then a.Jobs.quit();o=o..' '..b('˜ N&*hŸI”DTÃ.')end end
if not _.f then ar.push('maimed',{n=o})end
return o
end
end,
[19]=function(L,bJ,b,i,a,D)
return function(e)local h,l=a.person,i.price()
local df=h.vet and true
if not df and h.cash<l then a.err=b('¯ ')..a.dollars(l)..'.';return false end
if not a.Week.spend(180)then return false end
return L.tx(function()if not df then h.cash=h.cash-l end
h.traits[e]=2;for V,g in ipairs(bJ[e][3])do h.stats[g[1]]=D(10,h.stats[g[1]]+1)end
a.Body.msg=e=='arm'and b('¿H’^hMAe…V[B«ÀuL÷G¿h÷VCB=Rˆ.')or b('¿H’ DME‡U*HCKG–óQEi¡Cj.')
return true
end)end
end,
[20]=function(L,b,i,aV,a,A,D)
return function()local h,l=a.person,i.price()*2
if h.cash<l then a.err=b('¯ ')..a.dollars(l)..'.';return false end
if not a.Week.spend(300)then return false end
return L.tx(function()h.cash=h.cash-l
if A(100)<=(a.year>=1970 and 93 or 75)then h.traits.blind,h.cat=nil,nil;h.stats[6]=D(10,h.stats[6]+3);a.Body.msg=b('¿UÀ^“G¿LœFtiRF-tAAË+ O.');aV.add(b('–óOCÍƒŸ.'),true)
else a.Body.msg=b('¯CKÔNzYE «AAYJ.')end
return true
end)end
end,
[21]=function(aC,au,U,A,as,y,D)
return function(c)c.aim,c.sh={},{}for e,T in ipairs(c.ne)do
if T[2]==1 then
if T[3]>0 then T[3]=T[3]-1
else
local b7,dE=c.x,c.y
if A(5)<=2 and#c.fr>0 then local m=c.fr[A(#c.fr)];if m[3]==1 then b7,dE=m[1],m[2]end end
if A(2)==1 then for d=2,au do c.aim[as(b7,d)]=e end;if c.lv>1 then local o=b7+(A(2)==1 and 1 or-1);if o>=1 and o<=aC then for d=2,au do c.aim[as(o,d)]=e end end end
else local q=U(dE-A(2)+1,2,au);for f=y(1,b7-2),D(aC,b7+2)do c.aim[as(f,q)]=e end end
end
end
end
for V=1,c.lv do if A(3)>1 then local f,d=U(c.x+A(5)-3,1,aC),U(c.y+A(4)-3,2,au-1);c.sh[#c.sh+1]=as(f,d)end end
end
end,
[22]=function(P,dT,b,aC,au,ai,x,U,A,ah,as,cO,D,cQ,dJ)
return function(c)
if c.stars then return end
local r=as(c.x,c.y)local dq=c.low
for V,o in ipairs(c.sh)do
if o==r and not c.stars then if A(100)<=(c.m[r]==1 and 55 or dq and 60 or 85)then if dJ(c,b('˜+ ¡ ZG–ósPDJBZ‹RBof.'))then return end end end
for V,m in ipairs(c.fr)do if m[3]==1 and as(m[1],m[2])==o and A(100)<=65 then m[3]=0 end end
if o>aC and o<=aC*(au-1)then c.m[o]=1 end
end
if c.aim[r]and c.m[r]~=1 and c.y<au then
if A(100)<=U((dq and 32 or 78)-(ai.s(3)-5)*4,10,92)then if dJ(c,x(dT[D(2,c.hit+1)]))then return end else c.msg=c.msg or b('¿Ú”ÚZF „ LyZ.')end
end
for V,m in ipairs(c.fr)do if m[3]==1 and m[2]>1 then
local p=as(m[1],m[2])if c.aim[p]and c.m[p]~=1 and m[2]<au and A(100)<=45 then m[3]=0
else
local ag=m[2]-1
if ag==1 and cQ(c,m[1],1)then
elseif not cO(c,m[1],ag)and not(m[1]==c.x and ag==c.y)and A(10)<=(c.m[p]==1 and 5 or 8)and c.m[as(m[1],ag)]~=2 then m[2]=ag
elseif c.m[as(m[1],ag)]==2 and A(2)==1 then c.m[as(m[1],ag)]=0 end
end
end end
c.low=nil;c.t=c.t-1
if c.y==1 then
local ag=0;for V,m in ipairs(c.fr)do if m[3]==1 then ag=ag+1 end end
local l=(c.hit==0 and 2 or c.hit==1 and 1 or 0)+(ag>=2 and 1 or 0)+(c.sv>0 and 1 or 0)ah(l>=3 and 3 or l>=1 and 2 or 1,b('–¢NP⁄ÔWWrIFˇ¡ ¡FArEoÏZ G¯Bd Uhˇ]')..ag..b('  3.'));return
end
if c.t<=0 then ah(1,b('˜sRG˙CDeÕPLƒrIﬁF&ÀB+JFAwC+Û—çtZ.'));return end
P.soldier.aim(c)end
end,
[23]=function(b,ai,a,av,A,as,cO,y,cQ,bu)
return function(c,f,d)
c.msg=nil
local T=cQ(c,f,d)if T then
local g=c.ne[T]if y(av(f-c.x),av(d-c.y))<=2 and c.gr>0 then c.gr=c.gr-1
if A(100)<=70+ai.s(3)*3 then g[2]=0;for r,e in pairs(c.aim)do if e==T then c.aim[r]=nil end end;c.msg=b('–ìNQBŒB€dG¿s¡MjYJWŒﬁ.')else c.msg=b('–ìNQBLRVRG˜dFSÌj ~r.')end
elseif A(100)<=42+ai.s(6)*5 then g[3]=1;for r,e in pairs(c.aim)do if e==T then c.aim[r]=nil end end;c.msg=b('¿s¡uhƒÃG–•X Õ.')else c.msg=b('–úG¿s¡‘J.')end
return bu(c)end
local m=cO(c,f,d)if y(av(f-c.x),av(d-c.y))>1 then a.err=b('–¢„EoŸ=ˆˆ VÀ.');return end
if m then
if c.fr[m][3]==0 then c.fr[m][3]=1;c.sv=c.sv+1;c.msg=b('¿LJG˙^ÎJFtY@Pjuœ.');return bu(c)end
a.err=b('–¢ .');return
end
if f==c.x and d==c.y then c.low=1;return bu(c)end
if c.m[as(f,d)]==2 then c.m[as(f,d)]=0;c.msg=b('¿HYËƒBANf.');return bu(c)end
c.x,c.y=f,d;bu(c)
end
end,
[24]=function(aM,a0,P,b,aC,au,a,a2,af,R,ah,G,dh,as,O,bu)
return function(c,d)local n=a.oy;a.oy=0
a.box(a2-2,af-2,a0*aC+4,aM*au+4);a.box(a2-3,af-3,a0*aC+6,aM*au+6)for e,W in ipairs({af+aM-7,af+aM*(au-1)+4})do
local h={};for g=0,14 do h[#h+1]=a2+g*32;h[#h+1]=W+(g%2)*4 end;a.g:polyline(h);for u=1,#h,2 do h[u+1]=h[u+1]+3 end;a.g:polyline(h)
end
for W=1,au do for f=1,aC do
local r=as(f,W);local z,S=a2+(f-0.5)*a0,af+G((W-0.5)*aM)if c.aim[r]and W<au then for g=0,5 do a.line(z-30+g*10,S+20,z-20+g*10,S-20)end end
if c.m[r]==1 then local h,q={},{};for g=0,10 do local p=g*0.6283;h[#h+1]=O(z+math.cos(p)*25);h[#h+1]=O(S+3+math.sin(p)*14);q[#q+1]=O(z+math.cos(p)*17);q[#q+1]=O(S+5+math.sin(p)*8)end;a.cut(z-17,S-6,34,18);a.g:polyline(h);a.g:polyline(q)
elseif c.m[r]==2 then for g=-1,1 do a.line(z+g*18-8,S-8,z+g*18+8,S+8);a.line(z+g*18+8,S-8,z+g*18-8,S+8)end;a.line(z-28,S,z+28,S)end
end end
for V,o in ipairs(c.sh)do local f,W=(o-1)%aC+1,G((o-1)/aC)+1;local z,S=a2+(f-0.5)*a0,af+G((W-0.5)*aM);for q=17,18 do local h={};for g=0,12 do h[#h+1]=O(z+math.cos(g*0.5236)*q);h[#h+1]=O(S+math.sin(g*0.5236)*q)end;a.g:polyline(h)end;a.ink(z-2,S-21,4,8);a.ink(z-2,S+14,4,8);a.ink(z-22,S-2,8,4);a.ink(z+14,S-2,8,4)end
for V,T in ipairs(c.ne)do local z,S=a2+(T[1]-0.5)*a0,af+aM/2
if T[2]==1 then a.ink(z-20,S-8,40,14);a.cut(z-12,S-3,24,4);a.ink(z-3,S+4,6,12);if T[3]>0 then a.cut(z-18,S-6,36,3)end else a.line(z-18,S-8,z+18,S+8);a.line(z+18,S-8,z-18,S+8)end
end
for V,m in ipairs(c.fr)do dh(a2+(m[1]-0.5)*a0,af+G((m[2]-0.5)*aM),false,m[3]==0)end
dh(a2+(c.x-0.5)*a0,af+G((c.y-0.5)*aM),true)for W=1,au do for f=1,aC do a.hit(a2+(f-1)*a0,af+(W-1)*aM,a0,aM,R(function()P.soldier.tap(c,f,W)end),f..':'..W)end end
a.oy=n
a.bold(16,446,b('–†: ')..c.hit..b('  3'),170,18);a.text(186,447,b('Es&i')..c.t..b(' ›N+M')..c.gr,240,17)
a.wrap(c.msg or b('ıP ¡d*SG–®hUS:^ˆBf MDR⁄G˛«:^ˆB¡M+.'),474,410,23,3)a.btn(8,552,228,56,b('–ó'),R(function()c.msg=nil;c.low=1;bu(c)end))
a.btn(244,552,228,56,b('˙KA+q'),R(function()ah(0,b('ıPLƒrI^œˆ NˆG¯tOŒE≈ÎJFA—çtÓEd.'))end))end
end,
[25]=function(P,b,cs,ai,A,ah,y,D,O)
return function(c)local aP={}local function b0(e)return b('–£ ')..e..': 'end
local dn=O((ai.s(4)-5)/3)for e,o in ipairs(c.s)do
local ck=cs[o.t][2]if o.atk then
local p,M=o.u+A(3)-1+(o.fire and 1 or 0)+y(0,dn),o.e+(o.hit and 0 or ck)+A(3)-1
if o.e==0 or p>M then o.p=o.p+1;o.e=y(0,o.e-1);if o.e>0 and A(3)==1 then o.u=o.u-1;c.lost=c.lost+1 end;o.dig=nil;aP[#aP+1]=b0(e)..b('”ƒr.')
else local l=M-p>=3 and 2 or 1;l=D(l,o.u);o.u=o.u-l;c.lost=c.lost+l;if p==M then o.e=y(0,o.e-1)end;aP[#aP+1]=b0(e)..b('QËqƒf.')end
elseif o.hit then
local p,M=o.e+A(3)-1,o.u>0 and o.u+ck+(o.dig and 1 or 0)+A(3)-1+y(0,dn)or 0
if o.u==0 then o.p=o.p-2;aP[#aP+1]=b0(e)..b('NuH¡uEDZ ∆.')elseif p>M then o.p=o.p-1;o.u=o.u-1;c.lost=c.lost+1;o.dig=nil;aP[#aP+1]=b0(e)..b('.')else o.e=y(0,o.e-1);aP[#aP+1]=b0(e)..b(' .')end
end
o.atk,o.fire=nil,nil
end
if c.er>0 and A(3)>1 then c.er=c.er-1;local bD=1;for e,o in ipairs(c.s)do if o.e<c.s[bD].e then bD=e end end;c.s[bD].e=c.s[bD].e+1;if c.s[bD].see then c.s[bD].see=nil end end
local ao,dH,dp=0,nil,nil
for V,o in ipairs(c.s)do ao=ao+o.p;if o.p>=3 then dH=1 elseif o.p<=-3 then dp=1 end end
local aJ=b(' ¯CÍƒrIQJÈU]')..c.lost..'.'c.log=aP;c.d=c.d+1;c.o=3;c.sum=ao
if dp then ah(0,b('–§HM”…G–®· ’JWBRŒFS qÓÚoDYÙ')..aJ)
elseif dH then ah(c.lost<=3 and 3 or 2,b('¿HÊ! ıN &XTFH[ÀOG˛ApÙ')..aJ)elseif c.d>6 then ah(ao>=3 and 3 or ao>=1 and 2 or ao>=-1 and 1 or 0,(ao>=1 and b('–õO^ƒfIL¡G¯BSC—çtYˇoSNﬁ.')or ao>=-1 and b('ı¡ ‡JŸIKAj G˛HCˆ.')or b('–õO[&◊ÔjuhÛˆ RŒN.'))..aJ)
else P.command.plan(c)end
end
end,
[26]=function(k)
return function(B,f,d)if B==2 then for e=0,4 do local p,E=f+({-28,-10,8,26,-1})[e+1],d+({0,-5,2,-3,9})[e+1];k.shape({p-8,E+8,p,E-10,p+8,E+8},3)end
elseif B==3 then for e=0,2 do k.path({f-34+e*8,d+10-e*8,f-14+e*4,d-2-e*6,f+14-e*4,d-2-e*6,f+34-e*8,d+10-e*8})end
elseif B==4 then for u=-1,1,2 do k.path({f-45,d+u*5,f-22,d-5+u*5,f,d+3+u*5,f+22,d-5+u*5,f+45,d+u*5})end
elseif B==5 then k.house(f-18,d+10,18,14);k.house(f+14,d+10,22,16)end
end
end,
[27]=function(P,b,cs,c3,bd,k,cf,az,x,a,R,U,G,dd,dk)
return function(c,d)local am='';for V,o in ipairs(c.s)do am=am..o.t..':'..o.p..','end
a.text(16,70,b('˝ ')..c.d..b('  6 ¬∑uhÎU ')..c.o..b(' ›’LÂ')..c.r..b(' ›JKÂ')..c.gun,420,17)
k.show('staff'..am,8,112,471,392,function()local h,g={},{}for e,o in ipairs(c.s)do local f,w=bd+(e-1)*az,c3-o.p*cf;h[#h+1]=f;h[#h+1]=w;h[#h+1]=f+az;h[#h+1]=w
for u=0,7 do k.path({f+4+u*11,w-2,f+10+u*11,w-10})end
dk(o.t,f+az/2,w-34);dk(o.t,f+az/2,w+72)
end
for u=0,2 do local w={};for r=1,#h,2 do w[r],w[r+1]=h[r],h[r+1]+u end;k.path(w)end
for e=1,4 do for u=0,13 do k.path({bd+e*az,116+u*20,bd+e*az,124+u*20})end end
k.box(bd-3,113,az*5+6,278);k.box(bd-1,115,az*5+2,274)end)local n=a.oy;a.oy=0
for e,o in ipairs(c.s)do
local f,w=bd+(e-1)*az+az/2,c3-o.p*cf
dd(f,U(w-66,130,360),(o.see)and tostring(o.e)or'?',false)dd(f,U(w+34,130,374),tostring(o.u),true)if o.dig then for u=0,4 do a.box(f-34+u*14,w+8,13,7)end end
if o.atk then for u=-2,2 do a.line(f+32+u,w+30,f+32+u,w-14)end;for u=0,9 do a.line(f+32-u,w-14+u,f+32+u,w-14+u)end end
if o.hit and o.see then for u=-1,1 do a.line(f-32+u,w-46,f-32+u,w+4)end;for u=0,9 do a.line(f-32-u,w+4-u,f-32+u,w+4-u)end end
if c.sel==e then for u=1,3 do a.box(bd+(e-1)*az+u,115+u,az-u*2,274-u*2)end end
a.hit(bd+(e-1)*az,114,az,276,R(function()c.sel=e end),'sector '..e)
end
a.oy=n
local o=c.s[c.sel];local B=cs[o.t]local W=372
a.bold(16,W,b('–£ ')..c.sel..': '..x(B[1])..(B[2]>0 and b(',  +')..B[2]or''),250,18)a.text(266,W+1,o.see and(o.hit and b('N &UMﬁ!')or b(' '))or b('tPNF∆d'),200,16)
if#c.log>0 then a.wrap(table.concat(c.log,' '),W+26,444,20,3)else a.wrap(b('ıA—Ñ◊A¡ÕFOÔLTCD‹&ﬁChÎ.'),W+26,444,20,3)end
local dK={{'add',b('¿')},{'back',b('ı ')},{'see',b('–†')},{'gun',b('–ê')},{'dig',b('˙')},{'atk',b('–ê')}}
for e,E in ipairs(dK)do a.btn(8+(e-1)%3*156,466+G((e-1)/3)*52,152,46,E[2],R(function()P.command.order(c,E[1])end))end
a.btn(8,574,464,60,b('¯]rKOIhÎ'),R(function()P.command.night(c)end))end
end,
[28]=function(_,b,i,a,v,A)
return function(h)if(a.Politics and a.Politics.mayorCid or 0)>0 then a.err=b('–ú—çB≈h…ˆ.');return false end
local an=_.inArmy()local aE=not an and i.unfit(h,116,24,3)or(i.has(h,'blind')or h.traits.lame)and b('ÂDHWCL')
if aE then return b('˛Zr[K&RBAƒ◊]')..aE..b('Ôf &D~AZ.')end
if _.f then return''end
local bX,eJ=nil,h.cash
if not an and a.Jobs.current then bX=a.Jobs.current;a.Jobs.quit();bX.shiftsDone,bX.owed=0,0;h.cash=eJ end
_.f={r=an or h.mil or(h.edu or 1)>=4 and 118 or 116,n=1,sum=0,got={},job=bX,debt=h.rentDebt,cid=v.S(a.hero),q=A(3),was=an}a.screen='front'return b('ıjPÛKFÀ‹ZLG˜KAJ.')
end
end,
[29]=function(_,a,y)
return function(h,ak)local m=_.f
local bg=a.noEvents;a.noEvents=true
local aF,H,bO=a.Week.newLedger(h),a.Jobs.current,h.cash
if m.was then a.Jobs.current=nil end
for V=1,ak do
h.satiety=y(h.satiety,60);h.energy=y(h.energy,60);h.illness=0;h.health=y(h.health,45)
aF.stopReason=nil;h.cash,h.rentDebt=y(h.cash,bO),m.debt
if a.Week.passNight(aF,'dorm')=='dead'then break end
end
if m.was then a.Jobs.current=H end
a.noEvents=bg
end
end,
[30]=function(_,L,bn,aB,a,U,eD)
return function()local m,h=_.f,a.person
if not m or m.over then return false end
if _.fighting()then a.screen='hands';return true end
return L.tx(function()eD(h,19)if not h.alive then _.f=nil;a.screen='bio_end';return true end
h.energy,h.satiety=90,80
if bn.cur and not bn.cur.stars then bn.cur=nil end
local b1=aB.craftLevel(h,24)return bn.gig(m.r>=119 and'command'or'soldier',{id='front',lv=U(m.n-(b1>=45 and 1 or 0),1,3),back='front',hard=1})end)end
end,
[31]=function(_,aB,b,i,bL,x,a,U,A,c8,y)
return function(c,ba)
local m,h=_.f,a.person
if not m then return''end
local ad={}m.sum=m.sum+ba;m.n=m.n+1;m.q=A(3)h.stress=U((h.stress or 0)+8,0,100);aB.gainCraft(h,24,5+ba*2)if c.k=='soldier'then
h.health=y(12,h.health-c.hit*14)if c.hit>=3 and A(100)<=(a.year<1943 and 14 or 9)then c8(h,b('¯CÍƒÃ^‘[.'));return b('ıNARÛt“.')end
local aE=c.hit>=3 and 55 or c.hit==2 and 14 or c.hit==1 and 3 or 0
if A(100)<=aE then
local e=({'arm','leg','eye','lame','shell','deaf','arm','leg','eye','blind'})[A(10)]local o=i.give(h,e,b('–†ÒOCo—ÑHÙ'),true);if o then ad[#ad+1]=o;m.home=1 end
elseif c.hit>=3 then ad[#ad+1]=b('–úy˘ ŸTJFAUB˘R.');a.Body.hurt(h,A(2)==1 and'cut'or'ribs','')end
if c.sv and c.sv>0 and ba>0 then m.med=y(m.med or 0,2)end
if c.hit>=3 and not m.home and A(2)==1 then m.home=1 end
elseif ba==0 and A(100)<=5 then c8(h,b('˜+‘JP ·.'));return b('˜+‘JP ·.')end
if ba==3 then m.med=y(m.med or 0,m.r>=119 and 3 or 1)end
if ba>=2 and m.r~=118 and m.r~=120 and A(100)<=(ba==3 and 75 or 35)then m.r=m.r+1;ad[#ad+1]=b('ıf‘÷~]')..x(bL[m.r])..'.'elseif ba==3 and m.r==118 and(h.edu or 1)>=3 and A(3)==1 then m.r=119;ad[#ad+1]=b('ıjzÛK:PiKUO.')end
if m.n>3 or m.home then m.over=1 end
local bg=_.war();if bg then bg.tilt=U((bg.tilt or 0)+(ba-1.5)*(m.r>=119 and 6 or 1.5),-25,25)end
return table.concat(ad,' ')end
end,
[32]=function(_,L,aB,bJ,b,i,ct,aV,bL,ar,x,a,v,y)
return function()local m,h=_.f,a.person;if not m then return false end
return L.tx(function()h.mil=y(h.mil or 0,m.r);h.cash=h.cash+30+(m.r-115)*15;h.rentDebt=m.debt
h.vet={y=a.year,w=h.vet and not _.war()and h.vet.w or 1,m=m.med and 1 or h.vet and h.vet.m or 0,live=_.war()and 1 or nil}if m.med then aB.gainCraft(h,24,4);if m.cid then a.Politics.addFame(m.cid,m.med*5)end end
local o=b('–§HMKqG–ß]')..x(bL[m.r])..(m.med and b('F+Nﬁ]')..x(ct[m.med])or'')..'.'
aV.add(o,true);a.log(b('–ê'),o)if m.job and v.S(a.hero)==m.job.cid and not a.Jobs.current and not i.unfit(h,m.job.roleId,m.job.craftId,m.job.load)then a.Jobs.current=m.job;h.job,h.jobTitle=m.job.roleId,m.job.posTitle..' ¬∑ '..(m.job.employer or'');a.err=b('–ú∆EoN&CNO“.')
elseif m.was and a.Jobs.current then
if i.unfit(h,m.was,24,a.Jobs.current.load)then a.Jobs.quit();a.err=b('ıfuHX~AEÏÓ^‘¡Z‹@.')elseif m.r>m.was then _.promote(m.r)end
end
local bg=_.war();if bg then bg.served=1 end
_.f=nil;a.screen=v.S(a.hero)and'place'or'map'local aE;for V,e in ipairs({'blind','leg','arm','eye'})do if not aE and i.has(h,e)and not h.seen1 then aE=e end end
if aE and h.pension then h.seen1=1;ar.push('maimed',{n=x(bJ[aE][1])..'.'})end
return true
end)end
end,
[33]=function(_,L,dP,b,ai,aV,a,v)
return function()local m,h=_.f,a.person;if not m or m.over then return false end
return L.tx(function()local j=m.cid or h.startCid or 1
if m.was and a.Jobs.current then a.Jobs.quit()end
_.f=nil;a.screen=v.S(a.hero)and'place'or'map'
aV.add(b('–£¡^ —ÑHB’ NO.'),true);h.mil=nil
if ai.hit((ai.sneak(48)))then a.err=b('–¢AdAyZ‹ÏANÔfWC+“FÿoˇIC≈XT.');a.Politics.addFame(j,-10)
else a.err=b('¿Q«IDV~Pf PeEN.');dP.openCase(j,b('˝’LDœ'),60,40,2)end
return true
end)end
end,
[34]=function(_,aB,b,ct,ce,k,bL,x,a,v,D)
return function()local m,h=_.f,a.person
if not m then a.screen=v.S(a.hero)and'place'or'map';return end
a.header(b('–§'),b(': ')..x(bL[m.r])..b(' ›¡‘qA')..m.n-1 ..b('  3'))k.show('front'..D(3,m.n),8,88,471,330,function()k.man(150,300,92,{coat=1,hat='cap',arms={14,44,-14,44}});k.man(208,300,88,{coat=4,hat='cap',face=-1,arms={20,56,-16,40}})
for q=0,2 do for e=0,6 do k.shape(k.oval(276+e*30+q%2*14,292-q*17,17,9,12),q==1 and 3 or 2)end end
for e=0,3 do local f=262+e*64;k.path({f,246,f+20,206});k.path({f+20,246,f,206});k.path({f-8,232,f+60,222});k.path({f-8,218,f+60,234})end
k.solid(62,224,8,76);k.box(40,252,52,48);k.shape({20,252,66,218,112,252},3)
for e=0,2 do local f=330+e*46;for g=0,3 do k.ball(f+g*5,170-g*15-e*6,7+g*3,g%2==0 and 2 or 4,6+g*2)end end
k.path({8,196,90,182,180,190,280,178,380,188,471,180})k.path({120,120,128,112,136,118,144,112,152,120});k.path({176,138,182,132,188,137,194,132,200,138})
for u=0,2 do k.path({8,301+u,471,301+u})end;k.lines(8,304,463,22,5)end)local d=322
if m.over then
d=a.wrap(m.home and b('˝PfPo√~f:WŸ~ÁFK’FRC”DO.')or b('ı^HPRG¯BœJCN p∆FAOt≈+VFÂSZ sÙ'),d,444,26,4)+8
if m.med then d=a.wrap(b('˜PjAZ*= ')..x(ct[m.med])..'.',d,444,26,2)+6 end
a.btn(8,600,464,70,b('˝'),_.home)return
end
d=a.wrap(x(ce[m.n][m.q]),d,444,26,4)+8
a.wrap(m.r>=119 and b('ıL=ANOÔSAZÒVC÷.')or b('–ßL’ A=RAQSÔCREAE€*N.'),d,444,24,2)
a.text(16,520,b('–ó ')..h.health..b(' ¬∑  ')..aB.craftLevel(h,24),448,18)a.btn(8,552,464,70,_.fighting()and b('ıLƒÃP ')or b('ı '),_.battle)if _.fighting()then return end
a.btn(8,632,464,54,b('–£Adˆ L’ y'),function()a.confirm(b('˝’LHQ?'),b('–ïÚKˆF G–ïÚ≈KˆFKOIVCj.'),_.desert,b('–£'))end)
end
end,
[35]=function(L,aB,b,a,U)
return function(cL,cP,bO,bB,db)
return{cL,function()local h=a.person
if h.cash<bO then a.err=b('¯ ')..a.dollars(bO)..'.';return end
if not a.Week.spend(cP)then return end
L.tx(function()h.cash=h.cash-bO
h.stress=U((h.stress or 0)-(bB.n or 0),0,100);h.satiety=U(h.satiety+(bB.s or 0),0,100)
h.energy=U(h.energy+(bB.e or 0),0,100);h.mood=U((h.mood or 60)+(bB.m or 0),0,100)if bB.h then aB.heal(h,bB.h)end
if db then db(h)end
a.err=a.err or b('˜JEŒÙ')end)end}end
end,
[36]=function(L,Q,b,a,v,R,U,bq,y,I,cT)
return function(e)local h,j=a.person,v.S(a.hero)local B=j and v.Cities()[j];if B and B.ghost then j,B=nil,nil end
local ad={}local function N(f)if f and#ad<7 then ad[#ad+1]=f end end
local dA=a.Week.tempo=='hard'and{b('˜ﬂs N&'),function()L.tx(function()a.Week.tempo='normal';a.weekTempo='normal'end);a.err=b('–¢LIN&VCÂwZ sÙ')end}local bX=a.Jobs.current
if e==4 then
N(dA)if B then
N(R(b('¿Ì›1  ¬∑WLi-10'),60,0,{n=10,m=6,s=-2}))N(R(b('–ë ›1  30 F$4 ¬∑WLi-18'),90,4,{n=18,m=10,s=12}))N(R(b('–ë ¬∑ 2 , $3 ¬∑  -15,  +5'),120,3,{n=15,m=8,e=5,s=-6}))
if B.class>=2 then N(R(b('–†∆N ›1  30 F$9 ¬∑WLi-14'),90,9,{n=14,m=14,s=65}))end
N(bq(b('˛ ˆ]y=B¬∑WLi-3'),'place',3))else N(R(b('¿ŸVI [›1  ¬∑WLi-7'),60,0,{n=7,m=4}))end
N(cT(b('˝@I&B¬∑WLi-12')))elseif e==3 then
if(h.rations or 0)>0 then N({b('˜—ä∆I¡Ì›∆I')..h.rations,function()a.UI.eatRation()end})end
if B then
N(R(b('˜ ¬∑ 45 , $2 ¬∑  +42'),45,2,{s=42,m=5}))
if B.class>=2 then N(R(b('–† ¬∑ 1  30 , $9 ¬∑  +65'),90,9,{s=65,m=14,n=14}))end
N(R(b('¯   ¬∑ 2  ¬∑  +25'),120,0,{s=25,n=-3},function()if Q.guest and I()-Q.guest<6 then a.person.satiety=y(0,a.person.satiety-25);a.err=b('ıf ÏCp~Ao—ç€W=RG˝ÛIAK&RAof.')else a.err=b('¯p~G–ò NÎÛECœAY’O.')end;Q.guest=I()end))
N(bq(b('˛ﬂ=Pze'),'shop'))end
N(bq(b('–ïDI„CS*@]◊ ='),'week_plan'))elseif e==2 then
N(dA)if h.napDay~=I()then N({b('¿ ¬∑ 2  ¬∑  +')..(L.cfg.napEnergy or 12),function()if not a.Week.spend(120)then return end;L.tx(function()h.napDay=I();h.energy=U(h.energy+(L.cfg.napEnergy or 12),0,100)end);a.err=b('˝BfBSzCƒ.')end})end
if B and Q.cup~=I()then N(R(b('˛ —Ñ ¬∑ 15 , $1 ¬∑  +8,  +4'),15,1,{e=8,n=-4},function()Q.cup=I()end))end
N({b('–õI»Ef'),function()a.Week.advanceTurn(1)end})
N(cT(b('˝@I&B’^@')))if j and h.housing~='own'then N(bq(b('–ñ~¡‘:^È '),'housing'))end
else
if(h.meds or 0)>0 and(h.illness or 0)>0 then N({b('¿h⁄ISDE›∆I')..h.meds,function()a.UI.takeMeds()end})end
N(bq(b('–ßtYMASÌT'),'body'))if B then N(bq(b('˛ '),'clinic'))end
if B and Q.walk~=I()then N(R(b('¿   ¬∑ 1  ¬∑  +2'),60,0,{h=2,n=4},function()Q.walk=I()end))end
N(cT(b('˝@I‘DR')))N(bq(b('¿TQ[]◊ ='),'week_plan'))end
return ad
end
end,
[37]=function(b,a)
return function(h,e)local V,eR,dg=a.Week.shelterInfo(h)if e==4 then
local l=(h.housing=='own'or h.housing=='relatives')and 8 or h.housing=='rent'and 5 or 2
return b('–ßs „Fs ÏG¿ŸC70 syEND¡MœC=@CAŒCqYVG¯IjBO ')..l..b('F+«ˆM¡*sFYFpiAh.')..(h.traits and h.traits.shell and b(' ˛È[w 2Pz@.')or'')
elseif e==3 then return b('˜€DINT[S*@G–ú@C35:^È ÏCAeCXTG¯YI—çtYX.')elseif e==2 then return b('–ëXHDIœNˇ ÈG˜fPWVC·]')..a.lower(tostring(eR))..(type(dg)=='number'and', +'..dg or'')..b('G˜@B&O M32zE56.')end
return b('–óeCNMY’OFYXFNiAdAo“˘G–†D¡Mÿ=@d:^ÈF=FN.')end
end,
[38]=function(b,bK,x,a,U,G,eL,dF,ay)
return function()local h=a.person
local e=U(a.filter or 4,1,4)a.header(b('˛^[h∆A‘'),x(bK[e])..': '..dF(h,e)..b('  100'))a.tabs({x(bK[1]),x(bK[2]),x(bK[3]),x(bK[4])})a.box(8,206,464,18);a.ink(10,208,G(460*U(dF(h,e),0,100)/100),14)
local d=a.wrap(ay(h,e),232,444,22,4)+8
a.bold(16,d,b('–ßtK f:'),448,19);d=d+27
for V,q in ipairs(eL(e))do if d+48<=700 then a.btn(8,d,464,48,q[1],q[2]);d=d+53 end end
a.bottom(a.go('hero'))end
end,
[39]=function(b,t,a,U,G,y,D)
return function(d,bZ)t.sum=U(t.sum,0,y(0,bZ))a.box(8,d,464,56);a.bold(16,d+12,a.dollars(t.sum),448,30,true)local function am(c,q,s,cL,bp)a.btn(8+c*93,d+62+q*54,s,50,cL,bp)end
local function N(g)return function()t.sum=D(bZ,t.sum*(g=='00'and 100 or 10)+(tonumber(g)or 0))end end
for q=0,2 do for c=0,2 do local g=tostring(q*3+c+1);am(c,q,89,g,N(g))end end
am(0,3,89,'0',N('0'));am(1,3,89,'00',N('00'));am(2,3,89,b('˜'),function()t.sum=G(t.sum/10)end)
am(3,0,182,b('ı¡'),function()t.sum=bZ end)am(3,1,182,b('¿'),function()t.sum=G(bZ/2)end)am(3,2,182,b('˝y⁄[D'),function()t.sum=G(bZ/10)end)am(3,3,182,b('˜'),function()t.sum=0 end)
return d+62+4*54+4
end
end,
[40]=function(L,b,aa,t,ab,a,G,y,D)
return function(j,l)local h=a.person
local V,aA=ab.ensureCityGov(j)l=G(l)if ab.mayorCid~=j or l<1 then return false,b('¯ .')end
if l>aA then return false,b('ı Î≈D„EV.')end
return L.tx(function()local ax=l/y(1,aA)ab.treasury[j]=aA-l;h.cash=h.cash+l
aa.took=aa.took+l;aa.susp=D(100,aa.susp+t.noise(aA,l))
h.stress=D(100,(h.stress or 0)+4+G(ax*14))if ax>=0.3 then ab.changeApproval(j,-G(ax*20))end
a.err=ax>=0.8 and b('ı^—ÑC‡JfISG–ëJL^&hMo¡‹YTG˝EATÒÕCO.')
or ax>=0.3 and b('–ßsXÒ RCqÊÃG–£TR qLMqQFAÈAw —çZ^”Ã.')or ax>=0.05 and b('¿HRASÌ˚sÈM—ÑÈ·+¸G–§È·oÂeCV.')
or b('¯t≈jV~G˛VÃ.')a.log(b('˛'),b('ı : ')..a.dollars(l)..'.')return true
end)end
end,
[41]=function(v)
return function(j)local cF,f,d=v.Cities()[j].country,v.xy(v.cityHex(j))local aq={}for e,B in ipairs(v.Cities())do
if B.country~=cF and not B.ghost then
local p,E=v.xy(v.cityHex(e));local M=(p-f)^2+(E-d)^2
local g=aq[B.country]if not g or M<g[2]then aq[B.country]={e,M}end
end
end
local ad={}for V,g in pairs(aq)do ad[#ad+1]=g end
table.sort(ad,function(p,E)return p[2]<E[2]or p[2]==E[2]and p[1]<E[1]end)for e=1,#ad do ad[e]=ad[e][1]end
while#ad>3 do ad[#ad]=nil end
return ad
end
end,
[42]=function(L,b,ac,aa,t,ab,F,a,v,A,G,D,b_,I)
return function(j,e,bv)local h=a.person
if ab.mayorCid~=j or v.S(a.hero)~=j then return false,b('–ë»+E^œŒEeﬁ.')end
if not v.Cities()[bv or 0]then return false,b('–ë»Àﬁ]« DNWV.')end
local bA,eE,aS=t.fare(e,j),t.chance(e),aa.took
if h.cash<bA then return false,b('¯ ')..a.dollars(bA)..'.'end
if not a.Week.spend(240)then return false,a.err end
return L.tx(function()h.cash=h.cash-bA;h.stress=D(100,(h.stress or 0)+15)local be=aS>0 and b('˛dNDœ')or b('–ëŒDE‘D')local bo,ak=120+G(D(aS,4000000)/4),aS>0 and t.term(j,aS)or 14
local cF=v.Cities()[j].country
if a.Odds.hit(eE)then
t.owe(j,aS)b_(bv)local J=ac.openCase(j,be,bo,ak,7);if a.Code.grand(j,aS)then J.grand=1 end
aa.fall(b('–ú—ç J‹≈ÍƒÃG¯BDYC‡JrIˆAA=T*.'))
ab.addFame(j,-60)if aS>0 then F.hunt={cF,aS,I()+25+A(40)}end
if a.Past then a.Past.add(b('¿wŒ BNO˘^ Îd]')..v.title(v.Cities()[bv])..', '..a.dollars(aS)..'.',true)end
a.err=b('–ìNO˘BKqG')..v.title(v.Cities()[bv])..b(':WU*eFDÊ*sXÒG˝Z*LIRFj^.')
a.log(b('¿'),a.err)a.screen='place'else
t.owe(j,aS);t.seize()local J=ac.openCase(j,be,bo,ak,3);if a.Code.grand(j,aS)then J.grand=1 end
aa.fall(b('–ú—çBÚ NO˘P∆C sXÒZ.'))
ab.addFame(j,-40)a.err=e==1 and b('¿NOO‘&RWBfKFof‹”~FCG˝@AqJFL’ A^.')
or e==2 and b('–õXËRBoRIKuHeG˝@AqJFL’ A^.')or b('˙∆ JFKËsXÒ &ÊJG˝@AqJFL’ A^.')
a.log(b('¿'),a.err)a.screen='place'end
return true
end)end
end,
[43]=function(b,t,ab,F,x,a,v,y,D,O,dG)
return function(j,l)local b8=t.given(j)local ag=y(l>=20 and 1 or 0,O(dG(j,b8+l))-O(dG(j,b8)))
if b8>0 and l<20 then ag=0 end
local eK=t.rank(j,b8)F.g[j]=b8+l
ab.addFame(j,ag)if ab.mayorCid==j then ab.changeApproval(j,D(15,O(ag/2)))end
local q=t.rank(j)if q and q~=eK then
a.log(b('–ë◊XdD'),v.title(v.Cities()[j])..': '..x(q[2])..'.')
if a.Past then a.Past.add(b('–ú˘, ')..v.title(v.Cities()[j])..': '..x(q[2])..'.')end
return ag,q
end
return ag
end
end,
[44]=function(L,a1,b,aa,t,ab,x,Y,a,v,G,y,D,O)
return function(j,aH,l)local h=a.person
l=G(l)if l<1 then return false,b('¯ .')end
if l>h.cash then return false,b('¯CQ @Œ.')end
local V,aA=ab.ensureCityGov(j)return L.tx(function()h.cash=h.cash-l
local o
if aH=='town'then
ab.treasury[j]=aA+l
if ab.mayorCid==j and aa.took>0 then
local E=D(l,aa.took);aa.susp=y(0,aa.susp-O(40*E/aa.took));aa.took=aa.took-E
o=b('˝@AÍƒrI^—ÑG–ëJLPƒ‹K¡uﬂ.')else o=b('ı Îƒ ŒE')..a.dollars(l)..'.'end
elseif aH=='poor'then
if a.Power then a.Power.honor=a.Power.honor+D(5,1+G(l/200))end
h.mood=D(100,(h.mood or 60)+D(15,3+G(l/100)));h.stress=y(0,(h.stress or 0)-D(12,2+G(l/100)))local eA=G(l/y(0.2,ab.flow(j).wage/60))o=b('˙=U QMo')..a.num(eA)..b('G˙L=I“…F D.')
else
local s=t.weeks(j,aH,l)if s>=1 then
local p=ab.acts[j]or{};ab.acts[j]=p
local n=p[aH]p[aH]={y(n and n[1]or 0,s>=26 and 2 or 1),D(104,(n and n[1]>0 and n[2]or 0)+s)}a1.refresh();Y.touch()o=b('–•QM+YF=R]')..p[aH][2]..'.'
else o=({care=b('˛~AiANOG–ìNO‘rÛ… @s.'),edu=b('˛~AwG¯B¡ ÏCˇF&ÀB÷.'),clean=b('¿Ÿ~A“G¿L…^wËÏCXw~.')})[aH]end
end
local ag,q=t.note(j,l)a.err=o..(ag>0 and b(' –ò +')..ag..'.'or'')..(q and b(' –¢LI÷]')..x(q[2])..'.'or'')a.log(b('–ú˘'),v.title(v.Cities()[j])..': '..a.dollars(l)..'. '..o)t.sum=0
return true
end)end
end,
[45]=function(b,aa,t,ab,x,Y,a,v,y,bF,bG)
return function(j,B)
local m=ab.flow(j)local dC,aA=ab.ensureCityGov(j)local dw,eS,ds=ab.cityBudgetNumbers(j)local an=Y.revenue(j)local aO=dw-y(0,an)local a3=m.people+m.firms+m.land
a.header(b('˝@Aeﬁ'),v.title(B)..b(' ›Îo')..t.short(aA))
local d=78
a.bold(16,d,b('¿hXMB=Rˆ ')..t.short(dw),448,21);d=d+32
bG(d,b('˜ , ')..bF(dC*0.6),t.short(aO*m.people/a3),a.num(m.work)..b(' RGKˆM^=s ')..a.dollars(m.wage));d=d+50
bG(d,b('˜u=h⁄F')..bF(dC*0.25),t.short(aO*m.firms/a3),b('=h⁄*')..a.num(B.firms or 0)..b('F”ﬁˆMo')..t.short(m.sales));d=d+50
bG(d,b('˜ sÚAZU'),t.short(aO*m.land/a3));d=d+28
if an>0 then bG(d,b('¿‡HAeﬁ'),t.short(an));d=d+28 end
a.line(16,d+2,464,d+2);d=d+12
a.bold(16,d,b('–£XMB=Rˆ ')..t.short(eS),448,21);d=d+32
for V,bi in ipairs(aa.LINES)do
a.card(8,d-4,464,38,function()t.mode,t.arg,t.up='line',bi[1],'flow'end)
a.text(18,d+4,x(bi[2]),270,18);a.bold(300,d+4,t.short(aa.cost(j,bi)),130,19,true);a.bold(448,d+2,'‚Ä∫',20,22)d=d+42
end
if an<0 then bG(d,b('¿‡HAeﬁ'),t.short(-an));d=d+28 end
if aa.debt>0 and ab.mayorCid==j then bG(d,b('–ó¡'),t.short(aa.debtWk or 0));d=d+28 end
a.bold(16,d+4,b('–ò€W=RA')..(ds>=0 and'+'or'')..t.short(ds),448,20)end
end,
[46]=function(b,aa,t,ab,d7,x,a,v,cN)
return function(j,B)local bi=cN(t.arg)or aa.LINES[1]local am=bi[1]a.header(x(bi[2]),v.title(B)..b(' ¬∑  ')..aa.level(j,am)..'%')
a.bold(16,80,b('ı ˆ ')..a.dollars(aa.cost(j,bi)),448,24)local d=124
if aa.cost(j,bi)==0 then d=a.wrap(b('˜f e B—çt≈QT]·Á OW ~A@A‡ÒU@.'),d,444,24)
else for e,u in ipairs(d7[am])do
local l,aR,ao=t.staff(j,am,e)a.card(8,d,464,74)a.bold(18,d+9,x(u[1]),300,20);a.bold(322,d+9,t.short(ao),140,20,true)a.text(18,d+42,l and(a.num(l)..b(' RG¬∑uE')..a.dollars(aR)..b('PW=Rˆ'))or b('ˇFB≈ˆ'),440,18)
d=d+82
end end
a.wrap(b('˜=[qQBÂeC')..a.dollars(ab.flow(j).wage)..b('PW=RˆG–£VC@FAˆ*DÒ @Ù'),d+8,444,24)end
end,
[47]=function(b,aa,t,ab,a,y,b2,aL)
return function(j,B)
local V,aA=ab.ensureCityGov(j)aA=y(0,aA)a.header(b('ı⁄I ÎÕ'),b('ÂÎ≈')..a.dollars(aA))local d=a.wrap(aa.took>0 and b('ıiÏCÚ')..a.dollars(aa.took)..'. '..b('˜ ˇ¡?')or b('˜„√? –ßs „CY[ÎÕFs ÓDC¡ Q⁄Ã.'),80,444,25,3)+8
d=b2(d,aA)local l=t.sum
local ax=l/y(1,aA)a.bold(16,d+6,l<1 and' 'or ax>=0.5 and b('–ójVMKANG–ïDIÀBQ?')or ax>=0.15 and b('–ójVMe')or ax>=0.03 and b('–úMjVT')or b('¿&LVÃP '),448,19)
a.btn(8,d+38,464,64,l>0 and b('ı ')..a.dollars(l)or b('¯ '),function()if l<1 then a.err=b('¯ .');return end
a.confirm(b('ı ')..a.dollars(l)..'?',b('˝@A…FKË≈hBG¿&Z^FE')..a.Code.threat(j,aa.took+l)..b('FBN@dCqL.'),aL(function()local a_,at=t.steal(j,l);if a_ then t.sum=0 end;return a_,at end),b('ı'))
end)end
end,
[48]=function(c1,b,t,x,a,cN,y,b2,aL)
return function(j,B)local h=a.person
local q=t.rank(j)a.header(b('¿LU»e'),b('  ')..a.dollars(h.cash)..(t.given(j)>0 and b(' ›ÏCÛ')..t.short(t.given(j))or''))
if q then a.text(16,112,b('–ìe‘O]')..x(q[2]),448,19)else a.text(16,112,b('–•&IDF&Iy⁄IÃ:^W…VC÷.'),448,19)end
local dr={}for e,T in ipairs(c1)do dr[e]=x(T[2])end
a.tabs(dr)local T=c1[a.filter]local d=a.wrap(x(T[3]),210,444,24,2)+8
d=b2(d,y(0,h.cash))local s=t.weeks(j,T[1],t.sum)if cN(T[1])and t.sum>0 then a.text(16,d+2,s>=1 and b('–•QMo=R]')..s or b('¯B·√*e —çtRFÿfES.'),448,18)end
a.btn(8,d+30,464,62,t.sum>0 and b('¿LU»')..a.dollars(t.sum)or b('¯ '),aL(function()return t.give(j,T[1],t.sum)end))end
end,
[49]=function(b,t,a,cl,y,b2)
return function(j,B)local s,h=t.arg,a.person
if not s or s.e then cl();return end
a.header(a.Great.name(s),b('  ')..a.dollars(h.cash))local d=a.wrap(b('ı[DHËDM')..a.dollars(a.Great.total(s.c,s.k))..b('ÔA@ApM¡FB[qMÂOzTR.'),80,444,25,3)+8
d=b2(d,y(0,h.cash))a.btn(8,d+20,464,64,t.sum>0 and b('˝ ')..a.dollars(t.sum)or b('¯ '),function()if t.sum<1 then a.err=b('¯ .')elseif a.Great.give(s,t.sum)then cl()end
end)end
end,
[50]=function(b,aa,t,x,a,v,ea,U,aL)
return function(j,B)
local h=a.person
a.header(b('–ë»BNO˘'),b('  ')..a.dollars(h.cash)..b(' › Îi')..t.short(aa.took))local d=78
local Z=t.havens(j)if#Z==0 then a.wrap(b('˝« DNP —çZ C≈‡JŸG–ë»Àﬁ.'),d,444,26);return end
t.to=U(t.to or 1,1,#Z)a.bold(16,d,b('˛'),448,20);d=d+30
for e,c in ipairs(Z)do
a.card(8,d,464,54,function()t.to=e end)if t.to==e then a.ink(8,d,8,54)end
a.bold(26,d+5,v.title(v.Cities()[c]),430,19);a.text(26,d+29,v.title(v.Countries()[v.Cities()[c].country]),430,16)
d=d+60
end
a.bold(16,d+4,b('˛'),448,20);d=d+34
for e,g in ipairs(ea)do
a.card(8,d,464,92,function()t.way=e end)if t.way==e then a.ink(8,d,8,92)end
local bA=t.fare(e,j)a.bold(26,d+6,x(g[1]),430,19)a.wrapAt(x(g[3]),26,d+29,430,19,2)a.text(26,d+69,b(' ')..t.chance(e)..'% ¬∑ '..(bA>0 and a.dollars(bA)or b('')),430,16)
d=d+98
end
a.btn(8,d+2,464,56,b('–ë'),function()local bv=Z[t.to]a.confirm(b('–ë?'),v.title(v.Cities()[bv])..'. '..b('–£ ')..t.chance(t.way)..b('%G˝ZPLƒ[ R]j^G–ïÚKˆF@AqL.'),aL(function()return t.flee(j,t.way,bv)end),b('–ë'))
end)end
end,
[51]=function(t,ab,Y,a,v,da,cl)
return function()local j=t.mode=='great'and t.arg and t.arg.c or(t.mode=='flow'or t.mode=='line')and(ab.mayorCid>0 and ab.mayorCid or Y.cid)or v.S(a.hero)if t.mode=='flow'and t.back and t.back[1]=='town_sum'then j=Y.cid or j end
local B=j and v.Cities()[j]
if not B or B.ghost or not da[t.mode or'']or(t.mode=='steal'or t.mode=='flee')and ab.mayorCid~=j then a.screen=a.hero and v.S(a.hero)and'place'or'map';return end
da[t.mode](j,B)if a.screen~='purse'then return end
a.bottom(function()if t.mode=='line'and t.up then t.mode,t.up=t.up,nil else cl()end end)
end
end,
[52]=function(a)
return function(a4)a4=a4 or 1
local function q(g,l)return a.roll(a4*131+17,870+g,l)end
local o=q(1,10)local aX=o<=3 and 1 or o<=7 and 2 or 3
local u=q(2,10)
local bC=u<=2 and 1868+q(3,50)or u<=8 and 1920+q(3,75)or 9999
if aX==3 then bC=bC+25 elseif aX==1 then bC=bC-15 end
local ew=not(aX==1 and a.year>=1975)return{harsh=aX,death=a.year<bC,gone=bC,life=ew,top=aX==1 and 21 or aX==2 and 25 or 30,
k=aX==1 and 0.7 or aX==2 and 1 or 1.4,board=aX==1 and 12 or aX==2 and 18 or 25}end
end,
[53]=function(ac,K,a,v,G,aY,y,D,I,O)
return function(j,be,bo,ak,en)local e=aY(be)
if e then ak=y(ak,e[2])end
local h=a.person
ak=O(ak*(1+0.25*D(4,K.terms)))if h and(h.probation or 0)>I()then ak=ak+y(10,G(ak/4));h.probation=nil end
if a.Mayor then a.Mayor.onCase(be,ak)end
local B=v.Cities()[j]local a4=B and B.country or 1
local J=ac.legalCase
if J and J.country==a4 then
if not J.charge:find(be,1,true)then J.charge=J.charge..', '..a.lower(be)end
J.fine=J.fine+bo
J.prisonDays=y(J.prisonDays,ak)+G(D(J.prisonDays,ak)/2)else
J={country=a4,cid=j,charge=be,dueDay=I()+(en or 3),fine=bo,prisonDays=ak,hasLawyer=false}
ac.legalCase=J
end
if e and e[3]==1 then J.kills=(J.kills or 0)+1 end
if e and e[3]==2 and a.Army and a.Army.war()then J.war=1 end
return J
end
end,
[54]=function(Q,ac,K,ar,a,A,aY,I)
return function(h,ak,aY,J)ac.prisonDays=ak;ac.servedDays=0
h.traits=h.traits or{};h.traits.record=true
ac.legalCase=nil
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
K.enter(ak)K.kind,K.kills,K.crime,K.co,K.day=aY,J.kills,J.charge,J.country,I()K.kill=aY=='death'and I()+90+A(60)or nil
K.app,K.beg=nil,nil
ar.push('law_said',{m=J.charge,s=aY or Q.span(ak),d=ak})
if#ar.q>1 then table.insert(ar.q,1,table.remove(ar.q))end
end
end,
[55]=function(Q,cc,b,ac,ai,K,a,ap,A,cG,ex,y,D,I,O,bk)
return function(h,aF)local J=ac.legalCase
local al=Q.law(J.country)
if ai.hit((ac.mercy(J)))then
ac.legalCase=nil;ai.xp(6)if a.Purse then a.Purse.clear()end
return bk(aF,b('˜Pf NJ]')..J.charge..b('G˜[K”~ „C≈KQ[sWB◊q.'))
end
local M=O(J.prisonDays*al.k*Q.soft(J)*(0.75+A(50)/100))local ei=Q.capital(J,al)local et=not h.probation and K.terms==0 and not(h.traits and h.traits.record)if ei and A(100)<=(al.harsh==3 and 60 or 35)*Q.soft(J)+((J.kills or 0)>=2 and 20 or 0)then cG(h,cc,'death',J);return bk(aF,b('˜uhUp~Pf ^Ld*ÎOG–ïDIsWBJw‹”OÙ'))end
if al.life and(M>al.top*ap or A(100)<=ex(J,al)*Q.soft(J))then cG(h,cc,'life',J);return bk(aF,b('¿hUp]K@dCqˆOÙ'))end
M=D(M,al.top*ap)if et and M<=90 and h.cash<J.fine then
ac.legalCase=nil;h.probation=I()+180
return bk(aF,b('¿L÷*N:^HÌUÕG¿YXBC≈KQÃF+Cw⁄.'))elseif h.cash>=J.fine and M<=21 or J.hasLawyer and M<=120 and a.roll(J.cid,I(),10)<=ac.countryLaw(J.country).courtIndep then
local l=D(h.cash,M<=21 and J.fine or J.fine+M*4)h.cash=h.cash-l;ac.legalCase=nil
return bk(aF,b('˜ NO~[N—ÑZ]')..a.dollars(l)..'.')end
cG(h,y(1,M),nil,J)bk(aF,b('¿hUp]')..Q.span(M)..b(' ˆ.'))
end
end,
[56]=function(L,Q,b,ac,ai,K,a,ap,a5,A,y,I,O)
return function(b6)local h=a.person
if K.app then return false,b('–ñJw ÏCN&R.')end
if not K.kind and I()-(K.day or-99)>31 then return false,b('–úy˘WBJwuH¡.')end
local aJ=Q.appealFee(b6)if h.cash<aJ then return false,b('¯ ')..a.dollars(aJ)..'.'end
return L.tx(function()
h.cash=h.cash-aJ;K.app=1
local l=Q.appealOdds(b6)if not ai.hit(l)then a.err=b('–ñJw &O“G–ëBN…F LZ.');a.log(b('˜'),a.err);return true end
local al=Q.law(K.co)
if K.kind=='death'and al.life then K.kind,K.kill='life',nil;a.err=b('˛IjOÚK@Õ qˆOs.');a.log(b('˜'),a.err)elseif K.kind then a5(O(al.top*ap*0.8),b('ı^W+~z«^H]')..Q.span(O(al.top*ap*0.8))..'.')
else local M=y(1,O(ac.prisonDays*(0.45+A(30)/100)));a5(M,b('ı^^N~^HG˙DJŸ]')..Q.span(M)..'.')end
return true
end)end
end,
[57]=function(L,Q,b,ac,ai,K,a,ap,a5,G,y,I)
return function()if K.beg and I()-K.beg<180 then return false,b('¿HO[TˆMNP‘XG˝*E=ˆˇŒ]').. 180-(I()-K.beg)..'.'end
return L.tx(function()K.beg=I()if not ai.hit(Q.begOdds())then a.err=b('˙V]˚–†f&@¸G–ë„CurCOŒEV.');return true end
if K.kind=='death'then K.kind,K.kill='life',nil;a.err=b('¿Z~UO:P∆EÎAK@dCqˆOÙ');a.log(b('˜'),a.err)elseif K.kind=='life'then a5(15*ap,b('¿Z~UO:P∆EK@dE‡JŸI15 V.'))
else a5(y(1,G(ac.prisonDays/2)),b('¿Z~UO]‡Q^HËNˇ¡PœÙ'))end
return true
end)end
end,
[58]=function(cc,b,ac,K,ar,a,ap,a5,A,y,I,O,bk)
return function(h,aF)if K.kind then ac.prisonDays=cc end
if K.kill then
if I()>=K.kill-1 and not K.eve and not a.noEvents then K.eve=1;ar.push('law_eve',{})end
if I()>=K.kill and not(ar.q[1]and ar.q[1].k=='law_eve')then
K.kill=nil
if A(100)<=8 then K.kind='life';bk(aF,b('¯BNVCh¡ ÀLFq[A’ Á]ÎI&@@G–¢LI—çtK@dÙ'));return end
h.alive=false;h.health=0;h.deathCause='verdict';ac.prisonDays=0
ac.checkDeathBio()return
end
end
if K.served%90==0 and K.served>0 and A(28)==1 and K.kind~='death'then
if K.kind=='life'then a5(20*ap,b('–êOD]K@dCjOÚ…˘Qˆ Xj.'))
elseif(K.kills or 0)>0 then a5(y(1,O(ac.prisonDays*0.8)),b('–êOD:^HÌDJWB⁄ˆ DIeÙ'))else a5(ac.prisonDays<ap and 1 or O(ac.prisonDays*0.6),b('–êOD:P DN≈NOFHANˇˆ.'))end
if aF then aF.stopReason=a.err end
end
end
end,
[59]=function(Q,b,K,a,ch,I)
return function()if not a.jailed()then ch();return end
a.header(b('–ñJwiA”O'),Q.left())local d=a.wrap(b('¿hUp]')..(K.crime or b(''))..'. '..(K.kind=='death'and b('˜L+[Î.')or K.kind=='life'and b('¿@dCqˆOÙ')or Q.span(K.total)..'.'),76,444,25,3)+10
local function aL(bp)return function()local a_,at=bp();if not a_ then a.err=at end end end
a.bold(16,d,b('˙JU»hUp'),448,20)local dm=not K.kind and I()-(K.day or-99)>31
d=a.wrap(K.app and b('–ñJw ÏCN&RFe*NWCL.')or dm and b('–ñJw LMuL÷*y˘G˙uH¡.')
or b('˙oKSG–£:^HÌeCœFÎI@ˆMoK@dFK@dCoH.'),d+28,444,23)+6
if not K.app and not dm then
a.btn(8,d,464,56,b('˙ÓÕ*œSM›')..a.dollars(Q.appealFee())..' ¬∑ '..Q.appealOdds()..'%',aL(function()return Q.appeal()end))
a.btn(8,d+62,464,56,b('–ó+O*›')..a.dollars(Q.appealFee(true))..' ¬∑ '..Q.appealOdds(true)..'%',aL(function()return Q.appeal(true)end));d=d+128
end
a.bold(16,d,b('¿HﬂEK~UO'),448,20)d=a.wrap(b('–ëyQdFNP‘XG¿ZˆM&@ÕCXF∆dDFœ@ÕCfAAwÊC&dO^ Nd.'),d+28,444,23)+6
a.btn(8,d,464,56,b('¯r»”OC›')..Q.begOdds()..'%',aL(Q.beg));d=d+70
a.bold(16,d,b('˝ŸHdCŸwO'),448,20)local E=Q.board()-K.served
d=a.wrap(K.kind=='death'and b('¿hUp¡Õ ÌÎAZrWCV.')or E>0 and b('˛ZrP f L’]')..Q.span(E)..'.'or b('˛Zr[&UBfPQ.'),d+28,444,23)+6
if E<=0 then a.btn(8,d,464,56,b('¿HﬂŸHd'),aL(K.parole))end
a.bottom(ch)end
end,
[60]=function(Q,b,x,a,v,ap,ch,y,D,O)
return function()local a4=v.C(a.hero)local al=Q.law(a4)a.header(b('–£YUÕ*X'),v.title(v.Countries()[a4]or{})or'')
local d=a.wrap((al.harsh==1 and b('‰√iÁG')or al.harsh==2 and b('‰√iwÕG')or b('‰√Õ^H÷G'))..(al.death and b('˜L+[ÎI∆]BDœ')..(al.harsh==1 and b('Wy„Á RU')or'')..b('F’LDEPƒ')..(al.harsh==3 and b('‹NP*ÎÕG')or'. ')or b('˜Ld*ÎAVG'))
..(al.life and b('–ïDIK@dG')or b('¿@dEVG'))..b('˜j*Y^H]')..Q.span(al.top*ap)..'.',74,444,24)+10
local j=v.S(a.hero)or 1
local bH=(a.Civic.meanWeeklyWage(v.Cities()[j])or 40)
local eN={{{'–úRS[N'},12},{{'˛NBEZZ'},270},{{'–ì¡'},500},{{'ıpÏ¡ÕWJ¡'},6*ap},{{'–£'},15*ap},{{'ı⁄AoKD'},2*ap},{{'¿XKdCR'},300},{{'˝’LDœ'},2*ap},
{{'–ö–∞–∑–Ω–∞: –≤–∑—è—Ç—å '..a.money(bH*52),'Treasury: taking '..a.money(bH*52)},Q.theft(j,bH*52)},{{'–ö–∞–∑–Ω–∞: –≤–∑—è—Ç—å '..a.money(bH*5200),'Treasury: taking '..a.money(bH*5200)},Q.theft(j,bH*5200)},}for V,q in ipairs(eN)do
a.text(16,d,x(q[1]),270,18);a.bold(290,d,'~ '..Q.span(D(al.top*ap,y(1,O(q[2]*al.k)))),182,18);a.line(14,d+25,466,d+25);d=d+30
end
a.wrap(b('ıe^Hz“CoVÍG¯y„ER^◊…ˆG¿h+OFœQFIAœNM@Œ^NˇˆG–óBNO˘*REDV]L’Wy„E ŒEqHˆFyÚOt≈K.'),d+6,444,22)
a.bottom(ch)end
end,
[61]=function(L,Q,b,ac,ai,a,I)
return function(J,d)local h=a.person
local p,E,bc=Q.range(J)a.card(8,d,464,118)a.bold(16,d+8,b('˝: ')..J.charge,444,19)a.text(16,d+36,b('˜: ')..(p>=E and Q.span(E)or Q.span(p)..' ‚Äì '..Q.span(E))..(E<=30 and b('  —Ñ ')..a.dollars(J.fine)or''),444,17)
a.text(16,d+60,bc=='death'and b('ıoL+[Î')or bc=='life'and b('ıÿK@d')or b('ı[LB≈HT'),444,17)local M=J.dueDay-I()
a.text(16,d+86,J.absent and b('ŸÏ@iqdFZWR')or M>0 and b('  ')..M..b(' .')or b('  ¡'),444,17)d=d+126
if not J.hasLawyer then
local function di(b6)return function()
local l=Q.fee(J,b6)if h.cash<l then a.err=b('¯ ')..a.dollars(l)..'.';return end
L.tx(function()h.cash=h.cash-l;J.hasLawyer=true;J.star=b6 and 1 or nil end)end end
a.btn(8,d,228,58,b('–êœSM›')..a.money(Q.fee(J)),di());a.btn(244,d,228,58,b('–ò∆Õ*›')..a.money(Q.fee(J,true)),di(true))
else a.text(16,d+16,J.star and b('–ó+O*œSM€MH.')or b('–êœSM&UT[Ìf=Oˆ.'),448,18)end
d=d+64
if ac.defend and not J.speech then a.btn(8,d,464,58,b('¿X&UﬂIjZ ›2 '),ac.defend);d=d+66 end
local ez,eC=ac.mercy(J);a.text(16,d,b('˙ˆ: ')..ez..b('  100 ¬∑ ')..ai.why(eC,2),448,15)return d+24
end
end,
[62]=function(a1,dQ,b,i,aV,ar,x,a,v,aW,ed,cK,bb,eV)
return function(s)s.e=a.year;ed(s)if s.me>=25 then s.nm=a.person.name;cK(s.c,25);eV(a.person,20,-15);if aV then aV.add(b('˝‡H@]')..x(aW[s.k][1])..', '..bb(s.c)..b('G¯BTC…C.'))end end
a.log(b('ıRS[DHS'),i.name(s)..', '..bb(s.c)..b(']&Ê€G–¢LIyI')..x(aW[s.k][3])..'.')dQ.news=i.name(s)..': '..bb(s.c);a.layerKey=nil;a1.refresh()if v.S(a.hero)==s.c then ar.push('gw_open',{n=x(aW[s.k][1]),c=s.c})end
end
end,
[63]=function(L,aB,b,ar,x,a,v,aW,aN,A,I,cS,bb)
return function(s)local h=a.person
if v.S(a.hero)~=s.c then a.err=b('˜HËÂeC')..bb(s.c)..'.';return false end
if s.day==I()then a.err=b('˜@BÏC&N&+.');return false end
if h.energy<30 then a.err=b('¯Ïÿ30 XHD.');return false end
if not aN.spend(300)then return false end
return L.tx(function()s.day=I();h.energy=h.energy-26;local aR=6+v.Cities()[s.c].class;h.cash=h.cash+aR;s.me=s.me+1;aB.gainCraft(h,4,1)
a.err=b('˜  : +')..a.dollars(aR)..'. '..x(({{'ıiK~ADE@˘»Á*AXPƒ“]K O^J ¡.'},{'¿HNWhUJ^Y˘C∆EKr.'},{'˜ yUPÿŸ=O*eG˙  R¡.'}})[A(3)])
cS(s,1.5);if A(5)==1 then ar.push('gw_'..({'find','risk','song'})[A(3)],{c=s.c,n=x(aW[s.k][1])})end
return true
end)end
end,
[64]=function(L,P,b,i,a,cK,cS)
return function(j,e)local h=a.person
local ey=a.Politics and a.Politics.mayorCid==j
if#P.list>0 then for V,s in ipairs(P.list)do if s.c==j and not s.e then a.err=b('–ìe ÏCDHTG˝CRÁCDHAN ÈWCKV.');return false end end end
if not ey and a.Politics and a.Politics.getFame(j)<25 then a.err=b('ıfPˆF√BMQ:WÏo∆dDI25.');return false end
if h.cash<i.COST then a.err=b('¿HMAL÷Pd]')..a.dollars(i.COST)..'.';return false end
return L.tx(function()h.cash=h.cash-i.COST;local s=i.start(j,e,true);s.me=15;cS(s,12);cK(j,8);a.err=b('–ßL¡uh“G¿L÷*YÌq~A÷.');return true end)end
end,
[65]=function(P,b,i,d1,x,a,v,aW,G,D,cm,I,eH,bb)
return function()
local j,h=v.S(a.hero),a.person
if j and v.Cities()[j].ghost then j=nil end
a.header(b('ıRÁCDHÁ'),b('€Ft‡¡ÃWBS'))for e,s in ipairs({'dam','light','crane','mast','star','stat','park'})do i.sign(s,42+(e-1)*66,122,eH)end
a.ink(8,140,464,2)a.tabs({b('–òMAD⁄'),b('¿')})if i.sel and P.list[i.sel]then
local s=P.list[i.sel]a.bold(16,212,i.name(s),448,22);a.text(16,242,bb(s.c)..(s.e and b(' ›&ÊtÂ')..s.e or b(' ¬∑WQEÂ')..s.y),448,18)
a.bar(272,b('–ì'),s.e and 100 or D(99,G(s.p/cm(s)*100)),100)local d=a.wrap(b('˝¡: ')..x(aW[s.k][3])..b('Ô[DHS]')..a.Purse.short(i.total(s.c,s.k))..b('ÔP◊ ')..s.me..(s.me>=25 and b('G–ò[ oTÙ')or b('  25Fwi[KJEoT.')),306,444,26)+10
if not s.e then
a.btn(8,d,464,60,b('˙N&»@ ›5 '),function()i.work(s)end)a.btn(8,d+68,464,60,b('˝»@ŒWBDHÀ'),function()a.Purse.go('great',s)end)end
a.btn(8,d+136,464,60,b('¿Î»oS'),function()a.sel,a.center,a.layerKey=s.h,s.h,nil;a.screen='map'end)
a.bottom(function()i.sel=nil end);return
end
if a.filter==1 then
if#P.list==0 then a.wrap(b('¿ËOtOŒER√E≈DHTG–†P X-BB·√CL¡[DN+FBÿ=ﬂjZ.'),220,444,26)end
local p,E=a.pager(620,#P.list,6)for e=p,E do local s=P.list[#P.list+1-e];local d=208+(e-p)*67
a.card(8,d,464,61,function()i.sel=#P.list+1-e end)a.bold(20,d+7,i.name(s),440,19);a.text(20,d+34,bb(s.c)..' ¬∑ '..(s.e and b(' ')..s.e or b('&UEo')..D(99,G(s.p/cm(s)*100))..'%'),440,17)end
elseif not j then a.wrap(b('¿=◊»+EeFBŒEyIV.'),220,444,26)else
local d=a.wrap(bb(j)..b('G–ßLAAKi◊…VC÷]$600G˜j DHÀ ◊…ˆMe‹DNoX-hG–ëDFyÚKQ.'),210,444,24)+6
i.c=i.c and i.c.d==I()and i.c.i==j and i.c.n==#P.list and i.c or(function()local ae={};for V,e in ipairs(d1)do if i.fits(j,e)then ae[#ae+1]=e end end;return{d=I(),i=j,n=#P.list,l=ae}end)()for V,e in ipairs(i.c.l)do if d<650 then a.btn(8,d,464,44,x(aW[e][1]),function()
a.confirm(x(aW[e][1])..'?',b('–ìe —çtﬁD]')..x(aW[e][3])..b('Ô[DHËDM')..a.Purse.short(i.total(j,e))..b('G˜Pf BLA')..a.dollars(i.COST)..'.',function()if i.propose(j,e)then i.sel=#P.list end end,b('¿'))end);d=d+49 end end
end
a.bottom(a.back)end
end,
[66]=function(b,a,v,A)
return function()local ae,bN,b5,aj={},nil,nil,0
for e,B in ipairs(v.Cities())do if not B.ghost then ae[#ae+1]=e;aj=aj+B.pop;if not bN or B.pop>v.Cities()[bN].pop then bN=e end;if not b5 or B.pop<v.Cities()[b5].pop then b5=e end end end
local function cR(e)return v.title(v.Cities()[e])end
local g=A(6)if g==1 then return b('˜jC„C∆EoS]')..cR(bN)..', '..a.num(v.Cities()[bN].pop)..b(' .')end
if g==2 then return cR(b5)..b(']yIMŒE')..a.num(v.Cities()[b5].pop)..b(' RUFAC+ˆF[—çtwS.')end
if g==3 then local l=v.country(a.hero);local c=0;for V,e in ipairs(l.ids)do if a.Prison.has(e)then c=c+1 end end;return b('–¢ˆsPP*DN]')..c..b('G˙DJÕCeB&NˆMŸÏ¡Õ ﬁ.')end
if g==4 then return b('ıE¡ —çZ CM')..a.num(aj)..b(' RUÔiX  O.')end
local p=ae[A(#ae)];local B=v.Cities()[p]if g==5 and B.now>0 then return cR(p)..b('^◊TÃPMs]')..a.lower(v.product(B,1))..'.'end
local l=0;for V in pairs(a.Doom.hits())do l=l+1 end
return l>0 and b('–ìeUFL „ˆ =WB…*j⁄]')..l..'.'or b('˜·hAUp⁄:^jCÍÕChViMÂVFÿo=ˆˇ*@.')
end
end,
[67]=function(L,aB,b,i,F,a,A,G,D)
return function(r,eB)local p,h,bh=F.a[r],a.person,i.fee()if not bh then a.err=b('˙ˆBELB≈‡QÃ.');return false end
local dv=p.p*(1+bh/1000)local n=F.own[r]or{n=0,b=0}local l=D(G(D(eB,h.cash)*100/dv),G(800000/p.p)-n.n)
if l<1 then a.err=b('¯CQ ﬁCoXƒF~AD„EjWC”ﬁ.');return false end
return L.tx(function()local c=D(h.cash,math.ceil(l*dv/100));h.cash=h.cash-c;n.n=n.n+l;n.b=n.b+c;F.own[r]=n
a.err=b('˛: ')..l..b(' .  ')..a.dollars(c)..'.';aB.gainCraft(h,11,A(4)==1 and 1 or 0);return true
end)end
end,
[68]=function(L,b,i,F,a,G,y,O)
return function(r,ax)local p,h,n,bh=F.a[r],a.person,F.own[r],i.fee()if not bh or not n or n.n<1 then a.err=b('¿H»fWR.');return false end
return L.tx(function()local l=ax and y(1,G(n.n*ax))or n.n;local aO=G(l*p.p*(1-bh/1000)/100);local a3=O(n.b*l/n.n)h.cash=h.cash+aO;n.n=n.n-l;n.b=n.b-a3;if n.n<1 then F.own[r]=nil end
a.err=b('¿HﬁÿB')..a.dollars(aO)..(aO>=a3 and b('FhÓI')or b('FÓ€Ì'))..a.dollars(math.abs(aO-a3))..'.';return true
end)end
end,
[69]=function(L,b,i,F,a,O)
return function(m,cp)local s=i.worth(m)if m.illegal then a.err=b('¿XKÕ*˘WBWCL.');return false end
if s<5000 then a.err=b('–ëBL¡MREM$5000ÔC o')..a.dollars(s)..'.';return false end
local g=F.ipo[m.id]or{s=0,m=60}if g.s+cp>80 then a.err=b('–ë„C80%uH»R.');return false end
return L.tx(function()local aO=O(s*cp/100*0.92);a.person.cash=a.person.cash+aO;g.s=g.s+cp;F.ipo[m.id]=g
a.err=b('ıÌN¡ÃÔj ')..a.dollars(aO)..'.'a.log(b('–ë'),m.name..b(']”ﬁÿ˘*')..g.s..'%.');if a.Past and g.s==cp then a.Past.add(m.name..b('PEo.'),true)end;return true
end)end
end,
[70]=function(b,i,F,a,v,cw,cA,cB,G,I,bF)
return function(r)local p,h,bh,n=F.a[r],a.person,i.fee(),F.own[r]a.header(i.name(p),cw(p))a.bold(16,82,cA(p.p),200,28);a.text(230,90,b(' ˘ ')..bF(p),230,18)a.box(14,124,452,130);cB(p,20,132,440,114)a.text(16,264,n and(b('–£  ')..n.n..b(' .  ')..a.dollars(G(n.n*p.p/100))..b('Fq◊@E')..a.dollars(n.b))or b('–£Pf ·ÁWV'),448,18)
a.text(16,290,bh and b('˛Zr[LB')..bh/10 ..'%'or b('–ëBÂ„ eﬁG˙ˆB≈pUQ.'),448,17)local d=318
if p.k=='co'then d=a.wrap(i.seen(p),d,444,24,3)+6
a.btn(8,406,228,50,b('¿Ÿ&VIqX ›2 '),function()i.look(r)end)if p.x and p.r==0 and p.s and I()-p.s<=120 then a.btn(244,406,228,50,b('–†fÎ»V'),function()i.expose(r)end)else a.btn(244,406,228,50,b('–ìC—çtoS'),function()local c=v.cityHex(p.c);a.center,a.sel,a.layerKey=c,c,nil;a.screen='map'end)end
end
for e,at in ipairs({25,100,500})do a.btn(8+(e-1)*156,470,152,54,b('¯ ')..a.dollars(at),function()i.buy(r,at)end)end
a.btn(8,530,464,50,b('˛ﬂo¡]')..a.dollars(h.cash),function()a.confirm(b('ı ¡?'),b('–ïDIAQﬂB~¡  sFKË≈”ﬁTÙ'),function()i.buy(r,h.cash)end,b('˛'))end)
if n then a.btn(8,590,228,54,b('¿H»KUƒ'),function()i.sell(r,0.5)end);a.btn(244,590,228,54,b('¿H»¡'),function()i.sell(r)end)end
a.bottom(function()F.i=nil end)end
end,
[71]=function(b,i,F,a,cw,cA,cB,em,es,G,I,bF,O)
return function()es()if F.i and F.a[F.i]then return em(F.i)end
a.header(b('–ë'),b('˘FqFJˆ·'))local ao=0;for r,n in pairs(F.own)do if F.a[r]then ao=ao+G(n.n*F.a[r].p/100)end end
a.bold(16,80,b('ıAADM')..a.dollars(ao),448,20)
a.tabs({b('–¢'),b('–ú'),b('˜ ')})if a.filter==3 then
local p,E=a.pager(628,#a.Biz.firms,3);local d=204
if#a.Biz.firms==0 then a.wrap(b('˛BPf  qX ~AFDIŒEÿ”»ˆG˝@ANFQEhÓˆuh¡[RTÃFB„CKUi&»fd]Y⁄.'),220,444,26)end
for e=p,E do local m=a.Biz.firms[e];local g=F.ipo[m.id]a.card(8,d,464,130);a.bold(20,d+8,m.name,440,19)a.text(20,d+36,b('˝REDM')..a.dollars(i.worth(m))..(g and b(' ¬∑  ˘ ')..g.s..b('% ¬∑WDHOC')..g.m or''),440,17)
for H,o in ipairs({10,25,40})do a.btn(16+(H-1)*112,d+70,106,50,o..'%',function()a.confirm(b('¿H»˘]')..o..'%?',b('ı ')..a.dollars(O(i.worth(m)*o/100*0.92))..b('G–≠BDIhÓÚ Xﬂˆ SˆW=Rˆ.'),function()i.issue(m,o)end,b('ı'))end)end
if g then a.btn(352,d+70,112,50,b('ı'),function()a.confirm(b('ıÀﬂ˘?'),a.dollars(O(i.worth(m)*g.s/100*1.1))..'.',function()i.buyback(m)end,b('ı'))end)end
d=d+138 end
a.bottom(a.back);return
end
local Z={}for r,p in ipairs(F.a)do if a.filter==1 or F.own[r]then Z[#Z+1]=r end end
if#Z==0 then a.wrap(b('–ë‘ËVG˜jCK√Õ]ŸﬁD@Õ*q¡.'),220,444,26)end
local p,E=a.pager(628,#Z,6)
for e=p,E do local r=Z[e];local g=F.a[r];local d=200+(e-p)*66
a.card(8,d,464,61,function()F.i=r end)a.bold(18,d+7,i.name(g),250,18);a.text(18,d+34,F.own[r]and b('  ')..F.own[r].n..' ¬∑ '..a.dollars(G(F.own[r].n*g.p/100))or cw(g),262,15)
cB(g,286,d+10,76,40);a.bold(374,d+8,cA(g.p),94,17);a.text(374,d+34,bF(g),90,16)end
if F.news and I()-F.news.d<14 then a.text(16,602,F.news.s,448,16)end
a.bottom(a.back)end
end,
[72]=function(dM,a1,b,i,cu,Y,a,v,U,bP,D,eT)
return function(j,n,z,l)local B,u,g=v.Cities()[j],nil,n.q or 8
l=l or bP(n.g);u=a1.econState(B).id
local aU,dI,ay=78,2,nil
local function N(M,eO,eq)aU=aU+M;if-M>dI then dI,ay=-M,b(eO,eq)end end
N(i.level(n,z)[3],'—Ü–µ–Ω–∞ –æ—Ç–ø—É–≥–∏–≤–∞–µ—Ç','the price scares people')if g>=8 then N(D(8,(g-7)*3))else N((g-8)*6,'–∑–¥–∞–Ω–∏–µ –≤–µ—Ç—à–∞–µ—Ç','the building is run down')end
if u=='boom'then N(z==1 and 5 or 9)elseif u=='decline'then N(({-6,-15,-24,-12,-19,-14,-22})[z],'–≤ –≥–æ—Ä–æ–¥–µ —Å–ø–∞–¥','the town is in decline')end
local dt=eT(j,z)-(B.class or 1)*dM[z]if dt>0 then N(-D(45,dt*(z==1 and 2 or 5)),'—Å—Ç–æ–ª—å–∫–æ –≥–æ—Ä–æ–¥—É –Ω–µ –Ω—É–∂–Ω–æ','more than the town needs')end
local r=i.where(j,n);local a6=r and Y.address(j,r)or 1
if z==1 then N(6)elseif z~=6 then N(a6>=1.2 and 4 or a6>1 and 0 or-9,'–º–µ—Å—Ç–æ –≥–ª—É—Ö–æ–µ','an out-of-the-way place')end
if z==7 then N(({-12,-12,-6,0,5,9,11,11,5,0,-8,-5})[a.current()]or 0,'–Ω–µ —Å–µ–∑–æ–Ω','out of season')end
if(l[6]or 0)>0 and(z==1 or z==7)then N(-14,'–≤–Ω–∏–∑—É –≥—Ä–µ–º—è—Ç —Å—Ç–∞–Ω–∫–∏','machines rattle below')end
if n.add then N(-8,'–Ω–∞–≤–µ—Ä—Ö—É —Å—Ç—Ä–æ–π–∫–∞','building work above')end
if z~=1 and not n.mg and n.k~='home'and(i.needsMan(n)or v.S(a.hero)~=j)then N(-24,'–Ω–µ–∫–æ–º—É –≤–µ—Å—Ç–∏ –¥–µ–ª–∞','nobody runs the place')end
if n.mg then N(cu[n.mg.t][3])end
return U(aU,5,100),ay
end
end,
[73]=function(b,dW,i,a,U,bP,G,y,D,O)
return function(j,n,h)local l,w,aj,ao=bP(n.g),n.z or{},0,0
for z=1,7 do
if l[z]then
local aU,bj=i.fill(j,n,z,l),w[z]or(n.z and 10)or n.oc or 70
local M=aU-bj
w[z]=U(bj+(M>0 and D(M,y(2,G(M/6)))or y(M,-y(2,G(-M/5)))),0,100)aj=aj+l[z];ao=ao+w[z]*l[z]else w[z]=nil end
end
n.z=w;n.oc=aj>0 and O(ao/aj)or 0
if a.Scene.dice(40)==1 then n.q=y(1,(n.q or 8)-1);if n.q==4 then a.log(b('˝'),i.name(n)..b(']¡MÊF~˘PpQG¯Ï@ sÈ.'))end end
local at=n.mg
if not at then return end
if at.t>=2 and(n.q or 8)<=7 then local c=i.fixCost(j,n);if h.cash>=c*2 then h.cash=h.cash-c;n.q=10;a.log(b('˝'),i.name(n)..b(']Nˆˇ*KO Ê‹hJ^¡F')..a.dollars(c)..'.')end end
if at.t==1 and a.Scene.dice(45)==1 then local c=y(5,O(y(0,i.income(j,n))*2));h.cash=h.cash-D(y(0,h.cash),c);a.log(b('˝'),i.name(n)..b(':P SC≈Q ')..a.dollars(c)..b('G˜e UpTFt.'))end
if at.t==3 and G((a.elapsed or 0)/7)%4==0 then
n.pr=n.pr or{}for z=1,7 do if l[z]then
local aq,bc=0,-1
for e=-1,1 do n.pr[z]=e;local S=dW[e][2]*i.fill(j,n,z,l);if S>bc then aq,bc=e,S end end
n.pr[z]=aq
end end
end
end
end,
[74]=function(L,b,i,cv,Y,a,O)
return function(j,r,m,e,z,aj)local T,n=i.grid(j,r)if not T or not T[m]then return false end
if not i.fit(j,z)then a.err=b('˝[—ç€Ee^“Z J.');return false end
if z==6 and m>1 then a.err=b('˜·ADM„EoLZ —ç·Ù');return false end
local l,bs=0,0
for g,q in ipairs(T)do for H,f in ipairs(q)do local dj=g==m and(aj or H==e);if dj and math.abs(f)~=z then l=l+1 end;if f==cv and not dj then bs=bs+1 end end end
if l==0 then return false end
if n.k=='home'and bs==0 then a.err=b('˙ƒ ZQ ‡C:PiM¡Ù');return false end
local aJ=l*i.fitCost(j,z,n)if a.person.cash<aJ then a.err=b('¯ ')..a.dollars(aJ)..'.';return false end
return L.tx(function()a.person.cash=a.person.cash-aJ
for H=1,3 do if aj or H==e then if math.abs(T[m][H])~=z then T[m][H]=-z end end end
n.c=(n.c or 0)+O(aJ/2);Y.touch();return true
end)end
end,
[75]=function(cv,a,cW)
return function(f,d,s,C,z,eY)a.box(f,d,s,C)local p=math.abs(z)if z<0 then for g=1,5 do a.line(f+g*22,d+C,f+g*22+18,d)end;a.cut(f+6,d+C/2-13,s-12,26)elseif p==1 or p==7 or p==cv then for g=0,2 do a.box(f+16+g*42,d+6,22,15);a.line(f+27+g*42,d+6,f+27+g*42,d+21)end
elseif p==5 then a.box(f+8,d+5,s-16,16);for g=1,7 do a.line(f+8+g*16,d+5,f+8+g*16,d+21)end
elseif p==6 then for g=0,3 do a.line(f+10+g*32,d+21,f+10+g*32,d+6);a.line(f+10+g*32,d+6,f+42+g*32,d+21)end
elseif p<8 then for g=0,7 do if g%2==0 then a.ink(f+8+g*16,d+5,16,8)else a.box(f+8+g*16,d+5,17,8)end end;a.line(f+8,d+21,f+s-8,d+21)end
a.text(f+3,d+C-25,cW(p),s-6,16,true)end
end,
[76]=function(b,i,x,d9,a,v,ej,G,D)
return function()local j,r=i.at and i.at[1],i.at and i.at[2]local T,n=nil,nil
if j then T,n=i.grid(j,r)end
if not T then a.screen='town';return end
i.f=D(i.f or 1,#T)a.header(n.k=='home'and b('˜œ*ZuE—ç·j')or n.k=='rent'and b('˝XÕ*Z')or i.name(n),v.title(v.Cities()[j])..b(' ›B=Rˆ ')..a.dollars(i.income(j,n)))
local C=58;local bc=96+(5-#T)*C/2
a.ink(16,bc-8,448,5)for m=#T,1,-1 do local d=bc+(#T-m)*C
for e=1,3 do local f=20+(e-1)*147
ej(f,d,146,C,T[m][e],m==1)if i.f==m and(i.all or i.k==e)then a.box(f+2,d+2,142,C-4);a.box(f+3,d+3,140,C-6)end
a.hit(f,d,146,C,function()if i.f==m and i.k==e then i.all=not i.all end;i.f,i.k=m,e end,b('–≠ ')..m)
end
end
a.ink(6,bc+#T*C,468,4)a.text(16,398,(i.all and b('–≠ ')..i.f or b('–≠ ')..i.f..b('FZQB')..i.k)..b('G¿UpdC+Q:PyI—ç· ~AZQ.'),448,16)for z=1,8 do local f,d=8+(z-1)%2*236,424+G((z-1)/2)*50
a.btn(f,d,228,45,x(d9[z][1])..' ¬∑ '..a.dollars(i.fitCost(j,z,n)*(i.all and 3 or 1)),function()i.set(j,r,i.f,i.k,z,i.all)end)end
local p=n.add
a.btn(8,628,228,50,p and p.ct and b('˜HM—ç·]')..p.w..b(' ')or p and b('–≠:  ˆ')or#T>=i.maxFloors(j)and b('ıC≈Nˆ')or b('–≠· ›YE')..a.dollars(i.floorCost(j,T,n)),function()i.addFloor(j,r)end)
a.btn(244,628,228,50,b('˝X‹~˘'),function()a.screen='lets'end)a.bottom(function()a.screen='town'end)end
end,
[77]=function(L,a1,b,i,x,Y,a,v,bP,y,D,O,cW)
return function()local j,r=i.at and i.at[1],i.at and i.at[2]local T,n=nil,nil
if j then T,n=i.grid(j,r)end
if not T then a.screen='town';return end
local B,l,g=v.Cities()[j],bP(T),n.q or 8
local eu,aR=i.keep(j,n,l)a.header(i.name(n),b(' ˆ ')..a.dollars(i.income(j,n))..b('FNXiÏC÷@'))local d,cJ=70,0;for z=1,7 do if l[z]then cJ=cJ+1 end end
local cU=cJ<=5
for z=1,7 do if l[z]then
local bj,aQ=i.busy(n,z),i.level(n,z)local aU,ay=i.fill(j,n,z,l)local C,er=cU and 78 or 56,i.figure(z,l[z],bj)local b_=aU>bj+1 and b('¡')or aU<bj-1 and b('')or nil
ay=ay and aU<80 and ay or nil
a.card(8,d,464,C)a.bold(18,d+4,cW(z)..' ¬∑ '..a.dollars(O(i.take1(j,n,z,aQ[2]*bj/100,l))),318,18)
a.text(18,d+29,b(' ')..bj..'% ¬∑ '..er..(not cU and ay and' ¬∑ '..ay or''),318,16)if cU then a.text(18,d+51,(b_ and(b_..(ay and', 'or''))or'')..(ay or not b_ and b('¡^K√d')or''),318,16)end
a.btn(342,d+5,124,46,b('˘ ')..x(aQ[1]),function()L.tx(function()
local e=n.pr and n.pr[z]or n.rl or 0;n.pr=n.pr or{};if n.rl then for f=1,7 do n.pr[f]=n.pr[f]or n.rl end;n.rl=nil end
n.pr[z]=e==1 and-1 or e+1;return true end)end)d=d+C+4
end end
if d==70 then d=a.wrap(b('¿ËCZQiDG–†TFtyIVFosC—ç·.'),80,444,24)+8 end
local a6,u=O((Y.address(j,r)-1)*100),a1.econState(B).id
d=a.wrap(b('–¢SFpOFJ]')..a.dollars(eu)..(aR>0 and b(', ˆˇ: ')..a.dollars(aR)or'')..b('G¿QTCABDCZQG')..(a6>0 and b('–¶ ¡ +')..a6..'%'or b('–ú∆EoN'))..b('FÂeC')..(u=='boom'and b('—ä¡')or u=='decline'and b('')or b('wÕCs@'))..'.',d+2,448,20,3)+6
d=D(y(d,500),566)local at=n.mg
a.btn(8,d,228,52,at and at.n or i.needsMan(n)and b('¯ ˆˇ')or b('¯Ò⁄INˆˇŒ'),function()a.screen='letsman'end)a.btn(244,d,228,52,b('–ó ')..g..'/10'..(g<10 and b(' ›sÈM')..a.dollars(i.fixCost(j,n))or''),function()i.fix(j,r)end)
if n.k~='home'then
local S=i.value(j,r)a.text(16,d+58,b('ı ')..a.dollars(n.c or 0)..b('G¿YdCA√CeCD.'),448,16)if not n.add and d+80+46<=694 then a.btn(8,d+80,464,46,b('¿H»›')..a.dollars(S),function()Y.askSell(j,r)end)end
end
a.bottom(function()a.screen='block'end)end
end,
[78]=function(b,i,cu,x,a)
return function()local j,r=i.at and i.at[1],i.at and i.at[2]local T,n=nil,nil
if j then T,n=i.grid(j,r)end
if not T then a.screen='town';return end
a.header(b('–£ˆˇ'),i.name(n))local d=a.wrap(b('–ë„C¡ pU Z+MXZWCKƒFB√BfW ÂeFAXdG–ñ~¡^NVÃ^j.'),74,444,23)+8
for B,M in ipairs(cu)do
a.card(8,d,464,122)a.bold(18,d+6,i.man(j,r,B),310,20)a.text(18,d+33,x(M[1])..' ¬∑ '..a.dollars(i.manPay(j,B))..b('PW=Rˆ'),310,17)a.wrap(x(M[4]),d+60,440,21,2)if n.mg and n.mg.t==B then a.text(340,d+16,b(''),124,18,true)
else a.btn(340,d+6,124,46,b('¯'),function()i.hire(j,r,B);a.screen='lets'end)end
d=d+128
end
if n.mg then a.btn(8,d+4,464,54,b('–£'),function()i.hire(j,r,nil);a.screen='lets'end)end
a.bottom(function()a.screen='lets'end)
end
end,
[79]=function(dV,b,dY,i,x,Y,a)
return function()local j,r=i.at and i.at[1],i.at and i.at[2]local n=j and Y.own[j]and Y.own[j][r]if not n or n.k~='lot'then a.screen='town';return end
a.header(b('–ßtKDHT'),b('KZP¡ ÿL∆HﬂE—ç·j'))for g,M in ipairs(dY)do local dc=M[1]:sub(1,2)~='g:'or i.fit(j,dV[M[1]:sub(3)])a.btn(8,76+(g-1)*60,464,54,x(M[2])..(dc and b(' ¬∑  ')..a.dollars(a.Works.usual(j,a.Works.plan(j,r,'build',M[1],'me')))or b(' ›e J')),function()
if not dc then a.err=b('˝[—ç€Ee^“Z J.');return end
local a_,at=Y.canBuild(j,r,M[1]);if a_ then a.Works.tender(a.Works.plan(j,r,'build',M[1],'me'))else a.err=at end end)end
a.btn(8,562,464,54,b('‰X ~A◊S:^œ¡zREy'),function()i.want={j,r};a.open('business',2)end)
a.wrap(b('‰X ND¡M˘jAoŸ=O DS.'),626,444,22,2)a.bottom(function()a.screen='town'end)end
end,
[80]=function(a1,Y,ec,G,I,dz)
return function(j)local ad,aT,a7={},{},Y.plan(j)for e,C in ipairs(ec(j))do
local o=dz(j*7+C.tp,953+G(I()/28),a7.n)for H=0,a7.n-1 do local r=(o+H*5-1)%a7.n+1;if not aT[r]and a7[r].t=='house'and not(Y.own[j]or{})[r]then aT[r]=C;C.at=r;break end end
end
for r=1,a7.n do local n=a7[r];if n.t=='obj'and a1.private(n.k)and dz(j*19+r,954+G(I()/56),5)==1 then aT[r]=true;ad[#ad+1]=r end end
return aT,ad
end
end,
[81]=function(i,Y,a,v,y,O)
return function(g)local n,j,r=g.o,g.cid,g.i
local C=i.notice(j)[r]if type(C)=='table'then return C.price end
if n.t=='obj'then return a.Power.buyPrice(j,r)end
local l=Y.landPrice(j,r)
if l then return y(10,O(l*(n.t=='house'and 1.6 or 1)))end
local ck=a.Items.homePrice(v.Cities()[j])or 400
return y(10,O(Y.land(j,r)+ck*(n.t=='bank'and 3 or n.t=='club'and 1.6 or n.t=='church'and 1.4 or n.t=='own'and(n.o.k=='clear'and 0 or 0.7)or 0.3)))
end
end,
[82]=function(L,b,i,a,aN,eb,bY,bt,a8)
return function(g,l)if a8(g)then return false end
if a.person.cash<l then a.err=b('–£PfW ·Áz@Œ.');return false end
if not aN.spend(20)then return false end
return L.tx(function()local cm=i.least(g);local q=l/cm
if q>=1 then
eb(g,l);a.Odds.xp(8);i.line=q>=1.6 and b('–†Ë”ƒfINFsPiUp~G˚˜f@G˜ŒXG˜f¸G˛VÃFÿÓEÙ')
or g.town and b('˚˜U ≈ ”G–Ø‹∆IUV¸G¿Hﬁ¡MB')..a.dollars(l)..'.'or b('˝YCYOFG˚–õdG¿Hj B')..a.dollars(l)..b('¬ª.')
return true
end
g.deal.t=(g.deal.t or 0)+1;bY(g)local aZ=(a.Odds.s(5)>=7 and 4 or 3)-g.deal.t
if q<0.4 then aZ=aZ-1;g.deal.t=g.deal.t+1 end
i.line=q<0.4 and b('–ìHÁ^G˚–óB—çt[”jPj «À MÍG˙ƒ¸.')or q<0.75 and b('˚–úJÔipVyI~Ae…Vy?¸')or b('–†ËKƒfIuL‹‡ÒU~fG˚¿G–ïˇ¡Wsd¸.')
if aZ<=0 then g.deal.t=0;bt(g,10);i.line=i.line..b(' –†Up √@WBy⁄I.')else i.line=i.line..b(' –úÿ+»ˇ¡ N]')..aZ..'.'end
return true
end)end
end,
[83]=function(L,b,i,a,aN,A,bY,D,I,bt,a8)
return function(g)if a8(g)then return false end
if g.deal.day==I()then a.err=b('˜ŒX[ÏCUhJG‰N.');return false end
if(g.deal.m or 0)>=45 then a.err=b('–£D»„CÀﬁG¯UTC.');return false end
if not aN.spend(60)then return false end
return L.tx(function()g.deal.day=I();bY(g)if a.Odds.hit(i.coaxOdds(g))then g.deal.m=D(45,(g.deal.m or 0)+15);a.Odds.grow(5,2);a.Odds.xp(4);i.line=g.town and b('˚–ìe‹NBƒ@ F&p*V¡Mp¸G–¢LIo˘@‘&MÙ')or b('˚–ó+VFB≈XZ MANBR¸G–¢LIfT[Ao@C@.')
else i.line=({b('˚˛NEUpTG–ØuEFSzeV¸.'),b('˚–óyI= LF&˘ H~ÃFB[w=ˆG¯V¸.'),b('˚¿HDTG–Ø Ì—ç D@juh÷Ì„Fs Ìˆ¸.'),b('˚–ú≈+EKUVUQÃ^ j¸G–újBÎJBV.')})[g.tm];if A(4)==1 then bt(g,5)end end
return true
end)end
end,
[84]=function(L,b,i,bM,a,aN,cj,cD,bY,D,bt,a8)
return function(g,br)local a9=a.Street.get()if a8(g)then return false end
if br==2 and#a9.gang==0 then a.err=b('¿Ÿ»√]ÒiPfWV.');return false end
if(g.deal.f or 0)>=br then a.err=b('–óyIf ÏC⁄ÃG¯UTC.');return false end
if not aN.spend(60)then return false end
return L.tx(function()cD(g,br*6+(g.town and 10 or 0));bM.bond(g,-40)
if a.Odds.hit((i.pressOdds(g,br)))then g.deal.a=nil;g.deal.f=br;bY(g);a.Odds.xp(5);a9.rep=D(100,a9.rep+1);a.Politics.addFame(g.cid,-2)i.line=br==2 and b('–£HWBÊ˘CÛ˘ViAÁG˚–ØP¡‘OˆG¯UTC… ˘@¸.')or b('–ìV^◊ÛYF«AHJG˚–•eG¯UTC… ˘@¸.')
else bt(g,30);local ci=cj(g,b('–£HiA÷QRDœ'),60,12+br*6,26+(g.town and 15 or 0))i.line=a.Odds.fame(g.cid)>=25 and b('˚ı? ˝BfP[“˘B+VFi√^OVC ÊG–òTCZ¸.')or g.tm==2 and b('˜ED@^Ú«¡‹K”~AKpﬂHÙ')or b('˚ıÈ¸G˝ÍIqÊfFB*ˇ¡ƒ R—ÑÈ.')
if ci then i.line=i.line..b(' –ë .')end end
return true
end)end
end,
[85]=function(L,cd,b,i,F,a,aN,U,cj,A,cD,y,D,I,bt,a8)
return function(g,aH)local a9,h=a.Street.get(),a.person
if(g.gone or 0)>0 then return a8(g)and false end
if h.energy<30 then a.err=b('¯ ~WB·√CR.');return false end
if not aN.spend(180)then return false end
return L.tx(function()h.energy=h.energy-26;cD(g,g.town and 50 or 35)if not a.Odds.hit((a.Odds.sneak(g.town and 68 or 80)))then h.health=y(4,h.health-30);i.line=b('ızZC≈JÔiÚL’ dFA≈L’ &Ê€Ù');bt(g,60);cj(g,b('¿'),120,50,45);return true end
a9.kills=a9.kills+1;a9.rep=D(100,a9.rep+8);a9.ghost=I()+8+A(20)h.stress=U(h.stress+35,0,100);h.mood=U((h.mood or 60)-30,0,100)if a.Under then a.Under.deadNpcs[g.name]=true end;i.bury(g.name)for e=#cd.contacts,1,-1 do if cd.contacts[e].name==g.name and cd.contacts[e].cid==g.cid then table.remove(cd.contacts,e)end end
local ci=cj(g,b('–£'),200,100,g.town and 42 or 30)a.Politics.addFame(g.cid,ci and-35 or-8)if aH=='j'then local H=F.j[g.cid]or{};F.j[g.cid]={g=(H.g or 0)+1,r=-30,v=I()+7}elseif g.town then a.Power.unseat(g.cid);F.v[g.cid]=I()+7;for e in pairs(F.o)do if e:find('^'..g.cid..':t')or e==g.key then F.o[e]=nil end end
else F.o[g.key]={g=(g.s.g or 0)+1,v=I()+7}end
if a.Past then a.Past.add(g.name..b(':^LFE&ePi+VC„C.'),true)end
a.log(b('–ì'),b('˜LIÂe]')..g.name..'.')
i.line=(aH=='j'and b('–ìVB÷BuD*YÈ√G–ßL’W=Rˆuh= «*JDFAÈ TJ.')or g.town and b('–§◊uhD~Fp∆ J G–ßL’W=RˆP NC U*—ç.')or b('¯BKe+ ÓPyI…JG–ßL’W=Rˆuh= +=OFÈPfWC+VG¿S.'))..(ci and b(' ıfPRG–ë .')or'')
return true
end)end
end,
[86]=function(L,b,i,F,Y,a)
return function(g,co)local h,l,j=a.person,i.price(g),g.cid
if h.cash<l then a.err=b('¯CQ ')..a.dollars(l-h.cash)..'.';return false end
return L.tx(function()local a_
if co then a_=a.Biz.acquireExisting(j,g.o.k,g.o.u,l)else h.cash=h.cash-l;a_=a.Power.take(j,g.i,l)end
if not a_ then return false end
if g.town then local V,eU=a.Politics.ensureCityGov(j);a.Politics.treasury[j]=(eU or 0)+l;if g.o.t~='free'and g.o.t~='own'and not Y.LAND[g.o.t]then a.Politics.addFame(j,-6)end end
F.o[g.dealKey]=nil;a.Town.touch();Y.settle(j)
a.log(b('¿'),g.name..b(']”ﬁÿj B')..a.dollars(l)..'.');a.screen='town';return true
end)end
end,
[87]=function(dS,b,i,bM,x,Y,a,cz,cC,G,bV,cE,cI,y,D,a8)
return function()local g=cC();if not g then return end
local aH=Y.nameOf(g.cid,g.i)if g.gone>0 then
a.header(aH,g.role)a.wrap(i.line or(g.town and b('˛ —çBDFoDYC^u¡√G¯U*—çPDMzYdDIL’z]')or b('˜·AqÊFoÍA@G¯f=Ouh= L’z]'))..g.gone..'.',90,444,28)
a.btn(8,560,464,68,b('ıLƒ[u◊ƒ'),function()a.screen='town'end);a.bottom(function()a.screen='town'end);return
end
bV(g,g.role..' ¬∑ '..aH,g.town and b('˚–£D? –£ eB¡ ÿK”TÔ“œFr@ÿ~A √ÍZ¸.')or x(dS[g.tm]))
local c6,bf=i.ad(g),g.deal.a
a.bold(16,340,bf and b('˝Up~r]”ﬁ¡Mj B')..a.dollars(bf)or c6 and b('¿Hﬁ¡[Ew—äOˆ]')..a.dollars(i.price(g))or g.deal.f and b('¯Ò‹¡M… ˘@')or(g.deal.m or 0)>0 and b('–ì&U^»E˘@')or b('˙—äOWCﬁJFÿ”ﬂd'),448,19)
a.text(16,394,a.Odds.fameWord(g.cid)..b(']Upi')..i.coaxOdds(g)..b('  100,  ')..i.pressOdds(g,1),448,16)local co=g.o.t=='obj'and(g.o.k==13 or g.o.k==19)and g.o.open
local Z={}local function N(p,E,bp)Z[#Z+1]={b(p,E),bp}end
if bf or c6 then
if co then N('–ö—É–ø–∏—Ç—å –∏ –≤–µ—Å—Ç–∏ –¥–µ–ª–æ','Buy and run it',function()i.buy(g,co)end);N('–ö—É–ø–∏—Ç—å —Ç–æ–ª—å–∫–æ —Å—Ç–µ–Ω—ã','Buy the walls only',function()i.buy(g)end)else N('–ö—É–ø–∏—Ç—å –∑–∞ —ç—Ç—É —Ü–µ–Ω—É','Buy at this price',function()i.buy(g)end)end
end
if not bf then N('–ù–∞–∑–≤–∞—Ç—å —Å–≤–æ—é —Ü–µ–Ω—É','Name your price',function()i.sum,i.line=i.sum or y(5,G(D(a.person.cash,(a.Odds.guess(i.worth(g),g.cid*41+g.i))or 50)/5)*5),nil;a.screen='bid'end)end
if not bf then N('–£–≥–æ–≤–æ—Ä–∏—Ç—å —É—Å—Ç—É–ø–∏—Ç—å ¬∑ 1 —á','Talk the price down ¬∑ 1 h',function()i.coax(g)end)end
N('–ü—Ä–æ—Å—Ç–æ –ø–æ–≥–æ–≤–æ—Ä–∏—Ç—å','Just talk',function()bM.openTalk(g)end)if g.town and not bf then N('–î–∞—Ç—å –≤–∑—è—Ç–∫—É –º—ç—Ä—É','Bribe the mayor',function()if not a8(g)then a.Power.go({k='plot',i=g.i})end end)end
if not bf and#Z<7 then N('–£–≥—Ä–æ–∂–∞—Ç—å, —á—Ç–æ–±—ã –ø—Ä–æ–¥–∞–ª','Threaten: sell it to me',function()i.press(g,1)end)end
if not bf and#Z<7 then N('–ü—Ä–∏—Å–ª–∞—Ç—å –±–∞–Ω–¥—É','Send the gang',function()i.press(g,2)end)end
a.wrap(cE(g),362,444,17,1)Z[#Z+1]={b('–£...'),cI(g)}
cz(Z)a.bottom(function()a.screen='town'end)end
end,
[88]=function(b,i,Y,a,U,cC,G,bV,cE,y)
return function()local g=cC();if not g then return end
if g.gone>0 or g.deal.a then a.screen='owner';return end
local h=a.person
bV(g,b('¿: ')..Y.nameOf(g.cid,g.i),b('˜„Ei&UiqQﬂB—çt∆? ˜“Z J@S^BwTFKC¡ &ÎU NUp q√TÃ.'))
a.wrap(cE(g),332,444,22,2)i.sum=U(i.sum or 50,1,y(1,h.cash))a.box(8,384,464,60);a.bold(16,398,a.dollars(i.sum),448,30,true)local e=h.cash>=15000 and 100 or h.cash>=1500 and 10 or 1
for H=0,2 do local l=e*10^H//1
l=G(l)a.btn(8+H*156,452,152,56,'+'..l,function()i.sum=i.sum+l end)
a.btn(8+H*156,512,152,56,'-'..l,function()i.sum=y(1,i.sum-l)end)end
a.text(16,574,b('–£  ')..a.dollars(h.cash),448,17,true)a.btn(8,600,464,68,b('¿=ﬂ')..a.dollars(i.sum)..b(' B—çt∆'),function()if i.bid(g,i.sum)~=nil then a.screen='owner'end end)
a.bottom(function()a.screen='owner'end)end
end,
[89]=function(b,i,x,Y,a,v)
return function()local j=v.S(a.hero);local B=j and v.Cities()[j]if not B or B.ghost then a.screen='map';return end
a.header(b('˙—ä'),v.title(B)..b(' ¬∑WB◊≈tCj'))
local Z,a7={},Y.plan(j)local aT,ee=i.notice(j)for r,C in pairs(aT)do if C~=true then Z[#Z+1]={r,x(C.h[1]),a.dollars(C.price)}end end
for V,r in ipairs(ee)do local g=i.of(j,r);Z[#Z+1]={r,Y.nameOf(j,r),g and a.dollars(i.price(g))or''}end
for r=1,a7.n do if a7[r].t=='free'then local g=i.of(j,r);Z[#Z+1]={r,b('–£D‘ DHÀ'),a.dollars(g and i.price(g)or Y.landPrice(j,r)or 0)}end end
table.sort(Z,function(p,E)return p[1]<E[1]end)if#Z==0 then a.wrap(b('˜ŒX[OtOŒE≈”ﬁ¡G¿UpTC jAo◊≈eﬁ.'),90,444,26)end
local p,E=a.pager(628,#Z,9)for e=p,E do local u=Z[e];local d=76+(e-p)*60
a.card(8,d,464,55,function()Y.show(j,u[1])end);a.bold(20,d+7,u[2],330,18);a.text(20,d+31,b(' ')..a.Ward.name(j,a.Ward.of(u[1])),300,15);a.bold(356,d+16,u[3],106,19)end
a.bottom(a.back)end
end,
[90]=function(dN,b,d5,F,x,a,v,U,A,D,I)
return function(j,H,bU)local h=a.person
local o=x((bU and d5 or dN)[A(4)]):gsub('{n}',h.name)a.Politics.addFame(j,bU and 4 or-4)if not bU then
if a.Politics.mayorCid==j then a.Politics.changeApproval(j,-3)end
if a.Street.get().rep>=20 then local C=a.Street.get().heat;local ae=v.Cities()[j].country;C[ae]=D(100,(C[ae]or 0)+8)end
end
for V,C in ipairs(a.Serv.list())do if C.c==j then C.r=U(C.r+(bU and 4 or-4),5,100)end end
a.log(b('–ì'),o..(bU and b('. –ò +4.')or b('G–ò∆dDI-4.')))F.last={d=I(),s=o}return o
end
end,
[91]=function(L,b,i,F,bM,a,v,aN,cy,cz,A,bV,cI,y,D,I)
return function()
local j,h=v.S(a.hero),a.person;local g=j and i.reporter(j)if not g then a.screen=j and'place'or'map';return end
local H=g.j
local function eP()F.j[j]=H end
bV(g,b('JD e√*V'),H.r>=25 and b('˚–êFH**«hÁ! –ß*pFU‡A€¸.')or H.r<=-25 and b('˚ı? ˜jAh“? ¿XTFP &¸.')or b('˚˜TyIoDÀ VG¯VFoLˆˆ¸.'))
a.text(16,364,(H.hush or 0)>I()and b('–úYMAEfWCV.')or(H.paid or 0)>I()and b('˛@] eÙ')or H.r>=25 and b('¿ Ef^ Z.')or H.r<=-25 and b('˛ KPf.')or b('¿hQh…VÃ.'),448,18)
a.text(16,390,b('˜Q[@ ∆dDFX‹Ly‘“˘.'),448,15)local function R(cP,bp)return function()if H.day==I()then a.err=b('¯BŒX[NUeÂQT.');return end;if aN.spend(cP)then L.tx(function()H.day=I();bp();eP();return true end)end end end
local aR=25+v.Cities()[j].class*20
cz({{b('ıﬂˆ ›1 '),R(60,function()local l=5+A(5);H.r=D(100,H.r+l);i.line=b('–ìUp~AEq⁄G–†fDJrIKA«.')end)},
{b('¿'),function()bM.openTalk(g)end},{b('˝»Lˆ'),function()if I()-(H.int or-99)<30 then a.err=b('–òLˆzˆMNP y˘.');return end;R(90,function()H.int=I();i.line=b('‰B÷V]')..cy(j,H,H.r>-25)end)()end},
{b('¿XÀﬂ›')..a.dollars(aR),function()if h.cash<aR then a.err=b('¯CQ @Œ.');return end;R(60,function()if g.honest then H.r=y(-100,H.r-35);i.line=b('˛ÈÍM—Ñ&N—ÑHÛAÍƒ“G')..cy(j,H,false)else h.cash=h.cash-aR;H.paid=I()+120;H.r=y(H.r,20);i.line=b('˛ÈÍM¡P ˇ^ «√rG–ØˇÌqÊÃ^j.')end end)()end},
{b('–ó'),R(60,function()if a.Odds.hit((a.Odds.scare(j,20+(g.tm==4 and 30 or 0))))then H.hush=I()+180;H.r=D(H.r,-20);i.line=b('˛YÈËKXB EKXÙ')else H.r=y(-100,H.r-40);i.line=b('–£HWQJG˜ √PP*—Ñj~F+HdG')..cy(j,H,false)end end)},
{b('–£...'),function()F.j[j]=H;cI(g,'j')()end}})a.bottom(a.back)end
end}