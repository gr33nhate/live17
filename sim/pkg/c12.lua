local zOo={}
do
local AY,B7,DE,E,K,a,aS,cx,d,gh,s,y,zZz=Sim.coldEnv[3094]()
zOo[1]=function(v,bt)local c=E.town()if not c.cells[v]then return end
zZz.dU2,zZz.hB1,zZz.qb0=bt,v,c.id
s.home('place')end
zOo[2]=function()local q,b,c=a.st,a.st.hero,E.town()
local p2=#c.cells
B7(c)if zZz.dU2 and y.wardOf(zZz.dU2)~=zZz.hB1 then zZz.dU2=nil end
local function hV(t)local j,h=p2+1,8
local b2,fj,dX={},0,false
for v=1,j do
b2[v]=v<=p2 and a.Civic.ward(c,v)or d(-930)local r=s.width(b2[v],16)fj=fj+r
if r>(p2==4 and(v==1 and 68 or v==j and 78 or 98)or(464-(j-1)*6)//j)-6 then dX=true end
end
for v=1,j do
local el=(464-(j-1)*6)//j
if p2==4 then el=v==1 and 68 or v==j and 78 or 98 end
local aY=b2[v]if dX then el=s.width(aY,16)+(464-(j-1)*6-fj)//j end
s.btn(h,88,el,33,aY,v<=p2 and function()zZz.hB1=v;zZz.dU2=nil end or s.link('city'),false,v==zZz.hB1)
h=h+el+6
end
local o=cx.draw(t,c,zZz.hB1)s.hit(0,126,480,404,function(h,m)local p=cx.touch(h,m)zZz.dU2=p and(zZz.hB1-1)*36+p or nil
end)local bx={}for p=1,36 do
local k=(zZz.hB1-1)*36+p
local g=y.at(c,k)if g and y.isOpen(c,k)then
local cl=b.home and b.home.town==c.id and b.home.plot==k and d(-931)or b.job and b.job.town==c.id and b.job.plot==k and d(-932)
if cl then cx.label(t,p,cl,true)elseif DE[g.id]and not bx[g.id]and k~=zZz.dU2 then bx[g.id]=true;cx.label(t,p,a.T(g.name))end
end
end
if zZz.dU2 then cx.pick(t,zZz.dU2-(zZz.hB1-1)*36)end
s.paper(0,528,480,177)if a.said then
gh(t,534,166)local cg=s.wrap(a.said,17,440)
for g=1,math.min(#cg,7)do s.text(20,542+(g-1)*21,cg[g],17)end
s.hit(8,534,464,166,function()end)return
end
if zZz.dU2 then
local ab,aF=AY(c,zZz.dU2)s.bold(16,536,ab,22)local cg=s.wrap(aF,17,448)for g=1,math.min(#cg,3)do s.text(16,566+(g-1)*21,cg[g],17)end
local g,f=y.at(c,zZz.dU2)local V=zZz.dU2
local cs=g and y.isOpen(c,zZz.dU2)aS(t,12,644,224,52,cs and d(-933)or d(-934),function()s.go('spot',V)end,true)if cs and g.jobs>0 then aS(t,244,644,224,52,d(-935),s.link('work'))
elseif cs and g.cap>0 then aS(t,244,644,224,52,d(-936),s.link('home'))elseif not g or y.condOf(f)==0 then aS(t,244,644,224,52,d(-937),function()s.go('spot',V)end)end
else
s.bold(16,536,y.name(c)..', '..y.class(c),22)
s.text(16,566,K.natName(K.natOf(c))..(c.cap and d(-938)or'')..a.F(d(-939),y.pop(c)),17)s.text(16,590,d(-940),16)aS(t,12,644,224,52,d(-812),s.link('home'),true)
aS(t,244,644,224,52,d(-932),s.link('work'))end
end
return{{'img',0,hV}}end
zOo[62]=function(i)if not i then return{{'h',''}}end
return{{'h',i[1]},{'t',i[2]or''},{'gap',8},{'b',i[3],function()s.back();local l=i[4](i[5]);if type(l)=='string'then a.note(l)end;if not i[6]then a.save()end end},
{'b',d(-811),function()s.back()end}}end
end
do
local _,af,dS,zZz=Sim.coldEnv[3090]()
zOo[3]=function(ay,w,n,G_)local h,m=_(ay,w,0)
local f={}for p=0,12 do local i=math.pi*p/6;f[#f+1]=h+n*math.cos(i);f[#f+1]=m+n*zZz.jx9/zZz.eQ6*math.sin(i)end
af(f);if G_ then dS(f)end
end
zOo[4]=function(ay,w,H,l)
local h,m=_(ay,w,H)local f={}for p=0,3 do
local bo,bC,n=h+3+p*l*0.9,m-3-p*l*0.55,2+p*1.3
for i=0,5 do f[#f+1]=bo-n*math.cos(i*1.05);f[#f+1]=bC-n*math.sin(i*1.05)end
end
af(f)end
end
do
local Fh,M,N,_,a,a7,aF,aq,by,cx,dh,dl,e3,eN,fR,fo,gR,hD,hi,iR,jg,jt,m6,mI,nQ,nl,ps,qu,tT=Sim.coldEnv[3091]()
zOo[5]=function(bf,bg,aT,gr,ex,j)local c={}for g=0,j-1 do
local ay=bf+(aT-bf)*(g+0.5)/j
local h,m=_(ay,bg,0)for p=0,2 do local i,e=m-gr,m-ex;if p%2==1 then i,e=e,i end;c[#c+1]=h-1+p;c[#c+1]=i;c[#c+1]=h-1+p;c[#c+1]=e end
if g<j-1 then local dp,dq=_(bf+(aT-bf)*(g+1.5)/j,bg,0);c[#c+1]=h+1;c[#c+1]=m-ex;c[#c+1]=dp-1;c[#c+1]=dq-ex;c[#c+1]=dp-1;c[#c+1]=dq-gr end
end
aq.path(c)end
zOo[6]=function(bf,b7,aT,bg,b,n,j)iR(bf,b7,aT,bg,b,n,'v',3)Fh(bf+0.02,bg,aT-0.02,1,b-1,j)dh(bf,b7,aT,bg,0,b,{})aF({bf-0.04,bg+0.05,0,aT+0.04,bg+0.05,0,aT+0.04,b7,0})end
zOo[7]=function(bf,b7,aT,bg)local c={}
local function dW(i,e,o,v,j)for g=0,j do local p=g/j;local ay,w=i+(o-i)*p,e+(v-e)*p;for B,H in ipairs({3,5,0,3})do c[#c+1]=ay;c[#c+1]=w;c[#c+1]=H end end end
dW(bf,bg,aT,bg,7);dW(aT,bg,aT,b7,7)aF(c)end
zOo[8]=function(bf,b7,aT,bg,j)local c={}for g=0,j do local ay=bf+(aT-bf)*g/j;local i,e=b7,bg;if g%2==1 then i,e=e,i end;for B,r in ipairs({ay,i,0,ay,e,0})do c[#c+1]=r end end
aF(c)end
zOo[9]=function(w)local c={}for g=0,10 do local ay=g/10;for B,r in ipairs({ay,w-0.03,0,ay,w+0.07,0,ay,w+0.04,0,M(1,ay+0.1),w+0.04,0,M(1,ay+0.1),w,0,ay,w,0,ay,w-0.03,0})do c[#c+1]=r end end
aF(c)end
zOo[10]=function(bf,aT,w,b,gK)jt(bf,w-0.05,aT,w+0.05,b,0);dh(bf,w-0.05,aT,w+0.05,1,b,{nl=gK,wh=3,dark=2})end
zOo[11]=function()aq.flag(0.42,0.42,40,10);fo(0.42,0.42,9,9,20,29,'dome')
qu(0.3,0.5,0.56,0.8,15,7,4)e3(0.1,0.16,0.88,0.6,18,2,8);by(0.85,0.85,13);by(0.1,0.9,12);return 46
end
zOo[12]=function()aq.redcross(0.42,0.34,46,13)e3(0.52,0.54,0.88,0.84,13,1,3);e3(0.14,0.16,0.74,0.54,36,4,6);aq.car(0.3,0.8,true);by(0.12,0.78,11);return 56
end
zOo[13]=function()aq.redcross(0.4,0.4,30,11);e3(0.16,0.2,0.7,0.62,21,2,5);by(0.84,0.7,15);by(0.8,0.88,12);by(0.4,0.86,10);return 40 end
zOo[14]=function()jt(0.14,0.56,0.86,0.8,11,0);nl(0.2,0.5,0.7,7,5);nl(0.55,0.85,0.7,7,5)
aF({0.16,0.8,0,0.16,0.8,11});aF({0.5,0.8,0,0.5,0.8,11});aF({0.84,0.8,0,0.84,0.8,11})e3(0.14,0.16,0.6,0.4,14,1,5,3);by(0.8,0.28,14);return 24
end
zOo[15]=function()nl(0.02,0.3,0.84,9,4);nl(0.34,0.62,0.84,9,4);nl(0.66,0.9,0.84,10,2);m6(0.84)
local h,m=_(0.5,0.56,33)gR(0.4,0.36,0.6,0.56,40,12);aq.path({h-6,m-6,h-2,m-5,h-2,m,h-6,m-1,h-6,m-6,h-4,m-3,h-3,m-4});dh(0.4,0.36,0.6,0.56,14,40,{})gR(0.08,0.28,0.92,0.58,14,8);dh(0.08,0.28,0.92,0.58,0,14,{nl=9,wh=6});return 58
end
zOo[16]=function()
local h,m=_(0.44,0.68,13);aq.path({h-7,m-4,h+5,m+3,h+5,m-5,h-7,m-12,h-7,m-4,h-7,m-12,h-1,m-3,h+5,m-5})gR(0.16,0.22,0.74,0.66,20,9);dh(0.16,0.22,0.74,0.66,0,20,{nl=5,wh=5});by(0.86,0.56,14);by(0.6,0.88,11);return 36
end
zOo[17]=function(l,dd)local b=dd>=1950 and 52 or 34;e3(0.24,0.22,0.68,0.64,b,a7(b/7),5);e3(0.16,0.2,0.86,0.8,8,1,7);return b+6 end
zOo[18]=function()gR(0.66,0.24,0.84,0.42,42,9);dh(0.66,0.24,0.84,0.42,0,42,{nl=1,fl=5})jt(0.12,0.26,0.64,0.68,17);for g=0,2 do local bf,aT=0.16+g*0.16,0.27+g*0.16;aF({bf,0.68,0,bf,0.68,11,aT,0.68,11,aT,0.68,0,bf,0.68,4,aT,0.68,4,aT,0.68,8,bf,0.68,8})end
dh(0.12,0.26,0.64,0.68,0,17,{});aq.car(0.46,0.88,true);return 54
end
zOo[19]=function()qu(0.2,0.14,0.8,0.7,19,12,6);by(0.12,0.88,11);by(0.9,0.82,12);return 38 end
zOo[20]=function(l,B,B,cF)if not cF then aq.smoke(0.2,0.2,60,8);aq.smoke(0.4,0.2,50,7)end
fo(0.86,0.72,6,6,0,12,'dome')for g=3,0,-1 do
local bf,aT=0.08+g*0.17,0.25+g*0.17
aF({bf,0.84,14,bf,0.84,23,aT,0.84,14,aT,0.38,14,bf,0.38,23,bf,0.84,23})local i,e={_(bf,0.84,23)},{_(bf,0.38,23)};local o,v={_(aT,0.38,14)},{_(aT,0.84,14)}aq.hatch(i[1],i[2],e[1],e[2],o[1],o[2],v[1],v[2],4);fR({bf,0.84,14,bf,0.84,23,bf,0.38,23,aT,0.38,14,aT,0.84,14})
end
dh(0.08,0.38,0.76,0.84,0,14,{nl=8,wh=6});fo(0.2,0.2,4,3,0,60);fo(0.4,0.2,4,3,0,50);mI(0.04,0.04,0.96,0.95);return 62
end
zOo[21]=function(l)local b=l%3==0 and 24 or 15
tT(0.18,0.68,0.64,11)if b>20 then jt(0.16,0.22,0.7,0.64,b)else gR(0.16,0.22,0.7,0.64,b,8)end
if b>20 then dh(0.16,0.22,0.7,0.64,12,b,{nl=5,wh=5})end
dh(0.16,0.22,0.7,0.64,0,M(b,12),{nl=3,w=5,wh=4});if b<=20 then dh(0.16,0.22,0.7,0.64,12,b,{})end
by(0.86,0.5,12);by(0.5,0.9,10);return b+10
end
zOo[22]=function(l)aq.flag(0.46,0.5,70,12);gR(0.37,0.42,0.57,0.62,46,24,2)local h,m=_(0.47,0.62,38);aq.path({h-3,m-3,h+3,m,h+3,m+5,h-3,m+2,h-3,m-3,h,m+1,h+1,m-2})dh(0.37,0.42,0.57,0.62,10,46,{});gR(0.1,0.2,0.88,0.6,20,9)dh(0.1,0.2,0.88,0.6,0,20,{nl=8,fl=2,wh=5});by(0.14,0.86,11);by(0.86,0.84,12);return 82
end
zOo[23]=function()qu(0.22,0.2,0.78,0.72,22,10,5);aq.car(0.5,0.92,true);return 40 end
zOo[24]=function(l)local i,e={_(0.2,0.62,22)},{_(0.66,0.62,22)}aq.path({i[1],i[2],e[1],e[2],e[1],e[2]-9,i[1],i[2]-9,i[1],i[2],i[1]+3,i[2]-3,i[1]+6,i[2]-4,e[1]-5,e[2]-7,e[1]-3,e[2]-3});aq.mark({i[1],i[2],e[1],e[2],e[1],e[2]-9,i[1],i[2]-9})
e3(0.14,0.2,0.74,0.64,18,1,0);ps(0.42,0.64,9);by(0.88,0.7,13);return 34
end
zOo[25]=function(l)for B,o in ipairs({{0.88,0.88,16},{0.6,0.9,15},{0.9,0.56,17},{0.26,0.9,14}})do by(o[1],o[2],o[3])end
local h,m=_(0.52,0.56,0);aq.path({h-6,m-2,h-1,m-2,h+4,m,h+9,m});aq.path({h-10,m+2,h-4,m+3})aq.disc(0.52,0.56,15,true);aq.disc(0.52,0.56,18)for B,o in ipairs({{0.88,0.2,17},{0.14,0.6,17},{0.5,0.16,16},{0.18,0.24,18}})do by(o[1],o[2],o[3])end
return 26
end
zOo[26]=function()aF({0.76,0.3,0,0.76,0.3,58,0.2,0.3,58,0.2,0.3,55,0.79,0.3,55,0.79,0.3,0});aF({0.3,0.3,55,0.3,0.3,34})
dh(0.2,0.26,0.68,0.66,0,16,{nl=4,fl=1,wh=6})for g=0,4 do aF({0.2+g*0.12,0.66,16,0.2+g*0.12,0.66,30})end
aF({0.2,0.66,23,0.68,0.66,23,0.68,0.26,23});aF({0.2,0.66,30,0.68,0.66,30,0.68,0.26,30})local h,m=_(0.46,0.86,0);aq.path({h-9,m,h-3,m-5,h+3,m-5,h+9,m,h-9,m});return 60
end
zOo[27]=function()aq.smoke(0.8,0.3,40,7);fo(0.8,0.3,3,2,0,40);iR(0.1,0.16,0.4,0.84,13,9,'v');dh(0.1,0.16,0.4,0.84,0,13,{nl=2});iR(0.42,0.4,0.72,0.84,13,9,'v');dh(0.42,0.4,0.72,0.84,0,13,{nl=2});return 44 end
zOo[28]=function(l,B,B,B,w)
if w==2 then by(0.84,0.72,15,true);eN(0.16,0.2,0.44,0.4,11,10,'v',2);nQ(0.14,0.72,0.56,0.9,6);nQ(0.66,0.14,0.92,0.5,4);return 28
elseif w==3 then eN(0.4,0.3,0.46,0.36,11,10,'u',2);eN(0.12,0.62,0.22,0.22,7,6,'v',0);by(0.84,0.84,12);mI(0.08,0.08,0.94,0.94);return 26
elseif w==4 then by(0.2,0.3,16);by(0.8,0.8,13,true);eN(0.4,0.36,0.3,0.3,8,8,l%2==0 and'u'or'v',1);return 24
elseif w==5 then by(0.84,0.3,14);eN(0.2,0.2,0.46,0.4,12,10,'v',2);jt(0.2,0.6,0.66,0.8,7);for g=0,3 do aF({0.2+g*0.15,0.8,0,0.2+g*0.15,0.8,7})end;aF({0.66,0.6,0,0.66,0.6,7});return 28 end
by(0.18,0.8,13);eN(0.28,0.24,0.5,0.4,12,11,l%2==0 and'u'or'v',3);mI(0.1,0.12,0.92,0.92);return 28
end
zOo[29]=function(l,B,B,B,w)if w==2 then
fo(0.3,0.34,2,2,0,30);gR(0.16,0.2,0.7,0.66,15,9);dh(0.16,0.2,0.7,0.66,0,15,{nl=3,wh=5,dark=2});by(0.86,0.84,13);mI(0.08,0.08,0.94,0.94);return 30
elseif w==3 then
eN(0.2,0.22,0.46,0.44,12,18,'v',2);aF({0.38,0.66,17,0.38,0.66,23,0.48,0.66,23,0.48,0.66,17,0.38,0.66,17});by(0.84,0.3,14);nQ(0.6,0.72,0.92,0.92,4);return 34
elseif w==4 then eN(0.52,0.5,0.34,0.32,9,9,'u',2);eN(0.14,0.16,0.34,0.34,10,9,'v',1);by(0.8,0.26,14);by(0.24,0.78,12);return 28 end
by(0.84,0.72,15);eN(0.16,0.2,0.5,0.42,13,11,l%2==0 and'u'or'v',3);nQ(0.14,0.72,0.56,0.9,7);return 30
end
zOo[30]=function(l)by(0.86,0.2,13);nQ(0.5,0.5,0.92,0.92,7);eN(0.1,0.56,0.3,0.3,8,8,'u',1);eN(0.14,0.14,0.4,0.3,11,9,'v',2);mI(0.06,0.06,0.95,0.95);return 26 end
zOo[31]=function(l)for g=0,2 do local i,e={_(0.56,0.6+g*0.1,3)},{_(0.92,0.6+g*0.1,3)};aq.path({i[1],i[2],e[1],e[2],e[1],e[2]-3,i[1],i[2]-3,i[1],i[2]})end
aq.smoke(0.2,0.2,30,6);fo(0.2,0.2,3,2,0,30);iR(0.1,0.28,0.76,0.52,12,9,'u',4);dh(0.1,0.28,0.76,0.52,0,12,{nl=0});by(0.2,0.86,13,true);return 34
end
zOo[32]=function(l)tT(0.18,0.7,0.66,10);jt(0.16,0.22,0.72,0.64,14);dh(0.16,0.22,0.72,0.64,0,14,{nl=4,w=4,wh=5});for g=0,2 do aq.disc(0.3+g*0.2,0.86,4)end;by(0.88,0.5,12);return 24 end
zOo[33]=function(l)eN(0.56,0.5,0.32,0.34,11,9,'u',2);gR(0.12,0.16,0.6,0.46,22,9);dh(0.12,0.16,0.6,0.46,0,22,{nl=4,fl=2,wh=4});mI(0.08,0.08,0.94,0.94);return 34 end
zOo[34]=function(l)aq.smoke(0.72,0.3,30,7);fo(0.72,0.3,3,2,0,30);eN(0.14,0.24,0.5,0.42,11,9,'u',2);fo(0.8,0.74,7,7,0,8);by(0.2,0.86,12);return 34 end
zOo[35]=function(l)aq.flag(0.4,0.4,22,12);gR(0.14,0.2,0.78,0.62,16,9);ps(0.46,0.62,8);dh(0.14,0.2,0.78,0.62,0,16,{nl=6,wh=5});by(0.88,0.8,13);return 34 end
zOo[36]=function()qu(0.3,0.5,0.62,0.74,13,6,3);e3(0.16,0.18,0.8,0.52,18,2,6);by(0.86,0.84,13);by(0.14,0.86,12);return 30 end
zOo[37]=function()aq.disc(0.5,0.5,34);aq.disc(0.5,0.5,26);aq.disc(0.5,0.5,16)
aF({0.5,0.26,0,0.5,0.74,0});aq.flag(0.14,0.14,0,16);aq.flag(0.86,0.14,0,16);return 18
end
zOo[38]=function(l)aq.smoke(0.8,0.26,34,6);fo(0.8,0.26,3,2,0,34);jt(0.12,0.2,0.7,0.6,24);ps(0.42,0.6,8);dh(0.12,0.2,0.7,0.6,0,24,{nl=6,fl=3,wh=4});by(0.84,0.8,13);return 40 end
zOo[39]=function()aq.flag(0.5,0.44,30,12);qu(0.16,0.16,0.84,0.72,22,12,7);return 44 end
zOo[40]=function(l)local i,e={_(0.2,0.64,26)},{_(0.7,0.64,26)};aq.path({i[1],i[2],e[1],e[2],e[1],e[2]-8,i[1],i[2]-8,i[1],i[2]});aq.mark({i[1],i[2],e[1],e[2],e[1],e[2]-8,i[1],i[2]-8});e3(0.16,0.2,0.74,0.64,24,3,6);by(0.88,0.76,12);return 36 end
zOo[41]=function(c,v)return'art'..c.id..'_'..v..'.txt'end
zOo[42]=function(c,v,o)if not(ctx and ctx.storage)then return end
a.room()local bP={o.key,table.concat(o.tall,',')}
for g=1,#o.out do bP[#bP+1]=table.concat((aq.unpack(o.out[g])),',')end
pcall(function()ctx.storage:write(hi(c,v),table.concat(bP,'\n'))end)end
zOo[43]=function(c,v,L)if not(ctx and ctx.storage)then return end
a.room()local W,l=pcall(function()return ctx.storage:read(hi(c,v))end)
if not W or type(l)~='string'or l:sub(1,#L+1)~=L..'\n'then return end
local o,j={key=L,out={},tall={}},0
for aO in l:gmatch('[^\n]+',#L+2)do
j=j+1
local f=j==1 and o.tall or{}local g=0
for w in aO:gmatch('-?%d+')do g=g+1;f[g]=math.tointeger(tonumber(w))end
if j>1 then o.out[j-1]=aq.pack(f)end
end
if#o.out>0 then return o end
end
zOo[44]=function(h,m)local e4=cx.cache and cx.cache.tall or{}for O=2*dl-2,0,-1 do
for k=N(0,O-dl+1),M(dl-1,O)do
local j=(O-k)*dl+k+1
local bo,bC=cx.spot(j)
local bZ=math.abs(h-bo)if bZ<=hD and m<=bC+jg*(1-bZ/hD)and m>=bC-N((e4[j]or 0)*(bZ<hD*0.62 and 1 or 0),jg*(1-bZ/hD))then return j end
end
end
end
end
do
local K,a,d,y=Sim.coldEnv[3109]()
zOo[45]=function(c,g)local j=g.need
return y.pop(c)<g.pop and d(-6730)or(j=='rail'and not y.rail(c)or j=='water'and K.around(c,'w')==0 or j=='forest'and K.around(c,'f')==0 or j=='hills'and K.around(c,'h')==0)
and d(-6731)or a.Towns and a.Towns.dry(c,g.id)and d(-6732)or nil
end
end
do
local w2=Sim.coldEnv[3120]()
zOo[46]=function(dM)local k=0
for n in w2:gmatch('[^|]+')do
k=k+1
local u={n:match('^(%a+) (%d+) (%S+) (%d+) (%d+) (%d+) (%d+) (%d+) (%S+) (.*)$')}if k==dM or u[1]==dM then for g=2,9 do u[g]=math.tointeger(tonumber(u[g]))end;u.i=k;return u end
end
end
end
do
local a=Sim.coldEnv[3136]()
zOo[47]=function(b,k)if k==6 then
for B,g in ipairs(a.st.fam and a.st.fam.kids or{})do
if not g.away and a.st.day-g.b>=6*336 and a.st.day-g.b<18*336 then return true end
end
return false
end
return k~=3 and k~=8 or b.home and b.home.town==b.town
end
end
do
local X,a,b1,y=Sim.coldEnv[3139]()
zOo[48]=function(c)local P=y.find(c,'food')local bL=P[1]local f=a.st.hero.plan
if not f or b1(f)~=3 then return bL end
for B,k in ipairs(P)do
if X.costOf(X.by.buy_food,c,k)<X.costOf(X.by.buy_food,c,bL)then bL=k end
end
return bL
end
end
do
local Ag,K,a,bj,c5,nF,p1,y=Sim.coldEnv[3112]()
zOo[49]=function()local q=a.st
if not q or q.past then return end
local co,a9,bq,F=q.seed,q.y0,p1(),{}local m=a9-50
while m<a9-1 do
local n=bj(co,m,7101)local Q=({'w','s','c','h','f','w','s'})[n%7+1]local i,e=bq[n//7%#bq+1],bq[n//70%#bq+1]if i==e then e=bq[(n//70+1)%#bq+1]end
local II,aP=c5:get('sick'),n//700%5+1
if Q=='s'then
aP=nil
for g,u in ipairs(II)do if u[4]<=m and m<=u[5]and(not aP or n%2==0)then aP=g end end
if not aP then Q='h'end
end
if Q=='f'then e=bj(co,m,7102)%#q.towns+1 end
F[#F+1]=m..' '..Q..' '..i..' '..e..' '..(aP or 1)..' '..(2+n//3500%4)
m=m+4+n//5%9
end
q.past=F
end
zOo[50]=function(e)local q=a.st
Ag()e[#e+1]={'note',a.T(nF:get('n'))}for k=#(q.past or{}),1,-1 do
local m,g,i,o,aP,dn=q.past[k]:match('(%d+) (%a) (%d+) (%d+) (%d+) (%d+)')
i,o,aP=tonumber(i),tonumber(o),tonumber(aP)local l
if g=='w'then l=a.F(a.T(nF:get('w')),K.natName(i),K.natName(o),a.T(nF:get('why')[aP]),dn)elseif g=='s'then l=a.F(a.T(nF:get('s')),a.T(c5:get('sick')[aP][1]),K.natName(i))elseif g=='f'then l=a.F(a.T(nF:get('f')),y.name(q.towns[o]or q.towns[1]))
else l=a.F(a.T(nF:get(g)),K.natName(i))end
e[#e+1]={'s',m..'. '..l}end
end
end
do
local G,a,c2,d,dK,gf,kW,om,pY,s,zZz=Sim.coldEnv[3100]()
zOo[51]=function(e)local v=a.st.diary or{}if#v==0 then e[#e+1]={'t',d(-2245)};return end
local ld,V={},1
for k=#v,1,-1 do
local A=v[k][1]//28
if ld[#ld]~=A then ld[#ld+1]=A;if A==zZz.u23 then V=#ld end end
end
local A=ld[V]e[#e+1]={'img',46,function(t,h,m,r)if ld[V+1]then
t:rect(h,m,64,38);s.chevron(h+32,m+19,true)s.hit(h,m,64,38,function()zZz.u23=ld[V+1];s.page=1 end)end
s.mid(h,r,m+6,pY(om(A*28)),22,true)if V>1 then
t:rect(h+r-64,m,64,38);s.chevron(h+r-32,m+19)
s.hit(h+r-64,m,64,38,function()zZz.u23=ld[V-1];s.page=1 end)end
end}local ja=gf('rub')for k=#v,1,-1 do
local u=v[k]if u[1]//28==A then
local aa=u[1]local JJ=a.dmy(aa):gsub('^0','')..' · '..G(ja[u[2]]or ja.life)local cg=s.wrap(c2.line(u),20,446)
local e4=24+#cg*26
e[#e+1]={'img',e4+12,function(t,h,m,r)s.text(h,m,JJ,16)for g,J in ipairs(cg)do s.text(h,m+22+(g-1)*26,J,20)end
t:line(h-2,m+e4+5,h+r+2,m+e4+5)end}elseif u[1]//28<A then break end
end
end
zOo[52]=function(e)local l2=dK().iss
if#l2==0 then e[#e+1]={'t',d(-2246)}end
for k=#l2,1,-1 do
local j=l2[k].n
e[#e+1]={'b',pY(j),function()c2.view=j;s.go('press')end}
e[#e+1]={'s',(kW(l2[k].a[1]))}e[#e+1]={'gap',6}end
e[#e+1]={'b',d(-2247),function()c2.view=nil;s.go('press')end}end
end
do
local E,N,a,ai,al=Sim.coldEnv[3119]()
zOo[53]=function(k,c)local f=al:get(76)[k];a.Press.note('life',{f[1],f[2]},0,{c[1],c[2]})end
zOo[54]=function(x,vw)return{f=x,n=ai(12),s=ai(16),age=N(18,E.age()+(vw and vw+(vw>0 and ai(10)or 0)or ai(21)-9))}end
end
do
local no,qc,y=Sim.coldEnv[3099]()
zOo[55]=function(c,k)local g,f=y.at(c,k)local w
if not g or y.condOf(f)==0 then w=qc(c,k)else
w=no(c,k)//100*(30+y.condOf(f)*7)
if y.stageOf(f)==2 then w=w//5*3 end
w=w+y.land(c)end
local f1=y.spot(c,k)return w//100*f1+w%100*f1//100
end
end
do
local E,G,a,ag,au,bj,d,f5,qc,s,y=Sim.coldEnv[3108]()
zOo[56]=function(c,k,f)local g=ag.list[f&63]
return f>>6&3==2 or g.cap>0 and g.cap<=8 and f>>8&255==0 or bj(a.st.seed,c.id*1000+k,954+a.st.day//56)%5==0
end
zOo[57]=function(c,k)local w=qc(c,k)local A=a.st.mon
local v=A and A.o[c.id*1000+k]if v then
local aE=(c.plots[k]or 0)>>16&3
if v.a and aE==0 then return v.a end
if v.paid and aE==2 and(v.f or a.st.day-v.u<336)and v.paid*5//4<w then return v.paid*5//4 end
end
return w
end
zOo[58]=function()local c=E.town()local e={{'h',d(-6141)},{'s',y.name(c)..d(-6142)}}local dm=0
for k=1,#c.plots do
local f=c.plots[k]if f==0 then
dm=dm+1
if dm<=3 then e[#e+1]={'b',d(-6143),function()s.go('spot',k)end,au(y.land(c))}end
elseif f>>16&3==0 and f>>6&3~=1 and f>>18&15>0 and f5(c,k,f)then
e[#e+1]={'b',G(y.at(c,k).name)..(f>>6&3==2 and d(-6144)or''),function()s.go('spot',k)end,au(y.price(c,k))}end
end
if#e==2 then e[#e+1]={'t',d(-6145)}end
return e
end
end
do
local CN,M,N,Y,ag,fn,jM,y=Sim.coldEnv[3110]()
zOo[59]=function(c,v)local O,j,qk,mf,uU,A0,sD=0,0,0,0,0,0,0
for k=(v-1)*36+1,M(#c.plots,v*36)do
local f=c.plots[k]
local g=ag.list[f&63]if g then
local bl=y.condOf(f)if bl==0 then qk=qk+1 else O,j=O+bl,j+1 end
if bl>0 and y.stageOf(f)==0 then
if ag.retail(g)or g.id=='school'or g.id=='hospital'or g.id=='clinic'or g.id=='bank'or g.id=='post'then sD=sD+1 end
if g.cat=='prod'and g.jobs>=8 then mf=mf+1 elseif g.id=='park'then uU=1 elseif g.id=='police'then A0=1 end
end
end
end
local cC=jM(c)local jW=Y(3+fn(c)+M(3,c.folk//N(y.pop(c),1)//400)-cC.un//3+CN(c,v)*3+uU-(mf>=3 and 1 or 0)-(qk>=8 and 2 or qk>=4 and 1 or 0),1,10)
local k3=Y(cC.clean+uU*2-mf-qk//3,1,10)local jb=Y(cC.safe+(jW-5)//2+A0,1,10)return{clean=k3,services=sD,prestige=Y((jW+k3+jb+M(10,sD*2))//4,1,10),wealth=jW,cond=j>0 and O//j or 1,safe=jb}
end
end
do
local a=Sim.coldEnv[3125]()
zOo[60]=function(c)local w=0
local u=a.Civic and a.Civic.econ and a.Civic.econ(c)w=w+(u==1 and 10 or u==3 and-8 or u==4 and-20 or 0)local cC=a.Civic and a.Civic.scales and a.Civic.scales(c)if cC then w=w+((cC.safe or 5)-5)*3 end
if a.Towns and a.Towns.gone and a.Towns.gone(c)then w=w-40 end
if a.Towns and a.Towns.sick and a.Towns.sick(c)then w=w-5 end
return w
end
end
do
local EC,G,S,al,d,dB,gv,hW,nN,tM,tN,zn=Sim.coldEnv[3118]()
zOo[61]=function()local H,b=dB(),S()local e,cd={{'h',d(-9989)},{'s',d(-9990)..#H.al..d(-8443)}},{}
for B,z in ipairs(H.al)do
local i,v=nN(z),H.ad[z]cd[z]=true
e[#e+1]={'s',G(i[2])..': '..G(tN(i))..' '..zn(i)}local w=tM(i,H,b)e[#e+1]={'bar',v and d(-9991)..v or'',v and 100 or w,v and''or i[1]=='clean'and H.dirty and d(-9992)or w..'%'}
end
if#H.al>=3 or b.dead then
e[#e+1]={'t',d(-9993)}
return e
end
e[#e+1]={'t',d(-9994)..(3-#H.al)..d(-9995)}for B,i in ipairs(al:get(23))do
if not cd[i[1]]then
local ab,bW=G(i[2]),G(tN(i))
e[#e+1]=hW(ab..' · '..zn(i),bW,gv(ab..'?',bW..d(-9996),d(-5987),EC,i))end
end
return e
end
end
do
local Du,E,FE,a,aE,aF,cc,d,da,f_,fh,g9,h6,h9,hW,iV,ih,iw,j7,kN,kd,lX,la,lt,nX,s=Sim.coldEnv[3105]()
zOo[63]=function()local fY,J=0,0
for z in pairs(j7())do
local j=aE(z)if h9[z]and j>0 then
local B,B,B,B,B,B,r,w=ih(z)if h6(z)then j=j-1 end
fY,J=fY+r*j,J+w*j
end
end
return fY,J
end
zOo[64]=function()local t,b=da(),a.st.hero;local w=t.cars[t.car or 0];if w and w.t==b.town then return w end end
zOo[65]=function()local b,t=a.st.hero,da()local fY=80+20*(b.stats and b.stats[1]or 4)-(b.body and a.BodyParts.works(b,'legs')>=1 and 40 or 0)local J=40+Du[t.bag]*10
local w=nX()if w then local o=g9:get(w.m);fY,J=fY+o.kg*10,J+o.l*10 end
return fY,J
end
zOo[66]=function()local c=E.town()local t,wg,ah=da(),j7(),la(c)local fY,J=f_()local eS,l7=fh()
local e={{'h',aF(16+t.bag)},{'bar',d(-4335)..kd(eS)..d(-4336),fY*100//eS,kd(fY)},{'bar',d(-4337)..kd(l7)..d(-4338),J*100//l7,kd(J)},{'gap',6}}a.Archive.rows(e)local dv={}for z in pairs(wg)do if h9[z]and aE(z)>0 then dv[#dv+1]=z end end
table.sort(dv,function(h,m)local f,p=h6(h),h6(m);if f~=p then return f end;return h<m end)if#dv==0 then e[#e+1]={'t',d(-4339)}end
for B,z in ipairs(dv)do
e[#e+1]={'img',72,function(B,B,m)
local u,bn,p=kN:get(z),h6(z),aE(z)local r=t.w[z]local aJ=(lX(z,'n')or z==2)and d(-4323)or lt(z)and(bn and d(-4340)or d(-4341))hW(m,66)s.bold(18,m+6,(bn and d(-4342)or'')..a.T(u[1])..(p>1 and' x'..p or''),20)
local l=(r and d(-4343)..r..(u[2]and' · 'or'')or'')..(u[2]and a.T(u[2])or'')for g,aO in ipairs(s.wrap(l,14,aJ and 312 or 440))do if g<=2 then s.text(18,m+14+g*16,aO,14)end end
if aJ then s.btn(338,m+9,128,48,aJ,function()if lt(z)then cc(FE(z))else cc(iw(z))end end)end
end}end
e[#e+1]={'gap',6}if ah.food or ah.goods then e[#e+1]={'b',ah.goods and d(-4329)or d(-4330),s.link('shop')}end
e[#e+1]={'b',d(-4344),s.link('th_store'),nil,not iV(c)and d(-462)or nil}
e[#e+1]={'b',d(-4345),s.link('garage')}return e
end
end
do
local d,s=Sim.coldEnv[3126]()
zOo[67]=function(e)
e[#e+1]={'g',{d(-12715),s.link('keeps')},{d(-45),s.link('shelf')}}end
end
do
local D1,DM,DQ,G8,M,a,bJ,bP,b_,cr,dN,ds,eh,eo,fE,iL,jq,k5,kk,ls,w8,zZz=Sim.coldEnv[3087]()
zOo[68]=function(x,a6,dx)local eY=zZz.bv1 and 1 or 0
local g3=(a6>=58 and x[3]==1)and 3 or a6>=66 and 3 or x[3]local a1=DQ[x[11]]if a6<15 then a1={12.6,55,1,1};x[8],x[9],x[10],x[1]=1,x[9]%2==1 and 3 or 1,1,x[1]%2==1 and 2 or 3;if x[4]==3 then x[4]=2 end;if x[5]==3 then x[5]=5 end end
local gP,bT,Hh,bb=a1[1],a1[2],64+a1[3],75+a1[4]
local eU=D1:get(x[1])local r=eU[7]local eB,e=x[10],x[8]local fq=w8:get(x[2])or nil
if fq and fq[2]and(eB==4 or eB==5 or eB==10 or eB==11)and not fq[1]and not fq.two then fq=w8:get(2)end
local function i0(f,IZ,hz)local q={}for g,p in ipairs(IZ or{})do q[g]=bJ(p,true)end
if g3==1 then eh(f,zZz.bv1 and q or nil)else fE(f);if g3==2 then if zZz.bv1 then bP(f,2,q,1.2)else bP(f,2,nil,1.2)end else for B,p in ipairs(q)do b_(p,0)end end;b_(f,eY)end
end
if fq and fq[1]then i0(bJ(fq[1]),fq[4])end
local gx=fq and fq[1]
if gx then fE({38,74,62,74,63,100,37,100,38,74})end
eo({bJ({39,78,38.5,90,34,96},true),bJ({61,78,61.5,90,66,96},true)},eY)bP({40,80,60,80,61,92,54,94,40,87,40,80},zZz.bv1 and 2 or 3)local o=x[9]local fz=bJ({0,113,5,102,20,96,36,92,50,99,64,92,80,96,95,102,100,113},true)
local cF={table.unpack(fz)};cF[#cF+1],cF[#cF+2]=0,113
if gx or o~=2 and o~=6 and o~=7 then fE(cF,not gx and 96)end
local Je={48,100,52,100,54,113,46,113,48,100}if o==1 then eo({{36,92,42,104,50,99,58,104,64,92},{50,100,50,113}},eY);jq(52.5,107,1);kk({70,96,95,102,100,113,76,113,70,96})
elseif o==2 then eh(cF);fE({37,91,50,114,63,91,50,98,37,91});eo({{37,91,43,103,50,99,57,103,63,91}},0);eh(Je);ds(24,103,8,1);ds(30,96,1,9);ds(69,96,1,9)elseif o==3 then eo({bJ({36,91,42,98,50,100,58,98,64,91},true),bJ({33,94,40,102,50,104,60,102,67,94},true)},eY);for g=0,5 do local h=8+g*14;b_({h,111,h+4,105,h+8,111,h+12,105},0)end
elseif o==4 then bP(cF,3,{bJ({34,93,41,106,50,110,59,106,66,93},true)},-0.6);fE(bJ({36,90,42,104,50,108,58,104,64,90,50,98}));b_(bJ({35,92,41,105,50,109,59,105,65,92},true),eY);for g=0,6 do local i=0.5+g*0.357;jq(50+k5(i)*12,91+ls(i)*9,1.3)end
elseif o==5 then bP(cF,2,nil,0.5);fE({37,91,50,114,63,91,50,98,37,91});eo({{36,91,30,101,38,103,49,113},{64,91,70,101,62,103,51,113},{38,92,44,102,50,99,56,102,62,92}},eY)elseif o==6 then eh(cF);eh({37,84,63,84,65,97,35,97,37,84});ds(38,90,24,1);ds(38,94,24,1)
elseif o==7 then eh(cF);fE({41,92,50,99,59,92,57,97,50,101,43,97,41,92});for g=0,2 do ds(49,103+g*4,2.4,2.4)end;for B,p in ipairs({8,78})do ds(p,100,14,1);ds(p,103,14,1)end;ds(34,97,1,8);ds(65,97,1,8)elseif o==8 then eo({{37,92,43,102,50,99,57,102,63,92}},eY);eh({30,94,35,92,38,105,62,105,65,92,70,94,70,113,30,113,30,94});ds(33,101,3,3);ds(64,101,3,3);ds(43,109,14,1)
else eo({{37,92,40,106,50,113,60,106,63,92},{43,95,50,102,57,95}},eY);kk({43,95,50,101,57,95,57,106,50,111,43,106,43,95},0.2);b_(bJ({33,94,34,106,42,110,44,107},true),2);b_(bJ({67,94,68,103,66,108},true),2);jq(66,109,2.4)end
b_(fz,eY)for B,p in ipairs({-1,1})do local u=bJ({50+p*(r-2),46,50+p*(r+3),43,50+p*(r+5.5),48,50+p*(r+3.5),56,50+p*(r-1),61});if gx then fE(u)end;b_(u,eY);if zZz.bv1 then b_(bJ({50+p*(r+3),47,50+p*(r+0.5),51,50+p*(r+2.5),55},true),0)end end
local BR=bJ(G8(eU));fE(BR,not gx and 74)local IC={50+eU[5]+0.5,eU[6],50+eU[7],eU[8],50+eU[9],eU[10],50+eU[11],eU[12],50+eU[13],eU[14],50+eU[13]-4,eU[14]-2,50+eU[11]-6,eU[12]-3,50+eU[9]-9,eU[10],50+eU[7]-5,eU[8]+3,50+eU[5]-3,eU[6]+2}
kk(bJ(IC),0.85);b_(BR,eY)local u=x[4]for B,p in ipairs({-1,1})do
local h=50+p*gP
local function _(...)local c={...};for k=1,#c,2 do c[k]=h+p*c[k];c[k+1]=bT+c[k+1]end;return c end
local b=u==2 and 4.2 or u==3 and 2 or u==5 and 2.6 or 3.3
local cw=u==6 and bJ(_(-6.5,1.5,-2,-2.6,3,-b-0.4,7.5,-2.2),true)or u==5 and bJ(_(-6.5,-0.6,-2,-b,3,-b+0.4,7,1.4),true)or bJ(_(-6.5,0.8,-2.5,-b+0.3,2.5,-b,7,-0.2),true)
local cJ=bJ(_(-6.5,0.8,-2,b*0.75,3,b*0.7,7,u==6 and-2 or u==5 and 1.4 or-0.2),true)local zO=u==2 and 2.7 or 2.4
eh(iL(h,bT-(u==3 and 0.2 or 0.5),zO,10,M(zO,b-0.4)))if zZz.bv1 then ds(h-1.3,bT-1.9,1.1,1.1)end
b_(cw,zZz.bv1 and 2 or dN.coarse and 0 or 1);if not dN.coarse then b_(cJ,0)end
if zZz.bv1 and u~=3 then b_(bJ(_(-5,-b-1.2,1,-b-2.6,7,-b+0.2),true),0)end
if u==4 then eo({_(6.5,-0.4,10,-3),_(4.5,-2.4,7.5,-5.6),_(2,-3.2,3.6,-6.4)},0)end
if u==5 or a6>=50 then b_(bJ(_(-5,b+1.8,1,b+3.6,6,b+1.4),true),0)end
if zZz.bv1 then kk(_(-6,-5,-9.5,-4,-10,4,-7,2,-6,-5),p>0 and 0.9 or 2.2,2)end
local n=x[5]local c=n==3 and 3.6 or n==5 and 1 or n==6 and 3 or 2.2
local i,A,H=-9.5,-10.5,-7.5
if n==2 then i,A,H=-8.5,-12.5,-8 elseif n==4 then i,A,H=-11.5,-10.5,-6 elseif n==6 then i,A,H=-7,-10,-10.5 elseif n==1 then i,A,H=-9.5,-10,-9 end
eh(bJ(_(-8,i,0,A,8.5,H,1,A+c,-7.5,i+c)))
end
local j=x[6]local lf=j==4 and 7 or j==5 and 5 or j==1 and 4.2 or 5.2
local cZ=Hh+(j==2 and 2 or j==3 and 2.5 or j==1 and-1 or 0)local bd=j==3 and 4.5 or j==6 and 4.5 or 2.6
local Ic=j==5 and bJ({52.5,cZ-8,53,cZ-5},true)or bJ({53.5,bT-2,50+bd-(j==2 and 0.6 or 0),(bT+cZ)/2-1,j==6 and 51 or 52.5,cZ-5,54,cZ-2},true)
b_(Ic,j==3 and eY or 0)if j==5 then b_(iL(50,cZ-2.5,4,12,3.6),0)end
b_(bJ({50-lf,cZ-3,50-lf-0.6,cZ,50-lf+2,cZ+1.2,47.5,cZ+0.4,50,cZ+2,52.5,cZ+0.4,50+lf-2,cZ+1.2,50+lf+0.6,cZ,50+lf,cZ-3},true),0)eh(iL(50-lf*0.52,cZ+0.4,1.5,8,0.9));eh(iL(50+lf*0.52,cZ+0.4,1.5,8,0.9))
kk({53,bT+4,56,cZ-6,50+lf+2,cZ-2,53.5,cZ-3,53,bT+4},0.6,2)if zZz.bv1 then eo({{49,cZ+4,48.6,bb-4},{51,cZ+4,51.4,bb-4}},0)end
local A=dx==1 and(x[7]==6 and 6 or 2)or dx==2 and 5 or x[7]local J,n,cu=-1,-1,0
if A==2 or A==6 then J,n,cu=-2.6,-2.6,1.2 elseif A==4 then J,n=0.6,-3 elseif A==5 then J,n,cu=2,2,-0.6 end
if A==6 then
local D=bJ({39,bb+J,50,bb-0.5,61,bb+n,57,bb+5,50,bb+7,43,bb+5});eh(D);ds(42.5,bb+0.6,15,2)else
local ws=A==3 and 3.6 or 2
eh(bJ({40,bb+J,46,bb-ws,50,bb-ws+1,54,bb-ws,60,bb+n,55,bb+cu+0.7,50,bb+cu+1,45,bb+cu+0.7}))
b_(bJ({39,bb+J,45,bb+cu+0.6,50,bb+cu+0.8,55,bb+cu+0.6,61,bb+n},true),eY)b_(bJ({43.5,bb+cu+(A==3 and 4 or 3),50,bb+cu+(A==3 and 6 or 4.6),56.5,bb+cu+(A==3 and 4 or 3)},true),0)end
if zZz.bv1 and e~=4 and e~=5 and e~=8 then kk({45,bb+7,55,bb+7,53,bb+9.5,47,bb+9.5,45,bb+7},0,2)end
if A==2 and zZz.bv1 then eo({bJ({37,bb-5,35,bb-2,36,bb+1},true),bJ({63,bb-5,65,bb-2,64,bb+1},true)},0)end
local fW=eU[16]-89
if e==5 or e==8 then
local v=e==8 and 14 or 0
local f=bJ({50-r+0.5,50,50-r,66,34,84+fW+v*0.5,42,94+fW+v,50,97+fW+v,58,94+fW+v,66,84+fW+v*0.5,50+r,66,50+r-0.5,50,50+r-5,62,61,bb-6,50,bb-5,39,bb-6,50-r+5,62})
i0(f,{{30,70,37,84+fW,43,93+fW+v},{42,84,46,92+fW+v},{57,84,54,93+fW+v},{70,70,63,84+fW,58,92+fW+v}})local D=iL(50,bb+1.5,9.5,12,4.6);fE(D);eh(bJ({42,bb+J*0.4,50,bb-1,58,bb+n*0.4,50,bb+1.6}));b_(bJ({44,bb+3.4,50,bb+4.8,56,bb+3.4},true),0)
elseif e==4 then i0(bJ({43,bb+7,50,bb+5.5,57,bb+7,56,93+fW,50,99+fW,44,93+fW}),{{47,bb+8,48,96+fW},{53,bb+8,52,96+fW}})elseif e==6 then for g=0,33 do local i=0.2+g*0.083;local p=r-4-g%3*3;local h,m=50+k5(i)*p,66+ls(i)*(20+fW-g%2*5);if m>bb+3 or h<38 or h>62 then b_({h,m,h+0.4,m+1.6},0)end end
elseif e==7 or e==9 then for B,p in ipairs({false,true})do local f={50-r-0.5,42,50-r+4,42,50-r+6,64,50-r+8,72,50-r+2,70,50-r-0.5,42};i0(p and cr(f)or f)end end
if e==2 or e==5 or e==8 then i0(bJ({50,bb-6.5,57,bb-6,64,bb-0.5,56,bb-1.5,50,bb-2.4,44,bb-1.5,36,bb-0.5,43,bb-6}),{{43,bb-2,47,bb-5},{57,bb-2,53,bb-5}})
elseif e==3 or e==9 then i0(bJ({50,bb-6,57,bb-5.6,65,bb-7,70,bb-10,69,bb-4,60,bb-0.6,50,bb-2.2,40,bb-0.6,31,bb-4,30,bb-10,35,bb-7,43,bb-5.6}))end
if a6>=40 then eo({bJ({42.5,cZ,37.5,bb-4,37,bb+1},true),bJ({57.5,cZ,62.5,bb-4,63,bb+1},true)},0)end
if a6>=52 then eo({bJ({37,33,50,31.5,63,33},true),bJ({40,29,50,27.5,60,29},true)},0)end
if a6>=60 then for B,p in ipairs({-1,1})do local h=50+p*(gP+8);eo({{h,bT-1,h+p*4,bT-4},{h,bT+1,h+p*4.5,bT+1},{h,bT+3,h+p*4,bT+5.5}},0)end;eo({bJ({33,70,34,76,38,81},true),{45,90,46,97},{55,90,54,97}},0)end
local g=x[12]if g==2 then for p=0,10 do local h=p%2==0 and 34+p*1.1 or 56+p*1.1;jq(h,cZ-5+p*7%5,0.45)end
elseif g==3 then jq(62,bb-3,1.3)elseif g==4 then eo({{33,60,40,68},{34,64,37,62},{37,68,40,65}},0)elseif g==5 then eo({bJ({50,84+fW,49.4,86+fW,50,88+fW},true),bJ({35,71,33.6,74,35,77},true),bJ({65,71,66.4,74,65,77},true)},0)
elseif g==6 then b_({47.5,bT-9,48.6,bT-5},0);b_({52.5,bT-9,51.4,bT-5},0)end
if fq and fq[2]then
if fq[2]=='curls'then
local f={}for p=0,14 do local i=3.35+p*0.253;local v=p%2==0 and 38 or 32;f[#f+1]=50+k5(i)*v;f[#f+1]=42+ls(i)*(v+2)end
for p=7,0,-1 do local i=3.4+p*0.5;f[#f+1]=50+k5(i)*25;f[#f+1]=43+ls(i)*(p%2==0 and 17 or 22)end
local q={};for p=0,6 do local i=3.6+p*0.4;local h,m=50+k5(i)*30,41+ls(i)*29;q[#q+1]={h-3,m+2,h-1,m-2,h+3,m-1,h+2,m+3}end
i0(bJ(f),q)else
local f=bJ(fq[2]=='parted'and DM or fq[2]);i0(f,fq[3]);if fq.two then i0(cr(f))end
end
if fq.bun then i0(iL(50,1,10,16,8),{{43,1,50,-4,57,1},{45,5,50,1,55,5}})end
if fq.crown then for p=0,8 do local i=3.5+p*0.348;i0(iL(50+k5(i)*31,36+ls(i)*31,5.6,10,4.4))end end
if fq.braid then for p=0,4 do i0(iL(81-p*0.6,62+p*9,6.4-p*0.5,10,5.4),{{78-p,60+p*9,83-p,65+p*9}})end;eh({76,102,84,102,84,105,76,105,76,102})end
end
if eB==2 then for B,p in ipairs({-1,1})do b_(iL(50+p*gP,bT,8.6,18),eY);b_({50+p*(gP+8.6),bT-1,50+p*r,bT-3},eY)end;b_(bJ({50-gP+8.4,bT-1,50,bT-3,50+gP-8.4,bT-1},true),eY)elseif eB==3 then for B,p in ipairs({-1,1})do local h=50+p*gP;b_({h-9,bT-6,h+9,bT-6,h+7.5,bT+6,h-7.5,bT+6,h-9,bT-6},3);eh({h-9.5,bT-7,h+9.5,bT-7,h+9,bT-4.5,h-9,bT-4.5,h-9.5,bT-7});b_({50+p*(gP+9),bT-5,50+p*r,bT-4},2)end;b_({47,bT-3.5,53,bT-3.5},2)
elseif eB==4 then local f=bJ({14,31,15,14,34,2,66,1,86,13,86,31,50,25});fE(f);bP(f,2,{bJ({24,24,34,10,52,6},true),bJ({60,23,68,12,76,12},true)},0.9);b_(f,eY);eh(bJ({19,31,50,24,81,31,76,37,50,32,24,37}))elseif eB==5 then eh({23,25,26,4,33,-3,50,0,67,-3,74,4,77,25,50,22,23,25},{bJ({32,12,36,3,44,1},true)});eh(bJ({0,25,18,21,50,24,82,21,100,25,82,32,50,30,18,32}));ds(25,17,50,1);ds(25,20.5,50,1)
elseif eB==6 then
local f=bJ({50,24,30,31,22,52,26,76,44,93,34,100,14,86,11,50,19,17,50,2,81,17,89,50,86,86,66,100,56,93,74,76,78,52,70,31});fE(f);b_(f,eY);eo({bJ({26,30,38,16,58,10},true),bJ({18,60,20,78,34,92},true),bJ({82,60,80,78,66,92},true),bJ({46,94,40,104,36,108},true),bJ({54,94,60,104,66,108},true)},0)
for p=0,10 do local i=3+p*0.33;jq(50+k5(i)*34,46+ls(i)*36,1.6)end
elseif eB==7 then eo({{64,38,70,64},{63,45,69,43},{65,53,71,51},{67,60,72,58}},0)elseif eB==8 then eh(iL(50-gP,bT,8.6,14,7.6));eo({{50-gP-7,bT-4,50-r,bT-12},{50-gP+6,bT-5,50+r-2,25}},2)
elseif eB==9 then for B,p in ipairs({-1,1})do local h=50+p*(r+3.5);b_({h,58,h,61},0);jq(h,64,2.6);if zZz.bv1 then ds(h-1.2,62.6,1,1)end end
elseif eB==10 then local f=bJ({24,27,20,10,12,0,24,-10,38,-8,50,-14,62,-8,76,-10,88,0,80,10,76,27,50,23});fE(f);b_(f,eY);eo({bJ({36,18,34,4,30,-2},true),bJ({50,16,50,2},true),bJ({64,18,66,4,70,-2},true)},0);b_(bJ({23,20,50,16,77,20},true),eY)
elseif eB==11 then eh(bJ({18,24,10,10,30,-1,50,-4,70,-1,90,10,82,24,50,18}));local f={20,20,50,15,80,20,80,28,50,23,20,28,20,20};fE(f);b_(f,eY);jq(50,10,3);ds(48.5,4,3,10);ds(46,7.5,8,2.4);eh(bJ({20,29,50,23,80,29,74,37,50,32,26,37}))
elseif eB==13 then for B,p in ipairs({-1,1})do eh(iL(50+p*gP,bT,9,14,7.4))end;eo({{50-gP,bT-3,50+gP,bT-3},{50-gP-8,bT-2,50-r,bT-4},{50+gP+8,bT-2,50+r,bT-4}},1)elseif eB==12 then eh(bJ({58,bb+1,70,bb+6,72,bb+3,82,bb+3,81,bb+14,73,bb+14,71,bb+9,58,bb+3.5}));ds(74,bb+3.4,6,1);eo({bJ({77,bb,80,bb-6,76,bb-12,80,bb-18},true)},0)end
end
zOo[69]=function(t,h,m,jL,b,dx)
b=b or a.st.hero
dN.draw(t,h,m,jL,b.look,b.age or a.Hero.age(),dx)end
end
do
local a,lO,s,vy=Sim.coldEnv[3113]()
zOo[70]=function(t,h,m,r,b)local e=lO()local cu=h+r//2
t:rect(h,m,r,b);s.fill(h,m,r,4)for u=-1,1,2 do
local o=cu+u*(r//2)t:polyline({o,m+4,o-u*92,m+4,o-u*84,m+44,o-u*60,m+82,o-u*34,m+96,o-u*50,m+126,o,m+126})
for g=1,6 do t:polyline({o-u*g*13,m+16,o-u*g*10,m+50,o-u*g*5,m+94})end
end
for g=0,7 do
local i=h+g*r//8
t:polyline({i,m+4,i+7,m+16,i+r//16,m+23,i+r//8-7,m+16,i+r//8,m+4})end
t:line(h+76,m+110,h+r-76,m+110)for g=0,10 do t:line(h+86+g*28,m+110,h+44+g*36,m+126)end
t:rect(h+26,m+126,r-52,12)local j=1+(e and#e.m or 0)for g=1,j do
local bF=cu+(2*g-j-1)*34-27
if g==(j+1)//2 then a.Face.hero(t,bF,m+44,0.54)else a.Face.who(t,bF,m+44,0.54,e.m[g>(j+1)//2 and g-1 or g])end
end
for g=0,12 do
local i=h+20+g*34
vy(t,i,m+b-16,9,8);t:polyline({i-14,m+b,i-12,m+b-5,i+12,m+b-5,i+14,m+b})
end
end
end
Sim.ov=zOo error('',0)
