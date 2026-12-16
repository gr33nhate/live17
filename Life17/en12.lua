local w=L17
do
local b=w.V
local ac,af,H,Y,O,ar=w.math.fl,w.math.min,w.math.max,w.math.round,w.math.clamp,w.math.abs
local e,t,h,aI,ay=b.L,b.Hands,b.Pen,b.Rules,b.Odds
local p,T,E,q=t.G,t.finish,t.act,b.Scene.dice
local Z,aq,a3,M=b.World,b.Hero,b.Transit,b.Gigs
local aF,aA,at=math.sin,math.cos,math.pi
local function z(r)return e(r[1],r[2])end
local function ag()return b.elapsed or 0 end
p.wire={name={false,'The circuit'},at={438,64}}aI.add('wire',p.wire.name,{false,'Join every device to the fuse with the same number.'},
{false,'Tap a device, then lead the wire: tap the next nail or a farther one in a straight line. Wires do not cross and do not go through beams. Tap your own wire to cut it back to that place, but a metre is lost.'},
{false,'The wire on the reel is counted. The less you relay, the higher the mark.'})local bW,bX={0,1,0,-1},{-1,0,1,0}function p.wire.new(a,S)local J,av,s=S==1 and 5 or 6,S==3 and 6 or 5,S==1 and 3 or 4
local al
for U=1,60 do
if U%4==0 then b.pause(3)end
local aW,aD,ak={},{},0
for F=1,s do
local bm
for F=1,12 do
local D=q(J*av)if not aW[D]then
local f,bP,dd={D},{[D]=true},4+q(5)while#f<dd do
local R={}for Q=1,4 do local d,g=(D-1)%J+bW[Q],ac((D-1)/J)+bX[Q];local A=1+d+g*J
if d>=0 and d<J and g>=0 and g<av and not aW[A]and not bP[A]then
local bQ=0;for n=1,4 do local m,x=d+bW[n],g+bX[n];if m>=0 and m<J and x>=0 and x<av and bP[1+m+x*J]then bQ=bQ+1 end end
if bQ==1 then R[#R+1]=A end
end end
if#R==0 then break end
D=R[q(#R)];bP[D]=true;f[#f+1]=D
end
local m,x=f[1],f[#f]if#f>=4 and ar((m-1)%J-(x-1)%J)+ar(ac((m-1)/J)-ac((x-1)/J))>=2 then bm=f;break end
end
end
if not bm then break end
for F,u in ipairs(bm)do aW[u]=true end
aD[#aD+1]=bm;ak=ak+#bm-1
end
if#aD==s and(not al or ak>al.all)then al={list=aD,used=aW,all=ak};if ak>=s*4.6 then break end end
end
if not al then al={list={{1,2,3,4},{J+1,J+2,J+3,J+4},{2*J+1,2*J+2,2*J+3,2*J+4}},used={},all=9}end
a.w,a.h,a.p,a.l,a.b,a.cut=J,av,{},{},{},0
for c,f in ipairs(al.list)do a.p[c]={f[1],f[#f]};a.l[c]={}end
for u=1,J*av do if not al.used[u]and q(5)<=2 and#al.list==s then a.b[#a.b+1]=u end end
a.m=al.all+7-S;a.look=q(99999);a.sol=al.list
end
local function bl(a,u)for c,f in ipairs(a.p)do if f[1]==u or f[2]==u then return c,true end;for F,A in ipairs(a.l[c])do if A==u then return c,false end end end
for F,A in ipairs(a.b)do if A==u then return 0,true end end
end
function p.wire.left(a)local s=a.m-a.cut;for F,L in ipairs(a.l)do s=s-H(0,#L-1)end;return s end
local function bC(a,c)local L,f=a.l[c],a.p[c];return#L>1 and(L[#L]==f[1]or L[#L]==f[2])end
p.wire.joined=bC
function p.wire.tap(a,u)local c,cs=bl(a,u)
local D=a.at
local L=D and a.l[D]if L and#L>0 and u~=L[#L]and(not c or c==D and cs and L[1]~=u)and not bC(a,D)then
local m=L[#L];local d,g,G,r=(m-1)%a.w,ac((m-1)/a.w),(u-1)%a.w,ac((u-1)/a.w)if d~=G and g~=r then b.err=e(false,'A wire goes only straight: up, down or sideways.');return end
local s=H(ar(G-d),ar(r-g));local bd,be=(G>d and 1 or G<d and-1 or 0),(r>g and 1 or r<g and-1 or 0)for i=1,s do local A=1+d+bd*i+(g+be*i)*a.w;local R,n=bl(a,A);if R and not(A==u and R==D and n)then b.err=e(false,'That place is taken. Wires must not touch.');return end end
if s>p.wire.left(a)then b.err=e(false,'The reel is empty. Take off what is too long.');return end
for i=1,s do L[#L+1]=1+d+bd*i+(g+be*i)*a.w end
if bC(a,D)then
a.at=nil
local ak=true;for k=1,#a.p do ak=ak and bC(a,k)end
if ak then T(a.cut<=1 and 3 or a.cut<=4 and 2 or 1,e(false,'The switch clicks: it glows, it rings and it turns. No sparks, and that is the best part.'))end
end
return
end
if not c or c==0 then b.err=not D and e(false,'First tap a device or a fuse.')or e(false,'The wire does not reach there.');return end
local as=a.l[c]if cs then
if#as==1 and as[1]==u then a.l[c]={};a.at=nil;return end
if#as>1 then a.cut=a.cut+1 end
a.l[c]={u};a.at=c
else for k,A in ipairs(as)do if A==u then if k<#as then for o=#as,k+1,-1 do as[o]=nil end;a.cut=a.cut+1 end;a.at=c;break end end end
if a.cut>=a.m-4 then T(0,e(false,'The whole reel went to scraps. The owner lit a candle without a word.'))end
end
local function cR(c,d,g)if c==1 then
h.path({d-5,g-2,d-2,g-10,d,g-3,d+2,g-10,d+5,g-2});h.box(d-5,g+8,10,9);h.path({d-5,g+12,d+5,g+12});h.ball(d,g-4,13,2)elseif c==2 then
h.ball(d,g+14,3,1);h.shape({d-15,g+10,d-10,g+2,d-9,g-8,d-3,g-15,d+3,g-15,d+9,g-8,d+10,g+2,d+15,g+10},3)
elseif c==3 then
h.ball(d,g-3,3,1);for k=0,2 do local m=k*2.094+0.4;h.shape(h.oval(d+aA(m)*8,g-3+aF(m)*8,6,5,8),4)end;h.ball(d,g-3,15,2);h.solid(d-9,g+13,18,4)else
h.ball(d-5,g-1,7,4);h.solid(d+6,g-7,8,3);h.ball(d+10,g+4,3,1);h.box(d-16,g-13,32,27)
end
end
local function cY(a)local i=ac(af(438/a.w,400/a.h));return i,ac(240-i*a.w/2),130 end
local function dh(c,aQ,bU,aR,bV)local aS=bU==bV;local m,x=af(aQ,aR),af(bU,bV);local s=H(ar(aQ-aR),ar(bU-bV))if c==1 then if aS then b.ink(m,x-3,s,7)else b.ink(m-3,x,7,s)end
elseif c==2 then if aS then b.ink(m,x-5,s,3);b.ink(m,x+3,s,3)else b.ink(m-5,x,3,s);b.ink(m+3,x,3,s)end
elseif c==3 then for k=0,s-8,14 do if aS then b.ink(m+k,x-4,9,9)else b.ink(m-4,x+k,9,9)end end
else if aS then b.ink(m,x-1,s,3)else b.ink(m-1,x,3,s)end;for k=4,s-4,14 do if aS then b.ink(m+k,x-6,3,13)else b.ink(m-6,x+k,13,3)end end end
end
function p.wire.draw(a,g)local i,bp,bq=cY(a)local bj=p.wire.left(a)b.text(16,70,e(false,'Wire on the reel, m: ')..bj..e(false,' · scraps ')..a.cut,410,19)local function D(u)return bp+((u-1)%a.w+0.5)*i,bq+(ac((u-1)/a.w)+0.5)*i end
h.show('wire'..a.look,8,116,471,548,function()for c,f in ipairs(a.p)do for n=1,2 do
local d,o=D(f[n]);local j=i/2-8
if n==1 then cR(c,d,o)else h.solid(d-4,o-16,8,5);h.solid(d-4,o+12,8,5);h.shape({d-9,o-11,d+9,o-11,d+9,o+12,d-9,o+12},2)end
h.box(d-j,o-j,j*2,j*2);h.box(d-j-3,o-j-3,j*2+6,j*2+6)
end end
for F,u in ipairs(a.b)do local d,o=D(u);local j=i/2-5
for k=0,2 do h.path({d-j,o-j+12+k*(j*0.6),d+j*0.2,o-j+9+k*(j*0.6),d+j,o-j+13+k*(j*0.6)})end
h.shape({d-j,o-j,d+j,o-j,d+j,o+j,d-j,o+j},4)end
for u=1,a.w*a.h do local d,o=D(u);h.ball(d,o,3,1)end
for n=0,3 do h.ball(n%2==0 and bp-4 or bp+i*a.w+4,n<2 and bq-4 or bq+i*a.h+4,4,2)end
h.box(bp-10,bq-10,i*a.w+20,i*a.h+20);h.box(bp-13,bq-13,i*a.w+26,i*a.h+26)end)b.oy=b.oy or 0;local R=b.oy;b.oy=0
for c,L in ipairs(a.l)do
for k=2,#L do local aQ,br=D(L[k-1]);local aR,bs=D(L[k]);local j=i/2-5
local F,cU=bl(a,L[k-1]);local F,cV=bl(a,L[k]);local bd,be=(aR>aQ and 1 or aR<aQ and-1 or 0),(bs>br and 1 or bs<br and-1 or 0)if cU then aQ,br=aQ+bd*j,br+be*j end;if cV then aR,bs=aR-bd*j,bs-be*j end
dh(c,aQ,br,aR,bs)end
for k,A in ipairs(L)do local F,n=bl(a,A);if not n then local d,o=D(A);local cg=a.at==c and k==#L;local j=cg and 11 or 6;b.ink(d-j,o-j,j*2+1,j*2+1);if cg then b.cut(d-6,o-6,13,13)end end end
end
for c,f in ipairs(a.p)do for n=1,2 do local d,o=D(f[n]);local j=i/2-8
b.cut(d+j-19,o-j+1,18,20);b.bold(d+j-20,o-j+1,tostring(c),18,17,true)if a.at==c and#a.l[c]>0 and a.l[c][1]==f[n]then for k=4,6 do b.box(d-j-k,o-j-k,(j+k)*2,(j+k)*2)end end
end end
for u=1,a.w*a.h do local d,o=D(u);b.hit(d-i/2,o-i/2,i,i,E(function()p.wire.tap(a,u)end),'nail '..u)end
b.oy=R
b.wrap(a.at and e(false,'Lead wire ')..a.at..e(false,' to its pair with the same number.')or e(false,'Tap a device and lead the wire to the fuse with the same number.'),534,444,23,2)
b.btn(8,594,464,58,e(false,'Call another man'),E(function()a.quit=1;T(0,e(false,'Another man put in the light. You held the ladder.'))end))end
p.wheel={name={false,'Change the wheel'},at={438,64}}
aI.add('wheel',p.wheel.name,{false,'Take off the flat wheel and put on the spare. Make fewer than four mistakes.'},{false,'First decide whether the car needs a support. Then undo the nuts: the number on a nut is how many turns it still needs. After each turn take the next nut but one, not a neighbour and not the same one: the good ones are ringed. Think ahead so as not to get stuck.'},
{false,'There is one drop of oil: after it any nut may be taken. No mistakes is three stars, each mistake costs.'})local bx={{false,'Support'},{false,'Undo'},{false,'Lift'},{false,'Tighten'}}
local b0={{{false,'A bottle from the boot rolled off down the road by itself and vanished round the bend.'},{false,'The car went after the bottle. You caught it by the ditch.'}},
{{false,'It rained at night. Your heel sank into the roadside up to the lace.'},{false,'The jack went down, the car stayed where it was. You dug it out.'}},
{{false,'A dry level road, fit for dancing. The grasshoppers have begun.'},{false,'You put it there, stood a while and took it away. All was steady anyway.'}}}
function p.wheel.new(a,S)a.st,a.where,a.n,a.err,a.oil,a.last=1,q(3),{0,0,0,0,0},0,1,nil
local c=q(5)local function aB(Q)c=(c-1+Q)%5+1;a.n[c]=a.n[c]+1 end
for F=1,5 do aB(2)end
for F=1,1+S*2 do aB(q(2)==1 and 2 or 3)end
end
local function W(a,aG)a.err=a.err+1;a.msg=aG
if a.err>=4 then T(0,e(false,'The wheel is jammed askew. The nuts lie in the grass, and two of them are grasshoppers.'));return true end
end
function p.wheel.prop(a,c)a.put=c~=3 and a.where==c and c or nil
if a.where==c then a.msg=c==3 and e(false,'Right: it is level here.')or c==1 and e(false,'Stones under the wheels. The car thought better of leaving.')or e(false,'A board under the jack. It will not sink now.')
else if W(a,z(b0[a.where][2]))then return end;a.put=a.where~=3 and a.where or nil end
a.st=2
end
function p.wheel.across(a,c)return not a.last or(c-a.last)%5==2 or(c-a.last)%5==3 end
function p.wheel.nut(a,c)if a.st~=2 and a.st~=4 then return end
if a.n[c]<1 then b.err=a.st==2 and e(false,'This one is off already.')or e(false,'This one is tight already.');return end
local cW=p.wheel.across(a,c)or a.free
a.n[c]=a.n[c]-1;a.msg=nil
if not cW and W(a,a.last==c and e(false,'The same nut twice in a row. The wheel creaked and turned sideways.')or e(false,'A neighbouring nut. The wheel went askew.'))then return end
a.free=nil;a.last=c
local bj=0;for k=1,5 do bj=bj+a.n[k]end
if bj>0 then return end
if a.st==2 then a.st,a.last,a.msg=3,nil,nil;return end
T(a.err==0 and 3 or a.err==1 and 2 or 1,a.err==0 and e(false,'The wheel sits as if born there. The old one lies in the boot, thinking.')or e(false,'It goes. It wags a little, like a happy dog.'))
end
function p.wheel.lift(a)a.st,a.last,a.msg=4,nil,nil;for k=1,5 do a.n[k]=1 end end
local function bT(d,g,j,aS)if aS then h.ball(d,g,5,1);h.ball(d,g,j*0.5,2);h.ball(d,g+3,j+5,1,j-5);return end
h.ball(d,g,5,1);for c=0,4 do local m=c*2*at/5;h.ball(d+aA(m)*j*0.36,g+aF(m)*j*0.36,2.5,1)end
h.ball(d,g,j*0.58,2);h.ball(d,g,j,1)end
local function c9(a)local aV,ah,bn=b.year<1948,a.st==3,a.where==1 and 0.085 or 0
local cM,cN=128,372
local function D(m,d,g)return cM+d*aA(m)-g*aF(m),cN+d*aF(m)+g*aA(m)end
local a4=bn-(ah and 0.075 or 0)
local function aN(...)local k,R={...},{};for c=1,#k,2 do R[c],R[c+1]=D(a4,k[c],k[c+1])end;return R end
local function ae(aT,...)h.shape(aN(...),aT)end
local function aZ(d,g,j,aT,x)local m,Q=D(a4,d,g);h.ball(m,Q,j,aT,x)end
local j=aV and 37 or 34
local function bb(d,g)return D(bn,d,g)end
if a.put==1 then for F,k in ipairs({{46,0},{-46,0}})do local d,g=bb(k[1],k[2]-9);h.shape(h.soft({d-13,g+9,d-10,g-8,d+4,g-12,d+13,g-3,d+13,g+9},1),3)end end
if ah then
local d,g=bb(150,0);local F,v=D(a4,150,aV and-42 or-26)h.solid(d-18,v,36,5);local av=g-v-12
for c=0,1 do local m,x=v+5+av*c/2,v+5+av*(c+1)/2;h.path({d-14,m,d+14,x});h.path({d+14,m,d-14,x});h.path({d-11,m,d+17,x});h.path({d+11,m,d-17,x})end
h.solid(d-22,g-8,44,8)if a.put==2 then h.box(d-40,g,80,9)end
local m,x=D(a4,210,-j);h.ball(m,x,5,1);h.ball(m,x,15,2)
local G,r=bb(304,0);bT(G,r-j,j)elseif a.put==2 then local d,g=bb(150,0);h.box(d-40,g-2,80,9)end
local cr=a.where==2 and 6 or 0
do local d,g=D(a4,0,-j+cr);bT(d,g,j)end
if not ah then local d,g=D(a4,210,-j+cr);bT(d,g,j,true)end
local function by(d,az,cK)local f={};for c=0,12 do local n=at+c*at/12;f[#f+1]=d+aA(n)*az;f[#f+1]=cK+aF(n)*az end;return aN(table.unpack(f))end
if aV then
h.shape(by(0,50,-38),4);h.shape(by(210,50,-38),4);ae(1,44,-34,166,-34,166,-27,44,-27)aZ(250,-98,12,2);aZ(250,-98,5,1);ae(1,244,-86,250,-86,250,-60,244,-60)ae(3,-24,-92,-24,-126,24,-126,24,-92);ae(3,34,-92,34,-126,84,-126,90,-92)h.path(aN(29,-130,29,-40));h.path(aN(94,-86,94,-40));ae(1,68,-78,84,-78,84,-74,68,-74)
for c=0,5 do h.path(aN(124+c*13,-82,124+c*13,-52))end
ae(1,232,-96,240,-96,240,-40,232,-40)ae(1,-44,-140,104,-140,108,-132,-44,-132)ae(2,-38,-34,-38,-134,92,-134,100,-96,236,-92,236,-34)else
h.shape(by(0,42,-26),2);h.shape(by(210,42,-26),2)
aZ(256,-56,8,2,9);ae(1,-66,-62,-58,-62,-58,-50,-66,-50)ae(1,236,-36,270,-36,270,-27,236,-27);ae(1,-74,-36,-44,-36,-44,-27,-74,-27)ae(3,12,-82,30,-112,72,-112,72,-82);ae(3,79,-82,79,-112,116,-112,150,-82)h.path(aN(76,-116,76,-30));h.path(aN(154,-78,150,-30));ae(1,84,-70,100,-70,100,-66,84,-66);ae(1,12,-70,28,-70,28,-66,12,-66)
h.path(aN(-60,-58,250,-56))ae(2,-66,-26,-68,-66,-56,-78,-6,-84,20,-116,34,-122,112,-122,124,-116,162,-80,246,-72,264,-58,266,-26)end
local b1,b3=D(bn,-124,0)for n=0,3 do h.path({8,b3+n+(8-b1)*bn,471,b3+n+(471-b1)*bn})end
if a.where==1 then local d,g=bb(318,0);h.solid(d-3,g-62,5,62);h.shape({d-22,g-62,d,g-100,d+22,g-62},2);h.shape({d-9,g-68,d+9,g-68,d+9,g-80},1)
elseif a.where==2 then for c,k in ipairs({{58,390,34},{190,398,44},{330,392,50},{424,400,30}})do h.ball(k[1],k[2],k[3],c%2==0 and 4 or 3,7)end
for c=0,14 do local d,g=20+c*31,146+c*47%90;h.path({d,g,d-7,g+16})end
else for c=0,3 do h.solid(40+c*120,396,56,5)end end
for c=0,2 do local d=28+c*170;local g=158+c*47%30;h.path({d,g,d+10,g-8,d+20,g})end
h.hill(150,340,130,70);h.hill(370,340,150,96)end
local ap,N,az=240,280,140
local function cO(a)h.show('wheel_n'..(a.st==2 and 1 or 2),8,128,471,432,function()if a.st==4 then h.ball(ap,N,20,2)else h.ball(ap,N,20,3)end
for c=0,4 do local m=(c+0.5)*2*at/5-at/2;h.ball(ap+aA(m)*82,N+aF(m)*82,11,1)end
h.ball(ap,N,100,2);h.ball(ap,N,106,2);h.ball(ap,N,121,1);h.ball(ap,N,124,2)if a.st==2 then h.ball(ap,N+6,az+8,1,az-2)else h.ball(ap,N,az,1)end
local f={};for c=0,24 do local m=at+c*at/24;f[#f+1]=ap+aA(m)*168;f[#f+1]=N+16+aF(m)*160 end
h.path(f);for n=1,2 do local k={};for c=1,#f,2 do k[c],k[c+1]=f[c],f[c+1]-n end;h.path(k)end;h.mark(f)h.path({8,N+16,ap-168,N+16});h.path({ap+168,N+16,471,N+16});h.lines(8,150,463,9,4)for n=0,3 do h.path({8,(a.st==2 and 422 or 427)+n,471,(a.st==2 and 422 or 427)+n})end
end)local function bg(d,g,j)local f={};for n=0,6 do f[#f+1]=Y(d+aA(n*at/3)*j);f[#f+1]=Y(g+aF(n*at/3)*j)end;b.g:polyline(f)end
for c=1,5 do
local m=(c-1)*2*at/5-at/2;local d,o=Y(ap+aA(m)*58),Y(N+aF(m)*58)local s=a.n[c]if a.st==2 and s==0 then b.ink(d-4,o-4,9,9);bg(d,o,10)
elseif a.st==4 and s==0 then for j=1,18 do bg(d,o,j)end
else
bg(d,o,19);bg(d,o,18)if a.st==2 then b.bold(d-18,o-12,tostring(s),36,22,true)else b.ink(d-3,o-3,7,7)end
if a.last and(a.free or p.wheel.across(a,c))then for j=23,26 do bg(d,o,j)end end
end
b.hit(d-32,o-32,64,64,E(function()p.wheel.nut(a,c)end),'nut '..c)
end
end
function p.wheel.draw(a,g)if not a.st then p.wheel.new(a,2)end
for c,v in ipairs(bx)do local d=8+(c-1)*106
if c==a.st then b.bold(d,68,c..'. '..z(v),106,16);b.line(d,90,d+92,90);b.line(d,91,d+92,91);b.line(d,92,d+92,92)else b.text(d,68,c..'. '..z(v),106,16)end end
local R=b.oy;b.oy=0
if a.st==1 or a.st==3 then h.show('wheel_c'..a.st..a.where..(a.put or 0)..(b.year<1948 and 1 or 2),8,128,471,412,function()c9(a)end)else cO(a)end
b.oy=R
local n=e(false,'Mistakes: ')..a.err..e(false,' of 4')if a.st==1 then
local B=b.wrap(z(b0[a.where][1]),402,444,24,3)
b.bold(16,B+4,e(false,'What goes under?'),440,20)for c,v in ipairs({e(false,'Stones under the wheels'),e(false,'A board under the jack'),e(false,'Nothing, it stands well')})do b.btn(8,490+(c-1)*56,464,50,v,E(function()p.wheel.prop(a,c)end))end
elseif a.st==3 then
b.wrap(e(false,'The nuts are off and the car is on the jack. The spare is waiting.'),406,444,24,2)b.text(16,462,n,440,18)b.btn(8,500,464,62,e(false,'Put on the spare'),E(function()p.wheel.lift(a)end))
else
b.bold(16,424,n,440,19)local B=452;if a.msg then B=b.wrap(a.msg,B,444,24,2)end
if not a.msg or not a.last then b.wrap((a.free and e(false,'The oil has dripped. Any nut will do now.'))or(not a.last and(a.st==2 and e(false,'Undo the nuts. The number is how many turns are left. Begin with any.')or e(false,'Now tighten each one once. Begin with any.')))
or e(false,'Next but one: the good ones are ringed.'),B,444,24,3)end
if a.st==2 then b.btn(8,548,464,56,a.free and e(false,'Dripped: take any')or a.oil>0 and e(false,'A drop of oil · once')or e(false,'The oil is gone'),E(function()if a.oil>0 and a.last then a.oil,a.free,a.msg=0,1,nil elseif a.oil>0 then b.err=e(false,'Not needed yet: begin with any.')end end))end
end
end
p.motor={name={false,'The engine is silent'},at={438,64}}aI.add('motor',p.motor.name,{false,'Find what broke, replace it and start the engine.'},{false,'The upper row is the way of petrol, the lower one the way of the spark. Tap a circle behind a part to see whether it reaches that place: a tick means yes, a cross means no. The broken part is the one it reaches but does not leave. Tap the part and replace it.'},
{false,'A check takes three minutes, a replacement eight. Begin in the middle, it is faster.'})local bu={{{false,'Tank'},{false,'Tap'},{false,'Pump'},{false,'Filter'},{false,'Carburettor'}},{{false,'Battery'},{false,'Cable'},{false,'Coil'},{false,'Distributor'},{false,'Plugs'}}}
function p.motor.new(a,S)local s=S==1 and 1 or S==2 and q(2)or 2
a.f,a.s={},{};while#a.f<s do local m,x=q(2),q(5);if not a.f[1]or a.f[1][1]~=m or a.f[1][2]~=x then a.f[#a.f+1]={m,x}end end
a.all,a.t,a.wrong,a.looks=s,14+s*21,0,0
end
local function b5(a,j,c)for u,l in ipairs(a.f)do if l[1]==j and l[2]==c then return u end end end
function p.motor.flows(a,j,c)for k=1,c do if b5(a,j,k)then return false end end;return true end
local function aC(j,c)return j*10+c end
local function bS(a,s)a.t=a.t-s;if a.t<=0 and not a.stars then T(0,e(false,'The hour is gone, the engine is not. You closed the bonnet politely and sent for a mechanic.'));return true end end
function p.motor.look(a,j,c)if a.s[aC(j,c)]then return end;a.looks=a.looks+1;a.s[aC(j,c)]=p.motor.flows(a,j,c)and 1 or 2;a.msg=a.s[aC(j,c)]==1 and e(false,'It comes through. All is sound up to here.')or e(false,'Dry and dark. The fault is somewhere before.');bS(a,3)end
function p.motor.swap(a)local j,c=a.pr,a.pk;if not j then return end
local u=b5(a,j,c);a.pr,a.pk=nil,nil
if u then
table.remove(a.f,u);for k=1,5 do if a.s[aC(j,k)]==2 then a.s[aC(j,k)]=nil end end
a.msg=e(false,'The old part fell to pieces in your hands. It was the one.')
else a.wrong=a.wrong+1;a.msg=e(false,'You took it off and held it to the light: sound. You put in a new one, a pity.')end
bS(a,8)end
function p.motor.start(a)if#a.f==0 then T(a.wrong==0 and a.looks<=a.all*3 and 3 or a.wrong<=1 and 2 or 1,e(false,'It sneezed, thought and began to speak evenly. The birds flew up, and so nearly did you.'));return end
a.msg=p.motor.sign(a);bS(a,2)end
function p.motor.sign(a)local m,x=not p.motor.flows(a,1,5),not p.motor.flows(a,2,5)return m and x and e(false,'It does not catch, the plugs are dry and dark: neither petrol nor spark.')or m and e(false,'There is a spark but the plugs are dry: no petrol comes.')or e(false,'It smells of petrol, but there is no spark.')
end
local function c7(j,c,d,g)if j==1 then
if c==1 then h.solid(d-5,g-24,10,5);h.path({d-20,g+4,d+20,g+4});h.shape({d-26,g-14,d-18,g-19,d+18,g-19,d+26,g-14,d+26,g+18,d-26,g+18},3)elseif c==2 then h.solid(d-14,g-20,28,6);h.solid(d-2,g-14,5,12);h.ball(d,g+4,10,2);h.box(d-26,g-2,52,12)
elseif c==3 then h.limb(d-8,g-4,3,d-24,g-22,3,2);h.ball(d,g,8,1);h.ball(d,g,20,3)elseif c==4 then for k=-2,2 do h.path({d+k*6,g-10,d+k*6,g+16})end;h.solid(d-18,g-18,36,6);h.shape({d-16,g-12,d+16,g-12,d+13,g+20,d-13,g+20},2)else h.ball(d,g-14,18,4,6);h.box(d-10,g-10,20,12);h.shape({d-20,g+2,d+20,g+2,d+14,g+20,d-14,g+20},3);h.solid(d-24,g-2,8,4)end
else
if c==1 then h.solid(d-18,g-22,8,7);h.solid(d+10,g-22,8,7);h.path({d-18,g,d-8,g});h.path({d+8,g,d+18,g});h.path({d+13,g-5,d+13,g+5});h.box(d-25,g-15,50,34)elseif c==2 then for n=0,2 do h.path({d-26,g+n,d-14,g-12+n,d-2,g+n,d+10,g+12+n,d+26,g-4+n})end;h.ball(d-25,g,4,1);h.ball(d+25,g-4,4,1)
elseif c==3 then for k=0,5 do h.path({d-15,g-12+k*5,d+15,g-9+k*5})end;h.solid(d-5,g-24,10,8);h.box(d-15,g-16,30,36)elseif c==4 then for k=-2,2 do h.solid(d+k*8-2,g-24+ar(k)*3,5,9)end;h.shape({d-22,g-8,d-14,g-16,d+14,g-16,d+22,g-8,d+22,g+4,d-22,g+4},1);h.box(d-10,g+4,20,16)
else for k=-1,1 do local m=d+k*16;h.solid(m-2,g-24,4,8);h.box(m-4,g-16,8,14);h.solid(m-6,g-2,12,7);h.path({m,g+5,m,g+16,m+5,g+18})end end
end
end
function p.motor.draw(a,g)b.text(16,70,e(false,'Minutes left: ')..a.t,400,19)local function D(j,c)return 46+(c-1)*79,j==1 and 196 or 346 end
h.show('motor',8,116,471,448,function()for j=1,2 do for c=1,5 do local d,o=D(j,c);c7(j,c,d,o)end end
h.ball(438,196,12,1);for c=0,3 do local m=c*at/2+0.6;h.shape(h.oval(438+aA(m)*20,196+aF(m)*20,11,9,8),2)end
for c=0,2 do local x=250+c*46;for k=0,3 do h.path({412,x+8+k*8,464,x+8+k*8})end;h.box(410,x,56,40)end
h.shape({404,152,471,152,471,402,404,402},2);h.lines(404,402,67,14,3);h.box(404,402,67,14)for j=1,2 do local o=j==1 and 196 or 346;for n=0,j==1 and 5 or 1 do if j==2 or n==0 or n==5 then h.path({20,o+34+n,404,o+34+n})end end
for c=1,5 do local d=D(j,c);h.path({d,o+22,d,o+34})end end
end)local R=b.oy;b.oy=0
for j=1,2 do
b.bold(14,j==1 and 132 or 282,j==1 and e(false,'Petrol')or e(false,'Spark'),200,17)for c=1,5 do
local d,o=D(j,c)if a.pr==j and a.pk==c then for k=0,2 do b.box(d-36+k,o-30+k,72-k*2,58-k*2)end end
local i=a.s[aC(j,c)];local ai=d+26
b.cut(ai-13,o+24,26,26);b.box(ai-13,o+24,26,26);b.box(ai-12,o+25,24,24)if i==1 then b.g:polyline({ai-7,o+37,ai-2,o+43,ai+8,o+30});b.g:polyline({ai-7,o+38,ai-2,o+44,ai+8,o+31})elseif i==2 then for n=0,1 do b.line(ai-7+n,o+30,ai+7+n,o+44);b.line(ai+7+n,o+30,ai-7+n,o+44)end
else b.ink(ai-2,o+35,5,5)end
b.text(d-38,o+54,z(bu[j][c]),76,13,true)b.hit(d-38,o-32,76,54,E(function()a.pr,a.pk=j,c end),'part '..j..c)b.hit(ai-22,o+22,44,34,E(function()p.motor.look(a,j,c)end),'look '..j..c)end
end
b.oy=R
b.wrap(a.msg or p.motor.sign(a),424,444,25,3)
b.btn(8,512,464,62,a.pr and e(false,'Replace: ')..b.lower(z(bu[a.pr][a.pk]))..e(false,' · 8 min')or e(false,'Tap a part to replace it'),E(function()if a.pr then p.motor.swap(a)end end))b.btn(8,582,464,68,e(false,'Start it · 2 min'),E(function()p.motor.start(a)end))
end
local V={}b.Fix=V
local bw={wheel={{false,'A bang, and the car began to limp. A flat tyre.'},{false,'A wheel quietly left the game. It says "everlasting" on it.'}},motor={{false,'The engine coughed and fell silent as if it remembered an insult.'},{false,'Something sighed under the bonnet, and one could hear the grasshoppers.'}}}
function V.breakdown(a,aT)a.broken=aT or(q(2)==1 and'wheel'or'motor');a.tried=nil
a.msg=(a.msg and a.msg..' 'or'')..z(bw[a.broken][q(2)])end
local function cp()local f=b.person;local s=H(aq.craftLevel(f,6),aq.craftLevel(f,19));return s>=35 and 1 or s>=12 and 2 or 3 end
V.level=cp
function V.begin(aT,c_,_,c3)if t.cur and not t.cur.stars then t.kept=t.cur end
t.cur=nil
local X={id=c_,lv=cp(),back=_,hard=1};for c,r in pairs(c3 or{})do X[c]=r end
return t.gig(aT,X)end
function V.price(a,_)local A=b.Jobs.current;local r=_=='way'and a3.getVehicle(a.v);return r and a3.fixCost(r)or H(2,Y((A and A.weeklyPay or 30)*0.12))end
local function ch(a,_,v)if _=='run'then b.Runs.lose(a,v)else b.Way.apply(a,{t=v})end end
function V.self(a,_)if a.tried then return false end;return w.tx(function()a.msg=nil;return V.begin(a.broken,'fix_'.._,_)end)end
function V.hire(a,_)
local s=V.price(a,_)if b.person.cash<s then b.err=e(false,'The mechanic asks for ')..b.dollars(s)..e(false,'. You do not have that much.');return false end
return w.tx(function()b.person.cash=b.person.cash-s;ch(a,_,50);a.broken,a.tried=nil,nil;a.msg=e(false,'The mechanic came, hummed and struck once. He took the money for knowing where.');return true end)
end
function V.wait(a,_)return w.tx(function()if _=='way'and(b.hour or 8)>=19 then b.Way.night();a=b.Way.cur;if not a then return true end else ch(a,_,150)end
a.broken,a.tried=nil,nil;a.msg=e(false,'Over two hours later a man with spanners drove by. He took no money, only your word that you will help the next one.');return true
end)end
function V.panel(a,g,_)if a.tried then g=b.wrap(e(false,'You did not manage it yourself. The mechanic is left.'),g,444,22,2)+4 end
local aP=560
if not a.tried then b.btn(8,aP,464,56,a.broken=='wheel'and e(false,'Change the wheel yourself')or e(false,'Look for the fault yourself'),function()V.self(a,_)end)end
b.btn(8,aP+62,464,56,e(false,'Call a mechanic · 50 min, ')..b.dollars(V.price(a,_)),function()V.hire(a,_)end)b.btn(8,aP+124,464,56,e(false,'Wait for a kind soul · 2.5 h'),function()V.wait(a,_)end)
end
function V.service(r)local f,s=b.person,a3.fixCost(r)if r.cond>=9 then b.err=e(false,'Nothing to mend.');return false end
if f.cash<s then b.err=e(false,'You need ')..b.dollars(s)..'.';return false end
return w.tx(function()f.cash=f.cash-s;r.cond=af(10,r.cond+4);a3.syncHere();b.err=e(false,'Mended. The bill is longer than the list of faults.');return true end)
end
function V.garage(r)local f=b.person
if r.cond>=9 then b.err=e(false,'Nothing to mend.');return false end
if V.day==ag()then b.err=e(false,'You have lain under the car today already.');return false end
if f.energy<22 then b.err=e(false,'You need 22 energy.');return false end
if not b.Week.spend(120)then return false end
return w.tx(function()V.day=ag();f.energy=f.energy-12;return V.begin(r.kind=='car'and q(3)>1 and'motor'or'wheel','fix_home','transit',{v=r.id})end)end
M.NAMES.fix_run,M.NAMES.fix_way,M.NAMES.fix_home={false,'By the roadside'},{false,'By the roadside'},{false,'With your own hands'}
local function bK(K)if K>0 then aq.gainCraft(b.person,6,K);return aq.craftName(6)..' +'..K..'. 'end;return''end
local bt={40,35,25,15}function M.ENDS.fix_run(a,K)local j=b.Runs.cur;if not j then return''end
b.Runs.lose(j,bt[K+1]);j.msg=nil
if K>0 then j.broken,j.tried=nil,nil;return bK(K)..e(false,'It took minutes: ')..bt[K+1]..'.'end
j.tried=1;return e(false,'A mechanic is needed, and he takes money.')end
function M.ENDS.fix_way(a,K)
local j=b.Way.cur;if not j then return''end
b.Way.apply(j,{t=bt[K+1],e=-5});j.msg=nil
if K>0 then j.broken,j.tried=nil,nil;return bK(K)..e(false,'It took minutes: ')..bt[K+1]..'.'end
j.tried=1;return e(false,'A mechanic is needed, and he takes money.')
end
function M.ENDS.fix_home(a,K,X)local r=a3.getVehicle(X.v);if not r then return''end
local s=({-1,2,4,6})[K+1];r.cond=O(r.cond+s,1,10);a3.syncHere()return K==0 and e(false,'It got worse. Now only the garage can help.')or bK(K)..e(false,'Condition: ')..r.cond..'/10.'
end
t.ROLE[34],t.ROLE[31],t.ROLE[110],t.ROLE[32],t.ROLE[33],t.ROLE[85]='motor','load','load','wheel','wheel','wheel't.BY[17]='wire't.CALL.wire={false,'The new house is dark, and the tenants have moved in with bulbs in their hands.'}
t.CALL.wheel={false,'The wheel is on its rim, the run is in an hour, and the nuts remember the last century.'}t.CALL.motor={false,'The director\'s car is silent. The director is not.'}
t.THANKS.wire={false,'In the house you wired nothing has blown yet. The neighbours come to look.'}t.THANKS.wheel={false,'The driver you changed a wheel for came to say it is still round.'}
t.THANKS.motor={false,'The engine you revived now starts at a glance. They send you greetings and a can of oil.'}M.GAME.wire,M.GAME.wheel,M.GAME.motor={false,'a circuit'},{false,'a wheel'},{false,'an engine'}
M.JOB[#M.JOB+1]={'shed',{false,'Put light in a shed'},{false,'The owner fears the dark, the cow fears electricity.'},'wire',150,12,1.1,17,nil,nil,nil,1895}M.JOB[#M.JOB+1]={'flat',{false,'A wheel by the road'},{false,'The wedding car has stopped and the bride holds the lantern.'},'wheel',90,14,0.9,6,nil,nil,nil,1912}
M.JOB[#M.JOB+1]={'tractor',{false,'Revive a tractor'},{false,'It has stood since spring. There is a nest in the cab; please keep quiet.'},'motor',150,14,1.2,6,nil,nil,nil,1920}
w.reg('repair',{reset=function()V.day=nil end})
end
do
local b=w.V
local ac,af,H,Y,O=w.math.fl,w.math.min,w.math.max,w.math.round,w.math.clamp
local e,t,h,aI,ay=b.L,b.Hands,b.Pen,b.Rules,b.Odds
local p,T,E,q=t.G,t.finish,t.act,b.Scene.dice
local M,a_=b.Gigs,b.EduLaw
local function z(r)return e(r[1],r[2])end
local aL={{{false,'Fedor Kryazh'},false,52,1,{false,'Made off with the statue of a donkey from the square. It is bronze and weighs as much as a donkey.'},{
{{false,'The sweeper'},{false,'I saw a barrow at night, and ears in the barrow.'},{false,'That night he mended my roof until morning.'}},{{false,'The scrap dealer'},{false,'He brought a hoof and asked if I took the rest.'},{false,'Another man brought me bronze, one in a hat.'}},
{{false,'A neighbour'},{false,'Something stands under a sheet in the shed, and it shines.'},{false,'Under the sheet in the shed is a chest. I covered it myself.'}},
{{false,'The tracks'},{false,'The wheel marks lead from the square to his gate.'},{false,'The wheel marks end at another gate, across the street.'}}}},{{false,'Clara Muller'},true,44,2,{false,'Sold tickets for the end of the world. The end did not take place and the money was not returned.'},{
{{false,'A buyer'},{false,'I took two seats in the stalls. Here they are.'},{false,'The tickets were sold by a woman a head taller.'}},{{false,'The printer'},{false,'The order for the tickets is in her hand.'},{false,'A man placed the order and paid in small change.'}},
{{false,'Bank slips'},{false,'A deposit was made the day after the sale.'},{false,'Her account has held the same two dollars all year.'}},{{false,'An astronomer'},{false,'She asked me for a convenient date.'},{false,'All that evening she argued with me that there would be no end.'}}}},
{{false,'Semyon Dratva'},false,29,2,{false,'Stole a tram and took the passengers home, right to their doors.'},{{{false,'The driver'},{false,'I know him: he thanked me for the key.'},{false,'That one had a beard. This one was born shaven.'}},
{{false,'A passenger'},{false,'He took me right to the kitchen. I remember the face.'},{false,'It was another, he sang. This one cannot sing.'}},{{false,'The cap'},{false,'His cap was found on the stolen tram.'},{false,'The cap from the tram is three sizes too big for him.'}},
{{false,'The depot barmaid'},{false,'All evening he boasted that a tram is easier than a cart.'},{false,'He sat with me until closing time and cried about skates.'}}}},
{{false,'Vera Tikhaya'},true,61,1,{false,'Swapped the champion cat at a show for her own. The jury noticed in a week.'},{{{false,'The champion\'s owner'},{false,'My cat answers to Caesar. This one answers to soup.'},{false,'I think it is my cat after all. Fame has made him thin.'}},
{{false,'The show\'s guard'},{false,'She came in with one basket and left with another.'},{false,'I checked the basket. There was knitting in it.'}},{{false,'The vet'},{false,'The cat on show lacks the champion\'s scar.'},{false,'The scar is there. The cat has been washed, that is all.'}},
{{false,'A boy with a sweet'},{false,'Granny told the cat: "Bear it, you will be great."'},{false,'A man with glasses swapped the cats. He gave me a sweet.'}}}},
{{false,'Anton Rubets'},false,38,3,{false,'Set fire to his own shop for the insurance. The next one burned down too.'},{{{false,'The insurer'},{false,'He doubled the sum three days before the fire.'},{false,'The policy ran out last month, he forgot to renew it.'}},
{{false,'A fireman'},{false,'It caught in three corners at once. Fire cannot do that by itself.'},{false,'It began with the wiring. I would show you, but it burned.'}},
{{false,'The next shopkeeper'},{false,'The day before he carried his favourite chair out of the shop.'},{false,'He dragged my chest out of the fire and had no time for his own.'}},
{{false,'A train ticket'},{false,'The ticket was bought early, one way.'},{false,'By the ticket he was in another town all day.'}}}},{{false,'Jan Vetrov'},false,24,3,{false,'Robbed the circus till. The clowns gave chase but fell over, by habit.'},{
{{false,'The cashier'},{false,'The mask slipped. It is he, and the nose is the same.'},{false,'The robber was left-handed. This one crosses himself with the right.'}},
{{false,'The strongman'},{false,'I held him by the sleeve. The sleeve stayed with me, and it fits.'},{false,'The sleeve stayed with me. It is too small for him.'}},
{{false,'The landlady'},{false,'He paid half a year ahead, all in coins.'},{false,'All evening he washed my floor, I stood by.'}},{{false,'The fakir\'s parrot'},{false,'It keeps saying: "Quiet, Jan, quiet."'},{false,'It keeps saying: "Faster, Grisha."'}}}},
{{false,'Olga Zimina'},true,35,2,{false,'Treated townsfolk with sugar water under the name of elixir. The townsfolk felt splendid.'},{{{false,'The pharmacist'},{false,'She bought sugar from me by the sack.'},{false,'She bought herbs from me, dear and real.'}},
{{false,'A patient'},{false,'I drank twenty bottles. The illness is gone, and so are the teeth.'},{false,'She told me honestly: "This is syrup, go to a doctor."'}},
{{false,'The label'},{false,'The label says: "For everything. And for that too."'},{false,'The label says in small but honest print: "Syrup".'}},{{false,'Her assistant'},{false,'We bottled it singing. The recipe fitted on a fingernail.'},{false,'Her former partner brewed the elixir, and he left with the till.'}}}},
{{false,'Ilya Gromov'},false,47,1,{false,'For three years posed as the town clock, ringing the bell whenever he liked.'},{{{false,'The bell-ringer'},{false,'The rope is worn to his callus.'},{false,'His callus is from the violin, the bell has nothing to do with it.'}},
{{false,'A late bridegroom'},{false,'I saw him on the tower. He waved and struck five. It was three.'},{false,'There was a man with a ginger beard on the tower.'}},
{{false,'The tower book'},{false,'The signature is his, the time is any.'},{false,'By the book he lay in hospital on those days.'}},{{false,'The watchmaker'},{false,'He brought me the hands and asked me to "forget".'},{false,'The clock broke by itself. I reported it, the mayor has the paper.'}}}},
{{false,'Gertrude Wolf'},true,58,4,{false,'Poisoned three husbands in a row. All three had praised her mushroom soup.'},{{{false,'The pharmacist'},{false,'She bought arsenic for mice. She has no mice.'},{false,'The neighbour bought the arsenic. I mixed up the houses.'}},
{{false,'The cook'},{false,'She never ate the soup. She said she was keeping her figure.'},{false,'The whole house ate the soup. I had seconds too.'}},{{false,'The insurance papers'},{false,'Three policies, one hand, one week.'},{false,'The first husband\'s son took them out, for himself.'}},
{{false,'The doctor'},{false,'All three had the same thing. And the same plate.'},{false,'Old age, a cold and a staircase. I wrote the papers myself.'}}}},
{{false,'Roman Strigun'},false,33,4,{false,'Robbed a bank and shot the watchman. He took just enough for a new hat.'},{{{false,'The cashier'},{false,'He took his hat off when he came in. I saw the face clearly.'},{false,'The robber was lower than the counter. This one is taller than the door.'}},
{{false,'The hatter'},{false,'He paid in new notes, the numbers in a row.'},{false,'He ordered and paid for the hat a month before.'}},{{false,'The revolver'},{false,'Found under his floorboard, one round missing.'},{false,'Rusted through. Nobody has fired it since grandfather\'s day.'}},
{{false,'His sister'},{false,'He came back at night and told me to keep quiet. I cannot.'},{false,'That evening he was minding my three. Ask them.'}}}},}
t.CASES=aL
local cI={{false,'Three children at home and a granny with a temper. Nobody in the family has been in court before.'},{false,'The damage has been paid for, and a pie was added.'},{false,'The whole town signed a letter asking for mercy. One signature is a paw.'}}
local cz={{false,'It is the third time. The other two files lie here, in a thicker folder.'},{false,'The victim was left without winter wood or faith in people.'},{false,'There was laughter at the questioning. The record confirms it was loud.'}}
local cH={{false,'An ordinary life, an ordinary debt at the shop, an ordinary cat.'}}local bY={{false,'Let off with a warning'},{false,'A fine'},{false,'Corrective labour'},{false,'Prison'},{false,'The highest measure'}}
local cy={{false,'Repeats it word for word and looks straight at you.'},{false,'Takes offence but does not stumble.'},{false,'Adds a detail, and the detail fits.'}}
local cC={{false,'Mixes up the day, then the hour, then the courtroom.'},{false,'Blushes and asks for water. The third glass.'},{false,'Suddenly recalls having stood with his back turned.'}}
local cG={{false,'It is forged: the ink still smells.'},{false,'Genuine. The stamp, the date, the greasy spot, all in place.'}}local cJ={['9:3']=1,['10:3']=1,['1:4']=1,['2:2']=1,['2:3']=1,['3:3']=1,['5:4']=1,['7:3']=1,['8:3']=1}
p.judge={name={false,'In court'},at={438,64}}aI.add('judge',p.judge.name,{false,'Decide whether the person is guilty and choose a fitting sentence.'},{false,'You have fewer moves than you would like. Hearing a witness takes a move, and so does pressing them. Some of the four are lying: pressed, they stumble. The fifth paper tells the circumstances.'},
{false,'The law suggests the usual sentence. Mitigating circumstances make it one step lighter, aggravating ones one step harsher. A mistake about guilt is the worst.'})
function p.judge.new(a,S)a.n=q(#aL);if t.lastCase==a.n then a.n=a.n%#aL+1 end;t.lastCase=a.n
a.g=q(100)<=55 and 1 or 0
a.lie,a.s={},{}local bM=S==1 and 1 or S==2 and q(2)or 2
while bM>0 do local c=q(4);if not a.lie[c]then a.lie[c]=1;bM=bM-1 end end
for c=1,4 do a.lie[c]=a.lie[c]or 0;a.s[c]=0 end;a.s[5]=0
a.cir=q(5);a.cir=a.cir<=2 and-1 or a.cir<=4 and 1 or 0;a.ct=q(3);a.left=6;a.lv=S;a.r=q(3)a.eye=q(100)<=20+ay.s(6)*7 and 1 or 0
end
function p.judge.right(a)return O(1+aL[a.n][4]+a.cir,1,aL[a.n][4]==4 and 5 or 4)end
function p.judge.top()local L=b.Code.law(b.World.C(b.hero));return L.death and e(false,'The death penalty')or L.life and e(false,'Prison for life')or e(false,'The longest term: ')..b.Code.span(L.top*365)end
function p.judge.ask(a,c)if a.s[c]>=(c==5 and 1 or 2)then return end
if a.left<=0 then b.err=e(false,'Time is up: you must decide.');return end
a.s[c]=a.s[c]+1;a.left=a.left-1
end
function p.judge.rule(a,r)if r==9 then T(1,e(false,'The case went back to the detective. The detective hung his hat up again and sighed.'));return end
local Q=r>0 and math.abs(r-p.judge.right(a))or 0
if a.g==1 and r==0 then T(0,e(false,'You let the guilty one go. In the evening flowers came from them, and that is the worst part.'))
elseif a.g==0 and r>0 then T(0,e(false,'You convicted an innocent person. A week later the real one was found, but the letter from the family came first.'))elseif r==0 then T(3,e(false,'Not guilty. They looked for their hat a long time, though it was in their hands.'))
else T(Q==0 and 3 or Q==1 and 2 or 1,Q==0 and e(false,'Guilty, and the sentence fits. The room rose in silence, even those who had slept.')or r>p.judge.right(a)and e(false,'Guilty, but you were too hard. The paper will write "an iron hand".')or e(false,'Guilty, but got off lightly. There was a wink for the stenographer.'))end
end
local function b2(k,g,c2)b.box(8,g,104,118);b.Face.who(10,g+2,1,{name=z(k[1]),fem=k[2],age=k[3]},c2)b.bold(122,g+2,z(k[1]),300,21)end
function p.judge.draw(a,g)local k=aL[a.n]b2(k,72,2)b.wrapAt(z(k[5]),122,102,346,22,4)if a.vote then
b.wrap(e(false,'The law usually suggests: ')..b.lower(z(bY[1+k[4]]))..'. '..(a.s[5]>0 and(a.cir<0 and e(false,'The circumstances are mitigating.')or a.cir>0 and e(false,'The circumstances are aggravating.')or e(false,'There are no special circumstances.'))or e(false,'You did not learn the circumstances.')),200,444,24,3)
b.btn(8,280,464,58,e(false,'Not guilty'),E(function()p.judge.rule(a,0)end))b.text(16,348,e(false,'Guilty:'),448,19)for c=1,5 do b.btn(8,372+(c-1)*46,464,42,c==5 and p.judge.top()or z(bY[c]),E(function()p.judge.rule(a,c)end))end
b.btn(8,602,228,50,e(false,'Back to the police'),E(function()p.judge.rule(a,9)end))
b.btn(244,602,228,50,e(false,'Think again'),E(function()a.vote=nil end))return
end
local B=198
for c=1,5 do
local i,J=a.s[c],k[6][c]local bD=cJ[a.n..':'..c]b.card(8,B,464,72,(i==0 or i==1 and c<5)and E(function()p.judge.ask(a,c)end)or nil)
if c==5 then
b.bold(18,B+6,e(false,'A note on circumstances'),330,18)b.wrapAt(i==0 and e(false,'Read it · 1 move')or z((a.cir<0 and cI or a.cir>0 and cz or cH)[a.cir==0 and 1 or a.ct]),18,B+29,444,20,2)else
b.bold(18,B+6,z(J[1]),300,18)
if i==0 then b.wrapAt(bD and e(false,'Examine · 1 move')or e(false,'Hear · 1 move'),18,B+29,444,20,2)elseif i==1 then
b.wrapAt(z(J[(a.g==1)==(a.lie[c]==0)and 2 or 3]),18,B+29,444,20,2)b.text(306,B+7,a.eye==1 and a.lie[c]==1 and not bD and e(false,'looks away · press')or bD and e(false,'check · 1 move')or e(false,'press · 1 move'),156,14,true)
else
b.text(306,B+7,(a.g==1)==(a.lie[c]==0)and e(false,'says: guilty')or e(false,'says: not guilty'),156,14,true)b.wrapAt(bD and z(cG[a.lie[c]==1 and 1 or 2])or z((a.lie[c]==1 and cC or cy)[(a.r+c)%3+1]),18,B+29,444,20,2)
end
end
B=B+76
end
b.bold(16,584,e(false,'Moves: ')..a.left,110,20)b.text(126,586,a.lv==1 and e(false,'one of the four is lying')or a.lv==2 and e(false,'one or two of the four are lying')or e(false,'two of the four are lying'),340,17)
b.btn(8,612,464,52,e(false,'Give the verdict'),E(function()a.vote=1 end))end
local aY={{1,{false,'The witness saw it all from the window. The window, true, looks onto another street.'}},
{1,{false,'The witness knew the voice. She hears with the left ear and stood on the right.'}},{1,{false,'The watchman swears he was awake. The record was made from his words, after his sleep.'}},
{1,{false,'A neighbour saw the accused at night by the moon. No moon was due that night.'}},{1,{false,'The cabman remembered the face. He remembers everyone who owes him money.'}},
{2,{false,'A glove with the accused\'s initials was found on the spot.'}},{2,{false,'The day before the accused bought a rope, a sack and a lantern.'}},
{2,{false,'After the event the accused did not leave home for three days.'}},{2,{false,'In the pocket there was a plan of the building, drawn by hand.'}},
{2,{false,'At the questioning the accused twice named a different hour.'}},{3,{false,'The accused admits taking bread and a blanket. The law is one for all.'}},
{3,{false,'Yes, the accused went back for the dog and so was caught. It changes nothing.'}},{3,{false,'The family is crying in the third row. Please pay no attention.'}},
{3,{false,'The accused asks for forgiveness. The prosecution is not authorised to forgive.'}},{3,{false,'The accused is eighteen years and two days old. An adult, then.'}},
{4,{false,'At school the accused had a bad mark for conduct.'}},{4,{false,'The accused\'s uncle played cards and, they say, won.'}},{4,{false,'The accused does not like the opera. Draw your conclusions.'}},
{4,{false,'Look at that moustache. Honest people do not wear such a thing.'}},{4,{false,'There is too much crime in this town, and somebody must answer for it.'}},
}t.CLAIM=aY
local bw={{false,'Question the witness'},{false,'Explain it simply'},{false,'Speak to the heart'},{false,'Object: not relevant'}}local cE={{false,'The witness gets lost in streets, windows and his own name.'},{false,'The explanation is so simple that the prosecutor wrote it down.'},{false,'The third juror took out a handkerchief, the seventh asked to borrow it.'},{false,'The judge agreed. The prosecutor missed his chair.'}}
local cD={{false,'The witness proved firmer than you. The room noticed.'},{false,'The longer you explained, the guiltier it sounded.'},{false,'The jurors looked at the clock. All at once.'},{false,'Overruled. The judge asked you not to make a noise.'}}
local cB={{false,'The jurors are pedantic today: they like it when someone is caught out.'},{false,'The jurors are craftsmen today: they like a clear explanation.'},{false,'The jurors are soft today: half of them came with grandchildren.'},{false,'The jurors are in a hurry today: they like it when the needless is cut away.'}}
p.plead={name={false,'For the defence'},at={438,64}}aI.add('plead',p.plead.name,{false,'Win over at least seven of the twelve jurors.'},{false,'The prosecutor makes five points. Choose an answer to each: question a weak witness, explain a suspicious thing, answer cruelty with a word about the person, object to what is beside the point. A right answer brings two jurors, a wrong one loses one. Once you may confer: two wrong answers drop out.'},
{false,'The jurors have a taste, written above: the favourite answer, if right, brings three. Ten votes or more is a brilliant win.'})
function p.plead.new(a,S)a.c,a.j,a.i,a.like,a.n={},4-S,1,q(4),q(#aL)local aW,bJ={},{}while#a.c<5 do local c=q(#aY);local v=aY[c][1];if not aW[c]and(bJ[v]or 0)<2 then aW[c]=1;bJ[v]=(bJ[v]or 0)+1;a.c[#a.c+1]=c end end
end
function p.plead.reply(a,c)local co=aY[a.c[a.i]][1]==c
local s=co and(c==a.like and 3 or 2)or(q(100)<=ay.s(5)*5 and 0 or-1)a.j=O(a.j+s,0,12);a.msg=z((co and cE or cD)[c]);a.i=a.i+1;a.two=nil
if a.i>5 then
local J=a.j
T(J>=10 and 3 or J>=7 and 2 or J>=5 and 1 or 0,a.msg..' '..e(false,'Jurors for you: ')..J..'. '..(J>=7 and e(false,'Not guilty! The room roars, the judge looks for the hammer.')or J>=5 and e(false,'Guilty, but deserving mercy.')or e(false,'Guilty. You took a long time gathering your papers.')))
end
end
function p.plead.confer(a)if a.ask then return end
local v,aD=aY[a.c[a.i]][1],{}for c=1,4 do if c~=v then aD[#aD+1]=c end end
table.remove(aD,q(3));a.ask=1;a.two={aD[1],aD[2]}end
function p.plead.draw(a,g)local k=aL[a.n]b2(k,72,a.j>=7 and 1 or a.j>=4 and 2 or 3)
b.wrapAt(z(cB[a.like]),122,102,346,21,4)h.show('jury'..a.j,8,210,471,304,function()h.solid(8,297,463,5)for c=1,12 do
local d,o=48+(c-1)%6*76,c<=6 and 263 or 232;if c>6 then d=d+20 end
local cb=c<=a.j
if c<=6 then h.box(d-30,283,60,14)end
h.ball(d,o,13,cb and 1 or 2)
h.shape({d-20,o+34,d-15,o+17,d+15,o+17,d+20,o+34},cb and 1 or 2)end
end)b.text(16,302,e(false,'For you: ')..a.j..e(false,' of 12, seven are needed')..e(false,' · point ')..af(5,a.i)..e(false,' of 5'),448,18)local B=328
if a.msg then B=b.wrap(a.msg,B,444,21,2)+6 end
b.bold(16,B,e(false,'The prosecutor:'),300,18)b.wrap(z(aY[a.c[af(5,a.i)]][2]),B+24,444,23,3)for c=1,4 do
local c5=a.two and(a.two[1]==c or a.two[2]==c)local x=470+(c-1)*38
if c5 then b.text(20,x+7,z(bw[c])..e(false,': will not help'),440,17)else b.btn(8,x,464,35,z(bw[c]),E(function()p.plead.reply(a,c)end))end
end
if not a.ask then b.btn(8,626,464,38,e(false,'Confer with your client · once'),E(function()p.plead.confer(a)end))end
end
t.ROLE[18],t.ROLE[114],t.ROLE[115],t.ROLE[19]='plead','plead','judge','judge't.CALL.judge={false,'Today\'s case: four witnesses, and somebody will lie. The courtroom is full, and so is the buffet.'}
t.CALL.plead={false,'The jurors have sat down and your client holds you by the sleeve. The prosecutor sharpens his pencil.'}t.THANKS.judge={false,'Both bowed to you in the street: the one you convicted and the one you did not. They say it was fair.'}
t.THANKS.plead={false,'Your former client opened a shop and named a pie after you. A cabbage pie.'}M.GAME.judge,M.GAME.plead={false,'a trial'},{false,'a defence'}
M.JOB[#M.JOB+1]={'jury',{false,'Juror for a day'},{false,'Eleven people already agree. You are the twelfth, and they want their lunch.'},'judge',180,8,0.7,14}
M.NAMES.own_case={false,'Your own case'}function M.ENDS.own_case(a,K)local aU=a_.legalCase;if not aU then return''end
aU.speech=({-6,6,16,26})[K+1]return K==0 and e(false,'The judge wrote "persists" and underlined it.')or e(false,'The speech was added to the file. It will help on the day of the hearing.')
end
function a_.defend()local aU=a_.legalCase
if not aU or aU.speech then return false end
if b.person.energy<20 then b.err=e(false,'You need 20 energy.');return false end
if not b.Week.spend(120)then return false end
return w.tx(function()b.person.energy=b.person.energy-10;return t.gig('plead',{id='own_case',lv=aU.prisonDays>1500 and 3 or aU.prisonDays>120 and 2 or 1,back='law',hard=1})end)
end
w.reg('court',{reset=function()t.lastCase=nil end})
end
do
local b=w.V
local ac,af,H,Y,O,ar=w.math.fl,w.math.min,w.math.max,w.math.round,w.math.clamp,w.math.abs
local e,t,h,aI,ay,aa=b.L,b.Hands,b.Pen,b.Rules,b.Odds,b.Scene
local p,T,E,q=t.G,t.finish,t.act,aa.dice
local Z,aq,M,bv,a_=b.World,b.Hero,b.Gigs,b.Past,b.EduLaw
local function z(r)return e(r[1],r[2])end
local function ag()return b.elapsed or 0 end
local y,C={},{}b.Army,b.Maim=y,C
local a0={arm={{false,'A lost arm'},{false,'Strength and agility are lower by 2. Heavy work and the wheel are closed until there is an artificial arm.'},{{1,2},{3,2}}},
leg={{false,'A lost leg'},{false,'Agility and stamina are lower. Every step is twice as hard, easier with an artificial leg.'},{{3,2},{2,1}}},eye={{false,'A lost eye'},{false,'Perception is lower by 2. No driving for a living and no ranks.'},{{6,2}}},
blind={{false,'Blindness'},{false,'Perception is lower by 4. Only work where one listens and speaks: school, radio, telephone, music, the town hall. No driving.'},{{6,4}}},
}C.KIND=a0
for c,Q in pairs(a0)do b.Story.TRAITS[c]={Q[1],Q[2]}end
function C.has(f,c)local v=f and f.traits;return v and v[c]or nil end
function C.any(f)for c in pairs(a0)do if C.has(f,c)then return true end end return false end
function C.give(f,c,aG,de)local v=f.traits
if c=='eye'and v.eye then c='blind'end
if c=='deaf'or c=='shell'or c=='lame'then v[c]=v[c]or true
else
if v[c]then return nil end
v[c]=1
for F,k in ipairs(a0[c][3])do f.stats[k[1]]=H(1,f.stats[k[1]]-k[2])end
end
f.health=H(8,f.health-15);f.mood=O((f.mood or 60)-25,0,100);f.stress=O((f.stress or 0)+25,0,100)
if de then f.pension=H(f.pension or 0,Y((b.Civic.meanWeeklyWage(Z.Cities()[Z.S(b.hero)or f.startCid or 1])or 20)*0.35))end
local i=(aG and aG..' 'or'')..z(b.Story.TRAITS[c][1])..e(false,': this is for life.')bv.add(i,true);b.log(e(false,'Lasting injury'),i)
local A=b.Jobs.current
if A and not y.f then local W=C.unfit(f,A.roleId,A.craftId,A.load);if W then b.Jobs.quit();i=i..' '..e(false,'The job had to go.')end end
if not y.f then aa.push('maimed',{n=i})end
return i
end
local cx={[91]=1,[112]=1,[94]=1,[72]=1,[73]=1,[92]=nil}
function C.unfit(f,aE,a5,bN)local bz,bL,b9,b4=C.has(f,'arm'),C.has(f,'leg'),C.has(f,'eye'),C.has(f,'blind')if b4 and not(cx[aE]or a5==25 or a5==13 or a5==16 or a5==15)then return e(false,'it needs eyesight')end
if b9 and(a5==19 or aE==60)then return e(false,'nobody with one eye is put at the wheel')end
if bz and(aE==14 or aE==15 or aE==72 or aE==50)then return e(false,'it needs both hands')end
if bz==1 and((bN or 1)>=2 or a5==19 or aE==60)then return e(false,'it cannot be done without an artificial arm')end
if bL==1 and(bN or 1)>=2 then return e(false,'nobody can stand all day without an artificial leg')end
if(bz or bL)and(bN or 1)>=3 then return e(false,'too heavy')end
if(bz or bL or b9 or b4)and aE and aE>=116 and aE<=118 then return e(false,'not taken into the ranks')end
end
function C.noWheel(f)return C.has(f,'blind')and e(false,'You cannot see the road. There are tickets, lifts and friends.')or C.has(f,'arm')==1 and e(false,'One hand cannot hold the wheel. You need an artificial arm.')or nil end
function C.step(f)return(C.has(f,'leg')==2 and 1.3 or C.has(f,'leg')and 2 or 1)*(C.has(f,'blind')and 1.4 or 1)end
function C.price()return H(12,Y((b.Civic.meanWeeklyWage(Z.Cities()[Z.S(b.hero)or 1])or 20)*1.6))end
function C.aid(c)local f,s=b.person,C.price()
local bf=f.vet and true
if not bf and f.cash<s then b.err=e(false,'You need ')..b.dollars(s)..'.';return false end
if not b.Week.spend(180)then return false end
return w.tx(function()if not bf then f.cash=f.cash-s end
f.traits[c]=2;for F,k in ipairs(a0[c][3])do f.stats[k[1]]=af(10,f.stats[k[1]]+1)end
b.Body.msg=c=='arm'and e(false,'The artificial arm creaks and is the first to shake hands. You will get used to it in a week.')or e(false,'The artificial leg knocks louder than a boot. But you walk by yourself.')
return true
end)end
function C.sight()local f,s=b.person,C.price()*2
if f.cash<s then b.err=e(false,'You need ')..b.dollars(s)..'.';return false end
if not b.Week.spend(300)then return false end
return w.tx(function()f.cash=f.cash-s
if q(100)<=(b.year>=1970 and 93 or 75)then f.traits.blind,f.cat=nil,nil;f.stats[6]=af(10,f.stats[6]+3);b.Body.msg=e(false,'The bandage came off. The first thing you saw was a pair of glasses and a smile above them.');bv.add(e(false,'Sight came back.'),true)
else b.Body.msg=e(false,'It did not help. The doctor washed his hands for a long time in silence.')end
return true
end)end
function C.rows(f,g)for F,c in ipairs({'arm','leg'})do if C.has(f,c)==1 then
b.btn(8,g,464,52,(c=='arm'and e(false,'An artificial arm · ')or e(false,'An artificial leg · '))..(f.vet and e(false,'free for a veteran')or b.dollars(C.price())),function()C.aid(c)end);g=g+58
end end
if C.has(f,'blind')and f.cat and b.year>=1950 then b.btn(8,g,464,52,e(false,'Eye surgery · ')..b.dollars(C.price()*2),C.sight);g=g+58 end
return g
end
aa.add({maimed={big=true,must=true,t={false,'Another life'},x={false,'{n} For the first week everybody whispers as if you were asleep. Then both they and you grow tired of it.'},o={
{{false,'Learn everything again'},{mood=8,stress=-8,energy=-12},{false,'On the third day you tied your shoelace. On the tenth, somebody else\'s.'}},{{false,'Find others like you and talk'},{mood=14,stress=-14},{false,'There was a whole café of them. Their jokes make the healthy blush.'}},
{{false,'Draw the curtains'},{mood=-8,stress=6},{false,'A week later a neighbour opened the curtains. Without knocking, with soup.'}}}},pension_first={t={false,'A pension'},x={false,'A paper with three stamps has come: you have a disability pension. In the box "cause" somebody wrote in a fine hand: "The country".'},o={{{false,'Sign for it'},{mood=5},{false,'The money will come every week.'}}}}})
local function dg(f)if not f.alive then return end
if f.pension then f.cash=f.cash+f.pension;if not f.pen1 then f.pen1=1;aa.push('pension_first')end end
if b.noEvents then return end
if aq.age(f)>=60 and not f.traits.blind and b.Body.lot(0.045)then
f.cat=1;C.give(f,'blind',e(false,'The world clouded year after year like an old mirror, and one morning it went out.'))
end
y.week(f)end
local aH,au,aJ,N,ao,ad=64,44,16,96,7,8
p.soldier={name={false,'The battlefield'},at={440,480}}aI.add('soldier',p.soldier.name,{false,'Reach the enemy trench at the top. Preferably alive and not alone.'},
{false,'In a move you step to a neighbouring square. Hatching shows where the machine gun will fire this move, a circle where a shell will fall. In a crater bullets do not reach you, a shell does. Lying down you are harder to hit. Tap a machine gun: close up you throw a grenade, from afar you shoot and it falls silent for a move. Tap a wounded comrade beside you to bandage them. Wire takes a move to cut.'},
{false,'Three wounds and you are carried off the field. A bad wound may last for life. The attack ends at dusk.'})local function am(d,g)return d+(g-1)*ao end
local function cm(a,d,g)for c,X in ipairs(a.ne)do if X[1]==d and g==1 and X[2]==1 then return c end end end
local function cl(a,d,g)for c,l in ipairs(a.fr)do if l[1]==d and l[2]==g then return c end end end
function p.soldier.aim(a)a.aim,a.sh={},{}for c,X in ipairs(a.ne)do
if X[2]==1 then
if X[3]>0 then X[3]=X[3]-1
else
local bo,ct=a.x,a.y
if q(5)<=2 and#a.fr>0 then local l=a.fr[q(#a.fr)];if l[3]==1 then bo,ct=l[1],l[2]end end
if q(2)==1 then for g=2,ad do a.aim[am(bo,g)]=c end;if a.lv>1 then local i=bo+(q(2)==1 and 1 or-1);if i>=1 and i<=ao then for g=2,ad do a.aim[am(i,g)]=c end end end
else local j=O(ct-q(2)+1,2,ad);for d=H(1,bo-2),af(ao,bo+2)do a.aim[am(d,j)]=c end end
end
end
end
for F=1,a.lv do if q(3)>1 then local d,g=O(a.x+q(5)-3,1,ao),O(a.y+q(4)-3,2,ad-1);a.sh[#a.sh+1]=am(d,g)end end
end
function p.soldier.new(a,S)
a.lv,a.m,a.ne,a.fr,a.gr,a.t,a.hit,a.sv,a.low=S,{},{},{},2,17-S,0,0,nil
for g=1,ad do for d=1,ao do a.m[am(d,g)]=g>1 and g<ad and(q(100)<=24 and 1 or q(100)<=13 and 2 or 0)or 0 end end
a.x,a.y=4,ad
local bf={1,2,3,4,5,6,7}for F=1,S+1 do local c=q(#bf);a.ne[#a.ne+1]={table.remove(bf,c),1,0}end
for c=1,3 do a.fr[c]={({2,3,6})[c],ad,1}end
p.soldier.aim(a)end
local function cv(a,aG)a.hit=a.hit+1
a.msg=aG
if a.hit>=3 then T(0,e(false,'After that you remember only the sky and somebody\'s hands under your arms.'));return true end
end
local cA={{false,'Something burned your shoulder. Bearable, and you can still fight.'},{false,'A blow in the side. The flask took half of it.'}}local function a9(a)
if a.stars then return end
local u=am(a.x,a.y)local ck=a.low
for F,i in ipairs(a.sh)do
if i==u and not a.stars then if q(100)<=(a.m[u]==1 and 55 or ck and 60 or 85)then if cv(a,e(false,'A shell fell close. The earth reared up and sat on you.'))then return end end end
for F,l in ipairs(a.fr)do if l[3]==1 and am(l[1],l[2])==i and q(100)<=65 then l[3]=0 end end
if i>ao and i<=ao*(ad-1)then a.m[i]=1 end
end
if a.aim[u]and a.m[u]~=1 and a.y<ad then
if q(100)<=O((ck and 32 or 78)-(ay.s(3)-5)*4,10,92)then if cv(a,z(cA[af(2,a.hit+1)]))then return end else a.msg=a.msg or e(false,'The bullets passed close by, with great interest.')end
end
for F,l in ipairs(a.fr)do if l[3]==1 and l[2]>1 then
local m=am(l[1],l[2])if a.aim[m]and a.m[m]~=1 and l[2]<ad and q(100)<=45 then l[3]=0
else
local ah=l[2]-1
if ah==1 and cm(a,l[1],1)then
elseif not cl(a,l[1],ah)and not(l[1]==a.x and ah==a.y)and q(10)<=(a.m[m]==1 and 5 or 8)and a.m[am(l[1],ah)]~=2 then l[2]=ah
elseif a.m[am(l[1],ah)]==2 and q(2)==1 then a.m[am(l[1],ah)]=0 end
end
end end
a.low=nil;a.t=a.t-1
if a.y==1 then
local ah=0;for F,l in ipairs(a.fr)do if l[3]==1 then ah=ah+1 end end
local s=(a.hit==0 and 2 or a.hit==1 and 1 or 0)+(ah>=2 and 1 or 0)+(a.sv>0 and 1 or 0)T(s>=3 and 3 or s>=1 and 2 or 1,e(false,'The trench is taken. There was tea in it, still warm, and a letter in a foreign language. Comrades on their feet: ')..ah..e(false,' of 3.'));return
end
if a.t<=0 then T(1,e(false,'It grew dark. Both sides went back to where they had begun, and both called it a success.'));return end
p.soldier.aim(a)end
function p.soldier.tap(a,d,g)
a.msg=nil
local X=cm(a,d,g)if X then
local k=a.ne[X]if H(ar(d-a.x),ar(g-a.y))<=2 and a.gr>0 then a.gr=a.gr-1
if q(100)<=70+ay.s(3)*3 then k[2]=0;for u,c in pairs(a.aim)do if c==X then a.aim[u]=nil end end;a.msg=e(false,'The grenade fell true. The gun fell silent for good.')else a.msg=e(false,'The grenade went over. One could hear their surprise.')end
elseif q(100)<=42+ay.s(6)*5 then k[3]=1;for u,c in pairs(a.aim)do if c==X then a.aim[u]=nil end end;a.msg=e(false,'The gunner ducked. A move of silence.')else a.msg=e(false,'Missed. The gunner waved.')end
return a9(a)end
local l=cl(a,d,g)if H(ar(d-a.x),ar(g-a.y))>1 then b.err=e(false,'Only to a neighbouring square.');return end
if l then
if a.fr[l][3]==0 then a.fr[l][3]=1;a.sv=a.sv+1;a.msg=e(false,'Bandaged. He said he owed you a beer.');return a9(a)end
b.err=e(false,'One of yours is there.');return
end
if d==a.x and g==a.y then a.low=1;return a9(a)end
if a.m[am(d,g)]==2 then a.m[am(d,g)]=0;a.msg=e(false,'The wire rang and parted.');return a9(a)end
a.x,a.y=d,g;a9(a)
end
local function cd(d,g,bI,cS)if cS then b.ink(d-13,g+8,26,4);b.box(d-18,g+4,9,8);b.line(d-4,g-8,d+4,g-8);b.line(d,g-12,d,g-4);return end
local f={d-12,g-2,d-10,g-10,d-4,g-15,d+4,g-15,d+10,g-10,d+12,g-2,d-12,g-2}b.cut(d-12,g-15,24,32)if bI then b.ink(d-10,g-10,21,8);b.ink(d-5,g-14,11,4);b.ink(d-9,g+7,19,9)else b.box(d-9,g+7,19,9)end
b.g:polyline(f);b.box(d-6,g-2,13,9)end
function p.soldier.draw(a,g)local R=b.oy;b.oy=0
b.box(aJ-2,N-2,aH*ao+4,au*ad+4);b.box(aJ-3,N-3,aH*ao+6,au*ad+6)for c,B in ipairs({N+au-7,N+au*(ad-1)+4})do
local f={};for k=0,14 do f[#f+1]=aJ+k*32;f[#f+1]=B+(k%2)*4 end;b.g:polyline(f);for n=1,#f,2 do f[n+1]=f[n+1]+3 end;b.g:polyline(f)
end
for B=1,ad do for d=1,ao do
local u=am(d,B);local G,r=aJ+(d-0.5)*aH,N+ac((B-0.5)*au)if a.aim[u]and B<ad then for k=0,5 do b.line(G-30+k*10,r+20,G-20+k*10,r-20)end end
if a.m[u]==1 then local f,j={},{};for k=0,10 do local m=k*0.6283;f[#f+1]=Y(G+math.cos(m)*25);f[#f+1]=Y(r+3+math.sin(m)*14);j[#j+1]=Y(G+math.cos(m)*17);j[#j+1]=Y(r+5+math.sin(m)*8)end;b.cut(G-17,r-6,34,18);b.g:polyline(f);b.g:polyline(j)
elseif a.m[u]==2 then for k=-1,1 do b.line(G+k*18-8,r-8,G+k*18+8,r+8);b.line(G+k*18+8,r-8,G+k*18-8,r+8)end;b.line(G-28,r,G+28,r)end
end end
for F,i in ipairs(a.sh)do local d,B=(i-1)%ao+1,ac((i-1)/ao)+1;local G,r=aJ+(d-0.5)*aH,N+ac((B-0.5)*au);for j=17,18 do local f={};for k=0,12 do f[#f+1]=Y(G+math.cos(k*0.5236)*j);f[#f+1]=Y(r+math.sin(k*0.5236)*j)end;b.g:polyline(f)end;b.ink(G-2,r-21,4,8);b.ink(G-2,r+14,4,8);b.ink(G-22,r-2,8,4);b.ink(G+14,r-2,8,4)end
for F,X in ipairs(a.ne)do local G,r=aJ+(X[1]-0.5)*aH,N+au/2
if X[2]==1 then b.ink(G-20,r-8,40,14);b.cut(G-12,r-3,24,4);b.ink(G-3,r+4,6,12);if X[3]>0 then b.cut(G-18,r-6,36,3)end else b.line(G-18,r-8,G+18,r+8);b.line(G+18,r-8,G-18,r+8)end
end
for F,l in ipairs(a.fr)do cd(aJ+(l[1]-0.5)*aH,N+ac((l[2]-0.5)*au),false,l[3]==0)end
cd(aJ+(a.x-0.5)*aH,N+ac((a.y-0.5)*au),true)for B=1,ad do for d=1,ao do b.hit(aJ+(d-1)*aH,N+(B-1)*au,aH,au,E(function()p.soldier.tap(a,d,B)end),d..':'..B)end end
b.oy=R
b.bold(16,446,e(false,'Wounds: ')..a.hit..e(false,' of 3'),170,18);b.text(186,447,e(false,'until dusk ')..a.t..e(false,' · grenades ')..a.gr,240,17)
b.wrap(a.msg or e(false,'You wear the black helmet. Hatching: fire is coming here now. A circle: a shell will fall here.'),474,410,23,3)b.btn(8,552,228,56,e(false,'Lie down'),E(function()a.msg=nil;a.low=1;a9(a)end))
b.btn(244,552,228,56,e(false,'Crawl back'),E(function()T(0,e(false,'You went back to your own trench. Nobody said anything, and one could hear it.'))end))end
local bF={{{false,'field'},0},{{false,'wood'},1},{{false,'hill'},2},{{false,'river'},1},{{false,'town'},2}}p.command={name={false,'The staff map'},at={440,64}}aI.add('command',p.command.name,{false,'Break the front in one place, or push it back by the end of the sixth day.'},
{false,'The enemy is at the top, you are at the bottom. Choose a sector and give orders, three a day. The number on a flag is battalions; the enemy shows a question mark until you scout. Scouting shows the strength, and with an arrow where the enemy is about to strike. Defence is easier: a hill or a town gives two, a wood or a river one, trenches one more.'},
{false,'At night the orders are carried out. Strengths are compared, with a little luck. Three steps forward in one sector is a breakthrough and victory, three steps back a rout. Behind every battalion stand a thousand people.'})
function p.command.plan(a)local al,aP
for c,i in ipairs(a.s)do i.hit=nil;local s=i.e-i.u-(i.p>0 and-1 or 0)-bF[i.t][2]*0.5+q(3);if i.e>=2 and(not aP or s>aP)then al,aP=c,s end end
if al and(aP>=1 or q(3)>1)then a.s[al].hit=1 end
if a.lv==3 and q(2)==1 then local c=q(5);if a.s[c].e>=3 then a.s[c].hit=1 end end
end
function p.command.new(a,S)a.lv,a.s,a.r,a.o,a.d,a.gun,a.lost,a.sel,a.log=S,{},4,3,1,3,0,3,{}for c=1,5 do a.s[c]={u=2,e=2+(q(3)==1 and 1 or 0)-(q(4)==1 and 1 or 0),p=0,t=q(5)}end
for F=1,S do local i=a.s[q(5)];i.e=i.e+1 end
a.er=1+S
p.command.plan(a)
end
local cF={add=function(a,i)if a.r<1 then return e(false,'The reserve is empty.')end;if i.u>=6 then return e(false,'No room for more here.')end;a.r=a.r-1;i.u=i.u+1 end,back=function(a,i)if i.u<1 then return e(false,'Nobody is here.')end;a.r=a.r+1;i.u=i.u-1;i.atk=nil end,
see=function(a,i)if i.see then return e(false,'This has been scouted.')end;i.see=1 end,gun=function(a,i)if a.gun<1 then return e(false,'The shells have run out.')end;a.gun=a.gun-1;i.e=H(0,i.e-1);i.fire=1;i.see=1 end,dig=function(a,i)if i.dig then return e(false,'Trenches are dug here.')end;if i.u<1 then return e(false,'Nobody is here.')end;i.dig=1;i.atk=nil end,
atk=function(a,i)if i.atk then return e(false,'The order is given.')end;if i.u<1 then return e(false,'Nobody is here.')end;i.atk=1 end,}function p.command.order(a,R)if a.o<1 then b.err=e(false,'No more orders today: let the night come.');return end
local W=cF[R](a,a.s[a.sel]);if W then b.err=W;return end
a.o=a.o-1
end
function p.command.night(a)local aw={}local function bk(c)return e(false,'Sector ')..c..': 'end
local ci=Y((ay.s(4)-5)/3)for c,i in ipairs(a.s)do
local ce=bF[i.t][2]if i.atk then
local m,Q=i.u+q(3)-1+(i.fire and 1 or 0)+H(0,ci),i.e+(i.hit and 0 or ce)+q(3)-1
if i.e==0 or m>Q then i.p=i.p+1;i.e=H(0,i.e-1);if i.e>0 and q(3)==1 then i.u=i.u-1;a.lost=a.lost+1 end;i.dig=nil;aw[#aw+1]=bk(c)..e(false,'moved forward.')
else local s=Q-m>=3 and 2 or 1;s=af(s,i.u);i.u=i.u-s;a.lost=a.lost+s;if m==Q then i.e=H(0,i.e-1)end;aw[#aw+1]=bk(c)..e(false,'the attack failed.')end
elseif i.hit then
local m,Q=i.e+q(3)-1,i.u>0 and i.u+ce+(i.dig and 1 or 0)+q(3)-1+H(0,ci)or 0
if i.u==0 then i.p=i.p-2;aw[#aw+1]=bk(c)..e(false,'the enemy walked through an empty place.')elseif m>Q then i.p=i.p-1;i.u=i.u-1;a.lost=a.lost+1;i.dig=nil;aw[#aw+1]=bk(c)..e(false,'fell back.')else i.e=H(0,i.e-1);aw[#aw+1]=bk(c)..e(false,'the blow was beaten off.')end
end
i.atk,i.fire=nil,nil
end
if a.er>0 and q(3)>1 then a.er=a.er-1;local a8=1;for c,i in ipairs(a.s)do if i.e<a.s[a8].e then a8=c end end;a.s[a8].e=a.s[a8].e+1;if a.s[a8].see then a.s[a8].see=nil end end
local aO,cu,cj=0,nil,nil
for F,i in ipairs(a.s)do aO=aO+i.p;if i.p>=3 then cu=1 elseif i.p<=-3 then cj=1 end end
local bH=e(false,' Battalions that did not return: ')..a.lost..'.'a.log=aw;a.d=a.d+1;a.o=3;a.sum=aO
if cj then T(0,e(false,'The front is broken. The staff left on carts, and the map was forgotten on the table.')..bH)
elseif cu then T(a.lost<=3 and 3 or 2,e(false,'A breakthrough! The enemy retreats leaving its kitchens. They are still hot.')..bH)elseif a.d>6 then T(aO>=3 and 3 or aO>=1 and 2 or aO>=-1 and 1 or 0,(aO>=1 and e(false,'The line moved forward. On the map it is the width of a pencil.')or aO>=-1 and e(false,'Everything stayed almost where it was. Except the people.')or e(false,'The line went back. A dry telegram came for you.'))..bH)
else p.command.plan(a)end
end
local aj,aM,b_,bx=91,12,250,26
local function c0(v,d,g)if v==2 then for c=0,4 do local m,x=d+({-28,-10,8,26,-1})[c+1],g+({0,-5,2,-3,9})[c+1];h.shape({m-8,x+8,m,x-10,m+8,x+8},3)end
elseif v==3 then for c=0,2 do h.path({d-34+c*8,g+10-c*8,d-14+c*4,g-2-c*6,d+14-c*4,g-2-c*6,d+34-c*8,g+10-c*8})end
elseif v==4 then for n=-1,1,2 do h.path({d-45,g+n*5,d-22,g-5+n*5,d,g+3+n*5,d+22,g-5+n*5,d+45,g+n*5})end
elseif v==5 then h.house(d-18,g+10,18,14);h.house(d+14,g+10,22,16)end
end
local function cf(v,d,g)local c6=pcall(c0,v,d,g);if not c6 and v==5 then for c=0,1 do local m=d-24+c*28;h.shape({m,g+10,m,g-4,m+10,g-12,m+20,g-4,m+20,g+10},3);h.solid(m+7,g+2,6,8)end end end
local function ca(d,g,i,bI)b.cut(d-20,g-13,40,26);b.box(d-20,g-13,40,26);b.box(d-19,g-12,38,24)if bI then b.ink(d-17,g-10,10,20)else b.line(d-18,g-11,d-8,g+11);b.line(d-8,g-11,d-18,g+11);b.line(d-7,g-11,d-7,g+11)end
b.bold(d-6,g-11,i,24,18,true)
end
function p.command.draw(a,g)local aC='';for F,i in ipairs(a.s)do aC=aC..i.t..':'..i.p..','end
b.text(16,70,e(false,'Day ')..a.d..e(false,' of 6 · orders ')..a.o..e(false,' · reserve ')..a.r..e(false,' · salvoes ')..a.gun,420,17)
h.show('staff'..aC,8,112,471,392,function()local f,k={},{}for c,i in ipairs(a.s)do local d,o=aM+(c-1)*aj,b_-i.p*bx;f[#f+1]=d;f[#f+1]=o;f[#f+1]=d+aj;f[#f+1]=o
for n=0,7 do h.path({d+4+n*11,o-2,d+10+n*11,o-10})end
cf(i.t,d+aj/2,o-34);cf(i.t,d+aj/2,o+72)
end
for n=0,2 do local o={};for u=1,#f,2 do o[u],o[u+1]=f[u],f[u+1]+n end;h.path(o)end
for c=1,4 do for n=0,13 do h.path({aM+c*aj,116+n*20,aM+c*aj,124+n*20})end end
h.box(aM-3,113,aj*5+6,278);h.box(aM-1,115,aj*5+2,274)end)local R=b.oy;b.oy=0
for c,i in ipairs(a.s)do
local d,o=aM+(c-1)*aj+aj/2,b_-i.p*bx
ca(d,O(o-66,130,360),(i.see)and tostring(i.e)or'?',false)ca(d,O(o+34,130,374),tostring(i.u),true)if i.dig then for n=0,4 do b.box(d-34+n*14,o+8,13,7)end end
if i.atk then for n=-2,2 do b.line(d+32+n,o+30,d+32+n,o-14)end;for n=0,9 do b.line(d+32-n,o-14+n,d+32+n,o-14+n)end end
if i.hit and i.see then for n=-1,1 do b.line(d-32+n,o-46,d-32+n,o+4)end;for n=0,9 do b.line(d-32-n,o+4-n,d-32+n,o+4-n)end end
if a.sel==c then for n=1,3 do b.box(aM+(c-1)*aj+n,115+n,aj-n*2,274-n*2)end end
b.hit(aM+(c-1)*aj,114,aj,276,E(function()a.sel=c end),'sector '..c)
end
b.oy=R
local i=a.s[a.sel];local v=bF[i.t]local B=372
b.bold(16,B,e(false,'Sector ')..a.sel..': '..z(v[1])..(v[2]>0 and e(false,', defence +')..v[2]or''),250,18)b.text(266,B+1,i.see and(i.hit and e(false,'the enemy will strike!')or e(false,'the enemy is still'))or e(false,'the enemy is unknown'),200,16)
if#a.log>0 then b.wrap(table.concat(a.log,' '),B+26,444,20,3)else b.wrap(e(false,'Your flags are black, at the bottom. Choose a sector and give an order.'),B+26,444,20,3)end
local cw={{'add',e(false,'Reinforce')},{'back',e(false,'To reserve')},{'see',e(false,'Scout')},{'gun',e(false,'Artillery')},{'dig',e(false,'Dig in')},{'atk',e(false,'Attack')}}
for c,x in ipairs(cw)do b.btn(8+(c-1)%3*156,466+ac((c-1)/3)*52,152,46,x[2],E(function()p.command.order(a,x[1])end))end
b.btn(8,574,464,60,e(false,'Night: carry out the orders'),E(function()p.command.night(a)end))end
local bG={[116]={false,'private'},[117]={false,'sergeant'},[118]={false,'lieutenant'},[119]={false,'colonel'},[120]={false,'general'}}
function y.war()local aK=Z.S(b.hero);for F,ab in ipairs(b.Events.list)do if ab.k=='war'and(ab.co==nil or ab.co==Z.C(b.hero)or ab.cid==aK)then return ab end end end
function y.inArmy()local A=b.Jobs.current;return A and A.roleId>=116 and A.roleId<=120 and A.roleId or nil end
function y.locked()return y.f~=nil end
local bu={{{false,'The first week: they teach you to dig. Digging turned out to be the chief military craft.'},{false,'The kitchen fell behind, but the band caught up. You march to music and hunger.'},{false,'There is a new map at headquarters. The old one went to the cook, with stains marking the supplies.'}},
{{false,'Rain for the third week. The boots lead a life of their own and walk by themselves.'},{false,'At night they sang on the other side. A known tune, foreign words.'},{false,'The mail came. Somebody was sent socks, and the whole company discusses them.'}},
{{false,'They say this is the last offensive. They said so last time too.'},{false,'It is spring and a lark sings over no man\'s land. Both sides listen.'},{false,'Somebody planted onions on the parapet. They came up before the order did.'}},
}function y.start(f)if(b.Politics and b.Politics.mayorCid or 0)>0 then b.err=e(false,'A mayor is not called up.');return false end
local as=y.inArmy()local W=not as and C.unfit(f,116,24,3)or(C.has(f,'blind')or f.traits.lame)and e(false,'not taken into the ranks')
if W then return e(false,'The medical board looked and sighed: ')..W..e(false,'. You were sent home.')end
if y.f then return''end
local bh,c8=nil,f.cash
if not as and b.Jobs.current then bh=b.Jobs.current;b.Jobs.quit();bh.shiftsDone,bh.owed=0,0;f.cash=c8 end
y.f={r=as or f.mil or(f.edu or 1)>=4 and 118 or 116,n=1,sum=0,got={},job=bh,debt=f.rentDebt,cid=Z.S(b.hero),q=q(3),was=as}b.screen='front'return e(false,'You were given boots, a spoon and a number. The boots are small.')
end
local function c4(f,cQ)local l=y.f
local ab=b.noEvents;b.noEvents=true
local a7,A,bc=b.Week.newLedger(f),b.Jobs.current,f.cash
if l.was then b.Jobs.current=nil end
for F=1,cQ do
f.satiety=H(f.satiety,60);f.energy=H(f.energy,60);f.illness=0;f.health=H(f.health,45)
a7.stopReason=nil;f.cash,f.rentDebt=H(f.cash,bc),l.debt
if b.Week.passNight(a7,'dorm')=='dead'then break end
end
if l.was then b.Jobs.current=A end
b.noEvents=ab
end
function y.fighting()local a=t.cur;return a and not a.stars and a.gig and a.gig.id=='front'end
function y.battle()local l,f=y.f,b.person
if not l or l.over then return false end
if y.fighting()then b.screen='hands';return true end
return w.tx(function()c4(f,19)if not f.alive then y.f=nil;b.screen='bio_end';return true end
f.energy,f.satiety=90,80
if t.cur and not t.cur.stars then t.cur=nil end
local aV=aq.craftLevel(f,24)return t.gig(l.r>=119 and'command'or'soldier',{id='front',lv=O(l.n-(aV>=45 and 1 or 0),1,3),back='front',hard=1})end)end
local function b6(f,aG)f.alive=false;f.health=0;f.deathCause='violence';f.deathNote=aG;y.f=nil;a_.checkDeathBio()end
local bZ={{false,'a medal for bravery'},{false,'a medal for saving a comrade'},{false,'an order, heavy and on a pin'}}M.NAMES.front={false,'At the front'}function M.ENDS.front(a,K)
local l,f=y.f,b.person
if not l then return''end
local an={}l.sum=l.sum+K;l.n=l.n+1;l.q=q(3)f.stress=O((f.stress or 0)+8,0,100);aq.gainCraft(f,24,5+K*2)if a.k=='soldier'then
f.health=H(12,f.health-a.hit*14)if a.hit>=3 and q(100)<=(b.year<1943 and 14 or 9)then b6(f,e(false,'Did not come back from the battlefield.'));return e(false,'The doctors did what they could.')end
local W=a.hit>=3 and 55 or a.hit==2 and 14 or a.hit==1 and 3 or 0
if q(100)<=W then
local c=({'arm','leg','eye','lame','shell','deaf','arm','leg','eye','blind'})[q(10)]local i=C.give(f,c,e(false,'Wounded at the front.'),true);if i then an[#an+1]=i;l.home=1 end
elseif a.hit>=3 then an[#an+1]=e(false,'A month in hospital, and you are whole again.');b.Body.hurt(f,q(2)==1 and'cut'or'ribs','')end
if a.sv and a.sv>0 and K>0 then l.med=H(l.med or 0,2)end
if a.hit>=3 and not l.home and q(2)==1 then l.home=1 end
elseif K==0 and q(100)<=5 then b6(f,e(false,'A shell hit the headquarters.'));return e(false,'A shell hit the headquarters.')end
if K==3 then l.med=H(l.med or 0,l.r>=119 and 3 or 1)end
if K>=2 and l.r~=118 and l.r~=120 and q(100)<=(K==3 and 75 or 35)then l.r=l.r+1;an[#an+1]=e(false,'You are promoted: ')..z(bG[l.r])..'.'elseif K==3 and l.r==118 and(f.edu or 1)>=3 and q(3)==1 then l.r=119;an[#an+1]=e(false,'You were given a regiment: you are a colonel.')end
if l.n>3 or l.home then l.over=1 end
local ab=y.war();if ab then ab.tilt=O((ab.tilt or 0)+(K-1.5)*(l.r>=119 and 6 or 1.5),-25,25)end
return table.concat(an,' ')end
function y.home()local l,f=y.f,b.person;if not l then return false end
return w.tx(function()f.mil=H(f.mil or 0,l.r);f.cash=f.cash+30+(l.r-115)*15;f.rentDebt=l.debt
f.vet={y=b.year,w=f.vet and not y.war()and f.vet.w or 1,m=l.med and 1 or f.vet and f.vet.m or 0,live=y.war()and 1 or nil}if l.med then aq.gainCraft(f,24,4);if l.cid then b.Politics.addFame(l.cid,l.med*5)end end
local i=e(false,'The front is behind you. Rank: ')..z(bG[l.r])..(l.med and e(false,', award: ')..z(bZ[l.med])or'')..'.'
bv.add(i,true);b.log(e(false,'The army'),i)if l.job and Z.S(b.hero)==l.job.cid and not b.Jobs.current and not C.unfit(f,l.job.roleId,l.job.craftId,l.job.load)then b.Jobs.current=l.job;f.job,f.jobTitle=l.job.roleId,l.job.posTitle..' · '..(l.job.employer or'');b.err=e(false,'Your post was kept for you.')
elseif l.was and b.Jobs.current then
if C.unfit(f,l.was,24,b.Jobs.current.load)then b.Jobs.quit();b.err=e(false,'You were seen off from the service with honours and a pension.')elseif l.r>l.was then y.promote(l.r)end
end
local ab=y.war();if ab then ab.served=1 end
y.f=nil;b.screen=Z.S(b.hero)and'place'or'map'local W;for F,c in ipairs({'blind','leg','arm','eye'})do if not W and C.has(f,c)and not f.seen1 then W=c end end
if W and f.pension then f.seen1=1;aa.push('maimed',{n=z(a0[W][1])..'.'})end
return true
end)end
function y.promote(j)local A=b.Jobs.current;local k=b.Jobs.role(j);if not A or not k then return end
local df=b.Jobs.role(A.roleId);local c=k[6]/df[6]A.roleId,A.posTitle,A.tier,A.load=j,e(k[4],k[5]),k[3],k[8];A.basePay=Y((A.basePay or A.weeklyPay)*c);A.weeklyPay=Y(A.weeklyPay*c)
b.person.job,b.person.jobTitle=j,A.posTitle..' · '..(A.employer or'')end
function y.desert()local l,f=y.f,b.person;if not l or l.over then return false end
return w.tx(function()local aK=l.cid or f.startCid or 1
if l.was and b.Jobs.current then b.Jobs.quit()end
y.f=nil;b.screen=Z.S(b.hero)and'place'or'map'
bv.add(e(false,'Left the front without leave.'),true);f.mil=nil
if ay.hit((ay.sneak(48)))then b.err=e(false,'Three nights through woods and other people\'s barns. They did not find you, but better keep off the square.');b.Politics.addFame(aK,-10)
else b.err=e(false,'A patrol met you at the second barn.');a_.openCase(aK,e(false,'Desertion'),60,40,2)end
return true
end)end
local function cT()local l,f=y.f,b.person
if not l then b.screen=Z.S(b.hero)and'place'or'map';return end
b.header(e(false,'The front'),e(false,'rank: ')..z(bG[l.r])..e(false,' · battles behind ')..l.n-1 ..e(false,' of 3'))h.show('front'..af(3,l.n),8,88,471,330,function()h.man(150,300,92,{coat=1,hat='cap',arms={14,44,-14,44}});h.man(208,300,88,{coat=4,hat='cap',face=-1,arms={20,56,-16,40}})
for j=0,2 do for c=0,6 do h.shape(h.oval(276+c*30+j%2*14,292-j*17,17,9,12),j==1 and 3 or 2)end end
for c=0,3 do local d=262+c*64;h.path({d,246,d+20,206});h.path({d+20,246,d,206});h.path({d-8,232,d+60,222});h.path({d-8,218,d+60,234})end
h.solid(62,224,8,76);h.box(40,252,52,48);h.shape({20,252,66,218,112,252},3)
for c=0,2 do local d=330+c*46;for k=0,3 do h.ball(d+k*5,170-k*15-c*6,7+k*3,k%2==0 and 2 or 4,6+k*2)end end
h.path({8,196,90,182,180,190,280,178,380,188,471,180})h.path({120,120,128,112,136,118,144,112,152,120});h.path({176,138,182,132,188,137,194,132,200,138})
for n=0,2 do h.path({8,301+n,471,301+n})end;h.lines(8,304,463,22,5)end)local g=322
if l.over then
g=b.wrap(l.home and e(false,'The war is over for you: a stretcher, a train, white sheets.')or e(false,'Your term is over. A band plays at the station, and nobody knows how fast.'),g,444,26,4)+8
if l.med then g=b.wrap(e(false,'Going home with you: ')..z(bZ[l.med])..'.',g,444,26,2)+6 end
b.btn(8,600,464,70,e(false,'Home'),y.home)return
end
g=b.wrap(z(bu[l.n][l.q]),g,444,26,4)+8
b.wrap(l.r>=119 and e(false,'A battle lies ahead. You command the troops.')or e(false,'The attack is in three weeks. Your part is to reach that trench.'),g,444,24,2)
b.text(16,520,e(false,'Health ')..f.health..e(false,' · drill ')..aq.craftLevel(f,24),448,18)b.btn(8,552,464,70,y.fighting()and e(false,'Back to the battle')or e(false,'Into battle'),y.battle)if y.fighting()then return end
b.btn(8,632,464,54,e(false,'Slip away through the wood at night'),function()b.confirm(e(false,'Desert?'),e(false,'If you are caught there will be a trial. If not, you will remember it yourself.'),y.desert,e(false,'Leave'))end)
end
aa.add({army_call={big=true,t={false,'The unit is called out'},x={false,'It is war. Your unit leaves today. The parade ground is unusually quiet, and even the sergeant major speaks in an ordinary voice.'},o={
{{false,'Go with the others'},function(f)return y.start(f)end},{{false,'Resign'},function(f)b.Jobs.quit();b.Politics.addFame(Z.S(b.hero)or f.startCid,-8);f.mil=nil;return e(false,'Your paper was taken in silence. They lent you the ink.')end}}}})
function y.week(f)local ab=y.war()if ab and y.inArmy()and not y.f and not ab.served and not aa.q[1]and Z.S(b.hero)then ab.served=1;aa.push('army_call',{})end
end
t.ROLE[116],t.ROLE[117],t.ROLE[118],t.ROLE[119],t.ROLE[120]='seek','seek','truth','truth','truth'
t.CALL.soldier,t.CALL.command={false,'The flare is up: it is time.'},{false,'The map is spread, the pencils are sharp.'}t.THANKS.soldier,t.THANKS.command={false,'A comrade found you three towns away. He brought that very flask.'},{false,'A soldier saluted you in the market with a cabbage under his arm.'}
M.GAME.soldier,M.GAME.command={false,'a battle'},{false,'command'}w.reg('army',{reset=function()y.f=nil end,week_end=dg,extra=function()return{f=y.f}end,setExtra=function(d)y.f=d.f end,screens={front=cT},})
end
do
local b=w.V
local e,aa,ba=b.L,b.Scene,b.Days
local q,U,bB=aa.dice,ba.try,aa.fx
local function z(r)return e(r[1],r[2])end
local function bO(db,cX,cZ,W,cL)return function(f,m)if q(100)<=db then return z(cZ)..' '..bB(f,cX,m)end;return z(cL)..' '..bB(f,W,m)end end
aa.add({q_circus={t={false,'An elephant at the corner'},x={false,'The circus has come, and the elephant does not want to get in the van. It blocks the street, and the tamer looks at you as at an expert.'},o={
{{false,'Offer the elephant a bun'},U(6,{mood=16,fame=4},{mood=4,satiety=-5},{false,'The elephant followed you as if you were a bakery.'},{false,'The elephant took the bun. And the hat.'})},
{{false,'Go round by the yards'},{energy=-4,mood=3},{false,'In the yard a giraffe overtook you.'}}}},q_petard={t={false,'The rocket did not fly'},x={false,'At the fair a neighbour\'s boy lit a rocket. It hissed and changed its mind. Everybody looks at you: you are the nearest.'},o={
{{false,'Go up and look'},function(f,m)local j=q(100)if j<=3 and b.Maim then return e(false,'The rocket changed its mind again.')..' '..(b.Maim.give(f,'eye',e(false,'A holiday firework.'))or'')end
if j<=25 then return e(false,'A bang. The eyebrows will grow back.')..' '..bB(f,{health=-7,mood=4,stress=5},m)end
return e(false,'The fuse was damp. The boy was disappointed, his mother hugged you.')..' '..bB(f,{fame=3,mood=6},m)end},
{{false,'Lead everyone away'},{mood=5,fame=3},{false,'It went off in a minute. Only a pumpkin was hurt.'}}}},q_twin={t={false,'Mistaken for someone'},x={false,'A stranger hugs you and weeps: "Stepan! Alive!" A crowd is gathering and somebody has run for wine.'},o={
{{false,'Be Stepan for the evening'},U(5,{satiety=35,mood=14,stress=-10},{stress=10,fame=-4},{false,'Stepan, it turns out, sang well. Now so do you.'},{false,'At the height of the party Stepan walked in.'})},
{{false,'Tell the truth'},{mood=4,fame=2},{false,'They hugged you again, for honesty. The wine was drunk all the same.'}}}},q_flat={t={false,'Somebody else\'s letter'},x={false,'A letter not for you has come to your box. The envelope is open. The first line: "If you are reading this, run."'},o={
{{false,'Take it to the address'},{energy=-5,mood=8,fame=2},{false,'It was a recipe for a cake. "Run" meant: for butter.'}},{{false,'Run'},{energy=-14,mood=10,stress=-6},{false,'Nobody knows where to, but the morning was fresh.'}}}},
q_bees={t={false,'A swarm on the balcony'},x={false,'A swarm of bees hangs on your windowsill. They hum in a businesslike way, as if viewing the flat.'},o={{{false,'Take them into a box yourself'},U(3,{cash=8,mood=12},{health=-7,stress=8},{false,'The beekeeper paid and bowed to you. To the bees as well.'},{false,'No agreement was reached. The nose is bigger than before.'})},
{{false,'Shut the window and wait'},{stress=3},{false,'By evening they left. The flat did not suit them.'}}}},q_piano={t={false,'A piano on the stairs'},x={false,'Four men are carrying a piano to the fifth floor. On the third they found out there were three of them.'},o={
{{false,'Lend a shoulder'},U(1,{cash=4,mood=10,energy=-14},{health=-6,energy=-18},{false,'You got it in. The owner played with one hand and paid with the other.'},{false,'The piano went down to the first floor by itself. With music.'})},
{{false,'Offer a saw'},{mood=7},{false,'Only the piano liked the joke.'}}}},q_chess={t={false,'Chess in the square'},x={false,'An old man is playing himself and losing. "Take white, they have worn me out."'},o={
{{false,'Play for two dollars'},U(4,{cash=2,mood=10},{cash=-2,mood=3},{false,'Mate on the thirtieth move. The old man asked for it in writing.'},{false,'He told you the moves and still won.'})},
{{false,'Just watch'},{stress=-8,mood=4},{false,'Black began to respect white. It was a good evening.'}}}},q_ring={t={false,'A ring in the bread'},x={false,'You took a bite and nearly broke a tooth: there is a gold ring in the bun, engraved "For ever. Do not eat".'},o={
{{false,'Give it back to the baker'},{fame=5,satiety=20,mood=8},{false,'The wedding is on. You get free bread, but you still hold it to the light.'}},{{false,'Sell it'},{cash=16,mood=-6},{false,'The baker married another. They say it is for the best. It is the baker who says so.'}}}},
q_vote={t={false,'An argument at the pump'},x={false,'Two men argue whose cock crows first. They want you as a judge at four in the morning.'},o={{{false,'Come at four'},{energy=-12,mood=10,fame=4},{false,'The first to cry out was a neighbour, for silence. A draw.'}},
{{false,'Decide now, by the voice'},U(5,{fame=3,mood=6},{fame=-2,mood=4},{false,'You called both of them tenors. Nobody was hurt.'},{false,'The cocks will remember you.'})}}},
q_ladder={t={false,'A painter and a bucket'},x={false,'Somebody shouted "mind your head" from above. When they shout that, it is usually too late.'},o={{{false,'Jump aside'},U(3,{mood=8},{mood=-6,stress=6},{false,'The bucket fell where you had been. There are green boot marks there now.'},{false,'You jumped exactly under the bucket. Green suits you.'})},
{{false,'Look up'},bO(50,{mood=6,cash=3},{false,'It was a brush. The painter apologised with three dollars.'},{health=-5,stress=4},{false,'It was the bucket.'})}}},q_film={t={false,'Passer-by number seven'},when=1910,x={false,'They are shooting a picture in the square. The director shouts through a horn: "You! Yes, you! Walk as usual, but better."'},o={
{{false,'Walk'},U(5,{cash=5,fame=6,mood=12},{cash=2,mood=5},{false,'You stayed in the picture. Four whole seconds, and all yours.'},{false,'Eighteen takes. They kept the dog.'})},
{{false,'Explain life to the director'},{mood=8,energy=-4},{false,'He wrote it all down and crossed it all out.'}}}},q_swap={t={false,'The wrong suitcase'},x={false,'The suitcase is yours, but inside are three tailcoats, a dove and a saw. The dove is calm, it has been here a while.'},o={
{{false,'Find the conjuror'},{mood=12,energy=-6,fame=2},{false,'He sawed your suitcase in half and gave it back whole. Everything in it was ironed.'}},{{false,'Try the trick yourself'},U(3,{cash=7,mood=12},{mood=4,stress=4},{false,'The dove vanished. The hat is full of coins.'},{false,'The dove vanished. Altogether.'})}}},
q_frost={t={false,'A coat on a snowman'},cold=1,x={false,'Somebody has put a good coat on a snowman with a note: "Take it if you are cold. He is used to it."'},o={
{{false,'Take it and leave your old one'},{health=3,mood=10},{false,'In your old coat the snowman looks like you.'}},{{false,'Hang a scarf beside it'},{mood=12,fame=3,cash=-1},{false,'By morning the snowman had boots, mittens and a kettle.'}}}},
q_heat={t={false,'The fountain is open'},hot=1,x={false,'It is so hot that the judge has allowed himself sandals. Children bathe in the fountain, older children envy them.'},o={
{{false,'Get in with your clothes on'},{stress=-16,mood=14,fame=-1},{false,'In a minute half the town hall stood in the fountain.'}},{{false,'Sell ice'},U(2,{cash=9,energy=-12},{energy=-14,cash=1},{false,'You sold everything, the water too.'},{false,'The ice melted before the demand.'})}}},
q_goat={t={false,'A goat in the shop'},x={false,'A goat walked into the stationer\'s and is eating the account books. For some reason the owner does not mind.'},o={
{{false,'Lead the goat out'},{fame=1,mood=3},{false,'The owner was upset. There is an audit tomorrow.'}},{{false,'Hand her another volume'},{cash=6,mood=8},{false,'The owner shook your hand in silence. There was money in the hand.'}}}},
q_ghost={t={false,'A knock in the wall'},x={false,'For three nights there has been a knock in the wall. At two exactly. Politely, with pauses.'},o={{{false,'Knock back'},{mood=10,stress=-4},{false,'It was the watchmaker next door, checking whether you slept. Now you have tea at two.'}},
{{false,'Call a priest, a plumber and a cat'},{cash=-4,stress=-8},{false,'The cat did it.'}}}},q_match={t={false,'The matchmaker'},x={false,'A lady you do not know looked you over, teeth and shoes, wrote in a little book and said: "You will do. Thursday, six."'},o={
{{false,'Come on Thursday'},bO(55,{mood=14,stress=-8,satiety=20},{false,'You did not suit the family but you suited the table. They gave you pies to take home.'},{mood=2,stress=6},{false,'It was the wrong address. For two hours they tried to marry you to a chimney.'})},
{{false,'Ask what she wrote'},{mood=8},{false,'"Good ears." That was all.'}}}},q_debtor={t={false,'An old debtor'},x={false,'A man ran across the street to pay you a debt. You never lent him anything.'},o={
{{false,'Take it'},{cash=11,mood=2,stress=4},{false,'For a week you expected another man who would come to collect.'}},{{false,'Refuse'},{fame=4,mood=8,rec=1},{false,'He told everyone. Now people trust you with money.'}}}},
q_lamp={t={false,'The lamp went out'},x={false,'The whole block is dark. Somebody feels for a door, somebody sings not to be afraid. Not a bad voice.'},o={
{{false,'Join in'},{mood=14,stress=-12},{false,'When the light came back nobody wanted to leave.'}},{{false,'Mend it yourself'},U(4,{fame=7,mood=8,craft={17,3}},{health=-6,stress=5},{false,'The block is lit. People waved from the windows.'},{false,'Something did light up, briefly, and it was you.'})}}},
q_lost={t={false,'A lost boy'},x={false,'A boy of about five took your hand and said: "I have found you. Now lead the way."'},o={{{false,'Look for his home'},{energy=-10,mood=14,fame=6},{false,'You found the house by the smell of pancakes. You got some too.'}},
{{false,'Take him to the police'},{mood=4,fame=2},{false,'By evening he commanded the whole station.'}}}},q_stamp={t={false,'The stamp is gone'},x={false,'The town hall stamp has vanished. Without it nobody can marry, die or open a bath house. The queue goes round the corner.'},o={
{{false,'Cut one from a potato'},U(0,{bonus=25,skl=3,mood=8},{fine=20,stress=8},{false,'The eagle came out fat, but nobody noticed.'},{false,'By the third wedding the stamp had sprouted.'})},
{{false,'Look for the real one'},U(6,{raise=4,skl=3},{energy=-12,stress=4},{false,'They were cracking nuts with it in the archive.'},{false,'You found three umbrellas, a set of teeth and a report about losing it. No stamp.'})}}},
q_paint={t={false,'A portrait of the mayor'},x={false,'The client likes the portrait but asks for one ear less and a gaze more.'},o={{{false,'Do as asked'},{bonus=25,mood=-3},{false,'Now he gazes with one ear.'}},
{{false,'Defend the ear'},U(5,{fame=7,skl=3,raise=3},{fine=20,mood=5},{false,'A critic called the ear the event of the season.'},{false,'They hung the portrait facing the wall. The wall looks better.'})}}},
q_guard={t={false,'Steps in the warehouse'},x={false,'Night, your shift, and somebody walks behind the crates. Walks and sighs.'},o={{{false,'Go with a lantern'},U(0,{bonus=30,skl=4},{health=-8,stress=8,skl=2},{false,'The thief was lost and was glad to see you like family.'},{false,'It was the circus bear. It did not expect you either.'})},
{{false,'Read the rule book aloud'},{skl=1,mood=8},{false,'On page three somebody surrendered.'}}}},q_parade={t={false,'The inspection'},x={false,'An inspector has come. He has a monocle and looks for dust on the horses.'},o={
{{false,'Answer loudly and beside the point'},U(5,{raise=5,fame=3},{fine=15,stress=6},{false,'He wrote: "Brisk. Foolish within limits." That is praise.'},{false,'He asked where north was. You pointed at the kitchen.'})},
{{false,'Stand in the back row'},{mood=4,skl=1},{false,'He praised the back row for modesty.'}}}},q_string={t={false,'A string snapped'},x={false,'The middle of a concert, silence, and a string snaps. Somebody in the hall said "oh" for you.'},o={
{{false,'Play on those that are left'},U(0,{fame=10,skl=5,mood=14},{fame=-2,stress=10,skl=2},{false,'They wrote it was a new school. Now people ask for it just like that.'},{false,'The tune reached the end, but not all of it, and not alone.'})},
{{false,'Tell a joke'},U(5,{fame=5,mood=10},{mood=-5,stress=6},{false,'They laughed so much that they forgot the music.'},{false,'Only the cloakroom man laughed. A minute later.'})}}},
q_find={t={false,'Something under the spade'},x={false,'The spade rang. There is a chest under your feet, and it belongs to nobody on paper.'},o={{{false,'Open it with everyone'},bO(50,{bonus=50,mood=10},{false,'Coins. You shared them equally, and the shouting lasted till evening.'},{mood=12},{false,'Inside was another spade and a note: "Dig deeper."'})},
{{false,'Bury it and come back at night'},U(6,{cash=25,stress=8},{health=-5,stress=12},{false,'You came first. The boss came second.'},{false,'At night eleven people were digging there already. Politely, in turn.'})}}},
q_defend={t={false,'The client confessed'},x={false,'A minute before the hearing your client whispers: "Actually, it was me." The judge is already coming in.'},o={
{{false,'Ask for a break'},U(0,{skl=4,raise=3},{stress=8,skl=2},{false,'During the break he gave back what he stole and got half a year instead of five.'},{false,'The judge had lunch and grew kinder. But not to you.'})},
{{false,'Pretend you did not hear'},{bonus=20,stress=12},{false,'You won. He sent you your own briefcase.'}}}},})for F,c in ipairs({'q_circus','q_petard','q_twin','q_flat','q_bees','q_piano','q_chess','q_ring','q_vote','q_ladder','q_film','q_swap','q_frost','q_heat','q_goat','q_ghost','q_match','q_debtor','q_lamp','q_lost'})do ba.STREET[#ba.STREET+1]=c end
local a2=ba.TRADE
a2[16],a2[23],a2[24],a2[25],a2[26]={'q_stamp'},{'q_paint'},{'q_guard','q_parade'},{'q_string'},{'q_find'}a2[14]={'d_case','q_defend'}function ba.fits(c)local Q,av=aa.defs[c],b.heat(b.hero)return not(Q.cold and av>-1 or Q.hot and av<22 or Q.when and b.year<Q.when or c=='q_parade'and not(b.Army and b.Army.inArmy()))
end
local az=b.Runs.EV
local function I(ax,n)if az[ax]then az[ax][#az[ax]+1]=n end end
for F,ax in ipairs({'lorry','bus','call'})do
I(ax,{{false,'Road menders ahead. They are digging to find where they dug yesterday.'},{{false,'Wait with them'},{t=20,m=3,z=-6},{false,'They gave you tea from a kettle found in the same hole.'}},{{false,'Drive round over the field'},{t=4,l=-6,z=4},{false,'The field was a vegetable garden. Whose, they shouted after you.'}}})
I(ax,{{false,'At the crossing the traffic policeman is dancing. The traffic stands and watches.'},{{false,'Clap'},{t=12,m=10},{false,'He bowed and let you through first.'}},{{false,'Drive through to the music'},{t=1,z=2},{false,'You kept the beat.'}}})
I(ax,{{false,'A car by the road with legs sticking out from under it. The legs are waving.'},{{false,'Stop and help'},{t=18,m=10},{false,'You lent a spanner. The legs said thank you.'}},{{false,'Hoot and drive on'},{m=-4},{false,'The legs replied with a gesture. You did not know legs could do that.'}}})
I(ax,{{false,'Geese cross the road in formation. The last one stops and looks at your number plate.'},{{false,'Let them all pass'},{t=8,m=4},{false,'They passed. The last one nodded.'}},{{false,'Squeeze along the edge'},{t=2,l=-4},{false,'You passed side by side. The goose did not yield a feather.'}}})
end
local aZ=b.Way.EV
local function aX(ax,n)aZ[ax][#aZ[ax]+1]=n end
aX('foot',{{false,'A door stands in the middle of the field. Just a door in its frame, no house.'},{{false,'Go in'},{m=10,st=-8},{false,'On the other side is the same field, but the mood is different.'}},{{false,'Knock'},{m=6,t=5},{false,'Nobody opened. Politeness costs nothing.'}}})
aX('foot',{{false,'Mowers are having lunch under a birch and wave a spoon at you.'},{{false,'Join them'},{t=40,s=35,m=8},{false,'Kvass, bacon, a cucumber and three years of news.'}},{{false,'Help with the mowing'},{t=90,e=-14,c=4,m=5},{false,'You did two rows. They paid you and taught you to whet a scythe.'}}})
aX('foot',{{false,'Boys are building a dam and ask a toll: one secret.'},{{false,'Tell a secret'},{m=10,st=-10},{false,'You feel lighter. The secret will go no farther than the brook.'}},{{false,'Wade across'},{t=10,h=-1},{false,'Wet feet, but the secret is still yours.'}}})
aX('foot',{{false,'A notice on a post: "Careful, it gets interesting further on."'},{{false,'Go carefully'},{t=20,m=5},{false,'It was interesting: a nest, a rainbow and somebody\'s dancing sheep.'}},{{false,'Add "very"'},{m=8},{false,'The next traveller stopped and straightened his hat.'}}})
aX('wheels',{{false,'Two carts met on the bridge. Neither has given way since morning. They already share a fire.'},{{false,'Make peace'},{t=15,m=8},{false,'They tossed a coin. It fell into the river and both went in after it.'}},{{false,'Look for a ford'},{t=35,k=-1},{false,'There was a ford. By the sign "no ford".'}}})
aX('wheels',{{false,'A village fair right on the road. You are surrounded by bread rings.'},{{false,'Buy a bit of everything'},{c=-3,s=30,m=10,t=25},{false,'They hung a string of bread rings on the mirror. It is an ornament now.'}},{{false,'Drive slowly through'},{t=15},{false,'On the way out you found two children and a cock in the back. You returned them.'}}})
aX('wheels',{{false,'An oven stands by the road. Just an oven, warm, with a smell coming from it.'},{{false,'Look inside'},{s=25,m=8,t=8},{false,'A pie and a note "one slice a person". You were honest.'}},{{false,'Put some wood in'},{m=10,t=5},{false,'The next one will have it hot.'}}})
w.reg('chance',{})
end
do
local b=w.V
local ac,af,H,Y,O=w.math.fl,w.math.min,w.math.max,w.math.round,w.math.clamp
local e,aa=b.L,b.Scene
local Z,aq,q=b.World,b.Hero,aa.dice
local function ag()return b.elapsed or 0 end
local P={last={}}b.Care=P
local a1={{false,'Health'},{false,'Energy'},{false,'Food'},{false,'Nerves'}}
local function z(r)return e(r[1],r[2])end
local function bE(f,c)return Y(c==1 and f.health or c==2 and f.energy or c==3 and f.satiety or f.stress or 0)end
local function W(f,c)local r=bE(f,c);if c==4 then return r>=70 end;return r<=({35,18,25})[c]end
local function E(bi,c1,bc,a6,b8)
return{bi,function()local f=b.person
if f.cash<bc then b.err=e(false,'You need ')..b.dollars(bc)..'.';return end
if not b.Week.spend(c1)then return end
w.tx(function()f.cash=f.cash-bc
f.stress=O((f.stress or 0)-(a6.n or 0),0,100);f.satiety=O(f.satiety+(a6.s or 0),0,100)
f.energy=O(f.energy+(a6.e or 0),0,100);f.mood=O((f.mood or 60)+(a6.m or 0),0,100)if a6.h then aq.heal(f,a6.h)end
if b8 then b8(f)end
b.err=b.err or e(false,'That helped.')end)end}end
local function aB(bi,i,dc)return{bi,function()b.open(i,dc or 1)end}end
local function bR(bi)return{bi,function()w.tx(function()b.Week.restDay()end)end}end
local function cn(c)local f,aK=b.person,Z.S(b.hero)local v=aK and Z.Cities()[aK];if v and v.ghost then aK,v=nil,nil end
local an={}local function I(d)if d and#an<7 then an[#an+1]=d end end
local cq=b.Week.tempo=='hard'and{e(false,'Slow down at work'),function()w.tx(function()b.Week.tempo='normal';b.weekTempo='normal'end);b.err=e(false,'You now work at a normal pace.')end}local bh=b.Jobs.current
if c==4 then
I(cq)if v then
I(E(e(false,'Park · 1 h · nerves -10'),60,0,{n=10,m=6,s=-2}))I(E(e(false,'Bar · 1 h 30 min, $4 · nerves -18'),90,4,{n=18,m=10,s=12}))I(E(e(false,'Bath house · 2 h, $3 · nerves -15, energy +5'),120,3,{n=15,m=8,e=5,s=-6}))
if v.class>=2 then I(E(e(false,'Restaurant · 1 h 30 min, $9 · nerves -14'),90,9,{n=14,m=14,s=65}))end
I(aB(e(false,'Talk to people · nerves -3'),'place',3))else I(E(e(false,'Sit by the fire · 1 h · nerves -7'),60,0,{n=7,m=4}))end
I(bR(e(false,'A day of rest · nerves -12')))elseif c==3 then
if(f.rations or 0)>0 then I({e(false,'Eat a ration · you have ')..f.rations,function()b.UI.eatRation()end})end
if v then
I(E(e(false,'Canteen · 45 min, $2 · food +42'),45,2,{s=42,m=5}))
if v.class>=2 then I(E(e(false,'Restaurant · 1 h 30 min, $9 · food +65'),90,9,{s=65,m=14,n=14}))end
I(E(e(false,'Invite yourself to dinner · 2 h · food +25'),120,0,{s=25,n=-3},function()if P.guest and ag()-P.guest<6 then b.person.satiety=H(0,b.person.satiety-25);b.err=e(false,'You were fed this week already. They gave you a rusk and looked at the clock.')else b.err=e(false,'They fed you. And told you of all their ailments.')end;P.guest=ag()end))
I(aB(e(false,'Buy food for the road'),'shop'))end
I(aB(e(false,'Eat more every day: the food plan'),'week_plan'))elseif c==2 then
I(cq)if f.napDay~=ag()then I({e(false,'Lie down · 2 h · energy +')..(w.cfg.napEnergy or 12),function()if not b.Week.spend(120)then return end;w.tx(function()f.napDay=ag();f.energy=O(f.energy+(w.cfg.napEnergy or 12),0,100)end);b.err=e(false,'Two hours passed like two minutes.')end})end
if v and P.cup~=ag()then I(E(e(false,'Strong coffee · 15 min, $1 · energy +8, nerves +4'),15,1,{e=8,n=-4},function()P.cup=ag()end))end
I({e(false,'Go to bed right now'),function()b.Week.advanceTurn(1)end})
I(bR(e(false,'A day of rest, no shift')))if aK and f.housing~='own'then I(aB(e(false,'Better housing: deeper sleep'),'housing'))end
else
if(f.meds or 0)>0 and(f.illness or 0)>0 then I({e(false,'Take medicine · you have ')..f.meds,function()b.UI.takeMeds()end})end
I(aB(e(false,'What hurts and how to treat it'),'body'))if v then I(aB(e(false,'See a doctor'),'clinic'))end
if v and P.walk~=ag()then I(E(e(false,'A walk in the air · 1 h · health +2'),60,0,{h=2,n=4},function()P.walk=ag()end))end
I(bR(e(false,'A day in bed')))I(aB(e(false,'Eat better: the food plan'),'week_plan'))end
return an
end
local function aG(f,c)local F,da,cc=b.Week.shelterInfo(f)if c==4 then
local s=(f.housing=='own'or f.housing=='relatives')and 8 or f.housing=='rent'and 5 or 2
return e(false,'The higher, the worse. Above 70 crafts grow half as fast and illness comes easier. A night takes off ')..s..e(false,'; a hard pace, debts, quarrels and danger add to it.')..(f.traits and f.traits.shell and e(false,' Shell shock adds 2 a day.')or'')
elseif c==3 then return e(false,'Food is used up every day. Below 35 you sleep badly and lose health. Zero is hunger.')elseif c==2 then return e(false,'Energy comes back with sleep. You sleep like this now: ')..b.lower(tostring(da))..(type(cc)=='number'and', +'..cc or'')..e(false,'. A shift takes 32 to 56.')end
return e(false,'Health is spent by illness, hunger, injuries and nights outdoors. It grows slowly: sleep, food, a doctor.')end
local function b7()local f=b.person
local c=O(b.filter or 4,1,4)b.header(e(false,'How to put yourself right'),z(a1[c])..': '..bE(f,c)..e(false,' of 100'))b.tabs({z(a1[1]),z(a1[2]),z(a1[3]),z(a1[4])})b.box(8,206,464,18);b.ink(10,208,ac(460*O(bE(f,c),0,100)/100),14)
local g=b.wrap(aG(f,c),232,444,22,4)+8
b.bold(16,g,e(false,'What helps now:'),448,19);g=g+27
for F,j in ipairs(cn(c))do if g+48<=700 then b.btn(8,g,464,48,j[1],j[2]);g=g+53 end end
b.bottom(b.go('hero'))end
local function aV()b.screen='care';b.filter=4;b7()end
local function ak(c)return{{false,'Show every way'},function()b.Scene.after=function()b.open('care',c)end;return e(false,'You took a sheet and wrote down what helps.')end}end
local function bA(c)return function(f)if q(3)>1 then return e(false,'It did not go away, but it did not get worse.')end
if c==4 then f.mood=O((f.mood or 60)-8,0,100);f.stress=af(100,f.stress+6);return e(false,'In the evening you shouted at the coat stand. It kept silent, the neighbours did not.')end
if c==1 then f.health=H(8,f.health-4);return e(false,'By evening it was worse. The body keeps a record.')end
f.health=H(8,f.health-3);return e(false,'It went dark before your eyes right on the stairs. You sat for a while and it passed.')end end
aa.add({care_4={t={false,'Nerves at the limit'},x={false,'The kettle whistled and you jumped. The spoon rattles in the glass by itself. Something must be done before it does itself.'},o={
{{false,'To the bar, among people · $4'},{cash=-4,stress=-20,mood=10,satiety=8},{false,'The third toast was to silence. It was shouted.'}},{{false,'The bath house · $3'},{cash=-3,stress=-18,energy=4},{false,'You came out red, light and owing nothing to anyone.'}},
{{false,'Shrug it off'},bA(4)},ak(4)}},care_3={t={false,'The stomach speaks up'},x={false,'You caught yourself reading the menu in somebody\'s window. Aloud. With feeling.'},o={
{{false,'The canteen · $2'},{cash=-2,satiety=45,mood=5},{false,'Soup, porridge, stewed fruit. Life is back in its place.'}},{{false,'Drop in on friends "for a minute"'},{satiety=26,stress=3},{false,'The minute took three plates.'}},
{{false,'Tighten the belt'},bA(3)},ak(3)}},care_2={t={false,'No strength left'},x={false,'You sat down to tie a shoelace and found that twenty minutes had passed. The lace is not tied.'},o={
{{false,'Ask for leave and sleep'},{energy=34,stress=-6,trust=-2},{false,'You slept so hard that the neighbours knocked to check.'}},{{false,'Coffee, more coffee · $1'},{cash=-1,energy=14,stress=8},{false,'The hands shake, but quickly.'}},
{{false,'Bear it'},bA(2)},ak(2)}},care_1={t={false,'Health is failing'},x={false,'On the second step you stopped to admire the view. There is no view on the stairs.'},o={
{{false,'A doctor at home · $8'},{cash=-8,health=12},{false,'The doctor listened, sighed and prescribed what you knew already.'}},{{false,'Two days in bed with broth'},{health=7,energy=12,mood=-3,trust=-2},{false,'A neighbour brought the broth. It cures loneliness too.'}},
{{false,'It will pass'},bA(1)},ak(1)}},})local function cP(f,a7)if not f.alive or b.noEvents or b.Army and b.Army.f or not Z.S(b.hero)or b.EduLaw.prisonDays>0 or aa.q[1]or b.Way and b.Way.cur then return end
local v=Z.city(b.hero);if not v or v.ghost then return end
for F,c in ipairs({1,4,3,2})do
if W(f,c)and ag()-(P.last[c]or-99)>=12 and ag()-(P.any or-99)>=4 then
P.last[c],P.any=ag(),ag();aa.push('care_'..c,{})if a7 and not a7.stopReason then a7.stopReason=z(a1[c])..': '..bE(f,c)..'.'end
return
end
end
end
P.remedies=cn
w.reg('care',{reset=function()P.last,P.any,P.guest,P.cup,P.walk={},nil,nil,nil,nil end,day_step=cP,extra=function()return{l=P.last,a=P.any,g=P.guest}end,setExtra=function(d)P.last,P.any,P.guest=d.l or{},d.a,d.g end,screens={care=b7,nerves=aV}})
end
