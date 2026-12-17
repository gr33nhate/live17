return{[1]=function(P,b,n,a,R,ea,am,G,el,cO,eK)
return function(c,d)local o,b2,b5=el(c)local aU=P.wire.left(c)a.text(16,70,b(false,'Wire on the reel, m: ')..aU..b(false,' · scraps ')..c.cut,410,19)local function ak(s)return b2+((s-1)%c.w+0.5)*o,b5+(G((s-1)/c.w)+0.5)*o end
n.show('wire'..c.look,8,116,471,548,function()for f,g in ipairs(c.p)do for u=1,2 do
local h,v=ak(g[u]);local p=o/2-8
if u==1 then ea(f,h,v)else n.solid(h-4,v-16,8,5);n.solid(h-4,v+12,8,5);n.shape({h-9,v-11,h+9,v-11,h+9,v+12,h-9,v+12},2)end
n.box(h-p,v-p,p*2,p*2);n.box(h-p-3,v-p-3,p*2+6,p*2+6)
end end
for Y,s in ipairs(c.b)do local h,v=ak(s);local p=o/2-5
for e=0,2 do n.path({h-p,v-p+12+e*(p*0.6),h+p*0.2,v-p+9+e*(p*0.6),h+p,v-p+13+e*(p*0.6)})end
n.shape({h-p,v-p,h+p,v-p,h+p,v+p,h-p,v+p},4)end
for s=1,c.w*c.h do local h,v=ak(s);n.ball(h,v,3,1)end
for u=0,3 do n.ball(u%2==0 and b2-4 or b2+o*c.w+4,u<2 and b5-4 or b5+o*c.h+4,4,2)end
n.box(b2-10,b5-10,o*c.w+20,o*c.h+20);n.box(b2-13,b5-13,o*c.w+26,o*c.h+26)end)a.oy=a.oy or 0;local l=a.oy;a.oy=0
for f,an in ipairs(c.l)do
for e=2,#an do local b3,b6=ak(an[e-1]);local b4,b7=ak(an[e]);local p=o/2-5
local Y,ed=cO(c,an[e-1]);local Y,ee=cO(c,an[e]);local c3,c4=(b4>b3 and 1 or b4<b3 and-1 or 0),(b7>b6 and 1 or b7<b6 and-1 or 0)if ed then b3,b6=b3+c3*p,b6+c4*p end;if ee then b4,b7=b4-c3*p,b7-c4*p end
eK(f,b3,b6,b4,b7)end
for e,M in ipairs(an)do local Y,u=cO(c,M);if not u then local h,v=ak(M);local df=c.at==f and e==#an;local p=df and 11 or 6;a.ink(h-p,v-p,p*2+1,p*2+1);if df then a.cut(h-6,v-6,13,13)end end end
end
for f,g in ipairs(c.p)do for u=1,2 do local h,v=ak(g[u]);local p=o/2-8
a.cut(h+p-19,v-p+1,18,20);a.bold(h+p-20,v-p+1,tostring(f),18,17,true)if c.at==f and#c.l[f]>0 and c.l[f][1]==g[u]then for e=4,6 do a.box(h-p-e,v-p-e,(p+e)*2,(p+e)*2)end end
end end
for s=1,c.w*c.h do local h,v=ak(s);a.hit(h-o/2,v-o/2,o,o,R(function()P.wire.tap(c,s)end),'nail '..s)end
a.oy=l
a.wrap(c.at and b(false,'Lead wire ')..c.at..b(false,' to its pair with the same number.')or b(false,'Tap a device and lead the wire to the fuse with the same number.'),534,444,23,2)
a.btn(8,594,464,58,b(false,'Call another man'),R(function()c.quit=1;am(0,b(false,'Another man put in the light. You held the ladder.'))end))end
end,
[2]=function(P,b,a,aB,am)
return function(c,f)if c.st~=2 and c.st~=4 then return end
if c.n[f]<1 then a.err=c.st==2 and b(false,'This one is off already.')or b(false,'This one is tight already.');return end
local bl=P.wheel.across(c,f)or c.free
c.n[f]=c.n[f]-1;c.msg=nil
if not bl and aB(c,c.last==f and b(false,'The same nut twice in a row. The wheel creaked and turned sideways.')or b(false,'A neighbouring nut. The wheel went askew.'))then return end
c.free=nil;c.last=f
local aU=0;for e=1,5 do aU=aU+c.n[e]end
if aU>0 then return end
if c.st==2 then c.st,c.last,c.msg=3,nil,nil;return end
am(c.err==0 and 3 or c.err==1 and 2 or 1,c.err==0 and b(false,'The wheel sits as if born there. The old one lies in the boot, thinking.')or b(false,'It goes. It wags a little, like a happy dog.'))
end
end,
[3]=function(n,a,aR,aD,aX,cS)
return function(c)local bX,ah,bZ=a.year<1948,c.st==3,c.where==1 and 0.085 or 0
local d5,d6=128,372
local function ak(q,h,d)return d5+h*aR(q)-d*aX(q),d6+h*aX(q)+d*aR(q)end
local bv=bZ-(ah and 0.075 or 0)
local function r(...)local e,l={...},{};for f=1,#e,2 do l[f],l[f+1]=ak(bv,e[f],e[f+1])end;return l end
local function F(aT,...)n.shape(r(...),aT)end
local function cn(h,d,p,aT,O)local q,E=ak(bv,h,d);n.ball(q,E,p,aT,O)end
local p=bX and 37 or 34
local function bG(h,d)return ak(bZ,h,d)end
if c.put==1 then for Y,e in ipairs({{46,0},{-46,0}})do local h,d=bG(e[1],e[2]-9);n.shape(n.soft({h-13,d+9,h-10,d-8,h+4,d-12,h+13,d-3,h+13,d+9},1),3)end end
if ah then
local h,d=bG(150,0);local Y,z=ak(bv,150,bX and-42 or-26)n.solid(h-18,z,36,5);local X=d-z-12
for f=0,1 do local q,O=z+5+X*f/2,z+5+X*(f+1)/2;n.path({h-14,q,h+14,O});n.path({h+14,q,h-14,O});n.path({h-11,q,h+17,O});n.path({h+11,q,h-17,O})end
n.solid(h-22,d-8,44,8)if c.put==2 then n.box(h-40,d,80,9)end
local q,O=ak(bv,210,-p);n.ball(q,O,5,1);n.ball(q,O,15,2)
local A,T=bG(304,0);cS(A,T-p,p)elseif c.put==2 then local h,d=bG(150,0);n.box(h-40,d-2,80,9)end
local du=c.where==2 and 6 or 0
do local h,d=ak(bv,0,-p+du);cS(h,d,p)end
if not ah then local h,d=ak(bv,210,-p+du);cS(h,d,p,true)end
local function cc(h,bt,a3)local g={};for f=0,12 do local u=aD+f*aD/12;g[#g+1]=h+aR(u)*bt;g[#g+1]=a3+aX(u)*bt end;return r(table.unpack(g))end
if bX then
n.shape(cc(0,50,-38),4);n.shape(cc(210,50,-38),4);F(1,44,-34,166,-34,166,-27,44,-27)cn(250,-98,12,2);cn(250,-98,5,1);F(1,244,-86,250,-86,250,-60,244,-60)F(3,-24,-92,-24,-126,24,-126,24,-92);F(3,34,-92,34,-126,84,-126,90,-92)n.path(r(29,-130,29,-40));n.path(r(94,-86,94,-40));F(1,68,-78,84,-78,84,-74,68,-74)
for f=0,5 do n.path(r(124+f*13,-82,124+f*13,-52))end
F(1,232,-96,240,-96,240,-40,232,-40)F(1,-44,-140,104,-140,108,-132,-44,-132)F(2,-38,-34,-38,-134,92,-134,100,-96,236,-92,236,-34)else
n.shape(cc(0,42,-26),2);n.shape(cc(210,42,-26),2)
cn(256,-56,8,2,9);F(1,-66,-62,-58,-62,-58,-50,-66,-50)F(1,236,-36,270,-36,270,-27,236,-27);F(1,-74,-36,-44,-36,-44,-27,-74,-27)F(3,12,-82,30,-112,72,-112,72,-82);F(3,79,-82,79,-112,116,-112,150,-82)n.path(r(76,-116,76,-30));n.path(r(154,-78,150,-30));F(1,84,-70,100,-70,100,-66,84,-66);F(1,12,-70,28,-70,28,-66,12,-66)
n.path(r(-60,-58,250,-56))F(2,-66,-26,-68,-66,-56,-78,-6,-84,20,-116,34,-122,112,-122,124,-116,162,-80,246,-72,264,-58,266,-26)end
local cZ,c0=ak(bZ,-124,0)for u=0,3 do n.path({8,c0+u+(8-cZ)*bZ,471,c0+u+(471-cZ)*bZ})end
if c.where==1 then local h,d=bG(318,0);n.solid(h-3,d-62,5,62);n.shape({h-22,d-62,h,d-100,h+22,d-62},2);n.shape({h-9,d-68,h+9,d-68,h+9,d-80},1)
elseif c.where==2 then for f,e in ipairs({{58,390,34},{190,398,44},{330,392,50},{424,400,30}})do n.ball(e[1],e[2],e[3],f%2==0 and 4 or 3,7)end
for f=0,14 do local h,d=20+f*31,146+f*47%90;n.path({h,d,h-7,d+16})end
else for f=0,3 do n.solid(40+f*120,396,56,5)end end
for f=0,2 do local h=28+f*170;local d=158+f*47%30;n.path({h,d,h+10,d-8,h+20,d})end
n.hill(150,340,130,70);n.hill(370,340,150,96)end
end,
[4]=function(P,n,bt,a,aA,af,R,aR,aD,K,aX)
return function(c)n.show('wheel_n'..(c.st==2 and 1 or 2),8,128,471,432,function()if c.st==4 then n.ball(aA,af,20,2)else n.ball(aA,af,20,3)end
for f=0,4 do local q=(f+0.5)*2*aD/5-aD/2;n.ball(aA+aR(q)*82,af+aX(q)*82,11,1)end
n.ball(aA,af,100,2);n.ball(aA,af,106,2);n.ball(aA,af,121,1);n.ball(aA,af,124,2)if c.st==2 then n.ball(aA,af+6,bt+8,1,bt-2)else n.ball(aA,af,bt,1)end
local g={};for f=0,24 do local q=aD+f*aD/24;g[#g+1]=aA+aR(q)*168;g[#g+1]=af+16+aX(q)*160 end
n.path(g);for u=1,2 do local e={};for f=1,#g,2 do e[f],e[f+1]=g[f],g[f+1]-u end;n.path(e)end;n.mark(g)n.path({8,af+16,aA-168,af+16});n.path({aA+168,af+16,471,af+16});n.lines(8,150,463,9,4)for u=0,3 do n.path({8,(c.st==2 and 422 or 427)+u,471,(c.st==2 and 422 or 427)+u})end
end)local function bQ(h,d,p)local g={};for u=0,6 do g[#g+1]=K(h+aR(u*aD/3)*p);g[#g+1]=K(d+aX(u*aD/3)*p)end;a.g:polyline(g)end
for f=1,5 do
local q=(f-1)*2*aD/5-aD/2;local h,v=K(aA+aR(q)*58),K(af+aX(q)*58)local m=c.n[f]if c.st==2 and m==0 then a.ink(h-4,v-4,9,9);bQ(h,v,10)
elseif c.st==4 and m==0 then for p=1,18 do bQ(h,v,p)end
else
bQ(h,v,19);bQ(h,v,18)if c.st==2 then a.bold(h-18,v-12,tostring(m),36,22,true)else a.ink(h-3,v-3,7,7)end
if c.last and(c.free or P.wheel.across(c,f))then for p=23,26 do bQ(h,v,p)end end
end
a.hit(h-32,v-32,64,64,R(function()P.wheel.nut(c,f)end),'nut '..f)
end
end
end,
[5]=function(P,b,dU,n,cb,x,a,R,d9,eD)
return function(c,d)if not c.st then P.wheel.new(c,2)end
for f,z in ipairs(cb)do local h=8+(f-1)*106
if f==c.st then a.bold(h,68,f..'. '..x(z),106,16);a.line(h,90,h+92,90);a.line(h,91,h+92,91);a.line(h,92,h+92,92)else a.text(h,68,f..'. '..x(z),106,16)end end
local l=a.oy;a.oy=0
if c.st==1 or c.st==3 then n.show('wheel_c'..c.st..c.where..(c.put or 0)..(a.year<1948 and 1 or 2),8,128,471,412,function()eD(c)end)else d9(c)end
a.oy=l
local u=b(false,'Mistakes: ')..c.err..b(false,' of 4')if c.st==1 then
local W=a.wrap(x(dU[c.where][1]),402,444,24,3)
a.bold(16,W+4,b(false,'What goes under?'),440,20)for f,z in ipairs({b(false,'Stones under the wheels'),b(false,'A board under the jack'),b(false,'Nothing, it stands well')})do a.btn(8,490+(f-1)*56,464,50,z,R(function()P.wheel.prop(c,f)end))end
elseif c.st==3 then
a.wrap(b(false,'The nuts are off and the car is on the jack. The spare is waiting.'),406,444,24,2)a.text(16,462,u,440,18)a.btn(8,500,464,62,b(false,'Put on the spare'),R(function()P.wheel.lift(c)end))
else
a.bold(16,424,u,440,19)local W=452;if c.msg then W=a.wrap(c.msg,W,444,24,2)end
if not c.msg or not c.last then a.wrap((c.free and b(false,'The oil has dripped. Any nut will do now.'))or(not c.last and(c.st==2 and b(false,'Undo the nuts. The number is how many turns are left. Begin with any.')or b(false,'Now tighten each one once. Begin with any.')))
or b(false,'Next but one: the good ones are ringed.'),W,444,24,3)end
if c.st==2 then a.btn(8,548,464,56,c.free and b(false,'Dripped: take any')or c.oil>0 and b(false,'A drop of oil · once')or b(false,'The oil is gone'),R(function()if c.oil>0 and c.last then c.oil,c.free,c.msg=0,1,nil elseif c.oil>0 then a.err=b(false,'Not needed yet: begin with any.')end end))end
end
end
end,
[6]=function(n,bu)
return function(p,f,h,d)if p==1 then
if f==1 then n.solid(h-5,d-24,10,5);n.path({h-20,d+4,h+20,d+4});n.shape({h-26,d-14,h-18,d-19,h+18,d-19,h+26,d-14,h+26,d+18,h-26,d+18},3)elseif f==2 then n.solid(h-14,d-20,28,6);n.solid(h-2,d-14,5,12);n.ball(h,d+4,10,2);n.box(h-26,d-2,52,12)
elseif f==3 then n.limb(h-8,d-4,3,h-24,d-22,3,2);n.ball(h,d,8,1);n.ball(h,d,20,3)elseif f==4 then for e=-2,2 do n.path({h+e*6,d-10,h+e*6,d+16})end;n.solid(h-18,d-18,36,6);n.shape({h-16,d-12,h+16,d-12,h+13,d+20,h-13,d+20},2)else n.ball(h,d-14,18,4,6);n.box(h-10,d-10,20,12);n.shape({h-20,d+2,h+20,d+2,h+14,d+20,h-14,d+20},3);n.solid(h-24,d-2,8,4)end
else
if f==1 then n.solid(h-18,d-22,8,7);n.solid(h+10,d-22,8,7);n.path({h-18,d,h-8,d});n.path({h+8,d,h+18,d});n.path({h+13,d-5,h+13,d+5});n.box(h-25,d-15,50,34)elseif f==2 then for u=0,2 do n.path({h-26,d+u,h-14,d-12+u,h-2,d+u,h+10,d+12+u,h+26,d-4+u})end;n.ball(h-25,d,4,1);n.ball(h+25,d-4,4,1)
elseif f==3 then for e=0,5 do n.path({h-15,d-12+e*5,h+15,d-9+e*5})end;n.solid(h-5,d-24,10,8);n.box(h-15,d-16,30,36)elseif f==4 then for e=-2,2 do n.solid(h+e*8-2,d-24+bu(e)*3,5,9)end;n.shape({h-22,d-8,h-14,d-16,h+14,d-16,h+22,d-8,h+22,d+4,h-22,d+4},1);n.box(h-10,d+4,20,16)
else for e=-1,1 do local q=h+e*16;n.solid(q-2,d-24,4,8);n.box(q-4,d-16,8,14);n.solid(q-6,d-2,12,7);n.path({q,d+5,q,d+16,q+5,d+18})end end
end
end
end,
[7]=function(P,b,ca,n,x,a,R,aR,ao,at,aD,aX)
return function(c,d)a.text(16,70,b(false,'Minutes left: ')..c.t,400,19)local function ak(p,f)return 46+(f-1)*79,p==1 and 196 or 346 end
n.show('motor',8,116,471,448,function()for p=1,2 do for f=1,5 do local h,v=ak(p,f);at(p,f,h,v)end end
n.ball(438,196,12,1);for f=0,3 do local q=f*aD/2+0.6;n.shape(n.oval(438+aR(q)*20,196+aX(q)*20,11,9,8),2)end
for f=0,2 do local O=250+f*46;for e=0,3 do n.path({412,O+8+e*8,464,O+8+e*8})end;n.box(410,O,56,40)end
n.shape({404,152,471,152,471,402,404,402},2);n.lines(404,402,67,14,3);n.box(404,402,67,14)for p=1,2 do local v=p==1 and 196 or 346;for u=0,p==1 and 5 or 1 do if p==2 or u==0 or u==5 then n.path({20,v+34+u,404,v+34+u})end end
for f=1,5 do local h=ak(p,f);n.path({h,v+22,h,v+34})end end
end)local l=a.oy;a.oy=0
for p=1,2 do
a.bold(14,p==1 and 132 or 282,p==1 and b(false,'Petrol')or b(false,'Spark'),200,17)for f=1,5 do
local h,v=ak(p,f)if c.pr==p and c.pk==f then for e=0,2 do a.box(h-36+e,v-30+e,72-e*2,58-e*2)end end
local o=c.s[ao(p,f)];local as=h+26
a.cut(as-13,v+24,26,26);a.box(as-13,v+24,26,26);a.box(as-12,v+25,24,24)if o==1 then a.g:polyline({as-7,v+37,as-2,v+43,as+8,v+30});a.g:polyline({as-7,v+38,as-2,v+44,as+8,v+31})elseif o==2 then for u=0,1 do a.line(as-7+u,v+30,as+7+u,v+44);a.line(as+7+u,v+30,as-7+u,v+44)end
else a.ink(as-2,v+35,5,5)end
a.text(h-38,v+54,x(ca[p][f]),76,13,true)a.hit(h-38,v-32,76,54,R(function()c.pr,c.pk=p,f end),'part '..p..f)a.hit(as-22,v+22,44,34,R(function()P.motor.look(c,p,f)end),'look '..p..f)end
end
a.oy=l
a.wrap(c.msg or P.motor.sign(c),424,444,25,3)
a.btn(8,512,464,62,c.pr and b(false,'Replace: ')..a.lower(x(ca[c.pr][c.pk]))..b(false,' · 8 min')or b(false,'Tap a part to replace it'),R(function()if c.pr then P.motor.swap(c)end end))a.btn(8,582,464,68,b(false,'Start it · 2 min'),R(function()P.motor.start(c)end))
end
end,
[8]=function(ba,b,a)
return function(c,d,a2)if c.tried then d=a.wrap(b(false,'You did not manage it yourself. The mechanic is left.'),d,444,22,2)+4 end
local aE=560
if not c.tried then a.btn(8,aE,464,56,c.broken=='wheel'and b(false,'Change the wheel yourself')or b(false,'Look for the fault yourself'),function()ba.self(c,a2)end)end
a.btn(8,aE+62,464,56,b(false,'Call a mechanic · 50 min, ')..a.dollars(ba.price(c,a2)),function()ba.hire(c,a2)end)a.btn(8,aE+124,464,56,b(false,'Wait for a kind soul · 2.5 h'),function()ba.wait(c,a2)end)
end
end,
[9]=function(I,ba,b,a,B,D)
return function(T)local g=a.person
if T.cond>=9 then a.err=b(false,'Nothing to mend.');return false end
if ba.day==D()then a.err=b(false,'You have lain under the car today already.');return false end
if g.energy<22 then a.err=b(false,'You need 22 energy.');return false end
if not a.Week.spend(120)then return false end
return I.tx(function()ba.day=D();g.energy=g.energy-12;return ba.begin(T.kind=='car'and B(3)>1 and'motor'or'wheel','fix_home','transit',{v=T.id})end)end
end,
[10]=function(bs,bk,ai,B)
return function(c,bB)c.n=B(#bs);if bk.lastCase==c.n then c.n=c.n%#bs+1 end;bk.lastCase=c.n
c.g=B(100)<=55 and 1 or 0
c.lie,c.s={},{}local cH=bB==1 and 1 or bB==2 and B(2)or 2
while cH>0 do local f=B(4);if not c.lie[f]then c.lie[f]=1;cH=cH-1 end end
for f=1,4 do c.lie[f]=c.lie[f]or 0;c.s[f]=0 end;c.s[5]=0
c.cir=B(5);c.cir=c.cir<=2 and-1 or c.cir<=4 and 1 or 0;c.ct=B(3);c.left=6;c.lv=bB;c.r=B(3)c.eye=B(100)<=20+ai.s(6)*7 and 1 or 0
end
end,
[11]=function(P,b,am)
return function(c,T)if T==9 then am(1,b(false,'The case went back to the detective. The detective hung his hat up again and sighed.'));return end
local E=T>0 and math.abs(T-P.judge.right(c))or 0
if c.g==1 and T==0 then am(0,b(false,'You let the guilty one go. In the evening flowers came from them, and that is the worst part.'))
elseif c.g==0 and T>0 then am(0,b(false,'You convicted an innocent person. A week later the real one was found, but the letter from the family came first.'))elseif T==0 then am(3,b(false,'Not guilty. They looked for their hat a long time, though it was in their hands.'))
else am(E==0 and 3 or E==1 and 2 or 1,E==0 and b(false,'Guilty, and the sentence fits. The room rose in silence, even those who had slept.')or T>P.judge.right(c)and b(false,'Guilty, but you were too hard. The paper will write "an iron hand".')or b(false,'Guilty, but got off lightly. There was a wink for the stenographer.'))end
end
end,
[12]=function(dD,bs,cU,P,dI,b,dP,dT,dV,dX,x,dZ,a,ct,R)
return function(c,d)local e=bs[c.n]ct(e,72,2)a.wrapAt(x(e[5]),122,102,346,22,4)if c.vote then
a.wrap(b(false,'The law usually suggests: ')..a.lower(x(cU[1+e[4]]))..'. '..(c.s[5]>0 and(c.cir<0 and b(false,'The circumstances are mitigating.')or c.cir>0 and b(false,'The circumstances are aggravating.')or b(false,'There are no special circumstances.'))or b(false,'You did not learn the circumstances.')),200,444,24,3)
a.btn(8,280,464,58,b(false,'Not guilty'),R(function()P.judge.rule(c,0)end))a.text(16,348,b(false,'Guilty:'),448,19)for f=1,5 do a.btn(8,372+(f-1)*46,464,42,f==5 and P.judge.top()or x(cU[f]),R(function()P.judge.rule(c,f)end))end
a.btn(8,602,228,50,b(false,'Back to the police'),R(function()P.judge.rule(c,9)end))
a.btn(244,602,228,50,b(false,'Think again'),R(function()c.vote=nil end))return
end
local W=198
for f=1,5 do
local o,w=c.s[f],e[6][f]local ci=dZ[c.n..':'..f]a.card(8,W,464,72,(o==0 or o==1 and f<5)and R(function()P.judge.ask(c,f)end)or nil)
if f==5 then
a.bold(18,W+6,b(false,'A note on circumstances'),330,18)a.wrapAt(o==0 and b(false,'Read it · 1 move')or x((c.cir<0 and dX or c.cir>0 and dI or dV)[c.cir==0 and 1 or c.ct]),18,W+29,444,20,2)else
a.bold(18,W+6,x(w[1]),300,18)
if o==0 then a.wrapAt(ci and b(false,'Examine · 1 move')or b(false,'Hear · 1 move'),18,W+29,444,20,2)elseif o==1 then
a.wrapAt(x(w[(c.g==1)==(c.lie[f]==0)and 2 or 3]),18,W+29,444,20,2)a.text(306,W+7,c.eye==1 and c.lie[f]==1 and not ci and b(false,'looks away · press')or ci and b(false,'check · 1 move')or b(false,'press · 1 move'),156,14,true)
else
a.text(306,W+7,(c.g==1)==(c.lie[f]==0)and b(false,'says: guilty')or b(false,'says: not guilty'),156,14,true)a.wrapAt(ci and x(dT[c.lie[f]==1 and 1 or 2])or x((c.lie[f]==1 and dP or dD)[(c.r+f)%3+1]),18,W+29,444,20,2)
end
end
W=W+76
end
a.bold(16,584,b(false,'Moves: ')..c.left,110,20)a.text(126,586,c.lv==1 and b(false,'one of the four is lying')or c.lv==2 and b(false,'one or two of the four are lying')or b(false,'two of the four are lying'),340,17)
a.btn(8,612,464,52,b(false,'Give the verdict'),R(function()c.vote=1 end))end
end,
[13]=function(cm,b,dQ,ai,dR,x,S,B,am)
return function(c,f)local dr=cm[c.c[c.i]][1]==f
local m=dr and(f==c.like and 3 or 2)or(B(100)<=ai.s(5)*5 and 0 or-1)c.j=S(c.j+m,0,12);c.msg=x((dr and dR or dQ)[f]);c.i=c.i+1;c.two=nil
if c.i>5 then
local w=c.j
am(w>=10 and 3 or w>=7 and 2 or w>=5 and 1 or 0,c.msg..' '..b(false,'Jurors for you: ')..w..'. '..(w>=7 and b(false,'Not guilty! The room roars, the judge looks for the hammer.')or w>=5 and b(false,'Guilty, but deserving mercy.')or b(false,'Guilty. You took a long time gathering your papers.')))
end
end
end,
[14]=function(bs,cm,P,b,dN,n,cY,x,a,ct,R,C)
return function(c,d)local e=bs[c.n]ct(e,72,c.j>=7 and 1 or c.j>=4 and 2 or 3)
a.wrapAt(x(dN[c.like]),122,102,346,21,4)n.show('jury'..c.j,8,210,471,304,function()n.solid(8,297,463,5)for f=1,12 do
local h,v=48+(f-1)%6*76,f<=6 and 263 or 232;if f>6 then h=h+20 end
local c8=f<=c.j
if f<=6 then n.box(h-30,283,60,14)end
n.ball(h,v,13,c8 and 1 or 2)
n.shape({h-20,v+34,h-15,v+17,h+15,v+17,h+20,v+34},c8 and 1 or 2)end
end)a.text(16,302,b(false,'For you: ')..c.j..b(false,' of 12, seven are needed')..b(false,' · point ')..C(5,c.i)..b(false,' of 5'),448,18)local W=328
if c.msg then W=a.wrap(c.msg,W,444,21,2)+6 end
a.bold(16,W,b(false,'The prosecutor:'),300,18)a.wrap(x(cm[c.c[C(5,c.i)]][2]),W+24,444,23,3)for f=1,4 do
local ev=c.two and(c.two[1]==f or c.two[2]==f)local O=470+(f-1)*38
if ev then a.text(20,O+7,x(cY[f])..b(false,': will not help'),440,17)else a.btn(8,O,464,35,x(cY[f]),R(function()P.plead.reply(c,f)end))end
end
if not c.ask then a.btn(8,626,464,38,b(false,'Confer with your client · once'),R(function()P.plead.confer(c)end))end
end
end,
[15]=function(Z,bH,b,j,aP,ap,x,a,t,S,y,K)
return function(g,f,au,eJ)local z=g.traits
if f=='eye'and z.eye then f='blind'end
if f=='deaf'or f=='shell'or f=='lame'then z[f]=z[f]or true
else
if z[f]then return nil end
z[f]=1
for Y,e in ipairs(bH[f][3])do g.stats[e[1]]=y(1,g.stats[e[1]]-e[2])end
end
g.health=y(8,g.health-15);g.mood=S((g.mood or 60)-25,0,100);g.stress=S((g.stress or 0)+25,0,100)
if eJ then g.pension=y(g.pension or 0,K((a.Civic.meanWeeklyWage(t.Cities()[t.S(a.hero)or g.startCid or 1])or 20)*0.35))end
local o=(au and au..' 'or'')..x(a.Story.TRAITS[f][1])..b(false,': this is for life.')aP.add(o,true);a.log(b(false,'Lasting injury'),o)
local M=a.Jobs.current
if M and not Z.f then local aB=j.unfit(g,M.roleId,M.craftId,M.load);if aB then a.Jobs.quit();o=o..' '..b(false,'The job had to go.')end end
if not Z.f then ap.push('maimed',{n=o})end
return o
end
end,
[16]=function(I,bH,b,j,a,C)
return function(f)local g,m=a.person,j.price()
local c9=g.vet and true
if not c9 and g.cash<m then a.err=b(false,'You need ')..a.dollars(m)..'.';return false end
if not a.Week.spend(180)then return false end
return I.tx(function()if not c9 then g.cash=g.cash-m end
g.traits[f]=2;for Y,e in ipairs(bH[f][3])do g.stats[e[1]]=C(10,g.stats[e[1]]+1)end
a.Body.msg=f=='arm'and b(false,'The artificial arm creaks and is the first to shake hands. You will get used to it in a week.')or b(false,'The artificial leg knocks louder than a boot. But you walk by yourself.')
return true
end)end
end,
[17]=function(I,b,j,aP,a,B,C)
return function()local g,m=a.person,j.price()*2
if g.cash<m then a.err=b(false,'You need ')..a.dollars(m)..'.';return false end
if not a.Week.spend(300)then return false end
return I.tx(function()g.cash=g.cash-m
if B(100)<=(a.year>=1970 and 93 or 75)then g.traits.blind,g.cat=nil,nil;g.stats[6]=C(10,g.stats[6]+3);a.Body.msg=b(false,'The bandage came off. The first thing you saw was a pair of glasses and a smile above them.');aP.add(b(false,'Sight came back.'),true)
else a.Body.msg=b(false,'It did not help. The doctor washed his hands for a long time in silence.')end
return true
end)end
end,
[18]=function(az,ar,S,B,aq,y,C)
return function(c)c.aim,c.sh={},{}for f,U in ipairs(c.ne)do
if U[2]==1 then
if U[3]>0 then U[3]=U[3]-1
else
local b1,dw=c.x,c.y
if B(5)<=2 and#c.fr>0 then local k=c.fr[B(#c.fr)];if k[3]==1 then b1,dw=k[1],k[2]end end
if B(2)==1 then for d=2,ar do c.aim[aq(b1,d)]=f end;if c.lv>1 then local o=b1+(B(2)==1 and 1 or-1);if o>=1 and o<=az then for d=2,ar do c.aim[aq(o,d)]=f end end end
else local p=S(dw-B(2)+1,2,ar);for h=y(1,b1-2),C(az,b1+2)do c.aim[aq(h,p)]=f end end
end
end
end
for Y=1,c.lv do if B(3)>1 then local h,d=S(c.x+B(5)-3,1,az),S(c.y+B(4)-3,2,ar-1);c.sh[#c.sh+1]=aq(h,d)end end
end
end,
[19]=function(P,dK,b,az,ar,ai,x,S,B,am,aq,cJ,C,cM,dB)
return function(c)
if c.stars then return end
local s=aq(c.x,c.y)local dj=c.low
for Y,o in ipairs(c.sh)do
if o==s and not c.stars then if B(100)<=(c.m[s]==1 and 55 or dj and 60 or 85)then if dB(c,b(false,'A shell fell close. The earth reared up and sat on you.'))then return end end end
for Y,k in ipairs(c.fr)do if k[3]==1 and aq(k[1],k[2])==o and B(100)<=65 then k[3]=0 end end
if o>az and o<=az*(ar-1)then c.m[o]=1 end
end
if c.aim[s]and c.m[s]~=1 and c.y<ar then
if B(100)<=S((dj and 32 or 78)-(ai.s(3)-5)*4,10,92)then if dB(c,x(dK[C(2,c.hit+1)]))then return end else c.msg=c.msg or b(false,'The bullets passed close by, with great interest.')end
end
for Y,k in ipairs(c.fr)do if k[3]==1 and k[2]>1 then
local q=aq(k[1],k[2])if c.aim[q]and c.m[q]~=1 and k[2]<ar and B(100)<=45 then k[3]=0
else
local ah=k[2]-1
if ah==1 and cM(c,k[1],1)then
elseif not cJ(c,k[1],ah)and not(k[1]==c.x and ah==c.y)and B(10)<=(c.m[q]==1 and 5 or 8)and c.m[aq(k[1],ah)]~=2 then k[2]=ah
elseif c.m[aq(k[1],ah)]==2 and B(2)==1 then c.m[aq(k[1],ah)]=0 end
end
end end
c.low=nil;c.t=c.t-1
if c.y==1 then
local ah=0;for Y,k in ipairs(c.fr)do if k[3]==1 then ah=ah+1 end end
local m=(c.hit==0 and 2 or c.hit==1 and 1 or 0)+(ah>=2 and 1 or 0)+(c.sv>0 and 1 or 0)am(m>=3 and 3 or m>=1 and 2 or 1,b(false,'The trench is taken. There was tea in it, still warm, and a letter in a foreign language. Comrades on their feet: ')..ah..b(false,' of 3.'));return
end
if c.t<=0 then am(1,b(false,'It grew dark. Both sides went back to where they had begun, and both called it a success.'));return end
P.soldier.aim(c)end
end,
[20]=function(b,ai,a,bu,B,aq,cJ,y,cM,bq)
return function(c,h,d)
c.msg=nil
local U=cM(c,h,d)if U then
local e=c.ne[U]if y(bu(h-c.x),bu(d-c.y))<=2 and c.gr>0 then c.gr=c.gr-1
if B(100)<=70+ai.s(3)*3 then e[2]=0;for s,f in pairs(c.aim)do if f==U then c.aim[s]=nil end end;c.msg=b(false,'The grenade fell true. The gun fell silent for good.')else c.msg=b(false,'The grenade went over. One could hear their surprise.')end
elseif B(100)<=42+ai.s(6)*5 then e[3]=1;for s,f in pairs(c.aim)do if f==U then c.aim[s]=nil end end;c.msg=b(false,'The gunner ducked. A move of silence.')else c.msg=b(false,'Missed. The gunner waved.')end
return bq(c)end
local k=cJ(c,h,d)if y(bu(h-c.x),bu(d-c.y))>1 then a.err=b(false,'Only to a neighbouring square.');return end
if k then
if c.fr[k][3]==0 then c.fr[k][3]=1;c.sv=c.sv+1;c.msg=b(false,'Bandaged. He said he owed you a beer.');return bq(c)end
a.err=b(false,'One of yours is there.');return
end
if h==c.x and d==c.y then c.low=1;return bq(c)end
if c.m[aq(h,d)]==2 then c.m[aq(h,d)]=0;c.msg=b(false,'The wire rang and parted.');return bq(c)end
c.x,c.y=h,d;bq(c)
end
end,
[21]=function(aH,a_,P,b,az,ar,a,a1,af,R,am,G,db,aq,K,bq)
return function(c,d)local l=a.oy;a.oy=0
a.box(a1-2,af-2,a_*az+4,aH*ar+4);a.box(a1-3,af-3,a_*az+6,aH*ar+6)for f,W in ipairs({af+aH-7,af+aH*(ar-1)+4})do
local g={};for e=0,14 do g[#g+1]=a1+e*32;g[#g+1]=W+(e%2)*4 end;a.g:polyline(g);for u=1,#g,2 do g[u+1]=g[u+1]+3 end;a.g:polyline(g)
end
for W=1,ar do for h=1,az do
local s=aq(h,W);local A,T=a1+(h-0.5)*a_,af+G((W-0.5)*aH)if c.aim[s]and W<ar then for e=0,5 do a.line(A-30+e*10,T+20,A-20+e*10,T-20)end end
if c.m[s]==1 then local g,p={},{};for e=0,10 do local q=e*0.6283;g[#g+1]=K(A+math.cos(q)*25);g[#g+1]=K(T+3+math.sin(q)*14);p[#p+1]=K(A+math.cos(q)*17);p[#p+1]=K(T+5+math.sin(q)*8)end;a.cut(A-17,T-6,34,18);a.g:polyline(g);a.g:polyline(p)
elseif c.m[s]==2 then for e=-1,1 do a.line(A+e*18-8,T-8,A+e*18+8,T+8);a.line(A+e*18+8,T-8,A+e*18-8,T+8)end;a.line(A-28,T,A+28,T)end
end end
for Y,o in ipairs(c.sh)do local h,W=(o-1)%az+1,G((o-1)/az)+1;local A,T=a1+(h-0.5)*a_,af+G((W-0.5)*aH);for p=17,18 do local g={};for e=0,12 do g[#g+1]=K(A+math.cos(e*0.5236)*p);g[#g+1]=K(T+math.sin(e*0.5236)*p)end;a.g:polyline(g)end;a.ink(A-2,T-21,4,8);a.ink(A-2,T+14,4,8);a.ink(A-22,T-2,8,4);a.ink(A+14,T-2,8,4)end
for Y,U in ipairs(c.ne)do local A,T=a1+(U[1]-0.5)*a_,af+aH/2
if U[2]==1 then a.ink(A-20,T-8,40,14);a.cut(A-12,T-3,24,4);a.ink(A-3,T+4,6,12);if U[3]>0 then a.cut(A-18,T-6,36,3)end else a.line(A-18,T-8,A+18,T+8);a.line(A+18,T-8,A-18,T+8)end
end
for Y,k in ipairs(c.fr)do db(a1+(k[1]-0.5)*a_,af+G((k[2]-0.5)*aH),false,k[3]==0)end
db(a1+(c.x-0.5)*a_,af+G((c.y-0.5)*aH),true)for W=1,ar do for h=1,az do a.hit(a1+(h-1)*a_,af+(W-1)*aH,a_,aH,R(function()P.soldier.tap(c,h,W)end),h..':'..W)end end
a.oy=l
a.bold(16,446,b(false,'Wounds: ')..c.hit..b(false,' of 3'),170,18);a.text(186,447,b(false,'until dusk ')..c.t..b(false,' · grenades ')..c.gr,240,17)
a.wrap(c.msg or b(false,'You wear the black helmet. Hatching: fire is coming here now. A circle: a shell will fall here.'),474,410,23,3)a.btn(8,552,228,56,b(false,'Lie down'),R(function()c.msg=nil;c.low=1;bq(c)end))
a.btn(244,552,228,56,b(false,'Crawl back'),R(function()am(0,b(false,'You went back to your own trench. Nobody said anything, and one could hear it.'))end))end
end,
[22]=function(P,b,co,ai,B,am,y,C,K)
return function(c)local aL={}local function bV(f)return b(false,'Sector ')..f..': 'end
local dh=K((ai.s(4)-5)/3)for f,o in ipairs(c.s)do
local cf=co[o.t][2]if o.atk then
local q,E=o.u+B(3)-1+(o.fire and 1 or 0)+y(0,dh),o.e+(o.hit and 0 or cf)+B(3)-1
if o.e==0 or q>E then o.p=o.p+1;o.e=y(0,o.e-1);if o.e>0 and B(3)==1 then o.u=o.u-1;c.lost=c.lost+1 end;o.dig=nil;aL[#aL+1]=bV(f)..b(false,'moved forward.')
else local m=E-q>=3 and 2 or 1;m=C(m,o.u);o.u=o.u-m;c.lost=c.lost+m;if q==E then o.e=y(0,o.e-1)end;aL[#aL+1]=bV(f)..b(false,'the attack failed.')end
elseif o.hit then
local q,E=o.e+B(3)-1,o.u>0 and o.u+cf+(o.dig and 1 or 0)+B(3)-1+y(0,dh)or 0
if o.u==0 then o.p=o.p-2;aL[#aL+1]=bV(f)..b(false,'the enemy walked through an empty place.')elseif q>E then o.p=o.p-1;o.u=o.u-1;c.lost=c.lost+1;o.dig=nil;aL[#aL+1]=bV(f)..b(false,'fell back.')else o.e=y(0,o.e-1);aL[#aL+1]=bV(f)..b(false,'the blow was beaten off.')end
end
o.atk,o.fire=nil,nil
end
if c.er>0 and B(3)>1 then c.er=c.er-1;local bA=1;for f,o in ipairs(c.s)do if o.e<c.s[bA].e then bA=f end end;c.s[bA].e=c.s[bA].e+1;if c.s[bA].see then c.s[bA].see=nil end end
local ag,dz,di=0,nil,nil
for Y,o in ipairs(c.s)do ag=ag+o.p;if o.p>=3 then dz=1 elseif o.p<=-3 then di=1 end end
local aG=b(false,' Battalions that did not return: ')..c.lost..'.'c.log=aL;c.d=c.d+1;c.o=3;c.sum=ag
if di then am(0,b(false,'The front is broken. The staff left on carts, and the map was forgotten on the table.')..aG)
elseif dz then am(c.lost<=3 and 3 or 2,b(false,'A breakthrough! The enemy retreats leaving its kitchens. They are still hot.')..aG)elseif c.d>6 then am(ag>=3 and 3 or ag>=1 and 2 or ag>=-1 and 1 or 0,(ag>=1 and b(false,'The line moved forward. On the map it is the width of a pencil.')or ag>=-1 and b(false,'Everything stayed almost where it was. Except the people.')or b(false,'The line went back. A dry telegram came for you.'))..aG)
else P.command.plan(c)end
end
end,
[23]=function(n)
return function(z,h,d)if z==2 then for f=0,4 do local q,O=h+({-28,-10,8,26,-1})[f+1],d+({0,-5,2,-3,9})[f+1];n.shape({q-8,O+8,q,O-10,q+8,O+8},3)end
elseif z==3 then for f=0,2 do n.path({h-34+f*8,d+10-f*8,h-14+f*4,d-2-f*6,h+14-f*4,d-2-f*6,h+34-f*8,d+10-f*8})end
elseif z==4 then for u=-1,1,2 do n.path({h-45,d+u*5,h-22,d-5+u*5,h,d+3+u*5,h+22,d-5+u*5,h+45,d+u*5})end
elseif z==5 then n.house(h-18,d+10,18,14);n.house(h+14,d+10,22,16)end
end
end,
[24]=function(P,b,co,cW,bb,n,cb,av,x,a,R,S,G,c7,de)
return function(c,d)local ao='';for Y,o in ipairs(c.s)do ao=ao..o.t..':'..o.p..','end
a.text(16,70,b(false,'Day ')..c.d..b(false,' of 6 · orders ')..c.o..b(false,' · reserve ')..c.r..b(false,' · salvoes ')..c.gun,420,17)
n.show('staff'..ao,8,112,471,392,function()local g,e={},{}for f,o in ipairs(c.s)do local h,v=bb+(f-1)*av,cW-o.p*cb;g[#g+1]=h;g[#g+1]=v;g[#g+1]=h+av;g[#g+1]=v
for u=0,7 do n.path({h+4+u*11,v-2,h+10+u*11,v-10})end
de(o.t,h+av/2,v-34);de(o.t,h+av/2,v+72)
end
for u=0,2 do local v={};for s=1,#g,2 do v[s],v[s+1]=g[s],g[s+1]+u end;n.path(v)end
for f=1,4 do for u=0,13 do n.path({bb+f*av,116+u*20,bb+f*av,124+u*20})end end
n.box(bb-3,113,av*5+6,278);n.box(bb-1,115,av*5+2,274)end)local l=a.oy;a.oy=0
for f,o in ipairs(c.s)do
local h,v=bb+(f-1)*av+av/2,cW-o.p*cb
c7(h,S(v-66,130,360),(o.see)and tostring(o.e)or'?',false)c7(h,S(v+34,130,374),tostring(o.u),true)if o.dig then for u=0,4 do a.box(h-34+u*14,v+8,13,7)end end
if o.atk then for u=-2,2 do a.line(h+32+u,v+30,h+32+u,v-14)end;for u=0,9 do a.line(h+32-u,v-14+u,h+32+u,v-14+u)end end
if o.hit and o.see then for u=-1,1 do a.line(h-32+u,v-46,h-32+u,v+4)end;for u=0,9 do a.line(h-32-u,v+4-u,h-32+u,v+4-u)end end
if c.sel==f then for u=1,3 do a.box(bb+(f-1)*av+u,115+u,av-u*2,274-u*2)end end
a.hit(bb+(f-1)*av,114,av,276,R(function()c.sel=f end),'sector '..f)
end
a.oy=l
local o=c.s[c.sel];local z=co[o.t]local W=372
a.bold(16,W,b(false,'Sector ')..c.sel..': '..x(z[1])..(z[2]>0 and b(false,', defence +')..z[2]or''),250,18)a.text(266,W+1,o.see and(o.hit and b(false,'the enemy will strike!')or b(false,'the enemy is still'))or b(false,'the enemy is unknown'),200,16)
if#c.log>0 then a.wrap(table.concat(c.log,' '),W+26,444,20,3)else a.wrap(b(false,'Your flags are black, at the bottom. Choose a sector and give an order.'),W+26,444,20,3)end
local dC={{'add',b(false,'Reinforce')},{'back',b(false,'To reserve')},{'see',b(false,'Scout')},{'gun',b(false,'Artillery')},{'dig',b(false,'Dig in')},{'atk',b(false,'Attack')}}
for f,O in ipairs(dC)do a.btn(8+(f-1)%3*156,466+G((f-1)/3)*52,152,46,O[2],R(function()P.command.order(c,O[1])end))end
a.btn(8,574,464,60,b(false,'Night: carry out the orders'),R(function()P.command.night(c)end))end
end,
[25]=function(Z,b,j,a,t,B)
return function(g)if(a.Politics and a.Politics.mayorCid or 0)>0 then a.err=b(false,'A mayor is not called up.');return false end
local aW=Z.inArmy()local aB=not aW and j.unfit(g,116,24,3)or(j.has(g,'blind')or g.traits.lame)and b(false,'not taken into the ranks')
if aB then return b(false,'The medical board looked and sighed: ')..aB..b(false,'. You were sent home.')end
if Z.f then return''end
local bR,ex=nil,g.cash
if not aW and a.Jobs.current then bR=a.Jobs.current;a.Jobs.quit();bR.shiftsDone,bR.owed=0,0;g.cash=ex end
Z.f={r=aW or g.mil or(g.edu or 1)>=4 and 118 or 116,n=1,sum=0,got={},job=bR,debt=g.rentDebt,cid=t.S(a.hero),q=B(3),was=aW}a.screen='front'return b(false,'You were given boots, a spoon and a number. The boots are small.')
end
end,
[26]=function(Z,a,y)
return function(g,al)local k=Z.f
local be=a.noEvents;a.noEvents=true
local aC,M,bM=a.Week.newLedger(g),a.Jobs.current,g.cash
if k.was then a.Jobs.current=nil end
for Y=1,al do
g.satiety=y(g.satiety,60);g.energy=y(g.energy,60);g.illness=0;g.health=y(g.health,45)
aC.stopReason=nil;g.cash,g.rentDebt=y(g.cash,bM),k.debt
if a.Week.passNight(aC,'dorm')=='dead'then break end
end
if k.was then a.Jobs.current=M end
a.noEvents=be
end
end,
[27]=function(Z,I,bk,ay,a,S,et)
return function()local k,g=Z.f,a.person
if not k or k.over then return false end
if Z.fighting()then a.screen='hands';return true end
return I.tx(function()et(g,19)if not g.alive then Z.f=nil;a.screen='bio_end';return true end
g.energy,g.satiety=90,80
if bk.cur and not bk.cur.stars then bk.cur=nil end
local bX=ay.craftLevel(g,24)return bk.gig(k.r>=119 and'command'or'soldier',{id='front',lv=S(k.n-(bX>=45 and 1 or 0),1,3),back='front',hard=1})end)end
end,
[28]=function(Z,ay,b,j,bJ,x,a,S,B,c1,y)
return function(c,a7)
local k,g=Z.f,a.person
if not k then return''end
local ad={}k.sum=k.sum+a7;k.n=k.n+1;k.q=B(3)g.stress=S((g.stress or 0)+8,0,100);ay.gainCraft(g,24,5+a7*2)if c.k=='soldier'then
g.health=y(12,g.health-c.hit*14)if c.hit>=3 and B(100)<=(a.year<1943 and 14 or 9)then c1(g,b(false,'Did not come back from the battlefield.'));return b(false,'The doctors did what they could.')end
local aB=c.hit>=3 and 55 or c.hit==2 and 14 or c.hit==1 and 3 or 0
if B(100)<=aB then
local f=({'arm','leg','eye','lame','shell','deaf','arm','leg','eye','blind'})[B(10)]local o=j.give(g,f,b(false,'Wounded at the front.'),true);if o then ad[#ad+1]=o;k.home=1 end
elseif c.hit>=3 then ad[#ad+1]=b(false,'A month in hospital, and you are whole again.');a.Body.hurt(g,B(2)==1 and'cut'or'ribs','')end
if c.sv and c.sv>0 and a7>0 then k.med=y(k.med or 0,2)end
if c.hit>=3 and not k.home and B(2)==1 then k.home=1 end
elseif a7==0 and B(100)<=5 then c1(g,b(false,'A shell hit the headquarters.'));return b(false,'A shell hit the headquarters.')end
if a7==3 then k.med=y(k.med or 0,k.r>=119 and 3 or 1)end
if a7>=2 and k.r~=118 and k.r~=120 and B(100)<=(a7==3 and 75 or 35)then k.r=k.r+1;ad[#ad+1]=b(false,'You are promoted: ')..x(bJ[k.r])..'.'elseif a7==3 and k.r==118 and(g.edu or 1)>=3 and B(3)==1 then k.r=119;ad[#ad+1]=b(false,'You were given a regiment: you are a colonel.')end
if k.n>3 or k.home then k.over=1 end
local be=Z.war();if be then be.tilt=S((be.tilt or 0)+(a7-1.5)*(k.r>=119 and 6 or 1.5),-25,25)end
return table.concat(ad,' ')end
end,
[29]=function(Z,I,ay,bH,b,j,cp,aP,bJ,ap,x,a,t,y)
return function()local k,g=Z.f,a.person;if not k then return false end
return I.tx(function()g.mil=y(g.mil or 0,k.r);g.cash=g.cash+30+(k.r-115)*15;g.rentDebt=k.debt
g.vet={y=a.year,w=g.vet and not Z.war()and g.vet.w or 1,m=k.med and 1 or g.vet and g.vet.m or 0,live=Z.war()and 1 or nil}if k.med then ay.gainCraft(g,24,4);if k.cid then a.Politics.addFame(k.cid,k.med*5)end end
local o=b(false,'The front is behind you. Rank: ')..x(bJ[k.r])..(k.med and b(false,', award: ')..x(cp[k.med])or'')..'.'
aP.add(o,true);a.log(b(false,'The army'),o)if k.job and t.S(a.hero)==k.job.cid and not a.Jobs.current and not j.unfit(g,k.job.roleId,k.job.craftId,k.job.load)then a.Jobs.current=k.job;g.job,g.jobTitle=k.job.roleId,k.job.posTitle..' · '..(k.job.employer or'');a.err=b(false,'Your post was kept for you.')
elseif k.was and a.Jobs.current then
if j.unfit(g,k.was,24,a.Jobs.current.load)then a.Jobs.quit();a.err=b(false,'You were seen off from the service with honours and a pension.')elseif k.r>k.was then Z.promote(k.r)end
end
local be=Z.war();if be then be.served=1 end
Z.f=nil;a.screen=t.S(a.hero)and'place'or'map'local aB;for Y,f in ipairs({'blind','leg','arm','eye'})do if not aB and j.has(g,f)and not g.seen1 then aB=f end end
if aB and g.pension then g.seen1=1;ap.push('maimed',{n=x(bH[aB][1])..'.'})end
return true
end)end
end,
[30]=function(Z,I,dG,b,ai,aP,a,t)
return function()local k,g=Z.f,a.person;if not k or k.over then return false end
return I.tx(function()local i=k.cid or g.startCid or 1
if k.was and a.Jobs.current then a.Jobs.quit()end
Z.f=nil;a.screen=t.S(a.hero)and'place'or'map'
aP.add(b(false,'Left the front without leave.'),true);g.mil=nil
if ai.hit((ai.sneak(48)))then a.err=b(false,'Three nights through woods and other people\'s barns. They did not find you, but better keep off the square.');a.Politics.addFame(i,-10)
else a.err=b(false,'A patrol met you at the second barn.');dG.openCase(i,b(false,'Desertion'),60,40,2)end
return true
end)end
end,
[31]=function(Z,ay,b,cp,ca,n,bJ,x,a,t,C)
return function()local k,g=Z.f,a.person
if not k then a.screen=t.S(a.hero)and'place'or'map';return end
a.header(b(false,'The front'),b(false,'rank: ')..x(bJ[k.r])..b(false,' · battles behind ')..k.n-1 ..b(false,' of 3'))n.show('front'..C(3,k.n),8,88,471,330,function()n.man(150,300,92,{coat=1,hat='cap',arms={14,44,-14,44}});n.man(208,300,88,{coat=4,hat='cap',face=-1,arms={20,56,-16,40}})
for p=0,2 do for f=0,6 do n.shape(n.oval(276+f*30+p%2*14,292-p*17,17,9,12),p==1 and 3 or 2)end end
for f=0,3 do local h=262+f*64;n.path({h,246,h+20,206});n.path({h+20,246,h,206});n.path({h-8,232,h+60,222});n.path({h-8,218,h+60,234})end
n.solid(62,224,8,76);n.box(40,252,52,48);n.shape({20,252,66,218,112,252},3)
for f=0,2 do local h=330+f*46;for e=0,3 do n.ball(h+e*5,170-e*15-f*6,7+e*3,e%2==0 and 2 or 4,6+e*2)end end
n.path({8,196,90,182,180,190,280,178,380,188,471,180})n.path({120,120,128,112,136,118,144,112,152,120});n.path({176,138,182,132,188,137,194,132,200,138})
for u=0,2 do n.path({8,301+u,471,301+u})end;n.lines(8,304,463,22,5)end)local d=322
if k.over then
d=a.wrap(k.home and b(false,'The war is over for you: a stretcher, a train, white sheets.')or b(false,'Your term is over. A band plays at the station, and nobody knows how fast.'),d,444,26,4)+8
if k.med then d=a.wrap(b(false,'Going home with you: ')..x(cp[k.med])..'.',d,444,26,2)+6 end
a.btn(8,600,464,70,b(false,'Home'),Z.home)return
end
d=a.wrap(x(ca[k.n][k.q]),d,444,26,4)+8
a.wrap(k.r>=119 and b(false,'A battle lies ahead. You command the troops.')or b(false,'The attack is in three weeks. Your part is to reach that trench.'),d,444,24,2)
a.text(16,520,b(false,'Health ')..g.health..b(false,' · drill ')..ay.craftLevel(g,24),448,18)a.btn(8,552,464,70,Z.fighting()and b(false,'Back to the battle')or b(false,'Into battle'),Z.battle)if Z.fighting()then return end
a.btn(8,632,464,54,b(false,'Slip away through the wood at night'),function()a.confirm(b(false,'Desert?'),b(false,'If you are caught there will be a trial. If not, you will remember it yourself.'),Z.desert,b(false,'Leave'))end)
end
end,
[32]=function(I,ay,b,a,S)
return function(cG,cL,bM,by,c5)
return{cG,function()local g=a.person
if g.cash<bM then a.err=b(false,'You need ')..a.dollars(bM)..'.';return end
if not a.Week.spend(cL)then return end
I.tx(function()g.cash=g.cash-bM
g.stress=S((g.stress or 0)-(by.n or 0),0,100);g.satiety=S(g.satiety+(by.s or 0),0,100)
g.energy=S(g.energy+(by.e or 0),0,100);g.mood=S((g.mood or 60)+(by.m or 0),0,100)if by.h then ay.heal(g,by.h)end
if c5 then c5(g)end
a.err=a.err or b(false,'That helped.')end)end}end
end,
[33]=function(I,L,b,a,t,R,S,bn,y,D,cQ)
return function(f)local g,i=a.person,t.S(a.hero)local z=i and t.Cities()[i];if z and z.ghost then i,z=nil,nil end
local ad={}local function N(h)if h and#ad<7 then ad[#ad+1]=h end end
local dt=a.Week.tempo=='hard'and{b(false,'Slow down at work'),function()I.tx(function()a.Week.tempo='normal';a.weekTempo='normal'end);a.err=b(false,'You now work at a normal pace.')end}local bR=a.Jobs.current
if f==4 then
N(dt)if z then
N(R(b(false,'Park · 1 h · nerves -10'),60,0,{n=10,m=6,s=-2}))N(R(b(false,'Bar · 1 h 30 min, $4 · nerves -18'),90,4,{n=18,m=10,s=12}))N(R(b(false,'Bath house · 2 h, $3 · nerves -15, energy +5'),120,3,{n=15,m=8,e=5,s=-6}))
if z.class>=2 then N(R(b(false,'Restaurant · 1 h 30 min, $9 · nerves -14'),90,9,{n=14,m=14,s=65}))end
N(bn(b(false,'Talk to people · nerves -3'),'place',3))else N(R(b(false,'Sit by the fire · 1 h · nerves -7'),60,0,{n=7,m=4}))end
N(cQ(b(false,'A day of rest · nerves -12')))elseif f==3 then
if(g.rations or 0)>0 then N({b(false,'Eat a ration · you have ')..g.rations,function()a.UI.eatRation()end})end
if z then
N(R(b(false,'Canteen · 45 min, $2 · food +42'),45,2,{s=42,m=5}))
if z.class>=2 then N(R(b(false,'Restaurant · 1 h 30 min, $9 · food +65'),90,9,{s=65,m=14,n=14}))end
N(R(b(false,'Invite yourself to dinner · 2 h · food +25'),120,0,{s=25,n=-3},function()if L.guest and D()-L.guest<6 then a.person.satiety=y(0,a.person.satiety-25);a.err=b(false,'You were fed this week already. They gave you a rusk and looked at the clock.')else a.err=b(false,'They fed you. And told you of all their ailments.')end;L.guest=D()end))
N(bn(b(false,'Buy food for the road'),'shop'))end
N(bn(b(false,'Eat more every day: the food plan'),'week_plan'))elseif f==2 then
N(dt)if g.napDay~=D()then N({b(false,'Lie down · 2 h · energy +')..(I.cfg.napEnergy or 12),function()if not a.Week.spend(120)then return end;I.tx(function()g.napDay=D();g.energy=S(g.energy+(I.cfg.napEnergy or 12),0,100)end);a.err=b(false,'Two hours passed like two minutes.')end})end
if z and L.cup~=D()then N(R(b(false,'Strong coffee · 15 min, $1 · energy +8, nerves +4'),15,1,{e=8,n=-4},function()L.cup=D()end))end
N({b(false,'Go to bed right now'),function()a.Week.advanceTurn(1)end})
N(cQ(b(false,'A day of rest, no shift')))if i and g.housing~='own'then N(bn(b(false,'Better housing: deeper sleep'),'housing'))end
else
if(g.meds or 0)>0 and(g.illness or 0)>0 then N({b(false,'Take medicine · you have ')..g.meds,function()a.UI.takeMeds()end})end
N(bn(b(false,'What hurts and how to treat it'),'body'))if z then N(bn(b(false,'See a doctor'),'clinic'))end
if z and L.walk~=D()then N(R(b(false,'A walk in the air · 1 h · health +2'),60,0,{h=2,n=4},function()L.walk=D()end))end
N(cQ(b(false,'A day in bed')))N(bn(b(false,'Eat better: the food plan'),'week_plan'))end
return ad
end
end,
[34]=function(b,a)
return function(g,f)local Y,eE,da=a.Week.shelterInfo(g)if f==4 then
local m=(g.housing=='own'or g.housing=='relatives')and 8 or g.housing=='rent'and 5 or 2
return b(false,'The higher, the worse. Above 70 crafts grow half as fast and illness comes easier. A night takes off ')..m..b(false,'; a hard pace, debts, quarrels and danger add to it.')..(g.traits and g.traits.shell and b(false,' Shell shock adds 2 a day.')or'')
elseif f==3 then return b(false,'Food is used up every day. Below 35 you sleep badly and lose health. Zero is hunger.')elseif f==2 then return b(false,'Energy comes back with sleep. You sleep like this now: ')..a.lower(tostring(eE))..(type(da)=='number'and', +'..da or'')..b(false,'. A shift takes 32 to 56.')end
return b(false,'Health is spent by illness, hunger, injuries and nights outdoors. It grows slowly: sleep, food, a doctor.')end
end,
[35]=function(b,bI,x,a,S,G,ez,dx,au)
return function()local g=a.person
local f=S(a.filter or 4,1,4)a.header(b(false,'How to put yourself right'),x(bI[f])..': '..dx(g,f)..b(false,' of 100'))a.tabs({x(bI[1]),x(bI[2]),x(bI[3]),x(bI[4])})a.box(8,206,464,18);a.ink(10,208,G(460*S(dx(g,f),0,100)/100),14)
local d=a.wrap(au(g,f),232,444,22,4)+8
a.bold(16,d,b(false,'What helps now:'),448,19);d=d+27
for Y,p in ipairs(ez(f))do if d+48<=700 then a.btn(8,d,464,48,p[1],p[2]);d=d+53 end end
a.bottom(a.go('hero'))end
end,
[36]=function(b,r,a,S,G,y,C)
return function(d,bT)r.sum=S(r.sum,0,y(0,bT))a.box(8,d,464,56);a.bold(16,d+12,a.dollars(r.sum),448,30,true)local function ao(c,p,w,cG,bm)a.btn(8+c*93,d+62+p*54,w,50,cG,bm)end
local function N(e)return function()r.sum=C(bT,r.sum*(e=='00'and 100 or 10)+(tonumber(e)or 0))end end
for p=0,2 do for c=0,2 do local e=tostring(p*3+c+1);ao(c,p,89,e,N(e))end end
ao(0,3,89,'0',N('0'));ao(1,3,89,'00',N('00'));ao(2,3,89,b(false,'Erase'),function()r.sum=G(r.sum/10)end)
ao(3,0,182,b(false,'Everything'),function()r.sum=bT end)ao(3,1,182,b(false,'Half'),function()r.sum=G(bT/2)end)ao(3,2,182,b(false,'One tenth'),function()r.sum=G(bT/10)end)ao(3,3,182,b(false,'Clear'),function()r.sum=0 end)
return d+62+4*54+4
end
end,
[37]=function(I,b,_,r,aa,a,G,y,C)
return function(i,m)local g=a.person
local Y,ax=aa.ensureCityGov(i)m=G(m)if aa.mayorCid~=i or m<1 then return false,b(false,'Name the sum.')end
if m>ax then return false,b(false,'The treasury does not hold that much.')end
return I.tx(function()local at=m/y(1,ax)aa.treasury[i]=ax-m;g.cash=g.cash+m
_.took=_.took+m;_.susp=C(100,_.susp+r.noise(ax,m))
g.stress=C(100,(g.stress or 0)+4+G(at*14))if at>=0.3 then aa.changeApproval(i,-G(at*20))end
a.err=at>=0.8 and b(false,'A paper clip is left in the safe. The accountant looks at it in silence. The audit is days away.')
or at>=0.3 and b(false,'The suitcase barely shut. Teachers will be paid late and will ask why.')or at>=0.05 and b(false,'Entered as "fountain repairs". The town has no fountain.')
or b(false,'Nobody noticed. It seems.')a.log(b(false,'Treasury'),b(false,'Taken for yourself: ')..a.dollars(m)..'.')return true
end)end
end,
[38]=function(t)
return function(i)local cB,h,d=t.Cities()[i].country,t.xy(t.cityHex(i))local bw={}for f,z in ipairs(t.Cities())do
if z.country~=cB and not z.ghost then
local q,O=t.xy(t.cityHex(f));local E=(q-h)^2+(O-d)^2
local e=bw[z.country]if not e or E<e[2]then bw[z.country]={f,E}end
end
end
local ad={}for Y,e in pairs(bw)do ad[#ad+1]=e end
table.sort(ad,function(q,O)return q[2]<O[2]or q[2]==O[2]and q[1]<O[1]end)for f=1,#ad do ad[f]=ad[f][1]end
while#ad>3 do ad[#ad]=nil end
return ad
end
end,
[39]=function(I,b,ab,_,r,aa,F,a,t,B,G,C,bU,D)
return function(i,f,br)local g=a.person
if aa.mayorCid~=i or t.S(a.hero)~=i then return false,b(false,'You must flee from your own town.')end
if not t.Cities()[br or 0]then return false,b(false,'There is nowhere to flee: there are no other countries.')end
local bx,eu,aO=r.fare(f,i),r.chance(f),_.took
if g.cash<bx then return false,b(false,'You need ')..a.dollars(bx)..'.'end
if not a.Week.spend(240)then return false,a.err end
return I.tx(function()g.cash=g.cash-bx;g.stress=C(100,(g.stress or 0)+15)local bc=aO>0 and b(false,'Embezzlement')or b(false,'Desertion of office')local bl,al=120+G(C(aO,4000000)/4),aO>0 and r.term(i,aO)or 14
local cB=t.Cities()[i].country
if a.Odds.hit(eu)then
r.owe(i,aO)bU(br)local H=ab.openCase(i,bc,bl,al,7);if a.Code.grand(i,aO)then H.grand=1 end
_.fall(b(false,'The mayor left and did not return. Keys and half a cup of tea remain on the desk.'))
aa.addFame(i,-60)if aO>0 then F.hunt={cB,aO,D()+25+B(40)}end
if a.Past then a.Past.add(b(false,'Fled abroad with the treasury: ')..t.title(t.Cities()[br])..', '..a.dollars(aO)..'.',true)end
a.err=b(false,'The border is behind you. ')..t.title(t.Cities()[br])..b(false,': a new town, an old suitcase. You cannot go home now: a court is waiting.')
a.log(b(false,'Flight'),a.err)a.screen='place'else
r.owe(i,aO);r.seize()local H=ab.openCase(i,bc,bl,al,3);if a.Code.grand(i,aO)then H.grand=1 end
_.fall(b(false,'The mayor was taken off at the border together with the suitcase.'))
aa.addFame(i,-40)a.err=f==1 and b(false,'The guard looked at the passport, at you, and asked where the moustache was. The money is taken, the trial is in three days.')
or f==2 and b(false,'The boat ran aground under a searchlight. The money is taken, the trial is in three days.')or b(false,'The band played while the suitcase was opened. The money is taken, the trial is in three days.')
a.log(b(false,'Flight'),a.err)a.screen='place'end
return true
end)end
end,
[40]=function(b,r,aa,F,x,a,t,y,C,K,dy)
return function(i,m)local aZ=r.given(i)local ah=y(m>=20 and 1 or 0,K(dy(i,aZ+m))-K(dy(i,aZ)))
if aZ>0 and m<20 then ah=0 end
local ey=r.rank(i,aZ)F.g[i]=aZ+m
aa.addFame(i,ah)if aa.mayorCid==i then aa.changeApproval(i,C(15,K(ah/2)))end
local p=r.rank(i)if p and p~=ey then
a.log(b(false,'Gratitude'),t.title(t.Cities()[i])..': '..x(p[2])..'.')
if a.Past then a.Past.add(b(false,'Patron of ')..t.title(t.Cities()[i])..': '..x(p[2])..'.')end
return ah,p
end
return ah
end
end,
[41]=function(I,a0,b,_,r,aa,x,V,a,t,G,y,C,K)
return function(i,aF,m)local g=a.person
m=G(m)if m<1 then return false,b(false,'Name the sum.')end
if m>g.cash then return false,b(false,'Not enough money.')end
local Y,ax=aa.ensureCityGov(i)return I.tx(function()g.cash=g.cash-m
local o
if aF=='town'then
aa.treasury[i]=ax+m
if aa.mayorCid==i and _.took>0 then
local O=C(m,_.took);_.susp=y(0,_.susp-K(40*O/_.took));_.took=_.took-O
o=b(false,'The money is back in the safe. The accountant breathed out and went for tea.')else o=b(false,'The treasury received ')..a.dollars(m)..'.'end
elseif aF=='poor'then
if a.Power then a.Power.honor=a.Power.honor+C(5,1+G(m/200))end
g.mood=C(100,(g.mood or 60)+C(15,3+G(m/100)));g.stress=y(0,(g.stress or 0)-C(12,2+G(m/100)))local eq=G(m/y(0.2,aa.flow(i).wage/60))o=b(false,'Enough for meals: ')..a.num(eq)..b(false,'. The queue is polite, the soup is thick.')
else
local w=r.weeks(i,aF,m)if w>=1 then
local q=aa.acts[i]or{};aa.acts[i]=q
local l=q[aF]q[aF]={y(l and l[1]or 0,w>=26 and 2 or 1),C(104,(l and l[1]>0 and l[2]or 0)+w)}a0.refresh();V.touch()o=b(false,'It will last, weeks: ')..q[aF][2]..'.'
else o=({care=b(false,'They bought bandages and a thermometer. Your name is on the thermometer.'),edu=b(false,'They bought a globe. They are looking for where you come from.'),clean=b(false,'They planted a lime tree. The first dog has approved it.')})[aF]end
end
local ah,p=r.note(i,m)a.err=o..(ah>0 and b(false,' Fame +')..ah..'.'or'')..(p and b(false,' You now have: ')..x(p[2])..'.'or'')a.log(b(false,'Patron'),t.title(t.Cities()[i])..': '..a.dollars(m)..'. '..o)r.sum=0
return true
end)end
end,
[42]=function(b,_,r,aa,x,V,a,t,y,bC,bD)
return function(i,z)
local k=aa.flow(i)local dv,ax=aa.ensureCityGov(i)local dq,eF,dm=aa.cityBudgetNumbers(i)local aW=V.revenue(i)local aK=dq-y(0,aW)local a3=k.people+k.firms+k.land
a.header(b(false,'The town\'s money'),t.title(z)..b(false,' · treasury ')..r.short(ax))
local d=78
a.bold(16,d,b(false,'Comes in a week ')..r.short(dq),448,21);d=d+32
bD(d,b(false,'From wages, ')..bC(dv*0.6),r.short(aK*k.people/a3),a.num(k.work)..b(false,' people earn on average ')..a.dollars(k.wage));d=d+50
bD(d,b(false,'From firms, ')..bC(dv*0.25),r.short(aK*k.firms/a3),b(false,'firms ')..a.num(z.firms or 0)..b(false,', they sell for ')..r.short(k.sales));d=d+50
bD(d,b(false,'From land and houses'),r.short(aK*k.land/a3));d=d+28
if aW>0 then bD(d,b(false,'Town buildings'),r.short(aW));d=d+28 end
a.line(16,d+2,464,d+2);d=d+12
a.bold(16,d,b(false,'Goes out a week ')..r.short(eF),448,21);d=d+32
for Y,bg in ipairs(_.LINES)do
a.card(8,d-4,464,38,function()r.mode,r.arg,r.up='line',bg[1],'flow'end)
a.text(18,d+4,x(bg[2]),270,18);a.bold(300,d+4,r.short(_.cost(i,bg)),130,19,true);a.bold(448,d+2,'›',20,22)d=d+42
end
if aW<0 then bD(d,b(false,'Town buildings'),r.short(-aW));d=d+28 end
if _.debt>0 and aa.mayorCid==i then bD(d,b(false,'The loan'),r.short(_.debtWk or 0));d=d+28 end
a.bold(16,d+4,b(false,'Result of the week ')..(dm>=0 and'+'or'')..r.short(dm),448,20)end
end,
[43]=function(b,_,r,aa,dY,x,a,t,cI)
return function(i,z)local bg=cI(r.arg)or _.LINES[1]local ao=bg[1]a.header(x(bg[2]),t.title(z)..b(false,' · money ').._.level(i,ao)..'%')
a.bold(16,80,b(false,'A week ')..a.dollars(_.cost(i,bg)),448,24)local d=124
if _.cost(i,bg)==0 then d=a.wrap(b(false,'The town pays nothing for this now: there are no such places or the money is stopped.'),d,444,24)
else for f,u in ipairs(dY[ao])do
local m,aM,ag=r.staff(i,ao,f)a.card(8,d,464,74)a.bold(18,d+9,x(u[1]),300,20);a.bold(322,d+9,r.short(ag),140,20,true)a.text(18,d+42,m and(a.num(m)..b(false,' people · ')..a.dollars(aM)..b(false,' a week each'))or b(false,'things, not people'),440,18)
d=d+82
end end
a.wrap(b(false,'The average wage in town is ')..a.dollars(aa.flow(i).wage)..b(false,' a week. Cut the money and there will be fewer people.'),d+8,444,24)end
end,
[44]=function(b,_,r,aa,a,y,bY,aY)
return function(i,z)
local Y,ax=aa.ensureCityGov(i)ax=y(0,ax)a.header(b(false,'Take from the treasury'),b(false,'in the treasury ')..a.dollars(ax))local d=a.wrap(_.took>0 and b(false,'You have already taken ')..a.dollars(_.took)..'. '..b(false,'How much more?')or b(false,'How much? The bigger the part of the treasury, the sooner it is missed.'),80,444,25,3)+8
d=bY(d,ax)local m=r.sum
local at=m/y(1,ax)a.bold(16,d+6,m<1 and' 'or at>=0.5 and b(false,'Noticed almost at once. Have you a place to flee?')or at>=0.15 and b(false,'It will be noticed soon')or at>=0.03 and b(false,'It may be noticed')or b(false,'It will be lost in the papers'),448,19)
a.btn(8,d+38,464,64,m>0 and b(false,'Take ')..a.dollars(m)or b(false,'Enter the sum'),function()if m<1 then a.err=b(false,'Enter the sum.');return end
a.confirm(b(false,'Take ')..a.dollars(m)..'?',b(false,'The money is yours until the audit. Then a trial, up to ')..a.Code.threat(i,_.took+m)..b(false,', and what was stolen is taken back.'),aY(function()local aV,Q=r.steal(i,m);if aV then r.sum=0 end;return aV,Q end),b(false,'Take'))
end)end
end,
[45]=function(cV,b,r,x,a,cI,y,bY,aY)
return function(i,z)local g=a.person
local p=r.rank(i)a.header(b(false,'A gift to the town'),b(false,'you have ')..a.dollars(g.cash)..(r.given(i)>0 and b(false,' · given so far ')..r.short(r.given(i))or''))
if p then a.text(16,112,b(false,'The town remembers: ')..x(p[2]),448,19)else a.text(16,112,b(false,'A hundred or ten thousand: you name the sum.'),448,19)end
local dl={}for f,U in ipairs(cV)do dl[f]=x(U[2])end
a.tabs(dl)local U=cV[a.filter]local d=a.wrap(x(U[3]),210,444,24,2)+8
d=bY(d,y(0,g.cash))local w=r.weeks(i,U[1],r.sum)if cI(U[1])and r.sum>0 then a.text(16,d+2,w>=1 and b(false,'Enough for weeks: ')..w or b(false,'A trifle for such a town, but they will say thanks.'),448,18)end
a.btn(8,d+30,464,62,r.sum>0 and b(false,'Give ')..a.dollars(r.sum)or b(false,'Enter the sum'),aY(function()return r.give(i,U[1],r.sum)end))end
end,
[46]=function(b,r,a,cg,y,bY)
return function(i,z)local w,g=r.arg,a.person
if not w or w.e then cg();return end
a.header(a.Great.name(w),b(false,'you have ')..a.dollars(g.cash))local d=a.wrap(b(false,'The whole work costs ')..a.dollars(a.Great.total(w.c,w.k))..b(false,'. Your money speeds it up and your name goes into the book of donors.'),80,444,25,3)+8
d=bY(d,y(0,g.cash))a.btn(8,d+20,464,64,r.sum>0 and b(false,'Give ')..a.dollars(r.sum)or b(false,'Enter the sum'),function()if r.sum<1 then a.err=b(false,'Enter the sum.')elseif a.Great.give(w,r.sum)then cg()end
end)end
end,
[47]=function(b,_,r,x,a,t,d0,S,aY)
return function(i,z)
local g=a.person
a.header(b(false,'Flee abroad'),b(false,'you carry ')..a.dollars(g.cash)..b(false,' · from the treasury ')..r.short(_.took))local d=78
local ac=r.havens(i)if#ac==0 then a.wrap(b(false,'No other countries are left in this world. There is nowhere to flee.'),d,444,26);return end
r.to=S(r.to or 1,1,#ac)a.bold(16,d,b(false,'Where to'),448,20);d=d+30
for f,c in ipairs(ac)do
a.card(8,d,464,54,function()r.to=f end)if r.to==f then a.ink(8,d,8,54)end
a.bold(26,d+5,t.title(t.Cities()[c]),430,19);a.text(26,d+29,t.title(t.Countries()[t.Cities()[c].country]),430,16)
d=d+60
end
a.bold(16,d+4,b(false,'How'),448,20);d=d+34
for f,e in ipairs(d0)do
a.card(8,d,464,92,function()r.way=f end)if r.way==f then a.ink(8,d,8,92)end
local bx=r.fare(f,i)a.bold(26,d+6,x(e[1]),430,19)a.wrapAt(x(e[3]),26,d+29,430,19,2)a.text(26,d+69,b(false,'chance ')..r.chance(f)..'% · '..(bx>0 and a.dollars(bx)or b(false,'free')),430,16)
d=d+98
end
a.btn(8,d+2,464,56,b(false,'Flee'),function()local br=ac[r.to]a.confirm(b(false,'Flee?'),t.title(t.Cities()[br])..'. '..b(false,'Chance ')..r.chance(r.way)..b(false,'%. You will not be able to come home: a court waits there. If you are caught, the money is taken.'),aY(function()return r.flee(i,r.way,br)end),b(false,'Flee'))
end)end
end,
[48]=function(r,aa,V,a,t,c2,cg)
return function()local i=r.mode=='great'and r.arg and r.arg.c or(r.mode=='flow'or r.mode=='line')and(aa.mayorCid>0 and aa.mayorCid or V.cid)or t.S(a.hero)if r.mode=='flow'and r.back and r.back[1]=='town_sum'then i=V.cid or i end
local z=i and t.Cities()[i]
if not z or z.ghost or not c2[r.mode or'']or(r.mode=='steal'or r.mode=='flee')and aa.mayorCid~=i then a.screen=a.hero and t.S(a.hero)and'place'or'map';return end
c2[r.mode](i,z)if a.screen~='purse'then return end
a.bottom(function()if r.mode=='line'and r.up then r.mode,r.up=r.up,nil else cg()end end)
end
end,
[49]=function(a)
return function(a4)a4=a4 or 1
local function p(e,m)return a.roll(a4*131+17,870+e,m)end
local o=p(1,10)local aS=o<=3 and 1 or o<=7 and 2 or 3
local u=p(2,10)
local bz=u<=2 and 1868+p(3,50)or u<=8 and 1920+p(3,75)or 9999
if aS==3 then bz=bz+25 elseif aS==1 then bz=bz-15 end
local em=not(aS==1 and a.year>=1975)return{harsh=aS,death=a.year<bz,gone=bz,life=em,top=aS==1 and 21 or aS==2 and 25 or 30,
k=aS==1 and 0.7 or aS==2 and 1 or 1.4,board=aS==1 and 12 or aS==2 and 18 or 25}end
end,
[50]=function(L,b,a,t,aj,G,C,K)
return function(i,m)local ae=L.law(t.Cities()[i].country)if L.grand(i,m)and ae.harsh==3 and ae.death then return b(false,'the death penalty')end
local E=L.term(i,m)*ae.k*1.25
if ae.life and E>ae.top*aj then return b(false,'prison for life')end
E=C(K(E),ae.top*aj)if not a.ru then return L.span(E)end
local d=G(E/aj+0.5)return d>=1 and d..(d%10==1 and d%100~=11 and' года тюрьмы'or' лет тюрьмы')or G(E/30)..' мес. тюрьмы'end
end,
[51]=function(ab,J,a,t,G,aT,y,C,D,K)
return function(i,bc,bl,al,ec)local f=aT(bc)
if f then al=y(al,f[2])end
local g=a.person
al=K(al*(1+0.25*C(4,J.terms)))if g and(g.probation or 0)>D()then al=al+y(10,G(al/4));g.probation=nil end
if a.Mayor then a.Mayor.onCase(bc,al)end
local z=t.Cities()[i]local a4=z and z.country or 1
local H=ab.legalCase
if H and H.country==a4 then
if not H.charge:find(bc,1,true)then H.charge=H.charge..', '..a.lower(bc)end
H.fine=H.fine+bl
H.prisonDays=y(H.prisonDays,al)+G(C(H.prisonDays,al)/2)else
H={country=a4,cid=i,charge=bc,dueDay=D()+(ec or 3),fine=bl,prisonDays=al,hasLawyer=false}
ab.legalCase=H
end
if f and f[3]==1 then H.kills=(H.kills or 0)+1 end
if f and f[3]==2 and a.Army and a.Army.war()then H.war=1 end
return H
end
end,
[52]=function(L,ab,J,ap,a,B,aT,D)
return function(g,al,aT,H)ab.prisonDays=al;ab.servedDays=0
g.traits=g.traits or{};g.traits.record=true
ab.legalCase=nil
if a.Jobs and a.Jobs.current then a.Jobs.quit()end
J.enter(al)J.kind,J.kills,J.crime,J.co,J.day=aT,H.kills,H.charge,H.country,D()J.kill=aT=='death'and D()+90+B(60)or nil
J.app,J.beg=nil,nil
ap.push('law_said',{m=H.charge,s=aT or L.span(al),d=al})
if#ap.q>1 then table.insert(ap.q,1,table.remove(ap.q))end
end
end,
[53]=function(L,b8,b,ab,ai,J,a,aj,B,cC,en,y,C,D,K,bi)
return function(g,aC)local H=ab.legalCase
local ae=L.law(H.country)
if ai.hit((ab.mercy(H)))then
ab.legalCase=nil;ai.xp(6)if a.Purse then a.Purse.clear()end
return bi(aC,b(false,'The court acquitted you: ')..H.charge..b(false,'. The judge asked you to keep out of his sight.'))
end
local E=K(H.prisonDays*ae.k*L.soft(H)*(0.75+B(50)/100))local d7=L.capital(H,ae)local ej=not g.probation and J.terms==0 and not(g.traits and g.traits.record)if d7 and B(100)<=(ae.harsh==3 and 60 or 35)*L.soft(H)+((H.kills or 0)>=2 and 20 or 0)then cC(g,b8,'death',H);return bi(aC,b(false,'The court sentenced you to death. There is time for an appeal and a petition.'))end
if ae.life and(E>ae.top*aj or B(100)<=en(H,ae)*L.soft(H))then cC(g,b8,'life',H);return bi(aC,b(false,'The sentence: prison for life.'))end
E=C(E,ae.top*aj)if ej and E<=90 and g.cash<H.fine then
ab.legalCase=nil;g.probation=D()+180
return bi(aC,b(false,'First offence: a suspended sentence. Keep clean for half a year or it will be added.'))elseif g.cash>=H.fine and E<=21 or H.hasLawyer and E<=120 and a.roll(H.cid,D(),10)<=ab.countryLaw(H.country).courtIndep then
local m=C(g.cash,E<=21 and H.fine or H.fine+E*4)g.cash=g.cash-m;ab.legalCase=nil
return bi(aC,b(false,'The court was content with a fine: ')..a.dollars(m)..'.')end
cC(g,y(1,E),nil,H)bi(aC,b(false,'The sentence: ')..L.span(E)..b(false,' in prison.'))
end
end,
[54]=function(I,L,b,ab,ai,J,a,aj,a5,B,y,D,K)
return function(b0)local g=a.person
if J.app then return false,b(false,'The appeal has been heard.')end
if not J.kind and D()-(J.day or-99)>31 then return false,b(false,'The month for an appeal has passed.')end
local aG=L.appealFee(b0)if g.cash<aG then return false,b(false,'You need ')..a.dollars(aG)..'.'end
return I.tx(function()
g.cash=g.cash-aG;J.app=1
local m=L.appealOdds(b0)if not ai.hit(m)then a.err=b(false,'The appeal was rejected. A handsome paper, with a crest.');a.log(b(false,'Court'),a.err);return true end
local ae=L.law(J.co)
if J.kind=='death'and ae.life then J.kind,J.kill='life',nil;a.err=b(false,'Death was replaced by prison for life.');a.log(b(false,'Court'),a.err)elseif J.kind then a5(K(ae.top*aj*0.8),b(false,'The higher court set another term: ')..L.span(K(ae.top*aj*0.8))..'.')
else local E=y(1,K(ab.prisonDays*(0.45+B(30)/100)));a5(E,b(false,'The higher court cut the term. Left: ')..L.span(E)..'.')end
return true
end)end
end,
[55]=function(I,L,b,ab,ai,J,a,aj,a5,G,y,D)
return function()if J.beg and D()-J.beg<180 then return false,b(false,'Petitions are read twice a year. Days until the next: ').. 180-(D()-J.beg)..'.'end
return I.tx(function()J.beg=D()if not ai.hit(L.begOdds())then a.err=b(false,'The answer: "Considered." There is nothing else in the letter.');return true end
if J.kind=='death'then J.kind,J.kill='life',nil;a.err=b(false,'A pardon: prison for life instead of death.');a.log(b(false,'Court'),a.err)elseif J.kind=='life'then a5(15*aj,b(false,'A pardon: fifteen years left instead of life.'))
else a5(y(1,G(ab.prisonDays/2)),b(false,'A pardon: what was left is cut by half.'))end
return true
end)end
end,
[56]=function(b8,b,ab,J,ap,a,aj,a5,B,y,D,K,bi)
return function(g,aC)if J.kind then ab.prisonDays=b8 end
if J.kill then
if D()>=J.kill-1 and not J.eve and not a.noEvents then J.eve=1;ap.push('law_eve',{})end
if D()>=J.kill and not(ap.q[1]and ap.q[1].k=='law_eve')then
J.kill=nil
if B(100)<=8 then J.kind='life';bi(aC,b(false,'At dawn a courier came, out of breath and without a hat: the execution is off. Now it is for life.'));return end
g.alive=false;g.health=0;g.deathCause='verdict';ab.prisonDays=0
ab.checkDeathBio()return
end
end
if J.served%90==0 and J.served>0 and B(28)==1 and J.kind~='death'then
if J.kind=='life'then a5(20*aj,b(false,'An amnesty: life was replaced by twenty years.'))
elseif(J.kills or 0)>0 then a5(y(1,K(ab.prisonDays*0.8)),b(false,'An amnesty: the term is a fifth shorter.'))else a5(ab.prisonDays<aj and 1 or K(ab.prisonDays*0.6),b(false,'An amnesty: the country is celebrating and terms are cut.'))end
if aC then aC.stopReason=a.err end
end
end
end,
[57]=function(L,b,J,a,a2,D)
return function()if not a.jailed()then a2();return end
a.header(b(false,'Appeals and petitions'),L.left())local d=a.wrap(b(false,'Sentence: ')..(J.crime or b(false,'a debt'))..'. '..(J.kind=='death'and b(false,'Death.')or J.kind=='life'and b(false,'Prison for life.')or L.span(J.total)..'.'),76,444,25,3)+10
local function aY(bm)return function()local aV,Q=bm();if not aV then a.err=Q end end end
a.bold(16,d,b(false,'Appeal'),448,20)local dg=not J.kind and D()-(J.day or-99)>31
d=a.wrap(J.app and b(false,'It has been heard; they do not take a second one.')or dg and b(false,'An appeal is taken in the first month. It has passed.')
or b(false,'One try. If it works: the term is halved, death becomes life, life becomes a term.'),d+28,444,23)+6
if not J.app and not dg then
a.btn(8,d,464,56,b(false,'An ordinary lawyer · ')..a.dollars(L.appealFee())..' · '..L.appealOdds()..'%',aY(function()return L.appeal()end))
a.btn(8,d+62,464,56,b(false,'A famous one · ')..a.dollars(L.appealFee(true))..' · '..L.appealOdds(true)..'%',aY(function()return L.appeal(true)end));d=d+128
end
a.bold(16,d,b(false,'Ask for a pardon'),448,20)d=a.wrap(b(false,'Free, twice a year. Years served, fame, war service and good terms with the guards help.'),d+28,444,23)+6
a.btn(8,d,464,56,b(false,'Write a petition · ')..L.begOdds()..'%',aY(L.beg));d=d+70
a.bold(16,d,b(false,'Parole'),448,20)local O=L.board()-J.served
d=a.wrap(J.kind=='death'and b(false,'The board does not hear those sentenced to death.')or O>0 and b(false,'The board will hear you in: ')..L.span(O)..'.'or b(false,'The board is ready to hear you.'),d+28,444,23)+6
if O<=0 then a.btn(8,d,464,56,b(false,'Ask for parole'),aY(J.parole))end
a.bottom(a2)end
end,
[58]=function(L,b,x,a,t,aj,a2,y,C,K)
return function()local a4=t.C(a.hero)local ae=L.law(a4)a.header(b(false,'The criminal code'),t.title(t.Countries()[a4]or{})or'')
local d=a.wrap((ae.harsh==1 and b(false,'The laws are mild. ')or ae.harsh==2 and b(false,'The laws are ordinary. ')or b(false,'The laws are stern. '))..(ae.death and b(false,'There is a death penalty: for murder')..(ae.harsh==1 and b(false,' of several people')or'')..b(false,', desertion in war')..(ae.harsh==3 and b(false,' and stealing a whole treasury. ')or'. ')or b(false,'There is no death penalty. '))
..(ae.life and b(false,'There is prison for life. ')or b(false,'There is no prison for life. '))..b(false,'The longest term: ')..L.span(ae.top*aj)..'.',74,444,24)+10
local i=t.S(a.hero)or 1
local bF=(a.Civic.meanWeeklyWage(t.Cities()[i])or 40)
local eA={{{false,'Petty theft'},12},{{false,'Burglary'},270},{{false,'Robbery'},500},{{false,'Armed raid'},6*aj},{{false,'Murder'},15*aj},{{false,'Bribes in office'},2*aj},{{false,'Illegal business'},300},{{false,'Desertion'},2*aj},
{{'Казна: взять '..a.money(bF*52),'Treasury: taking '..a.money(bF*52)},L.theft(i,bF*52)},{{'Казна: взять '..a.money(bF*5200),'Treasury: taking '..a.money(bF*5200)},L.theft(i,bF*5200)},}for Y,p in ipairs(eA)do
a.text(16,d,x(p[1]),270,18);a.bold(290,d,'~ '..L.span(C(ae.top*aj,y(1,K(p[2]*ae.k)))),182,18);a.line(14,d+25,466,d+25);d=d+30
end
a.wrap(b(false,'A second term is a quarter longer. Several cases add up. A confession, a lawyer, a speech and giving the money back shorten it. Abroad a case grows old: in some years it is closed if nobody died.'),d+6,444,22)
a.bottom(a2)end
end,
[59]=function(I,L,b,ab,ai,a,D)
return function(H,d)local g=a.person
local q,O,aE=L.range(H)a.card(8,d,464,118)a.bold(16,d+8,b(false,'Case: ')..H.charge,444,19)a.text(16,d+36,b(false,'Term: ')..(q>=O and L.span(O)or L.span(q)..' – '..L.span(O))..(O<=30 and b(false,' or a fine of ')..a.dollars(H.fine)or''),444,17)
a.text(16,d+60,aE=='death'and b(false,'The death penalty is possible')or aE=='life'and b(false,'Prison for life is possible')or b(false,'No highest measure here'),444,17)local E=H.dueDay-D()
a.text(16,d+86,H.absent and b(false,'convicted in absence, do not go home')or E>0 and b(false,'hearing in ')..E..b(false,' d')or b(false,'the court is waiting'),444,17)d=d+126
if not H.hasLawyer then
local function dc(b0)return function()
local m=L.fee(H,b0)if g.cash<m then a.err=b(false,'You need ')..a.dollars(m)..'.';return end
I.tx(function()g.cash=g.cash-m;H.hasLawyer=true;H.star=b0 and 1 or nil end)end end
a.btn(8,d,228,58,b(false,'Lawyer · ')..a.money(L.fee(H)),dc());a.btn(244,d,228,58,b(false,'Famous · ')..a.money(L.fee(H,true)),dc(true))
else a.text(16,d+16,H.star and b(false,'The famous lawyer is sharpening a pen.')or b(false,'Your lawyer is preparing.'),448,18)end
d=d+64
if ab.defend and not H.speech then a.btn(8,d,464,58,b(false,'Prepare your own speech · 2 h'),ab.defend);d=d+66 end
local ep,es=ab.mercy(H);a.text(16,d,b(false,'Acquittal: ')..ep..b(false,' of 100 · ')..ai.why(es,2),448,15)return d+24
end
end,
[60]=function(a0,dH,b,j,aP,ap,x,a,t,aQ,d3,cF,a8,eI)
return function(w)w.e=a.year;d3(w)if w.me>=25 then w.nm=a.person.name;cF(w.c,25);eI(a.person,20,-15);if aP then aP.add(b(false,'Completed: ')..x(aQ[w.k][1])..', '..a8(w.c)..b(false,'. Your name is on the plaque.'))end end
a.log(b(false,'Great works'),j.name(w)..', '..a8(w.c)..b(false,': open. Now there is ')..x(aQ[w.k][3])..'.')dH.news=j.name(w)..': '..a8(w.c);a.layerKey=nil;a0.refresh()if t.S(a.hero)==w.c then ap.push('gw_open',{n=x(aQ[w.k][1]),c=w.c})end
end
end,
[61]=function(I,ay,b,ap,x,a,t,aQ,aI,B,D,cP,a8)
return function(w)local g=a.person
if t.S(a.hero)~=w.c then a.err=b(false,'The site is in ')..a8(w.c)..'.';return false end
if w.day==D()then a.err=b(false,'You have worked your shift.');return false end
if g.energy<30 then a.err=b(false,'You need 30 energy.');return false end
if not aI.spend(300)then return false end
return I.tx(function()w.day=D();g.energy=g.energy-26;local aM=6+t.Cities()[w.c].class;g.cash=g.cash+aM;w.me=w.me+1;ay.gainCraft(g,4,1)
a.err=b(false,'A shift on the site: +')..a.dollars(aM)..'. '..x(({{false,'You laid a hundred and twelve bricks and took one out: a hedgehog slept under it.'},{false,'The foreman drew a sun instead of a signature.'},{false,'From the scaffold you can see the next town. It waves its washing.'}})[B(3)])
cP(w,1.5);if B(5)==1 then ap.push('gw_'..({'find','risk','song'})[B(3)],{c=w.c,n=x(aQ[w.k][1])})end
return true
end)end
end,
[62]=function(I,P,b,j,a,cF,cP)
return function(i,f)local g=a.person
local eo=a.Politics and a.Politics.mayorCid==i
if#P.list>0 then for Y,w in ipairs(P.list)do if w.c==i and not w.e then a.err=b(false,'The town is already building. It cannot carry two great works at once.');return false end end end
if not eo and a.Politics and a.Politics.getFame(i)<25 then a.err=b(false,'They will listen when they know you: fame 25 is needed.');return false end
if g.cash<j.COST then a.err=b(false,'The project and the first payment: ')..a.dollars(j.COST)..'.';return false end
return I.tx(function()g.cash=g.cash-j.COST;local w=j.start(i,f,true);w.me=15;cP(w,12);cF(i,8);a.err=b(false,'The plan is accepted. You drove in the first peg.');return true end)end
end,
[63]=function(P,b,j,dS,x,a,t,aQ,G,C,ch,D,ew,a8)
return function()
local i,g=t.S(a.hero),a.person
if i and t.Cities()[i].ghost then i=nil end
a.header(b(false,'Great works'),b(false,'what stays on the map'))for f,w in ipairs({'dam','light','crane','mast','star','stat','park'})do j.sign(w,42+(f-1)*66,122,ew)end
a.ink(8,140,464,2)a.tabs({b(false,'Built and building'),b(false,'Propose')})if j.sel and P.list[j.sel]then
local w=P.list[j.sel]a.bold(16,212,j.name(w),448,22);a.text(16,242,a8(w.c)..(w.e and b(false,' · opened in ')..w.e or b(false,' · begun in ')..w.y),448,18)
a.bar(272,b(false,'Ready'),w.e and 100 or C(99,G(w.p/ch(w)*100)),100)local d=a.wrap(b(false,'Gives: ')..x(aQ[w.k][3])..b(false,'. The whole work: ')..a.Purse.short(j.total(w.c,w.k))..b(false,'. Your part: ')..w.me..(w.me>=25 and b(false,'. Your name will be on the plaque.')or b(false,' of 25 to have your name on the plaque.')),306,444,26)+10
if not w.e then
a.btn(8,d,464,60,b(false,'Work a shift · 5 h'),function()j.work(w)end)a.btn(8,d+68,464,60,b(false,'Give money to the works'),function()a.Purse.go('great',w)end)end
a.btn(8,d+136,464,60,b(false,'Show on the map'),function()a.sel,a.center,a.layerKey=w.h,w.h,nil;a.screen='map'end)
a.bottom(function()j.sel=nil end);return
end
if a.filter==1 then
if#P.list==0 then a.wrap(b(false,'Nobody is building anything great yet. Once in a year or two the country starts, or you may propose it yourself.'),220,444,26)end
local q,O=a.pager(620,#P.list,6)for f=q,O do local w=P.list[#P.list+1-f];local d=208+(f-q)*67
a.card(8,d,464,61,function()j.sel=#P.list+1-f end)a.bold(20,d+7,j.name(w),440,19);a.text(20,d+34,a8(w.c)..' · '..(w.e and b(false,'since ')..w.e or b(false,'ready: ')..C(99,G(w.p/ch(w)*100))..'%'),440,17)end
elseif not i then a.wrap(b(false,'You must propose it to a town and there is none here.'),220,444,26)else
local d=a.wrap(a8(i)..b(false,'. You pay for the drawings and the papers: $600. The town and the country pay for the work itself, one to three years. Faster if you help.'),210,444,24)+6
j.c=j.c and j.c.d==D()and j.c.i==i and j.c.n==#P.list and j.c or(function()local an={};for Y,f in ipairs(dS)do if j.fits(i,f)then an[#an+1]=f end end;return{d=D(),i=i,n=#P.list,l=an}end)()for Y,f in ipairs(j.c.l)do if d<650 then a.btn(8,d,464,44,x(aQ[f][1]),function()
a.confirm(x(aQ[f][1])..'?',b(false,'The town gets: ')..x(aQ[f][3])..b(false,'. The whole work costs ')..a.Purse.short(j.total(i,f))..b(false,'. You pay for the drawings ')..a.dollars(j.COST)..'.',function()if j.propose(i,f)then j.sel=#P.list end end,b(false,'Propose'))end);d=d+49 end end
end
a.bottom(a.back)end
end,
[64]=function(b,a,t,B)
return function()local an,bL,b_,aJ={},nil,nil,0
for f,z in ipairs(t.Cities())do if not z.ghost then an[#an+1]=f;aJ=aJ+z.pop;if not bL or z.pop>t.Cities()[bL].pop then bL=f end;if not b_ or z.pop<t.Cities()[b_].pop then b_=f end end end
local function cN(f)return t.title(t.Cities()[f])end
local e=B(6)if e==1 then return b(false,'The largest place on the map: ')..cN(bL)..', '..a.num(t.Cities()[bL].pop)..b(false,' people.')end
if e==2 then return cN(b_)..b(false,': only ')..a.num(t.Cities()[b_].pop)..b(false,' people live here, and everyone knows whose dog that is.')end
if e==3 then local m=t.country(a.hero);local c=0;for Y,f in ipairs(m.ids)do if a.Prison.has(f)then c=c+1 end end;return b(false,'Prisons in your country: ')..c..b(false,'. Other towns send their convicts there.')end
if e==4 then return b(false,'This whole world holds ')..a.num(aJ)..b(false,' people. You are one of them.')end
local q=an[B(#an)];local z=t.Cities()[q]if e==5 and z.now>0 then return cN(q)..b(false,' is known for this: ')..a.lower(t.product(z,1))..'.'end
local m=0;for Y in pairs(a.Doom.hits())do m=m+1 end
return m>0 and b(false,'Towns that lived through a great disaster in your time: ')..m..'.'or b(false,'Old people say the surest omens are printed in the papers, but a day later.')
end
end,
[65]=function(I,ay,b,j,F,a,B,G,C)
return function(s,er)local q,g,bf=F.a[s],a.person,j.fee()if not bf then a.err=b(false,'No broker can be reached from here.');return false end
local dp=q.p*(1+bf/1000)local l=F.own[s]or{n=0,b=0}local m=C(G(C(er,g.cash)*100/dp),G(800000/q.p)-l.n)
if m<1 then a.err=b(false,'Not enough for a single one, or no more are sold to you.');return false end
return I.tx(function()local c=C(g.cash,math.ceil(m*dp/100));g.cash=g.cash-c;l.n=l.n+m;l.b=l.b+c;F.own[s]=l
a.err=b(false,'Bought: ')..m..b(false,' for ')..a.dollars(c)..'.';ay.gainCraft(g,11,B(4)==1 and 1 or 0);return true
end)end
end,
[66]=function(I,b,j,F,a,G,y,K)
return function(s,at)local q,g,l,bf=F.a[s],a.person,F.own[s],j.fee()if not bf or not l or l.n<1 then a.err=b(false,'Cannot sell now.');return false end
return I.tx(function()local m=at and y(1,G(l.n*at))or l.n;local aK=G(m*q.p*(1-bf/1000)/100);local a3=K(l.b*m/l.n)g.cash=g.cash+aK;l.n=l.n-m;l.b=l.b-a3;if l.n<1 then F.own[s]=nil end
a.err=b(false,'Sold for ')..a.dollars(aK)..(aK>=a3 and b(false,', profit ')or b(false,', loss '))..a.dollars(math.abs(aK-a3))..'.';return true
end)end
end,
[67]=function(b,D)
return function(q)if not q.s or D()-q.s>120 then return b(false,'Shares in the paper are one thing, the plant is another. Go and see for yourself.')end
if q.r==0 then return b(false,'You saw fresh gates and a sign, behind them waste ground and a watchman. The machines are painted on the fence.')end
return q.r>=115 and b(false,'You saw three shifts, a queue of lorries, laughter in the canteen. The shares are cheaper than the plant.')or q.r<=87 and b(false,'You saw half the shops locked and a director with a new motor car. The shares are too dear.')
or b(false,'You saw an ordinary plant and ordinary smoke. The price is fair.')end
end,
[68]=function(I,b,j,F,a,K)
return function(k,cl)local w=j.worth(k)if k.illegal then a.err=b(false,'An illegal workshop is not listed.');return false end
if w<5000 then a.err=b(false,'The exchange lists firms from $5000. Yours makes ')..a.dollars(w)..'.';return false end
local e=F.ipo[k.id]or{s=0,m=60}if e.s+cl>80 then a.err=b(false,'No more than 80% can be sold.');return false end
return I.tx(function()local aK=K(w*cl/100*0.92);a.person.cash=a.person.cash+aK;e.s=e.s+cl;F.ipo[k.id]=e
a.err=b(false,'The issue is sold. You get ')..a.dollars(aK)..'.'a.log(b(false,'Exchange'),k.name..b(false,': shares sold ')..e.s..'%.');if a.Past and e.s==cl then a.Past.add(k.name..b(false,' went public.'),true)end;return true
end)end
end,
[69]=function(b,j,F,a,t,cs,cw,cx,G,D,bC)
return function(s)local q,g,bf,l=F.a[s],a.person,j.fee(),F.own[s]a.header(j.name(q),cs(q))a.bold(16,82,cw(q.p),200,28);a.text(230,90,b(false,'in a month ')..bC(q),230,18)a.box(14,124,452,130);cx(q,20,132,440,114)a.text(16,264,l and(b(false,'You hold ')..l.n..b(false,' worth ')..a.dollars(G(l.n*q.p/100))..b(false,', paid ')..a.dollars(l.b))or b(false,'You hold none'),448,18)
a.text(16,290,bf and b(false,'Broker\'s fee ')..bf/10 ..'%'or b(false,'The exchange is in big towns. No trading from here.'),448,17)local d=318
if q.k=='co'then d=a.wrap(j.seen(q),d,444,24,3)+6
a.btn(8,406,228,50,b(false,'See the plant · 2 h'),function()j.look(s)end)if q.x and q.r==0 and q.s and D()-q.s<=120 then a.btn(244,406,228,50,b(false,'Tell the paper'),function()j.expose(s)end)else a.btn(244,406,228,50,b(false,'Where it is'),function()local c=t.cityHex(q.c);a.center,a.sel,a.layerKey=c,c,nil;a.screen='map'end)end
end
for f,Q in ipairs({25,100,500})do a.btn(8+(f-1)*156,470,152,54,b(false,'For ')..a.dollars(Q),function()j.buy(s,Q)end)end
a.btn(8,530,464,50,b(false,'Buy for all: ')..a.dollars(g.cash),function()a.confirm(b(false,'Put in everything?'),b(false,'There will be nothing for food and rent until you sell.'),function()j.buy(s,g.cash)end,b(false,'Buy'))end)
if l then a.btn(8,590,228,54,b(false,'Sell half'),function()j.sell(s,0.5)end);a.btn(244,590,228,54,b(false,'Sell all'),function()j.sell(s)end)end
a.bottom(function()F.i=nil end)end
end,
[70]=function(b,j,F,a,cs,cw,cx,eb,eh,G,D,bC,K)
return function()eh()if F.i and F.a[F.i]then return eb(F.i)end
a.header(b(false,'The exchange'),b(false,'shares, loans, currencies'))local ag=0;for s,l in pairs(F.own)do if F.a[s]then ag=ag+G(l.n*F.a[s].p/100)end end
a.bold(16,80,b(false,'Your papers are worth ')..a.dollars(ag),448,20)
a.tabs({b(false,'Market'),b(false,'Mine'),b(false,'My issue')})if a.filter==3 then
local q,O=a.pager(628,#a.Biz.firms,3);local d=204
if#a.Biz.firms==0 then a.wrap(b(false,'When you own a plant or a shop you may sell a part of it to people. Money at once, but the profit is shared, and giving away more than half is dangerous: they may dismiss you.'),220,444,26)end
for f=q,O do local k=a.Biz.firms[f];local e=F.ipo[k.id]a.card(8,d,464,130);a.bold(20,d+8,k.name,440,19)a.text(20,d+36,b(false,'The firm is worth ')..a.dollars(j.worth(k))..(e and b(false,' · sold ')..e.s..b(false,'% · mood ')..e.m or''),440,17)
for M,o in ipairs({10,25,40})do a.btn(16+(M-1)*112,d+70,106,50,o..'%',function()a.confirm(b(false,'Sell shares: ')..o..'%?',b(false,'You get ')..a.dollars(K(j.worth(k)*o/100*0.92))..b(false,'. This part of the profit will go to people every week.'),function()j.issue(k,o)end,b(false,'Issue'))end)end
if e then a.btn(352,d+70,112,50,b(false,'Buy back'),function()a.confirm(b(false,'Buy the shares back?'),a.dollars(K(j.worth(k)*e.s/100*1.1))..'.',function()j.buyback(k)end,b(false,'Buy'))end)end
d=d+138 end
a.bottom(a.back);return
end
local ac={}for s,q in ipairs(F.a)do if a.filter==1 or F.own[s]then ac[#ac+1]=s end end
if#ac==0 then a.wrap(b(false,'No papers yet. The calmest is the state loan.'),220,444,26)end
local q,O=a.pager(628,#ac,6)
for f=q,O do local s=ac[f];local e=F.a[s];local d=200+(f-q)*66
a.card(8,d,464,61,function()F.i=s end)a.bold(18,d+7,j.name(e),250,18);a.text(18,d+34,F.own[s]and b(false,'you hold ')..F.own[s].n..' · '..a.dollars(G(F.own[s].n*e.p/100))or cs(e),262,15)
cx(e,286,d+10,76,40);a.bold(374,d+8,cw(e.p),94,17);a.text(374,d+34,bC(e),90,16)end
if F.news and D()-F.news.d<14 then a.text(16,602,F.news.s,448,16)end
a.bottom(a.back)end
end,
[71]=function(dE,a0,b,j,cq,V,a,t,S,bN,C,eG)
return function(i,l,A,m)local z,u,e=t.Cities()[i],nil,l.q or 8
m=m or bN(l.g);u=a0.econState(z).id
local a9,dA,au=78,2,nil
local function N(E,eB,ef)a9=a9+E;if-E>dA then dA,au=-E,b(eB,ef)end end
N(j.level(l,A)[3],'цена отпугивает','the price scares people')if e>=8 then N(C(8,(e-7)*3))else N((e-8)*6,'здание ветшает','the building is run down')end
if u=='boom'then N(A==1 and 5 or 9)elseif u=='decline'then N(({-6,-15,-24,-12,-19,-14,-22})[A],'в городе спад','the town is in decline')end
local dn=eG(i,A)-(z.class or 1)*dE[A]if dn>0 then N(-C(45,dn*(A==1 and 2 or 5)),'столько городу не нужно','more than the town needs')end
local s=j.where(i,l);local bW=s and V.address(i,s)or 1
if A==1 then N(6)elseif A~=6 then N(bW>=1.2 and 4 or bW>1 and 0 or-9,'место глухое','an out-of-the-way place')end
if A==7 then N(({-12,-12,-6,0,5,9,11,11,5,0,-8,-5})[a.current()]or 0,'не сезон','out of season')end
if(m[6]or 0)>0 and(A==1 or A==7)then N(-14,'внизу гремят станки','machines rattle below')end
if l.add then N(-8,'наверху стройка','building work above')end
if A~=1 and not l.mg and l.k~='home'and(j.needsMan(l)or t.S(a.hero)~=i)then N(-24,'некому вести дела','nobody runs the place')end
if l.mg then N(cq[l.mg.t][3])end
return S(a9,5,100),au
end
end,
[72]=function(b,dM,j,a,S,bN,G,y,C,K)
return function(i,l,g)local m,v,aJ,ag=bN(l.g),l.z or{},0,0
for A=1,7 do
if m[A]then
local a9,bh=j.fill(i,l,A,m),v[A]or(l.z and 10)or l.oc or 70
local E=a9-bh
v[A]=S(bh+(E>0 and C(E,y(2,G(E/6)))or y(E,-y(2,G(-E/5)))),0,100)aJ=aJ+m[A];ag=ag+v[A]*m[A]else v[A]=nil end
end
l.z=v;l.oc=aJ>0 and K(ag/aJ)or 0
if a.Scene.dice(40)==1 then l.q=y(1,(l.q or 8)-1);if l.q==4 then a.log(b(false,'House'),j.name(l)..b(false,': the roof leaks, the tenants grumble. It needs repair.'))end end
local Q=l.mg
if not Q then return end
if Q.t>=2 and(l.q or 8)<=7 then local c=j.fixCost(i,l);if g.cash>=c*2 then g.cash=g.cash-c;l.q=10;a.log(b(false,'House'),j.name(l)..b(false,': the manager had the roof mended and sent the bill, ')..a.dollars(c)..'.')end end
if Q.t==1 and a.Scene.dice(45)==1 then local c=y(5,K(y(0,j.income(i,l))*2));g.cash=g.cash-C(y(0,g.cash),c);a.log(b(false,'House'),j.name(l)..b(false,': the till is short of ')..a.dollars(c)..b(false,'. The watchman says it was mice.'))end
if Q.t==3 and G((a.elapsed or 0)/7)%4==0 then
l.pr=l.pr or{}for A=1,7 do if m[A]then
local bw,aE=0,-1
for f=-1,1 do l.pr[A]=f;local T=dM[f][2]*j.fill(i,l,A,m);if T>aE then bw,aE=f,T end end
l.pr[A]=bw
end end
end
end
end,
[73]=function(I,b,j,cr,V,a,K)
return function(i,s,k,f,A,aJ)local U,l=j.grid(i,s)if not U or not U[k]then return false end
if not j.fit(i,A)then a.err=b(false,'The town is too small for it.');return false end
if A==6 and k>1 then a.err=b(false,'Machines stand on the ground floor only.');return false end
local m,cK=0,0
for e,p in ipairs(U)do for M,h in ipairs(p)do local dd=e==k and(aJ or M==f);if dd and math.abs(h)~=A then m=m+1 end;if h==cr and not dd then cK=cK+1 end end end
if m==0 then return false end
if l.k=='home'and cK==0 then a.err=b(false,'Keep one room: you live here.');return false end
local aG=m*j.fitCost(i,A,l)if a.person.cash<aG then a.err=b(false,'You need ')..a.dollars(aG)..'.';return false end
return I.tx(function()a.person.cash=a.person.cash-aG
for M=1,3 do if aJ or M==f then if math.abs(U[k][M])~=A then U[k][M]=-A end end end
l.c=(l.c or 0)+K(aG/2);V.touch();return true
end)end
end,
[74]=function(cr,a,cT)
return function(h,d,w,X,A,eL)a.box(h,d,w,X)local q=math.abs(A)if A<0 then for e=1,5 do a.line(h+e*22,d+X,h+e*22+18,d)end;a.cut(h+6,d+X/2-13,w-12,26)elseif q==1 or q==7 or q==cr then for e=0,2 do a.box(h+16+e*42,d+6,22,15);a.line(h+27+e*42,d+6,h+27+e*42,d+21)end
elseif q==5 then a.box(h+8,d+5,w-16,16);for e=1,7 do a.line(h+8+e*16,d+5,h+8+e*16,d+21)end
elseif q==6 then for e=0,3 do a.line(h+10+e*32,d+21,h+10+e*32,d+6);a.line(h+10+e*32,d+6,h+42+e*32,d+21)end
elseif q<8 then for e=0,7 do if e%2==0 then a.ink(h+8+e*16,d+5,16,8)else a.box(h+8+e*16,d+5,17,8)end end;a.line(h+8,d+21,h+w-8,d+21)end
a.text(h+3,d+X-25,cT(q),w-6,16,true)end
end,
[75]=function(b,j,x,d_,a,t,d8,G,C)
return function()local i,s=j.at and j.at[1],j.at and j.at[2]local U,l=nil,nil
if i then U,l=j.grid(i,s)end
if not U then a.screen='town';return end
j.f=C(j.f or 1,#U)a.header(l.k=='home'and b(false,'Your house by floors')or l.k=='rent'and b(false,'Tenement')or j.name(l),t.title(t.Cities()[i])..b(false,' · a week ')..a.dollars(j.income(i,l)))
local X=58;local aE=96+(5-#U)*X/2
a.ink(16,aE-8,448,5)for k=#U,1,-1 do local d=aE+(#U-k)*X
for f=1,3 do local h=20+(f-1)*147
d8(h,d,146,X,U[k][f],k==1)if j.f==k and(j.all or j.k==f)then a.box(h+2,d+2,142,X-4);a.box(h+3,d+3,140,X-6)end
a.hit(h,d,146,X,function()if j.f==k and j.k==f then j.all=not j.all end;j.f,j.k=k,f end,b(false,'Floor ')..k)
end
end
a.ink(6,aE+#U*X,468,4)a.text(16,398,(j.all and b(false,'Floor ')..j.f or b(false,'Floor ')..j.f..b(false,', room ')..j.k)..b(false,'. Tap again: whole floor or one room.'),448,16)for A=1,8 do local h,d=8+(A-1)%2*236,424+G((A-1)/2)*50
a.btn(h,d,228,45,x(d_[A][1])..' · '..a.dollars(j.fitCost(i,A,l)*(j.all and 3 or 1)),function()j.set(i,s,j.f,j.k,A,j.all)end)end
local q=l.add
a.btn(8,628,228,50,q and q.ct and b(false,'Floor: ')..q.w..b(false,' wk')or q and b(false,'Floor: find builders')or#U>=j.maxFloors(i)and b(false,'No higher here')or b(false,'Floor · about ')..a.dollars(j.floorCost(i,U,l)),function()j.addFloor(i,s)end)
a.btn(244,628,228,50,b(false,'Income and tenants'),function()a.screen='lets'end)a.bottom(function()a.screen='town'end)end
end,
[76]=function(I,a0,b,j,x,V,a,t,bN,y,C,K,cT)
return function()local i,s=j.at and j.at[1],j.at and j.at[2]local U,l=nil,nil
if i then U,l=j.grid(i,s)end
if not U then a.screen='town';return end
local z,m,e=t.Cities()[i],bN(U),l.q or 8
local ek,aM=j.keep(i,l,m)a.header(j.name(l),b(false,'a week ')..a.dollars(j.income(i,l))..b(false,', costs are taken off'))local d,cE=70,0;for A=1,7 do if m[A]then cE=cE+1 end end
local cR=cE<=5
for A=1,7 do if m[A]then
local bh,bB=j.busy(l,A),j.level(l,A)local a9,au=j.fill(i,l,A,m)local X,eg=cR and 78 or 56,j.figure(A,m[A],bh)local bU=a9>bh+1 and b(false,'rising')or a9<bh-1 and b(false,'falling')or nil
au=au and a9<80 and au or nil
a.card(8,d,464,X)a.bold(18,d+4,cT(A)..' · '..a.dollars(K(j.take1(i,l,A,bB[2]*bh/100,m))),318,18)
a.text(18,d+29,b(false,'taken ')..bh..'% · '..eg..(not cR and au and' · '..au or''),318,16)if cR then a.text(18,d+51,(bU and(bU..(au and', 'or''))or'')..(au or not bU and b(false,'all is well')or''),318,16)end
a.btn(342,d+5,124,46,b(false,'price ')..x(bB[1]),function()I.tx(function()
local f=l.pr and l.pr[A]or l.rl or 0;l.pr=l.pr or{};if l.rl then for h=1,7 do l.pr[h]=l.pr[h]or l.rl end;l.rl=nil end
l.pr[A]=f==1 and-1 or f+1;return true end)end)d=d+X+4
end end
if d==70 then d=a.wrap(b(false,'All the rooms are empty so far. Decide what they will be on the plan of the floors.'),80,444,24)+8 end
local bW,u=K((V.address(i,s)-1)*100),a0.econState(z).id
d=a.wrap(b(false,'Heating, janitor, tax: ')..a.dollars(ek)..(aM>0 and b(false,', manager: ')..a.dollars(aM)or'')..b(false,'. Empty rooms cost it too. ')..(bW>0 and b(false,'The centre gives +')..bW..'%'or b(false,'The place is on the outskirts'))..b(false,', the town: ')..(u=='boom'and b(false,'boom')or u=='decline'and b(false,'decline')or b(false,'ordinary times'))..'.',d+2,448,20,3)+6
d=C(y(d,500),566)local Q=l.mg
a.btn(8,d,228,52,Q and Q.n or j.needsMan(l)and b(false,'A manager is needed')or b(false,'Hire a manager'),function()a.screen='letsman'end)a.btn(244,d,228,52,b(false,'Walls ')..e..'/10'..(e<10 and b(false,' · repair ')..a.dollars(j.fixCost(i,l))or''),function()j.fix(i,s)end)
if l.k~='home'then
local T=j.value(i,s)a.text(16,d+58,b(false,'Put in ')..a.dollars(l.c or 0)..b(false,'. Full and sound sells for more than empty.'),448,16)if not l.add and d+80+46<=694 then a.btn(8,d+80,464,46,b(false,'Sell · ')..a.dollars(T),function()V.askSell(i,s)end)end
end
a.bottom(function()a.screen='block'end)end
end,
[77]=function(b,j,cq,x,a)
return function()local i,s=j.at and j.at[1],j.at and j.at[2]local U,l=nil,nil
if i then U,l=j.grid(i,s)end
if not U then a.screen='town';return end
a.header(b(false,'Manager'),j.name(l))local d=a.wrap(b(false,'Nobody manages more than three rooms of trade alone, and not even one from another town. Flats look after themselves.'),74,444,23)+8
for z,E in ipairs(cq)do
a.card(8,d,464,122)a.bold(18,d+6,j.man(i,s,z),310,20)a.text(18,d+33,x(E[1])..' · '..a.dollars(j.manPay(i,z))..b(false,' a week'),310,17)a.wrap(x(E[4]),d+60,440,21,2)if l.mg and l.mg.t==z then a.text(340,d+16,b(false,'works here'),124,18,true)
else a.btn(340,d+6,124,46,b(false,'Hire'),function()j.hire(i,s,z);a.screen='lets'end)end
d=d+128
end
if l.mg then a.btn(8,d+4,464,54,b(false,'Dismiss'),function()j.hire(i,s,nil);a.screen='lets'end)end
a.bottom(function()a.screen='lets'end)
end
end,
[78]=function(dL,b,dO,j,x,V,a)
return function()local i,s=j.at and j.at[1],j.at and j.at[2]local l=i and V.own[i]and V.own[i][s]if not l or l.k~='lot'then a.screen='town';return end
a.header(b(false,'What to build'),b(false,'every floor can be rebuilt later'))for e,E in ipairs(dO)do local c6=E[1]:sub(1,2)~='g:'or j.fit(i,dL[E[1]:sub(3)])a.btn(8,76+(e-1)*60,464,54,x(E[2])..(c6 and b(false,' · about ')..a.dollars(a.Works.usual(i,a.Works.plan(i,s,'build',E[1],'me')))or b(false,' · small town')),function()
if not c6 then a.err=b(false,'The town is too small for it.');return end
local aV,Q=V.canBuild(i,s,E[1]);if aV then a.Works.tender(a.Works.plan(i,s,'build',E[1],'me'))else a.err=Q end end)end
a.btn(8,562,464,54,b(false,'A plant or a stall: a business here'),function()j.want={i,s};a.open('business',2)end)
a.wrap(b(false,'A plant grows with workshops on the next plots.'),626,444,22,2)a.bottom(function()a.screen='town'end)end
end,
[79]=function(a0,V,d2,G,D,ds)
return function(i)local ad,bE,aw={},{},V.plan(i)for f,X in ipairs(d2(i))do
local o=ds(i*7+X.tp,953+G(D()/28),aw.n)for M=0,aw.n-1 do local s=(o+M*5-1)%aw.n+1;if not bE[s]and aw[s].t=='house'and not(V.own[i]or{})[s]then bE[s]=X;X.at=s;break end end
end
for s=1,aw.n do local l=aw[s];if l.t=='obj'and a0.private(l.k)and ds(i*19+s,954+G(D()/56),5)==1 then bE[s]=true;ad[#ad+1]=s end end
return bE,ad
end
end,
[80]=function(j,V,a,t,y,K)
return function(e)local l,i,s=e.o,e.cid,e.i
local X=j.notice(i)[s]if type(X)=='table'then return X.price end
if l.t=='obj'then return a.Power.buyPrice(i,s)end
local m=V.landPrice(i,s)
if m then return y(10,K(m*(l.t=='house'and 1.6 or 1)))end
local cf=a.Items.homePrice(t.Cities()[i])or 400
return y(10,K(V.land(i,s)+cf*(l.t=='bank'and 3 or l.t=='club'and 1.6 or l.t=='church'and 1.4 or l.t=='own'and(l.o.k=='clear'and 0 or 0.7)or 0.3)))
end
end,
[81]=function(b,j,a,D)
return function(e)if(e.gone or 0)>0 then a.err=b(false,'Nobody is here yet. A new person comes in days: ')..e.gone..'.';return true end
if(e.s.no or 0)>D()then a.err=b(false,'The door is closed. Try again in days: ')..e.s.no-D()..'.';return true end
if e.never then j.line=e.o.t=='hall'and b(false,'"The Town Hall? And where shall I sit? At the station? That is not for sale either."')or b(false,'"That is not the town and not me. It is the state, and the state never sells, it only loses."');return true end
end
end,
[82]=function(I,b,j,a,aI,d1,bS,bp,a6)
return function(e,m)if a6(e)then return false end
if a.person.cash<m then a.err=b(false,'You do not have that much.');return false end
if not aI.spend(20)then return false end
return I.tx(function()local ch=j.least(e);local p=m/ch
if p>=1 then
d1(e,m);a.Odds.xp(8);j.line=p>=1.6 and b(false,'The hand was out before you finished. "Agreed. Today. Now." It seems it could have been cheaper.')
or e.town and b(false,'"The council will not mind. I am the council." Will sell for ')..a.dollars(m)..'.'or b(false,'A long silence, a sigh. "All right. I will sell for ')..a.dollars(m)..b(false,'."')
return true
end
e.deal.t=(e.deal.t or 0)+1;bS(e)local aU=(a.Odds.s(5)>=7 and 4 or 3)-e.deal.t
if p<0.4 then aU=aU-1;e.deal.t=e.deal.t+1 end
j.line=p<0.4 and b(false,'Loud laughter. "For that I will sell you the door handle. One."')or p<0.75 and b(false,'"Too little. Are you bargaining or saying hello?"')or b(false,'The hand reached for the pen and stopped. "Almost. A little more."')
if aU<=0 then e.deal.t=0;bp(e,10);j.line=j.line..b(false,' The talk is over for ten days.')else j.line=j.line..b(false,' You may name another sum, times: ')..aU..'.'end
return true
end)end
end,
[83]=function(I,b,j,a,aI,B,bS,C,D,bp,a6)
return function(e)if a6(e)then return false end
if e.deal.day==D()then a.err=b(false,'You have already tried today. Tomorrow.');return false end
if(e.deal.m or 0)>=45 then a.err=b(false,'There is nothing more to give. Name a sum.');return false end
if not aI.spend(60)then return false end
return I.tx(function()e.deal.day=D();bS(e)if a.Odds.hit(j.coaxOdds(e))then e.deal.m=C(45,(e.deal.m or 0)+15);a.Odds.grow(5,2);a.Odds.xp(4);j.line=e.town and b(false,'"The town does need an owner who sweeps the yard." The price will be looked at more kindly.')or b(false,'"You know, it is hard for me here alone." Now a smaller sum will do.')
else j.line=({b(false,'"You speak well. I can hear the price going up."'),b(false,'"My grandfather died here, my father was born here and I am having dinner. No."'),b(false,'"Forgive me. I am used to these walls more than to people."'),b(false,'"I must ask my mother." Mother said no.')})[e.tm];if B(4)==1 then bp(e,5)end end
return true
end)end
end,
[84]=function(I,b,j,bK,a,aI,ce,cz,bS,C,bp,a6)
return function(e,bo)local aN=a.Street.get()if a6(e)then return false end
if bo==2 and#aN.gang==0 then a.err=b(false,'Nobody to send: you have no gang.');return false end
if(e.deal.f or 0)>=bo then a.err=b(false,'You are already feared here. Name a sum.');return false end
if not aI.spend(60)then return false end
return I.tx(function()cz(e,bo*6+(e.town and 10 or 0));bK.bond(e,-40)
if a.Odds.hit((j.pressOdds(e,bo)))then e.deal.a=nil;e.deal.f=bo;bS(e);a.Odds.xp(5);aN.rep=C(100,aN.rep+1);a.Politics.addFame(e.cid,-2)j.line=bo==2 and b(false,'In the morning flowers and a brick lay on the steps. "I understand everything. Name your price."')or b(false,'The paper was folded for a long time, with shaking hands. "Very well. Name your price."')
else bp(e,30);local cd=ce(e,b(false,'Threats and extortion'),60,12+bo*6,26+(e.town and 15 or 0))j.line=a.Odds.fame(e.cid)>=25 and b(false,'"You? The whole street knows you, you take cats down from roofs. Go home."')or e.tm==2 and b(false,'A gun was taken from the wall and you were asked to say it louder.')or b(false,'"Out." The door closed, and behind it a telephone clicked.')
if cd then j.line=j.line..b(false,' There will be a trial.')end end
return true
end)end
end,
[85]=function(I,b9,b,j,F,a,aI,S,ce,B,cz,y,C,D,bp,a6)
return function(e,aF)local aN,g=a.Street.get(),a.person
if(e.gone or 0)>0 then return a6(e)and false end
if g.energy<30 then a.err=b(false,'No strength for such a job.');return false end
if not aI.spend(180)then return false end
return I.tx(function()g.energy=g.energy-26;cz(e,e.town and 50 or 35)if not a.Odds.hit((a.Odds.sneak(e.town and 68 or 80)))then g.health=y(4,g.health-30);j.line=b(false,'The house was awake. You left through the window, and not an open one.');bp(e,60);ce(e,b(false,'Attempted murder'),120,50,45);return true end
aN.kills=aN.kills+1;aN.rep=C(100,aN.rep+8);aN.ghost=D()+8+B(20)g.stress=S(g.stress+35,0,100);g.mood=S((g.mood or 60)-30,0,100)if a.Under then a.Under.deadNpcs[e.name]=true end;j.bury(e.name)for f=#b9.contacts,1,-1 do if b9.contacts[f].name==e.name and b9.contacts[f].cid==e.cid then table.remove(b9.contacts,f)end end
local cd=ce(e,b(false,'Murder'),200,100,e.town and 42 or 30)a.Politics.addFame(e.cid,cd and-35 or-8)if aF=='j'then local M=F.j[e.cid]or{};F.j[e.cid]={g=(M.g or 0)+1,r=-30,v=D()+7}elseif e.town then a.Power.unseat(e.cid);F.v[e.cid]=D()+7;for f in pairs(F.o)do if f:find('^'..e.cid..':t')or f==e.key then F.o[f]=nil end end
else F.o[e.key]={g=(e.s.g or 0)+1,v=D()+7}end
if a.Past then a.Past.add(e.name..b(false,': a death you know more about than anybody.'),true)end
a.log(b(false,'The paper'),b(false,'A death in the town: ')..e.name..'.')
j.line=(aF=='j'and b(false,'The paper came out with an empty column. Another journalist comes in a week, and he has read it.')or e.town and b(false,'The flag was lowered and the band played out of tune. In a week the Town Hall will have a new mayor.')or b(false,'The whole street came to the funeral. In a week an heir will come. He does not know you. Yet.'))..(cd and b(false,' You were seen. There will be a trial.')or'')
return true
end)end
end,
[86]=function(I,b,j,F,V,a)
return function(e,ck)local g,m,i=a.person,j.price(e),e.cid
if g.cash<m then a.err=b(false,'You are short of ')..a.dollars(m-g.cash)..'.';return false end
return I.tx(function()local aV
if ck then aV=a.Biz.acquireExisting(i,e.o.k,e.o.u,m)else g.cash=g.cash-m;aV=a.Power.take(i,e.i,m)end
if not aV then return false end
if e.town then local Y,eH=a.Politics.ensureCityGov(i);a.Politics.treasury[i]=(eH or 0)+m;if e.o.t~='free'and e.o.t~='own'and not V.LAND[e.o.t]then a.Politics.addFame(i,-6)end end
F.o[e.dealKey]=nil;a.Town.touch();V.settle(i)
a.log(b(false,'Purchase'),e.name..b(false,': sold to you for ')..a.dollars(m)..'.');a.screen='town';return true
end)end
end,
[87]=function(dJ,b,j,bK,x,V,a,cv,cy,G,bP,cA,cD,y,C,a6)
return function()local e=cy();if not e then return end
local aF=V.nameOf(e.cid,e.i)if e.gone>0 then
a.header(aF,e.role)a.wrap(j.line or(e.town and b(false,'The mayor\'s office is empty, with cold tea on the desk. A new mayor takes office in days: ')or b(false,'The shutters are closed and a wreath hangs on the door. The heir comes in days: '))..e.gone..'.',90,444,28)
a.btn(8,560,464,68,b(false,'Back to the plan'),function()a.screen='town'end);a.bottom(function()a.screen='town'end);return
end
bP(e,e.role..' · '..aF,e.town and b(false,'"A plot? One may ask the town for anything. Politely, in writing or with an envelope."')or x(dJ[e.tm]))
local c_,bd=j.ad(e),e.deal.a
a.bold(16,340,bd and b(false,'Agreed: will sell to you for ')..a.dollars(bd)or c_ and b(false,'Advertised for sale: ')..a.dollars(j.price(e))or e.deal.f and b(false,'Frightened, waits for your price')or(e.deal.m or 0)>0 and b(false,'Ready to hear a price')or b(false,'No notice was put up, but you may ask'),448,19)
a.text(16,394,a.Odds.fameWord(e.cid)..b(false,': persuading ')..j.coaxOdds(e)..b(false,' of 100, a threat ')..j.pressOdds(e,1),448,16)local ck=e.o.t=='obj'and(e.o.k==13 or e.o.k==19)and e.o.open
local ac={}local function N(q,O,bm)ac[#ac+1]={b(q,O),bm}end
if bd or c_ then
if ck then N('Купить и вести дело','Buy and run it',function()j.buy(e,ck)end);N('Купить только стены','Buy the walls only',function()j.buy(e)end)else N('Купить за эту цену','Buy at this price',function()j.buy(e)end)end
end
if not bd then N('Назвать свою цену','Name your price',function()j.sum,j.line=j.sum or y(5,G(C(a.person.cash,(a.Odds.guess(j.worth(e),e.cid*41+e.i))or 50)/5)*5),nil;a.screen='bid'end)end
if not bd then N('Уговорить уступить · 1 ч','Talk the price down · 1 h',function()j.coax(e)end)end
N('Просто поговорить','Just talk',function()bK.openTalk(e)end)if e.town and not bd then N('Дать взятку мэру','Bribe the mayor',function()if not a6(e)then a.Power.go({k='plot',i=e.i})end end)end
if not bd and#ac<7 then N('Угрожать, чтобы продал','Threaten: sell it to me',function()j.press(e,1)end)end
if not bd and#ac<7 then N('Прислать банду','Send the gang',function()j.press(e,2)end)end
a.wrap(cA(e),362,444,17,1)ac[#ac+1]={b(false,'Kill...'),cD(e)}
cv(ac)a.bottom(function()a.screen='town'end)end
end,
[88]=function(b,j,V,a,S,cy,G,bP,cA,y)
return function()local e=cy();if not e then return end
if e.gone>0 or e.deal.a then a.screen='owner';return end
local g=a.person
bP(e,b(false,'Buying: ')..V.nameOf(e.cid,e.i),b(false,'How much will you pay for this place? Too small a sum offends, and after three refusals the talk is over.'))
a.wrap(cA(e),332,444,22,2)j.sum=S(j.sum or 50,1,y(1,g.cash))a.box(8,384,464,60);a.bold(16,398,a.dollars(j.sum),448,30,true)local f=g.cash>=15000 and 100 or g.cash>=1500 and 10 or 1
for M=0,2 do local m=f*10^M//1
m=G(m)a.btn(8+M*156,452,152,56,'+'..m,function()j.sum=j.sum+m end)
a.btn(8+M*156,512,152,56,'-'..m,function()j.sum=y(1,j.sum-m)end)end
a.text(16,574,b(false,'You have ')..a.dollars(g.cash),448,17,true)a.btn(8,600,464,68,b(false,'Offer ')..a.dollars(j.sum)..b(false,' for this place'),function()if j.bid(e,j.sum)~=nil then a.screen='owner'end end)
a.bottom(function()a.screen='owner'end)end
end,
[89]=function(b,j,x,V,a,t)
return function()local i=t.S(a.hero);local z=i and t.Cities()[i]if not z or z.ghost then a.screen='map';return end
a.header(b(false,'Notices'),t.title(z)..b(false,' · the plan shows the same'))
local ac,aw={},V.plan(i)local bE,d4=j.notice(i)for s,X in pairs(bE)do if X~=true then ac[#ac+1]={s,x(X.h[1]),a.dollars(X.price)}end end
for Y,s in ipairs(d4)do local e=j.of(i,s);ac[#ac+1]={s,V.nameOf(i,s),e and a.dollars(j.price(e))or''}end
for s=1,aw.n do if aw[s].t=='free'then local e=j.of(i,s);ac[#ac+1]={s,b(false,'A plot to build on'),a.dollars(e and j.price(e)or V.landPrice(i,s)or 0)}end end
table.sort(ac,function(q,O)return q[1]<O[1]end)if#ac==0 then a.wrap(b(false,'Nobody sells today. Talk to the owners on the town plan.'),90,444,26)end
local q,O=a.pager(628,#ac,9)for f=q,O do local u=ac[f];local d=76+(f-q)*60
a.card(8,d,464,55,function()V.show(i,u[1])end);a.bold(20,d+7,u[2],330,18);a.text(20,d+31,b(false,'district ')..a.Ward.name(i,a.Ward.of(u[1])),300,15);a.bold(356,d+16,u[3],106,19)end
a.bottom(a.back)end
end,
[90]=function(dF,b,dW,F,x,a,t,S,B,C,D)
return function(i,M,bO)local g=a.person
local o=x((bO and dW or dF)[B(4)]):gsub('{n}',g.name)a.Politics.addFame(i,bO and 4 or-4)if not bO then
if a.Politics.mayorCid==i then a.Politics.changeApproval(i,-3)end
if a.Street.get().rep>=20 then local X=a.Street.get().heat;local an=t.Cities()[i].country;X[an]=C(100,(X[an]or 0)+8)end
end
for Y,X in ipairs(a.Serv.list())do if X.c==i then X.r=S(X.r+(bO and 4 or-4),5,100)end end
a.log(b(false,'The paper'),o..(bO and b(false,'. Fame +4.')or b(false,'. Fame -4.')))F.last={d=D(),s=o}return o
end
end,
[91]=function(I,b,j,F,bK,a,t,aI,cu,cv,B,bP,cD,y,C,D)
return function()
local i,g=t.S(a.hero),a.person;local e=i and j.reporter(i)if not e then a.screen=i and'place'or'map';return end
local M=e.j
local function eC()F.j[i]=M end
bP(e,b(false,'journalist of the town paper'),M.r>=25 and b(false,'"Ah, the hero of my column! The tea is hot, so is the news."')or M.r<=-25 and b(false,'"You? Here by yourself? Wait, let me take my notebook."')or b(false,'"Sit down on that pile of papers. No, on yesterday\'s."'))
a.text(16,364,(M.hush or 0)>D()and b(false,'Silent: writes nothing about you.')or(M.paid or 0)>D()and b(false,'Bought: writes good things.')or M.r>=25 and b(false,'Writes of you warmly.')or M.r<=-25 and b(false,'Digs for dirt on you.')or b(false,'Is watching you.'),448,18)
a.text(16,390,b(false,'A word in the paper changes fame, income and police attention.'),448,15)local function R(cL,bm)return function()if M.day==D()then a.err=b(false,'Enough talk for today.');return end;if aI.spend(cL)then I.tx(function()M.day=D();bm();eC();return true end)end end end
local aM=25+t.Cities()[i].class*20
cv({{b(false,'Have tea · 1 h'),R(60,function()local m=5+B(5);M.r=C(100,M.r+m);j.line=b(false,'You talked of commas and parted almost friends.')end)},
{b(false,'Talk'),function()bK.openTalk(e)end},{b(false,'Give an interview'),function()if D()-(M.int or-99)<30 then a.err=b(false,'One interview a month.');return end;R(90,function()M.int=D();j.line=b(false,'Tomorrow in print: ')..cu(i,M,M.r>-25)end)()end},
{b(false,'Bribe · ')..a.dollars(aM),function()if g.cash<aM then a.err=b(false,'Not enough money.');return end;R(60,function()if e.honest then M.r=y(-100,M.r-35);j.line=b(false,'The envelope was photographed and returned. ')..cu(i,M,false)else g.cash=g.cash-aM;M.paid=D()+120;M.r=y(M.r,20);j.line=b(false,'The envelope went into the drawer with manuscripts. The drawer closed by itself.')end end)()end},
{b(false,'Frighten'),R(60,function()if a.Odds.hit((a.Odds.scare(i,20+(e.tm==4 and 30 or 0))))then M.hush=D()+180;M.r=C(M.r,-20);j.line=b(false,'For half a year the column will be about the weather.')else M.r=y(-100,M.r-40);j.line=b(false,'The threat was printed. With your name misspelt, on purpose. ')..cu(i,M,false)end end)},
{b(false,'Remove...'),function()F.j[i]=M;cD(e,'j')()end}})a.bottom(a.back)end
end,
[92]=function(bj,cX,V,t,S,y,dk,C,K)
return function(i,E)local aw=V.plan(i)local Q=dk[i..':'..E]if Q and Q.plan==aw then return Q end
Q={plan=aw,houses=0,works=0,land=0,police=false,smoke=0,green=0}dk[i..':'..E]=Q
local ag,m,cj=0,0,0
for s=(E-1)*cX+1,C(aw.n,E*cX)do
local l=aw[s]local e=l.t=='own'and l.o
local f=l.t=='obj'and l.open and l.k or e and e.k=='m'and not e.w and(tonumber(e.s)or e.s)or l.t
if l.t=='house'then Q.houses=Q.houses+1;ag=ag+(l.c or 5);m=m+1
elseif l.t=='obj'then Q.works=Q.works+1;ag=ag+(l.open and V.grade(i,l.k,l.u)or 2);m=m+1
elseif l.t=='ruin'then cj=cj+1;Q.land=Q.land+1;ag=ag+1.5;m=m+0.5
elseif l.t=='free'or l.t=='wood'or l.t=='field'or e and(e.k=='lot'and(not e.b or e.b~='house'and e.b~='bld')or e.k=='clear')then Q.land=Q.land+1
else Q.works=Q.works+1 end
if f==4 then Q.police=true elseif f==13 or f==15 or f==18 then Q.smoke=Q.smoke+1 elseif f=='park'or f=='sq'or f==12 or f==9 then Q.green=Q.green+1 end
if e and e.k=='shop'then Q.smoke=Q.smoke+1 end
end
Q.cond=S(K(ag/y(1,m)),1,10)Q.wealth=S(bj.base(i,E)+C(1,Q.green)-(Q.smoke>=3 and 1 or 0)-(cj>=12 and 2 or cj>=8 and 1 or 0),1,10)local z=t.Cities()[i]Q.safe=S(K((z.d and z.d.safe or 5)+(Q.wealth-5)*0.5+(Q.police and 1 or 0)),1,10)
return Q
end
end,
[93]=function(bj,a,t)
return function(k,E)local i=k.cid
local z=t.Cities()[i]local Q=bj.info(i,E or bj.firm(k))local aN=a.Street and a.Street.get()or{cop={},turf={}}
local r=a.Power
return a.Odds.calc(8,{{(Q.wealth-5)*3,Q.wealth>5 and{false,'a rich district'}or{false,'a poor district'}},{((z.d and z.d.safe or 5)-5)*2,{false,'order in the town'}},{(r.law(i)-5)*0.8,r.law(i)>5 and{false,'a strict country'}or{false,'weak laws'}},
{Q.police and 6 or 0,{false,'a station nearby'}},{a.Street and a.Street.heat(i)/6 or 0,{false,'you are wanted'}},{r.paid(i)and-12 or 0,{false,'the police chief is bought'}},{r.roofed(i)and-9 or 0,{false,'the mayor covers you'}},
{-(aN.turf[i]or 0)/12,{false,'the streets are yours'}},{((k.level or 1)-1)*2,{false,'a large scale'}},{k=4,w=-0.6},{k=6,w=-0.6},},1,60)end
end,
[94]=function(I,bj,b,V,a,ei)
return function(k,E)local g,m=a.person,bj.moveCost(k)if g.cash<m then return false,b(false,'You are short of ')..a.dollars(m-g.cash)..'.'end
local aZ=ei(k)return I.tx(function()if aZ then V.own[k.cid][aZ]=nil;V.touch()end
if not a.Power.settle(k,{d=E})then if aZ then V.own[k.cid][aZ]={k='firm',f=k.id};V.touch()end;a.err=b(false,'No room there.');return false end
g.cash=g.cash-m
a.log(b(false,'Business'),k.name..b(false,': moved by night, ')..bj.name(k.cid,E)..'.')return true
end)end
end}