local zOo={}
do
local Ax,BF,Da,E,J,a,aQ,cw,d,gf,s,y,zZz=Sim.coldEnv[3093]()
zOo[1]=function(v,bw)local c=E.town()if not c.cells[v]then return end
zZz.dO2,zZz.hw0,zZz.pW1=bw,v,c.id
s.home('place')end
zOo[2]=function()local q,b,c=a.st,a.st.hero,E.town()
local pN=#c.cells
BF(c)if zZz.dO2 and y.wardOf(zZz.dO2)~=zZz.hw0 then zZz.dO2=nil end
local function hQ(t)local k,h=pN+1,8
local b_,ff,eB={},0,false
for v=1,k do
b_[v]=v<=pN and a.Civic.ward(c,v)or d(-930)local r=s.width(b_[v],16)ff=ff+r
if r>(pN==4 and(v==1 and 68 or v==k and 78 or 98)or(464-(k-1)*6)//k)-6 then eB=true end
end
for v=1,k do
local eb=(464-(k-1)*6)//k
if pN==4 then eb=v==1 and 68 or v==k and 78 or 98 end
local aX=b_[v]if eB then eb=s.width(aX,16)+(464-(k-1)*6-ff)//k end
s.btn(h,88,eb,33,aX,v<=pN and function()zZz.hw0=v;zZz.dO2=nil end or s.link('city'),false,v==zZz.hw0)
h=h+eb+6
end
local o=cw.draw(t,c,zZz.hw0)s.hit(0,126,480,404,function(h,m)local p=cw.touch(h,m)zZz.dO2=p and(zZz.hw0-1)*36+p or nil
end)local bt={}for p=1,36 do
local j=(zZz.hw0-1)*36+p
local g=y.at(c,j)if g and y.isOpen(c,j)then
local ci=b.home and b.home.town==c.id and b.home.plot==j and d(-931)or b.job and b.job.town==c.id and b.job.plot==j and d(-932)
if ci then cw.label(t,p,ci,true)elseif Da[g.id]and not bt[g.id]and j~=zZz.dO2 then bt[g.id]=true;cw.label(t,p,a.T(g.name))end
end
end
if zZz.dO2 then cw.pick(t,zZz.dO2-(zZz.hw0-1)*36)end
s.paper(0,528,480,177)if a.said then
gf(t,534,166)local ce=s.wrap(a.said,17,440)
for g=1,math.min(#ce,7)do s.text(20,542+(g-1)*21,ce[g],17)end
s.hit(8,534,464,166,function()end)return
end
if zZz.dO2 then
local aa,aE=Ax(c,zZz.dO2)s.bold(16,536,aa,22)local ce=s.wrap(aE,17,448)for g=1,math.min(#ce,3)do s.text(16,566+(g-1)*21,ce[g],17)end
local g,f=y.at(c,zZz.dO2)local Z=zZz.dO2
local cv=g and y.isOpen(c,zZz.dO2)aQ(t,12,644,224,52,cv and d(-933)or d(-934),function()s.go('spot',Z)end,true)if cv and g.jobs>0 then aQ(t,244,644,224,52,d(-935),s.link('work'))
elseif cv and g.cap>0 then aQ(t,244,644,224,52,d(-936),s.link('home'))elseif not g or y.condOf(f)==0 then aQ(t,244,644,224,52,d(-937),function()s.go('spot',Z)end)end
else
s.bold(16,536,y.name(c)..', '..y.class(c),22)
s.text(16,566,J.natName(J.natOf(c))..(c.cap and d(-938)or'')..a.F(d(-939),y.pop(c)),17)s.text(16,590,d(-940),16)aQ(t,12,644,224,52,d(-812),s.link('home'),true)
aQ(t,244,644,224,52,d(-932),s.link('work'))end
end
return{{'img',0,hQ}}end
zOo[62]=function(i)if not i then return{{'h',''}}end
return{{'h',i[1]},{'t',i[2]or''},{'gap',8},{'b',i[3],function()s.back();local l=i[4](i[5]);if type(l)=='string'then a.note(l)end;if not i[6]then a.save()end end},
{'b',d(-811),function()s.back()end}}end
end
do
local ab,af,dM,zZz=Sim.coldEnv[3089]()
zOo[3]=function(ay,w,n,Gr)local h,m=ab(ay,w,0)
local f={}for p=0,12 do local i=math.pi*p/6;f[#f+1]=h+n*math.cos(i);f[#f+1]=m+n*zZz.jq7/zZz.eL8*math.sin(i)end
af(f);if Gr then dM(f)end
end
zOo[4]=function(ay,w,H,l)
local h,m=ab(ay,w,H)local f={}for p=0,3 do
local bl,bA,n=h+3+p*l*0.9,m-3-p*l*0.55,2+p*1.3
for i=0,5 do f[#f+1]=bl-n*math.cos(i*1.05);f[#f+1]=bA-n*math.sin(i*1.05)end
end
af(f)end
end
do
local EJ,M,P,a,a6,aE,ab,aq,bu,cw,de,eI,eR,eZ,fQ,fl,gO,hd,hy,iL,ja,jm,mZ,my,nG,nd,pf,qd,tG=Sim.coldEnv[3090]()
zOo[5]=function(bc,bd,aS,gq,ep,k)local c={}for g=0,k-1 do
local ay=bc+(aS-bc)*(g+0.5)/k
local h,m=ab(ay,bd,0)for p=0,2 do local i,e=m-gq,m-ep;if p%2==1 then i,e=e,i end;c[#c+1]=h-1+p;c[#c+1]=i;c[#c+1]=h-1+p;c[#c+1]=e end
if g<k-1 then local dk,dl=ab(bc+(aS-bc)*(g+1.5)/k,bd,0);c[#c+1]=h+1;c[#c+1]=m-ep;c[#c+1]=dk-1;c[#c+1]=dl-ep;c[#c+1]=dk-1;c[#c+1]=dl-gq end
end
aq.path(c)end
zOo[6]=function(bc,b5,aS,bd,b,n,k)iL(bc,b5,aS,bd,b,n,'v',3)EJ(bc+0.02,bd,aS-0.02,1,b-1,k)de(bc,b5,aS,bd,0,b,{})aE({bc-0.04,bd+0.05,0,aS+0.04,bd+0.05,0,aS+0.04,b5,0})end
zOo[7]=function(bc,b5,aS,bd)local c={}
local function dQ(i,e,o,v,k)for g=0,k do local p=g/k;local ay,w=i+(o-i)*p,e+(v-e)*p;for B,H in ipairs({3,5,0,3})do c[#c+1]=ay;c[#c+1]=w;c[#c+1]=H end end end
dQ(bc,bd,aS,bd,7);dQ(aS,bd,aS,b5,7)aE(c)end
zOo[8]=function(bc,b5,aS,bd,k)local c={}for g=0,k do local ay=bc+(aS-bc)*g/k;local i,e=b5,bd;if g%2==1 then i,e=e,i end;for B,r in ipairs({ay,i,0,ay,e,0})do c[#c+1]=r end end
aE(c)end
zOo[9]=function(w)local c={}for g=0,10 do local ay=g/10;for B,r in ipairs({ay,w-0.03,0,ay,w+0.07,0,ay,w+0.04,0,M(1,ay+0.1),w+0.04,0,M(1,ay+0.1),w,0,ay,w,0,ay,w-0.03,0})do c[#c+1]=r end end
aE(c)end
zOo[10]=function(bc,aS,w,b,gH)jm(bc,w-0.05,aS,w+0.05,b,0);de(bc,w-0.05,aS,w+0.05,1,b,{nl=gH,wh=3,dark=2})end
zOo[11]=function()aq.flag(0.42,0.42,40,10);fl(0.42,0.42,9,9,20,29,'dome')
qd(0.3,0.5,0.56,0.8,15,7,4)eZ(0.1,0.16,0.88,0.6,18,2,8);bu(0.85,0.85,13);bu(0.1,0.9,12);return 46
end
zOo[12]=function()aq.redcross(0.42,0.34,46,13)eZ(0.52,0.54,0.88,0.84,13,1,3);eZ(0.14,0.16,0.74,0.54,36,4,6);aq.car(0.3,0.8,true);bu(0.12,0.78,11);return 56
end
zOo[13]=function()aq.redcross(0.4,0.4,30,11);eZ(0.16,0.2,0.7,0.62,21,2,5);bu(0.84,0.7,15);bu(0.8,0.88,12);bu(0.4,0.86,10);return 40 end
zOo[14]=function()jm(0.14,0.56,0.86,0.8,11,0);nd(0.2,0.5,0.7,7,5);nd(0.55,0.85,0.7,7,5)
aE({0.16,0.8,0,0.16,0.8,11});aE({0.5,0.8,0,0.5,0.8,11});aE({0.84,0.8,0,0.84,0.8,11})eZ(0.14,0.16,0.6,0.4,14,1,5,3);bu(0.8,0.28,14);return 24
end
zOo[15]=function()nd(0.02,0.3,0.84,9,4);nd(0.34,0.62,0.84,9,4);nd(0.66,0.9,0.84,10,2);mZ(0.84)
local h,m=ab(0.5,0.56,33)gO(0.4,0.36,0.6,0.56,40,12);aq.path({h-6,m-6,h-2,m-5,h-2,m,h-6,m-1,h-6,m-6,h-4,m-3,h-3,m-4});de(0.4,0.36,0.6,0.56,14,40,{})gO(0.08,0.28,0.92,0.58,14,8);de(0.08,0.28,0.92,0.58,0,14,{nl=9,wh=6});return 58
end
zOo[16]=function()
local h,m=ab(0.44,0.68,13);aq.path({h-7,m-4,h+5,m+3,h+5,m-5,h-7,m-12,h-7,m-4,h-7,m-12,h-1,m-3,h+5,m-5})gO(0.16,0.22,0.74,0.66,20,9);de(0.16,0.22,0.74,0.66,0,20,{nl=5,wh=5});bu(0.86,0.56,14);bu(0.6,0.88,11);return 36
end
zOo[17]=function(l,da)local b=da>=1950 and 52 or 34;eZ(0.24,0.22,0.68,0.64,b,a6(b/7),5);eZ(0.16,0.2,0.86,0.8,8,1,7);return b+6 end
zOo[18]=function()gO(0.66,0.24,0.84,0.42,42,9);de(0.66,0.24,0.84,0.42,0,42,{nl=1,fl=5})jm(0.12,0.26,0.64,0.68,17);for g=0,2 do local bc,aS=0.16+g*0.16,0.27+g*0.16;aE({bc,0.68,0,bc,0.68,11,aS,0.68,11,aS,0.68,0,bc,0.68,4,aS,0.68,4,aS,0.68,8,bc,0.68,8})end
de(0.12,0.26,0.64,0.68,0,17,{});aq.car(0.46,0.88,true);return 54
end
zOo[19]=function()qd(0.2,0.14,0.8,0.7,19,12,6);bu(0.12,0.88,11);bu(0.9,0.82,12);return 38 end
zOo[20]=function(l,B,B,cD)if not cD then aq.smoke(0.2,0.2,60,8);aq.smoke(0.4,0.2,50,7)end
fl(0.86,0.72,6,6,0,12,'dome')for g=3,0,-1 do
local bc,aS=0.08+g*0.17,0.25+g*0.17
aE({bc,0.84,14,bc,0.84,23,aS,0.84,14,aS,0.38,14,bc,0.38,23,bc,0.84,23})local i,e={ab(bc,0.84,23)},{ab(bc,0.38,23)};local o,v={ab(aS,0.38,14)},{ab(aS,0.84,14)}aq.hatch(i[1],i[2],e[1],e[2],o[1],o[2],v[1],v[2],4);fQ({bc,0.84,14,bc,0.84,23,bc,0.38,23,aS,0.38,14,aS,0.84,14})
end
de(0.08,0.38,0.76,0.84,0,14,{nl=8,wh=6});fl(0.2,0.2,4,3,0,60);fl(0.4,0.2,4,3,0,50);my(0.04,0.04,0.96,0.95);return 62
end
zOo[21]=function(l)local b=l%3==0 and 24 or 15
tG(0.18,0.68,0.64,11)if b>20 then jm(0.16,0.22,0.7,0.64,b)else gO(0.16,0.22,0.7,0.64,b,8)end
if b>20 then de(0.16,0.22,0.7,0.64,12,b,{nl=5,wh=5})end
de(0.16,0.22,0.7,0.64,0,M(b,12),{nl=3,w=5,wh=4});if b<=20 then de(0.16,0.22,0.7,0.64,12,b,{})end
bu(0.86,0.5,12);bu(0.5,0.9,10);return b+10
end
zOo[22]=function(l)aq.flag(0.46,0.5,70,12);gO(0.37,0.42,0.57,0.62,46,24,2)local h,m=ab(0.47,0.62,38);aq.path({h-3,m-3,h+3,m,h+3,m+5,h-3,m+2,h-3,m-3,h,m+1,h+1,m-2})de(0.37,0.42,0.57,0.62,10,46,{});gO(0.1,0.2,0.88,0.6,20,9)de(0.1,0.2,0.88,0.6,0,20,{nl=8,fl=2,wh=5});bu(0.14,0.86,11);bu(0.86,0.84,12);return 82
end
zOo[23]=function()qd(0.22,0.2,0.78,0.72,22,10,5);aq.car(0.5,0.92,true);return 40 end
zOo[24]=function(l)local i,e={ab(0.2,0.62,22)},{ab(0.66,0.62,22)}aq.path({i[1],i[2],e[1],e[2],e[1],e[2]-9,i[1],i[2]-9,i[1],i[2],i[1]+3,i[2]-3,i[1]+6,i[2]-4,e[1]-5,e[2]-7,e[1]-3,e[2]-3});aq.mark({i[1],i[2],e[1],e[2],e[1],e[2]-9,i[1],i[2]-9})
eZ(0.14,0.2,0.74,0.64,18,1,0);pf(0.42,0.64,9);bu(0.88,0.7,13);return 34
end
zOo[25]=function(l)for B,o in ipairs({{0.88,0.88,16},{0.6,0.9,15},{0.9,0.56,17},{0.26,0.9,14}})do bu(o[1],o[2],o[3])end
local h,m=ab(0.52,0.56,0);aq.path({h-6,m-2,h-1,m-2,h+4,m,h+9,m});aq.path({h-10,m+2,h-4,m+3})aq.disc(0.52,0.56,15,true);aq.disc(0.52,0.56,18)for B,o in ipairs({{0.88,0.2,17},{0.14,0.6,17},{0.5,0.16,16},{0.18,0.24,18}})do bu(o[1],o[2],o[3])end
return 26
end
zOo[26]=function()aE({0.76,0.3,0,0.76,0.3,58,0.2,0.3,58,0.2,0.3,55,0.79,0.3,55,0.79,0.3,0});aE({0.3,0.3,55,0.3,0.3,34})
de(0.2,0.26,0.68,0.66,0,16,{nl=4,fl=1,wh=6})for g=0,4 do aE({0.2+g*0.12,0.66,16,0.2+g*0.12,0.66,30})end
aE({0.2,0.66,23,0.68,0.66,23,0.68,0.26,23});aE({0.2,0.66,30,0.68,0.66,30,0.68,0.26,30})local h,m=ab(0.46,0.86,0);aq.path({h-9,m,h-3,m-5,h+3,m-5,h+9,m,h-9,m});return 60
end
zOo[27]=function()aq.smoke(0.8,0.3,40,7);fl(0.8,0.3,3,2,0,40);iL(0.1,0.16,0.4,0.84,13,9,'v');de(0.1,0.16,0.4,0.84,0,13,{nl=2});iL(0.42,0.4,0.72,0.84,13,9,'v');de(0.42,0.4,0.72,0.84,0,13,{nl=2});return 44 end
zOo[28]=function(l,B,B,B,w)
if w==2 then bu(0.84,0.72,15,true);eI(0.16,0.2,0.44,0.4,11,10,'v',2);nG(0.14,0.72,0.56,0.9,6);nG(0.66,0.14,0.92,0.5,4);return 28
elseif w==3 then eI(0.4,0.3,0.46,0.36,11,10,'u',2);eI(0.12,0.62,0.22,0.22,7,6,'v',0);bu(0.84,0.84,12);my(0.08,0.08,0.94,0.94);return 26
elseif w==4 then bu(0.2,0.3,16);bu(0.8,0.8,13,true);eI(0.4,0.36,0.3,0.3,8,8,l%2==0 and'u'or'v',1);return 24
elseif w==5 then bu(0.84,0.3,14);eI(0.2,0.2,0.46,0.4,12,10,'v',2);jm(0.2,0.6,0.66,0.8,7);for g=0,3 do aE({0.2+g*0.15,0.8,0,0.2+g*0.15,0.8,7})end;aE({0.66,0.6,0,0.66,0.6,7});return 28 end
bu(0.18,0.8,13);eI(0.28,0.24,0.5,0.4,12,11,l%2==0 and'u'or'v',3);my(0.1,0.12,0.92,0.92);return 28
end
zOo[29]=function(l,B,B,B,w)if w==2 then
fl(0.3,0.34,2,2,0,30);gO(0.16,0.2,0.7,0.66,15,9);de(0.16,0.2,0.7,0.66,0,15,{nl=3,wh=5,dark=2});bu(0.86,0.84,13);my(0.08,0.08,0.94,0.94);return 30
elseif w==3 then
eI(0.2,0.22,0.46,0.44,12,18,'v',2);aE({0.38,0.66,17,0.38,0.66,23,0.48,0.66,23,0.48,0.66,17,0.38,0.66,17});bu(0.84,0.3,14);nG(0.6,0.72,0.92,0.92,4);return 34
elseif w==4 then eI(0.52,0.5,0.34,0.32,9,9,'u',2);eI(0.14,0.16,0.34,0.34,10,9,'v',1);bu(0.8,0.26,14);bu(0.24,0.78,12);return 28 end
bu(0.84,0.72,15);eI(0.16,0.2,0.5,0.42,13,11,l%2==0 and'u'or'v',3);nG(0.14,0.72,0.56,0.9,7);return 30
end
zOo[30]=function(l)bu(0.86,0.2,13);nG(0.5,0.5,0.92,0.92,7);eI(0.1,0.56,0.3,0.3,8,8,'u',1);eI(0.14,0.14,0.4,0.3,11,9,'v',2);my(0.06,0.06,0.95,0.95);return 26 end
zOo[31]=function(l)for g=0,2 do local i,e={ab(0.56,0.6+g*0.1,3)},{ab(0.92,0.6+g*0.1,3)};aq.path({i[1],i[2],e[1],e[2],e[1],e[2]-3,i[1],i[2]-3,i[1],i[2]})end
aq.smoke(0.2,0.2,30,6);fl(0.2,0.2,3,2,0,30);iL(0.1,0.28,0.76,0.52,12,9,'u',4);de(0.1,0.28,0.76,0.52,0,12,{nl=0});bu(0.2,0.86,13,true);return 34
end
zOo[32]=function(l)tG(0.18,0.7,0.66,10);jm(0.16,0.22,0.72,0.64,14);de(0.16,0.22,0.72,0.64,0,14,{nl=4,w=4,wh=5});for g=0,2 do aq.disc(0.3+g*0.2,0.86,4)end;bu(0.88,0.5,12);return 24 end
zOo[33]=function(l)eI(0.56,0.5,0.32,0.34,11,9,'u',2);gO(0.12,0.16,0.6,0.46,22,9);de(0.12,0.16,0.6,0.46,0,22,{nl=4,fl=2,wh=4});my(0.08,0.08,0.94,0.94);return 34 end
zOo[34]=function(l)aq.smoke(0.72,0.3,30,7);fl(0.72,0.3,3,2,0,30);eI(0.14,0.24,0.5,0.42,11,9,'u',2);fl(0.8,0.74,7,7,0,8);bu(0.2,0.86,12);return 34 end
zOo[35]=function(l)aq.flag(0.4,0.4,22,12);gO(0.14,0.2,0.78,0.62,16,9);pf(0.46,0.62,8);de(0.14,0.2,0.78,0.62,0,16,{nl=6,wh=5});bu(0.88,0.8,13);return 34 end
zOo[36]=function()qd(0.3,0.5,0.62,0.74,13,6,3);eZ(0.16,0.18,0.8,0.52,18,2,6);bu(0.86,0.84,13);bu(0.14,0.86,12);return 30 end
zOo[37]=function()aq.disc(0.5,0.5,34);aq.disc(0.5,0.5,26);aq.disc(0.5,0.5,16)
aE({0.5,0.26,0,0.5,0.74,0});aq.flag(0.14,0.14,0,16);aq.flag(0.86,0.14,0,16);return 18
end
zOo[38]=function(l)aq.smoke(0.8,0.26,34,6);fl(0.8,0.26,3,2,0,34);jm(0.12,0.2,0.7,0.6,24);pf(0.42,0.6,8);de(0.12,0.2,0.7,0.6,0,24,{nl=6,fl=3,wh=4});bu(0.84,0.8,13);return 40 end
zOo[39]=function()aq.flag(0.5,0.44,30,12);qd(0.16,0.16,0.84,0.72,22,12,7);return 44 end
zOo[40]=function(l)local i,e={ab(0.2,0.64,26)},{ab(0.7,0.64,26)};aq.path({i[1],i[2],e[1],e[2],e[1],e[2]-8,i[1],i[2]-8,i[1],i[2]});aq.mark({i[1],i[2],e[1],e[2],e[1],e[2]-8,i[1],i[2]-8});eZ(0.16,0.2,0.74,0.64,24,3,6);bu(0.88,0.76,12);return 36 end
zOo[41]=function(c,v)return'art'..c.id..'_'..v..'.txt'end
zOo[42]=function(c,v,o)if not(ctx and ctx.storage)then return end
a.room()local bO={o.key,table.concat(o.tall,',')}
for g=1,#o.out do bO[#bO+1]=table.concat((aq.unpack(o.out[g])),',')end
pcall(function()ctx.storage:write(hd(c,v),table.concat(bO,'\n'))end)end
zOo[43]=function(c,v,K)if not(ctx and ctx.storage)then return end
a.room()local Y,l=pcall(function()return ctx.storage:read(hd(c,v))end)
if not Y or type(l)~='string'or l:sub(1,#K+1)~=K..'\n'then return end
local o,k={key=K,out={},tall={}},0
for aN in l:gmatch('[^\n]+',#K+2)do
k=k+1
local f=k==1 and o.tall or{}local g=0
for w in aN:gmatch('-?%d+')do g=g+1;f[g]=math.tointeger(tonumber(w))end
if k>1 then o.out[k-1]=aq.pack(f)end
end
if#o.out>0 then return o end
end
zOo[44]=function(h,m)local e_=cw.cache and cw.cache.tall or{}for N=2*eR-2,0,-1 do
for j=P(0,N-eR+1),M(eR-1,N)do
local k=(N-j)*eR+j+1
local bl,bA=cw.spot(k)
local bW=math.abs(h-bl)if bW<=hy and m<=bA+ja*(1-bW/hy)and m>=bA-P((e_[k]or 0)*(bW<hy*0.62 and 1 or 0),ja*(1-bW/hy))then return k end
end
end
end
end
do
local J,a,d,y=Sim.coldEnv[3108]()
zOo[45]=function(c,g)local k=g.need
return y.pop(c)<g.pop and d(-6730)or(k=='rail'and not y.rail(c)or k=='water'and J.around(c,'w')==0 or k=='forest'and J.around(c,'f')==0 or k=='hills'and J.around(c,'h')==0)
and d(-6731)or a.Towns and a.Towns.dry(c,g.id)and d(-6732)or nil
end
end
do
local wP=Sim.coldEnv[3119]()
zOo[46]=function(dG)local j=0
for n in wP:gmatch('[^|]+')do
j=j+1
local u={n:match('^(%a+) (%d+) (%S+) (%d+) (%d+) (%d+) (%d+) (%d+) (%S+) (.*)$')}if j==dG or u[1]==dG then for g=2,9 do u[g]=math.tointeger(tonumber(u[g]))end;u.i=j;return u end
end
end
end
do
local a=Sim.coldEnv[3135]()
zOo[47]=function(b,j)if j==6 then
for B,g in ipairs(a.st.fam and a.st.fam.kids or{})do
if not g.away and a.st.day-g.b>=6*336 and a.st.day-g.b<18*336 then return true end
end
return false
end
return j~=3 and j~=8 or b.home and b.home.town==b.town
end
end
do
local W,a,bZ,y=Sim.coldEnv[3138]()
zOo[48]=function(c)local O=y.find(c,'food')local b7=O[1]local f=a.st.hero.plan
if not f or bZ(f)~=3 then return b7 end
for B,j in ipairs(O)do
if W.costOf(W.by.buy_food,c,j)<W.costOf(W.by.buy_food,c,b7)then b7=j end
end
return b7
end
end
do
local J,a,bg,c4,nv,pM,y,zT=Sim.coldEnv[3111]()
zOo[49]=function()local q=a.st
if not q or q.past then return end
local cm,bi,bn,F=q.seed,q.y0,pM(),{}local m=bi-50
while m<bi-1 do
local n=bg(cm,m,7101)local Q=({'w','s','c','h','f','w','s'})[n%7+1]local i,e=bn[n//7%#bn+1],bn[n//70%#bn+1]if i==e then e=bn[(n//70+1)%#bn+1]end
local H5,aP=c4:get('sick'),n//700%5+1
if Q=='s'then
aP=nil
for g,u in ipairs(H5)do if u[4]<=m and m<=u[5]and(not aP or n%2==0)then aP=g end end
if not aP then Q='h'end
end
if Q=='f'then e=bg(cm,m,7102)%#q.towns+1 end
F[#F+1]=m..' '..Q..' '..i..' '..e..' '..(aP or 1)..' '..(2+n//3500%4)
m=m+4+n//5%9
end
q.past=F
end
zOo[50]=function(e)local q=a.st
zT()e[#e+1]={'note',a.T(nv:get('n'))}for j=#(q.past or{}),1,-1 do
local m,g,i,o,aP,ej=q.past[j]:match('(%d+) (%a) (%d+) (%d+) (%d+) (%d+)')
i,o,aP=tonumber(i),tonumber(o),tonumber(aP)local l
if g=='w'then l=a.F(a.T(nv:get('w')),J.natName(i),J.natName(o),a.T(nv:get('why')[aP]),ej)elseif g=='s'then l=a.F(a.T(nv:get('s')),a.T(c4:get('sick')[aP][1]),J.natName(i))elseif g=='f'then l=a.F(a.T(nv:get('f')),y.name(q.towns[o]or q.towns[1]))
else l=a.F(a.T(nv:get(g)),J.natName(i))end
e[#e+1]={'s',m..'. '..l}end
end
end
do
local G,a,c1,d,dE,gp,kL,oa,pI,s,zZz=Sim.coldEnv[3099]()
zOo[51]=function(e)local v=a.st.diary or{}if#v==0 then e[#e+1]={'t',d(-2245)};return end
local k1,Z={},1
for j=#v,1,-1 do
local A=v[j][1]//28
if k1[#k1]~=A then k1[#k1+1]=A;if A==zZz.uR3 then Z=#k1 end end
end
local A=k1[Z]e[#e+1]={'img',46,function(t,h,m,r)if k1[Z+1]then
t:rect(h,m,64,38);s.chevron(h+32,m+19,true)s.hit(h,m,64,38,function()zZz.uR3=k1[Z+1];s.page=1 end)end
s.mid(h,r,m+6,pI(oa(A*28)),22,true)if Z>1 then
t:rect(h+r-64,m,64,38);s.chevron(h+r-32,m+19)
s.hit(h+r-64,m,64,38,function()zZz.uR3=k1[Z-1];s.page=1 end)end
end}local i3=gp('rub')for j=#v,1,-1 do
local u=v[j]if u[1]//28==A then
local _=u[1]local I6=string.format('%d.%02d.%d',_%28+1,_%336//28+1,a.st.y0+_//336)..' · '..G(i3[u[2]]or i3.life)
local ce=s.wrap(c1.line(u,a.ru and true or false),20,446)local e_=24+#ce*26
e[#e+1]={'img',e_+12,function(t,h,m,r)s.text(h,m,I6,16)for g,L in ipairs(ce)do s.text(h,m+22+(g-1)*26,L,20)end
t:line(h-2,m+e_+5,h+r+2,m+e_+5)end}elseif u[1]//28<A then break end
end
end
zOo[52]=function(e)local lS=dE().iss
if#lS==0 then e[#e+1]={'t',d(-2246)}end
for j=#lS,1,-1 do
local k=lS[j].n
e[#e+1]={'b',pI(k),function()c1.view=k;s.go('press')end}e[#e+1]={'s',(kL(lS[j].a[1]))}e[#e+1]={'gap',6}end
e[#e+1]={'b',d(-2247),function()c1.view=nil;s.go('press')end}end
end
do
local E,P,a,ai,ak=Sim.coldEnv[3118]()
zOo[53]=function(j,c)local f=ak:get(76)[j];a.Press.note('life',{f[1],f[2]},0,{c[1],c[2]})end
zOo[54]=function(x)return{f=x,n=ai(12),s=ai(16),age=P(18,E.age()+ai(21)-9)}end
end
do
local nf,pX,y=Sim.coldEnv[3098]()
zOo[55]=function(c,j)local g,f=y.at(c,j)local w
if not g or y.condOf(f)==0 then w=pX(c,j)else
w=nf(c,j)//100*(30+y.condOf(f)*7)
if y.stageOf(f)==2 then w=w//5*3 end
w=w+y.land(c)end
local fZ=y.spot(c,j)return w//100*fZ+w%100*fZ//100
end
end
do
local E,G,a,ag,au,bg,d,f3,pX,s,y=Sim.coldEnv[3107]()
zOo[56]=function(c,j,f)local g=ag.list[f&63]
return f>>6&3==2 or g.cap>0 and g.cap<=8 and f>>8&255==0 or bg(a.st.seed,c.id*1000+j,954+a.st.day//56)%5==0
end
zOo[57]=function(c,j)local w=pX(c,j)local A=a.st.mon
local v=A and A.o[c.id*1000+j]if v then
local aU=(c.plots[j]or 0)>>16&3
if v.a and aU==0 then return v.a end
if v.paid and aU==2 and(v.f or a.st.day-v.u<336)and v.paid*5//4<w then return v.paid*5//4 end
end
return w
end
zOo[58]=function()local c=E.town()local e={{'h',d(-6141)},{'s',y.name(c)..d(-6142)}}local di=0
for j=1,#c.plots do
local f=c.plots[j]if f==0 then
di=di+1
if di<=3 then e[#e+1]={'b',d(-6143),function()s.go('spot',j)end,au(y.land(c))}end
elseif f>>16&3==0 and f>>6&3~=1 and f>>18&15>0 and f3(c,j,f)then
e[#e+1]={'b',G(y.at(c,j).name)..(f>>6&3==2 and d(-6144)or''),function()s.go('spot',j)end,au(y.price(c,j))}end
end
if#e==2 then e[#e+1]={'t',d(-6145)}end
return e
end
end
do
local Ck,M,P,V,ag,fk,jD,y=Sim.coldEnv[3109]()
zOo[59]=function(c,v)local N,k,p3,sy,uI,AA,sr=0,0,0,0,0,0,0
for j=(v-1)*36+1,M(#c.plots,v*36)do
local f=c.plots[j]
local g=ag.list[f&63]if g then
local bk=y.condOf(f)if bk==0 then p3=p3+1 else N,k=N+bk,k+1 end
if bk>0 and y.stageOf(f)==0 then
if ag.retail(g)or g.id=='school'or g.id=='hospital'or g.id=='clinic'or g.id=='bank'or g.id=='post'then sr=sr+1 end
if g.cat=='prod'and g.jobs>=8 then sy=sy+1 elseif g.id=='park'then uI=1 elseif g.id=='police'then AA=1 end
end
end
end
local cB=jD(c)local jM=V(3+fk(c)+M(3,c.folk//P(y.pop(c),1)//400)-cB.un//3+Ck(c,v)*3+uI-(sy>=3 and 1 or 0)-(p3>=8 and 2 or p3>=4 and 1 or 0),1,10)
local q7=V(cB.clean+uI*2-sy-p3//3,1,10)local i4=V(cB.safe+(jM-5)//2+AA,1,10)return{clean=q7,services=sr,prestige=V((jM+q7+i4+M(10,sr*2))//4,1,10),wealth=jM,cond=k>0 and N//k or 1,safe=i4}
end
end
do
local a=Sim.coldEnv[3124]()
zOo[60]=function(c)local w=0
local u=a.Civic and a.Civic.econ and a.Civic.econ(c)w=w+(u==1 and 10 or u==3 and-8 or u==4 and-20 or 0)local cB=a.Civic and a.Civic.scales and a.Civic.scales(c)if cB then w=w+((cB.safe or 5)-5)*3 end
if a.Towns and a.Towns.gone and a.Towns.gone(c)then w=w-40 end
if a.Towns and a.Towns.sick and a.Towns.sick(c)then w=w-5 end
return w
end
end
do
local D6,G,S,ak,d,dv,gu,hR,nD,tA,tz,y4=Sim.coldEnv[3117]()
zOo[61]=function()local H,b=dv(),S()local e,b1={{'h',d(-9989)},{'s',d(-9990)..#H.al..d(-8443)}},{}
for B,z in ipairs(H.al)do
local i,v=nD(z),H.ad[z]b1[z]=true
e[#e+1]={'s',G(i[2])..': '..G(tA(i))..' '..y4(i)}local w=tz(i,H,b)e[#e+1]={'bar',v and d(-9991)..v or'',v and 100 or w,v and''or i[1]=='clean'and H.dirty and d(-9992)or w..'%'}
end
if#H.al>=3 or b.dead then
e[#e+1]={'t',d(-9993)}
return e
end
e[#e+1]={'t',d(-9994)..(3-#H.al)..d(-9995)}for B,i in ipairs(ak:get(23))do
if not b1[i[1]]then
local aa,bT=G(i[2]),G(tA(i))
e[#e+1]=hR(aa..' · '..y4(i),bT,gu(aa..'?',bT..d(-9996),d(-5987),D6,i))end
end
return e
end
end
do
local C0,E,E5,a,aE,aU,c8,cA,d,fX,fc,g4,h1,h4,hR,ia,iq,j2,jY,jo,kC,kY,lM,li,nN,s=Sim.coldEnv[3104]()
zOo[63]=function()local fV,L=0,0
for z in pairs(jY())do
local k=aU(z)if h4[z]and k>0 then
local B,B,B,B,B,B,r,w=ia(z)if h1(z)then k=k-1 end
fV,L=fV+r*k,L+w*k
end
end
return fV,L
end
zOo[64]=function()local t,b=c8(),a.st.hero;local w=t.cars[t.car or 0];if w and w.t==b.town then return w end end
zOo[65]=function()local b,t=a.st.hero,c8()local fV=80+20*(b.stats and b.stats[1]or 4)-(b.body and a.BodyParts.works(b,'legs')>=1 and 40 or 0)local L=40+C0[t.bag]*10
local w=nN()if w then local o=g4:get(w.m);fV,L=fV+o.kg*10,L+o.l*10 end
return fV,L
end
zOo[66]=function()local c=E.town()local t,v3,ah=c8(),jY(),kY(c)local fV,L=fX()local eN,lX=fc()
local e={{'h',aE(16+t.bag)},{'bar',d(-4335)..j2(eN)..d(-4336),fV*100//eN,j2(fV)},{'bar',d(-4337)..j2(lX)..d(-4338),L*100//lX,j2(L)},{'gap',6}}a.Archive.rows(e)local dq={}for z in pairs(v3)do if h4[z]and aU(z)>0 then dq[#dq+1]=z end end
table.sort(dq,function(h,m)local f,p=h1(h),h1(m);if f~=p then return f end;return h<m end)if#dq==0 then e[#e+1]={'t',d(-4339)}end
for B,z in ipairs(dq)do
e[#e+1]={'img',72,function(B,B,m)
local u,by,p=kC:get(z),h1(z),aU(z)local r=t.w[z]local aI=(lM(z,'n')or z==2)and d(-4323)or li(z)and(by and d(-4340)or d(-4341))hR(m,66)s.bold(18,m+6,(by and d(-4342)or'')..a.T(u[1])..(p>1 and' x'..p or''),20)
local l=(r and d(-4343)..r..(u[2]and' · 'or'')or'')..(u[2]and a.T(u[2])or'')for g,aN in ipairs(s.wrap(l,14,aI and 312 or 440))do if g<=2 then s.text(18,m+14+g*16,aN,14)end end
if aI then s.btn(338,m+9,128,48,aI,function()if li(z)then cA(E5(z))else cA(iq(z))end end)end
end}end
e[#e+1]={'gap',6}if ah.food or ah.goods then e[#e+1]={'b',ah.goods and d(-4329)or d(-4330),s.link('shop')}end
e[#e+1]={'b',d(-4344),s.link('th_store'),nil,not jo(c)and d(-462)or nil}
e[#e+1]={'b',d(-4345),s.link('garage')}return e
end
end
do
local d,s=Sim.coldEnv[3125]()
zOo[67]=function(e)
e[#e+1]={'g',{d(-12715),s.link('keeps')},{d(-45),s.link('shelf')}}end
end
do
local Dh,Dl,Dx,GA,M,a,bH,bO,bX,co,d7,dH,dn,ee,fD,iF,jk,kT,ka,lh,wV,zZz=Sim.coldEnv[3086]()
zOo[68]=function(x,a5,ds)local eV=zZz.br1 and 1 or 0
local gZ=(a5>=58 and x[3]==1)and 3 or a5>=66 and 3 or x[3]local a0=Dl[x[11]]if a5<15 then a0={12.6,55,1,1};x[8],x[9],x[10],x[1]=1,x[9]%2==1 and 3 or 1,1,x[1]%2==1 and 2 or 3;if x[4]==3 then x[4]=2 end;if x[5]==3 then x[5]=5 end end
local gL,bR,GJ,a8=a0[1],a0[2],64+a0[3],75+a0[4]
local eP=Dx:get(x[1])local r=eP[7]local et,e=x[10],x[8]local fn=wV:get(x[2])or nil
if fn and fn[2]and(et==4 or et==5 or et==10 or et==11)and not fn[1]and not fn.two then fn=wV:get(2)end
local function iU(f,In,hu)local q={}for g,p in ipairs(In or{})do q[g]=bH(p,true)end
if gZ==1 then d7(f,zZz.br1 and q or nil)else fD(f);if gZ==2 then if zZz.br1 then bO(f,2,q,1.2)else bO(f,2,nil,1.2)end else for B,p in ipairs(q)do bX(p,0)end end;bX(f,eV)end
end
if fn and fn[1]then iU(bH(fn[1]),fn[4])end
local gw=fn and fn[1]
if gw then fD({38,74,62,74,63,100,37,100,38,74})end
ee({bH({39,78,38.5,90,34,96},true),bH({61,78,61.5,90,66,96},true)},eV)bO({40,80,60,80,61,92,54,94,40,87,40,80},zZz.br1 and 2 or 3)local o=x[9]local fy=bH({0,113,5,102,20,96,36,92,50,99,64,92,80,96,95,102,100,113},true)
local cD={table.unpack(fy)};cD[#cD+1],cD[#cD+2]=0,113
if gw or o~=2 and o~=6 and o~=7 then fD(cD,not gw and 96)end
local IC={48,100,52,100,54,113,46,113,48,100}if o==1 then ee({{36,92,42,104,50,99,58,104,64,92},{50,100,50,113}},eV);jk(52.5,107,1);ka({70,96,95,102,100,113,76,113,70,96})
elseif o==2 then d7(cD);fD({37,91,50,114,63,91,50,98,37,91});ee({{37,91,43,103,50,99,57,103,63,91}},0);d7(IC);dn(24,103,8,1);dn(30,96,1,9);dn(69,96,1,9)elseif o==3 then ee({bH({36,91,42,98,50,100,58,98,64,91},true),bH({33,94,40,102,50,104,60,102,67,94},true)},eV);for g=0,5 do local h=8+g*14;bX({h,111,h+4,105,h+8,111,h+12,105},0)end
elseif o==4 then bO(cD,3,{bH({34,93,41,106,50,110,59,106,66,93},true)},-0.6);fD(bH({36,90,42,104,50,108,58,104,64,90,50,98}));bX(bH({35,92,41,105,50,109,59,105,65,92},true),eV);for g=0,6 do local i=0.5+g*0.357;jk(50+kT(i)*12,91+lh(i)*9,1.3)end
elseif o==5 then bO(cD,2,nil,0.5);fD({37,91,50,114,63,91,50,98,37,91});ee({{36,91,30,101,38,103,49,113},{64,91,70,101,62,103,51,113},{38,92,44,102,50,99,56,102,62,92}},eV)elseif o==6 then d7(cD);d7({37,84,63,84,65,97,35,97,37,84});dn(38,90,24,1);dn(38,94,24,1)
elseif o==7 then d7(cD);fD({41,92,50,99,59,92,57,97,50,101,43,97,41,92});for g=0,2 do dn(49,103+g*4,2.4,2.4)end;for B,p in ipairs({8,78})do dn(p,100,14,1);dn(p,103,14,1)end;dn(34,97,1,8);dn(65,97,1,8)elseif o==8 then ee({{37,92,43,102,50,99,57,102,63,92}},eV);d7({30,94,35,92,38,105,62,105,65,92,70,94,70,113,30,113,30,94});dn(33,101,3,3);dn(64,101,3,3);dn(43,109,14,1)
else ee({{37,92,40,106,50,113,60,106,63,92},{43,95,50,102,57,95}},eV);ka({43,95,50,101,57,95,57,106,50,111,43,106,43,95},0.2);bX(bH({33,94,34,106,42,110,44,107},true),2);bX(bH({67,94,68,103,66,108},true),2);jk(66,109,2.4)end
bX(fy,eV)for B,p in ipairs({-1,1})do local u=bH({50+p*(r-2),46,50+p*(r+3),43,50+p*(r+5.5),48,50+p*(r+3.5),56,50+p*(r-1),61});if gw then fD(u)end;bX(u,eV);if zZz.br1 then bX(bH({50+p*(r+3),47,50+p*(r+0.5),51,50+p*(r+2.5),55},true),0)end end
local Bo=bH(GA(eP));fD(Bo,not gw and 74)local H_={50+eP[5]+0.5,eP[6],50+eP[7],eP[8],50+eP[9],eP[10],50+eP[11],eP[12],50+eP[13],eP[14],50+eP[13]-4,eP[14]-2,50+eP[11]-6,eP[12]-3,50+eP[9]-9,eP[10],50+eP[7]-5,eP[8]+3,50+eP[5]-3,eP[6]+2}
ka(bH(H_),0.85);bX(Bo,eV)local u=x[4]for B,p in ipairs({-1,1})do
local h=50+p*gL
local function ab(...)local c={...};for j=1,#c,2 do c[j]=h+p*c[j];c[j+1]=bR+c[j+1]end;return c end
local b=u==2 and 4.2 or u==3 and 2 or u==5 and 2.6 or 3.3
local cp=u==6 and bH(ab(-6.5,1.5,-2,-2.6,3,-b-0.4,7.5,-2.2),true)or u==5 and bH(ab(-6.5,-0.6,-2,-b,3,-b+0.4,7,1.4),true)or bH(ab(-6.5,0.8,-2.5,-b+0.3,2.5,-b,7,-0.2),true)
local cX=bH(ab(-6.5,0.8,-2,b*0.75,3,b*0.7,7,u==6 and-2 or u==5 and 1.4 or-0.2),true)local zt=u==2 and 2.7 or 2.4
d7(iF(h,bR-(u==3 and 0.2 or 0.5),zt,10,M(zt,b-0.4)))if zZz.br1 then dn(h-1.3,bR-1.9,1.1,1.1)end
bX(cp,zZz.br1 and 2 or dH.coarse and 0 or 1);if not dH.coarse then bX(cX,0)end
if zZz.br1 and u~=3 then bX(bH(ab(-5,-b-1.2,1,-b-2.6,7,-b+0.2),true),0)end
if u==4 then ee({ab(6.5,-0.4,10,-3),ab(4.5,-2.4,7.5,-5.6),ab(2,-3.2,3.6,-6.4)},0)end
if u==5 or a5>=50 then bX(bH(ab(-5,b+1.8,1,b+3.6,6,b+1.4),true),0)end
if zZz.br1 then ka(ab(-6,-5,-9.5,-4,-10,4,-7,2,-6,-5),p>0 and 0.9 or 2.2,2)end
local n=x[5]local c=n==3 and 3.6 or n==5 and 1 or n==6 and 3 or 2.2
local i,A,H=-9.5,-10.5,-7.5
if n==2 then i,A,H=-8.5,-12.5,-8 elseif n==4 then i,A,H=-11.5,-10.5,-6 elseif n==6 then i,A,H=-7,-10,-10.5 elseif n==1 then i,A,H=-9.5,-10,-9 end
d7(bH(ab(-8,i,0,A,8.5,H,1,A+c,-7.5,i+c)))
end
local k=x[6]local k3=k==4 and 7 or k==5 and 5 or k==1 and 4.2 or 5.2
local cZ=GJ+(k==2 and 2 or k==3 and 2.5 or k==1 and-1 or 0)local ba=k==3 and 4.5 or k==6 and 4.5 or 2.6
local HC=k==5 and bH({52.5,cZ-8,53,cZ-5},true)or bH({53.5,bR-2,50+ba-(k==2 and 0.6 or 0),(bR+cZ)/2-1,k==6 and 51 or 52.5,cZ-5,54,cZ-2},true)
bX(HC,k==3 and eV or 0)if k==5 then bX(iF(50,cZ-2.5,4,12,3.6),0)end
bX(bH({50-k3,cZ-3,50-k3-0.6,cZ,50-k3+2,cZ+1.2,47.5,cZ+0.4,50,cZ+2,52.5,cZ+0.4,50+k3-2,cZ+1.2,50+k3+0.6,cZ,50+k3,cZ-3},true),0)d7(iF(50-k3*0.52,cZ+0.4,1.5,8,0.9));d7(iF(50+k3*0.52,cZ+0.4,1.5,8,0.9))
ka({53,bR+4,56,cZ-6,50+k3+2,cZ-2,53.5,cZ-3,53,bR+4},0.6,2)if zZz.br1 then ee({{49,cZ+4,48.6,a8-4},{51,cZ+4,51.4,a8-4}},0)end
local A=ds==1 and(x[7]==6 and 6 or 2)or ds==2 and 5 or x[7]local L,n,cs=-1,-1,0
if A==2 or A==6 then L,n,cs=-2.6,-2.6,1.2 elseif A==4 then L,n=0.6,-3 elseif A==5 then L,n,cs=2,2,-0.6 end
if A==6 then
local D=bH({39,a8+L,50,a8-0.5,61,a8+n,57,a8+5,50,a8+7,43,a8+5});d7(D);dn(42.5,a8+0.6,15,2)else
local we=A==3 and 3.6 or 2
d7(bH({40,a8+L,46,a8-we,50,a8-we+1,54,a8-we,60,a8+n,55,a8+cs+0.7,50,a8+cs+1,45,a8+cs+0.7}))
bX(bH({39,a8+L,45,a8+cs+0.6,50,a8+cs+0.8,55,a8+cs+0.6,61,a8+n},true),eV)bX(bH({43.5,a8+cs+(A==3 and 4 or 3),50,a8+cs+(A==3 and 6 or 4.6),56.5,a8+cs+(A==3 and 4 or 3)},true),0)end
if zZz.br1 and e~=4 and e~=5 and e~=8 then ka({45,a8+7,55,a8+7,53,a8+9.5,47,a8+9.5,45,a8+7},0,2)end
if A==2 and zZz.br1 then ee({bH({37,a8-5,35,a8-2,36,a8+1},true),bH({63,a8-5,65,a8-2,64,a8+1},true)},0)end
local fT=eP[16]-89
if e==5 or e==8 then
local v=e==8 and 14 or 0
local f=bH({50-r+0.5,50,50-r,66,34,84+fT+v*0.5,42,94+fT+v,50,97+fT+v,58,94+fT+v,66,84+fT+v*0.5,50+r,66,50+r-0.5,50,50+r-5,62,61,a8-6,50,a8-5,39,a8-6,50-r+5,62})
iU(f,{{30,70,37,84+fT,43,93+fT+v},{42,84,46,92+fT+v},{57,84,54,93+fT+v},{70,70,63,84+fT,58,92+fT+v}})local D=iF(50,a8+1.5,9.5,12,4.6);fD(D);d7(bH({42,a8+L*0.4,50,a8-1,58,a8+n*0.4,50,a8+1.6}));bX(bH({44,a8+3.4,50,a8+4.8,56,a8+3.4},true),0)
elseif e==4 then iU(bH({43,a8+7,50,a8+5.5,57,a8+7,56,93+fT,50,99+fT,44,93+fT}),{{47,a8+8,48,96+fT},{53,a8+8,52,96+fT}})elseif e==6 then for g=0,33 do local i=0.2+g*0.083;local p=r-4-g%3*3;local h,m=50+kT(i)*p,66+lh(i)*(20+fT-g%2*5);if m>a8+3 or h<38 or h>62 then bX({h,m,h+0.4,m+1.6},0)end end
elseif e==7 or e==9 then for B,p in ipairs({false,true})do local f={50-r-0.5,42,50-r+4,42,50-r+6,64,50-r+8,72,50-r+2,70,50-r-0.5,42};iU(p and co(f)or f)end end
if e==2 or e==5 or e==8 then iU(bH({50,a8-6.5,57,a8-6,64,a8-0.5,56,a8-1.5,50,a8-2.4,44,a8-1.5,36,a8-0.5,43,a8-6}),{{43,a8-2,47,a8-5},{57,a8-2,53,a8-5}})
elseif e==3 or e==9 then iU(bH({50,a8-6,57,a8-5.6,65,a8-7,70,a8-10,69,a8-4,60,a8-0.6,50,a8-2.2,40,a8-0.6,31,a8-4,30,a8-10,35,a8-7,43,a8-5.6}))end
if a5>=40 then ee({bH({42.5,cZ,37.5,a8-4,37,a8+1},true),bH({57.5,cZ,62.5,a8-4,63,a8+1},true)},0)end
if a5>=52 then ee({bH({37,33,50,31.5,63,33},true),bH({40,29,50,27.5,60,29},true)},0)end
if a5>=60 then for B,p in ipairs({-1,1})do local h=50+p*(gL+8);ee({{h,bR-1,h+p*4,bR-4},{h,bR+1,h+p*4.5,bR+1},{h,bR+3,h+p*4,bR+5.5}},0)end;ee({bH({33,70,34,76,38,81},true),{45,90,46,97},{55,90,54,97}},0)end
local g=x[12]if g==2 then for p=0,10 do local h=p%2==0 and 34+p*1.1 or 56+p*1.1;jk(h,cZ-5+p*7%5,0.45)end
elseif g==3 then jk(62,a8-3,1.3)elseif g==4 then ee({{33,60,40,68},{34,64,37,62},{37,68,40,65}},0)elseif g==5 then ee({bH({50,84+fT,49.4,86+fT,50,88+fT},true),bH({35,71,33.6,74,35,77},true),bH({65,71,66.4,74,65,77},true)},0)
elseif g==6 then bX({47.5,bR-9,48.6,bR-5},0);bX({52.5,bR-9,51.4,bR-5},0)end
if fn and fn[2]then
if fn[2]=='curls'then
local f={}for p=0,14 do local i=3.35+p*0.253;local v=p%2==0 and 38 or 32;f[#f+1]=50+kT(i)*v;f[#f+1]=42+lh(i)*(v+2)end
for p=7,0,-1 do local i=3.4+p*0.5;f[#f+1]=50+kT(i)*25;f[#f+1]=43+lh(i)*(p%2==0 and 17 or 22)end
local q={};for p=0,6 do local i=3.6+p*0.4;local h,m=50+kT(i)*30,41+lh(i)*29;q[#q+1]={h-3,m+2,h-1,m-2,h+3,m-1,h+2,m+3}end
iU(bH(f),q)else
local f=bH(fn[2]=='parted'and Dh or fn[2]);iU(f,fn[3]);if fn.two then iU(co(f))end
end
if fn.bun then iU(iF(50,1,10,16,8),{{43,1,50,-4,57,1},{45,5,50,1,55,5}})end
if fn.crown then for p=0,8 do local i=3.5+p*0.348;iU(iF(50+kT(i)*31,36+lh(i)*31,5.6,10,4.4))end end
if fn.braid then for p=0,4 do iU(iF(81-p*0.6,62+p*9,6.4-p*0.5,10,5.4),{{78-p,60+p*9,83-p,65+p*9}})end;d7({76,102,84,102,84,105,76,105,76,102})end
end
if et==2 then for B,p in ipairs({-1,1})do bX(iF(50+p*gL,bR,8.6,18),eV);bX({50+p*(gL+8.6),bR-1,50+p*r,bR-3},eV)end;bX(bH({50-gL+8.4,bR-1,50,bR-3,50+gL-8.4,bR-1},true),eV)elseif et==3 then for B,p in ipairs({-1,1})do local h=50+p*gL;bX({h-9,bR-6,h+9,bR-6,h+7.5,bR+6,h-7.5,bR+6,h-9,bR-6},3);d7({h-9.5,bR-7,h+9.5,bR-7,h+9,bR-4.5,h-9,bR-4.5,h-9.5,bR-7});bX({50+p*(gL+9),bR-5,50+p*r,bR-4},2)end;bX({47,bR-3.5,53,bR-3.5},2)
elseif et==4 then local f=bH({14,31,15,14,34,2,66,1,86,13,86,31,50,25});fD(f);bO(f,2,{bH({24,24,34,10,52,6},true),bH({60,23,68,12,76,12},true)},0.9);bX(f,eV);d7(bH({19,31,50,24,81,31,76,37,50,32,24,37}))elseif et==5 then d7({23,25,26,4,33,-3,50,0,67,-3,74,4,77,25,50,22,23,25},{bH({32,12,36,3,44,1},true)});d7(bH({0,25,18,21,50,24,82,21,100,25,82,32,50,30,18,32}));dn(25,17,50,1);dn(25,20.5,50,1)
elseif et==6 then
local f=bH({50,24,30,31,22,52,26,76,44,93,34,100,14,86,11,50,19,17,50,2,81,17,89,50,86,86,66,100,56,93,74,76,78,52,70,31});fD(f);bX(f,eV);ee({bH({26,30,38,16,58,10},true),bH({18,60,20,78,34,92},true),bH({82,60,80,78,66,92},true),bH({46,94,40,104,36,108},true),bH({54,94,60,104,66,108},true)},0)
for p=0,10 do local i=3+p*0.33;jk(50+kT(i)*34,46+lh(i)*36,1.6)end
elseif et==7 then ee({{64,38,70,64},{63,45,69,43},{65,53,71,51},{67,60,72,58}},0)elseif et==8 then d7(iF(50-gL,bR,8.6,14,7.6));ee({{50-gL-7,bR-4,50-r,bR-12},{50-gL+6,bR-5,50+r-2,25}},2)
elseif et==9 then for B,p in ipairs({-1,1})do local h=50+p*(r+3.5);bX({h,58,h,61},0);jk(h,64,2.6);if zZz.br1 then dn(h-1.2,62.6,1,1)end end
elseif et==10 then local f=bH({24,27,20,10,12,0,24,-10,38,-8,50,-14,62,-8,76,-10,88,0,80,10,76,27,50,23});fD(f);bX(f,eV);ee({bH({36,18,34,4,30,-2},true),bH({50,16,50,2},true),bH({64,18,66,4,70,-2},true)},0);bX(bH({23,20,50,16,77,20},true),eV)
elseif et==11 then d7(bH({18,24,10,10,30,-1,50,-4,70,-1,90,10,82,24,50,18}));local f={20,20,50,15,80,20,80,28,50,23,20,28,20,20};fD(f);bX(f,eV);jk(50,10,3);dn(48.5,4,3,10);dn(46,7.5,8,2.4);d7(bH({20,29,50,23,80,29,74,37,50,32,26,37}))
elseif et==13 then for B,p in ipairs({-1,1})do d7(iF(50+p*gL,bR,9,14,7.4))end;ee({{50-gL,bR-3,50+gL,bR-3},{50-gL-8,bR-2,50-r,bR-4},{50+gL+8,bR-2,50+r,bR-4}},1)elseif et==12 then d7(bH({58,a8+1,70,a8+6,72,a8+3,82,a8+3,81,a8+14,73,a8+14,71,a8+9,58,a8+3.5}));dn(74,a8+3.4,6,1);ee({bH({77,a8,80,a8-6,76,a8-12,80,a8-18},true)},0)end
end
zOo[69]=function(t,h,m,jC,b,ds)
b=b or a.st.hero
dH.draw(t,h,m,jC,b.look,b.age or a.Hero.age(),ds)end
end
do
local a,lC,s,vm=Sim.coldEnv[3112]()
zOo[70]=function(t,h,m,r,b)local e=lC()local cs=h+r//2
t:rect(h,m,r,b);s.fill(h,m,r,4)for u=-1,1,2 do
local o=cs+u*(r//2)t:polyline({o,m+4,o-u*92,m+4,o-u*84,m+44,o-u*60,m+82,o-u*34,m+96,o-u*50,m+126,o,m+126})
for g=1,6 do t:polyline({o-u*g*13,m+16,o-u*g*10,m+50,o-u*g*5,m+94})end
end
for g=0,7 do
local i=h+g*r//8
t:polyline({i,m+4,i+7,m+16,i+r//16,m+23,i+r//8-7,m+16,i+r//8,m+4})end
t:line(h+76,m+110,h+r-76,m+110)for g=0,10 do t:line(h+86+g*28,m+110,h+44+g*36,m+126)end
t:rect(h+26,m+126,r-52,12)local k=1+(e and#e.m or 0)for g=1,k do
local ct=cs+(2*g-k-1)*34-27
if g==(k+1)//2 then a.Face.hero(t,ct,m+44,0.54)else a.Face.who(t,ct,m+44,0.54,e.m[g>(k+1)//2 and g-1 or g])end
end
for g=0,12 do
local i=h+20+g*34
vm(t,i,m+b-16,9,8);t:polyline({i-14,m+b,i-12,m+b-5,i+12,m+b-5,i+14,m+b})
end
end
end
Sim.ov=zOo error('',0)
