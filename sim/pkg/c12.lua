local zOo={}
do
local Ax,C3,Da,E2,L,N,_,a,a6,aV,ap,az,bZ,bh,c1,cc,di,eA,eT,eU,ek,er,f9,fj,gY,gg,h0,hp,iG,i_,j7,kt,lC,ln,my,n3,nF,nh,oS,rC,rD,sd,w=Sim.coldEnv[3090]()
zOo[1]=function(n,cY)local c=cY>=1950 and 52 or 34;eA(0.24,0.22,0.68,0.64,c,aV(c/7),5);eA(0.16,0.2,0.86,0.8,8,1,7);return c+6 end
zOo[2]=function()gg(0.66,0.24,0.84,0.42,42,9);c1(0.66,0.24,0.84,0.42,0,42,{nl=1,fl=5})iG(0.12,0.26,0.64,0.68,17);for f=0,2 do local aZ,aK=0.16+f*0.16,0.27+f*0.16;az({aZ,0.68,0,aZ,0.68,11,aK,0.68,11,aK,0.68,0,aZ,0.68,4,aK,0.68,4,aK,0.68,8,aZ,0.68,8})end
c1(0.12,0.26,0.64,0.68,0,17,{});ap.car(0.46,0.88,true);return 54
end
zOo[3]=function()oS(0.2,0.14,0.8,0.7,19,12,6);bh(0.12,0.88,11);bh(0.9,0.82,12);return 38 end
zOo[4]=function(n,C,C,ct)if not ct then ap.smoke(0.2,0.2,60,8);ap.smoke(0.4,0.2,50,7)end
eT(0.86,0.72,6,6,0,12,'dome')for f=3,0,-1 do
local aZ,aK=0.08+f*0.17,0.25+f*0.17
az({aZ,0.84,14,aZ,0.84,23,aK,0.84,14,aK,0.38,14,aZ,0.38,23,aZ,0.84,23})local i,e={_(aZ,0.84,23)},{_(aZ,0.38,23)};local o,v={_(aK,0.38,14)},{_(aK,0.84,14)}ap.hatch(i[1],i[2],e[1],e[2],o[1],o[2],v[1],v[2],4);fj({aZ,0.84,14,aZ,0.84,23,aZ,0.38,23,aK,0.38,14,aK,0.84,14})
end
c1(0.08,0.38,0.76,0.84,0,14,{nl=8,wh=6});eT(0.2,0.2,4,3,0,60);eT(0.4,0.2,4,3,0,50);lC(0.04,0.04,0.96,0.95);return 62
end
zOo[5]=function(n)local c=n%3==0 and 24 or 15
sd(0.18,0.68,0.64,11)if c>20 then iG(0.16,0.22,0.7,0.64,c)else gg(0.16,0.22,0.7,0.64,c,8)end
if c>20 then c1(0.16,0.22,0.7,0.64,12,c,{nl=5,wh=5})end
c1(0.16,0.22,0.7,0.64,0,L(c,12),{nl=3,w=5,wh=4});if c<=20 then c1(0.16,0.22,0.7,0.64,12,c,{})end
bh(0.86,0.5,12);bh(0.5,0.9,10);return c+10
end
zOo[6]=function()for C,o in ipairs({{0.56,0.58},{0.12,0.58},{0.56,0.14},{0.12,0.14}})do h0(o[1],o[2],o[1]+0.32,o[2]+0.24,8,6,'u',2);az({o[1],o[2]+0.24,0,o[1],o[2]+0.24,8});az({o[1]+0.32,o[2]+0.24,0,o[1]+0.32,o[2]+0.24,8});eA(o[1]+0.03,o[2]+0.05,o[1]+0.29,o[2]+0.2,4,1,0)end
return 22
end
zOo[7]=function(n)ap.flag(0.46,0.5,70,12);gg(0.37,0.42,0.57,0.62,46,24,2)local h,m=_(0.47,0.62,38);ap.path({h-3,m-3,h+3,m,h+3,m+5,h-3,m+2,h-3,m-3,h,m+1,h+1,m-2})c1(0.37,0.42,0.57,0.62,10,46,{});gg(0.1,0.2,0.88,0.6,20,9)c1(0.1,0.2,0.88,0.6,0,20,{nl=8,fl=2,wh=5});bh(0.14,0.86,11);bh(0.86,0.84,12);return 82
end
zOo[8]=function()oS(0.22,0.2,0.78,0.72,22,10,5);ap.car(0.5,0.92,true);return 40 end
zOo[9]=function(n)local i,e={_(0.2,0.62,22)},{_(0.66,0.62,22)}ap.path({i[1],i[2],e[1],e[2],e[1],e[2]-9,i[1],i[2]-9,i[1],i[2],i[1]+3,i[2]-3,i[1]+6,i[2]-4,e[1]-5,e[2]-7,e[1]-3,e[2]-3});ap.mark({i[1],i[2],e[1],e[2],e[1],e[2]-9,i[1],i[2]-9})
eA(0.14,0.2,0.74,0.64,18,1,0);n3(0.42,0.64,9);bh(0.88,0.7,13);return 34
end
zOo[10]=function(n)bh(0.86,0.86,14);bh(0.9,0.5,13)if n%2==0 then ap.cross(0.3,0.66,56,11);eT(0.3,0.66,8,8,34,46,'dome')else ap.cross(0.3,0.66,66,10);gg(0.2,0.56,0.4,0.76,38,28,2)end
c1(0.2,0.56,0.4,0.76,0,38,{nl=1,fl=3,wh=6});h0(0.34,0.2,0.7,0.72,17,14,'v',3);c1(0.34,0.2,0.7,0.72,0,17,{nl=1,wh=8});return 74
end
zOo[11]=function(n)for C,o in ipairs({{0.88,0.88,16},{0.6,0.9,15},{0.9,0.56,17},{0.26,0.9,14}})do bh(o[1],o[2],o[3])end
local h,m=_(0.52,0.56,0);ap.path({h-6,m-2,h-1,m-2,h+4,m,h+9,m});ap.path({h-10,m+2,h-4,m+3})ap.disc(0.52,0.56,15,true);ap.disc(0.52,0.56,18)for C,o in ipairs({{0.88,0.2,17},{0.14,0.6,17},{0.5,0.16,16},{0.18,0.24,18}})do bh(o[1],o[2],o[3])end
return 26
end
zOo[12]=function(n,Gv)local R={{0.78,0.82},{0.46,0.88},{0.9,0.48},{0.2,0.74},{0.6,0.54},{0.36,0.48},{0.8,0.2},{0.14,0.36},{0.5,0.18}}for f,o in ipairs(R)do if not(Gv and(f+n)%2==0 or ap.lod>0 and f%3==2)then bh(o[1],o[2],15+(n*7+f*5)%7,(n+f*3)%5<3)end end
return 26
end
zOo[13]=function(n)local function rn(aZ,bT,aK,a_,k,pN)local b,A={aZ,bT,0},{}for f=0,k do local p=f/k;local H=f%2==0 and 15-(n+f)%3*3 or 5+(n+f)%4*2;for C,r in ipairs({aZ+(aK-aZ)*p,bT+(a_-bT)*p,H})do b[#b+1]=r end end
for C,r in ipairs({aK,a_,0,aZ,bT,0})do b[#b+1]=r end
az(b)if pN then local i,e,o,v={_(aZ,bT,0)},{_(aK,a_,0)},{_(aK,a_,8)},{_(aZ,bT,8)};ap.hatch(i[1],i[2],e[1],e[2],o[1],o[2],v[1],v[2],3)end
fj(b)end
for f=0,3 do local h,m=_(0.2+f*0.2,0.84+(f%2)*0.06,0);ap.path({h-4,m,h-1,m-4,h+3,m-3,h+5,m,h-4,m})end
rn(0.2,0.66,0.72,0.66,4);rn(0.72,0.66,0.72,0.2,3,true)az({0.3,0.3,0,0.6,0.5,16});rn(0.2,0.2,0.2,0.62,3);rn(0.2,0.2,0.72,0.2,4)return 24
end
zOo[14]=function(n)for f=0,3 do local h,m=_(0.25+(f*37+n*13)%50/100,0.25+(f*23+n*29)%55/100,0);ap.path({h-4,m-4,h-1,m,h-1,m-6,h,m,h+3,m-5})end;return 6 end
zOo[15]=function()az({0.76,0.3,0,0.76,0.3,58,0.2,0.3,58,0.2,0.3,55,0.79,0.3,55,0.79,0.3,0});az({0.3,0.3,55,0.3,0.3,34})
c1(0.2,0.26,0.68,0.66,0,16,{nl=4,fl=1,wh=6})for f=0,4 do az({0.2+f*0.12,0.66,16,0.2+f*0.12,0.66,30})end
az({0.2,0.66,23,0.68,0.66,23,0.68,0.26,23});az({0.2,0.66,30,0.68,0.66,30,0.68,0.26,30})local h,m=_(0.46,0.86,0);ap.path({h-9,m,h-3,m-5,h+3,m-5,h+9,m,h-9,m});return 60
end
zOo[16]=function()ap.smoke(0.8,0.3,40,7);eT(0.8,0.3,3,2,0,40);h0(0.1,0.16,0.4,0.84,13,9,'v');c1(0.1,0.16,0.4,0.84,0,13,{nl=2});h0(0.42,0.4,0.72,0.84,13,9,'v');c1(0.42,0.4,0.72,0.84,0,13,{nl=2});return 44 end
zOo[17]=function(n,C,C,C,y)
if y==2 then bh(0.84,0.72,15,true);ek(0.16,0.2,0.44,0.4,11,10,'v',2);my(0.14,0.72,0.56,0.9,6);my(0.66,0.14,0.92,0.5,4);return 28
elseif y==3 then ek(0.4,0.3,0.46,0.36,11,10,'u',2);ek(0.12,0.62,0.22,0.22,7,6,'v',0);bh(0.84,0.84,12);lC(0.08,0.08,0.94,0.94);return 26
elseif y==4 then bh(0.2,0.3,16);bh(0.8,0.8,13,true);ek(0.4,0.36,0.3,0.3,8,8,n%2==0 and'u'or'v',1);return 24
elseif y==5 then bh(0.84,0.3,14);ek(0.2,0.2,0.46,0.4,12,10,'v',2);iG(0.2,0.6,0.66,0.8,7);for f=0,3 do az({0.2+f*0.15,0.8,0,0.2+f*0.15,0.8,7})end;az({0.66,0.6,0,0.66,0.6,7});return 28 end
bh(0.18,0.8,13);ek(0.28,0.24,0.5,0.4,12,11,n%2==0 and'u'or'v',3);lC(0.1,0.12,0.92,0.92);return 28
end
zOo[18]=function(n,C,C,C,y)if y==2 then
eT(0.3,0.34,2,2,0,30);gg(0.16,0.2,0.7,0.66,15,9);c1(0.16,0.2,0.7,0.66,0,15,{nl=3,wh=5,dark=2});bh(0.86,0.84,13);lC(0.08,0.08,0.94,0.94);return 30
elseif y==3 then
ek(0.2,0.22,0.46,0.44,12,18,'v',2);az({0.38,0.66,17,0.38,0.66,23,0.48,0.66,23,0.48,0.66,17,0.38,0.66,17});bh(0.84,0.3,14);my(0.6,0.72,0.92,0.92,4);return 34
elseif y==4 then ek(0.52,0.5,0.34,0.32,9,9,'u',2);ek(0.14,0.16,0.34,0.34,10,9,'v',1);bh(0.8,0.26,14);bh(0.24,0.78,12);return 28 end
bh(0.84,0.72,15);ek(0.16,0.2,0.5,0.42,13,11,n%2==0 and'u'or'v',3);my(0.14,0.72,0.56,0.9,7);return 30
end
zOo[19]=function(n,C,C,C,y)if y==2 then
h0(0.08,0.3,0.92,0.6,9,7,'u',6);c1(0.08,0.3,0.92,0.6,0,9,{nl=7,wh=3});az({0.2,0.8,0,0.2,0.8,9,0.7,0.8,9,0.7,0.8,0});return 20
elseif y==3 then eA(0.16,0.24,0.8,0.6,20,2,5);c1(0.16,0.24,0.8,0.6,0,20,{nl=0,dark=2});bh(0.3,0.84,12);bh(0.7,0.86,11);return 26
elseif y==4 then
h0(0.2,0.22,0.74,0.62,20,10,'v');c1(0.2,0.22,0.74,0.62,0,20,{nl=3,fl=2,wh=5})az({0.26,0.62,9,0.26,0.74,6,0.68,0.74,6,0.68,0.62,9});bh(0.88,0.8,11);return 32 end
for f=2,0,-1 do ek(0.12+f*0.25,0.22,0.23,0.4,16,10,'v',2)end;bh(0.36,0.84,10);bh(0.74,0.86,11);return 30
end
zOo[20]=function(n,C,C,C,y)if y==2 then eA(0.14,0.2,0.84,0.5,34,4,8);c1(0.14,0.2,0.84,0.5,0,34,{nl=0,dark=2});eT(0.3,0.3,2,2,34,42);eT(0.7,0.3,2,2,34,42);bh(0.5,0.8,13);return 44
elseif y==3 then
eA(0.12,0.14,0.4,0.86,30,4,3);eA(0.4,0.14,0.88,0.4,30,4,6);bh(0.66,0.66,14);bh(0.8,0.84,11);return 34
elseif y==4 then
h0(0.16,0.22,0.82,0.52,30,9,'u',5);c1(0.16,0.22,0.82,0.52,0,30,{nl=7,fl=4,wh=4});bh(0.3,0.8,12);return 42 end
eA(0.14,0.2,0.84,0.5,32,4,8);bh(0.3,0.76,13);bh(0.62,0.8,14);return 36
end
zOo[21]=function(n)bh(0.86,0.2,13);my(0.5,0.5,0.92,0.92,7);ek(0.1,0.56,0.3,0.3,8,8,'u',1);ek(0.14,0.14,0.4,0.3,11,9,'v',2);lC(0.06,0.06,0.95,0.95);return 26 end
zOo[22]=function(n)for f=0,2 do local i,e={_(0.56,0.6+f*0.1,3)},{_(0.92,0.6+f*0.1,3)};ap.path({i[1],i[2],e[1],e[2],e[1],e[2]-3,i[1],i[2]-3,i[1],i[2]})end
ap.smoke(0.2,0.2,30,6);eT(0.2,0.2,3,2,0,30);h0(0.1,0.28,0.76,0.52,12,9,'u',4);c1(0.1,0.28,0.76,0.52,0,12,{nl=0});bh(0.2,0.86,13,true);return 34
end
zOo[23]=function(n)sd(0.2,0.62,0.62,10);gg(0.16,0.2,0.7,0.6,14,9);c1(0.16,0.2,0.7,0.6,0,14,{nl=3,w=3,wh=5});local h,m=_(0.8,0.8,0);ap.path({h-6,m,h-6,m-8,h+6,m-8,h+6,m,h-6,m,h-6,m-4,h+6,m-4});bh(0.86,0.36,13);return 26 end
zOo[24]=function(n)sd(0.18,0.7,0.66,10);iG(0.16,0.22,0.72,0.64,14);c1(0.16,0.22,0.72,0.64,0,14,{nl=4,w=4,wh=5});for f=0,2 do ap.disc(0.3+f*0.2,0.86,4)end;bh(0.88,0.5,12);return 24 end
zOo[25]=function(n)ek(0.56,0.5,0.32,0.34,11,9,'u',2);gg(0.12,0.16,0.6,0.46,22,9);c1(0.12,0.16,0.6,0.46,0,22,{nl=4,fl=2,wh=4});lC(0.08,0.08,0.94,0.94);return 34 end
zOo[26]=function(n)ap.smoke(0.72,0.3,30,7);eT(0.72,0.3,3,2,0,30);ek(0.14,0.24,0.5,0.42,11,9,'u',2);eT(0.8,0.74,7,7,0,8);bh(0.2,0.86,12);return 34 end
zOo[27]=function(n)ap.flag(0.4,0.4,22,12);gg(0.14,0.2,0.78,0.62,16,9);n3(0.46,0.62,8);c1(0.14,0.2,0.78,0.62,0,16,{nl=6,wh=5});bh(0.88,0.8,13);return 34 end
zOo[28]=function()oS(0.3,0.5,0.62,0.74,13,6,3);eA(0.16,0.18,0.8,0.52,18,2,6);bh(0.86,0.84,13);bh(0.14,0.86,12);return 30 end
zOo[29]=function()ap.disc(0.5,0.5,34);ap.disc(0.5,0.5,26);ap.disc(0.5,0.5,16)
az({0.5,0.26,0,0.5,0.74,0});ap.flag(0.14,0.14,0,16);ap.flag(0.86,0.14,0,16);return 18
end
zOo[30]=function(n)ap.smoke(0.8,0.26,34,6);eT(0.8,0.26,3,2,0,34);iG(0.12,0.2,0.7,0.6,24);n3(0.42,0.6,8);c1(0.12,0.2,0.7,0.6,0,24,{nl=6,fl=3,wh=4});bh(0.84,0.8,13);return 40 end
zOo[31]=function(n)ap.redcross(0.44,0.42,22,8);gg(0.2,0.24,0.68,0.6,14,8);c1(0.2,0.24,0.68,0.6,0,14,{nl=3,w=3,wh=5});bh(0.86,0.6,13);bh(0.3,0.88,11);return 32 end
zOo[32]=function()ap.flag(0.5,0.44,30,12);oS(0.16,0.16,0.84,0.72,22,12,7);return 44 end
zOo[33]=function(n)local i,e={_(0.2,0.64,26)},{_(0.7,0.64,26)};ap.path({i[1],i[2],e[1],e[2],e[1],e[2]-8,i[1],i[2]-8,i[1],i[2]});ap.mark({i[1],i[2],e[1],e[2],e[1],e[2]-8,i[1],i[2]-8});eA(0.16,0.2,0.74,0.64,24,3,6);bh(0.88,0.76,12);return 36 end
zOo[34]=function(b,v,n)local o=bZ.raw(b.cells[v])if o=='f'or o=='H'then if n%3>0 then return kt(n,n%2==0)end
elseif o=='a'then if n%3==0 then return eU(n)end
elseif n%5==0 then return kt(n,true)end
return Ax(n)end
zOo[35]=function(b,v,k)local n=a6(a.st.seed,b.id*43+k,841)%1000
local f,g=w.at(b,k)if not f then return Da(b,v,n)end
local cb=w.stageOf(g)
if cb==1 then return f9()end
if w.condOf(g)==0 then return nh(n)end
if cb==2 then gY()end
local x=cc[f.id]return x and x(n,a.year(),1,cb==2,f.v)or 20
end
zOo[36]=function(b,v)ap.begin(0,ln,479,nF,hp,i_,rC,rD)local f5={}local dv=b.cells[v]local nA,rt=false,false
for p=1,6 do
local bX=bZ.side(dv,p)if bX and(bZ.land(bX)=='w'or bZ.river(dv,bX))then nA=true end
if bX and bZ.land(bX)=='f'then rt=true end
end
for K=18,-8,-1 do
for j=N(-5,K-11),L(11,K+5)do
local B=K-j
local h,m=rC+(j-B)*hp,rD+(j+B+1)*i_
if h>-hp and h<480+hp and m>ln-i_ and m<nF+i_+30 then
ap.at(j,B)if j>=0 and j<er and B>=0 and B<er then
local k=(v-1)*er*er+B*er+j+1
f5[B*er+j+1]=C3(b,v,k)or 10
az({0.04,0.96,0,0.96,0.96,0,0.96,0.04,0,0.04,0.04,0,0.04,0.96,0})elseif not(ap.lod>1 and(j+B)%2==0)then E2(b,v,j,B,nA,rt)end
end
end
end
ap.at(0,0)
for f=0,3 do ap.car(0.6+(b.id*7+f*31)%50/10,({3,1,5,2})[f+1],true)end
for C,i in ipairs({2.96,3.04})do az({i,6,0,i,11,0});az({i,0,0,i,-6,0});az({6,i,0,11,i,0});az({0,i,0,-6,i,0})end
return ap.tidy(),f5
end
zOo[37]=function(b,v,o)if not(ctx and ctx.storage)then return end
a.room()local ca={o.key,table.concat(o.tall,',')}for f=1,#o.out do ca[#ca+1]=table.concat((ap.unpack(o.out[f])),',')end
pcall(function()ctx.storage:write(j7(b,v),table.concat(ca,'\n'))end)end
zOo[38]=function(h,m)local f5=di.cache and di.cache.tall or{}for K=2*er-2,0,-1 do
for j=N(0,K-er+1),L(er-1,K)do
local k=(K-j)*er+j+1
local bb,bp=di.spot(k)local b3=math.abs(h-bb)if b3<=hp and m<=bp+i_*(1-b3/hp)and m>=bp-N((f5[k]or 0)*(b3<hp*0.62 and 1 or 0),i_*(1-b3/hp))then return k end
end
end
end
end
do
local vl=Sim.coldEnv[3117]()
zOo[39]=function(dF)local j=0
for l in vl:gmatch('[^|]+')do
j=j+1
local u={l:match('^(%a+) (%d+) (%S+) (%d+) (%d+) (%d+) (%d+) (%d+) (%S+) (.*)$')}if j==dF or u[1]==dF then for f=2,9 do u[f]=math.tointeger(tonumber(u[f]))end;u.i=j;return u end
end
end
end
do
local J,a,a6,cR,mq,ox,w,yb=Sim.coldEnv[3110]()
zOo[40]=function()local q=a.st
if not q or q.past then return end
local cf,bG,a9,F=q.seed,q.y0,ox(),{}local m=bG-50
while m<bG-1 do
local l=a6(cf,m,7101)local M=({'w','s','c','h','f','w','s'})[l%7+1]local i,e=a9[l//7%#a9+1],a9[l//70%#a9+1]if i==e then e=a9[(l//70+1)%#a9+1]end
local F2,aL=cR:get('sick'),l//700%5+1
if M=='s'then
aL=nil
for f,u in ipairs(F2)do if u[4]<=m and m<=u[5]and(not aL or l%2==0)then aL=f end end
if not aL then M='h'end
end
if M=='f'then e=a6(cf,m,7102)%#q.towns+1 end
F[#F+1]=m..' '..M..' '..i..' '..e..' '..(aL or 1)..' '..(2+l//3500%4)
m=m+4+l//5%9
end
q.past=F
end
zOo[41]=function(e)local q=a.st
yb()e[#e+1]={'note',a.T(mq:get('n'))}for j=#(q.past or{}),1,-1 do
local m,f,i,o,aL,d_=q.past[j]:match('(%d+) (%a) (%d+) (%d+) (%d+) (%d+)')
i,o,aL=tonumber(i),tonumber(o),tonumber(aL)local n
if f=='w'then n=a.F(a.T(mq:get('w')),J.natName(i),J.natName(o),a.T(mq:get('why')[aL]),d_)elseif f=='s'then n=a.F(a.T(mq:get('s')),a.T(cR:get('sick')[aL][1]),J.natName(i))elseif f=='f'then n=a.F(a.T(mq:get('f')),w.name(q.towns[o]or q.towns[1]))
else n=a.F(a.T(mq:get(f)),J.natName(i))end
e[#e+1]={'s',m..'. '..n}end
end
end
do
local G,a,cN,d,dn,jW,m_,mc,ou,s,zZz=Sim.coldEnv[3098]()
zOo[42]=function(e)local v=a.st.diary or{}if#v==0 then e[#e+1]={'t',d(-1988)};return end
local ka,ad={},1
for j=#v,1,-1 do
local A=v[j][1]//28
if ka[#ka]~=A then ka[#ka+1]=A;if A==zZz.tt3 then ad=#ka end end
end
local A=ka[ad]e[#e+1]={'img',46,function(t,h,m,r)if ka[ad+1]then
t:rect(h,m,64,38);s.chevron(h+32,m+19,true)s.hit(h,m,64,38,function()zZz.tt3=ka[ad+1];s.page=1 end)end
s.mid(h,r,m+6,ou(m_(A*28)),22,true)if ad>1 then
t:rect(h+r-64,m,64,38);s.chevron(h+r-32,m+19)
s.hit(h+r-64,m,64,38,function()zZz.tt3=ka[ad-1];s.page=1 end)end
end}local ij=mc('rub')for j=#v,1,-1 do
local u=v[j]if u[1]//28==A then
local Y=u[1]local G3=string.format('%d.%02d.%d',Y%28+1,Y%336//28+1,a.st.y0+Y//336)..' · '..G(ij[u[2]]or ij.life)
local cI=s.wrap(cN.line(u,a.ru),20,446)local f5=24+#cI*26
e[#e+1]={'img',f5+12,function(t,h,m,r)s.text(h,m,G3,16)for f,P in ipairs(cI)do s.text(h,m+22+(f-1)*26,P,20)end
t:line(h-2,m+f5+5,h+r+2,m+f5+5)end}elseif u[1]//28<A then break end
end
end
zOo[43]=function(e)local kX=dn().iss
if#kX==0 then e[#e+1]={'t',d(-1989)}end
for j=#kX,1,-1 do
local k=kX[j].n
e[#e+1]={'b',ou(k),function()cN.view=k;s.go('press')end}e[#e+1]={'s',(jW(kX[j].a[1]))}e[#e+1]={'gap',6}end
e[#e+1]={'b',d(-1990),function()cN.view=nil;s.go('press')end}end
end
do
local E,N,a,ai,ak=Sim.coldEnv[3116]()
zOo[44]=function(j,b)local g=ak:get(76)[j];a.Press.note('life',{g[1],g[2]},0,{b[1],b[2]})end
zOo[45]=function(x)return{f=x,n=ai(12),s=ai(16),age=N(18,E.age()+ai(21)-9)}end
end
do
local md,oC,w=Sim.coldEnv[3097]()
zOo[46]=function(b,j)local f,g=w.at(b,j)local y
if not f or w.condOf(g)==0 then y=oC(b,j)else
y=md(b,j)//100*(30+w.condOf(g)*7)
if w.stageOf(g)==2 then y=y//5*3 end
y=y+w.land(b)end
local fG=w.spot(b,j)return y//100*fG+y%100*fG//100
end
end
do
local E,G,a,a6,af,aq,d,fv,oC,s,w=Sim.coldEnv[3106]()
zOo[47]=function(b,j,g)local f=af.list[g&63]
return g>>6&3==2 or f.cap>0 and f.cap<=8 and g>>8&255==0 or a6(a.st.seed,b.id*1000+j,954+a.st.day//56)%5==0
end
zOo[48]=function(b,j)local y=oC(b,j)local A=a.st.mon
local v=A and A.o[b.id*1000+j]if v then
local aQ=(b.plots[j]or 0)>>16&3
if v.a and aQ==0 then return v.a end
if v.paid and aQ==2 and(v.f or a.st.day-v.u<336)and v.paid*5//4<y then return v.paid*5//4 end
end
return y
end
zOo[49]=function()local b=E.town()local e={{'h',d(-5416)},{'s',w.name(b)..d(-5417)}}local c6=0
for j=1,#b.plots do
local g=b.plots[j]if g==0 then
c6=c6+1
if c6<=3 then e[#e+1]={'b',d(-5418),function()s.go('spot',j)end,aq(w.land(b))}end
elseif g>>16&3==0 and g>>6&3~=1 and g>>18&15>0 and fv(b,j,g)then
e[#e+1]={'b',G(w.at(b,j).name)..(g>>6&3==2 and d(-5419)or''),function()s.go('spot',j)end,aq(w.price(b,j))}end
end
if#e==2 then e[#e+1]={'t',d(-5420)}end
return e
end
end
do
local Aw,L,N,V,af,eS,iU,w=Sim.coldEnv[3108]()
zOo[50]=function(b,v)local K,k,oI,q5,ti,yQ,qY=0,0,0,0,0,0,0
for j=(v-1)*36+1,L(#b.plots,v*36)do
local g=b.plots[j]
local f=af.list[g&63]if f then
local a2=w.condOf(g)if a2==0 then oI=oI+1 else K,k=K+a2,k+1 end
if a2>0 and w.stageOf(g)==0 then
if af.retail(f)or f.id=='school'or f.id=='hospital'or f.id=='clinic'or f.id=='bank'or f.id=='post'then qY=qY+1 end
if f.cat=='prod'and f.jobs>=8 then q5=q5+1 elseif f.id=='park'then ti=1 elseif f.id=='police'then yQ=1 end
end
end
end
local co=iU(b)local iY=V(3+eS(b)+L(3,b.folk//N(w.pop(b),1)//400)-co.un//3+Aw(b,v)*3+ti-(q5>=3 and 1 or 0)-(oI>=8 and 2 or oI>=4 and 1 or 0),1,10)
local pH=V(co.clean+ti*2-q5-oI//3,1,10)local il=V(co.safe+(iY-5)//2+yQ,1,10)return{clean=pH,services=qY,prestige=V((iY+pH+il+L(10,qY*2))//4,1,10),wealth=iY,cond=k>0 and K//k or 1,safe=il}
end
end
do
local a=Sim.coldEnv[3121]()
zOo[51]=function(b)local y=0
local u=a.Civic and a.Civic.econ and a.Civic.econ(b)y=y+(u==1 and 10 or u==3 and-8 or u==4 and-20 or 0)local co=a.Civic and a.Civic.scales and a.Civic.scales(b)if co then y=y+((co.safe or 5)-5)*3 end
if a.Towns and a.Towns.gone and a.Towns.gone(b)then y=y-40 end
if a.Towns and a.Towns.sick and a.Towns.sick(b)then y=y-5 end
return y
end
end
do
local B7,G,W,ak,d,dc,gz,jz,r4,r5,r6,xo=Sim.coldEnv[3115]()
zOo[52]=function()local H,c=dc(),W()local e,cg={{'h',d(-8957)},{'s',d(-8958)..#H.al..d(-7628)}},{}
for C,z in ipairs(H.al)do
local i,v=r5(z),H.ad[z]cg[z]=true
e[#e+1]={'s',G(i[2])..': '..G(r6(i))..' '..xo(i)}local y=r4(i,H,c)e[#e+1]={'bar',v and d(-8959)..v or'',v and 100 or y,v and''or i[1]=='clean'and H.dirty and d(-8960)or y..'%'}
end
if#H.al>=3 or c.dead then
e[#e+1]={'t',d(-8961)}
return e
end
e[#e+1]={'t',d(-8962)..(3-#H.al)..d(-8963)}for C,i in ipairs(ak:get(23))do
if not cg[i[1]]then
local ah,bK=G(i[2]),G(r6(i))
e[#e+1]=jz(ah..' · '..xo(i),bK,gz(ah..'?',bK..d(-8964),d(-5262),B7,i))end
end
return e
end
end
do
local a,d,s=Sim.coldEnv[3093]()
zOo[53]=function(i)if not i then return{{'h',''}}end
return{{'h',i[1]},{'t',i[2]or''},{'gap',8},{'b',i[3],function()s.back();local n=i[4](i[5]);if type(n)=='string'then a.note(n)end;if not i[6]then a.save()end end},
{'b',d(-804),function()s.back()end}}end
end
do
local Bc,C5,E,a,aQ,az,cU,cn,d,eK,fA,gw,hK,hm,hq,hy,i7,iI,j6,jL,jc,jz,kP,ko,mD,s=Sim.coldEnv[3103]()
zOo[54]=function()local fp,P=0,0
for z in pairs(i7())do
local k=aQ(z)if hq[z]and k>0 then
local C,C,C,C,C,C,r,y=hy(z)if hm(z)then k=k-1 end
fp,P=fp+r*k,P+y*k
end
end
return fp,P
end
zOo[55]=function()local t,c=cU(),a.st.hero;local y=t.cars[t.car or 0];if y and y.t==c.town then return y end end
zOo[56]=function()local c,t=a.st.hero,cU()local fp=80+20*(c.stats and c.stats[1]or 4)-(c.body and a.BodyParts.works(c,'legs')>=1 and 40 or 0)local P=40+Bc[t.bag]*10
local y=mD()if y then local o=gw:get(y.m);fp,P=fp+o.kg*10,P+o.l*10 end
return fp,P
end
zOo[57]=function()local b=E.town()local t,uE,ag=cU(),i7(),j6(b)local fp,P=fA()local eo,k0=eK()
local e={{'h',az(16+t.bag)},{'bar',d(-4017)..jc(eo)..d(-4018),fp*100//eo,jc(fp)},{'bar',d(-4019)..jc(k0)..d(-4020),P*100//k0,jc(P)},{'gap',6}}a.Archive.rows(e)local c8={}for z in pairs(uE)do if hq[z]and aQ(z)>0 then c8[#c8+1]=z end end
table.sort(c8,function(h,m)local g,p=hm(h),hm(m);if g~=p then return g end;return h<m end)if#c8==0 then e[#e+1]={'t',d(-4021)}end
for C,z in ipairs(c8)do
e[#e+1]={'img',72,function(C,C,m)
local u,bv,p=jL:get(z),hm(z),aQ(z)local r=t.w[z]local aD=(kP(z,'n')or z==2)and d(-4005)or ko(z)and(bv and d(-4022)or d(-4023))jz(m,66)s.bold(18,m+6,(bv and d(-4024)or'')..a.T(u[1])..(p>1 and' x'..p or''),20)
local n=(r and d(-4025)..r..(u[2]and' · 'or'')or'')..(u[2]and a.T(u[2])or'')for f,aJ in ipairs(s.wrap(n,14,aD and 312 or 440))do if f<=2 then s.text(18,m+14+f*16,aJ,14)end end
if aD then s.btn(338,m+9,128,48,aD,function()if ko(z)then cn(C5(z))else cn(hK(z))end end)end
end}end
e[#e+1]={'gap',6}if ag.food or ag.goods then e[#e+1]={'b',ag.goods and d(-4011)or d(-4012),s.link('shop')}end
e[#e+1]={'b',d(-4026),s.link('th_store'),nil,not iI(b)and d(-462)or nil}
e[#e+1]={'b',d(-4027),s.link('garage')}return e
end
end
do
local d,s=Sim.coldEnv[3122]()
zOo[58]=function(e)
e[#e+1]={'g',{d(-11036),s.link('keeps')},{d(-45),s.link('shelf')}}end
end
do
local BF,Br,Bu,Ev,L,a,b9,bY,bu,ca,dK,dR,dW,dr,e7,hU,iE,j1,jj,kn,vq,zZz=Sim.coldEnv[3086]()
zOo[59]=function(x,bg,da)local ew=zZz.cd1 and 1 or 0
local go=(bg>=58 and x[3]==1)and 3 or bg>=66 and 3 or x[3]local aT=Bu[x[11]]if bg<15 then aT={12.6,55,1,1};x[8],x[9],x[10],x[1]=1,x[9]%2==1 and 3 or 1,1,x[1]%2==1 and 2 or 3;if x[4]==3 then x[4]=2 end;if x[5]==3 then x[5]=5 end end
local ge,bC,EF,aX=aT[1],aT[2],64+aT[3],75+aT[4]
local eq=BF:get(x[1])local r=eq[7]local dS,e=x[10],x[8]local eV=vq:get(x[2])or nil
if eV and eV[2]and(dS==4 or dS==5 or dS==10 or dS==11)and not eV[1]and not eV.two then eV=vq:get(2)end
local function h8(g,Gi,is)local q={}for f,p in ipairs(Gi or{})do q[f]=bu(p,true)end
if go==1 then dK(g,zZz.cd1 and q or nil)else e7(g);if go==2 then if zZz.cd1 then ca(g,2,q,1.2)else ca(g,2,nil,1.2)end else for C,p in ipairs(q)do bY(p,0)end end;bY(g,ew)end
end
if eV and eV[1]then h8(bu(eV[1]),eV[4])end
local gW=eV and eV[1]
if gW then e7({38,74,62,74,63,100,37,100,38,74})end
dW({bu({39,78,38.5,90,34,96},true),bu({61,78,61.5,90,66,96},true)},ew)ca({40,80,60,80,61,92,54,94,40,87,40,80},zZz.cd1 and 2 or 3)local o=x[9]local fi=bu({0,113,5,102,20,96,36,92,50,99,64,92,80,96,95,102,100,113},true)
local ct={table.unpack(fi)};ct[#ct+1],ct[#ct+2]=0,113
if gW or o~=2 and o~=6 and o~=7 then e7(ct,not gW and 96)end
local Gx={48,100,52,100,54,113,46,113,48,100}if o==1 then dW({{36,92,42,104,50,99,58,104,64,92},{50,100,50,113}},ew);iE(52.5,107,1);jj({70,96,95,102,100,113,76,113,70,96})
elseif o==2 then dK(ct);e7({37,91,50,114,63,91,50,98,37,91});dW({{37,91,43,103,50,99,57,103,63,91}},0);dK(Gx);dR(24,103,8,1);dR(30,96,1,9);dR(69,96,1,9)elseif o==3 then dW({bu({36,91,42,98,50,100,58,98,64,91},true),bu({33,94,40,102,50,104,60,102,67,94},true)},ew);for f=0,5 do local h=8+f*14;bY({h,111,h+4,105,h+8,111,h+12,105},0)end
elseif o==4 then ca(ct,3,{bu({34,93,41,106,50,110,59,106,66,93},true)},-0.6);e7(bu({36,90,42,104,50,108,58,104,64,90,50,98}));bY(bu({35,92,41,105,50,109,59,105,65,92},true),ew);for f=0,6 do local i=0.5+f*0.357;iE(50+j1(i)*12,91+kn(i)*9,1.3)end
elseif o==5 then ca(ct,2,nil,0.5);e7({37,91,50,114,63,91,50,98,37,91});dW({{36,91,30,101,38,103,49,113},{64,91,70,101,62,103,51,113},{38,92,44,102,50,99,56,102,62,92}},ew)elseif o==6 then dK(ct);dK({37,84,63,84,65,97,35,97,37,84});dR(38,90,24,1);dR(38,94,24,1)
elseif o==7 then dK(ct);e7({41,92,50,99,59,92,57,97,50,101,43,97,41,92});for f=0,2 do dR(49,103+f*4,2.4,2.4)end;for C,p in ipairs({8,78})do dR(p,100,14,1);dR(p,103,14,1)end;dR(34,97,1,8);dR(65,97,1,8)elseif o==8 then dW({{37,92,43,102,50,99,57,102,63,92}},ew);dK({30,94,35,92,38,105,62,105,65,92,70,94,70,113,30,113,30,94});dR(33,101,3,3);dR(64,101,3,3);dR(43,109,14,1)
else dW({{37,92,40,106,50,113,60,106,63,92},{43,95,50,102,57,95}},ew);jj({43,95,50,101,57,95,57,106,50,111,43,106,43,95},0.2);bY(bu({33,94,34,106,42,110,44,107},true),2);bY(bu({67,94,68,103,66,108},true),2);iE(66,109,2.4)end
bY(fi,ew)for C,p in ipairs({-1,1})do local u=bu({50+p*(r-2),46,50+p*(r+3),43,50+p*(r+5.5),48,50+p*(r+3.5),56,50+p*(r-1),61});if gW then e7(u)end;bY(u,ew);if zZz.cd1 then bY(bu({50+p*(r+3),47,50+p*(r+0.5),51,50+p*(r+2.5),55},true),0)end end
local zB=bu(Ev(eq));e7(zB,not gW and 74)local FX={50+eq[5]+0.5,eq[6],50+eq[7],eq[8],50+eq[9],eq[10],50+eq[11],eq[12],50+eq[13],eq[14],50+eq[13]-4,eq[14]-2,50+eq[11]-6,eq[12]-3,50+eq[9]-9,eq[10],50+eq[7]-5,eq[8]+3,50+eq[5]-3,eq[6]+2}
jj(bu(FX),0.85);bY(zB,ew)local u=x[4]for C,p in ipairs({-1,1})do
local h=50+p*ge
local function _(...)local b={...};for j=1,#b,2 do b[j]=h+p*b[j];b[j+1]=bC+b[j+1]end;return b end
local c=u==2 and 4.2 or u==3 and 2 or u==5 and 2.6 or 3.3
local cq=u==6 and bu(_(-6.5,1.5,-2,-2.6,3,-c-0.4,7.5,-2.2),true)or u==5 and bu(_(-6.5,-0.6,-2,-c,3,-c+0.4,7,1.4),true)or bu(_(-6.5,0.8,-2.5,-c+0.3,2.5,-c,7,-0.2),true)
local dT=bu(_(-6.5,0.8,-2,c*0.75,3,c*0.7,7,u==6 and-2 or u==5 and 1.4 or-0.2),true)local xL=u==2 and 2.7 or 2.4
dK(hU(h,bC-(u==3 and 0.2 or 0.5),xL,10,L(xL,c-0.4)))if zZz.cd1 then dR(h-1.3,bC-1.9,1.1,1.1)end
bY(cq,zZz.cd1 and 2 or dr.coarse and 0 or 1);if not dr.coarse then bY(dT,0)end
if zZz.cd1 and u~=3 then bY(bu(_(-5,-c-1.2,1,-c-2.6,7,-c+0.2),true),0)end
if u==4 then dW({_(6.5,-0.4,10,-3),_(4.5,-2.4,7.5,-5.6),_(2,-3.2,3.6,-6.4)},0)end
if u==5 or bg>=50 then bY(bu(_(-5,c+1.8,1,c+3.6,6,c+1.4),true),0)end
if zZz.cd1 then jj(_(-6,-5,-9.5,-4,-10,4,-7,2,-6,-5),p>0 and 0.9 or 2.2,2)end
local l=x[5]local b=l==3 and 3.6 or l==5 and 1 or l==6 and 3 or 2.2
local i,A,H=-9.5,-10.5,-7.5
if l==2 then i,A,H=-8.5,-12.5,-8 elseif l==4 then i,A,H=-11.5,-10.5,-6 elseif l==6 then i,A,H=-7,-10,-10.5 elseif l==1 then i,A,H=-9.5,-10,-9 end
dK(bu(_(-8,i,0,A,8.5,H,1,A+b,-7.5,i+b)))
end
local k=x[6]local kc=k==4 and 7 or k==5 and 5 or k==1 and 4.2 or 5.2
local cK=EF+(k==2 and 2 or k==3 and 2.5 or k==1 and-1 or 0)local ba=k==3 and 4.5 or k==6 and 4.5 or 2.6
local Fy=k==5 and bu({52.5,cK-8,53,cK-5},true)or bu({53.5,bC-2,50+ba-(k==2 and 0.6 or 0),(bC+cK)/2-1,k==6 and 51 or 52.5,cK-5,54,cK-2},true)
bY(Fy,k==3 and ew or 0)if k==5 then bY(hU(50,cK-2.5,4,12,3.6),0)end
bY(bu({50-kc,cK-3,50-kc-0.6,cK,50-kc+2,cK+1.2,47.5,cK+0.4,50,cK+2,52.5,cK+0.4,50+kc-2,cK+1.2,50+kc+0.6,cK,50+kc,cK-3},true),0)dK(hU(50-kc*0.52,cK+0.4,1.5,8,0.9));dK(hU(50+kc*0.52,cK+0.4,1.5,8,0.9))
jj({53,bC+4,56,cK-6,50+kc+2,cK-2,53.5,cK-3,53,bC+4},0.6,2)if zZz.cd1 then dW({{49,cK+4,48.6,aX-4},{51,cK+4,51.4,aX-4}},0)end
local A=da==1 and(x[7]==6 and 6 or 2)or da==2 and 5 or x[7]local P,l,de=-1,-1,0
if A==2 or A==6 then P,l,de=-2.6,-2.6,1.2 elseif A==4 then P,l=0.6,-3 elseif A==5 then P,l,de=2,2,-0.6 end
if A==6 then
local D=bu({39,aX+P,50,aX-0.5,61,aX+l,57,aX+5,50,aX+7,43,aX+5});dK(D);dR(42.5,aX+0.6,15,2)else
local uN=A==3 and 3.6 or 2
dK(bu({40,aX+P,46,aX-uN,50,aX-uN+1,54,aX-uN,60,aX+l,55,aX+de+0.7,50,aX+de+1,45,aX+de+0.7}))
bY(bu({39,aX+P,45,aX+de+0.6,50,aX+de+0.8,55,aX+de+0.6,61,aX+l},true),ew)bY(bu({43.5,aX+de+(A==3 and 4 or 3),50,aX+de+(A==3 and 6 or 4.6),56.5,aX+de+(A==3 and 4 or 3)},true),0)end
if zZz.cd1 and e~=4 and e~=5 and e~=8 then jj({45,aX+7,55,aX+7,53,aX+9.5,47,aX+9.5,45,aX+7},0,2)end
if A==2 and zZz.cd1 then dW({bu({37,aX-5,35,aX-2,36,aX+1},true),bu({63,aX-5,65,aX-2,64,aX+1},true)},0)end
local fn=eq[16]-89
if e==5 or e==8 then
local v=e==8 and 14 or 0
local g=bu({50-r+0.5,50,50-r,66,34,84+fn+v*0.5,42,94+fn+v,50,97+fn+v,58,94+fn+v,66,84+fn+v*0.5,50+r,66,50+r-0.5,50,50+r-5,62,61,aX-6,50,aX-5,39,aX-6,50-r+5,62})
h8(g,{{30,70,37,84+fn,43,93+fn+v},{42,84,46,92+fn+v},{57,84,54,93+fn+v},{70,70,63,84+fn,58,92+fn+v}})local D=hU(50,aX+1.5,9.5,12,4.6);e7(D);dK(bu({42,aX+P*0.4,50,aX-1,58,aX+l*0.4,50,aX+1.6}));bY(bu({44,aX+3.4,50,aX+4.8,56,aX+3.4},true),0)
elseif e==4 then h8(bu({43,aX+7,50,aX+5.5,57,aX+7,56,93+fn,50,99+fn,44,93+fn}),{{47,aX+8,48,96+fn},{53,aX+8,52,96+fn}})elseif e==6 then for f=0,33 do local i=0.2+f*0.083;local p=r-4-f%3*3;local h,m=50+j1(i)*p,66+kn(i)*(20+fn-f%2*5);if m>aX+3 or h<38 or h>62 then bY({h,m,h+0.4,m+1.6},0)end end
elseif e==7 or e==9 then for C,p in ipairs({false,true})do local g={50-r-0.5,42,50-r+4,42,50-r+6,64,50-r+8,72,50-r+2,70,50-r-0.5,42};h8(p and b9(g)or g)end end
if e==2 or e==5 or e==8 then h8(bu({50,aX-6.5,57,aX-6,64,aX-0.5,56,aX-1.5,50,aX-2.4,44,aX-1.5,36,aX-0.5,43,aX-6}),{{43,aX-2,47,aX-5},{57,aX-2,53,aX-5}})
elseif e==3 or e==9 then h8(bu({50,aX-6,57,aX-5.6,65,aX-7,70,aX-10,69,aX-4,60,aX-0.6,50,aX-2.2,40,aX-0.6,31,aX-4,30,aX-10,35,aX-7,43,aX-5.6}))end
if bg>=40 then dW({bu({42.5,cK,37.5,aX-4,37,aX+1},true),bu({57.5,cK,62.5,aX-4,63,aX+1},true)},0)end
if bg>=52 then dW({bu({37,33,50,31.5,63,33},true),bu({40,29,50,27.5,60,29},true)},0)end
if bg>=60 then for C,p in ipairs({-1,1})do local h=50+p*(ge+8);dW({{h,bC-1,h+p*4,bC-4},{h,bC+1,h+p*4.5,bC+1},{h,bC+3,h+p*4,bC+5.5}},0)end;dW({bu({33,70,34,76,38,81},true),{45,90,46,97},{55,90,54,97}},0)end
local f=x[12]if f==2 then for p=0,10 do local h=p%2==0 and 34+p*1.1 or 56+p*1.1;iE(h,cK-5+p*7%5,0.45)end
elseif f==3 then iE(62,aX-3,1.3)elseif f==4 then dW({{33,60,40,68},{34,64,37,62},{37,68,40,65}},0)elseif f==5 then dW({bu({50,84+fn,49.4,86+fn,50,88+fn},true),bu({35,71,33.6,74,35,77},true),bu({65,71,66.4,74,65,77},true)},0)
elseif f==6 then bY({47.5,bC-9,48.6,bC-5},0);bY({52.5,bC-9,51.4,bC-5},0)end
if eV and eV[2]then
if eV[2]=='curls'then
local g={}for p=0,14 do local i=3.35+p*0.253;local v=p%2==0 and 38 or 32;g[#g+1]=50+j1(i)*v;g[#g+1]=42+kn(i)*(v+2)end
for p=7,0,-1 do local i=3.4+p*0.5;g[#g+1]=50+j1(i)*25;g[#g+1]=43+kn(i)*(p%2==0 and 17 or 22)end
local q={};for p=0,6 do local i=3.6+p*0.4;local h,m=50+j1(i)*30,41+kn(i)*29;q[#q+1]={h-3,m+2,h-1,m-2,h+3,m-1,h+2,m+3}end
h8(bu(g),q)else
local g=bu(eV[2]=='parted'and Br or eV[2]);h8(g,eV[3]);if eV.two then h8(b9(g))end
end
if eV.bun then h8(hU(50,1,10,16,8),{{43,1,50,-4,57,1},{45,5,50,1,55,5}})end
if eV.crown then for p=0,8 do local i=3.5+p*0.348;h8(hU(50+j1(i)*31,36+kn(i)*31,5.6,10,4.4))end end
if eV.braid then for p=0,4 do h8(hU(81-p*0.6,62+p*9,6.4-p*0.5,10,5.4),{{78-p,60+p*9,83-p,65+p*9}})end;dK({76,102,84,102,84,105,76,105,76,102})end
end
if dS==2 then for C,p in ipairs({-1,1})do bY(hU(50+p*ge,bC,8.6,18),ew);bY({50+p*(ge+8.6),bC-1,50+p*r,bC-3},ew)end;bY(bu({50-ge+8.4,bC-1,50,bC-3,50+ge-8.4,bC-1},true),ew)elseif dS==3 then for C,p in ipairs({-1,1})do local h=50+p*ge;bY({h-9,bC-6,h+9,bC-6,h+7.5,bC+6,h-7.5,bC+6,h-9,bC-6},3);dK({h-9.5,bC-7,h+9.5,bC-7,h+9,bC-4.5,h-9,bC-4.5,h-9.5,bC-7});bY({50+p*(ge+9),bC-5,50+p*r,bC-4},2)end;bY({47,bC-3.5,53,bC-3.5},2)
elseif dS==4 then local g=bu({14,31,15,14,34,2,66,1,86,13,86,31,50,25});e7(g);ca(g,2,{bu({24,24,34,10,52,6},true),bu({60,23,68,12,76,12},true)},0.9);bY(g,ew);dK(bu({19,31,50,24,81,31,76,37,50,32,24,37}))elseif dS==5 then dK({23,25,26,4,33,-3,50,0,67,-3,74,4,77,25,50,22,23,25},{bu({32,12,36,3,44,1},true)});dK(bu({0,25,18,21,50,24,82,21,100,25,82,32,50,30,18,32}));dR(25,17,50,1);dR(25,20.5,50,1)
elseif dS==6 then
local g=bu({50,24,30,31,22,52,26,76,44,93,34,100,14,86,11,50,19,17,50,2,81,17,89,50,86,86,66,100,56,93,74,76,78,52,70,31});e7(g);bY(g,ew);dW({bu({26,30,38,16,58,10},true),bu({18,60,20,78,34,92},true),bu({82,60,80,78,66,92},true),bu({46,94,40,104,36,108},true),bu({54,94,60,104,66,108},true)},0)
for p=0,10 do local i=3+p*0.33;iE(50+j1(i)*34,46+kn(i)*36,1.6)end
elseif dS==7 then dW({{64,38,70,64},{63,45,69,43},{65,53,71,51},{67,60,72,58}},0)elseif dS==8 then dK(hU(50-ge,bC,8.6,14,7.6));dW({{50-ge-7,bC-4,50-r,bC-12},{50-ge+6,bC-5,50+r-2,25}},2)
elseif dS==9 then for C,p in ipairs({-1,1})do local h=50+p*(r+3.5);bY({h,58,h,61},0);iE(h,64,2.6);if zZz.cd1 then dR(h-1.2,62.6,1,1)end end
elseif dS==10 then local g=bu({24,27,20,10,12,0,24,-10,38,-8,50,-14,62,-8,76,-10,88,0,80,10,76,27,50,23});e7(g);bY(g,ew);dW({bu({36,18,34,4,30,-2},true),bu({50,16,50,2},true),bu({64,18,66,4,70,-2},true)},0);bY(bu({23,20,50,16,77,20},true),ew)
elseif dS==11 then dK(bu({18,24,10,10,30,-1,50,-4,70,-1,90,10,82,24,50,18}));local g={20,20,50,15,80,20,80,28,50,23,20,28,20,20};e7(g);bY(g,ew);iE(50,10,3);dR(48.5,4,3,10);dR(46,7.5,8,2.4);dK(bu({20,29,50,23,80,29,74,37,50,32,26,37}))
elseif dS==13 then for C,p in ipairs({-1,1})do dK(hU(50+p*ge,bC,9,14,7.4))end;dW({{50-ge,bC-3,50+ge,bC-3},{50-ge-8,bC-2,50-r,bC-4},{50+ge+8,bC-2,50+r,bC-4}},1)elseif dS==12 then dK(bu({58,aX+1,70,aX+6,72,aX+3,82,aX+3,81,aX+14,73,aX+14,71,aX+9,58,aX+3.5}));dR(74,aX+3.4,6,1);dW({bu({77,aX,80,aX-6,76,aX-12,80,aX-18},true)},0)end
end
zOo[60]=function(t,h,m,iT,c,da)
c=c or a.st.hero
dr.draw(t,h,m,iT,c.look,c.age or a.Hero.age(),da)end
end
Sim.ov=zOo error('',0)
