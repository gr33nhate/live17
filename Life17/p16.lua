return{[1]=function(g,D,B,ab)
return function(e,ah)e.left,e.n=e.left-1,e.n+1
if ah>0 then e.noise=ab(100,e.noise+ah)else e.noise=B(0,e.noise-14)end
if e.up<2 then
if e.noise>=e.wake then e.up=2;e.calm=0;e.goal=e.at;e.say=g(-7060)
else e.up=e.noise>=e.wake*0.6 and 1 or 0 end
else
if ah>=6 then e.goal=e.at;e.calm=0 end
if e.own~=e.goal then e.own=D.onward(e.own,e.goal,e)else e.calm=(e.calm or 0)+1;if e.calm>=2 then e.goal=e.bed;if e.own==e.bed then e.up=0;e.noise=ab(e.noise,12);e.say=g(-7061)end end end
end
if e.up==2 and e.own==e.at then e.met=true;e.say=g(-7062)elseif e.left<=0 then e.met=true;e.own=e.at;e.up=2;e.say=g(-7063)end
end
end,
[2]=function(al,g,D,c,ax,t,aD,aV,B,ap,a0,a1,Z)
return function(o)local e=D.get().h
if ax(e)or not aD(e,e.at,o)then return false end
return al.tx(function()
local r,G=ap(e,e.at),ap(e,o)local ah=B(2,9+t(5)-a0()+(r~=G and 4 or 0))e.note,e.say=(r~=G and g(-7064)or g(-7065))..c.lower(a1(aV(e,o)))..'.',nil;e.at=o
if e.dog==o then
e.dog=nil;local k=c.person
if(k.rations or 0)>0 then k.rations=k.rations-1;e.note=g(-7066)else ah=ah+22;e.note=g(-7067)end
end
Z(e,ah);return true
end)end
end,
[3]=function(al,g,a9,D,x,c,ax,t,aV,B,a0,M,Z)
return function(aO)local e=D.get().h
if ax(e)then return false end
if e.seen[e.at]then c.err=g(-7068);return false end
return al.tx(function()local o=e.at;local i=a9[aV(e,o)]or a9.empty;e.seen[o]=true;e.say=nil
local q=B(1,M(i[1]*(0.5+e.k*0.5)*(40+t(80))/100*(aO and 0.8 or 1)))if t(8)==1 then e.note=g(-7069)else e.got=e.got+q;e.note=g(-7070)..x(i[1+t(2)])..', '..c.dollars(q)..'.'end
local ah=B(aO and 14 or 4,(aO and 30 or 11)+(o==e.own and 6 or 0)+t(5)-a0())Z(e,ah);if not aO and not e.met then Z(e,1)end
return true
end)end
end,
[4]=function(al,br,aw,g,D,an,c,aa,t,J,at,B,bN,ap)
return function(l)local e,k,E=D.get().h,c.person,D.get()if not e or e.over or not e.met then return false end
al.tx(function()local j=t(100);e.say=nil
if l==1 then
if j<=an.run(ap(e,e.at)==1 and 72 or 52)then e.note=g(-7076);at(e,t(2)==1)
else e.got=J(e.got/2);k.health=B(5,k.health-12);e.note=g(-7077);at(e,true)end
elseif l==2 then
if j<=an.sneak(52)and e.left>0 then
e.met,e.calm,e.goal,e.noise=nil,2,e.bed,B(0,e.noise-30)local y=D.near(e,e.at);e.own=e.at==e.bed and y[t(#y)]or D.onward(e.at,e.bed,e)e.note=g(-7078)
else e.note=g(-7079);e.got=0;at(e,true)end
else
aw.warm(e.c,15)if j<=8+e.k*2 then
E.kills=E.kills+1;E.ghost=bN()+10+t(20);aw.name(6);k.stress=aa(k.stress+35,0,100);k.mood=aa((k.mood or 60)-30,0,100);aw.warm(e.c,25)
e.note=g(-7080);at(e,true)br.openCase(e.c,g(-6031),150,60,5);e.case=true
elseif j<=50+aw.nerve(k)+aw.armed()then e.note=g(-7081);at(e,true)
else k.health=B(5,k.health-20);e.got=0;e.note=g(-7082);at(e,true)end
end
return true
end)end
end,
[5]=function(al,bq,a8,bu,g,D,x,c,ax,ab,bR,ap,a1,M)
return function()local E=D.get();local e=E.h
if not e then c.screen='street';return end
if not e.b then local f,a=e.k,e.c;D.enter(f,a,1);e=D.get().h end
if c.Rules.gate('burgle')then return end
c.header(g(-7039),x(bq[e.k][1])..(e.over and''or g(-7083)..e.left))local bO=bR(e)
if c.dry then return end
local j,I,ay,bi,aq=a8.layout(e.b)local bP=c.oy;c.oy=0
bu.show(bO)if not ax(e)then for I,o in ipairs(D.near(e,e.at))do
local r,a=ap(e,o);local b,d,p=aq+(a-1)*ay,a8.BASE-r*bi,a1(j[r][a])local y=e.seen[o]and 13 or 15
c.cut(b+4,d+4,ay-7,20);c.box(b+4,d+4,ay-7,20);c.text(b+5,d+6,p,ay-9,y,true)
c.hit(b,d,ay,bi,function()D.step(o)end,p)end end
c.oy=bP
c.bar(408,e.up==2 and g(-7084)or e.up==1 and g(-7085)or g(-7086),ab(100,M(e.noise/e.wake*100)),100)c.bold(16,438,g(-7087)..c.dollars(e.got),400,20)
if not e.over then c.Rules.mark('burgle',440,438)end
local d=c.wrap((e.say and e.say..' 'or'')..e.note,468,444,22,3)+4
if e.over then
c.wrap(e.case and g(-7088)or g(-7089),d,444,22)
c.btn(8,610,464,68,g(-7090),function()al.tx(function()D.get().h=nil end);c.screen='street'end)elseif e.met then
for f,ad in ipairs({{'1Va','1Va'},{'1kp','1kp'},{'1Vb','1Vb'}})do c.btn(8+(f-1)*156,556,152,72,x(ad),function()D.awake(f)end)end
else
local be=e.seen[e.at]c.btn(8,546,228,60,be and g(-7092)or g(-7093),function()D.search()end)c.btn(244,546,228,60,be and g(-7092)or g(-7094),function()D.search(true)end)
c.btn(8,614,228,60,g(-7095),D.still)c.btn(244,614,228,60,e.at==e.b.door and g(-7096)or ap(e,e.at)==1 and g(-7097)or g(-7098),D.out)
end
end
end,
[6]=function(a6,a7,c,S,t,J)
return function(a,aQ)local F,e,y=aQ==1 and 5 or 6,aQ==3 and 6 or 5,aQ==1 and 3 or 4
local ac
for bW=1,60 do
if bW%4==0 then c.pause(3)end
local aR,aP,ag={},{},0
for I=1,y do
local aF
for I=1,12 do
local s=t(F*e)if not aR[s]then
local k,aX,bX={s},{[s]=true},4+t(5)while#k<bX do
local H={}for ad=1,4 do local b,d=(s-1)%F+a6[ad],J((s-1)/F)+a7[ad];local Q=1+b+d*F
if b>=0 and b<F and d>=0 and d<e and not aR[Q]and not aX[Q]then
local aY=0;for n=1,4 do local l,w=b+a6[n],d+a7[n];if l>=0 and l<F and w>=0 and w<e and aX[1+l+w*F]then aY=aY+1 end end
if aY==1 then H[#H+1]=Q end
end end
if#H==0 then break end
s=H[t(#H)];aX[s]=true;k[#k+1]=s
end
local l,w=k[1],k[#k]if#k>=4 and S((l-1)%F-(w-1)%F)+S(J((l-1)/F)-J((w-1)/F))>=2 then aF=k;break end
end
end
if not aF then break end
for I,o in ipairs(aF)do aR[o]=true end
aP[#aP+1]=aF;ag=ag+#aF-1
end
if#aP==y and(not ac or ag>ac.all)then ac={list=aP,used=aR,all=ag};if ag>=y*4.6 then break end end
end
if not ac then ac={list={{1,2,3,4},{F+1,F+2,F+3,F+4},{2*F+1,2*F+2,2*F+3,2*F+4}},used={},all=9}end
a.w,a.h,a.p,a.l,a.b,a.cut=F,e,{},{},{},0
for f,k in ipairs(ac.list)do a.p[f]={k[1],k[#k]};a.l[f]={}end
for o=1,F*e do if not ac.used[o]and t(5)<=2 and#ac.list==y then a.b[#a.b+1]=o end end
a.m=ac.all+7-aQ;a.look=t(99999);a.sol=ac.list
end
end,
[7]=function(u,g,c,S,O,J,aD,B,au)
return function(a,o)local f,bk=au(a,o)
local s=a.at
local L=s and a.l[s]if L and#L>0 and o~=L[#L]and(not f or f==s and bk and L[1]~=o)and not aD(a,s)then
local l=L[#L];local b,d,v,q=(l-1)%a.w,J((l-1)/a.w),(o-1)%a.w,J((o-1)/a.w)if b~=v and d~=q then c.err=g(-7103);return end
local y=B(S(v-b),S(q-d));local az,aA=(v>b and 1 or v<b and-1 or 0),(q>d and 1 or q<d and-1 or 0)for p=1,y do local Q=1+b+az*p+(d+aA*p)*a.w;local H,n=au(a,Q);if H and not(Q==o and H==s and n)then c.err=g(-7104);return end end
if y>u.wire.left(a)then c.err=g(-7105);return end
for p=1,y do L[#L+1]=1+b+az*p+(d+aA*p)*a.w end
if aD(a,s)then
a.at=nil
local ag=true;for i=1,#a.p do ag=ag and aD(a,i)end
if ag then O(a.cut<=1 and 3 or a.cut<=4 and 2 or 1,g(-7106))end
end
return
end
if not f or f==0 then c.err=not s and g(-7107)or g(-7108);return end
local ao=a.l[f]if bk then
if#ao==1 and ao[1]==o then a.l[f]={};a.at=nil;return end
if#ao>1 then a.cut=a.cut+1 end
a.l[f]={o};a.at=f
else for i,Q in ipairs(ao)do if Q==o then if i<#ao then for m=#ao,i+1,-1 do ao[m]=nil end;a.cut=a.cut+1 end;a.at=f;break end end end
if a.cut>=a.m-4 then O(0,g(-7109))end
end
end,
[8]=function(h,X,Y)
return function(f,b,d)if f==1 then
h.path({b-5,d-2,b-2,d-10,b,d-3,b+2,d-10,b+5,d-2});h.box(b-5,d+8,10,9);h.path({b-5,d+12,b+5,d+12});h.ball(b,d-4,13,2)elseif f==2 then
h.ball(b,d+14,3,1);h.shape({b-15,d+10,b-10,d+2,b-9,d-8,b-3,d-15,b+3,d-15,b+9,d-8,b+10,d+2,b+15,d+10},3)
elseif f==3 then
h.ball(b,d-3,3,1);for i=0,2 do local l=i*2.094+0.4;h.shape(h.oval(b+X(l)*8,d-3+Y(l)*8,6,5,8),4)end;h.ball(b,d-3,15,2);h.solid(b-9,d+13,18,4)else
h.ball(b-5,d-1,7,4);h.solid(b+6,d-7,8,3);h.ball(b+10,d+4,3,1);h.box(b-16,d-13,32,27)
end
end
end,
[9]=function(c,S,B,ab)
return function(f,aj,a3,ak,a4)local aB=a3==a4;local l,w=ab(aj,ak),ab(a3,a4);local y=B(S(aj-ak),S(a3-a4))if f==1 then if aB then c.ink(l,w-3,y,7)else c.ink(l-3,w,7,y)end
elseif f==2 then if aB then c.ink(l,w-5,y,3);c.ink(l,w+3,y,3)else c.ink(l-5,w,3,y);c.ink(l+3,w,3,y)end
elseif f==3 then for i=0,y-8,14 do if aB then c.ink(l+i,w-4,9,9)else c.ink(l-4,w+i,9,9)end end
else if aB then c.ink(l,w-1,y,3)else c.ink(l-1,w,3,y)end;for i=4,y-4,14 do if aB then c.ink(l+i,w-6,3,13)else c.ink(l-6,w+i,13,3)end end end
end
end,
[10]=function(u,g,h,c,z,bH,O,J,bL,au,bZ)
return function(a,d)local p,aq,aJ=bL(a)local aE=u.wire.left(a)c.text(16,70,g(-7110)..aE..g(-7111)..a.cut,410,19)local function s(o)return aq+((o-1)%a.w+0.5)*p,aJ+(J((o-1)/a.w)+0.5)*p end
h.show('wire'..a.look,8,116,471,548,function()for f,k in ipairs(a.p)do for n=1,2 do
local b,m=s(k[n]);local j=p/2-8
if n==1 then bH(f,b,m)else h.solid(b-4,m-16,8,5);h.solid(b-4,m+12,8,5);h.shape({b-9,m-11,b+9,m-11,b+9,m+12,b-9,m+12},2)end
h.box(b-j,m-j,j*2,j*2);h.box(b-j-3,m-j-3,j*2+6,j*2+6)
end end
for I,o in ipairs(a.b)do local b,m=s(o);local j=p/2-5
for i=0,2 do h.path({b-j,m-j+12+i*(j*0.6),b+j*0.2,m-j+9+i*(j*0.6),b+j,m-j+13+i*(j*0.6)})end
h.shape({b-j,m-j,b+j,m-j,b+j,m+j,b-j,m+j},4)end
for o=1,a.w*a.h do local b,m=s(o);h.ball(b,m,3,1)end
for n=0,3 do h.ball(n%2==0 and aq-4 or aq+p*a.w+4,n<2 and aJ-4 or aJ+p*a.h+4,4,2)end
h.box(aq-10,aJ-10,p*a.w+20,p*a.h+20);h.box(aq-13,aJ-13,p*a.w+26,p*a.h+26)end)c.oy=c.oy or 0;local H=c.oy;c.oy=0
for f,L in ipairs(a.l)do
for i=2,#L do local aj,aK=s(L[i-1]);local ak,aL=s(L[i]);local j=p/2-5
local I,bI=au(a,L[i-1]);local I,bJ=au(a,L[i]);local az,aA=(ak>aj and 1 or ak<aj and-1 or 0),(aL>aK and 1 or aL<aK and-1 or 0)if bI then aj,aK=aj+az*j,aK+aA*j end;if bJ then ak,aL=ak-az*j,aL-aA*j end
bZ(f,aj,aK,ak,aL)end
for i,Q in ipairs(L)do local I,n=au(a,Q);if not n then local b,m=s(Q);local bg=a.at==f and i==#L;local j=bg and 11 or 6;c.ink(b-j,m-j,j*2+1,j*2+1);if bg then c.cut(b-6,m-6,13,13)end end end
end
for f,k in ipairs(a.p)do for n=1,2 do local b,m=s(k[n]);local j=p/2-8
c.cut(b+j-19,m-j+1,18,20);c.bold(b+j-20,m-j+1,tostring(f),18,17,true)if a.at==f and#a.l[f]>0 and a.l[f][1]==k[n]then for i=4,6 do c.box(b-j-i,m-j-i,(j+i)*2,(j+i)*2)end end
end end
for o=1,a.w*a.h do local b,m=s(o);c.hit(b-p/2,m-p/2,p,p,z(function()u.wire.tap(a,o)end),'nail '..o)end
c.oy=H
c.wrap(a.at and g(-7112)..a.at..g(-7113)or g(-7114),534,444,23,2)
c.btn(8,594,464,58,g(-7115),z(function()a.quit=1;O(0,g(-7116))end))end
end,
[11]=function(u,g,c,aT,O)
return function(a,f)if a.st~=2 and a.st~=4 then return end
if a.n[f]<1 then c.err=a.st==2 and g(-7135)or g(-7136);return end
local bK=u.wheel.across(a,f)or a.free
a.n[f]=a.n[f]-1;a.msg=nil
if not bK and aT(a,a.last==f and g(-7137)or g(-7138))then return end
a.free=nil;a.last=f
local aE=0;for i=1,5 do aE=aE+a.n[i]end
if aE>0 then return end
if a.st==2 then a.st,a.last,a.msg=3,nil,nil;return end
O(a.err==0 and 3 or a.err==1 and 2 or 1,a.err==0 and g(-7139)or g(-7140))
end
end,
[12]=function(h,c,X,W,Y,a2)
return function(a)local a_,R,aH=c.year<1948,a.st==3,a.where==1 and 0.085 or 0
local bE,bF=128,372
local function s(l,b,d)return bE+b*X(l)-d*Y(l),bF+b*Y(l)+d*X(l)end
local as=aH-(R and 0.075 or 0)
local function ai(...)local i,H={...},{};for f=1,#i,2 do H[f],H[f+1]=s(as,i[f],i[f+1])end;return H end
local function E(aU,...)h.shape(ai(...),aU)end
local function aS(b,d,j,aU,w)local l,ad=s(as,b,d);h.ball(l,ad,j,aU,w)end
local j=a_ and 37 or 34
local function av(b,d)return s(aH,b,d)end
if a.put==1 then for I,i in ipairs({{46,0},{-46,0}})do local b,d=av(i[1],i[2]-9);h.shape(h.soft({b-13,d+9,b-10,d-8,b+4,d-12,b+13,d-3,b+13,d+9},1),3)end end
if R then
local b,d=av(150,0);local I,U=s(as,150,a_ and-42 or-26)h.solid(b-18,U,36,5);local e=d-U-12
for f=0,1 do local l,w=U+5+e*f/2,U+5+e*(f+1)/2;h.path({b-14,l,b+14,w});h.path({b+14,l,b-14,w});h.path({b-11,l,b+17,w});h.path({b+11,l,b-17,w})end
h.solid(b-22,d-8,44,8)if a.put==2 then h.box(b-40,d,80,9)end
local l,w=s(as,210,-j);h.ball(l,w,5,1);h.ball(l,w,15,2)
local v,q=av(304,0);a2(v,q-j,j)elseif a.put==2 then local b,d=av(150,0);h.box(b-40,d-2,80,9)end
local bj=a.where==2 and 6 or 0
do local b,d=s(as,0,-j+bj);a2(b,d,j)end
if not R then local b,d=s(as,210,-j+bj);a2(b,d,j,true)end
local function aN(b,ar,bC)local k={};for f=0,12 do local n=W+f*W/12;k[#k+1]=b+X(n)*ar;k[#k+1]=bC+Y(n)*ar end;return ai(table.unpack(k))end
if a_ then
h.shape(aN(0,50,-38),4);h.shape(aN(210,50,-38),4);E(1,44,-34,166,-34,166,-27,44,-27)aS(250,-98,12,2);aS(250,-98,5,1);E(1,244,-86,250,-86,250,-60,244,-60)E(3,-24,-92,-24,-126,24,-126,24,-92);E(3,34,-92,34,-126,84,-126,90,-92)h.path(ai(29,-130,29,-40));h.path(ai(94,-86,94,-40));E(1,68,-78,84,-78,84,-74,68,-74)
for f=0,5 do h.path(ai(124+f*13,-82,124+f*13,-52))end
E(1,232,-96,240,-96,240,-40,232,-40)E(1,-44,-140,104,-140,108,-132,-44,-132)E(2,-38,-34,-38,-134,92,-134,100,-96,236,-92,236,-34)else
h.shape(aN(0,42,-26),2);h.shape(aN(210,42,-26),2)
aS(256,-56,8,2,9);E(1,-66,-62,-58,-62,-58,-50,-66,-50)E(1,236,-36,270,-36,270,-27,236,-27);E(1,-74,-36,-44,-36,-44,-27,-74,-27)E(3,12,-82,30,-112,72,-112,72,-82);E(3,79,-82,79,-112,116,-112,150,-82)h.path(ai(76,-116,76,-30));h.path(ai(154,-78,150,-30));E(1,84,-70,100,-70,100,-66,84,-66);E(1,12,-70,28,-70,28,-66,12,-66)
h.path(ai(-60,-58,250,-56))E(2,-66,-26,-68,-66,-56,-78,-6,-84,20,-116,34,-122,112,-122,124,-116,162,-80,246,-72,264,-58,266,-26)end
local bc,bd=s(aH,-124,0)for n=0,3 do h.path({8,bd+n+(8-bc)*aH,471,bd+n+(471-bc)*aH})end
if a.where==1 then local b,d=av(318,0);h.solid(b-3,d-62,5,62);h.shape({b-22,d-62,b,d-100,b+22,d-62},2);h.shape({b-9,d-68,b+9,d-68,b+9,d-80},1)
elseif a.where==2 then for f,i in ipairs({{58,390,34},{190,398,44},{330,392,50},{424,400,30}})do h.ball(i[1],i[2],i[3],f%2==0 and 4 or 3,7)end
for f=0,14 do local b,d=20+f*31,146+f*47%90;h.path({b,d,b-7,d+16})end
else for f=0,3 do h.solid(40+f*120,396,56,5)end end
for f=0,2 do local b=28+f*170;local d=158+f*47%30;h.path({b,d,b+10,d-8,b+20,d})end
h.hill(150,340,130,70);h.hill(370,340,150,96)end
end,
[13]=function(u,h,ar,c,K,A,z,X,W,M,Y)
return function(a)h.show('wheel_n'..(a.st==2 and 1 or 2),8,128,471,432,function()if a.st==4 then h.ball(K,A,20,2)else h.ball(K,A,20,3)end
for f=0,4 do local l=(f+0.5)*2*W/5-W/2;h.ball(K+X(l)*82,A+Y(l)*82,11,1)end
h.ball(K,A,100,2);h.ball(K,A,106,2);h.ball(K,A,121,1);h.ball(K,A,124,2)if a.st==2 then h.ball(K,A+6,ar+8,1,ar-2)else h.ball(K,A,ar,1)end
local k={};for f=0,24 do local l=W+f*W/24;k[#k+1]=K+X(l)*168;k[#k+1]=A+16+Y(l)*160 end
h.path(k);for n=1,2 do local i={};for f=1,#k,2 do i[f],i[f+1]=k[f],k[f+1]-n end;h.path(i)end;h.mark(k)h.path({8,A+16,K-168,A+16});h.path({K+168,A+16,471,A+16});h.lines(8,150,463,9,4)for n=0,3 do h.path({8,(a.st==2 and 422 or 427)+n,471,(a.st==2 and 422 or 427)+n})end
end)local function aC(b,d,j)local k={};for n=0,6 do k[#k+1]=M(b+X(n*W/3)*j);k[#k+1]=M(d+Y(n*W/3)*j)end;c.g:polyline(k)end
for f=1,5 do
local l=(f-1)*2*W/5-W/2;local b,m=M(K+X(l)*58),M(A+Y(l)*58)local y=a.n[f]if a.st==2 and y==0 then c.ink(b-4,m-4,9,9);aC(b,m,10)
elseif a.st==4 and y==0 then for j=1,18 do aC(b,m,j)end
else
aC(b,m,19);aC(b,m,18)if a.st==2 then c.bold(b-18,m-12,tostring(y),36,22,true)else c.ink(b-3,m-3,7,7)end
if a.last and(a.free or u.wheel.across(a,f))then for j=23,26 do aC(b,m,j)end end
end
c.hit(b-32,m-32,64,64,z(function()u.wheel.nut(a,f)end),'nut '..f)
end
end
end,
[14]=function(u,g,bw,h,bz,x,c,z,bG,bU)
return function(a,d)if not a.st then u.wheel.new(a,2)end
for f,U in ipairs(bz)do local b=8+(f-1)*106
if f==a.st then c.bold(b,68,f..'. '..x(U),106,16);c.line(b,90,b+92,90);c.line(b,91,b+92,91);c.line(b,92,b+92,92)else c.text(b,68,f..'. '..x(U),106,16)end end
local H=c.oy;c.oy=0
if a.st==1 or a.st==3 then h.show('wheel_c'..a.st..a.where..(a.put or 0)..(c.year<1948 and 1 or 2),8,128,471,412,function()bU(a)end)else bG(a)end
c.oy=H
local n=g(-7141)..a.err..g(-6446)if a.st==1 then
local C=c.wrap(x(bw[a.where][1]),402,444,24,3)
c.bold(16,C+4,g(-7142),440,20)for f,U in ipairs({g(-7143),g(-7144),g(-7145)})do c.btn(8,490+(f-1)*56,464,50,U,z(function()u.wheel.prop(a,f)end))end
elseif a.st==3 then
c.wrap(g(-7146),406,444,24,2)c.text(16,462,n,440,18)c.btn(8,500,464,62,g(-7147),z(function()u.wheel.lift(a)end))
else
c.bold(16,424,n,440,19)local C=452;if a.msg then C=c.wrap(a.msg,C,444,24,2)end
if not a.msg or not a.last then c.wrap((a.free and g(-7148))or(not a.last and(a.st==2 and g(-7149)or g(-7150)))
or g(-7151),C,444,24,3)end
if a.st==2 then c.btn(8,548,464,56,a.free and g(-7152)or a.oil>0 and g(-7153)or g(-7154),z(function()if a.oil>0 and a.last then a.oil,a.free,a.msg=0,1,nil elseif a.oil>0 then c.err=g(-7155)end end))end
end
end
end,
[15]=function(h,S)
return function(j,f,b,d)if j==1 then
if f==1 then h.solid(b-5,d-24,10,5);h.path({b-20,d+4,b+20,d+4});h.shape({b-26,d-14,b-18,d-19,b+18,d-19,b+26,d-14,b+26,d+18,b-26,d+18},3)elseif f==2 then h.solid(b-14,d-20,28,6);h.solid(b-2,d-14,5,12);h.ball(b,d+4,10,2);h.box(b-26,d-2,52,12)
elseif f==3 then h.limb(b-8,d-4,3,b-24,d-22,3,2);h.ball(b,d,8,1);h.ball(b,d,20,3)elseif f==4 then for i=-2,2 do h.path({b+i*6,d-10,b+i*6,d+16})end;h.solid(b-18,d-18,36,6);h.shape({b-16,d-12,b+16,d-12,b+13,d+20,b-13,d+20},2)else h.ball(b,d-14,18,4,6);h.box(b-10,d-10,20,12);h.shape({b-20,d+2,b+20,d+2,b+14,d+20,b-14,d+20},3);h.solid(b-24,d-2,8,4)end
else
if f==1 then h.solid(b-18,d-22,8,7);h.solid(b+10,d-22,8,7);h.path({b-18,d,b-8,d});h.path({b+8,d,b+18,d});h.path({b+13,d-5,b+13,d+5});h.box(b-25,d-15,50,34)elseif f==2 then for n=0,2 do h.path({b-26,d+n,b-14,d-12+n,b-2,d+n,b+10,d+12+n,b+26,d-4+n})end;h.ball(b-25,d,4,1);h.ball(b+25,d-4,4,1)
elseif f==3 then for i=0,5 do h.path({b-15,d-12+i*5,b+15,d-9+i*5})end;h.solid(b-5,d-24,10,8);h.box(b-15,d-16,30,36)elseif f==4 then for i=-2,2 do h.solid(b+i*8-2,d-24+S(i)*3,5,9)end;h.shape({b-22,d-8,b-14,d-16,b+14,d-16,b+22,d-8,b+22,d+4,b-22,d+4},1);h.box(b-10,d+4,20,16)
else for i=-1,1 do local l=b+i*16;h.solid(l-2,d-24,4,8);h.box(l-4,d-16,8,14);h.solid(l-6,d-2,12,7);h.path({l,d+5,l,d+16,l+5,d+18})end end
end
end
end,
[16]=function(u,g,ba,h,x,c,z,X,bM,bQ,W,Y)
return function(a,d)c.text(16,70,g(-7179)..a.t,400,19)local function s(j,f)return 46+(f-1)*79,j==1 and 196 or 346 end
h.show('motor',8,116,471,448,function()for j=1,2 do for f=1,5 do local b,m=s(j,f);bQ(j,f,b,m)end end
h.ball(438,196,12,1);for f=0,3 do local l=f*W/2+0.6;h.shape(h.oval(438+X(l)*20,196+Y(l)*20,11,9,8),2)end
for f=0,2 do local w=250+f*46;for i=0,3 do h.path({412,w+8+i*8,464,w+8+i*8})end;h.box(410,w,56,40)end
h.shape({404,152,471,152,471,402,404,402},2);h.lines(404,402,67,14,3);h.box(404,402,67,14)for j=1,2 do local m=j==1 and 196 or 346;for n=0,j==1 and 5 or 1 do if j==2 or n==0 or n==5 then h.path({20,m+34+n,404,m+34+n})end end
for f=1,5 do local b=s(j,f);h.path({b,m+22,b,m+34})end end
end)local H=c.oy;c.oy=0
for j=1,2 do
c.bold(14,j==1 and 132 or 282,j==1 and g(-6999)or g(-7180),200,17)for f=1,5 do
local b,m=s(j,f)if a.pr==j and a.pk==f then for i=0,2 do c.box(b-36+i,m-30+i,72-i*2,58-i*2)end end
local p=a.s[bM(j,f)];local T=b+26
c.cut(T-13,m+24,26,26);c.box(T-13,m+24,26,26);c.box(T-12,m+25,24,24)if p==1 then c.g:polyline({T-7,m+37,T-2,m+43,T+8,m+30});c.g:polyline({T-7,m+38,T-2,m+44,T+8,m+31})elseif p==2 then for n=0,1 do c.line(T-7+n,m+30,T+7+n,m+44);c.line(T+7+n,m+30,T-7+n,m+44)end
else c.ink(T-2,m+35,5,5)end
c.text(b-38,m+54,x(ba[j][f]),76,13,true)c.hit(b-38,m-32,76,54,z(function()a.pr,a.pk=j,f end),'part '..j..f)c.hit(T-22,m+22,44,34,z(function()u.motor.look(a,j,f)end),'look '..j..f)end
end
c.oy=H
c.wrap(a.msg or u.motor.sign(a),424,444,25,3)
c.btn(8,512,464,62,a.pr and g(-7181)..c.lower(x(ba[a.pr][a.pk]))..g(-7182)or g(-7183),z(function()if a.pr then u.motor.swap(a)end end))c.btn(8,582,464,68,g(-7184),z(function()u.motor.start(a)end))
end
end,
[17]=function(am,g,x,c,K,z,J,bS,bT)
return function(a,aG,d,bl,bV)local F=am[a.n][aG]for f=1,4 do
local C=d+(f-1)*64
c.card(8,C,464,60,z(function()K.pick(a,f);a.side=aG end))if a.at==f and a.side==aG then c.ink(8,C,9,60)end
local k=bS(a,aG,f)c.wrapAt('«'..x(bT(a,aG,f))..'»',24,C+4,438,19,k and 1 or 2)
if k then c.text(24,C+36,k,438,15,true)end
end
d=d+260
c.text(16,d,g(-7378),448,16)for n=1,#a.ev do
local b,C=8+(n-1)%2*234,d+22+J((n-1)/2)*44
local i=am[a.ev[n][1]][8][a.ev[n][2]]c.card(b,C,230,40,z(function()K.ev(a,n)end))
if a.e==n then c.ink(b,C,7,40)end
c.text(b+14,C+10,x(i[1]),210,17,true)end
d=d+22+J((#a.ev+1)/2)*44
if a.e then local i=am[a.ev[a.e][1]][8][a.ev[a.e][2]];c.wrapAt(x(i[1])..': '..x(i[2]),16,d+2,444,19,2)end
c.btn(8,bl,228,48,g(-7379)..(a.left or 0),z(function()K.press(a)end))
c.btn(244,bl,228,48,g(-7380),z(function()bV(a)end))end
end,
[18]=function(am,aM,u,g,x,c,O,B)
return function(a,q)local ad=q>0 and math.abs(q-u.judge.right(a))or 0
local bm=' '..g(-7396)..(a.g==1 and g(-7397)or g(-7398))..g(-7399)..c.lower(x(am[a.n][a.lies][1]))..'.'
if a.g==1 and q==0 then O(0,g(-7400)..bm)elseif a.g==0 and q>0 then O(0,g(-7401)..bm)
elseif q==0 then O(B(1,3-(a.miss or 0)),g(-7402))else O(B(1,(ad==0 and 3 or ad==1 and 2 or 1)-(a.miss or 0)),ad==0 and g(-7403)or(q>u.judge.right(a)and g(-7404)or g(-7405))..' '..g(-7406)..c.lower(u.judge.right(a)==5 and u.judge.top()or x(aM[u.judge.right(a)]))..'.')end
end
end,
[19]=function(am,aM,u,bs,g,by,x,c,bB,z,bD)
return function(a)if not a.ev then u.judge.new(a,a.lv or 1)end
local i=am[a.n]if a.vote then
bB(i,72,2)c.wrapAt(a.msg or x(i[5]),122,102,346,21,4)c.wrap((a.won==6 and g(-7407)or a.won==7 and g(-7408)or g(-7409))
..g(-7410)..(1+i[4]==5 and c.lower(u.judge.top())or c.lower(x(aM[1+i[4]])))..'. '..(a.cir<0 and x(by[a.ct])or a.cir>0 and x(bs[a.ct])or g(-7411)),196,444,22,4)
c.btn(8,296,464,52,g(-7412),z(function()u.judge.rule(a,0)end))c.text(16,356,g(-7413),448,19)for f=1,5 do c.btn(8,380+(f-1)*48,464,44,f==5 and u.judge.top()or x(aM[f]),z(function()u.judge.rule(a,f)end))end
return
end
c.btn(8,70,228,44,'',z(function()a.side,a.at=6,nil end));c.text(14,82,x(i[6][1]),216,17,true)c.btn(244,70,228,44,'',z(function()a.side,a.at=7,nil end));c.text(250,82,x(i[7][1]),216,17,true)c.ink(a.side==6 and 12 or 248,108,220,4)c.wrapAt(a.msg or x(i[5])..g(-7414)..(a.miss or 0)..'/3.',16,120,448,18,1)
bD(a,a.side,142,630,u.judge.show)end
end,
[20]=function(a5,bv,g,D,bx,bA,x,c,bb,aa,B,M)
return function(k,f,bo,bY)local U=k.traits
if f=='eye'and U.eye then f='blind'end
if f=='deaf'or f=='shell'or f=='lame'then U[f]=U[f]or true
else
if U[f]then return nil end
U[f]=1
for I,i in ipairs(bv[f][3])do k.stats[i[1]]=B(1,k.stats[i[1]]-i[2])end
end
k.health=B(8,k.health-15);k.mood=aa((k.mood or 60)-25,0,100);k.stress=aa((k.stress or 0)+25,0,100)
if bY then k.pension=B(k.pension or 0,M((c.Civic.meanWeeklyWage(bb.Cities()[bb.S(c.hero)or k.startCid or 1])or 20)*0.35))end
local p=(bo and bo..' 'or'')..x(c.Story.TRAITS[f][1])..g(-7435)bx.add(p,true);c.log(g(-7436),p)
local Q=c.Jobs.current
if Q and not a5.f then local aT=D.unfit(k,Q.roleId,Q.craftId,Q.load);if aT then c.Jobs.quit();p=p..' '..g(-7437)end end
if not a5.f then bA.push('maimed',{n=p})end
return p
end
end,
[21]=function(V,N,aa,t,P,B,ab)
return function(a)a.aim,a.sh={},{}
for f,G in ipairs(a.ne)do
if G[2]==1 then
if G[3]>0 then G[3]=G[3]-1
else
local aI,bn=a.x,a.y
if t(5)<=(f==1 and 2 or 4)and#a.fr>0 then local r=a.fr[t(#a.fr)];if r[3]==1 then aI,bn=r[1],r[2]end end
if t(2)==1 then for d=2,N do a.aim[P(aI,d)]=f end;if a.lv>1 then local p=aI+(t(2)==1 and 1 or-1);if p>=1 and p<=V then for d=2,N do a.aim[P(p,d)]=f end end end
else local j=aa(bn-t(2)+1,2,N);for b=B(1,aI-2),ab(V,aI+2)do a.aim[P(b,j)]=f end end
G[4]=(G[4]or 0)+1;if G[4]>=2 then G[4],G[3]=0,1 end
end
end
end
for I=1,a.lv do if t(3)>1 then local b,d=aa(a.x+t(5)-3,1,V),aa(a.y+t(4)-3,2,N-1);a.sh[#a.sh+1]=P(b,d)end end
end
end,
[22]=function(u,bt,g,V,N,an,x,aa,t,O,P,aW,ab,aZ,bp)
return function(a)
if a.stars then return end
local o=P(a.x,a.y)local bh=a.low
for I,p in ipairs(a.sh)do
if p==o and not a.stars then if t(100)<=(a.m[o]==1 and 55 or bh and 60 or 85)then if bp(a,g(-7476))then return end end end
for I,r in ipairs(a.fr)do if r[3]==1 and P(r[1],r[2])==p and t(100)<=65 then r[3]=0 end end
if p>V and p<=V*(N-1)then a.m[p]=1 end
end
if a.aim[o]and a.m[o]~=1 and a.y<N then
if t(100)<=aa((bh and 32 or 78)-(an.s(3)-5)*4,10,92)then if bp(a,x(bt[ab(2,a.hit+1)]))then return end else a.msg=a.msg or g(-7477)end
end
for I,r in ipairs(a.fr)do if r[3]==1 and r[2]>1 then
local l=P(r[1],r[2])if a.aim[l]and a.m[l]~=1 and r[2]<N and t(100)<=45 then r[3]=0
else
local R=r[2]-1
if R==1 and aZ(a,r[1],1)then
elseif not aW(a,r[1],R)and not(r[1]==a.x and R==a.y)and t(10)<=(a.m[l]==1 and 5 or 8)and a.m[P(r[1],R)]~=2 then r[2]=R
elseif a.m[P(r[1],R)]==2 and t(2)==1 then a.m[P(r[1],R)]=0 end
end
end end
a.low=nil;a.t=a.t-1
if a.y==1 then
local R=0;for I,r in ipairs(a.fr)do if r[3]==1 then R=R+1 end end
local y=(a.hit==0 and 2 or a.hit==1 and 1 or 0)+(R>=2 and 1 or 0)+(a.sv>0 and 1 or 0)O(a.hit>=2 and 1 or y>=3 and 3 or y>=1 and 2 or 1,g(-7478)..R..g(-7479));return
end
if a.t<=0 then O(a.y>=N-1 and 0 or 1,g(-7480));return end
u.soldier.aim(a)
end
end,
[23]=function(g,an,c,S,t,P,aW,B,aZ,Z)
return function(a,b,d)a.msg=nil
local G=aZ(a,b,d)if G then
local i=a.ne[G]if B(S(b-a.x),S(d-a.y))<=2 and a.gr>0 then a.gr=a.gr-1
if t(100)<=70+an.s(3)*3 then i[2]=0;for o,f in pairs(a.aim)do if f==G then a.aim[o]=nil end end;a.msg=g(-7481)else a.msg=g(-7482)end
elseif t(100)<=42+an.s(6)*5 then i[3]=1;for o,f in pairs(a.aim)do if f==G then a.aim[o]=nil end end;a.msg=g(-7483)else a.msg=g(-7484)end
return Z(a)end
local r=aW(a,b,d)if B(S(b-a.x),S(d-a.y))>1 then c.err=g(-7485);return end
if r then
if a.fr[r][3]==0 then a.fr[r][3]=1;a.sv=a.sv+1;a.msg=g(-7486);return Z(a)end
c.err=g(-7487);return
end
if b==a.x and d==a.y then a.low=1;return Z(a)end
if a.m[P(b,d)]==2 then a.m[P(b,d)]=0;a.msg=g(-7488);return Z(a)end
a.x,a.y=b,d;Z(a)
end
end,
[24]=function(_,ae,u,g,V,N,c,af,A,z,O,J,bf,P,M,Z)
return function(a,d)local H=c.oy;c.oy=0
c.box(af-2,A-2,ae*V+4,_*N+4);c.box(af-3,A-3,ae*V+6,_*N+6)for f,C in ipairs({A+_-7,A+_*(N-1)+4})do
local k={};for i=0,14 do k[#k+1]=af+i*32;k[#k+1]=C+(i%2)*4 end;c.g:polyline(k);for n=1,#k,2 do k[n+1]=k[n+1]+3 end;c.g:polyline(k)
end
for C=1,N do for b=1,V do
local o=P(b,C);local v,q=af+(b-0.5)*ae,A+J((C-0.5)*_)if a.aim[o]and C<N then for i=0,5 do c.line(v-30+i*10,q+20,v-20+i*10,q-20)end end
if a.m[o]==1 then local k,j={},{};for i=0,10 do local l=i*0.6283;k[#k+1]=M(v+math.cos(l)*25);k[#k+1]=M(q+3+math.sin(l)*14);j[#j+1]=M(v+math.cos(l)*17);j[#j+1]=M(q+5+math.sin(l)*8)end;c.cut(v-17,q-6,34,18);c.g:polyline(k);c.g:polyline(j)
elseif a.m[o]==2 then for i=-1,1 do c.line(v+i*18-8,q-8,v+i*18+8,q+8);c.line(v+i*18+8,q-8,v+i*18-8,q+8)end;c.line(v-28,q,v+28,q)end
end end
for I,p in ipairs(a.sh)do local b,C=(p-1)%V+1,J((p-1)/V)+1;local v,q=af+(b-0.5)*ae,A+J((C-0.5)*_);for j=17,18 do local k={};for i=0,12 do k[#k+1]=M(v+math.cos(i*0.5236)*j);k[#k+1]=M(q+math.sin(i*0.5236)*j)end;c.g:polyline(k)end;c.ink(v-2,q-21,4,8);c.ink(v-2,q+14,4,8);c.ink(v-22,q-2,8,4);c.ink(v+14,q-2,8,4)end
for I,G in ipairs(a.ne)do local v,q=af+(G[1]-0.5)*ae,A+_/2
if G[2]==1 then c.ink(v-20,q-8,40,14);c.cut(v-12,q-3,24,4);c.ink(v-3,q+4,6,12);if G[3]>0 then c.cut(v-18,q-6,36,3);c.cut(v-26,q+9,52,16);c.text(v-26,q+9,g(-7489),52,14,true)end else c.line(v-18,q-8,v+18,q+8);c.line(v+18,q-8,v-18,q+8)end
end
for I,r in ipairs(a.fr)do bf(af+(r[1]-0.5)*ae,A+J((r[2]-0.5)*_),false,r[3]==0)end
bf(af+(a.x-0.5)*ae,A+J((a.y-0.5)*_),true)for C=1,N do for b=1,V do c.hit(af+(b-1)*ae,A+(C-1)*_,ae,_,z(function()u.soldier.tap(a,b,C)end),b..':'..C)end end
c.oy=H
c.bold(16,446,g(-7490)..a.hit..g(-1745),170,18);c.text(186,447,g(-7491)..a.t..g(-7492)..a.gr,240,17)c.wrap(a.msg or g(-7493),474,410,23,3)
c.btn(8,552,228,56,g(-7494),z(function()a.msg=nil;a.low=1;Z(a)end))c.btn(244,552,228,56,g(-7495),z(function()O(0,g(-7496))end))
end
end}