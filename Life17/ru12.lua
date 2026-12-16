local G=L17
do
local c=G.V
local E,af,O,H,aj,V=G.math.fl,G.math.min,G.math.max,G.math.round,G.math.clamp,G.math.abs
local f=c.L
local D,b6,bI,ac,ai,h,C,R=c.World,c.Scene,c.Jobs,c.Odds,c.Hands,c.Pen,c.Iso,c.Rules
local A,L,Q,B=ai.G,ai.act,ai.finish,b6.dice
local function K(p)return f(p[1],p[2])end
local ao,ap,aI=math.sin,math.cos,math.pi
A.cut={name={'˙˘'},at={438,412}}R.add('cut',A.cut.name,{'¿G≈ByVÁN‹ ﬂId*J«QFJÃFJIÌÃFpSFpS.'},
{'–ëy~VÏŒ‘uıˇ^H⁄CAi›eıÎÒ*Û]yCTPI+F]yCGBXKAXH¯SC&ÒFBfL‰SCpH¯SCˇ¡ JFBfÚUCÁOWFAp][XSﬁHÿœRÙÁe.'},
{'˜@fW@ƒ*yV^j“NMH˜€W@ﬁ*€∆UÎBN‘@R[CD«H–ß]yC@ DMF].'})
local cx={{''},{''},{''},{''},{''}}local dp={{'„«ÀW'},{'–† ˘'},{'–£: '},{'ÿÊ˘'},{'ÿÊW'}}
local a8={{-118,-44},{-44,-72},{44,-74},{118,-46},{-92,54},{0,76},{92,56}}function A.cut.new(a,ae)a.lv,a.case,a.blood,a.st,a.v,a.drip,a.ether,a.sleep,a.lost=ae,B(#cx),100,0,{},2,2,17+ae,0
for d=1,#a8 do a.v[d]=0 end
a.s={}end
local function cd(a)local q=2;for d=1,#a8 do if a.v[d]==2 then q=q-1 end end;return q end
A.cut.clamps=cd
local function cR(a)local q=0;for d=1,#a8 do if a.v[d]==1 then q=q+a.s[d]*2 end end;return q+(a.sleep<=0 and 8 or 0)end
local function bV(a)local q=cR(a);a.blood=a.blood-q;a.lost=a.lost+q
if a.sleep>0 then a.sleep=a.sleep-1;if a.sleep==0 then a.msg=f('–ëyV^i›  AB∆@F+ÁBˇ¡.')end end
if a.blood>0 then return end
a.blood=0
if B(10)<=4 then if c.Politics then c.Politics.addFame(D.S(c.hero)or 1,-3)end;Q(0,f('˜N˘C‰V@Hˆf+ÁŒBtWo+C+]rM√yVd.'))
else Q(0,f('¿o»Ip›IJqBÀ‰dH–ëyVR@FfZF◊jJ.'))end
end
function A.cut.step(a)if a.st>=3 then for d=1,#a8 do if a.v[d]==1 or a.v[d]==2 then c.err=f('¯P~pQ*YMAÚSCCÒ.');return end end end
a.st=a.st+1
if a.st==5 then Q(a.blood>=70 and 3 or a.blood>=40 and 2 or 1,f('⁄uO^DH–ëyV^∆ÃÎBL∆@ ˇH–©BLÏP.'));return end
a.msg=nil
local q=({1,2,1,0})[a.st]+(a.st<4 and B(4)<a.lv and 1 or 0)
for M=1,q do local bq={};for d=1,#a8 do if a.v[d]==0 then bq[#bq+1]=d end end
if#bq>0 then local d=bq[B(#bq)];a.v[d]=1;a.s[d]=B(3)end end
bV(a)end
function A.cut.tap(a,d)if a.v[d]==1 then
if cd(a)==0 then c.err=f('˙ApApﬂH¿NSCX€ÒFp][XSﬁ.');return end
a.v[d]=2;a.msg=f('ÿ]NS.')else a.v[d]=3;a.msg=f('¿.')end
bV(a)end
local function dK(a)local b,e=240,284;local k=a.st
local l,m=({[0]=0,122,140,140,122})[k],({[0]=0,26,62,62,24})[k]local function cn(o,i)local r={};for d=0,11 do local j=d/12*2*aI;r[#r+1]=b+o*ap(j);r[#r+1]=e+i*ao(j)*(V(ap(j))>0.8 and 0.7 or 1)end;return h.soft(r,1)end
if k==2 or k==3 then
for j=-1,1,2 do for i=-1,1,2 do local aV=b+i*62
h.shape({aV-5,e+j*44,aV+5,e+j*44,aV+5,e+j*112,aV-5,e+j*112},2);h.shape({aV-15,e+j*112,aV+15,e+j*112,aV+15,e+j*119,aV-15,e+j*119},1)end end
if k==2 then
local d=a.case
if d==1 then h.shape({b-8,e+4,b+14,e-4,b+40,e+4,b+56,e+20,b+48,e+28,b+30,e+14,b+8,e+10,b-4,e+14},3,2)
elseif d==2 then h.shape({b-20,e+18,b-2,e-24,b+8,e-8,b+26,e-18,b+12,e+22},4)elseif d==3 then for i=0,4 do h.ball(b+ap(i*1.26)*13,e+ao(i*1.26)*9,2)end;h.ball(b,e,24,2,17)elseif d==4 then h.ball(b+4,e+2,17,3);else h.shape({b-26,e+6,b-14,e-18,b+12,e-20,b+28,e-2,b+18,e+18,b-10,e+20},3,2)end
end
for i=-2,2 do local W=b+i*44;h.shape({W-30,e+26,W-26,e+2,W,e-10+i%2*8,W+26,e+4,W+30,e+28,W,e+38},3,2)end
for i=-1,1 do local W=b+i*50;h.shape({W-32,e-8,W-24,e-34,W+4,e-42,W+30,e-30,W+32,e-6,W,e+2},3,2)end
end
if k>0 then
if k==4 then for d=-4,4 do local W=b+d*24;h.path({W-5,e-13,W+5,e+13});h.path({W+5,e-13,W-5,e+13})end;h.path({b-110,e,b-40,e+2,b+40,e-2,b+110,e})end
h.shape(cn(l,m),k==1 and 4 or k==4 and 2 or 1)h.shape(cn(l+7,m+7),2);h.shape(cn(l+16,m+15),4)else for d=0,11 do local x=b-118+d*21;h.path({x,e+ao(d*0.6)*2,x+11,e+ao(d*0.6+0.3)*2})end end
for j=-1,1,2 do h.path({b+j*30,e-104,b+j*80,e-98,b+j*128,e-80,b+j*164,e-50});h.path({b+j*150,e+70,b+j*176,e+40,b+j*186,e+8})end
h.shape(h.oval(b,e,208,122,26),2)for d=0,43 do local j=d/44*2*aI;local v=1.06+d%3*0.07;h.path({b+ap(j)*212,e+ao(j)*126,b+ap(j+0.04)*212*v,e+ao(j+0.04)*126*(v+0.03)})end
h.mark(h.oval(b,e,216,129,26))C.hatch(8,152,472,152,472,418,8,418,12);h.box(8,152,463,266)
end
function A.cut.draw(a,e)c.bar(e-4,f('˜@fyVd'),a.blood,100);c.bar(e+26,f('˜ '),a.sleep,20)local I=c.oy
h.show('cut'..a.st..a.case,8,152,471,418,function()dK(a)end)c.oy=0
for d,k in ipairs(a8)do if a.v[d]>0 then
local b,u=240+k[1],284+k[2]for i=-20,20,2 do local s=H((1-(i/22)^2)^0.5*27);c.cut(b-s,u+i,s*2,2)end
for i=0,4 do c.g:polyline({b-25,u-7+i,b-8,u-3+i,b+6,u-1+i,b+25,u+5+i})end
for i=0,2 do c.g:polyline({b-4,u-2+i,b+4,u-11+i,b+12,u-15+i});c.g:polyline({b+4,u+2+i,b-3,u+10+i,b-10,u+13+i})end
if a.v[d]==1 then
for i=0,1 do local o={};for j=0,24 do o[#o+1]=H(b+ap(j*aI/12)*(29+i));o[#o+1]=H(u+ao(j*aI/12)*(22+i))end;c.g:polyline(o)end
for i=1,a.s[d]do local l=b+(i-(a.s[d]+1)/2)*15;c.cut(l-7,u+23,14,20);for v=0,7 do local s=v<5 and 2+v*2 or 14-v;c.ink(l-E(s/2),u+25+v*2,s,2)end end
elseif a.v[d]==2 then
for i=0,2 do c.line(b-12+i,u-26,b+5+i,u+10);c.line(b+12+i,u-26,b-5+i,u+10)end
for j=-1,1,2 do local o={};for v=0,8 do o[#o+1]=H(b+j*15+ap(v*0.7854)*7);o[#o+1]=H(u-32+ao(v*0.7854)*7)end;c.g:polyline(o)end
else for i=-2,2 do c.line(b+i*2-2,u-9,b+i*2+2,u+9)end end
if a.v[d]<3 then c.hit(b-34,u-30,68,62,L(function()A.cut.tap(a,d)end),'vessel '..d)end
end end
c.oy=I
e=408
local q=cR(a)c.wrap((a.msg and a.msg..' 'or'')..(q>0 and f('–óAX XK@*')..q..'. 'or'')..f('˜[X… pœ*')..cd(a)..'.',e,412,22,2)
local k=dp[a.st+1]c.btn(8,462,464,66,a.st+1 ..f('  5. ')..K(k)..(a.st==2 and K(cx[a.case])or''),L(function()A.cut.step(a)end))c.btn(8,536,228,60,f('˝PO˘As')..a.drip,L(function()if a.drip>0 then a.drip=a.drip-1;a.blood=af(100,a.blood+20);a.msg=f('–©¡BLGP.');bV(a)else c.err=f('˝PO˘ yCU.')end end))
c.btn(244,536,228,60,f('–≠—Ñ ¬∑ ')..a.ether,L(function()if a.ether>0 then a.ether=a.ether-1;a.sleep=af(20,a.sleep+5);a.blood=a.blood-4;a.msg=f('˛OCGVFr.');bV(a)else c.err=f('–≠—Ñ .')end end))
c.text(16,604,f('˝˘:  +20. –≠—Ñ:  +5 ,  -4.'),448,17)end
A.tune={name={'–ú'},at={440,67}}R.add('tune',A.tune.name,{'⁄ZÊPXıH˙&JD¡*YMABVFLZ]CCBˇ¡ XY.'},
{'–®oBrVJBÓKEY  *1 Y‡ıKÚ[F2RZGHÿLOCBJH–ú◊LiUIˇ¡ J.'},
{'–ßU¡Ÿ~ÏpTe‘W˘NH–ë‹ wBLTR‘≈ˇ.'})local bK={{'˛'},{'–†'},{'–ú'},{'–§'},{'˜'}}
function A.tune.new(a,ae)a.q,a.n,a.last,a.bad,a.peek,a.put,a.look={},3,({5,6,7})[ae],0,0,{},1
local d=B(5);for w=1,a.last do a.q[w]=d;local k=B(4)==1 and 2 or 1;d=d+(B(2)==1 and k or-k);if d<1 then d=1+k elseif d>5 then d=5-k end end
end
local function dL()
for j=-1,1,2 do local b=240+j*222
h.shape({b-3,128,b,118,b+3,128,b,133},1,1);h.solid(b-3,135,6,20);h.shape({b-9,151,b+9,151,b+5,158,b-5,158},3);h.path({b,158,b,168,b-j*6,172})end
for d=0,4 do local b=54+d*93;h.path({b,136,b,356})end
h.box(22,130,436,228);h.box(17,126,446,237)
h.lines(8,120,464,6,2);h.box(8,116,464,11)h.lines(8,364,464,12,2);h.box(8,363,464,14)end
function A.tune.draw(a,e)c.text(16,e-4,f('¯: ')..a.n..f('  ')..a.last..f(' ¬∑  ')..a.bad..f('  3'),400,19)
h.show('piano',8,114,471,380,dL)local I=c.oy;c.oy=0
local ak=a.look and a.q or a.put;local q=a.look and a.n or#a.put
local aP,bw
for d=1,q do
local b,u=54+(ak[d]-1)*93,152+E((d-1)*190/O(1,a.n-1))if aP then local y=O(1,((b-aP)^2+(u-bw)^2)^0.5);local l,m=(b-aP)/y,(u-bw)/y;for i=18,y-22,9 do c.line(aP+l*i,bw+m*i,aP+l*(i+4),bw+m*(i+4))end end
for i=-15,15 do local s=H((1-(i/16)^2)^0.5*16);c.ink(b-s,u+i,s*2,1)end
for i=-11,11 do local s=H((1-(i/12)^2)^0.5*12);c.cut(b-s,u+i,s*2,1)end
c.bold(b-15,u-12,tostring(d),30,20,true)aP,bw=b,u
end
c.oy=I
e=362
for d=1,5 do local b=8+(d-1)*93
c.box(b,e,92,178);c.box(b+1,e+1,90,176);if d>1 and d~=4 then c.ink(b-23,e,45,96)end
c.bold(b,e+140,K(bK[d]),92,21,true)if not a.look then c.hit(b,e,92,178,L(function()local w=#a.put+1
if a.q[w]~=d then
a.bad=a.bad+1;a.put,a.look={},1;a.note=f('¯CŸ*LCVNA')..w-1 ..f(' ¡ ')..K(bK[a.q[w]])..'.'
if a.bad>3 then Q(0,f('¿”Ïp»MAJFÛRfpW@H–òR”[D.'))end
return
end
a.put[w]=d;a.note=nil
if w==a.n then
if a.n==a.last then local j=a.bad+a.peek;Q(j==0 and 3 or j<=2 and 2 or 1,j<=2 and f('⁄u~VAˇ¡RƒKL LZWFAtÔ CÓKQP.')or f('–úPX~MAÙ~jJH¯EM.'))
else a.n,a.put,a.look,a.note=a.n+1,{},1,f('ˆNV! –¢ÚI&Vq”=.')end
end
end),f(' ')..d)end
end
c.text(16,546,a.note or a.look and f('ÿLOCL+wEVJ.')or f('˜J◊V*')..#a.put..f('  ')..a.n,448,19)
if a.look then c.btn(8,578,464,70,f('ÿLOFJı'),L(function()a.look,a.note=nil,nil end))else c.btn(8,578,464,70,f('¿XiUIˇ¡ J'),L(function()a.look,a.put,a.peek=1,{},a.peek+1 end))end
end
A.quiz={name={'–†'},at={440,67}}
R.add('quiz',A.quiz.name,{'„Ê≈N ŸFZfƒLOƒICPO.'},{'¯SC&XVdFLZ]&zdd*BLhıÎ≈H–†+]YKÂFÚuB@BpF◊jYƒWÒH–ß¡Y~UÏqPO*ƒL=V.'},
{'˝wZEC+[…FŒEŒVH–ß]hCÚÕ+F]FALCUY˘Q^NOCWSﬁ.'})local b5={{'¿¡'},{'ˆ'},{'–õ'},{'¯'},{'–§'},{'–ê'}}
local function cF(l,m)local b,e,x,p=(l-1)%3,E((l-1)/3),(m-1)%3,E((m-1)/3);return V(b-x)+V(e-p)==1 end
local function at(T,o)for d=1,6 do if T[d]==o then return d end end end
local function bT(T,s)local k=at(T,s[1])if s[2]==1 then return cF(k,at(T,s[3]))elseif s[2]==2 then return not cF(k,at(T,s[3]))elseif s[2]==3 then return k<=3 elseif s[2]==4 then return k>3 elseif s[2]==5 then return k%3==1 else return k%3==0 end
end
local function bP(T,ak)local q=0;for M,s in ipairs(ak)do if bT(T,s)then q=q+1 end end;return q end
A.quiz.content=bP
local function cf()local ak,I={1,2,3,4,5,6},{};for d=1,6 do I[d]=table.remove(ak,B(#ak))end;return I end
function A.quiz.new(a,ae)
local dO,ak=cf(),{}local d4=cf()for d=1,ae+3 do local o=d4[d]for M=1,30 do
local r=B(6);if r>2 and B(2)==1 then r=B(2)end
local s={o,r,r<=2 and(o+B(5)-1)%6+1 or nil}local c6;for M,i in ipairs(ak)do if i[2]<=2 and i[3]==o and i[1]==s[3]then c6=true end end
if not c6 and bT(dO,s)then ak[#ak+1]=s;break end
end
end
a.w,a.n,a.seed=ak,0,B(900)for M=1,60 do a.at=cf();if bP(a.at,ak)<=#ak-3 then break end end
end
function A.quiz.swap(a,d)if not a.pick then a.pick=d;return end
if a.pick==d then a.pick=nil;return end
a.at[d],a.at[a.pick]=a.at[a.pick],a.at[d];a.pick=nil;a.n=a.n+1
if bP(a.at,a.w)==#a.w then Q(a.n<=5 and 3 or a.n<=9 and 2 or 1,f('ˆCKBıÎz zH¯A—ÑZJ—ÑBO√jiÔÃﬁ.'))elseif a.n>=14 then Q(0,f('–ìDBDMBÚÕQÎBBÓﬂItWo+H–¢]]G.'))end
end
function A.quiz.draw(a,e)c.text(16,e-4,f('˙'),90,18);c.text(110,e-4,f('¿NÕ+*')..a.n..f('  14'),220,18,true);c.text(340,e-4,f('˛'),88,18,true)e=e+28
for d=1,6 do
c.pause(3)local o=a.at[d];local b,u=8+(d-1)%3*156,e+E((d-1)/3)*162
local db,ar=false,true
for M,s in ipairs(a.w)do if s[1]==o then db=true;if not bT(a.at,s)then ar=false end end end
c.card(b,u,152,156);if a.pick==d then for i=2,5 do c.box(b+i,u+i,152-i*2,156-i*2)end end
c.Face.coarse=true;c.Face.who(b+30,u+12,0.951,{name='guest '..a.seed..' '..o,fem=o%2==0,age=20+(a.seed+o*37)%50,craftId=11},db and(ar and 1 or 2)or nil);c.Face.coarse=nil
c.cut(b+6,u+124,140,26);c.bold(b+6,u+125,K(b5[o]),140,19,true)c.hit(b,u,152,156,L(function()A.quiz.swap(a,d)end),'seat '..d)end
e=e+332
local dq={{': '},{'j+*'},{'tÚ[]'},{'EZG]'},{' '},{' '}}
for d,s in ipairs(a.w)do
local u=e+(d-1)*27;c.box(18,u+3,16,16);if bT(a.at,s)then c.ink(20,u+5,12,12)end
c.text(44,u,K(b5[s[1]])..': '..K(dq[s[2]])..(s[3]and K(b5[s[3]])or''),420,19)end
e=e+#a.w*27+8
c.btn(8,O(e,600),464,54,f('¿DIKŸ'),L(function()local al=#a.w-bP(a.at,a.w);Q(al==1 and 1 or 0,al==1 and f('˙€dDIÕINRMH˙DM…CB+[….')or f('–ßN‹ L·ACÚÕPBFGW.'))end))
end
A.lock={name={'–ó'},at={440,67}}R.add('lock',A.lock.name,{'¿XﬂIT^—ÑKG◊ENHˆ‰=K&≈FB€ˇ¡=KBLN=U.'},{'ˆNSC—ÑKBZTCÁ&1F2 @B3H˜»EL —ÑZ]d[SFWEDM*˚d¸ 1 @B2F˚zd¸ 3 @B4F˚W¸ 5 ByH¿N≈JUÕFB—ÑK¡KO.'},
{'–•XfWQÎJFÛR‰ÃKC—Ñ:RrQH–ëD«CiGUFˇCŒU.'})function A.lock.new(a,ae)local q=2+ae;a.a,a.s,a.on={},{},1
for d=1,q do a.a[d]=3+B(6);a.s[d]=0 end
a.left=q*3+4-ae+(ac.s(3)>=7 and 1 or 0)+(ac.has('pick')and 2 or 0)end
function A.lock.push(a,q)local d=a.on
if a.s[d]==a.a[d]then c.err=f('–≠ZK—ÑKC&≈HˆNSCzd.');return end
a.s[d]=a.s[d]+q;a.left=a.left-1
local ay=true
if a.s[d]>a.a[d]then a.s[d]=0;a.left=a.left-1;a.msg=f('˜”W]@V*—ÑKMFB—ç√EV.')elseif a.s[d]==a.a[d]then a.msg=f('–©¡! –®—ÑK&≈.')else a.msg=nil end
for i=1,#a.a do if a.s[i]~=a.a[i]then ay=false end end
if ay then Q(a.left>=3 and 3 or a.left>=1 and 2 or 1,f('–©PF^B”“H˙›Z.'));return end
if a.left<=0 then Q(0,f('–óAÔı pBUH˙ÏDMItpF“ÈÚ.'));return end
if a.s[d]==a.a[d]then for i=1,#a.a do if a.s[i]~=a.a[i]then a.on=i;break end end end
end
function A.lock.word(a,d)local y=a.a[d]-a.s[d];return y==0 and f('')or y<=2 and f('')or y<=4 and f('')or f('')end
local function dr(q)
local s=E(400/q)for d=1,q do local b=40+(d-0.5)*s;h.box(b-21,138,42,226)end
for j=-1,1,2 do h.ball(240+j*208,134,6,2);h.ball(240+j*208,366,6,2)end
h.shape({60,388,300,384,312,376,320,384,316,392,60,396},2);h.shape({320,380,440,376,462,384,462,396,440,402,320,398},4,1)
h.slope(20,122,440,252,7);h.box(20,122,440,252);h.box(14,116,452,264)end
function A.lock.draw(a,e)local q=#a.a;local s=E(400/q)c.text(16,e-4,f('–•XtDM*')..a.left,400,20)h.show('lock'..q,8,114,471,404,function()dr(q)end)
local I=c.oy;c.oy=0
for d=1,q do
local b=40+E((d-0.5)*s);local ar=a.s[d]==a.a[d]local dI=346-E(a.s[d]*110/(ar and a.a[d]or O(a.a[d]+1,10)))local X=dI-46
local o,cj={},false
for i=0,7 do local u=142+(X-144)*i/7;o[#o+1]=b+(cj and 13 or-13);o[#o+1]=H(u);cj=not cj end;c.g:polyline(o)
if ar then c.ink(b-15,X,30,360-X);c.cut(b-15,234,30,2)else c.cut(b-15,X,30,360-X);for i=0,1 do c.box(b-15+i,X+i,30-i*2,360-X-i*2)end;for i=X+8,352,8 do c.line(b+2,i,b+12,i)end end
if a.on==d and not ar then c.g:polyline({b-8,372,b,364,b+8,372,b-8,372});c.ink(b-2,370,4,12)end
c.hit(b-34,110,68,262,L(function()a.on=d end),'pin '..d)end
for i=0,1 do for b=24,452,12 do c.line(b,234+i,b+7,234+i)end end
c.oy=I
for d=1,q do local b=40+E((d-0.5)*s);if a.on==d then c.box(b-40,394,80,30)end;c.bold(b-42,398,A.lock.word(a,d),84,18,true)end
c.wrap(a.msg or(ac.has('eye')or ac.s(6)>=7)and a.a[a.on]>a.s[a.on]and f('¿M˘fLTeı*DMI')..(a.a[a.on]-a.s[a.on])..'.'or f('–ßNA&o*ıAYELﬂI—Ñ.'),434,444,22,2)
for d,r in ipairs({{'–ß ¬∑ 1'},{'–† ¬∑ 2'},{'˜@◊s3'}})do c.btn(8+(d-1)*156,486,152,76,K(r),L(function()A.lock.push(a,d)end))end
c.btn(8,572,464,56,f('–ë'),L(function()a.quit=1;Q(0,f('ÿœwDMÎB[¡]=O.'))end))
end
A.safe={name={'˜—Ñ'},at={440,67}}R.add('safe',A.safe.name,{'–ëDEYBBƒA&ƒCBUI“=DBLyCW.'},{'¯‡C&ŒO~BH–†+]rŒO]‰¡ÎUT*BBYKÔVCƒEÒÙ]+FC”WFX&MWQFZÏYKYH˜WELZwDMFDyEWtUCﬂ*wZCÓKX.'},
{'–•Xf÷ˇC&ƒwB&ÍH˝@ƒIEZdFTwi›”*ÓG p‰=KerqÙ—Ñ.'})local aS,bF=16,6
function A.safe.new(a,ae)a.left,a.i,a.t,a.bags=16-ae+(ac.has('pick')and 2 or 0),1,{},0;a.a=B(aS)end
local function cE(l,m)local y=V(l-m);return af(y,aS-y)end
A.safe.away=cE
function A.safe.listen(a,d)if a.t[d]then return end
local y=cE(d,a.a);a.left=a.left-1
if y==0 then
a.i=a.i+1;a.t={};a.msg=a.i<=3 and f('–©¡! ˛ƒwL¡Èzı ÓGÃH–òˇSCuıˇCƒ».')
if a.i>3 then a.open=1;a.left=O(1,a.left);a.msg=f('˛ÔIi› H–£eFLÏÓG MW.')else a.a=(a.a+2+B(aS-5))%aS+1 end
return
end
a.t[d]=y==1 and 3 or y<=3 and 2 or y<=5 and 1 or 4
a.msg=({f('–ìFMWQ.'),f('˙¡”[H–ì-√”W.'),f('–óO! ˜Ù]+.'),f('–¢.')})[a.t[d]]
if a.left<=0 then a.msg=nil;Q(0,f('˜ZGRP ∆ÔSF√ŸwNPEzKƒ.'))end
end
function A.safe.take(a)a.bags=a.bags+1;a.left=a.left-1;a.msg=nil
if a.bags>=bF or a.left<=0 then Q(a.bags>=4 and 3 or a.bags>=2 and 2 or 1,a.bags>=bF and f('ˆ=B¡F’CŸ”q˚˝Ap›Ÿ¸.')or f('˜ZG ChP ı·FWALuO^w¡ÈV.'))end
end
local function c7(cr)local b,e=240,294
if cr then
for d=6-cr,5 do local l,m=176+d%3*62,372-E(d/3)*66;h.path({l-8,m-14,l+8,m-14});h.shape({l-22,m+20,l-26,m,l-14,m-20,l-8,m-28,l+8,m-28,l+14,m-20,l+26,m,l+22,m+20},d%2==0 and 3 or 2,1)end
h.lines(128,396,220,24,3);h.box(124,150,228,272)
h.ball(420,284,10,1,26);h.shape({360,128,452,150,452,424,360,444},4);h.box(112,138,252,296)else
h.ball(b,e,12,1);for d=0,3 do local l=d*aI/2+0.4;h.limb(b,e,5,b+ap(l)*46,e+ao(l)*46,4,2);end
h.ball(b,e,56,3);h.ball(b,e,62,2)for d=1,aS do local l=(d-1)/aS*2*aI-aI/2;h.path({b+ap(l)*64,e+ao(l)*64,b+ap(l)*76,e+ao(l)*76})end
h.ball(b,e,80,2);h.ball(b,e,148,2)for d=0,3 do h.ball(d%2==0 and 60 or 420,d<2 and 142 or 446,8,3)end
end
if not cr then h.slope(36,124,408,340,9)end
h.box(36,124,408,340);h.box(28,116,424,354)end
function A.safe.draw(a,e)local I=c.oy
if a.open then
c.bold(16,e-4,f('ˆ=BW*')..a.bags..f('  ')..bF,400,20)
h.show('vault'..a.bags,8,114,471,472,function()c7(bF-a.bags)end)c.wrap(a.msg or f('˛E÷XAÓGAX*')..a.left..'.',462,444,24,2)c.btn(8,516,464,70,f('ˆﬂIwsXtDMI')..a.left,L(A.safe.take))
c.btn(8,594,464,60,f('–•QSFX'),L(function()Q(a.bags>=4 and 3 or a.bags>=2 and 2 or a.bags==1 and 1 or 0,a.bags>0 and f('˛ÔIp›BA÷H–£G]T +ÁƒMF√jŸ.')or f('˙›”FLiPBBp›”H–≠Â.'))end))
return
end
c.text(16,e-4,f('–ß ')..a.i..f('  3 sLZw')..a.left,400,20)h.show('safe',8,114,471,472,function()c7()end)c.oy=0
for d=1,aS do
local l=(d-1)/aS*2*aI-aI/2;local b,u=H(240+ap(l)*114),H(294+ao(l)*114)
local r=a.t[d]if r then
c.cut(b-17,u-15,34,30)if r==4 then c.ink(b-3,u-3,6,6)else for i=1,r do for j=0,1 do local o={};for v=-3,3 do o[#o+1]=H(b-12+ap(v*0.3)*(i*8+j));o[#o+1]=H(u+ao(v*0.3)*(i*8+j))end;c.g:polyline(o)end end;c.ink(b-14,u-2,4,4)end
else c.text(b-18,u-10,tostring(d*5),36,18,true)end
c.hit(b-21,u-21,42,42,L(function()A.safe.listen(a,d)end),'mark '..d)end
c.oy=I
c.wrap(a.msg or f('¿@SCEBzS*YSC&ıCŒO.'),462,444,24,2)c.btn(8,594,464,60,f('–£FLÏ'),L(function()a.quit=1;Q(0,f('˜—Ñ DMÎBh.'))end))
end
A.shelf={name={'–õ'},at={440,67}}R.add('shelf',A.shelf.name,{'ˆﬂIr@Wt√L+GCB“BtÔHˆÈ¡VFqÔ.'},
{'¯‡C&Òuıı UÂH˙R FX€ YHÿoefUÍFWZ›CRSFDP Bp›eıK÷H¯ L]YƒVF√€Œ‘uıˇ*L¡FLÓK@B÷N¡ﬁH–úUAi¡KÁ&BX.'},
{'ÿhRZG^J:RX N‹ ·ÓH–ß]+GC+·F].'})local bJ={{'......','.##.#.','......','.#.##.','......','..D...'},{'......','.#.##.','......','.##.#.','......','...D..'}}
local b7={{{''},1},{{' —Ñ'},2},{{''},3},{{''},5}}local function bB(a,b,e)local v=bJ[a.m][e];return not v or b<1 or b>6 or v:sub(b,b)=='#'or e==6 and v:sub(b,b)~='D'end
local function da(w)w=(w-1)%18+1;if w<=5 then return w,1 elseif w<=9 then return 6,w-5 elseif w<=14 then return 6-(w-10),5 else return 1,5-(w-15)end end
local function bZ(a)local b,e=da(a.o);local x,p=da(a.o+a.d);local bo,bp=x-b,p-e;local aa={}if a.blind==0 then for d=1,3+a.seen do local l,m=b+bo*d,e+bp*d;if bB(a,l,m)or m>5 then break end;aa[l*10+m]=true end end
return aa,b,e,bo,bp
end
local function c5(a)
if a.blind>0 then a.blind=a.blind-1 elseif a.nx==1 then a.o=(a.o+a.d-1)%18+1 elseif a.nx==3 then a.d=-a.d end
local v=B(100);a.nx=v<=6+a.lv*4 and 3 or v<=16+a.lv*6 and 2 or 1
end
A.shelf.sees,A.shelf.wall,A.shelf.THING=bZ,bB,b7
function A.shelf.new(a,ae)a.lv,a.m,a.o,a.d,a.nx,a.blind,a.g,a.bag,a.sum,a.seen,a.coin,a.n=ae,B(2),5+B(3),1,1,0,{},0,0,0,2+(ac.has('soft')and 1 or 0),0
a.x,a.y=bJ[a.m][6]:find('D'),6
local cZ,cL={13,33,43,63,23,53},{11,61,31,41,21,51}for d=1,2 do a.g[table.remove(cZ,B(#cZ))]=d end
for d=3,4 do a.g[table.remove(cL,B(#cL))]=d end
end
local function c4(a)local p,b,e=bZ(a)if a.y==6 or not(p[a.x*10+a.y]or b==a.x and e==a.y)then return end
if ac.hit(aj(6+(ac.s(3)-5)*4+(ac.has('soft')and 12 or 0),0,40))then c.err=f('˙€iP E&erBM EM.');return end
a.seen=a.seen+1;c.err=f('˚–ßZ-√ˇU?¸ ˆfJQoeUC».')
if a.seen>=2 then c.err=nil;Q(0,f('˚–ê ÚI“Ô=]T‡…¸H–õÏp› I&Ú¡F“RÃo.'))end
end
function A.shelf.go(a,l,m)if V(l-a.x)+V(m-a.y)~=1 or bB(a,l,m)then return end
local M,bd,aB=bZ(a)if bd==l and aB==m then c.err=f('–¢]ÓKH–õCjZQﬁ.');return end
a.x,a.y,a.n=l,m,a.n+1
local S=l*10+m;local d=a.g[S]if d then a.g[S]=nil;a.bag=a.bag+1;a.sum=a.sum+b7[d][2];c.err=f('ˆ T‡jÚ*')..K(b7[d][1])..'.'end
if m==6 and a.bag>0 then c.err=nil;Q(a.sum>=9 and a.seen==0 and 3 or a.sum>=5 and 2 or 1,f('˝yWw&ÔBÃFfÌNMBÔI’Hˆ”.'));return end
c5(a);c4(a)
end
local function d2(d,x,p)local b,e=C.P(x,p,13)if d==1 then h.ball(b-2,e-4,1.4);h.ball(b+5,e-3,1.2);h.shape({b-11,e,b+10,e,b+10,e-8,b-11,e-1},2)elseif d==2 then h.lines(b-6,e-11,12,5,2);h.box(b-7,e-16,14,16);h.solid(b-8,e-18,16,2)elseif d==3 then h.path({b,e-11,b,e-16,b,e-11,b+4,e-10});h.ball(b,e-11,7,2);h.shape({b-11,e,b-10,e-14,b,e-23,b+10,e-14,b+11,e},1)
else h.ball(b,e-6,2);h.shape({b-12,e-9,b-9,e-16,b+9,e-16,b+12,e-9},4);h.box(b-12,e-9,24,9)end
C.flat(x-0.27,p-0.27,x+0.27,p+0.27,13,0);C.walls(x-0.27,p-0.27,x+0.27,p+0.27,0,13,{dark=3})end
local function dU(x,p)for d=1,5 do local r=d/6;C.line({x+r,p+0.08,0,x+r,p+0.92,0})end
end
function h.board(s,g,aT)for d=0,s do C.line({d,0,0,d,g,0})end;for d=0,g do C.line({0,d,0,s,d,0})end
local l,m={C.P(0,0,0)},{C.P(s,0,0)};local j={C.P(0,g,0)}h.path({j[1],j[2],j[1],j[2]-aT,l[1],l[2]-aT,m[1],m[2]-aT,m[1],m[2]});h.path({l[1],l[2],l[1],l[2]-aT})
C.hatch(l[1],l[2]-aT,m[1],m[2]-aT,m[1],m[2]-aT+6,l[1],l[2]-aT+6,5)end
function A.shelf.draw(a,e)local dS,bd,aB,bo,bp=bZ(a)c.text(16,e-4,f('ˆ T‡jˇ*')..a.bag..f(' sphf')..a.seen..f('  2'),410,18)
c.bold(16,e+20,a.blind>0 and f('–•€ˇ‘œUFX*')..a.blind or f('–•€Ù·r')..({f('¡ .'),f('LÓK&≈.'),f('¡!')})[a.nx],410,19)
local S='shop'..a.m..a.x..a.y..':'..a.o..a.d..a.blind..a.seen;for d in pairs(a.g)do S=S..','..d end
h.show('shop'..a.n..':'..#S..S:sub(1,22),4,134,475,492,function()local ad={}for m=1,6 do for l=1,6 do local ds=bJ[a.m][m]:sub(l,l)local cP=l*10+m
if l==a.x and m==a.y then ad[#ad+1]={l+m+0.2,1,l,m}end
if l==bd and m==aB then ad[#ad+1]={l+m+0.1,2,l,m}end
if m<6 and ds=='#'then ad[#ad+1]={l+m,3,l,m}elseif a.g[cP]then ad[#ad+1]={l+m,4,l,m,a.g[cP]}end
end end
table.sort(ad,function(o,i)if o[1]~=i[1]then return o[1]>i[1]end;return o[3]>i[3]end)
for M,r in ipairs(ad)do
local x,p=r[3]-0.5,r[4]-0.5;local b,n=C.P(x,p,0)if r[2]==1 then h.man(b,n+5,50,{coat=1,hat='cap'})elseif r[2]==2 then h.man(b,n+5,54,{coat=2,legs=1,belt=true,face=(bo-bp)<0 and-1 or 1,back=bo+bp<0,arms={22,60,-14,46}})elseif r[2]==3 then
for i=0,2 do C.round(x-0.28+i*0.28,p-0.1+i%2*0.2,5,i%2==0 and 4 or 3,34,44+i%2*5)end
C.flat(x-0.44,p-0.4,x+0.44,p+0.4,34,0)for i=1,2 do C.line({x-0.44,p+0.4,i*11,x+0.44,p+0.4,i*11});for j=0,4 do local l,m=C.P(x-0.36+j*0.18,p+0.4,i*11);h.box(l-2,m-6-j%2*2,4,5+j%2*2)end end
C.walls(x-0.44,p-0.4,x+0.44,p+0.4,0,34,{dark=3})else d2(r[5],x,p)end
end
for d in pairs(dS)do dU(E(d/10)-1,d%10-1)end
local y=bJ[a.m][6]:find('D');C.line({y-0.85,5.15,0,y-0.15,5.15,0,y-0.15,5.85,0,y-0.85,5.85,0,y-0.85,5.15,0});for i=1,4 do C.line({y-0.85+i*0.14,5.2,0,y-0.85+i*0.14,5.8,0})end
C.line({y-1,5,0,y-1,6,0,y,6,0,y,5,0})for i=0,2 do local l,m=C.P(1+i*1.8,0,26);local j,t=C.P(2.2+i*1.8,0,26);for v=0,4 do local k,u=l+(j-l)*(v+0.5)/5,m+(t-m)*(v+0.5)/5;h.box(k-3,u-9-v%2*3,6,9+v%2*3)end;h.path({l,m,j,t});h.path({l,m+2,j,t+2})end
for i=0,1 do local l,m=C.P(0,1+i*2.2,20);local j,t=C.P(0,2.3+i*2.2,20);h.path({l,m,j,t,j,t-30,l,m-30,l,m,(l+j)/2,(m+t)/2,(l+j)/2,(m+t)/2-30});h.path({l,m-15,j,t-15})end
h.board(6,5,62)end,{38,23,240,206})local I=c.oy;c.oy=0
for d=1,4 do local l,m=a.x+({1,-1,0,0})[d],a.y+({0,0,1,-1})[d]
if not bB(a,l,m)then local b,u=240+(l-m)*38,206+(l+m-1)*23;c.hit(b-37,u-22,74,44,function(o,i)if o then local k,r=(o-240)/38,(i-206)/23;local j,t=E((k+r)/2)+1,E((r-k)/2)+1;if V(j-a.x)+V(t-a.y)==1 and not bB(a,j,t)then l,m=j,t end end
L(function()A.shelf.go(a,l,m)end)()
end,l..':'..m);if not(l==bd and m==aB)then c.g:polyline({b-30,u,b,u-18,b+30,u,b,u+18,b-30,u})end end
end
c.oy=I
c.text(16,480,f('–†BLTpVFÂAœ◊Ã.'),448,17)c.btn(8,506,228,62,f('–ñ'),L(function()a.n=a.n+1;c5(a);c4(a)end))
c.btn(244,506,228,62,f('–ëGÊœUqs')..a.coin,L(function()if a.coin>0 then a.coin,a.blind,a.n=a.coin-1,3,a.n+1;c.err=f('–úUALQ@IL @[H–•€L¡ ¡ Q.')else c.err=f('–ú=KyCU.')end end))
c.btn(8,576,464,56,f('ˆNÃI¡ B'),L(function()a.quit=1;Q(0,f('ˆRNÃB¡ &LBBÂ@BÍ.'))end))end
R.add('till',A.till.name,{'˛À’qZVF¡]LÂQP]L.'},
{'˜Ôq˘&BWEMH¯‡C&œUfB‡ÍFBK&@[H–ß]hCœUF].'},{'˙Ït’CLKŒFCBﬂ.'})
A.till.at={440,67}local b4={{'1','1'},{'5','5'},{'10','10'},{'25','25'},{'50','50'},{'$1','$1'},{'$2','$2'}}local function cH(b,e,d,v)local I=c.oy
if d>=6 then local s,g=H(v*1.5),H(v*0.85);c.cut(b-s,e-g,s*2,g*2);c.box(b-s,e-g,s*2,g*2);c.box(b-s+4,e-g+4,s*2-8,g*2-8)
if v>16 then for j=-1,1,2 do for i=0,5 do c.line(b+j*(s-8)-3,e-g+10+i*4,b+j*(s-8)+3,e-g+8+i*4)end end end
c.bold(b-s,e-(v>16 and 13 or 9),b4[d][1],s*2,v>16 and 22 or 15,true);return end
for i=0,1 do local o={};for l=0,20 do o[#o+1]=H(b+ap(l*0.31416)*(v-i));o[#o+1]=H(e+ao(l*0.31416)*(v-i)+I)end;c.g:polyline(o)end
if v>16 then
local o={};for l=0,35 do local j=l*aI/18*1;local k=l%2==0 and v-4 or v-1;o[#o+1]=H(b+ap(j)*k);o[#o+1]=H(e+ao(j)*k+I)end;c.g:polyline(o)end
c.bold(b-v,e-(v>16 and 12 or 8),b4[d][1],v*2,v>16 and 21 or 15,true)end
local function dt()for d=0,3 do for i=0,2 do h.box(384+d*17,168+i*13,11,8)end end
h.box(388,132,60,18);h.box(380,126,76,28);h.shape({374,220,380,158,456,158,464,220},2);h.lines(364,222,104,12,3);h.box(364,220,104,16)h.shape({182,236,190,222,226,218,234,236},3);h.path({196,221,200,208,216,206,220,219})h.lines(8,238,464,10,2);h.box(8,236,464,13)
for d=0,5 do h.box(16+d*76,340,68,14)end;h.box(8,334,464,26)end
function A.till.draw(a,e)local df={1,5,10,25,50,100,200}local function cp(q)return'$'..q//100 ..'.'..(q%100<10 and'0'or'')..q%100 end
local i=a.q[a.i];local ab,q=0,#a.put
for M,d in ipairs(a.put)do ab=ab+df[d]end
h.show('till',8,92,471,362,dt)local I=c.oy;c.oy=0
c.Face.who(22,112,1.1,{name='buyer'..i[3],fem=i[3]==1 or i[3]==5,age=({45,12,33,74,38})[i[3]],craftId=9},a.bad>0 and 2 or nil)c.text(146,100,K(ai.BUYER[i[3]]),224,17)c.text(146,130,f('–¶ ')..cp(i[1]),220,21);c.text(146,158,f('˛ ')..cp(i[2]),220,21)
c.text(16,254,f('¯  ')..cp(ab),330,19)for d,w in ipairs(a.put)do cH(30+(d-1)%14*32,304,w,w>=6 and 11 or 10+w)end
c.oy=I
e=352
for d=1,7 do local b,u=8+(d-1)%4*117,e+E((d-1)/4)*88;cH(b+56,u+40,d,d>=6 and 34 or 25+d*3);c.hit(b,u,112,82,L(function()if#a.put<14 then a.put[#a.put+1]=d end end),b4[d][1]..(d<6 and f(' ˘')or''))end
c.btn(359,e+92,113,74,f('–£'),L(function()a.put[#a.put]=nil end))c.btn(8,e+182,464,66,f('˙À’'),L(function()ai.change(a,ab,q)end))if a.note then c.text(16,e+252,a.note,448,17,true)else c.text(16,e+252,f('⁄ÂQPI')..a.i..f('  3'),448,17,true)end
end
local function dB(b,e,k,d,v)local F=k/2;local W,n=b+F,e+k-10
if d==1 then for i=0,4 do h.tree(H(W+({-18,14,-2,-26,26})[i+1]*k/84),H(n-({0,3,14,22,26})[i+1]*k/84),H((34+(v+i)%3*4)*k/84),(v+i)%3>0)end
elseif d==2 then h.tree(H(b+k*0.82),H(e+k*0.62),H(k*0.3));h.water(W,e+F+4,k*0.38,k*0.24)
elseif d==3 then h.house(W-k*0.06,n,k*0.42);if v%2==0 then h.tree(H(b+k*0.86),H(n),H(k*0.34))end;if k>70 then h.house(W+k*0.08,n-k*0.36,k*0.3)end
elseif d==4 then h.hill(W-8,n,k*0.34,k*0.3);h.hill(W+k*0.14,n-k*0.22,k*0.28,k*0.26)
elseif d==5 then for i=0,5 do h.wheat(b+k*(0.22+i%3*0.28),e+k*(0.46+E(i/3)*0.42))end
else for i=0,2 do local l,m=b+k*(0.25+i*0.24),e+k*(0.4+(i+v)%3*0.2);h.path({l-6,m,l-3,m-7,l,m,l+3,m-8,l+6,m})end end
end
R.add('seek',A.seek.name,{'¯BZFAÛRrLMH˙◊KtXV^ U.'},
{'¯SC&UÂFBLSÎŸ”Ïrƒ»*WEdtEYXÍFSRÔFO BF◊jYƒWÒH–¢”Ï1 YS*ˇSCtÒu=^UH˜JOCCŸ”ÍFBUw‰UÎM.'},
{'¿GfWQﬁ*Y¡KZ-√zdH–ß]hC∆F].'})A.seek.at={440,67}function A.seek.draw(a,e)local k=E(460/a.w);local as,X=240-E(k*a.w/2),118
local d3=a.gig==nil and bI.current and(bI.current.roleId==61 or bI.current.roleId==62 or bI.current.roleId==63)a.seed=a.seed or a.x*7+a.y*3+B(50)c.text(16,e-4,f('¿G DM*')..a.left,410,20)h.show('seek'..a.w..':'..a.seed,4,X-2,475,X+a.w*k+2,function()
for m=a.w,1,-1 do for l=1,a.w do local v=(l*11+m*17+l*m*5+a.seed)%12
local d=d3 and(v<7 and 3 or v<10 and 1 or 2)or({1,4,5,3,6,1,5,2,4,6,3,1})[v+1]dB(as+(l-1)*k,X+(m-1)*k,k,d,v)end end
for d=0,a.w do for i=0,a.w*4-1 do h.path({as+d*k,X+i*k/4+3,as+d*k,X+i*k/4+11});h.path({as+i*k/4+3,X+d*k,as+i*k/4+11,X+d*k})end end
end)local I=c.oy;c.oy=0
for m=1,a.w do for l=1,a.w do
local b,u=as+(l-1)*k,X+(m-1)*k;local d=l*10+m;local p=a.t[d]if p then local F=b+E(k/2);local g=u+E(k/2)-24;c.cut(F-22,g-4,44,52);c.box(F-20,g,40,34);c.box(F-18,g+2,36,30);c.ink(F-2,g+34,4,14);c.bold(F-20,g+5,tostring(p),40,23,true)
else c.hit(b,u,k,k,L(function()ai.dig(a,l,m)end),l..':'..m)end
end end
c.oy=I
local T=X-18+a.w*k+12
c.wrap(a.n==0 and f('¯OC”CwNu=*ŸwiÙTUÎy.')or f('–ßƒE&Ÿ”*DyEdtEYXÍ.'),T,444,22,2)
end
R.add('pipes',A.pipes.name,{'¿G≈B”Oı KXAAE“XAJAO.'},{'¯SC&ÂÒFB€LÔ¡ﬁH˝BÒuıÎJ.'},{'–õO~Ò *dZ[H–ß]hCL[GZF].'})
R.add('lathe',A.lathe.name,{'˜ﬂIrpdZBG◊DyWFWEÃV.'},{'–ìz^∆X O‡‘VdFD^MFB÷AIıH˜YMAzFqJNAÓGV.'},{'˜ﬂI”=CP~ƒJS.'})
R.add('order',A.order.name,{'⁄ZÊpT EﬂFtZ]CL.'},{'¿GSCƒFYSC˚ÿLO¸FLZRJCTZBELÂ.'},{'˙BSıH–ë‹ OR‘≈ˇ.'})
R.add('truth',A.truth.name,{'¯BZdF√¡.'},{'˜»AJ“ jLKz rzdH–òˇSCZdFB»AıKÙ]ÒƒFBYSC&=d.'},{'˛CÓoBLH˙OCjZdFBYÓˇ^¡.'})
R.add('purse',A.purse.name,{'ˆÃIWP¡FLÏ∆^ioKtzı ÓGÃ.'},{'ˆ XKEzFBz LZUﬁH⁄Yı’FpLOCL+wBOFWA€jioK&e.'},{'¿X«OC+EEJ:RrLMH–¢Je^Ì¡ J*WP¡wM.'})
R.add('escape',{'¿'},{'¿NB[F+JÎEÔ¡BqDhfBÚP‹H¯A—ç√Ã◊AX.'},{'¯SC&Òuıı UÂ:Rf¡FBJqÃÎBB·Ò[H–ëPCˇhEÙ·H˝≈BLhfUÍFWZ›CK&uıˇ]X*AjDH–óAˇTBRrjSFA·Ò[RSH˙€ioK&UqÚu ÷.'},
{'⁄MƒIt @B·Ò[*[ LKE«[H˛EJUAo˘ÀX.'})local Z={}c.Escape=Z
local U=7
Z.N=U
local function a4(l,m,r)local q=m-l;r=r%(2*q);return r<=q and l+r or m-(r-q),r<q and 1 or-1 end
function Z.light(j,d,r)r=r+j.o[d]if d==1 then r=r%12;if r<3 then return 2+r,2 elseif r<6 then return 5,2+r-3 elseif r<9 then return 5-(r-6),5 else return 2,5-(r-9)end end
return(a4(2,6,r)),j.row
end
function Z.guard(j,r)local b,y=a4(1,U,r+j.o[3]);return b,j.gr,y end
function Z.seen(j,b,e,r)if not j.box[b*10+e]then for d=1,2 do local l,m=Z.light(j,d,r);if V(l-b)+V(m-e)<=1 then return d end end end
local l,m,y=Z.guard(j,r)return m==e and(l==b or l+y==b)and 3 or nil
end
function Z.solve(j)local i,ay,d={{j.x,j.y,j.t,j.up or 0,0}},{},1
while i[d]do
local k=i[d];d=d+1
for y=1,6 do
local b,e,x=k[1]+({1,-1,0,0,0,0})[y],k[2]+({0,0,1,-1,0,0})[y],0
if y==6 then x=k[4]+1 end
if b>=1 and b<=U and e>=1 and e<=U and(y<6 or b==j.gx and e==1)and k[3]+1<=30 then
if x==2 then return k[5]+1 end
local S=((k[3]+1)*100+b*10+e)*2+x
if not ay[S]and not Z.seen(j,b,e,k[3]+1)then ay[S]=true;i[#i+1]={b,e,k[3]+1,x,k[5]+1}end
end
end
end
end
function Z.new()local j
for d=1,40 do
j={x=1+B(2),y=U,t=0,gx=2+B(4),o={B(12),B(8),B(12)},row=2+B(3),gr=3+B(2),box={},left=0+(ac.s(3)>=7 and 1 or 0)+(c.Hero.craftLevel(c.person,24)>=40 and 1 or 0)}
if j.row==j.gr then j.row=j.row==3 and 5 or 3 end
for M=1,7-d//10 do local l,m=B(U),1+B(U-2);j.box[l*10+m]=1 end
if not Z.seen(j,j.x,j.y,0)then local q=Z.solve(j);if q and q>=9 then break end end
c.pause(1)end
return j
end
function Z.go(b,e,ce)local j=c.Prison.e
if not j or j.over then return false end
if not ce and(V(b-j.x)+V(e-j.y)>1 or b<1 or b>U or e<1 or e>U)then return false end
if ce and not(j.x==j.gx and j.y==1)then c.err=f('˜YMA+NSÕIEÔ¡BqDh.');return false end
return G.tx(function()local dD=Z.guard(j,j.t)
local bd,aB=j.x,j.y
j.t=j.t+1;j.x,j.y=b,e;j.say=nil
if ce then j.up=(j.up or 0)+1 else j.up=nil end
if j.up==2 then j.over,j.win=true,true;j.say=f('˝yı·~∆[»ÏA&ﬂIzTH¿EqÓGqE«W^B]V.');return true end
local k=Z.seen(j,b,e,j.t)local n=Z.guard(j,j.t)if aB==j.gr and e==aB and b==dD and n==bd then k=3 end
if k then
if j.left>0 then j.left=j.left-1;j.up=nil;j.say=k==3 and f('–ßÒ[^‰V@ﬁFÌMÎBÃH¿G=»HˆZG^J j∆=¡.')or f('–õ ∆¡ EeHˆfDMBDyFBe]LÔ@HˆZG^J jLÔﬂ.')
else j.over=true;j.say=k==3 and f('˚˝A÷Jƒ?¸ –ßÒ[^d[@ LBÒDhV.')or f('–õ ‰V@ﬁFÔÃÎByCjX@Hÿ“A«Y.')end
elseif j.t>=30 then j.over=true;j.say=f('¯ELNPF’@ W»W &L—ä¡HˆrÚÕSMBLuB[J.')end
return true
end)end
local av,aE,cz,cA=32,19,240,198
local function b3(j)local ad={}local dC,dE,dA=Z.guard(j,j.t)for e=1,U do for b=1,U do
if b==j.x and e==j.y and not(j.over and j.win)then ad[#ad+1]={b+e+0.2,1,b,e}end
if b==dC and e==dE then ad[#ad+1]={b+e+0.1,2,b,e}end
if j.box[b*10+e]then ad[#ad+1]={b+e+(0.3),3,b,e}end
end end
table.sort(ad,function(o,i)if o[1]~=i[1]then return o[1]>i[1]end;return o[3]>i[3]end)for M,r in ipairs(ad)do
local x,p=r[3]-0.5,r[4]-0.5;local b,n=C.P(x,p,0)if r[2]==1 then h.man(b,n-(j.up==1 and 26 or-4)-(j.box[r[3]*10+r[4]]and 4 or 0),42,{coat=4,legs=4,hat='cap',back=true,arms=j.up and{8,100,-8,92}or nil})
elseif r[2]==2 then local y=dA;h.man(b,n+4,48,{coat=1,hat='helm',face=y,belt=true,arms={14,60,-14,46},hold=function(P,z)h.limb(P(16*y),z(48),1,P(20*y),z(104),0.7,1)end})else C.line({x-0.1,p+0.42,0,x-0.1,p+0.42,15});C.flat(x-0.42,p+0.02,x+0.2,p+0.42,15,0);C.walls(x-0.42,p+0.02,x+0.2,p+0.42,0,15,{dark=3});C.flat(x+0.06,p-0.3,x+0.42,p+0.02,22,0);C.walls(x+0.06,p-0.3,x+0.42,p+0.02,0,22,{dark=3})end
end
local aO={}for d=1,2 do local l,m=Z.light(j,d,j.t);aO[d]={l,m}end
local function bk(b,e)for d=1,2 do if V(aO[d][1]-b)+V(aO[d][2]-e)<=1 then return true end end end
for e=1,U do for b=1,U do if bk(b,e)then for i=0,1 do local y=0.03+i*0.04
if not bk(b+1,e)then C.line({b-y,e-1,0,b-y,e,0})end;if not bk(b-1,e)then C.line({b-1+y,e-1,0,b-1+y,e,0})end
if not bk(b,e+1)then C.line({b-1,e-y,0,b,e-y,0})end;if not bk(b,e-1)then C.line({b-1,e-1+y,0,b,e-1+y,0})end
end end end end
for e=1,U do for b=1,U do
local bu=false;for d=1,2 do if V(aO[d][1]-b)+V(aO[d][2]-e)<=1 then bu=true end end
if not bu then for i=0,3 do local r=i/4+0.1;C.line({b-1+r,e-1,0,b-1+r,e,0})end end
end end
local bx,by=C.P(j.gx-0.5,0,0);for i=-1,1 do h.path({bx+i,by,bx+i+2,by-30,bx+i,by-64})end;for i=1,5 do h.path({bx-3,by-i*10,bx+5,by-i*10-2})end
local a5,a6=C.P(0,0,0)h.ball(a5,a6-84,5,2);h.box(a5-16,a6-92,32,20);h.shape({a5-24,a6-92,a5,a6-112,a5+24,a6-92},4);h.lines(a5-12,a6-72,24,80,4);h.box(a5-12,a6-72,24,78)
for d=0,27 do for k=1,2 do local r=d/4;local b,e=C.P(k==1 and r or 0,k==1 and 0 or r,56);h.path({b-3,e-6,b+3,e-1});h.path({b+3,e-6,b-3,e-1})end end
for k=1,2 do for u=1,5 do C.line(k==1 and{0,0,u*9,U,0,u*9}or{0,0,u*9,0,U,u*9});for d=0,13 do local r=(d+u%2*0.5)/2;C.line(k==1 and{r,0,u*9-9,r,0,u*9}or{0,r,u*9-9,0,r,u*9})end end end
h.board(U,U,56)end
local function dv()local j=c.Prison.e
if not j then c.screen='prison';return end
if not j.over and R.gate('escape')then return end
c.header(f('–¢ı«…^['),j.over and(j.win and f('')or f(''))or f('EJUAX*').. 30-j.t)
h.show('yard'..j.t..':'..j.x..j.y..j.o[1]..j.o[2]..j.gx..(j.up or 0)..(j.over and 1 or 0),8,88,471,486,function()b3(j)end,{av,aE,cz,cA})if c.dry then return end
if not j.over then
local I=c.oy;c.oy=0
local function T(b,e)return cz+(b-e)*av,cA+(b+e-1)*aE end
for m=1,U do for l=1,U do if Z.seen(j,l,m,j.t+1)then local b,e=T(l,m);for i=0,1 do c.line(b-9,e-5+i,b+9,e+5+i);c.line(b+9,e-5+i,b-9,e+5+i)end end end end
for d=1,4 do local x,p=j.x+({1,-1,0,0})[d],j.y+({0,0,1,-1})[d]if x>=1 and x<=U and p>=1 and p<=U then local b,e=T(x,p);for i=0,1 do c.g:polyline({b-24+i,e,b,e-14+i,b+24-i,e,b,e+14-i,b-24+i,e})end;c.hit(b-31,e-18,62,36,function()Z.go(x,p)end,x..':'..p)end end
c.oy=I
end
if j.over then c.wrap(j.say,470,444,28,4);c.btn(8,620,464,70,j.win and f('–ëÀw«')or f('–† '),function()c.Prison.escaped(j.win)end);return end
c.wrap(j.say or j.x==j.gx and j.y==1 and f('ˆN¡ÏtzTH˛AXA&DhFÕB jÌ¡KJ.')or f('–†*ÂAœ◊ÃH˝≈*ŸRrK&uıˇ]X.'),478,410,22,3)
R.mark('escape',440,478)c.btn(8,560,464,64,f('¿NÀX'),function()Z.go(j.x,j.y)end)c.btn(8,632,464,64,(j.up==1 and f('–ïˇ¡ !')or f('–õ‹I&Dh')),function()Z.go(j.x,j.y,true)end)
end
G.reg('play',{screens={escape=dv}})R.add('fight',{'–ë'},{'˜MÊÒÚOÏ@BIÚuBLC¡ J+.'},{'¿ELCVF√€ŒU*EYp YK@…^’FzBqzBpˇSH¯A@…^i·C»VF&pˇSqNO]@BD›]’GH–¢¡C’f—äuıKOF‹ =ÁıK .'},
{'˜@fW@ƒ*VTH˜QÎœVF◊‹ Ìp.'})function h.hall(bU)h.show('hall'..bU,8,172,471,432,function()if bU~=2 then
for j=-1,1,2 do local b=240+j*222;h.solid(b-9,206,18,12);for d=0,2 do h.box(b-12,224+d*40,24,16)end;h.lines(b-6,218,12,190,3);h.box(b-6,216,12,194)end
for d=0,2 do local e=230+d*40;h.shape({24,e,240,e+3,456,e,456,e+4,240,e+7,24,e+4},d==1 and 2 or 1)end
end
h.solid(8,410,464,4);for d=0,15 do h.path({8+d*31,432,60+d*24,414})end
local di={'cap','bowler',false,'scarf','cap',false,'top'}for _=0,1 do for d=0,8-_%2 do
local b,u=24+d*54+_%2*27,412-_*44;local q=d*5+_*3
h.man(b,u,128,{coat=q%3==0 and 4 or q%3==1 and 2 or 3,legs=2,hat=di[q%7+1]or nil,fem=q%7==3,face=b<240 and 1 or-1,arms=q%4==0 and{18,104,-14,60}or{12,62,-10,60}})end end
for j=-1,1 do local b=240+j*150;h.ball(b,194,6,2);h.shape({b-24,192,b-8,180,b+8,180,b+24,192},1);for d=-2,2 do h.path({b+d*10,200,b+d*17,216})end end
h.mark({8,172,471,172,471,180,8,180})end)end
end
do
local c=G.V
local E,af,O,H,aj,V=G.math.fl,G.math.min,G.math.max,G.math.round,G.math.clamp,G.math.abs
local f,ai,h,C,R=c.L,c.Hands,c.Pen,c.Iso,c.Rules
local A,Q,L,B=ai.G,ai.finish,ai.act,c.Scene.dice
local function K(p)return f(p[1],p[2])end
local bh={{{'–êKELCt='},{{'ÿdPItUÔFtﬂIÛJ.'},{'–ë~ÓAq«ÍFXfQM.'},{'–¢@Bı VFEJU.'},{'˜dPBLÍFOBB›.'},{'¿IÍYF˘PP.'},{'¯√jLDJM*ƒIYTÃ=.'}},
{3,{'¿i@B]CÛGFw≈.'}},{4,{'˜dPBLÍFOBBWX˘ RX.'}},{5,{'¿INYFZ@IT^h.'}}},
{{'–Æ@FpUÏ~U'},{{'–†X@ﬁÈ1890 XÈÙCPOT.'},{'ˆ ÙI‘L¡ÈW.'},{'ˆ 1908 M SﬁFqE[ÙY˘Q.'},{'ˆ 1914 OÎ&SPO˘.'},{'ˆ 1920 qO Ë@I+.'},{'ˆ 1930 iU@ ÒGMU.'}},
{2,{'ˆ ÙI‘W@ OÔSU.'}},{5,{'ˆ 1920  +I“Ap.'}},{6,{'ˆ 1930 iU@ DyU.'}}},{{'¯ Y~&›'},{{'–†AFL‡&G.'},{'ˆ‹B&F¡ jJ‰.'},{'–ëÛwY˘QFC˘P.'},{'˜ÔqˇÍFOqTJ.'},{'¿o  +ˇw–§F«“.'},{'–ó .'}},
{1,{'–†AFL‡&∆]U.'}},{2,{'ˆ‹B&F¡ ÍP.'}},{3,{'–ëÛwY˘QF˘PRCoY˘Q.'}}},
{{'¿GZW ÷JO~Ep«'},{{'˙›BtLhFÌBﬂIP.'},{'–óAV“^p*Ù.'},{'¿G*[FBKqpJ.'},{'ˆNÎU.'},{'˝JÊ«@BtP¡….'},{'ÿ›Bt·rFC“.'}},
{2,{'–óAV“^p*ﬂY˘Q.'}},{4,{'ˆNMƒICﬂ.'}},{6,{'ÿ›BtZKChFtÕﬂIJ.'}}},{{'¿ '},{{'˝÷ FﬂIU.'},{'–úDI[GYF‹ ﬂh.'},{'¯ U«FCLWe….'},{'ˆ ∆»]XqÌ=AN¡T.'},{'–ëSÎÙ^BÍ.'},{'ˆKyWF+GqY‘‡.'}},
{2,{'–úDI[GYFÎP.'}},{3,{'¯ U«FLWe…RC≈.'}},{4,{'˛e˘À‘YpR@AL.'}}},{{'„ƒOCGX'},{{'˙XRRÙIJ.'},{'¿Ne~ÓÏtÕﬂFL·.'},{'ˆZJÈLhF÷u.'},{'–¢UÈB·A.'},{'˝=YÈ≈IÛJ.'},{'¯ı GX KqÌM.'}},
{2,{'¿Ne~ÓÏtÙIJFL·.'}},{4,{'–¢UÈXY˘ÀJ.'}},{6,{'¯ı GX ÓKtÕ.'}}},
{{'–†˘Kˇ^~Dy['},{{'¯«ÀTDqB.'},{'–óMÊXFL‰Ê&d.'},{'˝ApÍSFLyS.'},{'ˆÊ·r&M]=.'},{'˜ﬂIBÀLÓﬂ.'},{'¿XÀdFEUV.'}},
{2,{'–óMÊXFIjZS.'}},{3,{'˝Ap¡UFLyS.'}},{6,{'¿XÀA·rEeÍ.'}}},{{'˙¡KVVÁÓG'},{{'ÿD@ÈÕﬂIÛJ.'},{'ˆ LVIM ÒFpƒM.'},{'ˆ A÷¡  FpB˘P.'},{'ˆ UC@ ·FX.'},{'ˆ ≈IJP.'},{'ˆ ÙIAM h.'}},
{3,{'ˆ A÷¡  Fj‰e~ED .'}},{4,{'ˆ UC@ ·FXFG¡.'}},{5,{'ˆ B·AVBPEy˘.'}}},
{{'–óˇ'},{{'–ØF–úQ^–òFtJ[].'},{'˛]‰ı ‰^+N.'},{'˜  *&ÁM.'},{'–ßRÃÂFBˇ¡ .'},{'˜÷qOW*&«K‡.'},{'¿XƒM B UP.'}},
{1,{'–ØFLW…^–úQ^–òFq.'}},{3,{'˜  *¡ qh~=KBj».'}},{6,{'¿XƒM B UPFtXV≈.'}}},
{{'ÿÏ&÷UO'},{{'ˆPu ~[.'},{'˝y¡reF¡Œ ZCe.'},{'¿NuO^zSFpO^zS.'},{'–¢œ XF◊G.'},{'¿GÔh &dCrÒÙ+.'},{'˜u +GtB∆Kˇ¡.'}},
{2,{'˝y¡reFX◊ O U.'}},{4,{'–¢œAUFJi‘i”V.'}},{5,{'–ïˇ¡ jLDGhF‹KZG^X.'}}},}ai.DOC=bh
local dh={{'–ë'},{'–Øˇ'},{'–ú'},{'–ë'},{'–ß'},{'–®'}}A.ledger={name={'¯ '},at={440,67}}R.add('ledger',A.ledger.name,{'¯F√jŸF&T+] ¡ Dy.'},
{'˛Âh*X&DGÏLoKrDM…B@BEJ“]»H˜ *ÒSCˇB&LTFtY V^X&DGÏ¡H–úÍ*ﬂIXYW“ BX&LŒTH¯SC&ZF√jŸ.'},
{'˙€∆‡ ∆DﬂFZG^U.'})local function c2(a)local d=a.kind[a.i]a.tip=nil
if d==1 then
local y;repeat y=B(#bh)until y~=a.last;a.last=y
local s=2+B(#bh[y]-2);a.doc,a.wr,a.bad=y,s,bh[y][s][1]
elseif d==2 then
a.num,a.put={},{}local aC={}for i=1,6 do local q=1+B(a.lv==1 and 3 or 4);a.num[i]=q;for M=1,q do aC[#aC+1]=i end end
while#aC>24 do local i=aC[#aC];if a.num[i]>1 then a.num[i]=a.num[i]-1 end;aC[#aC]=nil end
if a.lv==1 then a.put=aC else while#aC>0 do a.put[#a.put+1]=table.remove(aC,B(#aC))end end
a.bad=B(6);a.off=a.num[a.bad]<=1 and 1 or B(2)==1 and 1 or-1
else a.pic,a.dif,a.bad=B(2),B(5),B(6)end
end
function A.ledger.new(a,ae)local l={1,2,3};a.kind={}for d=1,3 do a.kind[d]=table.remove(l,B(#l))end
a.lv,a.i,a.miss,a.z=ae,1,0,a.z;c2(a)
end
local function ca(a,d)return L(function()if d==a.bad then
a.i=a.i+1
if a.i>3 then a.i=3;Q(a.miss==0 and 3 or 2,f('ˆCBYhH˙&AŸT~‰JF√¡ iPB‰S.'))else c.err=f('¯”H˜uıˇ^Dy.');c2(a)end
else a.miss=a.miss+1;c.err=f('–óÕI¡RNV.');if a.miss>=2 then Q(a.i>1 and 1 or 0,f('ˆfƒJ@BÔVH–¢ÚIw.'))end end
end)end
local function aM(d,b,n)
if d==1 then h.path({b-13,n-9,b+13,n-9});h.path({b-13,n-25,b+13,n-25});h.shape({b-10,n,b-14,n-10,b-14,n-24,b-10,n-34,b+10,n-34,b+14,n-24,b+14,n-10,b+10,n},3)elseif d==2 then h.path({b-15,n-15,b+15,n-15});h.path({b-15,n-2,b+15,n-28});h.box(b-16,n-30,32,30)
elseif d==3 then h.shape({b-5,n-27,b-9,n-35,b,n-31,b+9,n-35,b+5,n-27},2);h.path({b-6,n-26,b+6,n-26});h.shape({b-15,n,b-16,n-14,b-5,n-27,b+5,n-27,b+16,n-14,b+15,n},4,1)elseif d==4 then h.solid(b-3,n-39,6,5);h.box(b-6,n-17,12,10);h.shape({b-10,n,b-11,n-20,b-4,n-27,b-4,n-35,b+4,n-35,b+4,n-27,b+11,n-20,b+10,n},3)
elseif d==5 then h.path({b,n-18,b,n-26,b,n-18,b+6,n-16});h.ball(b,n-18,12,2);h.ball(b-8,n-33,4);h.ball(b+8,n-33,4);h.ball(b,n-18,15,3);h.shape({b-12,n,b-8,n-7,b+8,n-7,b+12,n},1)else h.solid(b-10,n-12,20,4);h.shape({b-10,n-4,b-9,n-25,b+9,n-25,b+10,n-4},3);h.ball(b,n-4,18,2,4)end
end
local function dZ(b,e,s,g,bY,aG)local n=e+g-22;local F=b+s/2
if bY==1 then
local P=F-4
if aG~=1 then h.path({P-50,n-26,P-50,n-52,P-34,n-46,P-50,n-41})else h.path({P-50,n-26,P-50,n-52})end
for d=0,aG==2 and 2 or 3 do h.ball(P-30+d*18,n-10,4,2)end
h.shape({P-60,n-22,P+58,n-22,P+46,n,P-46,n},4)
h.solid(P-4,n-56,14,5);if aG==3 then h.solid(P+18,n-52,12,5);h.box(P+18,n-52,12,18)end
h.box(P-4,n-56,14,22)h.lines(P-30,n-34,62,12,4);h.box(P-32,n-34,66,12)local k=aG==4 and-1 or 1
for d=0,2 do h.ball(P+4+k*(8+d*16),n-64-d*4,6+d*2,2,5+d)end
for d=0,aG==5 and 1 or 2 do local o={};for i=0,14 do o[#o+1]=b+14+i*(s-28)/14;o[#o+1]=n+4+d*5+(i%2)*3 end;h.path(o)end
else
local P=F+10
if aG~=1 then h.box(P+12,n-60,8,16)end
h.shape({P-34,n-38,P,n-62,P+34,n-38},4)for d=0,aG==2 and 1 or 2 do h.solid(P-22+d*17,n-30,9,12)end
h.box(P-28,n-38,56,34)h.path({F-60,n-4,F-60,n-18});if aG==3 then h.shape({F-74,n-16,F-60,n-48,F-46,n-16},3)else h.ball(F-60,n-30,15,3)end
h.shape(h.soft({b+8,e+g-12,b+30,n-6,F,n-10,b+s-30,n-4,b+s-8,e+g-12}),2)local l,m=b+s-36,e+30
h.ball(l,m,8,2);for d=0,aG==4 and 6 or 7 do local j=d*math.pi/4;h.path({l+math.cos(j)*12,m+math.sin(j)*12,l+math.cos(j)*19,m+math.sin(j)*19})end
for d=0,aG==5 and 0 or 1 do local x,p=b+30+d*26,e+26+d*10;h.path({x-8,p-4,x-4,p-7,x,p,x+4,p-7,x+8,p-4})end
end
h.path({b+7,e+7,b+s-7,e+7,b+s-7,e+g-7,b+7,e+g-7,b+7,e+7})local o={};local function bO(aY,a_,bC,bD,q)for d=0,q-1 do for i=0,1 do local r=(d+i/2)/q;local I=i==0 and 0 or 3;o[#o+1]=aY+(bC-aY)*r+(a_==bD and 0 or(aY>F and-I or I));o[#o+1]=a_+(bD-a_)*r+(aY==bC and 0 or(a_>e+g/2 and-I or I))end end end
bO(b,e,b+s,e,18);bO(b+s,e,b+s,e+g,11);h.path(o);local j={o[#o-1],o[#o]};o={}bO(b+s,e+g,b,e+g,18);bO(b,e+g,b,e,11);o[#o+1]=b;o[#o+1]=e;h.path(o)end
function A.ledger.draw(a,e)local d=a.kind[a.i]c.text(16,e-4,f('˜ ')..a.i..f('  3 s∆‡t')..a.miss..f('  2'),410,19)
local I=c.oy
if d==1 then
local y=bh[a.doc];c.oy=0
h.show('desk',8,122,471,640,function()h.shape({36,118,36,142,44,146,50,140,50,124},2)h.shape({440,126,440,158,468,158},4);h.shape({12,126,440,126,468,158,468,636,12,636},2)end)c.bold(60,134,K(y[1]),370,23);c.line(28,172,452,172)
for i=1,6 do local aD=176+(i-1)*75
c.text(26,aD+12,i..'.',30,20);c.wrapAt(K(i==a.bad and y[a.wr][2]or y[2][i]),60,aD+12,392,26,2)if i<6 then c.line(28,aD+74,452,aD+74)end
c.hit(12,aD,456,74,ca(a,i),'line')end
elseif d==2 then
c.text(16,e+18,f('˜ÔCLBrY V.'),410,18)
c.oy=0
local S='store';for M,p in ipairs(a.put)do S=S..p end
h.show(S,8,134,471,400,function()for v=0,2 do local n=208+v*84
for i=1,8 do local p=a.put[v*8+i];if p then aM(p,54+(i-1)*53,n)end end
h.lines(20,n,440,7,3);h.box(20,n,440,7)end
for j=0,1 do h.box(12+j*446,140,10,256)end
h.slope(22,142,436,250,34)end)for i=1,6 do local b,u=8+(i-1)%2*236,412+E((i-1)/2)*76
c.box(b,u,228,70);c.text(b+12,u+24,K(dh[i]),130,21);c.bold(b+150,u+18,tostring(a.num[i]+(i==a.bad and a.off or 0)),66,30,true)c.hit(b,u,228,70,ca(a,i),'line')
end
else
c.text(16,e+18,f('¿ﬂIYÓˇ BX&LŒTH˝T?'),410,18)c.oy=0
h.show('stamps'..a.pic..a.dif..a.bad,4,136,475,620,function()for i=1,6 do dZ(12+(i-1)%2*232,142+E((i-1)/2)*160,222,146,a.pic,i==a.bad and a.dif or nil)end end)
for i=1,6 do c.hit(12+(i-1)%2*232,142+E((i-1)/2)*160,222,146,ca(a,i),'line')end
end
c.oy=I
end
A.scale.at={440,67}R.add('scale',A.scale.name,{'˙NÊÃ…RrLGTFBJp.'},{'⁄GwK&[^·HˆOqCWGB* [^~»SÎwLGqBLœ‘F J[R‰¡KY∆H¯SC&ı ˇ¡ JFB&Ô¡ﬁÈWGÂ.'},
{'ˆÕfpNBGV:RH–ß]MCK«˘ŸF]CTD[.'})local b8,cD={22,27,33,40},{24,31,39,48}local function dc(b,n,d,k)local s,g=b8[d]*k/2,cD[d]*k;local q=s*0.4
h.box(b-s*0.62,n-g*0.5,s*1.24,g*0.36)h.shape({b-s,n,b-s,n-g*0.58,b-q,n-g*0.68,b-q*0.7,n-g*0.8,b+q*0.7,n-g*0.8,b+q,n-g*0.68,b+s,n-g*0.58,b+s,n},1)h.ball(b,n-g*0.9,q,1,g*0.12)end
function A.scale.draw(a,e)if not a.l then a.l,a.r={},{};for d=1,#a.w do a.l[d],a.r[d]=a.at and a.at[d]==-1 or false,a.at and a.at[d]==1 or false end;a.at=nil end
local bW,ab=a.need[a.i],0
for d,s in ipairs(a.w)do ab=ab+(a.r[d]and s or 0)-(a.l[d]and s or 0)end
c.bold(16,e-6,f('¿ ')..a.i..f('  3: ')..K(ai.DRUG[a.drug[a.i]])..', '..bW..f(' '),410,22)local y=ab-bW;local aX=y==0 and 0 or aj(y*2,-24,24);if y~=0 and V(aX)<6 then aX=y>0 and 6 or-6 end
local I=c.oy;c.oy=0
local S,b_='scale'..aX..':'..bW,{}local function bX(k)return k<0 and 112 or 368,298+k*aX end
for k=-1,1,2 do
local b,n=bX(k);local bz=k<0 and a.l or a.r;local T=b-(k<0 and 26 or 74)for d=1,#a.w do if bz[d]then S=S..(k<0 and'l'or'r')..d;b_[#b_+1]={T+b8[d]/2,n,d};T=T+b8[d]+3 end end
end
h.show(S,8,122,471,432,function()for M,r in ipairs(b_)do dc(r[1],r[2],r[3],1)end
do local b,n=bX(-1);local g=14+af(bW,40)*0.5;for i=0,6 do h.path({b-72+i*6,n-3-i%3*3,b-71+i*6,n-3-i%3*3})end;h.shape(h.soft({b-80,n,b-62,n-g*0.7,b-54,n-g,b-46,n-g*0.8,b-30,n}),2)end
for k=-1,1,2 do local b,n=bX(k)h.shape({b-88,n,b+88,n,b+88,n+4,b-88,n+4},2)h.shape(h.soft({b-84,n+4,b+84,n+4,b+50,n+24,b-50,n+24}),3)h.ball(b,n+25,5)end
h.path({240,168,240-aX*1.1,246});h.ball(240,168,9,2);h.ball(240,168,14,3)for i=-4,4 do local j=i*0.1;h.path({240+math.sin(j)*82,168+math.cos(j)*82,240+math.sin(j)*(i==0 and 98 or 91),168+math.cos(j)*(i==0 and 98 or 91)})end
for k=-1,1,2 do local b,n=bX(k);local a0=168+k*aX
h.ball(b,a0,6,2)h.shape({240,160,240+k*60,160+k*aX*0.45,b,a0-4,b,a0+4,240+k*60,174+k*aX*0.45,240,178},3)for i=-1,1 do local cK=b+i*80;local q=10;for j=0,q-1,2 do h.path({b+(cK-b)*j/q,a0+6+(n-a0-6)*j/q,b+(cK-b)*(j+1.2)/q,a0+6+(n-a0-6)*(j+1.2)/q})end end
end
h.ball(240,148,7);h.shape({234,160,246,160,249,372,231,372},3);h.box(224,366,32,8);h.box(216,374,48,8)h.ball(240,402,4);h.box(196,390,88,24);h.lines(168,382,144,40,4);h.box(166,382,148,40)h.limb(66,352,4,88,388,6,2);h.shape({42,378,98,378,90,414,98,422,42,422,50,414},3)
for i=0,2 do local b=366+i*34;h.solid(b-5,360+i%2*8,10,6);h.box(b-9,392,18,14);h.shape({b-13,422,b-13,382+i%2*6,b-5,374+i%2*6,b-5,366+i%2*8,b+5,366+i%2*8,b+5,374+i%2*6,b+13,382+i%2*6,b+13,422},i==1 and 4 or 3)end
h.lines(8,422,463,8,3);h.path({8,422,471,422})
end)for M,r in ipairs(b_)do local d=r[3];c.bold(r[1]-20,r[2]-cD[d]*0.32-8,tostring(a.w[d]),40,d==1 and 12 or 14,true)end
c.text(8,436,y==0 and f('ˆÕfpNBGV.')or y<0 and f('–õe~·AP.')or f('¿Je~·AP.'),464,19,true)
local q=#a.w;local N=E(224/q)h.show('weights'..q,8,486,471,560,function()for k=0,1 do for d=1,q do dc(8+k*236+(d-0.5)*N,552,d,1.15)end end end)for k=0,1 do local bz=k==0 and a.l or a.r;local as=8+k*236
c.text(as,462,k==0 and f('˝ ')or f('¯'),228,17,true)
for d,s in ipairs(a.w)do local b=as+(d-1)*N+2
if bz[d]then c.cut(b,486,N-4,70);c.text(b,512,f(' '),N-4,13,true)end
c.box(b,484,N-4,108);c.bold(b,562,s..f(' '),N-4,19,true)c.hit(b,484,N-4,108,L(function()bz[d]=not bz[d]end),(k==0 and'left 'or'right ')..d)
end
end
c.btn(8,604,464,62,f('ˆÀtDÂ'),L(function()a.miss=a.miss+V(y);a.i=a.i+1;for d=1,q do a.l[d],a.r[d]=false,false end
if a.i>3 then
a.i=3
if a.miss==0 then Q(3,f('⁄GRP PFG…^BdÍ^G◊YDyWFYWEYƒV.'))
elseif a.miss<=2 then Q(2,f('–ß-IjE«˘H–ëyVR+GP -IL.'))elseif a.miss<=7 then Q(1,f('¿o»IYÀ—ç√˚«ıˇ¸.'))
else Q(0,f('⁄GRÃÈDH–ëG^UFQEyV^jP Á“S.'))end
end
end))c.oy=I
end
R.add('field',A.field.name,{'¿GBC[X…CUÍFB&XqjDte.'},
{'–†BLTpVFÂAœ◊ÃHˆ LC“ÒÍ^ ¡FAeB‰ıÎGHˆ dËCKLZ“CˇÍH¯QC&uˇı UÂRJˇ‘&H˛NFz B+A÷Xﬂ.'},
{'¿GB¡*dZ[H–ß]hC[JˇMƒF]HÿBt:RNOÕI@B‰CŸ.'})local av,aE=46,32
function A.field.draw(a,e)
local aU=c.Jobs.current and c.Jobs.current.craftId==8 or a.gig~=nil
c.text(16,e-4,f('¿ ')..#a.p..f('  ')..a.all..f(' sdtYp ')..a.back,410,18)local bL,bM=240+(a.h-a.w)*E(av/2),176
local b0={};for d,w in ipairs(a.p)do b0[w]=d end
local cO=a.p[#a.p]local S=(aU and'f'or's')..a.w..a.h..a.best[1]..a.best[#a.best]..':'..table.concat(a.p,'.')local function aZ(w)return(w-1)%a.w,E((w-1)/a.w)end
h.show(S,4,116,475,520,function()local ax={};for w=1,a.w*a.h do ax[w]=w end
table.sort(ax,function(l,m)local x,p=aZ(l);local k,r=aZ(m);if x+p~=k+r then return x+p>k+r end;return l>m end)
for M,w in ipairs(ax)do
local x,p=aZ(w);local b,n=C.P(x+0.5,p+0.5,0);local v=(x*7+p*13+a.best[1])%11
if w==cO then h.man(b,n+8,56,{coat=1,hat=aU and'bowler'or'cap',legs=2})elseif a.free[w]==1 and not b0[w]then
if aU then for l=2,0,-1 do for m=2,0,-1 do local k,r=C.P(x+0.2+l*0.3,p+0.2+m*0.3,0);h.wheat(k,r+4)end end
else h.path({b-4,n-23,b+4,n-23});h.shape({b-8,n-14,b-8,n-27,b-4,n-31,b+4,n-31,b+8,n-27,b+8,n-14},3);h.solid(b-1,n-14,3,14)end
elseif a.free[w]==0 then
if not aU and v%4~=3 then
local u=24+v%3*9
if v%2==0 then C.gable(x+0.14,p+0.14,x+0.86,p+0.86,u,18,v%4==0 and'v'or'u')else C.hip(x+0.14,p+0.14,x+0.86,p+0.86,u,16)end
C.walls(x+0.14,p+0.14,x+0.86,p+0.86,0,u,{nl=3,nr=0,fl=u>30 and 2 or 1,w=3,dark=3})elseif v%3==0 then
for i=0,2 do local k,r=C.P(x+0.2+i*0.1,p+0.86-i*0.04,0);h.path({k-2,r,k-3,r-10,k,r,k+2,r-12})end
h.water(b,n,av*0.62,aE*0.6)else for M,i in ipairs({{0.66,0.66,40},{0.75,0.28,34},{0.28,0.72,36},{0.3,0.3,42}})do C.tree(x+i[1],p+i[2],i[3]+v%3*3,(v+i[3])%4~=0)end end
end
end
for d,w in ipairs(a.p)do
local x,p=aZ(w);x,p=x+0.5,p+0.5
local l,m=a.p[d-1],a.p[d+1];local a1,bb,a2,bc
if l then local k,r=aZ(l);a1,bb=x-0.5-k,p-0.5-r end
if m then local k,r=aZ(m);a2,bc=k-x+0.5,r-p+0.5 end
if not a1 then a1,bb=a2 or 1,bc or 0 end;if not a2 then a2,bc=a1,bb end
for i=-2,2 do if aU or V(i)==2 then
local r=i*(aU and 0.18 or 0.12);local cX,cU,cY,cV=-bb*r,a1*r,-bc*r,a2*r
local a4=a1~=a2 or bb~=bc
C.line({x+cX-a1*(l and 0.5 or 0.1),p+cU-bb*(l and 0.5 or 0.1),0,x+cX+(a4 and cY or 0),p+cU+(a4 and cV or 0),0,x+cY+a2*(m and 0.5 or 0.1),p+cV+bc*(m and 0.5 or 0.1),0})
end end
if not aU then C.line({x-0.08,p,0,x+0.08,p,0})end
end
for d=0,a.w do for i=0,a.h*3-1 do C.line({d,i/3+0.08,0,d,i/3+0.25,0})end end
for d=0,a.h do for i=0,a.w*3-1 do C.line({i/3+0.08,d,0,i/3+0.25,d,0})end end
C.line({0,a.h,0,0,0,0,a.w,0,0})C.walls(0,0,a.w,a.h,-14,0,{dark=3})
end,{av,aE,bL,bM})local I=c.oy;c.oy=0
local function cM(w)return L(function()ai.pass(a,w,b0,aU)end)end
c.hit(bL-a.h*av,bM,(a.w+a.h)*av,(a.w+a.h)*aE,function(b,u)if not b then return end
local o,i=(b-bL)/av,(u-bM)/aE;local l,m=E((o+i)/2),E((i-o)/2)if l>=0 and l<a.w and m>=0 and m<a.h and a.free[1+l+m*a.w]==1 then cM(1+l+m*a.w)()end
end,'board')for w=1,a.w*a.h do if a.free[w]==1 then
local x,p=aZ(w);local b,u=bL+(x-p)*av,bM+(x+p+1)*aE
c.hit(b-E(av/2),u-aE/2,av,aE,cM(w),'cell')local l,m=aZ(cO);if not b0[w]and V(l-x)+V(m-p)==1 then for i=0,1 do c.g:polyline({b-34+i,u,b,u-24+i,b+34-i,u,b,u+24-i,b-34+i,u})end end
end end
c.oy=I
c.btn(8,560,464,60,f('˙‰ÊŸ'),L(function()Q(a.all-#a.p<=2 and 1 or 0,f('˙DMIU*')..a.all-#a.p..'. '..f('ÿATF√—ç√p‡V.'))end))
end
A.load.at={440,67}R.add('load',A.load.name,{'–£‹BCˇBATpVCƒE«Ò.'},{'¯SC&ˇFBR‰=K&PH¯SC&=Á&PFBRN¡ﬁRE[H–ëyCuPAPAjN¡FL—çZqLJCˇBŸFZÈT+]«CLBj‰MI≈.'},
{'–£»@ƒIt«*≈ˇH⁄Y+@Î”O^«*Ò¡H–ß√DMILC=dF‹Kz.'})function A.load.new(a,ae)a.trips,a.trip,a.w,a.on=ae==1 and 2 or 3,1,{},{}
a.cap=70+B(6)*5;local dY=({4,2,1})[ae]or 2
local ax={}for M=1,a.trips do
local q=2+B(2);local al=a.cap-B(dY)+1
for d=q,2,-1 do local l=O(8,af(al-8*(d-1),H(al/d*(60+B(80))/100)));ax[#ax+1]=l;al=al-l end
ax[#ax+1]=al
end
while#ax>0 do a.w[#a.w+1]=table.remove(ax,B(#ax));a.on[#a.w]=0 end
end
local function du(b,n,k)local F=k/2;local j=O(4,H(k*0.12))h.box(b-k*0.3,n-k*0.66,k*0.6,k*0.32)h.path({b-F+j,n-j,b+F-j,n-k+j});h.path({b-F+j+5,n-j,b+F-j,n-k+j+5})
for d=1,3 do h.path({b-F+j+(k-2*j)*d/4,n-j,b-F+j+(k-2*j)*d/4,n-k+j})end
h.path({b-F+j,n-j,b+F-j,n-j,b+F-j,n-k+j,b-F+j,n-k+j,b-F+j,n-j})h.box(b-F,n-k,k,k)end
local function dd(b,e,v)h.ball(b,e,5)for d=0,9 do local l=d*math.pi/5;for i=-1,1,2 do h.path({b+math.cos(l+i*0.25)*6,e+math.sin(l+i*0.25)*6,b+math.cos(l+i*0.05)*(v-6),e+math.sin(l+i*0.05)*(v-6)})end end
for i=5,7 do local o=h.oval(b,e,v-i,v-i,30);o[#o+1]=o[1];o[#o+1]=o[2];h.path(o)end
h.ball(b,e,v,2)end
function A.load.draw(a,e)local ci=E(O(0,c.Odds.s(1)-5)/2)+(c.Odds.has('pack')and 2 or 0);local cG=a.cap+ci
local ab,al,a3=0,0,{}for d=1,#a.w do if a.on[d]==1 then ab=ab+a.w[d]elseif a.on[d]==0 then al=al+1 end end
c.bold(16,e-6,a.trip>a.trips and f('–õ ')or f('–† ')..a.trip..f('  ')..a.trips,190,22)c.bold(200,e-6,ab..f('  ')..cG..f(' '),220,22)c.text(16,e+20,(al>0 and f('ˆE[CˇW*')..al or f('˛[ DFiJ.'))..(ci>0 and f(' ¬∑Rf@…FuPRC&')..ci or''),410,17)
local I=c.oy;c.oy=0
local function c3(s)return 34+E(s*0.72)end
local b,_,cc=74,0,{}local S='load'for d=1,#a.w do S=S..a.on[d]..a.w[d];if a.on[d]==1 then local k=c3(a.w[d])if _==0 and b+k>410 then _,b=1,74 end
local n=290
if _==1 then for M,m in ipairs(cc)do if m[1]<b+k and m[1]+m[2]>b then n=af(n,290-m[2])end end else cc[#cc+1]={b,k}end
a3[#a3+1]={b+k/2,n,k,d};b=b+k+3
elseif a.on[d]==0 then a3[#a3+1]={8+((d-1)%6+0.5)*77,476+E((d-1)/6)*88,c3(a.w[d]),d}end end
h.show(S,4,128,475,572,function()table.sort(a3,function(l,m)if l[2]~=m[2]then return l[2]<m[2]end;return l[4]<m[4]end)
for M,r in ipairs(a3)do du(r[1],r[2],r[3])end
dd(134,334,42);dd(350,334,42)for i=0,1 do h.box(64+i*350,246,8,46)end
h.lines(62,292,362,12,4);h.box(60,290,366,16);h.box(96,306,292,8)h.shape({426,294,470,338,466,342,424,304},2)h.lamp(34,374,150)
h.path({180,376,180,190,300,190,300,376});for d=0,5 do h.lines(184,194+d*30,112,27,9)end;h.mark({180,376,180,190,300,190,300,376})for d=0,18 do h.path({6+d*26,166,6+d*26,376})end
h.lines(4,134,471,30,5);h.box(4,164,471,6)h.path({4,376,475,376})
for v=0,6 do for d=0,11 do local l,m=14+d*40+v%2*20,392+v*27;h.path({l-9,m+2,l-4,m,l+5,m,l+9,m+2})end end
end)for M,r in ipairs(a3)do local d,k=r[4],r[3]c.bold(r[1]-k/2,r[2]-k*0.5-(k>50 and 10 or 8),tostring(a.w[d]),k,k>50 and 18 or 14,true)local s=a.on[d]==1 and k or 76;local g=a.on[d]==1 and k or 86
c.hit(r[1]-s/2,r[2]-g,s,g,L(function()if a.on[d]==1 then a.on[d]=0 elseif ab+a.w[d]>cG then c.err=f('˙Iu«’ıˇCoÃ *‘')..ab+a.w[d]..f(' .')else a.on[d]=1 end
end),(a.on[d]==1 and'off 'or'crate ')..d)
end
c.oy=I
c.btn(8,562,464,62,f('˙JÊP'),L(function()if ab==0 then c.err=f('ˆÊ[ »IiTM.');return end
for d=1,#a.w do if a.on[d]==1 then a.on[d]=2 end end
a.trip=a.trip+1
if al==0 then Q(a.trip-1<=a.trips and 3 or ab<=a.cap/2 and 2 or 1,a.trip-1<=a.trips and f('˛[ DFiIŸ˘H–•€ÚÕSM ˇBefByALM zÂ.')or f('–£‹B¡F◊»IpLOA”O^«.'))
elseif a.trip>a.trips+1 then Q(al<=2 and 1 or 0,f('˙DMIˇW*')..al..f('H¯AO CKÓG BYU.'))elseif a.trip>a.trips then c.err=f('–†fW@ƒH–£d[@B»Iˇ¡ &X.')end
end))end
A.dx.at={440,67}R.add('dx',A.dx.name,{'ˆÀyVÁBYÀy‹.'},{'–ëyV^MUﬁFfJeUC@BQoeUH˝^i‘’¡KX€ÌYFB€L’‘tpƒHˆ∆ÒtMH˜J[Owd[SFTÍCÌYBqTW^y‹OH˝AL¡FYSC˚⁄‰ÊV¸.'},
{'˛V ‰KX€JH–ß]hCLY+@I[∆ÒFRC‡DND[.'})local cv={{'˛ '},{'–ò '},{'–ìCyK[?'},{'ˆ¡ '},{'˜ ˚¸'},{'–ß√fP?'}}
local dm={{{'˛H„CA—ç√= jJ”.'},{'˜SFDS? –≠√jF—ç√Ão.'},{'˙◊qh~rUDAjtŸKDS.'}},
{{'–•yX…^TWH–Ø dFTUﬁFÒP.'},{'–©WVH–ò ZFVd?'},{'–ìJOwC∆SÎYz.'}},{{'¯H–©W◊ZW.'},{'–ê! ˆKFJeFTw[.'},{'¿X »WF√d¡wS.'}},
{{'–ê ÷J◊ÚP¡?'},{'–úY~TT-ZH–≠√w+ı?'},{'–ëuYFﬁÈh.'}},{{'–ê--H–úqBGÛ.'},{'–ê-..HH–ìiÀyV.'},{'–ê..H–¢]√P]ƒM.'}},
{{'˝RÙ*ˇFTAB¡Í.'},{'ˆNAoH˝J“FtJÂ.'},{'˙BoH–ëyCOÛÁjUﬁ.'}},
}local bK={{{'zI‰'},{'oÈz'},{'  ˘'}},{{' '},{' '},{' '}},{{' '},{'y◊Je'},{'y◊L »W'}},
{{'GItV'},{''},{'MEPp'}},{{'dE÷V'},{'dEJV'},{' ¡'}},{{'≈ TRÙ'},{' '},{'≈ XBo'}},
}local dl={{{'˛ZFh~U^hI√tF√t∆z.'},{'–ßıFTıFÒuBSıK.'}},{{'–ñ[F+ZH–¢]√PIı.'},{'¯IjMFŒ BM [.'}},
{{'˜@ UH¯AZG^—çŸ LO‡ıItAÌ¡‡.'},{'¯ÛÁjySF◊T-√‹.'}},}local dn={1,1,1,2,2,3,2,3,3,1}function A.dx.draw(a,e)
local cQ=ai.ILL[a.ill];a.who=a.who or B(900)local ay={};for M,k in ipairs(a.seen)do ay[k]=true end
local ct=a.max-#a.seen
c.text(16,e-4,ct>0 and f('–ú◊∆Êˇ¡*')..ct or f('ˆ∆fW@ƒFLA«Q.'),410,19)
local I=c.oy;c.oy=0
h.show('office',8,116,471,322,function()h.mark(h.oval(113,226,76,94,24));h.mark({18,326,36,300,80,288,146,288,190,300,206,326})h.shape({206,168,190,184,206,186},2);h.shape(h.soft({204,124,464,124,464,232,204,232},2),2)
for d=0,2 do aM(4,336+d*27,300)end
h.path({226,296,262,288});for d=0,2 do h.path({232,292+d*3,270,284+d*3})end;h.shape({214,300,226,278,288,278,282,300},2)h.solid(298,290,14,10);h.path({306,290,318,264})h.lines(200,302,271,5,2);h.box(198,300,276,8);h.slope(206,308,264,14,8)
for v=0,4 do for d=0,v do local l=11-v*1.6;h.solid(440-(v*(l+4))/2+d*(l+4)-l/2,242+v*10,l,O(3,l*0.7))end end;h.box(410,236,58,62)h.path({8,320,200,320});h.path({18,320,18,124,190,124,190,320});h.path({104,124,104,320})for v=0,2 do local n=178+v*62;for d=0,4 do aM(d%3==1 and 5 or 4,36+d*33,n)end;h.box(18,n,172,4)end
end)c.rest()c.Face.who(22,136,1.82,{name='patient '..a.who,fem=a.who%2==0,age=22+a.who%52,craftId=11+a.who%9},2)c.cut(0,322,480,26);c.ink(8,322,464,2)local bt=a.seen[#a.seen]local cT=a.name and f('¯q√ŸF+Z? –ì[SCœF~.')or bt and K(dm[bt][cQ[bt+1]])or K(dl[dn[a.ill]][a.who%2+1])
if bt and not a.name then c.text(220,132,K(cv[bt]),232,15);c.wrapAt(cT,220,154,238,24,3)else c.wrapAt(cT,220,140,238,25,4)end
local k='';for M,d in ipairs(a.seen)do k=k..(k~=''and', 'or'')..K(bK[d][cQ[d+1]])end
c.oy=I
c.wrap(f('–ó: ')..(k==''and f('LÏÓ')or k)..'.',312,444,22,2)
local X=362
if not a.name then
for d,j in ipairs(cv)do local b,aD=8+(d-1)%2*236,X+E((d-1)/2)*60
if ay[d]then c.box(b+6,aD+4,216,46);c.text(b+6,aD+18,f('C∆@'),216,16,true)else c.btn(b,aD,228,54,K(j),L(function()if ct>0 then a.seen[#a.seen+1]=d else c.err=f('⁄A«Q.')end end))end
end
c.btn(8,548,300,66,f('⁄‰ÊV'),L(function()a.name=1 end))else
for d,w in ipairs(a.o)do local b,aD=8+(d-1)%2*236,X+E((d-1)/2)*60
c.btn(b,aD,d==5 and 464 or 228,54,K(ai.ILL[w][1]),L(function()if w==a.ill then Q(#a.seen<=2 and 3 or#a.seen==3 and 2 or 1,f('ˆNVH–ßN‹ =Œı yV^Ì¡ +G“]BÌ¡rÂRh.'))
else Q(0,f('–õ@BjZH–≠√»*')..c.lower(K(ai.ILL[a.ill][1]))..f('H–ëyVRNÃÎN‹ BFN^B”“.'))end
end))end
c.btn(8,548,300,66,f('˜∆Êˇ¡'),L(function()a.name=nil end))
end
c.btn(314,548,158,66,f('˜'),L(function()a.book=1 end))end
end
do
local c=G.V
local E,af,O,H,aj,V=G.math.fl,G.math.min,G.math.max,G.math.round,G.math.clamp,G.math.abs
local f=c.L
local D,bH,b6,ah,ac,R,b9=c.World,c.Hero,c.Scene,c.Transit,c.Odds,c.Rules,c.Week
local B,aL=b6.dice,c.Sky
local function K(p)return f(p[1],p[2])end
local z={cur=nil,film=nil}c.Way=z
local bi={foot={{{'–¢PA+MAeHˆO˘AUﬁ*˚˜ƒF¡ J◊yÀÂV¸.'},{{'˜'},{t=-20,e=8,m=5},{'˙€yMRı +GH¯EjX.'}},{{'¿GƒIœ'},{m=2},{'–¢PA› IAL[GZH–ßN‹ ·Rf¡ ÷M.'}}},
{{'–úDwN‹ zÛ^∆M@ﬁH˙DMIX&+ÏB-√YƒI˚NS¸.'},{{'¿ '},{},{'˛NSH–êZ YƒBMF√ƒM.'},{3,62},{h=-4,st=5,t=20},{'˛NMH˛EeHˆfSÕIB‡UC÷ Z«.'}},{{'–òÀË'},{t=40,e=-5},{'–ëË YAWGeHˆfBA=.'}}},
{{'¯D«q[H–òK”W]z◊BiK&eqÂ.'},{{'–òBEBiUIt p'},{m=6},{'˙BLO”F√Èzı ÓGÃ.'},{5,50},{rob=30,st=12},{'–ì A]LJ@ƒH˝P¡wy.'}},{{'–ëÀN‹ L'},{e=-10,t=15},{'˛dﬂIEiCBjDM*LBV“.'},{2,68},{rob=30,h=-5,e=-10},{'˛MBRZG^GHˆNÃBÂ.'}}},
{{'–£ +GB»H¯FÕBjSÀŸ”B˚œ¸.'},{{'¯JItT‡…'},{s=12,r=1},{'˝ƒH–óQEVd.'},{3,70},{s=6,h=-3,m=-3},{'–¢”ÏjJ H–£ &B÷Ï≈.'}},{{'¿ '},{m=3},{'–ò-ANAerLM@.'}}},
{{'–¢AA&+GFBÚe~T~LMAZ◊A[GO.'},{{'¿NÀL N['},{t=45,e=4},{'¿X N[]CÓBp˘ BLMH¿XÃƒ.'}},{{'–òFj…'},{h=-4,st=3},{'¯C…H¯EJœ”.'}}},
{{'˜ŸzÏ=¡KCWfBŒ‘F√^W.'},{{'¿'},{t=25,e=-6,s=25,m=8},{'ˆ WY BÍH¯W@AGdFZCÕD.'}},{{'⁄+GQﬁ'},{},{'˚–ó+GR¸FTMA&r¡W.'}}},
{{'˜uf&+GCCBrWH˝DRÚuBS”.'},{{'–ì '},{m=5},{'˝Df”H˜ qO TMÎG.'},{5,64},{h=-10,st=12,hurt=1},{'¿Õ~jLJ@H˙@ƒIMW.'}},{{'˙ '},{t=35,e=-6},{'ˆ LCELWVFB+tŸ]Ey.'}}},
{{'¯ATjKPwBOK‡H˚–òRz UFU^X Ee^÷ D¸.'},{{'¿XPSÎ+'},{r=-1,m=12,st=-8},{'˙€iMR]TH¯A=^ihRCWX˘fBX&T.'}},{{'⁄PÀ’'},{m=3},{'˙€pƒM LPOH–£ =Á ˘P~UJ.'}}},
{{'ˆ TYCKWP¡H˝J“H¿XSP◊.'},{{'¿'},{c=4,m=4},{'ˆÃBUC+ ABpƒÏ˚jJI&N¸.'},{6,60},{c=-3,st=6},{'ˆN¡[TFÈÂ‰HÿQ@BMT]AYÂ.'}},{{'¯ '},{m=2},{'˝DfJ·Ge◊+Ã”.'}}},
{{'„@TH–£TQPILÔÃ”FBVF√=’V.'},{{'–ò  ˘'},{m=4},{'˜y˘CjLPH–£TQPIfL‰@Bœ.'},{4,66},{t=50,e=-8},{'˜y˘CpEAFAfpBtyZ.'}},{{'–ñÀ∆d'},{t=35,e=3},{'¿G^LTM +GqB∆@F√LÔÃ TQP.'}}},
},wheels={{{'–ì[H˙€&ı +GFBfÁY”.'},{{'˙‰VSÎBhﬂIWÕ'},{t=5,fix='wheel'},{'–ì[If‰@BÙFZfj+DMÎz.'}},{{'˛ÀŸ'},{k=-2},{'˛MH˝yÕEÚIrJG.'}}},
{{'˜ŸEÚXK+GH¿D K&Lu=^WG.'},{{'–ñ'},{t=25,m=2},{'¿GE≈ÕKH˙&ÔÃ ILiUIˇ¡ J.'}},{{'¿GƒÃﬁ'},{t=5},{'¿G”H˝GA÷”MAD».'},{3,58},{k=-1,t=15,m=-3},{'–†A‰@BZJ—Ñ &›.'}}},
{{'–£ ÷fd»‘PwRyPıHˆyPI“Cd.'},{{'¿'},{c=2,m=8,t=8},{'˙€JRı +GH¯ARX@E.'},{6,78},{rob=25,st=10},{'ˆ —ÑCEz¡H–ò hI”e~∆.'}},{{'–ú'},{m=-2},{'ˆyPI∆X@AeR+.'}}},
{{'¿X TLZ]DH–†…F√Z-√∆SÎYz.'},{{'˙‰VSÎBLiU'},{t=25,e=-4},{'˙¡Ï∆»ÁYH–òMFYÔV.'}},{{'¿UIGCDT'},{m=3},{'¯AZG]ÂUCDwMﬁ.'},{6,50},{k=-2,t=20},{'¯AZG]ÂUCiM@.'}}},
{{'˛GqJ»H–úBr»ı CKB’Cj›eı.'},{{'ÿQÊB∆Às$2'},{c=-2,t=10},{'ˆÃ”H–õIL@A+ı.'}},{{'˜ '},{m=6},{'¿GUPH–úBXGMF»IU.'},{3,48},{k=-2,c=-3,t=40},{'˜PBLNu=H–¶&“G .'}}},
{{'–ò ‡&“MRD«…H˙€u‘LNujFTUﬁFSU.'},{{'˜MÊBNQÎJ'},{st=3},{'„ƒH˙€L‡M Od.'},{3,74},{k=-2,h=-8,hurt=1},{'˝OATMINÕ=HˆÈıU.'}},{{'ˆDÀBÚQ'},{t=10},{'˙€‰V@Î+]B+SM  .'}}},
{{'–úMB∆’ıKXqqWX˘FWZ›^ÕQ….'},{{'˝Ês$1'},{c=-1,m=6,st=-4},{'˝RXC@MÎÒU*Ayœ]‡H¯CÒJ”.'}},{{'¯ '},{t=5},{'ˆuEEZCH˛d[@ƒ.'}}},
{{'–£ œDAÓKPÈ—ÑJCBN¡KH–§JÏKzd^—Ñ.'},{{'ÿQÊs$2'},{c=-2},{'˙RƒM S˘ıH¯A÷GC~WGY.'}},{{'⁄∆Ê+Âh'},{m=8},{'˛ÂhZtj»H–úD i›Î.'},{5,60},{c=-4,st=5},{'˛Âhf”H˜EJ—ÑRE+G.'}}},
},}z.EV=bi
z.EV=bi
local function bN(a,b)local o=c.person
local p=a.v and ah.getVehicle(a.v)if b.t then
a.road=(a.road or 0)+b.t
local F=(c.hour or 8)*60+(c.minute or 0)+b.t;F=aj(F,0,23*60+59);c.hour,c.minute=E(F/60),E(F%60)end
o.energy=aj(o.energy+(b.e or 0),0,100);o.health=aj(o.health+(b.h or 0),3,100);o.satiety=aj(o.satiety+(b.s or 0),0,100)
o.stress=aj((o.stress or 0)+(b.st or 0),0,100);o.mood=aj((o.mood or 60)+(b.m or 0),0,100)o.cash=O(0,o.cash+(b.c or 0));o.rations=O(0,(o.rations or 0)+(b.r or 0))local k=''if b.rob then local q=af(o.cash,E(o.cash*b.rob/100)+1);o.cash=o.cash-q;if q>0 then k=' '..f('¿iN◊')..c.dollars(q)..'.'end end
if p and b.k then p.cond=O(0,p.cond+b.k)end
if b.hurt and c.Body then k=k..' '..(c.Body.hurt(o,({'ribs','leg','arm','cut'})[B(4)],f('˜·È+G.'))or'')end
return k
end
local function d1(b,a)local k={}local function s(p,dQ,dy)if p and p~=0 then k[#k+1]=f(dQ,dy)..' '..(p>0 and'+'or'')..p end end
s(b.t,'–º–∏–Ω—É—Ç','minutes');s(b.e,'–±–æ–¥—Ä–æ—Å—Ç—å','energy');s(b.h,'–∑–¥–æ—Ä–æ–≤—å–µ','health');s(b.s,'—Å—ã—Ç–æ—Å—Ç—å','food');s(b.c,'$','$');s(b.r,'–ø–∞–π–∫–∏','rations');s(b.k,'—Å–æ—Å—Ç–æ—è–Ω–∏–µ –º–∞—à–∏–Ω—ã','vehicle')return k[1]and' ('..table.concat(k,', ')..')'or''end
function z.locked()return z.cur~=nil end
function z.start(F,bn)local o=c.person
if not o or z.cur or bn==c.hero then return false end
local p=F=='ride'and ah.getVehicle(ah.activeVid)or nil
if F=='ride'and(not p or p.hex~=c.hero or p.cond<=0)then return false,f('¯‘ƒJVÁJLA+')end
if p and c.Maim and c.Maim.noWheel(o)then return false,c.Maim.noWheel(o)end
if not D.routeSteps(bn)then return false,f('–úzK=+Dh')end
return G.tx(function()local Y,bm={},bn
while bm and bm~=c.hero do table.insert(Y,1,bm);bm=D.routeParent(bm)end
table.insert(Y,1,c.hero)local a={m=F,v=p and p.id or nil,path=Y,i=1,to=bn,q=0,sp=1,road=0,sky=aL.make(Y)}z.cur=a
local l,m=D.S(c.hero),D.S(bn)if p and p.kind~='boat'and l and m and l~=m and not D.Cities()[m].ghost and#Y>=4 then
local ab=0;for d=1,#Y-1 do a.i=d;ab=ab+(c.hero and z.plan(a,1))end;a.i=1
a.ask={pay=O(2,H((c.Civic.meanWeeklyWage(D.Cities()[l])or 20)*0.012*#Y)+B(2)),t=H(ab*1.04+10),k=B(5)}end
c.screen='way';return true
end)end
local function bg(a,w)if not a.sky then a.sky=aL.make(a.path)end;return a.sky[w or a.i+1]or 1 end
local function aK(a)return a.v and ah.getVehicle(a.v)or nil end
function z.plan(a,d)local o,aq=c.person,a.path[a.i+1]if a.m=='foot'then
local cI=c.cost(c.hero,aq,c.boat)or 8
local s=bg(a)local j,az=bH.stepEnergy(o,cI),O(10,cI*12)*aL.SLOW[s]
if s==4 then j=O(1,H(j*1.25))end
if d==2 then return H(az*0.7),O(1,H(j*1.5)),3+(D.T(aq)==3 and 4 or 0)+aL.ADD[s]end
return H(az),j,s==5 and 3 or 0
end
local p=aK(a);local aM=ah.roadClass(aq)local dF=ah.hexHours(p,aM>=2)
local j=O(1,E(bH.stepEnergy(o,4)*(p.kind=='car'and 0.35 or 0.6)))local aQ=p.kind=='car'and(aM==0 and ah.spec(p)[9]or 2)or p.kind=='cart'and 2 or 1
local s=bg(a);aQ=aQ+aL.ADD[s]*0.5
return H(dF*60*({1,0.75,1.3})[d]*aL.SLOW[s]),d==2 and j+1 or j,H(aQ*({1,0.8+aL.FAST[s],0.4})[d]+(p.cond<4 and 4 or 0)),p.kind=='car'and(d==2 and 2 or 1)or 0
end
function z.town(a)local k=D.S(c.hero);local r=k and D.Cities()[k];return r and not r.ghost and k or nil end
local cB={{'ÏrÛ-√“'},{'ƒEr«~Q'},{'ZFWZ›^P~Y»ﬂ'},{'B~-√Í'},{'oÏ‹ —ÑJ'}}
local function Q(a,aR)z.cur=nil
if a.job and c.hero==a.to then
local cm=H(a.road-a.job.t);local q=cm<=0 and a.job.pay or cm<=60 and E(a.job.pay/2)or 0
c.person.cash=c.person.cash+q
local k=q==0 and f('⁄ÏLMAŸF√¡ CjMH¯CpQ@.')or cm>0 and f('⁄ÏLMHÿQ@BL»Ã*')..c.dollars(q)..'.'or f('⁄Ï+MAtG*')..c.dollars(q)..'.'
aR=(aR and aR..' 'or'')..k;c.log(f('¿'),K(cB[a.job.k])..'. '..k)end
c.sel,c.center=c.hero,c.hero
ah.syncHere();D.updateRoutes()local k=D.S(c.hero)if k then c.Know.onArrive(k);c.Store.swapActiveTown(k);c.screen='place'else c.screen='map'end
if c.Story then c.Story.check()end
if aR then c.err=aR end
if c.Story and c.Story.pending then c.screen='story'end
end
function z.stop()local a=z.cur;if not a then return false end;return G.tx(function()Q(a,a.msg);return true end)end
local function cJ(o)if not o.alive and(o.deathCause==nil or o.deathCause=='exhaustion')then o.deathCause='road'end;if not o.alive then z.cur=nil end;return not o.alive end
function z.limit(a)return(a.m=='ride'and aK(a)and aK(a).kind=='car'and 24 or 22)*60 end
function z.go(d)local a,o=z.cur,c.person
if not a or a.ev then return false end
if a.broken then c.err=f('˜YMALOC‡Ã.');return false end
local p=aK(a);local aq=a.path[a.i+1]if a.m=='ride'then
if not p or p.cond<=0 then return z.stop()end
if p.kind=='car'and(p.fuel or 0)<=0 then c.err=f('–ëwDH–úqœ◊‰ÊÕIBBWF&L+¡.');return false end
if p.kind=='boat'and not ah.shore(aq)then return G.tx(function()Q(a,f('˛MCZEW*XÏ‰¡ÎRX.'));return true end)end
end
local az,j,aQ,dz=z.plan(a,d)local ba=(c.hour or 8)*60+(c.minute or 0)
if ba+az>z.limit(a)then c.err=f('–£CLVH¯h V.');return false end
if o.energy-j<G.cfg.energyStop then c.err=f('˜@ UH˜ŒCÌM @BpV.');return false end
return G.tx(function()a.msg,a.sp,a.ask=nil,d,nil;a.road=(a.road or 0)+az
ba=ba+az;c.hour,c.minute=E(ba/60),E(ba%60)o.energy=O(0,o.energy-j)c.hero=aq;a.i=a.i+1
if p then p.hex=aq;if p.kind=='car'then p.fuel=O(0,p.fuel-dz)end end
c.Items.onHexEnter(aq);if p then ah.activeVid=p.id end;ah.syncHere()if aQ>0 and B(100)<=aQ then
if p and p.kind=='car'and p.cond>2 and c.Fix and a.i<#a.path and B(100)<=60 then c.Fix.breakdown(a)elseif p then p.cond=O(0,p.cond-2);a.msg=p.kind=='car'and f('–ßZ-√zDÃEBLMEiŒV.')or f('˙IoÃAB∆P.')
if p.cond==0 then a.msg=f('˛MCjuUH¿oMF◊j’.')elseif d==2 and B(100)<=12 then a.msg=a.msg..bN(a,{h=-6,hurt=1})end
else o.health=O(3,o.health-3);a.msg=f('˜TFThFWVH˝hI˘P.')end
end
if a.i>=#a.path then Q(a,a.msg);return true end
local k=z.town(a)if k and k~=a.seen then a.seen=k;a.msg=(a.msg and a.msg..' 'or'')..f('ˆRBtdË ')..D.title(D.Cities()[k])..'.'end
a.q=a.q+1
local dJ=ba>=20*60 and 8 or 0
if not c.noEvents and not a.broken and not k and B(100)<=a.q*9+dJ then
local ak=bi[a.m=='foot'and'foot'or'wheels'];local q=B(#ak);if q==a.last then q=q%#ak+1 end
a.ev,a.last,a.q=q,q,0
end
return true
end)end
function z.answer(d)local a=z.cur;local j=a and a.ev and bi[a.m=='foot'and'foot'or'wheels'][a.ev]
if not j then return false end
local I=j[d+1]if(I[2].c or 0)<0 and c.person.cash<-I[2].c then c.err=f('˜ZERrU.');return false end
if(I[2].r or 0)<0 and(c.person.rations or 0)<1 then c.err=f('¿WtRrU.');return false end
return G.tx(function()local aM=not I[4]or B(100)<=aj(I[4][2]+(ac.s(I[4][1])-5)*6,8,95)local b=aM and I[2]or I[5]a.ev=nil;a.msg=K(aM and I[3]or I[6])..bN(a,b)..d1(b,a)if b.fix and c.Fix and a.m=='ride'and aK(a)and aK(a).kind=='car'then c.Fix.breakdown(a,b.fix)end
cJ(c.person);return true
end)end
function z.rest()local a,o=z.cur,c.person
if not a or a.ev then return false end
if(c.hour or 8)>=21 then c.err=f('⁄◊~ÌMFLAVÛQ.');return false end
if o.energy>=96 and o.satiety>60 then c.err=f('ˆfXfB.');return false end
return G.tx(function()local cb=o.satiety<70 and(o.rations or 0)>0
if cb then o.rations=o.rations-1 end
bN(a,{t=60,e=9,s=cb and 40 or 0,st=-3})a.msg=cb and f('˝D¡F¡wB·r….')or f('–ßr&JH˙ EÔqELC&YMOT.');return true
end)end
local function dV(a)if z.town(a)then return nil,c.Trip and''or''end
if a.m=='ride'and aK(a)and aK(a).kind=='car'then return'ride'end
return c.person.tent and'tent'or'open'end
function z.night()local a,o=z.cur,c.person
if not a or a.ev then return false end
return G.tx(function()local cS=b9.newLedger(o)if(o.rations or 0)>0 and o.satiety<60 then o.rations=o.rations-1;o.satiety=aj(o.satiety+40,0,100)end
local a9=dV(a)c.pause(4)b9.passNight(cS,a9)if cJ(o)then c.screen='bio_end';return true end
c.hour,c.minute=8,0
a.q=af(a.q+2,6)a.msg=a9=='open'and f('¯IL =H–ó¡fGF~U.')or a9=='tent'and f('¯ItMQH˝Z-√X@Rz BM.')or a9=='ride'and f('¯I&p=]hHˆfÚIZ^C—Ñ.')or f('¯  .')
if(o.illness or 0)>=2 then a.msg=f('ˆfBt+GH–òˇSCJAt”]dË.')end
if(c.Biz and c.Biz.pendingEvent)or(c.Social and c.Social.pendingReq)or c.Scene.q[1]or(c.Events and c.Events.pending)or(c.Story and c.Story.pending)then b9.afterTurn(cS,false)end
return true
end)end
function z.fuel()local a=z.cur;local p=a and aK(a)if not p then return false end
if p.kind=='car'and p.fuel<ah.tank(p)then
if not z.town(a)then c.err=f('–ëh€≈IZEtdG’.');return false end
elseif p.cond>=9 then c.err=f('ˆ¡  .');return false
elseif not z.town(a)and not c.Items.hasItem(9)then c.err=f('ˆ +GCK[Bp·DFA U.');return false end
local ar,F=ah.refuelOrRepair(p);if not ar then c.err=F else a.msg=f('–ìZ[Fœ◊Q.')end
return ar
end
function z.onward()local a=z.cur
if not a then return false end
local dT=a.seen
for M=1,90 do
if not z.go(a.sp or 1)then break end
if z.cur~=a or a.broken or a.ev or a.msg or a.seen~=dT or bg(a)~=bg(a,a.i)then break end
c.pause(3)end
return true
end
local function dN(l,m)
local i,be,d={},{},1
local ck={};for M,a in ipairs(D.Cities()[m].cells)do ck[a]=true end;if D.Cities()[m].stop then ck[D.Cities()[m].stop]=true end
for M,a in ipairs(D.Cities()[l].cells)do i[#i+1]=a;be[a]=0 end
local aJ=D.Cities()[l].stop;if aJ and not be[aJ]then i[#i+1]=aJ;be[aJ]=0 end
while i[d]do
local w=i[d];d=d+1
if ck[w]then local aa={};while w~=0 do table.insert(aa,1,w);w=be[w]end;return aa end
for y=1,6 do local br=D.near(w,y);if br and not be[br]and D.railed(w,br)then be[br]=w;i[#i+1]=br end end
end
end
local function dX(l,m)local aY,a_=D.xy(l);local bC,bD=D.xy(m);local y=O(V(aY-bC),V(a_-bD));local o={}
for d=0,y do o[d+1]=1+H(aY+(bC-aY)*d/y)+H(a_+(bD-a_)*d/y)*c.cols end
return o
end
local dk={rail='train',air='plane',bus='bus',lift='lorry'}function z.roll(aA,aH,bf,d0)z.film=nil
if not c.canFilm or not c.person.alive or aH==bf then return end
local l,m=D.S(aH),D.S(bf);local Y
if aA=='rail'or aA==nil then Y=l and m and dN(l,m)end
if not Y and aA~='air'then local r=m or-1;Y=D.roadPath(aH,function(w)return w==bf or D.S(w)==r end);if Y and aA==nil then aA='bus'end end
if aA=='air'or not Y then Y=dX(aH,bf);if aA~='air'then aA=aA or'bus'end end
if#Y<3 then return end
local t={m=aA or'rail',path=Y,at=1,step=aA=='air'and 2 or 1,from=l,to=m,err=c.err,t0=d0,t1=c.elapsed*24+(c.hour or 8),n=0}if#Y>40*t.step then t.step=math.ceil(#Y/40)end
t.ev=c.screen=='scene'and c.Scene.q[1]~=nil
z.film=t;c.err=nil
end
function z.tick()local t=z.film
if not t then return false end
t.wait=nil
local cN=E(#t.path/2)if t.ev and t.at+t.step>cN then t.ev=nil;t.at=O(1,cN);c.screen='scene';return true end
t.at=t.at+t.step
if t.at>=#t.path then return z.land()end
return true
end
function z.land()
local t=z.film;if not t then return false end
z.film=nil;c.err=t.err
local k=t.back or(D.S(c.hero)and'place'or'map')c.screen=t.ev and'scene'or k~='way'and k or D.S(c.hero)and'place'or'map'return true
end
function z.force(k)local t=z.film
if t then
if k=='way'then return nil end
if k=='scene'and not t.ev and c.Scene.q[1]then return nil end
if k~='scene'then t.back=k end
return'way'end
if z.cur and k~='way'and not(k=='hands'and z.cur.broken)then return'way'end
end
local function a4(t)if t.wait then return end
t.wait=true
local ar,v=pcall(function()return ctx:after(t.m=='air'and 500 or 420,function()
if z.film~=t or not t.wait or c.task then t.wait=nil;return end
c.run(function()return c.ready(c.act(z.tick))end,false)end)end)t.hand=not ar or v==false
end
local function c8(Y,T,bv,bY,bf,c9)local aB=c.oy;c.oy=0
local aP=D.travel(Y,T,bv);local b,e=aP(Y[T])
if bv then local x,p=aP(bf or Y[#Y]);local y=O(1,((x-b)^2+(p-e)^2)^0.5)for d=34,af(y,420),22 do local l,m=b+(x-b)*d/y,e+(p-e)*d/y;local j,t=l+(x-b)*12/y,m+(p-e)*12/y;if l>2 and l<478 and j>2 and j<478 and m>90 and m<425 then for i=-1,1 do c.line(l,m+i,j,t+i)end end end end
if c9 then aL.paint(c9,86,428)end
local bA=bY=='hero'local s,g=bA and 23 or 30,bA and 27 or 18
c.cut(b-s,e-g-2,s*2,g*2);c.box(b-s,e-g-2,s*2,g*2);c.box(b-s+1,e-g-1,s*2-2,g*2-2);c.pic(bY,b,e-2)c.cut(0,0,480,84);c.cut(0,428,480,372);c.ink(0,428,480,3)
c.oy=aB
end
local function bS(b,e,dH,p,F)c.text(b,e,dH,130,15);c.box(b+120,e+2,98,12);local q=E(94*aj(p,0,F)/F);if q>0 then c.ink(b+122,e+4,q,8)end
end
R.add('way',{'˛'},{'˛B@B+ÀE≈H˝^X —ç√X&UÏT.'},
{'ˆNSCX*LW◊@BDGH–ëD«CYKyC@FZ”ABoTH˚¿oM¸RJˇ‘@fA·F˚¯¸ ÚVK&GH⁄XA&Ú¡:È= Bdy¡ uh=CB=Hˆ dËCEBœ◊pJSﬁFLOÎ@BDQﬁH˚˛E÷¸ ¡K]CXFLÏjLY+SÎ«O.'},
{'ˆ +GCD«·ıÎıFÔBBLXH–òX pƒKKe T≈.'})local function dw(t)local bv=t.m=='air'local T=af(t.at,#t.path)c8(t.path,T,bv,dk[t.m]or'bus')
local cs=(T-1)/O(1,#t.path-1)local g=E(t.t0+(t.t1-t.t0)*cs)%24
c.header((t.from and D.title(D.Cities()[t.from])or f('˛'))..' - '..(t.to and D.title(D.Cities()[t.to])or''),f('tFÌN◊')..(g<10 and'0'or'')..g..':00')
c.box(16,440,448,18);c.ink(19,443,E(442*cs),12)local cC=bv and{{'ˆOqLFLC&X»FWZGC@BJ…Cı.'},{'˙ EÚuB÷”H˙◊÷Œ.'},{'˜ıÕAJ’¡Kuh˘fBLWD.'}}
or{{'–óAV]KDyFBCt÷JÃı ÓGÃ.'},{'˜u J e‘uqŸF√À=Œı.'},{'¯AÚ‹CZ-√‡‘Ù]J.'},{'˛GALÔÃ FBy˘CÚÕPE&zı ÓGÃ.'}}
c.wrap(K(cC[E(cs*#cC*0.999)+1]),474,444,26,3)if t.hand then c.btn(8,600,464,70,f('˛'),z.tick)end
c.btn(8,680,464,66,f('˜JqÌ'),z.land)if not c.dry and not c.hostFilm and not t.hand then a4(t)elseif c.hostFilm then t.wait=true end
end
local function ch()if z.film then return dw(z.film)end
local a,o=z.cur,c.person
if not a then c.screen=D.S(c.hero)and'place'or'map';return end
if not a.ev and R.gate('way')then return end
local p=aK(a)if a.m=='ride'and not p then a.m,a.v='foot',nil end
c8(a.path,a.i,false,a.m=='foot'and'hero'or p.kind=='car'and'call'or'lorry',nil,bg(a))c.header((a.m=='foot'and f('¿: ')or ah.name(p)..': ')..D.shortPlace(a.to),f('DMIUw')..#a.path-a.i..' ¬∑ '..(#a.path-a.i)*10 ..f(' '))
bS(16,418,f('–ë'),o.energy,100);bS(246,418,f('˜'),o.satiety,100)if p and p.kind=='car'then bS(16,440,f('–¢'),p.fuel,ah.tank(p))else c.text(16,440,f('¿: ')..(o.rations or 0),220,15)end
if p then bS(246,440,f('˜'),p.cond,10)else c.text(246,440,o.tent and f('¿MQÏr÷')or f('¿MQBU'),220,15)end
c.line(14,462,466,462)local e=468
if a.ev then
local j=bi[a.m=='foot'and'foot'or'wheels'][a.ev]
c.wrap(K(j[1]),e,444,26,5)for d=1,2 do c.btn(8,630+(d-1)*66,464,60,K(j[d+1][1]),function()z.answer(d)end)end
return
end
R.mark('way',440,470)if a.msg then e=c.wrap(a.msg,e,414,20,3)+2 end
if a.broken and c.Fix then return c.Fix.panel(a,e,'way')end
if a.job then local q=H(a.job.t-(a.road or 0));c.text(16,e,q>=0 and f('⁄T*UIA')..(q>=60 and E(q/60)..f('  ')or'')..q%60 ..f('  ')or f('⁄ÏeUFÃ*')..-q,414,18);e=e+22 end
local aq=a.path[a.i+1]local l={}if D.W(aq)then l[#l+1]=f('')elseif D.T(aq)==3 then l[#l+1]=f('')end
if D.B(aq)==1 then l[#l+1]=f('')end
if ah.roadClass(aq)>0 then l[#l+1]=f('')else l[#l+1]=f('')end
local k=D.S(aq);if k and not D.Cities()[k].ghost then l[#l+1]=D.title(D.Cities()[k])end
if e<534 then c.text(16,e,f('¿: ')..aL.ahead(a.sky,a.i+1)..'.',414,18);e=e+22 end
if e<534 then c.text(16,e,f('ˆÚu*')..table.concat(l,', ')..'.',414,18)end
local U=a.m=='foot'and{{'–®'},{'–ë'}}or{{'˙'},{'–ë'},{'–¢'}}local c_=a.m=='foot'and{1,2}or{3,1,2}local s=#c_==2 and 230 or 152
for q,d in ipairs(c_)do
local b=8+(q-1)*(s+4);local az,j,aQ=z.plan(a,d)
c.card(b,556,s,78,function()z.go(d)end)c.bold(b+4,561,K(U[d]),s-8,20,true)c.text(b+4,587,(az>=60 and E(az/60)..f('  ')or'')..(az%60>0 and az%60 ..f(' ')or'')..f(',  ')..j,s-8,15,true)c.text(b+4,608,aQ>0 and f(' ')..aQ..'%'or f(' '),s-8,15,true)
end
local de=p and 113 or 152;local bE={{f('¿'),z.rest},{f('¯'),z.night}}if p then bE[3]={p.kind=='car'and p.fuel<ah.tank(p)and f('–ë')or f('–†'),z.fuel}end
bE[#bE+1]={p and f('ˆ¡')or f('˛ '),z.onward}
for d,m in ipairs(bE)do c.btn(8+(d-1)*(de+4),640,de,52,m[1],m[2])end
local r=z.town(a)if a.ask then
if e<534 then c.text(16,e,f('¿GﬁKi‹*')..K(cB[a.ask.k])..'.',448,17)end
c.btn(244,698,228,50,f('ˆﬂILqs')..c.dollars(a.ask.pay),function()G.tx(function()a.job,a.ask=a.ask,nil;return true end)end)
end
c.btn(8,698,a.ask and 232 or 464,50,r and f('˙DQﬁ*')..D.title(D.Cities()[r])or a.m=='ride'and f('–ëGÊ‡qÕIBÒ')or f('˜ÔÃIr'),z.stop)end
z.wx,z.apply=bg,bN
G.reg('way',{
reset=function()z.cur,z.film=nil,nil end,extra=function()return{c=z.cur}end,setExtra=function(b)z.cur,z.film=b.c,nil end,screens={way=ch},})
end
do
local c=G.V
local E,af,O,H,aj=G.math.fl,G.math.min,G.math.max,G.math.round,G.math.clamp
local f,dP=c.L,c.roll
local D,bH,bj,dj,h,C,ac=c.World,c.Hero,c.House,c.Home,c.Pen,c.Iso,c.Odds
local J,dg=c.Street,c.EduLaw
local aF,B=J.kit,c.Scene.dice
local function K(p)return f(p[1],p[2])end
local function aO()return c.elapsed or 0 end
local bG={{{'˛w&J='},{4,3},{{2,1},{3},{2,2},{4},{1,1,1}},{'kitchen','living','work','empty'},{'nursery','empty','living'}},
{{'˝eAY  W'},{6,5},{{3,2},{3,3},{4},{5},{2,2,1}},{'shop','kitchen','empty','living'},{'living','books','nursery','kitchen'}},{{'˛]+ZJ'},{4},{{3,3},{4,2},{4,3},{3,2,1}},{'office','kitchen','living','bath','garage'},{'books','office','nursery','living'}},
{{'˙÷w—ÑoTŸ'},{7},{{4,4},{4,3,2},{5,4},{3,3,3},{5,3,1}},{'living','kitchen','garage','bath','gym','office'},{'office','books','living','nursery','gym','bed'}},}J.DWELL=bG
local cy={hall={3,{'KBPItT‡jMZ'},{'ÚQÍFB÷C&XqzÂ'}},
kitchen={8,{'N…C»ÍFX&ÃŸ'},{'ÏrzLFtzCÂı›'}},living={12,{'T…C·'},{'L«KtJ*JÏG'}},
bed={24,{'QÏrW˘'},{'·f&F+]r]'}},books={14,{'‰o…^Q rryi]÷«'},{'hBqDJO˘F&»C˚≈VD¸'}},
office={30,{'WÔKL ÓW^U'},{'QÏBÏ÷”˘'}},nursery={3,{'W@T-LG¡VHˆ]DMEPW'},{'ı“^p˘Ft¡]pSAœU'}},
work={10,{'Y «˘ÈQ'},{'GUF+Gd^BZ…'}},shop={18,{'“zÏt≈C-L ·'},{'WGÏ ÚQ'}},
gym={6,{'ÂwAZGC≈'},{'¡ÍCÚQBrZJ—Ñ'}},bath={4,{'—Ñ W€FLBL…'},{'NY~O˘'}},
garage={11,{'DzhfBTODJ'},{'—ÑAtWGFVe'}},empty={9,{'WGÏ‰› ƒF&jœU'},{'T&”˘]wD='}},
}local function c1(d)return d=='hall'and f('¿')or dj.roomName(d)end
function J.plan(d,am,q)local y,dR,i=bG[d],611+E(aO()/7)*4+q,0
local function an(F)i=i+1;return dP(am*53+d*7+i,dR,F)end
local b2,ag=y[2][an(#y[2])],y[3][an(#y[3])]
if b2==5 then ag={3+an(2)}end
local v,a7={},{}local function bU(t)local co=t==1 and y[4]or y[5]for M=1,12 do local u=co[an(#co)];if(not a7[u]or u=='empty'and an(3)==1)and not(u=='garage'and c.year<1905)and not(b2==5 and(u=='garage'or u=='bath'or u=='shop'))then a7[u]=true;return u end end
for M,u in ipairs(co)do if not a7[u]and not(u=='garage'and c.year<1905)then a7[u]=true;return u end end
return'empty'end
for t,a in ipairs(ag)do v[t]={};for w=1,a do v[t][w]='empty'end end
local dW=ag[1]>(ag[2]or 0)and 1 or an(2)local cg=dW==1 and 1 or ag[1];v[1][cg]='hall'
local X=#ag==1 and 1 or#ag==2 and 2 or 1+an(2)local a9=X==1 and(cg==1 and ag[1]or 1)or an(ag[X]);v[X][a9]='bed';a7.bed=d<4
local cW=d==2 and b2~=5 and{'shop','kitchen'}or{'kitchen','living'}for t,_ in ipairs(v)do for w,u in ipairs(_)do if u=='empty'then
local F=cW[1];if F and(t==1 or#ag==1)and not a7[F]then v[t][w]=F;a7[F]=true;table.remove(cW,1)else v[t][w]=bU(t)end
end end end
local aJ={}for t=1,#ag-1 do local a=an(ag[t+1]);aJ[t]={a};if ag[t+1]>=3 and d>=3 then aJ[t][2]=(a+1+an(ag[t+1]-2)-1)%ag[t+1]+1;if aJ[t][2]==a then aJ[t][2]=nil end end end
local cu={};if c.year>=1905 and an(3)>1 then cu.power=1 end;if an(2)==1 then cu.garden=1 end
return{tp=b2,r=v,st=aJ,door=cg,up=cu,cond=3+an(3)+d,rentRate=an(90),dog=d>=2 and an(5-d)==1 or nil,n=q}end
local function bQ(v)local q=0;for M,_ in ipairs(v)do q=q+#_ end;return q end
local function at(g,w)for t,_ in ipairs(g.b.r)do if w<=#_ then return t,w end;w=w-#_ end end
local function cq(g,t,a)local q=a;for d=1,t-1 do q=q+#g.b.r[d]end;return q end
function J.near(g,w)local t,a=at(g,w);local aa,_={},g.b.r[t]if a>1 then aa[#aa+1]=w-1 end;if a<#_ then aa[#aa+1]=w+1 end
for M,b in ipairs(g.b.st[t]or{})do if b==a then aa[#aa+1]=cq(g,t+1,a)end end
for M,b in ipairs(g.b.st[t-1]or{})do if b==a then aa[#aa+1]=cq(g,t-1,a)end end
return aa
end
local function dG(g,l,m)for M,d in ipairs(J.near(g,l))do if d==m then return true end end end
function J.onward(l,m,g)g=g or J.get().h
if l==m then return l end
local aH,i={[l]=l},{l}for M,v in ipairs(i)do for M,d in ipairs(J.near(g,v))do if not aH[d]then aH[d]=v;i[#i+1]=d end end end
if not aH[m]then return l end
while aH[m]~=l do m=aH[m]end
return m
end
local function cl(g,w)local t,a=at(g,w);return g.b.r[t][a]end
c.Rules.add('burgle',{'–ß '},{'˙BWQFﬂI˘hVCB“BN‹ Ìı EJU.'},{'¯SC&Òuıı WQFZfÚ*ÔBÒuıKWQF≈O˘f—çŸH–¢^÷wpO‡‘AXFD›^XF◊KGHÿSFB]UﬁH–õCtMjBTUF◊€KtM=.'},
{'˙KA€∆UÎB¡K&wr LHˆDUSÕ*QFﬂQÎ@BJﬁH˜ Ú[Á—çŸAœ◊BBtVF◊—ç√VH¯AJUC∆UﬁRÕI+.'})
function J.scout(d)local am=D.S(c.hero)if not am or d>D.Cities()[am].class+1 then c.err=f('–¢Í +œtÕIU.');return false end
J.look=d;c.screen='houses';return true
end
function J.burgle(d,q)local am,o,aw=D.S(c.hero),c.person,J.get()
if not am or d>D.Cities()[am].class+1 then c.err=f('–¢Í +œtÕIU.');return false end
if aw.h and not aw.h.over then c.screen='burgle';return false end
if not aF.can(20,150)then return false end
return G.tx(function()aw=J.get();aw.last=aO();aw.jobs=aw.jobs+1;o.energy=o.energy-20
return c.Hands.gig('lock',{id='burgle',c=am,k=d,n=q or 1,lv=d>=3 and 2 or 1,dark=1,back='street'})end)end
local function dx()local am,d=D.S(c.hero),J.look or 1
local r=am and D.Cities()[am]if not r or r.ghost then c.screen='map';return end
c.header(K(bG[d][1]),f('“NSC+]sŒE&2,5 '))
local e=72
for q=1,3 do
local m=J.plan(d,am,q);local b3=c.Market.HOMES[m.tp][4]c.card(8,e,464,162,function()J.burgle(d,q)end)local ag={};for t,_ in ipairs(m.r)do ag[t]=#_ end
bj.facade(30,e+128,ag,b3)c.bold(150,e+12,K(({{'¯∆tÍ'},{'–ó '},{'ˆ ˘ ˘'}})[q]),310,21)
c.text(150,e+44,f(' ')..bQ(m.r)..f(' ¬∑ —ç ')..#m.r..(b3 and''or f(' sÒuBADV')),310,17)local k=m.dog and f('ˆE[CƒÏrYƒı ˚–ìJ—Ñ¸H–úƒÏy.')or K(({
m.up.power and{'˜‘ﬁKJVH¯AjTUAVe~«¡T.'}or{'¿EÛJ]ÕIX&·H–≠WVK@Bﬁ.'},
{'⁄M€TMF√€QH⁄MRÙ]Ÿwd[S.'},m.up.garden and{'˜ pˇhFQEE W.'}or{'¯AÔBYƒ◊˚˙ÓGVF«œ¸H¯ƒ◊’V.'}})[q])
c.wrapAt(k,150,e+72,312,22,3)e=e+169
end
c.text(16,e+4,f('˛AhıÎTı =Œı.'),448,17)c.btn(8,614,464,60,f('¿'),c.go('street'))end
function J.enter(d,am,d_,q)return G.tx(function()
local m=J.plan(d,am,q or 1)local g={k=d,c=am,b=m,at=m.door,up=0,noise=0,wake=52-d*5+(d_ or 1)*7,left=8+H(bQ(m.r)*1.75),got=0,n=0,seen={}}for w=1,bQ(m.r)do if cl(g,w)=='bed'and not g.bed then g.bed=w end end
g.own,g.goal=g.bed,g.bed
if m.dog then repeat g.dog=B(bQ(m.r))until g.dog~=g.at and g.dog~=g.bed end
g.note=f('ÿœwLMﬁHˆÈÌH˜◊·fB¡-√O.')J.get().h=g;c.screen='burgle';return true
end)end
local function aW(g,aR)local o=c.person
g.over=true;aF.warm(g.c,aR and 14 or 7);aF.take(o,g.got)if g.got>0 then aF.name(aR and 1 or 3)end
g.case=aF.caught(g.c,f('˝JAE»œ'),40+g.got,12+g.k*4,aR and 35 or-12)c.log(f('¯'),f('–ß^+H–£=hE&')..c.dollars(g.got)..'.')
end
local function b1(g,aN)g.left,g.n=g.left-1,g.n+1
if aN>0 then g.noise=af(100,g.noise+aN)else g.noise=O(0,g.noise-14)end
if g.up<2 then
if g.noise>=g.wake then g.up=2;g.calm=0;g.goal=g.at;g.say=f('ÿ¡ÎUH–•€¡K&.')
else g.up=g.noise>=g.wake*0.6 and 1 or 0 end
else
if aN>=6 then g.goal=g.at;g.calm=0 end
if g.own~=g.goal then g.own=J.onward(g.own,g.goal,g)else g.calm=(g.calm or 0)+1;if g.calm>=2 then g.goal=g.bed;if g.own==g.bed then g.up=0;g.noise=af(g.noise,12);g.say=f('–•€¡H¿z…R+Ã”FB¡ D».')end end end
end
if g.up==2 and g.own==g.at then g.met=true;g.say=f('˛ÔIi› FB AU@Aer÷.')elseif g.left<=0 then g.met=true;g.own=g.at;g.up=2;g.say=f('„PH–•RPRÊW—ÑFAK“.')end
end
local function c0()return H(ac.s(3)*0.8+bH.craftLevel(c.person,24)/16+(ac.has('soft')and 4 or 0))end
local function bl(g)return not g or g.over or g.met end
function J.step(w)local g=J.get().h
if bl(g)or not dG(g,g.at,w)then return false end
return G.tx(function()
local t,n=at(g,g.at),at(g,w)local aN=O(2,9+B(5)-c0()+(t~=n and 4 or 0))g.note,g.say=(t~=n and f('–õ≈O˘AoÃA&U^DOHˆfÕ*')or f('ˆfÚ”*'))..c.lower(c1(cl(g,w)))..'.',nil;g.at=w
if g.dog==w then
g.dog=nil;local o=c.person
if(o.rations or 0)>0 then o.rations=o.rations-1;g.note=f('ˆ VCi›ƒIA pH–ìJ—ÑRRquqBiÔÃﬁ.')else aN=aN+22;g.note=f('ˆ VCi›ƒIA pH–ìJ—Ñ ÃH–ïf~=ÁRrj».')end
end
b1(g,aN);return true
end)end
function J.search(bR)local g=J.get().h
if bl(g)then return false end
if g.seen[g.at]then c.err=f('–óÕIfC¡ ÷M.');return false end
return G.tx(function()local w=g.at;local i=cy[cl(g,w)]or cy.empty;g.seen[w]=true;g.say=nil
local p=O(1,H(i[1]*(0.5+g.k*0.5)*(40+B(80))/100*(bR and 0.8 or 1)))if B(8)==1 then g.note=f('–óÕIÓFZEL»˘A+Ã .')else g.got=g.got+p;g.note=f('¯: ')..K(i[1+B(2)])..', '..c.dollars(p)..'.'end
local aN=O(bR and 14 or 4,(bR and 30 or 11)+(w==g.own and 6 or 0)+B(5)-c0())b1(g,aN);if not bR and not g.met then b1(g,1)end
return true
end)end
function J.still()local g=J.get().h;if bl(g)then return false end;return G.tx(function()g.note,g.say=f('ˆfpNBBSUCC+.'),nil;b1(g,0);return true end)end
function J.out()local g=J.get().h;if bl(g)then return false end
local t=at(g,g.at)if g.at~=g.b.door and t>1 then c.err=f('˙ıAj“*DSÕI&Ú“^—çŸ.');return false end
return G.tx(function()
g.say=nil
if g.at==g.b.door then aW(g);g.note=f('˛ÔIp›AA÷HˆSO.');return true end
local ar=ac.hit((ac.run(58)))if ar then g.note=f('„A+Ã FÂD ÌRrTwËVd.')
else c.person.health=O(5,c.person.health-6);g.note=f('˜»FTFH–òh◊tŸW]LH˜‘pB’CÒu.')end
aW(g,not ar);return true
end)end
function J.awake(l)local g,o,aw=J.get().h,c.person,J.get()if not g or g.over or not g.met then return false end
G.tx(function()local v=B(100);g.say=nil
if l==1 then
if v<=ac.run(at(g,g.at)==1 and 72 or 52)then g.note=f('ÿFdËFCP¡ &·H–£”.');aW(g,B(2)==1)
else g.got=E(g.got/2);o.health=O(5,o.health-12);g.note=f('¿›ÃBr&=’VFL»&+BDMIt.');aW(g,true)end
elseif l==2 then
if v<=ac.sneak(52)and g.left>0 then
g.met,g.calm,g.goal,g.noise=nil,2,g.bed,O(0,g.noise-30)local q=J.near(g,g.at);g.own=g.at==g.bed and q[B(#q)]or J.onward(g.at,g.bed,g)g.note=f('–•€LÓ r LÈ  KeFÃ BL¡ wÙ.')
else g.note=f('–ò-AZfZMBeBLH–•R”EL∆@ R.');g.got=0;aW(g,true)end
else
aF.warm(g.c,15)if v<=8+g.k*2 then
aw.kills=aw.kills+1;aw.ghost=aO()+10+B(20);aF.name(6);o.stress=aj(o.stress+35,0,100);o.mood=aj((o.mood or 60)-30,0,100);aF.warm(g.c,25)
g.note=f('–õAMABL H–•€M Hˆ UW^p M.');aW(g,true)dg.openCase(g.c,f('–£'),150,60,5);g.case=true
elseif v<=50+aF.nerve(o)+aF.armed()then g.note=f('˝GTRÈVHˆf@=FÔI”.');aW(g,true)
else o.health=O(5,o.health-20);g.got=0;g.note=f('–£ &TMIz¡ BLW…CzÍH˜yıF◊UW.');aW(g,true)end
end
return true
end)end
local bs
local function dM(g)
local bu=g.up==2 and not g.over and g.own
local S=g.k..':'..g.b.n..':'..g.c..':'..g.at..':'..g.own..':'..g.up..(g.over and 1 or 0)..(g.got>0 and 1 or 0)..(g.dog or 0)if bs and bs.k==S then return bs.out end
local cw=bj.BASE
local aa=bj.build(g.b,g.c,function(v,N,au,as)
local function T(w)local t,a=at(g,w);return as+(a-1)*N,cw-(t-1)*au end
local bA=af(56,au-10)if not g.over then
local b,n=T(g.at)h.man(b+N/2-(g.at==g.own and N*0.24 or 0),n-4,bA,{coat=1,hat='cap',arms={16,48,-15,40},hold=g.got>0 and function(P,z)h.ball(P(-18),z(44),7,3)end or nil})
end
local b,n=T(g.own)if bu then h.man(b+N/2+(g.at==g.own and N*0.2 or 4),n-4,bA,{coat=2,legs=2,hat='scarf',fem=true,face=-1,arms={24,62,-14,46},hold=function(P,z)for d=0,7 do local l=d*0.785;h.path({P(26)+math.cos(l)*8,z(60)+math.sin(l)*8,P(26)+math.cos(l)*16,z(60)+math.sin(l)*16})end;h.ball(P(26),z(60),5,2)end})
elseif not g.over then
h.ball(b+17,n-22,4,2)if g.up==1 then for d=0,2 do h.path({b+24+d*8,n-32-d*4,b+28+d*8,n-37-d*4,b+32+d*8,n-32-d*4})end
else for d=0,2 do local l,m=b+26+d*9,n-36-d*8;h.path({l,m,l+6,m,l,m+6,l+6,m+6})end end
end
if g.dog then local x,p=T(g.dog);h.shape({x+N-34,p-4,x+N-34,p-13,x+N-16,p-14,x+N-14,p-21,x+N-6,p-19,x+N-6,p-13,x+N-11,p-11,x+N-11,p-4},1)end
c.pause(3)for t,_ in ipairs(v)do for a=1,#_ do
local l,m=as+(a-1)*N,cw-(t-1)*au
if a<#_ then h.shape({l+N-4,m-42,l+N+4,m-42,l+N+4,m-3,l+N-4,m-3},2)end
for M,i in ipairs(g.b.st[t]or{})do if i==a then
local q=7;local s,r=af(34,N*0.42),au/q;local k=l+N*0.5
h.shape({k+s-12,m-au-2,k+s+8,m-au-2,k+s+8,m-au+3,k+s-12,m-au+3},2)local o={k,m-3};for d=1,q do o[#o+1]=k+(d-1)*s/q;o[#o+1]=m-d*r;o[#o+1]=k+d*s/q;o[#o+1]=m-d*r end
for d=q,1,-1 do o[#o+1]=k+d*s/q;o[#o+1]=m-d*r+r*1.7>m-3 and m-3 or m-d*r+r*1.7 end
h.shape(o,4)
end end
end end
end,function(b,e,N,au,t,a)local w=cq(g,t,a)if not g.over and w~=bu and w~=g.at then h.slope(b+3,e+3,N-6,au-6,8)end
end)bs={k=S,out=aa}return aa
end
local function ch()local aw=J.get();local g=aw.h
if not g then c.screen='street';return end
if not g.b then local d,a=g.k,g.c;J.enter(d,a,1);g=J.get().h end
if c.Rules.gate('burgle')then return end
c.header(f('–ß '),K(bG[g.k][1])..(g.over and''or f(' sEJUAXt')..g.left))local aa=dM(g)
if c.dry then return end
local v,M,N,au,as=bj.layout(g.b)local aB=c.oy;c.oy=0
C.show(aa)if not bl(g)then for M,w in ipairs(J.near(g,g.at))do
local t,a=at(g,w);local b,e,k=as+(a-1)*N,bj.BASE-t*au,c1(v[t][a])local q=g.seen[w]and 13 or 15
c.cut(b+4,e+4,N-7,20);c.box(b+4,e+4,N-7,20);c.text(b+5,e+6,k,N-9,q,true)
c.hit(b,e,N,au,function()J.step(w)end,k)end end
c.oy=aB
c.bar(408,g.up==2 and f('–• ¡')or g.up==1 and f('ˆG·Uﬁ')or f('–®'),af(100,H(g.noise/g.wake*100)),100)c.bold(16,438,f('ˆ : ')..c.dollars(g.got),400,20)
if not g.over then c.Rules.mark('burgle',440,438)end
local e=c.wrap((g.say and g.say..' 'or'')..g.note,468,444,22,3)+4
if g.over then
c.wrap(g.case and f('ˆrMH–ßN‹ B~.')or f('–£GÈUCYK˚=≈…¸H–≠√“.'),e,444,22)
c.btn(8,610,464,68,f('–£  '),function()G.tx(function()J.get().h=nil end);c.screen='street'end)elseif g.met then
for d,y in ipairs({{'–ë'},{'˜'},{'˛'}})do c.btn(8+(d-1)*156,556,152,72,K(y),function()J.awake(d)end)end
else
local ay=g.seen[g.at]c.btn(8,546,228,60,ay and f('˙')or f('˙ '),function()J.search()end)c.btn(244,546,228,60,ay and f('˙')or f('˙ÀDG'),function()J.search(true)end)
c.btn(8,614,228,60,f('–ó'),J.still)c.btn(244,614,228,60,g.at==g.b.door and f('–£Br+Û')or at(g,g.at)==1 and f('ˆ‹BtV')or f('ˆX*Ì'),J.out)
end
end
G.reg('night',{reset=function()bs,J.look=nil,nil end,screens={burgle=ch,houses=dx}})
end
